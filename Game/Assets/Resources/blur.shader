// Reconstructed from the original D3D11 bytecode in the Unity 2018 build of the game.
Shader "Hidden/Amplify Occlusion/Blur"
{
	Properties
	{
	}
	SubShader
	{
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
			float4 _AO_CurrOcclusionDepth_TexelSize;
			float _AO_BlurSharpness;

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
					float4 r0 = 0, r1 = 0;
					r0.x = _AO_CurrOcclusionDepth_TexelSize.x * 1.55;
					r0.y = 0;
					r0.zw = r0.xy + v1.xy;
					r0.xy = -r0.xy + v1.xy;
					r1.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, r0.xy).zywx;
					r0.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, r0.zw).xyzw;
					r1.xz = r0.yx;
					r0.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, v1.xy).xyzw;
					r0.zw = -r1.xy + r0.yy;
					r1.x = saturate(-r0.y + 1.0);
					r1.x = r1.x + 0.01;
					r1.x = r1.x * _AO_BlurSharpness.x;
					r0.zw = r0.zw * r1.xx;
					r0.zw = -r0.zw * r0.zw + (float2)-0.5;
					r0.zw = exp2(r0.zw);
					r1.x = dot(r1.zw, r0.zw);
					r0.z = dot((float2)1.0, r0.zw);
					r0.z = r0.z + 1.0;
					r0.x = r0.x + r1.x;
					o0.y = r0.y;
					o0.x = r0.x / r0.z;
					o0.zw = (float2)0;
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
			float4 _AO_CurrOcclusionDepth_TexelSize;
			float _AO_BlurSharpness;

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
					float4 r0 = 0, r1 = 0;
					r0.x = 0;
					r0.y = _AO_CurrOcclusionDepth_TexelSize.y * 1.55;
					r0.zw = r0.xy + v1.xy;
					r0.xy = -r0.xy + v1.xy;
					r1.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, r0.xy).zywx;
					r0.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, r0.zw).xyzw;
					r1.xz = r0.yx;
					r0.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, v1.xy).xyzw;
					r0.zw = -r1.xy + r0.yy;
					r1.x = saturate(-r0.y + 1.0);
					r1.x = r1.x + 0.01;
					r1.x = r1.x * _AO_BlurSharpness.x;
					r0.zw = r0.zw * r1.xx;
					r0.zw = -r0.zw * r0.zw + (float2)-0.5;
					r0.zw = exp2(r0.zw);
					r1.x = dot(r1.zw, r0.zw);
					r0.z = dot((float2)1.0, r0.zw);
					r0.z = r0.z + 1.0;
					r0.x = r0.x + r1.x;
					o0.y = r0.y;
					o0.x = r0.x / r0.z;
					o0.zw = (float2)0;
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
			float4 _AO_CurrOcclusionDepth_TexelSize;
			float _AO_BlurSharpness;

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
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0;
					r0.xz = _AO_CurrOcclusionDepth_TexelSize.xx;
					r0.yw = float2(1.2, 2.5);
					r1.xyzw = r0.xyzw * float4(1.2, 0, 2.5, 0) + v1.xyxy;
					r0.xyzw = -r0.zwxy * float4(2.5, 0, 1.2, 0) + v1.xyxy;
					r2.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, r1.xy).xyzw;
					r1.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, r1.zw).xyzw;
					r3.x = r2.y;
					r4.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, r0.zw).xyzw;
					r0.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, r0.xy).xyzw;
					r3.y = r4.y;
					r2.y = r4.x;
					r3.z = r1.y;
					r2.z = r1.x;
					r3.w = r0.y;
					r2.w = r0.x;
					r0.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, v1.xy).xyzw;
					r1.xyzw = -r3.xyzw + r0.yyyy;
					r0.z = saturate(-r0.y + 1.0);
					r0.z = r0.z + 0.01;
					r0.z = r0.z * _AO_BlurSharpness.x;
					r1.xyzw = r0.zzzz * r1.xyzw;
					r1.xyzw = -r1.xyzw * r1.xyzw + float4(-0.125, -0.125, -0.5, -0.5);
					r1.xyzw = exp2(r1.xyzw);
					r0.z = dot(r2.xyzw, r1.xyzw);
					r0.w = dot((float4)1.0, r1.xyzw);
					r0.w = r0.w + 1.0;
					r0.x = r0.z + r0.x;
					o0.y = r0.y;
					o0.x = r0.x / r0.w;
					o0.zw = (float2)0;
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
			float4 _AO_CurrOcclusionDepth_TexelSize;
			float _AO_BlurSharpness;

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
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0;
					r0.x = 0;
					r0.y = _AO_CurrOcclusionDepth_TexelSize.y;
					r1.xyzw = float4(1.2, 1.2, 2.5, 2.5) * r0.xyxy + v1.xyxy;
					r0.xyzw = float4(-2.5, -2.5, -1.2, -1.2) * r0.xyxy + v1.xyxy;
					r2.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, r1.xy).xyzw;
					r1.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, r1.zw).xyzw;
					r3.x = r2.y;
					r4.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, r0.zw).xyzw;
					r0.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, r0.xy).xyzw;
					r3.y = r4.y;
					r2.y = r4.x;
					r3.z = r1.y;
					r2.z = r1.x;
					r3.w = r0.y;
					r2.w = r0.x;
					r0.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, v1.xy).xyzw;
					r1.xyzw = -r3.xyzw + r0.yyyy;
					r0.z = saturate(-r0.y + 1.0);
					r0.z = r0.z + 0.01;
					r0.z = r0.z * _AO_BlurSharpness.x;
					r1.xyzw = r0.zzzz * r1.xyzw;
					r1.xyzw = -r1.xyzw * r1.xyzw + float4(-0.125, -0.125, -0.5, -0.5);
					r1.xyzw = exp2(r1.xyzw);
					r0.z = dot(r2.xyzw, r1.xyzw);
					r0.w = dot((float4)1.0, r1.xyzw);
					r0.w = r0.w + 1.0;
					r0.x = r0.z + r0.x;
					o0.y = r0.y;
					o0.x = r0.x / r0.w;
					o0.zw = (float2)0;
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
			float4 _AO_CurrOcclusionDepth_TexelSize;
			float _AO_BlurSharpness;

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
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0;
					r0.x = _AO_CurrOcclusionDepth_TexelSize.x;
					r0.y = 0;
					r0.zw = r0.xy + v1.xy;
					r0.xy = -r0.xy + v1.xy;
					r1.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, r0.xy).xyzw;
					r0.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, r0.zw).xyzw;
					r2.x = r0.y;
					r2.y = r1.y;
					r0.y = r1.x;
					r1.xz = _AO_CurrOcclusionDepth_TexelSize.xx;
					r1.yw = float2(2.2, 3.5);
					r3.xyzw = r1.xyzw * float4(2.2, 0, 3.5, 0) + v1.xyxy;
					r1.xyzw = -r1.zwxy * float4(3.5, 0, 2.2, 0) + v1.xyxy;
					r4.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, r3.xy).xyzw;
					r3.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, r3.zw).yzxw;
					r2.z = r4.y;
					r0.z = r4.x;
					r4.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, r1.zw).xyzw;
					r1.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, r1.xy).xyzw;
					r3.yw = r1.yx;
					r2.w = r4.y;
					r0.w = r4.x;
					r1.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, v1.xy).xyzw;
					r2.xyzw = -r2.xyzw + r1.yyyy;
					r1.z = saturate(-r1.y + 1.0);
					r1.z = r1.z + 0.01;
					r1.z = r1.z * _AO_BlurSharpness.x;
					r2.xyzw = r1.zzzz * r2.xyzw;
					r2.xyzw = -r2.xyzw * r2.xyzw + float4(-0.055555556, -0.055555556, -0.22222222, -0.22222222);
					r2.xyzw = exp2(r2.xyzw);
					r0.x = dot(r0.xyzw, r2.xyzw);
					r0.y = dot((float4)1.0, r2.xyzw);
					r0.y = r0.y + 1.0;
					r0.x = r0.x + r1.x;
					r0.zw = -r3.xy + r1.yy;
					o0.y = r1.y;
					r0.zw = r1.zz * r0.zw;
					r0.zw = -r0.zw * r0.zw + (float2)-0.5;
					r0.zw = exp2(r0.zw);
					r1.x = dot(r3.zw, r0.zw);
					r0.z = dot((float2)1.0, r0.zw);
					r0.y = r0.z + r0.y;
					r0.x = r0.x + r1.x;
					o0.x = r0.x / r0.y;
					o0.zw = (float2)0;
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
			float4 _AO_CurrOcclusionDepth_TexelSize;
			float _AO_BlurSharpness;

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
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0;
					r0.x = 0;
					r0.y = _AO_CurrOcclusionDepth_TexelSize.y;
					r0.zw = r0.xy + v1.xy;
					r1.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, r0.zw).xyzw;
					r2.x = r1.y;
					r0.zw = -r0.xy + v1.xy;
					r3.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, r0.zw).xyzw;
					r2.y = r3.y;
					r1.y = r3.x;
					r3.xyzw = float4(2.2, 2.2, 3.5, 3.5) * r0.xyxy + v1.xyxy;
					r0.xyzw = float4(-3.5, -3.5, -2.2, -2.2) * r0.xyxy + v1.xyxy;
					r4.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, r3.xy).xyzw;
					r3.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, r3.zw).yzxw;
					r2.z = r4.y;
					r1.z = r4.x;
					r4.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, r0.zw).xyzw;
					r0.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, r0.xy).xyzw;
					r3.yw = r0.yx;
					r2.w = r4.y;
					r1.w = r4.x;
					r0.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, v1.xy).xyzw;
					r2.xyzw = -r2.xyzw + r0.yyyy;
					r0.z = saturate(-r0.y + 1.0);
					r0.z = r0.z + 0.01;
					r0.z = r0.z * _AO_BlurSharpness.x;
					r2.xyzw = r0.zzzz * r2.xyzw;
					r2.xyzw = -r2.xyzw * r2.xyzw + float4(-0.055555556, -0.055555556, -0.22222222, -0.22222222);
					r2.xyzw = exp2(r2.xyzw);
					r0.w = dot(r1.xyzw, r2.xyzw);
					r1.x = dot((float4)1.0, r2.xyzw);
					r1.x = r1.x + 1.0;
					r0.x = r0.w + r0.x;
					r1.yz = -r3.xy + r0.yy;
					o0.y = r0.y;
					r0.yz = r0.zz * r1.yz;
					r0.yz = -r0.yz * r0.yz + (float2)-0.5;
					r0.yz = exp2(r0.yz);
					r0.w = dot(r3.zw, r0.yz);
					r0.y = dot((float2)1.0, r0.yz);
					r0.y = r0.y + r1.x;
					r0.x = r0.w + r0.x;
					o0.x = r0.x / r0.y;
					o0.zw = (float2)0;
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
			float4 _AO_CurrOcclusionDepth_TexelSize;
			float _AO_BlurSharpness;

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
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0;
					r0.xz = _AO_CurrOcclusionDepth_TexelSize.xx;
					r0.yw = float2(1.1, 2.2);
					r1.xyzw = r0.xyzw * float4(1.1, 0, 2.2, 0) + v1.xyxy;
					r0.xyzw = -r0.zwxy * float4(2.2, 0, 1.1, 0) + v1.xyxy;
					r2.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, r1.xy).xyzw;
					r1.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, r1.zw).xyzw;
					r3.x = r2.y;
					r4.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, r0.zw).xyzw;
					r0.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, r0.xy).xyzw;
					r3.y = r4.y;
					r2.y = r4.x;
					r3.z = r1.y;
					r2.z = r1.x;
					r3.w = r0.y;
					r2.w = r0.x;
					r0.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, v1.xy).xyzw;
					r1.xyzw = -r3.xyzw + r0.yyyy;
					r0.z = saturate(-r0.y + 1.0);
					r0.z = r0.z + 0.01;
					r0.z = r0.z * _AO_BlurSharpness.x;
					r1.xyzw = r0.zzzz * r1.xyzw;
					r1.xyzw = -r1.xyzw * r1.xyzw + float4(-0.03125, -0.03125, -0.125, -0.125);
					r1.xyzw = exp2(r1.xyzw);
					r0.w = dot(r2.xyzw, r1.xyzw);
					r1.x = dot((float4)1.0, r1.xyzw);
					r1.x = r1.x + 1.0;
					r0.x = r0.w + r0.x;
					r2.xz = _AO_CurrOcclusionDepth_TexelSize.xx;
					r2.yw = float2(3.3, 4.5);
					r3.xyzw = r2.xyzw * float4(3.3, 0, 4.5, 0) + v1.xyxy;
					r2.xyzw = -r2.zwxy * float4(4.5, 0, 3.3, 0) + v1.xyxy;
					r4.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, r3.xy).xyzw;
					r3.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, r3.zw).xyzw;
					r5.x = r4.y;
					r6.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, r2.zw).xyzw;
					r2.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, r2.xy).xyzw;
					r5.y = r6.y;
					r4.y = r6.x;
					r5.z = r3.y;
					r4.z = r3.x;
					r5.w = r2.y;
					r4.w = r2.x;
					r2.xyzw = r0.yyyy + -r5.xyzw;
					o0.y = r0.y;
					r2.xyzw = r0.zzzz * r2.xyzw;
					r2.xyzw = -r2.xyzw * r2.xyzw + float4(-0.28125, -0.28125, -0.5, -0.5);
					r2.xyzw = exp2(r2.xyzw);
					r0.y = dot(r4.xyzw, r2.xyzw);
					r0.z = dot((float4)1.0, r2.xyzw);
					r0.z = r0.z + r1.x;
					r0.x = r0.y + r0.x;
					o0.x = r0.x / r0.z;
					o0.zw = (float2)0;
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
			float4 _AO_CurrOcclusionDepth_TexelSize;
			float _AO_BlurSharpness;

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
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0;
					r0.x = 0;
					r0.y = _AO_CurrOcclusionDepth_TexelSize.y;
					r1.xyzw = float4(1.1, 1.1, 2.2, 2.2) * r0.xyxy + v1.xyxy;
					r2.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, r1.xy).xyzw;
					r1.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, r1.zw).xyzw;
					r3.x = r2.y;
					r4.xyzw = float4(-2.2, -2.2, -1.1, -1.1) * r0.xyxy + v1.xyxy;
					r5.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, r4.zw).xyzw;
					r4.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, r4.xy).xyzw;
					r3.y = r5.y;
					r2.y = r5.x;
					r3.z = r1.y;
					r2.z = r1.x;
					r3.w = r4.y;
					r2.w = r4.x;
					r1.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, v1.xy).xyzw;
					r3.xyzw = -r3.xyzw + r1.yyyy;
					r0.z = saturate(-r1.y + 1.0);
					r0.z = r0.z + 0.01;
					r0.z = r0.z * _AO_BlurSharpness.x;
					r3.xyzw = r0.zzzz * r3.xyzw;
					r3.xyzw = -r3.xyzw * r3.xyzw + float4(-0.03125, -0.03125, -0.125, -0.125);
					r3.xyzw = exp2(r3.xyzw);
					r0.w = dot(r2.xyzw, r3.xyzw);
					r1.z = dot((float4)1.0, r3.xyzw);
					r1.z = r1.z + 1.0;
					r2.xyzw = float4(3.3, 3.3, 4.5, 4.5) * r0.xyxy + v1.xyxy;
					r3.xyzw = float4(-4.5, -4.5, -3.3, -3.3) * r0.xyxy + v1.xyxy;
					r4.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, r2.xy).xyzw;
					r2.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, r2.zw).xyzw;
					r5.x = r4.y;
					r6.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, r3.zw).xyzw;
					r3.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, r3.xy).xyzw;
					r5.y = r6.y;
					r4.y = r6.x;
					r5.z = r2.y;
					r4.z = r2.x;
					r5.w = r3.y;
					r4.w = r3.x;
					r2.xyzw = r1.yyyy + -r5.xyzw;
					o0.y = r1.y;
					r2.xyzw = r0.zzzz * r2.xyzw;
					r2.xyzw = -r2.xyzw * r2.xyzw + float4(-0.28125, -0.28125, -0.5, -0.5);
					r2.xyzw = exp2(r2.xyzw);
					r0.x = dot(r4.xyzw, r2.xyzw);
					r0.y = dot((float4)1.0, r2.xyzw);
					r0.yw = r0.yw + r1.zx;
					r0.x = r0.x + r0.w;
					o0.x = r0.x / r0.y;
					o0.zw = (float2)0;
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

			Texture2D _AO_CurrMotionIntensity; SamplerState sampler_AO_CurrMotionIntensity;
			float4 _AO_CurrMotionIntensity_TexelSize;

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
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0;
					r0.xyzw = _AO_CurrMotionIntensity.Sample(sampler_AO_CurrMotionIntensity, v1.xy).xyzw;
					r1.x = _AO_CurrMotionIntensity_TexelSize.x;
					r1.y = 0;
					r2.xyzw = r1.xyxy * float4(1.5, 1.5, 3.3, 3.3) + v1.xyxy;
					r1.xyzw = -r1.xyxy * float4(1.5, 1.5, 3.3, 3.3) + v1.xyxy;
					r3.xyzw = _AO_CurrMotionIntensity.Sample(sampler_AO_CurrMotionIntensity, r2.xy).xyzw;
					r2.xyzw = _AO_CurrMotionIntensity.Sample(sampler_AO_CurrMotionIntensity, r2.zw).xyzw;
					r0.y = r3.x;
					r3.xyzw = _AO_CurrMotionIntensity.Sample(sampler_AO_CurrMotionIntensity, r1.xy).xyzw;
					r1.xyzw = _AO_CurrMotionIntensity.Sample(sampler_AO_CurrMotionIntensity, r1.zw).xyzw;
					r2.y = r1.x;
					r0.w = dot((float2)0.15, r2.xy);
					r0.z = r3.x;
					r0.x = dot(float3(0.3, 0.25, 0.25), r0.xyz);
					o0.x = saturate(r0.w + r0.x);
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

			Texture2D _AO_CurrMotionIntensity; SamplerState sampler_AO_CurrMotionIntensity;
			float4 _AO_CurrMotionIntensity_TexelSize;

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
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0;
					r0.xyzw = _AO_CurrMotionIntensity.Sample(sampler_AO_CurrMotionIntensity, v1.xy).xyzw;
					r1.xz = float2(1.5, 3.3);
					r1.yw = _AO_CurrMotionIntensity_TexelSize.yy;
					r2.xyzw = float4(0, 1.5, 0, 3.3) * r1.xyzw + v1.xyxy;
					r1.xyzw = float4(asfloat(0x80000000u), -1.5, asfloat(0x80000000u), -3.3) * r1.xyzw + v1.xyxy;
					r3.xyzw = _AO_CurrMotionIntensity.Sample(sampler_AO_CurrMotionIntensity, r2.xy).xyzw;
					r2.xyzw = _AO_CurrMotionIntensity.Sample(sampler_AO_CurrMotionIntensity, r2.zw).xyzw;
					r0.y = r3.x;
					r3.xyzw = _AO_CurrMotionIntensity.Sample(sampler_AO_CurrMotionIntensity, r1.xy).xyzw;
					r1.xyzw = _AO_CurrMotionIntensity.Sample(sampler_AO_CurrMotionIntensity, r1.zw).xyzw;
					r2.y = r1.x;
					r0.w = dot((float2)0.15, r2.xy);
					r0.z = r3.x;
					r0.x = dot(float3(0.3, 0.25, 0.25), r0.xyz);
					o0.x = saturate(r0.w + r0.x);
			}
			ENDCG
		}
	}
}
