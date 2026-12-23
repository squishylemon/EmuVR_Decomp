// Reconstructed from the original D3D11 bytecode in the Unity 2018 build of the game.
Shader "EmuVR/Custom Material"
{
	Properties
	{
		_MainTex ("Albedo", 2D) = "white" {}
		_GlossinessMap ("Glossiness", 2D) = "black" {}
		_RoughnessMap ("Roughness", 2D) = "white" {}
		_EmissiveMap ("Emissive", 2D) = "black" {}
		[Toggle(_NORMAL)] _ ("Enable Normal", Float) = 0
		_NormalTex ("Normal", 2D) = "bump" {}
	}
	SubShader
	{
		Tags { "RenderType"="Opaque" }
		LOD 200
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
			#pragma multi_compile _ _EMISSIVE
			#pragma multi_compile _ _NORMAL
			#pragma multi_compile _ _ROUGHNESS

			float4 _MainTex_ST;
			float4 _NormalTex_ST;
			Texture2D _MainTex; SamplerState sampler_MainTex;
			Texture2D _RoughnessMap; SamplerState sampler_RoughnessMap;
			Texture2D _EmissiveMap; SamplerState sampler_EmissiveMap;
			Texture2D _NormalTex; SamplerState sampler_NormalTex;
			float _GlobalEmission;
			Texture2D _GlossinessMap; SamplerState sampler_GlossinessMap;

			#if defined(LIGHTPROBE_SH) && defined(UNITY_HDR_ON) && defined(_EMISSIVE) && defined(_NORMAL) && defined(_ROUGHNESS)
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
				float4 TEXCOORD0 : TEXCOORD0;
				float4 TEXCOORD1 : TEXCOORD1;
				float4 TEXCOORD2 : TEXCOORD2;
				float4 TEXCOORD3 : TEXCOORD3;
				float4 TEXCOORD5 : TEXCOORD5;
				float3 TEXCOORD6 : TEXCOORD6;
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
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0;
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
					o1.zw = v3.xy * _NormalTex_ST.xy + _NormalTex_ST.zw;
					o2.w = r0.x;
					r1.xyz = v1.yyy * transpose(unity_ObjectToWorld)[1].yzx;
					r1.xyz = transpose(unity_ObjectToWorld)[0].yzx * v1.xxx + r1.xyz;
					r1.xyz = transpose(unity_ObjectToWorld)[2].yzx * v1.zzz + r1.xyz;
					r0.x = dot(r1.xyz, r1.xyz);
					r0.x = rsqrt(r0.x);
					r1.xyz = r0.xxx * r1.xyz;
					o2.x = r1.z;
					r2.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r2.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r2.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r0.x = dot(r2.xyz, r2.xyz);
					r0.x = rsqrt(r0.x);
					r2.xyzw = r0.xxxx * r2.xyzz;
					r3.xyz = r1.xyz * r2.wxy;
					r3.xyz = r2.ywx * r1.yzx + -r3.xyz;
					r0.x = v1.w * unity_WorldTransformParams.w;
					r3.xyz = r0.xxx * r3.xyz;
					o2.y = r3.x;
					o2.z = r2.x;
					o3.x = r1.x;
					o4.x = r1.y;
					o3.w = r0.y;
					o4.w = r0.z;
					o3.y = r3.y;
					o4.y = r3.z;
					o3.z = r2.y;
					o4.z = r2.w;
					o5.xyzw = (float4)0;
					r0.x = r2.y * r2.y;
					r0.x = r2.x * r2.x + -r0.x;
					r1.xyzw = r2.ywzx * r2.xyzw;
					r2.x = dot(unity_SHBr.xyzw, r1.xyzw);
					r2.y = dot(unity_SHBg.xyzw, r1.xyzw);
					r2.z = dot(unity_SHBb.xyzw, r1.xyzw);
					o6.xyz = unity_SHC.xyz * r0.xxx + r2.xyz;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xyzw;
					o.TEXCOORD2 = o3.xyzw;
					o.TEXCOORD3 = o4.xyzw;
					o.TEXCOORD5 = o5.xyzw;
					o.TEXCOORD6 = o6.xyz;
					return o;
			}
			#elif defined(LIGHTPROBE_SH) && defined(UNITY_HDR_ON) && defined(_EMISSIVE) && defined(_NORMAL)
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
				float4 TEXCOORD0 : TEXCOORD0;
				float4 TEXCOORD1 : TEXCOORD1;
				float4 TEXCOORD2 : TEXCOORD2;
				float4 TEXCOORD3 : TEXCOORD3;
				float4 TEXCOORD5 : TEXCOORD5;
				float3 TEXCOORD6 : TEXCOORD6;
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
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0;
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
					o1.zw = v3.xy * _NormalTex_ST.xy + _NormalTex_ST.zw;
					o2.w = r0.x;
					r1.xyz = v1.yyy * transpose(unity_ObjectToWorld)[1].yzx;
					r1.xyz = transpose(unity_ObjectToWorld)[0].yzx * v1.xxx + r1.xyz;
					r1.xyz = transpose(unity_ObjectToWorld)[2].yzx * v1.zzz + r1.xyz;
					r0.x = dot(r1.xyz, r1.xyz);
					r0.x = rsqrt(r0.x);
					r1.xyz = r0.xxx * r1.xyz;
					o2.x = r1.z;
					r2.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r2.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r2.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r0.x = dot(r2.xyz, r2.xyz);
					r0.x = rsqrt(r0.x);
					r2.xyzw = r0.xxxx * r2.xyzz;
					r3.xyz = r1.xyz * r2.wxy;
					r3.xyz = r2.ywx * r1.yzx + -r3.xyz;
					r0.x = v1.w * unity_WorldTransformParams.w;
					r3.xyz = r0.xxx * r3.xyz;
					o2.y = r3.x;
					o2.z = r2.x;
					o3.x = r1.x;
					o4.x = r1.y;
					o3.w = r0.y;
					o4.w = r0.z;
					o3.y = r3.y;
					o4.y = r3.z;
					o3.z = r2.y;
					o4.z = r2.w;
					o5.xyzw = (float4)0;
					r0.x = r2.y * r2.y;
					r0.x = r2.x * r2.x + -r0.x;
					r1.xyzw = r2.ywzx * r2.xyzw;
					r2.x = dot(unity_SHBr.xyzw, r1.xyzw);
					r2.y = dot(unity_SHBg.xyzw, r1.xyzw);
					r2.z = dot(unity_SHBb.xyzw, r1.xyzw);
					o6.xyz = unity_SHC.xyz * r0.xxx + r2.xyz;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xyzw;
					o.TEXCOORD2 = o3.xyzw;
					o.TEXCOORD3 = o4.xyzw;
					o.TEXCOORD5 = o5.xyzw;
					o.TEXCOORD6 = o6.xyz;
					return o;
			}
			#elif defined(LIGHTPROBE_SH) && defined(UNITY_HDR_ON) && defined(_EMISSIVE) && defined(_ROUGHNESS)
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
					o4.xyzw = (float4)0;
					r0.w = r0.y * r0.y;
					r0.w = r0.x * r0.x + -r0.w;
					r1.xyzw = r0.yzzx * r0.xyzz;
					r0.x = dot(unity_SHBr.xyzw, r1.xyzw);
					r0.y = dot(unity_SHBg.xyzw, r1.xyzw);
					r0.z = dot(unity_SHBb.xyzw, r1.xyzw);
					o5.xyz = unity_SHC.xyz * r0.www + r0.xyz;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xy;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD2 = o3.xyz;
					o.TEXCOORD4 = o4.xyzw;
					o.TEXCOORD5 = o5.xyz;
					return o;
			}
			#elif defined(LIGHTPROBE_SH) && defined(UNITY_HDR_ON) && defined(_NORMAL) && defined(_ROUGHNESS)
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
				float4 TEXCOORD0 : TEXCOORD0;
				float4 TEXCOORD1 : TEXCOORD1;
				float4 TEXCOORD2 : TEXCOORD2;
				float4 TEXCOORD3 : TEXCOORD3;
				float4 TEXCOORD5 : TEXCOORD5;
				float3 TEXCOORD6 : TEXCOORD6;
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
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0;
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
					o1.zw = v3.xy * _NormalTex_ST.xy + _NormalTex_ST.zw;
					o2.w = r0.x;
					r1.xyz = v1.yyy * transpose(unity_ObjectToWorld)[1].yzx;
					r1.xyz = transpose(unity_ObjectToWorld)[0].yzx * v1.xxx + r1.xyz;
					r1.xyz = transpose(unity_ObjectToWorld)[2].yzx * v1.zzz + r1.xyz;
					r0.x = dot(r1.xyz, r1.xyz);
					r0.x = rsqrt(r0.x);
					r1.xyz = r0.xxx * r1.xyz;
					o2.x = r1.z;
					r2.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r2.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r2.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r0.x = dot(r2.xyz, r2.xyz);
					r0.x = rsqrt(r0.x);
					r2.xyzw = r0.xxxx * r2.xyzz;
					r3.xyz = r1.xyz * r2.wxy;
					r3.xyz = r2.ywx * r1.yzx + -r3.xyz;
					r0.x = v1.w * unity_WorldTransformParams.w;
					r3.xyz = r0.xxx * r3.xyz;
					o2.y = r3.x;
					o2.z = r2.x;
					o3.x = r1.x;
					o4.x = r1.y;
					o3.w = r0.y;
					o4.w = r0.z;
					o3.y = r3.y;
					o4.y = r3.z;
					o3.z = r2.y;
					o4.z = r2.w;
					o5.xyzw = (float4)0;
					r0.x = r2.y * r2.y;
					r0.x = r2.x * r2.x + -r0.x;
					r1.xyzw = r2.ywzx * r2.xyzw;
					r2.x = dot(unity_SHBr.xyzw, r1.xyzw);
					r2.y = dot(unity_SHBg.xyzw, r1.xyzw);
					r2.z = dot(unity_SHBb.xyzw, r1.xyzw);
					o6.xyz = unity_SHC.xyz * r0.xxx + r2.xyz;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xyzw;
					o.TEXCOORD2 = o3.xyzw;
					o.TEXCOORD3 = o4.xyzw;
					o.TEXCOORD5 = o5.xyzw;
					o.TEXCOORD6 = o6.xyz;
					return o;
			}
			#elif defined(LIGHTPROBE_SH) && defined(_EMISSIVE) && defined(_NORMAL) && defined(_ROUGHNESS)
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
				float4 TEXCOORD0 : TEXCOORD0;
				float4 TEXCOORD1 : TEXCOORD1;
				float4 TEXCOORD2 : TEXCOORD2;
				float4 TEXCOORD3 : TEXCOORD3;
				float4 TEXCOORD5 : TEXCOORD5;
				float3 TEXCOORD6 : TEXCOORD6;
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
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0;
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
					o1.zw = v3.xy * _NormalTex_ST.xy + _NormalTex_ST.zw;
					o2.w = r0.x;
					r1.xyz = v1.yyy * transpose(unity_ObjectToWorld)[1].yzx;
					r1.xyz = transpose(unity_ObjectToWorld)[0].yzx * v1.xxx + r1.xyz;
					r1.xyz = transpose(unity_ObjectToWorld)[2].yzx * v1.zzz + r1.xyz;
					r0.x = dot(r1.xyz, r1.xyz);
					r0.x = rsqrt(r0.x);
					r1.xyz = r0.xxx * r1.xyz;
					o2.x = r1.z;
					r2.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r2.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r2.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r0.x = dot(r2.xyz, r2.xyz);
					r0.x = rsqrt(r0.x);
					r2.xyzw = r0.xxxx * r2.xyzz;
					r3.xyz = r1.xyz * r2.wxy;
					r3.xyz = r2.ywx * r1.yzx + -r3.xyz;
					r0.x = v1.w * unity_WorldTransformParams.w;
					r3.xyz = r0.xxx * r3.xyz;
					o2.y = r3.x;
					o2.z = r2.x;
					o3.x = r1.x;
					o4.x = r1.y;
					o3.w = r0.y;
					o4.w = r0.z;
					o3.y = r3.y;
					o4.y = r3.z;
					o3.z = r2.y;
					o4.z = r2.w;
					o5.xyzw = (float4)0;
					r0.x = r2.y * r2.y;
					r0.x = r2.x * r2.x + -r0.x;
					r1.xyzw = r2.ywzx * r2.xyzw;
					r2.x = dot(unity_SHBr.xyzw, r1.xyzw);
					r2.y = dot(unity_SHBg.xyzw, r1.xyzw);
					r2.z = dot(unity_SHBb.xyzw, r1.xyzw);
					o6.xyz = unity_SHC.xyz * r0.xxx + r2.xyz;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xyzw;
					o.TEXCOORD2 = o3.xyzw;
					o.TEXCOORD3 = o4.xyzw;
					o.TEXCOORD5 = o5.xyzw;
					o.TEXCOORD6 = o6.xyz;
					return o;
			}
			#elif defined(UNITY_HDR_ON) && defined(_EMISSIVE) && defined(_NORMAL) && defined(_ROUGHNESS)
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
				float4 TEXCOORD0 : TEXCOORD0;
				float4 TEXCOORD1 : TEXCOORD1;
				float4 TEXCOORD2 : TEXCOORD2;
				float4 TEXCOORD3 : TEXCOORD3;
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
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0;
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
					o1.zw = v3.xy * _NormalTex_ST.xy + _NormalTex_ST.zw;
					o2.w = r0.x;
					r1.y = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r1.z = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r1.x = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r0.x = dot(r1.xyz, r1.xyz);
					r0.x = rsqrt(r0.x);
					r1.xyz = r0.xxx * r1.xyz;
					r2.xyz = v1.yyy * transpose(unity_ObjectToWorld)[1].yzx;
					r2.xyz = transpose(unity_ObjectToWorld)[0].yzx * v1.xxx + r2.xyz;
					r2.xyz = transpose(unity_ObjectToWorld)[2].yzx * v1.zzz + r2.xyz;
					r0.x = dot(r2.xyz, r2.xyz);
					r0.x = rsqrt(r0.x);
					r2.xyz = r0.xxx * r2.xyz;
					r3.xyz = r1.xyz * r2.xyz;
					r3.xyz = r1.zxy * r2.yzx + -r3.xyz;
					r0.x = v1.w * unity_WorldTransformParams.w;
					r3.xyz = r0.xxx * r3.xyz;
					o2.y = r3.x;
					o2.x = r2.z;
					o2.z = r1.y;
					o3.x = r2.x;
					o4.x = r2.y;
					o3.z = r1.z;
					o4.z = r1.x;
					o3.w = r0.y;
					o4.w = r0.z;
					o3.y = r3.y;
					o4.y = r3.z;
					o5.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xyzw;
					o.TEXCOORD2 = o3.xyzw;
					o.TEXCOORD3 = o4.xyzw;
					o.TEXCOORD5 = o5.xyzw;
					return o;
			}
			#elif defined(LIGHTPROBE_SH) && defined(UNITY_HDR_ON) && defined(_EMISSIVE)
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
					o4.xyzw = (float4)0;
					r0.w = r0.y * r0.y;
					r0.w = r0.x * r0.x + -r0.w;
					r1.xyzw = r0.yzzx * r0.xyzz;
					r0.x = dot(unity_SHBr.xyzw, r1.xyzw);
					r0.y = dot(unity_SHBg.xyzw, r1.xyzw);
					r0.z = dot(unity_SHBb.xyzw, r1.xyzw);
					o5.xyz = unity_SHC.xyz * r0.www + r0.xyz;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xy;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD2 = o3.xyz;
					o.TEXCOORD4 = o4.xyzw;
					o.TEXCOORD5 = o5.xyz;
					return o;
			}
			#elif defined(LIGHTPROBE_SH) && defined(UNITY_HDR_ON) && defined(_NORMAL)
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
				float4 TEXCOORD0 : TEXCOORD0;
				float4 TEXCOORD1 : TEXCOORD1;
				float4 TEXCOORD2 : TEXCOORD2;
				float4 TEXCOORD3 : TEXCOORD3;
				float4 TEXCOORD5 : TEXCOORD5;
				float3 TEXCOORD6 : TEXCOORD6;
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
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0;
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
					o1.zw = v3.xy * _NormalTex_ST.xy + _NormalTex_ST.zw;
					o2.w = r0.x;
					r1.xyz = v1.yyy * transpose(unity_ObjectToWorld)[1].yzx;
					r1.xyz = transpose(unity_ObjectToWorld)[0].yzx * v1.xxx + r1.xyz;
					r1.xyz = transpose(unity_ObjectToWorld)[2].yzx * v1.zzz + r1.xyz;
					r0.x = dot(r1.xyz, r1.xyz);
					r0.x = rsqrt(r0.x);
					r1.xyz = r0.xxx * r1.xyz;
					o2.x = r1.z;
					r2.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r2.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r2.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r0.x = dot(r2.xyz, r2.xyz);
					r0.x = rsqrt(r0.x);
					r2.xyzw = r0.xxxx * r2.xyzz;
					r3.xyz = r1.xyz * r2.wxy;
					r3.xyz = r2.ywx * r1.yzx + -r3.xyz;
					r0.x = v1.w * unity_WorldTransformParams.w;
					r3.xyz = r0.xxx * r3.xyz;
					o2.y = r3.x;
					o2.z = r2.x;
					o3.x = r1.x;
					o4.x = r1.y;
					o3.w = r0.y;
					o4.w = r0.z;
					o3.y = r3.y;
					o4.y = r3.z;
					o3.z = r2.y;
					o4.z = r2.w;
					o5.xyzw = (float4)0;
					r0.x = r2.y * r2.y;
					r0.x = r2.x * r2.x + -r0.x;
					r1.xyzw = r2.ywzx * r2.xyzw;
					r2.x = dot(unity_SHBr.xyzw, r1.xyzw);
					r2.y = dot(unity_SHBg.xyzw, r1.xyzw);
					r2.z = dot(unity_SHBb.xyzw, r1.xyzw);
					o6.xyz = unity_SHC.xyz * r0.xxx + r2.xyz;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xyzw;
					o.TEXCOORD2 = o3.xyzw;
					o.TEXCOORD3 = o4.xyzw;
					o.TEXCOORD5 = o5.xyzw;
					o.TEXCOORD6 = o6.xyz;
					return o;
			}
			#elif defined(LIGHTPROBE_SH) && defined(UNITY_HDR_ON) && defined(_ROUGHNESS)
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
					o4.xyzw = (float4)0;
					r0.w = r0.y * r0.y;
					r0.w = r0.x * r0.x + -r0.w;
					r1.xyzw = r0.yzzx * r0.xyzz;
					r0.x = dot(unity_SHBr.xyzw, r1.xyzw);
					r0.y = dot(unity_SHBg.xyzw, r1.xyzw);
					r0.z = dot(unity_SHBb.xyzw, r1.xyzw);
					o5.xyz = unity_SHC.xyz * r0.www + r0.xyz;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xy;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD2 = o3.xyz;
					o.TEXCOORD4 = o4.xyzw;
					o.TEXCOORD5 = o5.xyz;
					return o;
			}
			#elif defined(LIGHTPROBE_SH) && defined(_EMISSIVE) && defined(_NORMAL)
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
				float4 TEXCOORD0 : TEXCOORD0;
				float4 TEXCOORD1 : TEXCOORD1;
				float4 TEXCOORD2 : TEXCOORD2;
				float4 TEXCOORD3 : TEXCOORD3;
				float4 TEXCOORD5 : TEXCOORD5;
				float3 TEXCOORD6 : TEXCOORD6;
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
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0;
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
					o1.zw = v3.xy * _NormalTex_ST.xy + _NormalTex_ST.zw;
					o2.w = r0.x;
					r1.xyz = v1.yyy * transpose(unity_ObjectToWorld)[1].yzx;
					r1.xyz = transpose(unity_ObjectToWorld)[0].yzx * v1.xxx + r1.xyz;
					r1.xyz = transpose(unity_ObjectToWorld)[2].yzx * v1.zzz + r1.xyz;
					r0.x = dot(r1.xyz, r1.xyz);
					r0.x = rsqrt(r0.x);
					r1.xyz = r0.xxx * r1.xyz;
					o2.x = r1.z;
					r2.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r2.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r2.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r0.x = dot(r2.xyz, r2.xyz);
					r0.x = rsqrt(r0.x);
					r2.xyzw = r0.xxxx * r2.xyzz;
					r3.xyz = r1.xyz * r2.wxy;
					r3.xyz = r2.ywx * r1.yzx + -r3.xyz;
					r0.x = v1.w * unity_WorldTransformParams.w;
					r3.xyz = r0.xxx * r3.xyz;
					o2.y = r3.x;
					o2.z = r2.x;
					o3.x = r1.x;
					o4.x = r1.y;
					o3.w = r0.y;
					o4.w = r0.z;
					o3.y = r3.y;
					o4.y = r3.z;
					o3.z = r2.y;
					o4.z = r2.w;
					o5.xyzw = (float4)0;
					r0.x = r2.y * r2.y;
					r0.x = r2.x * r2.x + -r0.x;
					r1.xyzw = r2.ywzx * r2.xyzw;
					r2.x = dot(unity_SHBr.xyzw, r1.xyzw);
					r2.y = dot(unity_SHBg.xyzw, r1.xyzw);
					r2.z = dot(unity_SHBb.xyzw, r1.xyzw);
					o6.xyz = unity_SHC.xyz * r0.xxx + r2.xyz;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xyzw;
					o.TEXCOORD2 = o3.xyzw;
					o.TEXCOORD3 = o4.xyzw;
					o.TEXCOORD5 = o5.xyzw;
					o.TEXCOORD6 = o6.xyz;
					return o;
			}
			#elif defined(LIGHTPROBE_SH) && defined(_EMISSIVE) && defined(_ROUGHNESS)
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
					o4.xyzw = (float4)0;
					r0.w = r0.y * r0.y;
					r0.w = r0.x * r0.x + -r0.w;
					r1.xyzw = r0.yzzx * r0.xyzz;
					r0.x = dot(unity_SHBr.xyzw, r1.xyzw);
					r0.y = dot(unity_SHBg.xyzw, r1.xyzw);
					r0.z = dot(unity_SHBb.xyzw, r1.xyzw);
					o5.xyz = unity_SHC.xyz * r0.www + r0.xyz;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xy;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD2 = o3.xyz;
					o.TEXCOORD4 = o4.xyzw;
					o.TEXCOORD5 = o5.xyz;
					return o;
			}
			#elif defined(LIGHTPROBE_SH) && defined(_NORMAL) && defined(_ROUGHNESS)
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
				float4 TEXCOORD0 : TEXCOORD0;
				float4 TEXCOORD1 : TEXCOORD1;
				float4 TEXCOORD2 : TEXCOORD2;
				float4 TEXCOORD3 : TEXCOORD3;
				float4 TEXCOORD5 : TEXCOORD5;
				float3 TEXCOORD6 : TEXCOORD6;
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
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0;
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
					o1.zw = v3.xy * _NormalTex_ST.xy + _NormalTex_ST.zw;
					o2.w = r0.x;
					r1.xyz = v1.yyy * transpose(unity_ObjectToWorld)[1].yzx;
					r1.xyz = transpose(unity_ObjectToWorld)[0].yzx * v1.xxx + r1.xyz;
					r1.xyz = transpose(unity_ObjectToWorld)[2].yzx * v1.zzz + r1.xyz;
					r0.x = dot(r1.xyz, r1.xyz);
					r0.x = rsqrt(r0.x);
					r1.xyz = r0.xxx * r1.xyz;
					o2.x = r1.z;
					r2.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r2.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r2.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r0.x = dot(r2.xyz, r2.xyz);
					r0.x = rsqrt(r0.x);
					r2.xyzw = r0.xxxx * r2.xyzz;
					r3.xyz = r1.xyz * r2.wxy;
					r3.xyz = r2.ywx * r1.yzx + -r3.xyz;
					r0.x = v1.w * unity_WorldTransformParams.w;
					r3.xyz = r0.xxx * r3.xyz;
					o2.y = r3.x;
					o2.z = r2.x;
					o3.x = r1.x;
					o4.x = r1.y;
					o3.w = r0.y;
					o4.w = r0.z;
					o3.y = r3.y;
					o4.y = r3.z;
					o3.z = r2.y;
					o4.z = r2.w;
					o5.xyzw = (float4)0;
					r0.x = r2.y * r2.y;
					r0.x = r2.x * r2.x + -r0.x;
					r1.xyzw = r2.ywzx * r2.xyzw;
					r2.x = dot(unity_SHBr.xyzw, r1.xyzw);
					r2.y = dot(unity_SHBg.xyzw, r1.xyzw);
					r2.z = dot(unity_SHBb.xyzw, r1.xyzw);
					o6.xyz = unity_SHC.xyz * r0.xxx + r2.xyz;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xyzw;
					o.TEXCOORD2 = o3.xyzw;
					o.TEXCOORD3 = o4.xyzw;
					o.TEXCOORD5 = o5.xyzw;
					o.TEXCOORD6 = o6.xyz;
					return o;
			}
			#elif defined(UNITY_HDR_ON) && defined(_EMISSIVE) && defined(_NORMAL)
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
				float4 TEXCOORD0 : TEXCOORD0;
				float4 TEXCOORD1 : TEXCOORD1;
				float4 TEXCOORD2 : TEXCOORD2;
				float4 TEXCOORD3 : TEXCOORD3;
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
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0;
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
					o1.zw = v3.xy * _NormalTex_ST.xy + _NormalTex_ST.zw;
					o2.w = r0.x;
					r1.y = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r1.z = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r1.x = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r0.x = dot(r1.xyz, r1.xyz);
					r0.x = rsqrt(r0.x);
					r1.xyz = r0.xxx * r1.xyz;
					r2.xyz = v1.yyy * transpose(unity_ObjectToWorld)[1].yzx;
					r2.xyz = transpose(unity_ObjectToWorld)[0].yzx * v1.xxx + r2.xyz;
					r2.xyz = transpose(unity_ObjectToWorld)[2].yzx * v1.zzz + r2.xyz;
					r0.x = dot(r2.xyz, r2.xyz);
					r0.x = rsqrt(r0.x);
					r2.xyz = r0.xxx * r2.xyz;
					r3.xyz = r1.xyz * r2.xyz;
					r3.xyz = r1.zxy * r2.yzx + -r3.xyz;
					r0.x = v1.w * unity_WorldTransformParams.w;
					r3.xyz = r0.xxx * r3.xyz;
					o2.y = r3.x;
					o2.x = r2.z;
					o2.z = r1.y;
					o3.x = r2.x;
					o4.x = r2.y;
					o3.z = r1.z;
					o4.z = r1.x;
					o3.w = r0.y;
					o4.w = r0.z;
					o3.y = r3.y;
					o4.y = r3.z;
					o5.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xyzw;
					o.TEXCOORD2 = o3.xyzw;
					o.TEXCOORD3 = o4.xyzw;
					o.TEXCOORD5 = o5.xyzw;
					return o;
			}
			#elif defined(UNITY_HDR_ON) && defined(_EMISSIVE) && defined(_ROUGHNESS)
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
			#elif defined(UNITY_HDR_ON) && defined(_NORMAL) && defined(_ROUGHNESS)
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
				float4 TEXCOORD0 : TEXCOORD0;
				float4 TEXCOORD1 : TEXCOORD1;
				float4 TEXCOORD2 : TEXCOORD2;
				float4 TEXCOORD3 : TEXCOORD3;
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
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0;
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
					o1.zw = v3.xy * _NormalTex_ST.xy + _NormalTex_ST.zw;
					o2.w = r0.x;
					r1.y = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r1.z = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r1.x = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r0.x = dot(r1.xyz, r1.xyz);
					r0.x = rsqrt(r0.x);
					r1.xyz = r0.xxx * r1.xyz;
					r2.xyz = v1.yyy * transpose(unity_ObjectToWorld)[1].yzx;
					r2.xyz = transpose(unity_ObjectToWorld)[0].yzx * v1.xxx + r2.xyz;
					r2.xyz = transpose(unity_ObjectToWorld)[2].yzx * v1.zzz + r2.xyz;
					r0.x = dot(r2.xyz, r2.xyz);
					r0.x = rsqrt(r0.x);
					r2.xyz = r0.xxx * r2.xyz;
					r3.xyz = r1.xyz * r2.xyz;
					r3.xyz = r1.zxy * r2.yzx + -r3.xyz;
					r0.x = v1.w * unity_WorldTransformParams.w;
					r3.xyz = r0.xxx * r3.xyz;
					o2.y = r3.x;
					o2.x = r2.z;
					o2.z = r1.y;
					o3.x = r2.x;
					o4.x = r2.y;
					o3.z = r1.z;
					o4.z = r1.x;
					o3.w = r0.y;
					o4.w = r0.z;
					o3.y = r3.y;
					o4.y = r3.z;
					o5.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xyzw;
					o.TEXCOORD2 = o3.xyzw;
					o.TEXCOORD3 = o4.xyzw;
					o.TEXCOORD5 = o5.xyzw;
					return o;
			}
			#elif defined(_EMISSIVE) && defined(_NORMAL) && defined(_ROUGHNESS)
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
				float4 TEXCOORD0 : TEXCOORD0;
				float4 TEXCOORD1 : TEXCOORD1;
				float4 TEXCOORD2 : TEXCOORD2;
				float4 TEXCOORD3 : TEXCOORD3;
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
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0;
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
					o1.zw = v3.xy * _NormalTex_ST.xy + _NormalTex_ST.zw;
					o2.w = r0.x;
					r1.y = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r1.z = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r1.x = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r0.x = dot(r1.xyz, r1.xyz);
					r0.x = rsqrt(r0.x);
					r1.xyz = r0.xxx * r1.xyz;
					r2.xyz = v1.yyy * transpose(unity_ObjectToWorld)[1].yzx;
					r2.xyz = transpose(unity_ObjectToWorld)[0].yzx * v1.xxx + r2.xyz;
					r2.xyz = transpose(unity_ObjectToWorld)[2].yzx * v1.zzz + r2.xyz;
					r0.x = dot(r2.xyz, r2.xyz);
					r0.x = rsqrt(r0.x);
					r2.xyz = r0.xxx * r2.xyz;
					r3.xyz = r1.xyz * r2.xyz;
					r3.xyz = r1.zxy * r2.yzx + -r3.xyz;
					r0.x = v1.w * unity_WorldTransformParams.w;
					r3.xyz = r0.xxx * r3.xyz;
					o2.y = r3.x;
					o2.x = r2.z;
					o2.z = r1.y;
					o3.x = r2.x;
					o4.x = r2.y;
					o3.z = r1.z;
					o4.z = r1.x;
					o3.w = r0.y;
					o4.w = r0.z;
					o3.y = r3.y;
					o4.y = r3.z;
					o5.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xyzw;
					o.TEXCOORD2 = o3.xyzw;
					o.TEXCOORD3 = o4.xyzw;
					o.TEXCOORD5 = o5.xyzw;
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
				float2 TEXCOORD0 : TEXCOORD0;
				float3 TEXCOORD1 : TEXCOORD1;
				float3 TEXCOORD2 : TEXCOORD2;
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
					o4.xyzw = (float4)0;
					r0.w = r0.y * r0.y;
					r0.w = r0.x * r0.x + -r0.w;
					r1.xyzw = r0.yzzx * r0.xyzz;
					r0.x = dot(unity_SHBr.xyzw, r1.xyzw);
					r0.y = dot(unity_SHBg.xyzw, r1.xyzw);
					r0.z = dot(unity_SHBb.xyzw, r1.xyzw);
					o5.xyz = unity_SHC.xyz * r0.www + r0.xyz;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xy;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD2 = o3.xyz;
					o.TEXCOORD4 = o4.xyzw;
					o.TEXCOORD5 = o5.xyz;
					return o;
			}
			#elif defined(LIGHTPROBE_SH) && defined(_EMISSIVE)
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
					o4.xyzw = (float4)0;
					r0.w = r0.y * r0.y;
					r0.w = r0.x * r0.x + -r0.w;
					r1.xyzw = r0.yzzx * r0.xyzz;
					r0.x = dot(unity_SHBr.xyzw, r1.xyzw);
					r0.y = dot(unity_SHBg.xyzw, r1.xyzw);
					r0.z = dot(unity_SHBb.xyzw, r1.xyzw);
					o5.xyz = unity_SHC.xyz * r0.www + r0.xyz;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xy;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD2 = o3.xyz;
					o.TEXCOORD4 = o4.xyzw;
					o.TEXCOORD5 = o5.xyz;
					return o;
			}
			#elif defined(LIGHTPROBE_SH) && defined(_NORMAL)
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
				float4 TEXCOORD0 : TEXCOORD0;
				float4 TEXCOORD1 : TEXCOORD1;
				float4 TEXCOORD2 : TEXCOORD2;
				float4 TEXCOORD3 : TEXCOORD3;
				float4 TEXCOORD5 : TEXCOORD5;
				float3 TEXCOORD6 : TEXCOORD6;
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
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0;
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
					o1.zw = v3.xy * _NormalTex_ST.xy + _NormalTex_ST.zw;
					o2.w = r0.x;
					r1.xyz = v1.yyy * transpose(unity_ObjectToWorld)[1].yzx;
					r1.xyz = transpose(unity_ObjectToWorld)[0].yzx * v1.xxx + r1.xyz;
					r1.xyz = transpose(unity_ObjectToWorld)[2].yzx * v1.zzz + r1.xyz;
					r0.x = dot(r1.xyz, r1.xyz);
					r0.x = rsqrt(r0.x);
					r1.xyz = r0.xxx * r1.xyz;
					o2.x = r1.z;
					r2.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r2.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r2.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r0.x = dot(r2.xyz, r2.xyz);
					r0.x = rsqrt(r0.x);
					r2.xyzw = r0.xxxx * r2.xyzz;
					r3.xyz = r1.xyz * r2.wxy;
					r3.xyz = r2.ywx * r1.yzx + -r3.xyz;
					r0.x = v1.w * unity_WorldTransformParams.w;
					r3.xyz = r0.xxx * r3.xyz;
					o2.y = r3.x;
					o2.z = r2.x;
					o3.x = r1.x;
					o4.x = r1.y;
					o3.w = r0.y;
					o4.w = r0.z;
					o3.y = r3.y;
					o4.y = r3.z;
					o3.z = r2.y;
					o4.z = r2.w;
					o5.xyzw = (float4)0;
					r0.x = r2.y * r2.y;
					r0.x = r2.x * r2.x + -r0.x;
					r1.xyzw = r2.ywzx * r2.xyzw;
					r2.x = dot(unity_SHBr.xyzw, r1.xyzw);
					r2.y = dot(unity_SHBg.xyzw, r1.xyzw);
					r2.z = dot(unity_SHBb.xyzw, r1.xyzw);
					o6.xyz = unity_SHC.xyz * r0.xxx + r2.xyz;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xyzw;
					o.TEXCOORD2 = o3.xyzw;
					o.TEXCOORD3 = o4.xyzw;
					o.TEXCOORD5 = o5.xyzw;
					o.TEXCOORD6 = o6.xyz;
					return o;
			}
			#elif defined(LIGHTPROBE_SH) && defined(_ROUGHNESS)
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
					o4.xyzw = (float4)0;
					r0.w = r0.y * r0.y;
					r0.w = r0.x * r0.x + -r0.w;
					r1.xyzw = r0.yzzx * r0.xyzz;
					r0.x = dot(unity_SHBr.xyzw, r1.xyzw);
					r0.y = dot(unity_SHBg.xyzw, r1.xyzw);
					r0.z = dot(unity_SHBb.xyzw, r1.xyzw);
					o5.xyz = unity_SHC.xyz * r0.www + r0.xyz;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xy;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD2 = o3.xyz;
					o.TEXCOORD4 = o4.xyzw;
					o.TEXCOORD5 = o5.xyz;
					return o;
			}
			#elif defined(UNITY_HDR_ON) && defined(_EMISSIVE)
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
			#elif defined(UNITY_HDR_ON) && defined(_NORMAL)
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
				float4 TEXCOORD0 : TEXCOORD0;
				float4 TEXCOORD1 : TEXCOORD1;
				float4 TEXCOORD2 : TEXCOORD2;
				float4 TEXCOORD3 : TEXCOORD3;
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
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0;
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
					o1.zw = v3.xy * _NormalTex_ST.xy + _NormalTex_ST.zw;
					o2.w = r0.x;
					r1.y = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r1.z = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r1.x = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r0.x = dot(r1.xyz, r1.xyz);
					r0.x = rsqrt(r0.x);
					r1.xyz = r0.xxx * r1.xyz;
					r2.xyz = v1.yyy * transpose(unity_ObjectToWorld)[1].yzx;
					r2.xyz = transpose(unity_ObjectToWorld)[0].yzx * v1.xxx + r2.xyz;
					r2.xyz = transpose(unity_ObjectToWorld)[2].yzx * v1.zzz + r2.xyz;
					r0.x = dot(r2.xyz, r2.xyz);
					r0.x = rsqrt(r0.x);
					r2.xyz = r0.xxx * r2.xyz;
					r3.xyz = r1.xyz * r2.xyz;
					r3.xyz = r1.zxy * r2.yzx + -r3.xyz;
					r0.x = v1.w * unity_WorldTransformParams.w;
					r3.xyz = r0.xxx * r3.xyz;
					o2.y = r3.x;
					o2.x = r2.z;
					o2.z = r1.y;
					o3.x = r2.x;
					o4.x = r2.y;
					o3.z = r1.z;
					o4.z = r1.x;
					o3.w = r0.y;
					o4.w = r0.z;
					o3.y = r3.y;
					o4.y = r3.z;
					o5.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xyzw;
					o.TEXCOORD2 = o3.xyzw;
					o.TEXCOORD3 = o4.xyzw;
					o.TEXCOORD5 = o5.xyzw;
					return o;
			}
			#elif defined(UNITY_HDR_ON) && defined(_ROUGHNESS)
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
			#elif defined(_EMISSIVE) && defined(_NORMAL)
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
				float4 TEXCOORD0 : TEXCOORD0;
				float4 TEXCOORD1 : TEXCOORD1;
				float4 TEXCOORD2 : TEXCOORD2;
				float4 TEXCOORD3 : TEXCOORD3;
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
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0;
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
					o1.zw = v3.xy * _NormalTex_ST.xy + _NormalTex_ST.zw;
					o2.w = r0.x;
					r1.y = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r1.z = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r1.x = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r0.x = dot(r1.xyz, r1.xyz);
					r0.x = rsqrt(r0.x);
					r1.xyz = r0.xxx * r1.xyz;
					r2.xyz = v1.yyy * transpose(unity_ObjectToWorld)[1].yzx;
					r2.xyz = transpose(unity_ObjectToWorld)[0].yzx * v1.xxx + r2.xyz;
					r2.xyz = transpose(unity_ObjectToWorld)[2].yzx * v1.zzz + r2.xyz;
					r0.x = dot(r2.xyz, r2.xyz);
					r0.x = rsqrt(r0.x);
					r2.xyz = r0.xxx * r2.xyz;
					r3.xyz = r1.xyz * r2.xyz;
					r3.xyz = r1.zxy * r2.yzx + -r3.xyz;
					r0.x = v1.w * unity_WorldTransformParams.w;
					r3.xyz = r0.xxx * r3.xyz;
					o2.y = r3.x;
					o2.x = r2.z;
					o2.z = r1.y;
					o3.x = r2.x;
					o4.x = r2.y;
					o3.z = r1.z;
					o4.z = r1.x;
					o3.w = r0.y;
					o4.w = r0.z;
					o3.y = r3.y;
					o4.y = r3.z;
					o5.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xyzw;
					o.TEXCOORD2 = o3.xyzw;
					o.TEXCOORD3 = o4.xyzw;
					o.TEXCOORD5 = o5.xyzw;
					return o;
			}
			#elif defined(_EMISSIVE) && defined(_ROUGHNESS)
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
			#elif defined(_NORMAL) && defined(_ROUGHNESS)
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
				float4 TEXCOORD0 : TEXCOORD0;
				float4 TEXCOORD1 : TEXCOORD1;
				float4 TEXCOORD2 : TEXCOORD2;
				float4 TEXCOORD3 : TEXCOORD3;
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
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0;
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
					o1.zw = v3.xy * _NormalTex_ST.xy + _NormalTex_ST.zw;
					o2.w = r0.x;
					r1.y = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r1.z = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r1.x = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r0.x = dot(r1.xyz, r1.xyz);
					r0.x = rsqrt(r0.x);
					r1.xyz = r0.xxx * r1.xyz;
					r2.xyz = v1.yyy * transpose(unity_ObjectToWorld)[1].yzx;
					r2.xyz = transpose(unity_ObjectToWorld)[0].yzx * v1.xxx + r2.xyz;
					r2.xyz = transpose(unity_ObjectToWorld)[2].yzx * v1.zzz + r2.xyz;
					r0.x = dot(r2.xyz, r2.xyz);
					r0.x = rsqrt(r0.x);
					r2.xyz = r0.xxx * r2.xyz;
					r3.xyz = r1.xyz * r2.xyz;
					r3.xyz = r1.zxy * r2.yzx + -r3.xyz;
					r0.x = v1.w * unity_WorldTransformParams.w;
					r3.xyz = r0.xxx * r3.xyz;
					o2.y = r3.x;
					o2.x = r2.z;
					o2.z = r1.y;
					o3.x = r2.x;
					o4.x = r2.y;
					o3.z = r1.z;
					o4.z = r1.x;
					o3.w = r0.y;
					o4.w = r0.z;
					o3.y = r3.y;
					o4.y = r3.z;
					o5.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xyzw;
					o.TEXCOORD2 = o3.xyzw;
					o.TEXCOORD3 = o4.xyzw;
					o.TEXCOORD5 = o5.xyzw;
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
					o4.xyzw = (float4)0;
					r0.w = r0.y * r0.y;
					r0.w = r0.x * r0.x + -r0.w;
					r1.xyzw = r0.yzzx * r0.xyzz;
					r0.x = dot(unity_SHBr.xyzw, r1.xyzw);
					r0.y = dot(unity_SHBg.xyzw, r1.xyzw);
					r0.z = dot(unity_SHBb.xyzw, r1.xyzw);
					o5.xyz = unity_SHC.xyz * r0.www + r0.xyz;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xy;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD2 = o3.xyz;
					o.TEXCOORD4 = o4.xyzw;
					o.TEXCOORD5 = o5.xyz;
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
			#elif defined(_EMISSIVE)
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
			#elif defined(_NORMAL)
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
				float4 TEXCOORD0 : TEXCOORD0;
				float4 TEXCOORD1 : TEXCOORD1;
				float4 TEXCOORD2 : TEXCOORD2;
				float4 TEXCOORD3 : TEXCOORD3;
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
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0;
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
					o1.zw = v3.xy * _NormalTex_ST.xy + _NormalTex_ST.zw;
					o2.w = r0.x;
					r1.y = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r1.z = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r1.x = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r0.x = dot(r1.xyz, r1.xyz);
					r0.x = rsqrt(r0.x);
					r1.xyz = r0.xxx * r1.xyz;
					r2.xyz = v1.yyy * transpose(unity_ObjectToWorld)[1].yzx;
					r2.xyz = transpose(unity_ObjectToWorld)[0].yzx * v1.xxx + r2.xyz;
					r2.xyz = transpose(unity_ObjectToWorld)[2].yzx * v1.zzz + r2.xyz;
					r0.x = dot(r2.xyz, r2.xyz);
					r0.x = rsqrt(r0.x);
					r2.xyz = r0.xxx * r2.xyz;
					r3.xyz = r1.xyz * r2.xyz;
					r3.xyz = r1.zxy * r2.yzx + -r3.xyz;
					r0.x = v1.w * unity_WorldTransformParams.w;
					r3.xyz = r0.xxx * r3.xyz;
					o2.y = r3.x;
					o2.x = r2.z;
					o2.z = r1.y;
					o3.x = r2.x;
					o4.x = r2.y;
					o3.z = r1.z;
					o4.z = r1.x;
					o3.w = r0.y;
					o4.w = r0.z;
					o3.y = r3.y;
					o4.y = r3.z;
					o5.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xyzw;
					o.TEXCOORD2 = o3.xyzw;
					o.TEXCOORD3 = o4.xyzw;
					o.TEXCOORD5 = o5.xyzw;
					return o;
			}
			#elif defined(_ROUGHNESS)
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
			#endif

			#if defined(LIGHTPROBE_SH) && defined(UNITY_HDR_ON) && defined(_EMISSIVE) && defined(_NORMAL) && defined(_ROUGHNESS)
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
					v1.xyzw = i.TEXCOORD0;
					v2.xyzw = i.TEXCOORD1;
					v3.xyzw = i.TEXCOORD2;
					v4.xyzw = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD5;
					v6.xyz = i.TEXCOORD6;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0;
					r0.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
					r1.xyzw = _RoughnessMap.Sample(sampler_RoughnessMap, v1.xy).xyzw;
					o1.w = -r1.x + 1.0;
					r1.xyzw = _EmissiveMap.Sample(sampler_EmissiveMap, v1.xy).xyzw;
					r2.xyzw = _NormalTex.Sample(sampler_NormalTex, v1.zw).xyzw;
					r2.x = r2.w * r2.x;
					r2.xy = r2.xy * (float2)2.0 + (float2)-1.0;
					r0.w = dot(r2.xy, r2.xy);
					r0.w = min(r0.w, 1.0);
					r0.w = -r0.w + 1.0;
					r2.z = sqrt(r0.w);
					r3.x = dot(v2.xyz, r2.xyz);
					r3.y = dot(v3.xyz, r2.xyz);
					r3.z = dot(v4.xyz, r2.xyz);
					r0.w = dot(r3.xyz, r3.xyz);
					r0.w = rsqrt(r0.w);
					r2.xyz = r0.www * r3.xyz;
					r0.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r0.w) != 0u)
					{
						r0.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r3.xyz = v3.www * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r3.xyz = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v2.www + r3.xyz;
						r3.xyz = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v4.www + r3.xyz;
						r3.xyz = r3.xyz + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r4.y = v2.w;
						r4.z = v3.w;
						r4.w = v4.w;
						r3.xyz = (asuint(r0.www) != 0u) ? r3.xyz : r4.yzw;
						r3.xyz = r3.xyz + -unity_ProbeVolumeMin.xyz;
						r3.yzw = r3.xyz * unity_ProbeVolumeSizeInv.xyz;
						r0.w = r3.y * 0.25;
						r1.w = unity_ProbeVolumeParams.z * 0.5;
						r3.y = -unity_ProbeVolumeParams.z * 0.5 + 0.25;
						r0.w = max(r0.w, r1.w);
						r3.x = min(r3.y, r0.w);
						r4.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r3.xzw).xyzw;
						r5.xyz = r3.xzw + float3(0.25, 0, 0);
						r5.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r5.xyz).xyzw;
						r3.xyz = r3.xzw + float3(0.5, 0, 0);
						r3.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r3.xyz).xyzw;
						r2.w = 1.0;
						r4.x = dot(r4.xyzw, r2.xyzw);
						r4.y = dot(r5.xyzw, r2.xyzw);
						r4.z = dot(r3.xyzw, r2.xyzw);
					}
					else
					{
						r2.w = 1.0;
						r4.x = dot(unity_SHAr.xyzw, r2.xyzw);
						r4.y = dot(unity_SHAg.xyzw, r2.xyzw);
						r4.z = dot(unity_SHAb.xyzw, r2.xyzw);
					}
					r3.xyz = r4.xyz + v6.xyz;
					r3.xyz = max(r3.xyz, (float3)0);
					r0.xyz = r0.xyz * (float3)0.9606;
					r3.xyz = r3.xyz * r0.xyz;
					o2.xyz = r2.xyz * (float3)0.5 + (float3)0.5;
					o3.xyz = r1.xyz * _GlobalEmission.xxx + r3.xyz;
					o0.xyz = r0.xyz;
					o0.w = 1.0;
					o1.xyz = (float3)0.0394;
					o2.w = 1.0;
					o3.w = 1.0;
			}
			#elif defined(LIGHTPROBE_SH) && defined(UNITY_HDR_ON) && defined(_EMISSIVE) && defined(_NORMAL)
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
					v1.xyzw = i.TEXCOORD0;
					v2.xyzw = i.TEXCOORD1;
					v3.xyzw = i.TEXCOORD2;
					v4.xyzw = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD5;
					v6.xyz = i.TEXCOORD6;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0;
					r0.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
					r1.xyzw = _GlossinessMap.Sample(sampler_GlossinessMap, v1.xy).xyzw;
					r2.xyzw = _EmissiveMap.Sample(sampler_EmissiveMap, v1.xy).xyzw;
					r3.xyzw = _NormalTex.Sample(sampler_NormalTex, v1.zw).xyzw;
					r3.x = r3.w * r3.x;
					r3.xy = r3.xy * (float2)2.0 + (float2)-1.0;
					r0.w = dot(r3.xy, r3.xy);
					r0.w = min(r0.w, 1.0);
					r0.w = -r0.w + 1.0;
					r3.z = sqrt(r0.w);
					r4.x = dot(v2.xyz, r3.xyz);
					r4.y = dot(v3.xyz, r3.xyz);
					r4.z = dot(v4.xyz, r3.xyz);
					r0.w = dot(r4.xyz, r4.xyz);
					r0.w = rsqrt(r0.w);
					r3.xyz = r0.www * r4.xyz;
					r0.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r0.w) != 0u)
					{
						r0.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r1.yzw = v3.www * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r1.yzw = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v2.www + r1.yzw;
						r1.yzw = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v4.www + r1.yzw;
						r1.yzw = r1.yzw + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r4.y = v2.w;
						r4.z = v3.w;
						r4.w = v4.w;
						r1.yzw = (asuint(r0.www) != 0u) ? r1.yzw : r4.yzw;
						r1.yzw = r1.yzw + -unity_ProbeVolumeMin.xyz;
						r4.yzw = r1.yzw * unity_ProbeVolumeSizeInv.xyz;
						r0.w = r4.y * 0.25;
						r1.y = unity_ProbeVolumeParams.z * 0.5;
						r1.z = -unity_ProbeVolumeParams.z * 0.5 + 0.25;
						r0.w = max(r0.w, r1.y);
						r4.x = min(r1.z, r0.w);
						r5.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r4.xzw).xyzw;
						r1.yzw = r4.xzw + float3(0.25, 0, 0);
						r6.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r1.yzw).xyzw;
						r1.yzw = r4.xzw + float3(0.5, 0, 0);
						r4.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r1.yzw).xyzw;
						r3.w = 1.0;
						r5.x = dot(r5.xyzw, r3.xyzw);
						r5.y = dot(r6.xyzw, r3.xyzw);
						r5.z = dot(r4.xyzw, r3.xyzw);
					}
					else
					{
						r3.w = 1.0;
						r5.x = dot(unity_SHAr.xyzw, r3.xyzw);
						r5.y = dot(unity_SHAg.xyzw, r3.xyzw);
						r5.z = dot(unity_SHAb.xyzw, r3.xyzw);
					}
					r1.yzw = r5.xyz + v6.xyz;
					r1.yzw = max(r1.yzw, (float3)0);
					r0.xyz = r0.xyz * (float3)0.9606;
					r1.yzw = r1.yzw * r0.xyz;
					o2.xyz = r3.xyz * (float3)0.5 + (float3)0.5;
					o3.xyz = r2.xyz * _GlobalEmission.xxx + r1.yzw;
					o0.xyz = r0.xyz;
					o0.w = 1.0;
					o1.xyz = (float3)0.0394;
					o1.w = r1.x;
					o2.w = 1.0;
					o3.w = 1.0;
			}
			#elif defined(LIGHTPROBE_SH) && defined(UNITY_HDR_ON) && defined(_EMISSIVE) && defined(_ROUGHNESS)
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
					v4.xyzw = i.TEXCOORD4;
					v5.xyz = i.TEXCOORD5;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0;
					r0.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
					r1.xyzw = _RoughnessMap.Sample(sampler_RoughnessMap, v1.xy).xyzw;
					o1.w = -r1.x + 1.0;
					r1.xyzw = _EmissiveMap.Sample(sampler_EmissiveMap, v1.xy).xyzw;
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
					r2.xyz = r3.xyz + v5.xyz;
					r2.xyz = max(r2.xyz, (float3)0);
					r0.xyz = r0.xyz * (float3)0.9606;
					r2.xyz = r2.xyz * r0.xyz;
					o3.xyz = r1.xyz * _GlobalEmission.xxx + r2.xyz;
					o0.xyz = r0.xyz;
					o0.w = 1.0;
					o1.xyz = (float3)0.0394;
					o2.xyz = v2.xyz * (float3)0.5 + (float3)0.5;
					o2.w = 1.0;
					o3.w = 1.0;
			}
			#elif defined(LIGHTPROBE_SH) && defined(UNITY_HDR_ON) && defined(_NORMAL) && defined(_ROUGHNESS)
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
					v1.xyzw = i.TEXCOORD0;
					v2.xyzw = i.TEXCOORD1;
					v3.xyzw = i.TEXCOORD2;
					v4.xyzw = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD5;
					v6.xyz = i.TEXCOORD6;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0;
					r0.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
					r1.xyzw = _RoughnessMap.Sample(sampler_RoughnessMap, v1.xy).xyzw;
					o1.w = -r1.x + 1.0;
					r1.xyzw = _NormalTex.Sample(sampler_NormalTex, v1.zw).xyzw;
					r1.x = r1.w * r1.x;
					r1.xy = r1.xy * (float2)2.0 + (float2)-1.0;
					r0.w = dot(r1.xy, r1.xy);
					r0.w = min(r0.w, 1.0);
					r0.w = -r0.w + 1.0;
					r1.z = sqrt(r0.w);
					r2.x = dot(v2.xyz, r1.xyz);
					r2.y = dot(v3.xyz, r1.xyz);
					r2.z = dot(v4.xyz, r1.xyz);
					r0.w = dot(r2.xyz, r2.xyz);
					r0.w = rsqrt(r0.w);
					r1.xyz = r0.www * r2.xyz;
					r0.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r0.w) != 0u)
					{
						r0.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r2.xyz = v3.www * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r2.xyz = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v2.www + r2.xyz;
						r2.xyz = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v4.www + r2.xyz;
						r2.xyz = r2.xyz + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r3.y = v2.w;
						r3.z = v3.w;
						r3.w = v4.w;
						r2.xyz = (asuint(r0.www) != 0u) ? r2.xyz : r3.yzw;
						r2.xyz = r2.xyz + -unity_ProbeVolumeMin.xyz;
						r2.yzw = r2.xyz * unity_ProbeVolumeSizeInv.xyz;
						r0.w = r2.y * 0.25;
						r2.y = unity_ProbeVolumeParams.z * 0.5;
						r3.x = -unity_ProbeVolumeParams.z * 0.5 + 0.25;
						r0.w = max(r0.w, r2.y);
						r2.x = min(r3.x, r0.w);
						r3.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.xzw).xyzw;
						r4.xyz = r2.xzw + float3(0.25, 0, 0);
						r4.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r4.xyz).xyzw;
						r2.xyz = r2.xzw + float3(0.5, 0, 0);
						r2.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.xyz).xyzw;
						r1.w = 1.0;
						r3.x = dot(r3.xyzw, r1.xyzw);
						r3.y = dot(r4.xyzw, r1.xyzw);
						r3.z = dot(r2.xyzw, r1.xyzw);
					}
					else
					{
						r1.w = 1.0;
						r3.x = dot(unity_SHAr.xyzw, r1.xyzw);
						r3.y = dot(unity_SHAg.xyzw, r1.xyzw);
						r3.z = dot(unity_SHAb.xyzw, r1.xyzw);
					}
					r2.xyz = r3.xyz + v6.xyz;
					r2.xyz = max(r2.xyz, (float3)0);
					r0.xyz = r0.xyz * (float3)0.9606;
					o3.xyz = r2.xyz * r0.xyz;
					o2.xyz = r1.xyz * (float3)0.5 + (float3)0.5;
					o0.xyz = r0.xyz;
					o0.w = 1.0;
					o1.xyz = (float3)0.0394;
					o2.w = 1.0;
					o3.w = 1.0;
			}
			#elif defined(LIGHTPROBE_SH) && defined(_EMISSIVE) && defined(_NORMAL) && defined(_ROUGHNESS)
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
					v1.xyzw = i.TEXCOORD0;
					v2.xyzw = i.TEXCOORD1;
					v3.xyzw = i.TEXCOORD2;
					v4.xyzw = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD5;
					v6.xyz = i.TEXCOORD6;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0;
					r0.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
					r1.xyzw = _RoughnessMap.Sample(sampler_RoughnessMap, v1.xy).xyzw;
					o1.w = -r1.x + 1.0;
					r1.xyzw = _EmissiveMap.Sample(sampler_EmissiveMap, v1.xy).xyzw;
					r2.xyzw = _NormalTex.Sample(sampler_NormalTex, v1.zw).xyzw;
					r2.x = r2.w * r2.x;
					r2.xy = r2.xy * (float2)2.0 + (float2)-1.0;
					r0.w = dot(r2.xy, r2.xy);
					r0.w = min(r0.w, 1.0);
					r0.w = -r0.w + 1.0;
					r2.z = sqrt(r0.w);
					r3.x = dot(v2.xyz, r2.xyz);
					r3.y = dot(v3.xyz, r2.xyz);
					r3.z = dot(v4.xyz, r2.xyz);
					r0.w = dot(r3.xyz, r3.xyz);
					r0.w = rsqrt(r0.w);
					r2.xyz = r0.www * r3.xyz;
					r0.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r0.w) != 0u)
					{
						r0.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r3.xyz = v3.www * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r3.xyz = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v2.www + r3.xyz;
						r3.xyz = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v4.www + r3.xyz;
						r3.xyz = r3.xyz + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r4.y = v2.w;
						r4.z = v3.w;
						r4.w = v4.w;
						r3.xyz = (asuint(r0.www) != 0u) ? r3.xyz : r4.yzw;
						r3.xyz = r3.xyz + -unity_ProbeVolumeMin.xyz;
						r3.yzw = r3.xyz * unity_ProbeVolumeSizeInv.xyz;
						r0.w = r3.y * 0.25;
						r1.w = unity_ProbeVolumeParams.z * 0.5;
						r3.y = -unity_ProbeVolumeParams.z * 0.5 + 0.25;
						r0.w = max(r0.w, r1.w);
						r3.x = min(r3.y, r0.w);
						r4.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r3.xzw).xyzw;
						r5.xyz = r3.xzw + float3(0.25, 0, 0);
						r5.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r5.xyz).xyzw;
						r3.xyz = r3.xzw + float3(0.5, 0, 0);
						r3.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r3.xyz).xyzw;
						r2.w = 1.0;
						r4.x = dot(r4.xyzw, r2.xyzw);
						r4.y = dot(r5.xyzw, r2.xyzw);
						r4.z = dot(r3.xyzw, r2.xyzw);
					}
					else
					{
						r2.w = 1.0;
						r4.x = dot(unity_SHAr.xyzw, r2.xyzw);
						r4.y = dot(unity_SHAg.xyzw, r2.xyzw);
						r4.z = dot(unity_SHAb.xyzw, r2.xyzw);
					}
					r3.xyz = r4.xyz + v6.xyz;
					r3.xyz = max(r3.xyz, (float3)0);
					r0.xyz = r0.xyz * (float3)0.9606;
					r3.xyz = r3.xyz * r0.xyz;
					o2.xyz = r2.xyz * (float3)0.5 + (float3)0.5;
					r1.xyz = r1.xyz * _GlobalEmission.xxx + r3.xyz;
					o3.xyz = exp2(-r1.xyz);
					o0.xyz = r0.xyz;
					o0.w = 1.0;
					o1.xyz = (float3)0.0394;
					o2.w = 1.0;
					o3.w = 1.0;
			}
			#elif defined(UNITY_HDR_ON) && defined(_EMISSIVE) && defined(_NORMAL) && defined(_ROUGHNESS)
			void frag(v2f i, out float4 o0 : SV_Target0, out float4 o1 : SV_Target1, out float4 o2 : SV_Target2, out float4 o3 : SV_Target3)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					float4 v2 = 0;
					float4 v3 = 0;
					float4 v4 = 0;
					float4 v5 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xyzw = i.TEXCOORD0;
					v2.xyzw = i.TEXCOORD1;
					v3.xyzw = i.TEXCOORD2;
					v4.xyzw = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD5;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0;
					r0.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
					o0.xyz = r0.xyz * (float3)0.9606;
					o0.w = 1.0;
					r0.xyzw = _RoughnessMap.Sample(sampler_RoughnessMap, v1.xy).xyzw;
					o1.w = -r0.x + 1.0;
					o1.xyz = (float3)0.0394;
					r0.xyzw = _NormalTex.Sample(sampler_NormalTex, v1.zw).xyzw;
					r0.x = r0.w * r0.x;
					r0.xy = r0.xy * (float2)2.0 + (float2)-1.0;
					r0.w = dot(r0.xy, r0.xy);
					r0.w = min(r0.w, 1.0);
					r0.w = -r0.w + 1.0;
					r0.z = sqrt(r0.w);
					r1.x = dot(v2.xyz, r0.xyz);
					r1.y = dot(v3.xyz, r0.xyz);
					r1.z = dot(v4.xyz, r0.xyz);
					r0.x = dot(r1.xyz, r1.xyz);
					r0.x = rsqrt(r0.x);
					r0.xyz = r0.xxx * r1.xyz;
					o2.xyz = r0.xyz * (float3)0.5 + (float3)0.5;
					o2.w = 1.0;
					r0.xyzw = _EmissiveMap.Sample(sampler_EmissiveMap, v1.xy).xyzw;
					o3.xyz = r0.xyz * _GlobalEmission.xxx;
					o3.w = 1.0;
			}
			#elif defined(LIGHTPROBE_SH) && defined(UNITY_HDR_ON) && defined(_EMISSIVE)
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
					v4.xyzw = i.TEXCOORD4;
					v5.xyz = i.TEXCOORD5;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0;
					r0.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
					r1.xyzw = _GlossinessMap.Sample(sampler_GlossinessMap, v1.xy).xyzw;
					r2.xyzw = _EmissiveMap.Sample(sampler_EmissiveMap, v1.xy).xyzw;
					r0.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r0.w) != 0u)
					{
						r0.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r1.yzw = v3.yyy * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r1.yzw = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v3.xxx + r1.yzw;
						r1.yzw = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v3.zzz + r1.yzw;
						r1.yzw = r1.yzw + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r1.yzw = (asuint(r0.www) != 0u) ? r1.yzw : v3.xyz;
						r1.yzw = r1.yzw + -unity_ProbeVolumeMin.xyz;
						r3.yzw = r1.yzw * unity_ProbeVolumeSizeInv.xyz;
						r0.w = r3.y * 0.25;
						r1.y = unity_ProbeVolumeParams.z * 0.5;
						r1.z = -unity_ProbeVolumeParams.z * 0.5 + 0.25;
						r0.w = max(r0.w, r1.y);
						r3.x = min(r1.z, r0.w);
						r4.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r3.xzw).xyzw;
						r1.yzw = r3.xzw + float3(0.25, 0, 0);
						r5.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r1.yzw).xyzw;
						r1.yzw = r3.xzw + float3(0.5, 0, 0);
						r3.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r1.yzw).xyzw;
						r6.xyz = v2.xyz;
						r6.w = 1.0;
						r4.x = dot(r4.xyzw, r6.xyzw);
						r4.y = dot(r5.xyzw, r6.xyzw);
						r4.z = dot(r3.xyzw, r6.xyzw);
					}
					else
					{
						r3.xyz = v2.xyz;
						r3.w = 1.0;
						r4.x = dot(unity_SHAr.xyzw, r3.xyzw);
						r4.y = dot(unity_SHAg.xyzw, r3.xyzw);
						r4.z = dot(unity_SHAb.xyzw, r3.xyzw);
					}
					r1.yzw = r4.xyz + v5.xyz;
					r1.yzw = max(r1.yzw, (float3)0);
					r0.xyz = r0.xyz * (float3)0.9606;
					r1.yzw = r1.yzw * r0.xyz;
					o3.xyz = r2.xyz * _GlobalEmission.xxx + r1.yzw;
					o0.xyz = r0.xyz;
					o0.w = 1.0;
					o1.xyz = (float3)0.0394;
					o1.w = r1.x;
					o2.xyz = v2.xyz * (float3)0.5 + (float3)0.5;
					o2.w = 1.0;
					o3.w = 1.0;
			}
			#elif defined(LIGHTPROBE_SH) && defined(UNITY_HDR_ON) && defined(_NORMAL)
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
					v1.xyzw = i.TEXCOORD0;
					v2.xyzw = i.TEXCOORD1;
					v3.xyzw = i.TEXCOORD2;
					v4.xyzw = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD5;
					v6.xyz = i.TEXCOORD6;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0;
					r0.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
					r1.xyzw = _GlossinessMap.Sample(sampler_GlossinessMap, v1.xy).xyzw;
					r2.xyzw = _NormalTex.Sample(sampler_NormalTex, v1.zw).xyzw;
					r2.x = r2.w * r2.x;
					r2.xy = r2.xy * (float2)2.0 + (float2)-1.0;
					r0.w = dot(r2.xy, r2.xy);
					r0.w = min(r0.w, 1.0);
					r0.w = -r0.w + 1.0;
					r2.z = sqrt(r0.w);
					r3.x = dot(v2.xyz, r2.xyz);
					r3.y = dot(v3.xyz, r2.xyz);
					r3.z = dot(v4.xyz, r2.xyz);
					r0.w = dot(r3.xyz, r3.xyz);
					r0.w = rsqrt(r0.w);
					r2.xyz = r0.www * r3.xyz;
					r0.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r0.w) != 0u)
					{
						r0.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r1.yzw = v3.www * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r1.yzw = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v2.www + r1.yzw;
						r1.yzw = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v4.www + r1.yzw;
						r1.yzw = r1.yzw + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r3.y = v2.w;
						r3.z = v3.w;
						r3.w = v4.w;
						r1.yzw = (asuint(r0.www) != 0u) ? r1.yzw : r3.yzw;
						r1.yzw = r1.yzw + -unity_ProbeVolumeMin.xyz;
						r3.yzw = r1.yzw * unity_ProbeVolumeSizeInv.xyz;
						r0.w = r3.y * 0.25;
						r1.y = unity_ProbeVolumeParams.z * 0.5;
						r1.z = -unity_ProbeVolumeParams.z * 0.5 + 0.25;
						r0.w = max(r0.w, r1.y);
						r3.x = min(r1.z, r0.w);
						r4.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r3.xzw).xyzw;
						r1.yzw = r3.xzw + float3(0.25, 0, 0);
						r5.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r1.yzw).xyzw;
						r1.yzw = r3.xzw + float3(0.5, 0, 0);
						r3.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r1.yzw).xyzw;
						r2.w = 1.0;
						r4.x = dot(r4.xyzw, r2.xyzw);
						r4.y = dot(r5.xyzw, r2.xyzw);
						r4.z = dot(r3.xyzw, r2.xyzw);
					}
					else
					{
						r2.w = 1.0;
						r4.x = dot(unity_SHAr.xyzw, r2.xyzw);
						r4.y = dot(unity_SHAg.xyzw, r2.xyzw);
						r4.z = dot(unity_SHAb.xyzw, r2.xyzw);
					}
					r1.yzw = r4.xyz + v6.xyz;
					r1.yzw = max(r1.yzw, (float3)0);
					r0.xyz = r0.xyz * (float3)0.9606;
					o3.xyz = r1.yzw * r0.xyz;
					o2.xyz = r2.xyz * (float3)0.5 + (float3)0.5;
					o0.xyz = r0.xyz;
					o0.w = 1.0;
					o1.xyz = (float3)0.0394;
					o1.w = r1.x;
					o2.w = 1.0;
					o3.w = 1.0;
			}
			#elif defined(LIGHTPROBE_SH) && defined(UNITY_HDR_ON) && defined(_ROUGHNESS)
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
					v4.xyzw = i.TEXCOORD4;
					v5.xyz = i.TEXCOORD5;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0;
					r0.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
					r1.xyzw = _RoughnessMap.Sample(sampler_RoughnessMap, v1.xy).xyzw;
					o1.w = -r1.x + 1.0;
					r0.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r0.w) != 0u)
					{
						r0.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r1.xyz = v3.yyy * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r1.xyz = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v3.xxx + r1.xyz;
						r1.xyz = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v3.zzz + r1.xyz;
						r1.xyz = r1.xyz + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r1.xyz = (asuint(r0.www) != 0u) ? r1.xyz : v3.xyz;
						r1.xyz = r1.xyz + -unity_ProbeVolumeMin.xyz;
						r1.yzw = r1.xyz * unity_ProbeVolumeSizeInv.xyz;
						r0.w = r1.y * 0.25;
						r1.y = unity_ProbeVolumeParams.z * 0.5;
						r2.x = -unity_ProbeVolumeParams.z * 0.5 + 0.25;
						r0.w = max(r0.w, r1.y);
						r1.x = min(r2.x, r0.w);
						r2.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r1.xzw).xyzw;
						r3.xyz = r1.xzw + float3(0.25, 0, 0);
						r3.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r3.xyz).xyzw;
						r1.xyz = r1.xzw + float3(0.5, 0, 0);
						r1.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r1.xyz).xyzw;
						r4.xyz = v2.xyz;
						r4.w = 1.0;
						r2.x = dot(r2.xyzw, r4.xyzw);
						r2.y = dot(r3.xyzw, r4.xyzw);
						r2.z = dot(r1.xyzw, r4.xyzw);
					}
					else
					{
						r1.xyz = v2.xyz;
						r1.w = 1.0;
						r2.x = dot(unity_SHAr.xyzw, r1.xyzw);
						r2.y = dot(unity_SHAg.xyzw, r1.xyzw);
						r2.z = dot(unity_SHAb.xyzw, r1.xyzw);
					}
					r1.xyz = r2.xyz + v5.xyz;
					r1.xyz = max(r1.xyz, (float3)0);
					r0.xyz = r0.xyz * (float3)0.9606;
					o3.xyz = r1.xyz * r0.xyz;
					o0.xyz = r0.xyz;
					o0.w = 1.0;
					o1.xyz = (float3)0.0394;
					o2.xyz = v2.xyz * (float3)0.5 + (float3)0.5;
					o2.w = 1.0;
					o3.w = 1.0;
			}
			#elif defined(LIGHTPROBE_SH) && defined(_EMISSIVE) && defined(_NORMAL)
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
					v1.xyzw = i.TEXCOORD0;
					v2.xyzw = i.TEXCOORD1;
					v3.xyzw = i.TEXCOORD2;
					v4.xyzw = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD5;
					v6.xyz = i.TEXCOORD6;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0;
					r0.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
					r1.xyzw = _GlossinessMap.Sample(sampler_GlossinessMap, v1.xy).xyzw;
					r2.xyzw = _EmissiveMap.Sample(sampler_EmissiveMap, v1.xy).xyzw;
					r3.xyzw = _NormalTex.Sample(sampler_NormalTex, v1.zw).xyzw;
					r3.x = r3.w * r3.x;
					r3.xy = r3.xy * (float2)2.0 + (float2)-1.0;
					r0.w = dot(r3.xy, r3.xy);
					r0.w = min(r0.w, 1.0);
					r0.w = -r0.w + 1.0;
					r3.z = sqrt(r0.w);
					r4.x = dot(v2.xyz, r3.xyz);
					r4.y = dot(v3.xyz, r3.xyz);
					r4.z = dot(v4.xyz, r3.xyz);
					r0.w = dot(r4.xyz, r4.xyz);
					r0.w = rsqrt(r0.w);
					r3.xyz = r0.www * r4.xyz;
					r0.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r0.w) != 0u)
					{
						r0.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r1.yzw = v3.www * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r1.yzw = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v2.www + r1.yzw;
						r1.yzw = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v4.www + r1.yzw;
						r1.yzw = r1.yzw + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r4.y = v2.w;
						r4.z = v3.w;
						r4.w = v4.w;
						r1.yzw = (asuint(r0.www) != 0u) ? r1.yzw : r4.yzw;
						r1.yzw = r1.yzw + -unity_ProbeVolumeMin.xyz;
						r4.yzw = r1.yzw * unity_ProbeVolumeSizeInv.xyz;
						r0.w = r4.y * 0.25;
						r1.y = unity_ProbeVolumeParams.z * 0.5;
						r1.z = -unity_ProbeVolumeParams.z * 0.5 + 0.25;
						r0.w = max(r0.w, r1.y);
						r4.x = min(r1.z, r0.w);
						r5.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r4.xzw).xyzw;
						r1.yzw = r4.xzw + float3(0.25, 0, 0);
						r6.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r1.yzw).xyzw;
						r1.yzw = r4.xzw + float3(0.5, 0, 0);
						r4.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r1.yzw).xyzw;
						r3.w = 1.0;
						r5.x = dot(r5.xyzw, r3.xyzw);
						r5.y = dot(r6.xyzw, r3.xyzw);
						r5.z = dot(r4.xyzw, r3.xyzw);
					}
					else
					{
						r3.w = 1.0;
						r5.x = dot(unity_SHAr.xyzw, r3.xyzw);
						r5.y = dot(unity_SHAg.xyzw, r3.xyzw);
						r5.z = dot(unity_SHAb.xyzw, r3.xyzw);
					}
					r1.yzw = r5.xyz + v6.xyz;
					r1.yzw = max(r1.yzw, (float3)0);
					r0.xyz = r0.xyz * (float3)0.9606;
					r1.yzw = r1.yzw * r0.xyz;
					o2.xyz = r3.xyz * (float3)0.5 + (float3)0.5;
					r1.yzw = r2.xyz * _GlobalEmission.xxx + r1.yzw;
					o3.xyz = exp2(-r1.yzw);
					o0.xyz = r0.xyz;
					o0.w = 1.0;
					o1.xyz = (float3)0.0394;
					o1.w = r1.x;
					o2.w = 1.0;
					o3.w = 1.0;
			}
			#elif defined(LIGHTPROBE_SH) && defined(_EMISSIVE) && defined(_ROUGHNESS)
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
					v4.xyzw = i.TEXCOORD4;
					v5.xyz = i.TEXCOORD5;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0;
					r0.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
					r1.xyzw = _RoughnessMap.Sample(sampler_RoughnessMap, v1.xy).xyzw;
					o1.w = -r1.x + 1.0;
					r1.xyzw = _EmissiveMap.Sample(sampler_EmissiveMap, v1.xy).xyzw;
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
					r2.xyz = r3.xyz + v5.xyz;
					r2.xyz = max(r2.xyz, (float3)0);
					r0.xyz = r0.xyz * (float3)0.9606;
					r2.xyz = r2.xyz * r0.xyz;
					r1.xyz = r1.xyz * _GlobalEmission.xxx + r2.xyz;
					o3.xyz = exp2(-r1.xyz);
					o0.xyz = r0.xyz;
					o0.w = 1.0;
					o1.xyz = (float3)0.0394;
					o2.xyz = v2.xyz * (float3)0.5 + (float3)0.5;
					o2.w = 1.0;
					o3.w = 1.0;
			}
			#elif defined(LIGHTPROBE_SH) && defined(_NORMAL) && defined(_ROUGHNESS)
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
					v1.xyzw = i.TEXCOORD0;
					v2.xyzw = i.TEXCOORD1;
					v3.xyzw = i.TEXCOORD2;
					v4.xyzw = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD5;
					v6.xyz = i.TEXCOORD6;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0;
					r0.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
					r1.xyzw = _RoughnessMap.Sample(sampler_RoughnessMap, v1.xy).xyzw;
					o1.w = -r1.x + 1.0;
					r1.xyzw = _NormalTex.Sample(sampler_NormalTex, v1.zw).xyzw;
					r1.x = r1.w * r1.x;
					r1.xy = r1.xy * (float2)2.0 + (float2)-1.0;
					r0.w = dot(r1.xy, r1.xy);
					r0.w = min(r0.w, 1.0);
					r0.w = -r0.w + 1.0;
					r1.z = sqrt(r0.w);
					r2.x = dot(v2.xyz, r1.xyz);
					r2.y = dot(v3.xyz, r1.xyz);
					r2.z = dot(v4.xyz, r1.xyz);
					r0.w = dot(r2.xyz, r2.xyz);
					r0.w = rsqrt(r0.w);
					r1.xyz = r0.www * r2.xyz;
					r0.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r0.w) != 0u)
					{
						r0.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r2.xyz = v3.www * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r2.xyz = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v2.www + r2.xyz;
						r2.xyz = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v4.www + r2.xyz;
						r2.xyz = r2.xyz + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r3.y = v2.w;
						r3.z = v3.w;
						r3.w = v4.w;
						r2.xyz = (asuint(r0.www) != 0u) ? r2.xyz : r3.yzw;
						r2.xyz = r2.xyz + -unity_ProbeVolumeMin.xyz;
						r2.yzw = r2.xyz * unity_ProbeVolumeSizeInv.xyz;
						r0.w = r2.y * 0.25;
						r2.y = unity_ProbeVolumeParams.z * 0.5;
						r3.x = -unity_ProbeVolumeParams.z * 0.5 + 0.25;
						r0.w = max(r0.w, r2.y);
						r2.x = min(r3.x, r0.w);
						r3.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.xzw).xyzw;
						r4.xyz = r2.xzw + float3(0.25, 0, 0);
						r4.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r4.xyz).xyzw;
						r2.xyz = r2.xzw + float3(0.5, 0, 0);
						r2.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.xyz).xyzw;
						r1.w = 1.0;
						r3.x = dot(r3.xyzw, r1.xyzw);
						r3.y = dot(r4.xyzw, r1.xyzw);
						r3.z = dot(r2.xyzw, r1.xyzw);
					}
					else
					{
						r1.w = 1.0;
						r3.x = dot(unity_SHAr.xyzw, r1.xyzw);
						r3.y = dot(unity_SHAg.xyzw, r1.xyzw);
						r3.z = dot(unity_SHAb.xyzw, r1.xyzw);
					}
					r2.xyz = r3.xyz + v6.xyz;
					r2.xyz = max(r2.xyz, (float3)0);
					r0.xyz = r0.xyz * (float3)0.9606;
					r2.xyz = r2.xyz * r0.xyz;
					o2.xyz = r1.xyz * (float3)0.5 + (float3)0.5;
					o3.xyz = exp2(-r2.xyz);
					o0.xyz = r0.xyz;
					o0.w = 1.0;
					o1.xyz = (float3)0.0394;
					o2.w = 1.0;
					o3.w = 1.0;
			}
			#elif defined(UNITY_HDR_ON) && defined(_EMISSIVE) && defined(_NORMAL)
			void frag(v2f i, out float4 o0 : SV_Target0, out float4 o1 : SV_Target1, out float4 o2 : SV_Target2, out float4 o3 : SV_Target3)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					float4 v2 = 0;
					float4 v3 = 0;
					float4 v4 = 0;
					float4 v5 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xyzw = i.TEXCOORD0;
					v2.xyzw = i.TEXCOORD1;
					v3.xyzw = i.TEXCOORD2;
					v4.xyzw = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD5;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0;
					r0.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
					o0.xyz = r0.xyz * (float3)0.9606;
					o0.w = 1.0;
					r0.xyzw = _GlossinessMap.Sample(sampler_GlossinessMap, v1.xy).xyzw;
					o1.w = r0.x;
					o1.xyz = (float3)0.0394;
					r0.xyzw = _NormalTex.Sample(sampler_NormalTex, v1.zw).xyzw;
					r0.x = r0.w * r0.x;
					r0.xy = r0.xy * (float2)2.0 + (float2)-1.0;
					r0.w = dot(r0.xy, r0.xy);
					r0.w = min(r0.w, 1.0);
					r0.w = -r0.w + 1.0;
					r0.z = sqrt(r0.w);
					r1.x = dot(v2.xyz, r0.xyz);
					r1.y = dot(v3.xyz, r0.xyz);
					r1.z = dot(v4.xyz, r0.xyz);
					r0.x = dot(r1.xyz, r1.xyz);
					r0.x = rsqrt(r0.x);
					r0.xyz = r0.xxx * r1.xyz;
					o2.xyz = r0.xyz * (float3)0.5 + (float3)0.5;
					o2.w = 1.0;
					r0.xyzw = _EmissiveMap.Sample(sampler_EmissiveMap, v1.xy).xyzw;
					o3.xyz = r0.xyz * _GlobalEmission.xxx;
					o3.w = 1.0;
			}
			#elif defined(UNITY_HDR_ON) && defined(_EMISSIVE) && defined(_ROUGHNESS)
			void frag(v2f i, out float4 o0 : SV_Target0, out float4 o1 : SV_Target1, out float4 o2 : SV_Target2, out float4 o3 : SV_Target3)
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
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0;
					r0.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
					o0.xyz = r0.xyz * (float3)0.9606;
					o0.w = 1.0;
					r0.xyzw = _RoughnessMap.Sample(sampler_RoughnessMap, v1.xy).xyzw;
					o1.w = -r0.x + 1.0;
					o1.xyz = (float3)0.0394;
					o2.xyz = v2.xyz * (float3)0.5 + (float3)0.5;
					o2.w = 1.0;
					r0.xyzw = _EmissiveMap.Sample(sampler_EmissiveMap, v1.xy).xyzw;
					o3.xyz = r0.xyz * _GlobalEmission.xxx;
					o3.w = 1.0;
			}
			#elif defined(UNITY_HDR_ON) && defined(_NORMAL) && defined(_ROUGHNESS)
			void frag(v2f i, out float4 o0 : SV_Target0, out float4 o1 : SV_Target1, out float4 o2 : SV_Target2, out float4 o3 : SV_Target3)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					float4 v2 = 0;
					float4 v3 = 0;
					float4 v4 = 0;
					float4 v5 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xyzw = i.TEXCOORD0;
					v2.xyzw = i.TEXCOORD1;
					v3.xyzw = i.TEXCOORD2;
					v4.xyzw = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD5;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0;
					r0.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
					o0.xyz = r0.xyz * (float3)0.9606;
					o0.w = 1.0;
					r0.xyzw = _RoughnessMap.Sample(sampler_RoughnessMap, v1.xy).xyzw;
					o1.w = -r0.x + 1.0;
					o1.xyz = (float3)0.0394;
					r0.xyzw = _NormalTex.Sample(sampler_NormalTex, v1.zw).xyzw;
					r0.x = r0.w * r0.x;
					r0.xy = r0.xy * (float2)2.0 + (float2)-1.0;
					r0.w = dot(r0.xy, r0.xy);
					r0.w = min(r0.w, 1.0);
					r0.w = -r0.w + 1.0;
					r0.z = sqrt(r0.w);
					r1.x = dot(v2.xyz, r0.xyz);
					r1.y = dot(v3.xyz, r0.xyz);
					r1.z = dot(v4.xyz, r0.xyz);
					r0.x = dot(r1.xyz, r1.xyz);
					r0.x = rsqrt(r0.x);
					r0.xyz = r0.xxx * r1.xyz;
					o2.xyz = r0.xyz * (float3)0.5 + (float3)0.5;
					o2.w = 1.0;
					o3.xyzw = float4(0, 0, 0, 1.0);
			}
			#elif defined(_EMISSIVE) && defined(_NORMAL) && defined(_ROUGHNESS)
			void frag(v2f i, out float4 o0 : SV_Target0, out float4 o1 : SV_Target1, out float4 o2 : SV_Target2, out float4 o3 : SV_Target3)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					float4 v2 = 0;
					float4 v3 = 0;
					float4 v4 = 0;
					float4 v5 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xyzw = i.TEXCOORD0;
					v2.xyzw = i.TEXCOORD1;
					v3.xyzw = i.TEXCOORD2;
					v4.xyzw = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD5;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0;
					r0.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
					o0.xyz = r0.xyz * (float3)0.9606;
					o0.w = 1.0;
					r0.xyzw = _RoughnessMap.Sample(sampler_RoughnessMap, v1.xy).xyzw;
					o1.w = -r0.x + 1.0;
					o1.xyz = (float3)0.0394;
					r0.xyzw = _NormalTex.Sample(sampler_NormalTex, v1.zw).xyzw;
					r0.x = r0.w * r0.x;
					r0.xy = r0.xy * (float2)2.0 + (float2)-1.0;
					r0.w = dot(r0.xy, r0.xy);
					r0.w = min(r0.w, 1.0);
					r0.w = -r0.w + 1.0;
					r0.z = sqrt(r0.w);
					r1.x = dot(v2.xyz, r0.xyz);
					r1.y = dot(v3.xyz, r0.xyz);
					r1.z = dot(v4.xyz, r0.xyz);
					r0.x = dot(r1.xyz, r1.xyz);
					r0.x = rsqrt(r0.x);
					r0.xyz = r0.xxx * r1.xyz;
					o2.xyz = r0.xyz * (float3)0.5 + (float3)0.5;
					o2.w = 1.0;
					r0.xyzw = _EmissiveMap.Sample(sampler_EmissiveMap, v1.xy).xyzw;
					r0.xyz = r0.xyz * _GlobalEmission.xxx;
					o3.xyz = exp2(-r0.xyz);
					o3.w = 1.0;
			}
			#elif defined(LIGHTPROBE_SH) && defined(UNITY_HDR_ON)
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
					v4.xyzw = i.TEXCOORD4;
					v5.xyz = i.TEXCOORD5;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0;
					r0.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
					r1.xyzw = _GlossinessMap.Sample(sampler_GlossinessMap, v1.xy).xyzw;
					r0.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r0.w) != 0u)
					{
						r0.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r1.yzw = v3.yyy * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r1.yzw = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v3.xxx + r1.yzw;
						r1.yzw = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v3.zzz + r1.yzw;
						r1.yzw = r1.yzw + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r1.yzw = (asuint(r0.www) != 0u) ? r1.yzw : v3.xyz;
						r1.yzw = r1.yzw + -unity_ProbeVolumeMin.xyz;
						r2.yzw = r1.yzw * unity_ProbeVolumeSizeInv.xyz;
						r0.w = r2.y * 0.25;
						r1.y = unity_ProbeVolumeParams.z * 0.5;
						r1.z = -unity_ProbeVolumeParams.z * 0.5 + 0.25;
						r0.w = max(r0.w, r1.y);
						r2.x = min(r1.z, r0.w);
						r3.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.xzw).xyzw;
						r1.yzw = r2.xzw + float3(0.25, 0, 0);
						r4.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r1.yzw).xyzw;
						r1.yzw = r2.xzw + float3(0.5, 0, 0);
						r2.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r1.yzw).xyzw;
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
					r1.yzw = r3.xyz + v5.xyz;
					r1.yzw = max(r1.yzw, (float3)0);
					r0.xyz = r0.xyz * (float3)0.9606;
					o3.xyz = r1.yzw * r0.xyz;
					o0.xyz = r0.xyz;
					o0.w = 1.0;
					o1.xyz = (float3)0.0394;
					o1.w = r1.x;
					o2.xyz = v2.xyz * (float3)0.5 + (float3)0.5;
					o2.w = 1.0;
					o3.w = 1.0;
			}
			#elif defined(LIGHTPROBE_SH) && defined(_EMISSIVE)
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
					v4.xyzw = i.TEXCOORD4;
					v5.xyz = i.TEXCOORD5;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0;
					r0.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
					r1.xyzw = _GlossinessMap.Sample(sampler_GlossinessMap, v1.xy).xyzw;
					r2.xyzw = _EmissiveMap.Sample(sampler_EmissiveMap, v1.xy).xyzw;
					r0.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r0.w) != 0u)
					{
						r0.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r1.yzw = v3.yyy * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r1.yzw = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v3.xxx + r1.yzw;
						r1.yzw = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v3.zzz + r1.yzw;
						r1.yzw = r1.yzw + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r1.yzw = (asuint(r0.www) != 0u) ? r1.yzw : v3.xyz;
						r1.yzw = r1.yzw + -unity_ProbeVolumeMin.xyz;
						r3.yzw = r1.yzw * unity_ProbeVolumeSizeInv.xyz;
						r0.w = r3.y * 0.25;
						r1.y = unity_ProbeVolumeParams.z * 0.5;
						r1.z = -unity_ProbeVolumeParams.z * 0.5 + 0.25;
						r0.w = max(r0.w, r1.y);
						r3.x = min(r1.z, r0.w);
						r4.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r3.xzw).xyzw;
						r1.yzw = r3.xzw + float3(0.25, 0, 0);
						r5.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r1.yzw).xyzw;
						r1.yzw = r3.xzw + float3(0.5, 0, 0);
						r3.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r1.yzw).xyzw;
						r6.xyz = v2.xyz;
						r6.w = 1.0;
						r4.x = dot(r4.xyzw, r6.xyzw);
						r4.y = dot(r5.xyzw, r6.xyzw);
						r4.z = dot(r3.xyzw, r6.xyzw);
					}
					else
					{
						r3.xyz = v2.xyz;
						r3.w = 1.0;
						r4.x = dot(unity_SHAr.xyzw, r3.xyzw);
						r4.y = dot(unity_SHAg.xyzw, r3.xyzw);
						r4.z = dot(unity_SHAb.xyzw, r3.xyzw);
					}
					r1.yzw = r4.xyz + v5.xyz;
					r1.yzw = max(r1.yzw, (float3)0);
					r0.xyz = r0.xyz * (float3)0.9606;
					r1.yzw = r1.yzw * r0.xyz;
					r1.yzw = r2.xyz * _GlobalEmission.xxx + r1.yzw;
					o3.xyz = exp2(-r1.yzw);
					o0.xyz = r0.xyz;
					o0.w = 1.0;
					o1.xyz = (float3)0.0394;
					o1.w = r1.x;
					o2.xyz = v2.xyz * (float3)0.5 + (float3)0.5;
					o2.w = 1.0;
					o3.w = 1.0;
			}
			#elif defined(LIGHTPROBE_SH) && defined(_NORMAL)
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
					v1.xyzw = i.TEXCOORD0;
					v2.xyzw = i.TEXCOORD1;
					v3.xyzw = i.TEXCOORD2;
					v4.xyzw = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD5;
					v6.xyz = i.TEXCOORD6;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0;
					r0.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
					r1.xyzw = _GlossinessMap.Sample(sampler_GlossinessMap, v1.xy).xyzw;
					r2.xyzw = _NormalTex.Sample(sampler_NormalTex, v1.zw).xyzw;
					r2.x = r2.w * r2.x;
					r2.xy = r2.xy * (float2)2.0 + (float2)-1.0;
					r0.w = dot(r2.xy, r2.xy);
					r0.w = min(r0.w, 1.0);
					r0.w = -r0.w + 1.0;
					r2.z = sqrt(r0.w);
					r3.x = dot(v2.xyz, r2.xyz);
					r3.y = dot(v3.xyz, r2.xyz);
					r3.z = dot(v4.xyz, r2.xyz);
					r0.w = dot(r3.xyz, r3.xyz);
					r0.w = rsqrt(r0.w);
					r2.xyz = r0.www * r3.xyz;
					r0.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r0.w) != 0u)
					{
						r0.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r1.yzw = v3.www * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r1.yzw = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v2.www + r1.yzw;
						r1.yzw = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v4.www + r1.yzw;
						r1.yzw = r1.yzw + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r3.y = v2.w;
						r3.z = v3.w;
						r3.w = v4.w;
						r1.yzw = (asuint(r0.www) != 0u) ? r1.yzw : r3.yzw;
						r1.yzw = r1.yzw + -unity_ProbeVolumeMin.xyz;
						r3.yzw = r1.yzw * unity_ProbeVolumeSizeInv.xyz;
						r0.w = r3.y * 0.25;
						r1.y = unity_ProbeVolumeParams.z * 0.5;
						r1.z = -unity_ProbeVolumeParams.z * 0.5 + 0.25;
						r0.w = max(r0.w, r1.y);
						r3.x = min(r1.z, r0.w);
						r4.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r3.xzw).xyzw;
						r1.yzw = r3.xzw + float3(0.25, 0, 0);
						r5.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r1.yzw).xyzw;
						r1.yzw = r3.xzw + float3(0.5, 0, 0);
						r3.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r1.yzw).xyzw;
						r2.w = 1.0;
						r4.x = dot(r4.xyzw, r2.xyzw);
						r4.y = dot(r5.xyzw, r2.xyzw);
						r4.z = dot(r3.xyzw, r2.xyzw);
					}
					else
					{
						r2.w = 1.0;
						r4.x = dot(unity_SHAr.xyzw, r2.xyzw);
						r4.y = dot(unity_SHAg.xyzw, r2.xyzw);
						r4.z = dot(unity_SHAb.xyzw, r2.xyzw);
					}
					r1.yzw = r4.xyz + v6.xyz;
					r1.yzw = max(r1.yzw, (float3)0);
					r0.xyz = r0.xyz * (float3)0.9606;
					r1.yzw = r1.yzw * r0.xyz;
					o2.xyz = r2.xyz * (float3)0.5 + (float3)0.5;
					o3.xyz = exp2(-r1.yzw);
					o0.xyz = r0.xyz;
					o0.w = 1.0;
					o1.xyz = (float3)0.0394;
					o1.w = r1.x;
					o2.w = 1.0;
					o3.w = 1.0;
			}
			#elif defined(LIGHTPROBE_SH) && defined(_ROUGHNESS)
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
					v4.xyzw = i.TEXCOORD4;
					v5.xyz = i.TEXCOORD5;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0;
					r0.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
					r1.xyzw = _RoughnessMap.Sample(sampler_RoughnessMap, v1.xy).xyzw;
					o1.w = -r1.x + 1.0;
					r0.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r0.w) != 0u)
					{
						r0.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r1.xyz = v3.yyy * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r1.xyz = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v3.xxx + r1.xyz;
						r1.xyz = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v3.zzz + r1.xyz;
						r1.xyz = r1.xyz + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r1.xyz = (asuint(r0.www) != 0u) ? r1.xyz : v3.xyz;
						r1.xyz = r1.xyz + -unity_ProbeVolumeMin.xyz;
						r1.yzw = r1.xyz * unity_ProbeVolumeSizeInv.xyz;
						r0.w = r1.y * 0.25;
						r1.y = unity_ProbeVolumeParams.z * 0.5;
						r2.x = -unity_ProbeVolumeParams.z * 0.5 + 0.25;
						r0.w = max(r0.w, r1.y);
						r1.x = min(r2.x, r0.w);
						r2.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r1.xzw).xyzw;
						r3.xyz = r1.xzw + float3(0.25, 0, 0);
						r3.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r3.xyz).xyzw;
						r1.xyz = r1.xzw + float3(0.5, 0, 0);
						r1.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r1.xyz).xyzw;
						r4.xyz = v2.xyz;
						r4.w = 1.0;
						r2.x = dot(r2.xyzw, r4.xyzw);
						r2.y = dot(r3.xyzw, r4.xyzw);
						r2.z = dot(r1.xyzw, r4.xyzw);
					}
					else
					{
						r1.xyz = v2.xyz;
						r1.w = 1.0;
						r2.x = dot(unity_SHAr.xyzw, r1.xyzw);
						r2.y = dot(unity_SHAg.xyzw, r1.xyzw);
						r2.z = dot(unity_SHAb.xyzw, r1.xyzw);
					}
					r1.xyz = r2.xyz + v5.xyz;
					r1.xyz = max(r1.xyz, (float3)0);
					r0.xyz = r0.xyz * (float3)0.9606;
					r1.xyz = r1.xyz * r0.xyz;
					o3.xyz = exp2(-r1.xyz);
					o0.xyz = r0.xyz;
					o0.w = 1.0;
					o1.xyz = (float3)0.0394;
					o2.xyz = v2.xyz * (float3)0.5 + (float3)0.5;
					o2.w = 1.0;
					o3.w = 1.0;
			}
			#elif defined(UNITY_HDR_ON) && defined(_EMISSIVE)
			void frag(v2f i, out float4 o0 : SV_Target0, out float4 o1 : SV_Target1, out float4 o2 : SV_Target2, out float4 o3 : SV_Target3)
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
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0;
					r0.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
					o0.xyz = r0.xyz * (float3)0.9606;
					o0.w = 1.0;
					r0.xyzw = _GlossinessMap.Sample(sampler_GlossinessMap, v1.xy).xyzw;
					o1.w = r0.x;
					o1.xyz = (float3)0.0394;
					o2.xyz = v2.xyz * (float3)0.5 + (float3)0.5;
					o2.w = 1.0;
					r0.xyzw = _EmissiveMap.Sample(sampler_EmissiveMap, v1.xy).xyzw;
					o3.xyz = r0.xyz * _GlobalEmission.xxx;
					o3.w = 1.0;
			}
			#elif defined(UNITY_HDR_ON) && defined(_NORMAL)
			void frag(v2f i, out float4 o0 : SV_Target0, out float4 o1 : SV_Target1, out float4 o2 : SV_Target2, out float4 o3 : SV_Target3)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					float4 v2 = 0;
					float4 v3 = 0;
					float4 v4 = 0;
					float4 v5 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xyzw = i.TEXCOORD0;
					v2.xyzw = i.TEXCOORD1;
					v3.xyzw = i.TEXCOORD2;
					v4.xyzw = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD5;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0;
					r0.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
					o0.xyz = r0.xyz * (float3)0.9606;
					o0.w = 1.0;
					r0.xyzw = _GlossinessMap.Sample(sampler_GlossinessMap, v1.xy).xyzw;
					o1.w = r0.x;
					o1.xyz = (float3)0.0394;
					r0.xyzw = _NormalTex.Sample(sampler_NormalTex, v1.zw).xyzw;
					r0.x = r0.w * r0.x;
					r0.xy = r0.xy * (float2)2.0 + (float2)-1.0;
					r0.w = dot(r0.xy, r0.xy);
					r0.w = min(r0.w, 1.0);
					r0.w = -r0.w + 1.0;
					r0.z = sqrt(r0.w);
					r1.x = dot(v2.xyz, r0.xyz);
					r1.y = dot(v3.xyz, r0.xyz);
					r1.z = dot(v4.xyz, r0.xyz);
					r0.x = dot(r1.xyz, r1.xyz);
					r0.x = rsqrt(r0.x);
					r0.xyz = r0.xxx * r1.xyz;
					o2.xyz = r0.xyz * (float3)0.5 + (float3)0.5;
					o2.w = 1.0;
					o3.xyzw = float4(0, 0, 0, 1.0);
			}
			#elif defined(UNITY_HDR_ON) && defined(_ROUGHNESS)
			void frag(v2f i, out float4 o0 : SV_Target0, out float4 o1 : SV_Target1, out float4 o2 : SV_Target2, out float4 o3 : SV_Target3)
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
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0;
					r0.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
					o0.xyz = r0.xyz * (float3)0.9606;
					o0.w = 1.0;
					r0.xyzw = _RoughnessMap.Sample(sampler_RoughnessMap, v1.xy).xyzw;
					o1.w = -r0.x + 1.0;
					o1.xyz = (float3)0.0394;
					o2.xyz = v2.xyz * (float3)0.5 + (float3)0.5;
					o2.w = 1.0;
					o3.xyzw = float4(0, 0, 0, 1.0);
			}
			#elif defined(_EMISSIVE) && defined(_NORMAL)
			void frag(v2f i, out float4 o0 : SV_Target0, out float4 o1 : SV_Target1, out float4 o2 : SV_Target2, out float4 o3 : SV_Target3)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					float4 v2 = 0;
					float4 v3 = 0;
					float4 v4 = 0;
					float4 v5 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xyzw = i.TEXCOORD0;
					v2.xyzw = i.TEXCOORD1;
					v3.xyzw = i.TEXCOORD2;
					v4.xyzw = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD5;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0;
					r0.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
					o0.xyz = r0.xyz * (float3)0.9606;
					o0.w = 1.0;
					r0.xyzw = _GlossinessMap.Sample(sampler_GlossinessMap, v1.xy).xyzw;
					o1.w = r0.x;
					o1.xyz = (float3)0.0394;
					r0.xyzw = _NormalTex.Sample(sampler_NormalTex, v1.zw).xyzw;
					r0.x = r0.w * r0.x;
					r0.xy = r0.xy * (float2)2.0 + (float2)-1.0;
					r0.w = dot(r0.xy, r0.xy);
					r0.w = min(r0.w, 1.0);
					r0.w = -r0.w + 1.0;
					r0.z = sqrt(r0.w);
					r1.x = dot(v2.xyz, r0.xyz);
					r1.y = dot(v3.xyz, r0.xyz);
					r1.z = dot(v4.xyz, r0.xyz);
					r0.x = dot(r1.xyz, r1.xyz);
					r0.x = rsqrt(r0.x);
					r0.xyz = r0.xxx * r1.xyz;
					o2.xyz = r0.xyz * (float3)0.5 + (float3)0.5;
					o2.w = 1.0;
					r0.xyzw = _EmissiveMap.Sample(sampler_EmissiveMap, v1.xy).xyzw;
					r0.xyz = r0.xyz * _GlobalEmission.xxx;
					o3.xyz = exp2(-r0.xyz);
					o3.w = 1.0;
			}
			#elif defined(_EMISSIVE) && defined(_ROUGHNESS)
			void frag(v2f i, out float4 o0 : SV_Target0, out float4 o1 : SV_Target1, out float4 o2 : SV_Target2, out float4 o3 : SV_Target3)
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
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0;
					r0.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
					o0.xyz = r0.xyz * (float3)0.9606;
					o0.w = 1.0;
					r0.xyzw = _RoughnessMap.Sample(sampler_RoughnessMap, v1.xy).xyzw;
					o1.w = -r0.x + 1.0;
					o1.xyz = (float3)0.0394;
					o2.xyz = v2.xyz * (float3)0.5 + (float3)0.5;
					o2.w = 1.0;
					r0.xyzw = _EmissiveMap.Sample(sampler_EmissiveMap, v1.xy).xyzw;
					r0.xyz = r0.xyz * _GlobalEmission.xxx;
					o3.xyz = exp2(-r0.xyz);
					o3.w = 1.0;
			}
			#elif defined(_NORMAL) && defined(_ROUGHNESS)
			void frag(v2f i, out float4 o0 : SV_Target0, out float4 o1 : SV_Target1, out float4 o2 : SV_Target2, out float4 o3 : SV_Target3)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					float4 v2 = 0;
					float4 v3 = 0;
					float4 v4 = 0;
					float4 v5 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xyzw = i.TEXCOORD0;
					v2.xyzw = i.TEXCOORD1;
					v3.xyzw = i.TEXCOORD2;
					v4.xyzw = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD5;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0;
					r0.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
					o0.xyz = r0.xyz * (float3)0.9606;
					o0.w = 1.0;
					r0.xyzw = _RoughnessMap.Sample(sampler_RoughnessMap, v1.xy).xyzw;
					o1.w = -r0.x + 1.0;
					o1.xyz = (float3)0.0394;
					r0.xyzw = _NormalTex.Sample(sampler_NormalTex, v1.zw).xyzw;
					r0.x = r0.w * r0.x;
					r0.xy = r0.xy * (float2)2.0 + (float2)-1.0;
					r0.w = dot(r0.xy, r0.xy);
					r0.w = min(r0.w, 1.0);
					r0.w = -r0.w + 1.0;
					r0.z = sqrt(r0.w);
					r1.x = dot(v2.xyz, r0.xyz);
					r1.y = dot(v3.xyz, r0.xyz);
					r1.z = dot(v4.xyz, r0.xyz);
					r0.x = dot(r1.xyz, r1.xyz);
					r0.x = rsqrt(r0.x);
					r0.xyz = r0.xxx * r1.xyz;
					o2.xyz = r0.xyz * (float3)0.5 + (float3)0.5;
					o2.w = 1.0;
					o3.xyzw = (float4)1.0;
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
					v0.xyzw = i.SV_POSITION;
					v1.xy = i.TEXCOORD0;
					v2.xyz = i.TEXCOORD1;
					v3.xyz = i.TEXCOORD2;
					v4.xyzw = i.TEXCOORD4;
					v5.xyz = i.TEXCOORD5;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0;
					r0.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
					r1.xyzw = _GlossinessMap.Sample(sampler_GlossinessMap, v1.xy).xyzw;
					r0.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r0.w) != 0u)
					{
						r0.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r1.yzw = v3.yyy * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r1.yzw = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v3.xxx + r1.yzw;
						r1.yzw = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v3.zzz + r1.yzw;
						r1.yzw = r1.yzw + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r1.yzw = (asuint(r0.www) != 0u) ? r1.yzw : v3.xyz;
						r1.yzw = r1.yzw + -unity_ProbeVolumeMin.xyz;
						r2.yzw = r1.yzw * unity_ProbeVolumeSizeInv.xyz;
						r0.w = r2.y * 0.25;
						r1.y = unity_ProbeVolumeParams.z * 0.5;
						r1.z = -unity_ProbeVolumeParams.z * 0.5 + 0.25;
						r0.w = max(r0.w, r1.y);
						r2.x = min(r1.z, r0.w);
						r3.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.xzw).xyzw;
						r1.yzw = r2.xzw + float3(0.25, 0, 0);
						r4.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r1.yzw).xyzw;
						r1.yzw = r2.xzw + float3(0.5, 0, 0);
						r2.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r1.yzw).xyzw;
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
					r1.yzw = r3.xyz + v5.xyz;
					r1.yzw = max(r1.yzw, (float3)0);
					r0.xyz = r0.xyz * (float3)0.9606;
					r1.yzw = r1.yzw * r0.xyz;
					o3.xyz = exp2(-r1.yzw);
					o0.xyz = r0.xyz;
					o0.w = 1.0;
					o1.xyz = (float3)0.0394;
					o1.w = r1.x;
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
					v0.xyzw = i.SV_POSITION;
					v1.xy = i.TEXCOORD0;
					v2.xyz = i.TEXCOORD1;
					v3.xyz = i.TEXCOORD2;
					v4.xyzw = i.TEXCOORD4;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0;
					r0.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
					o0.xyz = r0.xyz * (float3)0.9606;
					o0.w = 1.0;
					r0.xyzw = _GlossinessMap.Sample(sampler_GlossinessMap, v1.xy).xyzw;
					o1.w = r0.x;
					o1.xyz = (float3)0.0394;
					o2.xyz = v2.xyz * (float3)0.5 + (float3)0.5;
					o2.w = 1.0;
					o3.xyzw = float4(0, 0, 0, 1.0);
			}
			#elif defined(_EMISSIVE)
			void frag(v2f i, out float4 o0 : SV_Target0, out float4 o1 : SV_Target1, out float4 o2 : SV_Target2, out float4 o3 : SV_Target3)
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
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0;
					r0.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
					o0.xyz = r0.xyz * (float3)0.9606;
					o0.w = 1.0;
					r0.xyzw = _GlossinessMap.Sample(sampler_GlossinessMap, v1.xy).xyzw;
					o1.w = r0.x;
					o1.xyz = (float3)0.0394;
					o2.xyz = v2.xyz * (float3)0.5 + (float3)0.5;
					o2.w = 1.0;
					r0.xyzw = _EmissiveMap.Sample(sampler_EmissiveMap, v1.xy).xyzw;
					r0.xyz = r0.xyz * _GlobalEmission.xxx;
					o3.xyz = exp2(-r0.xyz);
					o3.w = 1.0;
			}
			#elif defined(_NORMAL)
			void frag(v2f i, out float4 o0 : SV_Target0, out float4 o1 : SV_Target1, out float4 o2 : SV_Target2, out float4 o3 : SV_Target3)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					float4 v2 = 0;
					float4 v3 = 0;
					float4 v4 = 0;
					float4 v5 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xyzw = i.TEXCOORD0;
					v2.xyzw = i.TEXCOORD1;
					v3.xyzw = i.TEXCOORD2;
					v4.xyzw = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD5;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0;
					r0.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
					o0.xyz = r0.xyz * (float3)0.9606;
					o0.w = 1.0;
					r0.xyzw = _GlossinessMap.Sample(sampler_GlossinessMap, v1.xy).xyzw;
					o1.w = r0.x;
					o1.xyz = (float3)0.0394;
					r0.xyzw = _NormalTex.Sample(sampler_NormalTex, v1.zw).xyzw;
					r0.x = r0.w * r0.x;
					r0.xy = r0.xy * (float2)2.0 + (float2)-1.0;
					r0.w = dot(r0.xy, r0.xy);
					r0.w = min(r0.w, 1.0);
					r0.w = -r0.w + 1.0;
					r0.z = sqrt(r0.w);
					r1.x = dot(v2.xyz, r0.xyz);
					r1.y = dot(v3.xyz, r0.xyz);
					r1.z = dot(v4.xyz, r0.xyz);
					r0.x = dot(r1.xyz, r1.xyz);
					r0.x = rsqrt(r0.x);
					r0.xyz = r0.xxx * r1.xyz;
					o2.xyz = r0.xyz * (float3)0.5 + (float3)0.5;
					o2.w = 1.0;
					o3.xyzw = (float4)1.0;
			}
			#elif defined(_ROUGHNESS)
			void frag(v2f i, out float4 o0 : SV_Target0, out float4 o1 : SV_Target1, out float4 o2 : SV_Target2, out float4 o3 : SV_Target3)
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
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0;
					r0.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
					o0.xyz = r0.xyz * (float3)0.9606;
					o0.w = 1.0;
					r0.xyzw = _RoughnessMap.Sample(sampler_RoughnessMap, v1.xy).xyzw;
					o1.w = -r0.x + 1.0;
					o1.xyz = (float3)0.0394;
					o2.xyz = v2.xyz * (float3)0.5 + (float3)0.5;
					o2.w = 1.0;
					o3.xyzw = (float4)1.0;
			}
			#else // 
			void frag(v2f i, out float4 o0 : SV_Target0, out float4 o1 : SV_Target1, out float4 o2 : SV_Target2, out float4 o3 : SV_Target3)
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
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0;
					r0.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
					o0.xyz = r0.xyz * (float3)0.9606;
					o0.w = 1.0;
					r0.xyzw = _GlossinessMap.Sample(sampler_GlossinessMap, v1.xy).xyzw;
					o1.w = r0.x;
					o1.xyz = (float3)0.0394;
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
