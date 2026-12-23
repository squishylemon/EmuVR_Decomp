// Reconstructed from the original D3D11 bytecode in the Unity 2018 build of the game.
Shader "EmuVR/Quick Led"
{
	Properties
	{
		_MainTex ("Decal", 2D) = "white" {}
	}
	SubShader
	{
		Tags { "QUEUE"="AlphaTest" "RenderType"="Opaque" }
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
			float4 _LightColor0;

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
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0, r7 = 0, r8 = 0, r9 = 0, r10 = 0;
					r0.xyz = -v3.xyz + _WorldSpaceCameraPos.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r1.xyz = r0.www * r0.xyz;
					r2.xy = asfloat((uint2)((v1.xy) >= (-v1.xy)) * 0xffffffffu);
					r2.zw = frac(abs(v1.xy));
					r2.xy = (asuint(r2.xy) != 0u) ? r2.zw : -r2.zw;
					r2.xyzw = _MainTex.Sample(sampler_MainTex, r2.xy).xyzw;
					r2.xyzw = r2.xyzw + (float4)-0.5;
					r2.xyzw = asfloat((uint4)((r2.xyzw) < ((float4)0)) * 0xffffffffu);
					r2.xy = asfloat(asuint(r2.zw) | asuint(r2.xy));
					r1.w = asfloat(asuint(r2.y) | asuint(r2.x));
					if (asuint(r1.w) != 0u) discard;
					r2.xyz = v4.www * v4.xyz;
					r3.x = transpose(unity_MatrixV)[0].z;
					r3.y = transpose(unity_MatrixV)[1].z;
					r3.z = transpose(unity_MatrixV)[2].z;
					r1.w = dot(r0.xyz, r3.xyz);
					r3.xyz = v3.xyz + -unity_ShadowFadeCenterAndType.xyz;
					r2.w = dot(r3.xyz, r3.xyz);
					r2.w = sqrt(r2.w);
					r2.w = -r1.w + r2.w;
					r1.w = unity_ShadowFadeCenterAndType.w * r2.w + r1.w;
					r1.w = saturate(r1.w * _LightShadowData.z + _LightShadowData.w);
					r2.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r2.w) != 0u)
					{
						r2.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r3.xyz = v3.yyy * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r3.xyz = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v3.xxx + r3.xyz;
						r3.xyz = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v3.zzz + r3.xyz;
						r3.xyz = r3.xyz + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r3.xyz = (asuint(r2.www) != 0u) ? r3.xyz : v3.xyz;
						r3.xyz = r3.xyz + -unity_ProbeVolumeMin.xyz;
						r3.yzw = r3.xyz * unity_ProbeVolumeSizeInv.xyz;
						r2.w = r3.y * 0.25 + 0.75;
						r3.y = unity_ProbeVolumeParams.z * 0.5 + 0.75;
						r3.x = max(r2.w, r3.y);
						r3.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r3.xzw).xyzw;
					}
					else
					{
						r3.xyzw = (float4)1.0;
					}
					r2.w = saturate(dot(r3.xyzw, unity_OcclusionMaskSelector.xyzw));
					r3.xy = v6.xy / v6.ww;
					r3.xyzw = _ShadowMapTexture.Sample(sampler_ShadowMapTexture, r3.xy).xyzw;
					r2.w = r2.w + -r3.x;
					r1.w = r1.w * r2.w + r3.x;
					r2.w = dot(-r1.xyz, v2.xyz);
					r2.w = r2.w + r2.w;
					r3.xyz = v2.xyz * -r2.www + -r1.xyz;
					r4.xyz = r1.www * _LightColor0.xyz;
					r1.w = asfloat((uint)((0) < (unity_SpecCube0_ProbePosition.w)) * 0xffffffffu);
					if (asuint(r1.w) != 0u)
					{
						r1.w = dot(r3.xyz, r3.xyz);
						r1.w = rsqrt(r1.w);
						r5.xyz = r1.www * r3.xyz;
						r6.xyz = -v3.xyz + unity_SpecCube0_BoxMax.xyz;
						r6.xyz = r6.xyz / r5.xyz;
						r7.xyz = -v3.xyz + unity_SpecCube0_BoxMin.xyz;
						r7.xyz = r7.xyz / r5.xyz;
						r8.xyz = asfloat((uint3)(((float3)0) < (r5.xyz)) * 0xffffffffu);
						r6.xyz = (asuint(r8.xyz) != 0u) ? r6.xyz : r7.xyz;
						r1.w = min(r6.y, r6.x);
						r1.w = min(r6.z, r1.w);
						r6.xyz = v3.xyz + -unity_SpecCube0_ProbePosition.xyz;
						r5.xyz = r5.xyz * r1.www + r6.xyz;
					}
					else
					{
						r5.xyz = r3.xyz;
					}
					r5.xyzw = unity_SpecCube0.SampleLevel(samplerunity_SpecCube0, r5.xyz, 6.0).xyzw;
					r1.w = r5.w + -1.0;
					r1.w = unity_SpecCube0_HDR.w * r1.w + 1.0;
					r1.w = log2(r1.w);
					r1.w = r1.w * unity_SpecCube0_HDR.y;
					r1.w = exp2(r1.w);
					r1.w = r1.w * unity_SpecCube0_HDR.x;
					r6.xyz = r5.xyz * r1.www;
					r2.w = asfloat((uint)((unity_SpecCube0_BoxMin.w) < (0.99999)) * 0xffffffffu);
					if (asuint(r2.w) != 0u)
					{
						r2.w = asfloat((uint)((0) < (unity_SpecCube1_ProbePosition.w)) * 0xffffffffu);
						if (asuint(r2.w) != 0u)
						{
							r2.w = dot(r3.xyz, r3.xyz);
							r2.w = rsqrt(r2.w);
							r7.xyz = r2.www * r3.xyz;
							r8.xyz = -v3.xyz + unity_SpecCube1_BoxMax.xyz;
							r8.xyz = r8.xyz / r7.xyz;
							r9.xyz = -v3.xyz + unity_SpecCube1_BoxMin.xyz;
							r9.xyz = r9.xyz / r7.xyz;
							r10.xyz = asfloat((uint3)(((float3)0) < (r7.xyz)) * 0xffffffffu);
							r8.xyz = (asuint(r10.xyz) != 0u) ? r8.xyz : r9.xyz;
							r2.w = min(r8.y, r8.x);
							r2.w = min(r8.z, r2.w);
							r8.xyz = v3.xyz + -unity_SpecCube1_ProbePosition.xyz;
							r3.xyz = r7.xyz * r2.www + r8.xyz;
						}
						r3.xyzw = unity_SpecCube1.SampleLevel(samplerunity_SpecCube0, r3.xyz, 6.0).xyzw;
						r2.w = r3.w + -1.0;
						r2.w = unity_SpecCube1_HDR.w * r2.w + 1.0;
						r2.w = log2(r2.w);
						r2.w = r2.w * unity_SpecCube1_HDR.y;
						r2.w = exp2(r2.w);
						r2.w = r2.w * unity_SpecCube1_HDR.x;
						r3.xyz = r3.xyz * r2.www;
						r5.xyz = r1.www * r5.xyz + -r3.xyz;
						r6.xyz = unity_SpecCube0_BoxMin.www * r5.xyz + r3.xyz;
					}
					r1.w = dot(v2.xyz, v2.xyz);
					r1.w = rsqrt(r1.w);
					r3.xyz = r1.www * v2.xyz;
					r0.xyz = r0.xyz * r0.www + _WorldSpaceLightPos0.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = max(r0.w, 0.001);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					r0.w = dot(r3.xyz, r1.xyz);
					r1.x = saturate(dot(r3.xyz, _WorldSpaceLightPos0.xyz));
					r0.x = saturate(dot(_WorldSpaceLightPos0.xyz, r0.xyz));
					r0.y = abs(r0.w) + r1.x;
					r0.y = r0.y + 1e-05;
					r0.y = 0.5 / r0.y;
					r0.y = r0.y * 0.9999999;
					r0.y = r1.x * r0.y;
					r1.xyz = r4.xyz * r0.yyy;
					r0.x = -r0.x + 1.0;
					r0.y = r0.x * r0.x;
					r0.y = r0.y * r0.y;
					r0.x = r0.x * r0.y;
					r0.x = r0.x * 0.96 + 0.04;
					r3.xyz = r6.xyz * (float3)0.5;
					r0.y = -abs(r0.w) + 1.0;
					r0.z = r0.y * r0.y;
					r0.z = r0.z * r0.z;
					r0.y = r0.y * r0.z;
					r0.y = r0.y * 2.2351742e-08 + 0.04;
					r0.yzw = r0.yyy * r3.xyz;
					r0.xyz = r1.xyz * r0.xxx + r0.yzw;
					r0.xyz = r2.xyz * (float3)3.0 + r0.xyz;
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
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0, r7 = 0, r8 = 0, r9 = 0, r10 = 0;
					r0.xyz = -v3.xyz + _WorldSpaceCameraPos.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r1.xyz = r0.www * r0.xyz;
					r2.xy = asfloat((uint2)((v1.xy) >= (-v1.xy)) * 0xffffffffu);
					r2.zw = frac(abs(v1.xy));
					r2.xy = (asuint(r2.xy) != 0u) ? r2.zw : -r2.zw;
					r2.xyzw = _MainTex.Sample(sampler_MainTex, r2.xy).xyzw;
					r2.xyzw = r2.xyzw + (float4)-0.5;
					r2.xyzw = asfloat((uint4)((r2.xyzw) < ((float4)0)) * 0xffffffffu);
					r2.xy = asfloat(asuint(r2.zw) | asuint(r2.xy));
					r1.w = asfloat(asuint(r2.y) | asuint(r2.x));
					if (asuint(r1.w) != 0u) discard;
					r2.xyz = v4.www * v4.xyz;
					r1.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r1.w) != 0u)
					{
						r1.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r3.xyz = v3.yyy * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r3.xyz = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v3.xxx + r3.xyz;
						r3.xyz = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v3.zzz + r3.xyz;
						r3.xyz = r3.xyz + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r3.xyz = (asuint(r1.www) != 0u) ? r3.xyz : v3.xyz;
						r3.xyz = r3.xyz + -unity_ProbeVolumeMin.xyz;
						r3.yzw = r3.xyz * unity_ProbeVolumeSizeInv.xyz;
						r1.w = r3.y * 0.25 + 0.75;
						r2.w = unity_ProbeVolumeParams.z * 0.5 + 0.75;
						r3.x = max(r1.w, r2.w);
						r3.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r3.xzw).xyzw;
					}
					else
					{
						r3.xyzw = (float4)1.0;
					}
					r1.w = saturate(dot(r3.xyzw, unity_OcclusionMaskSelector.xyzw));
					r2.w = dot(-r1.xyz, v2.xyz);
					r2.w = r2.w + r2.w;
					r3.xyz = v2.xyz * -r2.www + -r1.xyz;
					r4.xyz = r1.www * _LightColor0.xyz;
					r1.w = asfloat((uint)((0) < (unity_SpecCube0_ProbePosition.w)) * 0xffffffffu);
					if (asuint(r1.w) != 0u)
					{
						r1.w = dot(r3.xyz, r3.xyz);
						r1.w = rsqrt(r1.w);
						r5.xyz = r1.www * r3.xyz;
						r6.xyz = -v3.xyz + unity_SpecCube0_BoxMax.xyz;
						r6.xyz = r6.xyz / r5.xyz;
						r7.xyz = -v3.xyz + unity_SpecCube0_BoxMin.xyz;
						r7.xyz = r7.xyz / r5.xyz;
						r8.xyz = asfloat((uint3)(((float3)0) < (r5.xyz)) * 0xffffffffu);
						r6.xyz = (asuint(r8.xyz) != 0u) ? r6.xyz : r7.xyz;
						r1.w = min(r6.y, r6.x);
						r1.w = min(r6.z, r1.w);
						r6.xyz = v3.xyz + -unity_SpecCube0_ProbePosition.xyz;
						r5.xyz = r5.xyz * r1.www + r6.xyz;
					}
					else
					{
						r5.xyz = r3.xyz;
					}
					r5.xyzw = unity_SpecCube0.SampleLevel(samplerunity_SpecCube0, r5.xyz, 6.0).xyzw;
					r1.w = r5.w + -1.0;
					r1.w = unity_SpecCube0_HDR.w * r1.w + 1.0;
					r1.w = log2(r1.w);
					r1.w = r1.w * unity_SpecCube0_HDR.y;
					r1.w = exp2(r1.w);
					r1.w = r1.w * unity_SpecCube0_HDR.x;
					r6.xyz = r5.xyz * r1.www;
					r2.w = asfloat((uint)((unity_SpecCube0_BoxMin.w) < (0.99999)) * 0xffffffffu);
					if (asuint(r2.w) != 0u)
					{
						r2.w = asfloat((uint)((0) < (unity_SpecCube1_ProbePosition.w)) * 0xffffffffu);
						if (asuint(r2.w) != 0u)
						{
							r2.w = dot(r3.xyz, r3.xyz);
							r2.w = rsqrt(r2.w);
							r7.xyz = r2.www * r3.xyz;
							r8.xyz = -v3.xyz + unity_SpecCube1_BoxMax.xyz;
							r8.xyz = r8.xyz / r7.xyz;
							r9.xyz = -v3.xyz + unity_SpecCube1_BoxMin.xyz;
							r9.xyz = r9.xyz / r7.xyz;
							r10.xyz = asfloat((uint3)(((float3)0) < (r7.xyz)) * 0xffffffffu);
							r8.xyz = (asuint(r10.xyz) != 0u) ? r8.xyz : r9.xyz;
							r2.w = min(r8.y, r8.x);
							r2.w = min(r8.z, r2.w);
							r8.xyz = v3.xyz + -unity_SpecCube1_ProbePosition.xyz;
							r3.xyz = r7.xyz * r2.www + r8.xyz;
						}
						r3.xyzw = unity_SpecCube1.SampleLevel(samplerunity_SpecCube0, r3.xyz, 6.0).xyzw;
						r2.w = r3.w + -1.0;
						r2.w = unity_SpecCube1_HDR.w * r2.w + 1.0;
						r2.w = log2(r2.w);
						r2.w = r2.w * unity_SpecCube1_HDR.y;
						r2.w = exp2(r2.w);
						r2.w = r2.w * unity_SpecCube1_HDR.x;
						r3.xyz = r3.xyz * r2.www;
						r5.xyz = r1.www * r5.xyz + -r3.xyz;
						r6.xyz = unity_SpecCube0_BoxMin.www * r5.xyz + r3.xyz;
					}
					r1.w = dot(v2.xyz, v2.xyz);
					r1.w = rsqrt(r1.w);
					r3.xyz = r1.www * v2.xyz;
					r0.xyz = r0.xyz * r0.www + _WorldSpaceLightPos0.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = max(r0.w, 0.001);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					r0.w = dot(r3.xyz, r1.xyz);
					r1.x = saturate(dot(r3.xyz, _WorldSpaceLightPos0.xyz));
					r0.x = saturate(dot(_WorldSpaceLightPos0.xyz, r0.xyz));
					r0.y = abs(r0.w) + r1.x;
					r0.y = r0.y + 1e-05;
					r0.y = 0.5 / r0.y;
					r0.y = r0.y * 0.9999999;
					r0.y = r1.x * r0.y;
					r1.xyz = r4.xyz * r0.yyy;
					r0.x = -r0.x + 1.0;
					r0.y = r0.x * r0.x;
					r0.y = r0.y * r0.y;
					r0.x = r0.x * r0.y;
					r0.x = r0.x * 0.96 + 0.04;
					r3.xyz = r6.xyz * (float3)0.5;
					r0.y = -abs(r0.w) + 1.0;
					r0.z = r0.y * r0.y;
					r0.z = r0.z * r0.z;
					r0.y = r0.y * r0.z;
					r0.y = r0.y * 2.2351742e-08 + 0.04;
					r0.yzw = r0.yyy * r3.xyz;
					r0.xyz = r1.xyz * r0.xxx + r0.yzw;
					r0.xyz = r2.xyz * (float3)3.0 + r0.xyz;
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
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0, r7 = 0, r8 = 0, r9 = 0, r10 = 0;
					r0.xyz = -v3.xyz + _WorldSpaceCameraPos.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r1.xyz = r0.www * r0.xyz;
					r2.xy = asfloat((uint2)((v1.xy) >= (-v1.xy)) * 0xffffffffu);
					r2.zw = frac(abs(v1.xy));
					r2.xy = (asuint(r2.xy) != 0u) ? r2.zw : -r2.zw;
					r2.xyzw = _MainTex.Sample(sampler_MainTex, r2.xy).xyzw;
					r2.xyzw = r2.xyzw + (float4)-0.5;
					r2.xyzw = asfloat((uint4)((r2.xyzw) < ((float4)0)) * 0xffffffffu);
					r2.xy = asfloat(asuint(r2.zw) | asuint(r2.xy));
					r1.w = asfloat(asuint(r2.y) | asuint(r2.x));
					if (asuint(r1.w) != 0u) discard;
					r2.xyz = v4.www * v4.xyz;
					r3.x = transpose(unity_MatrixV)[0].z;
					r3.y = transpose(unity_MatrixV)[1].z;
					r3.z = transpose(unity_MatrixV)[2].z;
					r1.w = dot(r0.xyz, r3.xyz);
					r3.xyz = v3.xyz + -unity_ShadowFadeCenterAndType.xyz;
					r2.w = dot(r3.xyz, r3.xyz);
					r2.w = sqrt(r2.w);
					r2.w = -r1.w + r2.w;
					r1.w = unity_ShadowFadeCenterAndType.w * r2.w + r1.w;
					r1.w = saturate(r1.w * _LightShadowData.z + _LightShadowData.w);
					r2.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r2.w) != 0u)
					{
						r2.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r3.xyz = v3.yyy * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r3.xyz = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v3.xxx + r3.xyz;
						r3.xyz = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v3.zzz + r3.xyz;
						r3.xyz = r3.xyz + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r3.xyz = (asuint(r2.www) != 0u) ? r3.xyz : v3.xyz;
						r3.xyz = r3.xyz + -unity_ProbeVolumeMin.xyz;
						r3.yzw = r3.xyz * unity_ProbeVolumeSizeInv.xyz;
						r2.w = r3.y * 0.25 + 0.75;
						r3.y = unity_ProbeVolumeParams.z * 0.5 + 0.75;
						r3.x = max(r2.w, r3.y);
						r3.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r3.xzw).xyzw;
					}
					else
					{
						r3.xyzw = (float4)1.0;
					}
					r2.w = saturate(dot(r3.xyzw, unity_OcclusionMaskSelector.xyzw));
					r3.xy = v5.xy / v5.ww;
					r3.xyzw = _ShadowMapTexture.Sample(sampler_ShadowMapTexture, r3.xy).xyzw;
					r2.w = r2.w + -r3.x;
					r1.w = r1.w * r2.w + r3.x;
					r2.w = dot(-r1.xyz, v2.xyz);
					r2.w = r2.w + r2.w;
					r3.xyz = v2.xyz * -r2.www + -r1.xyz;
					r4.xyz = r1.www * _LightColor0.xyz;
					r1.w = asfloat((uint)((0) < (unity_SpecCube0_ProbePosition.w)) * 0xffffffffu);
					if (asuint(r1.w) != 0u)
					{
						r1.w = dot(r3.xyz, r3.xyz);
						r1.w = rsqrt(r1.w);
						r5.xyz = r1.www * r3.xyz;
						r6.xyz = -v3.xyz + unity_SpecCube0_BoxMax.xyz;
						r6.xyz = r6.xyz / r5.xyz;
						r7.xyz = -v3.xyz + unity_SpecCube0_BoxMin.xyz;
						r7.xyz = r7.xyz / r5.xyz;
						r8.xyz = asfloat((uint3)(((float3)0) < (r5.xyz)) * 0xffffffffu);
						r6.xyz = (asuint(r8.xyz) != 0u) ? r6.xyz : r7.xyz;
						r1.w = min(r6.y, r6.x);
						r1.w = min(r6.z, r1.w);
						r6.xyz = v3.xyz + -unity_SpecCube0_ProbePosition.xyz;
						r5.xyz = r5.xyz * r1.www + r6.xyz;
					}
					else
					{
						r5.xyz = r3.xyz;
					}
					r5.xyzw = unity_SpecCube0.SampleLevel(samplerunity_SpecCube0, r5.xyz, 6.0).xyzw;
					r1.w = r5.w + -1.0;
					r1.w = unity_SpecCube0_HDR.w * r1.w + 1.0;
					r1.w = log2(r1.w);
					r1.w = r1.w * unity_SpecCube0_HDR.y;
					r1.w = exp2(r1.w);
					r1.w = r1.w * unity_SpecCube0_HDR.x;
					r6.xyz = r5.xyz * r1.www;
					r2.w = asfloat((uint)((unity_SpecCube0_BoxMin.w) < (0.99999)) * 0xffffffffu);
					if (asuint(r2.w) != 0u)
					{
						r2.w = asfloat((uint)((0) < (unity_SpecCube1_ProbePosition.w)) * 0xffffffffu);
						if (asuint(r2.w) != 0u)
						{
							r2.w = dot(r3.xyz, r3.xyz);
							r2.w = rsqrt(r2.w);
							r7.xyz = r2.www * r3.xyz;
							r8.xyz = -v3.xyz + unity_SpecCube1_BoxMax.xyz;
							r8.xyz = r8.xyz / r7.xyz;
							r9.xyz = -v3.xyz + unity_SpecCube1_BoxMin.xyz;
							r9.xyz = r9.xyz / r7.xyz;
							r10.xyz = asfloat((uint3)(((float3)0) < (r7.xyz)) * 0xffffffffu);
							r8.xyz = (asuint(r10.xyz) != 0u) ? r8.xyz : r9.xyz;
							r2.w = min(r8.y, r8.x);
							r2.w = min(r8.z, r2.w);
							r8.xyz = v3.xyz + -unity_SpecCube1_ProbePosition.xyz;
							r3.xyz = r7.xyz * r2.www + r8.xyz;
						}
						r3.xyzw = unity_SpecCube1.SampleLevel(samplerunity_SpecCube0, r3.xyz, 6.0).xyzw;
						r2.w = r3.w + -1.0;
						r2.w = unity_SpecCube1_HDR.w * r2.w + 1.0;
						r2.w = log2(r2.w);
						r2.w = r2.w * unity_SpecCube1_HDR.y;
						r2.w = exp2(r2.w);
						r2.w = r2.w * unity_SpecCube1_HDR.x;
						r3.xyz = r3.xyz * r2.www;
						r5.xyz = r1.www * r5.xyz + -r3.xyz;
						r6.xyz = unity_SpecCube0_BoxMin.www * r5.xyz + r3.xyz;
					}
					r1.w = dot(v2.xyz, v2.xyz);
					r1.w = rsqrt(r1.w);
					r3.xyz = r1.www * v2.xyz;
					r0.xyz = r0.xyz * r0.www + _WorldSpaceLightPos0.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = max(r0.w, 0.001);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					r0.w = dot(r3.xyz, r1.xyz);
					r1.x = saturate(dot(r3.xyz, _WorldSpaceLightPos0.xyz));
					r0.x = saturate(dot(_WorldSpaceLightPos0.xyz, r0.xyz));
					r0.y = abs(r0.w) + r1.x;
					r0.y = r0.y + 1e-05;
					r0.y = 0.5 / r0.y;
					r0.y = r0.y * 0.9999999;
					r0.y = r1.x * r0.y;
					r1.xyz = r4.xyz * r0.yyy;
					r0.x = -r0.x + 1.0;
					r0.y = r0.x * r0.x;
					r0.y = r0.y * r0.y;
					r0.x = r0.x * r0.y;
					r0.x = r0.x * 0.96 + 0.04;
					r3.xyz = r6.xyz * (float3)0.5;
					r0.y = -abs(r0.w) + 1.0;
					r0.z = r0.y * r0.y;
					r0.z = r0.z * r0.z;
					r0.y = r0.y * r0.z;
					r0.y = r0.y * 2.2351742e-08 + 0.04;
					r0.yzw = r0.yyy * r3.xyz;
					r0.xyz = r1.xyz * r0.xxx + r0.yzw;
					r0.xyz = r2.xyz * (float3)3.0 + r0.xyz;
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
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0, r7 = 0, r8 = 0, r9 = 0, r10 = 0;
					r0.xyz = -v3.xyz + _WorldSpaceCameraPos.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r1.xyz = r0.www * r0.xyz;
					r2.xy = asfloat((uint2)((v1.xy) >= (-v1.xy)) * 0xffffffffu);
					r2.zw = frac(abs(v1.xy));
					r2.xy = (asuint(r2.xy) != 0u) ? r2.zw : -r2.zw;
					r2.xyzw = _MainTex.Sample(sampler_MainTex, r2.xy).xyzw;
					r2.xyzw = r2.xyzw + (float4)-0.5;
					r2.xyzw = asfloat((uint4)((r2.xyzw) < ((float4)0)) * 0xffffffffu);
					r2.xy = asfloat(asuint(r2.zw) | asuint(r2.xy));
					r1.w = asfloat(asuint(r2.y) | asuint(r2.x));
					if (asuint(r1.w) != 0u) discard;
					r2.xyz = v4.www * v4.xyz;
					r3.x = transpose(unity_MatrixV)[0].z;
					r3.y = transpose(unity_MatrixV)[1].z;
					r3.z = transpose(unity_MatrixV)[2].z;
					r1.w = dot(r0.xyz, r3.xyz);
					r3.xyz = v3.xyz + -unity_ShadowFadeCenterAndType.xyz;
					r2.w = dot(r3.xyz, r3.xyz);
					r2.w = sqrt(r2.w);
					r2.w = -r1.w + r2.w;
					r1.w = unity_ShadowFadeCenterAndType.w * r2.w + r1.w;
					r1.w = saturate(r1.w * _LightShadowData.z + _LightShadowData.w);
					r2.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r2.w) != 0u)
					{
						r2.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r3.xyz = v3.yyy * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r3.xyz = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v3.xxx + r3.xyz;
						r3.xyz = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v3.zzz + r3.xyz;
						r3.xyz = r3.xyz + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r3.xyz = (asuint(r2.www) != 0u) ? r3.xyz : v3.xyz;
						r3.xyz = r3.xyz + -unity_ProbeVolumeMin.xyz;
						r3.yzw = r3.xyz * unity_ProbeVolumeSizeInv.xyz;
						r2.w = r3.y * 0.25 + 0.75;
						r3.y = unity_ProbeVolumeParams.z * 0.5 + 0.75;
						r3.x = max(r2.w, r3.y);
						r3.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r3.xzw).xyzw;
					}
					else
					{
						r3.xyzw = (float4)1.0;
					}
					r2.w = saturate(dot(r3.xyzw, unity_OcclusionMaskSelector.xyzw));
					r3.xy = v6.xy / v6.ww;
					r3.xyzw = _ShadowMapTexture.Sample(sampler_ShadowMapTexture, r3.xy).xyzw;
					r2.w = r2.w + -r3.x;
					r1.w = r1.w * r2.w + r3.x;
					r2.w = dot(-r1.xyz, v2.xyz);
					r2.w = r2.w + r2.w;
					r3.xyz = v2.xyz * -r2.www + -r1.xyz;
					r4.xyz = r1.www * _LightColor0.xyz;
					r1.w = asfloat((uint)((0) < (unity_SpecCube0_ProbePosition.w)) * 0xffffffffu);
					if (asuint(r1.w) != 0u)
					{
						r1.w = dot(r3.xyz, r3.xyz);
						r1.w = rsqrt(r1.w);
						r5.xyz = r1.www * r3.xyz;
						r6.xyz = -v3.xyz + unity_SpecCube0_BoxMax.xyz;
						r6.xyz = r6.xyz / r5.xyz;
						r7.xyz = -v3.xyz + unity_SpecCube0_BoxMin.xyz;
						r7.xyz = r7.xyz / r5.xyz;
						r8.xyz = asfloat((uint3)(((float3)0) < (r5.xyz)) * 0xffffffffu);
						r6.xyz = (asuint(r8.xyz) != 0u) ? r6.xyz : r7.xyz;
						r1.w = min(r6.y, r6.x);
						r1.w = min(r6.z, r1.w);
						r6.xyz = v3.xyz + -unity_SpecCube0_ProbePosition.xyz;
						r5.xyz = r5.xyz * r1.www + r6.xyz;
					}
					else
					{
						r5.xyz = r3.xyz;
					}
					r5.xyzw = unity_SpecCube0.SampleLevel(samplerunity_SpecCube0, r5.xyz, 6.0).xyzw;
					r1.w = r5.w + -1.0;
					r1.w = unity_SpecCube0_HDR.w * r1.w + 1.0;
					r1.w = log2(r1.w);
					r1.w = r1.w * unity_SpecCube0_HDR.y;
					r1.w = exp2(r1.w);
					r1.w = r1.w * unity_SpecCube0_HDR.x;
					r6.xyz = r5.xyz * r1.www;
					r2.w = asfloat((uint)((unity_SpecCube0_BoxMin.w) < (0.99999)) * 0xffffffffu);
					if (asuint(r2.w) != 0u)
					{
						r2.w = asfloat((uint)((0) < (unity_SpecCube1_ProbePosition.w)) * 0xffffffffu);
						if (asuint(r2.w) != 0u)
						{
							r2.w = dot(r3.xyz, r3.xyz);
							r2.w = rsqrt(r2.w);
							r7.xyz = r2.www * r3.xyz;
							r8.xyz = -v3.xyz + unity_SpecCube1_BoxMax.xyz;
							r8.xyz = r8.xyz / r7.xyz;
							r9.xyz = -v3.xyz + unity_SpecCube1_BoxMin.xyz;
							r9.xyz = r9.xyz / r7.xyz;
							r10.xyz = asfloat((uint3)(((float3)0) < (r7.xyz)) * 0xffffffffu);
							r8.xyz = (asuint(r10.xyz) != 0u) ? r8.xyz : r9.xyz;
							r2.w = min(r8.y, r8.x);
							r2.w = min(r8.z, r2.w);
							r8.xyz = v3.xyz + -unity_SpecCube1_ProbePosition.xyz;
							r3.xyz = r7.xyz * r2.www + r8.xyz;
						}
						r3.xyzw = unity_SpecCube1.SampleLevel(samplerunity_SpecCube0, r3.xyz, 6.0).xyzw;
						r2.w = r3.w + -1.0;
						r2.w = unity_SpecCube1_HDR.w * r2.w + 1.0;
						r2.w = log2(r2.w);
						r2.w = r2.w * unity_SpecCube1_HDR.y;
						r2.w = exp2(r2.w);
						r2.w = r2.w * unity_SpecCube1_HDR.x;
						r3.xyz = r3.xyz * r2.www;
						r5.xyz = r1.www * r5.xyz + -r3.xyz;
						r6.xyz = unity_SpecCube0_BoxMin.www * r5.xyz + r3.xyz;
					}
					r1.w = dot(v2.xyz, v2.xyz);
					r1.w = rsqrt(r1.w);
					r3.xyz = r1.www * v2.xyz;
					r0.xyz = r0.xyz * r0.www + _WorldSpaceLightPos0.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = max(r0.w, 0.001);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					r0.w = dot(r3.xyz, r1.xyz);
					r1.x = saturate(dot(r3.xyz, _WorldSpaceLightPos0.xyz));
					r0.x = saturate(dot(_WorldSpaceLightPos0.xyz, r0.xyz));
					r0.y = abs(r0.w) + r1.x;
					r0.y = r0.y + 1e-05;
					r0.y = 0.5 / r0.y;
					r0.y = r0.y * 0.9999999;
					r0.y = r1.x * r0.y;
					r1.xyz = r4.xyz * r0.yyy;
					r0.x = -r0.x + 1.0;
					r0.y = r0.x * r0.x;
					r0.y = r0.y * r0.y;
					r0.x = r0.x * r0.y;
					r0.x = r0.x * 0.96 + 0.04;
					r3.xyz = r6.xyz * (float3)0.5;
					r0.y = -abs(r0.w) + 1.0;
					r0.z = r0.y * r0.y;
					r0.z = r0.z * r0.z;
					r0.y = r0.y * r0.z;
					r0.y = r0.y * 2.2351742e-08 + 0.04;
					r0.yzw = r0.yyy * r3.xyz;
					r0.xyz = r1.xyz * r0.xxx + r0.yzw;
					o0.xyz = r2.xyz * (float3)3.0 + r0.xyz;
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
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0, r7 = 0, r8 = 0, r9 = 0, r10 = 0;
					r0.xyz = -v3.xyz + _WorldSpaceCameraPos.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r1.xyz = r0.www * r0.xyz;
					r2.xy = asfloat((uint2)((v1.xy) >= (-v1.xy)) * 0xffffffffu);
					r2.zw = frac(abs(v1.xy));
					r2.xy = (asuint(r2.xy) != 0u) ? r2.zw : -r2.zw;
					r2.xyzw = _MainTex.Sample(sampler_MainTex, r2.xy).xyzw;
					r2.xyzw = r2.xyzw + (float4)-0.5;
					r2.xyzw = asfloat((uint4)((r2.xyzw) < ((float4)0)) * 0xffffffffu);
					r2.xy = asfloat(asuint(r2.zw) | asuint(r2.xy));
					r1.w = asfloat(asuint(r2.y) | asuint(r2.x));
					if (asuint(r1.w) != 0u) discard;
					r2.xyz = v4.www * v4.xyz;
					r1.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r1.w) != 0u)
					{
						r1.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r3.xyz = v3.yyy * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r3.xyz = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v3.xxx + r3.xyz;
						r3.xyz = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v3.zzz + r3.xyz;
						r3.xyz = r3.xyz + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r3.xyz = (asuint(r1.www) != 0u) ? r3.xyz : v3.xyz;
						r3.xyz = r3.xyz + -unity_ProbeVolumeMin.xyz;
						r3.yzw = r3.xyz * unity_ProbeVolumeSizeInv.xyz;
						r1.w = r3.y * 0.25 + 0.75;
						r2.w = unity_ProbeVolumeParams.z * 0.5 + 0.75;
						r3.x = max(r1.w, r2.w);
						r3.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r3.xzw).xyzw;
					}
					else
					{
						r3.xyzw = (float4)1.0;
					}
					r1.w = saturate(dot(r3.xyzw, unity_OcclusionMaskSelector.xyzw));
					r2.w = dot(-r1.xyz, v2.xyz);
					r2.w = r2.w + r2.w;
					r3.xyz = v2.xyz * -r2.www + -r1.xyz;
					r4.xyz = r1.www * _LightColor0.xyz;
					r1.w = asfloat((uint)((0) < (unity_SpecCube0_ProbePosition.w)) * 0xffffffffu);
					if (asuint(r1.w) != 0u)
					{
						r1.w = dot(r3.xyz, r3.xyz);
						r1.w = rsqrt(r1.w);
						r5.xyz = r1.www * r3.xyz;
						r6.xyz = -v3.xyz + unity_SpecCube0_BoxMax.xyz;
						r6.xyz = r6.xyz / r5.xyz;
						r7.xyz = -v3.xyz + unity_SpecCube0_BoxMin.xyz;
						r7.xyz = r7.xyz / r5.xyz;
						r8.xyz = asfloat((uint3)(((float3)0) < (r5.xyz)) * 0xffffffffu);
						r6.xyz = (asuint(r8.xyz) != 0u) ? r6.xyz : r7.xyz;
						r1.w = min(r6.y, r6.x);
						r1.w = min(r6.z, r1.w);
						r6.xyz = v3.xyz + -unity_SpecCube0_ProbePosition.xyz;
						r5.xyz = r5.xyz * r1.www + r6.xyz;
					}
					else
					{
						r5.xyz = r3.xyz;
					}
					r5.xyzw = unity_SpecCube0.SampleLevel(samplerunity_SpecCube0, r5.xyz, 6.0).xyzw;
					r1.w = r5.w + -1.0;
					r1.w = unity_SpecCube0_HDR.w * r1.w + 1.0;
					r1.w = log2(r1.w);
					r1.w = r1.w * unity_SpecCube0_HDR.y;
					r1.w = exp2(r1.w);
					r1.w = r1.w * unity_SpecCube0_HDR.x;
					r6.xyz = r5.xyz * r1.www;
					r2.w = asfloat((uint)((unity_SpecCube0_BoxMin.w) < (0.99999)) * 0xffffffffu);
					if (asuint(r2.w) != 0u)
					{
						r2.w = asfloat((uint)((0) < (unity_SpecCube1_ProbePosition.w)) * 0xffffffffu);
						if (asuint(r2.w) != 0u)
						{
							r2.w = dot(r3.xyz, r3.xyz);
							r2.w = rsqrt(r2.w);
							r7.xyz = r2.www * r3.xyz;
							r8.xyz = -v3.xyz + unity_SpecCube1_BoxMax.xyz;
							r8.xyz = r8.xyz / r7.xyz;
							r9.xyz = -v3.xyz + unity_SpecCube1_BoxMin.xyz;
							r9.xyz = r9.xyz / r7.xyz;
							r10.xyz = asfloat((uint3)(((float3)0) < (r7.xyz)) * 0xffffffffu);
							r8.xyz = (asuint(r10.xyz) != 0u) ? r8.xyz : r9.xyz;
							r2.w = min(r8.y, r8.x);
							r2.w = min(r8.z, r2.w);
							r8.xyz = v3.xyz + -unity_SpecCube1_ProbePosition.xyz;
							r3.xyz = r7.xyz * r2.www + r8.xyz;
						}
						r3.xyzw = unity_SpecCube1.SampleLevel(samplerunity_SpecCube0, r3.xyz, 6.0).xyzw;
						r2.w = r3.w + -1.0;
						r2.w = unity_SpecCube1_HDR.w * r2.w + 1.0;
						r2.w = log2(r2.w);
						r2.w = r2.w * unity_SpecCube1_HDR.y;
						r2.w = exp2(r2.w);
						r2.w = r2.w * unity_SpecCube1_HDR.x;
						r3.xyz = r3.xyz * r2.www;
						r5.xyz = r1.www * r5.xyz + -r3.xyz;
						r6.xyz = unity_SpecCube0_BoxMin.www * r5.xyz + r3.xyz;
					}
					r1.w = dot(v2.xyz, v2.xyz);
					r1.w = rsqrt(r1.w);
					r3.xyz = r1.www * v2.xyz;
					r0.xyz = r0.xyz * r0.www + _WorldSpaceLightPos0.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = max(r0.w, 0.001);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					r0.w = dot(r3.xyz, r1.xyz);
					r1.x = saturate(dot(r3.xyz, _WorldSpaceLightPos0.xyz));
					r0.x = saturate(dot(_WorldSpaceLightPos0.xyz, r0.xyz));
					r0.y = abs(r0.w) + r1.x;
					r0.y = r0.y + 1e-05;
					r0.y = 0.5 / r0.y;
					r0.y = r0.y * 0.9999999;
					r0.y = r1.x * r0.y;
					r1.xyz = r4.xyz * r0.yyy;
					r0.x = -r0.x + 1.0;
					r0.y = r0.x * r0.x;
					r0.y = r0.y * r0.y;
					r0.x = r0.x * r0.y;
					r0.x = r0.x * 0.96 + 0.04;
					r3.xyz = r6.xyz * (float3)0.5;
					r0.y = -abs(r0.w) + 1.0;
					r0.z = r0.y * r0.y;
					r0.z = r0.z * r0.z;
					r0.y = r0.y * r0.z;
					r0.y = r0.y * 2.2351742e-08 + 0.04;
					r0.yzw = r0.yyy * r3.xyz;
					r0.xyz = r1.xyz * r0.xxx + r0.yzw;
					r0.xyz = r2.xyz * (float3)3.0 + r0.xyz;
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
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0, r7 = 0, r8 = 0, r9 = 0, r10 = 0;
					r0.xyz = -v3.xyz + _WorldSpaceCameraPos.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r1.xyz = r0.www * r0.xyz;
					r2.xy = asfloat((uint2)((v1.xy) >= (-v1.xy)) * 0xffffffffu);
					r2.zw = frac(abs(v1.xy));
					r2.xy = (asuint(r2.xy) != 0u) ? r2.zw : -r2.zw;
					r2.xyzw = _MainTex.Sample(sampler_MainTex, r2.xy).xyzw;
					r2.xyzw = r2.xyzw + (float4)-0.5;
					r2.xyzw = asfloat((uint4)((r2.xyzw) < ((float4)0)) * 0xffffffffu);
					r2.xy = asfloat(asuint(r2.zw) | asuint(r2.xy));
					r1.w = asfloat(asuint(r2.y) | asuint(r2.x));
					if (asuint(r1.w) != 0u) discard;
					r2.xyz = v4.www * v4.xyz;
					r1.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r1.w) != 0u)
					{
						r1.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r3.xyz = v3.yyy * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r3.xyz = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v3.xxx + r3.xyz;
						r3.xyz = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v3.zzz + r3.xyz;
						r3.xyz = r3.xyz + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r3.xyz = (asuint(r1.www) != 0u) ? r3.xyz : v3.xyz;
						r3.xyz = r3.xyz + -unity_ProbeVolumeMin.xyz;
						r3.yzw = r3.xyz * unity_ProbeVolumeSizeInv.xyz;
						r1.w = r3.y * 0.25 + 0.75;
						r2.w = unity_ProbeVolumeParams.z * 0.5 + 0.75;
						r3.x = max(r1.w, r2.w);
						r3.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r3.xzw).xyzw;
					}
					else
					{
						r3.xyzw = (float4)1.0;
					}
					r1.w = saturate(dot(r3.xyzw, unity_OcclusionMaskSelector.xyzw));
					r2.w = dot(-r1.xyz, v2.xyz);
					r2.w = r2.w + r2.w;
					r3.xyz = v2.xyz * -r2.www + -r1.xyz;
					r4.xyz = r1.www * _LightColor0.xyz;
					r1.w = asfloat((uint)((0) < (unity_SpecCube0_ProbePosition.w)) * 0xffffffffu);
					if (asuint(r1.w) != 0u)
					{
						r1.w = dot(r3.xyz, r3.xyz);
						r1.w = rsqrt(r1.w);
						r5.xyz = r1.www * r3.xyz;
						r6.xyz = -v3.xyz + unity_SpecCube0_BoxMax.xyz;
						r6.xyz = r6.xyz / r5.xyz;
						r7.xyz = -v3.xyz + unity_SpecCube0_BoxMin.xyz;
						r7.xyz = r7.xyz / r5.xyz;
						r8.xyz = asfloat((uint3)(((float3)0) < (r5.xyz)) * 0xffffffffu);
						r6.xyz = (asuint(r8.xyz) != 0u) ? r6.xyz : r7.xyz;
						r1.w = min(r6.y, r6.x);
						r1.w = min(r6.z, r1.w);
						r6.xyz = v3.xyz + -unity_SpecCube0_ProbePosition.xyz;
						r5.xyz = r5.xyz * r1.www + r6.xyz;
					}
					else
					{
						r5.xyz = r3.xyz;
					}
					r5.xyzw = unity_SpecCube0.SampleLevel(samplerunity_SpecCube0, r5.xyz, 6.0).xyzw;
					r1.w = r5.w + -1.0;
					r1.w = unity_SpecCube0_HDR.w * r1.w + 1.0;
					r1.w = log2(r1.w);
					r1.w = r1.w * unity_SpecCube0_HDR.y;
					r1.w = exp2(r1.w);
					r1.w = r1.w * unity_SpecCube0_HDR.x;
					r6.xyz = r5.xyz * r1.www;
					r2.w = asfloat((uint)((unity_SpecCube0_BoxMin.w) < (0.99999)) * 0xffffffffu);
					if (asuint(r2.w) != 0u)
					{
						r2.w = asfloat((uint)((0) < (unity_SpecCube1_ProbePosition.w)) * 0xffffffffu);
						if (asuint(r2.w) != 0u)
						{
							r2.w = dot(r3.xyz, r3.xyz);
							r2.w = rsqrt(r2.w);
							r7.xyz = r2.www * r3.xyz;
							r8.xyz = -v3.xyz + unity_SpecCube1_BoxMax.xyz;
							r8.xyz = r8.xyz / r7.xyz;
							r9.xyz = -v3.xyz + unity_SpecCube1_BoxMin.xyz;
							r9.xyz = r9.xyz / r7.xyz;
							r10.xyz = asfloat((uint3)(((float3)0) < (r7.xyz)) * 0xffffffffu);
							r8.xyz = (asuint(r10.xyz) != 0u) ? r8.xyz : r9.xyz;
							r2.w = min(r8.y, r8.x);
							r2.w = min(r8.z, r2.w);
							r8.xyz = v3.xyz + -unity_SpecCube1_ProbePosition.xyz;
							r3.xyz = r7.xyz * r2.www + r8.xyz;
						}
						r3.xyzw = unity_SpecCube1.SampleLevel(samplerunity_SpecCube0, r3.xyz, 6.0).xyzw;
						r2.w = r3.w + -1.0;
						r2.w = unity_SpecCube1_HDR.w * r2.w + 1.0;
						r2.w = log2(r2.w);
						r2.w = r2.w * unity_SpecCube1_HDR.y;
						r2.w = exp2(r2.w);
						r2.w = r2.w * unity_SpecCube1_HDR.x;
						r3.xyz = r3.xyz * r2.www;
						r5.xyz = r1.www * r5.xyz + -r3.xyz;
						r6.xyz = unity_SpecCube0_BoxMin.www * r5.xyz + r3.xyz;
					}
					r1.w = dot(v2.xyz, v2.xyz);
					r1.w = rsqrt(r1.w);
					r3.xyz = r1.www * v2.xyz;
					r0.xyz = r0.xyz * r0.www + _WorldSpaceLightPos0.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = max(r0.w, 0.001);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					r0.w = dot(r3.xyz, r1.xyz);
					r1.x = saturate(dot(r3.xyz, _WorldSpaceLightPos0.xyz));
					r0.x = saturate(dot(_WorldSpaceLightPos0.xyz, r0.xyz));
					r0.y = abs(r0.w) + r1.x;
					r0.y = r0.y + 1e-05;
					r0.y = 0.5 / r0.y;
					r0.y = r0.y * 0.9999999;
					r0.y = r1.x * r0.y;
					r1.xyz = r4.xyz * r0.yyy;
					r0.x = -r0.x + 1.0;
					r0.y = r0.x * r0.x;
					r0.y = r0.y * r0.y;
					r0.x = r0.x * r0.y;
					r0.x = r0.x * 0.96 + 0.04;
					r3.xyz = r6.xyz * (float3)0.5;
					r0.y = -abs(r0.w) + 1.0;
					r0.z = r0.y * r0.y;
					r0.z = r0.z * r0.z;
					r0.y = r0.y * r0.z;
					r0.y = r0.y * 2.2351742e-08 + 0.04;
					r0.yzw = r0.yyy * r3.xyz;
					r0.xyz = r1.xyz * r0.xxx + r0.yzw;
					o0.xyz = r2.xyz * (float3)3.0 + r0.xyz;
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
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0, r7 = 0, r8 = 0, r9 = 0, r10 = 0;
					r0.xyz = -v3.xyz + _WorldSpaceCameraPos.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r1.xyz = r0.www * r0.xyz;
					r2.xy = asfloat((uint2)((v1.xy) >= (-v1.xy)) * 0xffffffffu);
					r2.zw = frac(abs(v1.xy));
					r2.xy = (asuint(r2.xy) != 0u) ? r2.zw : -r2.zw;
					r2.xyzw = _MainTex.Sample(sampler_MainTex, r2.xy).xyzw;
					r2.xyzw = r2.xyzw + (float4)-0.5;
					r2.xyzw = asfloat((uint4)((r2.xyzw) < ((float4)0)) * 0xffffffffu);
					r2.xy = asfloat(asuint(r2.zw) | asuint(r2.xy));
					r1.w = asfloat(asuint(r2.y) | asuint(r2.x));
					if (asuint(r1.w) != 0u) discard;
					r2.xyz = v4.www * v4.xyz;
					r3.x = transpose(unity_MatrixV)[0].z;
					r3.y = transpose(unity_MatrixV)[1].z;
					r3.z = transpose(unity_MatrixV)[2].z;
					r1.w = dot(r0.xyz, r3.xyz);
					r3.xyz = v3.xyz + -unity_ShadowFadeCenterAndType.xyz;
					r2.w = dot(r3.xyz, r3.xyz);
					r2.w = sqrt(r2.w);
					r2.w = -r1.w + r2.w;
					r1.w = unity_ShadowFadeCenterAndType.w * r2.w + r1.w;
					r1.w = saturate(r1.w * _LightShadowData.z + _LightShadowData.w);
					r2.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r2.w) != 0u)
					{
						r2.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r3.xyz = v3.yyy * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r3.xyz = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v3.xxx + r3.xyz;
						r3.xyz = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v3.zzz + r3.xyz;
						r3.xyz = r3.xyz + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r3.xyz = (asuint(r2.www) != 0u) ? r3.xyz : v3.xyz;
						r3.xyz = r3.xyz + -unity_ProbeVolumeMin.xyz;
						r3.yzw = r3.xyz * unity_ProbeVolumeSizeInv.xyz;
						r2.w = r3.y * 0.25 + 0.75;
						r3.y = unity_ProbeVolumeParams.z * 0.5 + 0.75;
						r3.x = max(r2.w, r3.y);
						r3.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r3.xzw).xyzw;
					}
					else
					{
						r3.xyzw = (float4)1.0;
					}
					r2.w = saturate(dot(r3.xyzw, unity_OcclusionMaskSelector.xyzw));
					r3.xy = v5.xy / v5.ww;
					r3.xyzw = _ShadowMapTexture.Sample(sampler_ShadowMapTexture, r3.xy).xyzw;
					r2.w = r2.w + -r3.x;
					r1.w = r1.w * r2.w + r3.x;
					r2.w = dot(-r1.xyz, v2.xyz);
					r2.w = r2.w + r2.w;
					r3.xyz = v2.xyz * -r2.www + -r1.xyz;
					r4.xyz = r1.www * _LightColor0.xyz;
					r1.w = asfloat((uint)((0) < (unity_SpecCube0_ProbePosition.w)) * 0xffffffffu);
					if (asuint(r1.w) != 0u)
					{
						r1.w = dot(r3.xyz, r3.xyz);
						r1.w = rsqrt(r1.w);
						r5.xyz = r1.www * r3.xyz;
						r6.xyz = -v3.xyz + unity_SpecCube0_BoxMax.xyz;
						r6.xyz = r6.xyz / r5.xyz;
						r7.xyz = -v3.xyz + unity_SpecCube0_BoxMin.xyz;
						r7.xyz = r7.xyz / r5.xyz;
						r8.xyz = asfloat((uint3)(((float3)0) < (r5.xyz)) * 0xffffffffu);
						r6.xyz = (asuint(r8.xyz) != 0u) ? r6.xyz : r7.xyz;
						r1.w = min(r6.y, r6.x);
						r1.w = min(r6.z, r1.w);
						r6.xyz = v3.xyz + -unity_SpecCube0_ProbePosition.xyz;
						r5.xyz = r5.xyz * r1.www + r6.xyz;
					}
					else
					{
						r5.xyz = r3.xyz;
					}
					r5.xyzw = unity_SpecCube0.SampleLevel(samplerunity_SpecCube0, r5.xyz, 6.0).xyzw;
					r1.w = r5.w + -1.0;
					r1.w = unity_SpecCube0_HDR.w * r1.w + 1.0;
					r1.w = log2(r1.w);
					r1.w = r1.w * unity_SpecCube0_HDR.y;
					r1.w = exp2(r1.w);
					r1.w = r1.w * unity_SpecCube0_HDR.x;
					r6.xyz = r5.xyz * r1.www;
					r2.w = asfloat((uint)((unity_SpecCube0_BoxMin.w) < (0.99999)) * 0xffffffffu);
					if (asuint(r2.w) != 0u)
					{
						r2.w = asfloat((uint)((0) < (unity_SpecCube1_ProbePosition.w)) * 0xffffffffu);
						if (asuint(r2.w) != 0u)
						{
							r2.w = dot(r3.xyz, r3.xyz);
							r2.w = rsqrt(r2.w);
							r7.xyz = r2.www * r3.xyz;
							r8.xyz = -v3.xyz + unity_SpecCube1_BoxMax.xyz;
							r8.xyz = r8.xyz / r7.xyz;
							r9.xyz = -v3.xyz + unity_SpecCube1_BoxMin.xyz;
							r9.xyz = r9.xyz / r7.xyz;
							r10.xyz = asfloat((uint3)(((float3)0) < (r7.xyz)) * 0xffffffffu);
							r8.xyz = (asuint(r10.xyz) != 0u) ? r8.xyz : r9.xyz;
							r2.w = min(r8.y, r8.x);
							r2.w = min(r8.z, r2.w);
							r8.xyz = v3.xyz + -unity_SpecCube1_ProbePosition.xyz;
							r3.xyz = r7.xyz * r2.www + r8.xyz;
						}
						r3.xyzw = unity_SpecCube1.SampleLevel(samplerunity_SpecCube0, r3.xyz, 6.0).xyzw;
						r2.w = r3.w + -1.0;
						r2.w = unity_SpecCube1_HDR.w * r2.w + 1.0;
						r2.w = log2(r2.w);
						r2.w = r2.w * unity_SpecCube1_HDR.y;
						r2.w = exp2(r2.w);
						r2.w = r2.w * unity_SpecCube1_HDR.x;
						r3.xyz = r3.xyz * r2.www;
						r5.xyz = r1.www * r5.xyz + -r3.xyz;
						r6.xyz = unity_SpecCube0_BoxMin.www * r5.xyz + r3.xyz;
					}
					r1.w = dot(v2.xyz, v2.xyz);
					r1.w = rsqrt(r1.w);
					r3.xyz = r1.www * v2.xyz;
					r0.xyz = r0.xyz * r0.www + _WorldSpaceLightPos0.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = max(r0.w, 0.001);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					r0.w = dot(r3.xyz, r1.xyz);
					r1.x = saturate(dot(r3.xyz, _WorldSpaceLightPos0.xyz));
					r0.x = saturate(dot(_WorldSpaceLightPos0.xyz, r0.xyz));
					r0.y = abs(r0.w) + r1.x;
					r0.y = r0.y + 1e-05;
					r0.y = 0.5 / r0.y;
					r0.y = r0.y * 0.9999999;
					r0.y = r1.x * r0.y;
					r1.xyz = r4.xyz * r0.yyy;
					r0.x = -r0.x + 1.0;
					r0.y = r0.x * r0.x;
					r0.y = r0.y * r0.y;
					r0.x = r0.x * r0.y;
					r0.x = r0.x * 0.96 + 0.04;
					r3.xyz = r6.xyz * (float3)0.5;
					r0.y = -abs(r0.w) + 1.0;
					r0.z = r0.y * r0.y;
					r0.z = r0.z * r0.z;
					r0.y = r0.y * r0.z;
					r0.y = r0.y * 2.2351742e-08 + 0.04;
					r0.yzw = r0.yyy * r3.xyz;
					r0.xyz = r1.xyz * r0.xxx + r0.yzw;
					o0.xyz = r2.xyz * (float3)3.0 + r0.xyz;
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
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0, r7 = 0, r8 = 0, r9 = 0, r10 = 0;
					r0.xyz = -v3.xyz + _WorldSpaceCameraPos.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r1.xyz = r0.www * r0.xyz;
					r2.xy = asfloat((uint2)((v1.xy) >= (-v1.xy)) * 0xffffffffu);
					r2.zw = frac(abs(v1.xy));
					r2.xy = (asuint(r2.xy) != 0u) ? r2.zw : -r2.zw;
					r2.xyzw = _MainTex.Sample(sampler_MainTex, r2.xy).xyzw;
					r2.xyzw = r2.xyzw + (float4)-0.5;
					r2.xyzw = asfloat((uint4)((r2.xyzw) < ((float4)0)) * 0xffffffffu);
					r2.xy = asfloat(asuint(r2.zw) | asuint(r2.xy));
					r1.w = asfloat(asuint(r2.y) | asuint(r2.x));
					if (asuint(r1.w) != 0u) discard;
					r2.xyz = v4.www * v4.xyz;
					r1.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r1.w) != 0u)
					{
						r1.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r3.xyz = v3.yyy * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r3.xyz = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v3.xxx + r3.xyz;
						r3.xyz = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v3.zzz + r3.xyz;
						r3.xyz = r3.xyz + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r3.xyz = (asuint(r1.www) != 0u) ? r3.xyz : v3.xyz;
						r3.xyz = r3.xyz + -unity_ProbeVolumeMin.xyz;
						r3.yzw = r3.xyz * unity_ProbeVolumeSizeInv.xyz;
						r1.w = r3.y * 0.25 + 0.75;
						r2.w = unity_ProbeVolumeParams.z * 0.5 + 0.75;
						r3.x = max(r1.w, r2.w);
						r3.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r3.xzw).xyzw;
					}
					else
					{
						r3.xyzw = (float4)1.0;
					}
					r1.w = saturate(dot(r3.xyzw, unity_OcclusionMaskSelector.xyzw));
					r2.w = dot(-r1.xyz, v2.xyz);
					r2.w = r2.w + r2.w;
					r3.xyz = v2.xyz * -r2.www + -r1.xyz;
					r4.xyz = r1.www * _LightColor0.xyz;
					r1.w = asfloat((uint)((0) < (unity_SpecCube0_ProbePosition.w)) * 0xffffffffu);
					if (asuint(r1.w) != 0u)
					{
						r1.w = dot(r3.xyz, r3.xyz);
						r1.w = rsqrt(r1.w);
						r5.xyz = r1.www * r3.xyz;
						r6.xyz = -v3.xyz + unity_SpecCube0_BoxMax.xyz;
						r6.xyz = r6.xyz / r5.xyz;
						r7.xyz = -v3.xyz + unity_SpecCube0_BoxMin.xyz;
						r7.xyz = r7.xyz / r5.xyz;
						r8.xyz = asfloat((uint3)(((float3)0) < (r5.xyz)) * 0xffffffffu);
						r6.xyz = (asuint(r8.xyz) != 0u) ? r6.xyz : r7.xyz;
						r1.w = min(r6.y, r6.x);
						r1.w = min(r6.z, r1.w);
						r6.xyz = v3.xyz + -unity_SpecCube0_ProbePosition.xyz;
						r5.xyz = r5.xyz * r1.www + r6.xyz;
					}
					else
					{
						r5.xyz = r3.xyz;
					}
					r5.xyzw = unity_SpecCube0.SampleLevel(samplerunity_SpecCube0, r5.xyz, 6.0).xyzw;
					r1.w = r5.w + -1.0;
					r1.w = unity_SpecCube0_HDR.w * r1.w + 1.0;
					r1.w = log2(r1.w);
					r1.w = r1.w * unity_SpecCube0_HDR.y;
					r1.w = exp2(r1.w);
					r1.w = r1.w * unity_SpecCube0_HDR.x;
					r6.xyz = r5.xyz * r1.www;
					r2.w = asfloat((uint)((unity_SpecCube0_BoxMin.w) < (0.99999)) * 0xffffffffu);
					if (asuint(r2.w) != 0u)
					{
						r2.w = asfloat((uint)((0) < (unity_SpecCube1_ProbePosition.w)) * 0xffffffffu);
						if (asuint(r2.w) != 0u)
						{
							r2.w = dot(r3.xyz, r3.xyz);
							r2.w = rsqrt(r2.w);
							r7.xyz = r2.www * r3.xyz;
							r8.xyz = -v3.xyz + unity_SpecCube1_BoxMax.xyz;
							r8.xyz = r8.xyz / r7.xyz;
							r9.xyz = -v3.xyz + unity_SpecCube1_BoxMin.xyz;
							r9.xyz = r9.xyz / r7.xyz;
							r10.xyz = asfloat((uint3)(((float3)0) < (r7.xyz)) * 0xffffffffu);
							r8.xyz = (asuint(r10.xyz) != 0u) ? r8.xyz : r9.xyz;
							r2.w = min(r8.y, r8.x);
							r2.w = min(r8.z, r2.w);
							r8.xyz = v3.xyz + -unity_SpecCube1_ProbePosition.xyz;
							r3.xyz = r7.xyz * r2.www + r8.xyz;
						}
						r3.xyzw = unity_SpecCube1.SampleLevel(samplerunity_SpecCube0, r3.xyz, 6.0).xyzw;
						r2.w = r3.w + -1.0;
						r2.w = unity_SpecCube1_HDR.w * r2.w + 1.0;
						r2.w = log2(r2.w);
						r2.w = r2.w * unity_SpecCube1_HDR.y;
						r2.w = exp2(r2.w);
						r2.w = r2.w * unity_SpecCube1_HDR.x;
						r3.xyz = r3.xyz * r2.www;
						r5.xyz = r1.www * r5.xyz + -r3.xyz;
						r6.xyz = unity_SpecCube0_BoxMin.www * r5.xyz + r3.xyz;
					}
					r1.w = dot(v2.xyz, v2.xyz);
					r1.w = rsqrt(r1.w);
					r3.xyz = r1.www * v2.xyz;
					r0.xyz = r0.xyz * r0.www + _WorldSpaceLightPos0.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = max(r0.w, 0.001);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					r0.w = dot(r3.xyz, r1.xyz);
					r1.x = saturate(dot(r3.xyz, _WorldSpaceLightPos0.xyz));
					r0.x = saturate(dot(_WorldSpaceLightPos0.xyz, r0.xyz));
					r0.y = abs(r0.w) + r1.x;
					r0.y = r0.y + 1e-05;
					r0.y = 0.5 / r0.y;
					r0.y = r0.y * 0.9999999;
					r0.y = r1.x * r0.y;
					r1.xyz = r4.xyz * r0.yyy;
					r0.x = -r0.x + 1.0;
					r0.y = r0.x * r0.x;
					r0.y = r0.y * r0.y;
					r0.x = r0.x * r0.y;
					r0.x = r0.x * 0.96 + 0.04;
					r3.xyz = r6.xyz * (float3)0.5;
					r0.y = -abs(r0.w) + 1.0;
					r0.z = r0.y * r0.y;
					r0.z = r0.z * r0.z;
					r0.y = r0.y * r0.z;
					r0.y = r0.y * 2.2351742e-08 + 0.04;
					r0.yzw = r0.yyy * r3.xyz;
					r0.xyz = r1.xyz * r0.xxx + r0.yzw;
					o0.xyz = r2.xyz * (float3)3.0 + r0.xyz;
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
			float4 _LightColor0;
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
					r1.xyz = r0.yyy * transpose(unity_WorldToLight)[1].xyz;
					r1.xyz = transpose(unity_WorldToLight)[0].xyz * r0.xxx + r1.xyz;
					r0.xyz = transpose(unity_WorldToLight)[2].xyz * r0.zzz + r1.xyz;
					o4.xyz = transpose(unity_WorldToLight)[3].xyz * r0.www + r0.xyz;
					o5.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xy;
					o.TEXCOORD5 = o1.z;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD2 = o3.xyz;
					o.TEXCOORD3 = o4.xyz;
					o.TEXCOORD4 = o5.xyzw;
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
					r1.xyz = r0.yyy * transpose(unity_WorldToLight)[1].xyz;
					r1.xyz = transpose(unity_WorldToLight)[0].xyz * r0.xxx + r1.xyz;
					r0.xyz = transpose(unity_WorldToLight)[2].xyz * r0.zzz + r1.xyz;
					o4.xyz = transpose(unity_WorldToLight)[3].xyz * r0.www + r0.xyz;
					o5.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xy;
					o.TEXCOORD5 = o1.z;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD2 = o3.xyz;
					o.TEXCOORD3 = o4.xyz;
					o.TEXCOORD4 = o5.xyzw;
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
					r1.xyzw = r0.yyyy * transpose(unity_WorldToLight)[1].xyzw;
					r1.xyzw = transpose(unity_WorldToLight)[0].xyzw * r0.xxxx + r1.xyzw;
					r1.xyzw = transpose(unity_WorldToLight)[2].xyzw * r0.zzzz + r1.xyzw;
					o4.xyzw = transpose(unity_WorldToLight)[3].xyzw * r0.wwww + r1.xyzw;
					o5.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xy;
					o.TEXCOORD5 = o1.z;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD2 = o3.xyz;
					o.TEXCOORD3 = o4.xyzw;
					o.TEXCOORD4 = o5.xyzw;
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
					o4.zw = r0.zw;
					o1.xy = v3.xy * _MainTex_ST.xy + _MainTex_ST.zw;
					r1.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r1.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r1.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r0.z = dot(r1.xyz, r1.xyz);
					r0.z = rsqrt(r0.z);
					o2.xyz = r0.zzz * r1.xyz;
					r0.y = r0.y * _ProjectionParams.x;
					r0.xz = r0.xw * (float2)0.5;
					r0.w = r0.y * 0.5;
					o4.xy = r0.zz + r0.xw;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xy;
					o.TEXCOORD5 = o1.z;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD2 = o3.xyz;
					o.TEXCOORD4 = o4.xyzw;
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
					r0.x = r1.y * _ProjectionParams.x;
					r0.w = r0.x * 0.5;
					r0.xz = r1.xw * (float2)0.5;
					o4.zw = r1.zw;
					o4.xy = r0.zz + r0.xw;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xy;
					o.TEXCOORD3 = o1.zw;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD5 = o2.w;
					o.TEXCOORD2 = o3.xyz;
					o.TEXCOORD4 = o4.xyzw;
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
					r1.xyz = r0.yyy * transpose(unity_WorldToLight)[1].xyz;
					r1.xyz = transpose(unity_WorldToLight)[0].xyz * r0.xxx + r1.xyz;
					r0.xyz = transpose(unity_WorldToLight)[2].xyz * r0.zzz + r1.xyz;
					o4.xyz = transpose(unity_WorldToLight)[3].xyz * r0.www + r0.xyz;
					o5.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xy;
					o.TEXCOORD5 = o1.z;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD2 = o3.xyz;
					o.TEXCOORD3 = o4.xyz;
					o.TEXCOORD4 = o5.xyzw;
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
					r1.xyz = r0.yyy * transpose(unity_WorldToLight)[1].xyz;
					r1.xyz = transpose(unity_WorldToLight)[0].xyz * r0.xxx + r1.xyz;
					r0.xyz = transpose(unity_WorldToLight)[2].xyz * r0.zzz + r1.xyz;
					o4.xyz = transpose(unity_WorldToLight)[3].xyz * r0.www + r0.xyz;
					o5.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xy;
					o.TEXCOORD5 = o1.z;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD2 = o3.xyz;
					o.TEXCOORD3 = o4.xyz;
					o.TEXCOORD4 = o5.xyzw;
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
					r1.xyzw = r0.yyyy * transpose(unity_WorldToLight)[1].xyzw;
					r1.xyzw = transpose(unity_WorldToLight)[0].xyzw * r0.xxxx + r1.xyzw;
					r1.xyzw = transpose(unity_WorldToLight)[2].xyzw * r0.zzzz + r1.xyzw;
					o4.xyzw = transpose(unity_WorldToLight)[3].xyzw * r0.wwww + r1.xyzw;
					o5.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xy;
					o.TEXCOORD5 = o1.z;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD2 = o3.xyz;
					o.TEXCOORD3 = o4.xyzw;
					o.TEXCOORD4 = o5.xyzw;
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
					r1.xyz = r0.yyy * transpose(unity_WorldToLight)[1].xyz;
					r1.xyz = transpose(unity_WorldToLight)[0].xyz * r0.xxx + r1.xyz;
					r0.xyz = transpose(unity_WorldToLight)[2].xyz * r0.zzz + r1.xyz;
					o4.xyz = transpose(unity_WorldToLight)[3].xyz * r0.www + r0.xyz;
					o5.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xy;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD2 = o3.xyz;
					o.TEXCOORD3 = o4.xyz;
					o.TEXCOORD4 = o5.xyzw;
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
					r1.xyz = r0.yyy * transpose(unity_WorldToLight)[1].xyz;
					r1.xyz = transpose(unity_WorldToLight)[0].xyz * r0.xxx + r1.xyz;
					r0.xyz = transpose(unity_WorldToLight)[2].xyz * r0.zzz + r1.xyz;
					o4.xyz = transpose(unity_WorldToLight)[3].xyz * r0.www + r0.xyz;
					o5.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xy;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD2 = o3.xyz;
					o.TEXCOORD3 = o4.xyz;
					o.TEXCOORD4 = o5.xyzw;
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
					r1.xyzw = r0.yyyy * transpose(unity_WorldToLight)[1].xyzw;
					r1.xyzw = transpose(unity_WorldToLight)[0].xyzw * r0.xxxx + r1.xyzw;
					r1.xyzw = transpose(unity_WorldToLight)[2].xyzw * r0.zzzz + r1.xyzw;
					o4.xyzw = transpose(unity_WorldToLight)[3].xyzw * r0.wwww + r1.xyzw;
					o5.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xy;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD2 = o3.xyz;
					o.TEXCOORD3 = o4.xyzw;
					o.TEXCOORD4 = o5.xyzw;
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
					o4.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xy;
					o.TEXCOORD5 = o1.z;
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
				float2 TEXCOORD0 : TEXCOORD0;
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
					r0.y = r0.y * _ProjectionParams.x;
					r1.xzw = r0.xwy * (float3)0.5;
					o4.zw = r0.zw;
					o4.xy = r1.zz + r1.xw;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xy;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD2 = o3.xyz;
					o.TEXCOORD4 = o4.xyzw;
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
					o4.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xy;
					o.TEXCOORD3 = o1.zw;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD5 = o2.w;
					o.TEXCOORD2 = o3.xyz;
					o.TEXCOORD4 = o4.xyzw;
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
					r0.x = r1.y * _ProjectionParams.x;
					r0.w = r0.x * 0.5;
					r0.xz = r1.xw * (float2)0.5;
					o4.zw = r1.zw;
					o4.xy = r0.zz + r0.xw;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xy;
					o.TEXCOORD3 = o1.zw;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD2 = o3.xyz;
					o.TEXCOORD4 = o4.xyzw;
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
					r1.xyz = r0.yyy * transpose(unity_WorldToLight)[1].xyz;
					r1.xyz = transpose(unity_WorldToLight)[0].xyz * r0.xxx + r1.xyz;
					r0.xyz = transpose(unity_WorldToLight)[2].xyz * r0.zzz + r1.xyz;
					o4.xyz = transpose(unity_WorldToLight)[3].xyz * r0.www + r0.xyz;
					o5.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xy;
					o.TEXCOORD5 = o1.z;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD2 = o3.xyz;
					o.TEXCOORD3 = o4.xyz;
					o.TEXCOORD4 = o5.xyzw;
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
					r1.xyz = r0.yyy * transpose(unity_WorldToLight)[1].xyz;
					r1.xyz = transpose(unity_WorldToLight)[0].xyz * r0.xxx + r1.xyz;
					r0.xyz = transpose(unity_WorldToLight)[2].xyz * r0.zzz + r1.xyz;
					o4.xyz = transpose(unity_WorldToLight)[3].xyz * r0.www + r0.xyz;
					o5.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xy;
					o.TEXCOORD5 = o1.z;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD2 = o3.xyz;
					o.TEXCOORD3 = o4.xyz;
					o.TEXCOORD4 = o5.xyzw;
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
					r1.xyzw = r0.yyyy * transpose(unity_WorldToLight)[1].xyzw;
					r1.xyzw = transpose(unity_WorldToLight)[0].xyzw * r0.xxxx + r1.xyzw;
					r1.xyzw = transpose(unity_WorldToLight)[2].xyzw * r0.zzzz + r1.xyzw;
					o4.xyzw = transpose(unity_WorldToLight)[3].xyzw * r0.wwww + r1.xyzw;
					o5.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xy;
					o.TEXCOORD5 = o1.z;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD2 = o3.xyz;
					o.TEXCOORD3 = o4.xyzw;
					o.TEXCOORD4 = o5.xyzw;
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
					r1.xyz = r0.yyy * transpose(unity_WorldToLight)[1].xyz;
					r1.xyz = transpose(unity_WorldToLight)[0].xyz * r0.xxx + r1.xyz;
					r0.xyz = transpose(unity_WorldToLight)[2].xyz * r0.zzz + r1.xyz;
					o4.xyz = transpose(unity_WorldToLight)[3].xyz * r0.www + r0.xyz;
					o5.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xy;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD2 = o3.xyz;
					o.TEXCOORD3 = o4.xyz;
					o.TEXCOORD4 = o5.xyzw;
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
					r1.xyz = r0.yyy * transpose(unity_WorldToLight)[1].xyz;
					r1.xyz = transpose(unity_WorldToLight)[0].xyz * r0.xxx + r1.xyz;
					r0.xyz = transpose(unity_WorldToLight)[2].xyz * r0.zzz + r1.xyz;
					o4.xyz = transpose(unity_WorldToLight)[3].xyz * r0.www + r0.xyz;
					o5.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xy;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD2 = o3.xyz;
					o.TEXCOORD3 = o4.xyz;
					o.TEXCOORD4 = o5.xyzw;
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
					r1.xyzw = r0.yyyy * transpose(unity_WorldToLight)[1].xyzw;
					r1.xyzw = transpose(unity_WorldToLight)[0].xyzw * r0.xxxx + r1.xyzw;
					r1.xyzw = transpose(unity_WorldToLight)[2].xyzw * r0.zzzz + r1.xyzw;
					o4.xyzw = transpose(unity_WorldToLight)[3].xyzw * r0.wwww + r1.xyzw;
					o5.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xy;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD2 = o3.xyz;
					o.TEXCOORD3 = o4.xyzw;
					o.TEXCOORD4 = o5.xyzw;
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
					o4.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xy;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD2 = o3.xyz;
					o.TEXCOORD4 = o4.xyzw;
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
					o4.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xy;
					o.TEXCOORD3 = o1.zw;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD2 = o3.xyz;
					o.TEXCOORD4 = o4.xyzw;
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
					r1.xyz = r0.yyy * transpose(unity_WorldToLight)[1].xyz;
					r1.xyz = transpose(unity_WorldToLight)[0].xyz * r0.xxx + r1.xyz;
					r0.xyz = transpose(unity_WorldToLight)[2].xyz * r0.zzz + r1.xyz;
					o4.xyz = transpose(unity_WorldToLight)[3].xyz * r0.www + r0.xyz;
					o5.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xy;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD2 = o3.xyz;
					o.TEXCOORD3 = o4.xyz;
					o.TEXCOORD4 = o5.xyzw;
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
					r1.xyz = r0.yyy * transpose(unity_WorldToLight)[1].xyz;
					r1.xyz = transpose(unity_WorldToLight)[0].xyz * r0.xxx + r1.xyz;
					r0.xyz = transpose(unity_WorldToLight)[2].xyz * r0.zzz + r1.xyz;
					o4.xyz = transpose(unity_WorldToLight)[3].xyz * r0.www + r0.xyz;
					o5.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xy;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD2 = o3.xyz;
					o.TEXCOORD3 = o4.xyz;
					o.TEXCOORD4 = o5.xyzw;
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
					r1.xyzw = r0.yyyy * transpose(unity_WorldToLight)[1].xyzw;
					r1.xyzw = transpose(unity_WorldToLight)[0].xyzw * r0.xxxx + r1.xyzw;
					r1.xyzw = transpose(unity_WorldToLight)[2].xyzw * r0.zzzz + r1.xyzw;
					o4.xyzw = transpose(unity_WorldToLight)[3].xyzw * r0.wwww + r1.xyzw;
					o5.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xy;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD2 = o3.xyz;
					o.TEXCOORD3 = o4.xyzw;
					o.TEXCOORD4 = o5.xyzw;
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
					v0.xyzw = i.SV_POSITION;
					v1.xy = i.TEXCOORD0;
					v1.z = i.TEXCOORD5;
					v2.xyz = i.TEXCOORD1;
					v3.xyz = i.TEXCOORD2;
					v4.xyz = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD4;
					o0 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0;
					r0.xyz = -v3.xyz + _WorldSpaceLightPos0.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r1.xyz = r0.www * r0.xyz;
					r2.xyz = -v3.xyz + _WorldSpaceCameraPos.xyz;
					r1.w = dot(r2.xyz, r2.xyz);
					r1.w = rsqrt(r1.w);
					r3.xyz = r1.www * r2.xyz;
					r4.xy = asfloat((uint2)((v1.xy) >= (-v1.xy)) * 0xffffffffu);
					r4.zw = frac(abs(v1.xy));
					r4.xy = (asuint(r4.xy) != 0u) ? r4.zw : -r4.zw;
					r4.xyzw = _MainTex.Sample(sampler_MainTex, r4.xy).xyzw;
					r4.xyzw = r4.xyzw + (float4)-0.5;
					r4.xyzw = asfloat((uint4)((r4.xyzw) < ((float4)0)) * 0xffffffffu);
					r4.xy = asfloat(asuint(r4.zw) | asuint(r4.xy));
					r1.w = asfloat(asuint(r4.y) | asuint(r4.x));
					if (asuint(r1.w) != 0u) discard;
					r4.xyz = v3.yyy * transpose(unity_WorldToLight)[1].xyz;
					r4.xyz = transpose(unity_WorldToLight)[0].xyz * v3.xxx + r4.xyz;
					r4.xyz = transpose(unity_WorldToLight)[2].xyz * v3.zzz + r4.xyz;
					r4.xyz = r4.xyz + transpose(unity_WorldToLight)[3].xyz;
					r5.x = transpose(unity_MatrixV)[0].z;
					r5.y = transpose(unity_MatrixV)[1].z;
					r5.z = transpose(unity_MatrixV)[2].z;
					r1.w = dot(r2.xyz, r5.xyz);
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
						r5.xyz = r2.yzw + (float3)0.0078125;
						r5.x = _ShadowMapTexture.SampleCmpLevelZero(sampler_ShadowMapTexture, r5.xyz, r3.w);
						r6.xyz = r2.yzw + float3(-0.0078125, -0.0078125, 0.0078125);
						r5.y = _ShadowMapTexture.SampleCmpLevelZero(sampler_ShadowMapTexture, r6.xyz, r3.w);
						r6.xyz = r2.yzw + float3(-0.0078125, 0.0078125, -0.0078125);
						r5.z = _ShadowMapTexture.SampleCmpLevelZero(sampler_ShadowMapTexture, r6.xyz, r3.w);
						r2.yzw = r2.yzw + float3(0.0078125, -0.0078125, -0.0078125);
						r5.w = _ShadowMapTexture.SampleCmpLevelZero(sampler_ShadowMapTexture, r2.yzw, r3.w);
						r2.y = dot(r5.xyzw, (float4)0.25);
						r2.z = -_LightShadowData.x + 1.0;
						r2.y = r2.y * r2.z + _LightShadowData.x;
					}
					else
					{
						r2.y = 1.0;
					}
					r2.x = -r2.y + r2.x;
					r1.w = r1.w * r2.x + r2.y;
					r2.x = dot(r4.xyz, r4.xyz);
					r2.xyzw = _LightTexture0.Sample(sampler_LightTexture0, r2.xx).xyzw;
					r1.w = r1.w * r2.x;
					r2.xyz = r1.www * _LightColor0.xyz;
					r1.w = dot(v2.xyz, v2.xyz);
					r1.w = rsqrt(r1.w);
					r4.xyz = r1.www * v2.xyz;
					r0.xyz = r0.xyz * r0.www + r3.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = max(r0.w, 0.001);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					r0.w = dot(r4.xyz, r3.xyz);
					r1.w = saturate(dot(r4.xyz, r1.xyz));
					r0.x = saturate(dot(r1.xyz, r0.xyz));
					r0.y = abs(r0.w) + r1.w;
					r0.y = r0.y + 1e-05;
					r0.y = 0.5 / r0.y;
					r0.y = r0.y * 0.9999999;
					r0.y = r1.w * r0.y;
					r0.yzw = r2.xyz * r0.yyy;
					r0.x = -r0.x + 1.0;
					r1.x = r0.x * r0.x;
					r1.x = r1.x * r1.x;
					r0.x = r0.x * r1.x;
					r0.x = r0.x * 0.96 + 0.04;
					r0.xyz = r0.xxx * r0.yzw;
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
					v0.xyzw = i.SV_POSITION;
					v1.xy = i.TEXCOORD0;
					v1.z = i.TEXCOORD5;
					v2.xyz = i.TEXCOORD1;
					v3.xyz = i.TEXCOORD2;
					v4.xyz = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD4;
					o0 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0;
					r0.xyz = -v3.xyz + _WorldSpaceLightPos0.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r1.xyz = r0.www * r0.xyz;
					r2.xyz = -v3.xyz + _WorldSpaceCameraPos.xyz;
					r1.w = dot(r2.xyz, r2.xyz);
					r1.w = rsqrt(r1.w);
					r3.xyz = r1.www * r2.xyz;
					r4.xy = asfloat((uint2)((v1.xy) >= (-v1.xy)) * 0xffffffffu);
					r4.zw = frac(abs(v1.xy));
					r4.xy = (asuint(r4.xy) != 0u) ? r4.zw : -r4.zw;
					r4.xyzw = _MainTex.Sample(sampler_MainTex, r4.xy).xyzw;
					r4.xyzw = r4.xyzw + (float4)-0.5;
					r4.xyzw = asfloat((uint4)((r4.xyzw) < ((float4)0)) * 0xffffffffu);
					r4.xy = asfloat(asuint(r4.zw) | asuint(r4.xy));
					r1.w = asfloat(asuint(r4.y) | asuint(r4.x));
					if (asuint(r1.w) != 0u) discard;
					r4.xyz = v3.yyy * transpose(unity_WorldToLight)[1].xyz;
					r4.xyz = transpose(unity_WorldToLight)[0].xyz * v3.xxx + r4.xyz;
					r4.xyz = transpose(unity_WorldToLight)[2].xyz * v3.zzz + r4.xyz;
					r4.xyz = r4.xyz + transpose(unity_WorldToLight)[3].xyz;
					r5.x = transpose(unity_MatrixV)[0].z;
					r5.y = transpose(unity_MatrixV)[1].z;
					r5.z = transpose(unity_MatrixV)[2].z;
					r1.w = dot(r2.xyz, r5.xyz);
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
						r5.xyz = r2.yzw + (float3)0.0078125;
						r5.x = _ShadowMapTexture.SampleCmpLevelZero(sampler_ShadowMapTexture, r5.xyz, r3.w);
						r6.xyz = r2.yzw + float3(-0.0078125, -0.0078125, 0.0078125);
						r5.y = _ShadowMapTexture.SampleCmpLevelZero(sampler_ShadowMapTexture, r6.xyz, r3.w);
						r6.xyz = r2.yzw + float3(-0.0078125, 0.0078125, -0.0078125);
						r5.z = _ShadowMapTexture.SampleCmpLevelZero(sampler_ShadowMapTexture, r6.xyz, r3.w);
						r2.yzw = r2.yzw + float3(0.0078125, -0.0078125, -0.0078125);
						r5.w = _ShadowMapTexture.SampleCmpLevelZero(sampler_ShadowMapTexture, r2.yzw, r3.w);
						r2.y = dot(r5.xyzw, (float4)0.25);
						r2.z = -_LightShadowData.x + 1.0;
						r2.y = r2.y * r2.z + _LightShadowData.x;
					}
					else
					{
						r2.y = 1.0;
					}
					r2.x = -r2.y + r2.x;
					r1.w = r1.w * r2.x + r2.y;
					r2.x = dot(r4.xyz, r4.xyz);
					r2.xyzw = _LightTextureB0.Sample(sampler_LightTextureB0, r2.xx).xyzw;
					r4.xyzw = _LightTexture0.Sample(sampler_LightTexture0, r4.xyz).xyzw;
					r2.x = r2.x * r4.w;
					r1.w = r1.w * r2.x;
					r2.xyz = r1.www * _LightColor0.xyz;
					r1.w = dot(v2.xyz, v2.xyz);
					r1.w = rsqrt(r1.w);
					r4.xyz = r1.www * v2.xyz;
					r0.xyz = r0.xyz * r0.www + r3.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = max(r0.w, 0.001);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					r0.w = dot(r4.xyz, r3.xyz);
					r1.w = saturate(dot(r4.xyz, r1.xyz));
					r0.x = saturate(dot(r1.xyz, r0.xyz));
					r0.y = abs(r0.w) + r1.w;
					r0.y = r0.y + 1e-05;
					r0.y = 0.5 / r0.y;
					r0.y = r0.y * 0.9999999;
					r0.y = r1.w * r0.y;
					r0.yzw = r2.xyz * r0.yyy;
					r0.x = -r0.x + 1.0;
					r1.x = r0.x * r0.x;
					r1.x = r1.x * r1.x;
					r0.x = r0.x * r1.x;
					r0.x = r0.x * 0.96 + 0.04;
					r0.xyz = r0.xxx * r0.yzw;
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
					v0.xyzw = i.SV_POSITION;
					v1.xy = i.TEXCOORD0;
					v1.z = i.TEXCOORD5;
					v2.xyz = i.TEXCOORD1;
					v3.xyz = i.TEXCOORD2;
					v4.xyzw = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD4;
					o0 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0, r7 = 0, r8 = 0, r9 = 0;
					r0.xyz = -v3.xyz + _WorldSpaceLightPos0.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r1.xyz = r0.www * r0.xyz;
					r2.xyz = -v3.xyz + _WorldSpaceCameraPos.xyz;
					r1.w = dot(r2.xyz, r2.xyz);
					r1.w = rsqrt(r1.w);
					r3.xyz = r1.www * r2.xyz;
					r4.xy = asfloat((uint2)((v1.xy) >= (-v1.xy)) * 0xffffffffu);
					r4.zw = frac(abs(v1.xy));
					r4.xy = (asuint(r4.xy) != 0u) ? r4.zw : -r4.zw;
					r4.xyzw = _MainTex.Sample(sampler_MainTex, r4.xy).xyzw;
					r4.xyzw = r4.xyzw + (float4)-0.5;
					r4.xyzw = asfloat((uint4)((r4.xyzw) < ((float4)0)) * 0xffffffffu);
					r4.xy = asfloat(asuint(r4.zw) | asuint(r4.xy));
					r1.w = asfloat(asuint(r4.y) | asuint(r4.x));
					if (asuint(r1.w) != 0u) discard;
					r4.xyzw = v3.yyyy * transpose(unity_WorldToLight)[1].xyzw;
					r4.xyzw = transpose(unity_WorldToLight)[0].xyzw * v3.xxxx + r4.xyzw;
					r4.xyzw = transpose(unity_WorldToLight)[2].xyzw * v3.zzzz + r4.xyzw;
					r4.xyzw = r4.xyzw + transpose(unity_WorldToLight)[3].xyzw;
					r5.x = transpose(unity_MatrixV)[0].z;
					r5.y = transpose(unity_MatrixV)[1].z;
					r5.z = transpose(unity_MatrixV)[2].z;
					r1.w = dot(r2.xyz, r5.xyz);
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
						r5.xyzw = v3.yyyy * transpose(unity_WorldToShadow[0])[1].xyzw;
						r5.xyzw = transpose(unity_WorldToShadow[0])[0].xyzw * v3.xxxx + r5.xyzw;
						r5.xyzw = transpose(unity_WorldToShadow[0])[2].xyzw * v3.zzzz + r5.xyzw;
						r5.xyzw = r5.xyzw + transpose(unity_WorldToShadow[0])[3].xyzw;
						r2.yzw = r5.xyz / r5.www;
						r5.xy = r2.yz * _ShadowMapTexture_TexelSize.zw + (float2)0.5;
						r5.xy = floor(r5.xy);
						r2.yz = r2.yz * _ShadowMapTexture_TexelSize.zw + -r5.xy;
						r6.xyzw = r2.yyzz + float4(0.5, 1.0, 0.5, 1.0);
						r7.xw = r6.xz * r6.xz;
						r5.zw = r7.xw * (float2)0.5 + -r2.yz;
						r6.xz = -r2.yz + (float2)1.0;
						r8.xy = min(r2.yz, (float2)0);
						r6.xz = -r8.xy * r8.xy + r6.xz;
						r2.yz = max(r2.yz, (float2)0);
						r2.yz = -r2.yz * r2.yz + r6.yw;
						r8.x = r5.z;
						r8.y = r6.x;
						r8.z = r2.y;
						r8.w = r7.x;
						r8.xyzw = r8.xyzw * float4(0.44444, 0.44444, 0.44444, 0.22222);
						r7.x = r5.w;
						r7.y = r6.z;
						r7.z = r2.z;
						r6.xyzw = r7.xyzw * float4(0.44444, 0.44444, 0.44444, 0.22222);
						r7.xyzw = r8.ywyw + r8.xzxz;
						r9.xyzw = r6.yyww + r6.xxzz;
						r2.yz = r8.yw / r7.zw;
						r2.yz = r2.yz + float2(-1.5, 0.5);
						r5.zw = r6.yw / r9.yw;
						r5.zw = r5.zw + float2(-1.5, 0.5);
						r6.xy = r2.yz * _ShadowMapTexture_TexelSize.xx;
						r6.zw = r5.zw * _ShadowMapTexture_TexelSize.yy;
						r7.xyzw = r7.xyzw * r9.xyzw;
						r8.xyzw = r5.xyxy * _ShadowMapTexture_TexelSize.xyxy + r6.xzyz;
						r2.y = _ShadowMapTexture.SampleCmpLevelZero(sampler_ShadowMapTexture, r8.xy, r2.w);
						r2.z = _ShadowMapTexture.SampleCmpLevelZero(sampler_ShadowMapTexture, r8.zw, r2.w);
						r2.z = r2.z * r7.y;
						r2.y = r7.x * r2.y + r2.z;
						r5.xyzw = r5.xyxy * _ShadowMapTexture_TexelSize.xyxy + r6.xwyw;
						r2.z = _ShadowMapTexture.SampleCmpLevelZero(sampler_ShadowMapTexture, r5.xy, r2.w);
						r2.y = r7.z * r2.z + r2.y;
						r2.z = _ShadowMapTexture.SampleCmpLevelZero(sampler_ShadowMapTexture, r5.zw, r2.w);
						r2.y = r7.w * r2.z + r2.y;
						r2.z = -_LightShadowData.x + 1.0;
						r2.y = r2.y * r2.z + _LightShadowData.x;
					}
					else
					{
						r2.y = 1.0;
					}
					r2.x = -r2.y + r2.x;
					r1.w = r1.w * r2.x + r2.y;
					r2.x = asfloat((uint)((0) < (r4.z)) * 0xffffffffu);
					r2.x = asfloat(asuint(r2.x) & 0x3f800000u);
					r2.yz = r4.xy / r4.ww;
					r2.yz = r2.yz + (float2)0.5;
					r5.xyzw = _LightTexture0.Sample(sampler_LightTexture0, r2.yz).xyzw;
					r2.x = r2.x * r5.w;
					r2.y = dot(r4.xyz, r4.xyz);
					r4.xyzw = _LightTextureB0.Sample(sampler_LightTextureB0, r2.yy).xyzw;
					r2.x = r2.x * r4.x;
					r1.w = r1.w * r2.x;
					r2.xyz = r1.www * _LightColor0.xyz;
					r1.w = dot(v2.xyz, v2.xyz);
					r1.w = rsqrt(r1.w);
					r4.xyz = r1.www * v2.xyz;
					r0.xyz = r0.xyz * r0.www + r3.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = max(r0.w, 0.001);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					r0.w = dot(r4.xyz, r3.xyz);
					r1.w = saturate(dot(r4.xyz, r1.xyz));
					r0.x = saturate(dot(r1.xyz, r0.xyz));
					r0.y = abs(r0.w) + r1.w;
					r0.y = r0.y + 1e-05;
					r0.y = 0.5 / r0.y;
					r0.y = r0.y * 0.9999999;
					r0.y = r1.w * r0.y;
					r0.yzw = r2.xyz * r0.yyy;
					r0.x = -r0.x + 1.0;
					r1.x = r0.x * r0.x;
					r1.x = r1.x * r1.x;
					r0.x = r0.x * r1.x;
					r0.x = r0.x * 0.96 + 0.04;
					r0.xyz = r0.xxx * r0.yzw;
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
					v0.xyzw = i.SV_POSITION;
					v1.xy = i.TEXCOORD0;
					v1.z = i.TEXCOORD5;
					v2.xyz = i.TEXCOORD1;
					v3.xyz = i.TEXCOORD2;
					v4.xyzw = i.TEXCOORD4;
					o0 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0;
					r0.xyz = -v3.xyz + _WorldSpaceCameraPos.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r1.xyz = r0.www * r0.xyz;
					r2.xy = asfloat((uint2)((v1.xy) >= (-v1.xy)) * 0xffffffffu);
					r2.zw = frac(abs(v1.xy));
					r2.xy = (asuint(r2.xy) != 0u) ? r2.zw : -r2.zw;
					r2.xyzw = _MainTex.Sample(sampler_MainTex, r2.xy).xyzw;
					r2.xyzw = r2.xyzw + (float4)-0.5;
					r2.xyzw = asfloat((uint4)((r2.xyzw) < ((float4)0)) * 0xffffffffu);
					r2.xy = asfloat(asuint(r2.zw) | asuint(r2.xy));
					r1.w = asfloat(asuint(r2.y) | asuint(r2.x));
					if (asuint(r1.w) != 0u) discard;
					r2.x = transpose(unity_MatrixV)[0].z;
					r2.y = transpose(unity_MatrixV)[1].z;
					r2.z = transpose(unity_MatrixV)[2].z;
					r1.w = dot(r0.xyz, r2.xyz);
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
						r3.x = unity_ProbeVolumeParams.z * 0.5 + 0.75;
						r2.x = max(r2.y, r3.x);
						r2.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.xzw).xyzw;
					}
					else
					{
						r2.xyzw = (float4)1.0;
					}
					r2.x = saturate(dot(r2.xyzw, unity_OcclusionMaskSelector.xyzw));
					r2.yz = v4.xy / v4.ww;
					r3.xyzw = _ShadowMapTexture.Sample(sampler_ShadowMapTexture, r2.yz).xyzw;
					r2.x = r2.x + -r3.x;
					r1.w = r1.w * r2.x + r3.x;
					r2.xyz = r1.www * _LightColor0.xyz;
					r1.w = dot(v2.xyz, v2.xyz);
					r1.w = rsqrt(r1.w);
					r3.xyz = r1.www * v2.xyz;
					r0.xyz = r0.xyz * r0.www + _WorldSpaceLightPos0.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = max(r0.w, 0.001);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					r0.w = dot(r3.xyz, r1.xyz);
					r1.x = saturate(dot(r3.xyz, _WorldSpaceLightPos0.xyz));
					r0.x = saturate(dot(_WorldSpaceLightPos0.xyz, r0.xyz));
					r0.y = abs(r0.w) + r1.x;
					r0.y = r0.y + 1e-05;
					r0.y = 0.5 / r0.y;
					r0.y = r0.y * 0.9999999;
					r0.y = r1.x * r0.y;
					r0.yzw = r2.xyz * r0.yyy;
					r0.x = -r0.x + 1.0;
					r1.x = r0.x * r0.x;
					r1.x = r1.x * r1.x;
					r0.x = r0.x * r1.x;
					r0.x = r0.x * 0.96 + 0.04;
					r0.xyz = r0.xxx * r0.yzw;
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
					v0.xyzw = i.SV_POSITION;
					v1.xy = i.TEXCOORD0;
					v1.zw = i.TEXCOORD3;
					v2.xyz = i.TEXCOORD1;
					v2.w = i.TEXCOORD5;
					v3.xyz = i.TEXCOORD2;
					v4.xyzw = i.TEXCOORD4;
					o0 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0;
					r0.xyz = -v3.xyz + _WorldSpaceCameraPos.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r1.xyz = r0.www * r0.xyz;
					r2.xy = asfloat((uint2)((v1.xy) >= (-v1.xy)) * 0xffffffffu);
					r2.zw = frac(abs(v1.xy));
					r2.xy = (asuint(r2.xy) != 0u) ? r2.zw : -r2.zw;
					r2.xyzw = _MainTex.Sample(sampler_MainTex, r2.xy).xyzw;
					r2.xyzw = r2.xyzw + (float4)-0.5;
					r2.xyzw = asfloat((uint4)((r2.xyzw) < ((float4)0)) * 0xffffffffu);
					r2.xy = asfloat(asuint(r2.zw) | asuint(r2.xy));
					r1.w = asfloat(asuint(r2.y) | asuint(r2.x));
					if (asuint(r1.w) != 0u) discard;
					r2.xy = v3.yy * transpose(unity_WorldToLight)[1].xy;
					r2.xy = transpose(unity_WorldToLight)[0].xy * v3.xx + r2.xy;
					r2.xy = transpose(unity_WorldToLight)[2].xy * v3.zz + r2.xy;
					r2.xy = r2.xy + transpose(unity_WorldToLight)[3].xy;
					r3.x = transpose(unity_MatrixV)[0].z;
					r3.y = transpose(unity_MatrixV)[1].z;
					r3.z = transpose(unity_MatrixV)[2].z;
					r1.w = dot(r0.xyz, r3.xyz);
					r3.xyz = v3.xyz + -unity_ShadowFadeCenterAndType.xyz;
					r2.z = dot(r3.xyz, r3.xyz);
					r2.z = sqrt(r2.z);
					r2.z = -r1.w + r2.z;
					r1.w = unity_ShadowFadeCenterAndType.w * r2.z + r1.w;
					r1.w = saturate(r1.w * _LightShadowData.z + _LightShadowData.w);
					r2.z = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r2.z) != 0u)
					{
						r2.z = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r3.xyz = v3.yyy * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r3.xyz = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v3.xxx + r3.xyz;
						r3.xyz = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v3.zzz + r3.xyz;
						r3.xyz = r3.xyz + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r3.xyz = (asuint(r2.zzz) != 0u) ? r3.xyz : v3.xyz;
						r3.xyz = r3.xyz + -unity_ProbeVolumeMin.xyz;
						r3.yzw = r3.xyz * unity_ProbeVolumeSizeInv.xyz;
						r2.z = r3.y * 0.25 + 0.75;
						r2.w = unity_ProbeVolumeParams.z * 0.5 + 0.75;
						r3.x = max(r2.w, r2.z);
						r3.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r3.xzw).xyzw;
					}
					else
					{
						r3.xyzw = (float4)1.0;
					}
					r2.z = saturate(dot(r3.xyzw, unity_OcclusionMaskSelector.xyzw));
					r3.xy = v4.xy / v4.ww;
					r3.xyzw = _ShadowMapTexture.Sample(sampler_ShadowMapTexture, r3.xy).xyzw;
					r2.z = r2.z + -r3.x;
					r1.w = r1.w * r2.z + r3.x;
					r2.xyzw = _LightTexture0.Sample(sampler_LightTexture0, r2.xy).xyzw;
					r1.w = r1.w * r2.w;
					r2.xyz = r1.www * _LightColor0.xyz;
					r1.w = dot(v2.xyz, v2.xyz);
					r1.w = rsqrt(r1.w);
					r3.xyz = r1.www * v2.xyz;
					r0.xyz = r0.xyz * r0.www + _WorldSpaceLightPos0.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = max(r0.w, 0.001);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					r0.w = dot(r3.xyz, r1.xyz);
					r1.x = saturate(dot(r3.xyz, _WorldSpaceLightPos0.xyz));
					r0.x = saturate(dot(_WorldSpaceLightPos0.xyz, r0.xyz));
					r0.y = abs(r0.w) + r1.x;
					r0.y = r0.y + 1e-05;
					r0.y = 0.5 / r0.y;
					r0.y = r0.y * 0.9999999;
					r0.y = r1.x * r0.y;
					r0.yzw = r2.xyz * r0.yyy;
					r0.x = -r0.x + 1.0;
					r1.x = r0.x * r0.x;
					r1.x = r1.x * r1.x;
					r0.x = r0.x * r1.x;
					r0.x = r0.x * 0.96 + 0.04;
					r0.xyz = r0.xxx * r0.yzw;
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
					v0.xyzw = i.SV_POSITION;
					v1.xy = i.TEXCOORD0;
					v1.z = i.TEXCOORD5;
					v2.xyz = i.TEXCOORD1;
					v3.xyz = i.TEXCOORD2;
					v4.xyz = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD4;
					o0 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0;
					r0.xyz = -v3.xyz + _WorldSpaceLightPos0.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r1.xyz = r0.www * r0.xyz;
					r2.xyz = -v3.xyz + _WorldSpaceCameraPos.xyz;
					r1.w = dot(r2.xyz, r2.xyz);
					r1.w = rsqrt(r1.w);
					r3.xyz = r1.www * r2.xyz;
					r4.xy = asfloat((uint2)((v1.xy) >= (-v1.xy)) * 0xffffffffu);
					r4.zw = frac(abs(v1.xy));
					r4.xy = (asuint(r4.xy) != 0u) ? r4.zw : -r4.zw;
					r4.xyzw = _MainTex.Sample(sampler_MainTex, r4.xy).xyzw;
					r4.xyzw = r4.xyzw + (float4)-0.5;
					r4.xyzw = asfloat((uint4)((r4.xyzw) < ((float4)0)) * 0xffffffffu);
					r4.xy = asfloat(asuint(r4.zw) | asuint(r4.xy));
					r1.w = asfloat(asuint(r4.y) | asuint(r4.x));
					if (asuint(r1.w) != 0u) discard;
					r4.xyz = v3.yyy * transpose(unity_WorldToLight)[1].xyz;
					r4.xyz = transpose(unity_WorldToLight)[0].xyz * v3.xxx + r4.xyz;
					r4.xyz = transpose(unity_WorldToLight)[2].xyz * v3.zzz + r4.xyz;
					r4.xyz = r4.xyz + transpose(unity_WorldToLight)[3].xyz;
					r5.x = transpose(unity_MatrixV)[0].z;
					r5.y = transpose(unity_MatrixV)[1].z;
					r5.z = transpose(unity_MatrixV)[2].z;
					r1.w = dot(r2.xyz, r5.xyz);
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
					r2.x = dot(r4.xyz, r4.xyz);
					r2.xyzw = _LightTexture0.Sample(sampler_LightTexture0, r2.xx).xyzw;
					r1.w = r1.w * r2.x;
					r2.xyz = r1.www * _LightColor0.xyz;
					r1.w = dot(v2.xyz, v2.xyz);
					r1.w = rsqrt(r1.w);
					r4.xyz = r1.www * v2.xyz;
					r0.xyz = r0.xyz * r0.www + r3.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = max(r0.w, 0.001);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					r0.w = dot(r4.xyz, r3.xyz);
					r1.w = saturate(dot(r4.xyz, r1.xyz));
					r0.x = saturate(dot(r1.xyz, r0.xyz));
					r0.y = abs(r0.w) + r1.w;
					r0.y = r0.y + 1e-05;
					r0.y = 0.5 / r0.y;
					r0.y = r0.y * 0.9999999;
					r0.y = r1.w * r0.y;
					r0.yzw = r2.xyz * r0.yyy;
					r0.x = -r0.x + 1.0;
					r1.x = r0.x * r0.x;
					r1.x = r1.x * r1.x;
					r0.x = r0.x * r1.x;
					r0.x = r0.x * 0.96 + 0.04;
					r0.xyz = r0.xxx * r0.yzw;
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
					v0.xyzw = i.SV_POSITION;
					v1.xy = i.TEXCOORD0;
					v1.z = i.TEXCOORD5;
					v2.xyz = i.TEXCOORD1;
					v3.xyz = i.TEXCOORD2;
					v4.xyz = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD4;
					o0 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0;
					r0.xyz = -v3.xyz + _WorldSpaceLightPos0.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r1.xyz = r0.www * r0.xyz;
					r2.xyz = -v3.xyz + _WorldSpaceCameraPos.xyz;
					r1.w = dot(r2.xyz, r2.xyz);
					r1.w = rsqrt(r1.w);
					r3.xyz = r1.www * r2.xyz;
					r4.xy = asfloat((uint2)((v1.xy) >= (-v1.xy)) * 0xffffffffu);
					r4.zw = frac(abs(v1.xy));
					r4.xy = (asuint(r4.xy) != 0u) ? r4.zw : -r4.zw;
					r4.xyzw = _MainTex.Sample(sampler_MainTex, r4.xy).xyzw;
					r4.xyzw = r4.xyzw + (float4)-0.5;
					r4.xyzw = asfloat((uint4)((r4.xyzw) < ((float4)0)) * 0xffffffffu);
					r4.xy = asfloat(asuint(r4.zw) | asuint(r4.xy));
					r1.w = asfloat(asuint(r4.y) | asuint(r4.x));
					if (asuint(r1.w) != 0u) discard;
					r4.xyz = v3.yyy * transpose(unity_WorldToLight)[1].xyz;
					r4.xyz = transpose(unity_WorldToLight)[0].xyz * v3.xxx + r4.xyz;
					r4.xyz = transpose(unity_WorldToLight)[2].xyz * v3.zzz + r4.xyz;
					r4.xyz = r4.xyz + transpose(unity_WorldToLight)[3].xyz;
					r5.x = transpose(unity_MatrixV)[0].z;
					r5.y = transpose(unity_MatrixV)[1].z;
					r5.z = transpose(unity_MatrixV)[2].z;
					r1.w = dot(r2.xyz, r5.xyz);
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
					r2.x = dot(r4.xyz, r4.xyz);
					r2.xyzw = _LightTextureB0.Sample(sampler_LightTextureB0, r2.xx).xyzw;
					r4.xyzw = _LightTexture0.Sample(sampler_LightTexture0, r4.xyz).xyzw;
					r2.x = r2.x * r4.w;
					r1.w = r1.w * r2.x;
					r2.xyz = r1.www * _LightColor0.xyz;
					r1.w = dot(v2.xyz, v2.xyz);
					r1.w = rsqrt(r1.w);
					r4.xyz = r1.www * v2.xyz;
					r0.xyz = r0.xyz * r0.www + r3.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = max(r0.w, 0.001);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					r0.w = dot(r4.xyz, r3.xyz);
					r1.w = saturate(dot(r4.xyz, r1.xyz));
					r0.x = saturate(dot(r1.xyz, r0.xyz));
					r0.y = abs(r0.w) + r1.w;
					r0.y = r0.y + 1e-05;
					r0.y = 0.5 / r0.y;
					r0.y = r0.y * 0.9999999;
					r0.y = r1.w * r0.y;
					r0.yzw = r2.xyz * r0.yyy;
					r0.x = -r0.x + 1.0;
					r1.x = r0.x * r0.x;
					r1.x = r1.x * r1.x;
					r0.x = r0.x * r1.x;
					r0.x = r0.x * 0.96 + 0.04;
					r0.xyz = r0.xxx * r0.yzw;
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
					v0.xyzw = i.SV_POSITION;
					v1.xy = i.TEXCOORD0;
					v1.z = i.TEXCOORD5;
					v2.xyz = i.TEXCOORD1;
					v3.xyz = i.TEXCOORD2;
					v4.xyzw = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD4;
					o0 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0;
					r0.xyz = -v3.xyz + _WorldSpaceLightPos0.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r1.xyz = r0.www * r0.xyz;
					r2.xyz = -v3.xyz + _WorldSpaceCameraPos.xyz;
					r1.w = dot(r2.xyz, r2.xyz);
					r1.w = rsqrt(r1.w);
					r3.xyz = r1.www * r2.xyz;
					r4.xy = asfloat((uint2)((v1.xy) >= (-v1.xy)) * 0xffffffffu);
					r4.zw = frac(abs(v1.xy));
					r4.xy = (asuint(r4.xy) != 0u) ? r4.zw : -r4.zw;
					r4.xyzw = _MainTex.Sample(sampler_MainTex, r4.xy).xyzw;
					r4.xyzw = r4.xyzw + (float4)-0.5;
					r4.xyzw = asfloat((uint4)((r4.xyzw) < ((float4)0)) * 0xffffffffu);
					r4.xy = asfloat(asuint(r4.zw) | asuint(r4.xy));
					r1.w = asfloat(asuint(r4.y) | asuint(r4.x));
					if (asuint(r1.w) != 0u) discard;
					r4.xyzw = v3.yyyy * transpose(unity_WorldToLight)[1].xyzw;
					r4.xyzw = transpose(unity_WorldToLight)[0].xyzw * v3.xxxx + r4.xyzw;
					r4.xyzw = transpose(unity_WorldToLight)[2].xyzw * v3.zzzz + r4.xyzw;
					r4.xyzw = r4.xyzw + transpose(unity_WorldToLight)[3].xyzw;
					r5.x = transpose(unity_MatrixV)[0].z;
					r5.y = transpose(unity_MatrixV)[1].z;
					r5.z = transpose(unity_MatrixV)[2].z;
					r1.w = dot(r2.xyz, r5.xyz);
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
					r5.xyzw = v3.yyyy * transpose(unity_WorldToShadow[0])[1].xyzw;
					r5.xyzw = transpose(unity_WorldToShadow[0])[0].xyzw * v3.xxxx + r5.xyzw;
					r5.xyzw = transpose(unity_WorldToShadow[0])[2].xyzw * v3.zzzz + r5.xyzw;
					r5.xyzw = r5.xyzw + transpose(unity_WorldToShadow[0])[3].xyzw;
					r2.yzw = r5.xyz / r5.www;
					r2.y = _ShadowMapTexture.SampleCmpLevelZero(sampler_ShadowMapTexture, r2.yz, r2.w);
					r2.z = -_LightShadowData.x + 1.0;
					r2.y = r2.y * r2.z + _LightShadowData.x;
					r2.x = -r2.y + r2.x;
					r1.w = r1.w * r2.x + r2.y;
					r2.x = asfloat((uint)((0) < (r4.z)) * 0xffffffffu);
					r2.x = asfloat(asuint(r2.x) & 0x3f800000u);
					r2.yz = r4.xy / r4.ww;
					r2.yz = r2.yz + (float2)0.5;
					r5.xyzw = _LightTexture0.Sample(sampler_LightTexture0, r2.yz).xyzw;
					r2.x = r2.x * r5.w;
					r2.y = dot(r4.xyz, r4.xyz);
					r4.xyzw = _LightTextureB0.Sample(sampler_LightTextureB0, r2.yy).xyzw;
					r2.x = r2.x * r4.x;
					r1.w = r1.w * r2.x;
					r2.xyz = r1.www * _LightColor0.xyz;
					r1.w = dot(v2.xyz, v2.xyz);
					r1.w = rsqrt(r1.w);
					r4.xyz = r1.www * v2.xyz;
					r0.xyz = r0.xyz * r0.www + r3.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = max(r0.w, 0.001);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					r0.w = dot(r4.xyz, r3.xyz);
					r1.w = saturate(dot(r4.xyz, r1.xyz));
					r0.x = saturate(dot(r1.xyz, r0.xyz));
					r0.y = abs(r0.w) + r1.w;
					r0.y = r0.y + 1e-05;
					r0.y = 0.5 / r0.y;
					r0.y = r0.y * 0.9999999;
					r0.y = r1.w * r0.y;
					r0.yzw = r2.xyz * r0.yyy;
					r0.x = -r0.x + 1.0;
					r1.x = r0.x * r0.x;
					r1.x = r1.x * r1.x;
					r0.x = r0.x * r1.x;
					r0.x = r0.x * 0.96 + 0.04;
					r0.xyz = r0.xxx * r0.yzw;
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
					v0.xyzw = i.SV_POSITION;
					v1.xy = i.TEXCOORD0;
					v2.xyz = i.TEXCOORD1;
					v3.xyz = i.TEXCOORD2;
					v4.xyz = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD4;
					o0 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0;
					r0.xyz = -v3.xyz + _WorldSpaceLightPos0.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r1.xyz = r0.www * r0.xyz;
					r2.xyz = -v3.xyz + _WorldSpaceCameraPos.xyz;
					r1.w = dot(r2.xyz, r2.xyz);
					r1.w = rsqrt(r1.w);
					r3.xyz = r1.www * r2.xyz;
					r4.xy = asfloat((uint2)((v1.xy) >= (-v1.xy)) * 0xffffffffu);
					r4.zw = frac(abs(v1.xy));
					r4.xy = (asuint(r4.xy) != 0u) ? r4.zw : -r4.zw;
					r4.xyzw = _MainTex.Sample(sampler_MainTex, r4.xy).xyzw;
					r4.xyzw = r4.xyzw + (float4)-0.5;
					r4.xyzw = asfloat((uint4)((r4.xyzw) < ((float4)0)) * 0xffffffffu);
					r4.xy = asfloat(asuint(r4.zw) | asuint(r4.xy));
					r1.w = asfloat(asuint(r4.y) | asuint(r4.x));
					if (asuint(r1.w) != 0u) discard;
					r4.xyz = v3.yyy * transpose(unity_WorldToLight)[1].xyz;
					r4.xyz = transpose(unity_WorldToLight)[0].xyz * v3.xxx + r4.xyz;
					r4.xyz = transpose(unity_WorldToLight)[2].xyz * v3.zzz + r4.xyz;
					r4.xyz = r4.xyz + transpose(unity_WorldToLight)[3].xyz;
					r5.x = transpose(unity_MatrixV)[0].z;
					r5.y = transpose(unity_MatrixV)[1].z;
					r5.z = transpose(unity_MatrixV)[2].z;
					r1.w = dot(r2.xyz, r5.xyz);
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
						r5.xyz = r2.yzw + (float3)0.0078125;
						r5.x = _ShadowMapTexture.SampleCmpLevelZero(sampler_ShadowMapTexture, r5.xyz, r3.w);
						r6.xyz = r2.yzw + float3(-0.0078125, -0.0078125, 0.0078125);
						r5.y = _ShadowMapTexture.SampleCmpLevelZero(sampler_ShadowMapTexture, r6.xyz, r3.w);
						r6.xyz = r2.yzw + float3(-0.0078125, 0.0078125, -0.0078125);
						r5.z = _ShadowMapTexture.SampleCmpLevelZero(sampler_ShadowMapTexture, r6.xyz, r3.w);
						r2.yzw = r2.yzw + float3(0.0078125, -0.0078125, -0.0078125);
						r5.w = _ShadowMapTexture.SampleCmpLevelZero(sampler_ShadowMapTexture, r2.yzw, r3.w);
						r2.y = dot(r5.xyzw, (float4)0.25);
						r2.z = -_LightShadowData.x + 1.0;
						r2.y = r2.y * r2.z + _LightShadowData.x;
					}
					else
					{
						r2.y = 1.0;
					}
					r2.x = -r2.y + r2.x;
					r1.w = r1.w * r2.x + r2.y;
					r2.x = dot(r4.xyz, r4.xyz);
					r2.xyzw = _LightTexture0.Sample(sampler_LightTexture0, r2.xx).xyzw;
					r1.w = r1.w * r2.x;
					r2.xyz = r1.www * _LightColor0.xyz;
					r1.w = dot(v2.xyz, v2.xyz);
					r1.w = rsqrt(r1.w);
					r4.xyz = r1.www * v2.xyz;
					r0.xyz = r0.xyz * r0.www + r3.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = max(r0.w, 0.001);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					r0.w = dot(r4.xyz, r3.xyz);
					r1.w = saturate(dot(r4.xyz, r1.xyz));
					r0.x = saturate(dot(r1.xyz, r0.xyz));
					r0.y = abs(r0.w) + r1.w;
					r0.y = r0.y + 1e-05;
					r0.y = 0.5 / r0.y;
					r0.y = r0.y * 0.9999999;
					r0.y = r1.w * r0.y;
					r0.yzw = r2.xyz * r0.yyy;
					r0.x = -r0.x + 1.0;
					r1.x = r0.x * r0.x;
					r1.x = r1.x * r1.x;
					r0.x = r0.x * r1.x;
					r0.x = r0.x * 0.96 + 0.04;
					o0.xyz = r0.xxx * r0.yzw;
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
					v0.xyzw = i.SV_POSITION;
					v1.xy = i.TEXCOORD0;
					v2.xyz = i.TEXCOORD1;
					v3.xyz = i.TEXCOORD2;
					v4.xyz = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD4;
					o0 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0;
					r0.xyz = -v3.xyz + _WorldSpaceLightPos0.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r1.xyz = r0.www * r0.xyz;
					r2.xyz = -v3.xyz + _WorldSpaceCameraPos.xyz;
					r1.w = dot(r2.xyz, r2.xyz);
					r1.w = rsqrt(r1.w);
					r3.xyz = r1.www * r2.xyz;
					r4.xy = asfloat((uint2)((v1.xy) >= (-v1.xy)) * 0xffffffffu);
					r4.zw = frac(abs(v1.xy));
					r4.xy = (asuint(r4.xy) != 0u) ? r4.zw : -r4.zw;
					r4.xyzw = _MainTex.Sample(sampler_MainTex, r4.xy).xyzw;
					r4.xyzw = r4.xyzw + (float4)-0.5;
					r4.xyzw = asfloat((uint4)((r4.xyzw) < ((float4)0)) * 0xffffffffu);
					r4.xy = asfloat(asuint(r4.zw) | asuint(r4.xy));
					r1.w = asfloat(asuint(r4.y) | asuint(r4.x));
					if (asuint(r1.w) != 0u) discard;
					r4.xyz = v3.yyy * transpose(unity_WorldToLight)[1].xyz;
					r4.xyz = transpose(unity_WorldToLight)[0].xyz * v3.xxx + r4.xyz;
					r4.xyz = transpose(unity_WorldToLight)[2].xyz * v3.zzz + r4.xyz;
					r4.xyz = r4.xyz + transpose(unity_WorldToLight)[3].xyz;
					r5.x = transpose(unity_MatrixV)[0].z;
					r5.y = transpose(unity_MatrixV)[1].z;
					r5.z = transpose(unity_MatrixV)[2].z;
					r1.w = dot(r2.xyz, r5.xyz);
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
						r5.xyz = r2.yzw + (float3)0.0078125;
						r5.x = _ShadowMapTexture.SampleCmpLevelZero(sampler_ShadowMapTexture, r5.xyz, r3.w);
						r6.xyz = r2.yzw + float3(-0.0078125, -0.0078125, 0.0078125);
						r5.y = _ShadowMapTexture.SampleCmpLevelZero(sampler_ShadowMapTexture, r6.xyz, r3.w);
						r6.xyz = r2.yzw + float3(-0.0078125, 0.0078125, -0.0078125);
						r5.z = _ShadowMapTexture.SampleCmpLevelZero(sampler_ShadowMapTexture, r6.xyz, r3.w);
						r2.yzw = r2.yzw + float3(0.0078125, -0.0078125, -0.0078125);
						r5.w = _ShadowMapTexture.SampleCmpLevelZero(sampler_ShadowMapTexture, r2.yzw, r3.w);
						r2.y = dot(r5.xyzw, (float4)0.25);
						r2.z = -_LightShadowData.x + 1.0;
						r2.y = r2.y * r2.z + _LightShadowData.x;
					}
					else
					{
						r2.y = 1.0;
					}
					r2.x = -r2.y + r2.x;
					r1.w = r1.w * r2.x + r2.y;
					r2.x = dot(r4.xyz, r4.xyz);
					r2.xyzw = _LightTextureB0.Sample(sampler_LightTextureB0, r2.xx).xyzw;
					r4.xyzw = _LightTexture0.Sample(sampler_LightTexture0, r4.xyz).xyzw;
					r2.x = r2.x * r4.w;
					r1.w = r1.w * r2.x;
					r2.xyz = r1.www * _LightColor0.xyz;
					r1.w = dot(v2.xyz, v2.xyz);
					r1.w = rsqrt(r1.w);
					r4.xyz = r1.www * v2.xyz;
					r0.xyz = r0.xyz * r0.www + r3.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = max(r0.w, 0.001);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					r0.w = dot(r4.xyz, r3.xyz);
					r1.w = saturate(dot(r4.xyz, r1.xyz));
					r0.x = saturate(dot(r1.xyz, r0.xyz));
					r0.y = abs(r0.w) + r1.w;
					r0.y = r0.y + 1e-05;
					r0.y = 0.5 / r0.y;
					r0.y = r0.y * 0.9999999;
					r0.y = r1.w * r0.y;
					r0.yzw = r2.xyz * r0.yyy;
					r0.x = -r0.x + 1.0;
					r1.x = r0.x * r0.x;
					r1.x = r1.x * r1.x;
					r0.x = r0.x * r1.x;
					r0.x = r0.x * 0.96 + 0.04;
					o0.xyz = r0.xxx * r0.yzw;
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
					v0.xyzw = i.SV_POSITION;
					v1.xy = i.TEXCOORD0;
					v2.xyz = i.TEXCOORD1;
					v3.xyz = i.TEXCOORD2;
					v4.xyzw = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD4;
					o0 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0, r7 = 0, r8 = 0, r9 = 0;
					r0.xyz = -v3.xyz + _WorldSpaceLightPos0.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r1.xyz = r0.www * r0.xyz;
					r2.xyz = -v3.xyz + _WorldSpaceCameraPos.xyz;
					r1.w = dot(r2.xyz, r2.xyz);
					r1.w = rsqrt(r1.w);
					r3.xyz = r1.www * r2.xyz;
					r4.xy = asfloat((uint2)((v1.xy) >= (-v1.xy)) * 0xffffffffu);
					r4.zw = frac(abs(v1.xy));
					r4.xy = (asuint(r4.xy) != 0u) ? r4.zw : -r4.zw;
					r4.xyzw = _MainTex.Sample(sampler_MainTex, r4.xy).xyzw;
					r4.xyzw = r4.xyzw + (float4)-0.5;
					r4.xyzw = asfloat((uint4)((r4.xyzw) < ((float4)0)) * 0xffffffffu);
					r4.xy = asfloat(asuint(r4.zw) | asuint(r4.xy));
					r1.w = asfloat(asuint(r4.y) | asuint(r4.x));
					if (asuint(r1.w) != 0u) discard;
					r4.xyzw = v3.yyyy * transpose(unity_WorldToLight)[1].xyzw;
					r4.xyzw = transpose(unity_WorldToLight)[0].xyzw * v3.xxxx + r4.xyzw;
					r4.xyzw = transpose(unity_WorldToLight)[2].xyzw * v3.zzzz + r4.xyzw;
					r4.xyzw = r4.xyzw + transpose(unity_WorldToLight)[3].xyzw;
					r5.x = transpose(unity_MatrixV)[0].z;
					r5.y = transpose(unity_MatrixV)[1].z;
					r5.z = transpose(unity_MatrixV)[2].z;
					r1.w = dot(r2.xyz, r5.xyz);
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
						r5.xyzw = v3.yyyy * transpose(unity_WorldToShadow[0])[1].xyzw;
						r5.xyzw = transpose(unity_WorldToShadow[0])[0].xyzw * v3.xxxx + r5.xyzw;
						r5.xyzw = transpose(unity_WorldToShadow[0])[2].xyzw * v3.zzzz + r5.xyzw;
						r5.xyzw = r5.xyzw + transpose(unity_WorldToShadow[0])[3].xyzw;
						r2.yzw = r5.xyz / r5.www;
						r5.xy = r2.yz * _ShadowMapTexture_TexelSize.zw + (float2)0.5;
						r5.xy = floor(r5.xy);
						r2.yz = r2.yz * _ShadowMapTexture_TexelSize.zw + -r5.xy;
						r6.xyzw = r2.yyzz + float4(0.5, 1.0, 0.5, 1.0);
						r7.xw = r6.xz * r6.xz;
						r5.zw = r7.xw * (float2)0.5 + -r2.yz;
						r6.xz = -r2.yz + (float2)1.0;
						r8.xy = min(r2.yz, (float2)0);
						r6.xz = -r8.xy * r8.xy + r6.xz;
						r2.yz = max(r2.yz, (float2)0);
						r2.yz = -r2.yz * r2.yz + r6.yw;
						r8.x = r5.z;
						r8.y = r6.x;
						r8.z = r2.y;
						r8.w = r7.x;
						r8.xyzw = r8.xyzw * float4(0.44444, 0.44444, 0.44444, 0.22222);
						r7.x = r5.w;
						r7.y = r6.z;
						r7.z = r2.z;
						r6.xyzw = r7.xyzw * float4(0.44444, 0.44444, 0.44444, 0.22222);
						r7.xyzw = r8.ywyw + r8.xzxz;
						r9.xyzw = r6.yyww + r6.xxzz;
						r2.yz = r8.yw / r7.zw;
						r2.yz = r2.yz + float2(-1.5, 0.5);
						r5.zw = r6.yw / r9.yw;
						r5.zw = r5.zw + float2(-1.5, 0.5);
						r6.xy = r2.yz * _ShadowMapTexture_TexelSize.xx;
						r6.zw = r5.zw * _ShadowMapTexture_TexelSize.yy;
						r7.xyzw = r7.xyzw * r9.xyzw;
						r8.xyzw = r5.xyxy * _ShadowMapTexture_TexelSize.xyxy + r6.xzyz;
						r2.y = _ShadowMapTexture.SampleCmpLevelZero(sampler_ShadowMapTexture, r8.xy, r2.w);
						r2.z = _ShadowMapTexture.SampleCmpLevelZero(sampler_ShadowMapTexture, r8.zw, r2.w);
						r2.z = r2.z * r7.y;
						r2.y = r7.x * r2.y + r2.z;
						r5.xyzw = r5.xyxy * _ShadowMapTexture_TexelSize.xyxy + r6.xwyw;
						r2.z = _ShadowMapTexture.SampleCmpLevelZero(sampler_ShadowMapTexture, r5.xy, r2.w);
						r2.y = r7.z * r2.z + r2.y;
						r2.z = _ShadowMapTexture.SampleCmpLevelZero(sampler_ShadowMapTexture, r5.zw, r2.w);
						r2.y = r7.w * r2.z + r2.y;
						r2.z = -_LightShadowData.x + 1.0;
						r2.y = r2.y * r2.z + _LightShadowData.x;
					}
					else
					{
						r2.y = 1.0;
					}
					r2.x = -r2.y + r2.x;
					r1.w = r1.w * r2.x + r2.y;
					r2.x = asfloat((uint)((0) < (r4.z)) * 0xffffffffu);
					r2.x = asfloat(asuint(r2.x) & 0x3f800000u);
					r2.yz = r4.xy / r4.ww;
					r2.yz = r2.yz + (float2)0.5;
					r5.xyzw = _LightTexture0.Sample(sampler_LightTexture0, r2.yz).xyzw;
					r2.x = r2.x * r5.w;
					r2.y = dot(r4.xyz, r4.xyz);
					r4.xyzw = _LightTextureB0.Sample(sampler_LightTextureB0, r2.yy).xyzw;
					r2.x = r2.x * r4.x;
					r1.w = r1.w * r2.x;
					r2.xyz = r1.www * _LightColor0.xyz;
					r1.w = dot(v2.xyz, v2.xyz);
					r1.w = rsqrt(r1.w);
					r4.xyz = r1.www * v2.xyz;
					r0.xyz = r0.xyz * r0.www + r3.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = max(r0.w, 0.001);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					r0.w = dot(r4.xyz, r3.xyz);
					r1.w = saturate(dot(r4.xyz, r1.xyz));
					r0.x = saturate(dot(r1.xyz, r0.xyz));
					r0.y = abs(r0.w) + r1.w;
					r0.y = r0.y + 1e-05;
					r0.y = 0.5 / r0.y;
					r0.y = r0.y * 0.9999999;
					r0.y = r1.w * r0.y;
					r0.yzw = r2.xyz * r0.yyy;
					r0.x = -r0.x + 1.0;
					r1.x = r0.x * r0.x;
					r1.x = r1.x * r1.x;
					r0.x = r0.x * r1.x;
					r0.x = r0.x * 0.96 + 0.04;
					o0.xyz = r0.xxx * r0.yzw;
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
					v0.xyzw = i.SV_POSITION;
					v1.xy = i.TEXCOORD0;
					v1.z = i.TEXCOORD5;
					v2.xyz = i.TEXCOORD1;
					v3.xyz = i.TEXCOORD2;
					v4.xyzw = i.TEXCOORD4;
					o0 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0;
					r0.xyz = -v3.xyz + _WorldSpaceCameraPos.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r1.xyz = r0.www * r0.xyz;
					r2.xy = asfloat((uint2)((v1.xy) >= (-v1.xy)) * 0xffffffffu);
					r2.zw = frac(abs(v1.xy));
					r2.xy = (asuint(r2.xy) != 0u) ? r2.zw : -r2.zw;
					r2.xyzw = _MainTex.Sample(sampler_MainTex, r2.xy).xyzw;
					r2.xyzw = r2.xyzw + (float4)-0.5;
					r2.xyzw = asfloat((uint4)((r2.xyzw) < ((float4)0)) * 0xffffffffu);
					r2.xy = asfloat(asuint(r2.zw) | asuint(r2.xy));
					r1.w = asfloat(asuint(r2.y) | asuint(r2.x));
					if (asuint(r1.w) != 0u) discard;
					r1.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r1.w) != 0u)
					{
						r1.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r2.xyz = v3.yyy * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r2.xyz = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v3.xxx + r2.xyz;
						r2.xyz = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v3.zzz + r2.xyz;
						r2.xyz = r2.xyz + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r2.xyz = (asuint(r1.www) != 0u) ? r2.xyz : v3.xyz;
						r2.xyz = r2.xyz + -unity_ProbeVolumeMin.xyz;
						r2.yzw = r2.xyz * unity_ProbeVolumeSizeInv.xyz;
						r1.w = r2.y * 0.25 + 0.75;
						r2.y = unity_ProbeVolumeParams.z * 0.5 + 0.75;
						r2.x = max(r1.w, r2.y);
						r2.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.xzw).xyzw;
					}
					else
					{
						r2.xyzw = (float4)1.0;
					}
					r1.w = saturate(dot(r2.xyzw, unity_OcclusionMaskSelector.xyzw));
					r2.xyz = r1.www * _LightColor0.xyz;
					r1.w = dot(v2.xyz, v2.xyz);
					r1.w = rsqrt(r1.w);
					r3.xyz = r1.www * v2.xyz;
					r0.xyz = r0.xyz * r0.www + _WorldSpaceLightPos0.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = max(r0.w, 0.001);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					r0.w = dot(r3.xyz, r1.xyz);
					r1.x = saturate(dot(r3.xyz, _WorldSpaceLightPos0.xyz));
					r0.x = saturate(dot(_WorldSpaceLightPos0.xyz, r0.xyz));
					r0.y = abs(r0.w) + r1.x;
					r0.y = r0.y + 1e-05;
					r0.y = 0.5 / r0.y;
					r0.y = r0.y * 0.9999999;
					r0.y = r1.x * r0.y;
					r0.yzw = r2.xyz * r0.yyy;
					r0.x = -r0.x + 1.0;
					r1.x = r0.x * r0.x;
					r1.x = r1.x * r1.x;
					r0.x = r0.x * r1.x;
					r0.x = r0.x * 0.96 + 0.04;
					r0.xyz = r0.xxx * r0.yzw;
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
					v0.xyzw = i.SV_POSITION;
					v1.xy = i.TEXCOORD0;
					v2.xyz = i.TEXCOORD1;
					v3.xyz = i.TEXCOORD2;
					v4.xyzw = i.TEXCOORD4;
					o0 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0;
					r0.xyz = -v3.xyz + _WorldSpaceCameraPos.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r1.xyz = r0.www * r0.xyz;
					r2.xy = asfloat((uint2)((v1.xy) >= (-v1.xy)) * 0xffffffffu);
					r2.zw = frac(abs(v1.xy));
					r2.xy = (asuint(r2.xy) != 0u) ? r2.zw : -r2.zw;
					r2.xyzw = _MainTex.Sample(sampler_MainTex, r2.xy).xyzw;
					r2.xyzw = r2.xyzw + (float4)-0.5;
					r2.xyzw = asfloat((uint4)((r2.xyzw) < ((float4)0)) * 0xffffffffu);
					r2.xy = asfloat(asuint(r2.zw) | asuint(r2.xy));
					r1.w = asfloat(asuint(r2.y) | asuint(r2.x));
					if (asuint(r1.w) != 0u) discard;
					r2.x = transpose(unity_MatrixV)[0].z;
					r2.y = transpose(unity_MatrixV)[1].z;
					r2.z = transpose(unity_MatrixV)[2].z;
					r1.w = dot(r0.xyz, r2.xyz);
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
						r3.x = unity_ProbeVolumeParams.z * 0.5 + 0.75;
						r2.x = max(r2.y, r3.x);
						r2.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.xzw).xyzw;
					}
					else
					{
						r2.xyzw = (float4)1.0;
					}
					r2.x = saturate(dot(r2.xyzw, unity_OcclusionMaskSelector.xyzw));
					r2.yz = v4.xy / v4.ww;
					r3.xyzw = _ShadowMapTexture.Sample(sampler_ShadowMapTexture, r2.yz).xyzw;
					r2.x = r2.x + -r3.x;
					r1.w = r1.w * r2.x + r3.x;
					r2.xyz = r1.www * _LightColor0.xyz;
					r1.w = dot(v2.xyz, v2.xyz);
					r1.w = rsqrt(r1.w);
					r3.xyz = r1.www * v2.xyz;
					r0.xyz = r0.xyz * r0.www + _WorldSpaceLightPos0.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = max(r0.w, 0.001);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					r0.w = dot(r3.xyz, r1.xyz);
					r1.x = saturate(dot(r3.xyz, _WorldSpaceLightPos0.xyz));
					r0.x = saturate(dot(_WorldSpaceLightPos0.xyz, r0.xyz));
					r0.y = abs(r0.w) + r1.x;
					r0.y = r0.y + 1e-05;
					r0.y = 0.5 / r0.y;
					r0.y = r0.y * 0.9999999;
					r0.y = r1.x * r0.y;
					r0.yzw = r2.xyz * r0.yyy;
					r0.x = -r0.x + 1.0;
					r1.x = r0.x * r0.x;
					r1.x = r1.x * r1.x;
					r0.x = r0.x * r1.x;
					r0.x = r0.x * 0.96 + 0.04;
					o0.xyz = r0.xxx * r0.yzw;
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
					v0.xyzw = i.SV_POSITION;
					v1.xy = i.TEXCOORD0;
					v1.zw = i.TEXCOORD3;
					v2.xyz = i.TEXCOORD1;
					v2.w = i.TEXCOORD5;
					v3.xyz = i.TEXCOORD2;
					v4.xyzw = i.TEXCOORD4;
					o0 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0;
					r0.xyz = -v3.xyz + _WorldSpaceCameraPos.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r1.xyz = r0.www * r0.xyz;
					r2.xy = asfloat((uint2)((v1.xy) >= (-v1.xy)) * 0xffffffffu);
					r2.zw = frac(abs(v1.xy));
					r2.xy = (asuint(r2.xy) != 0u) ? r2.zw : -r2.zw;
					r2.xyzw = _MainTex.Sample(sampler_MainTex, r2.xy).xyzw;
					r2.xyzw = r2.xyzw + (float4)-0.5;
					r2.xyzw = asfloat((uint4)((r2.xyzw) < ((float4)0)) * 0xffffffffu);
					r2.xy = asfloat(asuint(r2.zw) | asuint(r2.xy));
					r1.w = asfloat(asuint(r2.y) | asuint(r2.x));
					if (asuint(r1.w) != 0u) discard;
					r2.xy = v3.yy * transpose(unity_WorldToLight)[1].xy;
					r2.xy = transpose(unity_WorldToLight)[0].xy * v3.xx + r2.xy;
					r2.xy = transpose(unity_WorldToLight)[2].xy * v3.zz + r2.xy;
					r2.xy = r2.xy + transpose(unity_WorldToLight)[3].xy;
					r1.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r1.w) != 0u)
					{
						r1.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r3.xyz = v3.yyy * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r3.xyz = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v3.xxx + r3.xyz;
						r3.xyz = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v3.zzz + r3.xyz;
						r3.xyz = r3.xyz + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r3.xyz = (asuint(r1.www) != 0u) ? r3.xyz : v3.xyz;
						r3.xyz = r3.xyz + -unity_ProbeVolumeMin.xyz;
						r3.yzw = r3.xyz * unity_ProbeVolumeSizeInv.xyz;
						r1.w = r3.y * 0.25 + 0.75;
						r2.z = unity_ProbeVolumeParams.z * 0.5 + 0.75;
						r3.x = max(r1.w, r2.z);
						r3.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r3.xzw).xyzw;
					}
					else
					{
						r3.xyzw = (float4)1.0;
					}
					r1.w = saturate(dot(r3.xyzw, unity_OcclusionMaskSelector.xyzw));
					r2.xyzw = _LightTexture0.Sample(sampler_LightTexture0, r2.xy).xyzw;
					r1.w = r1.w * r2.w;
					r2.xyz = r1.www * _LightColor0.xyz;
					r1.w = dot(v2.xyz, v2.xyz);
					r1.w = rsqrt(r1.w);
					r3.xyz = r1.www * v2.xyz;
					r0.xyz = r0.xyz * r0.www + _WorldSpaceLightPos0.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = max(r0.w, 0.001);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					r0.w = dot(r3.xyz, r1.xyz);
					r1.x = saturate(dot(r3.xyz, _WorldSpaceLightPos0.xyz));
					r0.x = saturate(dot(_WorldSpaceLightPos0.xyz, r0.xyz));
					r0.y = abs(r0.w) + r1.x;
					r0.y = r0.y + 1e-05;
					r0.y = 0.5 / r0.y;
					r0.y = r0.y * 0.9999999;
					r0.y = r1.x * r0.y;
					r0.yzw = r2.xyz * r0.yyy;
					r0.x = -r0.x + 1.0;
					r1.x = r0.x * r0.x;
					r1.x = r1.x * r1.x;
					r0.x = r0.x * r1.x;
					r0.x = r0.x * 0.96 + 0.04;
					r0.xyz = r0.xxx * r0.yzw;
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
					v0.xyzw = i.SV_POSITION;
					v1.xy = i.TEXCOORD0;
					v1.zw = i.TEXCOORD3;
					v2.xyz = i.TEXCOORD1;
					v3.xyz = i.TEXCOORD2;
					v4.xyzw = i.TEXCOORD4;
					o0 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0;
					r0.xyz = -v3.xyz + _WorldSpaceCameraPos.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r1.xyz = r0.www * r0.xyz;
					r2.xy = asfloat((uint2)((v1.xy) >= (-v1.xy)) * 0xffffffffu);
					r2.zw = frac(abs(v1.xy));
					r2.xy = (asuint(r2.xy) != 0u) ? r2.zw : -r2.zw;
					r2.xyzw = _MainTex.Sample(sampler_MainTex, r2.xy).xyzw;
					r2.xyzw = r2.xyzw + (float4)-0.5;
					r2.xyzw = asfloat((uint4)((r2.xyzw) < ((float4)0)) * 0xffffffffu);
					r2.xy = asfloat(asuint(r2.zw) | asuint(r2.xy));
					r1.w = asfloat(asuint(r2.y) | asuint(r2.x));
					if (asuint(r1.w) != 0u) discard;
					r2.xy = v3.yy * transpose(unity_WorldToLight)[1].xy;
					r2.xy = transpose(unity_WorldToLight)[0].xy * v3.xx + r2.xy;
					r2.xy = transpose(unity_WorldToLight)[2].xy * v3.zz + r2.xy;
					r2.xy = r2.xy + transpose(unity_WorldToLight)[3].xy;
					r3.x = transpose(unity_MatrixV)[0].z;
					r3.y = transpose(unity_MatrixV)[1].z;
					r3.z = transpose(unity_MatrixV)[2].z;
					r1.w = dot(r0.xyz, r3.xyz);
					r3.xyz = v3.xyz + -unity_ShadowFadeCenterAndType.xyz;
					r2.z = dot(r3.xyz, r3.xyz);
					r2.z = sqrt(r2.z);
					r2.z = -r1.w + r2.z;
					r1.w = unity_ShadowFadeCenterAndType.w * r2.z + r1.w;
					r1.w = saturate(r1.w * _LightShadowData.z + _LightShadowData.w);
					r2.z = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r2.z) != 0u)
					{
						r2.z = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r3.xyz = v3.yyy * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r3.xyz = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v3.xxx + r3.xyz;
						r3.xyz = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v3.zzz + r3.xyz;
						r3.xyz = r3.xyz + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r3.xyz = (asuint(r2.zzz) != 0u) ? r3.xyz : v3.xyz;
						r3.xyz = r3.xyz + -unity_ProbeVolumeMin.xyz;
						r3.yzw = r3.xyz * unity_ProbeVolumeSizeInv.xyz;
						r2.z = r3.y * 0.25 + 0.75;
						r2.w = unity_ProbeVolumeParams.z * 0.5 + 0.75;
						r3.x = max(r2.w, r2.z);
						r3.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r3.xzw).xyzw;
					}
					else
					{
						r3.xyzw = (float4)1.0;
					}
					r2.z = saturate(dot(r3.xyzw, unity_OcclusionMaskSelector.xyzw));
					r3.xy = v4.xy / v4.ww;
					r3.xyzw = _ShadowMapTexture.Sample(sampler_ShadowMapTexture, r3.xy).xyzw;
					r2.z = r2.z + -r3.x;
					r1.w = r1.w * r2.z + r3.x;
					r2.xyzw = _LightTexture0.Sample(sampler_LightTexture0, r2.xy).xyzw;
					r1.w = r1.w * r2.w;
					r2.xyz = r1.www * _LightColor0.xyz;
					r1.w = dot(v2.xyz, v2.xyz);
					r1.w = rsqrt(r1.w);
					r3.xyz = r1.www * v2.xyz;
					r0.xyz = r0.xyz * r0.www + _WorldSpaceLightPos0.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = max(r0.w, 0.001);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					r0.w = dot(r3.xyz, r1.xyz);
					r1.x = saturate(dot(r3.xyz, _WorldSpaceLightPos0.xyz));
					r0.x = saturate(dot(_WorldSpaceLightPos0.xyz, r0.xyz));
					r0.y = abs(r0.w) + r1.x;
					r0.y = r0.y + 1e-05;
					r0.y = 0.5 / r0.y;
					r0.y = r0.y * 0.9999999;
					r0.y = r1.x * r0.y;
					r0.yzw = r2.xyz * r0.yyy;
					r0.x = -r0.x + 1.0;
					r1.x = r0.x * r0.x;
					r1.x = r1.x * r1.x;
					r0.x = r0.x * r1.x;
					r0.x = r0.x * 0.96 + 0.04;
					o0.xyz = r0.xxx * r0.yzw;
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
					v0.xyzw = i.SV_POSITION;
					v1.xy = i.TEXCOORD0;
					v1.z = i.TEXCOORD5;
					v2.xyz = i.TEXCOORD1;
					v3.xyz = i.TEXCOORD2;
					v4.xyz = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD4;
					o0 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0;
					r0.xyz = -v3.xyz + _WorldSpaceLightPos0.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r1.xyz = r0.www * r0.xyz;
					r2.xyz = -v3.xyz + _WorldSpaceCameraPos.xyz;
					r1.w = dot(r2.xyz, r2.xyz);
					r1.w = rsqrt(r1.w);
					r2.xyz = r1.www * r2.xyz;
					r3.xy = asfloat((uint2)((v1.xy) >= (-v1.xy)) * 0xffffffffu);
					r3.zw = frac(abs(v1.xy));
					r3.xy = (asuint(r3.xy) != 0u) ? r3.zw : -r3.zw;
					r3.xyzw = _MainTex.Sample(sampler_MainTex, r3.xy).xyzw;
					r3.xyzw = r3.xyzw + (float4)-0.5;
					r3.xyzw = asfloat((uint4)((r3.xyzw) < ((float4)0)) * 0xffffffffu);
					r3.xy = asfloat(asuint(r3.zw) | asuint(r3.xy));
					r1.w = asfloat(asuint(r3.y) | asuint(r3.x));
					if (asuint(r1.w) != 0u) discard;
					r3.xyz = v3.yyy * transpose(unity_WorldToLight)[1].xyz;
					r3.xyz = transpose(unity_WorldToLight)[0].xyz * v3.xxx + r3.xyz;
					r3.xyz = transpose(unity_WorldToLight)[2].xyz * v3.zzz + r3.xyz;
					r3.xyz = r3.xyz + transpose(unity_WorldToLight)[3].xyz;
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
					r2.w = dot(r3.xyz, r3.xyz);
					r3.xyzw = _LightTexture0.Sample(sampler_LightTexture0, r2.ww).xyzw;
					r1.w = r1.w * r3.x;
					r3.xyz = r1.www * _LightColor0.xyz;
					r1.w = dot(v2.xyz, v2.xyz);
					r1.w = rsqrt(r1.w);
					r4.xyz = r1.www * v2.xyz;
					r0.xyz = r0.xyz * r0.www + r2.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = max(r0.w, 0.001);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					r0.w = dot(r4.xyz, r2.xyz);
					r1.w = saturate(dot(r4.xyz, r1.xyz));
					r0.x = saturate(dot(r1.xyz, r0.xyz));
					r0.y = abs(r0.w) + r1.w;
					r0.y = r0.y + 1e-05;
					r0.y = 0.5 / r0.y;
					r0.y = r0.y * 0.9999999;
					r0.y = r1.w * r0.y;
					r0.yzw = r3.xyz * r0.yyy;
					r0.x = -r0.x + 1.0;
					r1.x = r0.x * r0.x;
					r1.x = r1.x * r1.x;
					r0.x = r0.x * r1.x;
					r0.x = r0.x * 0.96 + 0.04;
					r0.xyz = r0.xxx * r0.yzw;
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
					v0.xyzw = i.SV_POSITION;
					v1.xy = i.TEXCOORD0;
					v1.z = i.TEXCOORD5;
					v2.xyz = i.TEXCOORD1;
					v3.xyz = i.TEXCOORD2;
					v4.xyz = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD4;
					o0 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0;
					r0.xyz = -v3.xyz + _WorldSpaceLightPos0.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r1.xyz = r0.www * r0.xyz;
					r2.xyz = -v3.xyz + _WorldSpaceCameraPos.xyz;
					r1.w = dot(r2.xyz, r2.xyz);
					r1.w = rsqrt(r1.w);
					r2.xyz = r1.www * r2.xyz;
					r3.xy = asfloat((uint2)((v1.xy) >= (-v1.xy)) * 0xffffffffu);
					r3.zw = frac(abs(v1.xy));
					r3.xy = (asuint(r3.xy) != 0u) ? r3.zw : -r3.zw;
					r3.xyzw = _MainTex.Sample(sampler_MainTex, r3.xy).xyzw;
					r3.xyzw = r3.xyzw + (float4)-0.5;
					r3.xyzw = asfloat((uint4)((r3.xyzw) < ((float4)0)) * 0xffffffffu);
					r3.xy = asfloat(asuint(r3.zw) | asuint(r3.xy));
					r1.w = asfloat(asuint(r3.y) | asuint(r3.x));
					if (asuint(r1.w) != 0u) discard;
					r3.xyz = v3.yyy * transpose(unity_WorldToLight)[1].xyz;
					r3.xyz = transpose(unity_WorldToLight)[0].xyz * v3.xxx + r3.xyz;
					r3.xyz = transpose(unity_WorldToLight)[2].xyz * v3.zzz + r3.xyz;
					r3.xyz = r3.xyz + transpose(unity_WorldToLight)[3].xyz;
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
					r2.w = dot(r3.xyz, r3.xyz);
					r4.xyzw = _LightTextureB0.Sample(sampler_LightTextureB0, r2.ww).xyzw;
					r3.xyzw = _LightTexture0.Sample(sampler_LightTexture0, r3.xyz).xyzw;
					r2.w = r3.w * r4.x;
					r1.w = r1.w * r2.w;
					r3.xyz = r1.www * _LightColor0.xyz;
					r1.w = dot(v2.xyz, v2.xyz);
					r1.w = rsqrt(r1.w);
					r4.xyz = r1.www * v2.xyz;
					r0.xyz = r0.xyz * r0.www + r2.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = max(r0.w, 0.001);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					r0.w = dot(r4.xyz, r2.xyz);
					r1.w = saturate(dot(r4.xyz, r1.xyz));
					r0.x = saturate(dot(r1.xyz, r0.xyz));
					r0.y = abs(r0.w) + r1.w;
					r0.y = r0.y + 1e-05;
					r0.y = 0.5 / r0.y;
					r0.y = r0.y * 0.9999999;
					r0.y = r1.w * r0.y;
					r0.yzw = r3.xyz * r0.yyy;
					r0.x = -r0.x + 1.0;
					r1.x = r0.x * r0.x;
					r1.x = r1.x * r1.x;
					r0.x = r0.x * r1.x;
					r0.x = r0.x * 0.96 + 0.04;
					r0.xyz = r0.xxx * r0.yzw;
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
					v0.xyzw = i.SV_POSITION;
					v1.xy = i.TEXCOORD0;
					v1.z = i.TEXCOORD5;
					v2.xyz = i.TEXCOORD1;
					v3.xyz = i.TEXCOORD2;
					v4.xyzw = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD4;
					o0 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0;
					r0.xyz = -v3.xyz + _WorldSpaceLightPos0.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r1.xyz = r0.www * r0.xyz;
					r2.xyz = -v3.xyz + _WorldSpaceCameraPos.xyz;
					r1.w = dot(r2.xyz, r2.xyz);
					r1.w = rsqrt(r1.w);
					r2.xyz = r1.www * r2.xyz;
					r3.xy = asfloat((uint2)((v1.xy) >= (-v1.xy)) * 0xffffffffu);
					r3.zw = frac(abs(v1.xy));
					r3.xy = (asuint(r3.xy) != 0u) ? r3.zw : -r3.zw;
					r3.xyzw = _MainTex.Sample(sampler_MainTex, r3.xy).xyzw;
					r3.xyzw = r3.xyzw + (float4)-0.5;
					r3.xyzw = asfloat((uint4)((r3.xyzw) < ((float4)0)) * 0xffffffffu);
					r3.xy = asfloat(asuint(r3.zw) | asuint(r3.xy));
					r1.w = asfloat(asuint(r3.y) | asuint(r3.x));
					if (asuint(r1.w) != 0u) discard;
					r3.xyzw = v3.yyyy * transpose(unity_WorldToLight)[1].xyzw;
					r3.xyzw = transpose(unity_WorldToLight)[0].xyzw * v3.xxxx + r3.xyzw;
					r3.xyzw = transpose(unity_WorldToLight)[2].xyzw * v3.zzzz + r3.xyzw;
					r3.xyzw = r3.xyzw + transpose(unity_WorldToLight)[3].xyzw;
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
					r2.w = asfloat((uint)((0) < (r3.z)) * 0xffffffffu);
					r2.w = asfloat(asuint(r2.w) & 0x3f800000u);
					r4.xy = r3.xy / r3.ww;
					r4.xy = r4.xy + (float2)0.5;
					r4.xyzw = _LightTexture0.Sample(sampler_LightTexture0, r4.xy).xyzw;
					r2.w = r2.w * r4.w;
					r3.x = dot(r3.xyz, r3.xyz);
					r3.xyzw = _LightTextureB0.Sample(sampler_LightTextureB0, r3.xx).xyzw;
					r2.w = r2.w * r3.x;
					r1.w = r1.w * r2.w;
					r3.xyz = r1.www * _LightColor0.xyz;
					r1.w = dot(v2.xyz, v2.xyz);
					r1.w = rsqrt(r1.w);
					r4.xyz = r1.www * v2.xyz;
					r0.xyz = r0.xyz * r0.www + r2.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = max(r0.w, 0.001);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					r0.w = dot(r4.xyz, r2.xyz);
					r1.w = saturate(dot(r4.xyz, r1.xyz));
					r0.x = saturate(dot(r1.xyz, r0.xyz));
					r0.y = abs(r0.w) + r1.w;
					r0.y = r0.y + 1e-05;
					r0.y = 0.5 / r0.y;
					r0.y = r0.y * 0.9999999;
					r0.y = r1.w * r0.y;
					r0.yzw = r3.xyz * r0.yyy;
					r0.x = -r0.x + 1.0;
					r1.x = r0.x * r0.x;
					r1.x = r1.x * r1.x;
					r0.x = r0.x * r1.x;
					r0.x = r0.x * 0.96 + 0.04;
					r0.xyz = r0.xxx * r0.yzw;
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
					v0.xyzw = i.SV_POSITION;
					v1.xy = i.TEXCOORD0;
					v2.xyz = i.TEXCOORD1;
					v3.xyz = i.TEXCOORD2;
					v4.xyz = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD4;
					o0 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0;
					r0.xyz = -v3.xyz + _WorldSpaceLightPos0.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r1.xyz = r0.www * r0.xyz;
					r2.xyz = -v3.xyz + _WorldSpaceCameraPos.xyz;
					r1.w = dot(r2.xyz, r2.xyz);
					r1.w = rsqrt(r1.w);
					r3.xyz = r1.www * r2.xyz;
					r4.xy = asfloat((uint2)((v1.xy) >= (-v1.xy)) * 0xffffffffu);
					r4.zw = frac(abs(v1.xy));
					r4.xy = (asuint(r4.xy) != 0u) ? r4.zw : -r4.zw;
					r4.xyzw = _MainTex.Sample(sampler_MainTex, r4.xy).xyzw;
					r4.xyzw = r4.xyzw + (float4)-0.5;
					r4.xyzw = asfloat((uint4)((r4.xyzw) < ((float4)0)) * 0xffffffffu);
					r4.xy = asfloat(asuint(r4.zw) | asuint(r4.xy));
					r1.w = asfloat(asuint(r4.y) | asuint(r4.x));
					if (asuint(r1.w) != 0u) discard;
					r4.xyz = v3.yyy * transpose(unity_WorldToLight)[1].xyz;
					r4.xyz = transpose(unity_WorldToLight)[0].xyz * v3.xxx + r4.xyz;
					r4.xyz = transpose(unity_WorldToLight)[2].xyz * v3.zzz + r4.xyz;
					r4.xyz = r4.xyz + transpose(unity_WorldToLight)[3].xyz;
					r5.x = transpose(unity_MatrixV)[0].z;
					r5.y = transpose(unity_MatrixV)[1].z;
					r5.z = transpose(unity_MatrixV)[2].z;
					r1.w = dot(r2.xyz, r5.xyz);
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
					r2.x = dot(r4.xyz, r4.xyz);
					r2.xyzw = _LightTexture0.Sample(sampler_LightTexture0, r2.xx).xyzw;
					r1.w = r1.w * r2.x;
					r2.xyz = r1.www * _LightColor0.xyz;
					r1.w = dot(v2.xyz, v2.xyz);
					r1.w = rsqrt(r1.w);
					r4.xyz = r1.www * v2.xyz;
					r0.xyz = r0.xyz * r0.www + r3.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = max(r0.w, 0.001);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					r0.w = dot(r4.xyz, r3.xyz);
					r1.w = saturate(dot(r4.xyz, r1.xyz));
					r0.x = saturate(dot(r1.xyz, r0.xyz));
					r0.y = abs(r0.w) + r1.w;
					r0.y = r0.y + 1e-05;
					r0.y = 0.5 / r0.y;
					r0.y = r0.y * 0.9999999;
					r0.y = r1.w * r0.y;
					r0.yzw = r2.xyz * r0.yyy;
					r0.x = -r0.x + 1.0;
					r1.x = r0.x * r0.x;
					r1.x = r1.x * r1.x;
					r0.x = r0.x * r1.x;
					r0.x = r0.x * 0.96 + 0.04;
					o0.xyz = r0.xxx * r0.yzw;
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
					v0.xyzw = i.SV_POSITION;
					v1.xy = i.TEXCOORD0;
					v2.xyz = i.TEXCOORD1;
					v3.xyz = i.TEXCOORD2;
					v4.xyz = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD4;
					o0 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0;
					r0.xyz = -v3.xyz + _WorldSpaceLightPos0.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r1.xyz = r0.www * r0.xyz;
					r2.xyz = -v3.xyz + _WorldSpaceCameraPos.xyz;
					r1.w = dot(r2.xyz, r2.xyz);
					r1.w = rsqrt(r1.w);
					r3.xyz = r1.www * r2.xyz;
					r4.xy = asfloat((uint2)((v1.xy) >= (-v1.xy)) * 0xffffffffu);
					r4.zw = frac(abs(v1.xy));
					r4.xy = (asuint(r4.xy) != 0u) ? r4.zw : -r4.zw;
					r4.xyzw = _MainTex.Sample(sampler_MainTex, r4.xy).xyzw;
					r4.xyzw = r4.xyzw + (float4)-0.5;
					r4.xyzw = asfloat((uint4)((r4.xyzw) < ((float4)0)) * 0xffffffffu);
					r4.xy = asfloat(asuint(r4.zw) | asuint(r4.xy));
					r1.w = asfloat(asuint(r4.y) | asuint(r4.x));
					if (asuint(r1.w) != 0u) discard;
					r4.xyz = v3.yyy * transpose(unity_WorldToLight)[1].xyz;
					r4.xyz = transpose(unity_WorldToLight)[0].xyz * v3.xxx + r4.xyz;
					r4.xyz = transpose(unity_WorldToLight)[2].xyz * v3.zzz + r4.xyz;
					r4.xyz = r4.xyz + transpose(unity_WorldToLight)[3].xyz;
					r5.x = transpose(unity_MatrixV)[0].z;
					r5.y = transpose(unity_MatrixV)[1].z;
					r5.z = transpose(unity_MatrixV)[2].z;
					r1.w = dot(r2.xyz, r5.xyz);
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
					r2.x = dot(r4.xyz, r4.xyz);
					r2.xyzw = _LightTextureB0.Sample(sampler_LightTextureB0, r2.xx).xyzw;
					r4.xyzw = _LightTexture0.Sample(sampler_LightTexture0, r4.xyz).xyzw;
					r2.x = r2.x * r4.w;
					r1.w = r1.w * r2.x;
					r2.xyz = r1.www * _LightColor0.xyz;
					r1.w = dot(v2.xyz, v2.xyz);
					r1.w = rsqrt(r1.w);
					r4.xyz = r1.www * v2.xyz;
					r0.xyz = r0.xyz * r0.www + r3.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = max(r0.w, 0.001);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					r0.w = dot(r4.xyz, r3.xyz);
					r1.w = saturate(dot(r4.xyz, r1.xyz));
					r0.x = saturate(dot(r1.xyz, r0.xyz));
					r0.y = abs(r0.w) + r1.w;
					r0.y = r0.y + 1e-05;
					r0.y = 0.5 / r0.y;
					r0.y = r0.y * 0.9999999;
					r0.y = r1.w * r0.y;
					r0.yzw = r2.xyz * r0.yyy;
					r0.x = -r0.x + 1.0;
					r1.x = r0.x * r0.x;
					r1.x = r1.x * r1.x;
					r0.x = r0.x * r1.x;
					r0.x = r0.x * 0.96 + 0.04;
					o0.xyz = r0.xxx * r0.yzw;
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
					v0.xyzw = i.SV_POSITION;
					v1.xy = i.TEXCOORD0;
					v2.xyz = i.TEXCOORD1;
					v3.xyz = i.TEXCOORD2;
					v4.xyzw = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD4;
					o0 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0;
					r0.xyz = -v3.xyz + _WorldSpaceLightPos0.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r1.xyz = r0.www * r0.xyz;
					r2.xyz = -v3.xyz + _WorldSpaceCameraPos.xyz;
					r1.w = dot(r2.xyz, r2.xyz);
					r1.w = rsqrt(r1.w);
					r3.xyz = r1.www * r2.xyz;
					r4.xy = asfloat((uint2)((v1.xy) >= (-v1.xy)) * 0xffffffffu);
					r4.zw = frac(abs(v1.xy));
					r4.xy = (asuint(r4.xy) != 0u) ? r4.zw : -r4.zw;
					r4.xyzw = _MainTex.Sample(sampler_MainTex, r4.xy).xyzw;
					r4.xyzw = r4.xyzw + (float4)-0.5;
					r4.xyzw = asfloat((uint4)((r4.xyzw) < ((float4)0)) * 0xffffffffu);
					r4.xy = asfloat(asuint(r4.zw) | asuint(r4.xy));
					r1.w = asfloat(asuint(r4.y) | asuint(r4.x));
					if (asuint(r1.w) != 0u) discard;
					r4.xyzw = v3.yyyy * transpose(unity_WorldToLight)[1].xyzw;
					r4.xyzw = transpose(unity_WorldToLight)[0].xyzw * v3.xxxx + r4.xyzw;
					r4.xyzw = transpose(unity_WorldToLight)[2].xyzw * v3.zzzz + r4.xyzw;
					r4.xyzw = r4.xyzw + transpose(unity_WorldToLight)[3].xyzw;
					r5.x = transpose(unity_MatrixV)[0].z;
					r5.y = transpose(unity_MatrixV)[1].z;
					r5.z = transpose(unity_MatrixV)[2].z;
					r1.w = dot(r2.xyz, r5.xyz);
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
					r5.xyzw = v3.yyyy * transpose(unity_WorldToShadow[0])[1].xyzw;
					r5.xyzw = transpose(unity_WorldToShadow[0])[0].xyzw * v3.xxxx + r5.xyzw;
					r5.xyzw = transpose(unity_WorldToShadow[0])[2].xyzw * v3.zzzz + r5.xyzw;
					r5.xyzw = r5.xyzw + transpose(unity_WorldToShadow[0])[3].xyzw;
					r2.yzw = r5.xyz / r5.www;
					r2.y = _ShadowMapTexture.SampleCmpLevelZero(sampler_ShadowMapTexture, r2.yz, r2.w);
					r2.z = -_LightShadowData.x + 1.0;
					r2.y = r2.y * r2.z + _LightShadowData.x;
					r2.x = -r2.y + r2.x;
					r1.w = r1.w * r2.x + r2.y;
					r2.x = asfloat((uint)((0) < (r4.z)) * 0xffffffffu);
					r2.x = asfloat(asuint(r2.x) & 0x3f800000u);
					r2.yz = r4.xy / r4.ww;
					r2.yz = r2.yz + (float2)0.5;
					r5.xyzw = _LightTexture0.Sample(sampler_LightTexture0, r2.yz).xyzw;
					r2.x = r2.x * r5.w;
					r2.y = dot(r4.xyz, r4.xyz);
					r4.xyzw = _LightTextureB0.Sample(sampler_LightTextureB0, r2.yy).xyzw;
					r2.x = r2.x * r4.x;
					r1.w = r1.w * r2.x;
					r2.xyz = r1.www * _LightColor0.xyz;
					r1.w = dot(v2.xyz, v2.xyz);
					r1.w = rsqrt(r1.w);
					r4.xyz = r1.www * v2.xyz;
					r0.xyz = r0.xyz * r0.www + r3.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = max(r0.w, 0.001);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					r0.w = dot(r4.xyz, r3.xyz);
					r1.w = saturate(dot(r4.xyz, r1.xyz));
					r0.x = saturate(dot(r1.xyz, r0.xyz));
					r0.y = abs(r0.w) + r1.w;
					r0.y = r0.y + 1e-05;
					r0.y = 0.5 / r0.y;
					r0.y = r0.y * 0.9999999;
					r0.y = r1.w * r0.y;
					r0.yzw = r2.xyz * r0.yyy;
					r0.x = -r0.x + 1.0;
					r1.x = r0.x * r0.x;
					r1.x = r1.x * r1.x;
					r0.x = r0.x * r1.x;
					r0.x = r0.x * 0.96 + 0.04;
					o0.xyz = r0.xxx * r0.yzw;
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
					v0.xyzw = i.SV_POSITION;
					v1.xy = i.TEXCOORD0;
					v2.xyz = i.TEXCOORD1;
					v3.xyz = i.TEXCOORD2;
					v4.xyzw = i.TEXCOORD4;
					o0 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0;
					r0.xyz = -v3.xyz + _WorldSpaceCameraPos.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r1.xyz = r0.www * r0.xyz;
					r2.xy = asfloat((uint2)((v1.xy) >= (-v1.xy)) * 0xffffffffu);
					r2.zw = frac(abs(v1.xy));
					r2.xy = (asuint(r2.xy) != 0u) ? r2.zw : -r2.zw;
					r2.xyzw = _MainTex.Sample(sampler_MainTex, r2.xy).xyzw;
					r2.xyzw = r2.xyzw + (float4)-0.5;
					r2.xyzw = asfloat((uint4)((r2.xyzw) < ((float4)0)) * 0xffffffffu);
					r2.xy = asfloat(asuint(r2.zw) | asuint(r2.xy));
					r1.w = asfloat(asuint(r2.y) | asuint(r2.x));
					if (asuint(r1.w) != 0u) discard;
					r1.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r1.w) != 0u)
					{
						r1.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r2.xyz = v3.yyy * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r2.xyz = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v3.xxx + r2.xyz;
						r2.xyz = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v3.zzz + r2.xyz;
						r2.xyz = r2.xyz + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r2.xyz = (asuint(r1.www) != 0u) ? r2.xyz : v3.xyz;
						r2.xyz = r2.xyz + -unity_ProbeVolumeMin.xyz;
						r2.yzw = r2.xyz * unity_ProbeVolumeSizeInv.xyz;
						r1.w = r2.y * 0.25 + 0.75;
						r2.y = unity_ProbeVolumeParams.z * 0.5 + 0.75;
						r2.x = max(r1.w, r2.y);
						r2.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.xzw).xyzw;
					}
					else
					{
						r2.xyzw = (float4)1.0;
					}
					r1.w = saturate(dot(r2.xyzw, unity_OcclusionMaskSelector.xyzw));
					r2.xyz = r1.www * _LightColor0.xyz;
					r1.w = dot(v2.xyz, v2.xyz);
					r1.w = rsqrt(r1.w);
					r3.xyz = r1.www * v2.xyz;
					r0.xyz = r0.xyz * r0.www + _WorldSpaceLightPos0.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = max(r0.w, 0.001);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					r0.w = dot(r3.xyz, r1.xyz);
					r1.x = saturate(dot(r3.xyz, _WorldSpaceLightPos0.xyz));
					r0.x = saturate(dot(_WorldSpaceLightPos0.xyz, r0.xyz));
					r0.y = abs(r0.w) + r1.x;
					r0.y = r0.y + 1e-05;
					r0.y = 0.5 / r0.y;
					r0.y = r0.y * 0.9999999;
					r0.y = r1.x * r0.y;
					r0.yzw = r2.xyz * r0.yyy;
					r0.x = -r0.x + 1.0;
					r1.x = r0.x * r0.x;
					r1.x = r1.x * r1.x;
					r0.x = r0.x * r1.x;
					r0.x = r0.x * 0.96 + 0.04;
					o0.xyz = r0.xxx * r0.yzw;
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
					v0.xyzw = i.SV_POSITION;
					v1.xy = i.TEXCOORD0;
					v1.zw = i.TEXCOORD3;
					v2.xyz = i.TEXCOORD1;
					v3.xyz = i.TEXCOORD2;
					v4.xyzw = i.TEXCOORD4;
					o0 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0;
					r0.xyz = -v3.xyz + _WorldSpaceCameraPos.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r1.xyz = r0.www * r0.xyz;
					r2.xy = asfloat((uint2)((v1.xy) >= (-v1.xy)) * 0xffffffffu);
					r2.zw = frac(abs(v1.xy));
					r2.xy = (asuint(r2.xy) != 0u) ? r2.zw : -r2.zw;
					r2.xyzw = _MainTex.Sample(sampler_MainTex, r2.xy).xyzw;
					r2.xyzw = r2.xyzw + (float4)-0.5;
					r2.xyzw = asfloat((uint4)((r2.xyzw) < ((float4)0)) * 0xffffffffu);
					r2.xy = asfloat(asuint(r2.zw) | asuint(r2.xy));
					r1.w = asfloat(asuint(r2.y) | asuint(r2.x));
					if (asuint(r1.w) != 0u) discard;
					r2.xy = v3.yy * transpose(unity_WorldToLight)[1].xy;
					r2.xy = transpose(unity_WorldToLight)[0].xy * v3.xx + r2.xy;
					r2.xy = transpose(unity_WorldToLight)[2].xy * v3.zz + r2.xy;
					r2.xy = r2.xy + transpose(unity_WorldToLight)[3].xy;
					r1.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r1.w) != 0u)
					{
						r1.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r3.xyz = v3.yyy * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r3.xyz = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v3.xxx + r3.xyz;
						r3.xyz = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v3.zzz + r3.xyz;
						r3.xyz = r3.xyz + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r3.xyz = (asuint(r1.www) != 0u) ? r3.xyz : v3.xyz;
						r3.xyz = r3.xyz + -unity_ProbeVolumeMin.xyz;
						r3.yzw = r3.xyz * unity_ProbeVolumeSizeInv.xyz;
						r1.w = r3.y * 0.25 + 0.75;
						r2.z = unity_ProbeVolumeParams.z * 0.5 + 0.75;
						r3.x = max(r1.w, r2.z);
						r3.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r3.xzw).xyzw;
					}
					else
					{
						r3.xyzw = (float4)1.0;
					}
					r1.w = saturate(dot(r3.xyzw, unity_OcclusionMaskSelector.xyzw));
					r2.xyzw = _LightTexture0.Sample(sampler_LightTexture0, r2.xy).xyzw;
					r1.w = r1.w * r2.w;
					r2.xyz = r1.www * _LightColor0.xyz;
					r1.w = dot(v2.xyz, v2.xyz);
					r1.w = rsqrt(r1.w);
					r3.xyz = r1.www * v2.xyz;
					r0.xyz = r0.xyz * r0.www + _WorldSpaceLightPos0.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = max(r0.w, 0.001);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					r0.w = dot(r3.xyz, r1.xyz);
					r1.x = saturate(dot(r3.xyz, _WorldSpaceLightPos0.xyz));
					r0.x = saturate(dot(_WorldSpaceLightPos0.xyz, r0.xyz));
					r0.y = abs(r0.w) + r1.x;
					r0.y = r0.y + 1e-05;
					r0.y = 0.5 / r0.y;
					r0.y = r0.y * 0.9999999;
					r0.y = r1.x * r0.y;
					r0.yzw = r2.xyz * r0.yyy;
					r0.x = -r0.x + 1.0;
					r1.x = r0.x * r0.x;
					r1.x = r1.x * r1.x;
					r0.x = r0.x * r1.x;
					r0.x = r0.x * 0.96 + 0.04;
					o0.xyz = r0.xxx * r0.yzw;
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
					v0.xyzw = i.SV_POSITION;
					v1.xy = i.TEXCOORD0;
					v2.xyz = i.TEXCOORD1;
					v3.xyz = i.TEXCOORD2;
					v4.xyz = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD4;
					o0 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0;
					r0.xyz = -v3.xyz + _WorldSpaceLightPos0.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r1.xyz = r0.www * r0.xyz;
					r2.xyz = -v3.xyz + _WorldSpaceCameraPos.xyz;
					r1.w = dot(r2.xyz, r2.xyz);
					r1.w = rsqrt(r1.w);
					r2.xyz = r1.www * r2.xyz;
					r3.xy = asfloat((uint2)((v1.xy) >= (-v1.xy)) * 0xffffffffu);
					r3.zw = frac(abs(v1.xy));
					r3.xy = (asuint(r3.xy) != 0u) ? r3.zw : -r3.zw;
					r3.xyzw = _MainTex.Sample(sampler_MainTex, r3.xy).xyzw;
					r3.xyzw = r3.xyzw + (float4)-0.5;
					r3.xyzw = asfloat((uint4)((r3.xyzw) < ((float4)0)) * 0xffffffffu);
					r3.xy = asfloat(asuint(r3.zw) | asuint(r3.xy));
					r1.w = asfloat(asuint(r3.y) | asuint(r3.x));
					if (asuint(r1.w) != 0u) discard;
					r3.xyz = v3.yyy * transpose(unity_WorldToLight)[1].xyz;
					r3.xyz = transpose(unity_WorldToLight)[0].xyz * v3.xxx + r3.xyz;
					r3.xyz = transpose(unity_WorldToLight)[2].xyz * v3.zzz + r3.xyz;
					r3.xyz = r3.xyz + transpose(unity_WorldToLight)[3].xyz;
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
					r2.w = dot(r3.xyz, r3.xyz);
					r3.xyzw = _LightTexture0.Sample(sampler_LightTexture0, r2.ww).xyzw;
					r1.w = r1.w * r3.x;
					r3.xyz = r1.www * _LightColor0.xyz;
					r1.w = dot(v2.xyz, v2.xyz);
					r1.w = rsqrt(r1.w);
					r4.xyz = r1.www * v2.xyz;
					r0.xyz = r0.xyz * r0.www + r2.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = max(r0.w, 0.001);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					r0.w = dot(r4.xyz, r2.xyz);
					r1.w = saturate(dot(r4.xyz, r1.xyz));
					r0.x = saturate(dot(r1.xyz, r0.xyz));
					r0.y = abs(r0.w) + r1.w;
					r0.y = r0.y + 1e-05;
					r0.y = 0.5 / r0.y;
					r0.y = r0.y * 0.9999999;
					r0.y = r1.w * r0.y;
					r0.yzw = r3.xyz * r0.yyy;
					r0.x = -r0.x + 1.0;
					r1.x = r0.x * r0.x;
					r1.x = r1.x * r1.x;
					r0.x = r0.x * r1.x;
					r0.x = r0.x * 0.96 + 0.04;
					o0.xyz = r0.xxx * r0.yzw;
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
					v0.xyzw = i.SV_POSITION;
					v1.xy = i.TEXCOORD0;
					v2.xyz = i.TEXCOORD1;
					v3.xyz = i.TEXCOORD2;
					v4.xyz = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD4;
					o0 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0;
					r0.xyz = -v3.xyz + _WorldSpaceLightPos0.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r1.xyz = r0.www * r0.xyz;
					r2.xyz = -v3.xyz + _WorldSpaceCameraPos.xyz;
					r1.w = dot(r2.xyz, r2.xyz);
					r1.w = rsqrt(r1.w);
					r2.xyz = r1.www * r2.xyz;
					r3.xy = asfloat((uint2)((v1.xy) >= (-v1.xy)) * 0xffffffffu);
					r3.zw = frac(abs(v1.xy));
					r3.xy = (asuint(r3.xy) != 0u) ? r3.zw : -r3.zw;
					r3.xyzw = _MainTex.Sample(sampler_MainTex, r3.xy).xyzw;
					r3.xyzw = r3.xyzw + (float4)-0.5;
					r3.xyzw = asfloat((uint4)((r3.xyzw) < ((float4)0)) * 0xffffffffu);
					r3.xy = asfloat(asuint(r3.zw) | asuint(r3.xy));
					r1.w = asfloat(asuint(r3.y) | asuint(r3.x));
					if (asuint(r1.w) != 0u) discard;
					r3.xyz = v3.yyy * transpose(unity_WorldToLight)[1].xyz;
					r3.xyz = transpose(unity_WorldToLight)[0].xyz * v3.xxx + r3.xyz;
					r3.xyz = transpose(unity_WorldToLight)[2].xyz * v3.zzz + r3.xyz;
					r3.xyz = r3.xyz + transpose(unity_WorldToLight)[3].xyz;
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
					r2.w = dot(r3.xyz, r3.xyz);
					r4.xyzw = _LightTextureB0.Sample(sampler_LightTextureB0, r2.ww).xyzw;
					r3.xyzw = _LightTexture0.Sample(sampler_LightTexture0, r3.xyz).xyzw;
					r2.w = r3.w * r4.x;
					r1.w = r1.w * r2.w;
					r3.xyz = r1.www * _LightColor0.xyz;
					r1.w = dot(v2.xyz, v2.xyz);
					r1.w = rsqrt(r1.w);
					r4.xyz = r1.www * v2.xyz;
					r0.xyz = r0.xyz * r0.www + r2.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = max(r0.w, 0.001);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					r0.w = dot(r4.xyz, r2.xyz);
					r1.w = saturate(dot(r4.xyz, r1.xyz));
					r0.x = saturate(dot(r1.xyz, r0.xyz));
					r0.y = abs(r0.w) + r1.w;
					r0.y = r0.y + 1e-05;
					r0.y = 0.5 / r0.y;
					r0.y = r0.y * 0.9999999;
					r0.y = r1.w * r0.y;
					r0.yzw = r3.xyz * r0.yyy;
					r0.x = -r0.x + 1.0;
					r1.x = r0.x * r0.x;
					r1.x = r1.x * r1.x;
					r0.x = r0.x * r1.x;
					r0.x = r0.x * 0.96 + 0.04;
					o0.xyz = r0.xxx * r0.yzw;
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
					v0.xyzw = i.SV_POSITION;
					v1.xy = i.TEXCOORD0;
					v2.xyz = i.TEXCOORD1;
					v3.xyz = i.TEXCOORD2;
					v4.xyzw = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD4;
					o0 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0;
					r0.xyz = -v3.xyz + _WorldSpaceLightPos0.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r1.xyz = r0.www * r0.xyz;
					r2.xyz = -v3.xyz + _WorldSpaceCameraPos.xyz;
					r1.w = dot(r2.xyz, r2.xyz);
					r1.w = rsqrt(r1.w);
					r2.xyz = r1.www * r2.xyz;
					r3.xy = asfloat((uint2)((v1.xy) >= (-v1.xy)) * 0xffffffffu);
					r3.zw = frac(abs(v1.xy));
					r3.xy = (asuint(r3.xy) != 0u) ? r3.zw : -r3.zw;
					r3.xyzw = _MainTex.Sample(sampler_MainTex, r3.xy).xyzw;
					r3.xyzw = r3.xyzw + (float4)-0.5;
					r3.xyzw = asfloat((uint4)((r3.xyzw) < ((float4)0)) * 0xffffffffu);
					r3.xy = asfloat(asuint(r3.zw) | asuint(r3.xy));
					r1.w = asfloat(asuint(r3.y) | asuint(r3.x));
					if (asuint(r1.w) != 0u) discard;
					r3.xyzw = v3.yyyy * transpose(unity_WorldToLight)[1].xyzw;
					r3.xyzw = transpose(unity_WorldToLight)[0].xyzw * v3.xxxx + r3.xyzw;
					r3.xyzw = transpose(unity_WorldToLight)[2].xyzw * v3.zzzz + r3.xyzw;
					r3.xyzw = r3.xyzw + transpose(unity_WorldToLight)[3].xyzw;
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
					r2.w = asfloat((uint)((0) < (r3.z)) * 0xffffffffu);
					r2.w = asfloat(asuint(r2.w) & 0x3f800000u);
					r4.xy = r3.xy / r3.ww;
					r4.xy = r4.xy + (float2)0.5;
					r4.xyzw = _LightTexture0.Sample(sampler_LightTexture0, r4.xy).xyzw;
					r2.w = r2.w * r4.w;
					r3.x = dot(r3.xyz, r3.xyz);
					r3.xyzw = _LightTextureB0.Sample(sampler_LightTextureB0, r3.xx).xyzw;
					r2.w = r2.w * r3.x;
					r1.w = r1.w * r2.w;
					r3.xyz = r1.www * _LightColor0.xyz;
					r1.w = dot(v2.xyz, v2.xyz);
					r1.w = rsqrt(r1.w);
					r4.xyz = r1.www * v2.xyz;
					r0.xyz = r0.xyz * r0.www + r2.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = max(r0.w, 0.001);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					r0.w = dot(r4.xyz, r2.xyz);
					r1.w = saturate(dot(r4.xyz, r1.xyz));
					r0.x = saturate(dot(r1.xyz, r0.xyz));
					r0.y = abs(r0.w) + r1.w;
					r0.y = r0.y + 1e-05;
					r0.y = 0.5 / r0.y;
					r0.y = r0.y * 0.9999999;
					r0.y = r1.w * r0.y;
					r0.yzw = r3.xyz * r0.yyy;
					r0.x = -r0.x + 1.0;
					r1.x = r0.x * r0.x;
					r1.x = r1.x * r1.x;
					r0.x = r0.x * r1.x;
					r0.x = r0.x * 0.96 + 0.04;
					o0.xyz = r0.xxx * r0.yzw;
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
					float4 r0 = 0;
					r0.xy = asfloat((uint2)((v1.xy) >= (-v1.xy)) * 0xffffffffu);
					r0.zw = frac(abs(v1.xy));
					r0.xy = (asuint(r0.xy) != 0u) ? r0.zw : -r0.zw;
					r0.xyzw = _MainTex.Sample(sampler_MainTex, r0.xy).xyzw;
					r0.xyzw = r0.xyzw + (float4)-0.5;
					r0.xyzw = asfloat((uint4)((r0.xyzw) < ((float4)0)) * 0xffffffffu);
					r0.xy = asfloat(asuint(r0.zw) | asuint(r0.xy));
					r0.x = asfloat(asuint(r0.y) | asuint(r0.x));
					if (asuint(r0.x) != 0u) discard;
					o0.xyzw = float4(0, 0, 0, 1.0);
					o1.xyzw = float4(0.04, 0.04, 0.04, 0);
					o2.xyz = v2.xyz * (float3)0.5 + (float3)0.5;
					o2.w = 1.0;
					r0.xyz = v4.www * v4.xyz;
					o3.xyz = r0.xyz * (float3)3.0;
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
					float4 r0 = 0;
					r0.xy = asfloat((uint2)((v1.xy) >= (-v1.xy)) * 0xffffffffu);
					r0.zw = frac(abs(v1.xy));
					r0.xy = (asuint(r0.xy) != 0u) ? r0.zw : -r0.zw;
					r0.xyzw = _MainTex.Sample(sampler_MainTex, r0.xy).xyzw;
					r0.xyzw = r0.xyzw + (float4)-0.5;
					r0.xyzw = asfloat((uint4)((r0.xyzw) < ((float4)0)) * 0xffffffffu);
					r0.xy = asfloat(asuint(r0.zw) | asuint(r0.xy));
					r0.x = asfloat(asuint(r0.y) | asuint(r0.x));
					if (asuint(r0.x) != 0u) discard;
					o0.xyzw = float4(0, 0, 0, 1.0);
					o1.xyzw = float4(0.04, 0.04, 0.04, 0);
					o2.xyz = v2.xyz * (float3)0.5 + (float3)0.5;
					o2.w = 1.0;
					r0.xyz = v4.www * v4.xyz;
					r0.xyz = r0.xyz * (float3)3.0;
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
					float4 r0 = 0;
					r0.xy = asfloat((uint2)((v1.xy) >= (-v1.xy)) * 0xffffffffu);
					r0.zw = frac(abs(v1.xy));
					r0.xy = (asuint(r0.xy) != 0u) ? r0.zw : -r0.zw;
					r0.xyzw = _MainTex.Sample(sampler_MainTex, r0.xy).xyzw;
					r0.xyzw = r0.xyzw + (float4)-0.5;
					r0.xyzw = asfloat((uint4)((r0.xyzw) < ((float4)0)) * 0xffffffffu);
					r0.xy = asfloat(asuint(r0.zw) | asuint(r0.xy));
					r0.x = asfloat(asuint(r0.y) | asuint(r0.x));
					if (asuint(r0.x) != 0u) discard;
					o0.xyzw = float4(0, 0, 0, 1.0);
					o1.xyzw = float4(0.04, 0.04, 0.04, 0);
					o2.xyz = v2.xyz * (float3)0.5 + (float3)0.5;
					o2.w = 1.0;
					r0.xyz = v4.www * v4.xyz;
					o3.xyz = r0.xyz * (float3)3.0;
					o3.w = 1.0;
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
					float4 r0 = 0;
					r0.xy = asfloat((uint2)((v1.xy) >= (-v1.xy)) * 0xffffffffu);
					r0.zw = frac(abs(v1.xy));
					r0.xy = (asuint(r0.xy) != 0u) ? r0.zw : -r0.zw;
					r0.xyzw = _MainTex.Sample(sampler_MainTex, r0.xy).xyzw;
					r0.xyzw = r0.xyzw + (float4)-0.5;
					r0.xyzw = asfloat((uint4)((r0.xyzw) < ((float4)0)) * 0xffffffffu);
					r0.xy = asfloat(asuint(r0.zw) | asuint(r0.xy));
					r0.x = asfloat(asuint(r0.y) | asuint(r0.x));
					if (asuint(r0.x) != 0u) discard;
					o0.xyzw = float4(0, 0, 0, 1.0);
					o1.xyzw = float4(0.04, 0.04, 0.04, 0);
					o2.xyz = v2.xyz * (float3)0.5 + (float3)0.5;
					o2.w = 1.0;
					r0.xyz = v4.www * v4.xyz;
					r0.xyz = r0.xyz * (float3)3.0;
					o3.xyz = exp2(-r0.xyz);
					o3.w = 1.0;
			}
			#endif
			ENDCG
		}
	}
	Fallback "Diffuse"
}
