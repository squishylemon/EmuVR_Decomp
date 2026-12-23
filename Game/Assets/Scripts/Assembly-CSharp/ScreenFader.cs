using System;
using UnityEngine;

public class ScreenFader : MonoBehaviour
{
	private int wallLayerMask;

	private Material fadeMaterial;

	private int colorID = Shader.PropertyToID("_Color");

	private float fadeDuration = 0.1f;

	private static Color fadeColor = new Color(0f, 0f, 0f, 0f);

	private static bool forceFade = false;

	private void Start()
	{
		if (!PlayerVRSetup.VREnabled)
		{
			base.gameObject.SetActive(false);
		}
		fadeMaterial = new Material(Shader.Find("EmuVR/Screen Fader"));
		wallLayerMask = 1 << LayerMask.NameToLayer("Walls");
	}

	public static void ForceFade()
	{
		forceFade = true;
		fadeColor.a = 1f;
	}

	private void OnEnable()
	{
		Camera.onPostRender = (Camera.CameraCallback)Delegate.Combine(Camera.onPostRender, new Camera.CameraCallback(FadePostRender));
	}

	private void OnDisable()
	{
		Camera.onPostRender = (Camera.CameraCallback)Delegate.Remove(Camera.onPostRender, new Camera.CameraCallback(FadePostRender));
	}

	private void FadePostRender(Camera camera)
	{
		if (!(fadeColor.a <= 0f) && !(camera != PlayerVRSetup.PlayerCameraRenderer))
		{
			GL.PushMatrix();
			GL.LoadOrtho();
			fadeMaterial.SetColor(colorID, fadeColor);
			fadeMaterial.SetPass(0);
			GL.Begin(7);
			GL.Vertex3(-1f, -1f, 0f);
			GL.Vertex3(1f, -1f, 0f);
			GL.Vertex3(1f, 1f, 0f);
			GL.Vertex3(-1f, 1f, 0f);
			GL.End();
			GL.PopMatrix();
		}
	}

	private void Update()
	{
		if (forceFade || Physics.CheckSphere(base.transform.position, base.transform.lossyScale.z * 0.13f, wallLayerMask, QueryTriggerInteraction.Ignore))
		{
			if (fadeColor.a < 1f)
			{
				fadeColor.a += Time.deltaTime / fadeDuration;
			}
			else if (fadeColor.a > 1f)
			{
				fadeColor.a = 1f;
			}
		}
		else if (fadeColor.a > 0f)
		{
			fadeColor.a -= Time.deltaTime / fadeDuration;
		}
		else if (fadeColor.a < 0f)
		{
			fadeColor.a = 0f;
		}
		if (forceFade)
		{
			forceFade = false;
		}
	}
}
