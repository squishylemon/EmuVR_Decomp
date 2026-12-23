// Reconstructed from the original D3D11 bytecode in the Unity 2018 build of the game.
Shader "Oculus/Underlay Transparent Occluder"
{
	Properties
	{
		_Color ("Main Color", Color) = (1,1,1,1)
		_MainTex ("Base (RGB) Trans (A)", 2D) = "white" {}
	}
	SubShader
	{
		Tags { "IGNOREPROJECTOR"="true" "QUEUE"="Transparent" "RenderType"="Transparent" }
		Pass
		{
			Blend SrcAlpha OneMinusSrcAlpha
			ColorMask 0
			ZTest LEqual
			ZWrite On
			Cull Back
			CGPROGRAM
			#pragma vertex vert
			#pragma fragment frag
			#pragma target 4.0
			#pragma only_renderers d3d11
			#pragma multi_compile _ FOG_EXP2


			#if defined(FOG_EXP2)
			struct appdata
			{
				float4 POSITION0 : POSITION0;
				float4 COLOR0 : COLOR0;
			};
			struct v2f
			{
				float4 COLOR0 : COLOR0;
				float TEXCOORD0 : TEXCOORD0;
				float4 SV_POSITION : SV_POSITION;
			};
			v2f vert(appdata i)
			{
					float4 v0 = i.POSITION0;
					float4 v1 = i.COLOR0;
					float4 o0 = 0;
					float4 o1 = 0;
					float4 o2 = 0;
					float4 r0 = 0, r1 = 0;
					o0.xyzw = saturate(v1.xyzw);
					r0.xyz = transpose(unity_ObjectToWorld)[1].yyy * transpose(unity_MatrixV)[1].xyz;
					r0.xyz = transpose(unity_MatrixV)[0].xyz * transpose(unity_ObjectToWorld)[1].xxx + r0.xyz;
					r0.xyz = transpose(unity_MatrixV)[2].xyz * transpose(unity_ObjectToWorld)[1].zzz + r0.xyz;
					r0.xyz = transpose(unity_MatrixV)[3].xyz * transpose(unity_ObjectToWorld)[1].www + r0.xyz;
					r0.xyz = r0.xyz * v0.yyy;
					r1.xyz = transpose(unity_ObjectToWorld)[0].yyy * transpose(unity_MatrixV)[1].xyz;
					r1.xyz = transpose(unity_MatrixV)[0].xyz * transpose(unity_ObjectToWorld)[0].xxx + r1.xyz;
					r1.xyz = transpose(unity_MatrixV)[2].xyz * transpose(unity_ObjectToWorld)[0].zzz + r1.xyz;
					r1.xyz = transpose(unity_MatrixV)[3].xyz * transpose(unity_ObjectToWorld)[0].www + r1.xyz;
					r0.xyz = r1.xyz * v0.xxx + r0.xyz;
					r1.xyz = transpose(unity_ObjectToWorld)[2].yyy * transpose(unity_MatrixV)[1].xyz;
					r1.xyz = transpose(unity_MatrixV)[0].xyz * transpose(unity_ObjectToWorld)[2].xxx + r1.xyz;
					r1.xyz = transpose(unity_MatrixV)[2].xyz * transpose(unity_ObjectToWorld)[2].zzz + r1.xyz;
					r1.xyz = transpose(unity_MatrixV)[3].xyz * transpose(unity_ObjectToWorld)[2].www + r1.xyz;
					r0.xyz = r1.xyz * v0.zzz + r0.xyz;
					r1.xyz = transpose(unity_ObjectToWorld)[3].yyy * transpose(unity_MatrixV)[1].xyz;
					r1.xyz = transpose(unity_MatrixV)[0].xyz * transpose(unity_ObjectToWorld)[3].xxx + r1.xyz;
					r1.xyz = transpose(unity_MatrixV)[2].xyz * transpose(unity_ObjectToWorld)[3].zzz + r1.xyz;
					r1.xyz = transpose(unity_MatrixV)[3].xyz * transpose(unity_ObjectToWorld)[3].www + r1.xyz;
					r0.xyz = r0.xyz + r1.xyz;
					r0.x = dot(r0.xyz, r0.xyz);
					r0.x = sqrt(r0.x);
					r0.x = r0.x * unity_FogParams.x;
					r0.x = r0.x * -r0.x;
					o1.x = exp2(r0.x);
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r0.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					r1.xyzw = r0.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r1.xyzw = transpose(unity_MatrixVP)[0].xyzw * r0.xxxx + r1.xyzw;
					r1.xyzw = transpose(unity_MatrixVP)[2].xyzw * r0.zzzz + r1.xyzw;
					o2.xyzw = transpose(unity_MatrixVP)[3].xyzw * r0.wwww + r1.xyzw;
					v2f o;
					o.COLOR0 = o0.xyzw;
					o.TEXCOORD0 = o1.x;
					o.SV_POSITION = o2.xyzw;
					return o;
			}
			#else // 
			struct appdata
			{
				float4 POSITION0 : POSITION0;
				float4 COLOR0 : COLOR0;
			};
			struct v2f
			{
				float4 COLOR0 : COLOR0;
				float4 SV_POSITION : SV_POSITION;
			};
			v2f vert(appdata i)
			{
					float4 v0 = i.POSITION0;
					float4 v1 = i.COLOR0;
					float4 o0 = 0;
					float4 o1 = 0;
					float4 r0 = 0, r1 = 0;
					o0.xyzw = saturate(v1.xyzw);
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r0.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					r1.xyzw = r0.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r1.xyzw = transpose(unity_MatrixVP)[0].xyzw * r0.xxxx + r1.xyzw;
					r1.xyzw = transpose(unity_MatrixVP)[2].xyzw * r0.zzzz + r1.xyzw;
					o1.xyzw = transpose(unity_MatrixVP)[3].xyzw * r0.wwww + r1.xyzw;
					v2f o;
					o.COLOR0 = o0.xyzw;
					o.SV_POSITION = o1.xyzw;
					return o;
			}
			#endif

			#if defined(FOG_EXP2)
			void frag(v2f i, out float4 o0 : SV_Target0)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					float4 v2 = 0;
					v0.xyzw = i.COLOR0;
					v1.x = i.TEXCOORD0;
					v2.xyzw = i.SV_POSITION;
					o0 = 0;
					float4 r0 = 0;
					r0.xyz = v0.xyz + -unity_FogColor.xyz;
					o0.xyz = v1.xxx * r0.xyz + unity_FogColor.xyz;
					o0.w = v0.w;
			}
			#else // 
			void frag(v2f i, out float4 o0 : SV_Target0)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					v0.xyzw = i.COLOR0;
					v1.xyzw = i.SV_POSITION;
					o0 = 0;
					o0.xyzw = v0.xyzw;
			}
			#endif
			ENDCG
		}
		Pass
		{
			Name "FORWARD"
			Tags { "LightMode"="ForwardBase" "SHADOWSUPPORT"="true" }
			Blend SrcAlpha OneMinusSrcAlpha
			ZTest LEqual
			ZWrite On
			Cull Back
			CGPROGRAM
			#pragma vertex vert
			#pragma fragment frag
			#pragma target 4.0
			#pragma only_renderers d3d11
			#pragma multi_compile DIRECTIONAL
			#pragma multi_compile _ FOG_EXP2
			#pragma multi_compile _ LIGHTPROBE_SH
			#pragma multi_compile _ SHADOWS_SCREEN
			#pragma multi_compile _ VERTEXLIGHT_ON

			Texture2D _ShadowMapTexture; SamplerState sampler_ShadowMapTexture;
			float4 _LightColor0;
			float4 _Color;

			#if defined(DIRECTIONAL) && defined(FOG_EXP2) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(VERTEXLIGHT_ON)
			struct appdata
			{
				float4 POSITION0 : POSITION0;
				float4 TANGENT0 : TANGENT0;
				float4 NORMAL0 : NORMAL0;
				float4 TEXCOORD0 : TEXCOORD0;
				float4 TEXCOORD1 : TEXCOORD1;
				float4 TEXCOORD2 : TEXCOORD2;
				float4 TEXCOORD3 : TEXCOORD3;
				float4 COLOR0 : COLOR0;
			};
			struct v2f
			{
				float4 SV_POSITION : SV_POSITION;
				float3 TEXCOORD0 : TEXCOORD0;
				float TEXCOORD3 : TEXCOORD3;
				float3 TEXCOORD1 : TEXCOORD1;
				float3 TEXCOORD2 : TEXCOORD2;
				float4 TEXCOORD4 : TEXCOORD4;
				float4 TEXCOORD5 : TEXCOORD5;
			};
			v2f vert(appdata i)
			{
					float4 v0 = i.POSITION0;
					float4 v1 = i.TANGENT0;
					float4 v2 = i.NORMAL0;
					float4 v3 = i.TEXCOORD0;
					float4 v4 = i.TEXCOORD1;
					float4 v5 = i.TEXCOORD2;
					float4 v6 = i.TEXCOORD3;
					float4 v7 = i.COLOR0;
					float4 o0 = 0;
					float4 o1 = 0;
					float4 o2 = 0;
					float4 o3 = 0;
					float4 o4 = 0;
					float4 o5 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r1.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					r0.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r2.xyzw = r1.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r2.xyzw = transpose(unity_MatrixVP)[0].xyzw * r1.xxxx + r2.xyzw;
					r2.xyzw = transpose(unity_MatrixVP)[2].xyzw * r1.zzzz + r2.xyzw;
					r1.xyzw = transpose(unity_MatrixVP)[3].xyzw * r1.wwww + r2.xyzw;
					o0.xyzw = r1.xyzw;
					o1.w = r1.z;
					r2.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r2.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r2.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r0.w = dot(r2.xyz, r2.xyz);
					r0.w = rsqrt(r0.w);
					r2.xyz = r0.www * r2.xyz;
					o1.xyz = r2.xyz;
					o2.xyz = r0.xyz;
					r3.xyzw = -r0.xxxx + unity_4LightPosX0.xyzw;
					r4.xyzw = -r0.yyyy + unity_4LightPosY0.xyzw;
					r0.xyzw = -r0.zzzz + unity_4LightPosZ0.xyzw;
					r5.xyzw = r2.yyyy * r4.xyzw;
					r4.xyzw = r4.xyzw * r4.xyzw;
					r4.xyzw = r3.xyzw * r3.xyzw + r4.xyzw;
					r3.xyzw = r3.xyzw * r2.xxxx + r5.xyzw;
					r3.xyzw = r0.xyzw * r2.zzzz + r3.xyzw;
					r0.xyzw = r0.xyzw * r0.xyzw + r4.xyzw;
					r0.xyzw = max(r0.xyzw, (float4)1e-06);
					r4.xyzw = rsqrt(r0.xyzw);
					r0.xyzw = r0.xyzw * unity_4LightAtten0.xyzw + (float4)1.0;
					r0.xyzw = (float4)1.0 / r0.xyzw;
					r3.xyzw = r3.xyzw * r4.xyzw;
					r3.xyzw = max(r3.xyzw, (float4)0);
					r0.xyzw = r0.xyzw * r3.xyzw;
					r3.xyz = r0.yyy * unity_LightColor[1].xyz;
					r3.xyz = unity_LightColor[0].xyz * r0.xxx + r3.xyz;
					r0.xyz = unity_LightColor[2].xyz * r0.zzz + r3.xyz;
					r0.xyz = unity_LightColor[3].xyz * r0.www + r0.xyz;
					r0.w = r2.y * r2.y;
					r0.w = r2.x * r2.x + -r0.w;
					r2.xyzw = r2.yzzx * r2.xyzz;
					r3.x = dot(unity_SHBr.xyzw, r2.xyzw);
					r3.y = dot(unity_SHBg.xyzw, r2.xyzw);
					r3.z = dot(unity_SHBb.xyzw, r2.xyzw);
					r2.xyz = unity_SHC.xyz * r0.www + r3.xyz;
					o3.xyz = r0.xyz + r2.xyz;
					r0.x = r1.y * _ProjectionParams.x;
					r0.w = r0.x * 0.5;
					r0.xz = r1.xw * (float2)0.5;
					o4.zw = r1.zw;
					o4.xy = r0.zz + r0.xw;
					o5.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyz;
					o.TEXCOORD3 = o1.w;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD2 = o3.xyz;
					o.TEXCOORD4 = o4.xyzw;
					o.TEXCOORD5 = o5.xyzw;
					return o;
			}
			#elif defined(DIRECTIONAL) && defined(FOG_EXP2) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN)
			struct appdata
			{
				float4 POSITION0 : POSITION0;
				float4 TANGENT0 : TANGENT0;
				float4 NORMAL0 : NORMAL0;
				float4 TEXCOORD0 : TEXCOORD0;
				float4 TEXCOORD1 : TEXCOORD1;
				float4 TEXCOORD2 : TEXCOORD2;
				float4 TEXCOORD3 : TEXCOORD3;
				float4 COLOR0 : COLOR0;
			};
			struct v2f
			{
				float4 SV_POSITION : SV_POSITION;
				float3 TEXCOORD0 : TEXCOORD0;
				float TEXCOORD3 : TEXCOORD3;
				float3 TEXCOORD1 : TEXCOORD1;
				float3 TEXCOORD2 : TEXCOORD2;
				float4 TEXCOORD4 : TEXCOORD4;
				float4 TEXCOORD5 : TEXCOORD5;
			};
			v2f vert(appdata i)
			{
					float4 v0 = i.POSITION0;
					float4 v1 = i.TANGENT0;
					float4 v2 = i.NORMAL0;
					float4 v3 = i.TEXCOORD0;
					float4 v4 = i.TEXCOORD1;
					float4 v5 = i.TEXCOORD2;
					float4 v6 = i.TEXCOORD3;
					float4 v7 = i.COLOR0;
					float4 o0 = 0;
					float4 o1 = 0;
					float4 o2 = 0;
					float4 o3 = 0;
					float4 o4 = 0;
					float4 o5 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r1.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					o2.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xyzw = r1.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[0].xyzw * r1.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[2].xyzw * r1.zzzz + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[3].xyzw * r1.wwww + r0.xyzw;
					o0.xyzw = r0.xyzw;
					o1.w = r0.z;
					r1.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r1.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r1.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r1.w = dot(r1.xyz, r1.xyz);
					r1.w = rsqrt(r1.w);
					r1.xyz = r1.www * r1.xyz;
					o1.xyz = r1.xyz;
					r1.w = r1.y * r1.y;
					r1.w = r1.x * r1.x + -r1.w;
					r2.xyzw = r1.yzzx * r1.xyzz;
					r1.x = dot(unity_SHBr.xyzw, r2.xyzw);
					r1.y = dot(unity_SHBg.xyzw, r2.xyzw);
					r1.z = dot(unity_SHBb.xyzw, r2.xyzw);
					o3.xyz = unity_SHC.xyz * r1.www + r1.xyz;
					r0.y = r0.y * _ProjectionParams.x;
					r1.xzw = r0.xwy * (float3)0.5;
					o4.zw = r0.zw;
					o4.xy = r1.zz + r1.xw;
					o5.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyz;
					o.TEXCOORD3 = o1.w;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD2 = o3.xyz;
					o.TEXCOORD4 = o4.xyzw;
					o.TEXCOORD5 = o5.xyzw;
					return o;
			}
			#elif defined(DIRECTIONAL) && defined(FOG_EXP2) && defined(LIGHTPROBE_SH) && defined(VERTEXLIGHT_ON)
			struct appdata
			{
				float4 POSITION0 : POSITION0;
				float4 TANGENT0 : TANGENT0;
				float4 NORMAL0 : NORMAL0;
				float4 TEXCOORD0 : TEXCOORD0;
				float4 TEXCOORD1 : TEXCOORD1;
				float4 TEXCOORD2 : TEXCOORD2;
				float4 TEXCOORD3 : TEXCOORD3;
				float4 COLOR0 : COLOR0;
			};
			struct v2f
			{
				float4 SV_POSITION : SV_POSITION;
				float3 TEXCOORD0 : TEXCOORD0;
				float TEXCOORD3 : TEXCOORD3;
				float3 TEXCOORD1 : TEXCOORD1;
				float3 TEXCOORD2 : TEXCOORD2;
				float4 TEXCOORD4 : TEXCOORD4;
			};
			v2f vert(appdata i)
			{
					float4 v0 = i.POSITION0;
					float4 v1 = i.TANGENT0;
					float4 v2 = i.NORMAL0;
					float4 v3 = i.TEXCOORD0;
					float4 v4 = i.TEXCOORD1;
					float4 v5 = i.TEXCOORD2;
					float4 v6 = i.TEXCOORD3;
					float4 v7 = i.COLOR0;
					float4 o0 = 0;
					float4 o1 = 0;
					float4 o2 = 0;
					float4 o3 = 0;
					float4 o4 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r1.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					r0.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r2.xyzw = r1.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r2.xyzw = transpose(unity_MatrixVP)[0].xyzw * r1.xxxx + r2.xyzw;
					r2.xyzw = transpose(unity_MatrixVP)[2].xyzw * r1.zzzz + r2.xyzw;
					r1.xyzw = transpose(unity_MatrixVP)[3].xyzw * r1.wwww + r2.xyzw;
					o0.xyzw = r1.xyzw;
					r0.w = r1.z / _ProjectionParams.y;
					r0.w = -r0.w + 1.0;
					r0.w = r0.w * _ProjectionParams.z;
					r0.w = max(r0.w, 0);
					r0.w = r0.w * unity_FogParams.x;
					r0.w = r0.w * -r0.w;
					o1.w = exp2(r0.w);
					r1.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r1.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r1.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r0.w = dot(r1.xyz, r1.xyz);
					r0.w = rsqrt(r0.w);
					r1.xyz = r0.www * r1.xyz;
					o1.xyz = r1.xyz;
					o2.xyz = r0.xyz;
					r0.w = r1.y * r1.y;
					r0.w = r1.x * r1.x + -r0.w;
					r2.xyzw = r1.yzzx * r1.xyzz;
					r3.x = dot(unity_SHBr.xyzw, r2.xyzw);
					r3.y = dot(unity_SHBg.xyzw, r2.xyzw);
					r3.z = dot(unity_SHBb.xyzw, r2.xyzw);
					r2.xyz = unity_SHC.xyz * r0.www + r3.xyz;
					r1.w = 1.0;
					r3.x = dot(unity_SHAr.xyzw, r1.xyzw);
					r3.y = dot(unity_SHAg.xyzw, r1.xyzw);
					r3.z = dot(unity_SHAb.xyzw, r1.xyzw);
					r2.xyz = r2.xyz + r3.xyz;
					r2.xyz = max(r2.xyz, (float3)0);
					r3.xyzw = -r0.yyyy + unity_4LightPosY0.xyzw;
					r4.xyzw = r1.yyyy * r3.xyzw;
					r3.xyzw = r3.xyzw * r3.xyzw;
					r5.xyzw = -r0.xxxx + unity_4LightPosX0.xyzw;
					r0.xyzw = -r0.zzzz + unity_4LightPosZ0.xyzw;
					r4.xyzw = r5.xyzw * r1.xxxx + r4.xyzw;
					r1.xyzw = r0.xyzw * r1.zzzz + r4.xyzw;
					r3.xyzw = r5.xyzw * r5.xyzw + r3.xyzw;
					r0.xyzw = r0.xyzw * r0.xyzw + r3.xyzw;
					r0.xyzw = max(r0.xyzw, (float4)1e-06);
					r3.xyzw = rsqrt(r0.xyzw);
					r0.xyzw = r0.xyzw * unity_4LightAtten0.xyzw + (float4)1.0;
					r0.xyzw = (float4)1.0 / r0.xyzw;
					r1.xyzw = r1.xyzw * r3.xyzw;
					r1.xyzw = max(r1.xyzw, (float4)0);
					r0.xyzw = r0.xyzw * r1.xyzw;
					r1.xyz = r0.yyy * unity_LightColor[1].xyz;
					r1.xyz = unity_LightColor[0].xyz * r0.xxx + r1.xyz;
					r0.xyz = unity_LightColor[2].xyz * r0.zzz + r1.xyz;
					r0.xyz = unity_LightColor[3].xyz * r0.www + r0.xyz;
					o3.xyz = r2.xyz + r0.xyz;
					o4.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyz;
					o.TEXCOORD3 = o1.w;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD2 = o3.xyz;
					o.TEXCOORD4 = o4.xyzw;
					return o;
			}
			#elif defined(DIRECTIONAL) && defined(FOG_EXP2) && defined(SHADOWS_SCREEN) && defined(VERTEXLIGHT_ON)
			struct appdata
			{
				float4 POSITION0 : POSITION0;
				float4 TANGENT0 : TANGENT0;
				float4 NORMAL0 : NORMAL0;
				float4 TEXCOORD0 : TEXCOORD0;
				float4 TEXCOORD1 : TEXCOORD1;
				float4 TEXCOORD2 : TEXCOORD2;
				float4 TEXCOORD3 : TEXCOORD3;
				float4 COLOR0 : COLOR0;
			};
			struct v2f
			{
				float4 SV_POSITION : SV_POSITION;
				float3 TEXCOORD0 : TEXCOORD0;
				float TEXCOORD3 : TEXCOORD3;
				float3 TEXCOORD1 : TEXCOORD1;
				float4 TEXCOORD4 : TEXCOORD4;
				float4 TEXCOORD5 : TEXCOORD5;
			};
			v2f vert(appdata i)
			{
					float4 v0 = i.POSITION0;
					float4 v1 = i.TANGENT0;
					float4 v2 = i.NORMAL0;
					float4 v3 = i.TEXCOORD0;
					float4 v4 = i.TEXCOORD1;
					float4 v5 = i.TEXCOORD2;
					float4 v6 = i.TEXCOORD3;
					float4 v7 = i.COLOR0;
					float4 o0 = 0;
					float4 o1 = 0;
					float4 o2 = 0;
					float4 o3 = 0;
					float4 o4 = 0;
					float4 r0 = 0, r1 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r1.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					o2.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xyzw = r1.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[0].xyzw * r1.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[2].xyzw * r1.zzzz + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[3].xyzw * r1.wwww + r0.xyzw;
					o0.xyzw = r0.xyzw;
					r1.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r1.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r1.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r1.w = dot(r1.xyz, r1.xyz);
					r1.w = rsqrt(r1.w);
					o1.xyz = r1.www * r1.xyz;
					o1.w = r0.z;
					r0.y = r0.y * _ProjectionParams.x;
					r1.xzw = r0.xwy * (float3)0.5;
					o3.zw = r0.zw;
					o3.xy = r1.zz + r1.xw;
					o4.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyz;
					o.TEXCOORD3 = o1.w;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD4 = o3.xyzw;
					o.TEXCOORD5 = o4.xyzw;
					return o;
			}
			#elif defined(DIRECTIONAL) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(VERTEXLIGHT_ON)
			struct appdata
			{
				float4 POSITION0 : POSITION0;
				float4 TANGENT0 : TANGENT0;
				float4 NORMAL0 : NORMAL0;
				float4 TEXCOORD0 : TEXCOORD0;
				float4 TEXCOORD1 : TEXCOORD1;
				float4 TEXCOORD2 : TEXCOORD2;
				float4 TEXCOORD3 : TEXCOORD3;
				float4 COLOR0 : COLOR0;
			};
			struct v2f
			{
				float4 SV_POSITION : SV_POSITION;
				float3 TEXCOORD0 : TEXCOORD0;
				float3 TEXCOORD1 : TEXCOORD1;
				float3 TEXCOORD2 : TEXCOORD2;
				float4 TEXCOORD4 : TEXCOORD4;
				float4 TEXCOORD5 : TEXCOORD5;
			};
			v2f vert(appdata i)
			{
					float4 v0 = i.POSITION0;
					float4 v1 = i.TANGENT0;
					float4 v2 = i.NORMAL0;
					float4 v3 = i.TEXCOORD0;
					float4 v4 = i.TEXCOORD1;
					float4 v5 = i.TEXCOORD2;
					float4 v6 = i.TEXCOORD3;
					float4 v7 = i.COLOR0;
					float4 o0 = 0;
					float4 o1 = 0;
					float4 o2 = 0;
					float4 o3 = 0;
					float4 o4 = 0;
					float4 o5 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r1.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					r0.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r2.xyzw = r1.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r2.xyzw = transpose(unity_MatrixVP)[0].xyzw * r1.xxxx + r2.xyzw;
					r2.xyzw = transpose(unity_MatrixVP)[2].xyzw * r1.zzzz + r2.xyzw;
					r1.xyzw = transpose(unity_MatrixVP)[3].xyzw * r1.wwww + r2.xyzw;
					o0.xyzw = r1.xyzw;
					r2.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r2.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r2.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r0.w = dot(r2.xyz, r2.xyz);
					r0.w = rsqrt(r0.w);
					r2.xyz = r0.www * r2.xyz;
					o1.xyz = r2.xyz;
					o2.xyz = r0.xyz;
					r3.xyzw = -r0.xxxx + unity_4LightPosX0.xyzw;
					r4.xyzw = -r0.yyyy + unity_4LightPosY0.xyzw;
					r0.xyzw = -r0.zzzz + unity_4LightPosZ0.xyzw;
					r5.xyzw = r2.yyyy * r4.xyzw;
					r4.xyzw = r4.xyzw * r4.xyzw;
					r4.xyzw = r3.xyzw * r3.xyzw + r4.xyzw;
					r3.xyzw = r3.xyzw * r2.xxxx + r5.xyzw;
					r3.xyzw = r0.xyzw * r2.zzzz + r3.xyzw;
					r0.xyzw = r0.xyzw * r0.xyzw + r4.xyzw;
					r0.xyzw = max(r0.xyzw, (float4)1e-06);
					r4.xyzw = rsqrt(r0.xyzw);
					r0.xyzw = r0.xyzw * unity_4LightAtten0.xyzw + (float4)1.0;
					r0.xyzw = (float4)1.0 / r0.xyzw;
					r3.xyzw = r3.xyzw * r4.xyzw;
					r3.xyzw = max(r3.xyzw, (float4)0);
					r0.xyzw = r0.xyzw * r3.xyzw;
					r3.xyz = r0.yyy * unity_LightColor[1].xyz;
					r3.xyz = unity_LightColor[0].xyz * r0.xxx + r3.xyz;
					r0.xyz = unity_LightColor[2].xyz * r0.zzz + r3.xyz;
					r0.xyz = unity_LightColor[3].xyz * r0.www + r0.xyz;
					r0.w = r2.y * r2.y;
					r0.w = r2.x * r2.x + -r0.w;
					r2.xyzw = r2.yzzx * r2.xyzz;
					r3.x = dot(unity_SHBr.xyzw, r2.xyzw);
					r3.y = dot(unity_SHBg.xyzw, r2.xyzw);
					r3.z = dot(unity_SHBb.xyzw, r2.xyzw);
					r2.xyz = unity_SHC.xyz * r0.www + r3.xyz;
					o3.xyz = r0.xyz + r2.xyz;
					r0.x = r1.y * _ProjectionParams.x;
					r0.w = r0.x * 0.5;
					r0.xz = r1.xw * (float2)0.5;
					o4.zw = r1.zw;
					o4.xy = r0.zz + r0.xw;
					o5.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyz;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD2 = o3.xyz;
					o.TEXCOORD4 = o4.xyzw;
					o.TEXCOORD5 = o5.xyzw;
					return o;
			}
			#elif defined(DIRECTIONAL) && defined(FOG_EXP2) && defined(LIGHTPROBE_SH)
			struct appdata
			{
				float4 POSITION0 : POSITION0;
				float4 TANGENT0 : TANGENT0;
				float4 NORMAL0 : NORMAL0;
				float4 TEXCOORD0 : TEXCOORD0;
				float4 TEXCOORD1 : TEXCOORD1;
				float4 TEXCOORD2 : TEXCOORD2;
				float4 TEXCOORD3 : TEXCOORD3;
				float4 COLOR0 : COLOR0;
			};
			struct v2f
			{
				float4 SV_POSITION : SV_POSITION;
				float3 TEXCOORD0 : TEXCOORD0;
				float TEXCOORD3 : TEXCOORD3;
				float3 TEXCOORD1 : TEXCOORD1;
				float3 TEXCOORD2 : TEXCOORD2;
				float4 TEXCOORD4 : TEXCOORD4;
			};
			v2f vert(appdata i)
			{
					float4 v0 = i.POSITION0;
					float4 v1 = i.TANGENT0;
					float4 v2 = i.NORMAL0;
					float4 v3 = i.TEXCOORD0;
					float4 v4 = i.TEXCOORD1;
					float4 v5 = i.TEXCOORD2;
					float4 v6 = i.TEXCOORD3;
					float4 v7 = i.COLOR0;
					float4 o0 = 0;
					float4 o1 = 0;
					float4 o2 = 0;
					float4 o3 = 0;
					float4 o4 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r1.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					o2.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xyzw = r1.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[0].xyzw * r1.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[2].xyzw * r1.zzzz + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[3].xyzw * r1.wwww + r0.xyzw;
					o0.xyzw = r0.xyzw;
					r0.x = r0.z / _ProjectionParams.y;
					r0.x = -r0.x + 1.0;
					r0.x = r0.x * _ProjectionParams.z;
					r0.x = max(r0.x, 0);
					r0.x = r0.x * unity_FogParams.x;
					r0.x = r0.x * -r0.x;
					o1.w = exp2(r0.x);
					r0.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r0.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r0.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					o1.xyz = r0.xyz;
					r1.x = r0.y * r0.y;
					r1.x = r0.x * r0.x + -r1.x;
					r2.xyzw = r0.yzzx * r0.xyzz;
					r3.x = dot(unity_SHBr.xyzw, r2.xyzw);
					r3.y = dot(unity_SHBg.xyzw, r2.xyzw);
					r3.z = dot(unity_SHBb.xyzw, r2.xyzw);
					r1.xyz = unity_SHC.xyz * r1.xxx + r3.xyz;
					r0.w = 1.0;
					r2.x = dot(unity_SHAr.xyzw, r0.xyzw);
					r2.y = dot(unity_SHAg.xyzw, r0.xyzw);
					r2.z = dot(unity_SHAb.xyzw, r0.xyzw);
					r0.xyz = r1.xyz + r2.xyz;
					o3.xyz = max(r0.xyz, (float3)0);
					o4.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyz;
					o.TEXCOORD3 = o1.w;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD2 = o3.xyz;
					o.TEXCOORD4 = o4.xyzw;
					return o;
			}
			#elif defined(DIRECTIONAL) && defined(FOG_EXP2) && defined(SHADOWS_SCREEN)
			struct appdata
			{
				float4 POSITION0 : POSITION0;
				float4 TANGENT0 : TANGENT0;
				float4 NORMAL0 : NORMAL0;
				float4 TEXCOORD0 : TEXCOORD0;
				float4 TEXCOORD1 : TEXCOORD1;
				float4 TEXCOORD2 : TEXCOORD2;
				float4 TEXCOORD3 : TEXCOORD3;
				float4 COLOR0 : COLOR0;
			};
			struct v2f
			{
				float4 SV_POSITION : SV_POSITION;
				float3 TEXCOORD0 : TEXCOORD0;
				float TEXCOORD3 : TEXCOORD3;
				float3 TEXCOORD1 : TEXCOORD1;
				float4 TEXCOORD4 : TEXCOORD4;
				float4 TEXCOORD5 : TEXCOORD5;
			};
			v2f vert(appdata i)
			{
					float4 v0 = i.POSITION0;
					float4 v1 = i.TANGENT0;
					float4 v2 = i.NORMAL0;
					float4 v3 = i.TEXCOORD0;
					float4 v4 = i.TEXCOORD1;
					float4 v5 = i.TEXCOORD2;
					float4 v6 = i.TEXCOORD3;
					float4 v7 = i.COLOR0;
					float4 o0 = 0;
					float4 o1 = 0;
					float4 o2 = 0;
					float4 o3 = 0;
					float4 o4 = 0;
					float4 r0 = 0, r1 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r1.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					o2.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xyzw = r1.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[0].xyzw * r1.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[2].xyzw * r1.zzzz + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[3].xyzw * r1.wwww + r0.xyzw;
					o0.xyzw = r0.xyzw;
					r1.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r1.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r1.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r1.w = dot(r1.xyz, r1.xyz);
					r1.w = rsqrt(r1.w);
					o1.xyz = r1.www * r1.xyz;
					o1.w = r0.z;
					r0.y = r0.y * _ProjectionParams.x;
					r1.xzw = r0.xwy * (float3)0.5;
					o3.zw = r0.zw;
					o3.xy = r1.zz + r1.xw;
					o4.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyz;
					o.TEXCOORD3 = o1.w;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD4 = o3.xyzw;
					o.TEXCOORD5 = o4.xyzw;
					return o;
			}
			#elif defined(DIRECTIONAL) && defined(FOG_EXP2) && defined(VERTEXLIGHT_ON)
			struct appdata
			{
				float4 POSITION0 : POSITION0;
				float4 TANGENT0 : TANGENT0;
				float4 NORMAL0 : NORMAL0;
				float4 TEXCOORD0 : TEXCOORD0;
				float4 TEXCOORD1 : TEXCOORD1;
				float4 TEXCOORD2 : TEXCOORD2;
				float4 TEXCOORD3 : TEXCOORD3;
				float4 COLOR0 : COLOR0;
			};
			struct v2f
			{
				float4 SV_POSITION : SV_POSITION;
				float3 TEXCOORD0 : TEXCOORD0;
				float TEXCOORD3 : TEXCOORD3;
				float3 TEXCOORD1 : TEXCOORD1;
				float4 TEXCOORD4 : TEXCOORD4;
			};
			v2f vert(appdata i)
			{
					float4 v0 = i.POSITION0;
					float4 v1 = i.TANGENT0;
					float4 v2 = i.NORMAL0;
					float4 v3 = i.TEXCOORD0;
					float4 v4 = i.TEXCOORD1;
					float4 v5 = i.TEXCOORD2;
					float4 v6 = i.TEXCOORD3;
					float4 v7 = i.COLOR0;
					float4 o0 = 0;
					float4 o1 = 0;
					float4 o2 = 0;
					float4 o3 = 0;
					float4 r0 = 0, r1 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r1.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					o2.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xyzw = r1.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[0].xyzw * r1.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[2].xyzw * r1.zzzz + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[3].xyzw * r1.wwww + r0.xyzw;
					o0.xyzw = r0.xyzw;
					r0.x = r0.z / _ProjectionParams.y;
					r0.x = -r0.x + 1.0;
					r0.x = r0.x * _ProjectionParams.z;
					r0.x = max(r0.x, 0);
					r0.x = r0.x * unity_FogParams.x;
					r0.x = r0.x * -r0.x;
					o1.w = exp2(r0.x);
					r0.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r0.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r0.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					o1.xyz = r0.www * r0.xyz;
					o3.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyz;
					o.TEXCOORD3 = o1.w;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD4 = o3.xyzw;
					return o;
			}
			#elif defined(DIRECTIONAL) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN)
			struct appdata
			{
				float4 POSITION0 : POSITION0;
				float4 TANGENT0 : TANGENT0;
				float4 NORMAL0 : NORMAL0;
				float4 TEXCOORD0 : TEXCOORD0;
				float4 TEXCOORD1 : TEXCOORD1;
				float4 TEXCOORD2 : TEXCOORD2;
				float4 TEXCOORD3 : TEXCOORD3;
				float4 COLOR0 : COLOR0;
			};
			struct v2f
			{
				float4 SV_POSITION : SV_POSITION;
				float3 TEXCOORD0 : TEXCOORD0;
				float3 TEXCOORD1 : TEXCOORD1;
				float3 TEXCOORD2 : TEXCOORD2;
				float4 TEXCOORD4 : TEXCOORD4;
				float4 TEXCOORD5 : TEXCOORD5;
			};
			v2f vert(appdata i)
			{
					float4 v0 = i.POSITION0;
					float4 v1 = i.TANGENT0;
					float4 v2 = i.NORMAL0;
					float4 v3 = i.TEXCOORD0;
					float4 v4 = i.TEXCOORD1;
					float4 v5 = i.TEXCOORD2;
					float4 v6 = i.TEXCOORD3;
					float4 v7 = i.COLOR0;
					float4 o0 = 0;
					float4 o1 = 0;
					float4 o2 = 0;
					float4 o3 = 0;
					float4 o4 = 0;
					float4 o5 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r1.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					o2.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xyzw = r1.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[0].xyzw * r1.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[2].xyzw * r1.zzzz + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[3].xyzw * r1.wwww + r0.xyzw;
					o0.xyzw = r0.xyzw;
					r1.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r1.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r1.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r1.w = dot(r1.xyz, r1.xyz);
					r1.w = rsqrt(r1.w);
					r1.xyz = r1.www * r1.xyz;
					o1.xyz = r1.xyz;
					r1.w = r1.y * r1.y;
					r1.w = r1.x * r1.x + -r1.w;
					r2.xyzw = r1.yzzx * r1.xyzz;
					r1.x = dot(unity_SHBr.xyzw, r2.xyzw);
					r1.y = dot(unity_SHBg.xyzw, r2.xyzw);
					r1.z = dot(unity_SHBb.xyzw, r2.xyzw);
					o3.xyz = unity_SHC.xyz * r1.www + r1.xyz;
					r0.y = r0.y * _ProjectionParams.x;
					r1.xzw = r0.xwy * (float3)0.5;
					o4.zw = r0.zw;
					o4.xy = r1.zz + r1.xw;
					o5.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyz;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD2 = o3.xyz;
					o.TEXCOORD4 = o4.xyzw;
					o.TEXCOORD5 = o5.xyzw;
					return o;
			}
			#elif defined(DIRECTIONAL) && defined(LIGHTPROBE_SH) && defined(VERTEXLIGHT_ON)
			struct appdata
			{
				float4 POSITION0 : POSITION0;
				float4 TANGENT0 : TANGENT0;
				float4 NORMAL0 : NORMAL0;
				float4 TEXCOORD0 : TEXCOORD0;
				float4 TEXCOORD1 : TEXCOORD1;
				float4 TEXCOORD2 : TEXCOORD2;
				float4 TEXCOORD3 : TEXCOORD3;
				float4 COLOR0 : COLOR0;
			};
			struct v2f
			{
				float4 SV_POSITION : SV_POSITION;
				float3 TEXCOORD0 : TEXCOORD0;
				float3 TEXCOORD1 : TEXCOORD1;
				float3 TEXCOORD2 : TEXCOORD2;
				float4 TEXCOORD4 : TEXCOORD4;
			};
			v2f vert(appdata i)
			{
					float4 v0 = i.POSITION0;
					float4 v1 = i.TANGENT0;
					float4 v2 = i.NORMAL0;
					float4 v3 = i.TEXCOORD0;
					float4 v4 = i.TEXCOORD1;
					float4 v5 = i.TEXCOORD2;
					float4 v6 = i.TEXCOORD3;
					float4 v7 = i.COLOR0;
					float4 o0 = 0;
					float4 o1 = 0;
					float4 o2 = 0;
					float4 o3 = 0;
					float4 o4 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r1.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					r0.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r2.xyzw = r1.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r2.xyzw = transpose(unity_MatrixVP)[0].xyzw * r1.xxxx + r2.xyzw;
					r2.xyzw = transpose(unity_MatrixVP)[2].xyzw * r1.zzzz + r2.xyzw;
					o0.xyzw = transpose(unity_MatrixVP)[3].xyzw * r1.wwww + r2.xyzw;
					r1.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r1.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r1.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r0.w = dot(r1.xyz, r1.xyz);
					r0.w = rsqrt(r0.w);
					r1.xyz = r0.www * r1.xyz;
					o1.xyz = r1.xyz;
					o2.xyz = r0.xyz;
					r0.w = r1.y * r1.y;
					r0.w = r1.x * r1.x + -r0.w;
					r2.xyzw = r1.yzzx * r1.xyzz;
					r3.x = dot(unity_SHBr.xyzw, r2.xyzw);
					r3.y = dot(unity_SHBg.xyzw, r2.xyzw);
					r3.z = dot(unity_SHBb.xyzw, r2.xyzw);
					r2.xyz = unity_SHC.xyz * r0.www + r3.xyz;
					r1.w = 1.0;
					r3.x = dot(unity_SHAr.xyzw, r1.xyzw);
					r3.y = dot(unity_SHAg.xyzw, r1.xyzw);
					r3.z = dot(unity_SHAb.xyzw, r1.xyzw);
					r2.xyz = r2.xyz + r3.xyz;
					r2.xyz = max(r2.xyz, (float3)0);
					r3.xyzw = -r0.yyyy + unity_4LightPosY0.xyzw;
					r4.xyzw = r1.yyyy * r3.xyzw;
					r3.xyzw = r3.xyzw * r3.xyzw;
					r5.xyzw = -r0.xxxx + unity_4LightPosX0.xyzw;
					r0.xyzw = -r0.zzzz + unity_4LightPosZ0.xyzw;
					r4.xyzw = r5.xyzw * r1.xxxx + r4.xyzw;
					r1.xyzw = r0.xyzw * r1.zzzz + r4.xyzw;
					r3.xyzw = r5.xyzw * r5.xyzw + r3.xyzw;
					r0.xyzw = r0.xyzw * r0.xyzw + r3.xyzw;
					r0.xyzw = max(r0.xyzw, (float4)1e-06);
					r3.xyzw = rsqrt(r0.xyzw);
					r0.xyzw = r0.xyzw * unity_4LightAtten0.xyzw + (float4)1.0;
					r0.xyzw = (float4)1.0 / r0.xyzw;
					r1.xyzw = r1.xyzw * r3.xyzw;
					r1.xyzw = max(r1.xyzw, (float4)0);
					r0.xyzw = r0.xyzw * r1.xyzw;
					r1.xyz = r0.yyy * unity_LightColor[1].xyz;
					r1.xyz = unity_LightColor[0].xyz * r0.xxx + r1.xyz;
					r0.xyz = unity_LightColor[2].xyz * r0.zzz + r1.xyz;
					r0.xyz = unity_LightColor[3].xyz * r0.www + r0.xyz;
					o3.xyz = r2.xyz + r0.xyz;
					o4.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyz;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD2 = o3.xyz;
					o.TEXCOORD4 = o4.xyzw;
					return o;
			}
			#elif defined(DIRECTIONAL) && defined(SHADOWS_SCREEN) && defined(VERTEXLIGHT_ON)
			struct appdata
			{
				float4 POSITION0 : POSITION0;
				float4 TANGENT0 : TANGENT0;
				float4 NORMAL0 : NORMAL0;
				float4 TEXCOORD0 : TEXCOORD0;
				float4 TEXCOORD1 : TEXCOORD1;
				float4 TEXCOORD2 : TEXCOORD2;
				float4 TEXCOORD3 : TEXCOORD3;
				float4 COLOR0 : COLOR0;
			};
			struct v2f
			{
				float4 SV_POSITION : SV_POSITION;
				float3 TEXCOORD0 : TEXCOORD0;
				float3 TEXCOORD1 : TEXCOORD1;
				float4 TEXCOORD4 : TEXCOORD4;
				float4 TEXCOORD5 : TEXCOORD5;
			};
			v2f vert(appdata i)
			{
					float4 v0 = i.POSITION0;
					float4 v1 = i.TANGENT0;
					float4 v2 = i.NORMAL0;
					float4 v3 = i.TEXCOORD0;
					float4 v4 = i.TEXCOORD1;
					float4 v5 = i.TEXCOORD2;
					float4 v6 = i.TEXCOORD3;
					float4 v7 = i.COLOR0;
					float4 o0 = 0;
					float4 o1 = 0;
					float4 o2 = 0;
					float4 o3 = 0;
					float4 o4 = 0;
					float4 r0 = 0, r1 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r1.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					o2.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xyzw = r1.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[0].xyzw * r1.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[2].xyzw * r1.zzzz + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[3].xyzw * r1.wwww + r0.xyzw;
					o0.xyzw = r0.xyzw;
					r1.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r1.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r1.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r1.w = dot(r1.xyz, r1.xyz);
					r1.w = rsqrt(r1.w);
					o1.xyz = r1.www * r1.xyz;
					r0.y = r0.y * _ProjectionParams.x;
					r1.xzw = r0.xwy * (float3)0.5;
					o3.zw = r0.zw;
					o3.xy = r1.zz + r1.xw;
					o4.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyz;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD4 = o3.xyzw;
					o.TEXCOORD5 = o4.xyzw;
					return o;
			}
			#elif defined(DIRECTIONAL) && defined(FOG_EXP2)
			struct appdata
			{
				float4 POSITION0 : POSITION0;
				float4 TANGENT0 : TANGENT0;
				float4 NORMAL0 : NORMAL0;
				float4 TEXCOORD0 : TEXCOORD0;
				float4 TEXCOORD1 : TEXCOORD1;
				float4 TEXCOORD2 : TEXCOORD2;
				float4 TEXCOORD3 : TEXCOORD3;
				float4 COLOR0 : COLOR0;
			};
			struct v2f
			{
				float4 SV_POSITION : SV_POSITION;
				float3 TEXCOORD0 : TEXCOORD0;
				float TEXCOORD3 : TEXCOORD3;
				float3 TEXCOORD1 : TEXCOORD1;
				float4 TEXCOORD4 : TEXCOORD4;
			};
			v2f vert(appdata i)
			{
					float4 v0 = i.POSITION0;
					float4 v1 = i.TANGENT0;
					float4 v2 = i.NORMAL0;
					float4 v3 = i.TEXCOORD0;
					float4 v4 = i.TEXCOORD1;
					float4 v5 = i.TEXCOORD2;
					float4 v6 = i.TEXCOORD3;
					float4 v7 = i.COLOR0;
					float4 o0 = 0;
					float4 o1 = 0;
					float4 o2 = 0;
					float4 o3 = 0;
					float4 r0 = 0, r1 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r1.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					o2.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xyzw = r1.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[0].xyzw * r1.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[2].xyzw * r1.zzzz + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[3].xyzw * r1.wwww + r0.xyzw;
					o0.xyzw = r0.xyzw;
					r0.x = r0.z / _ProjectionParams.y;
					r0.x = -r0.x + 1.0;
					r0.x = r0.x * _ProjectionParams.z;
					r0.x = max(r0.x, 0);
					r0.x = r0.x * unity_FogParams.x;
					r0.x = r0.x * -r0.x;
					o1.w = exp2(r0.x);
					r0.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r0.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r0.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					o1.xyz = r0.www * r0.xyz;
					o3.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyz;
					o.TEXCOORD3 = o1.w;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD4 = o3.xyzw;
					return o;
			}
			#elif defined(DIRECTIONAL) && defined(LIGHTPROBE_SH)
			struct appdata
			{
				float4 POSITION0 : POSITION0;
				float4 TANGENT0 : TANGENT0;
				float4 NORMAL0 : NORMAL0;
				float4 TEXCOORD0 : TEXCOORD0;
				float4 TEXCOORD1 : TEXCOORD1;
				float4 TEXCOORD2 : TEXCOORD2;
				float4 TEXCOORD3 : TEXCOORD3;
				float4 COLOR0 : COLOR0;
			};
			struct v2f
			{
				float4 SV_POSITION : SV_POSITION;
				float3 TEXCOORD0 : TEXCOORD0;
				float3 TEXCOORD1 : TEXCOORD1;
				float3 TEXCOORD2 : TEXCOORD2;
				float4 TEXCOORD4 : TEXCOORD4;
			};
			v2f vert(appdata i)
			{
					float4 v0 = i.POSITION0;
					float4 v1 = i.TANGENT0;
					float4 v2 = i.NORMAL0;
					float4 v3 = i.TEXCOORD0;
					float4 v4 = i.TEXCOORD1;
					float4 v5 = i.TEXCOORD2;
					float4 v6 = i.TEXCOORD3;
					float4 v7 = i.COLOR0;
					float4 o0 = 0;
					float4 o1 = 0;
					float4 o2 = 0;
					float4 o3 = 0;
					float4 o4 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r1.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					o2.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xyzw = r1.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[0].xyzw * r1.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[2].xyzw * r1.zzzz + r0.xyzw;
					o0.xyzw = transpose(unity_MatrixVP)[3].xyzw * r1.wwww + r0.xyzw;
					r0.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r0.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r0.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					o1.xyz = r0.xyz;
					r1.x = r0.y * r0.y;
					r1.x = r0.x * r0.x + -r1.x;
					r2.xyzw = r0.yzzx * r0.xyzz;
					r3.x = dot(unity_SHBr.xyzw, r2.xyzw);
					r3.y = dot(unity_SHBg.xyzw, r2.xyzw);
					r3.z = dot(unity_SHBb.xyzw, r2.xyzw);
					r1.xyz = unity_SHC.xyz * r1.xxx + r3.xyz;
					r0.w = 1.0;
					r2.x = dot(unity_SHAr.xyzw, r0.xyzw);
					r2.y = dot(unity_SHAg.xyzw, r0.xyzw);
					r2.z = dot(unity_SHAb.xyzw, r0.xyzw);
					r0.xyz = r1.xyz + r2.xyz;
					o3.xyz = max(r0.xyz, (float3)0);
					o4.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyz;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD2 = o3.xyz;
					o.TEXCOORD4 = o4.xyzw;
					return o;
			}
			#elif defined(DIRECTIONAL) && defined(SHADOWS_SCREEN)
			struct appdata
			{
				float4 POSITION0 : POSITION0;
				float4 TANGENT0 : TANGENT0;
				float4 NORMAL0 : NORMAL0;
				float4 TEXCOORD0 : TEXCOORD0;
				float4 TEXCOORD1 : TEXCOORD1;
				float4 TEXCOORD2 : TEXCOORD2;
				float4 TEXCOORD3 : TEXCOORD3;
				float4 COLOR0 : COLOR0;
			};
			struct v2f
			{
				float4 SV_POSITION : SV_POSITION;
				float3 TEXCOORD0 : TEXCOORD0;
				float3 TEXCOORD1 : TEXCOORD1;
				float4 TEXCOORD4 : TEXCOORD4;
				float4 TEXCOORD5 : TEXCOORD5;
			};
			v2f vert(appdata i)
			{
					float4 v0 = i.POSITION0;
					float4 v1 = i.TANGENT0;
					float4 v2 = i.NORMAL0;
					float4 v3 = i.TEXCOORD0;
					float4 v4 = i.TEXCOORD1;
					float4 v5 = i.TEXCOORD2;
					float4 v6 = i.TEXCOORD3;
					float4 v7 = i.COLOR0;
					float4 o0 = 0;
					float4 o1 = 0;
					float4 o2 = 0;
					float4 o3 = 0;
					float4 o4 = 0;
					float4 r0 = 0, r1 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r1.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					o2.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xyzw = r1.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[0].xyzw * r1.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[2].xyzw * r1.zzzz + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[3].xyzw * r1.wwww + r0.xyzw;
					o0.xyzw = r0.xyzw;
					r1.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r1.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r1.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r1.w = dot(r1.xyz, r1.xyz);
					r1.w = rsqrt(r1.w);
					o1.xyz = r1.www * r1.xyz;
					r0.y = r0.y * _ProjectionParams.x;
					r1.xzw = r0.xwy * (float3)0.5;
					o3.zw = r0.zw;
					o3.xy = r1.zz + r1.xw;
					o4.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyz;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD4 = o3.xyzw;
					o.TEXCOORD5 = o4.xyzw;
					return o;
			}
			#elif defined(DIRECTIONAL) && defined(VERTEXLIGHT_ON)
			struct appdata
			{
				float4 POSITION0 : POSITION0;
				float4 TANGENT0 : TANGENT0;
				float4 NORMAL0 : NORMAL0;
				float4 TEXCOORD0 : TEXCOORD0;
				float4 TEXCOORD1 : TEXCOORD1;
				float4 TEXCOORD2 : TEXCOORD2;
				float4 TEXCOORD3 : TEXCOORD3;
				float4 COLOR0 : COLOR0;
			};
			struct v2f
			{
				float4 SV_POSITION : SV_POSITION;
				float3 TEXCOORD0 : TEXCOORD0;
				float3 TEXCOORD1 : TEXCOORD1;
				float4 TEXCOORD4 : TEXCOORD4;
			};
			v2f vert(appdata i)
			{
					float4 v0 = i.POSITION0;
					float4 v1 = i.TANGENT0;
					float4 v2 = i.NORMAL0;
					float4 v3 = i.TEXCOORD0;
					float4 v4 = i.TEXCOORD1;
					float4 v5 = i.TEXCOORD2;
					float4 v6 = i.TEXCOORD3;
					float4 v7 = i.COLOR0;
					float4 o0 = 0;
					float4 o1 = 0;
					float4 o2 = 0;
					float4 o3 = 0;
					float4 r0 = 0, r1 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r1.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					o2.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xyzw = r1.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[0].xyzw * r1.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[2].xyzw * r1.zzzz + r0.xyzw;
					o0.xyzw = transpose(unity_MatrixVP)[3].xyzw * r1.wwww + r0.xyzw;
					r0.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r0.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r0.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					o1.xyz = r0.www * r0.xyz;
					o3.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyz;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD4 = o3.xyzw;
					return o;
			}
			#else // DIRECTIONAL
			struct appdata
			{
				float4 POSITION0 : POSITION0;
				float4 TANGENT0 : TANGENT0;
				float4 NORMAL0 : NORMAL0;
				float4 TEXCOORD0 : TEXCOORD0;
				float4 TEXCOORD1 : TEXCOORD1;
				float4 TEXCOORD2 : TEXCOORD2;
				float4 TEXCOORD3 : TEXCOORD3;
				float4 COLOR0 : COLOR0;
			};
			struct v2f
			{
				float4 SV_POSITION : SV_POSITION;
				float3 TEXCOORD0 : TEXCOORD0;
				float3 TEXCOORD1 : TEXCOORD1;
				float4 TEXCOORD4 : TEXCOORD4;
			};
			v2f vert(appdata i)
			{
					float4 v0 = i.POSITION0;
					float4 v1 = i.TANGENT0;
					float4 v2 = i.NORMAL0;
					float4 v3 = i.TEXCOORD0;
					float4 v4 = i.TEXCOORD1;
					float4 v5 = i.TEXCOORD2;
					float4 v6 = i.TEXCOORD3;
					float4 v7 = i.COLOR0;
					float4 o0 = 0;
					float4 o1 = 0;
					float4 o2 = 0;
					float4 o3 = 0;
					float4 r0 = 0, r1 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r1.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					o2.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xyzw = r1.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[0].xyzw * r1.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[2].xyzw * r1.zzzz + r0.xyzw;
					o0.xyzw = transpose(unity_MatrixVP)[3].xyzw * r1.wwww + r0.xyzw;
					r0.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r0.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r0.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					o1.xyz = r0.www * r0.xyz;
					o3.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyz;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD4 = o3.xyzw;
					return o;
			}
			#endif

			#if defined(DIRECTIONAL) && defined(FOG_EXP2) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN)
			void frag(v2f i, out float4 o0 : SV_Target0)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					float4 v2 = 0;
					float4 v3 = 0;
					float4 v4 = 0;
					float4 v5 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xyz = i.TEXCOORD0;
					v1.w = i.TEXCOORD3;
					v2.xyz = i.TEXCOORD1;
					v3.xyz = i.TEXCOORD2;
					v4.xyzw = i.TEXCOORD4;
					v5.xyzw = i.TEXCOORD5;
					o0 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0;
					r0.xyz = -v2.xyz + _WorldSpaceCameraPos.xyz;
					r1.x = transpose(unity_MatrixV)[0].z;
					r1.y = transpose(unity_MatrixV)[1].z;
					r1.z = transpose(unity_MatrixV)[2].z;
					r0.x = dot(r0.xyz, r1.xyz);
					r0.yzw = v2.xyz + -unity_ShadowFadeCenterAndType.xyz;
					r0.y = dot(r0.yzw, r0.yzw);
					r0.y = sqrt(r0.y);
					r0.y = -r0.x + r0.y;
					r0.x = unity_ShadowFadeCenterAndType.w * r0.y + r0.x;
					r0.x = saturate(r0.x * _LightShadowData.z + _LightShadowData.w);
					r0.y = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r0.y) != 0u)
					{
						r0.z = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r1.xyz = v2.yyy * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r1.xyz = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v2.xxx + r1.xyz;
						r1.xyz = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v2.zzz + r1.xyz;
						r1.xyz = r1.xyz + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r1.xyz = (asuint(r0.zzz) != 0u) ? r1.xyz : v2.xyz;
						r1.xyz = r1.xyz + -unity_ProbeVolumeMin.xyz;
						r1.yzw = r1.xyz * unity_ProbeVolumeSizeInv.xyz;
						r0.z = r1.y * 0.25 + 0.75;
						r0.w = unity_ProbeVolumeParams.z * 0.5 + 0.75;
						r1.x = max(r0.w, r0.z);
						r1.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r1.xzw).xyzw;
					}
					else
					{
						r1.xyzw = (float4)1.0;
					}
					r0.z = saturate(dot(r1.xyzw, unity_OcclusionMaskSelector.xyzw));
					r1.xy = v4.xy / v4.ww;
					r1.xyzw = _ShadowMapTexture.Sample(sampler_ShadowMapTexture, r1.xy).xyzw;
					r0.z = r0.z + -r1.x;
					r0.x = r0.x * r0.z + r1.x;
					r0.xzw = r0.xxx * _LightColor0.xyz;
					if (asuint(r0.y) != 0u)
					{
						r0.y = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r1.xyz = v2.yyy * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r1.xyz = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v2.xxx + r1.xyz;
						r1.xyz = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v2.zzz + r1.xyz;
						r1.xyz = r1.xyz + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r1.xyz = (asuint(r0.yyy) != 0u) ? r1.xyz : v2.xyz;
						r1.xyz = r1.xyz + -unity_ProbeVolumeMin.xyz;
						r1.yzw = r1.xyz * unity_ProbeVolumeSizeInv.xyz;
						r0.y = r1.y * 0.25;
						r1.y = unity_ProbeVolumeParams.z * 0.5;
						r2.x = -unity_ProbeVolumeParams.z * 0.5 + 0.25;
						r0.y = max(r0.y, r1.y);
						r1.x = min(r2.x, r0.y);
						r2.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r1.xzw).xyzw;
						r3.xyz = r1.xzw + float3(0.25, 0, 0);
						r3.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r3.xyz).xyzw;
						r1.xyz = r1.xzw + float3(0.5, 0, 0);
						r1.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r1.xyz).xyzw;
						r4.xyz = v1.xyz;
						r4.w = 1.0;
						r2.x = dot(r2.xyzw, r4.xyzw);
						r2.y = dot(r3.xyzw, r4.xyzw);
						r2.z = dot(r1.xyzw, r4.xyzw);
					}
					else
					{
						r1.xyz = v1.xyz;
						r1.w = 1.0;
						r2.x = dot(unity_SHAr.xyzw, r1.xyzw);
						r2.y = dot(unity_SHAg.xyzw, r1.xyzw);
						r2.z = dot(unity_SHAb.xyzw, r1.xyzw);
					}
					r1.xyz = r2.xyz + v3.xyz;
					r1.xyz = max(r1.xyz, (float3)0);
					r0.y = dot(v1.xyz, _WorldSpaceLightPos0.xyz);
					r0.y = max(r0.y, 0);
					r0.xzw = r0.xzw * _Color.xyz;
					r1.xyz = r1.xyz * _Color.xyz;
					r0.xyz = r0.xzw * r0.yyy + r1.xyz;
					r0.w = v1.w / _ProjectionParams.y;
					r0.w = -r0.w + 1.0;
					r0.w = r0.w * _ProjectionParams.z;
					r0.w = max(r0.w, 0);
					r0.w = r0.w * unity_FogParams.x;
					r0.w = r0.w * -r0.w;
					r0.w = exp2(r0.w);
					r0.xyz = r0.xyz + -unity_FogColor.xyz;
					o0.xyz = r0.www * r0.xyz + unity_FogColor.xyz;
					o0.w = _Color.w;
			}
			#elif defined(DIRECTIONAL) && defined(FOG_EXP2) && defined(LIGHTPROBE_SH)
			void frag(v2f i, out float4 o0 : SV_Target0)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					float4 v2 = 0;
					float4 v3 = 0;
					float4 v4 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xyz = i.TEXCOORD0;
					v1.w = i.TEXCOORD3;
					v2.xyz = i.TEXCOORD1;
					v3.xyz = i.TEXCOORD2;
					v4.xyzw = i.TEXCOORD4;
					o0 = 0;
					float4 r0 = 0, r1 = 0;
					r0.x = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r0.x) != 0u)
					{
						r0.x = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r0.yzw = v2.yyy * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r0.yzw = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v2.xxx + r0.yzw;
						r0.yzw = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v2.zzz + r0.yzw;
						r0.yzw = r0.yzw + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r0.xyz = (asuint(r0.xxx) != 0u) ? r0.yzw : v2.xyz;
						r0.xyz = r0.xyz + -unity_ProbeVolumeMin.xyz;
						r0.yzw = r0.xyz * unity_ProbeVolumeSizeInv.xyz;
						r0.y = r0.y * 0.25 + 0.75;
						r1.x = unity_ProbeVolumeParams.z * 0.5 + 0.75;
						r0.x = max(r0.y, r1.x);
						r0.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r0.xzw).xyzw;
					}
					else
					{
						r0.xyzw = (float4)1.0;
					}
					r0.x = saturate(dot(r0.xyzw, unity_OcclusionMaskSelector.xyzw));
					r0.xyz = r0.xxx * _LightColor0.xyz;
					r0.w = dot(v1.xyz, _WorldSpaceLightPos0.xyz);
					r0.w = max(r0.w, 0);
					r0.xyz = r0.xyz * _Color.xyz;
					r1.xyz = v3.xyz * _Color.xyz;
					r0.xyz = r0.xyz * r0.www + r1.xyz;
					r0.w = saturate(v1.w);
					r0.xyz = r0.xyz + -unity_FogColor.xyz;
					o0.xyz = r0.www * r0.xyz + unity_FogColor.xyz;
					o0.w = _Color.w;
			}
			#elif defined(DIRECTIONAL) && defined(FOG_EXP2) && defined(SHADOWS_SCREEN)
			void frag(v2f i, out float4 o0 : SV_Target0)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					float4 v2 = 0;
					float4 v3 = 0;
					float4 v4 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xyz = i.TEXCOORD0;
					v1.w = i.TEXCOORD3;
					v2.xyz = i.TEXCOORD1;
					v3.xyzw = i.TEXCOORD4;
					v4.xyzw = i.TEXCOORD5;
					o0 = 0;
					float4 r0 = 0, r1 = 0;
					r0.xyz = -v2.xyz + _WorldSpaceCameraPos.xyz;
					r1.x = transpose(unity_MatrixV)[0].z;
					r1.y = transpose(unity_MatrixV)[1].z;
					r1.z = transpose(unity_MatrixV)[2].z;
					r0.x = dot(r0.xyz, r1.xyz);
					r0.yzw = v2.xyz + -unity_ShadowFadeCenterAndType.xyz;
					r0.y = dot(r0.yzw, r0.yzw);
					r0.y = sqrt(r0.y);
					r0.y = -r0.x + r0.y;
					r0.x = unity_ShadowFadeCenterAndType.w * r0.y + r0.x;
					r0.x = saturate(r0.x * _LightShadowData.z + _LightShadowData.w);
					r0.y = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r0.y) != 0u)
					{
						r0.y = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r1.xyz = v2.yyy * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r1.xyz = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v2.xxx + r1.xyz;
						r1.xyz = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v2.zzz + r1.xyz;
						r1.xyz = r1.xyz + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r0.yzw = (asuint(r0.yyy) != 0u) ? r1.xyz : v2.xyz;
						r0.yzw = r0.yzw + -unity_ProbeVolumeMin.xyz;
						r1.yzw = r0.yzw * unity_ProbeVolumeSizeInv.xyz;
						r0.y = r1.y * 0.25 + 0.75;
						r0.z = unity_ProbeVolumeParams.z * 0.5 + 0.75;
						r1.x = max(r0.z, r0.y);
						r1.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r1.xzw).xyzw;
					}
					else
					{
						r1.xyzw = (float4)1.0;
					}
					r0.y = saturate(dot(r1.xyzw, unity_OcclusionMaskSelector.xyzw));
					r0.zw = v3.xy / v3.ww;
					r1.xyzw = _ShadowMapTexture.Sample(sampler_ShadowMapTexture, r0.zw).xyzw;
					r0.y = r0.y + -r1.x;
					r0.x = r0.x * r0.y + r1.x;
					r0.xyz = r0.xxx * _LightColor0.xyz;
					r0.w = dot(v1.xyz, _WorldSpaceLightPos0.xyz);
					r0.w = max(r0.w, 0);
					r0.xyz = r0.xyz * _Color.xyz;
					r1.x = v1.w / _ProjectionParams.y;
					r1.x = -r1.x + 1.0;
					r1.x = r1.x * _ProjectionParams.z;
					r1.x = max(r1.x, 0);
					r1.x = r1.x * unity_FogParams.x;
					r1.x = r1.x * -r1.x;
					r1.x = exp2(r1.x);
					r0.xyz = r0.xyz * r0.www + -unity_FogColor.xyz;
					o0.xyz = r1.xxx * r0.xyz + unity_FogColor.xyz;
					o0.w = _Color.w;
			}
			#elif defined(DIRECTIONAL) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN)
			void frag(v2f i, out float4 o0 : SV_Target0)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					float4 v2 = 0;
					float4 v3 = 0;
					float4 v4 = 0;
					float4 v5 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xyz = i.TEXCOORD0;
					v2.xyz = i.TEXCOORD1;
					v3.xyz = i.TEXCOORD2;
					v4.xyzw = i.TEXCOORD4;
					v5.xyzw = i.TEXCOORD5;
					o0 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0;
					r0.xyz = -v2.xyz + _WorldSpaceCameraPos.xyz;
					r1.x = transpose(unity_MatrixV)[0].z;
					r1.y = transpose(unity_MatrixV)[1].z;
					r1.z = transpose(unity_MatrixV)[2].z;
					r0.x = dot(r0.xyz, r1.xyz);
					r0.yzw = v2.xyz + -unity_ShadowFadeCenterAndType.xyz;
					r0.y = dot(r0.yzw, r0.yzw);
					r0.y = sqrt(r0.y);
					r0.y = -r0.x + r0.y;
					r0.x = unity_ShadowFadeCenterAndType.w * r0.y + r0.x;
					r0.x = saturate(r0.x * _LightShadowData.z + _LightShadowData.w);
					r0.y = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r0.y) != 0u)
					{
						r0.z = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r1.xyz = v2.yyy * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r1.xyz = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v2.xxx + r1.xyz;
						r1.xyz = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v2.zzz + r1.xyz;
						r1.xyz = r1.xyz + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r1.xyz = (asuint(r0.zzz) != 0u) ? r1.xyz : v2.xyz;
						r1.xyz = r1.xyz + -unity_ProbeVolumeMin.xyz;
						r1.yzw = r1.xyz * unity_ProbeVolumeSizeInv.xyz;
						r0.z = r1.y * 0.25 + 0.75;
						r0.w = unity_ProbeVolumeParams.z * 0.5 + 0.75;
						r1.x = max(r0.w, r0.z);
						r1.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r1.xzw).xyzw;
					}
					else
					{
						r1.xyzw = (float4)1.0;
					}
					r0.z = saturate(dot(r1.xyzw, unity_OcclusionMaskSelector.xyzw));
					r1.xy = v4.xy / v4.ww;
					r1.xyzw = _ShadowMapTexture.Sample(sampler_ShadowMapTexture, r1.xy).xyzw;
					r0.z = r0.z + -r1.x;
					r0.x = r0.x * r0.z + r1.x;
					r0.xzw = r0.xxx * _LightColor0.xyz;
					if (asuint(r0.y) != 0u)
					{
						r0.y = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r1.xyz = v2.yyy * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r1.xyz = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v2.xxx + r1.xyz;
						r1.xyz = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v2.zzz + r1.xyz;
						r1.xyz = r1.xyz + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r1.xyz = (asuint(r0.yyy) != 0u) ? r1.xyz : v2.xyz;
						r1.xyz = r1.xyz + -unity_ProbeVolumeMin.xyz;
						r1.yzw = r1.xyz * unity_ProbeVolumeSizeInv.xyz;
						r0.y = r1.y * 0.25;
						r1.y = unity_ProbeVolumeParams.z * 0.5;
						r2.x = -unity_ProbeVolumeParams.z * 0.5 + 0.25;
						r0.y = max(r0.y, r1.y);
						r1.x = min(r2.x, r0.y);
						r2.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r1.xzw).xyzw;
						r3.xyz = r1.xzw + float3(0.25, 0, 0);
						r3.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r3.xyz).xyzw;
						r1.xyz = r1.xzw + float3(0.5, 0, 0);
						r1.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r1.xyz).xyzw;
						r4.xyz = v1.xyz;
						r4.w = 1.0;
						r2.x = dot(r2.xyzw, r4.xyzw);
						r2.y = dot(r3.xyzw, r4.xyzw);
						r2.z = dot(r1.xyzw, r4.xyzw);
					}
					else
					{
						r1.xyz = v1.xyz;
						r1.w = 1.0;
						r2.x = dot(unity_SHAr.xyzw, r1.xyzw);
						r2.y = dot(unity_SHAg.xyzw, r1.xyzw);
						r2.z = dot(unity_SHAb.xyzw, r1.xyzw);
					}
					r1.xyz = r2.xyz + v3.xyz;
					r1.xyz = max(r1.xyz, (float3)0);
					r0.y = dot(v1.xyz, _WorldSpaceLightPos0.xyz);
					r0.y = max(r0.y, 0);
					r0.xzw = r0.xzw * _Color.xyz;
					r1.xyz = r1.xyz * _Color.xyz;
					o0.xyz = r0.xzw * r0.yyy + r1.xyz;
					o0.w = _Color.w;
			}
			#elif defined(DIRECTIONAL) && defined(FOG_EXP2)
			void frag(v2f i, out float4 o0 : SV_Target0)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					float4 v2 = 0;
					float4 v3 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xyz = i.TEXCOORD0;
					v1.w = i.TEXCOORD3;
					v2.xyz = i.TEXCOORD1;
					v3.xyzw = i.TEXCOORD4;
					o0 = 0;
					float4 r0 = 0, r1 = 0;
					r0.x = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r0.x) != 0u)
					{
						r0.x = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r0.yzw = v2.yyy * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r0.yzw = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v2.xxx + r0.yzw;
						r0.yzw = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v2.zzz + r0.yzw;
						r0.yzw = r0.yzw + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r0.xyz = (asuint(r0.xxx) != 0u) ? r0.yzw : v2.xyz;
						r0.xyz = r0.xyz + -unity_ProbeVolumeMin.xyz;
						r0.yzw = r0.xyz * unity_ProbeVolumeSizeInv.xyz;
						r0.y = r0.y * 0.25 + 0.75;
						r1.x = unity_ProbeVolumeParams.z * 0.5 + 0.75;
						r0.x = max(r0.y, r1.x);
						r0.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r0.xzw).xyzw;
					}
					else
					{
						r0.xyzw = (float4)1.0;
					}
					r0.x = saturate(dot(r0.xyzw, unity_OcclusionMaskSelector.xyzw));
					r0.xyz = r0.xxx * _LightColor0.xyz;
					r0.w = dot(v1.xyz, _WorldSpaceLightPos0.xyz);
					r0.w = max(r0.w, 0);
					r0.xyz = r0.xyz * _Color.xyz;
					r1.x = saturate(v1.w);
					r0.xyz = r0.xyz * r0.www + -unity_FogColor.xyz;
					o0.xyz = r1.xxx * r0.xyz + unity_FogColor.xyz;
					o0.w = _Color.w;
			}
			#elif defined(DIRECTIONAL) && defined(LIGHTPROBE_SH)
			void frag(v2f i, out float4 o0 : SV_Target0)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					float4 v2 = 0;
					float4 v3 = 0;
					float4 v4 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xyz = i.TEXCOORD0;
					v2.xyz = i.TEXCOORD1;
					v3.xyz = i.TEXCOORD2;
					v4.xyzw = i.TEXCOORD4;
					o0 = 0;
					float4 r0 = 0, r1 = 0;
					r0.x = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r0.x) != 0u)
					{
						r0.x = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r0.yzw = v2.yyy * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r0.yzw = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v2.xxx + r0.yzw;
						r0.yzw = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v2.zzz + r0.yzw;
						r0.yzw = r0.yzw + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r0.xyz = (asuint(r0.xxx) != 0u) ? r0.yzw : v2.xyz;
						r0.xyz = r0.xyz + -unity_ProbeVolumeMin.xyz;
						r0.yzw = r0.xyz * unity_ProbeVolumeSizeInv.xyz;
						r0.y = r0.y * 0.25 + 0.75;
						r1.x = unity_ProbeVolumeParams.z * 0.5 + 0.75;
						r0.x = max(r0.y, r1.x);
						r0.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r0.xzw).xyzw;
					}
					else
					{
						r0.xyzw = (float4)1.0;
					}
					r0.x = saturate(dot(r0.xyzw, unity_OcclusionMaskSelector.xyzw));
					r0.xyz = r0.xxx * _LightColor0.xyz;
					r0.w = dot(v1.xyz, _WorldSpaceLightPos0.xyz);
					r0.w = max(r0.w, 0);
					r0.xyz = r0.xyz * _Color.xyz;
					r1.xyz = v3.xyz * _Color.xyz;
					o0.xyz = r0.xyz * r0.www + r1.xyz;
					o0.w = _Color.w;
			}
			#elif defined(DIRECTIONAL) && defined(SHADOWS_SCREEN)
			void frag(v2f i, out float4 o0 : SV_Target0)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					float4 v2 = 0;
					float4 v3 = 0;
					float4 v4 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xyz = i.TEXCOORD0;
					v2.xyz = i.TEXCOORD1;
					v3.xyzw = i.TEXCOORD4;
					v4.xyzw = i.TEXCOORD5;
					o0 = 0;
					float4 r0 = 0, r1 = 0;
					r0.xyz = -v2.xyz + _WorldSpaceCameraPos.xyz;
					r1.x = transpose(unity_MatrixV)[0].z;
					r1.y = transpose(unity_MatrixV)[1].z;
					r1.z = transpose(unity_MatrixV)[2].z;
					r0.x = dot(r0.xyz, r1.xyz);
					r0.yzw = v2.xyz + -unity_ShadowFadeCenterAndType.xyz;
					r0.y = dot(r0.yzw, r0.yzw);
					r0.y = sqrt(r0.y);
					r0.y = -r0.x + r0.y;
					r0.x = unity_ShadowFadeCenterAndType.w * r0.y + r0.x;
					r0.x = saturate(r0.x * _LightShadowData.z + _LightShadowData.w);
					r0.y = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r0.y) != 0u)
					{
						r0.y = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r1.xyz = v2.yyy * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r1.xyz = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v2.xxx + r1.xyz;
						r1.xyz = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v2.zzz + r1.xyz;
						r1.xyz = r1.xyz + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r0.yzw = (asuint(r0.yyy) != 0u) ? r1.xyz : v2.xyz;
						r0.yzw = r0.yzw + -unity_ProbeVolumeMin.xyz;
						r1.yzw = r0.yzw * unity_ProbeVolumeSizeInv.xyz;
						r0.y = r1.y * 0.25 + 0.75;
						r0.z = unity_ProbeVolumeParams.z * 0.5 + 0.75;
						r1.x = max(r0.z, r0.y);
						r1.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r1.xzw).xyzw;
					}
					else
					{
						r1.xyzw = (float4)1.0;
					}
					r0.y = saturate(dot(r1.xyzw, unity_OcclusionMaskSelector.xyzw));
					r0.zw = v3.xy / v3.ww;
					r1.xyzw = _ShadowMapTexture.Sample(sampler_ShadowMapTexture, r0.zw).xyzw;
					r0.y = r0.y + -r1.x;
					r0.x = r0.x * r0.y + r1.x;
					r0.xyz = r0.xxx * _LightColor0.xyz;
					r0.w = dot(v1.xyz, _WorldSpaceLightPos0.xyz);
					r0.w = max(r0.w, 0);
					r0.xyz = r0.xyz * _Color.xyz;
					o0.xyz = r0.www * r0.xyz;
					o0.w = _Color.w;
			}
			#else // DIRECTIONAL
			void frag(v2f i, out float4 o0 : SV_Target0)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					float4 v2 = 0;
					float4 v3 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xyz = i.TEXCOORD0;
					v2.xyz = i.TEXCOORD1;
					v3.xyzw = i.TEXCOORD4;
					o0 = 0;
					float4 r0 = 0, r1 = 0;
					r0.x = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r0.x) != 0u)
					{
						r0.x = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r0.yzw = v2.yyy * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r0.yzw = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v2.xxx + r0.yzw;
						r0.yzw = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v2.zzz + r0.yzw;
						r0.yzw = r0.yzw + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r0.xyz = (asuint(r0.xxx) != 0u) ? r0.yzw : v2.xyz;
						r0.xyz = r0.xyz + -unity_ProbeVolumeMin.xyz;
						r0.yzw = r0.xyz * unity_ProbeVolumeSizeInv.xyz;
						r0.y = r0.y * 0.25 + 0.75;
						r1.x = unity_ProbeVolumeParams.z * 0.5 + 0.75;
						r0.x = max(r0.y, r1.x);
						r0.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r0.xzw).xyzw;
					}
					else
					{
						r0.xyzw = (float4)1.0;
					}
					r0.x = saturate(dot(r0.xyzw, unity_OcclusionMaskSelector.xyzw));
					r0.xyz = r0.xxx * _LightColor0.xyz;
					r0.w = dot(v1.xyz, _WorldSpaceLightPos0.xyz);
					r0.w = max(r0.w, 0);
					r0.xyz = r0.xyz * _Color.xyz;
					o0.xyz = r0.www * r0.xyz;
					o0.w = _Color.w;
			}
			#endif
			ENDCG
		}
		Pass
		{
			Name "FORWARD"
			Tags { "LightMode"="ForwardAdd" }
			Blend One One
			ZTest LEqual
			ZWrite Off
			Cull Back
			CGPROGRAM
			#pragma vertex vert
			#pragma fragment frag
			#pragma target 4.0
			#pragma only_renderers d3d11
			#pragma multi_compile DIRECTIONAL DIRECTIONAL_COOKIE POINT POINT_COOKIE SPOT
			#pragma multi_compile _ FOG_EXP2

			float4x4 unity_WorldToLight;
			float4 _LightColor0;
			float4 _Color;
			Texture2D _LightTextureB0; SamplerState sampler_LightTextureB0;

			#if defined(DIRECTIONAL) && defined(FOG_EXP2)
			struct appdata
			{
				float4 POSITION0 : POSITION0;
				float4 TANGENT0 : TANGENT0;
				float4 NORMAL0 : NORMAL0;
				float4 TEXCOORD0 : TEXCOORD0;
				float4 TEXCOORD1 : TEXCOORD1;
				float4 TEXCOORD2 : TEXCOORD2;
				float4 TEXCOORD3 : TEXCOORD3;
				float4 COLOR0 : COLOR0;
			};
			struct v2f
			{
				float4 SV_POSITION : SV_POSITION;
				float3 TEXCOORD0 : TEXCOORD0;
				float TEXCOORD4 : TEXCOORD4;
				float3 TEXCOORD1 : TEXCOORD1;
				float4 TEXCOORD3 : TEXCOORD3;
			};
			v2f vert(appdata i)
			{
					float4 v0 = i.POSITION0;
					float4 v1 = i.TANGENT0;
					float4 v2 = i.NORMAL0;
					float4 v3 = i.TEXCOORD0;
					float4 v4 = i.TEXCOORD1;
					float4 v5 = i.TEXCOORD2;
					float4 v6 = i.TEXCOORD3;
					float4 v7 = i.COLOR0;
					float4 o0 = 0;
					float4 o1 = 0;
					float4 o2 = 0;
					float4 o3 = 0;
					float4 r0 = 0, r1 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r1.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					o2.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xyzw = r1.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[0].xyzw * r1.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[2].xyzw * r1.zzzz + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[3].xyzw * r1.wwww + r0.xyzw;
					o0.xyzw = r0.xyzw;
					r0.x = r0.z / _ProjectionParams.y;
					r0.x = -r0.x + 1.0;
					r0.x = r0.x * _ProjectionParams.z;
					r0.x = max(r0.x, 0);
					r0.x = r0.x * unity_FogParams.x;
					r0.x = r0.x * -r0.x;
					o1.w = exp2(r0.x);
					r0.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r0.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r0.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					o1.xyz = r0.www * r0.xyz;
					o3.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyz;
					o.TEXCOORD4 = o1.w;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD3 = o3.xyzw;
					return o;
			}
			#elif defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP2)
			struct appdata
			{
				float4 POSITION0 : POSITION0;
				float4 TANGENT0 : TANGENT0;
				float4 NORMAL0 : NORMAL0;
				float4 TEXCOORD0 : TEXCOORD0;
				float4 TEXCOORD1 : TEXCOORD1;
				float4 TEXCOORD2 : TEXCOORD2;
				float4 TEXCOORD3 : TEXCOORD3;
				float4 COLOR0 : COLOR0;
			};
			struct v2f
			{
				float4 SV_POSITION : SV_POSITION;
				float3 TEXCOORD0 : TEXCOORD0;
				float3 TEXCOORD1 : TEXCOORD1;
				float2 TEXCOORD2 : TEXCOORD2;
				float TEXCOORD4 : TEXCOORD4;
				float4 TEXCOORD3 : TEXCOORD3;
			};
			v2f vert(appdata i)
			{
					float4 v0 = i.POSITION0;
					float4 v1 = i.TANGENT0;
					float4 v2 = i.NORMAL0;
					float4 v3 = i.TEXCOORD0;
					float4 v4 = i.TEXCOORD1;
					float4 v5 = i.TEXCOORD2;
					float4 v6 = i.TEXCOORD3;
					float4 v7 = i.COLOR0;
					float4 o0 = 0;
					float4 o1 = 0;
					float4 o2 = 0;
					float4 o3 = 0;
					float4 o4 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r1.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					r2.xyzw = r1.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r2.xyzw = transpose(unity_MatrixVP)[0].xyzw * r1.xxxx + r2.xyzw;
					r2.xyzw = transpose(unity_MatrixVP)[2].xyzw * r1.zzzz + r2.xyzw;
					r1.xyzw = transpose(unity_MatrixVP)[3].xyzw * r1.wwww + r2.xyzw;
					o0.xyzw = r1.xyzw;
					r1.x = r1.z / _ProjectionParams.y;
					r1.x = -r1.x + 1.0;
					r1.x = r1.x * _ProjectionParams.z;
					r1.x = max(r1.x, 0);
					r1.x = r1.x * unity_FogParams.x;
					r1.x = r1.x * -r1.x;
					o3.z = exp2(r1.x);
					r1.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r1.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r1.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r1.w = dot(r1.xyz, r1.xyz);
					r1.w = rsqrt(r1.w);
					o1.xyz = r1.www * r1.xyz;
					o2.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xyzw = transpose(unity_ObjectToWorld)[3].xyzw * v0.wwww + r0.xyzw;
					r1.xy = r0.yy * transpose(unity_WorldToLight)[1].xy;
					r0.xy = transpose(unity_WorldToLight)[0].xy * r0.xx + r1.xy;
					r0.xy = transpose(unity_WorldToLight)[2].xy * r0.zz + r0.xy;
					o3.xy = transpose(unity_WorldToLight)[3].xy * r0.ww + r0.xy;
					o4.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyz;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD2 = o3.xy;
					o.TEXCOORD4 = o3.z;
					o.TEXCOORD3 = o4.xyzw;
					return o;
			}
			#elif defined(FOG_EXP2) && defined(POINT)
			struct appdata
			{
				float4 POSITION0 : POSITION0;
				float4 TANGENT0 : TANGENT0;
				float4 NORMAL0 : NORMAL0;
				float4 TEXCOORD0 : TEXCOORD0;
				float4 TEXCOORD1 : TEXCOORD1;
				float4 TEXCOORD2 : TEXCOORD2;
				float4 TEXCOORD3 : TEXCOORD3;
				float4 COLOR0 : COLOR0;
			};
			struct v2f
			{
				float4 SV_POSITION : SV_POSITION;
				float3 TEXCOORD0 : TEXCOORD0;
				float TEXCOORD4 : TEXCOORD4;
				float3 TEXCOORD1 : TEXCOORD1;
				float3 TEXCOORD2 : TEXCOORD2;
				float4 TEXCOORD3 : TEXCOORD3;
			};
			v2f vert(appdata i)
			{
					float4 v0 = i.POSITION0;
					float4 v1 = i.TANGENT0;
					float4 v2 = i.NORMAL0;
					float4 v3 = i.TEXCOORD0;
					float4 v4 = i.TEXCOORD1;
					float4 v5 = i.TEXCOORD2;
					float4 v6 = i.TEXCOORD3;
					float4 v7 = i.COLOR0;
					float4 o0 = 0;
					float4 o1 = 0;
					float4 o2 = 0;
					float4 o3 = 0;
					float4 o4 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r1.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					r2.xyzw = r1.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r2.xyzw = transpose(unity_MatrixVP)[0].xyzw * r1.xxxx + r2.xyzw;
					r2.xyzw = transpose(unity_MatrixVP)[2].xyzw * r1.zzzz + r2.xyzw;
					r1.xyzw = transpose(unity_MatrixVP)[3].xyzw * r1.wwww + r2.xyzw;
					o0.xyzw = r1.xyzw;
					r1.x = r1.z / _ProjectionParams.y;
					r1.x = -r1.x + 1.0;
					r1.x = r1.x * _ProjectionParams.z;
					r1.x = max(r1.x, 0);
					r1.x = r1.x * unity_FogParams.x;
					r1.x = r1.x * -r1.x;
					o1.w = exp2(r1.x);
					r1.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r1.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r1.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r1.w = dot(r1.xyz, r1.xyz);
					r1.w = rsqrt(r1.w);
					o1.xyz = r1.www * r1.xyz;
					o2.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xyzw = transpose(unity_ObjectToWorld)[3].xyzw * v0.wwww + r0.xyzw;
					r1.xyz = r0.yyy * transpose(unity_WorldToLight)[1].xyz;
					r1.xyz = transpose(unity_WorldToLight)[0].xyz * r0.xxx + r1.xyz;
					r0.xyz = transpose(unity_WorldToLight)[2].xyz * r0.zzz + r1.xyz;
					o3.xyz = transpose(unity_WorldToLight)[3].xyz * r0.www + r0.xyz;
					o4.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyz;
					o.TEXCOORD4 = o1.w;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD2 = o3.xyz;
					o.TEXCOORD3 = o4.xyzw;
					return o;
			}
			#elif defined(FOG_EXP2) && defined(POINT_COOKIE)
			struct appdata
			{
				float4 POSITION0 : POSITION0;
				float4 TANGENT0 : TANGENT0;
				float4 NORMAL0 : NORMAL0;
				float4 TEXCOORD0 : TEXCOORD0;
				float4 TEXCOORD1 : TEXCOORD1;
				float4 TEXCOORD2 : TEXCOORD2;
				float4 TEXCOORD3 : TEXCOORD3;
				float4 COLOR0 : COLOR0;
			};
			struct v2f
			{
				float4 SV_POSITION : SV_POSITION;
				float3 TEXCOORD0 : TEXCOORD0;
				float TEXCOORD4 : TEXCOORD4;
				float3 TEXCOORD1 : TEXCOORD1;
				float3 TEXCOORD2 : TEXCOORD2;
				float4 TEXCOORD3 : TEXCOORD3;
			};
			v2f vert(appdata i)
			{
					float4 v0 = i.POSITION0;
					float4 v1 = i.TANGENT0;
					float4 v2 = i.NORMAL0;
					float4 v3 = i.TEXCOORD0;
					float4 v4 = i.TEXCOORD1;
					float4 v5 = i.TEXCOORD2;
					float4 v6 = i.TEXCOORD3;
					float4 v7 = i.COLOR0;
					float4 o0 = 0;
					float4 o1 = 0;
					float4 o2 = 0;
					float4 o3 = 0;
					float4 o4 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r1.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					r2.xyzw = r1.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r2.xyzw = transpose(unity_MatrixVP)[0].xyzw * r1.xxxx + r2.xyzw;
					r2.xyzw = transpose(unity_MatrixVP)[2].xyzw * r1.zzzz + r2.xyzw;
					r1.xyzw = transpose(unity_MatrixVP)[3].xyzw * r1.wwww + r2.xyzw;
					o0.xyzw = r1.xyzw;
					r1.x = r1.z / _ProjectionParams.y;
					r1.x = -r1.x + 1.0;
					r1.x = r1.x * _ProjectionParams.z;
					r1.x = max(r1.x, 0);
					r1.x = r1.x * unity_FogParams.x;
					r1.x = r1.x * -r1.x;
					o1.w = exp2(r1.x);
					r1.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r1.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r1.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r1.w = dot(r1.xyz, r1.xyz);
					r1.w = rsqrt(r1.w);
					o1.xyz = r1.www * r1.xyz;
					o2.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xyzw = transpose(unity_ObjectToWorld)[3].xyzw * v0.wwww + r0.xyzw;
					r1.xyz = r0.yyy * transpose(unity_WorldToLight)[1].xyz;
					r1.xyz = transpose(unity_WorldToLight)[0].xyz * r0.xxx + r1.xyz;
					r0.xyz = transpose(unity_WorldToLight)[2].xyz * r0.zzz + r1.xyz;
					o3.xyz = transpose(unity_WorldToLight)[3].xyz * r0.www + r0.xyz;
					o4.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyz;
					o.TEXCOORD4 = o1.w;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD2 = o3.xyz;
					o.TEXCOORD3 = o4.xyzw;
					return o;
			}
			#elif defined(FOG_EXP2) && defined(SPOT)
			struct appdata
			{
				float4 POSITION0 : POSITION0;
				float4 TANGENT0 : TANGENT0;
				float4 NORMAL0 : NORMAL0;
				float4 TEXCOORD0 : TEXCOORD0;
				float4 TEXCOORD1 : TEXCOORD1;
				float4 TEXCOORD2 : TEXCOORD2;
				float4 TEXCOORD3 : TEXCOORD3;
				float4 COLOR0 : COLOR0;
			};
			struct v2f
			{
				float4 SV_POSITION : SV_POSITION;
				float3 TEXCOORD0 : TEXCOORD0;
				float TEXCOORD4 : TEXCOORD4;
				float3 TEXCOORD1 : TEXCOORD1;
				float4 TEXCOORD2 : TEXCOORD2;
				float4 TEXCOORD3 : TEXCOORD3;
			};
			v2f vert(appdata i)
			{
					float4 v0 = i.POSITION0;
					float4 v1 = i.TANGENT0;
					float4 v2 = i.NORMAL0;
					float4 v3 = i.TEXCOORD0;
					float4 v4 = i.TEXCOORD1;
					float4 v5 = i.TEXCOORD2;
					float4 v6 = i.TEXCOORD3;
					float4 v7 = i.COLOR0;
					float4 o0 = 0;
					float4 o1 = 0;
					float4 o2 = 0;
					float4 o3 = 0;
					float4 o4 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r1.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					r2.xyzw = r1.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r2.xyzw = transpose(unity_MatrixVP)[0].xyzw * r1.xxxx + r2.xyzw;
					r2.xyzw = transpose(unity_MatrixVP)[2].xyzw * r1.zzzz + r2.xyzw;
					r1.xyzw = transpose(unity_MatrixVP)[3].xyzw * r1.wwww + r2.xyzw;
					o0.xyzw = r1.xyzw;
					r1.x = r1.z / _ProjectionParams.y;
					r1.x = -r1.x + 1.0;
					r1.x = r1.x * _ProjectionParams.z;
					r1.x = max(r1.x, 0);
					r1.x = r1.x * unity_FogParams.x;
					r1.x = r1.x * -r1.x;
					o1.w = exp2(r1.x);
					r1.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r1.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r1.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r1.w = dot(r1.xyz, r1.xyz);
					r1.w = rsqrt(r1.w);
					o1.xyz = r1.www * r1.xyz;
					o2.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xyzw = transpose(unity_ObjectToWorld)[3].xyzw * v0.wwww + r0.xyzw;
					r1.xyzw = r0.yyyy * transpose(unity_WorldToLight)[1].xyzw;
					r1.xyzw = transpose(unity_WorldToLight)[0].xyzw * r0.xxxx + r1.xyzw;
					r1.xyzw = transpose(unity_WorldToLight)[2].xyzw * r0.zzzz + r1.xyzw;
					o3.xyzw = transpose(unity_WorldToLight)[3].xyzw * r0.wwww + r1.xyzw;
					o4.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyz;
					o.TEXCOORD4 = o1.w;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD2 = o3.xyzw;
					o.TEXCOORD3 = o4.xyzw;
					return o;
			}
			#elif defined(DIRECTIONAL)
			struct appdata
			{
				float4 POSITION0 : POSITION0;
				float4 TANGENT0 : TANGENT0;
				float4 NORMAL0 : NORMAL0;
				float4 TEXCOORD0 : TEXCOORD0;
				float4 TEXCOORD1 : TEXCOORD1;
				float4 TEXCOORD2 : TEXCOORD2;
				float4 TEXCOORD3 : TEXCOORD3;
				float4 COLOR0 : COLOR0;
			};
			struct v2f
			{
				float4 SV_POSITION : SV_POSITION;
				float3 TEXCOORD0 : TEXCOORD0;
				float3 TEXCOORD1 : TEXCOORD1;
				float4 TEXCOORD3 : TEXCOORD3;
			};
			v2f vert(appdata i)
			{
					float4 v0 = i.POSITION0;
					float4 v1 = i.TANGENT0;
					float4 v2 = i.NORMAL0;
					float4 v3 = i.TEXCOORD0;
					float4 v4 = i.TEXCOORD1;
					float4 v5 = i.TEXCOORD2;
					float4 v6 = i.TEXCOORD3;
					float4 v7 = i.COLOR0;
					float4 o0 = 0;
					float4 o1 = 0;
					float4 o2 = 0;
					float4 o3 = 0;
					float4 r0 = 0, r1 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r1.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					o2.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xyzw = r1.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[0].xyzw * r1.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[2].xyzw * r1.zzzz + r0.xyzw;
					o0.xyzw = transpose(unity_MatrixVP)[3].xyzw * r1.wwww + r0.xyzw;
					r0.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r0.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r0.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					o1.xyz = r0.www * r0.xyz;
					o3.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyz;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD3 = o3.xyzw;
					return o;
			}
			#elif defined(DIRECTIONAL_COOKIE)
			struct appdata
			{
				float4 POSITION0 : POSITION0;
				float4 TANGENT0 : TANGENT0;
				float4 NORMAL0 : NORMAL0;
				float4 TEXCOORD0 : TEXCOORD0;
				float4 TEXCOORD1 : TEXCOORD1;
				float4 TEXCOORD2 : TEXCOORD2;
				float4 TEXCOORD3 : TEXCOORD3;
				float4 COLOR0 : COLOR0;
			};
			struct v2f
			{
				float4 SV_POSITION : SV_POSITION;
				float3 TEXCOORD0 : TEXCOORD0;
				float3 TEXCOORD1 : TEXCOORD1;
				float2 TEXCOORD2 : TEXCOORD2;
				float4 TEXCOORD3 : TEXCOORD3;
			};
			v2f vert(appdata i)
			{
					float4 v0 = i.POSITION0;
					float4 v1 = i.TANGENT0;
					float4 v2 = i.NORMAL0;
					float4 v3 = i.TEXCOORD0;
					float4 v4 = i.TEXCOORD1;
					float4 v5 = i.TEXCOORD2;
					float4 v6 = i.TEXCOORD3;
					float4 v7 = i.COLOR0;
					float4 o0 = 0;
					float4 o1 = 0;
					float4 o2 = 0;
					float4 o3 = 0;
					float4 o4 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r1.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					r2.xyzw = r1.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r2.xyzw = transpose(unity_MatrixVP)[0].xyzw * r1.xxxx + r2.xyzw;
					r2.xyzw = transpose(unity_MatrixVP)[2].xyzw * r1.zzzz + r2.xyzw;
					o0.xyzw = transpose(unity_MatrixVP)[3].xyzw * r1.wwww + r2.xyzw;
					r1.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r1.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r1.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r1.w = dot(r1.xyz, r1.xyz);
					r1.w = rsqrt(r1.w);
					o1.xyz = r1.www * r1.xyz;
					o2.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xyzw = transpose(unity_ObjectToWorld)[3].xyzw * v0.wwww + r0.xyzw;
					r1.xy = r0.yy * transpose(unity_WorldToLight)[1].xy;
					r0.xy = transpose(unity_WorldToLight)[0].xy * r0.xx + r1.xy;
					r0.xy = transpose(unity_WorldToLight)[2].xy * r0.zz + r0.xy;
					o3.xy = transpose(unity_WorldToLight)[3].xy * r0.ww + r0.xy;
					o4.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyz;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD2 = o3.xy;
					o.TEXCOORD3 = o4.xyzw;
					return o;
			}
			#elif defined(POINT)
			struct appdata
			{
				float4 POSITION0 : POSITION0;
				float4 TANGENT0 : TANGENT0;
				float4 NORMAL0 : NORMAL0;
				float4 TEXCOORD0 : TEXCOORD0;
				float4 TEXCOORD1 : TEXCOORD1;
				float4 TEXCOORD2 : TEXCOORD2;
				float4 TEXCOORD3 : TEXCOORD3;
				float4 COLOR0 : COLOR0;
			};
			struct v2f
			{
				float4 SV_POSITION : SV_POSITION;
				float3 TEXCOORD0 : TEXCOORD0;
				float3 TEXCOORD1 : TEXCOORD1;
				float3 TEXCOORD2 : TEXCOORD2;
				float4 TEXCOORD3 : TEXCOORD3;
			};
			v2f vert(appdata i)
			{
					float4 v0 = i.POSITION0;
					float4 v1 = i.TANGENT0;
					float4 v2 = i.NORMAL0;
					float4 v3 = i.TEXCOORD0;
					float4 v4 = i.TEXCOORD1;
					float4 v5 = i.TEXCOORD2;
					float4 v6 = i.TEXCOORD3;
					float4 v7 = i.COLOR0;
					float4 o0 = 0;
					float4 o1 = 0;
					float4 o2 = 0;
					float4 o3 = 0;
					float4 o4 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r1.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					r2.xyzw = r1.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r2.xyzw = transpose(unity_MatrixVP)[0].xyzw * r1.xxxx + r2.xyzw;
					r2.xyzw = transpose(unity_MatrixVP)[2].xyzw * r1.zzzz + r2.xyzw;
					o0.xyzw = transpose(unity_MatrixVP)[3].xyzw * r1.wwww + r2.xyzw;
					r1.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r1.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r1.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r1.w = dot(r1.xyz, r1.xyz);
					r1.w = rsqrt(r1.w);
					o1.xyz = r1.www * r1.xyz;
					o2.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xyzw = transpose(unity_ObjectToWorld)[3].xyzw * v0.wwww + r0.xyzw;
					r1.xyz = r0.yyy * transpose(unity_WorldToLight)[1].xyz;
					r1.xyz = transpose(unity_WorldToLight)[0].xyz * r0.xxx + r1.xyz;
					r0.xyz = transpose(unity_WorldToLight)[2].xyz * r0.zzz + r1.xyz;
					o3.xyz = transpose(unity_WorldToLight)[3].xyz * r0.www + r0.xyz;
					o4.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyz;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD2 = o3.xyz;
					o.TEXCOORD3 = o4.xyzw;
					return o;
			}
			#elif defined(POINT_COOKIE)
			struct appdata
			{
				float4 POSITION0 : POSITION0;
				float4 TANGENT0 : TANGENT0;
				float4 NORMAL0 : NORMAL0;
				float4 TEXCOORD0 : TEXCOORD0;
				float4 TEXCOORD1 : TEXCOORD1;
				float4 TEXCOORD2 : TEXCOORD2;
				float4 TEXCOORD3 : TEXCOORD3;
				float4 COLOR0 : COLOR0;
			};
			struct v2f
			{
				float4 SV_POSITION : SV_POSITION;
				float3 TEXCOORD0 : TEXCOORD0;
				float3 TEXCOORD1 : TEXCOORD1;
				float3 TEXCOORD2 : TEXCOORD2;
				float4 TEXCOORD3 : TEXCOORD3;
			};
			v2f vert(appdata i)
			{
					float4 v0 = i.POSITION0;
					float4 v1 = i.TANGENT0;
					float4 v2 = i.NORMAL0;
					float4 v3 = i.TEXCOORD0;
					float4 v4 = i.TEXCOORD1;
					float4 v5 = i.TEXCOORD2;
					float4 v6 = i.TEXCOORD3;
					float4 v7 = i.COLOR0;
					float4 o0 = 0;
					float4 o1 = 0;
					float4 o2 = 0;
					float4 o3 = 0;
					float4 o4 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r1.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					r2.xyzw = r1.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r2.xyzw = transpose(unity_MatrixVP)[0].xyzw * r1.xxxx + r2.xyzw;
					r2.xyzw = transpose(unity_MatrixVP)[2].xyzw * r1.zzzz + r2.xyzw;
					o0.xyzw = transpose(unity_MatrixVP)[3].xyzw * r1.wwww + r2.xyzw;
					r1.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r1.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r1.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r1.w = dot(r1.xyz, r1.xyz);
					r1.w = rsqrt(r1.w);
					o1.xyz = r1.www * r1.xyz;
					o2.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xyzw = transpose(unity_ObjectToWorld)[3].xyzw * v0.wwww + r0.xyzw;
					r1.xyz = r0.yyy * transpose(unity_WorldToLight)[1].xyz;
					r1.xyz = transpose(unity_WorldToLight)[0].xyz * r0.xxx + r1.xyz;
					r0.xyz = transpose(unity_WorldToLight)[2].xyz * r0.zzz + r1.xyz;
					o3.xyz = transpose(unity_WorldToLight)[3].xyz * r0.www + r0.xyz;
					o4.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyz;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD2 = o3.xyz;
					o.TEXCOORD3 = o4.xyzw;
					return o;
			}
			#else // SPOT
			struct appdata
			{
				float4 POSITION0 : POSITION0;
				float4 TANGENT0 : TANGENT0;
				float4 NORMAL0 : NORMAL0;
				float4 TEXCOORD0 : TEXCOORD0;
				float4 TEXCOORD1 : TEXCOORD1;
				float4 TEXCOORD2 : TEXCOORD2;
				float4 TEXCOORD3 : TEXCOORD3;
				float4 COLOR0 : COLOR0;
			};
			struct v2f
			{
				float4 SV_POSITION : SV_POSITION;
				float3 TEXCOORD0 : TEXCOORD0;
				float3 TEXCOORD1 : TEXCOORD1;
				float4 TEXCOORD2 : TEXCOORD2;
				float4 TEXCOORD3 : TEXCOORD3;
			};
			v2f vert(appdata i)
			{
					float4 v0 = i.POSITION0;
					float4 v1 = i.TANGENT0;
					float4 v2 = i.NORMAL0;
					float4 v3 = i.TEXCOORD0;
					float4 v4 = i.TEXCOORD1;
					float4 v5 = i.TEXCOORD2;
					float4 v6 = i.TEXCOORD3;
					float4 v7 = i.COLOR0;
					float4 o0 = 0;
					float4 o1 = 0;
					float4 o2 = 0;
					float4 o3 = 0;
					float4 o4 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r1.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					r2.xyzw = r1.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r2.xyzw = transpose(unity_MatrixVP)[0].xyzw * r1.xxxx + r2.xyzw;
					r2.xyzw = transpose(unity_MatrixVP)[2].xyzw * r1.zzzz + r2.xyzw;
					o0.xyzw = transpose(unity_MatrixVP)[3].xyzw * r1.wwww + r2.xyzw;
					r1.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r1.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r1.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r1.w = dot(r1.xyz, r1.xyz);
					r1.w = rsqrt(r1.w);
					o1.xyz = r1.www * r1.xyz;
					o2.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xyzw = transpose(unity_ObjectToWorld)[3].xyzw * v0.wwww + r0.xyzw;
					r1.xyzw = r0.yyyy * transpose(unity_WorldToLight)[1].xyzw;
					r1.xyzw = transpose(unity_WorldToLight)[0].xyzw * r0.xxxx + r1.xyzw;
					r1.xyzw = transpose(unity_WorldToLight)[2].xyzw * r0.zzzz + r1.xyzw;
					o3.xyzw = transpose(unity_WorldToLight)[3].xyzw * r0.wwww + r1.xyzw;
					o4.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyz;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD2 = o3.xyzw;
					o.TEXCOORD3 = o4.xyzw;
					return o;
			}
			#endif

			#if defined(DIRECTIONAL) && defined(FOG_EXP2)
			void frag(v2f i, out float4 o0 : SV_Target0)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					float4 v2 = 0;
					float4 v3 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xyz = i.TEXCOORD0;
					v1.w = i.TEXCOORD4;
					v2.xyz = i.TEXCOORD1;
					v3.xyzw = i.TEXCOORD3;
					o0 = 0;
					float4 r0 = 0, r1 = 0;
					r0.x = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r0.x) != 0u)
					{
						r0.x = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r0.yzw = v2.yyy * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r0.yzw = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v2.xxx + r0.yzw;
						r0.yzw = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v2.zzz + r0.yzw;
						r0.yzw = r0.yzw + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r0.xyz = (asuint(r0.xxx) != 0u) ? r0.yzw : v2.xyz;
						r0.xyz = r0.xyz + -unity_ProbeVolumeMin.xyz;
						r0.yzw = r0.xyz * unity_ProbeVolumeSizeInv.xyz;
						r0.y = r0.y * 0.25 + 0.75;
						r1.x = unity_ProbeVolumeParams.z * 0.5 + 0.75;
						r0.x = max(r0.y, r1.x);
						r0.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r0.xzw).xyzw;
					}
					else
					{
						r0.xyzw = (float4)1.0;
					}
					r0.x = saturate(dot(r0.xyzw, unity_OcclusionMaskSelector.xyzw));
					r0.xyz = r0.xxx * _LightColor0.xyz;
					r0.w = dot(v1.xyz, _WorldSpaceLightPos0.xyz);
					r0.w = max(r0.w, 0);
					r0.xyz = r0.xyz * _Color.xyz;
					r0.xyz = r0.www * r0.xyz;
					r0.w = saturate(v1.w);
					o0.xyz = r0.xyz * r0.www;
					o0.w = _Color.w;
			}
			#elif defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP2)
			Texture2D _LightTexture0; SamplerState sampler_LightTexture0;
			void frag(v2f i, out float4 o0 : SV_Target0)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					float4 v2 = 0;
					float4 v3 = 0;
					float4 v4 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xyz = i.TEXCOORD0;
					v2.xyz = i.TEXCOORD1;
					v3.xy = i.TEXCOORD2;
					v3.z = i.TEXCOORD4;
					v4.xyzw = i.TEXCOORD3;
					o0 = 0;
					float4 r0 = 0, r1 = 0;
					r0.xy = v2.yy * transpose(unity_WorldToLight)[1].xy;
					r0.xy = transpose(unity_WorldToLight)[0].xy * v2.xx + r0.xy;
					r0.xy = transpose(unity_WorldToLight)[2].xy * v2.zz + r0.xy;
					r0.xy = r0.xy + transpose(unity_WorldToLight)[3].xy;
					r0.z = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r0.z) != 0u)
					{
						r0.z = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r1.xyz = v2.yyy * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r1.xyz = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v2.xxx + r1.xyz;
						r1.xyz = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v2.zzz + r1.xyz;
						r1.xyz = r1.xyz + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r1.xyz = (asuint(r0.zzz) != 0u) ? r1.xyz : v2.xyz;
						r1.xyz = r1.xyz + -unity_ProbeVolumeMin.xyz;
						r1.yzw = r1.xyz * unity_ProbeVolumeSizeInv.xyz;
						r0.z = r1.y * 0.25 + 0.75;
						r0.w = unity_ProbeVolumeParams.z * 0.5 + 0.75;
						r1.x = max(r0.w, r0.z);
						r1.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r1.xzw).xyzw;
					}
					else
					{
						r1.xyzw = (float4)1.0;
					}
					r0.z = saturate(dot(r1.xyzw, unity_OcclusionMaskSelector.xyzw));
					r1.xyzw = _LightTexture0.Sample(sampler_LightTexture0, r0.xy).xyzw;
					r0.x = r0.z * r1.w;
					r0.xyz = r0.xxx * _LightColor0.xyz;
					r0.w = dot(v1.xyz, _WorldSpaceLightPos0.xyz);
					r0.w = max(r0.w, 0);
					r0.xyz = r0.xyz * _Color.xyz;
					r0.xyz = r0.www * r0.xyz;
					r0.w = saturate(v3.z);
					o0.xyz = r0.xyz * r0.www;
					o0.w = _Color.w;
			}
			#elif defined(FOG_EXP2) && defined(POINT)
			Texture2D _LightTexture0; SamplerState sampler_LightTexture0;
			void frag(v2f i, out float4 o0 : SV_Target0)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					float4 v2 = 0;
					float4 v3 = 0;
					float4 v4 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xyz = i.TEXCOORD0;
					v1.w = i.TEXCOORD4;
					v2.xyz = i.TEXCOORD1;
					v3.xyz = i.TEXCOORD2;
					v4.xyzw = i.TEXCOORD3;
					o0 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0;
					r0.xyz = -v2.xyz + _WorldSpaceLightPos0.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					r1.xyz = v2.yyy * transpose(unity_WorldToLight)[1].xyz;
					r1.xyz = transpose(unity_WorldToLight)[0].xyz * v2.xxx + r1.xyz;
					r1.xyz = transpose(unity_WorldToLight)[2].xyz * v2.zzz + r1.xyz;
					r1.xyz = r1.xyz + transpose(unity_WorldToLight)[3].xyz;
					r0.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r0.w) != 0u)
					{
						r0.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r2.xyz = v2.yyy * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r2.xyz = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v2.xxx + r2.xyz;
						r2.xyz = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v2.zzz + r2.xyz;
						r2.xyz = r2.xyz + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r2.xyz = (asuint(r0.www) != 0u) ? r2.xyz : v2.xyz;
						r2.xyz = r2.xyz + -unity_ProbeVolumeMin.xyz;
						r2.yzw = r2.xyz * unity_ProbeVolumeSizeInv.xyz;
						r0.w = r2.y * 0.25 + 0.75;
						r1.w = unity_ProbeVolumeParams.z * 0.5 + 0.75;
						r2.x = max(r0.w, r1.w);
						r2.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.xzw).xyzw;
					}
					else
					{
						r2.xyzw = (float4)1.0;
					}
					r0.w = saturate(dot(r2.xyzw, unity_OcclusionMaskSelector.xyzw));
					r1.x = dot(r1.xyz, r1.xyz);
					r1.xyzw = _LightTexture0.Sample(sampler_LightTexture0, r1.xx).xyzw;
					r0.w = r0.w * r1.x;
					r1.xyz = r0.www * _LightColor0.xyz;
					r0.x = dot(v1.xyz, r0.xyz);
					r0.x = max(r0.x, 0);
					r0.yzw = r1.xyz * _Color.xyz;
					r0.xyz = r0.xxx * r0.yzw;
					r0.w = saturate(v1.w);
					o0.xyz = r0.xyz * r0.www;
					o0.w = _Color.w;
			}
			#elif defined(FOG_EXP2) && defined(POINT_COOKIE)
			TextureCube _LightTexture0; SamplerState sampler_LightTexture0;
			void frag(v2f i, out float4 o0 : SV_Target0)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					float4 v2 = 0;
					float4 v3 = 0;
					float4 v4 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xyz = i.TEXCOORD0;
					v1.w = i.TEXCOORD4;
					v2.xyz = i.TEXCOORD1;
					v3.xyz = i.TEXCOORD2;
					v4.xyzw = i.TEXCOORD3;
					o0 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0;
					r0.xyz = -v2.xyz + _WorldSpaceLightPos0.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					r1.xyz = v2.yyy * transpose(unity_WorldToLight)[1].xyz;
					r1.xyz = transpose(unity_WorldToLight)[0].xyz * v2.xxx + r1.xyz;
					r1.xyz = transpose(unity_WorldToLight)[2].xyz * v2.zzz + r1.xyz;
					r1.xyz = r1.xyz + transpose(unity_WorldToLight)[3].xyz;
					r0.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r0.w) != 0u)
					{
						r0.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r2.xyz = v2.yyy * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r2.xyz = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v2.xxx + r2.xyz;
						r2.xyz = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v2.zzz + r2.xyz;
						r2.xyz = r2.xyz + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r2.xyz = (asuint(r0.www) != 0u) ? r2.xyz : v2.xyz;
						r2.xyz = r2.xyz + -unity_ProbeVolumeMin.xyz;
						r2.yzw = r2.xyz * unity_ProbeVolumeSizeInv.xyz;
						r0.w = r2.y * 0.25 + 0.75;
						r1.w = unity_ProbeVolumeParams.z * 0.5 + 0.75;
						r2.x = max(r0.w, r1.w);
						r2.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.xzw).xyzw;
					}
					else
					{
						r2.xyzw = (float4)1.0;
					}
					r0.w = saturate(dot(r2.xyzw, unity_OcclusionMaskSelector.xyzw));
					r1.w = dot(r1.xyz, r1.xyz);
					r2.xyzw = _LightTextureB0.Sample(sampler_LightTextureB0, r1.ww).xyzw;
					r1.xyzw = _LightTexture0.Sample(sampler_LightTexture0, r1.xyz).xyzw;
					r1.x = r1.w * r2.x;
					r0.w = r0.w * r1.x;
					r1.xyz = r0.www * _LightColor0.xyz;
					r0.x = dot(v1.xyz, r0.xyz);
					r0.x = max(r0.x, 0);
					r0.yzw = r1.xyz * _Color.xyz;
					r0.xyz = r0.xxx * r0.yzw;
					r0.w = saturate(v1.w);
					o0.xyz = r0.xyz * r0.www;
					o0.w = _Color.w;
			}
			#elif defined(FOG_EXP2) && defined(SPOT)
			Texture2D _LightTexture0; SamplerState sampler_LightTexture0;
			void frag(v2f i, out float4 o0 : SV_Target0)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					float4 v2 = 0;
					float4 v3 = 0;
					float4 v4 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xyz = i.TEXCOORD0;
					v1.w = i.TEXCOORD4;
					v2.xyz = i.TEXCOORD1;
					v3.xyzw = i.TEXCOORD2;
					v4.xyzw = i.TEXCOORD3;
					o0 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0;
					r0.xyz = -v2.xyz + _WorldSpaceLightPos0.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					r1.xyzw = v2.yyyy * transpose(unity_WorldToLight)[1].xyzw;
					r1.xyzw = transpose(unity_WorldToLight)[0].xyzw * v2.xxxx + r1.xyzw;
					r1.xyzw = transpose(unity_WorldToLight)[2].xyzw * v2.zzzz + r1.xyzw;
					r1.xyzw = r1.xyzw + transpose(unity_WorldToLight)[3].xyzw;
					r0.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r0.w) != 0u)
					{
						r0.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r2.xyz = v2.yyy * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r2.xyz = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v2.xxx + r2.xyz;
						r2.xyz = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v2.zzz + r2.xyz;
						r2.xyz = r2.xyz + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r2.xyz = (asuint(r0.www) != 0u) ? r2.xyz : v2.xyz;
						r2.xyz = r2.xyz + -unity_ProbeVolumeMin.xyz;
						r2.yzw = r2.xyz * unity_ProbeVolumeSizeInv.xyz;
						r0.w = r2.y * 0.25 + 0.75;
						r2.y = unity_ProbeVolumeParams.z * 0.5 + 0.75;
						r2.x = max(r0.w, r2.y);
						r2.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.xzw).xyzw;
					}
					else
					{
						r2.xyzw = (float4)1.0;
					}
					r0.w = saturate(dot(r2.xyzw, unity_OcclusionMaskSelector.xyzw));
					r2.x = asfloat((uint)((0) < (r1.z)) * 0xffffffffu);
					r2.x = asfloat(asuint(r2.x) & 0x3f800000u);
					r2.yz = r1.xy / r1.ww;
					r2.yz = r2.yz + (float2)0.5;
					r3.xyzw = _LightTexture0.Sample(sampler_LightTexture0, r2.yz).xyzw;
					r1.w = r2.x * r3.w;
					r1.x = dot(r1.xyz, r1.xyz);
					r2.xyzw = _LightTextureB0.Sample(sampler_LightTextureB0, r1.xx).xyzw;
					r1.x = r1.w * r2.x;
					r0.w = r0.w * r1.x;
					r1.xyz = r0.www * _LightColor0.xyz;
					r0.x = dot(v1.xyz, r0.xyz);
					r0.x = max(r0.x, 0);
					r0.yzw = r1.xyz * _Color.xyz;
					r0.xyz = r0.xxx * r0.yzw;
					r0.w = saturate(v1.w);
					o0.xyz = r0.xyz * r0.www;
					o0.w = _Color.w;
			}
			#elif defined(DIRECTIONAL)
			void frag(v2f i, out float4 o0 : SV_Target0)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					float4 v2 = 0;
					float4 v3 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xyz = i.TEXCOORD0;
					v2.xyz = i.TEXCOORD1;
					v3.xyzw = i.TEXCOORD3;
					o0 = 0;
					float4 r0 = 0, r1 = 0;
					r0.x = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r0.x) != 0u)
					{
						r0.x = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r0.yzw = v2.yyy * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r0.yzw = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v2.xxx + r0.yzw;
						r0.yzw = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v2.zzz + r0.yzw;
						r0.yzw = r0.yzw + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r0.xyz = (asuint(r0.xxx) != 0u) ? r0.yzw : v2.xyz;
						r0.xyz = r0.xyz + -unity_ProbeVolumeMin.xyz;
						r0.yzw = r0.xyz * unity_ProbeVolumeSizeInv.xyz;
						r0.y = r0.y * 0.25 + 0.75;
						r1.x = unity_ProbeVolumeParams.z * 0.5 + 0.75;
						r0.x = max(r0.y, r1.x);
						r0.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r0.xzw).xyzw;
					}
					else
					{
						r0.xyzw = (float4)1.0;
					}
					r0.x = saturate(dot(r0.xyzw, unity_OcclusionMaskSelector.xyzw));
					r0.xyz = r0.xxx * _LightColor0.xyz;
					r0.w = dot(v1.xyz, _WorldSpaceLightPos0.xyz);
					r0.w = max(r0.w, 0);
					r0.xyz = r0.xyz * _Color.xyz;
					o0.xyz = r0.www * r0.xyz;
					o0.w = _Color.w;
			}
			#elif defined(DIRECTIONAL_COOKIE)
			Texture2D _LightTexture0; SamplerState sampler_LightTexture0;
			void frag(v2f i, out float4 o0 : SV_Target0)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					float4 v2 = 0;
					float4 v3 = 0;
					float4 v4 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xyz = i.TEXCOORD0;
					v2.xyz = i.TEXCOORD1;
					v3.xy = i.TEXCOORD2;
					v4.xyzw = i.TEXCOORD3;
					o0 = 0;
					float4 r0 = 0, r1 = 0;
					r0.xy = v2.yy * transpose(unity_WorldToLight)[1].xy;
					r0.xy = transpose(unity_WorldToLight)[0].xy * v2.xx + r0.xy;
					r0.xy = transpose(unity_WorldToLight)[2].xy * v2.zz + r0.xy;
					r0.xy = r0.xy + transpose(unity_WorldToLight)[3].xy;
					r0.z = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r0.z) != 0u)
					{
						r0.z = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r1.xyz = v2.yyy * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r1.xyz = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v2.xxx + r1.xyz;
						r1.xyz = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v2.zzz + r1.xyz;
						r1.xyz = r1.xyz + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r1.xyz = (asuint(r0.zzz) != 0u) ? r1.xyz : v2.xyz;
						r1.xyz = r1.xyz + -unity_ProbeVolumeMin.xyz;
						r1.yzw = r1.xyz * unity_ProbeVolumeSizeInv.xyz;
						r0.z = r1.y * 0.25 + 0.75;
						r0.w = unity_ProbeVolumeParams.z * 0.5 + 0.75;
						r1.x = max(r0.w, r0.z);
						r1.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r1.xzw).xyzw;
					}
					else
					{
						r1.xyzw = (float4)1.0;
					}
					r0.z = saturate(dot(r1.xyzw, unity_OcclusionMaskSelector.xyzw));
					r1.xyzw = _LightTexture0.Sample(sampler_LightTexture0, r0.xy).xyzw;
					r0.x = r0.z * r1.w;
					r0.xyz = r0.xxx * _LightColor0.xyz;
					r0.w = dot(v1.xyz, _WorldSpaceLightPos0.xyz);
					r0.w = max(r0.w, 0);
					r0.xyz = r0.xyz * _Color.xyz;
					o0.xyz = r0.www * r0.xyz;
					o0.w = _Color.w;
			}
			#elif defined(POINT)
			Texture2D _LightTexture0; SamplerState sampler_LightTexture0;
			void frag(v2f i, out float4 o0 : SV_Target0)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					float4 v2 = 0;
					float4 v3 = 0;
					float4 v4 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xyz = i.TEXCOORD0;
					v2.xyz = i.TEXCOORD1;
					v3.xyz = i.TEXCOORD2;
					v4.xyzw = i.TEXCOORD3;
					o0 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0;
					r0.xyz = -v2.xyz + _WorldSpaceLightPos0.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					r1.xyz = v2.yyy * transpose(unity_WorldToLight)[1].xyz;
					r1.xyz = transpose(unity_WorldToLight)[0].xyz * v2.xxx + r1.xyz;
					r1.xyz = transpose(unity_WorldToLight)[2].xyz * v2.zzz + r1.xyz;
					r1.xyz = r1.xyz + transpose(unity_WorldToLight)[3].xyz;
					r0.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r0.w) != 0u)
					{
						r0.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r2.xyz = v2.yyy * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r2.xyz = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v2.xxx + r2.xyz;
						r2.xyz = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v2.zzz + r2.xyz;
						r2.xyz = r2.xyz + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r2.xyz = (asuint(r0.www) != 0u) ? r2.xyz : v2.xyz;
						r2.xyz = r2.xyz + -unity_ProbeVolumeMin.xyz;
						r2.yzw = r2.xyz * unity_ProbeVolumeSizeInv.xyz;
						r0.w = r2.y * 0.25 + 0.75;
						r1.w = unity_ProbeVolumeParams.z * 0.5 + 0.75;
						r2.x = max(r0.w, r1.w);
						r2.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.xzw).xyzw;
					}
					else
					{
						r2.xyzw = (float4)1.0;
					}
					r0.w = saturate(dot(r2.xyzw, unity_OcclusionMaskSelector.xyzw));
					r1.x = dot(r1.xyz, r1.xyz);
					r1.xyzw = _LightTexture0.Sample(sampler_LightTexture0, r1.xx).xyzw;
					r0.w = r0.w * r1.x;
					r1.xyz = r0.www * _LightColor0.xyz;
					r0.x = dot(v1.xyz, r0.xyz);
					r0.x = max(r0.x, 0);
					r0.yzw = r1.xyz * _Color.xyz;
					o0.xyz = r0.xxx * r0.yzw;
					o0.w = _Color.w;
			}
			#elif defined(POINT_COOKIE)
			TextureCube _LightTexture0; SamplerState sampler_LightTexture0;
			void frag(v2f i, out float4 o0 : SV_Target0)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					float4 v2 = 0;
					float4 v3 = 0;
					float4 v4 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xyz = i.TEXCOORD0;
					v2.xyz = i.TEXCOORD1;
					v3.xyz = i.TEXCOORD2;
					v4.xyzw = i.TEXCOORD3;
					o0 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0;
					r0.xyz = -v2.xyz + _WorldSpaceLightPos0.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					r1.xyz = v2.yyy * transpose(unity_WorldToLight)[1].xyz;
					r1.xyz = transpose(unity_WorldToLight)[0].xyz * v2.xxx + r1.xyz;
					r1.xyz = transpose(unity_WorldToLight)[2].xyz * v2.zzz + r1.xyz;
					r1.xyz = r1.xyz + transpose(unity_WorldToLight)[3].xyz;
					r0.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r0.w) != 0u)
					{
						r0.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r2.xyz = v2.yyy * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r2.xyz = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v2.xxx + r2.xyz;
						r2.xyz = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v2.zzz + r2.xyz;
						r2.xyz = r2.xyz + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r2.xyz = (asuint(r0.www) != 0u) ? r2.xyz : v2.xyz;
						r2.xyz = r2.xyz + -unity_ProbeVolumeMin.xyz;
						r2.yzw = r2.xyz * unity_ProbeVolumeSizeInv.xyz;
						r0.w = r2.y * 0.25 + 0.75;
						r1.w = unity_ProbeVolumeParams.z * 0.5 + 0.75;
						r2.x = max(r0.w, r1.w);
						r2.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.xzw).xyzw;
					}
					else
					{
						r2.xyzw = (float4)1.0;
					}
					r0.w = saturate(dot(r2.xyzw, unity_OcclusionMaskSelector.xyzw));
					r1.w = dot(r1.xyz, r1.xyz);
					r2.xyzw = _LightTextureB0.Sample(sampler_LightTextureB0, r1.ww).xyzw;
					r1.xyzw = _LightTexture0.Sample(sampler_LightTexture0, r1.xyz).xyzw;
					r1.x = r1.w * r2.x;
					r0.w = r0.w * r1.x;
					r1.xyz = r0.www * _LightColor0.xyz;
					r0.x = dot(v1.xyz, r0.xyz);
					r0.x = max(r0.x, 0);
					r0.yzw = r1.xyz * _Color.xyz;
					o0.xyz = r0.xxx * r0.yzw;
					o0.w = _Color.w;
			}
			#else // SPOT
			Texture2D _LightTexture0; SamplerState sampler_LightTexture0;
			void frag(v2f i, out float4 o0 : SV_Target0)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					float4 v2 = 0;
					float4 v3 = 0;
					float4 v4 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xyz = i.TEXCOORD0;
					v2.xyz = i.TEXCOORD1;
					v3.xyzw = i.TEXCOORD2;
					v4.xyzw = i.TEXCOORD3;
					o0 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0;
					r0.xyz = -v2.xyz + _WorldSpaceLightPos0.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					r1.xyzw = v2.yyyy * transpose(unity_WorldToLight)[1].xyzw;
					r1.xyzw = transpose(unity_WorldToLight)[0].xyzw * v2.xxxx + r1.xyzw;
					r1.xyzw = transpose(unity_WorldToLight)[2].xyzw * v2.zzzz + r1.xyzw;
					r1.xyzw = r1.xyzw + transpose(unity_WorldToLight)[3].xyzw;
					r0.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r0.w) != 0u)
					{
						r0.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r2.xyz = v2.yyy * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r2.xyz = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v2.xxx + r2.xyz;
						r2.xyz = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v2.zzz + r2.xyz;
						r2.xyz = r2.xyz + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r2.xyz = (asuint(r0.www) != 0u) ? r2.xyz : v2.xyz;
						r2.xyz = r2.xyz + -unity_ProbeVolumeMin.xyz;
						r2.yzw = r2.xyz * unity_ProbeVolumeSizeInv.xyz;
						r0.w = r2.y * 0.25 + 0.75;
						r2.y = unity_ProbeVolumeParams.z * 0.5 + 0.75;
						r2.x = max(r0.w, r2.y);
						r2.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.xzw).xyzw;
					}
					else
					{
						r2.xyzw = (float4)1.0;
					}
					r0.w = saturate(dot(r2.xyzw, unity_OcclusionMaskSelector.xyzw));
					r2.x = asfloat((uint)((0) < (r1.z)) * 0xffffffffu);
					r2.x = asfloat(asuint(r2.x) & 0x3f800000u);
					r2.yz = r1.xy / r1.ww;
					r2.yz = r2.yz + (float2)0.5;
					r3.xyzw = _LightTexture0.Sample(sampler_LightTexture0, r2.yz).xyzw;
					r1.w = r2.x * r3.w;
					r1.x = dot(r1.xyz, r1.xyz);
					r2.xyzw = _LightTextureB0.Sample(sampler_LightTextureB0, r1.xx).xyzw;
					r1.x = r1.w * r2.x;
					r0.w = r0.w * r1.x;
					r1.xyz = r0.www * _LightColor0.xyz;
					r0.x = dot(v1.xyz, r0.xyz);
					r0.x = max(r0.x, 0);
					r0.yzw = r1.xyz * _Color.xyz;
					o0.xyz = r0.xxx * r0.yzw;
					o0.w = _Color.w;
			}
			#endif
			ENDCG
		}
		Pass
		{
			Name "PREPASS"
			Tags { "LightMode"="PREPASSBASE" }
			Blend SrcAlpha OneMinusSrcAlpha
			ZTest LEqual
			ZWrite On
			Cull Back
			CGPROGRAM
			#pragma vertex vert
			#pragma fragment frag
			#pragma target 4.0
			#pragma only_renderers d3d11


			struct appdata
			{
				float4 POSITION0 : POSITION0;
				float4 TANGENT0 : TANGENT0;
				float4 NORMAL0 : NORMAL0;
				float4 TEXCOORD0 : TEXCOORD0;
				float4 TEXCOORD1 : TEXCOORD1;
				float4 TEXCOORD2 : TEXCOORD2;
				float4 TEXCOORD3 : TEXCOORD3;
				float4 COLOR0 : COLOR0;
			};
			struct v2f
			{
				float4 SV_POSITION : SV_POSITION;
				float3 TEXCOORD0 : TEXCOORD0;
				float3 TEXCOORD1 : TEXCOORD1;
			};
			v2f vert(appdata i)
			{
					float4 v0 = i.POSITION0;
					float4 v1 = i.TANGENT0;
					float4 v2 = i.NORMAL0;
					float4 v3 = i.TEXCOORD0;
					float4 v4 = i.TEXCOORD1;
					float4 v5 = i.TEXCOORD2;
					float4 v6 = i.TEXCOORD3;
					float4 v7 = i.COLOR0;
					float4 o0 = 0;
					float4 o1 = 0;
					float4 o2 = 0;
					float4 r0 = 0, r1 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r1.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					o2.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xyzw = r1.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[0].xyzw * r1.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[2].xyzw * r1.zzzz + r0.xyzw;
					o0.xyzw = transpose(unity_MatrixVP)[3].xyzw * r1.wwww + r0.xyzw;
					r0.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r0.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r0.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					o1.xyz = r0.www * r0.xyz;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyz;
					o.TEXCOORD1 = o2.xyz;
					return o;
			}

			void frag(v2f i, out float4 o0 : SV_Target0)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					float4 v2 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xyz = i.TEXCOORD0;
					v2.xyz = i.TEXCOORD1;
					o0 = 0;
					o0.xyz = v1.xyz * (float3)0.5 + (float3)0.5;
					o0.w = 0;
			}
			ENDCG
		}
		Pass
		{
			Name "PREPASS"
			Tags { "LightMode"="PREPASSFINAL" }
			Blend SrcAlpha OneMinusSrcAlpha
			ZTest LEqual
			ZWrite Off
			Cull Back
			CGPROGRAM
			#pragma vertex vert
			#pragma fragment frag
			#pragma target 4.0
			#pragma only_renderers d3d11
			#pragma multi_compile _ FOG_EXP2
			#pragma multi_compile _ LIGHTPROBE_SH
			#pragma multi_compile _ UNITY_HDR_ON

			Texture2D _LightBuffer; SamplerState sampler_LightBuffer;
			float4 _Color;

			#if defined(FOG_EXP2) && defined(LIGHTPROBE_SH) && defined(UNITY_HDR_ON)
			struct appdata
			{
				float4 POSITION0 : POSITION0;
				float4 TANGENT0 : TANGENT0;
				float4 NORMAL0 : NORMAL0;
				float4 TEXCOORD0 : TEXCOORD0;
				float4 TEXCOORD1 : TEXCOORD1;
				float4 TEXCOORD2 : TEXCOORD2;
				float4 TEXCOORD3 : TEXCOORD3;
				float4 COLOR0 : COLOR0;
			};
			struct v2f
			{
				float4 SV_POSITION : SV_POSITION;
				float3 TEXCOORD0 : TEXCOORD0;
				float TEXCOORD4 : TEXCOORD4;
				float4 TEXCOORD1 : TEXCOORD1;
				float4 TEXCOORD2 : TEXCOORD2;
				float3 TEXCOORD3 : TEXCOORD3;
			};
			v2f vert(appdata i)
			{
					float4 v0 = i.POSITION0;
					float4 v1 = i.TANGENT0;
					float4 v2 = i.NORMAL0;
					float4 v3 = i.TEXCOORD0;
					float4 v4 = i.TEXCOORD1;
					float4 v5 = i.TEXCOORD2;
					float4 v6 = i.TEXCOORD3;
					float4 v7 = i.COLOR0;
					float4 o0 = 0;
					float4 o1 = 0;
					float4 o2 = 0;
					float4 o3 = 0;
					float4 o4 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r1.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					o1.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xyzw = r1.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[0].xyzw * r1.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[2].xyzw * r1.zzzz + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[3].xyzw * r1.wwww + r0.xyzw;
					o0.xyzw = r0.xyzw;
					r1.x = r0.z / _ProjectionParams.y;
					r1.x = -r1.x + 1.0;
					r1.x = r1.x * _ProjectionParams.z;
					r1.x = max(r1.x, 0);
					r1.x = r1.x * unity_FogParams.x;
					r1.x = r1.x * -r1.x;
					o1.w = exp2(r1.x);
					r0.y = r0.y * _ProjectionParams.x;
					r1.xzw = r0.xwy * (float3)0.5;
					o2.zw = r0.zw;
					o2.xy = r1.zz + r1.xw;
					o3.xyzw = (float4)0;
					r0.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r0.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r0.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					r1.x = r0.y * r0.y;
					r1.x = r0.x * r0.x + -r1.x;
					r2.xyzw = r0.yzzx * r0.xyzz;
					r3.x = dot(unity_SHBr.xyzw, r2.xyzw);
					r3.y = dot(unity_SHBg.xyzw, r2.xyzw);
					r3.z = dot(unity_SHBb.xyzw, r2.xyzw);
					r1.xyz = unity_SHC.xyz * r1.xxx + r3.xyz;
					r0.w = 1.0;
					r2.x = dot(unity_SHAr.xyzw, r0.xyzw);
					r2.y = dot(unity_SHAg.xyzw, r0.xyzw);
					r2.z = dot(unity_SHAb.xyzw, r0.xyzw);
					o4.xyz = r1.xyz + r2.xyz;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyz;
					o.TEXCOORD4 = o1.w;
					o.TEXCOORD1 = o2.xyzw;
					o.TEXCOORD2 = o3.xyzw;
					o.TEXCOORD3 = o4.xyz;
					return o;
			}
			#elif defined(FOG_EXP2) && defined(LIGHTPROBE_SH)
			struct appdata
			{
				float4 POSITION0 : POSITION0;
				float4 TANGENT0 : TANGENT0;
				float4 NORMAL0 : NORMAL0;
				float4 TEXCOORD0 : TEXCOORD0;
				float4 TEXCOORD1 : TEXCOORD1;
				float4 TEXCOORD2 : TEXCOORD2;
				float4 TEXCOORD3 : TEXCOORD3;
				float4 COLOR0 : COLOR0;
			};
			struct v2f
			{
				float4 SV_POSITION : SV_POSITION;
				float3 TEXCOORD0 : TEXCOORD0;
				float TEXCOORD4 : TEXCOORD4;
				float4 TEXCOORD1 : TEXCOORD1;
				float4 TEXCOORD2 : TEXCOORD2;
				float3 TEXCOORD3 : TEXCOORD3;
			};
			v2f vert(appdata i)
			{
					float4 v0 = i.POSITION0;
					float4 v1 = i.TANGENT0;
					float4 v2 = i.NORMAL0;
					float4 v3 = i.TEXCOORD0;
					float4 v4 = i.TEXCOORD1;
					float4 v5 = i.TEXCOORD2;
					float4 v6 = i.TEXCOORD3;
					float4 v7 = i.COLOR0;
					float4 o0 = 0;
					float4 o1 = 0;
					float4 o2 = 0;
					float4 o3 = 0;
					float4 o4 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r1.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					o1.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xyzw = r1.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[0].xyzw * r1.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[2].xyzw * r1.zzzz + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[3].xyzw * r1.wwww + r0.xyzw;
					o0.xyzw = r0.xyzw;
					r1.x = r0.z / _ProjectionParams.y;
					r1.x = -r1.x + 1.0;
					r1.x = r1.x * _ProjectionParams.z;
					r1.x = max(r1.x, 0);
					r1.x = r1.x * unity_FogParams.x;
					r1.x = r1.x * -r1.x;
					o1.w = exp2(r1.x);
					r0.y = r0.y * _ProjectionParams.x;
					r1.xzw = r0.xwy * (float3)0.5;
					o2.zw = r0.zw;
					o2.xy = r1.zz + r1.xw;
					o3.xyzw = (float4)0;
					r0.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r0.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r0.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					r1.x = r0.y * r0.y;
					r1.x = r0.x * r0.x + -r1.x;
					r2.xyzw = r0.yzzx * r0.xyzz;
					r3.x = dot(unity_SHBr.xyzw, r2.xyzw);
					r3.y = dot(unity_SHBg.xyzw, r2.xyzw);
					r3.z = dot(unity_SHBb.xyzw, r2.xyzw);
					r1.xyz = unity_SHC.xyz * r1.xxx + r3.xyz;
					r0.w = 1.0;
					r2.x = dot(unity_SHAr.xyzw, r0.xyzw);
					r2.y = dot(unity_SHAg.xyzw, r0.xyzw);
					r2.z = dot(unity_SHAb.xyzw, r0.xyzw);
					o4.xyz = r1.xyz + r2.xyz;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyz;
					o.TEXCOORD4 = o1.w;
					o.TEXCOORD1 = o2.xyzw;
					o.TEXCOORD2 = o3.xyzw;
					o.TEXCOORD3 = o4.xyz;
					return o;
			}
			#elif defined(FOG_EXP2) && defined(UNITY_HDR_ON)
			struct appdata
			{
				float4 POSITION0 : POSITION0;
				float4 TANGENT0 : TANGENT0;
				float4 NORMAL0 : NORMAL0;
				float4 TEXCOORD0 : TEXCOORD0;
				float4 TEXCOORD1 : TEXCOORD1;
				float4 TEXCOORD2 : TEXCOORD2;
				float4 TEXCOORD3 : TEXCOORD3;
				float4 COLOR0 : COLOR0;
			};
			struct v2f
			{
				float4 SV_POSITION : SV_POSITION;
				float3 TEXCOORD0 : TEXCOORD0;
				float TEXCOORD4 : TEXCOORD4;
				float4 TEXCOORD1 : TEXCOORD1;
				float4 TEXCOORD2 : TEXCOORD2;
				float3 TEXCOORD3 : TEXCOORD3;
			};
			v2f vert(appdata i)
			{
					float4 v0 = i.POSITION0;
					float4 v1 = i.TANGENT0;
					float4 v2 = i.NORMAL0;
					float4 v3 = i.TEXCOORD0;
					float4 v4 = i.TEXCOORD1;
					float4 v5 = i.TEXCOORD2;
					float4 v6 = i.TEXCOORD3;
					float4 v7 = i.COLOR0;
					float4 o0 = 0;
					float4 o1 = 0;
					float4 o2 = 0;
					float4 o3 = 0;
					float4 o4 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r1.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					o1.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xyzw = r1.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[0].xyzw * r1.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[2].xyzw * r1.zzzz + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[3].xyzw * r1.wwww + r0.xyzw;
					o0.xyzw = r0.xyzw;
					r1.x = r0.z / _ProjectionParams.y;
					r1.x = -r1.x + 1.0;
					r1.x = r1.x * _ProjectionParams.z;
					r1.x = max(r1.x, 0);
					r1.x = r1.x * unity_FogParams.x;
					r1.x = r1.x * -r1.x;
					o1.w = exp2(r1.x);
					r0.y = r0.y * _ProjectionParams.x;
					r1.xzw = r0.xwy * (float3)0.5;
					o2.zw = r0.zw;
					o2.xy = r1.zz + r1.xw;
					o3.xyzw = (float4)0;
					r0.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r0.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r0.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					r1.x = r0.y * r0.y;
					r1.x = r0.x * r0.x + -r1.x;
					r2.xyzw = r0.yzzx * r0.xyzz;
					r3.x = dot(unity_SHBr.xyzw, r2.xyzw);
					r3.y = dot(unity_SHBg.xyzw, r2.xyzw);
					r3.z = dot(unity_SHBb.xyzw, r2.xyzw);
					r1.xyz = unity_SHC.xyz * r1.xxx + r3.xyz;
					r0.w = 1.0;
					r2.x = dot(unity_SHAr.xyzw, r0.xyzw);
					r2.y = dot(unity_SHAg.xyzw, r0.xyzw);
					r2.z = dot(unity_SHAb.xyzw, r0.xyzw);
					o4.xyz = r1.xyz + r2.xyz;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyz;
					o.TEXCOORD4 = o1.w;
					o.TEXCOORD1 = o2.xyzw;
					o.TEXCOORD2 = o3.xyzw;
					o.TEXCOORD3 = o4.xyz;
					return o;
			}
			#elif defined(LIGHTPROBE_SH) && defined(UNITY_HDR_ON)
			struct appdata
			{
				float4 POSITION0 : POSITION0;
				float4 TANGENT0 : TANGENT0;
				float4 NORMAL0 : NORMAL0;
				float4 TEXCOORD0 : TEXCOORD0;
				float4 TEXCOORD1 : TEXCOORD1;
				float4 TEXCOORD2 : TEXCOORD2;
				float4 TEXCOORD3 : TEXCOORD3;
				float4 COLOR0 : COLOR0;
			};
			struct v2f
			{
				float4 SV_POSITION : SV_POSITION;
				float3 TEXCOORD0 : TEXCOORD0;
				float4 TEXCOORD1 : TEXCOORD1;
				float4 TEXCOORD2 : TEXCOORD2;
				float3 TEXCOORD3 : TEXCOORD3;
			};
			v2f vert(appdata i)
			{
					float4 v0 = i.POSITION0;
					float4 v1 = i.TANGENT0;
					float4 v2 = i.NORMAL0;
					float4 v3 = i.TEXCOORD0;
					float4 v4 = i.TEXCOORD1;
					float4 v5 = i.TEXCOORD2;
					float4 v6 = i.TEXCOORD3;
					float4 v7 = i.COLOR0;
					float4 o0 = 0;
					float4 o1 = 0;
					float4 o2 = 0;
					float4 o3 = 0;
					float4 o4 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r1.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					o1.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xyzw = r1.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[0].xyzw * r1.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[2].xyzw * r1.zzzz + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[3].xyzw * r1.wwww + r0.xyzw;
					o0.xyzw = r0.xyzw;
					r0.y = r0.y * _ProjectionParams.x;
					r1.xzw = r0.xwy * (float3)0.5;
					o2.zw = r0.zw;
					o2.xy = r1.zz + r1.xw;
					o3.xyzw = (float4)0;
					r0.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r0.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r0.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					r1.x = r0.y * r0.y;
					r1.x = r0.x * r0.x + -r1.x;
					r2.xyzw = r0.yzzx * r0.xyzz;
					r3.x = dot(unity_SHBr.xyzw, r2.xyzw);
					r3.y = dot(unity_SHBg.xyzw, r2.xyzw);
					r3.z = dot(unity_SHBb.xyzw, r2.xyzw);
					r1.xyz = unity_SHC.xyz * r1.xxx + r3.xyz;
					r0.w = 1.0;
					r2.x = dot(unity_SHAr.xyzw, r0.xyzw);
					r2.y = dot(unity_SHAg.xyzw, r0.xyzw);
					r2.z = dot(unity_SHAb.xyzw, r0.xyzw);
					o4.xyz = r1.xyz + r2.xyz;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyz;
					o.TEXCOORD1 = o2.xyzw;
					o.TEXCOORD2 = o3.xyzw;
					o.TEXCOORD3 = o4.xyz;
					return o;
			}
			#elif defined(FOG_EXP2)
			struct appdata
			{
				float4 POSITION0 : POSITION0;
				float4 TANGENT0 : TANGENT0;
				float4 NORMAL0 : NORMAL0;
				float4 TEXCOORD0 : TEXCOORD0;
				float4 TEXCOORD1 : TEXCOORD1;
				float4 TEXCOORD2 : TEXCOORD2;
				float4 TEXCOORD3 : TEXCOORD3;
				float4 COLOR0 : COLOR0;
			};
			struct v2f
			{
				float4 SV_POSITION : SV_POSITION;
				float3 TEXCOORD0 : TEXCOORD0;
				float TEXCOORD4 : TEXCOORD4;
				float4 TEXCOORD1 : TEXCOORD1;
				float4 TEXCOORD2 : TEXCOORD2;
				float3 TEXCOORD3 : TEXCOORD3;
			};
			v2f vert(appdata i)
			{
					float4 v0 = i.POSITION0;
					float4 v1 = i.TANGENT0;
					float4 v2 = i.NORMAL0;
					float4 v3 = i.TEXCOORD0;
					float4 v4 = i.TEXCOORD1;
					float4 v5 = i.TEXCOORD2;
					float4 v6 = i.TEXCOORD3;
					float4 v7 = i.COLOR0;
					float4 o0 = 0;
					float4 o1 = 0;
					float4 o2 = 0;
					float4 o3 = 0;
					float4 o4 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r1.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					o1.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xyzw = r1.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[0].xyzw * r1.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[2].xyzw * r1.zzzz + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[3].xyzw * r1.wwww + r0.xyzw;
					o0.xyzw = r0.xyzw;
					r1.x = r0.z / _ProjectionParams.y;
					r1.x = -r1.x + 1.0;
					r1.x = r1.x * _ProjectionParams.z;
					r1.x = max(r1.x, 0);
					r1.x = r1.x * unity_FogParams.x;
					r1.x = r1.x * -r1.x;
					o1.w = exp2(r1.x);
					r0.y = r0.y * _ProjectionParams.x;
					r1.xzw = r0.xwy * (float3)0.5;
					o2.zw = r0.zw;
					o2.xy = r1.zz + r1.xw;
					o3.xyzw = (float4)0;
					r0.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r0.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r0.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					r1.x = r0.y * r0.y;
					r1.x = r0.x * r0.x + -r1.x;
					r2.xyzw = r0.yzzx * r0.xyzz;
					r3.x = dot(unity_SHBr.xyzw, r2.xyzw);
					r3.y = dot(unity_SHBg.xyzw, r2.xyzw);
					r3.z = dot(unity_SHBb.xyzw, r2.xyzw);
					r1.xyz = unity_SHC.xyz * r1.xxx + r3.xyz;
					r0.w = 1.0;
					r2.x = dot(unity_SHAr.xyzw, r0.xyzw);
					r2.y = dot(unity_SHAg.xyzw, r0.xyzw);
					r2.z = dot(unity_SHAb.xyzw, r0.xyzw);
					o4.xyz = r1.xyz + r2.xyz;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyz;
					o.TEXCOORD4 = o1.w;
					o.TEXCOORD1 = o2.xyzw;
					o.TEXCOORD2 = o3.xyzw;
					o.TEXCOORD3 = o4.xyz;
					return o;
			}
			#elif defined(LIGHTPROBE_SH)
			struct appdata
			{
				float4 POSITION0 : POSITION0;
				float4 TANGENT0 : TANGENT0;
				float4 NORMAL0 : NORMAL0;
				float4 TEXCOORD0 : TEXCOORD0;
				float4 TEXCOORD1 : TEXCOORD1;
				float4 TEXCOORD2 : TEXCOORD2;
				float4 TEXCOORD3 : TEXCOORD3;
				float4 COLOR0 : COLOR0;
			};
			struct v2f
			{
				float4 SV_POSITION : SV_POSITION;
				float3 TEXCOORD0 : TEXCOORD0;
				float4 TEXCOORD1 : TEXCOORD1;
				float4 TEXCOORD2 : TEXCOORD2;
				float3 TEXCOORD3 : TEXCOORD3;
			};
			v2f vert(appdata i)
			{
					float4 v0 = i.POSITION0;
					float4 v1 = i.TANGENT0;
					float4 v2 = i.NORMAL0;
					float4 v3 = i.TEXCOORD0;
					float4 v4 = i.TEXCOORD1;
					float4 v5 = i.TEXCOORD2;
					float4 v6 = i.TEXCOORD3;
					float4 v7 = i.COLOR0;
					float4 o0 = 0;
					float4 o1 = 0;
					float4 o2 = 0;
					float4 o3 = 0;
					float4 o4 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r1.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					o1.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xyzw = r1.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[0].xyzw * r1.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[2].xyzw * r1.zzzz + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[3].xyzw * r1.wwww + r0.xyzw;
					o0.xyzw = r0.xyzw;
					r0.y = r0.y * _ProjectionParams.x;
					r1.xzw = r0.xwy * (float3)0.5;
					o2.zw = r0.zw;
					o2.xy = r1.zz + r1.xw;
					o3.xyzw = (float4)0;
					r0.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r0.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r0.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					r1.x = r0.y * r0.y;
					r1.x = r0.x * r0.x + -r1.x;
					r2.xyzw = r0.yzzx * r0.xyzz;
					r3.x = dot(unity_SHBr.xyzw, r2.xyzw);
					r3.y = dot(unity_SHBg.xyzw, r2.xyzw);
					r3.z = dot(unity_SHBb.xyzw, r2.xyzw);
					r1.xyz = unity_SHC.xyz * r1.xxx + r3.xyz;
					r0.w = 1.0;
					r2.x = dot(unity_SHAr.xyzw, r0.xyzw);
					r2.y = dot(unity_SHAg.xyzw, r0.xyzw);
					r2.z = dot(unity_SHAb.xyzw, r0.xyzw);
					o4.xyz = r1.xyz + r2.xyz;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyz;
					o.TEXCOORD1 = o2.xyzw;
					o.TEXCOORD2 = o3.xyzw;
					o.TEXCOORD3 = o4.xyz;
					return o;
			}
			#elif defined(UNITY_HDR_ON)
			struct appdata
			{
				float4 POSITION0 : POSITION0;
				float4 TANGENT0 : TANGENT0;
				float4 NORMAL0 : NORMAL0;
				float4 TEXCOORD0 : TEXCOORD0;
				float4 TEXCOORD1 : TEXCOORD1;
				float4 TEXCOORD2 : TEXCOORD2;
				float4 TEXCOORD3 : TEXCOORD3;
				float4 COLOR0 : COLOR0;
			};
			struct v2f
			{
				float4 SV_POSITION : SV_POSITION;
				float3 TEXCOORD0 : TEXCOORD0;
				float4 TEXCOORD1 : TEXCOORD1;
				float4 TEXCOORD2 : TEXCOORD2;
				float3 TEXCOORD3 : TEXCOORD3;
			};
			v2f vert(appdata i)
			{
					float4 v0 = i.POSITION0;
					float4 v1 = i.TANGENT0;
					float4 v2 = i.NORMAL0;
					float4 v3 = i.TEXCOORD0;
					float4 v4 = i.TEXCOORD1;
					float4 v5 = i.TEXCOORD2;
					float4 v6 = i.TEXCOORD3;
					float4 v7 = i.COLOR0;
					float4 o0 = 0;
					float4 o1 = 0;
					float4 o2 = 0;
					float4 o3 = 0;
					float4 o4 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r1.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					o1.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xyzw = r1.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[0].xyzw * r1.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[2].xyzw * r1.zzzz + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[3].xyzw * r1.wwww + r0.xyzw;
					o0.xyzw = r0.xyzw;
					r0.y = r0.y * _ProjectionParams.x;
					r1.xzw = r0.xwy * (float3)0.5;
					o2.zw = r0.zw;
					o2.xy = r1.zz + r1.xw;
					o3.xyzw = (float4)0;
					r0.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r0.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r0.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					r1.x = r0.y * r0.y;
					r1.x = r0.x * r0.x + -r1.x;
					r2.xyzw = r0.yzzx * r0.xyzz;
					r3.x = dot(unity_SHBr.xyzw, r2.xyzw);
					r3.y = dot(unity_SHBg.xyzw, r2.xyzw);
					r3.z = dot(unity_SHBb.xyzw, r2.xyzw);
					r1.xyz = unity_SHC.xyz * r1.xxx + r3.xyz;
					r0.w = 1.0;
					r2.x = dot(unity_SHAr.xyzw, r0.xyzw);
					r2.y = dot(unity_SHAg.xyzw, r0.xyzw);
					r2.z = dot(unity_SHAb.xyzw, r0.xyzw);
					o4.xyz = r1.xyz + r2.xyz;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyz;
					o.TEXCOORD1 = o2.xyzw;
					o.TEXCOORD2 = o3.xyzw;
					o.TEXCOORD3 = o4.xyz;
					return o;
			}
			#else // 
			struct appdata
			{
				float4 POSITION0 : POSITION0;
				float4 TANGENT0 : TANGENT0;
				float4 NORMAL0 : NORMAL0;
				float4 TEXCOORD0 : TEXCOORD0;
				float4 TEXCOORD1 : TEXCOORD1;
				float4 TEXCOORD2 : TEXCOORD2;
				float4 TEXCOORD3 : TEXCOORD3;
				float4 COLOR0 : COLOR0;
			};
			struct v2f
			{
				float4 SV_POSITION : SV_POSITION;
				float3 TEXCOORD0 : TEXCOORD0;
				float4 TEXCOORD1 : TEXCOORD1;
				float4 TEXCOORD2 : TEXCOORD2;
				float3 TEXCOORD3 : TEXCOORD3;
			};
			v2f vert(appdata i)
			{
					float4 v0 = i.POSITION0;
					float4 v1 = i.TANGENT0;
					float4 v2 = i.NORMAL0;
					float4 v3 = i.TEXCOORD0;
					float4 v4 = i.TEXCOORD1;
					float4 v5 = i.TEXCOORD2;
					float4 v6 = i.TEXCOORD3;
					float4 v7 = i.COLOR0;
					float4 o0 = 0;
					float4 o1 = 0;
					float4 o2 = 0;
					float4 o3 = 0;
					float4 o4 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r1.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					o1.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xyzw = r1.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[0].xyzw * r1.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[2].xyzw * r1.zzzz + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[3].xyzw * r1.wwww + r0.xyzw;
					o0.xyzw = r0.xyzw;
					r0.y = r0.y * _ProjectionParams.x;
					r1.xzw = r0.xwy * (float3)0.5;
					o2.zw = r0.zw;
					o2.xy = r1.zz + r1.xw;
					o3.xyzw = (float4)0;
					r0.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r0.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r0.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					r1.x = r0.y * r0.y;
					r1.x = r0.x * r0.x + -r1.x;
					r2.xyzw = r0.yzzx * r0.xyzz;
					r3.x = dot(unity_SHBr.xyzw, r2.xyzw);
					r3.y = dot(unity_SHBg.xyzw, r2.xyzw);
					r3.z = dot(unity_SHBb.xyzw, r2.xyzw);
					r1.xyz = unity_SHC.xyz * r1.xxx + r3.xyz;
					r0.w = 1.0;
					r2.x = dot(unity_SHAr.xyzw, r0.xyzw);
					r2.y = dot(unity_SHAg.xyzw, r0.xyzw);
					r2.z = dot(unity_SHAb.xyzw, r0.xyzw);
					o4.xyz = r1.xyz + r2.xyz;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyz;
					o.TEXCOORD1 = o2.xyzw;
					o.TEXCOORD2 = o3.xyzw;
					o.TEXCOORD3 = o4.xyz;
					return o;
			}
			#endif

			#if defined(FOG_EXP2) && defined(LIGHTPROBE_SH) && defined(UNITY_HDR_ON)
			void frag(v2f i, out float4 o0 : SV_Target0)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					float4 v2 = 0;
					float4 v3 = 0;
					float4 v4 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xyz = i.TEXCOORD0;
					v1.w = i.TEXCOORD4;
					v2.xyzw = i.TEXCOORD1;
					v3.xyzw = i.TEXCOORD2;
					v4.xyz = i.TEXCOORD3;
					o0 = 0;
					float4 r0 = 0;
					r0.xy = v2.xy / v2.ww;
					r0.xyzw = _LightBuffer.Sample(sampler_LightBuffer, r0.xy).xyzw;
					r0.xyz = r0.xyz + v4.xyz;
					r0.xyz = _Color.xyz * r0.xyz + -unity_FogColor.xyz;
					r0.w = saturate(v1.w);
					o0.xyz = r0.www * r0.xyz + unity_FogColor.xyz;
					o0.w = _Color.w;
			}
			#elif defined(FOG_EXP2) && defined(LIGHTPROBE_SH)
			void frag(v2f i, out float4 o0 : SV_Target0)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					float4 v2 = 0;
					float4 v3 = 0;
					float4 v4 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xyz = i.TEXCOORD0;
					v1.w = i.TEXCOORD4;
					v2.xyzw = i.TEXCOORD1;
					v3.xyzw = i.TEXCOORD2;
					v4.xyz = i.TEXCOORD3;
					o0 = 0;
					float4 r0 = 0;
					r0.xy = v2.xy / v2.ww;
					r0.xyzw = _LightBuffer.Sample(sampler_LightBuffer, r0.xy).xyzw;
					r0.xyz = log2(r0.xyz);
					r0.xyz = -r0.xyz + v4.xyz;
					r0.xyz = _Color.xyz * r0.xyz + -unity_FogColor.xyz;
					r0.w = saturate(v1.w);
					o0.xyz = r0.www * r0.xyz + unity_FogColor.xyz;
					o0.w = _Color.w;
			}
			#elif defined(FOG_EXP2) && defined(UNITY_HDR_ON)
			void frag(v2f i, out float4 o0 : SV_Target0)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					float4 v2 = 0;
					float4 v3 = 0;
					float4 v4 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xyz = i.TEXCOORD0;
					v1.w = i.TEXCOORD4;
					v2.xyzw = i.TEXCOORD1;
					v3.xyzw = i.TEXCOORD2;
					v4.xyz = i.TEXCOORD3;
					o0 = 0;
					float4 r0 = 0;
					r0.xy = v2.xy / v2.ww;
					r0.xyzw = _LightBuffer.Sample(sampler_LightBuffer, r0.xy).xyzw;
					r0.xyz = r0.xyz + v4.xyz;
					r0.xyz = _Color.xyz * r0.xyz + -unity_FogColor.xyz;
					r0.w = saturate(v1.w);
					o0.xyz = r0.www * r0.xyz + unity_FogColor.xyz;
					o0.w = _Color.w;
			}
			#elif defined(LIGHTPROBE_SH) && defined(UNITY_HDR_ON)
			void frag(v2f i, out float4 o0 : SV_Target0)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					float4 v2 = 0;
					float4 v3 = 0;
					float4 v4 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xyz = i.TEXCOORD0;
					v2.xyzw = i.TEXCOORD1;
					v3.xyzw = i.TEXCOORD2;
					v4.xyz = i.TEXCOORD3;
					o0 = 0;
					float4 r0 = 0;
					r0.xy = v2.xy / v2.ww;
					r0.xyzw = _LightBuffer.Sample(sampler_LightBuffer, r0.xy).xyzw;
					r0.xyz = r0.xyz + v4.xyz;
					o0.xyz = r0.xyz * _Color.xyz;
					o0.w = _Color.w;
			}
			#elif defined(FOG_EXP2)
			void frag(v2f i, out float4 o0 : SV_Target0)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					float4 v2 = 0;
					float4 v3 = 0;
					float4 v4 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xyz = i.TEXCOORD0;
					v1.w = i.TEXCOORD4;
					v2.xyzw = i.TEXCOORD1;
					v3.xyzw = i.TEXCOORD2;
					v4.xyz = i.TEXCOORD3;
					o0 = 0;
					float4 r0 = 0;
					r0.xy = v2.xy / v2.ww;
					r0.xyzw = _LightBuffer.Sample(sampler_LightBuffer, r0.xy).xyzw;
					r0.xyz = log2(r0.xyz);
					r0.xyz = -r0.xyz + v4.xyz;
					r0.xyz = _Color.xyz * r0.xyz + -unity_FogColor.xyz;
					r0.w = saturate(v1.w);
					o0.xyz = r0.www * r0.xyz + unity_FogColor.xyz;
					o0.w = _Color.w;
			}
			#elif defined(LIGHTPROBE_SH)
			void frag(v2f i, out float4 o0 : SV_Target0)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					float4 v2 = 0;
					float4 v3 = 0;
					float4 v4 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xyz = i.TEXCOORD0;
					v2.xyzw = i.TEXCOORD1;
					v3.xyzw = i.TEXCOORD2;
					v4.xyz = i.TEXCOORD3;
					o0 = 0;
					float4 r0 = 0;
					r0.xy = v2.xy / v2.ww;
					r0.xyzw = _LightBuffer.Sample(sampler_LightBuffer, r0.xy).xyzw;
					r0.xyz = log2(r0.xyz);
					r0.xyz = -r0.xyz + v4.xyz;
					o0.xyz = r0.xyz * _Color.xyz;
					o0.w = _Color.w;
			}
			#elif defined(UNITY_HDR_ON)
			void frag(v2f i, out float4 o0 : SV_Target0)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					float4 v2 = 0;
					float4 v3 = 0;
					float4 v4 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xyz = i.TEXCOORD0;
					v2.xyzw = i.TEXCOORD1;
					v3.xyzw = i.TEXCOORD2;
					v4.xyz = i.TEXCOORD3;
					o0 = 0;
					float4 r0 = 0;
					r0.xy = v2.xy / v2.ww;
					r0.xyzw = _LightBuffer.Sample(sampler_LightBuffer, r0.xy).xyzw;
					r0.xyz = r0.xyz + v4.xyz;
					o0.xyz = r0.xyz * _Color.xyz;
					o0.w = _Color.w;
			}
			#else // 
			void frag(v2f i, out float4 o0 : SV_Target0)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					float4 v2 = 0;
					float4 v3 = 0;
					float4 v4 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xyz = i.TEXCOORD0;
					v2.xyzw = i.TEXCOORD1;
					v3.xyzw = i.TEXCOORD2;
					v4.xyz = i.TEXCOORD3;
					o0 = 0;
					float4 r0 = 0;
					r0.xy = v2.xy / v2.ww;
					r0.xyzw = _LightBuffer.Sample(sampler_LightBuffer, r0.xy).xyzw;
					r0.xyz = log2(r0.xyz);
					r0.xyz = -r0.xyz + v4.xyz;
					o0.xyz = r0.xyz * _Color.xyz;
					o0.w = _Color.w;
			}
			#endif
			ENDCG
		}
		Pass
		{
			Name "DEFERRED"
			Tags { "LightMode"="Deferred" }
			Blend SrcAlpha OneMinusSrcAlpha
			ZTest LEqual
			ZWrite On
			Cull Back
			CGPROGRAM
			#pragma vertex vert
			#pragma fragment frag
			#pragma target 4.0
			#pragma only_renderers d3d11
			#pragma multi_compile _ LIGHTPROBE_SH
			#pragma multi_compile _ UNITY_HDR_ON

			float4 _Color;

			#if defined(LIGHTPROBE_SH) && defined(UNITY_HDR_ON)
			struct appdata
			{
				float4 POSITION0 : POSITION0;
				float4 TANGENT0 : TANGENT0;
				float4 NORMAL0 : NORMAL0;
				float4 TEXCOORD0 : TEXCOORD0;
				float4 TEXCOORD1 : TEXCOORD1;
				float4 TEXCOORD2 : TEXCOORD2;
				float4 TEXCOORD3 : TEXCOORD3;
				float4 COLOR0 : COLOR0;
			};
			struct v2f
			{
				float4 SV_POSITION : SV_POSITION;
				float3 TEXCOORD0 : TEXCOORD0;
				float3 TEXCOORD1 : TEXCOORD1;
				float4 TEXCOORD2 : TEXCOORD2;
				float3 TEXCOORD3 : TEXCOORD3;
			};
			v2f vert(appdata i)
			{
					float4 v0 = i.POSITION0;
					float4 v1 = i.TANGENT0;
					float4 v2 = i.NORMAL0;
					float4 v3 = i.TEXCOORD0;
					float4 v4 = i.TEXCOORD1;
					float4 v5 = i.TEXCOORD2;
					float4 v6 = i.TEXCOORD3;
					float4 v7 = i.COLOR0;
					float4 o0 = 0;
					float4 o1 = 0;
					float4 o2 = 0;
					float4 o3 = 0;
					float4 o4 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r1.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					o2.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xyzw = r1.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[0].xyzw * r1.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[2].xyzw * r1.zzzz + r0.xyzw;
					o0.xyzw = transpose(unity_MatrixVP)[3].xyzw * r1.wwww + r0.xyzw;
					r0.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r0.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r0.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					o1.xyz = r0.xyz;
					o3.xyzw = (float4)0;
					r1.x = r0.y * r0.y;
					r1.x = r0.x * r0.x + -r1.x;
					r2.xyzw = r0.yzzx * r0.xyzz;
					r3.x = dot(unity_SHBr.xyzw, r2.xyzw);
					r3.y = dot(unity_SHBg.xyzw, r2.xyzw);
					r3.z = dot(unity_SHBb.xyzw, r2.xyzw);
					r1.xyz = unity_SHC.xyz * r1.xxx + r3.xyz;
					r0.w = 1.0;
					r2.x = dot(unity_SHAr.xyzw, r0.xyzw);
					r2.y = dot(unity_SHAg.xyzw, r0.xyzw);
					r2.z = dot(unity_SHAb.xyzw, r0.xyzw);
					r0.xyz = r1.xyz + r2.xyz;
					o4.xyz = max(r0.xyz, (float3)0);
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyz;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD2 = o3.xyzw;
					o.TEXCOORD3 = o4.xyz;
					return o;
			}
			#elif defined(LIGHTPROBE_SH)
			struct appdata
			{
				float4 POSITION0 : POSITION0;
				float4 TANGENT0 : TANGENT0;
				float4 NORMAL0 : NORMAL0;
				float4 TEXCOORD0 : TEXCOORD0;
				float4 TEXCOORD1 : TEXCOORD1;
				float4 TEXCOORD2 : TEXCOORD2;
				float4 TEXCOORD3 : TEXCOORD3;
				float4 COLOR0 : COLOR0;
			};
			struct v2f
			{
				float4 SV_POSITION : SV_POSITION;
				float3 TEXCOORD0 : TEXCOORD0;
				float3 TEXCOORD1 : TEXCOORD1;
				float4 TEXCOORD2 : TEXCOORD2;
				float3 TEXCOORD3 : TEXCOORD3;
			};
			v2f vert(appdata i)
			{
					float4 v0 = i.POSITION0;
					float4 v1 = i.TANGENT0;
					float4 v2 = i.NORMAL0;
					float4 v3 = i.TEXCOORD0;
					float4 v4 = i.TEXCOORD1;
					float4 v5 = i.TEXCOORD2;
					float4 v6 = i.TEXCOORD3;
					float4 v7 = i.COLOR0;
					float4 o0 = 0;
					float4 o1 = 0;
					float4 o2 = 0;
					float4 o3 = 0;
					float4 o4 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r1.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					o2.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xyzw = r1.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[0].xyzw * r1.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[2].xyzw * r1.zzzz + r0.xyzw;
					o0.xyzw = transpose(unity_MatrixVP)[3].xyzw * r1.wwww + r0.xyzw;
					r0.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r0.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r0.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					o1.xyz = r0.xyz;
					o3.xyzw = (float4)0;
					r1.x = r0.y * r0.y;
					r1.x = r0.x * r0.x + -r1.x;
					r2.xyzw = r0.yzzx * r0.xyzz;
					r3.x = dot(unity_SHBr.xyzw, r2.xyzw);
					r3.y = dot(unity_SHBg.xyzw, r2.xyzw);
					r3.z = dot(unity_SHBb.xyzw, r2.xyzw);
					r1.xyz = unity_SHC.xyz * r1.xxx + r3.xyz;
					r0.w = 1.0;
					r2.x = dot(unity_SHAr.xyzw, r0.xyzw);
					r2.y = dot(unity_SHAg.xyzw, r0.xyzw);
					r2.z = dot(unity_SHAb.xyzw, r0.xyzw);
					r0.xyz = r1.xyz + r2.xyz;
					o4.xyz = max(r0.xyz, (float3)0);
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyz;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD2 = o3.xyzw;
					o.TEXCOORD3 = o4.xyz;
					return o;
			}
			#elif defined(UNITY_HDR_ON)
			struct appdata
			{
				float4 POSITION0 : POSITION0;
				float4 TANGENT0 : TANGENT0;
				float4 NORMAL0 : NORMAL0;
				float4 TEXCOORD0 : TEXCOORD0;
				float4 TEXCOORD1 : TEXCOORD1;
				float4 TEXCOORD2 : TEXCOORD2;
				float4 TEXCOORD3 : TEXCOORD3;
				float4 COLOR0 : COLOR0;
			};
			struct v2f
			{
				float4 SV_POSITION : SV_POSITION;
				float3 TEXCOORD0 : TEXCOORD0;
				float3 TEXCOORD1 : TEXCOORD1;
				float4 TEXCOORD2 : TEXCOORD2;
			};
			v2f vert(appdata i)
			{
					float4 v0 = i.POSITION0;
					float4 v1 = i.TANGENT0;
					float4 v2 = i.NORMAL0;
					float4 v3 = i.TEXCOORD0;
					float4 v4 = i.TEXCOORD1;
					float4 v5 = i.TEXCOORD2;
					float4 v6 = i.TEXCOORD3;
					float4 v7 = i.COLOR0;
					float4 o0 = 0;
					float4 o1 = 0;
					float4 o2 = 0;
					float4 o3 = 0;
					float4 r0 = 0, r1 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r1.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					o2.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xyzw = r1.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[0].xyzw * r1.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[2].xyzw * r1.zzzz + r0.xyzw;
					o0.xyzw = transpose(unity_MatrixVP)[3].xyzw * r1.wwww + r0.xyzw;
					r0.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r0.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r0.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					o1.xyz = r0.www * r0.xyz;
					o3.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyz;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD2 = o3.xyzw;
					return o;
			}
			#else // 
			struct appdata
			{
				float4 POSITION0 : POSITION0;
				float4 TANGENT0 : TANGENT0;
				float4 NORMAL0 : NORMAL0;
				float4 TEXCOORD0 : TEXCOORD0;
				float4 TEXCOORD1 : TEXCOORD1;
				float4 TEXCOORD2 : TEXCOORD2;
				float4 TEXCOORD3 : TEXCOORD3;
				float4 COLOR0 : COLOR0;
			};
			struct v2f
			{
				float4 SV_POSITION : SV_POSITION;
				float3 TEXCOORD0 : TEXCOORD0;
				float3 TEXCOORD1 : TEXCOORD1;
				float4 TEXCOORD2 : TEXCOORD2;
			};
			v2f vert(appdata i)
			{
					float4 v0 = i.POSITION0;
					float4 v1 = i.TANGENT0;
					float4 v2 = i.NORMAL0;
					float4 v3 = i.TEXCOORD0;
					float4 v4 = i.TEXCOORD1;
					float4 v5 = i.TEXCOORD2;
					float4 v6 = i.TEXCOORD3;
					float4 v7 = i.COLOR0;
					float4 o0 = 0;
					float4 o1 = 0;
					float4 o2 = 0;
					float4 o3 = 0;
					float4 r0 = 0, r1 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r1.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					o2.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xyzw = r1.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[0].xyzw * r1.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[2].xyzw * r1.zzzz + r0.xyzw;
					o0.xyzw = transpose(unity_MatrixVP)[3].xyzw * r1.wwww + r0.xyzw;
					r0.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r0.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r0.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					o1.xyz = r0.www * r0.xyz;
					o3.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyz;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD2 = o3.xyzw;
					return o;
			}
			#endif

			#if defined(LIGHTPROBE_SH) && defined(UNITY_HDR_ON)
			void frag(v2f i, out float4 o0 : SV_Target0, out float4 o1 : SV_Target1, out float4 o2 : SV_Target2, out float4 o3 : SV_Target3)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					float4 v2 = 0;
					float4 v3 = 0;
					float4 v4 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xyz = i.TEXCOORD0;
					v2.xyz = i.TEXCOORD1;
					v3.xyzw = i.TEXCOORD2;
					v4.xyz = i.TEXCOORD3;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					o0.xyz = _Color.xyz;
					o0.w = 1.0;
					o1.xyzw = (float4)0;
					o2.xyz = v1.xyz * (float3)0.5 + (float3)0.5;
					o2.w = 1.0;
					o3.xyz = v4.xyz * _Color.xyz;
					o3.w = 1.0;
			}
			#elif defined(LIGHTPROBE_SH)
			void frag(v2f i, out float4 o0 : SV_Target0, out float4 o1 : SV_Target1, out float4 o2 : SV_Target2, out float4 o3 : SV_Target3)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					float4 v2 = 0;
					float4 v3 = 0;
					float4 v4 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xyz = i.TEXCOORD0;
					v2.xyz = i.TEXCOORD1;
					v3.xyzw = i.TEXCOORD2;
					v4.xyz = i.TEXCOORD3;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0;
					o0.xyz = _Color.xyz;
					o0.w = 1.0;
					o1.xyzw = (float4)0;
					o2.xyz = v1.xyz * (float3)0.5 + (float3)0.5;
					o2.w = 1.0;
					r0.xyz = v4.xyz * _Color.xyz;
					o3.xyz = exp2(-r0.xyz);
					o3.w = 1.0;
			}
			#elif defined(UNITY_HDR_ON)
			void frag(v2f i, out float4 o0 : SV_Target0, out float4 o1 : SV_Target1, out float4 o2 : SV_Target2, out float4 o3 : SV_Target3)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					float4 v2 = 0;
					float4 v3 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xyz = i.TEXCOORD0;
					v2.xyz = i.TEXCOORD1;
					v3.xyzw = i.TEXCOORD2;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					o0.xyz = _Color.xyz;
					o0.w = 1.0;
					o1.xyzw = (float4)0;
					o2.xyz = v1.xyz * (float3)0.5 + (float3)0.5;
					o2.w = 1.0;
					o3.xyzw = float4(0, 0, 0, 1.0);
			}
			#else // 
			void frag(v2f i, out float4 o0 : SV_Target0, out float4 o1 : SV_Target1, out float4 o2 : SV_Target2, out float4 o3 : SV_Target3)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					float4 v2 = 0;
					float4 v3 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xyz = i.TEXCOORD0;
					v2.xyz = i.TEXCOORD1;
					v3.xyzw = i.TEXCOORD2;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					o0.xyz = _Color.xyz;
					o0.w = 1.0;
					o1.xyzw = (float4)0;
					o2.xyz = v1.xyz * (float3)0.5 + (float3)0.5;
					o2.w = 1.0;
					o3.xyzw = (float4)1.0;
			}
			#endif
			ENDCG
		}
	}
	Fallback "Transparent/VertexLit"
}
