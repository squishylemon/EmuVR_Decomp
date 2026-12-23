using AmplifyOcclusion;
using UnityEngine;
using UnityEngine.Rendering;

[AddComponentMenu("")]
public class AmplifyOcclusionBase : MonoBehaviour
{
	public enum ApplicationMethod
	{
		PostEffect = 0,
		Deferred = 1,
		Debug = 2
	}

	public enum PerPixelNormalSource
	{
		None = 0,
		Camera = 1,
		GBuffer = 2,
		GBufferOctaEncoded = 3
	}

	private struct CmdBuffer
	{
		public CommandBuffer cmdBuffer;

		public CameraEvent cmdBufferEvent;

		public string cmdBufferName;
	}

	private static int m_nextID;

	private int m_myID;

	private string m_myIDstring;

	[Header("Ambient Occlusion")]
	[Tooltip("How to inject the occlusion: Post Effect = Overlay, Deferred = Deferred Injection, Debug - Vizualize.")]
	public ApplicationMethod ApplyMethod;

	[Tooltip("Number of samples per pass.")]
	public SampleCountLevel SampleCount = SampleCountLevel.Medium;

	[Tooltip("Source of per-pixel normals: None = All, Camera = Forward, GBuffer = Deferred.")]
	public PerPixelNormalSource PerPixelNormals = PerPixelNormalSource.Camera;

	[Tooltip("Final applied intensity of the occlusion effect.")]
	[Range(0f, 1f)]
	public float Intensity = 1f;

	[Tooltip("Color tint for occlusion.")]
	public Color Tint = Color.black;

	[Tooltip("Radius spread of the occlusion.")]
	[Range(0f, 32f)]
	public float Radius = 2f;

	[Tooltip("Power exponent attenuation of the occlusion.")]
	[Range(0f, 16f)]
	public float PowerExponent = 1.8f;

	[Tooltip("Controls the initial occlusion contribution offset.")]
	[Range(0f, 0.99f)]
	public float Bias = 0.05f;

	[Tooltip("Controls the thickness occlusion contribution.")]
	[Range(0f, 1f)]
	public float Thickness = 1f;

	[Tooltip("Compute the Occlusion and Blur at half of the resolution.")]
	public bool Downsample = true;

	[Tooltip("Cache optimization for best performance / quality tradeoff.")]
	public bool CacheAware = true;

	[Header("Distance Fade")]
	[Tooltip("Control parameters at faraway.")]
	public bool FadeEnabled;

	[Tooltip("Distance in Unity unities that start to fade.")]
	public float FadeStart = 100f;

	[Tooltip("Length distance to performe the transition.")]
	public float FadeLength = 50f;

	[Tooltip("Final Intensity parameter.")]
	[Range(0f, 1f)]
	public float FadeToIntensity;

	public Color FadeToTint = Color.black;

	[Tooltip("Final Radius parameter.")]
	[Range(0f, 32f)]
	public float FadeToRadius = 2f;

	[Tooltip("Final PowerExponent parameter.")]
	[Range(0f, 16f)]
	public float FadeToPowerExponent = 1f;

	[Tooltip("Final Thickness parameter.")]
	[Range(0f, 1f)]
	public float FadeToThickness = 1f;

	[Header("Bilateral Blur")]
	public bool BlurEnabled = true;

	[Tooltip("Radius in screen pixels.")]
	[Range(1f, 4f)]
	public int BlurRadius = 3;

	[Tooltip("Number of times that the Blur will repeat.")]
	[Range(1f, 4f)]
	public int BlurPasses = 1;

	[Tooltip("Sharpness of blur edge-detection: 0 = Softer Edges, 20 = Sharper Edges.")]
	[Range(0f, 20f)]
	public float BlurSharpness = 15f;

	[Header("Temporal Filter")]
	[Tooltip("Accumulates the effect over the time.")]
	public bool FilterEnabled = true;

	[Tooltip("Controls the accumulation decayment: 0 = More flicker with less ghosting, 1 = Less flicker with more ghosting.")]
	[Range(0f, 1f)]
	public float FilterBlending = 0.8f;

	[Tooltip("Controls the discard sensitivity based on the motion of the scene and objects.")]
	[Range(0f, 1f)]
	public float FilterResponse = 0.5f;

	private bool m_HDR = true;

	private bool m_MSAA = true;

	private PerPixelNormalSource m_prevPerPixelNormals;

	private ApplicationMethod m_prevApplyMethod;

	private bool m_prevDeferredReflections;

	private SampleCountLevel m_prevSampleCount;

	private bool m_prevDownsample;

	private bool m_prevCacheAware;

	private bool m_prevBlurEnabled;

	private int m_prevBlurRadius;

	private int m_prevBlurPasses;

	private bool m_prevFilterEnabled = true;

	private bool m_prevHDR = true;

	private bool m_prevMSAA = true;

	private Camera m_targetCamera;

	private RenderTargetIdentifier[] applyDebugTargetsTemporal = new RenderTargetIdentifier[2];

	private RenderTargetIdentifier[] applyDeferredTargets_Log_Temporal = new RenderTargetIdentifier[3];

	private RenderTargetIdentifier[] applyDeferredTargetsTemporal = new RenderTargetIdentifier[3];

	private RenderTargetIdentifier[] applyOcclusionTemporal = new RenderTargetIdentifier[2];

	private RenderTargetIdentifier[] applyPostEffectTargetsTemporal = new RenderTargetIdentifier[2];

	private bool useMRTBlendingFallback;

	private CmdBuffer m_commandBuffer_Parameters;

	private CmdBuffer m_commandBuffer_Occlusion;

	private CmdBuffer m_commandBuffer_Apply;

	private static Mesh m_quadMesh;

	private static Material m_occlusionMat;

	private static Material m_blurMat;

	private static Material m_applyOcclusionMat;

	private RenderTextureFormat m_occlusionRTFormat = RenderTextureFormat.RGHalf;

	private RenderTextureFormat m_accumTemporalRTFormat;

	private RenderTextureFormat m_temporaryEmissionRTFormat = RenderTextureFormat.ARGB2101010;

	private RenderTextureFormat m_motionIntensityRTFormat = RenderTextureFormat.R8;

	private bool m_paramsChanged = true;

	private bool m_clearHistory = true;

	private RenderTexture m_occlusionDepthRT;

	private RenderTexture[] m_temporalAccumRT;

	private RenderTexture m_depthMipmap;

	private uint m_sampleStep;

	private uint m_curTemporalIdx;

	private uint m_prevTemporalIdx;

	private string[] m_tmpMipString;

	private int m_numberMips;

	private readonly RenderTargetIdentifier[] m_applyDeferredTargets = new RenderTargetIdentifier[2]
	{
		BuiltinRenderTextureType.GBuffer0,
		BuiltinRenderTextureType.CameraTarget
	};

	private readonly RenderTargetIdentifier[] m_applyDeferredTargets_Log = new RenderTargetIdentifier[2]
	{
		BuiltinRenderTextureType.GBuffer0,
		BuiltinRenderTextureType.GBuffer3
	};

	private TargetDesc m_target;

	private AmplifyOcclusionViewProjMatrix m_viewProjMatrix = new AmplifyOcclusionViewProjMatrix();

	private bool UsingTemporalFilter
	{
		get
		{
			if (m_sampleStep != 0 && FilterEnabled)
			{
				return m_targetCamera.cameraType != CameraType.SceneView;
			}
			return false;
		}
	}

	private bool UsingMotionVectors
	{
		get
		{
			if (UsingTemporalFilter)
			{
				return ApplyMethod != ApplicationMethod.Deferred;
			}
			return false;
		}
	}

	private void createCommandBuffer(ref CmdBuffer aCmdBuffer, string aCmdBufferName, CameraEvent aCameraEvent)
	{
		if (aCmdBuffer.cmdBuffer != null)
		{
			cleanupCommandBuffer(ref aCmdBuffer);
		}
		aCmdBuffer.cmdBufferName = aCmdBufferName;
		aCmdBuffer.cmdBuffer = new CommandBuffer();
		aCmdBuffer.cmdBuffer.name = aCmdBufferName;
		aCmdBuffer.cmdBufferEvent = aCameraEvent;
		m_targetCamera.AddCommandBuffer(aCameraEvent, aCmdBuffer.cmdBuffer);
	}

	private void cleanupCommandBuffer(ref CmdBuffer aCmdBuffer)
	{
		CommandBuffer[] commandBuffers = m_targetCamera.GetCommandBuffers(aCmdBuffer.cmdBufferEvent);
		for (int i = 0; i < commandBuffers.Length; i++)
		{
			if (commandBuffers[i].name == aCmdBuffer.cmdBufferName)
			{
				m_targetCamera.RemoveCommandBuffer(aCmdBuffer.cmdBufferEvent, commandBuffers[i]);
			}
		}
		aCmdBuffer.cmdBufferName = null;
		aCmdBuffer.cmdBufferEvent = CameraEvent.BeforeDepthTexture;
		aCmdBuffer.cmdBuffer = null;
	}

	private void createQuadMesh()
	{
		if (m_quadMesh == null)
		{
			m_quadMesh = new Mesh();
			m_quadMesh.vertices = new Vector3[4]
			{
				new Vector3(0f, 0f, 0f),
				new Vector3(0f, 1f, 0f),
				new Vector3(1f, 1f, 0f),
				new Vector3(1f, 0f, 0f)
			};
			m_quadMesh.uv = new Vector2[4]
			{
				new Vector2(0f, 0f),
				new Vector2(0f, 1f),
				new Vector2(1f, 1f),
				new Vector2(1f, 0f)
			};
			m_quadMesh.triangles = new int[6] { 0, 1, 2, 0, 2, 3 };
			m_quadMesh.normals = new Vector3[0];
			m_quadMesh.tangents = new Vector4[0];
			m_quadMesh.colors32 = new Color32[0];
			m_quadMesh.colors = new Color[0];
		}
	}

	private void PerformBlit(CommandBuffer cb, Material mat, int pass)
	{
		cb.DrawMesh(m_quadMesh, Matrix4x4.identity, mat, 0, pass);
	}

	private void checkMaterials(bool aThroughErrorMsg)
	{
		if (m_occlusionMat == null)
		{
			m_occlusionMat = AmplifyOcclusionCommon.CreateMaterialWithShaderName("Hidden/Amplify Occlusion/Occlusion", aThroughErrorMsg);
		}
		if (m_blurMat == null)
		{
			m_blurMat = AmplifyOcclusionCommon.CreateMaterialWithShaderName("Hidden/Amplify Occlusion/Blur", aThroughErrorMsg);
		}
		if (m_applyOcclusionMat == null)
		{
			m_applyOcclusionMat = AmplifyOcclusionCommon.CreateMaterialWithShaderName("Hidden/Amplify Occlusion/Apply", aThroughErrorMsg);
			if (m_applyOcclusionMat != null)
			{
				useMRTBlendingFallback = m_applyOcclusionMat.GetTag("MRTBlending", false).ToUpper() != "TRUE";
			}
		}
	}

	private bool checkRenderTextureFormats()
	{
		if (SystemInfo.SupportsRenderTextureFormat(RenderTextureFormat.ARGB32) && SystemInfo.SupportsRenderTextureFormat(RenderTextureFormat.ARGBHalf))
		{
			m_occlusionRTFormat = RenderTextureFormat.RGHalf;
			if (!SystemInfo.SupportsRenderTextureFormat(m_occlusionRTFormat))
			{
				m_occlusionRTFormat = RenderTextureFormat.RGFloat;
				if (!SystemInfo.SupportsRenderTextureFormat(m_occlusionRTFormat))
				{
					m_occlusionRTFormat = RenderTextureFormat.ARGBHalf;
				}
			}
			return true;
		}
		return false;
	}

	private void OnEnable()
	{
		m_myID = m_nextID;
		m_myIDstring = m_myID.ToString();
		m_nextID++;
		if (!checkRenderTextureFormats())
		{
			base.enabled = false;
			return;
		}
		checkMaterials(false);
		createQuadMesh();
	}

	private void Reset()
	{
		if (m_commandBuffer_Parameters.cmdBuffer != null)
		{
			cleanupCommandBuffer(ref m_commandBuffer_Parameters);
		}
		if (m_commandBuffer_Occlusion.cmdBuffer != null)
		{
			cleanupCommandBuffer(ref m_commandBuffer_Occlusion);
		}
		if (m_commandBuffer_Apply.cmdBuffer != null)
		{
			cleanupCommandBuffer(ref m_commandBuffer_Apply);
		}
		AmplifyOcclusionCommon.SafeReleaseRT(ref m_occlusionDepthRT);
		AmplifyOcclusionCommon.SafeReleaseRT(ref m_depthMipmap);
		releaseTemporalRT();
		m_tmpMipString = null;
	}

	private void OnDisable()
	{
		Reset();
	}

	private void releaseTemporalRT()
	{
		if (m_temporalAccumRT != null)
		{
			for (int i = 0; i < m_temporalAccumRT.Length; i++)
			{
				AmplifyOcclusionCommon.SafeReleaseRT(ref m_temporalAccumRT[i]);
			}
		}
		m_temporalAccumRT = null;
	}

	private void ClearHistory(CommandBuffer cb)
	{
		m_clearHistory = false;
		if (m_temporalAccumRT != null && m_occlusionDepthRT != null)
		{
			for (int i = 0; i < m_temporalAccumRT.Length; i++)
			{
				cb.SetRenderTarget(m_temporalAccumRT[i]);
				PerformBlit(cb, m_occlusionMat, 34);
			}
		}
	}

	private void checkParamsChanged()
	{
		bool allowHDR = m_targetCamera.allowHDR;
		bool flag = m_targetCamera.allowMSAA && m_targetCamera.actualRenderingPath != RenderingPath.DeferredLighting && m_targetCamera.actualRenderingPath != RenderingPath.DeferredShading && QualitySettings.antiAliasing >= 1;
		int antiAliasing = ((!flag) ? 1 : QualitySettings.antiAliasing);
		if (m_occlusionDepthRT != null)
		{
			if (m_occlusionDepthRT.width != m_target.width || m_occlusionDepthRT.height != m_target.height || m_prevMSAA != flag || !m_occlusionDepthRT.IsCreated() || (m_temporalAccumRT != null && (!m_temporalAccumRT[0].IsCreated() || !m_temporalAccumRT[1].IsCreated())))
			{
				AmplifyOcclusionCommon.SafeReleaseRT(ref m_occlusionDepthRT);
				AmplifyOcclusionCommon.SafeReleaseRT(ref m_depthMipmap);
				releaseTemporalRT();
				m_paramsChanged = true;
			}
			else if (m_prevFilterEnabled != FilterEnabled)
			{
				releaseTemporalRT();
			}
		}
		if (m_temporalAccumRT != null)
		{
			if (AmplifyOcclusionCommon.IsStereoMultiPassEnabled(m_targetCamera))
			{
				if (m_temporalAccumRT.Length != 4)
				{
					m_temporalAccumRT = null;
				}
			}
			else if (m_temporalAccumRT.Length != 2)
			{
				m_temporalAccumRT = null;
			}
		}
		if (m_occlusionDepthRT == null)
		{
			m_occlusionDepthRT = AmplifyOcclusionCommon.SafeAllocateRT("_AO_OcclusionDepthTexture", m_target.width, m_target.height, m_occlusionRTFormat, RenderTextureReadWrite.Linear, FilterMode.Bilinear);
		}
		if (m_temporalAccumRT == null && FilterEnabled)
		{
			if (AmplifyOcclusionCommon.IsStereoMultiPassEnabled(m_targetCamera))
			{
				m_temporalAccumRT = new RenderTexture[4];
			}
			else
			{
				m_temporalAccumRT = new RenderTexture[2];
			}
			for (int i = 0; i < m_temporalAccumRT.Length; i++)
			{
				m_temporalAccumRT[i] = AmplifyOcclusionCommon.SafeAllocateRT("_AO_TemporalAccum_" + i, m_target.width, m_target.height, m_accumTemporalRTFormat, RenderTextureReadWrite.Linear, FilterMode.Bilinear, antiAliasing);
			}
			m_clearHistory = true;
		}
		if (CacheAware && m_depthMipmap == null)
		{
			m_depthMipmap = AmplifyOcclusionCommon.SafeAllocateRT("_AO_DepthMipmap", m_target.width >> 1, m_target.height >> 1, RenderTextureFormat.RFloat, RenderTextureReadWrite.Linear, FilterMode.Point, 1, true);
			int num = Mathf.Min(m_target.width, m_target.height);
			m_numberMips = (int)(Mathf.Log(num, 2f) + 1f) - 1;
			m_tmpMipString = null;
			m_tmpMipString = new string[m_numberMips];
			for (int j = 0; j < m_numberMips; j++)
			{
				m_tmpMipString[j] = "_AO_TmpMip_" + j;
			}
		}
		else if (!CacheAware && m_depthMipmap != null)
		{
			AmplifyOcclusionCommon.SafeReleaseRT(ref m_depthMipmap);
			m_tmpMipString = null;
		}
		if (m_prevSampleCount != SampleCount || m_prevDownsample != Downsample || m_prevCacheAware != CacheAware || m_prevBlurEnabled != BlurEnabled || ((m_prevBlurPasses != BlurPasses || m_prevBlurRadius != BlurRadius) && BlurEnabled) || m_prevFilterEnabled != FilterEnabled || m_prevHDR != allowHDR || m_prevMSAA != flag)
		{
			m_clearHistory |= m_prevHDR != allowHDR;
			m_clearHistory |= m_prevMSAA != flag;
			m_HDR = allowHDR;
			m_MSAA = flag;
			m_paramsChanged = true;
		}
	}

	private void updateParams()
	{
		m_prevSampleCount = SampleCount;
		m_prevDownsample = Downsample;
		m_prevCacheAware = CacheAware;
		m_prevBlurEnabled = BlurEnabled;
		m_prevBlurPasses = BlurPasses;
		m_prevBlurRadius = BlurRadius;
		m_prevFilterEnabled = FilterEnabled;
		m_prevHDR = m_HDR;
		m_prevMSAA = m_MSAA;
		m_paramsChanged = false;
	}

	private void Update()
	{
		if (m_targetCamera != null)
		{
			if (m_targetCamera.actualRenderingPath != RenderingPath.DeferredShading)
			{
				if (PerPixelNormals != PerPixelNormalSource.None && PerPixelNormals != PerPixelNormalSource.Camera)
				{
					m_paramsChanged = true;
					PerPixelNormals = PerPixelNormalSource.Camera;
				}
				if (ApplyMethod == ApplicationMethod.Deferred)
				{
					m_paramsChanged = true;
					ApplyMethod = ApplicationMethod.PostEffect;
				}
			}
			else if (PerPixelNormals == PerPixelNormalSource.Camera)
			{
				m_paramsChanged = true;
				PerPixelNormals = PerPixelNormalSource.GBuffer;
				Debug.LogWarning("[AmplifyOcclusion] Camera Normals not supported for Deferred Method. Switching to GBuffer Normals.");
			}
			if ((m_targetCamera.depthTextureMode & DepthTextureMode.Depth) == 0)
			{
				m_targetCamera.depthTextureMode |= DepthTextureMode.Depth;
			}
			if (PerPixelNormals == PerPixelNormalSource.Camera && (m_targetCamera.depthTextureMode & DepthTextureMode.DepthNormals) == 0)
			{
				m_targetCamera.depthTextureMode |= DepthTextureMode.DepthNormals;
			}
			if (UsingMotionVectors && (m_targetCamera.depthTextureMode & DepthTextureMode.MotionVectors) == 0)
			{
				m_targetCamera.depthTextureMode |= DepthTextureMode.MotionVectors;
			}
		}
		else
		{
			m_targetCamera = GetComponent<Camera>();
		}
	}

	private void OnPreRender()
	{
		checkMaterials(true);
		if (m_targetCamera != null)
		{
			bool flag = GraphicsSettings.GetShaderMode(BuiltinShaderType.DeferredReflections) != BuiltinShaderMode.Disabled;
			if (m_prevPerPixelNormals != PerPixelNormals || m_prevApplyMethod != ApplyMethod || m_prevDeferredReflections != flag || m_commandBuffer_Parameters.cmdBuffer == null || m_commandBuffer_Occlusion.cmdBuffer == null || m_commandBuffer_Apply.cmdBuffer == null)
			{
				CameraEvent aCameraEvent = CameraEvent.BeforeImageEffectsOpaque;
				if (ApplyMethod == ApplicationMethod.Deferred)
				{
					aCameraEvent = (flag ? CameraEvent.BeforeReflections : CameraEvent.BeforeLighting);
				}
				createCommandBuffer(ref m_commandBuffer_Parameters, "AmplifyOcclusion_Parameters_" + m_myIDstring, aCameraEvent);
				createCommandBuffer(ref m_commandBuffer_Occlusion, "AmplifyOcclusion_Compute_" + m_myIDstring, aCameraEvent);
				createCommandBuffer(ref m_commandBuffer_Apply, "AmplifyOcclusion_Apply_" + m_myIDstring, aCameraEvent);
				m_prevPerPixelNormals = PerPixelNormals;
				m_prevApplyMethod = ApplyMethod;
				m_prevDeferredReflections = flag;
				m_paramsChanged = true;
			}
			if (m_commandBuffer_Parameters.cmdBuffer != null && m_commandBuffer_Occlusion.cmdBuffer != null && m_commandBuffer_Apply.cmdBuffer != null)
			{
				if (AmplifyOcclusionCommon.IsStereoMultiPassEnabled(m_targetCamera))
				{
					uint num = (m_sampleStep >> 1) & 1;
					uint num2 = m_sampleStep & 1;
					m_curTemporalIdx = num2 * 2 + num;
					m_prevTemporalIdx = num2 * 2 + (1 - num);
				}
				else
				{
					m_prevTemporalIdx = 1 - (m_curTemporalIdx = m_sampleStep & 1);
				}
				m_commandBuffer_Parameters.cmdBuffer.Clear();
				UpdateGlobalShaderConstants(m_commandBuffer_Parameters.cmdBuffer);
				UpdateGlobalShaderConstants_Matrices(m_commandBuffer_Parameters.cmdBuffer);
				UpdateGlobalShaderConstants_AmbientOcclusion(m_commandBuffer_Parameters.cmdBuffer);
				checkParamsChanged();
				if (m_paramsChanged)
				{
					m_commandBuffer_Occlusion.cmdBuffer.Clear();
					commandBuffer_FillComputeOcclusion(m_commandBuffer_Occlusion.cmdBuffer);
				}
				m_commandBuffer_Apply.cmdBuffer.Clear();
				if (ApplyMethod == ApplicationMethod.Debug)
				{
					commandBuffer_FillApplyDebug(m_commandBuffer_Apply.cmdBuffer);
				}
				else if (ApplyMethod == ApplicationMethod.PostEffect)
				{
					commandBuffer_FillApplyPostEffect(m_commandBuffer_Apply.cmdBuffer);
				}
				else
				{
					bool logTarget = !m_HDR;
					commandBuffer_FillApplyDeferred(m_commandBuffer_Apply.cmdBuffer, logTarget);
				}
				updateParams();
				m_sampleStep++;
			}
		}
		else
		{
			m_targetCamera = GetComponent<Camera>();
			Update();
		}
	}

	private void OnPostRender()
	{
		if (m_occlusionDepthRT != null)
		{
			m_occlusionDepthRT.MarkRestoreExpected();
		}
		if (m_temporalAccumRT != null)
		{
			RenderTexture[] temporalAccumRT = m_temporalAccumRT;
			for (int i = 0; i < temporalAccumRT.Length; i++)
			{
				temporalAccumRT[i].MarkRestoreExpected();
			}
		}
	}

	private void commandBuffer_FillComputeOcclusion(CommandBuffer cb)
	{
		cb.BeginSample("AO 1 - ComputeOcclusion");
		if (PerPixelNormals == PerPixelNormalSource.GBuffer || PerPixelNormals == PerPixelNormalSource.GBufferOctaEncoded)
		{
			cb.SetGlobalTexture(PropertyID._AO_GBufferNormals, BuiltinRenderTextureType.GBuffer2);
		}
		Vector4 value = new Vector4(m_target.oneOverWidth, m_target.oneOverHeight, m_target.width, m_target.height);
		int num = (int)((int)SampleCount * AmplifyOcclusionCommon.PerPixelNormalSourceCount + PerPixelNormals);
		if (CacheAware)
		{
			num += 16;
			int num2 = 0;
			for (int i = 0; i < m_numberMips; i++)
			{
				int width = m_target.width >> i + 1;
				int height = m_target.height >> i + 1;
				int num3 = AmplifyOcclusionCommon.SafeAllocateTemporaryRT(cb, m_tmpMipString[i], width, height, RenderTextureFormat.RFloat, RenderTextureReadWrite.Linear, FilterMode.Bilinear);
				cb.SetRenderTarget(num3);
				PerformBlit(cb, m_occlusionMat, (i == 0) ? 36 : 35);
				cb.CopyTexture(num3, 0, 0, m_depthMipmap, 0, i);
				if (num2 != 0)
				{
					AmplifyOcclusionCommon.SafeReleaseTemporaryRT(cb, num2);
				}
				num2 = num3;
				cb.SetGlobalTexture(PropertyID._AO_CurrDepthSource, num3);
			}
			AmplifyOcclusionCommon.SafeReleaseTemporaryRT(cb, num2);
			cb.SetGlobalTexture(PropertyID._AO_SourceDepthMipmap, m_depthMipmap);
		}
		if (Downsample)
		{
			int num4 = m_target.width / 2;
			int num5 = m_target.height / 2;
			int num6 = AmplifyOcclusionCommon.SafeAllocateTemporaryRT(cb, "_AO_SmallOcclusionTexture", num4, num5, m_occlusionRTFormat, RenderTextureReadWrite.Linear, FilterMode.Bilinear);
			cb.SetGlobalVector(PropertyID._AO_Source_TexelSize, value);
			cb.SetGlobalVector(PropertyID._AO_Target_TexelSize, new Vector4(1f / ((float)m_target.width / 2f), 1f / ((float)m_target.height / 2f), (float)m_target.width / 2f, (float)m_target.height / 2f));
			cb.SetRenderTarget(num6);
			PerformBlit(cb, m_occlusionMat, num);
			cb.SetRenderTarget((Texture)null);
			cb.EndSample("AO 1 - ComputeOcclusion");
			if (BlurEnabled)
			{
				commandBuffer_Blur(cb, num6, num4, num5);
			}
			cb.BeginSample("AO 2b - Combine");
			cb.SetGlobalTexture(PropertyID._AO_CurrOcclusionDepth, num6);
			cb.SetGlobalVector(PropertyID._AO_Target_TexelSize, value);
			cb.SetRenderTarget(m_occlusionDepthRT);
			PerformBlit(cb, m_occlusionMat, 32);
			AmplifyOcclusionCommon.SafeReleaseTemporaryRT(cb, num6);
			cb.SetRenderTarget((Texture)null);
			cb.EndSample("AO 2b - Combine");
		}
		else
		{
			cb.SetGlobalVector(PropertyID._AO_Source_TexelSize, value);
			cb.SetGlobalVector(PropertyID._AO_Target_TexelSize, value);
			cb.SetRenderTarget(m_occlusionDepthRT);
			PerformBlit(cb, m_occlusionMat, num);
			cb.SetRenderTarget((Texture)null);
			cb.EndSample("AO 1 - ComputeOcclusion");
			if (BlurEnabled)
			{
				commandBuffer_Blur(cb, m_occlusionDepthRT, m_target.width, m_target.height);
			}
		}
	}

	private int commandBuffer_NeighborMotionIntensity(CommandBuffer cb, int aSourceWidth, int aSourceHeight)
	{
		int num = AmplifyOcclusionCommon.SafeAllocateTemporaryRT(cb, "_AO_IntensityTmp", aSourceWidth / 4, aSourceHeight / 4, m_motionIntensityRTFormat, RenderTextureReadWrite.Linear, FilterMode.Bilinear);
		cb.SetRenderTarget(num);
		cb.SetGlobalVector("_AO_Target_TexelSize", new Vector4(1f / ((float)aSourceWidth / 4f), 1f / ((float)aSourceHeight / 4f), (float)aSourceWidth / 4f, (float)aSourceHeight / 4f));
		PerformBlit(cb, m_occlusionMat, 33);
		int num2 = AmplifyOcclusionCommon.SafeAllocateTemporaryRT(cb, "_AO_BlurIntensityTmp", aSourceWidth / 4, aSourceHeight / 4, m_motionIntensityRTFormat, RenderTextureReadWrite.Linear, FilterMode.Bilinear);
		cb.SetGlobalTexture(PropertyID._AO_CurrMotionIntensity, num);
		cb.SetRenderTarget(num2);
		PerformBlit(cb, m_blurMat, 8);
		cb.SetGlobalTexture(PropertyID._AO_CurrMotionIntensity, num2);
		cb.SetRenderTarget(num);
		PerformBlit(cb, m_blurMat, 9);
		AmplifyOcclusionCommon.SafeReleaseTemporaryRT(cb, num2);
		cb.SetGlobalTexture(PropertyID._AO_CurrMotionIntensity, num);
		return num;
	}

	private void commandBuffer_Blur(CommandBuffer cb, RenderTargetIdentifier aSourceRT, int aSourceWidth, int aSourceHeight)
	{
		cb.BeginSample("AO 2 - Blur");
		int num = AmplifyOcclusionCommon.SafeAllocateTemporaryRT(cb, "_AO_BlurTmp", aSourceWidth, aSourceHeight, m_occlusionRTFormat, RenderTextureReadWrite.Linear, FilterMode.Bilinear);
		for (int i = 0; i < BlurPasses; i++)
		{
			cb.SetGlobalTexture(PropertyID._AO_CurrOcclusionDepth, aSourceRT);
			int pass = (BlurRadius - 1) * 2;
			cb.SetRenderTarget(num);
			PerformBlit(cb, m_blurMat, pass);
			cb.SetGlobalTexture(PropertyID._AO_CurrOcclusionDepth, num);
			int pass2 = 1 + (BlurRadius - 1) * 2;
			cb.SetRenderTarget(aSourceRT);
			PerformBlit(cb, m_blurMat, pass2);
		}
		AmplifyOcclusionCommon.SafeReleaseTemporaryRT(cb, num);
		cb.SetRenderTarget((Texture)null);
		cb.EndSample("AO 2 - Blur");
	}

	private int getTemporalPass()
	{
		if (!UsingMotionVectors || m_sampleStep <= 1)
		{
			return 0;
		}
		return 1;
	}

	private void commandBuffer_TemporalFilter(CommandBuffer cb)
	{
		if (m_clearHistory)
		{
			ClearHistory(cb);
		}
		float value = Mathf.Lerp(0.01f, 0.99f, FilterBlending);
		cb.SetGlobalFloat(PropertyID._AO_TemporalCurveAdj, value);
		cb.SetGlobalFloat(PropertyID._AO_TemporalMotionSensibility, FilterResponse * FilterResponse + 0.01f);
		cb.SetGlobalTexture(PropertyID._AO_CurrOcclusionDepth, m_occlusionDepthRT);
		cb.SetGlobalTexture(PropertyID._AO_TemporalAccumm, m_temporalAccumRT[m_prevTemporalIdx]);
	}

	private void commandBuffer_FillApplyDeferred(CommandBuffer cb, bool logTarget)
	{
		cb.BeginSample("AO 3 - ApplyDeferred");
		if (!logTarget)
		{
			if (UsingTemporalFilter)
			{
				commandBuffer_TemporalFilter(cb);
				int id = 0;
				if (UsingMotionVectors)
				{
					id = commandBuffer_NeighborMotionIntensity(cb, m_target.width, m_target.height);
				}
				int num = 0;
				if (useMRTBlendingFallback)
				{
					num = AmplifyOcclusionCommon.SafeAllocateTemporaryRT(cb, "_AO_ApplyOcclusionTexture", m_target.fullWidth, m_target.fullHeight, RenderTextureFormat.ARGB32);
					applyOcclusionTemporal[0] = num;
					applyOcclusionTemporal[1] = new RenderTargetIdentifier(m_temporalAccumRT[m_curTemporalIdx]);
					cb.SetRenderTarget(applyOcclusionTemporal, applyOcclusionTemporal[0]);
					PerformBlit(cb, m_applyOcclusionMat, 10 + getTemporalPass());
				}
				else
				{
					applyDeferredTargetsTemporal[0] = m_applyDeferredTargets[0];
					applyDeferredTargetsTemporal[1] = m_applyDeferredTargets[1];
					applyDeferredTargetsTemporal[2] = new RenderTargetIdentifier(m_temporalAccumRT[m_curTemporalIdx]);
					cb.SetRenderTarget(applyDeferredTargetsTemporal, applyDeferredTargetsTemporal[0]);
					PerformBlit(cb, m_applyOcclusionMat, 4 + getTemporalPass());
				}
				if (useMRTBlendingFallback)
				{
					cb.SetGlobalTexture("_AO_ApplyOcclusionTexture", num);
					applyOcclusionTemporal[0] = m_applyDeferredTargets[0];
					applyOcclusionTemporal[1] = m_applyDeferredTargets[1];
					cb.SetRenderTarget(applyOcclusionTemporal, applyOcclusionTemporal[0]);
					PerformBlit(cb, m_applyOcclusionMat, 13);
					AmplifyOcclusionCommon.SafeReleaseTemporaryRT(cb, num);
				}
				if (UsingMotionVectors)
				{
					AmplifyOcclusionCommon.SafeReleaseTemporaryRT(cb, id);
				}
			}
			else
			{
				cb.SetGlobalTexture(PropertyID._AO_CurrOcclusionDepth, m_occlusionDepthRT);
				cb.SetRenderTarget(m_applyDeferredTargets, m_applyDeferredTargets[0]);
				PerformBlit(cb, m_applyOcclusionMat, 3);
			}
		}
		else
		{
			int num2 = AmplifyOcclusionCommon.SafeAllocateTemporaryRT(cb, "_AO_tmpAlbedo", m_target.fullWidth, m_target.fullHeight, RenderTextureFormat.ARGB32);
			int num3 = AmplifyOcclusionCommon.SafeAllocateTemporaryRT(cb, "_AO_tmpEmission", m_target.fullWidth, m_target.fullHeight, m_temporaryEmissionRTFormat);
			cb.Blit(BuiltinRenderTextureType.GBuffer0, num2);
			cb.Blit(BuiltinRenderTextureType.GBuffer3, num3);
			cb.SetGlobalTexture(PropertyID._AO_GBufferAlbedo, num2);
			cb.SetGlobalTexture(PropertyID._AO_GBufferEmission, num3);
			if (UsingTemporalFilter)
			{
				commandBuffer_TemporalFilter(cb);
				int id2 = 0;
				if (UsingMotionVectors)
				{
					id2 = commandBuffer_NeighborMotionIntensity(cb, m_target.width, m_target.height);
				}
				applyDeferredTargets_Log_Temporal[0] = m_applyDeferredTargets_Log[0];
				applyDeferredTargets_Log_Temporal[1] = m_applyDeferredTargets_Log[1];
				applyDeferredTargets_Log_Temporal[2] = new RenderTargetIdentifier(m_temporalAccumRT[m_curTemporalIdx]);
				cb.SetRenderTarget(applyDeferredTargets_Log_Temporal, applyDeferredTargets_Log_Temporal[0]);
				PerformBlit(cb, m_applyOcclusionMat, 7 + getTemporalPass());
				if (UsingMotionVectors)
				{
					AmplifyOcclusionCommon.SafeReleaseTemporaryRT(cb, id2);
				}
			}
			else
			{
				cb.SetGlobalTexture(PropertyID._AO_CurrOcclusionDepth, m_occlusionDepthRT);
				cb.SetRenderTarget(m_applyDeferredTargets_Log, m_applyDeferredTargets_Log[0]);
				PerformBlit(cb, m_applyOcclusionMat, 6);
			}
			AmplifyOcclusionCommon.SafeReleaseTemporaryRT(cb, num2);
			AmplifyOcclusionCommon.SafeReleaseTemporaryRT(cb, num3);
		}
		cb.SetRenderTarget((Texture)null);
		cb.EndSample("AO 3 - ApplyDeferred");
	}

	private void commandBuffer_FillApplyPostEffect(CommandBuffer cb)
	{
		cb.BeginSample("AO 3 - ApplyPostEffect");
		if (UsingTemporalFilter)
		{
			commandBuffer_TemporalFilter(cb);
			int id = 0;
			if (UsingMotionVectors)
			{
				id = commandBuffer_NeighborMotionIntensity(cb, m_target.width, m_target.height);
			}
			int num = 0;
			if (useMRTBlendingFallback)
			{
				num = AmplifyOcclusionCommon.SafeAllocateTemporaryRT(cb, "_AO_ApplyOcclusionTexture", m_target.fullWidth, m_target.fullHeight, RenderTextureFormat.ARGB32);
				applyPostEffectTargetsTemporal[0] = num;
			}
			else
			{
				applyPostEffectTargetsTemporal[0] = BuiltinRenderTextureType.CameraTarget;
			}
			applyPostEffectTargetsTemporal[1] = new RenderTargetIdentifier(m_temporalAccumRT[m_curTemporalIdx]);
			cb.SetRenderTarget(applyPostEffectTargetsTemporal, applyPostEffectTargetsTemporal[0]);
			PerformBlit(cb, m_applyOcclusionMat, 10 + getTemporalPass());
			if (useMRTBlendingFallback)
			{
				cb.SetGlobalTexture("_AO_ApplyOcclusionTexture", num);
				cb.SetRenderTarget(BuiltinRenderTextureType.CameraTarget);
				PerformBlit(cb, m_applyOcclusionMat, 12);
				AmplifyOcclusionCommon.SafeReleaseTemporaryRT(cb, num);
			}
			if (UsingMotionVectors)
			{
				AmplifyOcclusionCommon.SafeReleaseTemporaryRT(cb, id);
			}
		}
		else
		{
			cb.SetGlobalTexture(PropertyID._AO_CurrOcclusionDepth, m_occlusionDepthRT);
			cb.SetRenderTarget(BuiltinRenderTextureType.CameraTarget);
			PerformBlit(cb, m_applyOcclusionMat, 9);
		}
		cb.SetRenderTarget((Texture)null);
		cb.EndSample("AO 3 - ApplyPostEffect");
	}

	private void commandBuffer_FillApplyDebug(CommandBuffer cb)
	{
		cb.BeginSample("AO 3 - ApplyDebug");
		if (UsingTemporalFilter)
		{
			commandBuffer_TemporalFilter(cb);
			int id = 0;
			if (UsingMotionVectors)
			{
				id = commandBuffer_NeighborMotionIntensity(cb, m_target.width, m_target.height);
			}
			applyDebugTargetsTemporal[0] = BuiltinRenderTextureType.CameraTarget;
			applyDebugTargetsTemporal[1] = new RenderTargetIdentifier(m_temporalAccumRT[m_curTemporalIdx]);
			cb.SetRenderTarget(applyDebugTargetsTemporal, applyDebugTargetsTemporal[0]);
			PerformBlit(cb, m_applyOcclusionMat, 1 + getTemporalPass());
			if (UsingMotionVectors)
			{
				AmplifyOcclusionCommon.SafeReleaseTemporaryRT(cb, id);
			}
		}
		else
		{
			cb.SetGlobalTexture(PropertyID._AO_CurrOcclusionDepth, m_occlusionDepthRT);
			cb.SetRenderTarget(BuiltinRenderTextureType.CameraTarget);
			PerformBlit(cb, m_applyOcclusionMat, 0);
		}
		cb.SetRenderTarget((Texture)null);
		cb.EndSample("AO 3 - ApplyDebug");
	}

	private void UpdateGlobalShaderConstants(CommandBuffer cb)
	{
		AmplifyOcclusionCommon.UpdateGlobalShaderConstants(cb, ref m_target, m_targetCamera, Downsample);
	}

	private void UpdateGlobalShaderConstants_AmbientOcclusion(CommandBuffer cb)
	{
		cb.SetGlobalFloat(PropertyID._AO_Radius, Radius);
		cb.SetGlobalFloat(PropertyID._AO_PowExponent, PowerExponent);
		cb.SetGlobalFloat(PropertyID._AO_Bias, Bias * Bias);
		cb.SetGlobalColor(PropertyID._AO_Levels, new Color(Tint.r, Tint.g, Tint.b, Intensity));
		float num = 1f - Thickness;
		cb.SetGlobalFloat(PropertyID._AO_ThicknessDecay, (1f - num * num) * 0.98f);
		if (BlurEnabled)
		{
			cb.SetGlobalFloat(PropertyID._AO_BlurSharpness, BlurSharpness * 100f);
		}
		if (FadeEnabled)
		{
			FadeStart = Mathf.Max(0f, FadeStart);
			FadeLength = Mathf.Max(0.01f, FadeLength);
			float y = 1f / FadeLength;
			cb.SetGlobalVector(PropertyID._AO_FadeParams, new Vector2(FadeStart, y));
			float num2 = 1f - FadeToThickness;
			cb.SetGlobalVector(PropertyID._AO_FadeValues, new Vector4(FadeToIntensity, FadeToRadius, FadeToPowerExponent, (1f - num2 * num2) * 0.98f));
			cb.SetGlobalColor(PropertyID._AO_FadeToTint, new Color(FadeToTint.r, FadeToTint.g, FadeToTint.b, 0f));
		}
		else
		{
			cb.SetGlobalVector(PropertyID._AO_FadeParams, new Vector2(0f, 0f));
		}
		if (FilterEnabled)
		{
			AmplifyOcclusionCommon.CommandBuffer_TemporalFilterDirectionsOffsets(cb, m_sampleStep);
			return;
		}
		cb.SetGlobalFloat(PropertyID._AO_TemporalDirections, 0f);
		cb.SetGlobalFloat(PropertyID._AO_TemporalOffsets, 0f);
	}

	private void UpdateGlobalShaderConstants_Matrices(CommandBuffer cb)
	{
		m_viewProjMatrix.UpdateGlobalShaderConstants_Matrices(cb, m_targetCamera, UsingTemporalFilter);
	}
}
