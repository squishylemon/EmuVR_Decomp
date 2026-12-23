// Reconstructed from the original D3D11 bytecode in the Unity 2018 build of the game.
Shader "Highlight/Outline"
{
	Properties
	{
		_MainTex ("Main Texture", 2D) = "black" {}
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
			#pragma multi_compile _ HIGHLIGHT_MODE
			#pragma multi_compile _ OUTLINE_MODE
			#pragma multi_compile _ VR_OUTLINE_MODE

			Texture2D _MainTex; SamplerState sampler_MainTex;
			Texture2D _SceneTex; SamplerState sampler_SceneTex;
			float4 _MainTex_ST;
			float2 _MainTex_TexelSize;
			float intensity;
			float4 highlightColor;
			float4 socketColor;
			float4 outlineColor;

			struct appdata
			{
				float4 POSITION0 : POSITION0;
				float4 NORMAL0 : NORMAL0;
				float4 TEXCOORD0 : TEXCOORD0;
			};
			struct v2f
			{
				float4 SV_Position : SV_Position;
				float2 TEXCOORD0 : TEXCOORD0;
			};
			v2f vert(appdata i)
			{
					float4 v0 = i.POSITION0;
					float4 v1 = i.NORMAL0;
					float4 v2 = i.TEXCOORD0;
					float4 o0 = 0;
					float4 o1 = 0;
					float4 r0 = 0, r1 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r0.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					r1.xyzw = r0.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r1.xyzw = transpose(unity_MatrixVP)[0].xyzw * r0.xxxx + r1.xyzw;
					r1.xyzw = transpose(unity_MatrixVP)[2].xyzw * r0.zzzz + r1.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[3].xyzw * r0.wwww + r1.xyzw;
					o0.xyzw = r0.xyzw;
					r0.xy = r0.xy * (float2)0.5 + (float2)0.5;
					r0.z = -r0.y + 1.0;
					o1.xy = r0.xz;
					v2f o;
					o.SV_Position = o0.xyzw;
					o.TEXCOORD0 = o1.xy;
					return o;
			}

			#if defined(HIGHLIGHT_MODE) && defined(OUTLINE_MODE) && defined(VR_OUTLINE_MODE)
			void frag(v2f i, out float4 o0 : SV_Target0)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					v0.xyzw = i.SV_Position;
					v1.xy = i.TEXCOORD0;
					o0 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0;
					r0.xy = v1.xy * _MainTex_ST.xy + _MainTex_ST.zw;
					r1.xyzw = _MainTex.Sample(sampler_MainTex, r0.xy).xyzw;
					r0.zw = (float2)0;
					r1.w = 0;
					while (true)
					{
						r2.x = asfloat((uint)((asint(r1.w)) >= (6)) * 0xffffffffu);
						if (asuint(r2.x) != 0u) break;
						r2.x = (float)asint(r1.w);
						r2.x = r2.x + -3.0;
						r2.x = r2.x * _MainTex_TexelSize.x;
						r2.zw = r0.zw;
						r3.x = 0;
						while (true)
						{
							r3.y = asfloat((uint)((asint(r3.x)) >= (6)) * 0xffffffffu);
							if (asuint(r3.y) != 0u) break;
							r3.y = (float)asint(r3.x);
							r3.y = r3.y + -3.0;
							r2.y = r3.y * _MainTex_TexelSize.y;
							r3.yz = r0.xy + r2.xy;
							r4.xyzw = _MainTex.Sample(sampler_MainTex, r3.yz).xyzw;
							r3.yz = r2.zw + r4.xz;
							r4.xy = r0.xy + -r2.xy;
							r4.xyzw = _MainTex.Sample(sampler_MainTex, r4.xy).xyzw;
							r2.zw = r3.yz + r4.xz;
							r3.x = asfloat(asint(r3.x) + 2);
						}
						r0.zw = r2.zw;
						r1.w = asfloat(asint(r1.w) + 2);
					}
					r1.xz = r1.xz * (float2)1e+02;
					r0.zw = saturate(r0.zw * (float2)0.04 + -r1.xz);
					r0.zw = r0.zw * intensity.xx;
					r2.xyzw = _SceneTex.Sample(sampler_SceneTex, r0.xy).xyzw;
					r3.xyzw = r2.xyzw * (float4)4.0;
					r3.xyzw = max(r3.xyzw, (float4)0.01);
					r4.xyzw = r3.xyzw * highlightColor.xyzw + -r2.xyzw;
					r2.xyzw = r0.zzzz * r4.xyzw + r2.xyzw;
					r3.xyzw = r3.xyzw * socketColor.xyzw + -r2.xyzw;
					r0.xyzw = r0.wwww * r3.xyzw + r2.xyzw;
					r2.xyzw = r0.xyzw * (float4)4.0;
					r2.xyzw = max(r2.xyzw, (float4)0.005);
					r2.xyzw = r2.xyzw * highlightColor.xyzw + -r0.xyzw;
					o0.xyzw = r1.yyyy * r2.xyzw + r0.xyzw;
			}
			#elif defined(HIGHLIGHT_MODE) && defined(OUTLINE_MODE)
			void frag(v2f i, out float4 o0 : SV_Target0)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					v0.xyzw = i.SV_Position;
					v1.xy = i.TEXCOORD0;
					o0 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0;
					r0.xy = v1.xy * _MainTex_ST.xy + _MainTex_ST.zw;
					r1.xyzw = _MainTex.Sample(sampler_MainTex, r0.xy).xyzw;
					r2.xyz = (float3)0;
					r0.z = 0;
					while (true)
					{
						r0.w = asfloat((uint)((asint(r0.z)) >= (6)) * 0xffffffffu);
						if (asuint(r0.w) != 0u) break;
						r0.w = (float)asint(r0.z);
						r0.w = r0.w + -3.0;
						r3.x = r0.w * _MainTex_TexelSize.x;
						r4.xyz = r2.xyz;
						r0.w = 0;
						while (true)
						{
							r2.w = asfloat((uint)((asint(r0.w)) >= (6)) * 0xffffffffu);
							if (asuint(r2.w) != 0u) break;
							r2.w = (float)asint(r0.w);
							r2.w = r2.w + -3.0;
							r3.y = r2.w * _MainTex_TexelSize.y;
							r3.zw = r0.xy + r3.xy;
							r5.xyzw = _MainTex.Sample(sampler_MainTex, r3.zw).xyzw;
							r5.xyz = r4.xyz + r5.xzw;
							r3.yz = r0.xy + -r3.xy;
							r6.xyzw = _MainTex.Sample(sampler_MainTex, r3.yz).xyzw;
							r4.xyz = r5.xyz + r6.xzw;
							r0.w = asfloat(asint(r0.w) + 2);
						}
						r2.xyz = r4.xyz;
						r0.z = asfloat(asint(r0.z) + 2);
					}
					r1.xzw = r1.xzw * (float3)1e+02;
					r1.xzw = saturate(r2.xyz * (float3)0.04 + -r1.xzw);
					r2.y = r1.z * intensity.x;
					r2.xy = r2.yy;
					r2.zw = float2(0, 1.0);
					r2.xyzw = r1.xxxw * intensity.xxxx + r2.xyzw;
					r2.xyzw = min(r2.xyzw, (float4)1.1);
					r3.xyzw = -r2.xyzw + (float4)1.0;
					r0.xyzw = _SceneTex.Sample(sampler_SceneTex, r0.xy).xyzw;
					r0.xyzw = r0.xyzw * r3.xyzw;
					r0.xyzw = r2.yyzw * outlineColor.xyzw + r0.xyzw;
					r2.xyzw = r0.xyzw * (float4)4.0;
					r2.xyzw = max(r2.xyzw, (float4)0.005);
					r2.xyzw = r2.xyzw * highlightColor.xyzw + -r0.xyzw;
					o0.xyzw = r1.yyyy * r2.xyzw + r0.xyzw;
			}
			#elif defined(HIGHLIGHT_MODE) && defined(VR_OUTLINE_MODE)
			void frag(v2f i, out float4 o0 : SV_Target0)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					v0.xyzw = i.SV_Position;
					v1.xy = i.TEXCOORD0;
					o0 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0;
					r0.xy = v1.xy * _MainTex_ST.xy + _MainTex_ST.zw;
					r1.xyzw = _SceneTex.Sample(sampler_SceneTex, r0.xy).xyzw;
					r0.xyzw = _MainTex.Sample(sampler_MainTex, r0.xy).xyzw;
					r2.xyzw = r1.xyzw * (float4)4.0;
					r2.xyzw = max(r2.xyzw, (float4)0.005);
					r2.xyzw = r2.xyzw * highlightColor.xyzw + -r1.xyzw;
					o0.xyzw = r0.yyyy * r2.xyzw + r1.xyzw;
			}
			#elif defined(OUTLINE_MODE) && defined(VR_OUTLINE_MODE)
			void frag(v2f i, out float4 o0 : SV_Target0)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					v0.xyzw = i.SV_Position;
					v1.xy = i.TEXCOORD0;
					o0 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0;
					r0.xy = v1.xy * _MainTex_ST.xy + _MainTex_ST.zw;
					r1.xyzw = _MainTex.Sample(sampler_MainTex, r0.xy).xyzw;
					r0.zw = (float2)0;
					r1.y = 0;
					while (true)
					{
						r1.w = asfloat((uint)((asint(r1.y)) >= (6)) * 0xffffffffu);
						if (asuint(r1.w) != 0u) break;
						r1.w = (float)asint(r1.y);
						r1.w = r1.w + -3.0;
						r2.x = r1.w * _MainTex_TexelSize.x;
						r2.zw = r0.zw;
						r1.w = 0;
						while (true)
						{
							r3.x = asfloat((uint)((asint(r1.w)) >= (6)) * 0xffffffffu);
							if (asuint(r3.x) != 0u) break;
							r3.x = (float)asint(r1.w);
							r3.x = r3.x + -3.0;
							r2.y = r3.x * _MainTex_TexelSize.y;
							r3.xy = r0.xy + r2.xy;
							r3.xyzw = _MainTex.Sample(sampler_MainTex, r3.xy).xyzw;
							r3.xy = r2.zw + r3.xz;
							r3.zw = r0.xy + -r2.xy;
							r4.xyzw = _MainTex.Sample(sampler_MainTex, r3.zw).xyzw;
							r2.zw = r3.xy + r4.xz;
							r1.w = asfloat(asint(r1.w) + 2);
						}
						r0.zw = r2.zw;
						r1.y = asfloat(asint(r1.y) + 2);
					}
					r1.xy = r1.xz * (float2)1e+02;
					r0.zw = saturate(r0.zw * (float2)0.04 + -r1.xy);
					r0.zw = r0.zw * intensity.xx;
					r1.xyzw = _SceneTex.Sample(sampler_SceneTex, r0.xy).xyzw;
					r2.xyzw = r1.xyzw * (float4)4.0;
					r2.xyzw = max(r2.xyzw, (float4)0.01);
					r3.xyzw = r2.xyzw * highlightColor.xyzw + -r1.xyzw;
					r1.xyzw = r0.zzzz * r3.xyzw + r1.xyzw;
					r2.xyzw = r2.xyzw * socketColor.xyzw + -r1.xyzw;
					o0.xyzw = r0.wwww * r2.xyzw + r1.xyzw;
			}
			#elif defined(HIGHLIGHT_MODE)
			void frag(v2f i, out float4 o0 : SV_Target0)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					v0.xyzw = i.SV_Position;
					v1.xy = i.TEXCOORD0;
					o0 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0;
					r0.xy = v1.xy * _MainTex_ST.xy + _MainTex_ST.zw;
					r1.xyzw = _SceneTex.Sample(sampler_SceneTex, r0.xy).xyzw;
					r0.xyzw = _MainTex.Sample(sampler_MainTex, r0.xy).xyzw;
					r2.xyzw = r1.xyzw * (float4)4.0;
					r2.xyzw = max(r2.xyzw, (float4)0.005);
					r2.xyzw = r2.xyzw * highlightColor.xyzw + -r1.xyzw;
					o0.xyzw = r0.yyyy * r2.xyzw + r1.xyzw;
			}
			#elif defined(OUTLINE_MODE)
			void frag(v2f i, out float4 o0 : SV_Target0)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					v0.xyzw = i.SV_Position;
					v1.xy = i.TEXCOORD0;
					o0 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0;
					r0.xy = v1.xy * _MainTex_ST.xy + _MainTex_ST.zw;
					r1.xyzw = _MainTex.Sample(sampler_MainTex, r0.xy).xyzw;
					r2.xyz = (float3)0;
					r0.z = 0;
					while (true)
					{
						r0.w = asfloat((uint)((asint(r0.z)) >= (6)) * 0xffffffffu);
						if (asuint(r0.w) != 0u) break;
						r0.w = (float)asint(r0.z);
						r0.w = r0.w + -3.0;
						r3.x = r0.w * _MainTex_TexelSize.x;
						r4.xyz = r2.xyz;
						r0.w = 0;
						while (true)
						{
							r1.y = asfloat((uint)((asint(r0.w)) >= (6)) * 0xffffffffu);
							if (asuint(r1.y) != 0u) break;
							r1.y = (float)asint(r0.w);
							r1.y = r1.y + -3.0;
							r3.y = r1.y * _MainTex_TexelSize.y;
							r3.zw = r0.xy + r3.xy;
							r5.xyzw = _MainTex.Sample(sampler_MainTex, r3.zw).xyzw;
							r5.xyz = r4.xyz + r5.xzw;
							r3.yz = r0.xy + -r3.xy;
							r6.xyzw = _MainTex.Sample(sampler_MainTex, r3.yz).xyzw;
							r4.xyz = r5.xyz + r6.xzw;
							r0.w = asfloat(asint(r0.w) + 2);
						}
						r2.xyz = r4.xyz;
						r0.z = asfloat(asint(r0.z) + 2);
					}
					r1.xyz = r1.xzw * (float3)1e+02;
					r1.xyz = saturate(r2.xyz * (float3)0.04 + -r1.xyz);
					r2.y = r1.y * intensity.x;
					r2.xy = r2.yy;
					r2.zw = float2(0, 1.0);
					r1.xyzw = r1.xxxz * intensity.xxxx + r2.xyzw;
					r1.xyzw = min(r1.xyzw, (float4)1.1);
					r2.xyzw = -r1.xyzw + (float4)1.0;
					r0.xyzw = _SceneTex.Sample(sampler_SceneTex, r0.xy).xyzw;
					r0.xyzw = r0.xyzw * r2.xyzw;
					o0.xyzw = r1.yyzw * outlineColor.xyzw + r0.xyzw;
			}
			#elif defined(VR_OUTLINE_MODE)
			void frag(v2f i, out float4 o0 : SV_Target0)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					v0.xyzw = i.SV_Position;
					v1.xy = i.TEXCOORD0;
					o0 = 0;
					float4 r0 = 0;
					r0.xy = v1.xy * _MainTex_ST.xy + _MainTex_ST.zw;
					o0.xyzw = _SceneTex.Sample(sampler_SceneTex, r0.xy).xyzw;
			}
			#else // 
			void frag(v2f i, out float4 o0 : SV_Target0)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					v0.xyzw = i.SV_Position;
					v1.xy = i.TEXCOORD0;
					o0 = 0;
					float4 r0 = 0;
					r0.xy = v1.xy * _MainTex_ST.xy + _MainTex_ST.zw;
					o0.xyzw = _SceneTex.Sample(sampler_SceneTex, r0.xy).xyzw;
			}
			#endif
			ENDCG
		}
	}
}
