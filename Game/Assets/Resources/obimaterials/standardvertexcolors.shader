// Reconstructed from the original D3D11 bytecode in the Unity 2018 build of the game.
Shader "Standard (Vertex Colors)"
{
	Properties
	{
		_Color ("Color", Color) = (1,1,1,1)
		_MainTex ("Albedo (RGB)", 2D) = "white" {}
		_Glossiness ("Smoothness", Range(0, 1)) = 0.5
		_Metallic ("Metallic", Range(0, 1)) = 0
	}
	SubShader
	{
		Tags { "RenderType"="Opaque" }
		LOD 200
		Pass
		{
			Name "FORWARD"
			Tags { "LightMode"="ForwardBase" "SHADOWSUPPORT"="true" }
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

			float4 _MainTex_ST;
			Texture2D _MainTex; SamplerState sampler_MainTex;
			Texture2D _ShadowMapTexture; SamplerState sampler_ShadowMapTexture;
			float4 _Color;
			float _Glossiness;
			float4 _LightColor0;
			float _Metallic;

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
				float2 TEXCOORD0 : TEXCOORD0;
				float TEXCOORD4 : TEXCOORD4;
				float3 TEXCOORD1 : TEXCOORD1;
				float3 TEXCOORD2 : TEXCOORD2;
				float4 COLOR0 : COLOR0;
				float3 TEXCOORD3 : TEXCOORD3;
				float4 TEXCOORD5 : TEXCOORD5;
				float4 TEXCOORD6 : TEXCOORD6;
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
					float4 o6 = 0;
					float4 o7 = 0;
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
					o1.z = r1.z;
					o6.zw = r1.zw;
					o1.xy = v3.xy * _MainTex_ST.xy + _MainTex_ST.zw;
					r2.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r2.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r2.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r0.w = dot(r2.xyz, r2.xyz);
					r0.w = rsqrt(r0.w);
					r2.xyz = r0.www * r2.xyz;
					o2.xyz = r2.xyz;
					o3.xyz = r0.xyz;
					o4.xyzw = v7.xyzw;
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
					o5.xyz = r0.xyz + r2.xyz;
					r0.x = r1.y * _ProjectionParams.x;
					r1.xz = r1.xw * (float2)0.5;
					r1.w = r0.x * 0.5;
					o6.xy = r1.zz + r1.xw;
					o7.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xy;
					o.TEXCOORD4 = o1.z;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD2 = o3.xyz;
					o.COLOR0 = o4.xyzw;
					o.TEXCOORD3 = o5.xyz;
					o.TEXCOORD5 = o6.xyzw;
					o.TEXCOORD6 = o7.xyzw;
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
				float2 TEXCOORD0 : TEXCOORD0;
				float TEXCOORD4 : TEXCOORD4;
				float3 TEXCOORD1 : TEXCOORD1;
				float3 TEXCOORD2 : TEXCOORD2;
				float4 COLOR0 : COLOR0;
				float3 TEXCOORD3 : TEXCOORD3;
				float4 TEXCOORD5 : TEXCOORD5;
				float4 TEXCOORD6 : TEXCOORD6;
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
					float4 o6 = 0;
					float4 o7 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r1.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					o3.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xyzw = r1.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[0].xyzw * r1.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[2].xyzw * r1.zzzz + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[3].xyzw * r1.wwww + r0.xyzw;
					o0.xyzw = r0.xyzw;
					o1.z = r0.z;
					o6.zw = r0.zw;
					o1.xy = v3.xy * _MainTex_ST.xy + _MainTex_ST.zw;
					r1.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r1.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r1.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r0.z = dot(r1.xyz, r1.xyz);
					r0.z = rsqrt(r0.z);
					r1.xyz = r0.zzz * r1.xyz;
					o2.xyz = r1.xyz;
					o4.xyzw = v7.xyzw;
					r0.z = r1.y * r1.y;
					r0.z = r1.x * r1.x + -r0.z;
					r1.xyzw = r1.yzzx * r1.xyzz;
					r2.x = dot(unity_SHBr.xyzw, r1.xyzw);
					r2.y = dot(unity_SHBg.xyzw, r1.xyzw);
					r2.z = dot(unity_SHBb.xyzw, r1.xyzw);
					o5.xyz = unity_SHC.xyz * r0.zzz + r2.xyz;
					r0.y = r0.y * _ProjectionParams.x;
					r0.xz = r0.xw * (float2)0.5;
					r0.w = r0.y * 0.5;
					o6.xy = r0.zz + r0.xw;
					o7.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xy;
					o.TEXCOORD4 = o1.z;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD2 = o3.xyz;
					o.COLOR0 = o4.xyzw;
					o.TEXCOORD3 = o5.xyz;
					o.TEXCOORD5 = o6.xyzw;
					o.TEXCOORD6 = o7.xyzw;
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
				float2 TEXCOORD0 : TEXCOORD0;
				float TEXCOORD4 : TEXCOORD4;
				float3 TEXCOORD1 : TEXCOORD1;
				float3 TEXCOORD2 : TEXCOORD2;
				float4 COLOR0 : COLOR0;
				float3 TEXCOORD3 : TEXCOORD3;
				float4 TEXCOORD5 : TEXCOORD5;
				float4 TEXCOORD6 : TEXCOORD6;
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
					float4 o6 = 0;
					float4 o7 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0;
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
					o1.z = r1.z;
					o1.xy = v3.xy * _MainTex_ST.xy + _MainTex_ST.zw;
					r1.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r1.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r1.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r0.w = dot(r1.xyz, r1.xyz);
					r0.w = rsqrt(r0.w);
					r1.xyz = r0.www * r1.xyz;
					o2.xyz = r1.xyz;
					o3.xyz = r0.xyz;
					o4.xyzw = v7.xyzw;
					r2.xyzw = -r0.xxxx + unity_4LightPosX0.xyzw;
					r3.xyzw = -r0.yyyy + unity_4LightPosY0.xyzw;
					r0.xyzw = -r0.zzzz + unity_4LightPosZ0.xyzw;
					r4.xyzw = r1.yyyy * r3.xyzw;
					r3.xyzw = r3.xyzw * r3.xyzw;
					r3.xyzw = r2.xyzw * r2.xyzw + r3.xyzw;
					r2.xyzw = r2.xyzw * r1.xxxx + r4.xyzw;
					r2.xyzw = r0.xyzw * r1.zzzz + r2.xyzw;
					r0.xyzw = r0.xyzw * r0.xyzw + r3.xyzw;
					r0.xyzw = max(r0.xyzw, (float4)1e-06);
					r3.xyzw = rsqrt(r0.xyzw);
					r0.xyzw = r0.xyzw * unity_4LightAtten0.xyzw + (float4)1.0;
					r0.xyzw = (float4)1.0 / r0.xyzw;
					r2.xyzw = r2.xyzw * r3.xyzw;
					r2.xyzw = max(r2.xyzw, (float4)0);
					r0.xyzw = r0.xyzw * r2.xyzw;
					r2.xyz = r0.yyy * unity_LightColor[1].xyz;
					r2.xyz = unity_LightColor[0].xyz * r0.xxx + r2.xyz;
					r0.xyz = unity_LightColor[2].xyz * r0.zzz + r2.xyz;
					r0.xyz = unity_LightColor[3].xyz * r0.www + r0.xyz;
					r0.w = r1.y * r1.y;
					r0.w = r1.x * r1.x + -r0.w;
					r1.xyzw = r1.yzzx * r1.xyzz;
					r2.x = dot(unity_SHBr.xyzw, r1.xyzw);
					r2.y = dot(unity_SHBg.xyzw, r1.xyzw);
					r2.z = dot(unity_SHBb.xyzw, r1.xyzw);
					r1.xyz = unity_SHC.xyz * r0.www + r2.xyz;
					o5.xyz = r0.xyz + r1.xyz;
					o6.xyzw = (float4)0;
					o7.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xy;
					o.TEXCOORD4 = o1.z;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD2 = o3.xyz;
					o.COLOR0 = o4.xyzw;
					o.TEXCOORD3 = o5.xyz;
					o.TEXCOORD5 = o6.xyzw;
					o.TEXCOORD6 = o7.xyzw;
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
				float2 TEXCOORD0 : TEXCOORD0;
				float TEXCOORD4 : TEXCOORD4;
				float3 TEXCOORD1 : TEXCOORD1;
				float3 TEXCOORD2 : TEXCOORD2;
				float4 COLOR0 : COLOR0;
				float4 TEXCOORD5 : TEXCOORD5;
				float4 TEXCOORD6 : TEXCOORD6;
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
					float4 o6 = 0;
					float4 r0 = 0, r1 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r1.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					o3.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xyzw = r1.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[0].xyzw * r1.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[2].xyzw * r1.zzzz + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[3].xyzw * r1.wwww + r0.xyzw;
					o0.xyzw = r0.xyzw;
					o1.z = r0.z;
					o5.zw = r0.zw;
					o1.xy = v3.xy * _MainTex_ST.xy + _MainTex_ST.zw;
					r1.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r1.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r1.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r0.z = dot(r1.xyz, r1.xyz);
					r0.z = rsqrt(r0.z);
					o2.xyz = r0.zzz * r1.xyz;
					o4.xyzw = v7.xyzw;
					r0.y = r0.y * _ProjectionParams.x;
					r0.xz = r0.xw * (float2)0.5;
					r0.w = r0.y * 0.5;
					o5.xy = r0.zz + r0.xw;
					o6.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xy;
					o.TEXCOORD4 = o1.z;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD2 = o3.xyz;
					o.COLOR0 = o4.xyzw;
					o.TEXCOORD5 = o5.xyzw;
					o.TEXCOORD6 = o6.xyzw;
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
				float2 TEXCOORD0 : TEXCOORD0;
				float3 TEXCOORD1 : TEXCOORD1;
				float3 TEXCOORD2 : TEXCOORD2;
				float4 COLOR0 : COLOR0;
				float3 TEXCOORD3 : TEXCOORD3;
				float4 TEXCOORD5 : TEXCOORD5;
				float4 TEXCOORD6 : TEXCOORD6;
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
					float4 o6 = 0;
					float4 o7 = 0;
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
					o1.xy = v3.xy * _MainTex_ST.xy + _MainTex_ST.zw;
					r2.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r2.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r2.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r0.w = dot(r2.xyz, r2.xyz);
					r0.w = rsqrt(r0.w);
					r2.xyz = r0.www * r2.xyz;
					o2.xyz = r2.xyz;
					o3.xyz = r0.xyz;
					o4.xyzw = v7.xyzw;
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
					o5.xyz = r0.xyz + r2.xyz;
					r0.x = r1.y * _ProjectionParams.x;
					r0.w = r0.x * 0.5;
					r0.xz = r1.xw * (float2)0.5;
					o6.zw = r1.zw;
					o6.xy = r0.zz + r0.xw;
					o7.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xy;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD2 = o3.xyz;
					o.COLOR0 = o4.xyzw;
					o.TEXCOORD3 = o5.xyz;
					o.TEXCOORD5 = o6.xyzw;
					o.TEXCOORD6 = o7.xyzw;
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
				float2 TEXCOORD0 : TEXCOORD0;
				float TEXCOORD4 : TEXCOORD4;
				float3 TEXCOORD1 : TEXCOORD1;
				float3 TEXCOORD2 : TEXCOORD2;
				float4 COLOR0 : COLOR0;
				float3 TEXCOORD3 : TEXCOORD3;
				float4 TEXCOORD5 : TEXCOORD5;
				float4 TEXCOORD6 : TEXCOORD6;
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
					float4 o6 = 0;
					float4 o7 = 0;
					float4 r0 = 0, r1 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r1.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					o3.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xyzw = r1.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[0].xyzw * r1.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[2].xyzw * r1.zzzz + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[3].xyzw * r1.wwww + r0.xyzw;
					o0.xyzw = r0.xyzw;
					o1.z = r0.z;
					o1.xy = v3.xy * _MainTex_ST.xy + _MainTex_ST.zw;
					r0.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r0.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r0.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					o2.xyz = r0.xyz;
					o4.xyzw = v7.xyzw;
					r0.w = r0.y * r0.y;
					r0.w = r0.x * r0.x + -r0.w;
					r1.xyzw = r0.yzzx * r0.xyzz;
					r0.x = dot(unity_SHBr.xyzw, r1.xyzw);
					r0.y = dot(unity_SHBg.xyzw, r1.xyzw);
					r0.z = dot(unity_SHBb.xyzw, r1.xyzw);
					o5.xyz = unity_SHC.xyz * r0.www + r0.xyz;
					o6.xyzw = (float4)0;
					o7.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xy;
					o.TEXCOORD4 = o1.z;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD2 = o3.xyz;
					o.COLOR0 = o4.xyzw;
					o.TEXCOORD3 = o5.xyz;
					o.TEXCOORD5 = o6.xyzw;
					o.TEXCOORD6 = o7.xyzw;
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
				float2 TEXCOORD0 : TEXCOORD0;
				float TEXCOORD4 : TEXCOORD4;
				float3 TEXCOORD1 : TEXCOORD1;
				float3 TEXCOORD2 : TEXCOORD2;
				float4 COLOR0 : COLOR0;
				float4 TEXCOORD5 : TEXCOORD5;
				float4 TEXCOORD6 : TEXCOORD6;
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
					float4 o6 = 0;
					float4 r0 = 0, r1 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r1.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					o3.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xyzw = r1.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[0].xyzw * r1.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[2].xyzw * r1.zzzz + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[3].xyzw * r1.wwww + r0.xyzw;
					o0.xyzw = r0.xyzw;
					o1.z = r0.z;
					o5.zw = r0.zw;
					o1.xy = v3.xy * _MainTex_ST.xy + _MainTex_ST.zw;
					r1.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r1.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r1.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r0.z = dot(r1.xyz, r1.xyz);
					r0.z = rsqrt(r0.z);
					o2.xyz = r0.zzz * r1.xyz;
					o4.xyzw = v7.xyzw;
					r0.y = r0.y * _ProjectionParams.x;
					r0.xz = r0.xw * (float2)0.5;
					r0.w = r0.y * 0.5;
					o5.xy = r0.zz + r0.xw;
					o6.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xy;
					o.TEXCOORD4 = o1.z;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD2 = o3.xyz;
					o.COLOR0 = o4.xyzw;
					o.TEXCOORD5 = o5.xyzw;
					o.TEXCOORD6 = o6.xyzw;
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
				float2 TEXCOORD0 : TEXCOORD0;
				float TEXCOORD4 : TEXCOORD4;
				float3 TEXCOORD1 : TEXCOORD1;
				float3 TEXCOORD2 : TEXCOORD2;
				float4 COLOR0 : COLOR0;
				float4 TEXCOORD5 : TEXCOORD5;
				float4 TEXCOORD6 : TEXCOORD6;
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
					float4 o6 = 0;
					float4 r0 = 0, r1 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r1.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					o3.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xyzw = r1.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[0].xyzw * r1.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[2].xyzw * r1.zzzz + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[3].xyzw * r1.wwww + r0.xyzw;
					o0.xyzw = r0.xyzw;
					o1.z = r0.z;
					o1.xy = v3.xy * _MainTex_ST.xy + _MainTex_ST.zw;
					r0.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r0.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r0.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					o2.xyz = r0.www * r0.xyz;
					o4.xyzw = v7.xyzw;
					o5.xyzw = (float4)0;
					o6.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xy;
					o.TEXCOORD4 = o1.z;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD2 = o3.xyz;
					o.COLOR0 = o4.xyzw;
					o.TEXCOORD5 = o5.xyzw;
					o.TEXCOORD6 = o6.xyzw;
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
				float2 TEXCOORD0 : TEXCOORD0;
				float3 TEXCOORD1 : TEXCOORD1;
				float3 TEXCOORD2 : TEXCOORD2;
				float4 COLOR0 : COLOR0;
				float3 TEXCOORD3 : TEXCOORD3;
				float4 TEXCOORD5 : TEXCOORD5;
				float4 TEXCOORD6 : TEXCOORD6;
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
					float4 o6 = 0;
					float4 o7 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r1.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					o3.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xyzw = r1.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[0].xyzw * r1.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[2].xyzw * r1.zzzz + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[3].xyzw * r1.wwww + r0.xyzw;
					o0.xyzw = r0.xyzw;
					o1.xy = v3.xy * _MainTex_ST.xy + _MainTex_ST.zw;
					r1.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r1.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r1.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r1.w = dot(r1.xyz, r1.xyz);
					r1.w = rsqrt(r1.w);
					r1.xyz = r1.www * r1.xyz;
					o2.xyz = r1.xyz;
					o4.xyzw = v7.xyzw;
					r1.w = r1.y * r1.y;
					r1.w = r1.x * r1.x + -r1.w;
					r2.xyzw = r1.yzzx * r1.xyzz;
					r1.x = dot(unity_SHBr.xyzw, r2.xyzw);
					r1.y = dot(unity_SHBg.xyzw, r2.xyzw);
					r1.z = dot(unity_SHBb.xyzw, r2.xyzw);
					o5.xyz = unity_SHC.xyz * r1.www + r1.xyz;
					r0.y = r0.y * _ProjectionParams.x;
					r1.xzw = r0.xwy * (float3)0.5;
					o6.zw = r0.zw;
					o6.xy = r1.zz + r1.xw;
					o7.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xy;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD2 = o3.xyz;
					o.COLOR0 = o4.xyzw;
					o.TEXCOORD3 = o5.xyz;
					o.TEXCOORD5 = o6.xyzw;
					o.TEXCOORD6 = o7.xyzw;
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
				float2 TEXCOORD0 : TEXCOORD0;
				float3 TEXCOORD1 : TEXCOORD1;
				float3 TEXCOORD2 : TEXCOORD2;
				float4 COLOR0 : COLOR0;
				float3 TEXCOORD3 : TEXCOORD3;
				float4 TEXCOORD5 : TEXCOORD5;
				float4 TEXCOORD6 : TEXCOORD6;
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
					float4 o6 = 0;
					float4 o7 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r1.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					r0.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r2.xyzw = r1.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r2.xyzw = transpose(unity_MatrixVP)[0].xyzw * r1.xxxx + r2.xyzw;
					r2.xyzw = transpose(unity_MatrixVP)[2].xyzw * r1.zzzz + r2.xyzw;
					o0.xyzw = transpose(unity_MatrixVP)[3].xyzw * r1.wwww + r2.xyzw;
					o1.xy = v3.xy * _MainTex_ST.xy + _MainTex_ST.zw;
					r1.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r1.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r1.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r0.w = dot(r1.xyz, r1.xyz);
					r0.w = rsqrt(r0.w);
					r1.xyz = r0.www * r1.xyz;
					o2.xyz = r1.xyz;
					o3.xyz = r0.xyz;
					o4.xyzw = v7.xyzw;
					r2.xyzw = -r0.xxxx + unity_4LightPosX0.xyzw;
					r3.xyzw = -r0.yyyy + unity_4LightPosY0.xyzw;
					r0.xyzw = -r0.zzzz + unity_4LightPosZ0.xyzw;
					r4.xyzw = r1.yyyy * r3.xyzw;
					r3.xyzw = r3.xyzw * r3.xyzw;
					r3.xyzw = r2.xyzw * r2.xyzw + r3.xyzw;
					r2.xyzw = r2.xyzw * r1.xxxx + r4.xyzw;
					r2.xyzw = r0.xyzw * r1.zzzz + r2.xyzw;
					r0.xyzw = r0.xyzw * r0.xyzw + r3.xyzw;
					r0.xyzw = max(r0.xyzw, (float4)1e-06);
					r3.xyzw = rsqrt(r0.xyzw);
					r0.xyzw = r0.xyzw * unity_4LightAtten0.xyzw + (float4)1.0;
					r0.xyzw = (float4)1.0 / r0.xyzw;
					r2.xyzw = r2.xyzw * r3.xyzw;
					r2.xyzw = max(r2.xyzw, (float4)0);
					r0.xyzw = r0.xyzw * r2.xyzw;
					r2.xyz = r0.yyy * unity_LightColor[1].xyz;
					r2.xyz = unity_LightColor[0].xyz * r0.xxx + r2.xyz;
					r0.xyz = unity_LightColor[2].xyz * r0.zzz + r2.xyz;
					r0.xyz = unity_LightColor[3].xyz * r0.www + r0.xyz;
					r0.w = r1.y * r1.y;
					r0.w = r1.x * r1.x + -r0.w;
					r1.xyzw = r1.yzzx * r1.xyzz;
					r2.x = dot(unity_SHBr.xyzw, r1.xyzw);
					r2.y = dot(unity_SHBg.xyzw, r1.xyzw);
					r2.z = dot(unity_SHBb.xyzw, r1.xyzw);
					r1.xyz = unity_SHC.xyz * r0.www + r2.xyz;
					o5.xyz = r0.xyz + r1.xyz;
					o6.xyzw = (float4)0;
					o7.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xy;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD2 = o3.xyz;
					o.COLOR0 = o4.xyzw;
					o.TEXCOORD3 = o5.xyz;
					o.TEXCOORD5 = o6.xyzw;
					o.TEXCOORD6 = o7.xyzw;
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
				float2 TEXCOORD0 : TEXCOORD0;
				float3 TEXCOORD1 : TEXCOORD1;
				float3 TEXCOORD2 : TEXCOORD2;
				float4 COLOR0 : COLOR0;
				float4 TEXCOORD5 : TEXCOORD5;
				float4 TEXCOORD6 : TEXCOORD6;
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
					float4 o6 = 0;
					float4 r0 = 0, r1 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r1.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					o3.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xyzw = r1.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[0].xyzw * r1.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[2].xyzw * r1.zzzz + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[3].xyzw * r1.wwww + r0.xyzw;
					o0.xyzw = r0.xyzw;
					o1.xy = v3.xy * _MainTex_ST.xy + _MainTex_ST.zw;
					r1.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r1.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r1.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r1.w = dot(r1.xyz, r1.xyz);
					r1.w = rsqrt(r1.w);
					o2.xyz = r1.www * r1.xyz;
					o4.xyzw = v7.xyzw;
					r0.y = r0.y * _ProjectionParams.x;
					r1.xzw = r0.xwy * (float3)0.5;
					o5.zw = r0.zw;
					o5.xy = r1.zz + r1.xw;
					o6.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xy;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD2 = o3.xyz;
					o.COLOR0 = o4.xyzw;
					o.TEXCOORD5 = o5.xyzw;
					o.TEXCOORD6 = o6.xyzw;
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
				float2 TEXCOORD0 : TEXCOORD0;
				float TEXCOORD4 : TEXCOORD4;
				float3 TEXCOORD1 : TEXCOORD1;
				float3 TEXCOORD2 : TEXCOORD2;
				float4 COLOR0 : COLOR0;
				float4 TEXCOORD5 : TEXCOORD5;
				float4 TEXCOORD6 : TEXCOORD6;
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
					float4 o6 = 0;
					float4 r0 = 0, r1 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r1.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					o3.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xyzw = r1.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[0].xyzw * r1.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[2].xyzw * r1.zzzz + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[3].xyzw * r1.wwww + r0.xyzw;
					o0.xyzw = r0.xyzw;
					o1.z = r0.z;
					o1.xy = v3.xy * _MainTex_ST.xy + _MainTex_ST.zw;
					r0.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r0.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r0.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					o2.xyz = r0.www * r0.xyz;
					o4.xyzw = v7.xyzw;
					o5.xyzw = (float4)0;
					o6.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xy;
					o.TEXCOORD4 = o1.z;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD2 = o3.xyz;
					o.COLOR0 = o4.xyzw;
					o.TEXCOORD5 = o5.xyzw;
					o.TEXCOORD6 = o6.xyzw;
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
				float2 TEXCOORD0 : TEXCOORD0;
				float3 TEXCOORD1 : TEXCOORD1;
				float3 TEXCOORD2 : TEXCOORD2;
				float4 COLOR0 : COLOR0;
				float3 TEXCOORD3 : TEXCOORD3;
				float4 TEXCOORD5 : TEXCOORD5;
				float4 TEXCOORD6 : TEXCOORD6;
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
					float4 o6 = 0;
					float4 o7 = 0;
					float4 r0 = 0, r1 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r1.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					o3.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xyzw = r1.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[0].xyzw * r1.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[2].xyzw * r1.zzzz + r0.xyzw;
					o0.xyzw = transpose(unity_MatrixVP)[3].xyzw * r1.wwww + r0.xyzw;
					o1.xy = v3.xy * _MainTex_ST.xy + _MainTex_ST.zw;
					r0.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r0.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r0.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					o2.xyz = r0.xyz;
					o4.xyzw = v7.xyzw;
					r0.w = r0.y * r0.y;
					r0.w = r0.x * r0.x + -r0.w;
					r1.xyzw = r0.yzzx * r0.xyzz;
					r0.x = dot(unity_SHBr.xyzw, r1.xyzw);
					r0.y = dot(unity_SHBg.xyzw, r1.xyzw);
					r0.z = dot(unity_SHBb.xyzw, r1.xyzw);
					o5.xyz = unity_SHC.xyz * r0.www + r0.xyz;
					o6.xyzw = (float4)0;
					o7.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xy;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD2 = o3.xyz;
					o.COLOR0 = o4.xyzw;
					o.TEXCOORD3 = o5.xyz;
					o.TEXCOORD5 = o6.xyzw;
					o.TEXCOORD6 = o7.xyzw;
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
				float2 TEXCOORD0 : TEXCOORD0;
				float3 TEXCOORD1 : TEXCOORD1;
				float3 TEXCOORD2 : TEXCOORD2;
				float4 COLOR0 : COLOR0;
				float4 TEXCOORD5 : TEXCOORD5;
				float4 TEXCOORD6 : TEXCOORD6;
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
					float4 o6 = 0;
					float4 r0 = 0, r1 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r1.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					o3.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xyzw = r1.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[0].xyzw * r1.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[2].xyzw * r1.zzzz + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[3].xyzw * r1.wwww + r0.xyzw;
					o0.xyzw = r0.xyzw;
					o1.xy = v3.xy * _MainTex_ST.xy + _MainTex_ST.zw;
					r1.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r1.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r1.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r1.w = dot(r1.xyz, r1.xyz);
					r1.w = rsqrt(r1.w);
					o2.xyz = r1.www * r1.xyz;
					o4.xyzw = v7.xyzw;
					r0.y = r0.y * _ProjectionParams.x;
					r1.xzw = r0.xwy * (float3)0.5;
					o5.zw = r0.zw;
					o5.xy = r1.zz + r1.xw;
					o6.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xy;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD2 = o3.xyz;
					o.COLOR0 = o4.xyzw;
					o.TEXCOORD5 = o5.xyzw;
					o.TEXCOORD6 = o6.xyzw;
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
				float2 TEXCOORD0 : TEXCOORD0;
				float3 TEXCOORD1 : TEXCOORD1;
				float3 TEXCOORD2 : TEXCOORD2;
				float4 COLOR0 : COLOR0;
				float4 TEXCOORD5 : TEXCOORD5;
				float4 TEXCOORD6 : TEXCOORD6;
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
					float4 o6 = 0;
					float4 r0 = 0, r1 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r1.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					o3.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xyzw = r1.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[0].xyzw * r1.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[2].xyzw * r1.zzzz + r0.xyzw;
					o0.xyzw = transpose(unity_MatrixVP)[3].xyzw * r1.wwww + r0.xyzw;
					o1.xy = v3.xy * _MainTex_ST.xy + _MainTex_ST.zw;
					r0.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r0.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r0.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					o2.xyz = r0.www * r0.xyz;
					o4.xyzw = v7.xyzw;
					o5.xyzw = (float4)0;
					o6.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xy;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD2 = o3.xyz;
					o.COLOR0 = o4.xyzw;
					o.TEXCOORD5 = o5.xyzw;
					o.TEXCOORD6 = o6.xyzw;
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
				float2 TEXCOORD0 : TEXCOORD0;
				float3 TEXCOORD1 : TEXCOORD1;
				float3 TEXCOORD2 : TEXCOORD2;
				float4 COLOR0 : COLOR0;
				float4 TEXCOORD5 : TEXCOORD5;
				float4 TEXCOORD6 : TEXCOORD6;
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
					float4 o6 = 0;
					float4 r0 = 0, r1 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r1.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					o3.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xyzw = r1.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[0].xyzw * r1.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[2].xyzw * r1.zzzz + r0.xyzw;
					o0.xyzw = transpose(unity_MatrixVP)[3].xyzw * r1.wwww + r0.xyzw;
					o1.xy = v3.xy * _MainTex_ST.xy + _MainTex_ST.zw;
					r0.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r0.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r0.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					o2.xyz = r0.www * r0.xyz;
					o4.xyzw = v7.xyzw;
					o5.xyzw = (float4)0;
					o6.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xy;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD2 = o3.xyz;
					o.COLOR0 = o4.xyzw;
					o.TEXCOORD5 = o5.xyzw;
					o.TEXCOORD6 = o6.xyzw;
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
					float4 v6 = 0;
					float4 v7 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xy = i.TEXCOORD0;
					v1.z = i.TEXCOORD4;
					v2.xyz = i.TEXCOORD1;
					v3.xyz = i.TEXCOORD2;
					v4.xyzw = i.COLOR0;
					v5.xyz = i.TEXCOORD3;
					v6.xyzw = i.TEXCOORD5;
					v7.xyzw = i.TEXCOORD6;
					o0 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0, r7 = 0, r8 = 0, r9 = 0, r10 = 0, r11 = 0, r12 = 0;
					r0.xyz = -v3.xyz + _WorldSpaceCameraPos.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r1.xyz = r0.www * r0.xyz;
					r2.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
					r2.xyz = r2.xyz * _Color.xyz;
					r3.xyz = r2.xyz * v4.xyz;
					r4.x = transpose(unity_MatrixV)[0].z;
					r4.y = transpose(unity_MatrixV)[1].z;
					r4.z = transpose(unity_MatrixV)[2].z;
					r1.w = dot(r0.xyz, r4.xyz);
					r4.xyz = v3.xyz + -unity_ShadowFadeCenterAndType.xyz;
					r2.w = dot(r4.xyz, r4.xyz);
					r2.w = sqrt(r2.w);
					r2.w = -r1.w + r2.w;
					r1.w = unity_ShadowFadeCenterAndType.w * r2.w + r1.w;
					r1.w = saturate(r1.w * _LightShadowData.z + _LightShadowData.w);
					r2.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r2.w) != 0u)
					{
						r3.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r4.xyz = v3.yyy * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r4.xyz = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v3.xxx + r4.xyz;
						r4.xyz = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v3.zzz + r4.xyz;
						r4.xyz = r4.xyz + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r4.xyz = (asuint(r3.www) != 0u) ? r4.xyz : v3.xyz;
						r4.xyz = r4.xyz + -unity_ProbeVolumeMin.xyz;
						r4.yzw = r4.xyz * unity_ProbeVolumeSizeInv.xyz;
						r3.w = r4.y * 0.25 + 0.75;
						r4.y = unity_ProbeVolumeParams.z * 0.5 + 0.75;
						r4.x = max(r3.w, r4.y);
						r4.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r4.xzw).xyzw;
					}
					else
					{
						r4.xyzw = (float4)1.0;
					}
					r3.w = saturate(dot(r4.xyzw, unity_OcclusionMaskSelector.xyzw));
					r4.xy = v6.xy / v6.ww;
					r4.xyzw = _ShadowMapTexture.Sample(sampler_ShadowMapTexture, r4.xy).xyzw;
					r3.w = r3.w + -r4.x;
					r1.w = r1.w * r3.w + r4.x;
					r3.w = -_Glossiness.x + 1.0;
					r4.x = dot(-r1.xyz, v2.xyz);
					r4.x = r4.x + r4.x;
					r4.xyz = v2.xyz * -r4.xxx + -r1.xyz;
					r5.xyz = r1.www * _LightColor0.xyz;
					if (asuint(r2.w) != 0u)
					{
						r1.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r6.xyz = v3.yyy * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r6.xyz = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v3.xxx + r6.xyz;
						r6.xyz = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v3.zzz + r6.xyz;
						r6.xyz = r6.xyz + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r6.xyz = (asuint(r1.www) != 0u) ? r6.xyz : v3.xyz;
						r6.xyz = r6.xyz + -unity_ProbeVolumeMin.xyz;
						r6.yzw = r6.xyz * unity_ProbeVolumeSizeInv.xyz;
						r1.w = r6.y * 0.25;
						r2.w = unity_ProbeVolumeParams.z * 0.5;
						r4.w = -unity_ProbeVolumeParams.z * 0.5 + 0.25;
						r1.w = max(r1.w, r2.w);
						r6.x = min(r4.w, r1.w);
						r7.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r6.xzw).xyzw;
						r8.xyz = r6.xzw + float3(0.25, 0, 0);
						r8.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r8.xyz).xyzw;
						r6.xyz = r6.xzw + float3(0.5, 0, 0);
						r6.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r6.xyz).xyzw;
						r9.xyz = v2.xyz;
						r9.w = 1.0;
						r7.x = dot(r7.xyzw, r9.xyzw);
						r7.y = dot(r8.xyzw, r9.xyzw);
						r7.z = dot(r6.xyzw, r9.xyzw);
					}
					else
					{
						r6.xyz = v2.xyz;
						r6.w = 1.0;
						r7.x = dot(unity_SHAr.xyzw, r6.xyzw);
						r7.y = dot(unity_SHAg.xyzw, r6.xyzw);
						r7.z = dot(unity_SHAb.xyzw, r6.xyzw);
					}
					r6.xyz = r7.xyz + v5.xyz;
					r6.xyz = max(r6.xyz, (float3)0);
					r1.w = asfloat((uint)((0) < (unity_SpecCube0_ProbePosition.w)) * 0xffffffffu);
					if (asuint(r1.w) != 0u)
					{
						r1.w = dot(r4.xyz, r4.xyz);
						r1.w = rsqrt(r1.w);
						r7.xyz = r1.www * r4.xyz;
						r8.xyz = -v3.xyz + unity_SpecCube0_BoxMax.xyz;
						r8.xyz = r8.xyz / r7.xyz;
						r9.xyz = -v3.xyz + unity_SpecCube0_BoxMin.xyz;
						r9.xyz = r9.xyz / r7.xyz;
						r10.xyz = asfloat((uint3)(((float3)0) < (r7.xyz)) * 0xffffffffu);
						r8.xyz = (asuint(r10.xyz) != 0u) ? r8.xyz : r9.xyz;
						r1.w = min(r8.y, r8.x);
						r1.w = min(r8.z, r1.w);
						r8.xyz = v3.xyz + -unity_SpecCube0_ProbePosition.xyz;
						r7.xyz = r7.xyz * r1.www + r8.xyz;
					}
					else
					{
						r7.xyz = r4.xyz;
					}
					r1.w = -r3.w * 0.7 + 1.7;
					r1.w = r1.w * r3.w;
					r1.w = r1.w * 6.0;
					r7.xyzw = unity_SpecCube0.SampleLevel(samplerunity_SpecCube0, r7.xyz, r1.w).xyzw;
					r2.w = r7.w + -1.0;
					r2.w = unity_SpecCube0_HDR.w * r2.w + 1.0;
					r2.w = log2(r2.w);
					r2.w = r2.w * unity_SpecCube0_HDR.y;
					r2.w = exp2(r2.w);
					r2.w = r2.w * unity_SpecCube0_HDR.x;
					r8.xyz = r7.xyz * r2.www;
					r4.w = asfloat((uint)((unity_SpecCube0_BoxMin.w) < (0.99999)) * 0xffffffffu);
					if (asuint(r4.w) != 0u)
					{
						r4.w = asfloat((uint)((0) < (unity_SpecCube1_ProbePosition.w)) * 0xffffffffu);
						if (asuint(r4.w) != 0u)
						{
							r4.w = dot(r4.xyz, r4.xyz);
							r4.w = rsqrt(r4.w);
							r9.xyz = r4.www * r4.xyz;
							r10.xyz = -v3.xyz + unity_SpecCube1_BoxMax.xyz;
							r10.xyz = r10.xyz / r9.xyz;
							r11.xyz = -v3.xyz + unity_SpecCube1_BoxMin.xyz;
							r11.xyz = r11.xyz / r9.xyz;
							r12.xyz = asfloat((uint3)(((float3)0) < (r9.xyz)) * 0xffffffffu);
							r10.xyz = (asuint(r12.xyz) != 0u) ? r10.xyz : r11.xyz;
							r4.w = min(r10.y, r10.x);
							r4.w = min(r10.z, r4.w);
							r10.xyz = v3.xyz + -unity_SpecCube1_ProbePosition.xyz;
							r4.xyz = r9.xyz * r4.www + r10.xyz;
						}
						r4.xyzw = unity_SpecCube1.SampleLevel(samplerunity_SpecCube0, r4.xyz, r1.w).xyzw;
						r1.w = r4.w + -1.0;
						r1.w = unity_SpecCube1_HDR.w * r1.w + 1.0;
						r1.w = log2(r1.w);
						r1.w = r1.w * unity_SpecCube1_HDR.y;
						r1.w = exp2(r1.w);
						r1.w = r1.w * unity_SpecCube1_HDR.x;
						r4.xyz = r4.xyz * r1.www;
						r7.xyz = r2.www * r7.xyz + -r4.xyz;
						r8.xyz = unity_SpecCube0_BoxMin.www * r7.xyz + r4.xyz;
					}
					r1.w = dot(v2.xyz, v2.xyz);
					r1.w = rsqrt(r1.w);
					r4.xyz = r1.www * v2.xyz;
					r2.xyz = r2.xyz * v4.xyz + (float3)-0.04;
					r2.xyz = _Metallic.xxx * r2.xyz + (float3)0.04;
					r1.w = -_Metallic.x * 0.96 + 0.96;
					r3.xyz = r1.www * r3.xyz;
					r0.xyz = r0.xyz * r0.www + _WorldSpaceLightPos0.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = max(r0.w, 0.001);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					r0.w = dot(r4.xyz, r1.xyz);
					r1.x = saturate(dot(r4.xyz, _WorldSpaceLightPos0.xyz));
					r1.y = saturate(dot(r4.xyz, r0.xyz));
					r0.x = saturate(dot(_WorldSpaceLightPos0.xyz, r0.xyz));
					r0.y = r0.x * r0.x;
					r0.y = dot(r0.yy, r3.ww);
					r0.y = r0.y + -0.5;
					r0.z = -r1.x + 1.0;
					r1.z = r0.z * r0.z;
					r1.z = r1.z * r1.z;
					r0.z = r0.z * r1.z;
					r0.z = r0.y * r0.z + 1.0;
					r1.z = -abs(r0.w) + 1.0;
					r2.w = r1.z * r1.z;
					r2.w = r2.w * r2.w;
					r1.z = r1.z * r2.w;
					r0.y = r0.y * r1.z + 1.0;
					r0.y = r0.y * r0.z;
					r0.z = r3.w * r3.w;
					r0.z = max(r0.z, 0.002);
					r2.w = -r0.z + 1.0;
					r3.w = abs(r0.w) * r2.w + r0.z;
					r2.w = r1.x * r2.w + r0.z;
					r0.w = abs(r0.w) * r2.w;
					r0.w = r1.x * r3.w + r0.w;
					r0.w = r0.w + 1e-05;
					r0.w = 0.5 / r0.w;
					r2.w = r0.z * r0.z;
					r3.w = r1.y * r2.w + -r1.y;
					r1.y = r3.w * r1.y + 1.0;
					r2.w = r2.w * 0.31830987;
					r1.y = r1.y * r1.y + 1e-07;
					r1.y = r2.w / r1.y;
					r0.w = r0.w * r1.y;
					r0.w = r0.w * 3.1415927;
					r0.yw = r1.xx * r0.yw;
					r0.w = max(r0.w, 0);
					r0.z = r0.z * r0.z + 1.0;
					r0.z = 1.0 / r0.z;
					r1.x = dot(r2.xyz, r2.xyz);
					r1.x = asfloat((uint)((r1.x) != (0)) * 0xffffffffu);
					r1.x = asfloat(asuint(r1.x) & 0x3f800000u);
					r0.w = r0.w * r1.x;
					r1.x = -r1.w + _Glossiness.x;
					r1.x = saturate(r1.x + 1.0);
					r4.xyz = r5.xyz * r0.yyy + r6.xyz;
					r5.xyz = r5.xyz * r0.www;
					r0.x = -r0.x + 1.0;
					r0.y = r0.x * r0.x;
					r0.y = r0.y * r0.y;
					r0.x = r0.x * r0.y;
					r6.xyz = -r2.xyz + (float3)1.0;
					r0.xyw = r6.xyz * r0.xxx + r2.xyz;
					r0.xyw = r0.xyw * r5.xyz;
					r0.xyw = r3.xyz * r4.xyz + r0.xyw;
					r3.xyz = r8.xyz * r0.zzz;
					r1.xyw = -r2.xyz + r1.xxx;
					r1.xyz = r1.zzz * r1.xyw + r2.xyz;
					r0.xyz = r3.xyz * r1.xyz + r0.xyw;
					r0.w = v1.z / _ProjectionParams.y;
					r0.w = -r0.w + 1.0;
					r0.w = r0.w * _ProjectionParams.z;
					r0.w = max(r0.w, 0);
					r0.w = r0.w * unity_FogParams.x;
					r0.w = r0.w * -r0.w;
					r0.w = exp2(r0.w);
					r0.xyz = r0.xyz + -unity_FogColor.xyz;
					o0.xyz = r0.www * r0.xyz + unity_FogColor.xyz;
					o0.w = 1.0;
			}
			#elif defined(DIRECTIONAL) && defined(FOG_EXP2) && defined(LIGHTPROBE_SH)
			void frag(v2f i, out float4 o0 : SV_Target0)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					float4 v2 = 0;
					float4 v3 = 0;
					float4 v4 = 0;
					float4 v5 = 0;
					float4 v6 = 0;
					float4 v7 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xy = i.TEXCOORD0;
					v1.z = i.TEXCOORD4;
					v2.xyz = i.TEXCOORD1;
					v3.xyz = i.TEXCOORD2;
					v4.xyzw = i.COLOR0;
					v5.xyz = i.TEXCOORD3;
					v6.xyzw = i.TEXCOORD5;
					v7.xyzw = i.TEXCOORD6;
					o0 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0, r7 = 0, r8 = 0, r9 = 0, r10 = 0, r11 = 0, r12 = 0;
					r0.xyz = -v3.xyz + _WorldSpaceCameraPos.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r1.xyz = r0.www * r0.xyz;
					r2.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
					r2.xyz = r2.xyz * _Color.xyz;
					r3.xyz = r2.xyz * v4.xyz;
					r1.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r1.w) != 0u)
					{
						r2.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r4.xyz = v3.yyy * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r4.xyz = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v3.xxx + r4.xyz;
						r4.xyz = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v3.zzz + r4.xyz;
						r4.xyz = r4.xyz + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r4.xyz = (asuint(r2.www) != 0u) ? r4.xyz : v3.xyz;
						r4.xyz = r4.xyz + -unity_ProbeVolumeMin.xyz;
						r4.yzw = r4.xyz * unity_ProbeVolumeSizeInv.xyz;
						r2.w = r4.y * 0.25 + 0.75;
						r3.w = unity_ProbeVolumeParams.z * 0.5 + 0.75;
						r4.x = max(r2.w, r3.w);
						r4.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r4.xzw).xyzw;
					}
					else
					{
						r4.xyzw = (float4)1.0;
					}
					r2.w = saturate(dot(r4.xyzw, unity_OcclusionMaskSelector.xyzw));
					r3.w = -_Glossiness.x + 1.0;
					r4.x = dot(-r1.xyz, v2.xyz);
					r4.x = r4.x + r4.x;
					r4.xyz = v2.xyz * -r4.xxx + -r1.xyz;
					r5.xyz = r2.www * _LightColor0.xyz;
					if (asuint(r1.w) != 0u)
					{
						r1.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r6.xyz = v3.yyy * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r6.xyz = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v3.xxx + r6.xyz;
						r6.xyz = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v3.zzz + r6.xyz;
						r6.xyz = r6.xyz + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r6.xyz = (asuint(r1.www) != 0u) ? r6.xyz : v3.xyz;
						r6.xyz = r6.xyz + -unity_ProbeVolumeMin.xyz;
						r6.yzw = r6.xyz * unity_ProbeVolumeSizeInv.xyz;
						r1.w = r6.y * 0.25;
						r2.w = unity_ProbeVolumeParams.z * 0.5;
						r4.w = -unity_ProbeVolumeParams.z * 0.5 + 0.25;
						r1.w = max(r1.w, r2.w);
						r6.x = min(r4.w, r1.w);
						r7.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r6.xzw).xyzw;
						r8.xyz = r6.xzw + float3(0.25, 0, 0);
						r8.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r8.xyz).xyzw;
						r6.xyz = r6.xzw + float3(0.5, 0, 0);
						r6.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r6.xyz).xyzw;
						r9.xyz = v2.xyz;
						r9.w = 1.0;
						r7.x = dot(r7.xyzw, r9.xyzw);
						r7.y = dot(r8.xyzw, r9.xyzw);
						r7.z = dot(r6.xyzw, r9.xyzw);
					}
					else
					{
						r6.xyz = v2.xyz;
						r6.w = 1.0;
						r7.x = dot(unity_SHAr.xyzw, r6.xyzw);
						r7.y = dot(unity_SHAg.xyzw, r6.xyzw);
						r7.z = dot(unity_SHAb.xyzw, r6.xyzw);
					}
					r6.xyz = r7.xyz + v5.xyz;
					r6.xyz = max(r6.xyz, (float3)0);
					r1.w = asfloat((uint)((0) < (unity_SpecCube0_ProbePosition.w)) * 0xffffffffu);
					if (asuint(r1.w) != 0u)
					{
						r1.w = dot(r4.xyz, r4.xyz);
						r1.w = rsqrt(r1.w);
						r7.xyz = r1.www * r4.xyz;
						r8.xyz = -v3.xyz + unity_SpecCube0_BoxMax.xyz;
						r8.xyz = r8.xyz / r7.xyz;
						r9.xyz = -v3.xyz + unity_SpecCube0_BoxMin.xyz;
						r9.xyz = r9.xyz / r7.xyz;
						r10.xyz = asfloat((uint3)(((float3)0) < (r7.xyz)) * 0xffffffffu);
						r8.xyz = (asuint(r10.xyz) != 0u) ? r8.xyz : r9.xyz;
						r1.w = min(r8.y, r8.x);
						r1.w = min(r8.z, r1.w);
						r8.xyz = v3.xyz + -unity_SpecCube0_ProbePosition.xyz;
						r7.xyz = r7.xyz * r1.www + r8.xyz;
					}
					else
					{
						r7.xyz = r4.xyz;
					}
					r1.w = -r3.w * 0.7 + 1.7;
					r1.w = r1.w * r3.w;
					r1.w = r1.w * 6.0;
					r7.xyzw = unity_SpecCube0.SampleLevel(samplerunity_SpecCube0, r7.xyz, r1.w).xyzw;
					r2.w = r7.w + -1.0;
					r2.w = unity_SpecCube0_HDR.w * r2.w + 1.0;
					r2.w = log2(r2.w);
					r2.w = r2.w * unity_SpecCube0_HDR.y;
					r2.w = exp2(r2.w);
					r2.w = r2.w * unity_SpecCube0_HDR.x;
					r8.xyz = r7.xyz * r2.www;
					r4.w = asfloat((uint)((unity_SpecCube0_BoxMin.w) < (0.99999)) * 0xffffffffu);
					if (asuint(r4.w) != 0u)
					{
						r4.w = asfloat((uint)((0) < (unity_SpecCube1_ProbePosition.w)) * 0xffffffffu);
						if (asuint(r4.w) != 0u)
						{
							r4.w = dot(r4.xyz, r4.xyz);
							r4.w = rsqrt(r4.w);
							r9.xyz = r4.www * r4.xyz;
							r10.xyz = -v3.xyz + unity_SpecCube1_BoxMax.xyz;
							r10.xyz = r10.xyz / r9.xyz;
							r11.xyz = -v3.xyz + unity_SpecCube1_BoxMin.xyz;
							r11.xyz = r11.xyz / r9.xyz;
							r12.xyz = asfloat((uint3)(((float3)0) < (r9.xyz)) * 0xffffffffu);
							r10.xyz = (asuint(r12.xyz) != 0u) ? r10.xyz : r11.xyz;
							r4.w = min(r10.y, r10.x);
							r4.w = min(r10.z, r4.w);
							r10.xyz = v3.xyz + -unity_SpecCube1_ProbePosition.xyz;
							r4.xyz = r9.xyz * r4.www + r10.xyz;
						}
						r4.xyzw = unity_SpecCube1.SampleLevel(samplerunity_SpecCube0, r4.xyz, r1.w).xyzw;
						r1.w = r4.w + -1.0;
						r1.w = unity_SpecCube1_HDR.w * r1.w + 1.0;
						r1.w = log2(r1.w);
						r1.w = r1.w * unity_SpecCube1_HDR.y;
						r1.w = exp2(r1.w);
						r1.w = r1.w * unity_SpecCube1_HDR.x;
						r4.xyz = r4.xyz * r1.www;
						r7.xyz = r2.www * r7.xyz + -r4.xyz;
						r8.xyz = unity_SpecCube0_BoxMin.www * r7.xyz + r4.xyz;
					}
					r1.w = dot(v2.xyz, v2.xyz);
					r1.w = rsqrt(r1.w);
					r4.xyz = r1.www * v2.xyz;
					r2.xyz = r2.xyz * v4.xyz + (float3)-0.04;
					r2.xyz = _Metallic.xxx * r2.xyz + (float3)0.04;
					r1.w = -_Metallic.x * 0.96 + 0.96;
					r3.xyz = r1.www * r3.xyz;
					r0.xyz = r0.xyz * r0.www + _WorldSpaceLightPos0.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = max(r0.w, 0.001);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					r0.w = dot(r4.xyz, r1.xyz);
					r1.x = saturate(dot(r4.xyz, _WorldSpaceLightPos0.xyz));
					r1.y = saturate(dot(r4.xyz, r0.xyz));
					r0.x = saturate(dot(_WorldSpaceLightPos0.xyz, r0.xyz));
					r0.y = r0.x * r0.x;
					r0.y = dot(r0.yy, r3.ww);
					r0.y = r0.y + -0.5;
					r0.z = -r1.x + 1.0;
					r1.z = r0.z * r0.z;
					r1.z = r1.z * r1.z;
					r0.z = r0.z * r1.z;
					r0.z = r0.y * r0.z + 1.0;
					r1.z = -abs(r0.w) + 1.0;
					r2.w = r1.z * r1.z;
					r2.w = r2.w * r2.w;
					r1.z = r1.z * r2.w;
					r0.y = r0.y * r1.z + 1.0;
					r0.y = r0.y * r0.z;
					r0.z = r3.w * r3.w;
					r0.z = max(r0.z, 0.002);
					r2.w = -r0.z + 1.0;
					r3.w = abs(r0.w) * r2.w + r0.z;
					r2.w = r1.x * r2.w + r0.z;
					r0.w = abs(r0.w) * r2.w;
					r0.w = r1.x * r3.w + r0.w;
					r0.w = r0.w + 1e-05;
					r0.w = 0.5 / r0.w;
					r2.w = r0.z * r0.z;
					r3.w = r1.y * r2.w + -r1.y;
					r1.y = r3.w * r1.y + 1.0;
					r2.w = r2.w * 0.31830987;
					r1.y = r1.y * r1.y + 1e-07;
					r1.y = r2.w / r1.y;
					r0.w = r0.w * r1.y;
					r0.w = r0.w * 3.1415927;
					r0.yw = r1.xx * r0.yw;
					r0.w = max(r0.w, 0);
					r0.z = r0.z * r0.z + 1.0;
					r0.z = 1.0 / r0.z;
					r1.x = dot(r2.xyz, r2.xyz);
					r1.x = asfloat((uint)((r1.x) != (0)) * 0xffffffffu);
					r1.x = asfloat(asuint(r1.x) & 0x3f800000u);
					r0.w = r0.w * r1.x;
					r1.x = -r1.w + _Glossiness.x;
					r1.x = saturate(r1.x + 1.0);
					r4.xyz = r5.xyz * r0.yyy + r6.xyz;
					r5.xyz = r5.xyz * r0.www;
					r0.x = -r0.x + 1.0;
					r0.y = r0.x * r0.x;
					r0.y = r0.y * r0.y;
					r0.x = r0.x * r0.y;
					r6.xyz = -r2.xyz + (float3)1.0;
					r0.xyw = r6.xyz * r0.xxx + r2.xyz;
					r0.xyw = r0.xyw * r5.xyz;
					r0.xyw = r3.xyz * r4.xyz + r0.xyw;
					r3.xyz = r8.xyz * r0.zzz;
					r1.xyw = -r2.xyz + r1.xxx;
					r1.xyz = r1.zzz * r1.xyw + r2.xyz;
					r0.xyz = r3.xyz * r1.xyz + r0.xyw;
					r0.w = v1.z / _ProjectionParams.y;
					r0.w = -r0.w + 1.0;
					r0.w = r0.w * _ProjectionParams.z;
					r0.w = max(r0.w, 0);
					r0.w = r0.w * unity_FogParams.x;
					r0.w = r0.w * -r0.w;
					r0.w = exp2(r0.w);
					r0.xyz = r0.xyz + -unity_FogColor.xyz;
					o0.xyz = r0.www * r0.xyz + unity_FogColor.xyz;
					o0.w = 1.0;
			}
			#elif defined(DIRECTIONAL) && defined(FOG_EXP2) && defined(SHADOWS_SCREEN)
			void frag(v2f i, out float4 o0 : SV_Target0)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					float4 v2 = 0;
					float4 v3 = 0;
					float4 v4 = 0;
					float4 v5 = 0;
					float4 v6 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xy = i.TEXCOORD0;
					v1.z = i.TEXCOORD4;
					v2.xyz = i.TEXCOORD1;
					v3.xyz = i.TEXCOORD2;
					v4.xyzw = i.COLOR0;
					v5.xyzw = i.TEXCOORD5;
					v6.xyzw = i.TEXCOORD6;
					o0 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0, r7 = 0, r8 = 0, r9 = 0, r10 = 0, r11 = 0;
					r0.xyz = -v3.xyz + _WorldSpaceCameraPos.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r1.xyz = r0.www * r0.xyz;
					r2.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
					r2.xyz = r2.xyz * _Color.xyz;
					r3.xyz = r2.xyz * v4.xyz;
					r4.x = transpose(unity_MatrixV)[0].z;
					r4.y = transpose(unity_MatrixV)[1].z;
					r4.z = transpose(unity_MatrixV)[2].z;
					r1.w = dot(r0.xyz, r4.xyz);
					r4.xyz = v3.xyz + -unity_ShadowFadeCenterAndType.xyz;
					r2.w = dot(r4.xyz, r4.xyz);
					r2.w = sqrt(r2.w);
					r2.w = -r1.w + r2.w;
					r1.w = unity_ShadowFadeCenterAndType.w * r2.w + r1.w;
					r1.w = saturate(r1.w * _LightShadowData.z + _LightShadowData.w);
					r2.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r2.w) != 0u)
					{
						r2.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r4.xyz = v3.yyy * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r4.xyz = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v3.xxx + r4.xyz;
						r4.xyz = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v3.zzz + r4.xyz;
						r4.xyz = r4.xyz + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r4.xyz = (asuint(r2.www) != 0u) ? r4.xyz : v3.xyz;
						r4.xyz = r4.xyz + -unity_ProbeVolumeMin.xyz;
						r4.yzw = r4.xyz * unity_ProbeVolumeSizeInv.xyz;
						r2.w = r4.y * 0.25 + 0.75;
						r3.w = unity_ProbeVolumeParams.z * 0.5 + 0.75;
						r4.x = max(r2.w, r3.w);
						r4.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r4.xzw).xyzw;
					}
					else
					{
						r4.xyzw = (float4)1.0;
					}
					r2.w = saturate(dot(r4.xyzw, unity_OcclusionMaskSelector.xyzw));
					r4.xy = v5.xy / v5.ww;
					r4.xyzw = _ShadowMapTexture.Sample(sampler_ShadowMapTexture, r4.xy).xyzw;
					r2.w = r2.w + -r4.x;
					r1.w = r1.w * r2.w + r4.x;
					r2.w = -_Glossiness.x + 1.0;
					r3.w = dot(-r1.xyz, v2.xyz);
					r3.w = r3.w + r3.w;
					r4.xyz = v2.xyz * -r3.www + -r1.xyz;
					r5.xyz = r1.www * _LightColor0.xyz;
					r1.w = asfloat((uint)((0) < (unity_SpecCube0_ProbePosition.w)) * 0xffffffffu);
					if (asuint(r1.w) != 0u)
					{
						r1.w = dot(r4.xyz, r4.xyz);
						r1.w = rsqrt(r1.w);
						r6.xyz = r1.www * r4.xyz;
						r7.xyz = -v3.xyz + unity_SpecCube0_BoxMax.xyz;
						r7.xyz = r7.xyz / r6.xyz;
						r8.xyz = -v3.xyz + unity_SpecCube0_BoxMin.xyz;
						r8.xyz = r8.xyz / r6.xyz;
						r9.xyz = asfloat((uint3)(((float3)0) < (r6.xyz)) * 0xffffffffu);
						r7.xyz = (asuint(r9.xyz) != 0u) ? r7.xyz : r8.xyz;
						r1.w = min(r7.y, r7.x);
						r1.w = min(r7.z, r1.w);
						r7.xyz = v3.xyz + -unity_SpecCube0_ProbePosition.xyz;
						r6.xyz = r6.xyz * r1.www + r7.xyz;
					}
					else
					{
						r6.xyz = r4.xyz;
					}
					r1.w = -r2.w * 0.7 + 1.7;
					r1.w = r1.w * r2.w;
					r1.w = r1.w * 6.0;
					r6.xyzw = unity_SpecCube0.SampleLevel(samplerunity_SpecCube0, r6.xyz, r1.w).xyzw;
					r3.w = r6.w + -1.0;
					r3.w = unity_SpecCube0_HDR.w * r3.w + 1.0;
					r3.w = log2(r3.w);
					r3.w = r3.w * unity_SpecCube0_HDR.y;
					r3.w = exp2(r3.w);
					r3.w = r3.w * unity_SpecCube0_HDR.x;
					r7.xyz = r6.xyz * r3.www;
					r4.w = asfloat((uint)((unity_SpecCube0_BoxMin.w) < (0.99999)) * 0xffffffffu);
					if (asuint(r4.w) != 0u)
					{
						r4.w = asfloat((uint)((0) < (unity_SpecCube1_ProbePosition.w)) * 0xffffffffu);
						if (asuint(r4.w) != 0u)
						{
							r4.w = dot(r4.xyz, r4.xyz);
							r4.w = rsqrt(r4.w);
							r8.xyz = r4.www * r4.xyz;
							r9.xyz = -v3.xyz + unity_SpecCube1_BoxMax.xyz;
							r9.xyz = r9.xyz / r8.xyz;
							r10.xyz = -v3.xyz + unity_SpecCube1_BoxMin.xyz;
							r10.xyz = r10.xyz / r8.xyz;
							r11.xyz = asfloat((uint3)(((float3)0) < (r8.xyz)) * 0xffffffffu);
							r9.xyz = (asuint(r11.xyz) != 0u) ? r9.xyz : r10.xyz;
							r4.w = min(r9.y, r9.x);
							r4.w = min(r9.z, r4.w);
							r9.xyz = v3.xyz + -unity_SpecCube1_ProbePosition.xyz;
							r4.xyz = r8.xyz * r4.www + r9.xyz;
						}
						r4.xyzw = unity_SpecCube1.SampleLevel(samplerunity_SpecCube0, r4.xyz, r1.w).xyzw;
						r1.w = r4.w + -1.0;
						r1.w = unity_SpecCube1_HDR.w * r1.w + 1.0;
						r1.w = log2(r1.w);
						r1.w = r1.w * unity_SpecCube1_HDR.y;
						r1.w = exp2(r1.w);
						r1.w = r1.w * unity_SpecCube1_HDR.x;
						r4.xyz = r4.xyz * r1.www;
						r6.xyz = r3.www * r6.xyz + -r4.xyz;
						r7.xyz = unity_SpecCube0_BoxMin.www * r6.xyz + r4.xyz;
					}
					r1.w = dot(v2.xyz, v2.xyz);
					r1.w = rsqrt(r1.w);
					r4.xyz = r1.www * v2.xyz;
					r2.xyz = r2.xyz * v4.xyz + (float3)-0.04;
					r2.xyz = _Metallic.xxx * r2.xyz + (float3)0.04;
					r1.w = -_Metallic.x * 0.96 + 0.96;
					r3.xyz = r1.www * r3.xyz;
					r0.xyz = r0.xyz * r0.www + _WorldSpaceLightPos0.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = max(r0.w, 0.001);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					r0.w = dot(r4.xyz, r1.xyz);
					r1.x = saturate(dot(r4.xyz, _WorldSpaceLightPos0.xyz));
					r1.y = saturate(dot(r4.xyz, r0.xyz));
					r0.x = saturate(dot(_WorldSpaceLightPos0.xyz, r0.xyz));
					r0.y = r0.x * r0.x;
					r0.y = dot(r0.yy, r2.ww);
					r0.y = r0.y + -0.5;
					r0.z = -r1.x + 1.0;
					r1.z = r0.z * r0.z;
					r1.z = r1.z * r1.z;
					r0.z = r0.z * r1.z;
					r0.z = r0.y * r0.z + 1.0;
					r1.z = -abs(r0.w) + 1.0;
					r3.w = r1.z * r1.z;
					r3.w = r3.w * r3.w;
					r1.z = r1.z * r3.w;
					r0.y = r0.y * r1.z + 1.0;
					r0.y = r0.y * r0.z;
					r0.z = r2.w * r2.w;
					r0.z = max(r0.z, 0.002);
					r2.w = -r0.z + 1.0;
					r3.w = abs(r0.w) * r2.w + r0.z;
					r2.w = r1.x * r2.w + r0.z;
					r0.w = abs(r0.w) * r2.w;
					r0.w = r1.x * r3.w + r0.w;
					r0.w = r0.w + 1e-05;
					r0.w = 0.5 / r0.w;
					r2.w = r0.z * r0.z;
					r3.w = r1.y * r2.w + -r1.y;
					r1.y = r3.w * r1.y + 1.0;
					r2.w = r2.w * 0.31830987;
					r1.y = r1.y * r1.y + 1e-07;
					r1.y = r2.w / r1.y;
					r0.w = r0.w * r1.y;
					r0.w = r0.w * 3.1415927;
					r0.yw = r1.xx * r0.yw;
					r0.w = max(r0.w, 0);
					r0.z = r0.z * r0.z + 1.0;
					r0.z = 1.0 / r0.z;
					r1.x = dot(r2.xyz, r2.xyz);
					r1.x = asfloat((uint)((r1.x) != (0)) * 0xffffffffu);
					r1.x = asfloat(asuint(r1.x) & 0x3f800000u);
					r0.w = r0.w * r1.x;
					r1.x = -r1.w + _Glossiness.x;
					r1.x = saturate(r1.x + 1.0);
					r4.xyz = r0.yyy * r5.xyz;
					r5.xyz = r5.xyz * r0.www;
					r0.x = -r0.x + 1.0;
					r0.y = r0.x * r0.x;
					r0.y = r0.y * r0.y;
					r0.x = r0.x * r0.y;
					r6.xyz = -r2.xyz + (float3)1.0;
					r0.xyw = r6.xyz * r0.xxx + r2.xyz;
					r0.xyw = r0.xyw * r5.xyz;
					r0.xyw = r3.xyz * r4.xyz + r0.xyw;
					r3.xyz = r7.xyz * r0.zzz;
					r1.xyw = -r2.xyz + r1.xxx;
					r1.xyz = r1.zzz * r1.xyw + r2.xyz;
					r0.xyz = r3.xyz * r1.xyz + r0.xyw;
					r0.w = v1.z / _ProjectionParams.y;
					r0.w = -r0.w + 1.0;
					r0.w = r0.w * _ProjectionParams.z;
					r0.w = max(r0.w, 0);
					r0.w = r0.w * unity_FogParams.x;
					r0.w = r0.w * -r0.w;
					r0.w = exp2(r0.w);
					r0.xyz = r0.xyz + -unity_FogColor.xyz;
					o0.xyz = r0.www * r0.xyz + unity_FogColor.xyz;
					o0.w = 1.0;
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
					float4 v6 = 0;
					float4 v7 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xy = i.TEXCOORD0;
					v2.xyz = i.TEXCOORD1;
					v3.xyz = i.TEXCOORD2;
					v4.xyzw = i.COLOR0;
					v5.xyz = i.TEXCOORD3;
					v6.xyzw = i.TEXCOORD5;
					v7.xyzw = i.TEXCOORD6;
					o0 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0, r7 = 0, r8 = 0, r9 = 0, r10 = 0, r11 = 0, r12 = 0;
					r0.xyz = -v3.xyz + _WorldSpaceCameraPos.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r1.xyz = r0.www * r0.xyz;
					r2.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
					r2.xyz = r2.xyz * _Color.xyz;
					r3.xyz = r2.xyz * v4.xyz;
					r4.x = transpose(unity_MatrixV)[0].z;
					r4.y = transpose(unity_MatrixV)[1].z;
					r4.z = transpose(unity_MatrixV)[2].z;
					r1.w = dot(r0.xyz, r4.xyz);
					r4.xyz = v3.xyz + -unity_ShadowFadeCenterAndType.xyz;
					r2.w = dot(r4.xyz, r4.xyz);
					r2.w = sqrt(r2.w);
					r2.w = -r1.w + r2.w;
					r1.w = unity_ShadowFadeCenterAndType.w * r2.w + r1.w;
					r1.w = saturate(r1.w * _LightShadowData.z + _LightShadowData.w);
					r2.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r2.w) != 0u)
					{
						r3.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r4.xyz = v3.yyy * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r4.xyz = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v3.xxx + r4.xyz;
						r4.xyz = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v3.zzz + r4.xyz;
						r4.xyz = r4.xyz + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r4.xyz = (asuint(r3.www) != 0u) ? r4.xyz : v3.xyz;
						r4.xyz = r4.xyz + -unity_ProbeVolumeMin.xyz;
						r4.yzw = r4.xyz * unity_ProbeVolumeSizeInv.xyz;
						r3.w = r4.y * 0.25 + 0.75;
						r4.y = unity_ProbeVolumeParams.z * 0.5 + 0.75;
						r4.x = max(r3.w, r4.y);
						r4.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r4.xzw).xyzw;
					}
					else
					{
						r4.xyzw = (float4)1.0;
					}
					r3.w = saturate(dot(r4.xyzw, unity_OcclusionMaskSelector.xyzw));
					r4.xy = v6.xy / v6.ww;
					r4.xyzw = _ShadowMapTexture.Sample(sampler_ShadowMapTexture, r4.xy).xyzw;
					r3.w = r3.w + -r4.x;
					r1.w = r1.w * r3.w + r4.x;
					r3.w = -_Glossiness.x + 1.0;
					r4.x = dot(-r1.xyz, v2.xyz);
					r4.x = r4.x + r4.x;
					r4.xyz = v2.xyz * -r4.xxx + -r1.xyz;
					r5.xyz = r1.www * _LightColor0.xyz;
					if (asuint(r2.w) != 0u)
					{
						r1.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r6.xyz = v3.yyy * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r6.xyz = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v3.xxx + r6.xyz;
						r6.xyz = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v3.zzz + r6.xyz;
						r6.xyz = r6.xyz + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r6.xyz = (asuint(r1.www) != 0u) ? r6.xyz : v3.xyz;
						r6.xyz = r6.xyz + -unity_ProbeVolumeMin.xyz;
						r6.yzw = r6.xyz * unity_ProbeVolumeSizeInv.xyz;
						r1.w = r6.y * 0.25;
						r2.w = unity_ProbeVolumeParams.z * 0.5;
						r4.w = -unity_ProbeVolumeParams.z * 0.5 + 0.25;
						r1.w = max(r1.w, r2.w);
						r6.x = min(r4.w, r1.w);
						r7.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r6.xzw).xyzw;
						r8.xyz = r6.xzw + float3(0.25, 0, 0);
						r8.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r8.xyz).xyzw;
						r6.xyz = r6.xzw + float3(0.5, 0, 0);
						r6.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r6.xyz).xyzw;
						r9.xyz = v2.xyz;
						r9.w = 1.0;
						r7.x = dot(r7.xyzw, r9.xyzw);
						r7.y = dot(r8.xyzw, r9.xyzw);
						r7.z = dot(r6.xyzw, r9.xyzw);
					}
					else
					{
						r6.xyz = v2.xyz;
						r6.w = 1.0;
						r7.x = dot(unity_SHAr.xyzw, r6.xyzw);
						r7.y = dot(unity_SHAg.xyzw, r6.xyzw);
						r7.z = dot(unity_SHAb.xyzw, r6.xyzw);
					}
					r6.xyz = r7.xyz + v5.xyz;
					r6.xyz = max(r6.xyz, (float3)0);
					r1.w = asfloat((uint)((0) < (unity_SpecCube0_ProbePosition.w)) * 0xffffffffu);
					if (asuint(r1.w) != 0u)
					{
						r1.w = dot(r4.xyz, r4.xyz);
						r1.w = rsqrt(r1.w);
						r7.xyz = r1.www * r4.xyz;
						r8.xyz = -v3.xyz + unity_SpecCube0_BoxMax.xyz;
						r8.xyz = r8.xyz / r7.xyz;
						r9.xyz = -v3.xyz + unity_SpecCube0_BoxMin.xyz;
						r9.xyz = r9.xyz / r7.xyz;
						r10.xyz = asfloat((uint3)(((float3)0) < (r7.xyz)) * 0xffffffffu);
						r8.xyz = (asuint(r10.xyz) != 0u) ? r8.xyz : r9.xyz;
						r1.w = min(r8.y, r8.x);
						r1.w = min(r8.z, r1.w);
						r8.xyz = v3.xyz + -unity_SpecCube0_ProbePosition.xyz;
						r7.xyz = r7.xyz * r1.www + r8.xyz;
					}
					else
					{
						r7.xyz = r4.xyz;
					}
					r1.w = -r3.w * 0.7 + 1.7;
					r1.w = r1.w * r3.w;
					r1.w = r1.w * 6.0;
					r7.xyzw = unity_SpecCube0.SampleLevel(samplerunity_SpecCube0, r7.xyz, r1.w).xyzw;
					r2.w = r7.w + -1.0;
					r2.w = unity_SpecCube0_HDR.w * r2.w + 1.0;
					r2.w = log2(r2.w);
					r2.w = r2.w * unity_SpecCube0_HDR.y;
					r2.w = exp2(r2.w);
					r2.w = r2.w * unity_SpecCube0_HDR.x;
					r8.xyz = r7.xyz * r2.www;
					r4.w = asfloat((uint)((unity_SpecCube0_BoxMin.w) < (0.99999)) * 0xffffffffu);
					if (asuint(r4.w) != 0u)
					{
						r4.w = asfloat((uint)((0) < (unity_SpecCube1_ProbePosition.w)) * 0xffffffffu);
						if (asuint(r4.w) != 0u)
						{
							r4.w = dot(r4.xyz, r4.xyz);
							r4.w = rsqrt(r4.w);
							r9.xyz = r4.www * r4.xyz;
							r10.xyz = -v3.xyz + unity_SpecCube1_BoxMax.xyz;
							r10.xyz = r10.xyz / r9.xyz;
							r11.xyz = -v3.xyz + unity_SpecCube1_BoxMin.xyz;
							r11.xyz = r11.xyz / r9.xyz;
							r12.xyz = asfloat((uint3)(((float3)0) < (r9.xyz)) * 0xffffffffu);
							r10.xyz = (asuint(r12.xyz) != 0u) ? r10.xyz : r11.xyz;
							r4.w = min(r10.y, r10.x);
							r4.w = min(r10.z, r4.w);
							r10.xyz = v3.xyz + -unity_SpecCube1_ProbePosition.xyz;
							r4.xyz = r9.xyz * r4.www + r10.xyz;
						}
						r4.xyzw = unity_SpecCube1.SampleLevel(samplerunity_SpecCube0, r4.xyz, r1.w).xyzw;
						r1.w = r4.w + -1.0;
						r1.w = unity_SpecCube1_HDR.w * r1.w + 1.0;
						r1.w = log2(r1.w);
						r1.w = r1.w * unity_SpecCube1_HDR.y;
						r1.w = exp2(r1.w);
						r1.w = r1.w * unity_SpecCube1_HDR.x;
						r4.xyz = r4.xyz * r1.www;
						r7.xyz = r2.www * r7.xyz + -r4.xyz;
						r8.xyz = unity_SpecCube0_BoxMin.www * r7.xyz + r4.xyz;
					}
					r1.w = dot(v2.xyz, v2.xyz);
					r1.w = rsqrt(r1.w);
					r4.xyz = r1.www * v2.xyz;
					r2.xyz = r2.xyz * v4.xyz + (float3)-0.04;
					r2.xyz = _Metallic.xxx * r2.xyz + (float3)0.04;
					r1.w = -_Metallic.x * 0.96 + 0.96;
					r3.xyz = r1.www * r3.xyz;
					r0.xyz = r0.xyz * r0.www + _WorldSpaceLightPos0.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = max(r0.w, 0.001);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					r0.w = dot(r4.xyz, r1.xyz);
					r1.x = saturate(dot(r4.xyz, _WorldSpaceLightPos0.xyz));
					r1.y = saturate(dot(r4.xyz, r0.xyz));
					r0.x = saturate(dot(_WorldSpaceLightPos0.xyz, r0.xyz));
					r0.y = r0.x * r0.x;
					r0.y = dot(r0.yy, r3.ww);
					r0.y = r0.y + -0.5;
					r0.z = -r1.x + 1.0;
					r1.z = r0.z * r0.z;
					r1.z = r1.z * r1.z;
					r0.z = r0.z * r1.z;
					r0.z = r0.y * r0.z + 1.0;
					r1.z = -abs(r0.w) + 1.0;
					r2.w = r1.z * r1.z;
					r2.w = r2.w * r2.w;
					r1.z = r1.z * r2.w;
					r0.y = r0.y * r1.z + 1.0;
					r0.y = r0.y * r0.z;
					r0.z = r3.w * r3.w;
					r0.z = max(r0.z, 0.002);
					r2.w = -r0.z + 1.0;
					r3.w = abs(r0.w) * r2.w + r0.z;
					r2.w = r1.x * r2.w + r0.z;
					r0.w = abs(r0.w) * r2.w;
					r0.w = r1.x * r3.w + r0.w;
					r0.w = r0.w + 1e-05;
					r0.w = 0.5 / r0.w;
					r2.w = r0.z * r0.z;
					r3.w = r1.y * r2.w + -r1.y;
					r1.y = r3.w * r1.y + 1.0;
					r2.w = r2.w * 0.31830987;
					r1.y = r1.y * r1.y + 1e-07;
					r1.y = r2.w / r1.y;
					r0.w = r0.w * r1.y;
					r0.w = r0.w * 3.1415927;
					r0.yw = r1.xx * r0.yw;
					r0.w = max(r0.w, 0);
					r0.z = r0.z * r0.z + 1.0;
					r0.z = 1.0 / r0.z;
					r1.x = dot(r2.xyz, r2.xyz);
					r1.x = asfloat((uint)((r1.x) != (0)) * 0xffffffffu);
					r1.x = asfloat(asuint(r1.x) & 0x3f800000u);
					r0.w = r0.w * r1.x;
					r1.x = -r1.w + _Glossiness.x;
					r1.x = saturate(r1.x + 1.0);
					r4.xyz = r5.xyz * r0.yyy + r6.xyz;
					r5.xyz = r5.xyz * r0.www;
					r0.x = -r0.x + 1.0;
					r0.y = r0.x * r0.x;
					r0.y = r0.y * r0.y;
					r0.x = r0.x * r0.y;
					r6.xyz = -r2.xyz + (float3)1.0;
					r0.xyw = r6.xyz * r0.xxx + r2.xyz;
					r0.xyw = r0.xyw * r5.xyz;
					r0.xyw = r3.xyz * r4.xyz + r0.xyw;
					r3.xyz = r8.xyz * r0.zzz;
					r1.xyw = -r2.xyz + r1.xxx;
					r1.xyz = r1.zzz * r1.xyw + r2.xyz;
					o0.xyz = r3.xyz * r1.xyz + r0.xyw;
					o0.w = 1.0;
			}
			#elif defined(DIRECTIONAL) && defined(FOG_EXP2)
			void frag(v2f i, out float4 o0 : SV_Target0)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					float4 v2 = 0;
					float4 v3 = 0;
					float4 v4 = 0;
					float4 v5 = 0;
					float4 v6 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xy = i.TEXCOORD0;
					v1.z = i.TEXCOORD4;
					v2.xyz = i.TEXCOORD1;
					v3.xyz = i.TEXCOORD2;
					v4.xyzw = i.COLOR0;
					v5.xyzw = i.TEXCOORD5;
					v6.xyzw = i.TEXCOORD6;
					o0 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0, r7 = 0, r8 = 0, r9 = 0, r10 = 0, r11 = 0;
					r0.xyz = -v3.xyz + _WorldSpaceCameraPos.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r1.xyz = r0.www * r0.xyz;
					r2.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
					r2.xyz = r2.xyz * _Color.xyz;
					r3.xyz = r2.xyz * v4.xyz;
					r1.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r1.w) != 0u)
					{
						r1.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r4.xyz = v3.yyy * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r4.xyz = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v3.xxx + r4.xyz;
						r4.xyz = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v3.zzz + r4.xyz;
						r4.xyz = r4.xyz + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r4.xyz = (asuint(r1.www) != 0u) ? r4.xyz : v3.xyz;
						r4.xyz = r4.xyz + -unity_ProbeVolumeMin.xyz;
						r4.yzw = r4.xyz * unity_ProbeVolumeSizeInv.xyz;
						r1.w = r4.y * 0.25 + 0.75;
						r2.w = unity_ProbeVolumeParams.z * 0.5 + 0.75;
						r4.x = max(r1.w, r2.w);
						r4.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r4.xzw).xyzw;
					}
					else
					{
						r4.xyzw = (float4)1.0;
					}
					r1.w = saturate(dot(r4.xyzw, unity_OcclusionMaskSelector.xyzw));
					r2.w = -_Glossiness.x + 1.0;
					r3.w = dot(-r1.xyz, v2.xyz);
					r3.w = r3.w + r3.w;
					r4.xyz = v2.xyz * -r3.www + -r1.xyz;
					r5.xyz = r1.www * _LightColor0.xyz;
					r1.w = asfloat((uint)((0) < (unity_SpecCube0_ProbePosition.w)) * 0xffffffffu);
					if (asuint(r1.w) != 0u)
					{
						r1.w = dot(r4.xyz, r4.xyz);
						r1.w = rsqrt(r1.w);
						r6.xyz = r1.www * r4.xyz;
						r7.xyz = -v3.xyz + unity_SpecCube0_BoxMax.xyz;
						r7.xyz = r7.xyz / r6.xyz;
						r8.xyz = -v3.xyz + unity_SpecCube0_BoxMin.xyz;
						r8.xyz = r8.xyz / r6.xyz;
						r9.xyz = asfloat((uint3)(((float3)0) < (r6.xyz)) * 0xffffffffu);
						r7.xyz = (asuint(r9.xyz) != 0u) ? r7.xyz : r8.xyz;
						r1.w = min(r7.y, r7.x);
						r1.w = min(r7.z, r1.w);
						r7.xyz = v3.xyz + -unity_SpecCube0_ProbePosition.xyz;
						r6.xyz = r6.xyz * r1.www + r7.xyz;
					}
					else
					{
						r6.xyz = r4.xyz;
					}
					r1.w = -r2.w * 0.7 + 1.7;
					r1.w = r1.w * r2.w;
					r1.w = r1.w * 6.0;
					r6.xyzw = unity_SpecCube0.SampleLevel(samplerunity_SpecCube0, r6.xyz, r1.w).xyzw;
					r3.w = r6.w + -1.0;
					r3.w = unity_SpecCube0_HDR.w * r3.w + 1.0;
					r3.w = log2(r3.w);
					r3.w = r3.w * unity_SpecCube0_HDR.y;
					r3.w = exp2(r3.w);
					r3.w = r3.w * unity_SpecCube0_HDR.x;
					r7.xyz = r6.xyz * r3.www;
					r4.w = asfloat((uint)((unity_SpecCube0_BoxMin.w) < (0.99999)) * 0xffffffffu);
					if (asuint(r4.w) != 0u)
					{
						r4.w = asfloat((uint)((0) < (unity_SpecCube1_ProbePosition.w)) * 0xffffffffu);
						if (asuint(r4.w) != 0u)
						{
							r4.w = dot(r4.xyz, r4.xyz);
							r4.w = rsqrt(r4.w);
							r8.xyz = r4.www * r4.xyz;
							r9.xyz = -v3.xyz + unity_SpecCube1_BoxMax.xyz;
							r9.xyz = r9.xyz / r8.xyz;
							r10.xyz = -v3.xyz + unity_SpecCube1_BoxMin.xyz;
							r10.xyz = r10.xyz / r8.xyz;
							r11.xyz = asfloat((uint3)(((float3)0) < (r8.xyz)) * 0xffffffffu);
							r9.xyz = (asuint(r11.xyz) != 0u) ? r9.xyz : r10.xyz;
							r4.w = min(r9.y, r9.x);
							r4.w = min(r9.z, r4.w);
							r9.xyz = v3.xyz + -unity_SpecCube1_ProbePosition.xyz;
							r4.xyz = r8.xyz * r4.www + r9.xyz;
						}
						r4.xyzw = unity_SpecCube1.SampleLevel(samplerunity_SpecCube0, r4.xyz, r1.w).xyzw;
						r1.w = r4.w + -1.0;
						r1.w = unity_SpecCube1_HDR.w * r1.w + 1.0;
						r1.w = log2(r1.w);
						r1.w = r1.w * unity_SpecCube1_HDR.y;
						r1.w = exp2(r1.w);
						r1.w = r1.w * unity_SpecCube1_HDR.x;
						r4.xyz = r4.xyz * r1.www;
						r6.xyz = r3.www * r6.xyz + -r4.xyz;
						r7.xyz = unity_SpecCube0_BoxMin.www * r6.xyz + r4.xyz;
					}
					r1.w = dot(v2.xyz, v2.xyz);
					r1.w = rsqrt(r1.w);
					r4.xyz = r1.www * v2.xyz;
					r2.xyz = r2.xyz * v4.xyz + (float3)-0.04;
					r2.xyz = _Metallic.xxx * r2.xyz + (float3)0.04;
					r1.w = -_Metallic.x * 0.96 + 0.96;
					r3.xyz = r1.www * r3.xyz;
					r0.xyz = r0.xyz * r0.www + _WorldSpaceLightPos0.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = max(r0.w, 0.001);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					r0.w = dot(r4.xyz, r1.xyz);
					r1.x = saturate(dot(r4.xyz, _WorldSpaceLightPos0.xyz));
					r1.y = saturate(dot(r4.xyz, r0.xyz));
					r0.x = saturate(dot(_WorldSpaceLightPos0.xyz, r0.xyz));
					r0.y = r0.x * r0.x;
					r0.y = dot(r0.yy, r2.ww);
					r0.y = r0.y + -0.5;
					r0.z = -r1.x + 1.0;
					r1.z = r0.z * r0.z;
					r1.z = r1.z * r1.z;
					r0.z = r0.z * r1.z;
					r0.z = r0.y * r0.z + 1.0;
					r1.z = -abs(r0.w) + 1.0;
					r3.w = r1.z * r1.z;
					r3.w = r3.w * r3.w;
					r1.z = r1.z * r3.w;
					r0.y = r0.y * r1.z + 1.0;
					r0.y = r0.y * r0.z;
					r0.z = r2.w * r2.w;
					r0.z = max(r0.z, 0.002);
					r2.w = -r0.z + 1.0;
					r3.w = abs(r0.w) * r2.w + r0.z;
					r2.w = r1.x * r2.w + r0.z;
					r0.w = abs(r0.w) * r2.w;
					r0.w = r1.x * r3.w + r0.w;
					r0.w = r0.w + 1e-05;
					r0.w = 0.5 / r0.w;
					r2.w = r0.z * r0.z;
					r3.w = r1.y * r2.w + -r1.y;
					r1.y = r3.w * r1.y + 1.0;
					r2.w = r2.w * 0.31830987;
					r1.y = r1.y * r1.y + 1e-07;
					r1.y = r2.w / r1.y;
					r0.w = r0.w * r1.y;
					r0.w = r0.w * 3.1415927;
					r0.yw = r1.xx * r0.yw;
					r0.w = max(r0.w, 0);
					r0.z = r0.z * r0.z + 1.0;
					r0.z = 1.0 / r0.z;
					r1.x = dot(r2.xyz, r2.xyz);
					r1.x = asfloat((uint)((r1.x) != (0)) * 0xffffffffu);
					r1.x = asfloat(asuint(r1.x) & 0x3f800000u);
					r0.w = r0.w * r1.x;
					r1.x = -r1.w + _Glossiness.x;
					r1.x = saturate(r1.x + 1.0);
					r4.xyz = r0.yyy * r5.xyz;
					r5.xyz = r5.xyz * r0.www;
					r0.x = -r0.x + 1.0;
					r0.y = r0.x * r0.x;
					r0.y = r0.y * r0.y;
					r0.x = r0.x * r0.y;
					r6.xyz = -r2.xyz + (float3)1.0;
					r0.xyw = r6.xyz * r0.xxx + r2.xyz;
					r0.xyw = r0.xyw * r5.xyz;
					r0.xyw = r3.xyz * r4.xyz + r0.xyw;
					r3.xyz = r7.xyz * r0.zzz;
					r1.xyw = -r2.xyz + r1.xxx;
					r1.xyz = r1.zzz * r1.xyw + r2.xyz;
					r0.xyz = r3.xyz * r1.xyz + r0.xyw;
					r0.w = v1.z / _ProjectionParams.y;
					r0.w = -r0.w + 1.0;
					r0.w = r0.w * _ProjectionParams.z;
					r0.w = max(r0.w, 0);
					r0.w = r0.w * unity_FogParams.x;
					r0.w = r0.w * -r0.w;
					r0.w = exp2(r0.w);
					r0.xyz = r0.xyz + -unity_FogColor.xyz;
					o0.xyz = r0.www * r0.xyz + unity_FogColor.xyz;
					o0.w = 1.0;
			}
			#elif defined(DIRECTIONAL) && defined(LIGHTPROBE_SH)
			void frag(v2f i, out float4 o0 : SV_Target0)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					float4 v2 = 0;
					float4 v3 = 0;
					float4 v4 = 0;
					float4 v5 = 0;
					float4 v6 = 0;
					float4 v7 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xy = i.TEXCOORD0;
					v2.xyz = i.TEXCOORD1;
					v3.xyz = i.TEXCOORD2;
					v4.xyzw = i.COLOR0;
					v5.xyz = i.TEXCOORD3;
					v6.xyzw = i.TEXCOORD5;
					v7.xyzw = i.TEXCOORD6;
					o0 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0, r7 = 0, r8 = 0, r9 = 0, r10 = 0, r11 = 0, r12 = 0;
					r0.xyz = -v3.xyz + _WorldSpaceCameraPos.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r1.xyz = r0.www * r0.xyz;
					r2.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
					r2.xyz = r2.xyz * _Color.xyz;
					r3.xyz = r2.xyz * v4.xyz;
					r1.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r1.w) != 0u)
					{
						r2.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r4.xyz = v3.yyy * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r4.xyz = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v3.xxx + r4.xyz;
						r4.xyz = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v3.zzz + r4.xyz;
						r4.xyz = r4.xyz + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r4.xyz = (asuint(r2.www) != 0u) ? r4.xyz : v3.xyz;
						r4.xyz = r4.xyz + -unity_ProbeVolumeMin.xyz;
						r4.yzw = r4.xyz * unity_ProbeVolumeSizeInv.xyz;
						r2.w = r4.y * 0.25 + 0.75;
						r3.w = unity_ProbeVolumeParams.z * 0.5 + 0.75;
						r4.x = max(r2.w, r3.w);
						r4.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r4.xzw).xyzw;
					}
					else
					{
						r4.xyzw = (float4)1.0;
					}
					r2.w = saturate(dot(r4.xyzw, unity_OcclusionMaskSelector.xyzw));
					r3.w = -_Glossiness.x + 1.0;
					r4.x = dot(-r1.xyz, v2.xyz);
					r4.x = r4.x + r4.x;
					r4.xyz = v2.xyz * -r4.xxx + -r1.xyz;
					r5.xyz = r2.www * _LightColor0.xyz;
					if (asuint(r1.w) != 0u)
					{
						r1.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r6.xyz = v3.yyy * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r6.xyz = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v3.xxx + r6.xyz;
						r6.xyz = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v3.zzz + r6.xyz;
						r6.xyz = r6.xyz + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r6.xyz = (asuint(r1.www) != 0u) ? r6.xyz : v3.xyz;
						r6.xyz = r6.xyz + -unity_ProbeVolumeMin.xyz;
						r6.yzw = r6.xyz * unity_ProbeVolumeSizeInv.xyz;
						r1.w = r6.y * 0.25;
						r2.w = unity_ProbeVolumeParams.z * 0.5;
						r4.w = -unity_ProbeVolumeParams.z * 0.5 + 0.25;
						r1.w = max(r1.w, r2.w);
						r6.x = min(r4.w, r1.w);
						r7.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r6.xzw).xyzw;
						r8.xyz = r6.xzw + float3(0.25, 0, 0);
						r8.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r8.xyz).xyzw;
						r6.xyz = r6.xzw + float3(0.5, 0, 0);
						r6.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r6.xyz).xyzw;
						r9.xyz = v2.xyz;
						r9.w = 1.0;
						r7.x = dot(r7.xyzw, r9.xyzw);
						r7.y = dot(r8.xyzw, r9.xyzw);
						r7.z = dot(r6.xyzw, r9.xyzw);
					}
					else
					{
						r6.xyz = v2.xyz;
						r6.w = 1.0;
						r7.x = dot(unity_SHAr.xyzw, r6.xyzw);
						r7.y = dot(unity_SHAg.xyzw, r6.xyzw);
						r7.z = dot(unity_SHAb.xyzw, r6.xyzw);
					}
					r6.xyz = r7.xyz + v5.xyz;
					r6.xyz = max(r6.xyz, (float3)0);
					r1.w = asfloat((uint)((0) < (unity_SpecCube0_ProbePosition.w)) * 0xffffffffu);
					if (asuint(r1.w) != 0u)
					{
						r1.w = dot(r4.xyz, r4.xyz);
						r1.w = rsqrt(r1.w);
						r7.xyz = r1.www * r4.xyz;
						r8.xyz = -v3.xyz + unity_SpecCube0_BoxMax.xyz;
						r8.xyz = r8.xyz / r7.xyz;
						r9.xyz = -v3.xyz + unity_SpecCube0_BoxMin.xyz;
						r9.xyz = r9.xyz / r7.xyz;
						r10.xyz = asfloat((uint3)(((float3)0) < (r7.xyz)) * 0xffffffffu);
						r8.xyz = (asuint(r10.xyz) != 0u) ? r8.xyz : r9.xyz;
						r1.w = min(r8.y, r8.x);
						r1.w = min(r8.z, r1.w);
						r8.xyz = v3.xyz + -unity_SpecCube0_ProbePosition.xyz;
						r7.xyz = r7.xyz * r1.www + r8.xyz;
					}
					else
					{
						r7.xyz = r4.xyz;
					}
					r1.w = -r3.w * 0.7 + 1.7;
					r1.w = r1.w * r3.w;
					r1.w = r1.w * 6.0;
					r7.xyzw = unity_SpecCube0.SampleLevel(samplerunity_SpecCube0, r7.xyz, r1.w).xyzw;
					r2.w = r7.w + -1.0;
					r2.w = unity_SpecCube0_HDR.w * r2.w + 1.0;
					r2.w = log2(r2.w);
					r2.w = r2.w * unity_SpecCube0_HDR.y;
					r2.w = exp2(r2.w);
					r2.w = r2.w * unity_SpecCube0_HDR.x;
					r8.xyz = r7.xyz * r2.www;
					r4.w = asfloat((uint)((unity_SpecCube0_BoxMin.w) < (0.99999)) * 0xffffffffu);
					if (asuint(r4.w) != 0u)
					{
						r4.w = asfloat((uint)((0) < (unity_SpecCube1_ProbePosition.w)) * 0xffffffffu);
						if (asuint(r4.w) != 0u)
						{
							r4.w = dot(r4.xyz, r4.xyz);
							r4.w = rsqrt(r4.w);
							r9.xyz = r4.www * r4.xyz;
							r10.xyz = -v3.xyz + unity_SpecCube1_BoxMax.xyz;
							r10.xyz = r10.xyz / r9.xyz;
							r11.xyz = -v3.xyz + unity_SpecCube1_BoxMin.xyz;
							r11.xyz = r11.xyz / r9.xyz;
							r12.xyz = asfloat((uint3)(((float3)0) < (r9.xyz)) * 0xffffffffu);
							r10.xyz = (asuint(r12.xyz) != 0u) ? r10.xyz : r11.xyz;
							r4.w = min(r10.y, r10.x);
							r4.w = min(r10.z, r4.w);
							r10.xyz = v3.xyz + -unity_SpecCube1_ProbePosition.xyz;
							r4.xyz = r9.xyz * r4.www + r10.xyz;
						}
						r4.xyzw = unity_SpecCube1.SampleLevel(samplerunity_SpecCube0, r4.xyz, r1.w).xyzw;
						r1.w = r4.w + -1.0;
						r1.w = unity_SpecCube1_HDR.w * r1.w + 1.0;
						r1.w = log2(r1.w);
						r1.w = r1.w * unity_SpecCube1_HDR.y;
						r1.w = exp2(r1.w);
						r1.w = r1.w * unity_SpecCube1_HDR.x;
						r4.xyz = r4.xyz * r1.www;
						r7.xyz = r2.www * r7.xyz + -r4.xyz;
						r8.xyz = unity_SpecCube0_BoxMin.www * r7.xyz + r4.xyz;
					}
					r1.w = dot(v2.xyz, v2.xyz);
					r1.w = rsqrt(r1.w);
					r4.xyz = r1.www * v2.xyz;
					r2.xyz = r2.xyz * v4.xyz + (float3)-0.04;
					r2.xyz = _Metallic.xxx * r2.xyz + (float3)0.04;
					r1.w = -_Metallic.x * 0.96 + 0.96;
					r3.xyz = r1.www * r3.xyz;
					r0.xyz = r0.xyz * r0.www + _WorldSpaceLightPos0.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = max(r0.w, 0.001);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					r0.w = dot(r4.xyz, r1.xyz);
					r1.x = saturate(dot(r4.xyz, _WorldSpaceLightPos0.xyz));
					r1.y = saturate(dot(r4.xyz, r0.xyz));
					r0.x = saturate(dot(_WorldSpaceLightPos0.xyz, r0.xyz));
					r0.y = r0.x * r0.x;
					r0.y = dot(r0.yy, r3.ww);
					r0.y = r0.y + -0.5;
					r0.z = -r1.x + 1.0;
					r1.z = r0.z * r0.z;
					r1.z = r1.z * r1.z;
					r0.z = r0.z * r1.z;
					r0.z = r0.y * r0.z + 1.0;
					r1.z = -abs(r0.w) + 1.0;
					r2.w = r1.z * r1.z;
					r2.w = r2.w * r2.w;
					r1.z = r1.z * r2.w;
					r0.y = r0.y * r1.z + 1.0;
					r0.y = r0.y * r0.z;
					r0.z = r3.w * r3.w;
					r0.z = max(r0.z, 0.002);
					r2.w = -r0.z + 1.0;
					r3.w = abs(r0.w) * r2.w + r0.z;
					r2.w = r1.x * r2.w + r0.z;
					r0.w = abs(r0.w) * r2.w;
					r0.w = r1.x * r3.w + r0.w;
					r0.w = r0.w + 1e-05;
					r0.w = 0.5 / r0.w;
					r2.w = r0.z * r0.z;
					r3.w = r1.y * r2.w + -r1.y;
					r1.y = r3.w * r1.y + 1.0;
					r2.w = r2.w * 0.31830987;
					r1.y = r1.y * r1.y + 1e-07;
					r1.y = r2.w / r1.y;
					r0.w = r0.w * r1.y;
					r0.w = r0.w * 3.1415927;
					r0.yw = r1.xx * r0.yw;
					r0.w = max(r0.w, 0);
					r0.z = r0.z * r0.z + 1.0;
					r0.z = 1.0 / r0.z;
					r1.x = dot(r2.xyz, r2.xyz);
					r1.x = asfloat((uint)((r1.x) != (0)) * 0xffffffffu);
					r1.x = asfloat(asuint(r1.x) & 0x3f800000u);
					r0.w = r0.w * r1.x;
					r1.x = -r1.w + _Glossiness.x;
					r1.x = saturate(r1.x + 1.0);
					r4.xyz = r5.xyz * r0.yyy + r6.xyz;
					r5.xyz = r5.xyz * r0.www;
					r0.x = -r0.x + 1.0;
					r0.y = r0.x * r0.x;
					r0.y = r0.y * r0.y;
					r0.x = r0.x * r0.y;
					r6.xyz = -r2.xyz + (float3)1.0;
					r0.xyw = r6.xyz * r0.xxx + r2.xyz;
					r0.xyw = r0.xyw * r5.xyz;
					r0.xyw = r3.xyz * r4.xyz + r0.xyw;
					r3.xyz = r8.xyz * r0.zzz;
					r1.xyw = -r2.xyz + r1.xxx;
					r1.xyz = r1.zzz * r1.xyw + r2.xyz;
					o0.xyz = r3.xyz * r1.xyz + r0.xyw;
					o0.w = 1.0;
			}
			#elif defined(DIRECTIONAL) && defined(SHADOWS_SCREEN)
			void frag(v2f i, out float4 o0 : SV_Target0)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					float4 v2 = 0;
					float4 v3 = 0;
					float4 v4 = 0;
					float4 v5 = 0;
					float4 v6 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xy = i.TEXCOORD0;
					v2.xyz = i.TEXCOORD1;
					v3.xyz = i.TEXCOORD2;
					v4.xyzw = i.COLOR0;
					v5.xyzw = i.TEXCOORD5;
					v6.xyzw = i.TEXCOORD6;
					o0 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0, r7 = 0, r8 = 0, r9 = 0, r10 = 0, r11 = 0;
					r0.xyz = -v3.xyz + _WorldSpaceCameraPos.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r1.xyz = r0.www * r0.xyz;
					r2.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
					r2.xyz = r2.xyz * _Color.xyz;
					r3.xyz = r2.xyz * v4.xyz;
					r4.x = transpose(unity_MatrixV)[0].z;
					r4.y = transpose(unity_MatrixV)[1].z;
					r4.z = transpose(unity_MatrixV)[2].z;
					r1.w = dot(r0.xyz, r4.xyz);
					r4.xyz = v3.xyz + -unity_ShadowFadeCenterAndType.xyz;
					r2.w = dot(r4.xyz, r4.xyz);
					r2.w = sqrt(r2.w);
					r2.w = -r1.w + r2.w;
					r1.w = unity_ShadowFadeCenterAndType.w * r2.w + r1.w;
					r1.w = saturate(r1.w * _LightShadowData.z + _LightShadowData.w);
					r2.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r2.w) != 0u)
					{
						r2.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r4.xyz = v3.yyy * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r4.xyz = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v3.xxx + r4.xyz;
						r4.xyz = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v3.zzz + r4.xyz;
						r4.xyz = r4.xyz + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r4.xyz = (asuint(r2.www) != 0u) ? r4.xyz : v3.xyz;
						r4.xyz = r4.xyz + -unity_ProbeVolumeMin.xyz;
						r4.yzw = r4.xyz * unity_ProbeVolumeSizeInv.xyz;
						r2.w = r4.y * 0.25 + 0.75;
						r3.w = unity_ProbeVolumeParams.z * 0.5 + 0.75;
						r4.x = max(r2.w, r3.w);
						r4.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r4.xzw).xyzw;
					}
					else
					{
						r4.xyzw = (float4)1.0;
					}
					r2.w = saturate(dot(r4.xyzw, unity_OcclusionMaskSelector.xyzw));
					r4.xy = v5.xy / v5.ww;
					r4.xyzw = _ShadowMapTexture.Sample(sampler_ShadowMapTexture, r4.xy).xyzw;
					r2.w = r2.w + -r4.x;
					r1.w = r1.w * r2.w + r4.x;
					r2.w = -_Glossiness.x + 1.0;
					r3.w = dot(-r1.xyz, v2.xyz);
					r3.w = r3.w + r3.w;
					r4.xyz = v2.xyz * -r3.www + -r1.xyz;
					r5.xyz = r1.www * _LightColor0.xyz;
					r1.w = asfloat((uint)((0) < (unity_SpecCube0_ProbePosition.w)) * 0xffffffffu);
					if (asuint(r1.w) != 0u)
					{
						r1.w = dot(r4.xyz, r4.xyz);
						r1.w = rsqrt(r1.w);
						r6.xyz = r1.www * r4.xyz;
						r7.xyz = -v3.xyz + unity_SpecCube0_BoxMax.xyz;
						r7.xyz = r7.xyz / r6.xyz;
						r8.xyz = -v3.xyz + unity_SpecCube0_BoxMin.xyz;
						r8.xyz = r8.xyz / r6.xyz;
						r9.xyz = asfloat((uint3)(((float3)0) < (r6.xyz)) * 0xffffffffu);
						r7.xyz = (asuint(r9.xyz) != 0u) ? r7.xyz : r8.xyz;
						r1.w = min(r7.y, r7.x);
						r1.w = min(r7.z, r1.w);
						r7.xyz = v3.xyz + -unity_SpecCube0_ProbePosition.xyz;
						r6.xyz = r6.xyz * r1.www + r7.xyz;
					}
					else
					{
						r6.xyz = r4.xyz;
					}
					r1.w = -r2.w * 0.7 + 1.7;
					r1.w = r1.w * r2.w;
					r1.w = r1.w * 6.0;
					r6.xyzw = unity_SpecCube0.SampleLevel(samplerunity_SpecCube0, r6.xyz, r1.w).xyzw;
					r3.w = r6.w + -1.0;
					r3.w = unity_SpecCube0_HDR.w * r3.w + 1.0;
					r3.w = log2(r3.w);
					r3.w = r3.w * unity_SpecCube0_HDR.y;
					r3.w = exp2(r3.w);
					r3.w = r3.w * unity_SpecCube0_HDR.x;
					r7.xyz = r6.xyz * r3.www;
					r4.w = asfloat((uint)((unity_SpecCube0_BoxMin.w) < (0.99999)) * 0xffffffffu);
					if (asuint(r4.w) != 0u)
					{
						r4.w = asfloat((uint)((0) < (unity_SpecCube1_ProbePosition.w)) * 0xffffffffu);
						if (asuint(r4.w) != 0u)
						{
							r4.w = dot(r4.xyz, r4.xyz);
							r4.w = rsqrt(r4.w);
							r8.xyz = r4.www * r4.xyz;
							r9.xyz = -v3.xyz + unity_SpecCube1_BoxMax.xyz;
							r9.xyz = r9.xyz / r8.xyz;
							r10.xyz = -v3.xyz + unity_SpecCube1_BoxMin.xyz;
							r10.xyz = r10.xyz / r8.xyz;
							r11.xyz = asfloat((uint3)(((float3)0) < (r8.xyz)) * 0xffffffffu);
							r9.xyz = (asuint(r11.xyz) != 0u) ? r9.xyz : r10.xyz;
							r4.w = min(r9.y, r9.x);
							r4.w = min(r9.z, r4.w);
							r9.xyz = v3.xyz + -unity_SpecCube1_ProbePosition.xyz;
							r4.xyz = r8.xyz * r4.www + r9.xyz;
						}
						r4.xyzw = unity_SpecCube1.SampleLevel(samplerunity_SpecCube0, r4.xyz, r1.w).xyzw;
						r1.w = r4.w + -1.0;
						r1.w = unity_SpecCube1_HDR.w * r1.w + 1.0;
						r1.w = log2(r1.w);
						r1.w = r1.w * unity_SpecCube1_HDR.y;
						r1.w = exp2(r1.w);
						r1.w = r1.w * unity_SpecCube1_HDR.x;
						r4.xyz = r4.xyz * r1.www;
						r6.xyz = r3.www * r6.xyz + -r4.xyz;
						r7.xyz = unity_SpecCube0_BoxMin.www * r6.xyz + r4.xyz;
					}
					r1.w = dot(v2.xyz, v2.xyz);
					r1.w = rsqrt(r1.w);
					r4.xyz = r1.www * v2.xyz;
					r2.xyz = r2.xyz * v4.xyz + (float3)-0.04;
					r2.xyz = _Metallic.xxx * r2.xyz + (float3)0.04;
					r1.w = -_Metallic.x * 0.96 + 0.96;
					r3.xyz = r1.www * r3.xyz;
					r0.xyz = r0.xyz * r0.www + _WorldSpaceLightPos0.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = max(r0.w, 0.001);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					r0.w = dot(r4.xyz, r1.xyz);
					r1.x = saturate(dot(r4.xyz, _WorldSpaceLightPos0.xyz));
					r1.y = saturate(dot(r4.xyz, r0.xyz));
					r0.x = saturate(dot(_WorldSpaceLightPos0.xyz, r0.xyz));
					r0.y = r0.x * r0.x;
					r0.y = dot(r0.yy, r2.ww);
					r0.y = r0.y + -0.5;
					r0.z = -r1.x + 1.0;
					r1.z = r0.z * r0.z;
					r1.z = r1.z * r1.z;
					r0.z = r0.z * r1.z;
					r0.z = r0.y * r0.z + 1.0;
					r1.z = -abs(r0.w) + 1.0;
					r3.w = r1.z * r1.z;
					r3.w = r3.w * r3.w;
					r1.z = r1.z * r3.w;
					r0.y = r0.y * r1.z + 1.0;
					r0.y = r0.y * r0.z;
					r0.z = r2.w * r2.w;
					r0.z = max(r0.z, 0.002);
					r2.w = -r0.z + 1.0;
					r3.w = abs(r0.w) * r2.w + r0.z;
					r2.w = r1.x * r2.w + r0.z;
					r0.w = abs(r0.w) * r2.w;
					r0.w = r1.x * r3.w + r0.w;
					r0.w = r0.w + 1e-05;
					r0.w = 0.5 / r0.w;
					r2.w = r0.z * r0.z;
					r3.w = r1.y * r2.w + -r1.y;
					r1.y = r3.w * r1.y + 1.0;
					r2.w = r2.w * 0.31830987;
					r1.y = r1.y * r1.y + 1e-07;
					r1.y = r2.w / r1.y;
					r0.w = r0.w * r1.y;
					r0.w = r0.w * 3.1415927;
					r0.yw = r1.xx * r0.yw;
					r0.w = max(r0.w, 0);
					r0.z = r0.z * r0.z + 1.0;
					r0.z = 1.0 / r0.z;
					r1.x = dot(r2.xyz, r2.xyz);
					r1.x = asfloat((uint)((r1.x) != (0)) * 0xffffffffu);
					r1.x = asfloat(asuint(r1.x) & 0x3f800000u);
					r0.w = r0.w * r1.x;
					r1.x = -r1.w + 1.0;
					r1.x = saturate(r1.x + _Glossiness.x);
					r4.xyz = r0.yyy * r5.xyz;
					r5.xyz = r5.xyz * r0.www;
					r0.x = -r0.x + 1.0;
					r0.y = r0.x * r0.x;
					r0.y = r0.y * r0.y;
					r0.x = r0.x * r0.y;
					r6.xyz = -r2.xyz + (float3)1.0;
					r0.xyw = r6.xyz * r0.xxx + r2.xyz;
					r0.xyw = r0.xyw * r5.xyz;
					r0.xyw = r3.xyz * r4.xyz + r0.xyw;
					r3.xyz = r7.xyz * r0.zzz;
					r1.xyw = -r2.xyz + r1.xxx;
					r1.xyz = r1.zzz * r1.xyw + r2.xyz;
					o0.xyz = r3.xyz * r1.xyz + r0.xyw;
					o0.w = 1.0;
			}
			#else // DIRECTIONAL
			void frag(v2f i, out float4 o0 : SV_Target0)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					float4 v2 = 0;
					float4 v3 = 0;
					float4 v4 = 0;
					float4 v5 = 0;
					float4 v6 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xy = i.TEXCOORD0;
					v2.xyz = i.TEXCOORD1;
					v3.xyz = i.TEXCOORD2;
					v4.xyzw = i.COLOR0;
					v5.xyzw = i.TEXCOORD5;
					v6.xyzw = i.TEXCOORD6;
					o0 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0, r7 = 0, r8 = 0, r9 = 0, r10 = 0, r11 = 0;
					r0.xyz = -v3.xyz + _WorldSpaceCameraPos.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r1.xyz = r0.www * r0.xyz;
					r2.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
					r2.xyz = r2.xyz * _Color.xyz;
					r3.xyz = r2.xyz * v4.xyz;
					r1.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r1.w) != 0u)
					{
						r1.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r4.xyz = v3.yyy * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r4.xyz = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v3.xxx + r4.xyz;
						r4.xyz = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v3.zzz + r4.xyz;
						r4.xyz = r4.xyz + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r4.xyz = (asuint(r1.www) != 0u) ? r4.xyz : v3.xyz;
						r4.xyz = r4.xyz + -unity_ProbeVolumeMin.xyz;
						r4.yzw = r4.xyz * unity_ProbeVolumeSizeInv.xyz;
						r1.w = r4.y * 0.25 + 0.75;
						r2.w = unity_ProbeVolumeParams.z * 0.5 + 0.75;
						r4.x = max(r1.w, r2.w);
						r4.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r4.xzw).xyzw;
					}
					else
					{
						r4.xyzw = (float4)1.0;
					}
					r1.w = saturate(dot(r4.xyzw, unity_OcclusionMaskSelector.xyzw));
					r2.w = -_Glossiness.x + 1.0;
					r3.w = dot(-r1.xyz, v2.xyz);
					r3.w = r3.w + r3.w;
					r4.xyz = v2.xyz * -r3.www + -r1.xyz;
					r5.xyz = r1.www * _LightColor0.xyz;
					r1.w = asfloat((uint)((0) < (unity_SpecCube0_ProbePosition.w)) * 0xffffffffu);
					if (asuint(r1.w) != 0u)
					{
						r1.w = dot(r4.xyz, r4.xyz);
						r1.w = rsqrt(r1.w);
						r6.xyz = r1.www * r4.xyz;
						r7.xyz = -v3.xyz + unity_SpecCube0_BoxMax.xyz;
						r7.xyz = r7.xyz / r6.xyz;
						r8.xyz = -v3.xyz + unity_SpecCube0_BoxMin.xyz;
						r8.xyz = r8.xyz / r6.xyz;
						r9.xyz = asfloat((uint3)(((float3)0) < (r6.xyz)) * 0xffffffffu);
						r7.xyz = (asuint(r9.xyz) != 0u) ? r7.xyz : r8.xyz;
						r1.w = min(r7.y, r7.x);
						r1.w = min(r7.z, r1.w);
						r7.xyz = v3.xyz + -unity_SpecCube0_ProbePosition.xyz;
						r6.xyz = r6.xyz * r1.www + r7.xyz;
					}
					else
					{
						r6.xyz = r4.xyz;
					}
					r1.w = -r2.w * 0.7 + 1.7;
					r1.w = r1.w * r2.w;
					r1.w = r1.w * 6.0;
					r6.xyzw = unity_SpecCube0.SampleLevel(samplerunity_SpecCube0, r6.xyz, r1.w).xyzw;
					r3.w = r6.w + -1.0;
					r3.w = unity_SpecCube0_HDR.w * r3.w + 1.0;
					r3.w = log2(r3.w);
					r3.w = r3.w * unity_SpecCube0_HDR.y;
					r3.w = exp2(r3.w);
					r3.w = r3.w * unity_SpecCube0_HDR.x;
					r7.xyz = r6.xyz * r3.www;
					r4.w = asfloat((uint)((unity_SpecCube0_BoxMin.w) < (0.99999)) * 0xffffffffu);
					if (asuint(r4.w) != 0u)
					{
						r4.w = asfloat((uint)((0) < (unity_SpecCube1_ProbePosition.w)) * 0xffffffffu);
						if (asuint(r4.w) != 0u)
						{
							r4.w = dot(r4.xyz, r4.xyz);
							r4.w = rsqrt(r4.w);
							r8.xyz = r4.www * r4.xyz;
							r9.xyz = -v3.xyz + unity_SpecCube1_BoxMax.xyz;
							r9.xyz = r9.xyz / r8.xyz;
							r10.xyz = -v3.xyz + unity_SpecCube1_BoxMin.xyz;
							r10.xyz = r10.xyz / r8.xyz;
							r11.xyz = asfloat((uint3)(((float3)0) < (r8.xyz)) * 0xffffffffu);
							r9.xyz = (asuint(r11.xyz) != 0u) ? r9.xyz : r10.xyz;
							r4.w = min(r9.y, r9.x);
							r4.w = min(r9.z, r4.w);
							r9.xyz = v3.xyz + -unity_SpecCube1_ProbePosition.xyz;
							r4.xyz = r8.xyz * r4.www + r9.xyz;
						}
						r4.xyzw = unity_SpecCube1.SampleLevel(samplerunity_SpecCube0, r4.xyz, r1.w).xyzw;
						r1.w = r4.w + -1.0;
						r1.w = unity_SpecCube1_HDR.w * r1.w + 1.0;
						r1.w = log2(r1.w);
						r1.w = r1.w * unity_SpecCube1_HDR.y;
						r1.w = exp2(r1.w);
						r1.w = r1.w * unity_SpecCube1_HDR.x;
						r4.xyz = r4.xyz * r1.www;
						r6.xyz = r3.www * r6.xyz + -r4.xyz;
						r7.xyz = unity_SpecCube0_BoxMin.www * r6.xyz + r4.xyz;
					}
					r1.w = dot(v2.xyz, v2.xyz);
					r1.w = rsqrt(r1.w);
					r4.xyz = r1.www * v2.xyz;
					r2.xyz = r2.xyz * v4.xyz + (float3)-0.04;
					r2.xyz = _Metallic.xxx * r2.xyz + (float3)0.04;
					r1.w = -_Metallic.x * 0.96 + 0.96;
					r3.xyz = r1.www * r3.xyz;
					r0.xyz = r0.xyz * r0.www + _WorldSpaceLightPos0.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = max(r0.w, 0.001);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					r0.w = dot(r4.xyz, r1.xyz);
					r1.x = saturate(dot(r4.xyz, _WorldSpaceLightPos0.xyz));
					r1.y = saturate(dot(r4.xyz, r0.xyz));
					r0.x = saturate(dot(_WorldSpaceLightPos0.xyz, r0.xyz));
					r0.y = r0.x * r0.x;
					r0.y = dot(r0.yy, r2.ww);
					r0.y = r0.y + -0.5;
					r0.z = -r1.x + 1.0;
					r1.z = r0.z * r0.z;
					r1.z = r1.z * r1.z;
					r0.z = r0.z * r1.z;
					r0.z = r0.y * r0.z + 1.0;
					r1.z = -abs(r0.w) + 1.0;
					r3.w = r1.z * r1.z;
					r3.w = r3.w * r3.w;
					r1.z = r1.z * r3.w;
					r0.y = r0.y * r1.z + 1.0;
					r0.y = r0.y * r0.z;
					r0.z = r2.w * r2.w;
					r0.z = max(r0.z, 0.002);
					r2.w = -r0.z + 1.0;
					r3.w = abs(r0.w) * r2.w + r0.z;
					r2.w = r1.x * r2.w + r0.z;
					r0.w = abs(r0.w) * r2.w;
					r0.w = r1.x * r3.w + r0.w;
					r0.w = r0.w + 1e-05;
					r0.w = 0.5 / r0.w;
					r2.w = r0.z * r0.z;
					r3.w = r1.y * r2.w + -r1.y;
					r1.y = r3.w * r1.y + 1.0;
					r2.w = r2.w * 0.31830987;
					r1.y = r1.y * r1.y + 1e-07;
					r1.y = r2.w / r1.y;
					r0.w = r0.w * r1.y;
					r0.w = r0.w * 3.1415927;
					r0.yw = r1.xx * r0.yw;
					r0.w = max(r0.w, 0);
					r0.z = r0.z * r0.z + 1.0;
					r0.z = 1.0 / r0.z;
					r1.x = dot(r2.xyz, r2.xyz);
					r1.x = asfloat((uint)((r1.x) != (0)) * 0xffffffffu);
					r1.x = asfloat(asuint(r1.x) & 0x3f800000u);
					r0.w = r0.w * r1.x;
					r1.x = -r1.w + _Glossiness.x;
					r1.x = saturate(r1.x + 1.0);
					r4.xyz = r0.yyy * r5.xyz;
					r5.xyz = r5.xyz * r0.www;
					r0.x = -r0.x + 1.0;
					r0.y = r0.x * r0.x;
					r0.y = r0.y * r0.y;
					r0.x = r0.x * r0.y;
					r6.xyz = -r2.xyz + (float3)1.0;
					r0.xyw = r6.xyz * r0.xxx + r2.xyz;
					r0.xyw = r0.xyw * r5.xyz;
					r0.xyw = r3.xyz * r4.xyz + r0.xyw;
					r3.xyz = r7.xyz * r0.zzz;
					r1.xyw = -r2.xyz + r1.xxx;
					r1.xyz = r1.zzz * r1.xyw + r2.xyz;
					o0.xyz = r3.xyz * r1.xyz + r0.xyw;
					o0.w = 1.0;
			}
			#endif
			ENDCG
		}
		Pass
		{
			Name "FORWARD"
			Tags { "LightMode"="ForwardAdd" "SHADOWSUPPORT"="true" }
			Blend One One
			ZTest LEqual
			ZWrite Off
			Cull Back
			CGPROGRAM
			#pragma vertex vert
			#pragma fragment frag
			#pragma target 4.0
			#pragma only_renderers d3d11
			#pragma multi_compile _ DIRECTIONAL DIRECTIONAL_COOKIE POINT POINT_COOKIE SHADOWS_DEPTH
			#pragma multi_compile _ FOG_EXP2
			#pragma multi_compile _ SHADOWS_CUBE SHADOWS_SCREEN SPOT
			#pragma multi_compile _ SHADOWS_SOFT

			float4 _MainTex_ST;
			float4x4 unity_WorldToLight;
			Texture2D _MainTex; SamplerState sampler_MainTex;
			float4 _Color;
			float4 _LightColor0;
			float _Metallic;
			float _Glossiness;
			Texture2D _LightTextureB0; SamplerState sampler_LightTextureB0;
			float4 _ShadowMapTexture_TexelSize;

			#if defined(FOG_EXP2) && defined(POINT) && defined(SHADOWS_CUBE) && defined(SHADOWS_SOFT)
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
				float2 TEXCOORD0 : TEXCOORD0;
				float TEXCOORD5 : TEXCOORD5;
				float3 TEXCOORD1 : TEXCOORD1;
				float3 TEXCOORD2 : TEXCOORD2;
				float4 COLOR0 : COLOR0;
				float3 TEXCOORD3 : TEXCOORD3;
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
					float4 o5 = 0;
					float4 o6 = 0;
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
					o1.z = r1.z;
					o1.xy = v3.xy * _MainTex_ST.xy + _MainTex_ST.zw;
					r1.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r1.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r1.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r1.w = dot(r1.xyz, r1.xyz);
					r1.w = rsqrt(r1.w);
					o2.xyz = r1.www * r1.xyz;
					o3.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xyzw = transpose(unity_ObjectToWorld)[3].xyzw * v0.wwww + r0.xyzw;
					o4.xyzw = v7.xyzw;
					r1.xyz = r0.yyy * transpose(unity_WorldToLight)[1].xyz;
					r1.xyz = transpose(unity_WorldToLight)[0].xyz * r0.xxx + r1.xyz;
					r0.xyz = transpose(unity_WorldToLight)[2].xyz * r0.zzz + r1.xyz;
					o5.xyz = transpose(unity_WorldToLight)[3].xyz * r0.www + r0.xyz;
					o6.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xy;
					o.TEXCOORD5 = o1.z;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD2 = o3.xyz;
					o.COLOR0 = o4.xyzw;
					o.TEXCOORD3 = o5.xyz;
					o.TEXCOORD4 = o6.xyzw;
					return o;
			}
			#elif defined(FOG_EXP2) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && defined(SHADOWS_SOFT)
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
				float2 TEXCOORD0 : TEXCOORD0;
				float TEXCOORD5 : TEXCOORD5;
				float3 TEXCOORD1 : TEXCOORD1;
				float3 TEXCOORD2 : TEXCOORD2;
				float4 COLOR0 : COLOR0;
				float3 TEXCOORD3 : TEXCOORD3;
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
					float4 o5 = 0;
					float4 o6 = 0;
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
					o1.z = r1.z;
					o1.xy = v3.xy * _MainTex_ST.xy + _MainTex_ST.zw;
					r1.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r1.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r1.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r1.w = dot(r1.xyz, r1.xyz);
					r1.w = rsqrt(r1.w);
					o2.xyz = r1.www * r1.xyz;
					o3.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xyzw = transpose(unity_ObjectToWorld)[3].xyzw * v0.wwww + r0.xyzw;
					o4.xyzw = v7.xyzw;
					r1.xyz = r0.yyy * transpose(unity_WorldToLight)[1].xyz;
					r1.xyz = transpose(unity_WorldToLight)[0].xyz * r0.xxx + r1.xyz;
					r0.xyz = transpose(unity_WorldToLight)[2].xyz * r0.zzz + r1.xyz;
					o5.xyz = transpose(unity_WorldToLight)[3].xyz * r0.www + r0.xyz;
					o6.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xy;
					o.TEXCOORD5 = o1.z;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD2 = o3.xyz;
					o.COLOR0 = o4.xyzw;
					o.TEXCOORD3 = o5.xyz;
					o.TEXCOORD4 = o6.xyzw;
					return o;
			}
			#elif defined(FOG_EXP2) && defined(SHADOWS_DEPTH) && defined(SHADOWS_SOFT) && defined(SPOT)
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
				float2 TEXCOORD0 : TEXCOORD0;
				float TEXCOORD5 : TEXCOORD5;
				float3 TEXCOORD1 : TEXCOORD1;
				float3 TEXCOORD2 : TEXCOORD2;
				float4 COLOR0 : COLOR0;
				float4 TEXCOORD3 : TEXCOORD3;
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
					float4 o5 = 0;
					float4 o6 = 0;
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
					o1.z = r1.z;
					o1.xy = v3.xy * _MainTex_ST.xy + _MainTex_ST.zw;
					r1.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r1.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r1.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r1.w = dot(r1.xyz, r1.xyz);
					r1.w = rsqrt(r1.w);
					o2.xyz = r1.www * r1.xyz;
					o3.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xyzw = transpose(unity_ObjectToWorld)[3].xyzw * v0.wwww + r0.xyzw;
					o4.xyzw = v7.xyzw;
					r1.xyzw = r0.yyyy * transpose(unity_WorldToLight)[1].xyzw;
					r1.xyzw = transpose(unity_WorldToLight)[0].xyzw * r0.xxxx + r1.xyzw;
					r1.xyzw = transpose(unity_WorldToLight)[2].xyzw * r0.zzzz + r1.xyzw;
					o5.xyzw = transpose(unity_WorldToLight)[3].xyzw * r0.wwww + r1.xyzw;
					o6.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xy;
					o.TEXCOORD5 = o1.z;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD2 = o3.xyz;
					o.COLOR0 = o4.xyzw;
					o.TEXCOORD3 = o5.xyzw;
					o.TEXCOORD4 = o6.xyzw;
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
				float2 TEXCOORD0 : TEXCOORD0;
				float TEXCOORD5 : TEXCOORD5;
				float3 TEXCOORD1 : TEXCOORD1;
				float3 TEXCOORD2 : TEXCOORD2;
				float4 COLOR0 : COLOR0;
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
					float4 o5 = 0;
					float4 r0 = 0, r1 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r1.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					o3.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xyzw = r1.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[0].xyzw * r1.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[2].xyzw * r1.zzzz + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[3].xyzw * r1.wwww + r0.xyzw;
					o0.xyzw = r0.xyzw;
					o1.z = r0.z;
					o5.zw = r0.zw;
					o1.xy = v3.xy * _MainTex_ST.xy + _MainTex_ST.zw;
					r1.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r1.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r1.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r0.z = dot(r1.xyz, r1.xyz);
					r0.z = rsqrt(r0.z);
					o2.xyz = r0.zzz * r1.xyz;
					o4.xyzw = v7.xyzw;
					r0.y = r0.y * _ProjectionParams.x;
					r0.xz = r0.xw * (float2)0.5;
					r0.w = r0.y * 0.5;
					o5.xy = r0.zz + r0.xw;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xy;
					o.TEXCOORD5 = o1.z;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD2 = o3.xyz;
					o.COLOR0 = o4.xyzw;
					o.TEXCOORD4 = o5.xyzw;
					return o;
			}
			#elif defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP2) && defined(SHADOWS_SCREEN)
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
				float2 TEXCOORD0 : TEXCOORD0;
				float2 TEXCOORD3 : TEXCOORD3;
				float3 TEXCOORD1 : TEXCOORD1;
				float TEXCOORD5 : TEXCOORD5;
				float3 TEXCOORD2 : TEXCOORD2;
				float4 COLOR0 : COLOR0;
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
					float4 o5 = 0;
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
					r2.xyzw = transpose(unity_ObjectToWorld)[3].xyzw * v0.wwww + r0.xyzw;
					o3.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xy = r2.yy * transpose(unity_WorldToLight)[1].xy;
					r0.xy = transpose(unity_WorldToLight)[0].xy * r2.xx + r0.xy;
					r0.xy = transpose(unity_WorldToLight)[2].xy * r2.zz + r0.xy;
					o1.zw = transpose(unity_WorldToLight)[3].xy * r2.ww + r0.xy;
					o1.xy = v3.xy * _MainTex_ST.xy + _MainTex_ST.zw;
					r0.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r0.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r0.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					o2.xyz = r0.www * r0.xyz;
					o2.w = r1.z;
					o4.xyzw = v7.xyzw;
					r0.x = r1.y * _ProjectionParams.x;
					r0.w = r0.x * 0.5;
					r0.xz = r1.xw * (float2)0.5;
					o5.zw = r1.zw;
					o5.xy = r0.zz + r0.xw;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xy;
					o.TEXCOORD3 = o1.zw;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD5 = o2.w;
					o.TEXCOORD2 = o3.xyz;
					o.COLOR0 = o4.xyzw;
					o.TEXCOORD4 = o5.xyzw;
					return o;
			}
			#elif defined(FOG_EXP2) && defined(POINT) && defined(SHADOWS_CUBE)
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
				float2 TEXCOORD0 : TEXCOORD0;
				float TEXCOORD5 : TEXCOORD5;
				float3 TEXCOORD1 : TEXCOORD1;
				float3 TEXCOORD2 : TEXCOORD2;
				float4 COLOR0 : COLOR0;
				float3 TEXCOORD3 : TEXCOORD3;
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
					float4 o5 = 0;
					float4 o6 = 0;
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
					o1.z = r1.z;
					o1.xy = v3.xy * _MainTex_ST.xy + _MainTex_ST.zw;
					r1.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r1.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r1.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r1.w = dot(r1.xyz, r1.xyz);
					r1.w = rsqrt(r1.w);
					o2.xyz = r1.www * r1.xyz;
					o3.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xyzw = transpose(unity_ObjectToWorld)[3].xyzw * v0.wwww + r0.xyzw;
					o4.xyzw = v7.xyzw;
					r1.xyz = r0.yyy * transpose(unity_WorldToLight)[1].xyz;
					r1.xyz = transpose(unity_WorldToLight)[0].xyz * r0.xxx + r1.xyz;
					r0.xyz = transpose(unity_WorldToLight)[2].xyz * r0.zzz + r1.xyz;
					o5.xyz = transpose(unity_WorldToLight)[3].xyz * r0.www + r0.xyz;
					o6.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xy;
					o.TEXCOORD5 = o1.z;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD2 = o3.xyz;
					o.COLOR0 = o4.xyzw;
					o.TEXCOORD3 = o5.xyz;
					o.TEXCOORD4 = o6.xyzw;
					return o;
			}
			#elif defined(FOG_EXP2) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE)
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
				float2 TEXCOORD0 : TEXCOORD0;
				float TEXCOORD5 : TEXCOORD5;
				float3 TEXCOORD1 : TEXCOORD1;
				float3 TEXCOORD2 : TEXCOORD2;
				float4 COLOR0 : COLOR0;
				float3 TEXCOORD3 : TEXCOORD3;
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
					float4 o5 = 0;
					float4 o6 = 0;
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
					o1.z = r1.z;
					o1.xy = v3.xy * _MainTex_ST.xy + _MainTex_ST.zw;
					r1.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r1.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r1.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r1.w = dot(r1.xyz, r1.xyz);
					r1.w = rsqrt(r1.w);
					o2.xyz = r1.www * r1.xyz;
					o3.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xyzw = transpose(unity_ObjectToWorld)[3].xyzw * v0.wwww + r0.xyzw;
					o4.xyzw = v7.xyzw;
					r1.xyz = r0.yyy * transpose(unity_WorldToLight)[1].xyz;
					r1.xyz = transpose(unity_WorldToLight)[0].xyz * r0.xxx + r1.xyz;
					r0.xyz = transpose(unity_WorldToLight)[2].xyz * r0.zzz + r1.xyz;
					o5.xyz = transpose(unity_WorldToLight)[3].xyz * r0.www + r0.xyz;
					o6.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xy;
					o.TEXCOORD5 = o1.z;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD2 = o3.xyz;
					o.COLOR0 = o4.xyzw;
					o.TEXCOORD3 = o5.xyz;
					o.TEXCOORD4 = o6.xyzw;
					return o;
			}
			#elif defined(FOG_EXP2) && defined(SHADOWS_DEPTH) && defined(SPOT)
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
				float2 TEXCOORD0 : TEXCOORD0;
				float TEXCOORD5 : TEXCOORD5;
				float3 TEXCOORD1 : TEXCOORD1;
				float3 TEXCOORD2 : TEXCOORD2;
				float4 COLOR0 : COLOR0;
				float4 TEXCOORD3 : TEXCOORD3;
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
					float4 o5 = 0;
					float4 o6 = 0;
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
					o1.z = r1.z;
					o1.xy = v3.xy * _MainTex_ST.xy + _MainTex_ST.zw;
					r1.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r1.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r1.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r1.w = dot(r1.xyz, r1.xyz);
					r1.w = rsqrt(r1.w);
					o2.xyz = r1.www * r1.xyz;
					o3.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xyzw = transpose(unity_ObjectToWorld)[3].xyzw * v0.wwww + r0.xyzw;
					o4.xyzw = v7.xyzw;
					r1.xyzw = r0.yyyy * transpose(unity_WorldToLight)[1].xyzw;
					r1.xyzw = transpose(unity_WorldToLight)[0].xyzw * r0.xxxx + r1.xyzw;
					r1.xyzw = transpose(unity_WorldToLight)[2].xyzw * r0.zzzz + r1.xyzw;
					o5.xyzw = transpose(unity_WorldToLight)[3].xyzw * r0.wwww + r1.xyzw;
					o6.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xy;
					o.TEXCOORD5 = o1.z;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD2 = o3.xyz;
					o.COLOR0 = o4.xyzw;
					o.TEXCOORD3 = o5.xyzw;
					o.TEXCOORD4 = o6.xyzw;
					return o;
			}
			#elif defined(POINT) && defined(SHADOWS_CUBE) && defined(SHADOWS_SOFT)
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
				float2 TEXCOORD0 : TEXCOORD0;
				float3 TEXCOORD1 : TEXCOORD1;
				float3 TEXCOORD2 : TEXCOORD2;
				float4 COLOR0 : COLOR0;
				float3 TEXCOORD3 : TEXCOORD3;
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
					float4 o5 = 0;
					float4 o6 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r1.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					r2.xyzw = r1.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r2.xyzw = transpose(unity_MatrixVP)[0].xyzw * r1.xxxx + r2.xyzw;
					r2.xyzw = transpose(unity_MatrixVP)[2].xyzw * r1.zzzz + r2.xyzw;
					o0.xyzw = transpose(unity_MatrixVP)[3].xyzw * r1.wwww + r2.xyzw;
					o1.xy = v3.xy * _MainTex_ST.xy + _MainTex_ST.zw;
					r1.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r1.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r1.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r1.w = dot(r1.xyz, r1.xyz);
					r1.w = rsqrt(r1.w);
					o2.xyz = r1.www * r1.xyz;
					o3.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xyzw = transpose(unity_ObjectToWorld)[3].xyzw * v0.wwww + r0.xyzw;
					o4.xyzw = v7.xyzw;
					r1.xyz = r0.yyy * transpose(unity_WorldToLight)[1].xyz;
					r1.xyz = transpose(unity_WorldToLight)[0].xyz * r0.xxx + r1.xyz;
					r0.xyz = transpose(unity_WorldToLight)[2].xyz * r0.zzz + r1.xyz;
					o5.xyz = transpose(unity_WorldToLight)[3].xyz * r0.www + r0.xyz;
					o6.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xy;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD2 = o3.xyz;
					o.COLOR0 = o4.xyzw;
					o.TEXCOORD3 = o5.xyz;
					o.TEXCOORD4 = o6.xyzw;
					return o;
			}
			#elif defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && defined(SHADOWS_SOFT)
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
				float2 TEXCOORD0 : TEXCOORD0;
				float3 TEXCOORD1 : TEXCOORD1;
				float3 TEXCOORD2 : TEXCOORD2;
				float4 COLOR0 : COLOR0;
				float3 TEXCOORD3 : TEXCOORD3;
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
					float4 o5 = 0;
					float4 o6 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r1.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					r2.xyzw = r1.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r2.xyzw = transpose(unity_MatrixVP)[0].xyzw * r1.xxxx + r2.xyzw;
					r2.xyzw = transpose(unity_MatrixVP)[2].xyzw * r1.zzzz + r2.xyzw;
					o0.xyzw = transpose(unity_MatrixVP)[3].xyzw * r1.wwww + r2.xyzw;
					o1.xy = v3.xy * _MainTex_ST.xy + _MainTex_ST.zw;
					r1.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r1.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r1.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r1.w = dot(r1.xyz, r1.xyz);
					r1.w = rsqrt(r1.w);
					o2.xyz = r1.www * r1.xyz;
					o3.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xyzw = transpose(unity_ObjectToWorld)[3].xyzw * v0.wwww + r0.xyzw;
					o4.xyzw = v7.xyzw;
					r1.xyz = r0.yyy * transpose(unity_WorldToLight)[1].xyz;
					r1.xyz = transpose(unity_WorldToLight)[0].xyz * r0.xxx + r1.xyz;
					r0.xyz = transpose(unity_WorldToLight)[2].xyz * r0.zzz + r1.xyz;
					o5.xyz = transpose(unity_WorldToLight)[3].xyz * r0.www + r0.xyz;
					o6.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xy;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD2 = o3.xyz;
					o.COLOR0 = o4.xyzw;
					o.TEXCOORD3 = o5.xyz;
					o.TEXCOORD4 = o6.xyzw;
					return o;
			}
			#elif defined(SHADOWS_DEPTH) && defined(SHADOWS_SOFT) && defined(SPOT)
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
				float2 TEXCOORD0 : TEXCOORD0;
				float3 TEXCOORD1 : TEXCOORD1;
				float3 TEXCOORD2 : TEXCOORD2;
				float4 COLOR0 : COLOR0;
				float4 TEXCOORD3 : TEXCOORD3;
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
					float4 o5 = 0;
					float4 o6 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r1.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					r2.xyzw = r1.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r2.xyzw = transpose(unity_MatrixVP)[0].xyzw * r1.xxxx + r2.xyzw;
					r2.xyzw = transpose(unity_MatrixVP)[2].xyzw * r1.zzzz + r2.xyzw;
					o0.xyzw = transpose(unity_MatrixVP)[3].xyzw * r1.wwww + r2.xyzw;
					o1.xy = v3.xy * _MainTex_ST.xy + _MainTex_ST.zw;
					r1.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r1.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r1.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r1.w = dot(r1.xyz, r1.xyz);
					r1.w = rsqrt(r1.w);
					o2.xyz = r1.www * r1.xyz;
					o3.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xyzw = transpose(unity_ObjectToWorld)[3].xyzw * v0.wwww + r0.xyzw;
					o4.xyzw = v7.xyzw;
					r1.xyzw = r0.yyyy * transpose(unity_WorldToLight)[1].xyzw;
					r1.xyzw = transpose(unity_WorldToLight)[0].xyzw * r0.xxxx + r1.xyzw;
					r1.xyzw = transpose(unity_WorldToLight)[2].xyzw * r0.zzzz + r1.xyzw;
					o5.xyzw = transpose(unity_WorldToLight)[3].xyzw * r0.wwww + r1.xyzw;
					o6.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xy;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD2 = o3.xyz;
					o.COLOR0 = o4.xyzw;
					o.TEXCOORD3 = o5.xyzw;
					o.TEXCOORD4 = o6.xyzw;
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
				float2 TEXCOORD0 : TEXCOORD0;
				float TEXCOORD5 : TEXCOORD5;
				float3 TEXCOORD1 : TEXCOORD1;
				float3 TEXCOORD2 : TEXCOORD2;
				float4 COLOR0 : COLOR0;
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
					float4 o5 = 0;
					float4 r0 = 0, r1 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r1.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					o3.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xyzw = r1.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[0].xyzw * r1.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[2].xyzw * r1.zzzz + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[3].xyzw * r1.wwww + r0.xyzw;
					o0.xyzw = r0.xyzw;
					o1.z = r0.z;
					o1.xy = v3.xy * _MainTex_ST.xy + _MainTex_ST.zw;
					r0.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r0.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r0.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					o2.xyz = r0.www * r0.xyz;
					o4.xyzw = v7.xyzw;
					o5.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xy;
					o.TEXCOORD5 = o1.z;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD2 = o3.xyz;
					o.COLOR0 = o4.xyzw;
					o.TEXCOORD4 = o5.xyzw;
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
				float2 TEXCOORD0 : TEXCOORD0;
				float3 TEXCOORD1 : TEXCOORD1;
				float3 TEXCOORD2 : TEXCOORD2;
				float4 COLOR0 : COLOR0;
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
					float4 o5 = 0;
					float4 r0 = 0, r1 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r1.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					o3.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xyzw = r1.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[0].xyzw * r1.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[2].xyzw * r1.zzzz + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[3].xyzw * r1.wwww + r0.xyzw;
					o0.xyzw = r0.xyzw;
					o1.xy = v3.xy * _MainTex_ST.xy + _MainTex_ST.zw;
					r1.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r1.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r1.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r1.w = dot(r1.xyz, r1.xyz);
					r1.w = rsqrt(r1.w);
					o2.xyz = r1.www * r1.xyz;
					o4.xyzw = v7.xyzw;
					r0.y = r0.y * _ProjectionParams.x;
					r1.xzw = r0.xwy * (float3)0.5;
					o5.zw = r0.zw;
					o5.xy = r1.zz + r1.xw;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xy;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD2 = o3.xyz;
					o.COLOR0 = o4.xyzw;
					o.TEXCOORD4 = o5.xyzw;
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
				float2 TEXCOORD0 : TEXCOORD0;
				float2 TEXCOORD3 : TEXCOORD3;
				float3 TEXCOORD1 : TEXCOORD1;
				float TEXCOORD5 : TEXCOORD5;
				float3 TEXCOORD2 : TEXCOORD2;
				float4 COLOR0 : COLOR0;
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
					float4 o5 = 0;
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
					o2.w = r1.z;
					r1.xyzw = transpose(unity_ObjectToWorld)[3].xyzw * v0.wwww + r0.xyzw;
					o3.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xy = r1.yy * transpose(unity_WorldToLight)[1].xy;
					r0.xy = transpose(unity_WorldToLight)[0].xy * r1.xx + r0.xy;
					r0.xy = transpose(unity_WorldToLight)[2].xy * r1.zz + r0.xy;
					o1.zw = transpose(unity_WorldToLight)[3].xy * r1.ww + r0.xy;
					o1.xy = v3.xy * _MainTex_ST.xy + _MainTex_ST.zw;
					r0.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r0.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r0.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					o2.xyz = r0.www * r0.xyz;
					o4.xyzw = v7.xyzw;
					o5.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xy;
					o.TEXCOORD3 = o1.zw;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD5 = o2.w;
					o.TEXCOORD2 = o3.xyz;
					o.COLOR0 = o4.xyzw;
					o.TEXCOORD4 = o5.xyzw;
					return o;
			}
			#elif defined(DIRECTIONAL_COOKIE) && defined(SHADOWS_SCREEN)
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
				float2 TEXCOORD0 : TEXCOORD0;
				float2 TEXCOORD3 : TEXCOORD3;
				float3 TEXCOORD1 : TEXCOORD1;
				float3 TEXCOORD2 : TEXCOORD2;
				float4 COLOR0 : COLOR0;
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
					float4 o5 = 0;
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
					r2.xyzw = transpose(unity_ObjectToWorld)[3].xyzw * v0.wwww + r0.xyzw;
					o3.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xy = r2.yy * transpose(unity_WorldToLight)[1].xy;
					r0.xy = transpose(unity_WorldToLight)[0].xy * r2.xx + r0.xy;
					r0.xy = transpose(unity_WorldToLight)[2].xy * r2.zz + r0.xy;
					o1.zw = transpose(unity_WorldToLight)[3].xy * r2.ww + r0.xy;
					o1.xy = v3.xy * _MainTex_ST.xy + _MainTex_ST.zw;
					r0.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r0.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r0.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					o2.xyz = r0.www * r0.xyz;
					o4.xyzw = v7.xyzw;
					r0.x = r1.y * _ProjectionParams.x;
					r0.w = r0.x * 0.5;
					r0.xz = r1.xw * (float2)0.5;
					o5.zw = r1.zw;
					o5.xy = r0.zz + r0.xw;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xy;
					o.TEXCOORD3 = o1.zw;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD2 = o3.xyz;
					o.COLOR0 = o4.xyzw;
					o.TEXCOORD4 = o5.xyzw;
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
				float2 TEXCOORD0 : TEXCOORD0;
				float TEXCOORD5 : TEXCOORD5;
				float3 TEXCOORD1 : TEXCOORD1;
				float3 TEXCOORD2 : TEXCOORD2;
				float4 COLOR0 : COLOR0;
				float3 TEXCOORD3 : TEXCOORD3;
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
					float4 o5 = 0;
					float4 o6 = 0;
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
					o1.z = r1.z;
					o1.xy = v3.xy * _MainTex_ST.xy + _MainTex_ST.zw;
					r1.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r1.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r1.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r1.w = dot(r1.xyz, r1.xyz);
					r1.w = rsqrt(r1.w);
					o2.xyz = r1.www * r1.xyz;
					o3.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xyzw = transpose(unity_ObjectToWorld)[3].xyzw * v0.wwww + r0.xyzw;
					o4.xyzw = v7.xyzw;
					r1.xyz = r0.yyy * transpose(unity_WorldToLight)[1].xyz;
					r1.xyz = transpose(unity_WorldToLight)[0].xyz * r0.xxx + r1.xyz;
					r0.xyz = transpose(unity_WorldToLight)[2].xyz * r0.zzz + r1.xyz;
					o5.xyz = transpose(unity_WorldToLight)[3].xyz * r0.www + r0.xyz;
					o6.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xy;
					o.TEXCOORD5 = o1.z;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD2 = o3.xyz;
					o.COLOR0 = o4.xyzw;
					o.TEXCOORD3 = o5.xyz;
					o.TEXCOORD4 = o6.xyzw;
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
				float2 TEXCOORD0 : TEXCOORD0;
				float TEXCOORD5 : TEXCOORD5;
				float3 TEXCOORD1 : TEXCOORD1;
				float3 TEXCOORD2 : TEXCOORD2;
				float4 COLOR0 : COLOR0;
				float3 TEXCOORD3 : TEXCOORD3;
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
					float4 o5 = 0;
					float4 o6 = 0;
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
					o1.z = r1.z;
					o1.xy = v3.xy * _MainTex_ST.xy + _MainTex_ST.zw;
					r1.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r1.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r1.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r1.w = dot(r1.xyz, r1.xyz);
					r1.w = rsqrt(r1.w);
					o2.xyz = r1.www * r1.xyz;
					o3.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xyzw = transpose(unity_ObjectToWorld)[3].xyzw * v0.wwww + r0.xyzw;
					o4.xyzw = v7.xyzw;
					r1.xyz = r0.yyy * transpose(unity_WorldToLight)[1].xyz;
					r1.xyz = transpose(unity_WorldToLight)[0].xyz * r0.xxx + r1.xyz;
					r0.xyz = transpose(unity_WorldToLight)[2].xyz * r0.zzz + r1.xyz;
					o5.xyz = transpose(unity_WorldToLight)[3].xyz * r0.www + r0.xyz;
					o6.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xy;
					o.TEXCOORD5 = o1.z;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD2 = o3.xyz;
					o.COLOR0 = o4.xyzw;
					o.TEXCOORD3 = o5.xyz;
					o.TEXCOORD4 = o6.xyzw;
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
				float2 TEXCOORD0 : TEXCOORD0;
				float TEXCOORD5 : TEXCOORD5;
				float3 TEXCOORD1 : TEXCOORD1;
				float3 TEXCOORD2 : TEXCOORD2;
				float4 COLOR0 : COLOR0;
				float4 TEXCOORD3 : TEXCOORD3;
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
					float4 o5 = 0;
					float4 o6 = 0;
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
					o1.z = r1.z;
					o1.xy = v3.xy * _MainTex_ST.xy + _MainTex_ST.zw;
					r1.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r1.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r1.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r1.w = dot(r1.xyz, r1.xyz);
					r1.w = rsqrt(r1.w);
					o2.xyz = r1.www * r1.xyz;
					o3.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xyzw = transpose(unity_ObjectToWorld)[3].xyzw * v0.wwww + r0.xyzw;
					o4.xyzw = v7.xyzw;
					r1.xyzw = r0.yyyy * transpose(unity_WorldToLight)[1].xyzw;
					r1.xyzw = transpose(unity_WorldToLight)[0].xyzw * r0.xxxx + r1.xyzw;
					r1.xyzw = transpose(unity_WorldToLight)[2].xyzw * r0.zzzz + r1.xyzw;
					o5.xyzw = transpose(unity_WorldToLight)[3].xyzw * r0.wwww + r1.xyzw;
					o6.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xy;
					o.TEXCOORD5 = o1.z;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD2 = o3.xyz;
					o.COLOR0 = o4.xyzw;
					o.TEXCOORD3 = o5.xyzw;
					o.TEXCOORD4 = o6.xyzw;
					return o;
			}
			#elif defined(POINT) && defined(SHADOWS_CUBE)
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
				float2 TEXCOORD0 : TEXCOORD0;
				float3 TEXCOORD1 : TEXCOORD1;
				float3 TEXCOORD2 : TEXCOORD2;
				float4 COLOR0 : COLOR0;
				float3 TEXCOORD3 : TEXCOORD3;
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
					float4 o5 = 0;
					float4 o6 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r1.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					r2.xyzw = r1.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r2.xyzw = transpose(unity_MatrixVP)[0].xyzw * r1.xxxx + r2.xyzw;
					r2.xyzw = transpose(unity_MatrixVP)[2].xyzw * r1.zzzz + r2.xyzw;
					o0.xyzw = transpose(unity_MatrixVP)[3].xyzw * r1.wwww + r2.xyzw;
					o1.xy = v3.xy * _MainTex_ST.xy + _MainTex_ST.zw;
					r1.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r1.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r1.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r1.w = dot(r1.xyz, r1.xyz);
					r1.w = rsqrt(r1.w);
					o2.xyz = r1.www * r1.xyz;
					o3.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xyzw = transpose(unity_ObjectToWorld)[3].xyzw * v0.wwww + r0.xyzw;
					o4.xyzw = v7.xyzw;
					r1.xyz = r0.yyy * transpose(unity_WorldToLight)[1].xyz;
					r1.xyz = transpose(unity_WorldToLight)[0].xyz * r0.xxx + r1.xyz;
					r0.xyz = transpose(unity_WorldToLight)[2].xyz * r0.zzz + r1.xyz;
					o5.xyz = transpose(unity_WorldToLight)[3].xyz * r0.www + r0.xyz;
					o6.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xy;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD2 = o3.xyz;
					o.COLOR0 = o4.xyzw;
					o.TEXCOORD3 = o5.xyz;
					o.TEXCOORD4 = o6.xyzw;
					return o;
			}
			#elif defined(POINT_COOKIE) && defined(SHADOWS_CUBE)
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
				float2 TEXCOORD0 : TEXCOORD0;
				float3 TEXCOORD1 : TEXCOORD1;
				float3 TEXCOORD2 : TEXCOORD2;
				float4 COLOR0 : COLOR0;
				float3 TEXCOORD3 : TEXCOORD3;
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
					float4 o5 = 0;
					float4 o6 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r1.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					r2.xyzw = r1.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r2.xyzw = transpose(unity_MatrixVP)[0].xyzw * r1.xxxx + r2.xyzw;
					r2.xyzw = transpose(unity_MatrixVP)[2].xyzw * r1.zzzz + r2.xyzw;
					o0.xyzw = transpose(unity_MatrixVP)[3].xyzw * r1.wwww + r2.xyzw;
					o1.xy = v3.xy * _MainTex_ST.xy + _MainTex_ST.zw;
					r1.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r1.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r1.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r1.w = dot(r1.xyz, r1.xyz);
					r1.w = rsqrt(r1.w);
					o2.xyz = r1.www * r1.xyz;
					o3.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xyzw = transpose(unity_ObjectToWorld)[3].xyzw * v0.wwww + r0.xyzw;
					o4.xyzw = v7.xyzw;
					r1.xyz = r0.yyy * transpose(unity_WorldToLight)[1].xyz;
					r1.xyz = transpose(unity_WorldToLight)[0].xyz * r0.xxx + r1.xyz;
					r0.xyz = transpose(unity_WorldToLight)[2].xyz * r0.zzz + r1.xyz;
					o5.xyz = transpose(unity_WorldToLight)[3].xyz * r0.www + r0.xyz;
					o6.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xy;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD2 = o3.xyz;
					o.COLOR0 = o4.xyzw;
					o.TEXCOORD3 = o5.xyz;
					o.TEXCOORD4 = o6.xyzw;
					return o;
			}
			#elif defined(SHADOWS_DEPTH) && defined(SPOT)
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
				float2 TEXCOORD0 : TEXCOORD0;
				float3 TEXCOORD1 : TEXCOORD1;
				float3 TEXCOORD2 : TEXCOORD2;
				float4 COLOR0 : COLOR0;
				float4 TEXCOORD3 : TEXCOORD3;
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
					float4 o5 = 0;
					float4 o6 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r1.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					r2.xyzw = r1.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r2.xyzw = transpose(unity_MatrixVP)[0].xyzw * r1.xxxx + r2.xyzw;
					r2.xyzw = transpose(unity_MatrixVP)[2].xyzw * r1.zzzz + r2.xyzw;
					o0.xyzw = transpose(unity_MatrixVP)[3].xyzw * r1.wwww + r2.xyzw;
					o1.xy = v3.xy * _MainTex_ST.xy + _MainTex_ST.zw;
					r1.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r1.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r1.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r1.w = dot(r1.xyz, r1.xyz);
					r1.w = rsqrt(r1.w);
					o2.xyz = r1.www * r1.xyz;
					o3.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xyzw = transpose(unity_ObjectToWorld)[3].xyzw * v0.wwww + r0.xyzw;
					o4.xyzw = v7.xyzw;
					r1.xyzw = r0.yyyy * transpose(unity_WorldToLight)[1].xyzw;
					r1.xyzw = transpose(unity_WorldToLight)[0].xyzw * r0.xxxx + r1.xyzw;
					r1.xyzw = transpose(unity_WorldToLight)[2].xyzw * r0.zzzz + r1.xyzw;
					o5.xyzw = transpose(unity_WorldToLight)[3].xyzw * r0.wwww + r1.xyzw;
					o6.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xy;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD2 = o3.xyz;
					o.COLOR0 = o4.xyzw;
					o.TEXCOORD3 = o5.xyzw;
					o.TEXCOORD4 = o6.xyzw;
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
				float2 TEXCOORD0 : TEXCOORD0;
				float3 TEXCOORD1 : TEXCOORD1;
				float3 TEXCOORD2 : TEXCOORD2;
				float4 COLOR0 : COLOR0;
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
					float4 o5 = 0;
					float4 r0 = 0, r1 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r1.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					o3.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xyzw = r1.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[0].xyzw * r1.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[2].xyzw * r1.zzzz + r0.xyzw;
					o0.xyzw = transpose(unity_MatrixVP)[3].xyzw * r1.wwww + r0.xyzw;
					o1.xy = v3.xy * _MainTex_ST.xy + _MainTex_ST.zw;
					r0.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r0.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r0.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					o2.xyz = r0.www * r0.xyz;
					o4.xyzw = v7.xyzw;
					o5.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xy;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD2 = o3.xyz;
					o.COLOR0 = o4.xyzw;
					o.TEXCOORD4 = o5.xyzw;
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
				float2 TEXCOORD0 : TEXCOORD0;
				float2 TEXCOORD3 : TEXCOORD3;
				float3 TEXCOORD1 : TEXCOORD1;
				float3 TEXCOORD2 : TEXCOORD2;
				float4 COLOR0 : COLOR0;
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
					float4 o5 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r1.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					r2.xyzw = r1.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r2.xyzw = transpose(unity_MatrixVP)[0].xyzw * r1.xxxx + r2.xyzw;
					r2.xyzw = transpose(unity_MatrixVP)[2].xyzw * r1.zzzz + r2.xyzw;
					o0.xyzw = transpose(unity_MatrixVP)[3].xyzw * r1.wwww + r2.xyzw;
					r1.xyzw = transpose(unity_ObjectToWorld)[3].xyzw * v0.wwww + r0.xyzw;
					o3.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xy = r1.yy * transpose(unity_WorldToLight)[1].xy;
					r0.xy = transpose(unity_WorldToLight)[0].xy * r1.xx + r0.xy;
					r0.xy = transpose(unity_WorldToLight)[2].xy * r1.zz + r0.xy;
					o1.zw = transpose(unity_WorldToLight)[3].xy * r1.ww + r0.xy;
					o1.xy = v3.xy * _MainTex_ST.xy + _MainTex_ST.zw;
					r0.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r0.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r0.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					o2.xyz = r0.www * r0.xyz;
					o4.xyzw = v7.xyzw;
					o5.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xy;
					o.TEXCOORD3 = o1.zw;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD2 = o3.xyz;
					o.COLOR0 = o4.xyzw;
					o.TEXCOORD4 = o5.xyzw;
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
				float2 TEXCOORD0 : TEXCOORD0;
				float3 TEXCOORD1 : TEXCOORD1;
				float3 TEXCOORD2 : TEXCOORD2;
				float4 COLOR0 : COLOR0;
				float3 TEXCOORD3 : TEXCOORD3;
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
					float4 o5 = 0;
					float4 o6 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r1.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					r2.xyzw = r1.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r2.xyzw = transpose(unity_MatrixVP)[0].xyzw * r1.xxxx + r2.xyzw;
					r2.xyzw = transpose(unity_MatrixVP)[2].xyzw * r1.zzzz + r2.xyzw;
					o0.xyzw = transpose(unity_MatrixVP)[3].xyzw * r1.wwww + r2.xyzw;
					o1.xy = v3.xy * _MainTex_ST.xy + _MainTex_ST.zw;
					r1.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r1.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r1.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r1.w = dot(r1.xyz, r1.xyz);
					r1.w = rsqrt(r1.w);
					o2.xyz = r1.www * r1.xyz;
					o3.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xyzw = transpose(unity_ObjectToWorld)[3].xyzw * v0.wwww + r0.xyzw;
					o4.xyzw = v7.xyzw;
					r1.xyz = r0.yyy * transpose(unity_WorldToLight)[1].xyz;
					r1.xyz = transpose(unity_WorldToLight)[0].xyz * r0.xxx + r1.xyz;
					r0.xyz = transpose(unity_WorldToLight)[2].xyz * r0.zzz + r1.xyz;
					o5.xyz = transpose(unity_WorldToLight)[3].xyz * r0.www + r0.xyz;
					o6.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xy;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD2 = o3.xyz;
					o.COLOR0 = o4.xyzw;
					o.TEXCOORD3 = o5.xyz;
					o.TEXCOORD4 = o6.xyzw;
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
				float2 TEXCOORD0 : TEXCOORD0;
				float3 TEXCOORD1 : TEXCOORD1;
				float3 TEXCOORD2 : TEXCOORD2;
				float4 COLOR0 : COLOR0;
				float3 TEXCOORD3 : TEXCOORD3;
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
					float4 o5 = 0;
					float4 o6 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r1.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					r2.xyzw = r1.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r2.xyzw = transpose(unity_MatrixVP)[0].xyzw * r1.xxxx + r2.xyzw;
					r2.xyzw = transpose(unity_MatrixVP)[2].xyzw * r1.zzzz + r2.xyzw;
					o0.xyzw = transpose(unity_MatrixVP)[3].xyzw * r1.wwww + r2.xyzw;
					o1.xy = v3.xy * _MainTex_ST.xy + _MainTex_ST.zw;
					r1.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r1.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r1.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r1.w = dot(r1.xyz, r1.xyz);
					r1.w = rsqrt(r1.w);
					o2.xyz = r1.www * r1.xyz;
					o3.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xyzw = transpose(unity_ObjectToWorld)[3].xyzw * v0.wwww + r0.xyzw;
					o4.xyzw = v7.xyzw;
					r1.xyz = r0.yyy * transpose(unity_WorldToLight)[1].xyz;
					r1.xyz = transpose(unity_WorldToLight)[0].xyz * r0.xxx + r1.xyz;
					r0.xyz = transpose(unity_WorldToLight)[2].xyz * r0.zzz + r1.xyz;
					o5.xyz = transpose(unity_WorldToLight)[3].xyz * r0.www + r0.xyz;
					o6.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xy;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD2 = o3.xyz;
					o.COLOR0 = o4.xyzw;
					o.TEXCOORD3 = o5.xyz;
					o.TEXCOORD4 = o6.xyzw;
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
				float2 TEXCOORD0 : TEXCOORD0;
				float3 TEXCOORD1 : TEXCOORD1;
				float3 TEXCOORD2 : TEXCOORD2;
				float4 COLOR0 : COLOR0;
				float4 TEXCOORD3 : TEXCOORD3;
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
					float4 o5 = 0;
					float4 o6 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r1.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					r2.xyzw = r1.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r2.xyzw = transpose(unity_MatrixVP)[0].xyzw * r1.xxxx + r2.xyzw;
					r2.xyzw = transpose(unity_MatrixVP)[2].xyzw * r1.zzzz + r2.xyzw;
					o0.xyzw = transpose(unity_MatrixVP)[3].xyzw * r1.wwww + r2.xyzw;
					o1.xy = v3.xy * _MainTex_ST.xy + _MainTex_ST.zw;
					r1.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r1.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r1.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r1.w = dot(r1.xyz, r1.xyz);
					r1.w = rsqrt(r1.w);
					o2.xyz = r1.www * r1.xyz;
					o3.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xyzw = transpose(unity_ObjectToWorld)[3].xyzw * v0.wwww + r0.xyzw;
					o4.xyzw = v7.xyzw;
					r1.xyzw = r0.yyyy * transpose(unity_WorldToLight)[1].xyzw;
					r1.xyzw = transpose(unity_WorldToLight)[0].xyzw * r0.xxxx + r1.xyzw;
					r1.xyzw = transpose(unity_WorldToLight)[2].xyzw * r0.zzzz + r1.xyzw;
					o5.xyzw = transpose(unity_WorldToLight)[3].xyzw * r0.wwww + r1.xyzw;
					o6.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xy;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD2 = o3.xyz;
					o.COLOR0 = o4.xyzw;
					o.TEXCOORD3 = o5.xyzw;
					o.TEXCOORD4 = o6.xyzw;
					return o;
			}
			#endif

			#if defined(FOG_EXP2) && defined(POINT) && defined(SHADOWS_CUBE) && defined(SHADOWS_SOFT)
			Texture2D _LightTexture0; SamplerState sampler_LightTexture0;
			TextureCube _ShadowMapTexture; SamplerComparisonState sampler_ShadowMapTexture;
			void frag(v2f i, out float4 o0 : SV_Target0)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					float4 v2 = 0;
					float4 v3 = 0;
					float4 v4 = 0;
					float4 v5 = 0;
					float4 v6 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xy = i.TEXCOORD0;
					v1.z = i.TEXCOORD5;
					v2.xyz = i.TEXCOORD1;
					v3.xyz = i.TEXCOORD2;
					v4.xyzw = i.COLOR0;
					v5.xyz = i.TEXCOORD3;
					v6.xyzw = i.TEXCOORD4;
					o0 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0, r7 = 0, r8 = 0;
					r0.xyz = -v3.xyz + _WorldSpaceLightPos0.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r1.xyz = r0.www * r0.xyz;
					r2.xyz = -v3.xyz + _WorldSpaceCameraPos.xyz;
					r1.w = dot(r2.xyz, r2.xyz);
					r1.w = rsqrt(r1.w);
					r3.xyz = r1.www * r2.xyz;
					r4.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
					r4.xyz = r4.xyz * _Color.xyz;
					r5.xyz = r4.xyz * v4.xyz;
					r6.xyz = v3.yyy * transpose(unity_WorldToLight)[1].xyz;
					r6.xyz = transpose(unity_WorldToLight)[0].xyz * v3.xxx + r6.xyz;
					r6.xyz = transpose(unity_WorldToLight)[2].xyz * v3.zzz + r6.xyz;
					r6.xyz = r6.xyz + transpose(unity_WorldToLight)[3].xyz;
					r7.x = transpose(unity_MatrixV)[0].z;
					r7.y = transpose(unity_MatrixV)[1].z;
					r7.z = transpose(unity_MatrixV)[2].z;
					r1.w = dot(r2.xyz, r7.xyz);
					r2.xyz = v3.xyz + -unity_ShadowFadeCenterAndType.xyz;
					r2.x = dot(r2.xyz, r2.xyz);
					r2.x = sqrt(r2.x);
					r2.x = -r1.w + r2.x;
					r1.w = unity_ShadowFadeCenterAndType.w * r2.x + r1.w;
					r1.w = saturate(r1.w * _LightShadowData.z + _LightShadowData.w);
					r2.x = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r2.x) != 0u)
					{
						r2.x = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r2.yzw = v3.yyy * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r2.yzw = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v3.xxx + r2.yzw;
						r2.yzw = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v3.zzz + r2.yzw;
						r2.yzw = r2.yzw + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r2.xyz = (asuint(r2.xxx) != 0u) ? r2.yzw : v3.xyz;
						r2.xyz = r2.xyz + -unity_ProbeVolumeMin.xyz;
						r2.yzw = r2.xyz * unity_ProbeVolumeSizeInv.xyz;
						r2.y = r2.y * 0.25 + 0.75;
						r3.w = unity_ProbeVolumeParams.z * 0.5 + 0.75;
						r2.x = max(r2.y, r3.w);
						r2.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.xzw).xyzw;
					}
					else
					{
						r2.xyzw = (float4)1.0;
					}
					r2.x = saturate(dot(r2.xyzw, unity_OcclusionMaskSelector.xyzw));
					r2.y = asfloat((uint)((r1.w) < (0.99)) * 0xffffffffu);
					if (asuint(r2.y) != 0u)
					{
						r2.yzw = v3.xyz + -_LightPositionRange.xyz;
						r3.w = max(abs(r2.z), abs(r2.y));
						r3.w = max(abs(r2.w), r3.w);
						r3.w = r3.w + -_LightProjectionParams.z;
						r3.w = max(r3.w, 1e-05);
						r3.w = r3.w * _LightProjectionParams.w;
						r3.w = _LightProjectionParams.y / r3.w;
						r3.w = r3.w + -_LightProjectionParams.x;
						r3.w = -r3.w + 1.0;
						r7.xyz = r2.yzw + (float3)0.0078125;
						r7.x = _ShadowMapTexture.SampleCmpLevelZero(sampler_ShadowMapTexture, r7.xyz, r3.w);
						r8.xyz = r2.yzw + float3(-0.0078125, -0.0078125, 0.0078125);
						r7.y = _ShadowMapTexture.SampleCmpLevelZero(sampler_ShadowMapTexture, r8.xyz, r3.w);
						r8.xyz = r2.yzw + float3(-0.0078125, 0.0078125, -0.0078125);
						r7.z = _ShadowMapTexture.SampleCmpLevelZero(sampler_ShadowMapTexture, r8.xyz, r3.w);
						r2.yzw = r2.yzw + float3(0.0078125, -0.0078125, -0.0078125);
						r7.w = _ShadowMapTexture.SampleCmpLevelZero(sampler_ShadowMapTexture, r2.yzw, r3.w);
						r2.y = dot(r7.xyzw, (float4)0.25);
						r2.z = -_LightShadowData.x + 1.0;
						r2.y = r2.y * r2.z + _LightShadowData.x;
					}
					else
					{
						r2.y = 1.0;
					}
					r2.x = -r2.y + r2.x;
					r1.w = r1.w * r2.x + r2.y;
					r2.x = dot(r6.xyz, r6.xyz);
					r2.xyzw = _LightTexture0.Sample(sampler_LightTexture0, r2.xx).xyzw;
					r1.w = r1.w * r2.x;
					r2.xyz = r1.www * _LightColor0.xyz;
					r1.w = dot(v2.xyz, v2.xyz);
					r1.w = rsqrt(r1.w);
					r6.xyz = r1.www * v2.xyz;
					r4.xyz = r4.xyz * v4.xyz + (float3)-0.04;
					r4.xyz = _Metallic.xxx * r4.xyz + (float3)0.04;
					r1.w = -_Metallic.x * 0.96 + 0.96;
					r5.xyz = r1.www * r5.xyz;
					r1.w = -_Glossiness.x + 1.0;
					r0.xyz = r0.xyz * r0.www + r3.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = max(r0.w, 0.001);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					r0.w = dot(r6.xyz, r3.xyz);
					r2.w = saturate(dot(r6.xyz, r1.xyz));
					r3.x = saturate(dot(r6.xyz, r0.xyz));
					r0.x = saturate(dot(r1.xyz, r0.xyz));
					r0.y = r0.x * r0.x;
					r0.y = dot(r0.yy, r1.ww);
					r0.y = r0.y + -0.5;
					r0.z = -r2.w + 1.0;
					r1.x = r0.z * r0.z;
					r1.x = r1.x * r1.x;
					r0.z = r0.z * r1.x;
					r0.z = r0.y * r0.z + 1.0;
					r1.x = -abs(r0.w) + 1.0;
					r1.y = r1.x * r1.x;
					r1.y = r1.y * r1.y;
					r1.x = r1.x * r1.y;
					r0.y = r0.y * r1.x + 1.0;
					r0.y = r0.y * r0.z;
					r0.z = r1.w * r1.w;
					r0.z = max(r0.z, 0.002);
					r1.x = -r0.z + 1.0;
					r1.y = abs(r0.w) * r1.x + r0.z;
					r1.x = r2.w * r1.x + r0.z;
					r0.w = abs(r0.w) * r1.x;
					r0.w = r2.w * r1.y + r0.w;
					r0.w = r0.w + 1e-05;
					r0.w = 0.5 / r0.w;
					r0.z = r0.z * r0.z;
					r1.x = r3.x * r0.z + -r3.x;
					r1.x = r1.x * r3.x + 1.0;
					r0.z = r0.z * 0.31830987;
					r1.x = r1.x * r1.x + 1e-07;
					r0.z = r0.z / r1.x;
					r0.z = r0.z * r0.w;
					r0.z = r0.z * 3.1415927;
					r0.yz = r2.ww * r0.yz;
					r0.z = max(r0.z, 0);
					r0.w = dot(r4.xyz, r4.xyz);
					r0.w = asfloat((uint)((r0.w) != (0)) * 0xffffffffu);
					r0.w = asfloat(asuint(r0.w) & 0x3f800000u);
					r0.z = r0.w * r0.z;
					r1.xyz = r0.yyy * r2.xyz;
					r0.yzw = r2.xyz * r0.zzz;
					r0.x = -r0.x + 1.0;
					r1.w = r0.x * r0.x;
					r1.w = r1.w * r1.w;
					r0.x = r0.x * r1.w;
					r2.xyz = -r4.xyz + (float3)1.0;
					r2.xyz = r2.xyz * r0.xxx + r4.xyz;
					r0.xyz = r0.yzw * r2.xyz;
					r0.xyz = r5.xyz * r1.xyz + r0.xyz;
					r0.w = v1.z / _ProjectionParams.y;
					r0.w = -r0.w + 1.0;
					r0.w = r0.w * _ProjectionParams.z;
					r0.w = max(r0.w, 0);
					r0.w = r0.w * unity_FogParams.x;
					r0.w = r0.w * -r0.w;
					r0.w = exp2(r0.w);
					o0.xyz = r0.xyz * r0.www;
					o0.w = 1.0;
			}
			#elif defined(FOG_EXP2) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && defined(SHADOWS_SOFT)
			TextureCube _LightTexture0; SamplerState sampler_LightTexture0;
			TextureCube _ShadowMapTexture; SamplerComparisonState sampler_ShadowMapTexture;
			void frag(v2f i, out float4 o0 : SV_Target0)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					float4 v2 = 0;
					float4 v3 = 0;
					float4 v4 = 0;
					float4 v5 = 0;
					float4 v6 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xy = i.TEXCOORD0;
					v1.z = i.TEXCOORD5;
					v2.xyz = i.TEXCOORD1;
					v3.xyz = i.TEXCOORD2;
					v4.xyzw = i.COLOR0;
					v5.xyz = i.TEXCOORD3;
					v6.xyzw = i.TEXCOORD4;
					o0 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0, r7 = 0, r8 = 0;
					r0.xyz = -v3.xyz + _WorldSpaceLightPos0.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r1.xyz = r0.www * r0.xyz;
					r2.xyz = -v3.xyz + _WorldSpaceCameraPos.xyz;
					r1.w = dot(r2.xyz, r2.xyz);
					r1.w = rsqrt(r1.w);
					r3.xyz = r1.www * r2.xyz;
					r4.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
					r4.xyz = r4.xyz * _Color.xyz;
					r5.xyz = r4.xyz * v4.xyz;
					r6.xyz = v3.yyy * transpose(unity_WorldToLight)[1].xyz;
					r6.xyz = transpose(unity_WorldToLight)[0].xyz * v3.xxx + r6.xyz;
					r6.xyz = transpose(unity_WorldToLight)[2].xyz * v3.zzz + r6.xyz;
					r6.xyz = r6.xyz + transpose(unity_WorldToLight)[3].xyz;
					r7.x = transpose(unity_MatrixV)[0].z;
					r7.y = transpose(unity_MatrixV)[1].z;
					r7.z = transpose(unity_MatrixV)[2].z;
					r1.w = dot(r2.xyz, r7.xyz);
					r2.xyz = v3.xyz + -unity_ShadowFadeCenterAndType.xyz;
					r2.x = dot(r2.xyz, r2.xyz);
					r2.x = sqrt(r2.x);
					r2.x = -r1.w + r2.x;
					r1.w = unity_ShadowFadeCenterAndType.w * r2.x + r1.w;
					r1.w = saturate(r1.w * _LightShadowData.z + _LightShadowData.w);
					r2.x = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r2.x) != 0u)
					{
						r2.x = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r2.yzw = v3.yyy * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r2.yzw = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v3.xxx + r2.yzw;
						r2.yzw = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v3.zzz + r2.yzw;
						r2.yzw = r2.yzw + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r2.xyz = (asuint(r2.xxx) != 0u) ? r2.yzw : v3.xyz;
						r2.xyz = r2.xyz + -unity_ProbeVolumeMin.xyz;
						r2.yzw = r2.xyz * unity_ProbeVolumeSizeInv.xyz;
						r2.y = r2.y * 0.25 + 0.75;
						r3.w = unity_ProbeVolumeParams.z * 0.5 + 0.75;
						r2.x = max(r2.y, r3.w);
						r2.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.xzw).xyzw;
					}
					else
					{
						r2.xyzw = (float4)1.0;
					}
					r2.x = saturate(dot(r2.xyzw, unity_OcclusionMaskSelector.xyzw));
					r2.y = asfloat((uint)((r1.w) < (0.99)) * 0xffffffffu);
					if (asuint(r2.y) != 0u)
					{
						r2.yzw = v3.xyz + -_LightPositionRange.xyz;
						r3.w = max(abs(r2.z), abs(r2.y));
						r3.w = max(abs(r2.w), r3.w);
						r3.w = r3.w + -_LightProjectionParams.z;
						r3.w = max(r3.w, 1e-05);
						r3.w = r3.w * _LightProjectionParams.w;
						r3.w = _LightProjectionParams.y / r3.w;
						r3.w = r3.w + -_LightProjectionParams.x;
						r3.w = -r3.w + 1.0;
						r7.xyz = r2.yzw + (float3)0.0078125;
						r7.x = _ShadowMapTexture.SampleCmpLevelZero(sampler_ShadowMapTexture, r7.xyz, r3.w);
						r8.xyz = r2.yzw + float3(-0.0078125, -0.0078125, 0.0078125);
						r7.y = _ShadowMapTexture.SampleCmpLevelZero(sampler_ShadowMapTexture, r8.xyz, r3.w);
						r8.xyz = r2.yzw + float3(-0.0078125, 0.0078125, -0.0078125);
						r7.z = _ShadowMapTexture.SampleCmpLevelZero(sampler_ShadowMapTexture, r8.xyz, r3.w);
						r2.yzw = r2.yzw + float3(0.0078125, -0.0078125, -0.0078125);
						r7.w = _ShadowMapTexture.SampleCmpLevelZero(sampler_ShadowMapTexture, r2.yzw, r3.w);
						r2.y = dot(r7.xyzw, (float4)0.25);
						r2.z = -_LightShadowData.x + 1.0;
						r2.y = r2.y * r2.z + _LightShadowData.x;
					}
					else
					{
						r2.y = 1.0;
					}
					r2.x = -r2.y + r2.x;
					r1.w = r1.w * r2.x + r2.y;
					r2.x = dot(r6.xyz, r6.xyz);
					r2.xyzw = _LightTextureB0.Sample(sampler_LightTextureB0, r2.xx).xyzw;
					r6.xyzw = _LightTexture0.Sample(sampler_LightTexture0, r6.xyz).xyzw;
					r2.x = r2.x * r6.w;
					r1.w = r1.w * r2.x;
					r2.xyz = r1.www * _LightColor0.xyz;
					r1.w = dot(v2.xyz, v2.xyz);
					r1.w = rsqrt(r1.w);
					r6.xyz = r1.www * v2.xyz;
					r4.xyz = r4.xyz * v4.xyz + (float3)-0.04;
					r4.xyz = _Metallic.xxx * r4.xyz + (float3)0.04;
					r1.w = -_Metallic.x * 0.96 + 0.96;
					r5.xyz = r1.www * r5.xyz;
					r1.w = -_Glossiness.x + 1.0;
					r0.xyz = r0.xyz * r0.www + r3.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = max(r0.w, 0.001);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					r0.w = dot(r6.xyz, r3.xyz);
					r2.w = saturate(dot(r6.xyz, r1.xyz));
					r3.x = saturate(dot(r6.xyz, r0.xyz));
					r0.x = saturate(dot(r1.xyz, r0.xyz));
					r0.y = r0.x * r0.x;
					r0.y = dot(r0.yy, r1.ww);
					r0.y = r0.y + -0.5;
					r0.z = -r2.w + 1.0;
					r1.x = r0.z * r0.z;
					r1.x = r1.x * r1.x;
					r0.z = r0.z * r1.x;
					r0.z = r0.y * r0.z + 1.0;
					r1.x = -abs(r0.w) + 1.0;
					r1.y = r1.x * r1.x;
					r1.y = r1.y * r1.y;
					r1.x = r1.x * r1.y;
					r0.y = r0.y * r1.x + 1.0;
					r0.y = r0.y * r0.z;
					r0.z = r1.w * r1.w;
					r0.z = max(r0.z, 0.002);
					r1.x = -r0.z + 1.0;
					r1.y = abs(r0.w) * r1.x + r0.z;
					r1.x = r2.w * r1.x + r0.z;
					r0.w = abs(r0.w) * r1.x;
					r0.w = r2.w * r1.y + r0.w;
					r0.w = r0.w + 1e-05;
					r0.w = 0.5 / r0.w;
					r0.z = r0.z * r0.z;
					r1.x = r3.x * r0.z + -r3.x;
					r1.x = r1.x * r3.x + 1.0;
					r0.z = r0.z * 0.31830987;
					r1.x = r1.x * r1.x + 1e-07;
					r0.z = r0.z / r1.x;
					r0.z = r0.z * r0.w;
					r0.z = r0.z * 3.1415927;
					r0.yz = r2.ww * r0.yz;
					r0.z = max(r0.z, 0);
					r0.w = dot(r4.xyz, r4.xyz);
					r0.w = asfloat((uint)((r0.w) != (0)) * 0xffffffffu);
					r0.w = asfloat(asuint(r0.w) & 0x3f800000u);
					r0.z = r0.w * r0.z;
					r1.xyz = r0.yyy * r2.xyz;
					r0.yzw = r2.xyz * r0.zzz;
					r0.x = -r0.x + 1.0;
					r1.w = r0.x * r0.x;
					r1.w = r1.w * r1.w;
					r0.x = r0.x * r1.w;
					r2.xyz = -r4.xyz + (float3)1.0;
					r2.xyz = r2.xyz * r0.xxx + r4.xyz;
					r0.xyz = r0.yzw * r2.xyz;
					r0.xyz = r5.xyz * r1.xyz + r0.xyz;
					r0.w = v1.z / _ProjectionParams.y;
					r0.w = -r0.w + 1.0;
					r0.w = r0.w * _ProjectionParams.z;
					r0.w = max(r0.w, 0);
					r0.w = r0.w * unity_FogParams.x;
					r0.w = r0.w * -r0.w;
					r0.w = exp2(r0.w);
					o0.xyz = r0.xyz * r0.www;
					o0.w = 1.0;
			}
			#elif defined(FOG_EXP2) && defined(SHADOWS_DEPTH) && defined(SHADOWS_SOFT) && defined(SPOT)
			Texture2D _LightTexture0; SamplerState sampler_LightTexture0;
			Texture2D _ShadowMapTexture; SamplerComparisonState sampler_ShadowMapTexture;
			void frag(v2f i, out float4 o0 : SV_Target0)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					float4 v2 = 0;
					float4 v3 = 0;
					float4 v4 = 0;
					float4 v5 = 0;
					float4 v6 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xy = i.TEXCOORD0;
					v1.z = i.TEXCOORD5;
					v2.xyz = i.TEXCOORD1;
					v3.xyz = i.TEXCOORD2;
					v4.xyzw = i.COLOR0;
					v5.xyzw = i.TEXCOORD3;
					v6.xyzw = i.TEXCOORD4;
					o0 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0, r7 = 0, r8 = 0, r9 = 0, r10 = 0, r11 = 0;
					r0.xyz = -v3.xyz + _WorldSpaceLightPos0.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r1.xyz = r0.www * r0.xyz;
					r2.xyz = -v3.xyz + _WorldSpaceCameraPos.xyz;
					r1.w = dot(r2.xyz, r2.xyz);
					r1.w = rsqrt(r1.w);
					r3.xyz = r1.www * r2.xyz;
					r4.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
					r4.xyz = r4.xyz * _Color.xyz;
					r5.xyz = r4.xyz * v4.xyz;
					r6.xyzw = v3.yyyy * transpose(unity_WorldToLight)[1].xyzw;
					r6.xyzw = transpose(unity_WorldToLight)[0].xyzw * v3.xxxx + r6.xyzw;
					r6.xyzw = transpose(unity_WorldToLight)[2].xyzw * v3.zzzz + r6.xyzw;
					r6.xyzw = r6.xyzw + transpose(unity_WorldToLight)[3].xyzw;
					r7.x = transpose(unity_MatrixV)[0].z;
					r7.y = transpose(unity_MatrixV)[1].z;
					r7.z = transpose(unity_MatrixV)[2].z;
					r1.w = dot(r2.xyz, r7.xyz);
					r2.xyz = v3.xyz + -unity_ShadowFadeCenterAndType.xyz;
					r2.x = dot(r2.xyz, r2.xyz);
					r2.x = sqrt(r2.x);
					r2.x = -r1.w + r2.x;
					r1.w = unity_ShadowFadeCenterAndType.w * r2.x + r1.w;
					r1.w = saturate(r1.w * _LightShadowData.z + _LightShadowData.w);
					r2.x = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r2.x) != 0u)
					{
						r2.x = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r2.yzw = v3.yyy * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r2.yzw = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v3.xxx + r2.yzw;
						r2.yzw = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v3.zzz + r2.yzw;
						r2.yzw = r2.yzw + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r2.xyz = (asuint(r2.xxx) != 0u) ? r2.yzw : v3.xyz;
						r2.xyz = r2.xyz + -unity_ProbeVolumeMin.xyz;
						r2.yzw = r2.xyz * unity_ProbeVolumeSizeInv.xyz;
						r2.y = r2.y * 0.25 + 0.75;
						r3.w = unity_ProbeVolumeParams.z * 0.5 + 0.75;
						r2.x = max(r2.y, r3.w);
						r2.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.xzw).xyzw;
					}
					else
					{
						r2.xyzw = (float4)1.0;
					}
					r2.x = saturate(dot(r2.xyzw, unity_OcclusionMaskSelector.xyzw));
					r2.y = asfloat((uint)((r1.w) < (0.99)) * 0xffffffffu);
					if (asuint(r2.y) != 0u)
					{
						r7.xyzw = v3.yyyy * transpose(unity_WorldToShadow[0])[1].xyzw;
						r7.xyzw = transpose(unity_WorldToShadow[0])[0].xyzw * v3.xxxx + r7.xyzw;
						r7.xyzw = transpose(unity_WorldToShadow[0])[2].xyzw * v3.zzzz + r7.xyzw;
						r7.xyzw = r7.xyzw + transpose(unity_WorldToShadow[0])[3].xyzw;
						r2.yzw = r7.xyz / r7.www;
						r7.xy = r2.yz * _ShadowMapTexture_TexelSize.zw + (float2)0.5;
						r7.xy = floor(r7.xy);
						r2.yz = r2.yz * _ShadowMapTexture_TexelSize.zw + -r7.xy;
						r8.xyzw = r2.yyzz + float4(0.5, 1.0, 0.5, 1.0);
						r9.xw = r8.xz * r8.xz;
						r7.zw = r9.xw * (float2)0.5 + -r2.yz;
						r8.xz = -r2.yz + (float2)1.0;
						r10.xy = min(r2.yz, (float2)0);
						r8.xz = -r10.xy * r10.xy + r8.xz;
						r2.yz = max(r2.yz, (float2)0);
						r2.yz = -r2.yz * r2.yz + r8.yw;
						r10.x = r7.z;
						r10.y = r8.x;
						r10.z = r2.y;
						r10.w = r9.x;
						r10.xyzw = r10.xyzw * float4(0.44444, 0.44444, 0.44444, 0.22222);
						r9.x = r7.w;
						r9.y = r8.z;
						r9.z = r2.z;
						r8.xyzw = r9.xyzw * float4(0.44444, 0.44444, 0.44444, 0.22222);
						r9.xyzw = r10.ywyw + r10.xzxz;
						r11.xyzw = r8.yyww + r8.xxzz;
						r2.yz = r10.yw / r9.zw;
						r2.yz = r2.yz + float2(-1.5, 0.5);
						r7.zw = r8.yw / r11.yw;
						r7.zw = r7.zw + float2(-1.5, 0.5);
						r8.xy = r2.yz * _ShadowMapTexture_TexelSize.xx;
						r8.zw = r7.zw * _ShadowMapTexture_TexelSize.yy;
						r9.xyzw = r9.xyzw * r11.xyzw;
						r10.xyzw = r7.xyxy * _ShadowMapTexture_TexelSize.xyxy + r8.xzyz;
						r2.y = _ShadowMapTexture.SampleCmpLevelZero(sampler_ShadowMapTexture, r10.xy, r2.w);
						r2.z = _ShadowMapTexture.SampleCmpLevelZero(sampler_ShadowMapTexture, r10.zw, r2.w);
						r2.z = r2.z * r9.y;
						r2.y = r9.x * r2.y + r2.z;
						r7.xyzw = r7.xyxy * _ShadowMapTexture_TexelSize.xyxy + r8.xwyw;
						r2.z = _ShadowMapTexture.SampleCmpLevelZero(sampler_ShadowMapTexture, r7.xy, r2.w);
						r2.y = r9.z * r2.z + r2.y;
						r2.z = _ShadowMapTexture.SampleCmpLevelZero(sampler_ShadowMapTexture, r7.zw, r2.w);
						r2.y = r9.w * r2.z + r2.y;
						r2.z = -_LightShadowData.x + 1.0;
						r2.y = r2.y * r2.z + _LightShadowData.x;
					}
					else
					{
						r2.y = 1.0;
					}
					r2.x = -r2.y + r2.x;
					r1.w = r1.w * r2.x + r2.y;
					r2.x = asfloat((uint)((0) < (r6.z)) * 0xffffffffu);
					r2.x = asfloat(asuint(r2.x) & 0x3f800000u);
					r2.yz = r6.xy / r6.ww;
					r2.yz = r2.yz + (float2)0.5;
					r7.xyzw = _LightTexture0.Sample(sampler_LightTexture0, r2.yz).xyzw;
					r2.x = r2.x * r7.w;
					r2.y = dot(r6.xyz, r6.xyz);
					r6.xyzw = _LightTextureB0.Sample(sampler_LightTextureB0, r2.yy).xyzw;
					r2.x = r2.x * r6.x;
					r1.w = r1.w * r2.x;
					r2.xyz = r1.www * _LightColor0.xyz;
					r1.w = dot(v2.xyz, v2.xyz);
					r1.w = rsqrt(r1.w);
					r6.xyz = r1.www * v2.xyz;
					r4.xyz = r4.xyz * v4.xyz + (float3)-0.04;
					r4.xyz = _Metallic.xxx * r4.xyz + (float3)0.04;
					r1.w = -_Metallic.x * 0.96 + 0.96;
					r5.xyz = r1.www * r5.xyz;
					r1.w = -_Glossiness.x + 1.0;
					r0.xyz = r0.xyz * r0.www + r3.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = max(r0.w, 0.001);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					r0.w = dot(r6.xyz, r3.xyz);
					r2.w = saturate(dot(r6.xyz, r1.xyz));
					r3.x = saturate(dot(r6.xyz, r0.xyz));
					r0.x = saturate(dot(r1.xyz, r0.xyz));
					r0.y = r0.x * r0.x;
					r0.y = dot(r0.yy, r1.ww);
					r0.y = r0.y + -0.5;
					r0.z = -r2.w + 1.0;
					r1.x = r0.z * r0.z;
					r1.x = r1.x * r1.x;
					r0.z = r0.z * r1.x;
					r0.z = r0.y * r0.z + 1.0;
					r1.x = -abs(r0.w) + 1.0;
					r1.y = r1.x * r1.x;
					r1.y = r1.y * r1.y;
					r1.x = r1.x * r1.y;
					r0.y = r0.y * r1.x + 1.0;
					r0.y = r0.y * r0.z;
					r0.z = r1.w * r1.w;
					r0.z = max(r0.z, 0.002);
					r1.x = -r0.z + 1.0;
					r1.y = abs(r0.w) * r1.x + r0.z;
					r1.x = r2.w * r1.x + r0.z;
					r0.w = abs(r0.w) * r1.x;
					r0.w = r2.w * r1.y + r0.w;
					r0.w = r0.w + 1e-05;
					r0.w = 0.5 / r0.w;
					r0.z = r0.z * r0.z;
					r1.x = r3.x * r0.z + -r3.x;
					r1.x = r1.x * r3.x + 1.0;
					r0.z = r0.z * 0.31830987;
					r1.x = r1.x * r1.x + 1e-07;
					r0.z = r0.z / r1.x;
					r0.z = r0.z * r0.w;
					r0.z = r0.z * 3.1415927;
					r0.yz = r2.ww * r0.yz;
					r0.z = max(r0.z, 0);
					r0.w = dot(r4.xyz, r4.xyz);
					r0.w = asfloat((uint)((r0.w) != (0)) * 0xffffffffu);
					r0.w = asfloat(asuint(r0.w) & 0x3f800000u);
					r0.z = r0.w * r0.z;
					r1.xyz = r0.yyy * r2.xyz;
					r0.yzw = r2.xyz * r0.zzz;
					r0.x = -r0.x + 1.0;
					r1.w = r0.x * r0.x;
					r1.w = r1.w * r1.w;
					r0.x = r0.x * r1.w;
					r2.xyz = -r4.xyz + (float3)1.0;
					r2.xyz = r2.xyz * r0.xxx + r4.xyz;
					r0.xyz = r0.yzw * r2.xyz;
					r0.xyz = r5.xyz * r1.xyz + r0.xyz;
					r0.w = v1.z / _ProjectionParams.y;
					r0.w = -r0.w + 1.0;
					r0.w = r0.w * _ProjectionParams.z;
					r0.w = max(r0.w, 0);
					r0.w = r0.w * unity_FogParams.x;
					r0.w = r0.w * -r0.w;
					r0.w = exp2(r0.w);
					o0.xyz = r0.xyz * r0.www;
					o0.w = 1.0;
			}
			#elif defined(DIRECTIONAL) && defined(FOG_EXP2) && defined(SHADOWS_SCREEN)
			Texture2D _ShadowMapTexture; SamplerState sampler_ShadowMapTexture;
			void frag(v2f i, out float4 o0 : SV_Target0)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					float4 v2 = 0;
					float4 v3 = 0;
					float4 v4 = 0;
					float4 v5 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xy = i.TEXCOORD0;
					v1.z = i.TEXCOORD5;
					v2.xyz = i.TEXCOORD1;
					v3.xyz = i.TEXCOORD2;
					v4.xyzw = i.COLOR0;
					v5.xyzw = i.TEXCOORD4;
					o0 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0;
					r0.xyz = -v3.xyz + _WorldSpaceCameraPos.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r1.xyz = r0.www * r0.xyz;
					r2.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
					r2.xyz = r2.xyz * _Color.xyz;
					r3.xyz = r2.xyz * v4.xyz;
					r4.x = transpose(unity_MatrixV)[0].z;
					r4.y = transpose(unity_MatrixV)[1].z;
					r4.z = transpose(unity_MatrixV)[2].z;
					r1.w = dot(r0.xyz, r4.xyz);
					r4.xyz = v3.xyz + -unity_ShadowFadeCenterAndType.xyz;
					r2.w = dot(r4.xyz, r4.xyz);
					r2.w = sqrt(r2.w);
					r2.w = -r1.w + r2.w;
					r1.w = unity_ShadowFadeCenterAndType.w * r2.w + r1.w;
					r1.w = saturate(r1.w * _LightShadowData.z + _LightShadowData.w);
					r2.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r2.w) != 0u)
					{
						r2.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r4.xyz = v3.yyy * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r4.xyz = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v3.xxx + r4.xyz;
						r4.xyz = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v3.zzz + r4.xyz;
						r4.xyz = r4.xyz + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r4.xyz = (asuint(r2.www) != 0u) ? r4.xyz : v3.xyz;
						r4.xyz = r4.xyz + -unity_ProbeVolumeMin.xyz;
						r4.yzw = r4.xyz * unity_ProbeVolumeSizeInv.xyz;
						r2.w = r4.y * 0.25 + 0.75;
						r3.w = unity_ProbeVolumeParams.z * 0.5 + 0.75;
						r4.x = max(r2.w, r3.w);
						r4.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r4.xzw).xyzw;
					}
					else
					{
						r4.xyzw = (float4)1.0;
					}
					r2.w = saturate(dot(r4.xyzw, unity_OcclusionMaskSelector.xyzw));
					r4.xy = v5.xy / v5.ww;
					r4.xyzw = _ShadowMapTexture.Sample(sampler_ShadowMapTexture, r4.xy).xyzw;
					r2.w = r2.w + -r4.x;
					r1.w = r1.w * r2.w + r4.x;
					r4.xyz = r1.www * _LightColor0.xyz;
					r1.w = dot(v2.xyz, v2.xyz);
					r1.w = rsqrt(r1.w);
					r5.xyz = r1.www * v2.xyz;
					r2.xyz = r2.xyz * v4.xyz + (float3)-0.04;
					r2.xyz = _Metallic.xxx * r2.xyz + (float3)0.04;
					r1.w = -_Metallic.x * 0.96 + 0.96;
					r3.xyz = r1.www * r3.xyz;
					r1.w = -_Glossiness.x + 1.0;
					r0.xyz = r0.xyz * r0.www + _WorldSpaceLightPos0.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = max(r0.w, 0.001);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					r0.w = dot(r5.xyz, r1.xyz);
					r1.x = saturate(dot(r5.xyz, _WorldSpaceLightPos0.xyz));
					r1.y = saturate(dot(r5.xyz, r0.xyz));
					r0.x = saturate(dot(_WorldSpaceLightPos0.xyz, r0.xyz));
					r0.y = r0.x * r0.x;
					r0.y = dot(r0.yy, r1.ww);
					r0.y = r0.y + -0.5;
					r0.z = -r1.x + 1.0;
					r1.z = r0.z * r0.z;
					r1.z = r1.z * r1.z;
					r0.z = r0.z * r1.z;
					r0.z = r0.y * r0.z + 1.0;
					r1.z = -abs(r0.w) + 1.0;
					r2.w = r1.z * r1.z;
					r2.w = r2.w * r2.w;
					r1.z = r1.z * r2.w;
					r0.y = r0.y * r1.z + 1.0;
					r0.y = r0.y * r0.z;
					r0.z = r1.w * r1.w;
					r0.z = max(r0.z, 0.002);
					r1.z = -r0.z + 1.0;
					r1.w = abs(r0.w) * r1.z + r0.z;
					r1.z = r1.x * r1.z + r0.z;
					r0.w = abs(r0.w) * r1.z;
					r0.w = r1.x * r1.w + r0.w;
					r0.w = r0.w + 1e-05;
					r0.w = 0.5 / r0.w;
					r0.z = r0.z * r0.z;
					r1.z = r1.y * r0.z + -r1.y;
					r1.y = r1.z * r1.y + 1.0;
					r0.z = r0.z * 0.31830987;
					r1.y = r1.y * r1.y + 1e-07;
					r0.z = r0.z / r1.y;
					r0.z = r0.z * r0.w;
					r0.z = r0.z * 3.1415927;
					r0.yz = r1.xx * r0.yz;
					r0.z = max(r0.z, 0);
					r0.w = dot(r2.xyz, r2.xyz);
					r0.w = asfloat((uint)((r0.w) != (0)) * 0xffffffffu);
					r0.w = asfloat(asuint(r0.w) & 0x3f800000u);
					r0.z = r0.w * r0.z;
					r1.xyz = r0.yyy * r4.xyz;
					r0.yzw = r4.xyz * r0.zzz;
					r0.x = -r0.x + 1.0;
					r1.w = r0.x * r0.x;
					r1.w = r1.w * r1.w;
					r0.x = r0.x * r1.w;
					r4.xyz = -r2.xyz + (float3)1.0;
					r2.xyz = r4.xyz * r0.xxx + r2.xyz;
					r0.xyz = r0.yzw * r2.xyz;
					r0.xyz = r3.xyz * r1.xyz + r0.xyz;
					r0.w = v1.z / _ProjectionParams.y;
					r0.w = -r0.w + 1.0;
					r0.w = r0.w * _ProjectionParams.z;
					r0.w = max(r0.w, 0);
					r0.w = r0.w * unity_FogParams.x;
					r0.w = r0.w * -r0.w;
					r0.w = exp2(r0.w);
					o0.xyz = r0.xyz * r0.www;
					o0.w = 1.0;
			}
			#elif defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP2) && defined(SHADOWS_SCREEN)
			Texture2D _ShadowMapTexture; SamplerState sampler_ShadowMapTexture;
			Texture2D _LightTexture0; SamplerState sampler_LightTexture0;
			void frag(v2f i, out float4 o0 : SV_Target0)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					float4 v2 = 0;
					float4 v3 = 0;
					float4 v4 = 0;
					float4 v5 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xy = i.TEXCOORD0;
					v1.zw = i.TEXCOORD3;
					v2.xyz = i.TEXCOORD1;
					v2.w = i.TEXCOORD5;
					v3.xyz = i.TEXCOORD2;
					v4.xyzw = i.COLOR0;
					v5.xyzw = i.TEXCOORD4;
					o0 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0;
					r0.xyz = -v3.xyz + _WorldSpaceCameraPos.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r1.xyz = r0.www * r0.xyz;
					r2.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
					r2.xyz = r2.xyz * _Color.xyz;
					r3.xyz = r2.xyz * v4.xyz;
					r4.xy = v3.yy * transpose(unity_WorldToLight)[1].xy;
					r4.xy = transpose(unity_WorldToLight)[0].xy * v3.xx + r4.xy;
					r4.xy = transpose(unity_WorldToLight)[2].xy * v3.zz + r4.xy;
					r4.xy = r4.xy + transpose(unity_WorldToLight)[3].xy;
					r5.x = transpose(unity_MatrixV)[0].z;
					r5.y = transpose(unity_MatrixV)[1].z;
					r5.z = transpose(unity_MatrixV)[2].z;
					r1.w = dot(r0.xyz, r5.xyz);
					r5.xyz = v3.xyz + -unity_ShadowFadeCenterAndType.xyz;
					r2.w = dot(r5.xyz, r5.xyz);
					r2.w = sqrt(r2.w);
					r2.w = -r1.w + r2.w;
					r1.w = unity_ShadowFadeCenterAndType.w * r2.w + r1.w;
					r1.w = saturate(r1.w * _LightShadowData.z + _LightShadowData.w);
					r2.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r2.w) != 0u)
					{
						r2.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r5.xyz = v3.yyy * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r5.xyz = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v3.xxx + r5.xyz;
						r5.xyz = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v3.zzz + r5.xyz;
						r5.xyz = r5.xyz + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r5.xyz = (asuint(r2.www) != 0u) ? r5.xyz : v3.xyz;
						r5.xyz = r5.xyz + -unity_ProbeVolumeMin.xyz;
						r5.yzw = r5.xyz * unity_ProbeVolumeSizeInv.xyz;
						r2.w = r5.y * 0.25 + 0.75;
						r3.w = unity_ProbeVolumeParams.z * 0.5 + 0.75;
						r5.x = max(r2.w, r3.w);
						r5.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r5.xzw).xyzw;
					}
					else
					{
						r5.xyzw = (float4)1.0;
					}
					r2.w = saturate(dot(r5.xyzw, unity_OcclusionMaskSelector.xyzw));
					r4.zw = v5.xy / v5.ww;
					r5.xyzw = _ShadowMapTexture.Sample(sampler_ShadowMapTexture, r4.zw).xyzw;
					r2.w = r2.w + -r5.x;
					r1.w = r1.w * r2.w + r5.x;
					r4.xyzw = _LightTexture0.Sample(sampler_LightTexture0, r4.xy).xyzw;
					r1.w = r1.w * r4.w;
					r4.xyz = r1.www * _LightColor0.xyz;
					r1.w = dot(v2.xyz, v2.xyz);
					r1.w = rsqrt(r1.w);
					r5.xyz = r1.www * v2.xyz;
					r2.xyz = r2.xyz * v4.xyz + (float3)-0.04;
					r2.xyz = _Metallic.xxx * r2.xyz + (float3)0.04;
					r1.w = -_Metallic.x * 0.96 + 0.96;
					r3.xyz = r1.www * r3.xyz;
					r1.w = -_Glossiness.x + 1.0;
					r0.xyz = r0.xyz * r0.www + _WorldSpaceLightPos0.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = max(r0.w, 0.001);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					r0.w = dot(r5.xyz, r1.xyz);
					r1.x = saturate(dot(r5.xyz, _WorldSpaceLightPos0.xyz));
					r1.y = saturate(dot(r5.xyz, r0.xyz));
					r0.x = saturate(dot(_WorldSpaceLightPos0.xyz, r0.xyz));
					r0.y = r0.x * r0.x;
					r0.y = dot(r0.yy, r1.ww);
					r0.y = r0.y + -0.5;
					r0.z = -r1.x + 1.0;
					r1.z = r0.z * r0.z;
					r1.z = r1.z * r1.z;
					r0.z = r0.z * r1.z;
					r0.z = r0.y * r0.z + 1.0;
					r1.z = -abs(r0.w) + 1.0;
					r2.w = r1.z * r1.z;
					r2.w = r2.w * r2.w;
					r1.z = r1.z * r2.w;
					r0.y = r0.y * r1.z + 1.0;
					r0.y = r0.y * r0.z;
					r0.z = r1.w * r1.w;
					r0.z = max(r0.z, 0.002);
					r1.z = -r0.z + 1.0;
					r1.w = abs(r0.w) * r1.z + r0.z;
					r1.z = r1.x * r1.z + r0.z;
					r0.w = abs(r0.w) * r1.z;
					r0.w = r1.x * r1.w + r0.w;
					r0.w = r0.w + 1e-05;
					r0.w = 0.5 / r0.w;
					r0.z = r0.z * r0.z;
					r1.z = r1.y * r0.z + -r1.y;
					r1.y = r1.z * r1.y + 1.0;
					r0.z = r0.z * 0.31830987;
					r1.y = r1.y * r1.y + 1e-07;
					r0.z = r0.z / r1.y;
					r0.z = r0.z * r0.w;
					r0.z = r0.z * 3.1415927;
					r0.yz = r1.xx * r0.yz;
					r0.z = max(r0.z, 0);
					r0.w = dot(r2.xyz, r2.xyz);
					r0.w = asfloat((uint)((r0.w) != (0)) * 0xffffffffu);
					r0.w = asfloat(asuint(r0.w) & 0x3f800000u);
					r0.z = r0.w * r0.z;
					r1.xyz = r0.yyy * r4.xyz;
					r0.yzw = r4.xyz * r0.zzz;
					r0.x = -r0.x + 1.0;
					r1.w = r0.x * r0.x;
					r1.w = r1.w * r1.w;
					r0.x = r0.x * r1.w;
					r4.xyz = -r2.xyz + (float3)1.0;
					r2.xyz = r4.xyz * r0.xxx + r2.xyz;
					r0.xyz = r0.yzw * r2.xyz;
					r0.xyz = r3.xyz * r1.xyz + r0.xyz;
					r0.w = v2.w / _ProjectionParams.y;
					r0.w = -r0.w + 1.0;
					r0.w = r0.w * _ProjectionParams.z;
					r0.w = max(r0.w, 0);
					r0.w = r0.w * unity_FogParams.x;
					r0.w = r0.w * -r0.w;
					r0.w = exp2(r0.w);
					o0.xyz = r0.xyz * r0.www;
					o0.w = 1.0;
			}
			#elif defined(FOG_EXP2) && defined(POINT) && defined(SHADOWS_CUBE)
			Texture2D _LightTexture0; SamplerState sampler_LightTexture0;
			TextureCube _ShadowMapTexture; SamplerComparisonState sampler_ShadowMapTexture;
			void frag(v2f i, out float4 o0 : SV_Target0)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					float4 v2 = 0;
					float4 v3 = 0;
					float4 v4 = 0;
					float4 v5 = 0;
					float4 v6 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xy = i.TEXCOORD0;
					v1.z = i.TEXCOORD5;
					v2.xyz = i.TEXCOORD1;
					v3.xyz = i.TEXCOORD2;
					v4.xyzw = i.COLOR0;
					v5.xyz = i.TEXCOORD3;
					v6.xyzw = i.TEXCOORD4;
					o0 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0, r7 = 0;
					r0.xyz = -v3.xyz + _WorldSpaceLightPos0.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r1.xyz = r0.www * r0.xyz;
					r2.xyz = -v3.xyz + _WorldSpaceCameraPos.xyz;
					r1.w = dot(r2.xyz, r2.xyz);
					r1.w = rsqrt(r1.w);
					r3.xyz = r1.www * r2.xyz;
					r4.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
					r4.xyz = r4.xyz * _Color.xyz;
					r5.xyz = r4.xyz * v4.xyz;
					r6.xyz = v3.yyy * transpose(unity_WorldToLight)[1].xyz;
					r6.xyz = transpose(unity_WorldToLight)[0].xyz * v3.xxx + r6.xyz;
					r6.xyz = transpose(unity_WorldToLight)[2].xyz * v3.zzz + r6.xyz;
					r6.xyz = r6.xyz + transpose(unity_WorldToLight)[3].xyz;
					r7.x = transpose(unity_MatrixV)[0].z;
					r7.y = transpose(unity_MatrixV)[1].z;
					r7.z = transpose(unity_MatrixV)[2].z;
					r1.w = dot(r2.xyz, r7.xyz);
					r2.xyz = v3.xyz + -unity_ShadowFadeCenterAndType.xyz;
					r2.x = dot(r2.xyz, r2.xyz);
					r2.x = sqrt(r2.x);
					r2.x = -r1.w + r2.x;
					r1.w = unity_ShadowFadeCenterAndType.w * r2.x + r1.w;
					r1.w = saturate(r1.w * _LightShadowData.z + _LightShadowData.w);
					r2.x = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r2.x) != 0u)
					{
						r2.x = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r2.yzw = v3.yyy * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r2.yzw = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v3.xxx + r2.yzw;
						r2.yzw = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v3.zzz + r2.yzw;
						r2.yzw = r2.yzw + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r2.xyz = (asuint(r2.xxx) != 0u) ? r2.yzw : v3.xyz;
						r2.xyz = r2.xyz + -unity_ProbeVolumeMin.xyz;
						r2.yzw = r2.xyz * unity_ProbeVolumeSizeInv.xyz;
						r2.y = r2.y * 0.25 + 0.75;
						r3.w = unity_ProbeVolumeParams.z * 0.5 + 0.75;
						r2.x = max(r2.y, r3.w);
						r2.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.xzw).xyzw;
					}
					else
					{
						r2.xyzw = (float4)1.0;
					}
					r2.x = saturate(dot(r2.xyzw, unity_OcclusionMaskSelector.xyzw));
					r2.yzw = v3.xyz + -_LightPositionRange.xyz;
					r3.w = max(abs(r2.z), abs(r2.y));
					r3.w = max(abs(r2.w), r3.w);
					r3.w = r3.w + -_LightProjectionParams.z;
					r3.w = max(r3.w, 1e-05);
					r3.w = r3.w * _LightProjectionParams.w;
					r3.w = _LightProjectionParams.y / r3.w;
					r3.w = r3.w + -_LightProjectionParams.x;
					r3.w = -r3.w + 1.0;
					r2.y = _ShadowMapTexture.SampleCmpLevelZero(sampler_ShadowMapTexture, r2.yzw, r3.w);
					r2.z = -_LightShadowData.x + 1.0;
					r2.y = r2.y * r2.z + _LightShadowData.x;
					r2.x = -r2.y + r2.x;
					r1.w = r1.w * r2.x + r2.y;
					r2.x = dot(r6.xyz, r6.xyz);
					r2.xyzw = _LightTexture0.Sample(sampler_LightTexture0, r2.xx).xyzw;
					r1.w = r1.w * r2.x;
					r2.xyz = r1.www * _LightColor0.xyz;
					r1.w = dot(v2.xyz, v2.xyz);
					r1.w = rsqrt(r1.w);
					r6.xyz = r1.www * v2.xyz;
					r4.xyz = r4.xyz * v4.xyz + (float3)-0.04;
					r4.xyz = _Metallic.xxx * r4.xyz + (float3)0.04;
					r1.w = -_Metallic.x * 0.96 + 0.96;
					r5.xyz = r1.www * r5.xyz;
					r1.w = -_Glossiness.x + 1.0;
					r0.xyz = r0.xyz * r0.www + r3.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = max(r0.w, 0.001);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					r0.w = dot(r6.xyz, r3.xyz);
					r2.w = saturate(dot(r6.xyz, r1.xyz));
					r3.x = saturate(dot(r6.xyz, r0.xyz));
					r0.x = saturate(dot(r1.xyz, r0.xyz));
					r0.y = r0.x * r0.x;
					r0.y = dot(r0.yy, r1.ww);
					r0.y = r0.y + -0.5;
					r0.z = -r2.w + 1.0;
					r1.x = r0.z * r0.z;
					r1.x = r1.x * r1.x;
					r0.z = r0.z * r1.x;
					r0.z = r0.y * r0.z + 1.0;
					r1.x = -abs(r0.w) + 1.0;
					r1.y = r1.x * r1.x;
					r1.y = r1.y * r1.y;
					r1.x = r1.x * r1.y;
					r0.y = r0.y * r1.x + 1.0;
					r0.y = r0.y * r0.z;
					r0.z = r1.w * r1.w;
					r0.z = max(r0.z, 0.002);
					r1.x = -r0.z + 1.0;
					r1.y = abs(r0.w) * r1.x + r0.z;
					r1.x = r2.w * r1.x + r0.z;
					r0.w = abs(r0.w) * r1.x;
					r0.w = r2.w * r1.y + r0.w;
					r0.w = r0.w + 1e-05;
					r0.w = 0.5 / r0.w;
					r0.z = r0.z * r0.z;
					r1.x = r3.x * r0.z + -r3.x;
					r1.x = r1.x * r3.x + 1.0;
					r0.z = r0.z * 0.31830987;
					r1.x = r1.x * r1.x + 1e-07;
					r0.z = r0.z / r1.x;
					r0.z = r0.z * r0.w;
					r0.z = r0.z * 3.1415927;
					r0.yz = r2.ww * r0.yz;
					r0.z = max(r0.z, 0);
					r0.w = dot(r4.xyz, r4.xyz);
					r0.w = asfloat((uint)((r0.w) != (0)) * 0xffffffffu);
					r0.w = asfloat(asuint(r0.w) & 0x3f800000u);
					r0.z = r0.w * r0.z;
					r1.xyz = r0.yyy * r2.xyz;
					r0.yzw = r2.xyz * r0.zzz;
					r0.x = -r0.x + 1.0;
					r1.w = r0.x * r0.x;
					r1.w = r1.w * r1.w;
					r0.x = r0.x * r1.w;
					r2.xyz = -r4.xyz + (float3)1.0;
					r2.xyz = r2.xyz * r0.xxx + r4.xyz;
					r0.xyz = r0.yzw * r2.xyz;
					r0.xyz = r5.xyz * r1.xyz + r0.xyz;
					r0.w = v1.z / _ProjectionParams.y;
					r0.w = -r0.w + 1.0;
					r0.w = r0.w * _ProjectionParams.z;
					r0.w = max(r0.w, 0);
					r0.w = r0.w * unity_FogParams.x;
					r0.w = r0.w * -r0.w;
					r0.w = exp2(r0.w);
					o0.xyz = r0.xyz * r0.www;
					o0.w = 1.0;
			}
			#elif defined(FOG_EXP2) && defined(POINT_COOKIE) && defined(SHADOWS_CUBE)
			TextureCube _LightTexture0; SamplerState sampler_LightTexture0;
			TextureCube _ShadowMapTexture; SamplerComparisonState sampler_ShadowMapTexture;
			void frag(v2f i, out float4 o0 : SV_Target0)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					float4 v2 = 0;
					float4 v3 = 0;
					float4 v4 = 0;
					float4 v5 = 0;
					float4 v6 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xy = i.TEXCOORD0;
					v1.z = i.TEXCOORD5;
					v2.xyz = i.TEXCOORD1;
					v3.xyz = i.TEXCOORD2;
					v4.xyzw = i.COLOR0;
					v5.xyz = i.TEXCOORD3;
					v6.xyzw = i.TEXCOORD4;
					o0 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0, r7 = 0;
					r0.xyz = -v3.xyz + _WorldSpaceLightPos0.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r1.xyz = r0.www * r0.xyz;
					r2.xyz = -v3.xyz + _WorldSpaceCameraPos.xyz;
					r1.w = dot(r2.xyz, r2.xyz);
					r1.w = rsqrt(r1.w);
					r3.xyz = r1.www * r2.xyz;
					r4.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
					r4.xyz = r4.xyz * _Color.xyz;
					r5.xyz = r4.xyz * v4.xyz;
					r6.xyz = v3.yyy * transpose(unity_WorldToLight)[1].xyz;
					r6.xyz = transpose(unity_WorldToLight)[0].xyz * v3.xxx + r6.xyz;
					r6.xyz = transpose(unity_WorldToLight)[2].xyz * v3.zzz + r6.xyz;
					r6.xyz = r6.xyz + transpose(unity_WorldToLight)[3].xyz;
					r7.x = transpose(unity_MatrixV)[0].z;
					r7.y = transpose(unity_MatrixV)[1].z;
					r7.z = transpose(unity_MatrixV)[2].z;
					r1.w = dot(r2.xyz, r7.xyz);
					r2.xyz = v3.xyz + -unity_ShadowFadeCenterAndType.xyz;
					r2.x = dot(r2.xyz, r2.xyz);
					r2.x = sqrt(r2.x);
					r2.x = -r1.w + r2.x;
					r1.w = unity_ShadowFadeCenterAndType.w * r2.x + r1.w;
					r1.w = saturate(r1.w * _LightShadowData.z + _LightShadowData.w);
					r2.x = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r2.x) != 0u)
					{
						r2.x = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r2.yzw = v3.yyy * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r2.yzw = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v3.xxx + r2.yzw;
						r2.yzw = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v3.zzz + r2.yzw;
						r2.yzw = r2.yzw + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r2.xyz = (asuint(r2.xxx) != 0u) ? r2.yzw : v3.xyz;
						r2.xyz = r2.xyz + -unity_ProbeVolumeMin.xyz;
						r2.yzw = r2.xyz * unity_ProbeVolumeSizeInv.xyz;
						r2.y = r2.y * 0.25 + 0.75;
						r3.w = unity_ProbeVolumeParams.z * 0.5 + 0.75;
						r2.x = max(r2.y, r3.w);
						r2.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.xzw).xyzw;
					}
					else
					{
						r2.xyzw = (float4)1.0;
					}
					r2.x = saturate(dot(r2.xyzw, unity_OcclusionMaskSelector.xyzw));
					r2.yzw = v3.xyz + -_LightPositionRange.xyz;
					r3.w = max(abs(r2.z), abs(r2.y));
					r3.w = max(abs(r2.w), r3.w);
					r3.w = r3.w + -_LightProjectionParams.z;
					r3.w = max(r3.w, 1e-05);
					r3.w = r3.w * _LightProjectionParams.w;
					r3.w = _LightProjectionParams.y / r3.w;
					r3.w = r3.w + -_LightProjectionParams.x;
					r3.w = -r3.w + 1.0;
					r2.y = _ShadowMapTexture.SampleCmpLevelZero(sampler_ShadowMapTexture, r2.yzw, r3.w);
					r2.z = -_LightShadowData.x + 1.0;
					r2.y = r2.y * r2.z + _LightShadowData.x;
					r2.x = -r2.y + r2.x;
					r1.w = r1.w * r2.x + r2.y;
					r2.x = dot(r6.xyz, r6.xyz);
					r2.xyzw = _LightTextureB0.Sample(sampler_LightTextureB0, r2.xx).xyzw;
					r6.xyzw = _LightTexture0.Sample(sampler_LightTexture0, r6.xyz).xyzw;
					r2.x = r2.x * r6.w;
					r1.w = r1.w * r2.x;
					r2.xyz = r1.www * _LightColor0.xyz;
					r1.w = dot(v2.xyz, v2.xyz);
					r1.w = rsqrt(r1.w);
					r6.xyz = r1.www * v2.xyz;
					r4.xyz = r4.xyz * v4.xyz + (float3)-0.04;
					r4.xyz = _Metallic.xxx * r4.xyz + (float3)0.04;
					r1.w = -_Metallic.x * 0.96 + 0.96;
					r5.xyz = r1.www * r5.xyz;
					r1.w = -_Glossiness.x + 1.0;
					r0.xyz = r0.xyz * r0.www + r3.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = max(r0.w, 0.001);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					r0.w = dot(r6.xyz, r3.xyz);
					r2.w = saturate(dot(r6.xyz, r1.xyz));
					r3.x = saturate(dot(r6.xyz, r0.xyz));
					r0.x = saturate(dot(r1.xyz, r0.xyz));
					r0.y = r0.x * r0.x;
					r0.y = dot(r0.yy, r1.ww);
					r0.y = r0.y + -0.5;
					r0.z = -r2.w + 1.0;
					r1.x = r0.z * r0.z;
					r1.x = r1.x * r1.x;
					r0.z = r0.z * r1.x;
					r0.z = r0.y * r0.z + 1.0;
					r1.x = -abs(r0.w) + 1.0;
					r1.y = r1.x * r1.x;
					r1.y = r1.y * r1.y;
					r1.x = r1.x * r1.y;
					r0.y = r0.y * r1.x + 1.0;
					r0.y = r0.y * r0.z;
					r0.z = r1.w * r1.w;
					r0.z = max(r0.z, 0.002);
					r1.x = -r0.z + 1.0;
					r1.y = abs(r0.w) * r1.x + r0.z;
					r1.x = r2.w * r1.x + r0.z;
					r0.w = abs(r0.w) * r1.x;
					r0.w = r2.w * r1.y + r0.w;
					r0.w = r0.w + 1e-05;
					r0.w = 0.5 / r0.w;
					r0.z = r0.z * r0.z;
					r1.x = r3.x * r0.z + -r3.x;
					r1.x = r1.x * r3.x + 1.0;
					r0.z = r0.z * 0.31830987;
					r1.x = r1.x * r1.x + 1e-07;
					r0.z = r0.z / r1.x;
					r0.z = r0.z * r0.w;
					r0.z = r0.z * 3.1415927;
					r0.yz = r2.ww * r0.yz;
					r0.z = max(r0.z, 0);
					r0.w = dot(r4.xyz, r4.xyz);
					r0.w = asfloat((uint)((r0.w) != (0)) * 0xffffffffu);
					r0.w = asfloat(asuint(r0.w) & 0x3f800000u);
					r0.z = r0.w * r0.z;
					r1.xyz = r0.yyy * r2.xyz;
					r0.yzw = r2.xyz * r0.zzz;
					r0.x = -r0.x + 1.0;
					r1.w = r0.x * r0.x;
					r1.w = r1.w * r1.w;
					r0.x = r0.x * r1.w;
					r2.xyz = -r4.xyz + (float3)1.0;
					r2.xyz = r2.xyz * r0.xxx + r4.xyz;
					r0.xyz = r0.yzw * r2.xyz;
					r0.xyz = r5.xyz * r1.xyz + r0.xyz;
					r0.w = v1.z / _ProjectionParams.y;
					r0.w = -r0.w + 1.0;
					r0.w = r0.w * _ProjectionParams.z;
					r0.w = max(r0.w, 0);
					r0.w = r0.w * unity_FogParams.x;
					r0.w = r0.w * -r0.w;
					r0.w = exp2(r0.w);
					o0.xyz = r0.xyz * r0.www;
					o0.w = 1.0;
			}
			#elif defined(FOG_EXP2) && defined(SHADOWS_DEPTH) && defined(SPOT)
			Texture2D _LightTexture0; SamplerState sampler_LightTexture0;
			Texture2D _ShadowMapTexture; SamplerComparisonState sampler_ShadowMapTexture;
			void frag(v2f i, out float4 o0 : SV_Target0)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					float4 v2 = 0;
					float4 v3 = 0;
					float4 v4 = 0;
					float4 v5 = 0;
					float4 v6 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xy = i.TEXCOORD0;
					v1.z = i.TEXCOORD5;
					v2.xyz = i.TEXCOORD1;
					v3.xyz = i.TEXCOORD2;
					v4.xyzw = i.COLOR0;
					v5.xyzw = i.TEXCOORD3;
					v6.xyzw = i.TEXCOORD4;
					o0 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0, r7 = 0;
					r0.xyz = -v3.xyz + _WorldSpaceLightPos0.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r1.xyz = r0.www * r0.xyz;
					r2.xyz = -v3.xyz + _WorldSpaceCameraPos.xyz;
					r1.w = dot(r2.xyz, r2.xyz);
					r1.w = rsqrt(r1.w);
					r3.xyz = r1.www * r2.xyz;
					r4.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
					r4.xyz = r4.xyz * _Color.xyz;
					r5.xyz = r4.xyz * v4.xyz;
					r6.xyzw = v3.yyyy * transpose(unity_WorldToLight)[1].xyzw;
					r6.xyzw = transpose(unity_WorldToLight)[0].xyzw * v3.xxxx + r6.xyzw;
					r6.xyzw = transpose(unity_WorldToLight)[2].xyzw * v3.zzzz + r6.xyzw;
					r6.xyzw = r6.xyzw + transpose(unity_WorldToLight)[3].xyzw;
					r7.x = transpose(unity_MatrixV)[0].z;
					r7.y = transpose(unity_MatrixV)[1].z;
					r7.z = transpose(unity_MatrixV)[2].z;
					r1.w = dot(r2.xyz, r7.xyz);
					r2.xyz = v3.xyz + -unity_ShadowFadeCenterAndType.xyz;
					r2.x = dot(r2.xyz, r2.xyz);
					r2.x = sqrt(r2.x);
					r2.x = -r1.w + r2.x;
					r1.w = unity_ShadowFadeCenterAndType.w * r2.x + r1.w;
					r1.w = saturate(r1.w * _LightShadowData.z + _LightShadowData.w);
					r2.x = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r2.x) != 0u)
					{
						r2.x = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r2.yzw = v3.yyy * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r2.yzw = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v3.xxx + r2.yzw;
						r2.yzw = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v3.zzz + r2.yzw;
						r2.yzw = r2.yzw + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r2.xyz = (asuint(r2.xxx) != 0u) ? r2.yzw : v3.xyz;
						r2.xyz = r2.xyz + -unity_ProbeVolumeMin.xyz;
						r2.yzw = r2.xyz * unity_ProbeVolumeSizeInv.xyz;
						r2.y = r2.y * 0.25 + 0.75;
						r3.w = unity_ProbeVolumeParams.z * 0.5 + 0.75;
						r2.x = max(r2.y, r3.w);
						r2.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.xzw).xyzw;
					}
					else
					{
						r2.xyzw = (float4)1.0;
					}
					r2.x = saturate(dot(r2.xyzw, unity_OcclusionMaskSelector.xyzw));
					r7.xyzw = v3.yyyy * transpose(unity_WorldToShadow[0])[1].xyzw;
					r7.xyzw = transpose(unity_WorldToShadow[0])[0].xyzw * v3.xxxx + r7.xyzw;
					r7.xyzw = transpose(unity_WorldToShadow[0])[2].xyzw * v3.zzzz + r7.xyzw;
					r7.xyzw = r7.xyzw + transpose(unity_WorldToShadow[0])[3].xyzw;
					r2.yzw = r7.xyz / r7.www;
					r2.y = _ShadowMapTexture.SampleCmpLevelZero(sampler_ShadowMapTexture, r2.yz, r2.w);
					r2.z = -_LightShadowData.x + 1.0;
					r2.y = r2.y * r2.z + _LightShadowData.x;
					r2.x = -r2.y + r2.x;
					r1.w = r1.w * r2.x + r2.y;
					r2.x = asfloat((uint)((0) < (r6.z)) * 0xffffffffu);
					r2.x = asfloat(asuint(r2.x) & 0x3f800000u);
					r2.yz = r6.xy / r6.ww;
					r2.yz = r2.yz + (float2)0.5;
					r7.xyzw = _LightTexture0.Sample(sampler_LightTexture0, r2.yz).xyzw;
					r2.x = r2.x * r7.w;
					r2.y = dot(r6.xyz, r6.xyz);
					r6.xyzw = _LightTextureB0.Sample(sampler_LightTextureB0, r2.yy).xyzw;
					r2.x = r2.x * r6.x;
					r1.w = r1.w * r2.x;
					r2.xyz = r1.www * _LightColor0.xyz;
					r1.w = dot(v2.xyz, v2.xyz);
					r1.w = rsqrt(r1.w);
					r6.xyz = r1.www * v2.xyz;
					r4.xyz = r4.xyz * v4.xyz + (float3)-0.04;
					r4.xyz = _Metallic.xxx * r4.xyz + (float3)0.04;
					r1.w = -_Metallic.x * 0.96 + 0.96;
					r5.xyz = r1.www * r5.xyz;
					r1.w = -_Glossiness.x + 1.0;
					r0.xyz = r0.xyz * r0.www + r3.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = max(r0.w, 0.001);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					r0.w = dot(r6.xyz, r3.xyz);
					r2.w = saturate(dot(r6.xyz, r1.xyz));
					r3.x = saturate(dot(r6.xyz, r0.xyz));
					r0.x = saturate(dot(r1.xyz, r0.xyz));
					r0.y = r0.x * r0.x;
					r0.y = dot(r0.yy, r1.ww);
					r0.y = r0.y + -0.5;
					r0.z = -r2.w + 1.0;
					r1.x = r0.z * r0.z;
					r1.x = r1.x * r1.x;
					r0.z = r0.z * r1.x;
					r0.z = r0.y * r0.z + 1.0;
					r1.x = -abs(r0.w) + 1.0;
					r1.y = r1.x * r1.x;
					r1.y = r1.y * r1.y;
					r1.x = r1.x * r1.y;
					r0.y = r0.y * r1.x + 1.0;
					r0.y = r0.y * r0.z;
					r0.z = r1.w * r1.w;
					r0.z = max(r0.z, 0.002);
					r1.x = -r0.z + 1.0;
					r1.y = abs(r0.w) * r1.x + r0.z;
					r1.x = r2.w * r1.x + r0.z;
					r0.w = abs(r0.w) * r1.x;
					r0.w = r2.w * r1.y + r0.w;
					r0.w = r0.w + 1e-05;
					r0.w = 0.5 / r0.w;
					r0.z = r0.z * r0.z;
					r1.x = r3.x * r0.z + -r3.x;
					r1.x = r1.x * r3.x + 1.0;
					r0.z = r0.z * 0.31830987;
					r1.x = r1.x * r1.x + 1e-07;
					r0.z = r0.z / r1.x;
					r0.z = r0.z * r0.w;
					r0.z = r0.z * 3.1415927;
					r0.yz = r2.ww * r0.yz;
					r0.z = max(r0.z, 0);
					r0.w = dot(r4.xyz, r4.xyz);
					r0.w = asfloat((uint)((r0.w) != (0)) * 0xffffffffu);
					r0.w = asfloat(asuint(r0.w) & 0x3f800000u);
					r0.z = r0.w * r0.z;
					r1.xyz = r0.yyy * r2.xyz;
					r0.yzw = r2.xyz * r0.zzz;
					r0.x = -r0.x + 1.0;
					r1.w = r0.x * r0.x;
					r1.w = r1.w * r1.w;
					r0.x = r0.x * r1.w;
					r2.xyz = -r4.xyz + (float3)1.0;
					r2.xyz = r2.xyz * r0.xxx + r4.xyz;
					r0.xyz = r0.yzw * r2.xyz;
					r0.xyz = r5.xyz * r1.xyz + r0.xyz;
					r0.w = v1.z / _ProjectionParams.y;
					r0.w = -r0.w + 1.0;
					r0.w = r0.w * _ProjectionParams.z;
					r0.w = max(r0.w, 0);
					r0.w = r0.w * unity_FogParams.x;
					r0.w = r0.w * -r0.w;
					r0.w = exp2(r0.w);
					o0.xyz = r0.xyz * r0.www;
					o0.w = 1.0;
			}
			#elif defined(POINT) && defined(SHADOWS_CUBE) && defined(SHADOWS_SOFT)
			Texture2D _LightTexture0; SamplerState sampler_LightTexture0;
			TextureCube _ShadowMapTexture; SamplerComparisonState sampler_ShadowMapTexture;
			void frag(v2f i, out float4 o0 : SV_Target0)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					float4 v2 = 0;
					float4 v3 = 0;
					float4 v4 = 0;
					float4 v5 = 0;
					float4 v6 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xy = i.TEXCOORD0;
					v2.xyz = i.TEXCOORD1;
					v3.xyz = i.TEXCOORD2;
					v4.xyzw = i.COLOR0;
					v5.xyz = i.TEXCOORD3;
					v6.xyzw = i.TEXCOORD4;
					o0 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0, r7 = 0, r8 = 0;
					r0.xyz = -v3.xyz + _WorldSpaceLightPos0.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r1.xyz = r0.www * r0.xyz;
					r2.xyz = -v3.xyz + _WorldSpaceCameraPos.xyz;
					r1.w = dot(r2.xyz, r2.xyz);
					r1.w = rsqrt(r1.w);
					r3.xyz = r1.www * r2.xyz;
					r4.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
					r4.xyz = r4.xyz * _Color.xyz;
					r5.xyz = r4.xyz * v4.xyz;
					r6.xyz = v3.yyy * transpose(unity_WorldToLight)[1].xyz;
					r6.xyz = transpose(unity_WorldToLight)[0].xyz * v3.xxx + r6.xyz;
					r6.xyz = transpose(unity_WorldToLight)[2].xyz * v3.zzz + r6.xyz;
					r6.xyz = r6.xyz + transpose(unity_WorldToLight)[3].xyz;
					r7.x = transpose(unity_MatrixV)[0].z;
					r7.y = transpose(unity_MatrixV)[1].z;
					r7.z = transpose(unity_MatrixV)[2].z;
					r1.w = dot(r2.xyz, r7.xyz);
					r2.xyz = v3.xyz + -unity_ShadowFadeCenterAndType.xyz;
					r2.x = dot(r2.xyz, r2.xyz);
					r2.x = sqrt(r2.x);
					r2.x = -r1.w + r2.x;
					r1.w = unity_ShadowFadeCenterAndType.w * r2.x + r1.w;
					r1.w = saturate(r1.w * _LightShadowData.z + _LightShadowData.w);
					r2.x = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r2.x) != 0u)
					{
						r2.x = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r2.yzw = v3.yyy * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r2.yzw = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v3.xxx + r2.yzw;
						r2.yzw = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v3.zzz + r2.yzw;
						r2.yzw = r2.yzw + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r2.xyz = (asuint(r2.xxx) != 0u) ? r2.yzw : v3.xyz;
						r2.xyz = r2.xyz + -unity_ProbeVolumeMin.xyz;
						r2.yzw = r2.xyz * unity_ProbeVolumeSizeInv.xyz;
						r2.y = r2.y * 0.25 + 0.75;
						r3.w = unity_ProbeVolumeParams.z * 0.5 + 0.75;
						r2.x = max(r2.y, r3.w);
						r2.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.xzw).xyzw;
					}
					else
					{
						r2.xyzw = (float4)1.0;
					}
					r2.x = saturate(dot(r2.xyzw, unity_OcclusionMaskSelector.xyzw));
					r2.y = asfloat((uint)((r1.w) < (0.99)) * 0xffffffffu);
					if (asuint(r2.y) != 0u)
					{
						r2.yzw = v3.xyz + -_LightPositionRange.xyz;
						r3.w = max(abs(r2.z), abs(r2.y));
						r3.w = max(abs(r2.w), r3.w);
						r3.w = r3.w + -_LightProjectionParams.z;
						r3.w = max(r3.w, 1e-05);
						r3.w = r3.w * _LightProjectionParams.w;
						r3.w = _LightProjectionParams.y / r3.w;
						r3.w = r3.w + -_LightProjectionParams.x;
						r3.w = -r3.w + 1.0;
						r7.xyz = r2.yzw + (float3)0.0078125;
						r7.x = _ShadowMapTexture.SampleCmpLevelZero(sampler_ShadowMapTexture, r7.xyz, r3.w);
						r8.xyz = r2.yzw + float3(-0.0078125, -0.0078125, 0.0078125);
						r7.y = _ShadowMapTexture.SampleCmpLevelZero(sampler_ShadowMapTexture, r8.xyz, r3.w);
						r8.xyz = r2.yzw + float3(-0.0078125, 0.0078125, -0.0078125);
						r7.z = _ShadowMapTexture.SampleCmpLevelZero(sampler_ShadowMapTexture, r8.xyz, r3.w);
						r2.yzw = r2.yzw + float3(0.0078125, -0.0078125, -0.0078125);
						r7.w = _ShadowMapTexture.SampleCmpLevelZero(sampler_ShadowMapTexture, r2.yzw, r3.w);
						r2.y = dot(r7.xyzw, (float4)0.25);
						r2.z = -_LightShadowData.x + 1.0;
						r2.y = r2.y * r2.z + _LightShadowData.x;
					}
					else
					{
						r2.y = 1.0;
					}
					r2.x = -r2.y + r2.x;
					r1.w = r1.w * r2.x + r2.y;
					r2.x = dot(r6.xyz, r6.xyz);
					r2.xyzw = _LightTexture0.Sample(sampler_LightTexture0, r2.xx).xyzw;
					r1.w = r1.w * r2.x;
					r2.xyz = r1.www * _LightColor0.xyz;
					r1.w = dot(v2.xyz, v2.xyz);
					r1.w = rsqrt(r1.w);
					r6.xyz = r1.www * v2.xyz;
					r4.xyz = r4.xyz * v4.xyz + (float3)-0.04;
					r4.xyz = _Metallic.xxx * r4.xyz + (float3)0.04;
					r1.w = -_Metallic.x * 0.96 + 0.96;
					r5.xyz = r1.www * r5.xyz;
					r1.w = -_Glossiness.x + 1.0;
					r0.xyz = r0.xyz * r0.www + r3.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = max(r0.w, 0.001);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					r0.w = dot(r6.xyz, r3.xyz);
					r2.w = saturate(dot(r6.xyz, r1.xyz));
					r3.x = saturate(dot(r6.xyz, r0.xyz));
					r0.x = saturate(dot(r1.xyz, r0.xyz));
					r0.y = r0.x * r0.x;
					r0.y = dot(r0.yy, r1.ww);
					r0.y = r0.y + -0.5;
					r0.z = -r2.w + 1.0;
					r1.x = r0.z * r0.z;
					r1.x = r1.x * r1.x;
					r0.z = r0.z * r1.x;
					r0.z = r0.y * r0.z + 1.0;
					r1.x = -abs(r0.w) + 1.0;
					r1.y = r1.x * r1.x;
					r1.y = r1.y * r1.y;
					r1.x = r1.x * r1.y;
					r0.y = r0.y * r1.x + 1.0;
					r0.y = r0.y * r0.z;
					r0.z = r1.w * r1.w;
					r0.z = max(r0.z, 0.002);
					r1.x = -r0.z + 1.0;
					r1.y = abs(r0.w) * r1.x + r0.z;
					r1.x = r2.w * r1.x + r0.z;
					r0.w = abs(r0.w) * r1.x;
					r0.w = r2.w * r1.y + r0.w;
					r0.w = r0.w + 1e-05;
					r0.w = 0.5 / r0.w;
					r0.z = r0.z * r0.z;
					r1.x = r3.x * r0.z + -r3.x;
					r1.x = r1.x * r3.x + 1.0;
					r0.z = r0.z * 0.31830987;
					r1.x = r1.x * r1.x + 1e-07;
					r0.z = r0.z / r1.x;
					r0.z = r0.z * r0.w;
					r0.z = r0.z * 3.1415927;
					r0.yz = r2.ww * r0.yz;
					r0.z = max(r0.z, 0);
					r0.w = dot(r4.xyz, r4.xyz);
					r0.w = asfloat((uint)((r0.w) != (0)) * 0xffffffffu);
					r0.w = asfloat(asuint(r0.w) & 0x3f800000u);
					r0.z = r0.w * r0.z;
					r1.xyz = r0.yyy * r2.xyz;
					r0.yzw = r2.xyz * r0.zzz;
					r0.x = -r0.x + 1.0;
					r1.w = r0.x * r0.x;
					r1.w = r1.w * r1.w;
					r0.x = r0.x * r1.w;
					r2.xyz = -r4.xyz + (float3)1.0;
					r2.xyz = r2.xyz * r0.xxx + r4.xyz;
					r0.xyz = r0.yzw * r2.xyz;
					o0.xyz = r5.xyz * r1.xyz + r0.xyz;
					o0.w = 1.0;
			}
			#elif defined(POINT_COOKIE) && defined(SHADOWS_CUBE) && defined(SHADOWS_SOFT)
			TextureCube _LightTexture0; SamplerState sampler_LightTexture0;
			TextureCube _ShadowMapTexture; SamplerComparisonState sampler_ShadowMapTexture;
			void frag(v2f i, out float4 o0 : SV_Target0)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					float4 v2 = 0;
					float4 v3 = 0;
					float4 v4 = 0;
					float4 v5 = 0;
					float4 v6 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xy = i.TEXCOORD0;
					v2.xyz = i.TEXCOORD1;
					v3.xyz = i.TEXCOORD2;
					v4.xyzw = i.COLOR0;
					v5.xyz = i.TEXCOORD3;
					v6.xyzw = i.TEXCOORD4;
					o0 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0, r7 = 0, r8 = 0;
					r0.xyz = -v3.xyz + _WorldSpaceLightPos0.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r1.xyz = r0.www * r0.xyz;
					r2.xyz = -v3.xyz + _WorldSpaceCameraPos.xyz;
					r1.w = dot(r2.xyz, r2.xyz);
					r1.w = rsqrt(r1.w);
					r3.xyz = r1.www * r2.xyz;
					r4.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
					r4.xyz = r4.xyz * _Color.xyz;
					r5.xyz = r4.xyz * v4.xyz;
					r6.xyz = v3.yyy * transpose(unity_WorldToLight)[1].xyz;
					r6.xyz = transpose(unity_WorldToLight)[0].xyz * v3.xxx + r6.xyz;
					r6.xyz = transpose(unity_WorldToLight)[2].xyz * v3.zzz + r6.xyz;
					r6.xyz = r6.xyz + transpose(unity_WorldToLight)[3].xyz;
					r7.x = transpose(unity_MatrixV)[0].z;
					r7.y = transpose(unity_MatrixV)[1].z;
					r7.z = transpose(unity_MatrixV)[2].z;
					r1.w = dot(r2.xyz, r7.xyz);
					r2.xyz = v3.xyz + -unity_ShadowFadeCenterAndType.xyz;
					r2.x = dot(r2.xyz, r2.xyz);
					r2.x = sqrt(r2.x);
					r2.x = -r1.w + r2.x;
					r1.w = unity_ShadowFadeCenterAndType.w * r2.x + r1.w;
					r1.w = saturate(r1.w * _LightShadowData.z + _LightShadowData.w);
					r2.x = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r2.x) != 0u)
					{
						r2.x = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r2.yzw = v3.yyy * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r2.yzw = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v3.xxx + r2.yzw;
						r2.yzw = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v3.zzz + r2.yzw;
						r2.yzw = r2.yzw + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r2.xyz = (asuint(r2.xxx) != 0u) ? r2.yzw : v3.xyz;
						r2.xyz = r2.xyz + -unity_ProbeVolumeMin.xyz;
						r2.yzw = r2.xyz * unity_ProbeVolumeSizeInv.xyz;
						r2.y = r2.y * 0.25 + 0.75;
						r3.w = unity_ProbeVolumeParams.z * 0.5 + 0.75;
						r2.x = max(r2.y, r3.w);
						r2.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.xzw).xyzw;
					}
					else
					{
						r2.xyzw = (float4)1.0;
					}
					r2.x = saturate(dot(r2.xyzw, unity_OcclusionMaskSelector.xyzw));
					r2.y = asfloat((uint)((r1.w) < (0.99)) * 0xffffffffu);
					if (asuint(r2.y) != 0u)
					{
						r2.yzw = v3.xyz + -_LightPositionRange.xyz;
						r3.w = max(abs(r2.z), abs(r2.y));
						r3.w = max(abs(r2.w), r3.w);
						r3.w = r3.w + -_LightProjectionParams.z;
						r3.w = max(r3.w, 1e-05);
						r3.w = r3.w * _LightProjectionParams.w;
						r3.w = _LightProjectionParams.y / r3.w;
						r3.w = r3.w + -_LightProjectionParams.x;
						r3.w = -r3.w + 1.0;
						r7.xyz = r2.yzw + (float3)0.0078125;
						r7.x = _ShadowMapTexture.SampleCmpLevelZero(sampler_ShadowMapTexture, r7.xyz, r3.w);
						r8.xyz = r2.yzw + float3(-0.0078125, -0.0078125, 0.0078125);
						r7.y = _ShadowMapTexture.SampleCmpLevelZero(sampler_ShadowMapTexture, r8.xyz, r3.w);
						r8.xyz = r2.yzw + float3(-0.0078125, 0.0078125, -0.0078125);
						r7.z = _ShadowMapTexture.SampleCmpLevelZero(sampler_ShadowMapTexture, r8.xyz, r3.w);
						r2.yzw = r2.yzw + float3(0.0078125, -0.0078125, -0.0078125);
						r7.w = _ShadowMapTexture.SampleCmpLevelZero(sampler_ShadowMapTexture, r2.yzw, r3.w);
						r2.y = dot(r7.xyzw, (float4)0.25);
						r2.z = -_LightShadowData.x + 1.0;
						r2.y = r2.y * r2.z + _LightShadowData.x;
					}
					else
					{
						r2.y = 1.0;
					}
					r2.x = -r2.y + r2.x;
					r1.w = r1.w * r2.x + r2.y;
					r2.x = dot(r6.xyz, r6.xyz);
					r2.xyzw = _LightTextureB0.Sample(sampler_LightTextureB0, r2.xx).xyzw;
					r6.xyzw = _LightTexture0.Sample(sampler_LightTexture0, r6.xyz).xyzw;
					r2.x = r2.x * r6.w;
					r1.w = r1.w * r2.x;
					r2.xyz = r1.www * _LightColor0.xyz;
					r1.w = dot(v2.xyz, v2.xyz);
					r1.w = rsqrt(r1.w);
					r6.xyz = r1.www * v2.xyz;
					r4.xyz = r4.xyz * v4.xyz + (float3)-0.04;
					r4.xyz = _Metallic.xxx * r4.xyz + (float3)0.04;
					r1.w = -_Metallic.x * 0.96 + 0.96;
					r5.xyz = r1.www * r5.xyz;
					r1.w = -_Glossiness.x + 1.0;
					r0.xyz = r0.xyz * r0.www + r3.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = max(r0.w, 0.001);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					r0.w = dot(r6.xyz, r3.xyz);
					r2.w = saturate(dot(r6.xyz, r1.xyz));
					r3.x = saturate(dot(r6.xyz, r0.xyz));
					r0.x = saturate(dot(r1.xyz, r0.xyz));
					r0.y = r0.x * r0.x;
					r0.y = dot(r0.yy, r1.ww);
					r0.y = r0.y + -0.5;
					r0.z = -r2.w + 1.0;
					r1.x = r0.z * r0.z;
					r1.x = r1.x * r1.x;
					r0.z = r0.z * r1.x;
					r0.z = r0.y * r0.z + 1.0;
					r1.x = -abs(r0.w) + 1.0;
					r1.y = r1.x * r1.x;
					r1.y = r1.y * r1.y;
					r1.x = r1.x * r1.y;
					r0.y = r0.y * r1.x + 1.0;
					r0.y = r0.y * r0.z;
					r0.z = r1.w * r1.w;
					r0.z = max(r0.z, 0.002);
					r1.x = -r0.z + 1.0;
					r1.y = abs(r0.w) * r1.x + r0.z;
					r1.x = r2.w * r1.x + r0.z;
					r0.w = abs(r0.w) * r1.x;
					r0.w = r2.w * r1.y + r0.w;
					r0.w = r0.w + 1e-05;
					r0.w = 0.5 / r0.w;
					r0.z = r0.z * r0.z;
					r1.x = r3.x * r0.z + -r3.x;
					r1.x = r1.x * r3.x + 1.0;
					r0.z = r0.z * 0.31830987;
					r1.x = r1.x * r1.x + 1e-07;
					r0.z = r0.z / r1.x;
					r0.z = r0.z * r0.w;
					r0.z = r0.z * 3.1415927;
					r0.yz = r2.ww * r0.yz;
					r0.z = max(r0.z, 0);
					r0.w = dot(r4.xyz, r4.xyz);
					r0.w = asfloat((uint)((r0.w) != (0)) * 0xffffffffu);
					r0.w = asfloat(asuint(r0.w) & 0x3f800000u);
					r0.z = r0.w * r0.z;
					r1.xyz = r0.yyy * r2.xyz;
					r0.yzw = r2.xyz * r0.zzz;
					r0.x = -r0.x + 1.0;
					r1.w = r0.x * r0.x;
					r1.w = r1.w * r1.w;
					r0.x = r0.x * r1.w;
					r2.xyz = -r4.xyz + (float3)1.0;
					r2.xyz = r2.xyz * r0.xxx + r4.xyz;
					r0.xyz = r0.yzw * r2.xyz;
					o0.xyz = r5.xyz * r1.xyz + r0.xyz;
					o0.w = 1.0;
			}
			#elif defined(SHADOWS_DEPTH) && defined(SHADOWS_SOFT) && defined(SPOT)
			Texture2D _LightTexture0; SamplerState sampler_LightTexture0;
			Texture2D _ShadowMapTexture; SamplerComparisonState sampler_ShadowMapTexture;
			void frag(v2f i, out float4 o0 : SV_Target0)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					float4 v2 = 0;
					float4 v3 = 0;
					float4 v4 = 0;
					float4 v5 = 0;
					float4 v6 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xy = i.TEXCOORD0;
					v2.xyz = i.TEXCOORD1;
					v3.xyz = i.TEXCOORD2;
					v4.xyzw = i.COLOR0;
					v5.xyzw = i.TEXCOORD3;
					v6.xyzw = i.TEXCOORD4;
					o0 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0, r7 = 0, r8 = 0, r9 = 0, r10 = 0, r11 = 0;
					r0.xyz = -v3.xyz + _WorldSpaceLightPos0.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r1.xyz = r0.www * r0.xyz;
					r2.xyz = -v3.xyz + _WorldSpaceCameraPos.xyz;
					r1.w = dot(r2.xyz, r2.xyz);
					r1.w = rsqrt(r1.w);
					r3.xyz = r1.www * r2.xyz;
					r4.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
					r4.xyz = r4.xyz * _Color.xyz;
					r5.xyz = r4.xyz * v4.xyz;
					r6.xyzw = v3.yyyy * transpose(unity_WorldToLight)[1].xyzw;
					r6.xyzw = transpose(unity_WorldToLight)[0].xyzw * v3.xxxx + r6.xyzw;
					r6.xyzw = transpose(unity_WorldToLight)[2].xyzw * v3.zzzz + r6.xyzw;
					r6.xyzw = r6.xyzw + transpose(unity_WorldToLight)[3].xyzw;
					r7.x = transpose(unity_MatrixV)[0].z;
					r7.y = transpose(unity_MatrixV)[1].z;
					r7.z = transpose(unity_MatrixV)[2].z;
					r1.w = dot(r2.xyz, r7.xyz);
					r2.xyz = v3.xyz + -unity_ShadowFadeCenterAndType.xyz;
					r2.x = dot(r2.xyz, r2.xyz);
					r2.x = sqrt(r2.x);
					r2.x = -r1.w + r2.x;
					r1.w = unity_ShadowFadeCenterAndType.w * r2.x + r1.w;
					r1.w = saturate(r1.w * _LightShadowData.z + _LightShadowData.w);
					r2.x = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r2.x) != 0u)
					{
						r2.x = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r2.yzw = v3.yyy * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r2.yzw = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v3.xxx + r2.yzw;
						r2.yzw = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v3.zzz + r2.yzw;
						r2.yzw = r2.yzw + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r2.xyz = (asuint(r2.xxx) != 0u) ? r2.yzw : v3.xyz;
						r2.xyz = r2.xyz + -unity_ProbeVolumeMin.xyz;
						r2.yzw = r2.xyz * unity_ProbeVolumeSizeInv.xyz;
						r2.y = r2.y * 0.25 + 0.75;
						r3.w = unity_ProbeVolumeParams.z * 0.5 + 0.75;
						r2.x = max(r2.y, r3.w);
						r2.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.xzw).xyzw;
					}
					else
					{
						r2.xyzw = (float4)1.0;
					}
					r2.x = saturate(dot(r2.xyzw, unity_OcclusionMaskSelector.xyzw));
					r2.y = asfloat((uint)((r1.w) < (0.99)) * 0xffffffffu);
					if (asuint(r2.y) != 0u)
					{
						r7.xyzw = v3.yyyy * transpose(unity_WorldToShadow[0])[1].xyzw;
						r7.xyzw = transpose(unity_WorldToShadow[0])[0].xyzw * v3.xxxx + r7.xyzw;
						r7.xyzw = transpose(unity_WorldToShadow[0])[2].xyzw * v3.zzzz + r7.xyzw;
						r7.xyzw = r7.xyzw + transpose(unity_WorldToShadow[0])[3].xyzw;
						r2.yzw = r7.xyz / r7.www;
						r7.xy = r2.yz * _ShadowMapTexture_TexelSize.zw + (float2)0.5;
						r7.xy = floor(r7.xy);
						r2.yz = r2.yz * _ShadowMapTexture_TexelSize.zw + -r7.xy;
						r8.xyzw = r2.yyzz + float4(0.5, 1.0, 0.5, 1.0);
						r9.xw = r8.xz * r8.xz;
						r7.zw = r9.xw * (float2)0.5 + -r2.yz;
						r8.xz = -r2.yz + (float2)1.0;
						r10.xy = min(r2.yz, (float2)0);
						r8.xz = -r10.xy * r10.xy + r8.xz;
						r2.yz = max(r2.yz, (float2)0);
						r2.yz = -r2.yz * r2.yz + r8.yw;
						r10.x = r7.z;
						r10.y = r8.x;
						r10.z = r2.y;
						r10.w = r9.x;
						r10.xyzw = r10.xyzw * float4(0.44444, 0.44444, 0.44444, 0.22222);
						r9.x = r7.w;
						r9.y = r8.z;
						r9.z = r2.z;
						r8.xyzw = r9.xyzw * float4(0.44444, 0.44444, 0.44444, 0.22222);
						r9.xyzw = r10.ywyw + r10.xzxz;
						r11.xyzw = r8.yyww + r8.xxzz;
						r2.yz = r10.yw / r9.zw;
						r2.yz = r2.yz + float2(-1.5, 0.5);
						r7.zw = r8.yw / r11.yw;
						r7.zw = r7.zw + float2(-1.5, 0.5);
						r8.xy = r2.yz * _ShadowMapTexture_TexelSize.xx;
						r8.zw = r7.zw * _ShadowMapTexture_TexelSize.yy;
						r9.xyzw = r9.xyzw * r11.xyzw;
						r10.xyzw = r7.xyxy * _ShadowMapTexture_TexelSize.xyxy + r8.xzyz;
						r2.y = _ShadowMapTexture.SampleCmpLevelZero(sampler_ShadowMapTexture, r10.xy, r2.w);
						r2.z = _ShadowMapTexture.SampleCmpLevelZero(sampler_ShadowMapTexture, r10.zw, r2.w);
						r2.z = r2.z * r9.y;
						r2.y = r9.x * r2.y + r2.z;
						r7.xyzw = r7.xyxy * _ShadowMapTexture_TexelSize.xyxy + r8.xwyw;
						r2.z = _ShadowMapTexture.SampleCmpLevelZero(sampler_ShadowMapTexture, r7.xy, r2.w);
						r2.y = r9.z * r2.z + r2.y;
						r2.z = _ShadowMapTexture.SampleCmpLevelZero(sampler_ShadowMapTexture, r7.zw, r2.w);
						r2.y = r9.w * r2.z + r2.y;
						r2.z = -_LightShadowData.x + 1.0;
						r2.y = r2.y * r2.z + _LightShadowData.x;
					}
					else
					{
						r2.y = 1.0;
					}
					r2.x = -r2.y + r2.x;
					r1.w = r1.w * r2.x + r2.y;
					r2.x = asfloat((uint)((0) < (r6.z)) * 0xffffffffu);
					r2.x = asfloat(asuint(r2.x) & 0x3f800000u);
					r2.yz = r6.xy / r6.ww;
					r2.yz = r2.yz + (float2)0.5;
					r7.xyzw = _LightTexture0.Sample(sampler_LightTexture0, r2.yz).xyzw;
					r2.x = r2.x * r7.w;
					r2.y = dot(r6.xyz, r6.xyz);
					r6.xyzw = _LightTextureB0.Sample(sampler_LightTextureB0, r2.yy).xyzw;
					r2.x = r2.x * r6.x;
					r1.w = r1.w * r2.x;
					r2.xyz = r1.www * _LightColor0.xyz;
					r1.w = dot(v2.xyz, v2.xyz);
					r1.w = rsqrt(r1.w);
					r6.xyz = r1.www * v2.xyz;
					r4.xyz = r4.xyz * v4.xyz + (float3)-0.04;
					r4.xyz = _Metallic.xxx * r4.xyz + (float3)0.04;
					r1.w = -_Metallic.x * 0.96 + 0.96;
					r5.xyz = r1.www * r5.xyz;
					r1.w = -_Glossiness.x + 1.0;
					r0.xyz = r0.xyz * r0.www + r3.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = max(r0.w, 0.001);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					r0.w = dot(r6.xyz, r3.xyz);
					r2.w = saturate(dot(r6.xyz, r1.xyz));
					r3.x = saturate(dot(r6.xyz, r0.xyz));
					r0.x = saturate(dot(r1.xyz, r0.xyz));
					r0.y = r0.x * r0.x;
					r0.y = dot(r0.yy, r1.ww);
					r0.y = r0.y + -0.5;
					r0.z = -r2.w + 1.0;
					r1.x = r0.z * r0.z;
					r1.x = r1.x * r1.x;
					r0.z = r0.z * r1.x;
					r0.z = r0.y * r0.z + 1.0;
					r1.x = -abs(r0.w) + 1.0;
					r1.y = r1.x * r1.x;
					r1.y = r1.y * r1.y;
					r1.x = r1.x * r1.y;
					r0.y = r0.y * r1.x + 1.0;
					r0.y = r0.y * r0.z;
					r0.z = r1.w * r1.w;
					r0.z = max(r0.z, 0.002);
					r1.x = -r0.z + 1.0;
					r1.y = abs(r0.w) * r1.x + r0.z;
					r1.x = r2.w * r1.x + r0.z;
					r0.w = abs(r0.w) * r1.x;
					r0.w = r2.w * r1.y + r0.w;
					r0.w = r0.w + 1e-05;
					r0.w = 0.5 / r0.w;
					r0.z = r0.z * r0.z;
					r1.x = r3.x * r0.z + -r3.x;
					r1.x = r1.x * r3.x + 1.0;
					r0.z = r0.z * 0.31830987;
					r1.x = r1.x * r1.x + 1e-07;
					r0.z = r0.z / r1.x;
					r0.z = r0.z * r0.w;
					r0.z = r0.z * 3.1415927;
					r0.yz = r2.ww * r0.yz;
					r0.z = max(r0.z, 0);
					r0.w = dot(r4.xyz, r4.xyz);
					r0.w = asfloat((uint)((r0.w) != (0)) * 0xffffffffu);
					r0.w = asfloat(asuint(r0.w) & 0x3f800000u);
					r0.z = r0.w * r0.z;
					r1.xyz = r0.yyy * r2.xyz;
					r0.yzw = r2.xyz * r0.zzz;
					r0.x = -r0.x + 1.0;
					r1.w = r0.x * r0.x;
					r1.w = r1.w * r1.w;
					r0.x = r0.x * r1.w;
					r2.xyz = -r4.xyz + (float3)1.0;
					r2.xyz = r2.xyz * r0.xxx + r4.xyz;
					r0.xyz = r0.yzw * r2.xyz;
					o0.xyz = r5.xyz * r1.xyz + r0.xyz;
					o0.w = 1.0;
			}
			#elif defined(DIRECTIONAL) && defined(FOG_EXP2)
			void frag(v2f i, out float4 o0 : SV_Target0)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					float4 v2 = 0;
					float4 v3 = 0;
					float4 v4 = 0;
					float4 v5 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xy = i.TEXCOORD0;
					v1.z = i.TEXCOORD5;
					v2.xyz = i.TEXCOORD1;
					v3.xyz = i.TEXCOORD2;
					v4.xyzw = i.COLOR0;
					v5.xyzw = i.TEXCOORD4;
					o0 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0;
					r0.xyz = -v3.xyz + _WorldSpaceCameraPos.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r1.xyz = r0.www * r0.xyz;
					r2.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
					r2.xyz = r2.xyz * _Color.xyz;
					r3.xyz = r2.xyz * v4.xyz;
					r1.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r1.w) != 0u)
					{
						r1.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r4.xyz = v3.yyy * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r4.xyz = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v3.xxx + r4.xyz;
						r4.xyz = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v3.zzz + r4.xyz;
						r4.xyz = r4.xyz + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r4.xyz = (asuint(r1.www) != 0u) ? r4.xyz : v3.xyz;
						r4.xyz = r4.xyz + -unity_ProbeVolumeMin.xyz;
						r4.yzw = r4.xyz * unity_ProbeVolumeSizeInv.xyz;
						r1.w = r4.y * 0.25 + 0.75;
						r2.w = unity_ProbeVolumeParams.z * 0.5 + 0.75;
						r4.x = max(r1.w, r2.w);
						r4.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r4.xzw).xyzw;
					}
					else
					{
						r4.xyzw = (float4)1.0;
					}
					r1.w = saturate(dot(r4.xyzw, unity_OcclusionMaskSelector.xyzw));
					r4.xyz = r1.www * _LightColor0.xyz;
					r1.w = dot(v2.xyz, v2.xyz);
					r1.w = rsqrt(r1.w);
					r5.xyz = r1.www * v2.xyz;
					r2.xyz = r2.xyz * v4.xyz + (float3)-0.04;
					r2.xyz = _Metallic.xxx * r2.xyz + (float3)0.04;
					r1.w = -_Metallic.x * 0.96 + 0.96;
					r3.xyz = r1.www * r3.xyz;
					r1.w = -_Glossiness.x + 1.0;
					r0.xyz = r0.xyz * r0.www + _WorldSpaceLightPos0.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = max(r0.w, 0.001);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					r0.w = dot(r5.xyz, r1.xyz);
					r1.x = saturate(dot(r5.xyz, _WorldSpaceLightPos0.xyz));
					r1.y = saturate(dot(r5.xyz, r0.xyz));
					r0.x = saturate(dot(_WorldSpaceLightPos0.xyz, r0.xyz));
					r0.y = r0.x * r0.x;
					r0.y = dot(r0.yy, r1.ww);
					r0.y = r0.y + -0.5;
					r0.z = -r1.x + 1.0;
					r1.z = r0.z * r0.z;
					r1.z = r1.z * r1.z;
					r0.z = r0.z * r1.z;
					r0.z = r0.y * r0.z + 1.0;
					r1.z = -abs(r0.w) + 1.0;
					r2.w = r1.z * r1.z;
					r2.w = r2.w * r2.w;
					r1.z = r1.z * r2.w;
					r0.y = r0.y * r1.z + 1.0;
					r0.y = r0.y * r0.z;
					r0.z = r1.w * r1.w;
					r0.z = max(r0.z, 0.002);
					r1.z = -r0.z + 1.0;
					r1.w = abs(r0.w) * r1.z + r0.z;
					r1.z = r1.x * r1.z + r0.z;
					r0.w = abs(r0.w) * r1.z;
					r0.w = r1.x * r1.w + r0.w;
					r0.w = r0.w + 1e-05;
					r0.w = 0.5 / r0.w;
					r0.z = r0.z * r0.z;
					r1.z = r1.y * r0.z + -r1.y;
					r1.y = r1.z * r1.y + 1.0;
					r0.z = r0.z * 0.31830987;
					r1.y = r1.y * r1.y + 1e-07;
					r0.z = r0.z / r1.y;
					r0.z = r0.z * r0.w;
					r0.z = r0.z * 3.1415927;
					r0.yz = r1.xx * r0.yz;
					r0.z = max(r0.z, 0);
					r0.w = dot(r2.xyz, r2.xyz);
					r0.w = asfloat((uint)((r0.w) != (0)) * 0xffffffffu);
					r0.w = asfloat(asuint(r0.w) & 0x3f800000u);
					r0.z = r0.w * r0.z;
					r1.xyz = r0.yyy * r4.xyz;
					r0.yzw = r4.xyz * r0.zzz;
					r0.x = -r0.x + 1.0;
					r1.w = r0.x * r0.x;
					r1.w = r1.w * r1.w;
					r0.x = r0.x * r1.w;
					r4.xyz = -r2.xyz + (float3)1.0;
					r2.xyz = r4.xyz * r0.xxx + r2.xyz;
					r0.xyz = r0.yzw * r2.xyz;
					r0.xyz = r3.xyz * r1.xyz + r0.xyz;
					r0.w = v1.z / _ProjectionParams.y;
					r0.w = -r0.w + 1.0;
					r0.w = r0.w * _ProjectionParams.z;
					r0.w = max(r0.w, 0);
					r0.w = r0.w * unity_FogParams.x;
					r0.w = r0.w * -r0.w;
					r0.w = exp2(r0.w);
					o0.xyz = r0.xyz * r0.www;
					o0.w = 1.0;
			}
			#elif defined(DIRECTIONAL) && defined(SHADOWS_SCREEN)
			Texture2D _ShadowMapTexture; SamplerState sampler_ShadowMapTexture;
			void frag(v2f i, out float4 o0 : SV_Target0)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					float4 v2 = 0;
					float4 v3 = 0;
					float4 v4 = 0;
					float4 v5 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xy = i.TEXCOORD0;
					v2.xyz = i.TEXCOORD1;
					v3.xyz = i.TEXCOORD2;
					v4.xyzw = i.COLOR0;
					v5.xyzw = i.TEXCOORD4;
					o0 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0;
					r0.xyz = -v3.xyz + _WorldSpaceCameraPos.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r1.xyz = r0.www * r0.xyz;
					r2.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
					r2.xyz = r2.xyz * _Color.xyz;
					r3.xyz = r2.xyz * v4.xyz;
					r4.x = transpose(unity_MatrixV)[0].z;
					r4.y = transpose(unity_MatrixV)[1].z;
					r4.z = transpose(unity_MatrixV)[2].z;
					r1.w = dot(r0.xyz, r4.xyz);
					r4.xyz = v3.xyz + -unity_ShadowFadeCenterAndType.xyz;
					r2.w = dot(r4.xyz, r4.xyz);
					r2.w = sqrt(r2.w);
					r2.w = -r1.w + r2.w;
					r1.w = unity_ShadowFadeCenterAndType.w * r2.w + r1.w;
					r1.w = saturate(r1.w * _LightShadowData.z + _LightShadowData.w);
					r2.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r2.w) != 0u)
					{
						r2.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r4.xyz = v3.yyy * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r4.xyz = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v3.xxx + r4.xyz;
						r4.xyz = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v3.zzz + r4.xyz;
						r4.xyz = r4.xyz + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r4.xyz = (asuint(r2.www) != 0u) ? r4.xyz : v3.xyz;
						r4.xyz = r4.xyz + -unity_ProbeVolumeMin.xyz;
						r4.yzw = r4.xyz * unity_ProbeVolumeSizeInv.xyz;
						r2.w = r4.y * 0.25 + 0.75;
						r3.w = unity_ProbeVolumeParams.z * 0.5 + 0.75;
						r4.x = max(r2.w, r3.w);
						r4.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r4.xzw).xyzw;
					}
					else
					{
						r4.xyzw = (float4)1.0;
					}
					r2.w = saturate(dot(r4.xyzw, unity_OcclusionMaskSelector.xyzw));
					r4.xy = v5.xy / v5.ww;
					r4.xyzw = _ShadowMapTexture.Sample(sampler_ShadowMapTexture, r4.xy).xyzw;
					r2.w = r2.w + -r4.x;
					r1.w = r1.w * r2.w + r4.x;
					r4.xyz = r1.www * _LightColor0.xyz;
					r1.w = dot(v2.xyz, v2.xyz);
					r1.w = rsqrt(r1.w);
					r5.xyz = r1.www * v2.xyz;
					r2.xyz = r2.xyz * v4.xyz + (float3)-0.04;
					r2.xyz = _Metallic.xxx * r2.xyz + (float3)0.04;
					r1.w = -_Metallic.x * 0.96 + 0.96;
					r3.xyz = r1.www * r3.xyz;
					r1.w = -_Glossiness.x + 1.0;
					r0.xyz = r0.xyz * r0.www + _WorldSpaceLightPos0.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = max(r0.w, 0.001);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					r0.w = dot(r5.xyz, r1.xyz);
					r1.x = saturate(dot(r5.xyz, _WorldSpaceLightPos0.xyz));
					r1.y = saturate(dot(r5.xyz, r0.xyz));
					r0.x = saturate(dot(_WorldSpaceLightPos0.xyz, r0.xyz));
					r0.y = r0.x * r0.x;
					r0.y = dot(r0.yy, r1.ww);
					r0.y = r0.y + -0.5;
					r0.z = -r1.x + 1.0;
					r1.z = r0.z * r0.z;
					r1.z = r1.z * r1.z;
					r0.z = r0.z * r1.z;
					r0.z = r0.y * r0.z + 1.0;
					r1.z = -abs(r0.w) + 1.0;
					r2.w = r1.z * r1.z;
					r2.w = r2.w * r2.w;
					r1.z = r1.z * r2.w;
					r0.y = r0.y * r1.z + 1.0;
					r0.y = r0.y * r0.z;
					r0.z = r1.w * r1.w;
					r0.z = max(r0.z, 0.002);
					r1.z = -r0.z + 1.0;
					r1.w = abs(r0.w) * r1.z + r0.z;
					r1.z = r1.x * r1.z + r0.z;
					r0.w = abs(r0.w) * r1.z;
					r0.w = r1.x * r1.w + r0.w;
					r0.w = r0.w + 1e-05;
					r0.w = 0.5 / r0.w;
					r0.z = r0.z * r0.z;
					r1.z = r1.y * r0.z + -r1.y;
					r1.y = r1.z * r1.y + 1.0;
					r0.z = r0.z * 0.31830987;
					r1.y = r1.y * r1.y + 1e-07;
					r0.z = r0.z / r1.y;
					r0.z = r0.z * r0.w;
					r0.z = r0.z * 3.1415927;
					r0.yz = r1.xx * r0.yz;
					r0.z = max(r0.z, 0);
					r0.w = dot(r2.xyz, r2.xyz);
					r0.w = asfloat((uint)((r0.w) != (0)) * 0xffffffffu);
					r0.w = asfloat(asuint(r0.w) & 0x3f800000u);
					r0.z = r0.w * r0.z;
					r1.xyz = r0.yyy * r4.xyz;
					r0.yzw = r4.xyz * r0.zzz;
					r0.x = -r0.x + 1.0;
					r1.w = r0.x * r0.x;
					r1.w = r1.w * r1.w;
					r0.x = r0.x * r1.w;
					r4.xyz = -r2.xyz + (float3)1.0;
					r2.xyz = r4.xyz * r0.xxx + r2.xyz;
					r0.xyz = r0.yzw * r2.xyz;
					o0.xyz = r3.xyz * r1.xyz + r0.xyz;
					o0.w = 1.0;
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
					float4 v5 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xy = i.TEXCOORD0;
					v1.zw = i.TEXCOORD3;
					v2.xyz = i.TEXCOORD1;
					v2.w = i.TEXCOORD5;
					v3.xyz = i.TEXCOORD2;
					v4.xyzw = i.COLOR0;
					v5.xyzw = i.TEXCOORD4;
					o0 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0;
					r0.xyz = -v3.xyz + _WorldSpaceCameraPos.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r1.xyz = r0.www * r0.xyz;
					r2.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
					r2.xyz = r2.xyz * _Color.xyz;
					r3.xyz = r2.xyz * v4.xyz;
					r4.xy = v3.yy * transpose(unity_WorldToLight)[1].xy;
					r4.xy = transpose(unity_WorldToLight)[0].xy * v3.xx + r4.xy;
					r4.xy = transpose(unity_WorldToLight)[2].xy * v3.zz + r4.xy;
					r4.xy = r4.xy + transpose(unity_WorldToLight)[3].xy;
					r1.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r1.w) != 0u)
					{
						r1.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r5.xyz = v3.yyy * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r5.xyz = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v3.xxx + r5.xyz;
						r5.xyz = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v3.zzz + r5.xyz;
						r5.xyz = r5.xyz + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r5.xyz = (asuint(r1.www) != 0u) ? r5.xyz : v3.xyz;
						r5.xyz = r5.xyz + -unity_ProbeVolumeMin.xyz;
						r5.yzw = r5.xyz * unity_ProbeVolumeSizeInv.xyz;
						r1.w = r5.y * 0.25 + 0.75;
						r2.w = unity_ProbeVolumeParams.z * 0.5 + 0.75;
						r5.x = max(r1.w, r2.w);
						r5.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r5.xzw).xyzw;
					}
					else
					{
						r5.xyzw = (float4)1.0;
					}
					r1.w = saturate(dot(r5.xyzw, unity_OcclusionMaskSelector.xyzw));
					r4.xyzw = _LightTexture0.Sample(sampler_LightTexture0, r4.xy).xyzw;
					r1.w = r1.w * r4.w;
					r4.xyz = r1.www * _LightColor0.xyz;
					r1.w = dot(v2.xyz, v2.xyz);
					r1.w = rsqrt(r1.w);
					r5.xyz = r1.www * v2.xyz;
					r2.xyz = r2.xyz * v4.xyz + (float3)-0.04;
					r2.xyz = _Metallic.xxx * r2.xyz + (float3)0.04;
					r1.w = -_Metallic.x * 0.96 + 0.96;
					r3.xyz = r1.www * r3.xyz;
					r1.w = -_Glossiness.x + 1.0;
					r0.xyz = r0.xyz * r0.www + _WorldSpaceLightPos0.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = max(r0.w, 0.001);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					r0.w = dot(r5.xyz, r1.xyz);
					r1.x = saturate(dot(r5.xyz, _WorldSpaceLightPos0.xyz));
					r1.y = saturate(dot(r5.xyz, r0.xyz));
					r0.x = saturate(dot(_WorldSpaceLightPos0.xyz, r0.xyz));
					r0.y = r0.x * r0.x;
					r0.y = dot(r0.yy, r1.ww);
					r0.y = r0.y + -0.5;
					r0.z = -r1.x + 1.0;
					r1.z = r0.z * r0.z;
					r1.z = r1.z * r1.z;
					r0.z = r0.z * r1.z;
					r0.z = r0.y * r0.z + 1.0;
					r1.z = -abs(r0.w) + 1.0;
					r2.w = r1.z * r1.z;
					r2.w = r2.w * r2.w;
					r1.z = r1.z * r2.w;
					r0.y = r0.y * r1.z + 1.0;
					r0.y = r0.y * r0.z;
					r0.z = r1.w * r1.w;
					r0.z = max(r0.z, 0.002);
					r1.z = -r0.z + 1.0;
					r1.w = abs(r0.w) * r1.z + r0.z;
					r1.z = r1.x * r1.z + r0.z;
					r0.w = abs(r0.w) * r1.z;
					r0.w = r1.x * r1.w + r0.w;
					r0.w = r0.w + 1e-05;
					r0.w = 0.5 / r0.w;
					r0.z = r0.z * r0.z;
					r1.z = r1.y * r0.z + -r1.y;
					r1.y = r1.z * r1.y + 1.0;
					r0.z = r0.z * 0.31830987;
					r1.y = r1.y * r1.y + 1e-07;
					r0.z = r0.z / r1.y;
					r0.z = r0.z * r0.w;
					r0.z = r0.z * 3.1415927;
					r0.yz = r1.xx * r0.yz;
					r0.z = max(r0.z, 0);
					r0.w = dot(r2.xyz, r2.xyz);
					r0.w = asfloat((uint)((r0.w) != (0)) * 0xffffffffu);
					r0.w = asfloat(asuint(r0.w) & 0x3f800000u);
					r0.z = r0.w * r0.z;
					r1.xyz = r0.yyy * r4.xyz;
					r0.yzw = r4.xyz * r0.zzz;
					r0.x = -r0.x + 1.0;
					r1.w = r0.x * r0.x;
					r1.w = r1.w * r1.w;
					r0.x = r0.x * r1.w;
					r4.xyz = -r2.xyz + (float3)1.0;
					r2.xyz = r4.xyz * r0.xxx + r2.xyz;
					r0.xyz = r0.yzw * r2.xyz;
					r0.xyz = r3.xyz * r1.xyz + r0.xyz;
					r0.w = v2.w / _ProjectionParams.y;
					r0.w = -r0.w + 1.0;
					r0.w = r0.w * _ProjectionParams.z;
					r0.w = max(r0.w, 0);
					r0.w = r0.w * unity_FogParams.x;
					r0.w = r0.w * -r0.w;
					r0.w = exp2(r0.w);
					o0.xyz = r0.xyz * r0.www;
					o0.w = 1.0;
			}
			#elif defined(DIRECTIONAL_COOKIE) && defined(SHADOWS_SCREEN)
			Texture2D _ShadowMapTexture; SamplerState sampler_ShadowMapTexture;
			Texture2D _LightTexture0; SamplerState sampler_LightTexture0;
			void frag(v2f i, out float4 o0 : SV_Target0)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					float4 v2 = 0;
					float4 v3 = 0;
					float4 v4 = 0;
					float4 v5 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xy = i.TEXCOORD0;
					v1.zw = i.TEXCOORD3;
					v2.xyz = i.TEXCOORD1;
					v3.xyz = i.TEXCOORD2;
					v4.xyzw = i.COLOR0;
					v5.xyzw = i.TEXCOORD4;
					o0 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0;
					r0.xyz = -v3.xyz + _WorldSpaceCameraPos.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r1.xyz = r0.www * r0.xyz;
					r2.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
					r2.xyz = r2.xyz * _Color.xyz;
					r3.xyz = r2.xyz * v4.xyz;
					r4.xy = v3.yy * transpose(unity_WorldToLight)[1].xy;
					r4.xy = transpose(unity_WorldToLight)[0].xy * v3.xx + r4.xy;
					r4.xy = transpose(unity_WorldToLight)[2].xy * v3.zz + r4.xy;
					r4.xy = r4.xy + transpose(unity_WorldToLight)[3].xy;
					r5.x = transpose(unity_MatrixV)[0].z;
					r5.y = transpose(unity_MatrixV)[1].z;
					r5.z = transpose(unity_MatrixV)[2].z;
					r1.w = dot(r0.xyz, r5.xyz);
					r5.xyz = v3.xyz + -unity_ShadowFadeCenterAndType.xyz;
					r2.w = dot(r5.xyz, r5.xyz);
					r2.w = sqrt(r2.w);
					r2.w = -r1.w + r2.w;
					r1.w = unity_ShadowFadeCenterAndType.w * r2.w + r1.w;
					r1.w = saturate(r1.w * _LightShadowData.z + _LightShadowData.w);
					r2.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r2.w) != 0u)
					{
						r2.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r5.xyz = v3.yyy * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r5.xyz = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v3.xxx + r5.xyz;
						r5.xyz = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v3.zzz + r5.xyz;
						r5.xyz = r5.xyz + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r5.xyz = (asuint(r2.www) != 0u) ? r5.xyz : v3.xyz;
						r5.xyz = r5.xyz + -unity_ProbeVolumeMin.xyz;
						r5.yzw = r5.xyz * unity_ProbeVolumeSizeInv.xyz;
						r2.w = r5.y * 0.25 + 0.75;
						r3.w = unity_ProbeVolumeParams.z * 0.5 + 0.75;
						r5.x = max(r2.w, r3.w);
						r5.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r5.xzw).xyzw;
					}
					else
					{
						r5.xyzw = (float4)1.0;
					}
					r2.w = saturate(dot(r5.xyzw, unity_OcclusionMaskSelector.xyzw));
					r4.zw = v5.xy / v5.ww;
					r5.xyzw = _ShadowMapTexture.Sample(sampler_ShadowMapTexture, r4.zw).xyzw;
					r2.w = r2.w + -r5.x;
					r1.w = r1.w * r2.w + r5.x;
					r4.xyzw = _LightTexture0.Sample(sampler_LightTexture0, r4.xy).xyzw;
					r1.w = r1.w * r4.w;
					r4.xyz = r1.www * _LightColor0.xyz;
					r1.w = dot(v2.xyz, v2.xyz);
					r1.w = rsqrt(r1.w);
					r5.xyz = r1.www * v2.xyz;
					r2.xyz = r2.xyz * v4.xyz + (float3)-0.04;
					r2.xyz = _Metallic.xxx * r2.xyz + (float3)0.04;
					r1.w = -_Metallic.x * 0.96 + 0.96;
					r3.xyz = r1.www * r3.xyz;
					r1.w = -_Glossiness.x + 1.0;
					r0.xyz = r0.xyz * r0.www + _WorldSpaceLightPos0.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = max(r0.w, 0.001);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					r0.w = dot(r5.xyz, r1.xyz);
					r1.x = saturate(dot(r5.xyz, _WorldSpaceLightPos0.xyz));
					r1.y = saturate(dot(r5.xyz, r0.xyz));
					r0.x = saturate(dot(_WorldSpaceLightPos0.xyz, r0.xyz));
					r0.y = r0.x * r0.x;
					r0.y = dot(r0.yy, r1.ww);
					r0.y = r0.y + -0.5;
					r0.z = -r1.x + 1.0;
					r1.z = r0.z * r0.z;
					r1.z = r1.z * r1.z;
					r0.z = r0.z * r1.z;
					r0.z = r0.y * r0.z + 1.0;
					r1.z = -abs(r0.w) + 1.0;
					r2.w = r1.z * r1.z;
					r2.w = r2.w * r2.w;
					r1.z = r1.z * r2.w;
					r0.y = r0.y * r1.z + 1.0;
					r0.y = r0.y * r0.z;
					r0.z = r1.w * r1.w;
					r0.z = max(r0.z, 0.002);
					r1.z = -r0.z + 1.0;
					r1.w = abs(r0.w) * r1.z + r0.z;
					r1.z = r1.x * r1.z + r0.z;
					r0.w = abs(r0.w) * r1.z;
					r0.w = r1.x * r1.w + r0.w;
					r0.w = r0.w + 1e-05;
					r0.w = 0.5 / r0.w;
					r0.z = r0.z * r0.z;
					r1.z = r1.y * r0.z + -r1.y;
					r1.y = r1.z * r1.y + 1.0;
					r0.z = r0.z * 0.31830987;
					r1.y = r1.y * r1.y + 1e-07;
					r0.z = r0.z / r1.y;
					r0.z = r0.z * r0.w;
					r0.z = r0.z * 3.1415927;
					r0.yz = r1.xx * r0.yz;
					r0.z = max(r0.z, 0);
					r0.w = dot(r2.xyz, r2.xyz);
					r0.w = asfloat((uint)((r0.w) != (0)) * 0xffffffffu);
					r0.w = asfloat(asuint(r0.w) & 0x3f800000u);
					r0.z = r0.w * r0.z;
					r1.xyz = r0.yyy * r4.xyz;
					r0.yzw = r4.xyz * r0.zzz;
					r0.x = -r0.x + 1.0;
					r1.w = r0.x * r0.x;
					r1.w = r1.w * r1.w;
					r0.x = r0.x * r1.w;
					r4.xyz = -r2.xyz + (float3)1.0;
					r2.xyz = r4.xyz * r0.xxx + r2.xyz;
					r0.xyz = r0.yzw * r2.xyz;
					o0.xyz = r3.xyz * r1.xyz + r0.xyz;
					o0.w = 1.0;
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
					float4 v5 = 0;
					float4 v6 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xy = i.TEXCOORD0;
					v1.z = i.TEXCOORD5;
					v2.xyz = i.TEXCOORD1;
					v3.xyz = i.TEXCOORD2;
					v4.xyzw = i.COLOR0;
					v5.xyz = i.TEXCOORD3;
					v6.xyzw = i.TEXCOORD4;
					o0 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0;
					r0.xyz = -v3.xyz + _WorldSpaceLightPos0.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r1.xyz = r0.www * r0.xyz;
					r2.xyz = -v3.xyz + _WorldSpaceCameraPos.xyz;
					r1.w = dot(r2.xyz, r2.xyz);
					r1.w = rsqrt(r1.w);
					r2.xyz = r1.www * r2.xyz;
					r3.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
					r3.xyz = r3.xyz * _Color.xyz;
					r4.xyz = r3.xyz * v4.xyz;
					r5.xyz = v3.yyy * transpose(unity_WorldToLight)[1].xyz;
					r5.xyz = transpose(unity_WorldToLight)[0].xyz * v3.xxx + r5.xyz;
					r5.xyz = transpose(unity_WorldToLight)[2].xyz * v3.zzz + r5.xyz;
					r5.xyz = r5.xyz + transpose(unity_WorldToLight)[3].xyz;
					r1.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r1.w) != 0u)
					{
						r1.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r6.xyz = v3.yyy * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r6.xyz = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v3.xxx + r6.xyz;
						r6.xyz = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v3.zzz + r6.xyz;
						r6.xyz = r6.xyz + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r6.xyz = (asuint(r1.www) != 0u) ? r6.xyz : v3.xyz;
						r6.xyz = r6.xyz + -unity_ProbeVolumeMin.xyz;
						r6.yzw = r6.xyz * unity_ProbeVolumeSizeInv.xyz;
						r1.w = r6.y * 0.25 + 0.75;
						r2.w = unity_ProbeVolumeParams.z * 0.5 + 0.75;
						r6.x = max(r1.w, r2.w);
						r6.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r6.xzw).xyzw;
					}
					else
					{
						r6.xyzw = (float4)1.0;
					}
					r1.w = saturate(dot(r6.xyzw, unity_OcclusionMaskSelector.xyzw));
					r2.w = dot(r5.xyz, r5.xyz);
					r5.xyzw = _LightTexture0.Sample(sampler_LightTexture0, r2.ww).xyzw;
					r1.w = r1.w * r5.x;
					r5.xyz = r1.www * _LightColor0.xyz;
					r1.w = dot(v2.xyz, v2.xyz);
					r1.w = rsqrt(r1.w);
					r6.xyz = r1.www * v2.xyz;
					r3.xyz = r3.xyz * v4.xyz + (float3)-0.04;
					r3.xyz = _Metallic.xxx * r3.xyz + (float3)0.04;
					r1.w = -_Metallic.x * 0.96 + 0.96;
					r4.xyz = r1.www * r4.xyz;
					r1.w = -_Glossiness.x + 1.0;
					r0.xyz = r0.xyz * r0.www + r2.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = max(r0.w, 0.001);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					r0.w = dot(r6.xyz, r2.xyz);
					r2.x = saturate(dot(r6.xyz, r1.xyz));
					r2.y = saturate(dot(r6.xyz, r0.xyz));
					r0.x = saturate(dot(r1.xyz, r0.xyz));
					r0.y = r0.x * r0.x;
					r0.y = dot(r0.yy, r1.ww);
					r0.y = r0.y + -0.5;
					r0.z = -r2.x + 1.0;
					r1.x = r0.z * r0.z;
					r1.x = r1.x * r1.x;
					r0.z = r0.z * r1.x;
					r0.z = r0.y * r0.z + 1.0;
					r1.x = -abs(r0.w) + 1.0;
					r1.y = r1.x * r1.x;
					r1.y = r1.y * r1.y;
					r1.x = r1.x * r1.y;
					r0.y = r0.y * r1.x + 1.0;
					r0.y = r0.y * r0.z;
					r0.z = r1.w * r1.w;
					r0.z = max(r0.z, 0.002);
					r1.x = -r0.z + 1.0;
					r1.y = abs(r0.w) * r1.x + r0.z;
					r1.x = r2.x * r1.x + r0.z;
					r0.w = abs(r0.w) * r1.x;
					r0.w = r2.x * r1.y + r0.w;
					r0.w = r0.w + 1e-05;
					r0.w = 0.5 / r0.w;
					r0.z = r0.z * r0.z;
					r1.x = r2.y * r0.z + -r2.y;
					r1.x = r1.x * r2.y + 1.0;
					r0.z = r0.z * 0.31830987;
					r1.x = r1.x * r1.x + 1e-07;
					r0.z = r0.z / r1.x;
					r0.z = r0.z * r0.w;
					r0.z = r0.z * 3.1415927;
					r0.yz = r2.xx * r0.yz;
					r0.z = max(r0.z, 0);
					r0.w = dot(r3.xyz, r3.xyz);
					r0.w = asfloat((uint)((r0.w) != (0)) * 0xffffffffu);
					r0.w = asfloat(asuint(r0.w) & 0x3f800000u);
					r0.z = r0.w * r0.z;
					r1.xyz = r0.yyy * r5.xyz;
					r0.yzw = r5.xyz * r0.zzz;
					r0.x = -r0.x + 1.0;
					r1.w = r0.x * r0.x;
					r1.w = r1.w * r1.w;
					r0.x = r0.x * r1.w;
					r2.xyz = -r3.xyz + (float3)1.0;
					r2.xyz = r2.xyz * r0.xxx + r3.xyz;
					r0.xyz = r0.yzw * r2.xyz;
					r0.xyz = r4.xyz * r1.xyz + r0.xyz;
					r0.w = v1.z / _ProjectionParams.y;
					r0.w = -r0.w + 1.0;
					r0.w = r0.w * _ProjectionParams.z;
					r0.w = max(r0.w, 0);
					r0.w = r0.w * unity_FogParams.x;
					r0.w = r0.w * -r0.w;
					r0.w = exp2(r0.w);
					o0.xyz = r0.xyz * r0.www;
					o0.w = 1.0;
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
					float4 v5 = 0;
					float4 v6 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xy = i.TEXCOORD0;
					v1.z = i.TEXCOORD5;
					v2.xyz = i.TEXCOORD1;
					v3.xyz = i.TEXCOORD2;
					v4.xyzw = i.COLOR0;
					v5.xyz = i.TEXCOORD3;
					v6.xyzw = i.TEXCOORD4;
					o0 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0;
					r0.xyz = -v3.xyz + _WorldSpaceLightPos0.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r1.xyz = r0.www * r0.xyz;
					r2.xyz = -v3.xyz + _WorldSpaceCameraPos.xyz;
					r1.w = dot(r2.xyz, r2.xyz);
					r1.w = rsqrt(r1.w);
					r2.xyz = r1.www * r2.xyz;
					r3.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
					r3.xyz = r3.xyz * _Color.xyz;
					r4.xyz = r3.xyz * v4.xyz;
					r5.xyz = v3.yyy * transpose(unity_WorldToLight)[1].xyz;
					r5.xyz = transpose(unity_WorldToLight)[0].xyz * v3.xxx + r5.xyz;
					r5.xyz = transpose(unity_WorldToLight)[2].xyz * v3.zzz + r5.xyz;
					r5.xyz = r5.xyz + transpose(unity_WorldToLight)[3].xyz;
					r1.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r1.w) != 0u)
					{
						r1.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r6.xyz = v3.yyy * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r6.xyz = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v3.xxx + r6.xyz;
						r6.xyz = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v3.zzz + r6.xyz;
						r6.xyz = r6.xyz + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r6.xyz = (asuint(r1.www) != 0u) ? r6.xyz : v3.xyz;
						r6.xyz = r6.xyz + -unity_ProbeVolumeMin.xyz;
						r6.yzw = r6.xyz * unity_ProbeVolumeSizeInv.xyz;
						r1.w = r6.y * 0.25 + 0.75;
						r2.w = unity_ProbeVolumeParams.z * 0.5 + 0.75;
						r6.x = max(r1.w, r2.w);
						r6.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r6.xzw).xyzw;
					}
					else
					{
						r6.xyzw = (float4)1.0;
					}
					r1.w = saturate(dot(r6.xyzw, unity_OcclusionMaskSelector.xyzw));
					r2.w = dot(r5.xyz, r5.xyz);
					r6.xyzw = _LightTextureB0.Sample(sampler_LightTextureB0, r2.ww).xyzw;
					r5.xyzw = _LightTexture0.Sample(sampler_LightTexture0, r5.xyz).xyzw;
					r2.w = r5.w * r6.x;
					r1.w = r1.w * r2.w;
					r5.xyz = r1.www * _LightColor0.xyz;
					r1.w = dot(v2.xyz, v2.xyz);
					r1.w = rsqrt(r1.w);
					r6.xyz = r1.www * v2.xyz;
					r3.xyz = r3.xyz * v4.xyz + (float3)-0.04;
					r3.xyz = _Metallic.xxx * r3.xyz + (float3)0.04;
					r1.w = -_Metallic.x * 0.96 + 0.96;
					r4.xyz = r1.www * r4.xyz;
					r1.w = -_Glossiness.x + 1.0;
					r0.xyz = r0.xyz * r0.www + r2.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = max(r0.w, 0.001);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					r0.w = dot(r6.xyz, r2.xyz);
					r2.x = saturate(dot(r6.xyz, r1.xyz));
					r2.y = saturate(dot(r6.xyz, r0.xyz));
					r0.x = saturate(dot(r1.xyz, r0.xyz));
					r0.y = r0.x * r0.x;
					r0.y = dot(r0.yy, r1.ww);
					r0.y = r0.y + -0.5;
					r0.z = -r2.x + 1.0;
					r1.x = r0.z * r0.z;
					r1.x = r1.x * r1.x;
					r0.z = r0.z * r1.x;
					r0.z = r0.y * r0.z + 1.0;
					r1.x = -abs(r0.w) + 1.0;
					r1.y = r1.x * r1.x;
					r1.y = r1.y * r1.y;
					r1.x = r1.x * r1.y;
					r0.y = r0.y * r1.x + 1.0;
					r0.y = r0.y * r0.z;
					r0.z = r1.w * r1.w;
					r0.z = max(r0.z, 0.002);
					r1.x = -r0.z + 1.0;
					r1.y = abs(r0.w) * r1.x + r0.z;
					r1.x = r2.x * r1.x + r0.z;
					r0.w = abs(r0.w) * r1.x;
					r0.w = r2.x * r1.y + r0.w;
					r0.w = r0.w + 1e-05;
					r0.w = 0.5 / r0.w;
					r0.z = r0.z * r0.z;
					r1.x = r2.y * r0.z + -r2.y;
					r1.x = r1.x * r2.y + 1.0;
					r0.z = r0.z * 0.31830987;
					r1.x = r1.x * r1.x + 1e-07;
					r0.z = r0.z / r1.x;
					r0.z = r0.z * r0.w;
					r0.z = r0.z * 3.1415927;
					r0.yz = r2.xx * r0.yz;
					r0.z = max(r0.z, 0);
					r0.w = dot(r3.xyz, r3.xyz);
					r0.w = asfloat((uint)((r0.w) != (0)) * 0xffffffffu);
					r0.w = asfloat(asuint(r0.w) & 0x3f800000u);
					r0.z = r0.w * r0.z;
					r1.xyz = r0.yyy * r5.xyz;
					r0.yzw = r5.xyz * r0.zzz;
					r0.x = -r0.x + 1.0;
					r1.w = r0.x * r0.x;
					r1.w = r1.w * r1.w;
					r0.x = r0.x * r1.w;
					r2.xyz = -r3.xyz + (float3)1.0;
					r2.xyz = r2.xyz * r0.xxx + r3.xyz;
					r0.xyz = r0.yzw * r2.xyz;
					r0.xyz = r4.xyz * r1.xyz + r0.xyz;
					r0.w = v1.z / _ProjectionParams.y;
					r0.w = -r0.w + 1.0;
					r0.w = r0.w * _ProjectionParams.z;
					r0.w = max(r0.w, 0);
					r0.w = r0.w * unity_FogParams.x;
					r0.w = r0.w * -r0.w;
					r0.w = exp2(r0.w);
					o0.xyz = r0.xyz * r0.www;
					o0.w = 1.0;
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
					float4 v5 = 0;
					float4 v6 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xy = i.TEXCOORD0;
					v1.z = i.TEXCOORD5;
					v2.xyz = i.TEXCOORD1;
					v3.xyz = i.TEXCOORD2;
					v4.xyzw = i.COLOR0;
					v5.xyzw = i.TEXCOORD3;
					v6.xyzw = i.TEXCOORD4;
					o0 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0;
					r0.xyz = -v3.xyz + _WorldSpaceLightPos0.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r1.xyz = r0.www * r0.xyz;
					r2.xyz = -v3.xyz + _WorldSpaceCameraPos.xyz;
					r1.w = dot(r2.xyz, r2.xyz);
					r1.w = rsqrt(r1.w);
					r2.xyz = r1.www * r2.xyz;
					r3.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
					r3.xyz = r3.xyz * _Color.xyz;
					r4.xyz = r3.xyz * v4.xyz;
					r5.xyzw = v3.yyyy * transpose(unity_WorldToLight)[1].xyzw;
					r5.xyzw = transpose(unity_WorldToLight)[0].xyzw * v3.xxxx + r5.xyzw;
					r5.xyzw = transpose(unity_WorldToLight)[2].xyzw * v3.zzzz + r5.xyzw;
					r5.xyzw = r5.xyzw + transpose(unity_WorldToLight)[3].xyzw;
					r1.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r1.w) != 0u)
					{
						r1.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r6.xyz = v3.yyy * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r6.xyz = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v3.xxx + r6.xyz;
						r6.xyz = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v3.zzz + r6.xyz;
						r6.xyz = r6.xyz + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r6.xyz = (asuint(r1.www) != 0u) ? r6.xyz : v3.xyz;
						r6.xyz = r6.xyz + -unity_ProbeVolumeMin.xyz;
						r6.yzw = r6.xyz * unity_ProbeVolumeSizeInv.xyz;
						r1.w = r6.y * 0.25 + 0.75;
						r2.w = unity_ProbeVolumeParams.z * 0.5 + 0.75;
						r6.x = max(r1.w, r2.w);
						r6.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r6.xzw).xyzw;
					}
					else
					{
						r6.xyzw = (float4)1.0;
					}
					r1.w = saturate(dot(r6.xyzw, unity_OcclusionMaskSelector.xyzw));
					r2.w = asfloat((uint)((0) < (r5.z)) * 0xffffffffu);
					r2.w = asfloat(asuint(r2.w) & 0x3f800000u);
					r6.xy = r5.xy / r5.ww;
					r6.xy = r6.xy + (float2)0.5;
					r6.xyzw = _LightTexture0.Sample(sampler_LightTexture0, r6.xy).xyzw;
					r2.w = r2.w * r6.w;
					r3.w = dot(r5.xyz, r5.xyz);
					r5.xyzw = _LightTextureB0.Sample(sampler_LightTextureB0, r3.ww).xyzw;
					r2.w = r2.w * r5.x;
					r1.w = r1.w * r2.w;
					r5.xyz = r1.www * _LightColor0.xyz;
					r1.w = dot(v2.xyz, v2.xyz);
					r1.w = rsqrt(r1.w);
					r6.xyz = r1.www * v2.xyz;
					r3.xyz = r3.xyz * v4.xyz + (float3)-0.04;
					r3.xyz = _Metallic.xxx * r3.xyz + (float3)0.04;
					r1.w = -_Metallic.x * 0.96 + 0.96;
					r4.xyz = r1.www * r4.xyz;
					r1.w = -_Glossiness.x + 1.0;
					r0.xyz = r0.xyz * r0.www + r2.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = max(r0.w, 0.001);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					r0.w = dot(r6.xyz, r2.xyz);
					r2.x = saturate(dot(r6.xyz, r1.xyz));
					r2.y = saturate(dot(r6.xyz, r0.xyz));
					r0.x = saturate(dot(r1.xyz, r0.xyz));
					r0.y = r0.x * r0.x;
					r0.y = dot(r0.yy, r1.ww);
					r0.y = r0.y + -0.5;
					r0.z = -r2.x + 1.0;
					r1.x = r0.z * r0.z;
					r1.x = r1.x * r1.x;
					r0.z = r0.z * r1.x;
					r0.z = r0.y * r0.z + 1.0;
					r1.x = -abs(r0.w) + 1.0;
					r1.y = r1.x * r1.x;
					r1.y = r1.y * r1.y;
					r1.x = r1.x * r1.y;
					r0.y = r0.y * r1.x + 1.0;
					r0.y = r0.y * r0.z;
					r0.z = r1.w * r1.w;
					r0.z = max(r0.z, 0.002);
					r1.x = -r0.z + 1.0;
					r1.y = abs(r0.w) * r1.x + r0.z;
					r1.x = r2.x * r1.x + r0.z;
					r0.w = abs(r0.w) * r1.x;
					r0.w = r2.x * r1.y + r0.w;
					r0.w = r0.w + 1e-05;
					r0.w = 0.5 / r0.w;
					r0.z = r0.z * r0.z;
					r1.x = r2.y * r0.z + -r2.y;
					r1.x = r1.x * r2.y + 1.0;
					r0.z = r0.z * 0.31830987;
					r1.x = r1.x * r1.x + 1e-07;
					r0.z = r0.z / r1.x;
					r0.z = r0.z * r0.w;
					r0.z = r0.z * 3.1415927;
					r0.yz = r2.xx * r0.yz;
					r0.z = max(r0.z, 0);
					r0.w = dot(r3.xyz, r3.xyz);
					r0.w = asfloat((uint)((r0.w) != (0)) * 0xffffffffu);
					r0.w = asfloat(asuint(r0.w) & 0x3f800000u);
					r0.z = r0.w * r0.z;
					r1.xyz = r0.yyy * r5.xyz;
					r0.yzw = r5.xyz * r0.zzz;
					r0.x = -r0.x + 1.0;
					r1.w = r0.x * r0.x;
					r1.w = r1.w * r1.w;
					r0.x = r0.x * r1.w;
					r2.xyz = -r3.xyz + (float3)1.0;
					r2.xyz = r2.xyz * r0.xxx + r3.xyz;
					r0.xyz = r0.yzw * r2.xyz;
					r0.xyz = r4.xyz * r1.xyz + r0.xyz;
					r0.w = v1.z / _ProjectionParams.y;
					r0.w = -r0.w + 1.0;
					r0.w = r0.w * _ProjectionParams.z;
					r0.w = max(r0.w, 0);
					r0.w = r0.w * unity_FogParams.x;
					r0.w = r0.w * -r0.w;
					r0.w = exp2(r0.w);
					o0.xyz = r0.xyz * r0.www;
					o0.w = 1.0;
			}
			#elif defined(POINT) && defined(SHADOWS_CUBE)
			Texture2D _LightTexture0; SamplerState sampler_LightTexture0;
			TextureCube _ShadowMapTexture; SamplerComparisonState sampler_ShadowMapTexture;
			void frag(v2f i, out float4 o0 : SV_Target0)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					float4 v2 = 0;
					float4 v3 = 0;
					float4 v4 = 0;
					float4 v5 = 0;
					float4 v6 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xy = i.TEXCOORD0;
					v2.xyz = i.TEXCOORD1;
					v3.xyz = i.TEXCOORD2;
					v4.xyzw = i.COLOR0;
					v5.xyz = i.TEXCOORD3;
					v6.xyzw = i.TEXCOORD4;
					o0 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0, r7 = 0;
					r0.xyz = -v3.xyz + _WorldSpaceLightPos0.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r1.xyz = r0.www * r0.xyz;
					r2.xyz = -v3.xyz + _WorldSpaceCameraPos.xyz;
					r1.w = dot(r2.xyz, r2.xyz);
					r1.w = rsqrt(r1.w);
					r3.xyz = r1.www * r2.xyz;
					r4.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
					r4.xyz = r4.xyz * _Color.xyz;
					r5.xyz = r4.xyz * v4.xyz;
					r6.xyz = v3.yyy * transpose(unity_WorldToLight)[1].xyz;
					r6.xyz = transpose(unity_WorldToLight)[0].xyz * v3.xxx + r6.xyz;
					r6.xyz = transpose(unity_WorldToLight)[2].xyz * v3.zzz + r6.xyz;
					r6.xyz = r6.xyz + transpose(unity_WorldToLight)[3].xyz;
					r7.x = transpose(unity_MatrixV)[0].z;
					r7.y = transpose(unity_MatrixV)[1].z;
					r7.z = transpose(unity_MatrixV)[2].z;
					r1.w = dot(r2.xyz, r7.xyz);
					r2.xyz = v3.xyz + -unity_ShadowFadeCenterAndType.xyz;
					r2.x = dot(r2.xyz, r2.xyz);
					r2.x = sqrt(r2.x);
					r2.x = -r1.w + r2.x;
					r1.w = unity_ShadowFadeCenterAndType.w * r2.x + r1.w;
					r1.w = saturate(r1.w * _LightShadowData.z + _LightShadowData.w);
					r2.x = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r2.x) != 0u)
					{
						r2.x = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r2.yzw = v3.yyy * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r2.yzw = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v3.xxx + r2.yzw;
						r2.yzw = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v3.zzz + r2.yzw;
						r2.yzw = r2.yzw + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r2.xyz = (asuint(r2.xxx) != 0u) ? r2.yzw : v3.xyz;
						r2.xyz = r2.xyz + -unity_ProbeVolumeMin.xyz;
						r2.yzw = r2.xyz * unity_ProbeVolumeSizeInv.xyz;
						r2.y = r2.y * 0.25 + 0.75;
						r3.w = unity_ProbeVolumeParams.z * 0.5 + 0.75;
						r2.x = max(r2.y, r3.w);
						r2.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.xzw).xyzw;
					}
					else
					{
						r2.xyzw = (float4)1.0;
					}
					r2.x = saturate(dot(r2.xyzw, unity_OcclusionMaskSelector.xyzw));
					r2.yzw = v3.xyz + -_LightPositionRange.xyz;
					r3.w = max(abs(r2.z), abs(r2.y));
					r3.w = max(abs(r2.w), r3.w);
					r3.w = r3.w + -_LightProjectionParams.z;
					r3.w = max(r3.w, 1e-05);
					r3.w = r3.w * _LightProjectionParams.w;
					r3.w = _LightProjectionParams.y / r3.w;
					r3.w = r3.w + -_LightProjectionParams.x;
					r3.w = -r3.w + 1.0;
					r2.y = _ShadowMapTexture.SampleCmpLevelZero(sampler_ShadowMapTexture, r2.yzw, r3.w);
					r2.z = -_LightShadowData.x + 1.0;
					r2.y = r2.y * r2.z + _LightShadowData.x;
					r2.x = -r2.y + r2.x;
					r1.w = r1.w * r2.x + r2.y;
					r2.x = dot(r6.xyz, r6.xyz);
					r2.xyzw = _LightTexture0.Sample(sampler_LightTexture0, r2.xx).xyzw;
					r1.w = r1.w * r2.x;
					r2.xyz = r1.www * _LightColor0.xyz;
					r1.w = dot(v2.xyz, v2.xyz);
					r1.w = rsqrt(r1.w);
					r6.xyz = r1.www * v2.xyz;
					r4.xyz = r4.xyz * v4.xyz + (float3)-0.04;
					r4.xyz = _Metallic.xxx * r4.xyz + (float3)0.04;
					r1.w = -_Metallic.x * 0.96 + 0.96;
					r5.xyz = r1.www * r5.xyz;
					r1.w = -_Glossiness.x + 1.0;
					r0.xyz = r0.xyz * r0.www + r3.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = max(r0.w, 0.001);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					r0.w = dot(r6.xyz, r3.xyz);
					r2.w = saturate(dot(r6.xyz, r1.xyz));
					r3.x = saturate(dot(r6.xyz, r0.xyz));
					r0.x = saturate(dot(r1.xyz, r0.xyz));
					r0.y = r0.x * r0.x;
					r0.y = dot(r0.yy, r1.ww);
					r0.y = r0.y + -0.5;
					r0.z = -r2.w + 1.0;
					r1.x = r0.z * r0.z;
					r1.x = r1.x * r1.x;
					r0.z = r0.z * r1.x;
					r0.z = r0.y * r0.z + 1.0;
					r1.x = -abs(r0.w) + 1.0;
					r1.y = r1.x * r1.x;
					r1.y = r1.y * r1.y;
					r1.x = r1.x * r1.y;
					r0.y = r0.y * r1.x + 1.0;
					r0.y = r0.y * r0.z;
					r0.z = r1.w * r1.w;
					r0.z = max(r0.z, 0.002);
					r1.x = -r0.z + 1.0;
					r1.y = abs(r0.w) * r1.x + r0.z;
					r1.x = r2.w * r1.x + r0.z;
					r0.w = abs(r0.w) * r1.x;
					r0.w = r2.w * r1.y + r0.w;
					r0.w = r0.w + 1e-05;
					r0.w = 0.5 / r0.w;
					r0.z = r0.z * r0.z;
					r1.x = r3.x * r0.z + -r3.x;
					r1.x = r1.x * r3.x + 1.0;
					r0.z = r0.z * 0.31830987;
					r1.x = r1.x * r1.x + 1e-07;
					r0.z = r0.z / r1.x;
					r0.z = r0.z * r0.w;
					r0.z = r0.z * 3.1415927;
					r0.yz = r2.ww * r0.yz;
					r0.z = max(r0.z, 0);
					r0.w = dot(r4.xyz, r4.xyz);
					r0.w = asfloat((uint)((r0.w) != (0)) * 0xffffffffu);
					r0.w = asfloat(asuint(r0.w) & 0x3f800000u);
					r0.z = r0.w * r0.z;
					r1.xyz = r0.yyy * r2.xyz;
					r0.yzw = r2.xyz * r0.zzz;
					r0.x = -r0.x + 1.0;
					r1.w = r0.x * r0.x;
					r1.w = r1.w * r1.w;
					r0.x = r0.x * r1.w;
					r2.xyz = -r4.xyz + (float3)1.0;
					r2.xyz = r2.xyz * r0.xxx + r4.xyz;
					r0.xyz = r0.yzw * r2.xyz;
					o0.xyz = r5.xyz * r1.xyz + r0.xyz;
					o0.w = 1.0;
			}
			#elif defined(POINT_COOKIE) && defined(SHADOWS_CUBE)
			TextureCube _LightTexture0; SamplerState sampler_LightTexture0;
			TextureCube _ShadowMapTexture; SamplerComparisonState sampler_ShadowMapTexture;
			void frag(v2f i, out float4 o0 : SV_Target0)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					float4 v2 = 0;
					float4 v3 = 0;
					float4 v4 = 0;
					float4 v5 = 0;
					float4 v6 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xy = i.TEXCOORD0;
					v2.xyz = i.TEXCOORD1;
					v3.xyz = i.TEXCOORD2;
					v4.xyzw = i.COLOR0;
					v5.xyz = i.TEXCOORD3;
					v6.xyzw = i.TEXCOORD4;
					o0 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0, r7 = 0;
					r0.xyz = -v3.xyz + _WorldSpaceLightPos0.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r1.xyz = r0.www * r0.xyz;
					r2.xyz = -v3.xyz + _WorldSpaceCameraPos.xyz;
					r1.w = dot(r2.xyz, r2.xyz);
					r1.w = rsqrt(r1.w);
					r3.xyz = r1.www * r2.xyz;
					r4.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
					r4.xyz = r4.xyz * _Color.xyz;
					r5.xyz = r4.xyz * v4.xyz;
					r6.xyz = v3.yyy * transpose(unity_WorldToLight)[1].xyz;
					r6.xyz = transpose(unity_WorldToLight)[0].xyz * v3.xxx + r6.xyz;
					r6.xyz = transpose(unity_WorldToLight)[2].xyz * v3.zzz + r6.xyz;
					r6.xyz = r6.xyz + transpose(unity_WorldToLight)[3].xyz;
					r7.x = transpose(unity_MatrixV)[0].z;
					r7.y = transpose(unity_MatrixV)[1].z;
					r7.z = transpose(unity_MatrixV)[2].z;
					r1.w = dot(r2.xyz, r7.xyz);
					r2.xyz = v3.xyz + -unity_ShadowFadeCenterAndType.xyz;
					r2.x = dot(r2.xyz, r2.xyz);
					r2.x = sqrt(r2.x);
					r2.x = -r1.w + r2.x;
					r1.w = unity_ShadowFadeCenterAndType.w * r2.x + r1.w;
					r1.w = saturate(r1.w * _LightShadowData.z + _LightShadowData.w);
					r2.x = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r2.x) != 0u)
					{
						r2.x = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r2.yzw = v3.yyy * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r2.yzw = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v3.xxx + r2.yzw;
						r2.yzw = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v3.zzz + r2.yzw;
						r2.yzw = r2.yzw + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r2.xyz = (asuint(r2.xxx) != 0u) ? r2.yzw : v3.xyz;
						r2.xyz = r2.xyz + -unity_ProbeVolumeMin.xyz;
						r2.yzw = r2.xyz * unity_ProbeVolumeSizeInv.xyz;
						r2.y = r2.y * 0.25 + 0.75;
						r3.w = unity_ProbeVolumeParams.z * 0.5 + 0.75;
						r2.x = max(r2.y, r3.w);
						r2.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.xzw).xyzw;
					}
					else
					{
						r2.xyzw = (float4)1.0;
					}
					r2.x = saturate(dot(r2.xyzw, unity_OcclusionMaskSelector.xyzw));
					r2.yzw = v3.xyz + -_LightPositionRange.xyz;
					r3.w = max(abs(r2.z), abs(r2.y));
					r3.w = max(abs(r2.w), r3.w);
					r3.w = r3.w + -_LightProjectionParams.z;
					r3.w = max(r3.w, 1e-05);
					r3.w = r3.w * _LightProjectionParams.w;
					r3.w = _LightProjectionParams.y / r3.w;
					r3.w = r3.w + -_LightProjectionParams.x;
					r3.w = -r3.w + 1.0;
					r2.y = _ShadowMapTexture.SampleCmpLevelZero(sampler_ShadowMapTexture, r2.yzw, r3.w);
					r2.z = -_LightShadowData.x + 1.0;
					r2.y = r2.y * r2.z + _LightShadowData.x;
					r2.x = -r2.y + r2.x;
					r1.w = r1.w * r2.x + r2.y;
					r2.x = dot(r6.xyz, r6.xyz);
					r2.xyzw = _LightTextureB0.Sample(sampler_LightTextureB0, r2.xx).xyzw;
					r6.xyzw = _LightTexture0.Sample(sampler_LightTexture0, r6.xyz).xyzw;
					r2.x = r2.x * r6.w;
					r1.w = r1.w * r2.x;
					r2.xyz = r1.www * _LightColor0.xyz;
					r1.w = dot(v2.xyz, v2.xyz);
					r1.w = rsqrt(r1.w);
					r6.xyz = r1.www * v2.xyz;
					r4.xyz = r4.xyz * v4.xyz + (float3)-0.04;
					r4.xyz = _Metallic.xxx * r4.xyz + (float3)0.04;
					r1.w = -_Metallic.x * 0.96 + 0.96;
					r5.xyz = r1.www * r5.xyz;
					r1.w = -_Glossiness.x + 1.0;
					r0.xyz = r0.xyz * r0.www + r3.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = max(r0.w, 0.001);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					r0.w = dot(r6.xyz, r3.xyz);
					r2.w = saturate(dot(r6.xyz, r1.xyz));
					r3.x = saturate(dot(r6.xyz, r0.xyz));
					r0.x = saturate(dot(r1.xyz, r0.xyz));
					r0.y = r0.x * r0.x;
					r0.y = dot(r0.yy, r1.ww);
					r0.y = r0.y + -0.5;
					r0.z = -r2.w + 1.0;
					r1.x = r0.z * r0.z;
					r1.x = r1.x * r1.x;
					r0.z = r0.z * r1.x;
					r0.z = r0.y * r0.z + 1.0;
					r1.x = -abs(r0.w) + 1.0;
					r1.y = r1.x * r1.x;
					r1.y = r1.y * r1.y;
					r1.x = r1.x * r1.y;
					r0.y = r0.y * r1.x + 1.0;
					r0.y = r0.y * r0.z;
					r0.z = r1.w * r1.w;
					r0.z = max(r0.z, 0.002);
					r1.x = -r0.z + 1.0;
					r1.y = abs(r0.w) * r1.x + r0.z;
					r1.x = r2.w * r1.x + r0.z;
					r0.w = abs(r0.w) * r1.x;
					r0.w = r2.w * r1.y + r0.w;
					r0.w = r0.w + 1e-05;
					r0.w = 0.5 / r0.w;
					r0.z = r0.z * r0.z;
					r1.x = r3.x * r0.z + -r3.x;
					r1.x = r1.x * r3.x + 1.0;
					r0.z = r0.z * 0.31830987;
					r1.x = r1.x * r1.x + 1e-07;
					r0.z = r0.z / r1.x;
					r0.z = r0.z * r0.w;
					r0.z = r0.z * 3.1415927;
					r0.yz = r2.ww * r0.yz;
					r0.z = max(r0.z, 0);
					r0.w = dot(r4.xyz, r4.xyz);
					r0.w = asfloat((uint)((r0.w) != (0)) * 0xffffffffu);
					r0.w = asfloat(asuint(r0.w) & 0x3f800000u);
					r0.z = r0.w * r0.z;
					r1.xyz = r0.yyy * r2.xyz;
					r0.yzw = r2.xyz * r0.zzz;
					r0.x = -r0.x + 1.0;
					r1.w = r0.x * r0.x;
					r1.w = r1.w * r1.w;
					r0.x = r0.x * r1.w;
					r2.xyz = -r4.xyz + (float3)1.0;
					r2.xyz = r2.xyz * r0.xxx + r4.xyz;
					r0.xyz = r0.yzw * r2.xyz;
					o0.xyz = r5.xyz * r1.xyz + r0.xyz;
					o0.w = 1.0;
			}
			#elif defined(SHADOWS_DEPTH) && defined(SPOT)
			Texture2D _LightTexture0; SamplerState sampler_LightTexture0;
			Texture2D _ShadowMapTexture; SamplerComparisonState sampler_ShadowMapTexture;
			void frag(v2f i, out float4 o0 : SV_Target0)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					float4 v2 = 0;
					float4 v3 = 0;
					float4 v4 = 0;
					float4 v5 = 0;
					float4 v6 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xy = i.TEXCOORD0;
					v2.xyz = i.TEXCOORD1;
					v3.xyz = i.TEXCOORD2;
					v4.xyzw = i.COLOR0;
					v5.xyzw = i.TEXCOORD3;
					v6.xyzw = i.TEXCOORD4;
					o0 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0, r7 = 0;
					r0.xyz = -v3.xyz + _WorldSpaceLightPos0.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r1.xyz = r0.www * r0.xyz;
					r2.xyz = -v3.xyz + _WorldSpaceCameraPos.xyz;
					r1.w = dot(r2.xyz, r2.xyz);
					r1.w = rsqrt(r1.w);
					r3.xyz = r1.www * r2.xyz;
					r4.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
					r4.xyz = r4.xyz * _Color.xyz;
					r5.xyz = r4.xyz * v4.xyz;
					r6.xyzw = v3.yyyy * transpose(unity_WorldToLight)[1].xyzw;
					r6.xyzw = transpose(unity_WorldToLight)[0].xyzw * v3.xxxx + r6.xyzw;
					r6.xyzw = transpose(unity_WorldToLight)[2].xyzw * v3.zzzz + r6.xyzw;
					r6.xyzw = r6.xyzw + transpose(unity_WorldToLight)[3].xyzw;
					r7.x = transpose(unity_MatrixV)[0].z;
					r7.y = transpose(unity_MatrixV)[1].z;
					r7.z = transpose(unity_MatrixV)[2].z;
					r1.w = dot(r2.xyz, r7.xyz);
					r2.xyz = v3.xyz + -unity_ShadowFadeCenterAndType.xyz;
					r2.x = dot(r2.xyz, r2.xyz);
					r2.x = sqrt(r2.x);
					r2.x = -r1.w + r2.x;
					r1.w = unity_ShadowFadeCenterAndType.w * r2.x + r1.w;
					r1.w = saturate(r1.w * _LightShadowData.z + _LightShadowData.w);
					r2.x = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r2.x) != 0u)
					{
						r2.x = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r2.yzw = v3.yyy * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r2.yzw = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v3.xxx + r2.yzw;
						r2.yzw = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v3.zzz + r2.yzw;
						r2.yzw = r2.yzw + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r2.xyz = (asuint(r2.xxx) != 0u) ? r2.yzw : v3.xyz;
						r2.xyz = r2.xyz + -unity_ProbeVolumeMin.xyz;
						r2.yzw = r2.xyz * unity_ProbeVolumeSizeInv.xyz;
						r2.y = r2.y * 0.25 + 0.75;
						r3.w = unity_ProbeVolumeParams.z * 0.5 + 0.75;
						r2.x = max(r2.y, r3.w);
						r2.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.xzw).xyzw;
					}
					else
					{
						r2.xyzw = (float4)1.0;
					}
					r2.x = saturate(dot(r2.xyzw, unity_OcclusionMaskSelector.xyzw));
					r7.xyzw = v3.yyyy * transpose(unity_WorldToShadow[0])[1].xyzw;
					r7.xyzw = transpose(unity_WorldToShadow[0])[0].xyzw * v3.xxxx + r7.xyzw;
					r7.xyzw = transpose(unity_WorldToShadow[0])[2].xyzw * v3.zzzz + r7.xyzw;
					r7.xyzw = r7.xyzw + transpose(unity_WorldToShadow[0])[3].xyzw;
					r2.yzw = r7.xyz / r7.www;
					r2.y = _ShadowMapTexture.SampleCmpLevelZero(sampler_ShadowMapTexture, r2.yz, r2.w);
					r2.z = -_LightShadowData.x + 1.0;
					r2.y = r2.y * r2.z + _LightShadowData.x;
					r2.x = -r2.y + r2.x;
					r1.w = r1.w * r2.x + r2.y;
					r2.x = asfloat((uint)((0) < (r6.z)) * 0xffffffffu);
					r2.x = asfloat(asuint(r2.x) & 0x3f800000u);
					r2.yz = r6.xy / r6.ww;
					r2.yz = r2.yz + (float2)0.5;
					r7.xyzw = _LightTexture0.Sample(sampler_LightTexture0, r2.yz).xyzw;
					r2.x = r2.x * r7.w;
					r2.y = dot(r6.xyz, r6.xyz);
					r6.xyzw = _LightTextureB0.Sample(sampler_LightTextureB0, r2.yy).xyzw;
					r2.x = r2.x * r6.x;
					r1.w = r1.w * r2.x;
					r2.xyz = r1.www * _LightColor0.xyz;
					r1.w = dot(v2.xyz, v2.xyz);
					r1.w = rsqrt(r1.w);
					r6.xyz = r1.www * v2.xyz;
					r4.xyz = r4.xyz * v4.xyz + (float3)-0.04;
					r4.xyz = _Metallic.xxx * r4.xyz + (float3)0.04;
					r1.w = -_Metallic.x * 0.96 + 0.96;
					r5.xyz = r1.www * r5.xyz;
					r1.w = -_Glossiness.x + 1.0;
					r0.xyz = r0.xyz * r0.www + r3.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = max(r0.w, 0.001);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					r0.w = dot(r6.xyz, r3.xyz);
					r2.w = saturate(dot(r6.xyz, r1.xyz));
					r3.x = saturate(dot(r6.xyz, r0.xyz));
					r0.x = saturate(dot(r1.xyz, r0.xyz));
					r0.y = r0.x * r0.x;
					r0.y = dot(r0.yy, r1.ww);
					r0.y = r0.y + -0.5;
					r0.z = -r2.w + 1.0;
					r1.x = r0.z * r0.z;
					r1.x = r1.x * r1.x;
					r0.z = r0.z * r1.x;
					r0.z = r0.y * r0.z + 1.0;
					r1.x = -abs(r0.w) + 1.0;
					r1.y = r1.x * r1.x;
					r1.y = r1.y * r1.y;
					r1.x = r1.x * r1.y;
					r0.y = r0.y * r1.x + 1.0;
					r0.y = r0.y * r0.z;
					r0.z = r1.w * r1.w;
					r0.z = max(r0.z, 0.002);
					r1.x = -r0.z + 1.0;
					r1.y = abs(r0.w) * r1.x + r0.z;
					r1.x = r2.w * r1.x + r0.z;
					r0.w = abs(r0.w) * r1.x;
					r0.w = r2.w * r1.y + r0.w;
					r0.w = r0.w + 1e-05;
					r0.w = 0.5 / r0.w;
					r0.z = r0.z * r0.z;
					r1.x = r3.x * r0.z + -r3.x;
					r1.x = r1.x * r3.x + 1.0;
					r0.z = r0.z * 0.31830987;
					r1.x = r1.x * r1.x + 1e-07;
					r0.z = r0.z / r1.x;
					r0.z = r0.z * r0.w;
					r0.z = r0.z * 3.1415927;
					r0.yz = r2.ww * r0.yz;
					r0.z = max(r0.z, 0);
					r0.w = dot(r4.xyz, r4.xyz);
					r0.w = asfloat((uint)((r0.w) != (0)) * 0xffffffffu);
					r0.w = asfloat(asuint(r0.w) & 0x3f800000u);
					r0.z = r0.w * r0.z;
					r1.xyz = r0.yyy * r2.xyz;
					r0.yzw = r2.xyz * r0.zzz;
					r0.x = -r0.x + 1.0;
					r1.w = r0.x * r0.x;
					r1.w = r1.w * r1.w;
					r0.x = r0.x * r1.w;
					r2.xyz = -r4.xyz + (float3)1.0;
					r2.xyz = r2.xyz * r0.xxx + r4.xyz;
					r0.xyz = r0.yzw * r2.xyz;
					o0.xyz = r5.xyz * r1.xyz + r0.xyz;
					o0.w = 1.0;
			}
			#elif defined(DIRECTIONAL)
			void frag(v2f i, out float4 o0 : SV_Target0)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					float4 v2 = 0;
					float4 v3 = 0;
					float4 v4 = 0;
					float4 v5 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xy = i.TEXCOORD0;
					v2.xyz = i.TEXCOORD1;
					v3.xyz = i.TEXCOORD2;
					v4.xyzw = i.COLOR0;
					v5.xyzw = i.TEXCOORD4;
					o0 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0;
					r0.xyz = -v3.xyz + _WorldSpaceCameraPos.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r1.xyz = r0.www * r0.xyz;
					r2.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
					r2.xyz = r2.xyz * _Color.xyz;
					r3.xyz = r2.xyz * v4.xyz;
					r1.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r1.w) != 0u)
					{
						r1.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r4.xyz = v3.yyy * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r4.xyz = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v3.xxx + r4.xyz;
						r4.xyz = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v3.zzz + r4.xyz;
						r4.xyz = r4.xyz + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r4.xyz = (asuint(r1.www) != 0u) ? r4.xyz : v3.xyz;
						r4.xyz = r4.xyz + -unity_ProbeVolumeMin.xyz;
						r4.yzw = r4.xyz * unity_ProbeVolumeSizeInv.xyz;
						r1.w = r4.y * 0.25 + 0.75;
						r2.w = unity_ProbeVolumeParams.z * 0.5 + 0.75;
						r4.x = max(r1.w, r2.w);
						r4.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r4.xzw).xyzw;
					}
					else
					{
						r4.xyzw = (float4)1.0;
					}
					r1.w = saturate(dot(r4.xyzw, unity_OcclusionMaskSelector.xyzw));
					r4.xyz = r1.www * _LightColor0.xyz;
					r1.w = dot(v2.xyz, v2.xyz);
					r1.w = rsqrt(r1.w);
					r5.xyz = r1.www * v2.xyz;
					r2.xyz = r2.xyz * v4.xyz + (float3)-0.04;
					r2.xyz = _Metallic.xxx * r2.xyz + (float3)0.04;
					r1.w = -_Metallic.x * 0.96 + 0.96;
					r3.xyz = r1.www * r3.xyz;
					r1.w = -_Glossiness.x + 1.0;
					r0.xyz = r0.xyz * r0.www + _WorldSpaceLightPos0.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = max(r0.w, 0.001);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					r0.w = dot(r5.xyz, r1.xyz);
					r1.x = saturate(dot(r5.xyz, _WorldSpaceLightPos0.xyz));
					r1.y = saturate(dot(r5.xyz, r0.xyz));
					r0.x = saturate(dot(_WorldSpaceLightPos0.xyz, r0.xyz));
					r0.y = r0.x * r0.x;
					r0.y = dot(r0.yy, r1.ww);
					r0.y = r0.y + -0.5;
					r0.z = -r1.x + 1.0;
					r1.z = r0.z * r0.z;
					r1.z = r1.z * r1.z;
					r0.z = r0.z * r1.z;
					r0.z = r0.y * r0.z + 1.0;
					r1.z = -abs(r0.w) + 1.0;
					r2.w = r1.z * r1.z;
					r2.w = r2.w * r2.w;
					r1.z = r1.z * r2.w;
					r0.y = r0.y * r1.z + 1.0;
					r0.y = r0.y * r0.z;
					r0.z = r1.w * r1.w;
					r0.z = max(r0.z, 0.002);
					r1.z = -r0.z + 1.0;
					r1.w = abs(r0.w) * r1.z + r0.z;
					r1.z = r1.x * r1.z + r0.z;
					r0.w = abs(r0.w) * r1.z;
					r0.w = r1.x * r1.w + r0.w;
					r0.w = r0.w + 1e-05;
					r0.w = 0.5 / r0.w;
					r0.z = r0.z * r0.z;
					r1.z = r1.y * r0.z + -r1.y;
					r1.y = r1.z * r1.y + 1.0;
					r0.z = r0.z * 0.31830987;
					r1.y = r1.y * r1.y + 1e-07;
					r0.z = r0.z / r1.y;
					r0.z = r0.z * r0.w;
					r0.z = r0.z * 3.1415927;
					r0.yz = r1.xx * r0.yz;
					r0.z = max(r0.z, 0);
					r0.w = dot(r2.xyz, r2.xyz);
					r0.w = asfloat((uint)((r0.w) != (0)) * 0xffffffffu);
					r0.w = asfloat(asuint(r0.w) & 0x3f800000u);
					r0.z = r0.w * r0.z;
					r1.xyz = r0.yyy * r4.xyz;
					r0.yzw = r4.xyz * r0.zzz;
					r0.x = -r0.x + 1.0;
					r1.w = r0.x * r0.x;
					r1.w = r1.w * r1.w;
					r0.x = r0.x * r1.w;
					r4.xyz = -r2.xyz + (float3)1.0;
					r2.xyz = r4.xyz * r0.xxx + r2.xyz;
					r0.xyz = r0.yzw * r2.xyz;
					o0.xyz = r3.xyz * r1.xyz + r0.xyz;
					o0.w = 1.0;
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
					float4 v5 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xy = i.TEXCOORD0;
					v1.zw = i.TEXCOORD3;
					v2.xyz = i.TEXCOORD1;
					v3.xyz = i.TEXCOORD2;
					v4.xyzw = i.COLOR0;
					v5.xyzw = i.TEXCOORD4;
					o0 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0;
					r0.xyz = -v3.xyz + _WorldSpaceCameraPos.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r1.xyz = r0.www * r0.xyz;
					r2.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
					r2.xyz = r2.xyz * _Color.xyz;
					r3.xyz = r2.xyz * v4.xyz;
					r4.xy = v3.yy * transpose(unity_WorldToLight)[1].xy;
					r4.xy = transpose(unity_WorldToLight)[0].xy * v3.xx + r4.xy;
					r4.xy = transpose(unity_WorldToLight)[2].xy * v3.zz + r4.xy;
					r4.xy = r4.xy + transpose(unity_WorldToLight)[3].xy;
					r1.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r1.w) != 0u)
					{
						r1.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r5.xyz = v3.yyy * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r5.xyz = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v3.xxx + r5.xyz;
						r5.xyz = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v3.zzz + r5.xyz;
						r5.xyz = r5.xyz + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r5.xyz = (asuint(r1.www) != 0u) ? r5.xyz : v3.xyz;
						r5.xyz = r5.xyz + -unity_ProbeVolumeMin.xyz;
						r5.yzw = r5.xyz * unity_ProbeVolumeSizeInv.xyz;
						r1.w = r5.y * 0.25 + 0.75;
						r2.w = unity_ProbeVolumeParams.z * 0.5 + 0.75;
						r5.x = max(r1.w, r2.w);
						r5.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r5.xzw).xyzw;
					}
					else
					{
						r5.xyzw = (float4)1.0;
					}
					r1.w = saturate(dot(r5.xyzw, unity_OcclusionMaskSelector.xyzw));
					r4.xyzw = _LightTexture0.Sample(sampler_LightTexture0, r4.xy).xyzw;
					r1.w = r1.w * r4.w;
					r4.xyz = r1.www * _LightColor0.xyz;
					r1.w = dot(v2.xyz, v2.xyz);
					r1.w = rsqrt(r1.w);
					r5.xyz = r1.www * v2.xyz;
					r2.xyz = r2.xyz * v4.xyz + (float3)-0.04;
					r2.xyz = _Metallic.xxx * r2.xyz + (float3)0.04;
					r1.w = -_Metallic.x * 0.96 + 0.96;
					r3.xyz = r1.www * r3.xyz;
					r1.w = -_Glossiness.x + 1.0;
					r0.xyz = r0.xyz * r0.www + _WorldSpaceLightPos0.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = max(r0.w, 0.001);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					r0.w = dot(r5.xyz, r1.xyz);
					r1.x = saturate(dot(r5.xyz, _WorldSpaceLightPos0.xyz));
					r1.y = saturate(dot(r5.xyz, r0.xyz));
					r0.x = saturate(dot(_WorldSpaceLightPos0.xyz, r0.xyz));
					r0.y = r0.x * r0.x;
					r0.y = dot(r0.yy, r1.ww);
					r0.y = r0.y + -0.5;
					r0.z = -r1.x + 1.0;
					r1.z = r0.z * r0.z;
					r1.z = r1.z * r1.z;
					r0.z = r0.z * r1.z;
					r0.z = r0.y * r0.z + 1.0;
					r1.z = -abs(r0.w) + 1.0;
					r2.w = r1.z * r1.z;
					r2.w = r2.w * r2.w;
					r1.z = r1.z * r2.w;
					r0.y = r0.y * r1.z + 1.0;
					r0.y = r0.y * r0.z;
					r0.z = r1.w * r1.w;
					r0.z = max(r0.z, 0.002);
					r1.z = -r0.z + 1.0;
					r1.w = abs(r0.w) * r1.z + r0.z;
					r1.z = r1.x * r1.z + r0.z;
					r0.w = abs(r0.w) * r1.z;
					r0.w = r1.x * r1.w + r0.w;
					r0.w = r0.w + 1e-05;
					r0.w = 0.5 / r0.w;
					r0.z = r0.z * r0.z;
					r1.z = r1.y * r0.z + -r1.y;
					r1.y = r1.z * r1.y + 1.0;
					r0.z = r0.z * 0.31830987;
					r1.y = r1.y * r1.y + 1e-07;
					r0.z = r0.z / r1.y;
					r0.z = r0.z * r0.w;
					r0.z = r0.z * 3.1415927;
					r0.yz = r1.xx * r0.yz;
					r0.z = max(r0.z, 0);
					r0.w = dot(r2.xyz, r2.xyz);
					r0.w = asfloat((uint)((r0.w) != (0)) * 0xffffffffu);
					r0.w = asfloat(asuint(r0.w) & 0x3f800000u);
					r0.z = r0.w * r0.z;
					r1.xyz = r0.yyy * r4.xyz;
					r0.yzw = r4.xyz * r0.zzz;
					r0.x = -r0.x + 1.0;
					r1.w = r0.x * r0.x;
					r1.w = r1.w * r1.w;
					r0.x = r0.x * r1.w;
					r4.xyz = -r2.xyz + (float3)1.0;
					r2.xyz = r4.xyz * r0.xxx + r2.xyz;
					r0.xyz = r0.yzw * r2.xyz;
					o0.xyz = r3.xyz * r1.xyz + r0.xyz;
					o0.w = 1.0;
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
					float4 v5 = 0;
					float4 v6 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xy = i.TEXCOORD0;
					v2.xyz = i.TEXCOORD1;
					v3.xyz = i.TEXCOORD2;
					v4.xyzw = i.COLOR0;
					v5.xyz = i.TEXCOORD3;
					v6.xyzw = i.TEXCOORD4;
					o0 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0;
					r0.xyz = -v3.xyz + _WorldSpaceLightPos0.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r1.xyz = r0.www * r0.xyz;
					r2.xyz = -v3.xyz + _WorldSpaceCameraPos.xyz;
					r1.w = dot(r2.xyz, r2.xyz);
					r1.w = rsqrt(r1.w);
					r2.xyz = r1.www * r2.xyz;
					r3.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
					r3.xyz = r3.xyz * _Color.xyz;
					r4.xyz = r3.xyz * v4.xyz;
					r5.xyz = v3.yyy * transpose(unity_WorldToLight)[1].xyz;
					r5.xyz = transpose(unity_WorldToLight)[0].xyz * v3.xxx + r5.xyz;
					r5.xyz = transpose(unity_WorldToLight)[2].xyz * v3.zzz + r5.xyz;
					r5.xyz = r5.xyz + transpose(unity_WorldToLight)[3].xyz;
					r1.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r1.w) != 0u)
					{
						r1.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r6.xyz = v3.yyy * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r6.xyz = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v3.xxx + r6.xyz;
						r6.xyz = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v3.zzz + r6.xyz;
						r6.xyz = r6.xyz + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r6.xyz = (asuint(r1.www) != 0u) ? r6.xyz : v3.xyz;
						r6.xyz = r6.xyz + -unity_ProbeVolumeMin.xyz;
						r6.yzw = r6.xyz * unity_ProbeVolumeSizeInv.xyz;
						r1.w = r6.y * 0.25 + 0.75;
						r2.w = unity_ProbeVolumeParams.z * 0.5 + 0.75;
						r6.x = max(r1.w, r2.w);
						r6.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r6.xzw).xyzw;
					}
					else
					{
						r6.xyzw = (float4)1.0;
					}
					r1.w = saturate(dot(r6.xyzw, unity_OcclusionMaskSelector.xyzw));
					r2.w = dot(r5.xyz, r5.xyz);
					r5.xyzw = _LightTexture0.Sample(sampler_LightTexture0, r2.ww).xyzw;
					r1.w = r1.w * r5.x;
					r5.xyz = r1.www * _LightColor0.xyz;
					r1.w = dot(v2.xyz, v2.xyz);
					r1.w = rsqrt(r1.w);
					r6.xyz = r1.www * v2.xyz;
					r3.xyz = r3.xyz * v4.xyz + (float3)-0.04;
					r3.xyz = _Metallic.xxx * r3.xyz + (float3)0.04;
					r1.w = -_Metallic.x * 0.96 + 0.96;
					r4.xyz = r1.www * r4.xyz;
					r1.w = -_Glossiness.x + 1.0;
					r0.xyz = r0.xyz * r0.www + r2.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = max(r0.w, 0.001);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					r0.w = dot(r6.xyz, r2.xyz);
					r2.x = saturate(dot(r6.xyz, r1.xyz));
					r2.y = saturate(dot(r6.xyz, r0.xyz));
					r0.x = saturate(dot(r1.xyz, r0.xyz));
					r0.y = r0.x * r0.x;
					r0.y = dot(r0.yy, r1.ww);
					r0.y = r0.y + -0.5;
					r0.z = -r2.x + 1.0;
					r1.x = r0.z * r0.z;
					r1.x = r1.x * r1.x;
					r0.z = r0.z * r1.x;
					r0.z = r0.y * r0.z + 1.0;
					r1.x = -abs(r0.w) + 1.0;
					r1.y = r1.x * r1.x;
					r1.y = r1.y * r1.y;
					r1.x = r1.x * r1.y;
					r0.y = r0.y * r1.x + 1.0;
					r0.y = r0.y * r0.z;
					r0.z = r1.w * r1.w;
					r0.z = max(r0.z, 0.002);
					r1.x = -r0.z + 1.0;
					r1.y = abs(r0.w) * r1.x + r0.z;
					r1.x = r2.x * r1.x + r0.z;
					r0.w = abs(r0.w) * r1.x;
					r0.w = r2.x * r1.y + r0.w;
					r0.w = r0.w + 1e-05;
					r0.w = 0.5 / r0.w;
					r0.z = r0.z * r0.z;
					r1.x = r2.y * r0.z + -r2.y;
					r1.x = r1.x * r2.y + 1.0;
					r0.z = r0.z * 0.31830987;
					r1.x = r1.x * r1.x + 1e-07;
					r0.z = r0.z / r1.x;
					r0.z = r0.z * r0.w;
					r0.z = r0.z * 3.1415927;
					r0.yz = r2.xx * r0.yz;
					r0.z = max(r0.z, 0);
					r0.w = dot(r3.xyz, r3.xyz);
					r0.w = asfloat((uint)((r0.w) != (0)) * 0xffffffffu);
					r0.w = asfloat(asuint(r0.w) & 0x3f800000u);
					r0.z = r0.w * r0.z;
					r1.xyz = r0.yyy * r5.xyz;
					r0.yzw = r5.xyz * r0.zzz;
					r0.x = -r0.x + 1.0;
					r1.w = r0.x * r0.x;
					r1.w = r1.w * r1.w;
					r0.x = r0.x * r1.w;
					r2.xyz = -r3.xyz + (float3)1.0;
					r2.xyz = r2.xyz * r0.xxx + r3.xyz;
					r0.xyz = r0.yzw * r2.xyz;
					o0.xyz = r4.xyz * r1.xyz + r0.xyz;
					o0.w = 1.0;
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
					float4 v5 = 0;
					float4 v6 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xy = i.TEXCOORD0;
					v2.xyz = i.TEXCOORD1;
					v3.xyz = i.TEXCOORD2;
					v4.xyzw = i.COLOR0;
					v5.xyz = i.TEXCOORD3;
					v6.xyzw = i.TEXCOORD4;
					o0 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0;
					r0.xyz = -v3.xyz + _WorldSpaceLightPos0.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r1.xyz = r0.www * r0.xyz;
					r2.xyz = -v3.xyz + _WorldSpaceCameraPos.xyz;
					r1.w = dot(r2.xyz, r2.xyz);
					r1.w = rsqrt(r1.w);
					r2.xyz = r1.www * r2.xyz;
					r3.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
					r3.xyz = r3.xyz * _Color.xyz;
					r4.xyz = r3.xyz * v4.xyz;
					r5.xyz = v3.yyy * transpose(unity_WorldToLight)[1].xyz;
					r5.xyz = transpose(unity_WorldToLight)[0].xyz * v3.xxx + r5.xyz;
					r5.xyz = transpose(unity_WorldToLight)[2].xyz * v3.zzz + r5.xyz;
					r5.xyz = r5.xyz + transpose(unity_WorldToLight)[3].xyz;
					r1.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r1.w) != 0u)
					{
						r1.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r6.xyz = v3.yyy * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r6.xyz = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v3.xxx + r6.xyz;
						r6.xyz = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v3.zzz + r6.xyz;
						r6.xyz = r6.xyz + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r6.xyz = (asuint(r1.www) != 0u) ? r6.xyz : v3.xyz;
						r6.xyz = r6.xyz + -unity_ProbeVolumeMin.xyz;
						r6.yzw = r6.xyz * unity_ProbeVolumeSizeInv.xyz;
						r1.w = r6.y * 0.25 + 0.75;
						r2.w = unity_ProbeVolumeParams.z * 0.5 + 0.75;
						r6.x = max(r1.w, r2.w);
						r6.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r6.xzw).xyzw;
					}
					else
					{
						r6.xyzw = (float4)1.0;
					}
					r1.w = saturate(dot(r6.xyzw, unity_OcclusionMaskSelector.xyzw));
					r2.w = dot(r5.xyz, r5.xyz);
					r6.xyzw = _LightTextureB0.Sample(sampler_LightTextureB0, r2.ww).xyzw;
					r5.xyzw = _LightTexture0.Sample(sampler_LightTexture0, r5.xyz).xyzw;
					r2.w = r5.w * r6.x;
					r1.w = r1.w * r2.w;
					r5.xyz = r1.www * _LightColor0.xyz;
					r1.w = dot(v2.xyz, v2.xyz);
					r1.w = rsqrt(r1.w);
					r6.xyz = r1.www * v2.xyz;
					r3.xyz = r3.xyz * v4.xyz + (float3)-0.04;
					r3.xyz = _Metallic.xxx * r3.xyz + (float3)0.04;
					r1.w = -_Metallic.x * 0.96 + 0.96;
					r4.xyz = r1.www * r4.xyz;
					r1.w = -_Glossiness.x + 1.0;
					r0.xyz = r0.xyz * r0.www + r2.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = max(r0.w, 0.001);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					r0.w = dot(r6.xyz, r2.xyz);
					r2.x = saturate(dot(r6.xyz, r1.xyz));
					r2.y = saturate(dot(r6.xyz, r0.xyz));
					r0.x = saturate(dot(r1.xyz, r0.xyz));
					r0.y = r0.x * r0.x;
					r0.y = dot(r0.yy, r1.ww);
					r0.y = r0.y + -0.5;
					r0.z = -r2.x + 1.0;
					r1.x = r0.z * r0.z;
					r1.x = r1.x * r1.x;
					r0.z = r0.z * r1.x;
					r0.z = r0.y * r0.z + 1.0;
					r1.x = -abs(r0.w) + 1.0;
					r1.y = r1.x * r1.x;
					r1.y = r1.y * r1.y;
					r1.x = r1.x * r1.y;
					r0.y = r0.y * r1.x + 1.0;
					r0.y = r0.y * r0.z;
					r0.z = r1.w * r1.w;
					r0.z = max(r0.z, 0.002);
					r1.x = -r0.z + 1.0;
					r1.y = abs(r0.w) * r1.x + r0.z;
					r1.x = r2.x * r1.x + r0.z;
					r0.w = abs(r0.w) * r1.x;
					r0.w = r2.x * r1.y + r0.w;
					r0.w = r0.w + 1e-05;
					r0.w = 0.5 / r0.w;
					r0.z = r0.z * r0.z;
					r1.x = r2.y * r0.z + -r2.y;
					r1.x = r1.x * r2.y + 1.0;
					r0.z = r0.z * 0.31830987;
					r1.x = r1.x * r1.x + 1e-07;
					r0.z = r0.z / r1.x;
					r0.z = r0.z * r0.w;
					r0.z = r0.z * 3.1415927;
					r0.yz = r2.xx * r0.yz;
					r0.z = max(r0.z, 0);
					r0.w = dot(r3.xyz, r3.xyz);
					r0.w = asfloat((uint)((r0.w) != (0)) * 0xffffffffu);
					r0.w = asfloat(asuint(r0.w) & 0x3f800000u);
					r0.z = r0.w * r0.z;
					r1.xyz = r0.yyy * r5.xyz;
					r0.yzw = r5.xyz * r0.zzz;
					r0.x = -r0.x + 1.0;
					r1.w = r0.x * r0.x;
					r1.w = r1.w * r1.w;
					r0.x = r0.x * r1.w;
					r2.xyz = -r3.xyz + (float3)1.0;
					r2.xyz = r2.xyz * r0.xxx + r3.xyz;
					r0.xyz = r0.yzw * r2.xyz;
					o0.xyz = r4.xyz * r1.xyz + r0.xyz;
					o0.w = 1.0;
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
					float4 v5 = 0;
					float4 v6 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xy = i.TEXCOORD0;
					v2.xyz = i.TEXCOORD1;
					v3.xyz = i.TEXCOORD2;
					v4.xyzw = i.COLOR0;
					v5.xyzw = i.TEXCOORD3;
					v6.xyzw = i.TEXCOORD4;
					o0 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0;
					r0.xyz = -v3.xyz + _WorldSpaceLightPos0.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r1.xyz = r0.www * r0.xyz;
					r2.xyz = -v3.xyz + _WorldSpaceCameraPos.xyz;
					r1.w = dot(r2.xyz, r2.xyz);
					r1.w = rsqrt(r1.w);
					r2.xyz = r1.www * r2.xyz;
					r3.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
					r3.xyz = r3.xyz * _Color.xyz;
					r4.xyz = r3.xyz * v4.xyz;
					r5.xyzw = v3.yyyy * transpose(unity_WorldToLight)[1].xyzw;
					r5.xyzw = transpose(unity_WorldToLight)[0].xyzw * v3.xxxx + r5.xyzw;
					r5.xyzw = transpose(unity_WorldToLight)[2].xyzw * v3.zzzz + r5.xyzw;
					r5.xyzw = r5.xyzw + transpose(unity_WorldToLight)[3].xyzw;
					r1.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r1.w) != 0u)
					{
						r1.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r6.xyz = v3.yyy * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r6.xyz = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v3.xxx + r6.xyz;
						r6.xyz = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v3.zzz + r6.xyz;
						r6.xyz = r6.xyz + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r6.xyz = (asuint(r1.www) != 0u) ? r6.xyz : v3.xyz;
						r6.xyz = r6.xyz + -unity_ProbeVolumeMin.xyz;
						r6.yzw = r6.xyz * unity_ProbeVolumeSizeInv.xyz;
						r1.w = r6.y * 0.25 + 0.75;
						r2.w = unity_ProbeVolumeParams.z * 0.5 + 0.75;
						r6.x = max(r1.w, r2.w);
						r6.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r6.xzw).xyzw;
					}
					else
					{
						r6.xyzw = (float4)1.0;
					}
					r1.w = saturate(dot(r6.xyzw, unity_OcclusionMaskSelector.xyzw));
					r2.w = asfloat((uint)((0) < (r5.z)) * 0xffffffffu);
					r2.w = asfloat(asuint(r2.w) & 0x3f800000u);
					r6.xy = r5.xy / r5.ww;
					r6.xy = r6.xy + (float2)0.5;
					r6.xyzw = _LightTexture0.Sample(sampler_LightTexture0, r6.xy).xyzw;
					r2.w = r2.w * r6.w;
					r3.w = dot(r5.xyz, r5.xyz);
					r5.xyzw = _LightTextureB0.Sample(sampler_LightTextureB0, r3.ww).xyzw;
					r2.w = r2.w * r5.x;
					r1.w = r1.w * r2.w;
					r5.xyz = r1.www * _LightColor0.xyz;
					r1.w = dot(v2.xyz, v2.xyz);
					r1.w = rsqrt(r1.w);
					r6.xyz = r1.www * v2.xyz;
					r3.xyz = r3.xyz * v4.xyz + (float3)-0.04;
					r3.xyz = _Metallic.xxx * r3.xyz + (float3)0.04;
					r1.w = -_Metallic.x * 0.96 + 0.96;
					r4.xyz = r1.www * r4.xyz;
					r1.w = -_Glossiness.x + 1.0;
					r0.xyz = r0.xyz * r0.www + r2.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = max(r0.w, 0.001);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					r0.w = dot(r6.xyz, r2.xyz);
					r2.x = saturate(dot(r6.xyz, r1.xyz));
					r2.y = saturate(dot(r6.xyz, r0.xyz));
					r0.x = saturate(dot(r1.xyz, r0.xyz));
					r0.y = r0.x * r0.x;
					r0.y = dot(r0.yy, r1.ww);
					r0.y = r0.y + -0.5;
					r0.z = -r2.x + 1.0;
					r1.x = r0.z * r0.z;
					r1.x = r1.x * r1.x;
					r0.z = r0.z * r1.x;
					r0.z = r0.y * r0.z + 1.0;
					r1.x = -abs(r0.w) + 1.0;
					r1.y = r1.x * r1.x;
					r1.y = r1.y * r1.y;
					r1.x = r1.x * r1.y;
					r0.y = r0.y * r1.x + 1.0;
					r0.y = r0.y * r0.z;
					r0.z = r1.w * r1.w;
					r0.z = max(r0.z, 0.002);
					r1.x = -r0.z + 1.0;
					r1.y = abs(r0.w) * r1.x + r0.z;
					r1.x = r2.x * r1.x + r0.z;
					r0.w = abs(r0.w) * r1.x;
					r0.w = r2.x * r1.y + r0.w;
					r0.w = r0.w + 1e-05;
					r0.w = 0.5 / r0.w;
					r0.z = r0.z * r0.z;
					r1.x = r2.y * r0.z + -r2.y;
					r1.x = r1.x * r2.y + 1.0;
					r0.z = r0.z * 0.31830987;
					r1.x = r1.x * r1.x + 1e-07;
					r0.z = r0.z / r1.x;
					r0.z = r0.z * r0.w;
					r0.z = r0.z * 3.1415927;
					r0.yz = r2.xx * r0.yz;
					r0.z = max(r0.z, 0);
					r0.w = dot(r3.xyz, r3.xyz);
					r0.w = asfloat((uint)((r0.w) != (0)) * 0xffffffffu);
					r0.w = asfloat(asuint(r0.w) & 0x3f800000u);
					r0.z = r0.w * r0.z;
					r1.xyz = r0.yyy * r5.xyz;
					r0.yzw = r5.xyz * r0.zzz;
					r0.x = -r0.x + 1.0;
					r1.w = r0.x * r0.x;
					r1.w = r1.w * r1.w;
					r0.x = r0.x * r1.w;
					r2.xyz = -r3.xyz + (float3)1.0;
					r2.xyz = r2.xyz * r0.xxx + r3.xyz;
					r0.xyz = r0.yzw * r2.xyz;
					o0.xyz = r4.xyz * r1.xyz + r0.xyz;
					o0.w = 1.0;
			}
			#endif
			ENDCG
		}
		Pass
		{
			Name "DEFERRED"
			Tags { "LightMode"="Deferred" }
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

			float4 _MainTex_ST;
			Texture2D _MainTex; SamplerState sampler_MainTex;
			float4 _Color;
			float _Metallic;
			float _Glossiness;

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
				float2 TEXCOORD0 : TEXCOORD0;
				float3 TEXCOORD1 : TEXCOORD1;
				float3 TEXCOORD2 : TEXCOORD2;
				float4 COLOR0 : COLOR0;
				float4 TEXCOORD4 : TEXCOORD4;
				float3 TEXCOORD5 : TEXCOORD5;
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
					float4 o6 = 0;
					float4 r0 = 0, r1 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r1.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					o3.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xyzw = r1.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[0].xyzw * r1.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[2].xyzw * r1.zzzz + r0.xyzw;
					o0.xyzw = transpose(unity_MatrixVP)[3].xyzw * r1.wwww + r0.xyzw;
					o1.xy = v3.xy * _MainTex_ST.xy + _MainTex_ST.zw;
					r0.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r0.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r0.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					o2.xyz = r0.xyz;
					o4.xyzw = v7.xyzw;
					o5.xyzw = (float4)0;
					r0.w = r0.y * r0.y;
					r0.w = r0.x * r0.x + -r0.w;
					r1.xyzw = r0.yzzx * r0.xyzz;
					r0.x = dot(unity_SHBr.xyzw, r1.xyzw);
					r0.y = dot(unity_SHBg.xyzw, r1.xyzw);
					r0.z = dot(unity_SHBb.xyzw, r1.xyzw);
					o6.xyz = unity_SHC.xyz * r0.www + r0.xyz;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xy;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD2 = o3.xyz;
					o.COLOR0 = o4.xyzw;
					o.TEXCOORD4 = o5.xyzw;
					o.TEXCOORD5 = o6.xyz;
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
				float2 TEXCOORD0 : TEXCOORD0;
				float3 TEXCOORD1 : TEXCOORD1;
				float3 TEXCOORD2 : TEXCOORD2;
				float4 COLOR0 : COLOR0;
				float4 TEXCOORD4 : TEXCOORD4;
				float3 TEXCOORD5 : TEXCOORD5;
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
					float4 o6 = 0;
					float4 r0 = 0, r1 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r1.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					o3.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xyzw = r1.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[0].xyzw * r1.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[2].xyzw * r1.zzzz + r0.xyzw;
					o0.xyzw = transpose(unity_MatrixVP)[3].xyzw * r1.wwww + r0.xyzw;
					o1.xy = v3.xy * _MainTex_ST.xy + _MainTex_ST.zw;
					r0.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r0.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r0.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					o2.xyz = r0.xyz;
					o4.xyzw = v7.xyzw;
					o5.xyzw = (float4)0;
					r0.w = r0.y * r0.y;
					r0.w = r0.x * r0.x + -r0.w;
					r1.xyzw = r0.yzzx * r0.xyzz;
					r0.x = dot(unity_SHBr.xyzw, r1.xyzw);
					r0.y = dot(unity_SHBg.xyzw, r1.xyzw);
					r0.z = dot(unity_SHBb.xyzw, r1.xyzw);
					o6.xyz = unity_SHC.xyz * r0.www + r0.xyz;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xy;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD2 = o3.xyz;
					o.COLOR0 = o4.xyzw;
					o.TEXCOORD4 = o5.xyzw;
					o.TEXCOORD5 = o6.xyz;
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
				float2 TEXCOORD0 : TEXCOORD0;
				float3 TEXCOORD1 : TEXCOORD1;
				float3 TEXCOORD2 : TEXCOORD2;
				float4 COLOR0 : COLOR0;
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
					float4 o5 = 0;
					float4 r0 = 0, r1 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r1.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					o3.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xyzw = r1.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[0].xyzw * r1.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[2].xyzw * r1.zzzz + r0.xyzw;
					o0.xyzw = transpose(unity_MatrixVP)[3].xyzw * r1.wwww + r0.xyzw;
					o1.xy = v3.xy * _MainTex_ST.xy + _MainTex_ST.zw;
					r0.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r0.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r0.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					o2.xyz = r0.www * r0.xyz;
					o4.xyzw = v7.xyzw;
					o5.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xy;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD2 = o3.xyz;
					o.COLOR0 = o4.xyzw;
					o.TEXCOORD4 = o5.xyzw;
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
				float2 TEXCOORD0 : TEXCOORD0;
				float3 TEXCOORD1 : TEXCOORD1;
				float3 TEXCOORD2 : TEXCOORD2;
				float4 COLOR0 : COLOR0;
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
					float4 o5 = 0;
					float4 r0 = 0, r1 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r1.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					o3.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xyzw = r1.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[0].xyzw * r1.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[2].xyzw * r1.zzzz + r0.xyzw;
					o0.xyzw = transpose(unity_MatrixVP)[3].xyzw * r1.wwww + r0.xyzw;
					o1.xy = v3.xy * _MainTex_ST.xy + _MainTex_ST.zw;
					r0.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r0.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r0.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					o2.xyz = r0.www * r0.xyz;
					o4.xyzw = v7.xyzw;
					o5.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xy;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD2 = o3.xyz;
					o.COLOR0 = o4.xyzw;
					o.TEXCOORD4 = o5.xyzw;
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
					float4 v5 = 0;
					float4 v6 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xy = i.TEXCOORD0;
					v2.xyz = i.TEXCOORD1;
					v3.xyz = i.TEXCOORD2;
					v4.xyzw = i.COLOR0;
					v5.xyzw = i.TEXCOORD4;
					v6.xyz = i.TEXCOORD5;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0;
					r0.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
					r0.xyz = r0.xyz * _Color.xyz;
					r1.xyz = r0.xyz * v4.xyz;
					r0.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r0.w) != 0u)
					{
						r0.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r2.xyz = v3.yyy * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r2.xyz = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v3.xxx + r2.xyz;
						r2.xyz = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v3.zzz + r2.xyz;
						r2.xyz = r2.xyz + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r2.xyz = (asuint(r0.www) != 0u) ? r2.xyz : v3.xyz;
						r2.xyz = r2.xyz + -unity_ProbeVolumeMin.xyz;
						r2.yzw = r2.xyz * unity_ProbeVolumeSizeInv.xyz;
						r0.w = r2.y * 0.25;
						r1.w = unity_ProbeVolumeParams.z * 0.5;
						r2.y = -unity_ProbeVolumeParams.z * 0.5 + 0.25;
						r0.w = max(r0.w, r1.w);
						r2.x = min(r2.y, r0.w);
						r3.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.xzw).xyzw;
						r4.xyz = r2.xzw + float3(0.25, 0, 0);
						r4.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r4.xyz).xyzw;
						r2.xyz = r2.xzw + float3(0.5, 0, 0);
						r2.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.xyz).xyzw;
						r5.xyz = v2.xyz;
						r5.w = 1.0;
						r3.x = dot(r3.xyzw, r5.xyzw);
						r3.y = dot(r4.xyzw, r5.xyzw);
						r3.z = dot(r2.xyzw, r5.xyzw);
					}
					else
					{
						r2.xyz = v2.xyz;
						r2.w = 1.0;
						r3.x = dot(unity_SHAr.xyzw, r2.xyzw);
						r3.y = dot(unity_SHAg.xyzw, r2.xyzw);
						r3.z = dot(unity_SHAb.xyzw, r2.xyzw);
					}
					r2.xyz = r3.xyz + v6.xyz;
					r2.xyz = max(r2.xyz, (float3)0);
					r0.xyz = r0.xyz * v4.xyz + (float3)-0.04;
					o1.xyz = _Metallic.xxx * r0.xyz + (float3)0.04;
					r0.x = -_Metallic.x * 0.96 + 0.96;
					r0.xyz = r0.xxx * r1.xyz;
					o3.xyz = r2.xyz * r0.xyz;
					o0.xyz = r0.xyz;
					o0.w = 1.0;
					o1.w = _Glossiness.x;
					o2.xyz = v2.xyz * (float3)0.5 + (float3)0.5;
					o2.w = 1.0;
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
					float4 v5 = 0;
					float4 v6 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xy = i.TEXCOORD0;
					v2.xyz = i.TEXCOORD1;
					v3.xyz = i.TEXCOORD2;
					v4.xyzw = i.COLOR0;
					v5.xyzw = i.TEXCOORD4;
					v6.xyz = i.TEXCOORD5;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0;
					r0.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
					r0.xyz = r0.xyz * _Color.xyz;
					r1.xyz = r0.xyz * v4.xyz;
					r0.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r0.w) != 0u)
					{
						r0.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r2.xyz = v3.yyy * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r2.xyz = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v3.xxx + r2.xyz;
						r2.xyz = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v3.zzz + r2.xyz;
						r2.xyz = r2.xyz + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r2.xyz = (asuint(r0.www) != 0u) ? r2.xyz : v3.xyz;
						r2.xyz = r2.xyz + -unity_ProbeVolumeMin.xyz;
						r2.yzw = r2.xyz * unity_ProbeVolumeSizeInv.xyz;
						r0.w = r2.y * 0.25;
						r1.w = unity_ProbeVolumeParams.z * 0.5;
						r2.y = -unity_ProbeVolumeParams.z * 0.5 + 0.25;
						r0.w = max(r0.w, r1.w);
						r2.x = min(r2.y, r0.w);
						r3.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.xzw).xyzw;
						r4.xyz = r2.xzw + float3(0.25, 0, 0);
						r4.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r4.xyz).xyzw;
						r2.xyz = r2.xzw + float3(0.5, 0, 0);
						r2.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.xyz).xyzw;
						r5.xyz = v2.xyz;
						r5.w = 1.0;
						r3.x = dot(r3.xyzw, r5.xyzw);
						r3.y = dot(r4.xyzw, r5.xyzw);
						r3.z = dot(r2.xyzw, r5.xyzw);
					}
					else
					{
						r2.xyz = v2.xyz;
						r2.w = 1.0;
						r3.x = dot(unity_SHAr.xyzw, r2.xyzw);
						r3.y = dot(unity_SHAg.xyzw, r2.xyzw);
						r3.z = dot(unity_SHAb.xyzw, r2.xyzw);
					}
					r2.xyz = r3.xyz + v6.xyz;
					r2.xyz = max(r2.xyz, (float3)0);
					r0.xyz = r0.xyz * v4.xyz + (float3)-0.04;
					o1.xyz = _Metallic.xxx * r0.xyz + (float3)0.04;
					r0.x = -_Metallic.x * 0.96 + 0.96;
					r0.xyz = r0.xxx * r1.xyz;
					r1.xyz = r2.xyz * r0.xyz;
					o3.xyz = exp2(-r1.xyz);
					o0.xyz = r0.xyz;
					o0.w = 1.0;
					o1.w = _Glossiness.x;
					o2.xyz = v2.xyz * (float3)0.5 + (float3)0.5;
					o2.w = 1.0;
					o3.w = 1.0;
			}
			#elif defined(UNITY_HDR_ON)
			void frag(v2f i, out float4 o0 : SV_Target0, out float4 o1 : SV_Target1, out float4 o2 : SV_Target2, out float4 o3 : SV_Target3)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					float4 v2 = 0;
					float4 v3 = 0;
					float4 v4 = 0;
					float4 v5 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xy = i.TEXCOORD0;
					v2.xyz = i.TEXCOORD1;
					v3.xyz = i.TEXCOORD2;
					v4.xyzw = i.COLOR0;
					v5.xyzw = i.TEXCOORD4;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0;
					r0.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
					r0.xyz = r0.xyz * _Color.xyz;
					r1.xyz = r0.xyz * v4.xyz;
					r0.xyz = r0.xyz * v4.xyz + (float3)-0.04;
					o1.xyz = _Metallic.xxx * r0.xyz + (float3)0.04;
					r0.x = -_Metallic.x * 0.96 + 0.96;
					o0.xyz = r0.xxx * r1.xyz;
					o0.w = 1.0;
					o1.w = _Glossiness.x;
					o2.xyz = v2.xyz * (float3)0.5 + (float3)0.5;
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
					float4 v4 = 0;
					float4 v5 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xy = i.TEXCOORD0;
					v2.xyz = i.TEXCOORD1;
					v3.xyz = i.TEXCOORD2;
					v4.xyzw = i.COLOR0;
					v5.xyzw = i.TEXCOORD4;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0;
					r0.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
					r0.xyz = r0.xyz * _Color.xyz;
					r1.xyz = r0.xyz * v4.xyz;
					r0.xyz = r0.xyz * v4.xyz + (float3)-0.04;
					o1.xyz = _Metallic.xxx * r0.xyz + (float3)0.04;
					r0.x = -_Metallic.x * 0.96 + 0.96;
					o0.xyz = r0.xxx * r1.xyz;
					o0.w = 1.0;
					o1.w = _Glossiness.x;
					o2.xyz = v2.xyz * (float3)0.5 + (float3)0.5;
					o2.w = 1.0;
					o3.xyzw = (float4)1.0;
			}
			#endif
			ENDCG
		}
	}
	Fallback "Diffuse"
}
