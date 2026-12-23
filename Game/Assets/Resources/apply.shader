// Reconstructed from the original D3D11 bytecode in the Unity 2018 build of the game.
Shader "Hidden/Amplify Occlusion/Apply"
{
	Properties
	{
	}
	SubShader
	{
		Tags { "MRTBlending"="true" }
		Pass
		{
			ZTest Always
			ZWrite Off
			Cull Off
			CGPROGRAM
			#pragma vertex vert
			#pragma fragment frag
			#pragma target 4.0
			#pragma only_renderers d3d11

			Texture2D _AO_CurrOcclusionDepth; SamplerState sampler_AO_CurrOcclusionDepth;
			float2 _AO_FadeParams;
			float4 _AO_FadeValues;
			float _AO_PowExponent;
			float4 _AO_Levels;
			float4 _AO_FadeToTint;

			struct appdata
			{
				float4 POSITION0 : POSITION0;
				float4 TEXCOORD0 : TEXCOORD0;
			};
			struct v2f
			{
				float4 SV_POSITION : SV_POSITION;
				float2 TEXCOORD0 : TEXCOORD0;
			};
			v2f vert(appdata i)
			{
					float4 v0 = i.POSITION0;
					float4 v1 = i.TEXCOORD0;
					float4 o0 = 0;
					float4 o1 = 0;
					float4 r0 = 0;
					o0.xy = v0.xy * (float2)2.0 + (float2)-1.0;
					o0.zw = float2(0, 1.0);
					r0.xy = v0.xy * (float2)2.0 + (float2)-1.0;
					r0.y = r0.y * _ProjectionParams.x;
					r0.xz = r0.xy * (float2)0.5;
					o1.xy = r0.xz + (float2)0.5;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xy;
					return o;
			}

			void frag(v2f i, out float4 o0 : SV_Target0)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xy = i.TEXCOORD0;
					o0 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0;
					r0.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, v1.xy).xyzw;
					r0.x = max(r0.x, 0);
					r0.y = r0.y + -_AO_FadeParams.x;
					r0.y = max(r0.y, 0);
					r0.y = saturate(r0.y * _AO_FadeParams.y);
					r0.x = log2(r0.x);
					r0.z = _AO_FadeValues.z + -_AO_PowExponent.x;
					r0.z = r0.y * r0.z + _AO_PowExponent.x;
					r0.x = r0.x * r0.z;
					r0.x = exp2(r0.x);
					r1.xyz = -_AO_Levels.xyz + _AO_FadeToTint.xyz;
					r1.xyz = r0.yyy * r1.xyz + _AO_Levels.xyz;
					r2.xyz = -r1.xyz + (float3)1.0;
					r0.xzw = r0.xxx * r2.xyz + r1.xyz;
					r0.xzw = r0.xzw + (float3)-1.0;
					r1.x = _AO_FadeValues.x + -_AO_Levels.w;
					r0.y = r0.y * r1.x + _AO_Levels.w;
					o0.xyz = r0.yyy * r0.xzw + (float3)1.0;
					o0.w = 1.0;
			}
			ENDCG
		}
		Pass
		{
			ZTest Always
			ZWrite Off
			Cull Off
			CGPROGRAM
			#pragma vertex vert
			#pragma fragment frag
			#pragma target 4.0
			#pragma only_renderers d3d11

			Texture2D _AO_CurrOcclusionDepth; SamplerState sampler_AO_CurrOcclusionDepth;
			Texture2D _AO_TemporalAccumm; SamplerState sampler_AO_TemporalAccumm;
			float4x4 _AO_InvViewProjMatrixLeft;
			float4x4 _AO_PrevViewProjMatrixLeft;
			float _AO_TemporalMotionSensibility;
			float2 _AO_FadeParams;
			float4 _AO_FadeValues;
			float _AO_Radius;
			float _AO_HalfProjScale;
			float4 _AO_TemporalAccumm_TexelSize;
			float _AO_TemporalDirections;
			float4 _AO_CurrOcclusionDepth_TexelSize;
			float _AO_TemporalCurveAdj;
			float _AO_PowExponent;
			float4 _AO_Levels;
			float4 _AO_FadeToTint;

			struct appdata
			{
				float4 POSITION0 : POSITION0;
				float4 TEXCOORD0 : TEXCOORD0;
			};
			struct v2f
			{
				float4 SV_POSITION : SV_POSITION;
				float2 TEXCOORD0 : TEXCOORD0;
			};
			v2f vert(appdata i)
			{
					float4 v0 = i.POSITION0;
					float4 v1 = i.TEXCOORD0;
					float4 o0 = 0;
					float4 o1 = 0;
					float4 r0 = 0;
					o0.xy = v0.xy * (float2)2.0 + (float2)-1.0;
					o0.zw = float2(0, 1.0);
					r0.xy = v0.xy * (float2)2.0 + (float2)-1.0;
					r0.y = r0.y * _ProjectionParams.x;
					r0.xz = r0.xy * (float2)0.5;
					o1.xy = r0.xz + (float2)0.5;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xy;
					return o;
			}

			void frag(v2f i, out float4 o0 : SV_Target0, out float4 o1 : SV_Target1)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xy = i.TEXCOORD0;
					o0 = 0;
					o1 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0, r7 = 0, r8 = 0, r9 = 0;
					r0.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, v1.xy).xyzw;
					r0.z = asfloat((uint)((r0.y) < (65504.0)) * 0xffffffffu);
					if (asuint(r0.z) != 0u)
					{
						r0.z = r0.y * _ZBufferParams.z;
						r0.w = -r0.y * _ZBufferParams.w + 1.0;
						r0.z = r0.w / r0.z;
						r0.w = -r0.z + 1.0;
						r1.xy = v1.xy * (float2)2.0 + (float2)-1.0;
						r0.w = -r0.w + 1.0;
						r2.xyzw = r1.yyyy * transpose(_AO_InvViewProjMatrixLeft)[1].xyzw;
						r1.xyzw = transpose(_AO_InvViewProjMatrixLeft)[0].xyzw * r1.xxxx + r2.xyzw;
						r1.xyzw = transpose(_AO_InvViewProjMatrixLeft)[2].xyzw * r0.wwww + r1.xyzw;
						r1.xyzw = r1.xyzw + transpose(_AO_InvViewProjMatrixLeft)[3].xyzw;
						r1.xyzw = r1.xyzw / r1.wwww;
						r2.xyz = r1.yyy * transpose(_AO_PrevViewProjMatrixLeft)[1].xyw;
						r2.xyz = transpose(_AO_PrevViewProjMatrixLeft)[0].xyw * r1.xxx + r2.xyz;
						r1.xyz = transpose(_AO_PrevViewProjMatrixLeft)[2].xyw * r1.zzz + r2.xyz;
						r1.xyz = transpose(_AO_PrevViewProjMatrixLeft)[3].xyw * r1.www + r1.xyz;
						r1.xy = r1.xy / r1.zz;
						r1.xy = r1.xy * (float2)0.5 + (float2)0.5;
						r2.xy = asfloat((uint2)((r1.xy) < ((float2)0)) * 0xffffffffu);
						r0.w = asfloat(asuint(r2.y) | asuint(r2.x));
						r2.xy = asfloat((uint2)(((float2)1.0) < (r1.xy)) * 0xffffffffu);
						r0.w = asfloat(asuint(r0.w) | asuint(r2.x));
						r0.w = asfloat(asuint(r2.y) | asuint(r0.w));
						if (asuint(r0.w) == 0u)
						{
							r2.xy = -r1.xy + v1.xy;
							r0.w = asfloat((uint)((0) < (_ProjectionParams.x)) * 0xffffffffu);
							r1.w = -r1.y + 1.0;
							r1.z = (asuint(r0.w) != 0u) ? r1.w : r1.y;
							r1.xyzw = _AO_TemporalAccumm.Sample(sampler_AO_TemporalAccumm, r1.xz).xyzw;
							r1.y = dot(r1.yz, float2(1.0, 0.003921569));
							r3.xyz = _AO_TemporalMotionSensibility.xxx * float3(0.5, 2e+01, 1e+03) + float3(0.5, 1.0, 2e+02);
							r1.z = r0.y * r3.y;
							r1.y = r0.z + -r1.y;
							r1.y = saturate(r1.z * abs(r1.y) + -0.02);
							r1.z = r0.y + -_AO_FadeParams.x;
							r1.z = max(r1.z, 0);
							r1.z = saturate(r1.z * _AO_FadeParams.y);
							r2.z = _AO_FadeValues.y + -_AO_Radius.x;
							r1.z = r1.z * r2.z + _AO_Radius.x;
							r1.z = r1.z * 0.5;
							r1.z = r1.z * _AO_HalfProjScale.x;
							r1.z = r1.z / r0.y;
							r1.z = min(r1.z, 512.0);
							r1.z = max(r1.z, 2.0);
							r2.zw = v1.xy * _AO_TemporalAccumm_TexelSize.zw;
							r3.yw = asfloat((int2)(r2.zw));
							r3.y = asfloat(-asint(r3.y) + asint(r3.w));
							r3.y = asfloat(asuint(r3.y) & 0x00000003u);
							r3.y = (float)asint(r3.y);
							r1.z = r1.z * r3.y;
							r2.zw = trunc(r2.zw);
							r2.z = dot(r2.zw, float2(0.06711056, 0.00583715));
							r2.z = frac(r2.z);
							r2.z = r2.z * 52.982918;
							r2.z = frac(r2.z);
							r2.z = r2.z + _AO_TemporalDirections.x;
							r2.z = r2.z * 3.1415927;
							float4 sc61 = 0; sc61.x = sin(r2.z);
							r5.x = cos(r2.z);
							r4.x = sc61.x;
							r1.z = r1.z * 0.25 + 2.0;
							r5.y = r4.x;
							r2.zw = r1.zz * r5.xy;
							r4.xy = -r2.zw * _AO_TemporalAccumm_TexelSize.xy + v1.xy;
							r1.z = -r4.y + 1.0;
							r4.z = (asuint(r0.w) != 0u) ? r1.z : r4.y;
							r4.xyzw = _AO_TemporalAccumm.Sample(sampler_AO_TemporalAccumm, r4.xz).xyzw;
							r4.xy = r2.zw * _AO_TemporalAccumm_TexelSize.xy + v1.xy;
							r1.z = -r4.y + 1.0;
							r4.z = (asuint(r0.w) != 0u) ? r1.z : r4.y;
							r5.xyzw = _AO_TemporalAccumm.Sample(sampler_AO_TemporalAccumm, r4.xz).xyzw;
							r0.w = min(r4.w, r5.w);
							r0.w = min(r0.w, r1.w);
							r3.x = saturate(r3.x);
							r0.w = -r1.w + r0.w;
							r0.w = r3.x * r0.w + r1.w;
							r4.xyzw = _AO_CurrOcclusionDepth_TexelSize.xyxy * float4(0, -1.0, -1.0, 0) + v1.xyxy;
							r5.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, r4.xy).xyzw;
							r4.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, r4.zw).xyzw;
							r6.xyzw = _AO_CurrOcclusionDepth_TexelSize.xyxy * float4(1.0, 0, 0, 1.0) + v1.xyxy;
							r7.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, r6.xy).xyzw;
							r6.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, r6.zw).yzwx;
							r8.x = r5.y;
							r8.y = r4.y;
							r8.z = r7.y;
							r8.w = r6.x;
							r9.xyzw = -r8.xyzw * _ZBufferParams.wwww + (float4)1.0;
							r8.xyzw = r8.xyzw * _ZBufferParams.zzzz;
							r8.xyzw = r9.xyzw / r8.xyzw;
							r8.xyzw = -r0.zzzz + r8.xyzw;
							r3.xyzw = abs(r8.xyzw) * r3.zzzz + (float4)0.1;
							r3.xyzw = (float4)1.0 / r3.xyzw;
							r3.xyzw = saturate(r3.xyzw);
							r3.xyzw = r3.xyzw * r3.xyzw;
							r6.x = r5.x;
							r6.y = r4.x;
							r6.z = r7.x;
							r4.xyzw = -r0.xxxx + r6.xyzw;
							r3.xyzw = r3.xyzw * r4.xyzw + r0.xxxx;
							r1.z = dot((float4)1.0, r3.xyzw);
							r3.xyzw = r3.xyzw * r3.xyzw;
							r1.w = dot((float4)1.0, r3.xyzw);
							r2.z = r1.z * 0.25;
							r2.w = r2.z * r2.z;
							r1.w = r1.w * 0.25 + -r2.w;
							r1.w = max(r1.w, 0);
							r1.xw = sqrt(r1.xw);
							r2.w = -_AO_TemporalMotionSensibility.x + 1.5;
							r2.w = r2.w * 7.0;
							r1.w = r1.w * r2.w;
							r2.w = -r1.y + 1.0;
							r1.w = r1.w * r2.w;
							r1.w = r0.w * r1.w;
							r1.w = max(r1.w, 0);
							r1.z = r1.z * 0.25 + -r1.w;
							r1.z = max(r1.z, 0);
							r1.w = r1.w * 0.75 + r2.z;
							r1.w = min(r1.w, 1.0);
							r2.z = -r1.z + r1.x;
							r3.x = -r1.w + r1.x;
							r2.z = max(abs(r2.z), abs(r3.x));
							r2.z = saturate(r2.z * 3.5 + -0.03);
							r1.z = max(r1.z, r1.x);
							r1.z = min(r1.w, r1.z);
							r1.w = -r1.z + r1.x;
							r1.z = r2.z * r1.w + r1.z;
							r1.w = saturate(r0.w + 0.16666667);
							r2.z = r2.w * r2.w;
							r1.w = min(r1.w, r2.z);
							r2.xy = r2.xy * _AO_CurrOcclusionDepth_TexelSize.zw;
							r2.x = dot(r2.xy, r2.xy);
							r2.x = r2.x * 0.0005;
							r2.x = saturate(r2.x * _AO_TemporalMotionSensibility.x);
							r2.x = -r2.x + 1.0;
							r0.w = r0.w * r2.x + -r1.y;
							r0.w = max(r0.w, 0);
							r0.w = min(r0.w, 0.96);
							r1.y = -r1.z + r1.x;
							r1.y = _AO_TemporalCurveAdj.x * r1.y + r1.z;
							r1.y = -r0.x + r1.y;
							r0.w = r0.w * r1.y + r0.x;
							r1.x = -r1.x + r0.w;
							r1.y = _AO_TemporalMotionSensibility.x + 0.3;
							r1.x = saturate(r1.y * abs(r1.x));
							r1.y = -r0.w + r0.x;
							r0.x = r1.x * r1.y + r0.w;
							r0.w = r1.x * r1.x;
							r0.w = min(r0.w, 0.14285715);
							r0.w = -r0.w + r1.w;
							r1.z = max(r0.w, 0);
							r0.w = r0.x;
						}
						else
						{
							r0.w = r0.x;
							r1.z = 0;
						}
						r0.x = r0.x * r0.x;
						r1.x = min(r0.x, 1.0);
						r0.xz = r0.zz * float2(1.0, 255.0);
						r0.xz = frac(r0.xz);
						r1.y = -r0.z * 0.003921569 + r0.x;
						r0.x = r0.y + -_AO_FadeParams.x;
						r0.x = max(r0.x, 0);
						r0.x = saturate(r0.x * _AO_FadeParams.y);
						r0.y = _AO_FadeValues.z + -_AO_PowExponent.x;
						r0.y = r0.x * r0.y + _AO_PowExponent.x;
						r0.w = max(r0.w, 0);
						r0.w = log2(r0.w);
						r0.y = r0.w * r0.y;
						r2.w = exp2(r0.y);
						r3.xyz = -_AO_Levels.xyz + _AO_FadeToTint.xyz;
						r3.xyz = r0.xxx * r3.xyz + _AO_Levels.xyz;
						r4.xyz = -r3.xyz + (float3)1.0;
						r2.xyz = r2.www * r4.xyz + r3.xyz;
						r0.y = _AO_FadeValues.x + -_AO_Levels.w;
						r0.x = r0.x * r0.y + _AO_Levels.w;
						r2.xyzw = r2.xyzw + (float4)-1.0;
						o0.xyzw = r0.xxxx * r2.xyzw + (float4)1.0;
						r1.w = r0.z;
						o1.xyzw = r1.xywz;
					}
					else
					{
						o0.xyzw = (float4)1.0;
						o1.xyzw = (float4)1.0;
					}
			}
			ENDCG
		}
		Pass
		{
			ZTest Always
			ZWrite Off
			Cull Off
			CGPROGRAM
			#pragma vertex vert
			#pragma fragment frag
			#pragma target 4.0
			#pragma only_renderers d3d11

			Texture2D _AO_CurrOcclusionDepth; SamplerState sampler_AO_CurrOcclusionDepth;
			Texture2D _CameraMotionVectorsTexture; SamplerState sampler_CameraMotionVectorsTexture;
			Texture2D _AO_CurrMotionIntensity; SamplerState sampler_AO_CurrMotionIntensity;
			Texture2D _AO_TemporalAccumm; SamplerState sampler_AO_TemporalAccumm;
			float _AO_TemporalMotionSensibility;
			float4 _AO_CurrOcclusionDepth_TexelSize;
			float _AO_TemporalCurveAdj;
			float2 _AO_FadeParams;
			float4 _AO_FadeValues;
			float _AO_PowExponent;
			float4 _AO_Levels;
			float4 _AO_FadeToTint;

			struct appdata
			{
				float4 POSITION0 : POSITION0;
				float4 TEXCOORD0 : TEXCOORD0;
			};
			struct v2f
			{
				float4 SV_POSITION : SV_POSITION;
				float2 TEXCOORD0 : TEXCOORD0;
			};
			v2f vert(appdata i)
			{
					float4 v0 = i.POSITION0;
					float4 v1 = i.TEXCOORD0;
					float4 o0 = 0;
					float4 o1 = 0;
					float4 r0 = 0;
					o0.xy = v0.xy * (float2)2.0 + (float2)-1.0;
					o0.zw = float2(0, 1.0);
					r0.xy = v0.xy * (float2)2.0 + (float2)-1.0;
					r0.y = r0.y * _ProjectionParams.x;
					r0.xz = r0.xy * (float2)0.5;
					o1.xy = r0.xz + (float2)0.5;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xy;
					return o;
			}

			void frag(v2f i, out float4 o0 : SV_Target0, out float4 o1 : SV_Target1)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xy = i.TEXCOORD0;
					o0 = 0;
					o1 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0, r7 = 0, r8 = 0, r9 = 0;
					r0.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, v1.xy).xyzw;
					r0.z = asfloat((uint)((r0.y) < (65504.0)) * 0xffffffffu);
					if (asuint(r0.z) != 0u)
					{
						r0.z = r0.y * _ZBufferParams.z;
						r0.w = -r0.y * _ZBufferParams.w + 1.0;
						r0.z = r0.w / r0.z;
						r1.xyzw = _CameraMotionVectorsTexture.Sample(sampler_CameraMotionVectorsTexture, v1.xy).xyzw;
						r2.xy = -r1.xy + v1.xy;
						r1.zw = asfloat((uint2)((r2.xy) < ((float2)0)) * 0xffffffffu);
						r0.w = asfloat(asuint(r1.w) | asuint(r1.z));
						r1.zw = asfloat((uint2)(((float2)1.0) < (r2.xy)) * 0xffffffffu);
						r0.w = asfloat(asuint(r0.w) | asuint(r1.z));
						r0.w = asfloat(asuint(r1.w) | asuint(r0.w));
						if (asuint(r0.w) == 0u)
						{
							r3.xyzw = _AO_CurrMotionIntensity.Sample(sampler_AO_CurrMotionIntensity, v1.xy).xyzw;
							r0.w = asfloat((uint)((0) < (_ProjectionParams.x)) * 0xffffffffu);
							r1.z = -r2.y + 1.0;
							r2.z = (asuint(r0.w) != 0u) ? r1.z : r2.y;
							r2.xyzw = _AO_TemporalAccumm.Sample(sampler_AO_TemporalAccumm, r2.xz).xyzw;
							r0.w = sqrt(r2.x);
							r1.z = dot(r2.yz, float2(1.0, 0.003921569));
							r2.xy = _AO_TemporalMotionSensibility.xx * float2(2e+01, 1e+03) + float2(1.0, 2e+02);
							r1.w = r0.y * r2.x;
							r1.z = r0.z + -r1.z;
							r1.z = saturate(r1.w * abs(r1.z) + -0.02);
							r4.xyzw = _AO_CurrOcclusionDepth_TexelSize.xyxy * float4(0, -1.0, -1.0, 0) + v1.xyxy;
							r5.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, r4.xy).xyzw;
							r4.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, r4.zw).xyzw;
							r6.xyzw = _AO_CurrOcclusionDepth_TexelSize.xyxy * float4(1.0, 0, 0, 1.0) + v1.xyxy;
							r7.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, r6.xy).xyzw;
							r6.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, r6.zw).yzwx;
							r8.x = r5.y;
							r8.y = r4.y;
							r8.z = r7.y;
							r8.w = r6.x;
							r9.xyzw = -r8.xyzw * _ZBufferParams.wwww + (float4)1.0;
							r8.xyzw = r8.xyzw * _ZBufferParams.zzzz;
							r8.xyzw = r9.xyzw / r8.xyzw;
							r8.xyzw = -r0.zzzz + r8.xyzw;
							r8.xyzw = abs(r8.xyzw) * r2.yyyy + (float4)0.1;
							r8.xyzw = (float4)1.0 / r8.xyzw;
							r8.xyzw = saturate(r8.xyzw);
							r8.xyzw = r8.xyzw * r8.xyzw;
							r6.x = r5.x;
							r6.y = r4.x;
							r6.z = r7.x;
							r4.xyzw = -r0.xxxx + r6.xyzw;
							r4.xyzw = r8.xyzw * r4.xyzw + r0.xxxx;
							r1.w = dot((float4)1.0, r4.xyzw);
							r4.xyzw = r4.xyzw * r4.xyzw;
							r2.x = dot((float4)1.0, r4.xyzw);
							r2.y = r1.w * 0.25;
							r2.z = r2.y * r2.y;
							r2.x = r2.x * 0.25 + -r2.z;
							r2.x = max(r2.x, 0);
							r2.x = sqrt(r2.x);
							r2.z = -_AO_TemporalMotionSensibility.x + 1.5;
							r2.z = r2.z * 7.0;
							r2.x = r2.x * r2.z;
							r2.z = -r3.x + 1.0;
							r2.x = r2.z * r2.x;
							r3.y = -r1.z + 1.0;
							r2.x = r2.x * r3.y;
							r2.x = r2.w * r2.x;
							r2.x = max(r2.x, 0);
							r1.w = r1.w * 0.25 + -r2.x;
							r1.w = max(r1.w, 0);
							r2.x = r2.x * 0.75 + r2.y;
							r2.x = min(r2.x, 1.0);
							r2.y = r0.w + -r1.w;
							r3.z = r0.w + -r2.x;
							r2.y = max(abs(r2.y), abs(r3.z));
							r2.y = saturate(r2.y * 3.5 + -0.03);
							r1.w = max(r0.w, r1.w);
							r1.w = min(r2.x, r1.w);
							r2.x = r0.w + -r1.w;
							r1.w = r2.y * r2.x + r1.w;
							r2.x = saturate(r2.w + 0.16666667);
							r2.y = r3.y * r3.y;
							r2.x = min(r2.y, r2.x);
							r2.x = min(r2.z, r2.x);
							r1.xy = r1.xy * _AO_CurrOcclusionDepth_TexelSize.zw;
							r1.x = dot(r1.xy, r1.xy);
							r1.x = r1.x * 0.0005;
							r1.x = saturate(r1.x * _AO_TemporalMotionSensibility.x);
							r1.x = max(r1.x, r3.x);
							r1.x = min(r1.x, 1.0);
							r1.x = -r1.x + 1.0;
							r1.x = r2.w * r1.x + -r1.z;
							r1.x = max(r1.x, 0);
							r1.x = min(r1.x, 0.96);
							r1.y = r0.w + -r1.w;
							r1.y = _AO_TemporalCurveAdj.x * r1.y + r1.w;
							r1.y = -r0.x + r1.y;
							r1.x = r1.x * r1.y + r0.x;
							r0.w = -r0.w + r1.x;
							r1.y = _AO_TemporalMotionSensibility.x + 0.3;
							r0.w = saturate(abs(r0.w) * r1.y);
							r1.y = r0.x + -r1.x;
							r0.x = r0.w * r1.y + r1.x;
							r0.w = r0.w * r0.w;
							r0.w = min(r0.w, 0.14285715);
							r0.w = -r0.w + r2.x;
							r1.z = max(r0.w, 0);
							r0.w = r0.x;
						}
						else
						{
							r0.w = r0.x;
							r1.z = 0;
						}
						r0.x = r0.x * r0.x;
						r1.x = min(r0.x, 1.0);
						r0.xz = r0.zz * float2(1.0, 255.0);
						r0.xz = frac(r0.xz);
						r1.y = -r0.z * 0.003921569 + r0.x;
						r0.x = r0.y + -_AO_FadeParams.x;
						r0.x = max(r0.x, 0);
						r0.x = saturate(r0.x * _AO_FadeParams.y);
						r0.y = _AO_FadeValues.z + -_AO_PowExponent.x;
						r0.y = r0.x * r0.y + _AO_PowExponent.x;
						r0.w = max(r0.w, 0);
						r0.w = log2(r0.w);
						r0.y = r0.w * r0.y;
						r2.w = exp2(r0.y);
						r3.xyz = -_AO_Levels.xyz + _AO_FadeToTint.xyz;
						r3.xyz = r0.xxx * r3.xyz + _AO_Levels.xyz;
						r4.xyz = -r3.xyz + (float3)1.0;
						r2.xyz = r2.www * r4.xyz + r3.xyz;
						r0.y = _AO_FadeValues.x + -_AO_Levels.w;
						r0.x = r0.x * r0.y + _AO_Levels.w;
						r2.xyzw = r2.xyzw + (float4)-1.0;
						o0.xyzw = r0.xxxx * r2.xyzw + (float4)1.0;
						r1.w = r0.z;
						o1.xyzw = r1.xywz;
					}
					else
					{
						o0.xyzw = (float4)1.0;
						o1.xyzw = (float4)1.0;
					}
			}
			ENDCG
		}
		Pass
		{
			Blend DstColor Zero, DstAlpha Zero
			ZTest Always
			ZWrite Off
			Cull Off
			CGPROGRAM
			#pragma vertex vert
			#pragma fragment frag
			#pragma target 4.0
			#pragma only_renderers d3d11

			Texture2D _AO_CurrOcclusionDepth; SamplerState sampler_AO_CurrOcclusionDepth;
			float2 _AO_FadeParams;
			float4 _AO_FadeValues;
			float _AO_PowExponent;
			float4 _AO_Levels;
			float4 _AO_FadeToTint;

			struct appdata
			{
				float4 POSITION0 : POSITION0;
				float4 TEXCOORD0 : TEXCOORD0;
			};
			struct v2f
			{
				float4 SV_POSITION : SV_POSITION;
				float2 TEXCOORD0 : TEXCOORD0;
			};
			v2f vert(appdata i)
			{
					float4 v0 = i.POSITION0;
					float4 v1 = i.TEXCOORD0;
					float4 o0 = 0;
					float4 o1 = 0;
					float4 r0 = 0;
					o0.xy = v0.xy * (float2)2.0 + (float2)-1.0;
					o0.zw = float2(0, 1.0);
					r0.xy = v0.xy * (float2)2.0 + (float2)-1.0;
					r0.y = r0.y * _ProjectionParams.x;
					r0.xz = r0.xy * (float2)0.5;
					o1.xy = r0.xz + (float2)0.5;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xy;
					return o;
			}

			void frag(v2f i, out float4 o0 : SV_Target0, out float4 o1 : SV_Target1)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xy = i.TEXCOORD0;
					o0 = 0;
					o1 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0;
					r0.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, v1.xy).xyzw;
					r0.x = max(r0.x, 0);
					r0.y = r0.y + -_AO_FadeParams.x;
					r0.y = max(r0.y, 0);
					r0.y = saturate(r0.y * _AO_FadeParams.y);
					r0.x = log2(r0.x);
					r0.z = _AO_FadeValues.z + -_AO_PowExponent.x;
					r0.z = r0.y * r0.z + _AO_PowExponent.x;
					r0.x = r0.x * r0.z;
					r1.w = exp2(r0.x);
					r0.xzw = -_AO_Levels.xyz + _AO_FadeToTint.xyz;
					r0.xzw = r0.yyy * r0.xzw + _AO_Levels.xyz;
					r2.xyz = -r0.xzw + (float3)1.0;
					r1.xyz = r1.www * r2.xyz + r0.xzw;
					r1.xyzw = r1.xyzw + (float4)-1.0;
					r0.x = _AO_FadeValues.x + -_AO_Levels.w;
					r0.x = r0.y * r0.x + _AO_Levels.w;
					r0.xyzw = r0.xxxx * r1.xyzw + (float4)1.0;
					o0.w = r0.w;
					o1.xyz = r0.xyz;
					o0.xyz = (float3)1.0;
					o1.w = 1.0;
			}
			ENDCG
		}
		Pass
		{
			Blend DstColor Zero, DstAlpha Zero
			ZTest Always
			ZWrite Off
			Cull Off
			CGPROGRAM
			#pragma vertex vert
			#pragma fragment frag
			#pragma target 4.0
			#pragma only_renderers d3d11

			Texture2D _AO_CurrOcclusionDepth; SamplerState sampler_AO_CurrOcclusionDepth;
			Texture2D _AO_TemporalAccumm; SamplerState sampler_AO_TemporalAccumm;
			float4x4 _AO_InvViewProjMatrixLeft;
			float4x4 _AO_PrevViewProjMatrixLeft;
			float _AO_TemporalMotionSensibility;
			float2 _AO_FadeParams;
			float4 _AO_FadeValues;
			float _AO_Radius;
			float _AO_HalfProjScale;
			float4 _AO_TemporalAccumm_TexelSize;
			float _AO_TemporalDirections;
			float4 _AO_CurrOcclusionDepth_TexelSize;
			float _AO_TemporalCurveAdj;
			float _AO_PowExponent;
			float4 _AO_Levels;
			float4 _AO_FadeToTint;

			struct appdata
			{
				float4 POSITION0 : POSITION0;
				float4 TEXCOORD0 : TEXCOORD0;
			};
			struct v2f
			{
				float4 SV_POSITION : SV_POSITION;
				float2 TEXCOORD0 : TEXCOORD0;
			};
			v2f vert(appdata i)
			{
					float4 v0 = i.POSITION0;
					float4 v1 = i.TEXCOORD0;
					float4 o0 = 0;
					float4 o1 = 0;
					float4 r0 = 0;
					o0.xy = v0.xy * (float2)2.0 + (float2)-1.0;
					o0.zw = float2(0, 1.0);
					r0.xy = v0.xy * (float2)2.0 + (float2)-1.0;
					r0.y = r0.y * _ProjectionParams.x;
					r0.xz = r0.xy * (float2)0.5;
					o1.xy = r0.xz + (float2)0.5;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xy;
					return o;
			}

			void frag(v2f i, out float4 o0 : SV_Target0, out float4 o1 : SV_Target1, out float4 o2 : SV_Target2)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xy = i.TEXCOORD0;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0, r7 = 0, r8 = 0, r9 = 0;
					r0.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, v1.xy).xyzw;
					r0.z = asfloat((uint)((r0.y) < (65504.0)) * 0xffffffffu);
					if (asuint(r0.z) != 0u)
					{
						r0.z = r0.y * _ZBufferParams.z;
						r0.w = -r0.y * _ZBufferParams.w + 1.0;
						r0.z = r0.w / r0.z;
						r0.w = -r0.z + 1.0;
						r1.xy = v1.xy * (float2)2.0 + (float2)-1.0;
						r0.w = -r0.w + 1.0;
						r2.xyzw = r1.yyyy * transpose(_AO_InvViewProjMatrixLeft)[1].xyzw;
						r1.xyzw = transpose(_AO_InvViewProjMatrixLeft)[0].xyzw * r1.xxxx + r2.xyzw;
						r1.xyzw = transpose(_AO_InvViewProjMatrixLeft)[2].xyzw * r0.wwww + r1.xyzw;
						r1.xyzw = r1.xyzw + transpose(_AO_InvViewProjMatrixLeft)[3].xyzw;
						r1.xyzw = r1.xyzw / r1.wwww;
						r2.xyz = r1.yyy * transpose(_AO_PrevViewProjMatrixLeft)[1].xyw;
						r2.xyz = transpose(_AO_PrevViewProjMatrixLeft)[0].xyw * r1.xxx + r2.xyz;
						r1.xyz = transpose(_AO_PrevViewProjMatrixLeft)[2].xyw * r1.zzz + r2.xyz;
						r1.xyz = transpose(_AO_PrevViewProjMatrixLeft)[3].xyw * r1.www + r1.xyz;
						r1.xy = r1.xy / r1.zz;
						r1.xy = r1.xy * (float2)0.5 + (float2)0.5;
						r2.xy = asfloat((uint2)((r1.xy) < ((float2)0)) * 0xffffffffu);
						r0.w = asfloat(asuint(r2.y) | asuint(r2.x));
						r2.xy = asfloat((uint2)(((float2)1.0) < (r1.xy)) * 0xffffffffu);
						r0.w = asfloat(asuint(r0.w) | asuint(r2.x));
						r0.w = asfloat(asuint(r2.y) | asuint(r0.w));
						if (asuint(r0.w) == 0u)
						{
							r2.xy = -r1.xy + v1.xy;
							r0.w = asfloat((uint)((0) < (_ProjectionParams.x)) * 0xffffffffu);
							r1.w = -r1.y + 1.0;
							r1.z = (asuint(r0.w) != 0u) ? r1.w : r1.y;
							r1.xyzw = _AO_TemporalAccumm.Sample(sampler_AO_TemporalAccumm, r1.xz).xyzw;
							r1.y = dot(r1.yz, float2(1.0, 0.003921569));
							r3.xyz = _AO_TemporalMotionSensibility.xxx * float3(0.5, 2e+01, 1e+03) + float3(0.5, 1.0, 2e+02);
							r1.z = r0.y * r3.y;
							r1.y = r0.z + -r1.y;
							r1.y = saturate(r1.z * abs(r1.y) + -0.02);
							r1.z = r0.y + -_AO_FadeParams.x;
							r1.z = max(r1.z, 0);
							r1.z = saturate(r1.z * _AO_FadeParams.y);
							r2.z = _AO_FadeValues.y + -_AO_Radius.x;
							r1.z = r1.z * r2.z + _AO_Radius.x;
							r1.z = r1.z * _AO_HalfProjScale.x;
							r1.z = r1.z * 0.5;
							r1.z = r1.z / r0.y;
							r1.z = min(r1.z, 512.0);
							r1.z = max(r1.z, 2.0);
							r2.zw = v1.xy * _AO_TemporalAccumm_TexelSize.zw;
							r3.yw = asfloat((int2)(r2.zw));
							r3.y = asfloat(-asint(r3.y) + asint(r3.w));
							r3.y = asfloat(asuint(r3.y) & 0x00000003u);
							r3.y = (float)asint(r3.y);
							r1.z = r1.z * r3.y;
							r2.zw = trunc(r2.zw);
							r2.z = dot(r2.zw, float2(0.06711056, 0.00583715));
							r2.z = frac(r2.z);
							r2.z = r2.z * 52.982918;
							r2.z = frac(r2.z);
							r2.z = r2.z + _AO_TemporalDirections.x;
							r2.z = r2.z * 3.1415927;
							float4 sc61 = 0; sc61.x = sin(r2.z);
							r5.x = cos(r2.z);
							r4.x = sc61.x;
							r1.z = r1.z * 0.25 + 2.0;
							r5.y = r4.x;
							r2.zw = r1.zz * r5.xy;
							r4.xy = -r2.zw * _AO_TemporalAccumm_TexelSize.xy + v1.xy;
							r1.z = -r4.y + 1.0;
							r4.z = (asuint(r0.w) != 0u) ? r1.z : r4.y;
							r4.xyzw = _AO_TemporalAccumm.Sample(sampler_AO_TemporalAccumm, r4.xz).xyzw;
							r4.xy = r2.zw * _AO_TemporalAccumm_TexelSize.xy + v1.xy;
							r1.z = -r4.y + 1.0;
							r4.z = (asuint(r0.w) != 0u) ? r1.z : r4.y;
							r5.xyzw = _AO_TemporalAccumm.Sample(sampler_AO_TemporalAccumm, r4.xz).xyzw;
							r0.w = min(r4.w, r5.w);
							r0.w = min(r0.w, r1.w);
							r3.x = saturate(r3.x);
							r0.w = -r1.w + r0.w;
							r0.w = r3.x * r0.w + r1.w;
							r4.xyzw = _AO_CurrOcclusionDepth_TexelSize.xyxy * float4(0, -1.0, -1.0, 0) + v1.xyxy;
							r5.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, r4.xy).xyzw;
							r4.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, r4.zw).xyzw;
							r6.xyzw = _AO_CurrOcclusionDepth_TexelSize.xyxy * float4(1.0, 0, 0, 1.0) + v1.xyxy;
							r7.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, r6.xy).xyzw;
							r6.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, r6.zw).yzwx;
							r8.x = r5.y;
							r8.y = r4.y;
							r8.z = r7.y;
							r8.w = r6.x;
							r9.xyzw = -r8.xyzw * _ZBufferParams.wwww + (float4)1.0;
							r8.xyzw = r8.xyzw * _ZBufferParams.zzzz;
							r8.xyzw = r9.xyzw / r8.xyzw;
							r8.xyzw = -r0.zzzz + r8.xyzw;
							r3.xyzw = abs(r8.xyzw) * r3.zzzz + (float4)0.1;
							r3.xyzw = (float4)1.0 / r3.xyzw;
							r3.xyzw = saturate(r3.xyzw);
							r3.xyzw = r3.xyzw * r3.xyzw;
							r6.x = r5.x;
							r6.y = r4.x;
							r6.z = r7.x;
							r4.xyzw = -r0.xxxx + r6.xyzw;
							r3.xyzw = r3.xyzw * r4.xyzw + r0.xxxx;
							r1.z = dot((float4)1.0, r3.xyzw);
							r3.xyzw = r3.xyzw * r3.xyzw;
							r1.w = dot((float4)1.0, r3.xyzw);
							r2.z = r1.z * 0.25;
							r2.w = r2.z * r2.z;
							r1.w = r1.w * 0.25 + -r2.w;
							r1.w = max(r1.w, 0);
							r1.xw = sqrt(r1.xw);
							r2.w = -_AO_TemporalMotionSensibility.x + 1.5;
							r2.w = r2.w * 7.0;
							r1.w = r1.w * r2.w;
							r2.w = -r1.y + 1.0;
							r1.w = r1.w * r2.w;
							r1.w = r0.w * r1.w;
							r1.w = max(r1.w, 0);
							r1.z = r1.z * 0.25 + -r1.w;
							r1.z = max(r1.z, 0);
							r1.w = r1.w * 0.75 + r2.z;
							r1.w = min(r1.w, 1.0);
							r2.z = -r1.z + r1.x;
							r3.x = -r1.w + r1.x;
							r2.z = max(abs(r2.z), abs(r3.x));
							r2.z = saturate(r2.z * 3.5 + -0.03);
							r1.z = max(r1.z, r1.x);
							r1.z = min(r1.w, r1.z);
							r1.w = -r1.z + r1.x;
							r1.z = r2.z * r1.w + r1.z;
							r1.w = saturate(r0.w + 0.16666667);
							r2.z = r2.w * r2.w;
							r1.w = min(r1.w, r2.z);
							r2.xy = r2.xy * _AO_CurrOcclusionDepth_TexelSize.zw;
							r2.x = dot(r2.xy, r2.xy);
							r2.x = r2.x * 0.0005;
							r2.x = saturate(r2.x * _AO_TemporalMotionSensibility.x);
							r2.x = -r2.x + 1.0;
							r0.w = r0.w * r2.x + -r1.y;
							r0.w = max(r0.w, 0);
							r0.w = min(r0.w, 0.96);
							r1.y = -r1.z + r1.x;
							r1.y = _AO_TemporalCurveAdj.x * r1.y + r1.z;
							r1.y = -r0.x + r1.y;
							r0.w = r0.w * r1.y + r0.x;
							r1.x = -r1.x + r0.w;
							r1.y = _AO_TemporalMotionSensibility.x + 0.3;
							r1.x = saturate(r1.y * abs(r1.x));
							r1.y = -r0.w + r0.x;
							r0.x = r1.x * r1.y + r0.w;
							r0.w = r1.x * r1.x;
							r0.w = min(r0.w, 0.14285715);
							r0.w = -r0.w + r1.w;
							r1.z = max(r0.w, 0);
							r0.w = r0.x;
						}
						else
						{
							r0.w = r0.x;
							r1.z = 0;
						}
						r0.x = r0.x * r0.x;
						r1.x = min(r0.x, 1.0);
						r0.xz = r0.zz * float2(1.0, 255.0);
						r0.xz = frac(r0.xz);
						r1.y = -r0.z * 0.003921569 + r0.x;
						r0.x = r0.y + -_AO_FadeParams.x;
						r0.x = max(r0.x, 0);
						r0.x = saturate(r0.x * _AO_FadeParams.y);
						r0.y = _AO_FadeValues.z + -_AO_PowExponent.x;
						r0.y = r0.x * r0.y + _AO_PowExponent.x;
						r0.w = max(r0.w, 0);
						r0.w = log2(r0.w);
						r0.y = r0.w * r0.y;
						r2.w = exp2(r0.y);
						r3.xyz = -_AO_Levels.xyz + _AO_FadeToTint.xyz;
						r3.xyz = r0.xxx * r3.xyz + _AO_Levels.xyz;
						r4.xyz = -r3.xyz + (float3)1.0;
						r2.xyz = r2.www * r4.xyz + r3.xyz;
						r0.y = _AO_FadeValues.x + -_AO_Levels.w;
						r0.x = r0.x * r0.y + _AO_Levels.w;
						r2.xyzw = r2.xyzw + (float4)-1.0;
						r2.xyzw = r0.xxxx * r2.xyzw + (float4)1.0;
						r0.x = r2.w;
						r1.w = r0.z;
						o2.xyzw = r1.xywz;
					}
					else
					{
						r0.x = 1.0;
						r2.xyz = (float3)1.0;
						o2.xyzw = (float4)1.0;
					}
					r0.y = 1.0;
					o0.xyzw = r0.yyyx;
					o1.xyz = r2.xyz;
					o1.w = 1.0;
			}
			ENDCG
		}
		Pass
		{
			Blend DstColor Zero, DstAlpha Zero
			ZTest Always
			ZWrite Off
			Cull Off
			CGPROGRAM
			#pragma vertex vert
			#pragma fragment frag
			#pragma target 4.0
			#pragma only_renderers d3d11

			Texture2D _AO_CurrOcclusionDepth; SamplerState sampler_AO_CurrOcclusionDepth;
			Texture2D _CameraMotionVectorsTexture; SamplerState sampler_CameraMotionVectorsTexture;
			Texture2D _AO_CurrMotionIntensity; SamplerState sampler_AO_CurrMotionIntensity;
			Texture2D _AO_TemporalAccumm; SamplerState sampler_AO_TemporalAccumm;
			float _AO_TemporalMotionSensibility;
			float4 _AO_CurrOcclusionDepth_TexelSize;
			float _AO_TemporalCurveAdj;
			float2 _AO_FadeParams;
			float4 _AO_FadeValues;
			float _AO_PowExponent;
			float4 _AO_Levels;
			float4 _AO_FadeToTint;

			struct appdata
			{
				float4 POSITION0 : POSITION0;
				float4 TEXCOORD0 : TEXCOORD0;
			};
			struct v2f
			{
				float4 SV_POSITION : SV_POSITION;
				float2 TEXCOORD0 : TEXCOORD0;
			};
			v2f vert(appdata i)
			{
					float4 v0 = i.POSITION0;
					float4 v1 = i.TEXCOORD0;
					float4 o0 = 0;
					float4 o1 = 0;
					float4 r0 = 0;
					o0.xy = v0.xy * (float2)2.0 + (float2)-1.0;
					o0.zw = float2(0, 1.0);
					r0.xy = v0.xy * (float2)2.0 + (float2)-1.0;
					r0.y = r0.y * _ProjectionParams.x;
					r0.xz = r0.xy * (float2)0.5;
					o1.xy = r0.xz + (float2)0.5;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xy;
					return o;
			}

			void frag(v2f i, out float4 o0 : SV_Target0, out float4 o1 : SV_Target1, out float4 o2 : SV_Target2)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xy = i.TEXCOORD0;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0, r7 = 0, r8 = 0, r9 = 0;
					r0.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, v1.xy).xyzw;
					r0.z = asfloat((uint)((r0.y) < (65504.0)) * 0xffffffffu);
					if (asuint(r0.z) != 0u)
					{
						r0.z = r0.y * _ZBufferParams.z;
						r0.w = -r0.y * _ZBufferParams.w + 1.0;
						r0.z = r0.w / r0.z;
						r1.xyzw = _CameraMotionVectorsTexture.Sample(sampler_CameraMotionVectorsTexture, v1.xy).xyzw;
						r2.xy = -r1.xy + v1.xy;
						r1.zw = asfloat((uint2)((r2.xy) < ((float2)0)) * 0xffffffffu);
						r0.w = asfloat(asuint(r1.w) | asuint(r1.z));
						r1.zw = asfloat((uint2)(((float2)1.0) < (r2.xy)) * 0xffffffffu);
						r0.w = asfloat(asuint(r0.w) | asuint(r1.z));
						r0.w = asfloat(asuint(r1.w) | asuint(r0.w));
						if (asuint(r0.w) == 0u)
						{
							r3.xyzw = _AO_CurrMotionIntensity.Sample(sampler_AO_CurrMotionIntensity, v1.xy).xyzw;
							r0.w = asfloat((uint)((0) < (_ProjectionParams.x)) * 0xffffffffu);
							r1.z = -r2.y + 1.0;
							r2.z = (asuint(r0.w) != 0u) ? r1.z : r2.y;
							r2.xyzw = _AO_TemporalAccumm.Sample(sampler_AO_TemporalAccumm, r2.xz).xyzw;
							r0.w = sqrt(r2.x);
							r1.z = dot(r2.yz, float2(1.0, 0.003921569));
							r2.xy = _AO_TemporalMotionSensibility.xx * float2(2e+01, 1e+03) + float2(1.0, 2e+02);
							r1.w = r0.y * r2.x;
							r1.z = r0.z + -r1.z;
							r1.z = saturate(r1.w * abs(r1.z) + -0.02);
							r4.xyzw = _AO_CurrOcclusionDepth_TexelSize.xyxy * float4(0, -1.0, -1.0, 0) + v1.xyxy;
							r5.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, r4.xy).xyzw;
							r4.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, r4.zw).xyzw;
							r6.xyzw = _AO_CurrOcclusionDepth_TexelSize.xyxy * float4(1.0, 0, 0, 1.0) + v1.xyxy;
							r7.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, r6.xy).xyzw;
							r6.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, r6.zw).yzwx;
							r8.x = r5.y;
							r8.y = r4.y;
							r8.z = r7.y;
							r8.w = r6.x;
							r9.xyzw = -r8.xyzw * _ZBufferParams.wwww + (float4)1.0;
							r8.xyzw = r8.xyzw * _ZBufferParams.zzzz;
							r8.xyzw = r9.xyzw / r8.xyzw;
							r8.xyzw = -r0.zzzz + r8.xyzw;
							r8.xyzw = abs(r8.xyzw) * r2.yyyy + (float4)0.1;
							r8.xyzw = (float4)1.0 / r8.xyzw;
							r8.xyzw = saturate(r8.xyzw);
							r8.xyzw = r8.xyzw * r8.xyzw;
							r6.x = r5.x;
							r6.y = r4.x;
							r6.z = r7.x;
							r4.xyzw = -r0.xxxx + r6.xyzw;
							r4.xyzw = r8.xyzw * r4.xyzw + r0.xxxx;
							r1.w = dot((float4)1.0, r4.xyzw);
							r4.xyzw = r4.xyzw * r4.xyzw;
							r2.x = dot((float4)1.0, r4.xyzw);
							r2.y = r1.w * 0.25;
							r2.z = r2.y * r2.y;
							r2.x = r2.x * 0.25 + -r2.z;
							r2.x = max(r2.x, 0);
							r2.x = sqrt(r2.x);
							r2.z = -_AO_TemporalMotionSensibility.x + 1.5;
							r2.z = r2.z * 7.0;
							r2.x = r2.x * r2.z;
							r2.z = -r3.x + 1.0;
							r2.x = r2.z * r2.x;
							r3.y = -r1.z + 1.0;
							r2.x = r2.x * r3.y;
							r2.x = r2.w * r2.x;
							r2.x = max(r2.x, 0);
							r1.w = r1.w * 0.25 + -r2.x;
							r1.w = max(r1.w, 0);
							r2.x = r2.x * 0.75 + r2.y;
							r2.x = min(r2.x, 1.0);
							r2.y = r0.w + -r1.w;
							r3.z = r0.w + -r2.x;
							r2.y = max(abs(r2.y), abs(r3.z));
							r2.y = saturate(r2.y * 3.5 + -0.03);
							r1.w = max(r0.w, r1.w);
							r1.w = min(r2.x, r1.w);
							r2.x = r0.w + -r1.w;
							r1.w = r2.y * r2.x + r1.w;
							r2.x = saturate(r2.w + 0.16666667);
							r2.y = r3.y * r3.y;
							r2.x = min(r2.y, r2.x);
							r2.x = min(r2.z, r2.x);
							r1.xy = r1.xy * _AO_CurrOcclusionDepth_TexelSize.zw;
							r1.x = dot(r1.xy, r1.xy);
							r1.x = r1.x * 0.0005;
							r1.x = saturate(r1.x * _AO_TemporalMotionSensibility.x);
							r1.x = max(r1.x, r3.x);
							r1.x = min(r1.x, 1.0);
							r1.x = -r1.x + 1.0;
							r1.x = r2.w * r1.x + -r1.z;
							r1.x = max(r1.x, 0);
							r1.x = min(r1.x, 0.96);
							r1.y = r0.w + -r1.w;
							r1.y = _AO_TemporalCurveAdj.x * r1.y + r1.w;
							r1.y = -r0.x + r1.y;
							r1.x = r1.x * r1.y + r0.x;
							r0.w = -r0.w + r1.x;
							r1.y = _AO_TemporalMotionSensibility.x + 0.3;
							r0.w = saturate(abs(r0.w) * r1.y);
							r1.y = r0.x + -r1.x;
							r0.x = r0.w * r1.y + r1.x;
							r0.w = r0.w * r0.w;
							r0.w = min(r0.w, 0.14285715);
							r0.w = -r0.w + r2.x;
							r1.z = max(r0.w, 0);
							r0.w = r0.x;
						}
						else
						{
							r0.w = r0.x;
							r1.z = 0;
						}
						r0.x = r0.x * r0.x;
						r1.x = min(r0.x, 1.0);
						r0.xz = r0.zz * float2(1.0, 255.0);
						r0.xz = frac(r0.xz);
						r1.y = -r0.z * 0.003921569 + r0.x;
						r0.x = r0.y + -_AO_FadeParams.x;
						r0.x = max(r0.x, 0);
						r0.x = saturate(r0.x * _AO_FadeParams.y);
						r0.y = _AO_FadeValues.z + -_AO_PowExponent.x;
						r0.y = r0.x * r0.y + _AO_PowExponent.x;
						r0.w = max(r0.w, 0);
						r0.w = log2(r0.w);
						r0.y = r0.w * r0.y;
						r2.w = exp2(r0.y);
						r3.xyz = -_AO_Levels.xyz + _AO_FadeToTint.xyz;
						r3.xyz = r0.xxx * r3.xyz + _AO_Levels.xyz;
						r4.xyz = -r3.xyz + (float3)1.0;
						r2.xyz = r2.www * r4.xyz + r3.xyz;
						r0.y = _AO_FadeValues.x + -_AO_Levels.w;
						r0.x = r0.x * r0.y + _AO_Levels.w;
						r2.xyzw = r2.xyzw + (float4)-1.0;
						r2.xyzw = r0.xxxx * r2.xyzw + (float4)1.0;
						r0.x = r2.w;
						r1.w = r0.z;
						o2.xyzw = r1.xywz;
					}
					else
					{
						r0.x = 1.0;
						r2.xyz = (float3)1.0;
						o2.xyzw = (float4)1.0;
					}
					r0.y = 1.0;
					o0.xyzw = r0.yyyx;
					o1.xyz = r2.xyz;
					o1.w = 1.0;
			}
			ENDCG
		}
		Pass
		{
			ZTest Always
			ZWrite Off
			Cull Off
			CGPROGRAM
			#pragma vertex vert
			#pragma fragment frag
			#pragma target 4.0
			#pragma only_renderers d3d11

			Texture2D _AO_CurrOcclusionDepth; SamplerState sampler_AO_CurrOcclusionDepth;
			Texture2D _AO_GBufferEmission; SamplerState sampler_AO_GBufferEmission;
			Texture2D _AO_GBufferAlbedo; SamplerState sampler_AO_GBufferAlbedo;
			float2 _AO_FadeParams;
			float4 _AO_FadeValues;
			float _AO_PowExponent;
			float4 _AO_Levels;
			float4 _AO_FadeToTint;

			struct appdata
			{
				float4 POSITION0 : POSITION0;
				float4 TEXCOORD0 : TEXCOORD0;
			};
			struct v2f
			{
				float4 SV_POSITION : SV_POSITION;
				float2 TEXCOORD0 : TEXCOORD0;
			};
			v2f vert(appdata i)
			{
					float4 v0 = i.POSITION0;
					float4 v1 = i.TEXCOORD0;
					float4 o0 = 0;
					float4 o1 = 0;
					float4 r0 = 0;
					o0.xy = v0.xy * (float2)2.0 + (float2)-1.0;
					o0.zw = float2(0, 1.0);
					r0.xy = v0.xy * (float2)2.0 + (float2)-1.0;
					r0.y = r0.y * _ProjectionParams.x;
					r0.xz = r0.xy * (float2)0.5;
					o1.xy = r0.xz + (float2)0.5;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xy;
					return o;
			}

			void frag(v2f i, out float4 o0 : SV_Target0, out float4 o1 : SV_Target1)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xy = i.TEXCOORD0;
					o0 = 0;
					o1 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0;
					r0.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, v1.xy).xyzw;
					r0.x = max(r0.x, 0);
					r0.y = r0.y + -_AO_FadeParams.x;
					r0.y = max(r0.y, 0);
					r0.y = saturate(r0.y * _AO_FadeParams.y);
					r0.x = log2(r0.x);
					r0.z = _AO_FadeValues.z + -_AO_PowExponent.x;
					r0.z = r0.y * r0.z + _AO_PowExponent.x;
					r0.x = r0.x * r0.z;
					r1.w = exp2(r0.x);
					r0.xzw = -_AO_Levels.xyz + _AO_FadeToTint.xyz;
					r0.xzw = r0.yyy * r0.xzw + _AO_Levels.xyz;
					r2.xyz = -r0.xzw + (float3)1.0;
					r1.xyz = r1.www * r2.xyz + r0.xzw;
					r1.xyzw = r1.xyzw + (float4)-1.0;
					r0.x = _AO_FadeValues.x + -_AO_Levels.w;
					r0.x = r0.y * r0.x + _AO_Levels.w;
					r0.xyzw = r0.xxxx * r1.xyzw + (float4)1.0;
					r1.xyzw = _AO_GBufferAlbedo.Sample(sampler_AO_GBufferAlbedo, v1.xy).xyzw;
					o0.w = r0.w * r1.w;
					o0.xyz = r1.xyz;
					r1.xyzw = _AO_GBufferEmission.Sample(sampler_AO_GBufferEmission, v1.xy).xyzw;
					r1.xyz = log2(r1.xyz);
					o1.w = r1.w;
					r0.xyz = r0.xyz * -r1.xyz;
					o1.xyz = exp2(-r0.xyz);
			}
			ENDCG
		}
		Pass
		{
			ZTest Always
			ZWrite Off
			Cull Off
			CGPROGRAM
			#pragma vertex vert
			#pragma fragment frag
			#pragma target 4.0
			#pragma only_renderers d3d11

			Texture2D _AO_CurrOcclusionDepth; SamplerState sampler_AO_CurrOcclusionDepth;
			Texture2D _AO_TemporalAccumm; SamplerState sampler_AO_TemporalAccumm;
			Texture2D _AO_GBufferEmission; SamplerState sampler_AO_GBufferEmission;
			Texture2D _AO_GBufferAlbedo; SamplerState sampler_AO_GBufferAlbedo;
			float4x4 _AO_InvViewProjMatrixLeft;
			float4x4 _AO_PrevViewProjMatrixLeft;
			float _AO_TemporalMotionSensibility;
			float2 _AO_FadeParams;
			float4 _AO_FadeValues;
			float _AO_Radius;
			float _AO_HalfProjScale;
			float4 _AO_TemporalAccumm_TexelSize;
			float _AO_TemporalDirections;
			float4 _AO_CurrOcclusionDepth_TexelSize;
			float _AO_TemporalCurveAdj;
			float _AO_PowExponent;
			float4 _AO_Levels;
			float4 _AO_FadeToTint;

			struct appdata
			{
				float4 POSITION0 : POSITION0;
				float4 TEXCOORD0 : TEXCOORD0;
			};
			struct v2f
			{
				float4 SV_POSITION : SV_POSITION;
				float2 TEXCOORD0 : TEXCOORD0;
			};
			v2f vert(appdata i)
			{
					float4 v0 = i.POSITION0;
					float4 v1 = i.TEXCOORD0;
					float4 o0 = 0;
					float4 o1 = 0;
					float4 r0 = 0;
					o0.xy = v0.xy * (float2)2.0 + (float2)-1.0;
					o0.zw = float2(0, 1.0);
					r0.xy = v0.xy * (float2)2.0 + (float2)-1.0;
					r0.y = r0.y * _ProjectionParams.x;
					r0.xz = r0.xy * (float2)0.5;
					o1.xy = r0.xz + (float2)0.5;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xy;
					return o;
			}

			void frag(v2f i, out float4 o0 : SV_Target0, out float4 o1 : SV_Target1, out float4 o2 : SV_Target2)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xy = i.TEXCOORD0;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0, r7 = 0, r8 = 0, r9 = 0;
					r0.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, v1.xy).xyzw;
					r0.z = asfloat((uint)((r0.y) < (65504.0)) * 0xffffffffu);
					if (asuint(r0.z) != 0u)
					{
						r0.z = r0.y * _ZBufferParams.z;
						r0.w = -r0.y * _ZBufferParams.w + 1.0;
						r0.z = r0.w / r0.z;
						r0.w = -r0.z + 1.0;
						r1.xy = v1.xy * (float2)2.0 + (float2)-1.0;
						r0.w = -r0.w + 1.0;
						r2.xyzw = r1.yyyy * transpose(_AO_InvViewProjMatrixLeft)[1].xyzw;
						r1.xyzw = transpose(_AO_InvViewProjMatrixLeft)[0].xyzw * r1.xxxx + r2.xyzw;
						r1.xyzw = transpose(_AO_InvViewProjMatrixLeft)[2].xyzw * r0.wwww + r1.xyzw;
						r1.xyzw = r1.xyzw + transpose(_AO_InvViewProjMatrixLeft)[3].xyzw;
						r1.xyzw = r1.xyzw / r1.wwww;
						r2.xyz = r1.yyy * transpose(_AO_PrevViewProjMatrixLeft)[1].xyw;
						r2.xyz = transpose(_AO_PrevViewProjMatrixLeft)[0].xyw * r1.xxx + r2.xyz;
						r1.xyz = transpose(_AO_PrevViewProjMatrixLeft)[2].xyw * r1.zzz + r2.xyz;
						r1.xyz = transpose(_AO_PrevViewProjMatrixLeft)[3].xyw * r1.www + r1.xyz;
						r1.xy = r1.xy / r1.zz;
						r1.xy = r1.xy * (float2)0.5 + (float2)0.5;
						r2.xy = asfloat((uint2)((r1.xy) < ((float2)0)) * 0xffffffffu);
						r0.w = asfloat(asuint(r2.y) | asuint(r2.x));
						r2.xy = asfloat((uint2)(((float2)1.0) < (r1.xy)) * 0xffffffffu);
						r0.w = asfloat(asuint(r0.w) | asuint(r2.x));
						r0.w = asfloat(asuint(r2.y) | asuint(r0.w));
						if (asuint(r0.w) == 0u)
						{
							r2.xy = -r1.xy + v1.xy;
							r0.w = asfloat((uint)((0) < (_ProjectionParams.x)) * 0xffffffffu);
							r1.w = -r1.y + 1.0;
							r1.z = (asuint(r0.w) != 0u) ? r1.w : r1.y;
							r1.xyzw = _AO_TemporalAccumm.Sample(sampler_AO_TemporalAccumm, r1.xz).xyzw;
							r1.y = dot(r1.yz, float2(1.0, 0.003921569));
							r3.xyz = _AO_TemporalMotionSensibility.xxx * float3(0.5, 2e+01, 1e+03) + float3(0.5, 1.0, 2e+02);
							r1.z = r0.y * r3.y;
							r1.y = r0.z + -r1.y;
							r1.y = saturate(r1.z * abs(r1.y) + -0.02);
							r1.z = r0.y + -_AO_FadeParams.x;
							r1.z = max(r1.z, 0);
							r1.z = saturate(r1.z * _AO_FadeParams.y);
							r2.z = _AO_FadeValues.y + -_AO_Radius.x;
							r1.z = r1.z * r2.z + _AO_Radius.x;
							r1.z = r1.z * _AO_HalfProjScale.x;
							r1.z = r1.z * 0.5;
							r1.z = r1.z / r0.y;
							r1.z = min(r1.z, 512.0);
							r1.z = max(r1.z, 2.0);
							r2.zw = v1.xy * _AO_TemporalAccumm_TexelSize.zw;
							r3.yw = asfloat((int2)(r2.zw));
							r3.y = asfloat(-asint(r3.y) + asint(r3.w));
							r3.y = asfloat(asuint(r3.y) & 0x00000003u);
							r3.y = (float)asint(r3.y);
							r1.z = r1.z * r3.y;
							r2.zw = trunc(r2.zw);
							r2.z = dot(r2.zw, float2(0.06711056, 0.00583715));
							r2.z = frac(r2.z);
							r2.z = r2.z * 52.982918;
							r2.z = frac(r2.z);
							r2.z = r2.z + _AO_TemporalDirections.x;
							r2.z = r2.z * 3.1415927;
							float4 sc61 = 0; sc61.x = sin(r2.z);
							r5.x = cos(r2.z);
							r4.x = sc61.x;
							r1.z = r1.z * 0.25 + 2.0;
							r5.y = r4.x;
							r2.zw = r1.zz * r5.xy;
							r4.xy = -r2.zw * _AO_TemporalAccumm_TexelSize.xy + v1.xy;
							r1.z = -r4.y + 1.0;
							r4.z = (asuint(r0.w) != 0u) ? r1.z : r4.y;
							r4.xyzw = _AO_TemporalAccumm.Sample(sampler_AO_TemporalAccumm, r4.xz).xyzw;
							r4.xy = r2.zw * _AO_TemporalAccumm_TexelSize.xy + v1.xy;
							r1.z = -r4.y + 1.0;
							r4.z = (asuint(r0.w) != 0u) ? r1.z : r4.y;
							r5.xyzw = _AO_TemporalAccumm.Sample(sampler_AO_TemporalAccumm, r4.xz).xyzw;
							r0.w = min(r4.w, r5.w);
							r0.w = min(r0.w, r1.w);
							r3.x = saturate(r3.x);
							r0.w = -r1.w + r0.w;
							r0.w = r3.x * r0.w + r1.w;
							r4.xyzw = _AO_CurrOcclusionDepth_TexelSize.xyxy * float4(0, -1.0, -1.0, 0) + v1.xyxy;
							r5.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, r4.xy).xyzw;
							r4.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, r4.zw).xyzw;
							r6.xyzw = _AO_CurrOcclusionDepth_TexelSize.xyxy * float4(1.0, 0, 0, 1.0) + v1.xyxy;
							r7.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, r6.xy).xyzw;
							r6.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, r6.zw).yzwx;
							r8.x = r5.y;
							r8.y = r4.y;
							r8.z = r7.y;
							r8.w = r6.x;
							r9.xyzw = -r8.xyzw * _ZBufferParams.wwww + (float4)1.0;
							r8.xyzw = r8.xyzw * _ZBufferParams.zzzz;
							r8.xyzw = r9.xyzw / r8.xyzw;
							r8.xyzw = -r0.zzzz + r8.xyzw;
							r3.xyzw = abs(r8.xyzw) * r3.zzzz + (float4)0.1;
							r3.xyzw = (float4)1.0 / r3.xyzw;
							r3.xyzw = saturate(r3.xyzw);
							r3.xyzw = r3.xyzw * r3.xyzw;
							r6.x = r5.x;
							r6.y = r4.x;
							r6.z = r7.x;
							r4.xyzw = -r0.xxxx + r6.xyzw;
							r3.xyzw = r3.xyzw * r4.xyzw + r0.xxxx;
							r1.z = dot((float4)1.0, r3.xyzw);
							r3.xyzw = r3.xyzw * r3.xyzw;
							r1.w = dot((float4)1.0, r3.xyzw);
							r2.z = r1.z * 0.25;
							r2.w = r2.z * r2.z;
							r1.w = r1.w * 0.25 + -r2.w;
							r1.w = max(r1.w, 0);
							r1.xw = sqrt(r1.xw);
							r2.w = -_AO_TemporalMotionSensibility.x + 1.5;
							r2.w = r2.w * 7.0;
							r1.w = r1.w * r2.w;
							r2.w = -r1.y + 1.0;
							r1.w = r1.w * r2.w;
							r1.w = r0.w * r1.w;
							r1.w = max(r1.w, 0);
							r1.z = r1.z * 0.25 + -r1.w;
							r1.z = max(r1.z, 0);
							r1.w = r1.w * 0.75 + r2.z;
							r1.w = min(r1.w, 1.0);
							r2.z = -r1.z + r1.x;
							r3.x = -r1.w + r1.x;
							r2.z = max(abs(r2.z), abs(r3.x));
							r2.z = saturate(r2.z * 3.5 + -0.03);
							r1.z = max(r1.z, r1.x);
							r1.z = min(r1.w, r1.z);
							r1.w = -r1.z + r1.x;
							r1.z = r2.z * r1.w + r1.z;
							r1.w = saturate(r0.w + 0.16666667);
							r2.z = r2.w * r2.w;
							r1.w = min(r1.w, r2.z);
							r2.xy = r2.xy * _AO_CurrOcclusionDepth_TexelSize.zw;
							r2.x = dot(r2.xy, r2.xy);
							r2.x = r2.x * 0.0005;
							r2.x = saturate(r2.x * _AO_TemporalMotionSensibility.x);
							r2.x = -r2.x + 1.0;
							r0.w = r0.w * r2.x + -r1.y;
							r0.w = max(r0.w, 0);
							r0.w = min(r0.w, 0.96);
							r1.y = -r1.z + r1.x;
							r1.y = _AO_TemporalCurveAdj.x * r1.y + r1.z;
							r1.y = -r0.x + r1.y;
							r0.w = r0.w * r1.y + r0.x;
							r1.x = -r1.x + r0.w;
							r1.y = _AO_TemporalMotionSensibility.x + 0.3;
							r1.x = saturate(r1.y * abs(r1.x));
							r1.y = -r0.w + r0.x;
							r0.x = r1.x * r1.y + r0.w;
							r0.w = r1.x * r1.x;
							r0.w = min(r0.w, 0.14285715);
							r0.w = -r0.w + r1.w;
							r1.z = max(r0.w, 0);
							r0.w = r0.x;
						}
						else
						{
							r0.w = r0.x;
							r1.z = 0;
						}
						r0.x = r0.x * r0.x;
						r1.x = min(r0.x, 1.0);
						r0.xz = r0.zz * float2(1.0, 255.0);
						r0.xz = frac(r0.xz);
						r1.y = -r0.z * 0.003921569 + r0.x;
						r0.x = r0.y + -_AO_FadeParams.x;
						r0.x = max(r0.x, 0);
						r0.x = saturate(r0.x * _AO_FadeParams.y);
						r0.y = _AO_FadeValues.z + -_AO_PowExponent.x;
						r0.y = r0.x * r0.y + _AO_PowExponent.x;
						r0.w = max(r0.w, 0);
						r0.w = log2(r0.w);
						r0.y = r0.w * r0.y;
						r2.w = exp2(r0.y);
						r3.xyz = -_AO_Levels.xyz + _AO_FadeToTint.xyz;
						r3.xyz = r0.xxx * r3.xyz + _AO_Levels.xyz;
						r4.xyz = -r3.xyz + (float3)1.0;
						r2.xyz = r2.www * r4.xyz + r3.xyz;
						r0.y = _AO_FadeValues.x + -_AO_Levels.w;
						r0.x = r0.x * r0.y + _AO_Levels.w;
						r2.xyzw = r2.xyzw + (float4)-1.0;
						r2.xyzw = r0.xxxx * r2.xyzw + (float4)1.0;
						r3.xyzw = _AO_GBufferEmission.Sample(sampler_AO_GBufferEmission, v1.xy).xyzw;
						r4.xyzw = _AO_GBufferAlbedo.Sample(sampler_AO_GBufferAlbedo, v1.xy).xyzw;
						r0.xyw = log2(r3.xyz);
						r0.xyw = r2.xyz * -r0.xyw;
						o0.w = r2.w * r4.w;
						o1.xyz = exp2(-r0.xyw);
						o0.xyz = r4.xyz;
						o1.w = r3.w;
						r1.w = r0.z;
						o2.xyzw = r1.xywz;
					}
					else
					{
						o1.xyzw = _AO_GBufferEmission.Sample(sampler_AO_GBufferEmission, v1.xy).xyzw;
						o0.xyzw = _AO_GBufferAlbedo.Sample(sampler_AO_GBufferAlbedo, v1.xy).xyzw;
						o2.xyzw = (float4)1.0;
					}
			}
			ENDCG
		}
		Pass
		{
			ZTest Always
			ZWrite Off
			Cull Off
			CGPROGRAM
			#pragma vertex vert
			#pragma fragment frag
			#pragma target 4.0
			#pragma only_renderers d3d11

			Texture2D _AO_CurrOcclusionDepth; SamplerState sampler_AO_CurrOcclusionDepth;
			Texture2D _CameraMotionVectorsTexture; SamplerState sampler_CameraMotionVectorsTexture;
			Texture2D _AO_CurrMotionIntensity; SamplerState sampler_AO_CurrMotionIntensity;
			Texture2D _AO_TemporalAccumm; SamplerState sampler_AO_TemporalAccumm;
			Texture2D _AO_GBufferEmission; SamplerState sampler_AO_GBufferEmission;
			Texture2D _AO_GBufferAlbedo; SamplerState sampler_AO_GBufferAlbedo;
			float _AO_TemporalMotionSensibility;
			float4 _AO_CurrOcclusionDepth_TexelSize;
			float _AO_TemporalCurveAdj;
			float2 _AO_FadeParams;
			float4 _AO_FadeValues;
			float _AO_PowExponent;
			float4 _AO_Levels;
			float4 _AO_FadeToTint;

			struct appdata
			{
				float4 POSITION0 : POSITION0;
				float4 TEXCOORD0 : TEXCOORD0;
			};
			struct v2f
			{
				float4 SV_POSITION : SV_POSITION;
				float2 TEXCOORD0 : TEXCOORD0;
			};
			v2f vert(appdata i)
			{
					float4 v0 = i.POSITION0;
					float4 v1 = i.TEXCOORD0;
					float4 o0 = 0;
					float4 o1 = 0;
					float4 r0 = 0;
					o0.xy = v0.xy * (float2)2.0 + (float2)-1.0;
					o0.zw = float2(0, 1.0);
					r0.xy = v0.xy * (float2)2.0 + (float2)-1.0;
					r0.y = r0.y * _ProjectionParams.x;
					r0.xz = r0.xy * (float2)0.5;
					o1.xy = r0.xz + (float2)0.5;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xy;
					return o;
			}

			void frag(v2f i, out float4 o0 : SV_Target0, out float4 o1 : SV_Target1, out float4 o2 : SV_Target2)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xy = i.TEXCOORD0;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0, r7 = 0, r8 = 0, r9 = 0;
					r0.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, v1.xy).xyzw;
					r0.z = asfloat((uint)((r0.y) < (65504.0)) * 0xffffffffu);
					if (asuint(r0.z) != 0u)
					{
						r0.z = r0.y * _ZBufferParams.z;
						r0.w = -r0.y * _ZBufferParams.w + 1.0;
						r0.z = r0.w / r0.z;
						r1.xyzw = _CameraMotionVectorsTexture.Sample(sampler_CameraMotionVectorsTexture, v1.xy).xyzw;
						r2.xy = -r1.xy + v1.xy;
						r1.zw = asfloat((uint2)((r2.xy) < ((float2)0)) * 0xffffffffu);
						r0.w = asfloat(asuint(r1.w) | asuint(r1.z));
						r1.zw = asfloat((uint2)(((float2)1.0) < (r2.xy)) * 0xffffffffu);
						r0.w = asfloat(asuint(r0.w) | asuint(r1.z));
						r0.w = asfloat(asuint(r1.w) | asuint(r0.w));
						if (asuint(r0.w) == 0u)
						{
							r3.xyzw = _AO_CurrMotionIntensity.Sample(sampler_AO_CurrMotionIntensity, v1.xy).xyzw;
							r0.w = asfloat((uint)((0) < (_ProjectionParams.x)) * 0xffffffffu);
							r1.z = -r2.y + 1.0;
							r2.z = (asuint(r0.w) != 0u) ? r1.z : r2.y;
							r2.xyzw = _AO_TemporalAccumm.Sample(sampler_AO_TemporalAccumm, r2.xz).xyzw;
							r0.w = sqrt(r2.x);
							r1.z = dot(r2.yz, float2(1.0, 0.003921569));
							r2.xy = _AO_TemporalMotionSensibility.xx * float2(2e+01, 1e+03) + float2(1.0, 2e+02);
							r1.w = r0.y * r2.x;
							r1.z = r0.z + -r1.z;
							r1.z = saturate(r1.w * abs(r1.z) + -0.02);
							r4.xyzw = _AO_CurrOcclusionDepth_TexelSize.xyxy * float4(0, -1.0, -1.0, 0) + v1.xyxy;
							r5.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, r4.xy).xyzw;
							r4.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, r4.zw).xyzw;
							r6.xyzw = _AO_CurrOcclusionDepth_TexelSize.xyxy * float4(1.0, 0, 0, 1.0) + v1.xyxy;
							r7.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, r6.xy).xyzw;
							r6.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, r6.zw).yzwx;
							r8.x = r5.y;
							r8.y = r4.y;
							r8.z = r7.y;
							r8.w = r6.x;
							r9.xyzw = -r8.xyzw * _ZBufferParams.wwww + (float4)1.0;
							r8.xyzw = r8.xyzw * _ZBufferParams.zzzz;
							r8.xyzw = r9.xyzw / r8.xyzw;
							r8.xyzw = -r0.zzzz + r8.xyzw;
							r8.xyzw = abs(r8.xyzw) * r2.yyyy + (float4)0.1;
							r8.xyzw = (float4)1.0 / r8.xyzw;
							r8.xyzw = saturate(r8.xyzw);
							r8.xyzw = r8.xyzw * r8.xyzw;
							r6.x = r5.x;
							r6.y = r4.x;
							r6.z = r7.x;
							r4.xyzw = -r0.xxxx + r6.xyzw;
							r4.xyzw = r8.xyzw * r4.xyzw + r0.xxxx;
							r1.w = dot((float4)1.0, r4.xyzw);
							r4.xyzw = r4.xyzw * r4.xyzw;
							r2.x = dot((float4)1.0, r4.xyzw);
							r2.y = r1.w * 0.25;
							r2.z = r2.y * r2.y;
							r2.x = r2.x * 0.25 + -r2.z;
							r2.x = max(r2.x, 0);
							r2.x = sqrt(r2.x);
							r2.z = -_AO_TemporalMotionSensibility.x + 1.5;
							r2.z = r2.z * 7.0;
							r2.x = r2.x * r2.z;
							r2.z = -r3.x + 1.0;
							r2.x = r2.z * r2.x;
							r3.y = -r1.z + 1.0;
							r2.x = r2.x * r3.y;
							r2.x = r2.w * r2.x;
							r2.x = max(r2.x, 0);
							r1.w = r1.w * 0.25 + -r2.x;
							r1.w = max(r1.w, 0);
							r2.x = r2.x * 0.75 + r2.y;
							r2.x = min(r2.x, 1.0);
							r2.y = r0.w + -r1.w;
							r3.z = r0.w + -r2.x;
							r2.y = max(abs(r2.y), abs(r3.z));
							r2.y = saturate(r2.y * 3.5 + -0.03);
							r1.w = max(r0.w, r1.w);
							r1.w = min(r2.x, r1.w);
							r2.x = r0.w + -r1.w;
							r1.w = r2.y * r2.x + r1.w;
							r2.x = saturate(r2.w + 0.16666667);
							r2.y = r3.y * r3.y;
							r2.x = min(r2.y, r2.x);
							r2.x = min(r2.z, r2.x);
							r1.xy = r1.xy * _AO_CurrOcclusionDepth_TexelSize.zw;
							r1.x = dot(r1.xy, r1.xy);
							r1.x = r1.x * 0.0005;
							r1.x = saturate(r1.x * _AO_TemporalMotionSensibility.x);
							r1.x = max(r1.x, r3.x);
							r1.x = min(r1.x, 1.0);
							r1.x = -r1.x + 1.0;
							r1.x = r2.w * r1.x + -r1.z;
							r1.x = max(r1.x, 0);
							r1.x = min(r1.x, 0.96);
							r1.y = r0.w + -r1.w;
							r1.y = _AO_TemporalCurveAdj.x * r1.y + r1.w;
							r1.y = -r0.x + r1.y;
							r1.x = r1.x * r1.y + r0.x;
							r0.w = -r0.w + r1.x;
							r1.y = _AO_TemporalMotionSensibility.x + 0.3;
							r0.w = saturate(abs(r0.w) * r1.y);
							r1.y = r0.x + -r1.x;
							r0.x = r0.w * r1.y + r1.x;
							r0.w = r0.w * r0.w;
							r0.w = min(r0.w, 0.14285715);
							r0.w = -r0.w + r2.x;
							r1.z = max(r0.w, 0);
							r0.w = r0.x;
						}
						else
						{
							r0.w = r0.x;
							r1.z = 0;
						}
						r0.x = r0.x * r0.x;
						r1.x = min(r0.x, 1.0);
						r0.xz = r0.zz * float2(1.0, 255.0);
						r0.xz = frac(r0.xz);
						r1.y = -r0.z * 0.003921569 + r0.x;
						r0.x = r0.y + -_AO_FadeParams.x;
						r0.x = max(r0.x, 0);
						r0.x = saturate(r0.x * _AO_FadeParams.y);
						r0.y = _AO_FadeValues.z + -_AO_PowExponent.x;
						r0.y = r0.x * r0.y + _AO_PowExponent.x;
						r0.w = max(r0.w, 0);
						r0.w = log2(r0.w);
						r0.y = r0.w * r0.y;
						r2.w = exp2(r0.y);
						r3.xyz = -_AO_Levels.xyz + _AO_FadeToTint.xyz;
						r3.xyz = r0.xxx * r3.xyz + _AO_Levels.xyz;
						r4.xyz = -r3.xyz + (float3)1.0;
						r2.xyz = r2.www * r4.xyz + r3.xyz;
						r0.y = _AO_FadeValues.x + -_AO_Levels.w;
						r0.x = r0.x * r0.y + _AO_Levels.w;
						r2.xyzw = r2.xyzw + (float4)-1.0;
						r2.xyzw = r0.xxxx * r2.xyzw + (float4)1.0;
						r3.xyzw = _AO_GBufferEmission.Sample(sampler_AO_GBufferEmission, v1.xy).xyzw;
						r4.xyzw = _AO_GBufferAlbedo.Sample(sampler_AO_GBufferAlbedo, v1.xy).xyzw;
						r0.xyw = log2(r3.xyz);
						r0.xyw = r2.xyz * -r0.xyw;
						o0.w = r2.w * r4.w;
						o1.xyz = exp2(-r0.xyw);
						o0.xyz = r4.xyz;
						o1.w = r3.w;
						r1.w = r0.z;
						o2.xyzw = r1.xywz;
					}
					else
					{
						o1.xyzw = _AO_GBufferEmission.Sample(sampler_AO_GBufferEmission, v1.xy).xyzw;
						o0.xyzw = _AO_GBufferAlbedo.Sample(sampler_AO_GBufferAlbedo, v1.xy).xyzw;
						o2.xyzw = (float4)1.0;
					}
			}
			ENDCG
		}
		Pass
		{
			Blend DstColor Zero
			ZTest Always
			ZWrite Off
			Cull Off
			CGPROGRAM
			#pragma vertex vert
			#pragma fragment frag
			#pragma target 4.0
			#pragma only_renderers d3d11

			Texture2D _AO_CurrOcclusionDepth; SamplerState sampler_AO_CurrOcclusionDepth;
			float2 _AO_FadeParams;
			float4 _AO_FadeValues;
			float _AO_PowExponent;
			float4 _AO_Levels;
			float4 _AO_FadeToTint;

			struct appdata
			{
				float4 POSITION0 : POSITION0;
				float4 TEXCOORD0 : TEXCOORD0;
			};
			struct v2f
			{
				float4 SV_POSITION : SV_POSITION;
				float2 TEXCOORD0 : TEXCOORD0;
			};
			v2f vert(appdata i)
			{
					float4 v0 = i.POSITION0;
					float4 v1 = i.TEXCOORD0;
					float4 o0 = 0;
					float4 o1 = 0;
					float4 r0 = 0;
					o0.xy = v0.xy * (float2)2.0 + (float2)-1.0;
					o0.zw = float2(0, 1.0);
					r0.xy = v0.xy * (float2)2.0 + (float2)-1.0;
					r0.y = r0.y * _ProjectionParams.x;
					r0.xz = r0.xy * (float2)0.5;
					o1.xy = r0.xz + (float2)0.5;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xy;
					return o;
			}

			void frag(v2f i, out float4 o0 : SV_Target0)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xy = i.TEXCOORD0;
					o0 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0;
					r0.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, v1.xy).xyzw;
					r0.x = max(r0.x, 0);
					r0.y = r0.y + -_AO_FadeParams.x;
					r0.y = max(r0.y, 0);
					r0.y = saturate(r0.y * _AO_FadeParams.y);
					r0.x = log2(r0.x);
					r0.z = _AO_FadeValues.z + -_AO_PowExponent.x;
					r0.z = r0.y * r0.z + _AO_PowExponent.x;
					r0.x = r0.x * r0.z;
					r0.x = exp2(r0.x);
					r1.xyz = -_AO_Levels.xyz + _AO_FadeToTint.xyz;
					r1.xyz = r0.yyy * r1.xyz + _AO_Levels.xyz;
					r2.xyz = -r1.xyz + (float3)1.0;
					r0.xzw = r0.xxx * r2.xyz + r1.xyz;
					r0.xzw = r0.xzw + (float3)-1.0;
					r1.x = _AO_FadeValues.x + -_AO_Levels.w;
					r0.y = r0.y * r1.x + _AO_Levels.w;
					o0.xyz = r0.yyy * r0.xzw + (float3)1.0;
					o0.w = 1.0;
			}
			ENDCG
		}
		Pass
		{
			Blend DstColor Zero
			ZTest Always
			ZWrite Off
			Cull Off
			CGPROGRAM
			#pragma vertex vert
			#pragma fragment frag
			#pragma target 4.0
			#pragma only_renderers d3d11

			Texture2D _AO_CurrOcclusionDepth; SamplerState sampler_AO_CurrOcclusionDepth;
			Texture2D _AO_TemporalAccumm; SamplerState sampler_AO_TemporalAccumm;
			float4x4 _AO_InvViewProjMatrixLeft;
			float4x4 _AO_PrevViewProjMatrixLeft;
			float _AO_TemporalMotionSensibility;
			float2 _AO_FadeParams;
			float4 _AO_FadeValues;
			float _AO_Radius;
			float _AO_HalfProjScale;
			float4 _AO_TemporalAccumm_TexelSize;
			float _AO_TemporalDirections;
			float4 _AO_CurrOcclusionDepth_TexelSize;
			float _AO_TemporalCurveAdj;
			float _AO_PowExponent;
			float4 _AO_Levels;
			float4 _AO_FadeToTint;

			struct appdata
			{
				float4 POSITION0 : POSITION0;
				float4 TEXCOORD0 : TEXCOORD0;
			};
			struct v2f
			{
				float4 SV_POSITION : SV_POSITION;
				float2 TEXCOORD0 : TEXCOORD0;
			};
			v2f vert(appdata i)
			{
					float4 v0 = i.POSITION0;
					float4 v1 = i.TEXCOORD0;
					float4 o0 = 0;
					float4 o1 = 0;
					float4 r0 = 0;
					o0.xy = v0.xy * (float2)2.0 + (float2)-1.0;
					o0.zw = float2(0, 1.0);
					r0.xy = v0.xy * (float2)2.0 + (float2)-1.0;
					r0.y = r0.y * _ProjectionParams.x;
					r0.xz = r0.xy * (float2)0.5;
					o1.xy = r0.xz + (float2)0.5;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xy;
					return o;
			}

			void frag(v2f i, out float4 o0 : SV_Target0, out float4 o1 : SV_Target1)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xy = i.TEXCOORD0;
					o0 = 0;
					o1 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0, r7 = 0, r8 = 0, r9 = 0;
					r0.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, v1.xy).xyzw;
					r0.z = asfloat((uint)((r0.y) < (65504.0)) * 0xffffffffu);
					if (asuint(r0.z) != 0u)
					{
						r0.z = r0.y * _ZBufferParams.z;
						r0.w = -r0.y * _ZBufferParams.w + 1.0;
						r0.z = r0.w / r0.z;
						r0.w = -r0.z + 1.0;
						r1.xy = v1.xy * (float2)2.0 + (float2)-1.0;
						r0.w = -r0.w + 1.0;
						r2.xyzw = r1.yyyy * transpose(_AO_InvViewProjMatrixLeft)[1].xyzw;
						r1.xyzw = transpose(_AO_InvViewProjMatrixLeft)[0].xyzw * r1.xxxx + r2.xyzw;
						r1.xyzw = transpose(_AO_InvViewProjMatrixLeft)[2].xyzw * r0.wwww + r1.xyzw;
						r1.xyzw = r1.xyzw + transpose(_AO_InvViewProjMatrixLeft)[3].xyzw;
						r1.xyzw = r1.xyzw / r1.wwww;
						r2.xyz = r1.yyy * transpose(_AO_PrevViewProjMatrixLeft)[1].xyw;
						r2.xyz = transpose(_AO_PrevViewProjMatrixLeft)[0].xyw * r1.xxx + r2.xyz;
						r1.xyz = transpose(_AO_PrevViewProjMatrixLeft)[2].xyw * r1.zzz + r2.xyz;
						r1.xyz = transpose(_AO_PrevViewProjMatrixLeft)[3].xyw * r1.www + r1.xyz;
						r1.xy = r1.xy / r1.zz;
						r1.xy = r1.xy * (float2)0.5 + (float2)0.5;
						r2.xy = asfloat((uint2)((r1.xy) < ((float2)0)) * 0xffffffffu);
						r0.w = asfloat(asuint(r2.y) | asuint(r2.x));
						r2.xy = asfloat((uint2)(((float2)1.0) < (r1.xy)) * 0xffffffffu);
						r0.w = asfloat(asuint(r0.w) | asuint(r2.x));
						r0.w = asfloat(asuint(r2.y) | asuint(r0.w));
						if (asuint(r0.w) == 0u)
						{
							r2.xy = -r1.xy + v1.xy;
							r0.w = asfloat((uint)((0) < (_ProjectionParams.x)) * 0xffffffffu);
							r1.w = -r1.y + 1.0;
							r1.z = (asuint(r0.w) != 0u) ? r1.w : r1.y;
							r1.xyzw = _AO_TemporalAccumm.Sample(sampler_AO_TemporalAccumm, r1.xz).xyzw;
							r1.y = dot(r1.yz, float2(1.0, 0.003921569));
							r3.xyz = _AO_TemporalMotionSensibility.xxx * float3(0.5, 2e+01, 1e+03) + float3(0.5, 1.0, 2e+02);
							r1.z = r0.y * r3.y;
							r1.y = r0.z + -r1.y;
							r1.y = saturate(r1.z * abs(r1.y) + -0.02);
							r1.z = r0.y + -_AO_FadeParams.x;
							r1.z = max(r1.z, 0);
							r1.z = saturate(r1.z * _AO_FadeParams.y);
							r2.z = _AO_FadeValues.y + -_AO_Radius.x;
							r1.z = r1.z * r2.z + _AO_Radius.x;
							r1.z = r1.z * 0.5;
							r1.z = r1.z * _AO_HalfProjScale.x;
							r1.z = r1.z / r0.y;
							r1.z = min(r1.z, 512.0);
							r1.z = max(r1.z, 2.0);
							r2.zw = v1.xy * _AO_TemporalAccumm_TexelSize.zw;
							r3.yw = asfloat((int2)(r2.zw));
							r3.y = asfloat(-asint(r3.y) + asint(r3.w));
							r3.y = asfloat(asuint(r3.y) & 0x00000003u);
							r3.y = (float)asint(r3.y);
							r1.z = r1.z * r3.y;
							r2.zw = trunc(r2.zw);
							r2.z = dot(r2.zw, float2(0.06711056, 0.00583715));
							r2.z = frac(r2.z);
							r2.z = r2.z * 52.982918;
							r2.z = frac(r2.z);
							r2.z = r2.z + _AO_TemporalDirections.x;
							r2.z = r2.z * 3.1415927;
							float4 sc61 = 0; sc61.x = sin(r2.z);
							r5.x = cos(r2.z);
							r4.x = sc61.x;
							r1.z = r1.z * 0.25 + 2.0;
							r5.y = r4.x;
							r2.zw = r1.zz * r5.xy;
							r4.xy = -r2.zw * _AO_TemporalAccumm_TexelSize.xy + v1.xy;
							r1.z = -r4.y + 1.0;
							r4.z = (asuint(r0.w) != 0u) ? r1.z : r4.y;
							r4.xyzw = _AO_TemporalAccumm.Sample(sampler_AO_TemporalAccumm, r4.xz).xyzw;
							r4.xy = r2.zw * _AO_TemporalAccumm_TexelSize.xy + v1.xy;
							r1.z = -r4.y + 1.0;
							r4.z = (asuint(r0.w) != 0u) ? r1.z : r4.y;
							r5.xyzw = _AO_TemporalAccumm.Sample(sampler_AO_TemporalAccumm, r4.xz).xyzw;
							r0.w = min(r4.w, r5.w);
							r0.w = min(r0.w, r1.w);
							r3.x = saturate(r3.x);
							r0.w = -r1.w + r0.w;
							r0.w = r3.x * r0.w + r1.w;
							r4.xyzw = _AO_CurrOcclusionDepth_TexelSize.xyxy * float4(0, -1.0, -1.0, 0) + v1.xyxy;
							r5.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, r4.xy).xyzw;
							r4.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, r4.zw).xyzw;
							r6.xyzw = _AO_CurrOcclusionDepth_TexelSize.xyxy * float4(1.0, 0, 0, 1.0) + v1.xyxy;
							r7.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, r6.xy).xyzw;
							r6.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, r6.zw).yzwx;
							r8.x = r5.y;
							r8.y = r4.y;
							r8.z = r7.y;
							r8.w = r6.x;
							r9.xyzw = -r8.xyzw * _ZBufferParams.wwww + (float4)1.0;
							r8.xyzw = r8.xyzw * _ZBufferParams.zzzz;
							r8.xyzw = r9.xyzw / r8.xyzw;
							r8.xyzw = -r0.zzzz + r8.xyzw;
							r3.xyzw = abs(r8.xyzw) * r3.zzzz + (float4)0.1;
							r3.xyzw = (float4)1.0 / r3.xyzw;
							r3.xyzw = saturate(r3.xyzw);
							r3.xyzw = r3.xyzw * r3.xyzw;
							r6.x = r5.x;
							r6.y = r4.x;
							r6.z = r7.x;
							r4.xyzw = -r0.xxxx + r6.xyzw;
							r3.xyzw = r3.xyzw * r4.xyzw + r0.xxxx;
							r1.z = dot((float4)1.0, r3.xyzw);
							r3.xyzw = r3.xyzw * r3.xyzw;
							r1.w = dot((float4)1.0, r3.xyzw);
							r2.z = r1.z * 0.25;
							r2.w = r2.z * r2.z;
							r1.w = r1.w * 0.25 + -r2.w;
							r1.w = max(r1.w, 0);
							r1.xw = sqrt(r1.xw);
							r2.w = -_AO_TemporalMotionSensibility.x + 1.5;
							r2.w = r2.w * 7.0;
							r1.w = r1.w * r2.w;
							r2.w = -r1.y + 1.0;
							r1.w = r1.w * r2.w;
							r1.w = r0.w * r1.w;
							r1.w = max(r1.w, 0);
							r1.z = r1.z * 0.25 + -r1.w;
							r1.z = max(r1.z, 0);
							r1.w = r1.w * 0.75 + r2.z;
							r1.w = min(r1.w, 1.0);
							r2.z = -r1.z + r1.x;
							r3.x = -r1.w + r1.x;
							r2.z = max(abs(r2.z), abs(r3.x));
							r2.z = saturate(r2.z * 3.5 + -0.03);
							r1.z = max(r1.z, r1.x);
							r1.z = min(r1.w, r1.z);
							r1.w = -r1.z + r1.x;
							r1.z = r2.z * r1.w + r1.z;
							r1.w = saturate(r0.w + 0.16666667);
							r2.z = r2.w * r2.w;
							r1.w = min(r1.w, r2.z);
							r2.xy = r2.xy * _AO_CurrOcclusionDepth_TexelSize.zw;
							r2.x = dot(r2.xy, r2.xy);
							r2.x = r2.x * 0.0005;
							r2.x = saturate(r2.x * _AO_TemporalMotionSensibility.x);
							r2.x = -r2.x + 1.0;
							r0.w = r0.w * r2.x + -r1.y;
							r0.w = max(r0.w, 0);
							r0.w = min(r0.w, 0.96);
							r1.y = -r1.z + r1.x;
							r1.y = _AO_TemporalCurveAdj.x * r1.y + r1.z;
							r1.y = -r0.x + r1.y;
							r0.w = r0.w * r1.y + r0.x;
							r1.x = -r1.x + r0.w;
							r1.y = _AO_TemporalMotionSensibility.x + 0.3;
							r1.x = saturate(r1.y * abs(r1.x));
							r1.y = -r0.w + r0.x;
							r0.x = r1.x * r1.y + r0.w;
							r0.w = r1.x * r1.x;
							r0.w = min(r0.w, 0.14285715);
							r0.w = -r0.w + r1.w;
							r1.z = max(r0.w, 0);
							r0.w = r0.x;
						}
						else
						{
							r0.w = r0.x;
							r1.z = 0;
						}
						r0.x = r0.x * r0.x;
						r1.x = min(r0.x, 1.0);
						r0.xz = r0.zz * float2(1.0, 255.0);
						r0.xz = frac(r0.xz);
						r1.y = -r0.z * 0.003921569 + r0.x;
						r0.x = r0.y + -_AO_FadeParams.x;
						r0.x = max(r0.x, 0);
						r0.x = saturate(r0.x * _AO_FadeParams.y);
						r0.y = _AO_FadeValues.z + -_AO_PowExponent.x;
						r0.y = r0.x * r0.y + _AO_PowExponent.x;
						r0.w = max(r0.w, 0);
						r0.w = log2(r0.w);
						r0.y = r0.w * r0.y;
						r2.w = exp2(r0.y);
						r3.xyz = -_AO_Levels.xyz + _AO_FadeToTint.xyz;
						r3.xyz = r0.xxx * r3.xyz + _AO_Levels.xyz;
						r4.xyz = -r3.xyz + (float3)1.0;
						r2.xyz = r2.www * r4.xyz + r3.xyz;
						r0.y = _AO_FadeValues.x + -_AO_Levels.w;
						r0.x = r0.x * r0.y + _AO_Levels.w;
						r2.xyzw = r2.xyzw + (float4)-1.0;
						o0.xyzw = r0.xxxx * r2.xyzw + (float4)1.0;
						r1.w = r0.z;
						o1.xyzw = r1.xywz;
					}
					else
					{
						o0.xyzw = (float4)1.0;
						o1.xyzw = (float4)1.0;
					}
			}
			ENDCG
		}
		Pass
		{
			Blend DstColor Zero
			ZTest Always
			ZWrite Off
			Cull Off
			CGPROGRAM
			#pragma vertex vert
			#pragma fragment frag
			#pragma target 4.0
			#pragma only_renderers d3d11

			Texture2D _AO_CurrOcclusionDepth; SamplerState sampler_AO_CurrOcclusionDepth;
			Texture2D _CameraMotionVectorsTexture; SamplerState sampler_CameraMotionVectorsTexture;
			Texture2D _AO_CurrMotionIntensity; SamplerState sampler_AO_CurrMotionIntensity;
			Texture2D _AO_TemporalAccumm; SamplerState sampler_AO_TemporalAccumm;
			float _AO_TemporalMotionSensibility;
			float4 _AO_CurrOcclusionDepth_TexelSize;
			float _AO_TemporalCurveAdj;
			float2 _AO_FadeParams;
			float4 _AO_FadeValues;
			float _AO_PowExponent;
			float4 _AO_Levels;
			float4 _AO_FadeToTint;

			struct appdata
			{
				float4 POSITION0 : POSITION0;
				float4 TEXCOORD0 : TEXCOORD0;
			};
			struct v2f
			{
				float4 SV_POSITION : SV_POSITION;
				float2 TEXCOORD0 : TEXCOORD0;
			};
			v2f vert(appdata i)
			{
					float4 v0 = i.POSITION0;
					float4 v1 = i.TEXCOORD0;
					float4 o0 = 0;
					float4 o1 = 0;
					float4 r0 = 0;
					o0.xy = v0.xy * (float2)2.0 + (float2)-1.0;
					o0.zw = float2(0, 1.0);
					r0.xy = v0.xy * (float2)2.0 + (float2)-1.0;
					r0.y = r0.y * _ProjectionParams.x;
					r0.xz = r0.xy * (float2)0.5;
					o1.xy = r0.xz + (float2)0.5;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xy;
					return o;
			}

			void frag(v2f i, out float4 o0 : SV_Target0, out float4 o1 : SV_Target1)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xy = i.TEXCOORD0;
					o0 = 0;
					o1 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0, r7 = 0, r8 = 0, r9 = 0;
					r0.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, v1.xy).xyzw;
					r0.z = asfloat((uint)((r0.y) < (65504.0)) * 0xffffffffu);
					if (asuint(r0.z) != 0u)
					{
						r0.z = r0.y * _ZBufferParams.z;
						r0.w = -r0.y * _ZBufferParams.w + 1.0;
						r0.z = r0.w / r0.z;
						r1.xyzw = _CameraMotionVectorsTexture.Sample(sampler_CameraMotionVectorsTexture, v1.xy).xyzw;
						r2.xy = -r1.xy + v1.xy;
						r1.zw = asfloat((uint2)((r2.xy) < ((float2)0)) * 0xffffffffu);
						r0.w = asfloat(asuint(r1.w) | asuint(r1.z));
						r1.zw = asfloat((uint2)(((float2)1.0) < (r2.xy)) * 0xffffffffu);
						r0.w = asfloat(asuint(r0.w) | asuint(r1.z));
						r0.w = asfloat(asuint(r1.w) | asuint(r0.w));
						if (asuint(r0.w) == 0u)
						{
							r3.xyzw = _AO_CurrMotionIntensity.Sample(sampler_AO_CurrMotionIntensity, v1.xy).xyzw;
							r0.w = asfloat((uint)((0) < (_ProjectionParams.x)) * 0xffffffffu);
							r1.z = -r2.y + 1.0;
							r2.z = (asuint(r0.w) != 0u) ? r1.z : r2.y;
							r2.xyzw = _AO_TemporalAccumm.Sample(sampler_AO_TemporalAccumm, r2.xz).xyzw;
							r0.w = sqrt(r2.x);
							r1.z = dot(r2.yz, float2(1.0, 0.003921569));
							r2.xy = _AO_TemporalMotionSensibility.xx * float2(2e+01, 1e+03) + float2(1.0, 2e+02);
							r1.w = r0.y * r2.x;
							r1.z = r0.z + -r1.z;
							r1.z = saturate(r1.w * abs(r1.z) + -0.02);
							r4.xyzw = _AO_CurrOcclusionDepth_TexelSize.xyxy * float4(0, -1.0, -1.0, 0) + v1.xyxy;
							r5.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, r4.xy).xyzw;
							r4.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, r4.zw).xyzw;
							r6.xyzw = _AO_CurrOcclusionDepth_TexelSize.xyxy * float4(1.0, 0, 0, 1.0) + v1.xyxy;
							r7.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, r6.xy).xyzw;
							r6.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, r6.zw).yzwx;
							r8.x = r5.y;
							r8.y = r4.y;
							r8.z = r7.y;
							r8.w = r6.x;
							r9.xyzw = -r8.xyzw * _ZBufferParams.wwww + (float4)1.0;
							r8.xyzw = r8.xyzw * _ZBufferParams.zzzz;
							r8.xyzw = r9.xyzw / r8.xyzw;
							r8.xyzw = -r0.zzzz + r8.xyzw;
							r8.xyzw = abs(r8.xyzw) * r2.yyyy + (float4)0.1;
							r8.xyzw = (float4)1.0 / r8.xyzw;
							r8.xyzw = saturate(r8.xyzw);
							r8.xyzw = r8.xyzw * r8.xyzw;
							r6.x = r5.x;
							r6.y = r4.x;
							r6.z = r7.x;
							r4.xyzw = -r0.xxxx + r6.xyzw;
							r4.xyzw = r8.xyzw * r4.xyzw + r0.xxxx;
							r1.w = dot((float4)1.0, r4.xyzw);
							r4.xyzw = r4.xyzw * r4.xyzw;
							r2.x = dot((float4)1.0, r4.xyzw);
							r2.y = r1.w * 0.25;
							r2.z = r2.y * r2.y;
							r2.x = r2.x * 0.25 + -r2.z;
							r2.x = max(r2.x, 0);
							r2.x = sqrt(r2.x);
							r2.z = -_AO_TemporalMotionSensibility.x + 1.5;
							r2.z = r2.z * 7.0;
							r2.x = r2.x * r2.z;
							r2.z = -r3.x + 1.0;
							r2.x = r2.z * r2.x;
							r3.y = -r1.z + 1.0;
							r2.x = r2.x * r3.y;
							r2.x = r2.w * r2.x;
							r2.x = max(r2.x, 0);
							r1.w = r1.w * 0.25 + -r2.x;
							r1.w = max(r1.w, 0);
							r2.x = r2.x * 0.75 + r2.y;
							r2.x = min(r2.x, 1.0);
							r2.y = r0.w + -r1.w;
							r3.z = r0.w + -r2.x;
							r2.y = max(abs(r2.y), abs(r3.z));
							r2.y = saturate(r2.y * 3.5 + -0.03);
							r1.w = max(r0.w, r1.w);
							r1.w = min(r2.x, r1.w);
							r2.x = r0.w + -r1.w;
							r1.w = r2.y * r2.x + r1.w;
							r2.x = saturate(r2.w + 0.16666667);
							r2.y = r3.y * r3.y;
							r2.x = min(r2.y, r2.x);
							r2.x = min(r2.z, r2.x);
							r1.xy = r1.xy * _AO_CurrOcclusionDepth_TexelSize.zw;
							r1.x = dot(r1.xy, r1.xy);
							r1.x = r1.x * 0.0005;
							r1.x = saturate(r1.x * _AO_TemporalMotionSensibility.x);
							r1.x = max(r1.x, r3.x);
							r1.x = min(r1.x, 1.0);
							r1.x = -r1.x + 1.0;
							r1.x = r2.w * r1.x + -r1.z;
							r1.x = max(r1.x, 0);
							r1.x = min(r1.x, 0.96);
							r1.y = r0.w + -r1.w;
							r1.y = _AO_TemporalCurveAdj.x * r1.y + r1.w;
							r1.y = -r0.x + r1.y;
							r1.x = r1.x * r1.y + r0.x;
							r0.w = -r0.w + r1.x;
							r1.y = _AO_TemporalMotionSensibility.x + 0.3;
							r0.w = saturate(abs(r0.w) * r1.y);
							r1.y = r0.x + -r1.x;
							r0.x = r0.w * r1.y + r1.x;
							r0.w = r0.w * r0.w;
							r0.w = min(r0.w, 0.14285715);
							r0.w = -r0.w + r2.x;
							r1.z = max(r0.w, 0);
							r0.w = r0.x;
						}
						else
						{
							r0.w = r0.x;
							r1.z = 0;
						}
						r0.x = r0.x * r0.x;
						r1.x = min(r0.x, 1.0);
						r0.xz = r0.zz * float2(1.0, 255.0);
						r0.xz = frac(r0.xz);
						r1.y = -r0.z * 0.003921569 + r0.x;
						r0.x = r0.y + -_AO_FadeParams.x;
						r0.x = max(r0.x, 0);
						r0.x = saturate(r0.x * _AO_FadeParams.y);
						r0.y = _AO_FadeValues.z + -_AO_PowExponent.x;
						r0.y = r0.x * r0.y + _AO_PowExponent.x;
						r0.w = max(r0.w, 0);
						r0.w = log2(r0.w);
						r0.y = r0.w * r0.y;
						r2.w = exp2(r0.y);
						r3.xyz = -_AO_Levels.xyz + _AO_FadeToTint.xyz;
						r3.xyz = r0.xxx * r3.xyz + _AO_Levels.xyz;
						r4.xyz = -r3.xyz + (float3)1.0;
						r2.xyz = r2.www * r4.xyz + r3.xyz;
						r0.y = _AO_FadeValues.x + -_AO_Levels.w;
						r0.x = r0.x * r0.y + _AO_Levels.w;
						r2.xyzw = r2.xyzw + (float4)-1.0;
						o0.xyzw = r0.xxxx * r2.xyzw + (float4)1.0;
						r1.w = r0.z;
						o1.xyzw = r1.xywz;
					}
					else
					{
						o0.xyzw = (float4)1.0;
						o1.xyzw = (float4)1.0;
					}
			}
			ENDCG
		}
	}
	SubShader
	{
		Tags { "MRTBlending"="False" }
		Pass
		{
			ZTest Always
			ZWrite Off
			Cull Off
			CGPROGRAM
			#pragma vertex vert
			#pragma fragment frag
			#pragma target 4.0
			#pragma only_renderers d3d11

			Texture2D _AO_CurrOcclusionDepth; SamplerState sampler_AO_CurrOcclusionDepth;
			float2 _AO_FadeParams;
			float4 _AO_FadeValues;
			float _AO_PowExponent;
			float4 _AO_Levels;
			float4 _AO_FadeToTint;

			struct appdata
			{
				float4 POSITION0 : POSITION0;
				float4 TEXCOORD0 : TEXCOORD0;
			};
			struct v2f
			{
				float4 SV_POSITION : SV_POSITION;
				float2 TEXCOORD0 : TEXCOORD0;
			};
			v2f vert(appdata i)
			{
					float4 v0 = i.POSITION0;
					float4 v1 = i.TEXCOORD0;
					float4 o0 = 0;
					float4 o1 = 0;
					float4 r0 = 0;
					o0.xy = v0.xy * (float2)2.0 + (float2)-1.0;
					o0.zw = float2(0, 1.0);
					r0.xy = v0.xy * (float2)2.0 + (float2)-1.0;
					r0.y = r0.y * _ProjectionParams.x;
					r0.xz = r0.xy * (float2)0.5;
					o1.xy = r0.xz + (float2)0.5;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xy;
					return o;
			}

			void frag(v2f i, out float4 o0 : SV_Target0)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xy = i.TEXCOORD0;
					o0 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0;
					r0.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, v1.xy).xyzw;
					r0.x = max(r0.x, 0);
					r0.y = r0.y + -_AO_FadeParams.x;
					r0.y = max(r0.y, 0);
					r0.y = saturate(r0.y * _AO_FadeParams.y);
					r0.x = log2(r0.x);
					r0.z = _AO_FadeValues.z + -_AO_PowExponent.x;
					r0.z = r0.y * r0.z + _AO_PowExponent.x;
					r0.x = r0.x * r0.z;
					r0.x = exp2(r0.x);
					r1.xyz = -_AO_Levels.xyz + _AO_FadeToTint.xyz;
					r1.xyz = r0.yyy * r1.xyz + _AO_Levels.xyz;
					r2.xyz = -r1.xyz + (float3)1.0;
					r0.xzw = r0.xxx * r2.xyz + r1.xyz;
					r0.xzw = r0.xzw + (float3)-1.0;
					r1.x = _AO_FadeValues.x + -_AO_Levels.w;
					r0.y = r0.y * r1.x + _AO_Levels.w;
					o0.xyz = r0.yyy * r0.xzw + (float3)1.0;
					o0.w = 1.0;
			}
			ENDCG
		}
		Pass
		{
			ZTest Always
			ZWrite Off
			Cull Off
			CGPROGRAM
			#pragma vertex vert
			#pragma fragment frag
			#pragma target 4.0
			#pragma only_renderers d3d11

			Texture2D _AO_CurrOcclusionDepth; SamplerState sampler_AO_CurrOcclusionDepth;
			Texture2D _AO_TemporalAccumm; SamplerState sampler_AO_TemporalAccumm;
			float4x4 _AO_InvViewProjMatrixLeft;
			float4x4 _AO_PrevViewProjMatrixLeft;
			float _AO_TemporalMotionSensibility;
			float2 _AO_FadeParams;
			float4 _AO_FadeValues;
			float _AO_Radius;
			float _AO_HalfProjScale;
			float4 _AO_TemporalAccumm_TexelSize;
			float _AO_TemporalDirections;
			float4 _AO_CurrOcclusionDepth_TexelSize;
			float _AO_TemporalCurveAdj;
			float _AO_PowExponent;
			float4 _AO_Levels;
			float4 _AO_FadeToTint;

			struct appdata
			{
				float4 POSITION0 : POSITION0;
				float4 TEXCOORD0 : TEXCOORD0;
			};
			struct v2f
			{
				float4 SV_POSITION : SV_POSITION;
				float2 TEXCOORD0 : TEXCOORD0;
			};
			v2f vert(appdata i)
			{
					float4 v0 = i.POSITION0;
					float4 v1 = i.TEXCOORD0;
					float4 o0 = 0;
					float4 o1 = 0;
					float4 r0 = 0;
					o0.xy = v0.xy * (float2)2.0 + (float2)-1.0;
					o0.zw = float2(0, 1.0);
					r0.xy = v0.xy * (float2)2.0 + (float2)-1.0;
					r0.y = r0.y * _ProjectionParams.x;
					r0.xz = r0.xy * (float2)0.5;
					o1.xy = r0.xz + (float2)0.5;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xy;
					return o;
			}

			void frag(v2f i, out float4 o0 : SV_Target0, out float4 o1 : SV_Target1)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xy = i.TEXCOORD0;
					o0 = 0;
					o1 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0, r7 = 0, r8 = 0, r9 = 0;
					r0.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, v1.xy).xyzw;
					r0.z = asfloat((uint)((r0.y) < (65504.0)) * 0xffffffffu);
					if (asuint(r0.z) != 0u)
					{
						r0.z = r0.y * _ZBufferParams.z;
						r0.w = -r0.y * _ZBufferParams.w + 1.0;
						r0.z = r0.w / r0.z;
						r0.w = -r0.z + 1.0;
						r1.xy = v1.xy * (float2)2.0 + (float2)-1.0;
						r0.w = -r0.w + 1.0;
						r2.xyzw = r1.yyyy * transpose(_AO_InvViewProjMatrixLeft)[1].xyzw;
						r1.xyzw = transpose(_AO_InvViewProjMatrixLeft)[0].xyzw * r1.xxxx + r2.xyzw;
						r1.xyzw = transpose(_AO_InvViewProjMatrixLeft)[2].xyzw * r0.wwww + r1.xyzw;
						r1.xyzw = r1.xyzw + transpose(_AO_InvViewProjMatrixLeft)[3].xyzw;
						r1.xyzw = r1.xyzw / r1.wwww;
						r2.xyz = r1.yyy * transpose(_AO_PrevViewProjMatrixLeft)[1].xyw;
						r2.xyz = transpose(_AO_PrevViewProjMatrixLeft)[0].xyw * r1.xxx + r2.xyz;
						r1.xyz = transpose(_AO_PrevViewProjMatrixLeft)[2].xyw * r1.zzz + r2.xyz;
						r1.xyz = transpose(_AO_PrevViewProjMatrixLeft)[3].xyw * r1.www + r1.xyz;
						r1.xy = r1.xy / r1.zz;
						r1.xy = r1.xy * (float2)0.5 + (float2)0.5;
						r2.xy = asfloat((uint2)((r1.xy) < ((float2)0)) * 0xffffffffu);
						r0.w = asfloat(asuint(r2.y) | asuint(r2.x));
						r2.xy = asfloat((uint2)(((float2)1.0) < (r1.xy)) * 0xffffffffu);
						r0.w = asfloat(asuint(r0.w) | asuint(r2.x));
						r0.w = asfloat(asuint(r2.y) | asuint(r0.w));
						if (asuint(r0.w) == 0u)
						{
							r2.xy = -r1.xy + v1.xy;
							r0.w = asfloat((uint)((0) < (_ProjectionParams.x)) * 0xffffffffu);
							r1.w = -r1.y + 1.0;
							r1.z = (asuint(r0.w) != 0u) ? r1.w : r1.y;
							r1.xyzw = _AO_TemporalAccumm.Sample(sampler_AO_TemporalAccumm, r1.xz).xyzw;
							r1.y = dot(r1.yz, float2(1.0, 0.003921569));
							r3.xyz = _AO_TemporalMotionSensibility.xxx * float3(0.5, 2e+01, 1e+03) + float3(0.5, 1.0, 2e+02);
							r1.z = r0.y * r3.y;
							r1.y = r0.z + -r1.y;
							r1.y = saturate(r1.z * abs(r1.y) + -0.02);
							r1.z = r0.y + -_AO_FadeParams.x;
							r1.z = max(r1.z, 0);
							r1.z = saturate(r1.z * _AO_FadeParams.y);
							r2.z = _AO_FadeValues.y + -_AO_Radius.x;
							r1.z = r1.z * r2.z + _AO_Radius.x;
							r1.z = r1.z * 0.5;
							r1.z = r1.z * _AO_HalfProjScale.x;
							r1.z = r1.z / r0.y;
							r1.z = min(r1.z, 512.0);
							r1.z = max(r1.z, 2.0);
							r2.zw = v1.xy * _AO_TemporalAccumm_TexelSize.zw;
							r3.yw = asfloat((int2)(r2.zw));
							r3.y = asfloat(-asint(r3.y) + asint(r3.w));
							r3.y = asfloat(asuint(r3.y) & 0x00000003u);
							r3.y = (float)asint(r3.y);
							r1.z = r1.z * r3.y;
							r2.zw = trunc(r2.zw);
							r2.z = dot(r2.zw, float2(0.06711056, 0.00583715));
							r2.z = frac(r2.z);
							r2.z = r2.z * 52.982918;
							r2.z = frac(r2.z);
							r2.z = r2.z + _AO_TemporalDirections.x;
							r2.z = r2.z * 3.1415927;
							float4 sc61 = 0; sc61.x = sin(r2.z);
							r5.x = cos(r2.z);
							r4.x = sc61.x;
							r1.z = r1.z * 0.25 + 2.0;
							r5.y = r4.x;
							r2.zw = r1.zz * r5.xy;
							r4.xy = -r2.zw * _AO_TemporalAccumm_TexelSize.xy + v1.xy;
							r1.z = -r4.y + 1.0;
							r4.z = (asuint(r0.w) != 0u) ? r1.z : r4.y;
							r4.xyzw = _AO_TemporalAccumm.Sample(sampler_AO_TemporalAccumm, r4.xz).xyzw;
							r4.xy = r2.zw * _AO_TemporalAccumm_TexelSize.xy + v1.xy;
							r1.z = -r4.y + 1.0;
							r4.z = (asuint(r0.w) != 0u) ? r1.z : r4.y;
							r5.xyzw = _AO_TemporalAccumm.Sample(sampler_AO_TemporalAccumm, r4.xz).xyzw;
							r0.w = min(r4.w, r5.w);
							r0.w = min(r0.w, r1.w);
							r3.x = saturate(r3.x);
							r0.w = -r1.w + r0.w;
							r0.w = r3.x * r0.w + r1.w;
							r4.xyzw = _AO_CurrOcclusionDepth_TexelSize.xyxy * float4(0, -1.0, -1.0, 0) + v1.xyxy;
							r5.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, r4.xy).xyzw;
							r4.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, r4.zw).xyzw;
							r6.xyzw = _AO_CurrOcclusionDepth_TexelSize.xyxy * float4(1.0, 0, 0, 1.0) + v1.xyxy;
							r7.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, r6.xy).xyzw;
							r6.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, r6.zw).yzwx;
							r8.x = r5.y;
							r8.y = r4.y;
							r8.z = r7.y;
							r8.w = r6.x;
							r9.xyzw = -r8.xyzw * _ZBufferParams.wwww + (float4)1.0;
							r8.xyzw = r8.xyzw * _ZBufferParams.zzzz;
							r8.xyzw = r9.xyzw / r8.xyzw;
							r8.xyzw = -r0.zzzz + r8.xyzw;
							r3.xyzw = abs(r8.xyzw) * r3.zzzz + (float4)0.1;
							r3.xyzw = (float4)1.0 / r3.xyzw;
							r3.xyzw = saturate(r3.xyzw);
							r3.xyzw = r3.xyzw * r3.xyzw;
							r6.x = r5.x;
							r6.y = r4.x;
							r6.z = r7.x;
							r4.xyzw = -r0.xxxx + r6.xyzw;
							r3.xyzw = r3.xyzw * r4.xyzw + r0.xxxx;
							r1.z = dot((float4)1.0, r3.xyzw);
							r3.xyzw = r3.xyzw * r3.xyzw;
							r1.w = dot((float4)1.0, r3.xyzw);
							r2.z = r1.z * 0.25;
							r2.w = r2.z * r2.z;
							r1.w = r1.w * 0.25 + -r2.w;
							r1.w = max(r1.w, 0);
							r1.xw = sqrt(r1.xw);
							r2.w = -_AO_TemporalMotionSensibility.x + 1.5;
							r2.w = r2.w * 7.0;
							r1.w = r1.w * r2.w;
							r2.w = -r1.y + 1.0;
							r1.w = r1.w * r2.w;
							r1.w = r0.w * r1.w;
							r1.w = max(r1.w, 0);
							r1.z = r1.z * 0.25 + -r1.w;
							r1.z = max(r1.z, 0);
							r1.w = r1.w * 0.75 + r2.z;
							r1.w = min(r1.w, 1.0);
							r2.z = -r1.z + r1.x;
							r3.x = -r1.w + r1.x;
							r2.z = max(abs(r2.z), abs(r3.x));
							r2.z = saturate(r2.z * 3.5 + -0.03);
							r1.z = max(r1.z, r1.x);
							r1.z = min(r1.w, r1.z);
							r1.w = -r1.z + r1.x;
							r1.z = r2.z * r1.w + r1.z;
							r1.w = saturate(r0.w + 0.16666667);
							r2.z = r2.w * r2.w;
							r1.w = min(r1.w, r2.z);
							r2.xy = r2.xy * _AO_CurrOcclusionDepth_TexelSize.zw;
							r2.x = dot(r2.xy, r2.xy);
							r2.x = r2.x * 0.0005;
							r2.x = saturate(r2.x * _AO_TemporalMotionSensibility.x);
							r2.x = -r2.x + 1.0;
							r0.w = r0.w * r2.x + -r1.y;
							r0.w = max(r0.w, 0);
							r0.w = min(r0.w, 0.96);
							r1.y = -r1.z + r1.x;
							r1.y = _AO_TemporalCurveAdj.x * r1.y + r1.z;
							r1.y = -r0.x + r1.y;
							r0.w = r0.w * r1.y + r0.x;
							r1.x = -r1.x + r0.w;
							r1.y = _AO_TemporalMotionSensibility.x + 0.3;
							r1.x = saturate(r1.y * abs(r1.x));
							r1.y = -r0.w + r0.x;
							r0.x = r1.x * r1.y + r0.w;
							r0.w = r1.x * r1.x;
							r0.w = min(r0.w, 0.14285715);
							r0.w = -r0.w + r1.w;
							r1.z = max(r0.w, 0);
							r0.w = r0.x;
						}
						else
						{
							r0.w = r0.x;
							r1.z = 0;
						}
						r0.x = r0.x * r0.x;
						r1.x = min(r0.x, 1.0);
						r0.xz = r0.zz * float2(1.0, 255.0);
						r0.xz = frac(r0.xz);
						r1.y = -r0.z * 0.003921569 + r0.x;
						r0.x = r0.y + -_AO_FadeParams.x;
						r0.x = max(r0.x, 0);
						r0.x = saturate(r0.x * _AO_FadeParams.y);
						r0.y = _AO_FadeValues.z + -_AO_PowExponent.x;
						r0.y = r0.x * r0.y + _AO_PowExponent.x;
						r0.w = max(r0.w, 0);
						r0.w = log2(r0.w);
						r0.y = r0.w * r0.y;
						r2.w = exp2(r0.y);
						r3.xyz = -_AO_Levels.xyz + _AO_FadeToTint.xyz;
						r3.xyz = r0.xxx * r3.xyz + _AO_Levels.xyz;
						r4.xyz = -r3.xyz + (float3)1.0;
						r2.xyz = r2.www * r4.xyz + r3.xyz;
						r0.y = _AO_FadeValues.x + -_AO_Levels.w;
						r0.x = r0.x * r0.y + _AO_Levels.w;
						r2.xyzw = r2.xyzw + (float4)-1.0;
						o0.xyzw = r0.xxxx * r2.xyzw + (float4)1.0;
						r1.w = r0.z;
						o1.xyzw = r1.xywz;
					}
					else
					{
						o0.xyzw = (float4)1.0;
						o1.xyzw = (float4)1.0;
					}
			}
			ENDCG
		}
		Pass
		{
			ZTest Always
			ZWrite Off
			Cull Off
			CGPROGRAM
			#pragma vertex vert
			#pragma fragment frag
			#pragma target 4.0
			#pragma only_renderers d3d11

			Texture2D _AO_CurrOcclusionDepth; SamplerState sampler_AO_CurrOcclusionDepth;
			Texture2D _CameraMotionVectorsTexture; SamplerState sampler_CameraMotionVectorsTexture;
			Texture2D _AO_CurrMotionIntensity; SamplerState sampler_AO_CurrMotionIntensity;
			Texture2D _AO_TemporalAccumm; SamplerState sampler_AO_TemporalAccumm;
			float _AO_TemporalMotionSensibility;
			float4 _AO_CurrOcclusionDepth_TexelSize;
			float _AO_TemporalCurveAdj;
			float2 _AO_FadeParams;
			float4 _AO_FadeValues;
			float _AO_PowExponent;
			float4 _AO_Levels;
			float4 _AO_FadeToTint;

			struct appdata
			{
				float4 POSITION0 : POSITION0;
				float4 TEXCOORD0 : TEXCOORD0;
			};
			struct v2f
			{
				float4 SV_POSITION : SV_POSITION;
				float2 TEXCOORD0 : TEXCOORD0;
			};
			v2f vert(appdata i)
			{
					float4 v0 = i.POSITION0;
					float4 v1 = i.TEXCOORD0;
					float4 o0 = 0;
					float4 o1 = 0;
					float4 r0 = 0;
					o0.xy = v0.xy * (float2)2.0 + (float2)-1.0;
					o0.zw = float2(0, 1.0);
					r0.xy = v0.xy * (float2)2.0 + (float2)-1.0;
					r0.y = r0.y * _ProjectionParams.x;
					r0.xz = r0.xy * (float2)0.5;
					o1.xy = r0.xz + (float2)0.5;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xy;
					return o;
			}

			void frag(v2f i, out float4 o0 : SV_Target0, out float4 o1 : SV_Target1)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xy = i.TEXCOORD0;
					o0 = 0;
					o1 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0, r7 = 0, r8 = 0, r9 = 0;
					r0.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, v1.xy).xyzw;
					r0.z = asfloat((uint)((r0.y) < (65504.0)) * 0xffffffffu);
					if (asuint(r0.z) != 0u)
					{
						r0.z = r0.y * _ZBufferParams.z;
						r0.w = -r0.y * _ZBufferParams.w + 1.0;
						r0.z = r0.w / r0.z;
						r1.xyzw = _CameraMotionVectorsTexture.Sample(sampler_CameraMotionVectorsTexture, v1.xy).xyzw;
						r2.xy = -r1.xy + v1.xy;
						r1.zw = asfloat((uint2)((r2.xy) < ((float2)0)) * 0xffffffffu);
						r0.w = asfloat(asuint(r1.w) | asuint(r1.z));
						r1.zw = asfloat((uint2)(((float2)1.0) < (r2.xy)) * 0xffffffffu);
						r0.w = asfloat(asuint(r0.w) | asuint(r1.z));
						r0.w = asfloat(asuint(r1.w) | asuint(r0.w));
						if (asuint(r0.w) == 0u)
						{
							r3.xyzw = _AO_CurrMotionIntensity.Sample(sampler_AO_CurrMotionIntensity, v1.xy).xyzw;
							r0.w = asfloat((uint)((0) < (_ProjectionParams.x)) * 0xffffffffu);
							r1.z = -r2.y + 1.0;
							r2.z = (asuint(r0.w) != 0u) ? r1.z : r2.y;
							r2.xyzw = _AO_TemporalAccumm.Sample(sampler_AO_TemporalAccumm, r2.xz).xyzw;
							r0.w = sqrt(r2.x);
							r1.z = dot(r2.yz, float2(1.0, 0.003921569));
							r2.xy = _AO_TemporalMotionSensibility.xx * float2(2e+01, 1e+03) + float2(1.0, 2e+02);
							r1.w = r0.y * r2.x;
							r1.z = r0.z + -r1.z;
							r1.z = saturate(r1.w * abs(r1.z) + -0.02);
							r4.xyzw = _AO_CurrOcclusionDepth_TexelSize.xyxy * float4(0, -1.0, -1.0, 0) + v1.xyxy;
							r5.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, r4.xy).xyzw;
							r4.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, r4.zw).xyzw;
							r6.xyzw = _AO_CurrOcclusionDepth_TexelSize.xyxy * float4(1.0, 0, 0, 1.0) + v1.xyxy;
							r7.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, r6.xy).xyzw;
							r6.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, r6.zw).yzwx;
							r8.x = r5.y;
							r8.y = r4.y;
							r8.z = r7.y;
							r8.w = r6.x;
							r9.xyzw = -r8.xyzw * _ZBufferParams.wwww + (float4)1.0;
							r8.xyzw = r8.xyzw * _ZBufferParams.zzzz;
							r8.xyzw = r9.xyzw / r8.xyzw;
							r8.xyzw = -r0.zzzz + r8.xyzw;
							r8.xyzw = abs(r8.xyzw) * r2.yyyy + (float4)0.1;
							r8.xyzw = (float4)1.0 / r8.xyzw;
							r8.xyzw = saturate(r8.xyzw);
							r8.xyzw = r8.xyzw * r8.xyzw;
							r6.x = r5.x;
							r6.y = r4.x;
							r6.z = r7.x;
							r4.xyzw = -r0.xxxx + r6.xyzw;
							r4.xyzw = r8.xyzw * r4.xyzw + r0.xxxx;
							r1.w = dot((float4)1.0, r4.xyzw);
							r4.xyzw = r4.xyzw * r4.xyzw;
							r2.x = dot((float4)1.0, r4.xyzw);
							r2.y = r1.w * 0.25;
							r2.z = r2.y * r2.y;
							r2.x = r2.x * 0.25 + -r2.z;
							r2.x = max(r2.x, 0);
							r2.x = sqrt(r2.x);
							r2.z = -_AO_TemporalMotionSensibility.x + 1.5;
							r2.z = r2.z * 7.0;
							r2.x = r2.x * r2.z;
							r2.z = -r3.x + 1.0;
							r2.x = r2.z * r2.x;
							r3.y = -r1.z + 1.0;
							r2.x = r2.x * r3.y;
							r2.x = r2.w * r2.x;
							r2.x = max(r2.x, 0);
							r1.w = r1.w * 0.25 + -r2.x;
							r1.w = max(r1.w, 0);
							r2.x = r2.x * 0.75 + r2.y;
							r2.x = min(r2.x, 1.0);
							r2.y = r0.w + -r1.w;
							r3.z = r0.w + -r2.x;
							r2.y = max(abs(r2.y), abs(r3.z));
							r2.y = saturate(r2.y * 3.5 + -0.03);
							r1.w = max(r0.w, r1.w);
							r1.w = min(r2.x, r1.w);
							r2.x = r0.w + -r1.w;
							r1.w = r2.y * r2.x + r1.w;
							r2.x = saturate(r2.w + 0.16666667);
							r2.y = r3.y * r3.y;
							r2.x = min(r2.y, r2.x);
							r2.x = min(r2.z, r2.x);
							r1.xy = r1.xy * _AO_CurrOcclusionDepth_TexelSize.zw;
							r1.x = dot(r1.xy, r1.xy);
							r1.x = r1.x * 0.0005;
							r1.x = saturate(r1.x * _AO_TemporalMotionSensibility.x);
							r1.x = max(r1.x, r3.x);
							r1.x = min(r1.x, 1.0);
							r1.x = -r1.x + 1.0;
							r1.x = r2.w * r1.x + -r1.z;
							r1.x = max(r1.x, 0);
							r1.x = min(r1.x, 0.96);
							r1.y = r0.w + -r1.w;
							r1.y = _AO_TemporalCurveAdj.x * r1.y + r1.w;
							r1.y = -r0.x + r1.y;
							r1.x = r1.x * r1.y + r0.x;
							r0.w = -r0.w + r1.x;
							r1.y = _AO_TemporalMotionSensibility.x + 0.3;
							r0.w = saturate(abs(r0.w) * r1.y);
							r1.y = r0.x + -r1.x;
							r0.x = r0.w * r1.y + r1.x;
							r0.w = r0.w * r0.w;
							r0.w = min(r0.w, 0.14285715);
							r0.w = -r0.w + r2.x;
							r1.z = max(r0.w, 0);
							r0.w = r0.x;
						}
						else
						{
							r0.w = r0.x;
							r1.z = 0;
						}
						r0.x = r0.x * r0.x;
						r1.x = min(r0.x, 1.0);
						r0.xz = r0.zz * float2(1.0, 255.0);
						r0.xz = frac(r0.xz);
						r1.y = -r0.z * 0.003921569 + r0.x;
						r0.x = r0.y + -_AO_FadeParams.x;
						r0.x = max(r0.x, 0);
						r0.x = saturate(r0.x * _AO_FadeParams.y);
						r0.y = _AO_FadeValues.z + -_AO_PowExponent.x;
						r0.y = r0.x * r0.y + _AO_PowExponent.x;
						r0.w = max(r0.w, 0);
						r0.w = log2(r0.w);
						r0.y = r0.w * r0.y;
						r2.w = exp2(r0.y);
						r3.xyz = -_AO_Levels.xyz + _AO_FadeToTint.xyz;
						r3.xyz = r0.xxx * r3.xyz + _AO_Levels.xyz;
						r4.xyz = -r3.xyz + (float3)1.0;
						r2.xyz = r2.www * r4.xyz + r3.xyz;
						r0.y = _AO_FadeValues.x + -_AO_Levels.w;
						r0.x = r0.x * r0.y + _AO_Levels.w;
						r2.xyzw = r2.xyzw + (float4)-1.0;
						o0.xyzw = r0.xxxx * r2.xyzw + (float4)1.0;
						r1.w = r0.z;
						o1.xyzw = r1.xywz;
					}
					else
					{
						o0.xyzw = (float4)1.0;
						o1.xyzw = (float4)1.0;
					}
			}
			ENDCG
		}
		Pass
		{
			Blend DstColor Zero, DstAlpha Zero
			ZTest Always
			ZWrite Off
			Cull Off
			CGPROGRAM
			#pragma vertex vert
			#pragma fragment frag
			#pragma target 4.0
			#pragma only_renderers d3d11

			Texture2D _AO_CurrOcclusionDepth; SamplerState sampler_AO_CurrOcclusionDepth;
			float2 _AO_FadeParams;
			float4 _AO_FadeValues;
			float _AO_PowExponent;
			float4 _AO_Levels;
			float4 _AO_FadeToTint;

			struct appdata
			{
				float4 POSITION0 : POSITION0;
				float4 TEXCOORD0 : TEXCOORD0;
			};
			struct v2f
			{
				float4 SV_POSITION : SV_POSITION;
				float2 TEXCOORD0 : TEXCOORD0;
			};
			v2f vert(appdata i)
			{
					float4 v0 = i.POSITION0;
					float4 v1 = i.TEXCOORD0;
					float4 o0 = 0;
					float4 o1 = 0;
					float4 r0 = 0;
					o0.xy = v0.xy * (float2)2.0 + (float2)-1.0;
					o0.zw = float2(0, 1.0);
					r0.xy = v0.xy * (float2)2.0 + (float2)-1.0;
					r0.y = r0.y * _ProjectionParams.x;
					r0.xz = r0.xy * (float2)0.5;
					o1.xy = r0.xz + (float2)0.5;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xy;
					return o;
			}

			void frag(v2f i, out float4 o0 : SV_Target0, out float4 o1 : SV_Target1)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xy = i.TEXCOORD0;
					o0 = 0;
					o1 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0;
					r0.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, v1.xy).xyzw;
					r0.x = max(r0.x, 0);
					r0.y = r0.y + -_AO_FadeParams.x;
					r0.y = max(r0.y, 0);
					r0.y = saturate(r0.y * _AO_FadeParams.y);
					r0.x = log2(r0.x);
					r0.z = _AO_FadeValues.z + -_AO_PowExponent.x;
					r0.z = r0.y * r0.z + _AO_PowExponent.x;
					r0.x = r0.x * r0.z;
					r1.w = exp2(r0.x);
					r0.xzw = -_AO_Levels.xyz + _AO_FadeToTint.xyz;
					r0.xzw = r0.yyy * r0.xzw + _AO_Levels.xyz;
					r2.xyz = -r0.xzw + (float3)1.0;
					r1.xyz = r1.www * r2.xyz + r0.xzw;
					r1.xyzw = r1.xyzw + (float4)-1.0;
					r0.x = _AO_FadeValues.x + -_AO_Levels.w;
					r0.x = r0.y * r0.x + _AO_Levels.w;
					r0.xyzw = r0.xxxx * r1.xyzw + (float4)1.0;
					o0.w = r0.w;
					o1.xyz = r0.xyz;
					o0.xyz = (float3)1.0;
					o1.w = 1.0;
			}
			ENDCG
		}
		Pass
		{
			ZTest Always
			ZWrite Off
			Cull Off
			CGPROGRAM
			#pragma vertex vert
			#pragma fragment frag
			#pragma target 4.0
			#pragma only_renderers d3d11

			Texture2D _AO_CurrOcclusionDepth; SamplerState sampler_AO_CurrOcclusionDepth;
			Texture2D _AO_TemporalAccumm; SamplerState sampler_AO_TemporalAccumm;
			float4x4 _AO_InvViewProjMatrixLeft;
			float4x4 _AO_PrevViewProjMatrixLeft;
			float _AO_TemporalMotionSensibility;
			float2 _AO_FadeParams;
			float4 _AO_FadeValues;
			float _AO_Radius;
			float _AO_HalfProjScale;
			float4 _AO_TemporalAccumm_TexelSize;
			float _AO_TemporalDirections;
			float4 _AO_CurrOcclusionDepth_TexelSize;
			float _AO_TemporalCurveAdj;
			float _AO_PowExponent;
			float4 _AO_Levels;
			float4 _AO_FadeToTint;

			struct appdata
			{
				float4 POSITION0 : POSITION0;
				float4 TEXCOORD0 : TEXCOORD0;
			};
			struct v2f
			{
				float4 SV_POSITION : SV_POSITION;
				float2 TEXCOORD0 : TEXCOORD0;
			};
			v2f vert(appdata i)
			{
					float4 v0 = i.POSITION0;
					float4 v1 = i.TEXCOORD0;
					float4 o0 = 0;
					float4 o1 = 0;
					float4 r0 = 0;
					o0.xy = v0.xy * (float2)2.0 + (float2)-1.0;
					o0.zw = float2(0, 1.0);
					r0.xy = v0.xy * (float2)2.0 + (float2)-1.0;
					r0.y = r0.y * _ProjectionParams.x;
					r0.xz = r0.xy * (float2)0.5;
					o1.xy = r0.xz + (float2)0.5;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xy;
					return o;
			}

			void frag(v2f i, out float4 o0 : SV_Target0, out float4 o1 : SV_Target1, out float4 o2 : SV_Target2)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xy = i.TEXCOORD0;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0, r7 = 0, r8 = 0, r9 = 0;
					r0.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, v1.xy).xyzw;
					r0.z = asfloat((uint)((r0.y) < (65504.0)) * 0xffffffffu);
					if (asuint(r0.z) != 0u)
					{
						r0.z = r0.y * _ZBufferParams.z;
						r0.w = -r0.y * _ZBufferParams.w + 1.0;
						r0.z = r0.w / r0.z;
						r0.w = -r0.z + 1.0;
						r1.xy = v1.xy * (float2)2.0 + (float2)-1.0;
						r0.w = -r0.w + 1.0;
						r2.xyzw = r1.yyyy * transpose(_AO_InvViewProjMatrixLeft)[1].xyzw;
						r1.xyzw = transpose(_AO_InvViewProjMatrixLeft)[0].xyzw * r1.xxxx + r2.xyzw;
						r1.xyzw = transpose(_AO_InvViewProjMatrixLeft)[2].xyzw * r0.wwww + r1.xyzw;
						r1.xyzw = r1.xyzw + transpose(_AO_InvViewProjMatrixLeft)[3].xyzw;
						r1.xyzw = r1.xyzw / r1.wwww;
						r2.xyz = r1.yyy * transpose(_AO_PrevViewProjMatrixLeft)[1].xyw;
						r2.xyz = transpose(_AO_PrevViewProjMatrixLeft)[0].xyw * r1.xxx + r2.xyz;
						r1.xyz = transpose(_AO_PrevViewProjMatrixLeft)[2].xyw * r1.zzz + r2.xyz;
						r1.xyz = transpose(_AO_PrevViewProjMatrixLeft)[3].xyw * r1.www + r1.xyz;
						r1.xy = r1.xy / r1.zz;
						r1.xy = r1.xy * (float2)0.5 + (float2)0.5;
						r2.xy = asfloat((uint2)((r1.xy) < ((float2)0)) * 0xffffffffu);
						r0.w = asfloat(asuint(r2.y) | asuint(r2.x));
						r2.xy = asfloat((uint2)(((float2)1.0) < (r1.xy)) * 0xffffffffu);
						r0.w = asfloat(asuint(r0.w) | asuint(r2.x));
						r0.w = asfloat(asuint(r2.y) | asuint(r0.w));
						if (asuint(r0.w) == 0u)
						{
							r2.xy = -r1.xy + v1.xy;
							r0.w = asfloat((uint)((0) < (_ProjectionParams.x)) * 0xffffffffu);
							r1.w = -r1.y + 1.0;
							r1.z = (asuint(r0.w) != 0u) ? r1.w : r1.y;
							r1.xyzw = _AO_TemporalAccumm.Sample(sampler_AO_TemporalAccumm, r1.xz).xyzw;
							r1.y = dot(r1.yz, float2(1.0, 0.003921569));
							r3.xyz = _AO_TemporalMotionSensibility.xxx * float3(0.5, 2e+01, 1e+03) + float3(0.5, 1.0, 2e+02);
							r1.z = r0.y * r3.y;
							r1.y = r0.z + -r1.y;
							r1.y = saturate(r1.z * abs(r1.y) + -0.02);
							r1.z = r0.y + -_AO_FadeParams.x;
							r1.z = max(r1.z, 0);
							r1.z = saturate(r1.z * _AO_FadeParams.y);
							r2.z = _AO_FadeValues.y + -_AO_Radius.x;
							r1.z = r1.z * r2.z + _AO_Radius.x;
							r1.z = r1.z * _AO_HalfProjScale.x;
							r1.z = r1.z * 0.5;
							r1.z = r1.z / r0.y;
							r1.z = min(r1.z, 512.0);
							r1.z = max(r1.z, 2.0);
							r2.zw = v1.xy * _AO_TemporalAccumm_TexelSize.zw;
							r3.yw = asfloat((int2)(r2.zw));
							r3.y = asfloat(-asint(r3.y) + asint(r3.w));
							r3.y = asfloat(asuint(r3.y) & 0x00000003u);
							r3.y = (float)asint(r3.y);
							r1.z = r1.z * r3.y;
							r2.zw = trunc(r2.zw);
							r2.z = dot(r2.zw, float2(0.06711056, 0.00583715));
							r2.z = frac(r2.z);
							r2.z = r2.z * 52.982918;
							r2.z = frac(r2.z);
							r2.z = r2.z + _AO_TemporalDirections.x;
							r2.z = r2.z * 3.1415927;
							float4 sc61 = 0; sc61.x = sin(r2.z);
							r5.x = cos(r2.z);
							r4.x = sc61.x;
							r1.z = r1.z * 0.25 + 2.0;
							r5.y = r4.x;
							r2.zw = r1.zz * r5.xy;
							r4.xy = -r2.zw * _AO_TemporalAccumm_TexelSize.xy + v1.xy;
							r1.z = -r4.y + 1.0;
							r4.z = (asuint(r0.w) != 0u) ? r1.z : r4.y;
							r4.xyzw = _AO_TemporalAccumm.Sample(sampler_AO_TemporalAccumm, r4.xz).xyzw;
							r4.xy = r2.zw * _AO_TemporalAccumm_TexelSize.xy + v1.xy;
							r1.z = -r4.y + 1.0;
							r4.z = (asuint(r0.w) != 0u) ? r1.z : r4.y;
							r5.xyzw = _AO_TemporalAccumm.Sample(sampler_AO_TemporalAccumm, r4.xz).xyzw;
							r0.w = min(r4.w, r5.w);
							r0.w = min(r0.w, r1.w);
							r3.x = saturate(r3.x);
							r0.w = -r1.w + r0.w;
							r0.w = r3.x * r0.w + r1.w;
							r4.xyzw = _AO_CurrOcclusionDepth_TexelSize.xyxy * float4(0, -1.0, -1.0, 0) + v1.xyxy;
							r5.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, r4.xy).xyzw;
							r4.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, r4.zw).xyzw;
							r6.xyzw = _AO_CurrOcclusionDepth_TexelSize.xyxy * float4(1.0, 0, 0, 1.0) + v1.xyxy;
							r7.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, r6.xy).xyzw;
							r6.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, r6.zw).yzwx;
							r8.x = r5.y;
							r8.y = r4.y;
							r8.z = r7.y;
							r8.w = r6.x;
							r9.xyzw = -r8.xyzw * _ZBufferParams.wwww + (float4)1.0;
							r8.xyzw = r8.xyzw * _ZBufferParams.zzzz;
							r8.xyzw = r9.xyzw / r8.xyzw;
							r8.xyzw = -r0.zzzz + r8.xyzw;
							r3.xyzw = abs(r8.xyzw) * r3.zzzz + (float4)0.1;
							r3.xyzw = (float4)1.0 / r3.xyzw;
							r3.xyzw = saturate(r3.xyzw);
							r3.xyzw = r3.xyzw * r3.xyzw;
							r6.x = r5.x;
							r6.y = r4.x;
							r6.z = r7.x;
							r4.xyzw = -r0.xxxx + r6.xyzw;
							r3.xyzw = r3.xyzw * r4.xyzw + r0.xxxx;
							r1.z = dot((float4)1.0, r3.xyzw);
							r3.xyzw = r3.xyzw * r3.xyzw;
							r1.w = dot((float4)1.0, r3.xyzw);
							r2.z = r1.z * 0.25;
							r2.w = r2.z * r2.z;
							r1.w = r1.w * 0.25 + -r2.w;
							r1.w = max(r1.w, 0);
							r1.xw = sqrt(r1.xw);
							r2.w = -_AO_TemporalMotionSensibility.x + 1.5;
							r2.w = r2.w * 7.0;
							r1.w = r1.w * r2.w;
							r2.w = -r1.y + 1.0;
							r1.w = r1.w * r2.w;
							r1.w = r0.w * r1.w;
							r1.w = max(r1.w, 0);
							r1.z = r1.z * 0.25 + -r1.w;
							r1.z = max(r1.z, 0);
							r1.w = r1.w * 0.75 + r2.z;
							r1.w = min(r1.w, 1.0);
							r2.z = -r1.z + r1.x;
							r3.x = -r1.w + r1.x;
							r2.z = max(abs(r2.z), abs(r3.x));
							r2.z = saturate(r2.z * 3.5 + -0.03);
							r1.z = max(r1.z, r1.x);
							r1.z = min(r1.w, r1.z);
							r1.w = -r1.z + r1.x;
							r1.z = r2.z * r1.w + r1.z;
							r1.w = saturate(r0.w + 0.16666667);
							r2.z = r2.w * r2.w;
							r1.w = min(r1.w, r2.z);
							r2.xy = r2.xy * _AO_CurrOcclusionDepth_TexelSize.zw;
							r2.x = dot(r2.xy, r2.xy);
							r2.x = r2.x * 0.0005;
							r2.x = saturate(r2.x * _AO_TemporalMotionSensibility.x);
							r2.x = -r2.x + 1.0;
							r0.w = r0.w * r2.x + -r1.y;
							r0.w = max(r0.w, 0);
							r0.w = min(r0.w, 0.96);
							r1.y = -r1.z + r1.x;
							r1.y = _AO_TemporalCurveAdj.x * r1.y + r1.z;
							r1.y = -r0.x + r1.y;
							r0.w = r0.w * r1.y + r0.x;
							r1.x = -r1.x + r0.w;
							r1.y = _AO_TemporalMotionSensibility.x + 0.3;
							r1.x = saturate(r1.y * abs(r1.x));
							r1.y = -r0.w + r0.x;
							r0.x = r1.x * r1.y + r0.w;
							r0.w = r1.x * r1.x;
							r0.w = min(r0.w, 0.14285715);
							r0.w = -r0.w + r1.w;
							r1.z = max(r0.w, 0);
							r0.w = r0.x;
						}
						else
						{
							r0.w = r0.x;
							r1.z = 0;
						}
						r0.x = r0.x * r0.x;
						r1.x = min(r0.x, 1.0);
						r0.xz = r0.zz * float2(1.0, 255.0);
						r0.xz = frac(r0.xz);
						r1.y = -r0.z * 0.003921569 + r0.x;
						r0.x = r0.y + -_AO_FadeParams.x;
						r0.x = max(r0.x, 0);
						r0.x = saturate(r0.x * _AO_FadeParams.y);
						r0.y = _AO_FadeValues.z + -_AO_PowExponent.x;
						r0.y = r0.x * r0.y + _AO_PowExponent.x;
						r0.w = max(r0.w, 0);
						r0.w = log2(r0.w);
						r0.y = r0.w * r0.y;
						r2.w = exp2(r0.y);
						r3.xyz = -_AO_Levels.xyz + _AO_FadeToTint.xyz;
						r3.xyz = r0.xxx * r3.xyz + _AO_Levels.xyz;
						r4.xyz = -r3.xyz + (float3)1.0;
						r2.xyz = r2.www * r4.xyz + r3.xyz;
						r0.y = _AO_FadeValues.x + -_AO_Levels.w;
						r0.x = r0.x * r0.y + _AO_Levels.w;
						r2.xyzw = r2.xyzw + (float4)-1.0;
						r2.xyzw = r0.xxxx * r2.xyzw + (float4)1.0;
						r0.x = r2.w;
						r1.w = r0.z;
						o2.xyzw = r1.xywz;
					}
					else
					{
						r0.x = 1.0;
						r2.xyz = (float3)1.0;
						o2.xyzw = (float4)1.0;
					}
					r0.y = 1.0;
					o0.xyzw = r0.yyyx;
					o1.xyz = r2.xyz;
					o1.w = 1.0;
			}
			ENDCG
		}
		Pass
		{
			ZTest Always
			ZWrite Off
			Cull Off
			CGPROGRAM
			#pragma vertex vert
			#pragma fragment frag
			#pragma target 4.0
			#pragma only_renderers d3d11

			Texture2D _AO_CurrOcclusionDepth; SamplerState sampler_AO_CurrOcclusionDepth;
			Texture2D _CameraMotionVectorsTexture; SamplerState sampler_CameraMotionVectorsTexture;
			Texture2D _AO_CurrMotionIntensity; SamplerState sampler_AO_CurrMotionIntensity;
			Texture2D _AO_TemporalAccumm; SamplerState sampler_AO_TemporalAccumm;
			float _AO_TemporalMotionSensibility;
			float4 _AO_CurrOcclusionDepth_TexelSize;
			float _AO_TemporalCurveAdj;
			float2 _AO_FadeParams;
			float4 _AO_FadeValues;
			float _AO_PowExponent;
			float4 _AO_Levels;
			float4 _AO_FadeToTint;

			struct appdata
			{
				float4 POSITION0 : POSITION0;
				float4 TEXCOORD0 : TEXCOORD0;
			};
			struct v2f
			{
				float4 SV_POSITION : SV_POSITION;
				float2 TEXCOORD0 : TEXCOORD0;
			};
			v2f vert(appdata i)
			{
					float4 v0 = i.POSITION0;
					float4 v1 = i.TEXCOORD0;
					float4 o0 = 0;
					float4 o1 = 0;
					float4 r0 = 0;
					o0.xy = v0.xy * (float2)2.0 + (float2)-1.0;
					o0.zw = float2(0, 1.0);
					r0.xy = v0.xy * (float2)2.0 + (float2)-1.0;
					r0.y = r0.y * _ProjectionParams.x;
					r0.xz = r0.xy * (float2)0.5;
					o1.xy = r0.xz + (float2)0.5;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xy;
					return o;
			}

			void frag(v2f i, out float4 o0 : SV_Target0, out float4 o1 : SV_Target1, out float4 o2 : SV_Target2)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xy = i.TEXCOORD0;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0, r7 = 0, r8 = 0, r9 = 0;
					r0.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, v1.xy).xyzw;
					r0.z = asfloat((uint)((r0.y) < (65504.0)) * 0xffffffffu);
					if (asuint(r0.z) != 0u)
					{
						r0.z = r0.y * _ZBufferParams.z;
						r0.w = -r0.y * _ZBufferParams.w + 1.0;
						r0.z = r0.w / r0.z;
						r1.xyzw = _CameraMotionVectorsTexture.Sample(sampler_CameraMotionVectorsTexture, v1.xy).xyzw;
						r2.xy = -r1.xy + v1.xy;
						r1.zw = asfloat((uint2)((r2.xy) < ((float2)0)) * 0xffffffffu);
						r0.w = asfloat(asuint(r1.w) | asuint(r1.z));
						r1.zw = asfloat((uint2)(((float2)1.0) < (r2.xy)) * 0xffffffffu);
						r0.w = asfloat(asuint(r0.w) | asuint(r1.z));
						r0.w = asfloat(asuint(r1.w) | asuint(r0.w));
						if (asuint(r0.w) == 0u)
						{
							r3.xyzw = _AO_CurrMotionIntensity.Sample(sampler_AO_CurrMotionIntensity, v1.xy).xyzw;
							r0.w = asfloat((uint)((0) < (_ProjectionParams.x)) * 0xffffffffu);
							r1.z = -r2.y + 1.0;
							r2.z = (asuint(r0.w) != 0u) ? r1.z : r2.y;
							r2.xyzw = _AO_TemporalAccumm.Sample(sampler_AO_TemporalAccumm, r2.xz).xyzw;
							r0.w = sqrt(r2.x);
							r1.z = dot(r2.yz, float2(1.0, 0.003921569));
							r2.xy = _AO_TemporalMotionSensibility.xx * float2(2e+01, 1e+03) + float2(1.0, 2e+02);
							r1.w = r0.y * r2.x;
							r1.z = r0.z + -r1.z;
							r1.z = saturate(r1.w * abs(r1.z) + -0.02);
							r4.xyzw = _AO_CurrOcclusionDepth_TexelSize.xyxy * float4(0, -1.0, -1.0, 0) + v1.xyxy;
							r5.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, r4.xy).xyzw;
							r4.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, r4.zw).xyzw;
							r6.xyzw = _AO_CurrOcclusionDepth_TexelSize.xyxy * float4(1.0, 0, 0, 1.0) + v1.xyxy;
							r7.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, r6.xy).xyzw;
							r6.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, r6.zw).yzwx;
							r8.x = r5.y;
							r8.y = r4.y;
							r8.z = r7.y;
							r8.w = r6.x;
							r9.xyzw = -r8.xyzw * _ZBufferParams.wwww + (float4)1.0;
							r8.xyzw = r8.xyzw * _ZBufferParams.zzzz;
							r8.xyzw = r9.xyzw / r8.xyzw;
							r8.xyzw = -r0.zzzz + r8.xyzw;
							r8.xyzw = abs(r8.xyzw) * r2.yyyy + (float4)0.1;
							r8.xyzw = (float4)1.0 / r8.xyzw;
							r8.xyzw = saturate(r8.xyzw);
							r8.xyzw = r8.xyzw * r8.xyzw;
							r6.x = r5.x;
							r6.y = r4.x;
							r6.z = r7.x;
							r4.xyzw = -r0.xxxx + r6.xyzw;
							r4.xyzw = r8.xyzw * r4.xyzw + r0.xxxx;
							r1.w = dot((float4)1.0, r4.xyzw);
							r4.xyzw = r4.xyzw * r4.xyzw;
							r2.x = dot((float4)1.0, r4.xyzw);
							r2.y = r1.w * 0.25;
							r2.z = r2.y * r2.y;
							r2.x = r2.x * 0.25 + -r2.z;
							r2.x = max(r2.x, 0);
							r2.x = sqrt(r2.x);
							r2.z = -_AO_TemporalMotionSensibility.x + 1.5;
							r2.z = r2.z * 7.0;
							r2.x = r2.x * r2.z;
							r2.z = -r3.x + 1.0;
							r2.x = r2.z * r2.x;
							r3.y = -r1.z + 1.0;
							r2.x = r2.x * r3.y;
							r2.x = r2.w * r2.x;
							r2.x = max(r2.x, 0);
							r1.w = r1.w * 0.25 + -r2.x;
							r1.w = max(r1.w, 0);
							r2.x = r2.x * 0.75 + r2.y;
							r2.x = min(r2.x, 1.0);
							r2.y = r0.w + -r1.w;
							r3.z = r0.w + -r2.x;
							r2.y = max(abs(r2.y), abs(r3.z));
							r2.y = saturate(r2.y * 3.5 + -0.03);
							r1.w = max(r0.w, r1.w);
							r1.w = min(r2.x, r1.w);
							r2.x = r0.w + -r1.w;
							r1.w = r2.y * r2.x + r1.w;
							r2.x = saturate(r2.w + 0.16666667);
							r2.y = r3.y * r3.y;
							r2.x = min(r2.y, r2.x);
							r2.x = min(r2.z, r2.x);
							r1.xy = r1.xy * _AO_CurrOcclusionDepth_TexelSize.zw;
							r1.x = dot(r1.xy, r1.xy);
							r1.x = r1.x * 0.0005;
							r1.x = saturate(r1.x * _AO_TemporalMotionSensibility.x);
							r1.x = max(r1.x, r3.x);
							r1.x = min(r1.x, 1.0);
							r1.x = -r1.x + 1.0;
							r1.x = r2.w * r1.x + -r1.z;
							r1.x = max(r1.x, 0);
							r1.x = min(r1.x, 0.96);
							r1.y = r0.w + -r1.w;
							r1.y = _AO_TemporalCurveAdj.x * r1.y + r1.w;
							r1.y = -r0.x + r1.y;
							r1.x = r1.x * r1.y + r0.x;
							r0.w = -r0.w + r1.x;
							r1.y = _AO_TemporalMotionSensibility.x + 0.3;
							r0.w = saturate(abs(r0.w) * r1.y);
							r1.y = r0.x + -r1.x;
							r0.x = r0.w * r1.y + r1.x;
							r0.w = r0.w * r0.w;
							r0.w = min(r0.w, 0.14285715);
							r0.w = -r0.w + r2.x;
							r1.z = max(r0.w, 0);
							r0.w = r0.x;
						}
						else
						{
							r0.w = r0.x;
							r1.z = 0;
						}
						r0.x = r0.x * r0.x;
						r1.x = min(r0.x, 1.0);
						r0.xz = r0.zz * float2(1.0, 255.0);
						r0.xz = frac(r0.xz);
						r1.y = -r0.z * 0.003921569 + r0.x;
						r0.x = r0.y + -_AO_FadeParams.x;
						r0.x = max(r0.x, 0);
						r0.x = saturate(r0.x * _AO_FadeParams.y);
						r0.y = _AO_FadeValues.z + -_AO_PowExponent.x;
						r0.y = r0.x * r0.y + _AO_PowExponent.x;
						r0.w = max(r0.w, 0);
						r0.w = log2(r0.w);
						r0.y = r0.w * r0.y;
						r2.w = exp2(r0.y);
						r3.xyz = -_AO_Levels.xyz + _AO_FadeToTint.xyz;
						r3.xyz = r0.xxx * r3.xyz + _AO_Levels.xyz;
						r4.xyz = -r3.xyz + (float3)1.0;
						r2.xyz = r2.www * r4.xyz + r3.xyz;
						r0.y = _AO_FadeValues.x + -_AO_Levels.w;
						r0.x = r0.x * r0.y + _AO_Levels.w;
						r2.xyzw = r2.xyzw + (float4)-1.0;
						r2.xyzw = r0.xxxx * r2.xyzw + (float4)1.0;
						r0.x = r2.w;
						r1.w = r0.z;
						o2.xyzw = r1.xywz;
					}
					else
					{
						r0.x = 1.0;
						r2.xyz = (float3)1.0;
						o2.xyzw = (float4)1.0;
					}
					r0.y = 1.0;
					o0.xyzw = r0.yyyx;
					o1.xyz = r2.xyz;
					o1.w = 1.0;
			}
			ENDCG
		}
		Pass
		{
			ZTest Always
			ZWrite Off
			Cull Off
			CGPROGRAM
			#pragma vertex vert
			#pragma fragment frag
			#pragma target 4.0
			#pragma only_renderers d3d11

			Texture2D _AO_CurrOcclusionDepth; SamplerState sampler_AO_CurrOcclusionDepth;
			Texture2D _AO_GBufferEmission; SamplerState sampler_AO_GBufferEmission;
			Texture2D _AO_GBufferAlbedo; SamplerState sampler_AO_GBufferAlbedo;
			float2 _AO_FadeParams;
			float4 _AO_FadeValues;
			float _AO_PowExponent;
			float4 _AO_Levels;
			float4 _AO_FadeToTint;

			struct appdata
			{
				float4 POSITION0 : POSITION0;
				float4 TEXCOORD0 : TEXCOORD0;
			};
			struct v2f
			{
				float4 SV_POSITION : SV_POSITION;
				float2 TEXCOORD0 : TEXCOORD0;
			};
			v2f vert(appdata i)
			{
					float4 v0 = i.POSITION0;
					float4 v1 = i.TEXCOORD0;
					float4 o0 = 0;
					float4 o1 = 0;
					float4 r0 = 0;
					o0.xy = v0.xy * (float2)2.0 + (float2)-1.0;
					o0.zw = float2(0, 1.0);
					r0.xy = v0.xy * (float2)2.0 + (float2)-1.0;
					r0.y = r0.y * _ProjectionParams.x;
					r0.xz = r0.xy * (float2)0.5;
					o1.xy = r0.xz + (float2)0.5;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xy;
					return o;
			}

			void frag(v2f i, out float4 o0 : SV_Target0, out float4 o1 : SV_Target1)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xy = i.TEXCOORD0;
					o0 = 0;
					o1 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0;
					r0.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, v1.xy).xyzw;
					r0.x = max(r0.x, 0);
					r0.y = r0.y + -_AO_FadeParams.x;
					r0.y = max(r0.y, 0);
					r0.y = saturate(r0.y * _AO_FadeParams.y);
					r0.x = log2(r0.x);
					r0.z = _AO_FadeValues.z + -_AO_PowExponent.x;
					r0.z = r0.y * r0.z + _AO_PowExponent.x;
					r0.x = r0.x * r0.z;
					r1.w = exp2(r0.x);
					r0.xzw = -_AO_Levels.xyz + _AO_FadeToTint.xyz;
					r0.xzw = r0.yyy * r0.xzw + _AO_Levels.xyz;
					r2.xyz = -r0.xzw + (float3)1.0;
					r1.xyz = r1.www * r2.xyz + r0.xzw;
					r1.xyzw = r1.xyzw + (float4)-1.0;
					r0.x = _AO_FadeValues.x + -_AO_Levels.w;
					r0.x = r0.y * r0.x + _AO_Levels.w;
					r0.xyzw = r0.xxxx * r1.xyzw + (float4)1.0;
					r1.xyzw = _AO_GBufferAlbedo.Sample(sampler_AO_GBufferAlbedo, v1.xy).xyzw;
					o0.w = r0.w * r1.w;
					o0.xyz = r1.xyz;
					r1.xyzw = _AO_GBufferEmission.Sample(sampler_AO_GBufferEmission, v1.xy).xyzw;
					r1.xyz = log2(r1.xyz);
					o1.w = r1.w;
					r0.xyz = r0.xyz * -r1.xyz;
					o1.xyz = exp2(-r0.xyz);
			}
			ENDCG
		}
		Pass
		{
			ZTest Always
			ZWrite Off
			Cull Off
			CGPROGRAM
			#pragma vertex vert
			#pragma fragment frag
			#pragma target 4.0
			#pragma only_renderers d3d11

			Texture2D _AO_CurrOcclusionDepth; SamplerState sampler_AO_CurrOcclusionDepth;
			Texture2D _AO_TemporalAccumm; SamplerState sampler_AO_TemporalAccumm;
			Texture2D _AO_GBufferEmission; SamplerState sampler_AO_GBufferEmission;
			Texture2D _AO_GBufferAlbedo; SamplerState sampler_AO_GBufferAlbedo;
			float4x4 _AO_InvViewProjMatrixLeft;
			float4x4 _AO_PrevViewProjMatrixLeft;
			float _AO_TemporalMotionSensibility;
			float2 _AO_FadeParams;
			float4 _AO_FadeValues;
			float _AO_Radius;
			float _AO_HalfProjScale;
			float4 _AO_TemporalAccumm_TexelSize;
			float _AO_TemporalDirections;
			float4 _AO_CurrOcclusionDepth_TexelSize;
			float _AO_TemporalCurveAdj;
			float _AO_PowExponent;
			float4 _AO_Levels;
			float4 _AO_FadeToTint;

			struct appdata
			{
				float4 POSITION0 : POSITION0;
				float4 TEXCOORD0 : TEXCOORD0;
			};
			struct v2f
			{
				float4 SV_POSITION : SV_POSITION;
				float2 TEXCOORD0 : TEXCOORD0;
			};
			v2f vert(appdata i)
			{
					float4 v0 = i.POSITION0;
					float4 v1 = i.TEXCOORD0;
					float4 o0 = 0;
					float4 o1 = 0;
					float4 r0 = 0;
					o0.xy = v0.xy * (float2)2.0 + (float2)-1.0;
					o0.zw = float2(0, 1.0);
					r0.xy = v0.xy * (float2)2.0 + (float2)-1.0;
					r0.y = r0.y * _ProjectionParams.x;
					r0.xz = r0.xy * (float2)0.5;
					o1.xy = r0.xz + (float2)0.5;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xy;
					return o;
			}

			void frag(v2f i, out float4 o0 : SV_Target0, out float4 o1 : SV_Target1, out float4 o2 : SV_Target2)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xy = i.TEXCOORD0;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0, r7 = 0, r8 = 0, r9 = 0;
					r0.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, v1.xy).xyzw;
					r0.z = asfloat((uint)((r0.y) < (65504.0)) * 0xffffffffu);
					if (asuint(r0.z) != 0u)
					{
						r0.z = r0.y * _ZBufferParams.z;
						r0.w = -r0.y * _ZBufferParams.w + 1.0;
						r0.z = r0.w / r0.z;
						r0.w = -r0.z + 1.0;
						r1.xy = v1.xy * (float2)2.0 + (float2)-1.0;
						r0.w = -r0.w + 1.0;
						r2.xyzw = r1.yyyy * transpose(_AO_InvViewProjMatrixLeft)[1].xyzw;
						r1.xyzw = transpose(_AO_InvViewProjMatrixLeft)[0].xyzw * r1.xxxx + r2.xyzw;
						r1.xyzw = transpose(_AO_InvViewProjMatrixLeft)[2].xyzw * r0.wwww + r1.xyzw;
						r1.xyzw = r1.xyzw + transpose(_AO_InvViewProjMatrixLeft)[3].xyzw;
						r1.xyzw = r1.xyzw / r1.wwww;
						r2.xyz = r1.yyy * transpose(_AO_PrevViewProjMatrixLeft)[1].xyw;
						r2.xyz = transpose(_AO_PrevViewProjMatrixLeft)[0].xyw * r1.xxx + r2.xyz;
						r1.xyz = transpose(_AO_PrevViewProjMatrixLeft)[2].xyw * r1.zzz + r2.xyz;
						r1.xyz = transpose(_AO_PrevViewProjMatrixLeft)[3].xyw * r1.www + r1.xyz;
						r1.xy = r1.xy / r1.zz;
						r1.xy = r1.xy * (float2)0.5 + (float2)0.5;
						r2.xy = asfloat((uint2)((r1.xy) < ((float2)0)) * 0xffffffffu);
						r0.w = asfloat(asuint(r2.y) | asuint(r2.x));
						r2.xy = asfloat((uint2)(((float2)1.0) < (r1.xy)) * 0xffffffffu);
						r0.w = asfloat(asuint(r0.w) | asuint(r2.x));
						r0.w = asfloat(asuint(r2.y) | asuint(r0.w));
						if (asuint(r0.w) == 0u)
						{
							r2.xy = -r1.xy + v1.xy;
							r0.w = asfloat((uint)((0) < (_ProjectionParams.x)) * 0xffffffffu);
							r1.w = -r1.y + 1.0;
							r1.z = (asuint(r0.w) != 0u) ? r1.w : r1.y;
							r1.xyzw = _AO_TemporalAccumm.Sample(sampler_AO_TemporalAccumm, r1.xz).xyzw;
							r1.y = dot(r1.yz, float2(1.0, 0.003921569));
							r3.xyz = _AO_TemporalMotionSensibility.xxx * float3(0.5, 2e+01, 1e+03) + float3(0.5, 1.0, 2e+02);
							r1.z = r0.y * r3.y;
							r1.y = r0.z + -r1.y;
							r1.y = saturate(r1.z * abs(r1.y) + -0.02);
							r1.z = r0.y + -_AO_FadeParams.x;
							r1.z = max(r1.z, 0);
							r1.z = saturate(r1.z * _AO_FadeParams.y);
							r2.z = _AO_FadeValues.y + -_AO_Radius.x;
							r1.z = r1.z * r2.z + _AO_Radius.x;
							r1.z = r1.z * _AO_HalfProjScale.x;
							r1.z = r1.z * 0.5;
							r1.z = r1.z / r0.y;
							r1.z = min(r1.z, 512.0);
							r1.z = max(r1.z, 2.0);
							r2.zw = v1.xy * _AO_TemporalAccumm_TexelSize.zw;
							r3.yw = asfloat((int2)(r2.zw));
							r3.y = asfloat(-asint(r3.y) + asint(r3.w));
							r3.y = asfloat(asuint(r3.y) & 0x00000003u);
							r3.y = (float)asint(r3.y);
							r1.z = r1.z * r3.y;
							r2.zw = trunc(r2.zw);
							r2.z = dot(r2.zw, float2(0.06711056, 0.00583715));
							r2.z = frac(r2.z);
							r2.z = r2.z * 52.982918;
							r2.z = frac(r2.z);
							r2.z = r2.z + _AO_TemporalDirections.x;
							r2.z = r2.z * 3.1415927;
							float4 sc61 = 0; sc61.x = sin(r2.z);
							r5.x = cos(r2.z);
							r4.x = sc61.x;
							r1.z = r1.z * 0.25 + 2.0;
							r5.y = r4.x;
							r2.zw = r1.zz * r5.xy;
							r4.xy = -r2.zw * _AO_TemporalAccumm_TexelSize.xy + v1.xy;
							r1.z = -r4.y + 1.0;
							r4.z = (asuint(r0.w) != 0u) ? r1.z : r4.y;
							r4.xyzw = _AO_TemporalAccumm.Sample(sampler_AO_TemporalAccumm, r4.xz).xyzw;
							r4.xy = r2.zw * _AO_TemporalAccumm_TexelSize.xy + v1.xy;
							r1.z = -r4.y + 1.0;
							r4.z = (asuint(r0.w) != 0u) ? r1.z : r4.y;
							r5.xyzw = _AO_TemporalAccumm.Sample(sampler_AO_TemporalAccumm, r4.xz).xyzw;
							r0.w = min(r4.w, r5.w);
							r0.w = min(r0.w, r1.w);
							r3.x = saturate(r3.x);
							r0.w = -r1.w + r0.w;
							r0.w = r3.x * r0.w + r1.w;
							r4.xyzw = _AO_CurrOcclusionDepth_TexelSize.xyxy * float4(0, -1.0, -1.0, 0) + v1.xyxy;
							r5.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, r4.xy).xyzw;
							r4.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, r4.zw).xyzw;
							r6.xyzw = _AO_CurrOcclusionDepth_TexelSize.xyxy * float4(1.0, 0, 0, 1.0) + v1.xyxy;
							r7.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, r6.xy).xyzw;
							r6.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, r6.zw).yzwx;
							r8.x = r5.y;
							r8.y = r4.y;
							r8.z = r7.y;
							r8.w = r6.x;
							r9.xyzw = -r8.xyzw * _ZBufferParams.wwww + (float4)1.0;
							r8.xyzw = r8.xyzw * _ZBufferParams.zzzz;
							r8.xyzw = r9.xyzw / r8.xyzw;
							r8.xyzw = -r0.zzzz + r8.xyzw;
							r3.xyzw = abs(r8.xyzw) * r3.zzzz + (float4)0.1;
							r3.xyzw = (float4)1.0 / r3.xyzw;
							r3.xyzw = saturate(r3.xyzw);
							r3.xyzw = r3.xyzw * r3.xyzw;
							r6.x = r5.x;
							r6.y = r4.x;
							r6.z = r7.x;
							r4.xyzw = -r0.xxxx + r6.xyzw;
							r3.xyzw = r3.xyzw * r4.xyzw + r0.xxxx;
							r1.z = dot((float4)1.0, r3.xyzw);
							r3.xyzw = r3.xyzw * r3.xyzw;
							r1.w = dot((float4)1.0, r3.xyzw);
							r2.z = r1.z * 0.25;
							r2.w = r2.z * r2.z;
							r1.w = r1.w * 0.25 + -r2.w;
							r1.w = max(r1.w, 0);
							r1.xw = sqrt(r1.xw);
							r2.w = -_AO_TemporalMotionSensibility.x + 1.5;
							r2.w = r2.w * 7.0;
							r1.w = r1.w * r2.w;
							r2.w = -r1.y + 1.0;
							r1.w = r1.w * r2.w;
							r1.w = r0.w * r1.w;
							r1.w = max(r1.w, 0);
							r1.z = r1.z * 0.25 + -r1.w;
							r1.z = max(r1.z, 0);
							r1.w = r1.w * 0.75 + r2.z;
							r1.w = min(r1.w, 1.0);
							r2.z = -r1.z + r1.x;
							r3.x = -r1.w + r1.x;
							r2.z = max(abs(r2.z), abs(r3.x));
							r2.z = saturate(r2.z * 3.5 + -0.03);
							r1.z = max(r1.z, r1.x);
							r1.z = min(r1.w, r1.z);
							r1.w = -r1.z + r1.x;
							r1.z = r2.z * r1.w + r1.z;
							r1.w = saturate(r0.w + 0.16666667);
							r2.z = r2.w * r2.w;
							r1.w = min(r1.w, r2.z);
							r2.xy = r2.xy * _AO_CurrOcclusionDepth_TexelSize.zw;
							r2.x = dot(r2.xy, r2.xy);
							r2.x = r2.x * 0.0005;
							r2.x = saturate(r2.x * _AO_TemporalMotionSensibility.x);
							r2.x = -r2.x + 1.0;
							r0.w = r0.w * r2.x + -r1.y;
							r0.w = max(r0.w, 0);
							r0.w = min(r0.w, 0.96);
							r1.y = -r1.z + r1.x;
							r1.y = _AO_TemporalCurveAdj.x * r1.y + r1.z;
							r1.y = -r0.x + r1.y;
							r0.w = r0.w * r1.y + r0.x;
							r1.x = -r1.x + r0.w;
							r1.y = _AO_TemporalMotionSensibility.x + 0.3;
							r1.x = saturate(r1.y * abs(r1.x));
							r1.y = -r0.w + r0.x;
							r0.x = r1.x * r1.y + r0.w;
							r0.w = r1.x * r1.x;
							r0.w = min(r0.w, 0.14285715);
							r0.w = -r0.w + r1.w;
							r1.z = max(r0.w, 0);
							r0.w = r0.x;
						}
						else
						{
							r0.w = r0.x;
							r1.z = 0;
						}
						r0.x = r0.x * r0.x;
						r1.x = min(r0.x, 1.0);
						r0.xz = r0.zz * float2(1.0, 255.0);
						r0.xz = frac(r0.xz);
						r1.y = -r0.z * 0.003921569 + r0.x;
						r0.x = r0.y + -_AO_FadeParams.x;
						r0.x = max(r0.x, 0);
						r0.x = saturate(r0.x * _AO_FadeParams.y);
						r0.y = _AO_FadeValues.z + -_AO_PowExponent.x;
						r0.y = r0.x * r0.y + _AO_PowExponent.x;
						r0.w = max(r0.w, 0);
						r0.w = log2(r0.w);
						r0.y = r0.w * r0.y;
						r2.w = exp2(r0.y);
						r3.xyz = -_AO_Levels.xyz + _AO_FadeToTint.xyz;
						r3.xyz = r0.xxx * r3.xyz + _AO_Levels.xyz;
						r4.xyz = -r3.xyz + (float3)1.0;
						r2.xyz = r2.www * r4.xyz + r3.xyz;
						r0.y = _AO_FadeValues.x + -_AO_Levels.w;
						r0.x = r0.x * r0.y + _AO_Levels.w;
						r2.xyzw = r2.xyzw + (float4)-1.0;
						r2.xyzw = r0.xxxx * r2.xyzw + (float4)1.0;
						r3.xyzw = _AO_GBufferEmission.Sample(sampler_AO_GBufferEmission, v1.xy).xyzw;
						r4.xyzw = _AO_GBufferAlbedo.Sample(sampler_AO_GBufferAlbedo, v1.xy).xyzw;
						r0.xyw = log2(r3.xyz);
						r0.xyw = r2.xyz * -r0.xyw;
						o0.w = r2.w * r4.w;
						o1.xyz = exp2(-r0.xyw);
						o0.xyz = r4.xyz;
						o1.w = r3.w;
						r1.w = r0.z;
						o2.xyzw = r1.xywz;
					}
					else
					{
						o1.xyzw = _AO_GBufferEmission.Sample(sampler_AO_GBufferEmission, v1.xy).xyzw;
						o0.xyzw = _AO_GBufferAlbedo.Sample(sampler_AO_GBufferAlbedo, v1.xy).xyzw;
						o2.xyzw = (float4)1.0;
					}
			}
			ENDCG
		}
		Pass
		{
			ZTest Always
			ZWrite Off
			Cull Off
			CGPROGRAM
			#pragma vertex vert
			#pragma fragment frag
			#pragma target 4.0
			#pragma only_renderers d3d11

			Texture2D _AO_CurrOcclusionDepth; SamplerState sampler_AO_CurrOcclusionDepth;
			Texture2D _CameraMotionVectorsTexture; SamplerState sampler_CameraMotionVectorsTexture;
			Texture2D _AO_CurrMotionIntensity; SamplerState sampler_AO_CurrMotionIntensity;
			Texture2D _AO_TemporalAccumm; SamplerState sampler_AO_TemporalAccumm;
			Texture2D _AO_GBufferEmission; SamplerState sampler_AO_GBufferEmission;
			Texture2D _AO_GBufferAlbedo; SamplerState sampler_AO_GBufferAlbedo;
			float _AO_TemporalMotionSensibility;
			float4 _AO_CurrOcclusionDepth_TexelSize;
			float _AO_TemporalCurveAdj;
			float2 _AO_FadeParams;
			float4 _AO_FadeValues;
			float _AO_PowExponent;
			float4 _AO_Levels;
			float4 _AO_FadeToTint;

			struct appdata
			{
				float4 POSITION0 : POSITION0;
				float4 TEXCOORD0 : TEXCOORD0;
			};
			struct v2f
			{
				float4 SV_POSITION : SV_POSITION;
				float2 TEXCOORD0 : TEXCOORD0;
			};
			v2f vert(appdata i)
			{
					float4 v0 = i.POSITION0;
					float4 v1 = i.TEXCOORD0;
					float4 o0 = 0;
					float4 o1 = 0;
					float4 r0 = 0;
					o0.xy = v0.xy * (float2)2.0 + (float2)-1.0;
					o0.zw = float2(0, 1.0);
					r0.xy = v0.xy * (float2)2.0 + (float2)-1.0;
					r0.y = r0.y * _ProjectionParams.x;
					r0.xz = r0.xy * (float2)0.5;
					o1.xy = r0.xz + (float2)0.5;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xy;
					return o;
			}

			void frag(v2f i, out float4 o0 : SV_Target0, out float4 o1 : SV_Target1, out float4 o2 : SV_Target2)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xy = i.TEXCOORD0;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0, r7 = 0, r8 = 0, r9 = 0;
					r0.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, v1.xy).xyzw;
					r0.z = asfloat((uint)((r0.y) < (65504.0)) * 0xffffffffu);
					if (asuint(r0.z) != 0u)
					{
						r0.z = r0.y * _ZBufferParams.z;
						r0.w = -r0.y * _ZBufferParams.w + 1.0;
						r0.z = r0.w / r0.z;
						r1.xyzw = _CameraMotionVectorsTexture.Sample(sampler_CameraMotionVectorsTexture, v1.xy).xyzw;
						r2.xy = -r1.xy + v1.xy;
						r1.zw = asfloat((uint2)((r2.xy) < ((float2)0)) * 0xffffffffu);
						r0.w = asfloat(asuint(r1.w) | asuint(r1.z));
						r1.zw = asfloat((uint2)(((float2)1.0) < (r2.xy)) * 0xffffffffu);
						r0.w = asfloat(asuint(r0.w) | asuint(r1.z));
						r0.w = asfloat(asuint(r1.w) | asuint(r0.w));
						if (asuint(r0.w) == 0u)
						{
							r3.xyzw = _AO_CurrMotionIntensity.Sample(sampler_AO_CurrMotionIntensity, v1.xy).xyzw;
							r0.w = asfloat((uint)((0) < (_ProjectionParams.x)) * 0xffffffffu);
							r1.z = -r2.y + 1.0;
							r2.z = (asuint(r0.w) != 0u) ? r1.z : r2.y;
							r2.xyzw = _AO_TemporalAccumm.Sample(sampler_AO_TemporalAccumm, r2.xz).xyzw;
							r0.w = sqrt(r2.x);
							r1.z = dot(r2.yz, float2(1.0, 0.003921569));
							r2.xy = _AO_TemporalMotionSensibility.xx * float2(2e+01, 1e+03) + float2(1.0, 2e+02);
							r1.w = r0.y * r2.x;
							r1.z = r0.z + -r1.z;
							r1.z = saturate(r1.w * abs(r1.z) + -0.02);
							r4.xyzw = _AO_CurrOcclusionDepth_TexelSize.xyxy * float4(0, -1.0, -1.0, 0) + v1.xyxy;
							r5.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, r4.xy).xyzw;
							r4.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, r4.zw).xyzw;
							r6.xyzw = _AO_CurrOcclusionDepth_TexelSize.xyxy * float4(1.0, 0, 0, 1.0) + v1.xyxy;
							r7.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, r6.xy).xyzw;
							r6.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, r6.zw).yzwx;
							r8.x = r5.y;
							r8.y = r4.y;
							r8.z = r7.y;
							r8.w = r6.x;
							r9.xyzw = -r8.xyzw * _ZBufferParams.wwww + (float4)1.0;
							r8.xyzw = r8.xyzw * _ZBufferParams.zzzz;
							r8.xyzw = r9.xyzw / r8.xyzw;
							r8.xyzw = -r0.zzzz + r8.xyzw;
							r8.xyzw = abs(r8.xyzw) * r2.yyyy + (float4)0.1;
							r8.xyzw = (float4)1.0 / r8.xyzw;
							r8.xyzw = saturate(r8.xyzw);
							r8.xyzw = r8.xyzw * r8.xyzw;
							r6.x = r5.x;
							r6.y = r4.x;
							r6.z = r7.x;
							r4.xyzw = -r0.xxxx + r6.xyzw;
							r4.xyzw = r8.xyzw * r4.xyzw + r0.xxxx;
							r1.w = dot((float4)1.0, r4.xyzw);
							r4.xyzw = r4.xyzw * r4.xyzw;
							r2.x = dot((float4)1.0, r4.xyzw);
							r2.y = r1.w * 0.25;
							r2.z = r2.y * r2.y;
							r2.x = r2.x * 0.25 + -r2.z;
							r2.x = max(r2.x, 0);
							r2.x = sqrt(r2.x);
							r2.z = -_AO_TemporalMotionSensibility.x + 1.5;
							r2.z = r2.z * 7.0;
							r2.x = r2.x * r2.z;
							r2.z = -r3.x + 1.0;
							r2.x = r2.z * r2.x;
							r3.y = -r1.z + 1.0;
							r2.x = r2.x * r3.y;
							r2.x = r2.w * r2.x;
							r2.x = max(r2.x, 0);
							r1.w = r1.w * 0.25 + -r2.x;
							r1.w = max(r1.w, 0);
							r2.x = r2.x * 0.75 + r2.y;
							r2.x = min(r2.x, 1.0);
							r2.y = r0.w + -r1.w;
							r3.z = r0.w + -r2.x;
							r2.y = max(abs(r2.y), abs(r3.z));
							r2.y = saturate(r2.y * 3.5 + -0.03);
							r1.w = max(r0.w, r1.w);
							r1.w = min(r2.x, r1.w);
							r2.x = r0.w + -r1.w;
							r1.w = r2.y * r2.x + r1.w;
							r2.x = saturate(r2.w + 0.16666667);
							r2.y = r3.y * r3.y;
							r2.x = min(r2.y, r2.x);
							r2.x = min(r2.z, r2.x);
							r1.xy = r1.xy * _AO_CurrOcclusionDepth_TexelSize.zw;
							r1.x = dot(r1.xy, r1.xy);
							r1.x = r1.x * 0.0005;
							r1.x = saturate(r1.x * _AO_TemporalMotionSensibility.x);
							r1.x = max(r1.x, r3.x);
							r1.x = min(r1.x, 1.0);
							r1.x = -r1.x + 1.0;
							r1.x = r2.w * r1.x + -r1.z;
							r1.x = max(r1.x, 0);
							r1.x = min(r1.x, 0.96);
							r1.y = r0.w + -r1.w;
							r1.y = _AO_TemporalCurveAdj.x * r1.y + r1.w;
							r1.y = -r0.x + r1.y;
							r1.x = r1.x * r1.y + r0.x;
							r0.w = -r0.w + r1.x;
							r1.y = _AO_TemporalMotionSensibility.x + 0.3;
							r0.w = saturate(abs(r0.w) * r1.y);
							r1.y = r0.x + -r1.x;
							r0.x = r0.w * r1.y + r1.x;
							r0.w = r0.w * r0.w;
							r0.w = min(r0.w, 0.14285715);
							r0.w = -r0.w + r2.x;
							r1.z = max(r0.w, 0);
							r0.w = r0.x;
						}
						else
						{
							r0.w = r0.x;
							r1.z = 0;
						}
						r0.x = r0.x * r0.x;
						r1.x = min(r0.x, 1.0);
						r0.xz = r0.zz * float2(1.0, 255.0);
						r0.xz = frac(r0.xz);
						r1.y = -r0.z * 0.003921569 + r0.x;
						r0.x = r0.y + -_AO_FadeParams.x;
						r0.x = max(r0.x, 0);
						r0.x = saturate(r0.x * _AO_FadeParams.y);
						r0.y = _AO_FadeValues.z + -_AO_PowExponent.x;
						r0.y = r0.x * r0.y + _AO_PowExponent.x;
						r0.w = max(r0.w, 0);
						r0.w = log2(r0.w);
						r0.y = r0.w * r0.y;
						r2.w = exp2(r0.y);
						r3.xyz = -_AO_Levels.xyz + _AO_FadeToTint.xyz;
						r3.xyz = r0.xxx * r3.xyz + _AO_Levels.xyz;
						r4.xyz = -r3.xyz + (float3)1.0;
						r2.xyz = r2.www * r4.xyz + r3.xyz;
						r0.y = _AO_FadeValues.x + -_AO_Levels.w;
						r0.x = r0.x * r0.y + _AO_Levels.w;
						r2.xyzw = r2.xyzw + (float4)-1.0;
						r2.xyzw = r0.xxxx * r2.xyzw + (float4)1.0;
						r3.xyzw = _AO_GBufferEmission.Sample(sampler_AO_GBufferEmission, v1.xy).xyzw;
						r4.xyzw = _AO_GBufferAlbedo.Sample(sampler_AO_GBufferAlbedo, v1.xy).xyzw;
						r0.xyw = log2(r3.xyz);
						r0.xyw = r2.xyz * -r0.xyw;
						o0.w = r2.w * r4.w;
						o1.xyz = exp2(-r0.xyw);
						o0.xyz = r4.xyz;
						o1.w = r3.w;
						r1.w = r0.z;
						o2.xyzw = r1.xywz;
					}
					else
					{
						o1.xyzw = _AO_GBufferEmission.Sample(sampler_AO_GBufferEmission, v1.xy).xyzw;
						o0.xyzw = _AO_GBufferAlbedo.Sample(sampler_AO_GBufferAlbedo, v1.xy).xyzw;
						o2.xyzw = (float4)1.0;
					}
			}
			ENDCG
		}
		Pass
		{
			Blend DstColor Zero
			ZTest Always
			ZWrite Off
			Cull Off
			CGPROGRAM
			#pragma vertex vert
			#pragma fragment frag
			#pragma target 4.0
			#pragma only_renderers d3d11

			Texture2D _AO_CurrOcclusionDepth; SamplerState sampler_AO_CurrOcclusionDepth;
			float2 _AO_FadeParams;
			float4 _AO_FadeValues;
			float _AO_PowExponent;
			float4 _AO_Levels;
			float4 _AO_FadeToTint;

			struct appdata
			{
				float4 POSITION0 : POSITION0;
				float4 TEXCOORD0 : TEXCOORD0;
			};
			struct v2f
			{
				float4 SV_POSITION : SV_POSITION;
				float2 TEXCOORD0 : TEXCOORD0;
			};
			v2f vert(appdata i)
			{
					float4 v0 = i.POSITION0;
					float4 v1 = i.TEXCOORD0;
					float4 o0 = 0;
					float4 o1 = 0;
					float4 r0 = 0;
					o0.xy = v0.xy * (float2)2.0 + (float2)-1.0;
					o0.zw = float2(0, 1.0);
					r0.xy = v0.xy * (float2)2.0 + (float2)-1.0;
					r0.y = r0.y * _ProjectionParams.x;
					r0.xz = r0.xy * (float2)0.5;
					o1.xy = r0.xz + (float2)0.5;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xy;
					return o;
			}

			void frag(v2f i, out float4 o0 : SV_Target0)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xy = i.TEXCOORD0;
					o0 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0;
					r0.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, v1.xy).xyzw;
					r0.x = max(r0.x, 0);
					r0.y = r0.y + -_AO_FadeParams.x;
					r0.y = max(r0.y, 0);
					r0.y = saturate(r0.y * _AO_FadeParams.y);
					r0.x = log2(r0.x);
					r0.z = _AO_FadeValues.z + -_AO_PowExponent.x;
					r0.z = r0.y * r0.z + _AO_PowExponent.x;
					r0.x = r0.x * r0.z;
					r0.x = exp2(r0.x);
					r1.xyz = -_AO_Levels.xyz + _AO_FadeToTint.xyz;
					r1.xyz = r0.yyy * r1.xyz + _AO_Levels.xyz;
					r2.xyz = -r1.xyz + (float3)1.0;
					r0.xzw = r0.xxx * r2.xyz + r1.xyz;
					r0.xzw = r0.xzw + (float3)-1.0;
					r1.x = _AO_FadeValues.x + -_AO_Levels.w;
					r0.y = r0.y * r1.x + _AO_Levels.w;
					o0.xyz = r0.yyy * r0.xzw + (float3)1.0;
					o0.w = 1.0;
			}
			ENDCG
		}
		Pass
		{
			ZTest Always
			ZWrite Off
			Cull Off
			CGPROGRAM
			#pragma vertex vert
			#pragma fragment frag
			#pragma target 4.0
			#pragma only_renderers d3d11

			Texture2D _AO_CurrOcclusionDepth; SamplerState sampler_AO_CurrOcclusionDepth;
			Texture2D _AO_TemporalAccumm; SamplerState sampler_AO_TemporalAccumm;
			float4x4 _AO_InvViewProjMatrixLeft;
			float4x4 _AO_PrevViewProjMatrixLeft;
			float _AO_TemporalMotionSensibility;
			float2 _AO_FadeParams;
			float4 _AO_FadeValues;
			float _AO_Radius;
			float _AO_HalfProjScale;
			float4 _AO_TemporalAccumm_TexelSize;
			float _AO_TemporalDirections;
			float4 _AO_CurrOcclusionDepth_TexelSize;
			float _AO_TemporalCurveAdj;
			float _AO_PowExponent;
			float4 _AO_Levels;
			float4 _AO_FadeToTint;

			struct appdata
			{
				float4 POSITION0 : POSITION0;
				float4 TEXCOORD0 : TEXCOORD0;
			};
			struct v2f
			{
				float4 SV_POSITION : SV_POSITION;
				float2 TEXCOORD0 : TEXCOORD0;
			};
			v2f vert(appdata i)
			{
					float4 v0 = i.POSITION0;
					float4 v1 = i.TEXCOORD0;
					float4 o0 = 0;
					float4 o1 = 0;
					float4 r0 = 0;
					o0.xy = v0.xy * (float2)2.0 + (float2)-1.0;
					o0.zw = float2(0, 1.0);
					r0.xy = v0.xy * (float2)2.0 + (float2)-1.0;
					r0.y = r0.y * _ProjectionParams.x;
					r0.xz = r0.xy * (float2)0.5;
					o1.xy = r0.xz + (float2)0.5;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xy;
					return o;
			}

			void frag(v2f i, out float4 o0 : SV_Target0, out float4 o1 : SV_Target1)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xy = i.TEXCOORD0;
					o0 = 0;
					o1 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0, r7 = 0, r8 = 0, r9 = 0;
					r0.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, v1.xy).xyzw;
					r0.z = asfloat((uint)((r0.y) < (65504.0)) * 0xffffffffu);
					if (asuint(r0.z) != 0u)
					{
						r0.z = r0.y * _ZBufferParams.z;
						r0.w = -r0.y * _ZBufferParams.w + 1.0;
						r0.z = r0.w / r0.z;
						r0.w = -r0.z + 1.0;
						r1.xy = v1.xy * (float2)2.0 + (float2)-1.0;
						r0.w = -r0.w + 1.0;
						r2.xyzw = r1.yyyy * transpose(_AO_InvViewProjMatrixLeft)[1].xyzw;
						r1.xyzw = transpose(_AO_InvViewProjMatrixLeft)[0].xyzw * r1.xxxx + r2.xyzw;
						r1.xyzw = transpose(_AO_InvViewProjMatrixLeft)[2].xyzw * r0.wwww + r1.xyzw;
						r1.xyzw = r1.xyzw + transpose(_AO_InvViewProjMatrixLeft)[3].xyzw;
						r1.xyzw = r1.xyzw / r1.wwww;
						r2.xyz = r1.yyy * transpose(_AO_PrevViewProjMatrixLeft)[1].xyw;
						r2.xyz = transpose(_AO_PrevViewProjMatrixLeft)[0].xyw * r1.xxx + r2.xyz;
						r1.xyz = transpose(_AO_PrevViewProjMatrixLeft)[2].xyw * r1.zzz + r2.xyz;
						r1.xyz = transpose(_AO_PrevViewProjMatrixLeft)[3].xyw * r1.www + r1.xyz;
						r1.xy = r1.xy / r1.zz;
						r1.xy = r1.xy * (float2)0.5 + (float2)0.5;
						r2.xy = asfloat((uint2)((r1.xy) < ((float2)0)) * 0xffffffffu);
						r0.w = asfloat(asuint(r2.y) | asuint(r2.x));
						r2.xy = asfloat((uint2)(((float2)1.0) < (r1.xy)) * 0xffffffffu);
						r0.w = asfloat(asuint(r0.w) | asuint(r2.x));
						r0.w = asfloat(asuint(r2.y) | asuint(r0.w));
						if (asuint(r0.w) == 0u)
						{
							r2.xy = -r1.xy + v1.xy;
							r0.w = asfloat((uint)((0) < (_ProjectionParams.x)) * 0xffffffffu);
							r1.w = -r1.y + 1.0;
							r1.z = (asuint(r0.w) != 0u) ? r1.w : r1.y;
							r1.xyzw = _AO_TemporalAccumm.Sample(sampler_AO_TemporalAccumm, r1.xz).xyzw;
							r1.y = dot(r1.yz, float2(1.0, 0.003921569));
							r3.xyz = _AO_TemporalMotionSensibility.xxx * float3(0.5, 2e+01, 1e+03) + float3(0.5, 1.0, 2e+02);
							r1.z = r0.y * r3.y;
							r1.y = r0.z + -r1.y;
							r1.y = saturate(r1.z * abs(r1.y) + -0.02);
							r1.z = r0.y + -_AO_FadeParams.x;
							r1.z = max(r1.z, 0);
							r1.z = saturate(r1.z * _AO_FadeParams.y);
							r2.z = _AO_FadeValues.y + -_AO_Radius.x;
							r1.z = r1.z * r2.z + _AO_Radius.x;
							r1.z = r1.z * 0.5;
							r1.z = r1.z * _AO_HalfProjScale.x;
							r1.z = r1.z / r0.y;
							r1.z = min(r1.z, 512.0);
							r1.z = max(r1.z, 2.0);
							r2.zw = v1.xy * _AO_TemporalAccumm_TexelSize.zw;
							r3.yw = asfloat((int2)(r2.zw));
							r3.y = asfloat(-asint(r3.y) + asint(r3.w));
							r3.y = asfloat(asuint(r3.y) & 0x00000003u);
							r3.y = (float)asint(r3.y);
							r1.z = r1.z * r3.y;
							r2.zw = trunc(r2.zw);
							r2.z = dot(r2.zw, float2(0.06711056, 0.00583715));
							r2.z = frac(r2.z);
							r2.z = r2.z * 52.982918;
							r2.z = frac(r2.z);
							r2.z = r2.z + _AO_TemporalDirections.x;
							r2.z = r2.z * 3.1415927;
							float4 sc61 = 0; sc61.x = sin(r2.z);
							r5.x = cos(r2.z);
							r4.x = sc61.x;
							r1.z = r1.z * 0.25 + 2.0;
							r5.y = r4.x;
							r2.zw = r1.zz * r5.xy;
							r4.xy = -r2.zw * _AO_TemporalAccumm_TexelSize.xy + v1.xy;
							r1.z = -r4.y + 1.0;
							r4.z = (asuint(r0.w) != 0u) ? r1.z : r4.y;
							r4.xyzw = _AO_TemporalAccumm.Sample(sampler_AO_TemporalAccumm, r4.xz).xyzw;
							r4.xy = r2.zw * _AO_TemporalAccumm_TexelSize.xy + v1.xy;
							r1.z = -r4.y + 1.0;
							r4.z = (asuint(r0.w) != 0u) ? r1.z : r4.y;
							r5.xyzw = _AO_TemporalAccumm.Sample(sampler_AO_TemporalAccumm, r4.xz).xyzw;
							r0.w = min(r4.w, r5.w);
							r0.w = min(r0.w, r1.w);
							r3.x = saturate(r3.x);
							r0.w = -r1.w + r0.w;
							r0.w = r3.x * r0.w + r1.w;
							r4.xyzw = _AO_CurrOcclusionDepth_TexelSize.xyxy * float4(0, -1.0, -1.0, 0) + v1.xyxy;
							r5.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, r4.xy).xyzw;
							r4.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, r4.zw).xyzw;
							r6.xyzw = _AO_CurrOcclusionDepth_TexelSize.xyxy * float4(1.0, 0, 0, 1.0) + v1.xyxy;
							r7.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, r6.xy).xyzw;
							r6.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, r6.zw).yzwx;
							r8.x = r5.y;
							r8.y = r4.y;
							r8.z = r7.y;
							r8.w = r6.x;
							r9.xyzw = -r8.xyzw * _ZBufferParams.wwww + (float4)1.0;
							r8.xyzw = r8.xyzw * _ZBufferParams.zzzz;
							r8.xyzw = r9.xyzw / r8.xyzw;
							r8.xyzw = -r0.zzzz + r8.xyzw;
							r3.xyzw = abs(r8.xyzw) * r3.zzzz + (float4)0.1;
							r3.xyzw = (float4)1.0 / r3.xyzw;
							r3.xyzw = saturate(r3.xyzw);
							r3.xyzw = r3.xyzw * r3.xyzw;
							r6.x = r5.x;
							r6.y = r4.x;
							r6.z = r7.x;
							r4.xyzw = -r0.xxxx + r6.xyzw;
							r3.xyzw = r3.xyzw * r4.xyzw + r0.xxxx;
							r1.z = dot((float4)1.0, r3.xyzw);
							r3.xyzw = r3.xyzw * r3.xyzw;
							r1.w = dot((float4)1.0, r3.xyzw);
							r2.z = r1.z * 0.25;
							r2.w = r2.z * r2.z;
							r1.w = r1.w * 0.25 + -r2.w;
							r1.w = max(r1.w, 0);
							r1.xw = sqrt(r1.xw);
							r2.w = -_AO_TemporalMotionSensibility.x + 1.5;
							r2.w = r2.w * 7.0;
							r1.w = r1.w * r2.w;
							r2.w = -r1.y + 1.0;
							r1.w = r1.w * r2.w;
							r1.w = r0.w * r1.w;
							r1.w = max(r1.w, 0);
							r1.z = r1.z * 0.25 + -r1.w;
							r1.z = max(r1.z, 0);
							r1.w = r1.w * 0.75 + r2.z;
							r1.w = min(r1.w, 1.0);
							r2.z = -r1.z + r1.x;
							r3.x = -r1.w + r1.x;
							r2.z = max(abs(r2.z), abs(r3.x));
							r2.z = saturate(r2.z * 3.5 + -0.03);
							r1.z = max(r1.z, r1.x);
							r1.z = min(r1.w, r1.z);
							r1.w = -r1.z + r1.x;
							r1.z = r2.z * r1.w + r1.z;
							r1.w = saturate(r0.w + 0.16666667);
							r2.z = r2.w * r2.w;
							r1.w = min(r1.w, r2.z);
							r2.xy = r2.xy * _AO_CurrOcclusionDepth_TexelSize.zw;
							r2.x = dot(r2.xy, r2.xy);
							r2.x = r2.x * 0.0005;
							r2.x = saturate(r2.x * _AO_TemporalMotionSensibility.x);
							r2.x = -r2.x + 1.0;
							r0.w = r0.w * r2.x + -r1.y;
							r0.w = max(r0.w, 0);
							r0.w = min(r0.w, 0.96);
							r1.y = -r1.z + r1.x;
							r1.y = _AO_TemporalCurveAdj.x * r1.y + r1.z;
							r1.y = -r0.x + r1.y;
							r0.w = r0.w * r1.y + r0.x;
							r1.x = -r1.x + r0.w;
							r1.y = _AO_TemporalMotionSensibility.x + 0.3;
							r1.x = saturate(r1.y * abs(r1.x));
							r1.y = -r0.w + r0.x;
							r0.x = r1.x * r1.y + r0.w;
							r0.w = r1.x * r1.x;
							r0.w = min(r0.w, 0.14285715);
							r0.w = -r0.w + r1.w;
							r1.z = max(r0.w, 0);
							r0.w = r0.x;
						}
						else
						{
							r0.w = r0.x;
							r1.z = 0;
						}
						r0.x = r0.x * r0.x;
						r1.x = min(r0.x, 1.0);
						r0.xz = r0.zz * float2(1.0, 255.0);
						r0.xz = frac(r0.xz);
						r1.y = -r0.z * 0.003921569 + r0.x;
						r0.x = r0.y + -_AO_FadeParams.x;
						r0.x = max(r0.x, 0);
						r0.x = saturate(r0.x * _AO_FadeParams.y);
						r0.y = _AO_FadeValues.z + -_AO_PowExponent.x;
						r0.y = r0.x * r0.y + _AO_PowExponent.x;
						r0.w = max(r0.w, 0);
						r0.w = log2(r0.w);
						r0.y = r0.w * r0.y;
						r2.w = exp2(r0.y);
						r3.xyz = -_AO_Levels.xyz + _AO_FadeToTint.xyz;
						r3.xyz = r0.xxx * r3.xyz + _AO_Levels.xyz;
						r4.xyz = -r3.xyz + (float3)1.0;
						r2.xyz = r2.www * r4.xyz + r3.xyz;
						r0.y = _AO_FadeValues.x + -_AO_Levels.w;
						r0.x = r0.x * r0.y + _AO_Levels.w;
						r2.xyzw = r2.xyzw + (float4)-1.0;
						o0.xyzw = r0.xxxx * r2.xyzw + (float4)1.0;
						r1.w = r0.z;
						o1.xyzw = r1.xywz;
					}
					else
					{
						o0.xyzw = (float4)1.0;
						o1.xyzw = (float4)1.0;
					}
			}
			ENDCG
		}
		Pass
		{
			ZTest Always
			ZWrite Off
			Cull Off
			CGPROGRAM
			#pragma vertex vert
			#pragma fragment frag
			#pragma target 4.0
			#pragma only_renderers d3d11

			Texture2D _AO_CurrOcclusionDepth; SamplerState sampler_AO_CurrOcclusionDepth;
			Texture2D _CameraMotionVectorsTexture; SamplerState sampler_CameraMotionVectorsTexture;
			Texture2D _AO_CurrMotionIntensity; SamplerState sampler_AO_CurrMotionIntensity;
			Texture2D _AO_TemporalAccumm; SamplerState sampler_AO_TemporalAccumm;
			float _AO_TemporalMotionSensibility;
			float4 _AO_CurrOcclusionDepth_TexelSize;
			float _AO_TemporalCurveAdj;
			float2 _AO_FadeParams;
			float4 _AO_FadeValues;
			float _AO_PowExponent;
			float4 _AO_Levels;
			float4 _AO_FadeToTint;

			struct appdata
			{
				float4 POSITION0 : POSITION0;
				float4 TEXCOORD0 : TEXCOORD0;
			};
			struct v2f
			{
				float4 SV_POSITION : SV_POSITION;
				float2 TEXCOORD0 : TEXCOORD0;
			};
			v2f vert(appdata i)
			{
					float4 v0 = i.POSITION0;
					float4 v1 = i.TEXCOORD0;
					float4 o0 = 0;
					float4 o1 = 0;
					float4 r0 = 0;
					o0.xy = v0.xy * (float2)2.0 + (float2)-1.0;
					o0.zw = float2(0, 1.0);
					r0.xy = v0.xy * (float2)2.0 + (float2)-1.0;
					r0.y = r0.y * _ProjectionParams.x;
					r0.xz = r0.xy * (float2)0.5;
					o1.xy = r0.xz + (float2)0.5;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xy;
					return o;
			}

			void frag(v2f i, out float4 o0 : SV_Target0, out float4 o1 : SV_Target1)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xy = i.TEXCOORD0;
					o0 = 0;
					o1 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0, r7 = 0, r8 = 0, r9 = 0;
					r0.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, v1.xy).xyzw;
					r0.z = asfloat((uint)((r0.y) < (65504.0)) * 0xffffffffu);
					if (asuint(r0.z) != 0u)
					{
						r0.z = r0.y * _ZBufferParams.z;
						r0.w = -r0.y * _ZBufferParams.w + 1.0;
						r0.z = r0.w / r0.z;
						r1.xyzw = _CameraMotionVectorsTexture.Sample(sampler_CameraMotionVectorsTexture, v1.xy).xyzw;
						r2.xy = -r1.xy + v1.xy;
						r1.zw = asfloat((uint2)((r2.xy) < ((float2)0)) * 0xffffffffu);
						r0.w = asfloat(asuint(r1.w) | asuint(r1.z));
						r1.zw = asfloat((uint2)(((float2)1.0) < (r2.xy)) * 0xffffffffu);
						r0.w = asfloat(asuint(r0.w) | asuint(r1.z));
						r0.w = asfloat(asuint(r1.w) | asuint(r0.w));
						if (asuint(r0.w) == 0u)
						{
							r3.xyzw = _AO_CurrMotionIntensity.Sample(sampler_AO_CurrMotionIntensity, v1.xy).xyzw;
							r0.w = asfloat((uint)((0) < (_ProjectionParams.x)) * 0xffffffffu);
							r1.z = -r2.y + 1.0;
							r2.z = (asuint(r0.w) != 0u) ? r1.z : r2.y;
							r2.xyzw = _AO_TemporalAccumm.Sample(sampler_AO_TemporalAccumm, r2.xz).xyzw;
							r0.w = sqrt(r2.x);
							r1.z = dot(r2.yz, float2(1.0, 0.003921569));
							r2.xy = _AO_TemporalMotionSensibility.xx * float2(2e+01, 1e+03) + float2(1.0, 2e+02);
							r1.w = r0.y * r2.x;
							r1.z = r0.z + -r1.z;
							r1.z = saturate(r1.w * abs(r1.z) + -0.02);
							r4.xyzw = _AO_CurrOcclusionDepth_TexelSize.xyxy * float4(0, -1.0, -1.0, 0) + v1.xyxy;
							r5.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, r4.xy).xyzw;
							r4.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, r4.zw).xyzw;
							r6.xyzw = _AO_CurrOcclusionDepth_TexelSize.xyxy * float4(1.0, 0, 0, 1.0) + v1.xyxy;
							r7.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, r6.xy).xyzw;
							r6.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, r6.zw).yzwx;
							r8.x = r5.y;
							r8.y = r4.y;
							r8.z = r7.y;
							r8.w = r6.x;
							r9.xyzw = -r8.xyzw * _ZBufferParams.wwww + (float4)1.0;
							r8.xyzw = r8.xyzw * _ZBufferParams.zzzz;
							r8.xyzw = r9.xyzw / r8.xyzw;
							r8.xyzw = -r0.zzzz + r8.xyzw;
							r8.xyzw = abs(r8.xyzw) * r2.yyyy + (float4)0.1;
							r8.xyzw = (float4)1.0 / r8.xyzw;
							r8.xyzw = saturate(r8.xyzw);
							r8.xyzw = r8.xyzw * r8.xyzw;
							r6.x = r5.x;
							r6.y = r4.x;
							r6.z = r7.x;
							r4.xyzw = -r0.xxxx + r6.xyzw;
							r4.xyzw = r8.xyzw * r4.xyzw + r0.xxxx;
							r1.w = dot((float4)1.0, r4.xyzw);
							r4.xyzw = r4.xyzw * r4.xyzw;
							r2.x = dot((float4)1.0, r4.xyzw);
							r2.y = r1.w * 0.25;
							r2.z = r2.y * r2.y;
							r2.x = r2.x * 0.25 + -r2.z;
							r2.x = max(r2.x, 0);
							r2.x = sqrt(r2.x);
							r2.z = -_AO_TemporalMotionSensibility.x + 1.5;
							r2.z = r2.z * 7.0;
							r2.x = r2.x * r2.z;
							r2.z = -r3.x + 1.0;
							r2.x = r2.z * r2.x;
							r3.y = -r1.z + 1.0;
							r2.x = r2.x * r3.y;
							r2.x = r2.w * r2.x;
							r2.x = max(r2.x, 0);
							r1.w = r1.w * 0.25 + -r2.x;
							r1.w = max(r1.w, 0);
							r2.x = r2.x * 0.75 + r2.y;
							r2.x = min(r2.x, 1.0);
							r2.y = r0.w + -r1.w;
							r3.z = r0.w + -r2.x;
							r2.y = max(abs(r2.y), abs(r3.z));
							r2.y = saturate(r2.y * 3.5 + -0.03);
							r1.w = max(r0.w, r1.w);
							r1.w = min(r2.x, r1.w);
							r2.x = r0.w + -r1.w;
							r1.w = r2.y * r2.x + r1.w;
							r2.x = saturate(r2.w + 0.16666667);
							r2.y = r3.y * r3.y;
							r2.x = min(r2.y, r2.x);
							r2.x = min(r2.z, r2.x);
							r1.xy = r1.xy * _AO_CurrOcclusionDepth_TexelSize.zw;
							r1.x = dot(r1.xy, r1.xy);
							r1.x = r1.x * 0.0005;
							r1.x = saturate(r1.x * _AO_TemporalMotionSensibility.x);
							r1.x = max(r1.x, r3.x);
							r1.x = min(r1.x, 1.0);
							r1.x = -r1.x + 1.0;
							r1.x = r2.w * r1.x + -r1.z;
							r1.x = max(r1.x, 0);
							r1.x = min(r1.x, 0.96);
							r1.y = r0.w + -r1.w;
							r1.y = _AO_TemporalCurveAdj.x * r1.y + r1.w;
							r1.y = -r0.x + r1.y;
							r1.x = r1.x * r1.y + r0.x;
							r0.w = -r0.w + r1.x;
							r1.y = _AO_TemporalMotionSensibility.x + 0.3;
							r0.w = saturate(abs(r0.w) * r1.y);
							r1.y = r0.x + -r1.x;
							r0.x = r0.w * r1.y + r1.x;
							r0.w = r0.w * r0.w;
							r0.w = min(r0.w, 0.14285715);
							r0.w = -r0.w + r2.x;
							r1.z = max(r0.w, 0);
							r0.w = r0.x;
						}
						else
						{
							r0.w = r0.x;
							r1.z = 0;
						}
						r0.x = r0.x * r0.x;
						r1.x = min(r0.x, 1.0);
						r0.xz = r0.zz * float2(1.0, 255.0);
						r0.xz = frac(r0.xz);
						r1.y = -r0.z * 0.003921569 + r0.x;
						r0.x = r0.y + -_AO_FadeParams.x;
						r0.x = max(r0.x, 0);
						r0.x = saturate(r0.x * _AO_FadeParams.y);
						r0.y = _AO_FadeValues.z + -_AO_PowExponent.x;
						r0.y = r0.x * r0.y + _AO_PowExponent.x;
						r0.w = max(r0.w, 0);
						r0.w = log2(r0.w);
						r0.y = r0.w * r0.y;
						r2.w = exp2(r0.y);
						r3.xyz = -_AO_Levels.xyz + _AO_FadeToTint.xyz;
						r3.xyz = r0.xxx * r3.xyz + _AO_Levels.xyz;
						r4.xyz = -r3.xyz + (float3)1.0;
						r2.xyz = r2.www * r4.xyz + r3.xyz;
						r0.y = _AO_FadeValues.x + -_AO_Levels.w;
						r0.x = r0.x * r0.y + _AO_Levels.w;
						r2.xyzw = r2.xyzw + (float4)-1.0;
						o0.xyzw = r0.xxxx * r2.xyzw + (float4)1.0;
						r1.w = r0.z;
						o1.xyzw = r1.xywz;
					}
					else
					{
						o0.xyzw = (float4)1.0;
						o1.xyzw = (float4)1.0;
					}
			}
			ENDCG
		}
		Pass
		{
			Blend DstColor Zero
			ZTest Always
			ZWrite Off
			Cull Off
			CGPROGRAM
			#pragma vertex vert
			#pragma fragment frag
			#pragma target 4.0
			#pragma only_renderers d3d11

			Texture2D _AO_ApplyOcclusionTexture; SamplerState sampler_AO_ApplyOcclusionTexture;

			struct appdata
			{
				float4 POSITION0 : POSITION0;
				float4 TEXCOORD0 : TEXCOORD0;
			};
			struct v2f
			{
				float4 SV_POSITION : SV_POSITION;
				float2 TEXCOORD0 : TEXCOORD0;
			};
			v2f vert(appdata i)
			{
					float4 v0 = i.POSITION0;
					float4 v1 = i.TEXCOORD0;
					float4 o0 = 0;
					float4 o1 = 0;
					float4 r0 = 0;
					o0.xy = v0.xy * (float2)2.0 + (float2)-1.0;
					o0.zw = float2(0, 1.0);
					r0.xy = v0.xy * (float2)2.0 + (float2)-1.0;
					r0.y = r0.y * _ProjectionParams.x;
					r0.xz = r0.xy * (float2)0.5;
					o1.xy = r0.xz + (float2)0.5;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xy;
					return o;
			}

			void frag(v2f i, out float4 o0 : SV_Target0)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xy = i.TEXCOORD0;
					o0 = 0;
					o0.xyzw = _AO_ApplyOcclusionTexture.Sample(sampler_AO_ApplyOcclusionTexture, v1.xy).xyzw;
			}
			ENDCG
		}
		Pass
		{
			Blend DstColor Zero, DstAlpha Zero
			ZTest Always
			ZWrite Off
			Cull Off
			CGPROGRAM
			#pragma vertex vert
			#pragma fragment frag
			#pragma target 4.0
			#pragma only_renderers d3d11

			Texture2D _AO_ApplyOcclusionTexture; SamplerState sampler_AO_ApplyOcclusionTexture;

			struct appdata
			{
				float4 POSITION0 : POSITION0;
				float4 TEXCOORD0 : TEXCOORD0;
			};
			struct v2f
			{
				float4 SV_POSITION : SV_POSITION;
				float2 TEXCOORD0 : TEXCOORD0;
			};
			v2f vert(appdata i)
			{
					float4 v0 = i.POSITION0;
					float4 v1 = i.TEXCOORD0;
					float4 o0 = 0;
					float4 o1 = 0;
					float4 r0 = 0;
					o0.xy = v0.xy * (float2)2.0 + (float2)-1.0;
					o0.zw = float2(0, 1.0);
					r0.xy = v0.xy * (float2)2.0 + (float2)-1.0;
					r0.y = r0.y * _ProjectionParams.x;
					r0.xz = r0.xy * (float2)0.5;
					o1.xy = r0.xz + (float2)0.5;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xy;
					return o;
			}

			void frag(v2f i, out float4 o0 : SV_Target0, out float4 o1 : SV_Target1)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xy = i.TEXCOORD0;
					o0 = 0;
					o1 = 0;
					float4 r0 = 0;
					o0.xyz = (float3)1.0;
					r0.xyzw = _AO_ApplyOcclusionTexture.Sample(sampler_AO_ApplyOcclusionTexture, v1.xy).xyzw;
					o0.w = r0.w;
					o1.xyz = r0.xyz;
					o1.w = 1.0;
			}
			ENDCG
		}
	}
}
