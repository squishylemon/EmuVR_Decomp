// Reconstructed from the original D3D11 bytecode in the Unity 2018 build of the game.
Shader "EmuVR/Label Roughness"
{
	Properties
	{
		_Color ("Color", Color) = (1,1,1,1)
		_Cutoff ("Cutoff", Range(0, 1)) = 0.5
		_Glossiness ("Roughness", Range(0, 1)) = 0.5
		_Metallic ("Metallic", Range(0, 1)) = 0
		_SpecGlossMap ("Roughness Map", 2D) = "white" {}
		_MetallicGlossMap ("Metallic", 2D) = "white" {}
		_BumpMap ("Normal (Normal)", 2D) = "bump" {}
		_BumpScale ("Scale", Float) = 1
		_OcclusionMap ("Occlusion", 2D) = "white" {}
		_OcclusionStrength ("Strength", Range(0, 1)) = 1
		_EmissionColor ("Emission Color", Color) = (0,0,0,0)
		_TextureArray ("Texture Array", 2DArray) = "" {}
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
			#pragma multi_compile _ _ALPHATEST_ON
			#pragma multi_compile _ _EMISSION
			#pragma multi_compile _ _METALLICGLOSSMAP
			#pragma multi_compile _ _NORMALMAP
			#pragma multi_compile _ _SPECGLOSSMAP

			float4 _TextureArray_ST;
			float4 _SpecGlossMap_ST;
			float4 _MetallicGlossMap_ST;
			float4 _BumpMap_ST;
			float4 _OcclusionMap_ST;
			Texture2D _MetallicGlossMap; SamplerState sampler_MetallicGlossMap;
			Texture2D _SpecGlossMap; SamplerState sampler_SpecGlossMap;
			Texture2D _BumpMap; SamplerState sampler_BumpMap;
			Texture2D _OcclusionMap; SamplerState sampler_OcclusionMap;
			Texture2DArray _TextureArray; SamplerState sampler_TextureArray;
			float _TextureIndex;
			float _Cutoff;
			float4 _Color;
			float _BumpScale;
			float _OcclusionStrength;
			float4 _EmissionColor;
			float _Glossiness;
			float _Metallic;

			#if defined(LIGHTPROBE_SH) && defined(UNITY_HDR_ON) && defined(_ALPHATEST_ON) && defined(_EMISSION) && defined(_METALLICGLOSSMAP) && defined(_NORMALMAP) && defined(_SPECGLOSSMAP)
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
				float2 TEXCOORD2 : TEXCOORD2;
				float4 TEXCOORD3 : TEXCOORD3;
				float4 TEXCOORD4 : TEXCOORD4;
				float4 TEXCOORD5 : TEXCOORD5;
				float4 TEXCOORD7 : TEXCOORD7;
				float3 TEXCOORD8 : TEXCOORD8;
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
					float4 o8 = 0;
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
					o1.xy = v3.xy * _TextureArray_ST.xy + _TextureArray_ST.zw;
					o1.zw = v3.xy * _SpecGlossMap_ST.xy + _SpecGlossMap_ST.zw;
					o2.xy = v3.xy * _MetallicGlossMap_ST.xy + _MetallicGlossMap_ST.zw;
					o2.zw = v3.xy * _BumpMap_ST.xy + _BumpMap_ST.zw;
					o3.xy = v3.xy * _OcclusionMap_ST.xy + _OcclusionMap_ST.zw;
					o4.w = r0.x;
					r1.xyz = v1.yyy * transpose(unity_ObjectToWorld)[1].yzx;
					r1.xyz = transpose(unity_ObjectToWorld)[0].yzx * v1.xxx + r1.xyz;
					r1.xyz = transpose(unity_ObjectToWorld)[2].yzx * v1.zzz + r1.xyz;
					r0.x = dot(r1.xyz, r1.xyz);
					r0.x = rsqrt(r0.x);
					r1.xyz = r0.xxx * r1.xyz;
					o4.x = r1.z;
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
					o4.y = r3.x;
					o4.z = r2.x;
					o5.x = r1.x;
					o6.x = r1.y;
					o5.w = r0.y;
					o6.w = r0.z;
					o5.y = r3.y;
					o6.y = r3.z;
					o5.z = r2.y;
					o6.z = r2.w;
					o7.xyzw = (float4)0;
					r0.x = r2.y * r2.y;
					r0.x = r2.x * r2.x + -r0.x;
					r1.xyzw = r2.ywzx * r2.xyzw;
					r2.x = dot(unity_SHBr.xyzw, r1.xyzw);
					r2.y = dot(unity_SHBg.xyzw, r1.xyzw);
					r2.z = dot(unity_SHBb.xyzw, r1.xyzw);
					o8.xyz = unity_SHC.xyz * r0.xxx + r2.xyz;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xyzw;
					o.TEXCOORD2 = o3.xy;
					o.TEXCOORD3 = o4.xyzw;
					o.TEXCOORD4 = o5.xyzw;
					o.TEXCOORD5 = o6.xyzw;
					o.TEXCOORD7 = o7.xyzw;
					o.TEXCOORD8 = o8.xyz;
					return o;
			}
			#elif defined(LIGHTPROBE_SH) && defined(UNITY_HDR_ON) && defined(_ALPHATEST_ON) && defined(_EMISSION) && defined(_METALLICGLOSSMAP) && defined(_NORMALMAP)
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
				float4 TEXCOORD4 : TEXCOORD4;
				float4 TEXCOORD6 : TEXCOORD6;
				float3 TEXCOORD7 : TEXCOORD7;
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
					o1.xy = v3.xy * _TextureArray_ST.xy + _TextureArray_ST.zw;
					o1.zw = v3.xy * _MetallicGlossMap_ST.xy + _MetallicGlossMap_ST.zw;
					o2.xy = v3.xy * _BumpMap_ST.xy + _BumpMap_ST.zw;
					o2.zw = v3.xy * _OcclusionMap_ST.xy + _OcclusionMap_ST.zw;
					o3.w = r0.x;
					r1.xyz = v1.yyy * transpose(unity_ObjectToWorld)[1].yzx;
					r1.xyz = transpose(unity_ObjectToWorld)[0].yzx * v1.xxx + r1.xyz;
					r1.xyz = transpose(unity_ObjectToWorld)[2].yzx * v1.zzz + r1.xyz;
					r0.x = dot(r1.xyz, r1.xyz);
					r0.x = rsqrt(r0.x);
					r1.xyz = r0.xxx * r1.xyz;
					o3.x = r1.z;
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
					o3.y = r3.x;
					o3.z = r2.x;
					o4.x = r1.x;
					o5.x = r1.y;
					o4.w = r0.y;
					o5.w = r0.z;
					o4.y = r3.y;
					o5.y = r3.z;
					o4.z = r2.y;
					o5.z = r2.w;
					o6.xyzw = (float4)0;
					r0.x = r2.y * r2.y;
					r0.x = r2.x * r2.x + -r0.x;
					r1.xyzw = r2.ywzx * r2.xyzw;
					r2.x = dot(unity_SHBr.xyzw, r1.xyzw);
					r2.y = dot(unity_SHBg.xyzw, r1.xyzw);
					r2.z = dot(unity_SHBb.xyzw, r1.xyzw);
					o7.xyz = unity_SHC.xyz * r0.xxx + r2.xyz;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xyzw;
					o.TEXCOORD2 = o3.xyzw;
					o.TEXCOORD3 = o4.xyzw;
					o.TEXCOORD4 = o5.xyzw;
					o.TEXCOORD6 = o6.xyzw;
					o.TEXCOORD7 = o7.xyz;
					return o;
			}
			#elif defined(LIGHTPROBE_SH) && defined(UNITY_HDR_ON) && defined(_ALPHATEST_ON) && defined(_EMISSION) && defined(_METALLICGLOSSMAP) && defined(_SPECGLOSSMAP)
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
				float3 TEXCOORD2 : TEXCOORD2;
				float3 TEXCOORD3 : TEXCOORD3;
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
					float4 r0 = 0, r1 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r1.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					o4.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xyzw = r1.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[0].xyzw * r1.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[2].xyzw * r1.zzzz + r0.xyzw;
					o0.xyzw = transpose(unity_MatrixVP)[3].xyzw * r1.wwww + r0.xyzw;
					o1.xy = v3.xy * _TextureArray_ST.xy + _TextureArray_ST.zw;
					o1.zw = v3.xy * _SpecGlossMap_ST.xy + _SpecGlossMap_ST.zw;
					o2.xy = v3.xy * _MetallicGlossMap_ST.xy + _MetallicGlossMap_ST.zw;
					o2.zw = v3.xy * _OcclusionMap_ST.xy + _OcclusionMap_ST.zw;
					r0.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r0.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r0.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					o3.xyz = r0.xyz;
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
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xyzw;
					o.TEXCOORD2 = o3.xyz;
					o.TEXCOORD3 = o4.xyz;
					o.TEXCOORD5 = o5.xyzw;
					o.TEXCOORD6 = o6.xyz;
					return o;
			}
			#elif defined(LIGHTPROBE_SH) && defined(UNITY_HDR_ON) && defined(_ALPHATEST_ON) && defined(_EMISSION) && defined(_NORMALMAP) && defined(_SPECGLOSSMAP)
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
				float4 TEXCOORD4 : TEXCOORD4;
				float4 TEXCOORD6 : TEXCOORD6;
				float3 TEXCOORD7 : TEXCOORD7;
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
					o1.xy = v3.xy * _TextureArray_ST.xy + _TextureArray_ST.zw;
					o1.zw = v3.xy * _SpecGlossMap_ST.xy + _SpecGlossMap_ST.zw;
					o2.xy = v3.xy * _BumpMap_ST.xy + _BumpMap_ST.zw;
					o2.zw = v3.xy * _OcclusionMap_ST.xy + _OcclusionMap_ST.zw;
					o3.w = r0.x;
					r1.xyz = v1.yyy * transpose(unity_ObjectToWorld)[1].yzx;
					r1.xyz = transpose(unity_ObjectToWorld)[0].yzx * v1.xxx + r1.xyz;
					r1.xyz = transpose(unity_ObjectToWorld)[2].yzx * v1.zzz + r1.xyz;
					r0.x = dot(r1.xyz, r1.xyz);
					r0.x = rsqrt(r0.x);
					r1.xyz = r0.xxx * r1.xyz;
					o3.x = r1.z;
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
					o3.y = r3.x;
					o3.z = r2.x;
					o4.x = r1.x;
					o5.x = r1.y;
					o4.w = r0.y;
					o5.w = r0.z;
					o4.y = r3.y;
					o5.y = r3.z;
					o4.z = r2.y;
					o5.z = r2.w;
					o6.xyzw = (float4)0;
					r0.x = r2.y * r2.y;
					r0.x = r2.x * r2.x + -r0.x;
					r1.xyzw = r2.ywzx * r2.xyzw;
					r2.x = dot(unity_SHBr.xyzw, r1.xyzw);
					r2.y = dot(unity_SHBg.xyzw, r1.xyzw);
					r2.z = dot(unity_SHBb.xyzw, r1.xyzw);
					o7.xyz = unity_SHC.xyz * r0.xxx + r2.xyz;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xyzw;
					o.TEXCOORD2 = o3.xyzw;
					o.TEXCOORD3 = o4.xyzw;
					o.TEXCOORD4 = o5.xyzw;
					o.TEXCOORD6 = o6.xyzw;
					o.TEXCOORD7 = o7.xyz;
					return o;
			}
			#elif defined(LIGHTPROBE_SH) && defined(UNITY_HDR_ON) && defined(_ALPHATEST_ON) && defined(_METALLICGLOSSMAP) && defined(_NORMALMAP) && defined(_SPECGLOSSMAP)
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
				float2 TEXCOORD2 : TEXCOORD2;
				float4 TEXCOORD3 : TEXCOORD3;
				float4 TEXCOORD4 : TEXCOORD4;
				float4 TEXCOORD5 : TEXCOORD5;
				float4 TEXCOORD7 : TEXCOORD7;
				float3 TEXCOORD8 : TEXCOORD8;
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
					float4 o8 = 0;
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
					o1.xy = v3.xy * _TextureArray_ST.xy + _TextureArray_ST.zw;
					o1.zw = v3.xy * _SpecGlossMap_ST.xy + _SpecGlossMap_ST.zw;
					o2.xy = v3.xy * _MetallicGlossMap_ST.xy + _MetallicGlossMap_ST.zw;
					o2.zw = v3.xy * _BumpMap_ST.xy + _BumpMap_ST.zw;
					o3.xy = v3.xy * _OcclusionMap_ST.xy + _OcclusionMap_ST.zw;
					o4.w = r0.x;
					r1.xyz = v1.yyy * transpose(unity_ObjectToWorld)[1].yzx;
					r1.xyz = transpose(unity_ObjectToWorld)[0].yzx * v1.xxx + r1.xyz;
					r1.xyz = transpose(unity_ObjectToWorld)[2].yzx * v1.zzz + r1.xyz;
					r0.x = dot(r1.xyz, r1.xyz);
					r0.x = rsqrt(r0.x);
					r1.xyz = r0.xxx * r1.xyz;
					o4.x = r1.z;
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
					o4.y = r3.x;
					o4.z = r2.x;
					o5.x = r1.x;
					o6.x = r1.y;
					o5.w = r0.y;
					o6.w = r0.z;
					o5.y = r3.y;
					o6.y = r3.z;
					o5.z = r2.y;
					o6.z = r2.w;
					o7.xyzw = (float4)0;
					r0.x = r2.y * r2.y;
					r0.x = r2.x * r2.x + -r0.x;
					r1.xyzw = r2.ywzx * r2.xyzw;
					r2.x = dot(unity_SHBr.xyzw, r1.xyzw);
					r2.y = dot(unity_SHBg.xyzw, r1.xyzw);
					r2.z = dot(unity_SHBb.xyzw, r1.xyzw);
					o8.xyz = unity_SHC.xyz * r0.xxx + r2.xyz;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xyzw;
					o.TEXCOORD2 = o3.xy;
					o.TEXCOORD3 = o4.xyzw;
					o.TEXCOORD4 = o5.xyzw;
					o.TEXCOORD5 = o6.xyzw;
					o.TEXCOORD7 = o7.xyzw;
					o.TEXCOORD8 = o8.xyz;
					return o;
			}
			#elif defined(LIGHTPROBE_SH) && defined(UNITY_HDR_ON) && defined(_EMISSION) && defined(_METALLICGLOSSMAP) && defined(_NORMALMAP) && defined(_SPECGLOSSMAP)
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
				float2 TEXCOORD2 : TEXCOORD2;
				float4 TEXCOORD3 : TEXCOORD3;
				float4 TEXCOORD4 : TEXCOORD4;
				float4 TEXCOORD5 : TEXCOORD5;
				float4 TEXCOORD7 : TEXCOORD7;
				float3 TEXCOORD8 : TEXCOORD8;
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
					float4 o8 = 0;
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
					o1.xy = v3.xy * _TextureArray_ST.xy + _TextureArray_ST.zw;
					o1.zw = v3.xy * _SpecGlossMap_ST.xy + _SpecGlossMap_ST.zw;
					o2.xy = v3.xy * _MetallicGlossMap_ST.xy + _MetallicGlossMap_ST.zw;
					o2.zw = v3.xy * _BumpMap_ST.xy + _BumpMap_ST.zw;
					o3.xy = v3.xy * _OcclusionMap_ST.xy + _OcclusionMap_ST.zw;
					o4.w = r0.x;
					r1.xyz = v1.yyy * transpose(unity_ObjectToWorld)[1].yzx;
					r1.xyz = transpose(unity_ObjectToWorld)[0].yzx * v1.xxx + r1.xyz;
					r1.xyz = transpose(unity_ObjectToWorld)[2].yzx * v1.zzz + r1.xyz;
					r0.x = dot(r1.xyz, r1.xyz);
					r0.x = rsqrt(r0.x);
					r1.xyz = r0.xxx * r1.xyz;
					o4.x = r1.z;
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
					o4.y = r3.x;
					o4.z = r2.x;
					o5.x = r1.x;
					o6.x = r1.y;
					o5.w = r0.y;
					o6.w = r0.z;
					o5.y = r3.y;
					o6.y = r3.z;
					o5.z = r2.y;
					o6.z = r2.w;
					o7.xyzw = (float4)0;
					r0.x = r2.y * r2.y;
					r0.x = r2.x * r2.x + -r0.x;
					r1.xyzw = r2.ywzx * r2.xyzw;
					r2.x = dot(unity_SHBr.xyzw, r1.xyzw);
					r2.y = dot(unity_SHBg.xyzw, r1.xyzw);
					r2.z = dot(unity_SHBb.xyzw, r1.xyzw);
					o8.xyz = unity_SHC.xyz * r0.xxx + r2.xyz;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xyzw;
					o.TEXCOORD2 = o3.xy;
					o.TEXCOORD3 = o4.xyzw;
					o.TEXCOORD4 = o5.xyzw;
					o.TEXCOORD5 = o6.xyzw;
					o.TEXCOORD7 = o7.xyzw;
					o.TEXCOORD8 = o8.xyz;
					return o;
			}
			#elif defined(LIGHTPROBE_SH) && defined(_ALPHATEST_ON) && defined(_EMISSION) && defined(_METALLICGLOSSMAP) && defined(_NORMALMAP) && defined(_SPECGLOSSMAP)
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
				float2 TEXCOORD2 : TEXCOORD2;
				float4 TEXCOORD3 : TEXCOORD3;
				float4 TEXCOORD4 : TEXCOORD4;
				float4 TEXCOORD5 : TEXCOORD5;
				float4 TEXCOORD7 : TEXCOORD7;
				float3 TEXCOORD8 : TEXCOORD8;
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
					float4 o8 = 0;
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
					o1.xy = v3.xy * _TextureArray_ST.xy + _TextureArray_ST.zw;
					o1.zw = v3.xy * _SpecGlossMap_ST.xy + _SpecGlossMap_ST.zw;
					o2.xy = v3.xy * _MetallicGlossMap_ST.xy + _MetallicGlossMap_ST.zw;
					o2.zw = v3.xy * _BumpMap_ST.xy + _BumpMap_ST.zw;
					o3.xy = v3.xy * _OcclusionMap_ST.xy + _OcclusionMap_ST.zw;
					o4.w = r0.x;
					r1.xyz = v1.yyy * transpose(unity_ObjectToWorld)[1].yzx;
					r1.xyz = transpose(unity_ObjectToWorld)[0].yzx * v1.xxx + r1.xyz;
					r1.xyz = transpose(unity_ObjectToWorld)[2].yzx * v1.zzz + r1.xyz;
					r0.x = dot(r1.xyz, r1.xyz);
					r0.x = rsqrt(r0.x);
					r1.xyz = r0.xxx * r1.xyz;
					o4.x = r1.z;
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
					o4.y = r3.x;
					o4.z = r2.x;
					o5.x = r1.x;
					o6.x = r1.y;
					o5.w = r0.y;
					o6.w = r0.z;
					o5.y = r3.y;
					o6.y = r3.z;
					o5.z = r2.y;
					o6.z = r2.w;
					o7.xyzw = (float4)0;
					r0.x = r2.y * r2.y;
					r0.x = r2.x * r2.x + -r0.x;
					r1.xyzw = r2.ywzx * r2.xyzw;
					r2.x = dot(unity_SHBr.xyzw, r1.xyzw);
					r2.y = dot(unity_SHBg.xyzw, r1.xyzw);
					r2.z = dot(unity_SHBb.xyzw, r1.xyzw);
					o8.xyz = unity_SHC.xyz * r0.xxx + r2.xyz;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xyzw;
					o.TEXCOORD2 = o3.xy;
					o.TEXCOORD3 = o4.xyzw;
					o.TEXCOORD4 = o5.xyzw;
					o.TEXCOORD5 = o6.xyzw;
					o.TEXCOORD7 = o7.xyzw;
					o.TEXCOORD8 = o8.xyz;
					return o;
			}
			#elif defined(UNITY_HDR_ON) && defined(_ALPHATEST_ON) && defined(_EMISSION) && defined(_METALLICGLOSSMAP) && defined(_NORMALMAP) && defined(_SPECGLOSSMAP)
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
				float2 TEXCOORD2 : TEXCOORD2;
				float4 TEXCOORD3 : TEXCOORD3;
				float4 TEXCOORD4 : TEXCOORD4;
				float4 TEXCOORD5 : TEXCOORD5;
				float4 TEXCOORD7 : TEXCOORD7;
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
					o1.xy = v3.xy * _TextureArray_ST.xy + _TextureArray_ST.zw;
					o1.zw = v3.xy * _SpecGlossMap_ST.xy + _SpecGlossMap_ST.zw;
					o2.xy = v3.xy * _MetallicGlossMap_ST.xy + _MetallicGlossMap_ST.zw;
					o2.zw = v3.xy * _BumpMap_ST.xy + _BumpMap_ST.zw;
					o3.xy = v3.xy * _OcclusionMap_ST.xy + _OcclusionMap_ST.zw;
					o4.w = r0.x;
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
					o4.y = r3.x;
					o4.x = r2.z;
					o4.z = r1.y;
					o5.x = r2.x;
					o6.x = r2.y;
					o5.z = r1.z;
					o6.z = r1.x;
					o5.w = r0.y;
					o6.w = r0.z;
					o5.y = r3.y;
					o6.y = r3.z;
					o7.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xyzw;
					o.TEXCOORD2 = o3.xy;
					o.TEXCOORD3 = o4.xyzw;
					o.TEXCOORD4 = o5.xyzw;
					o.TEXCOORD5 = o6.xyzw;
					o.TEXCOORD7 = o7.xyzw;
					return o;
			}
			#elif defined(LIGHTPROBE_SH) && defined(UNITY_HDR_ON) && defined(_ALPHATEST_ON) && defined(_EMISSION) && defined(_METALLICGLOSSMAP)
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
				float2 TEXCOORD1 : TEXCOORD1;
				float3 TEXCOORD2 : TEXCOORD2;
				float3 TEXCOORD3 : TEXCOORD3;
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
					float4 r0 = 0, r1 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r1.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					o4.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xyzw = r1.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[0].xyzw * r1.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[2].xyzw * r1.zzzz + r0.xyzw;
					o0.xyzw = transpose(unity_MatrixVP)[3].xyzw * r1.wwww + r0.xyzw;
					o1.xy = v3.xy * _TextureArray_ST.xy + _TextureArray_ST.zw;
					o1.zw = v3.xy * _MetallicGlossMap_ST.xy + _MetallicGlossMap_ST.zw;
					o2.xy = v3.xy * _OcclusionMap_ST.xy + _OcclusionMap_ST.zw;
					r0.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r0.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r0.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					o3.xyz = r0.xyz;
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
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xy;
					o.TEXCOORD2 = o3.xyz;
					o.TEXCOORD3 = o4.xyz;
					o.TEXCOORD5 = o5.xyzw;
					o.TEXCOORD6 = o6.xyz;
					return o;
			}
			#elif defined(LIGHTPROBE_SH) && defined(UNITY_HDR_ON) && defined(_ALPHATEST_ON) && defined(_EMISSION) && defined(_NORMALMAP)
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
				float2 TEXCOORD1 : TEXCOORD1;
				float4 TEXCOORD2 : TEXCOORD2;
				float4 TEXCOORD3 : TEXCOORD3;
				float4 TEXCOORD4 : TEXCOORD4;
				float4 TEXCOORD6 : TEXCOORD6;
				float3 TEXCOORD7 : TEXCOORD7;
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
					o1.xy = v3.xy * _TextureArray_ST.xy + _TextureArray_ST.zw;
					o1.zw = v3.xy * _BumpMap_ST.xy + _BumpMap_ST.zw;
					o2.xy = v3.xy * _OcclusionMap_ST.xy + _OcclusionMap_ST.zw;
					o3.w = r0.x;
					r1.xyz = v1.yyy * transpose(unity_ObjectToWorld)[1].yzx;
					r1.xyz = transpose(unity_ObjectToWorld)[0].yzx * v1.xxx + r1.xyz;
					r1.xyz = transpose(unity_ObjectToWorld)[2].yzx * v1.zzz + r1.xyz;
					r0.x = dot(r1.xyz, r1.xyz);
					r0.x = rsqrt(r0.x);
					r1.xyz = r0.xxx * r1.xyz;
					o3.x = r1.z;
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
					o3.y = r3.x;
					o3.z = r2.x;
					o4.x = r1.x;
					o5.x = r1.y;
					o4.w = r0.y;
					o5.w = r0.z;
					o4.y = r3.y;
					o5.y = r3.z;
					o4.z = r2.y;
					o5.z = r2.w;
					o6.xyzw = (float4)0;
					r0.x = r2.y * r2.y;
					r0.x = r2.x * r2.x + -r0.x;
					r1.xyzw = r2.ywzx * r2.xyzw;
					r2.x = dot(unity_SHBr.xyzw, r1.xyzw);
					r2.y = dot(unity_SHBg.xyzw, r1.xyzw);
					r2.z = dot(unity_SHBb.xyzw, r1.xyzw);
					o7.xyz = unity_SHC.xyz * r0.xxx + r2.xyz;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xy;
					o.TEXCOORD2 = o3.xyzw;
					o.TEXCOORD3 = o4.xyzw;
					o.TEXCOORD4 = o5.xyzw;
					o.TEXCOORD6 = o6.xyzw;
					o.TEXCOORD7 = o7.xyz;
					return o;
			}
			#elif defined(LIGHTPROBE_SH) && defined(UNITY_HDR_ON) && defined(_ALPHATEST_ON) && defined(_EMISSION) && defined(_SPECGLOSSMAP)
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
				float2 TEXCOORD1 : TEXCOORD1;
				float3 TEXCOORD2 : TEXCOORD2;
				float3 TEXCOORD3 : TEXCOORD3;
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
					float4 r0 = 0, r1 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r1.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					o4.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xyzw = r1.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[0].xyzw * r1.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[2].xyzw * r1.zzzz + r0.xyzw;
					o0.xyzw = transpose(unity_MatrixVP)[3].xyzw * r1.wwww + r0.xyzw;
					o1.xy = v3.xy * _TextureArray_ST.xy + _TextureArray_ST.zw;
					o1.zw = v3.xy * _SpecGlossMap_ST.xy + _SpecGlossMap_ST.zw;
					o2.xy = v3.xy * _OcclusionMap_ST.xy + _OcclusionMap_ST.zw;
					r0.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r0.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r0.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					o3.xyz = r0.xyz;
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
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xy;
					o.TEXCOORD2 = o3.xyz;
					o.TEXCOORD3 = o4.xyz;
					o.TEXCOORD5 = o5.xyzw;
					o.TEXCOORD6 = o6.xyz;
					return o;
			}
			#elif defined(LIGHTPROBE_SH) && defined(UNITY_HDR_ON) && defined(_ALPHATEST_ON) && defined(_METALLICGLOSSMAP) && defined(_NORMALMAP)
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
				float4 TEXCOORD4 : TEXCOORD4;
				float4 TEXCOORD6 : TEXCOORD6;
				float3 TEXCOORD7 : TEXCOORD7;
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
					o1.xy = v3.xy * _TextureArray_ST.xy + _TextureArray_ST.zw;
					o1.zw = v3.xy * _MetallicGlossMap_ST.xy + _MetallicGlossMap_ST.zw;
					o2.xy = v3.xy * _BumpMap_ST.xy + _BumpMap_ST.zw;
					o2.zw = v3.xy * _OcclusionMap_ST.xy + _OcclusionMap_ST.zw;
					o3.w = r0.x;
					r1.xyz = v1.yyy * transpose(unity_ObjectToWorld)[1].yzx;
					r1.xyz = transpose(unity_ObjectToWorld)[0].yzx * v1.xxx + r1.xyz;
					r1.xyz = transpose(unity_ObjectToWorld)[2].yzx * v1.zzz + r1.xyz;
					r0.x = dot(r1.xyz, r1.xyz);
					r0.x = rsqrt(r0.x);
					r1.xyz = r0.xxx * r1.xyz;
					o3.x = r1.z;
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
					o3.y = r3.x;
					o3.z = r2.x;
					o4.x = r1.x;
					o5.x = r1.y;
					o4.w = r0.y;
					o5.w = r0.z;
					o4.y = r3.y;
					o5.y = r3.z;
					o4.z = r2.y;
					o5.z = r2.w;
					o6.xyzw = (float4)0;
					r0.x = r2.y * r2.y;
					r0.x = r2.x * r2.x + -r0.x;
					r1.xyzw = r2.ywzx * r2.xyzw;
					r2.x = dot(unity_SHBr.xyzw, r1.xyzw);
					r2.y = dot(unity_SHBg.xyzw, r1.xyzw);
					r2.z = dot(unity_SHBb.xyzw, r1.xyzw);
					o7.xyz = unity_SHC.xyz * r0.xxx + r2.xyz;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xyzw;
					o.TEXCOORD2 = o3.xyzw;
					o.TEXCOORD3 = o4.xyzw;
					o.TEXCOORD4 = o5.xyzw;
					o.TEXCOORD6 = o6.xyzw;
					o.TEXCOORD7 = o7.xyz;
					return o;
			}
			#elif defined(LIGHTPROBE_SH) && defined(UNITY_HDR_ON) && defined(_ALPHATEST_ON) && defined(_METALLICGLOSSMAP) && defined(_SPECGLOSSMAP)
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
				float3 TEXCOORD2 : TEXCOORD2;
				float3 TEXCOORD3 : TEXCOORD3;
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
					float4 r0 = 0, r1 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r1.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					o4.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xyzw = r1.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[0].xyzw * r1.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[2].xyzw * r1.zzzz + r0.xyzw;
					o0.xyzw = transpose(unity_MatrixVP)[3].xyzw * r1.wwww + r0.xyzw;
					o1.xy = v3.xy * _TextureArray_ST.xy + _TextureArray_ST.zw;
					o1.zw = v3.xy * _SpecGlossMap_ST.xy + _SpecGlossMap_ST.zw;
					o2.xy = v3.xy * _MetallicGlossMap_ST.xy + _MetallicGlossMap_ST.zw;
					o2.zw = v3.xy * _OcclusionMap_ST.xy + _OcclusionMap_ST.zw;
					r0.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r0.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r0.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					o3.xyz = r0.xyz;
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
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xyzw;
					o.TEXCOORD2 = o3.xyz;
					o.TEXCOORD3 = o4.xyz;
					o.TEXCOORD5 = o5.xyzw;
					o.TEXCOORD6 = o6.xyz;
					return o;
			}
			#elif defined(LIGHTPROBE_SH) && defined(UNITY_HDR_ON) && defined(_ALPHATEST_ON) && defined(_NORMALMAP) && defined(_SPECGLOSSMAP)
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
				float4 TEXCOORD4 : TEXCOORD4;
				float4 TEXCOORD6 : TEXCOORD6;
				float3 TEXCOORD7 : TEXCOORD7;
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
					o1.xy = v3.xy * _TextureArray_ST.xy + _TextureArray_ST.zw;
					o1.zw = v3.xy * _SpecGlossMap_ST.xy + _SpecGlossMap_ST.zw;
					o2.xy = v3.xy * _BumpMap_ST.xy + _BumpMap_ST.zw;
					o2.zw = v3.xy * _OcclusionMap_ST.xy + _OcclusionMap_ST.zw;
					o3.w = r0.x;
					r1.xyz = v1.yyy * transpose(unity_ObjectToWorld)[1].yzx;
					r1.xyz = transpose(unity_ObjectToWorld)[0].yzx * v1.xxx + r1.xyz;
					r1.xyz = transpose(unity_ObjectToWorld)[2].yzx * v1.zzz + r1.xyz;
					r0.x = dot(r1.xyz, r1.xyz);
					r0.x = rsqrt(r0.x);
					r1.xyz = r0.xxx * r1.xyz;
					o3.x = r1.z;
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
					o3.y = r3.x;
					o3.z = r2.x;
					o4.x = r1.x;
					o5.x = r1.y;
					o4.w = r0.y;
					o5.w = r0.z;
					o4.y = r3.y;
					o5.y = r3.z;
					o4.z = r2.y;
					o5.z = r2.w;
					o6.xyzw = (float4)0;
					r0.x = r2.y * r2.y;
					r0.x = r2.x * r2.x + -r0.x;
					r1.xyzw = r2.ywzx * r2.xyzw;
					r2.x = dot(unity_SHBr.xyzw, r1.xyzw);
					r2.y = dot(unity_SHBg.xyzw, r1.xyzw);
					r2.z = dot(unity_SHBb.xyzw, r1.xyzw);
					o7.xyz = unity_SHC.xyz * r0.xxx + r2.xyz;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xyzw;
					o.TEXCOORD2 = o3.xyzw;
					o.TEXCOORD3 = o4.xyzw;
					o.TEXCOORD4 = o5.xyzw;
					o.TEXCOORD6 = o6.xyzw;
					o.TEXCOORD7 = o7.xyz;
					return o;
			}
			#elif defined(LIGHTPROBE_SH) && defined(UNITY_HDR_ON) && defined(_EMISSION) && defined(_METALLICGLOSSMAP) && defined(_NORMALMAP)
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
				float4 TEXCOORD4 : TEXCOORD4;
				float4 TEXCOORD6 : TEXCOORD6;
				float3 TEXCOORD7 : TEXCOORD7;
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
					o1.xy = v3.xy * _TextureArray_ST.xy + _TextureArray_ST.zw;
					o1.zw = v3.xy * _MetallicGlossMap_ST.xy + _MetallicGlossMap_ST.zw;
					o2.xy = v3.xy * _BumpMap_ST.xy + _BumpMap_ST.zw;
					o2.zw = v3.xy * _OcclusionMap_ST.xy + _OcclusionMap_ST.zw;
					o3.w = r0.x;
					r1.xyz = v1.yyy * transpose(unity_ObjectToWorld)[1].yzx;
					r1.xyz = transpose(unity_ObjectToWorld)[0].yzx * v1.xxx + r1.xyz;
					r1.xyz = transpose(unity_ObjectToWorld)[2].yzx * v1.zzz + r1.xyz;
					r0.x = dot(r1.xyz, r1.xyz);
					r0.x = rsqrt(r0.x);
					r1.xyz = r0.xxx * r1.xyz;
					o3.x = r1.z;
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
					o3.y = r3.x;
					o3.z = r2.x;
					o4.x = r1.x;
					o5.x = r1.y;
					o4.w = r0.y;
					o5.w = r0.z;
					o4.y = r3.y;
					o5.y = r3.z;
					o4.z = r2.y;
					o5.z = r2.w;
					o6.xyzw = (float4)0;
					r0.x = r2.y * r2.y;
					r0.x = r2.x * r2.x + -r0.x;
					r1.xyzw = r2.ywzx * r2.xyzw;
					r2.x = dot(unity_SHBr.xyzw, r1.xyzw);
					r2.y = dot(unity_SHBg.xyzw, r1.xyzw);
					r2.z = dot(unity_SHBb.xyzw, r1.xyzw);
					o7.xyz = unity_SHC.xyz * r0.xxx + r2.xyz;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xyzw;
					o.TEXCOORD2 = o3.xyzw;
					o.TEXCOORD3 = o4.xyzw;
					o.TEXCOORD4 = o5.xyzw;
					o.TEXCOORD6 = o6.xyzw;
					o.TEXCOORD7 = o7.xyz;
					return o;
			}
			#elif defined(LIGHTPROBE_SH) && defined(UNITY_HDR_ON) && defined(_EMISSION) && defined(_METALLICGLOSSMAP) && defined(_SPECGLOSSMAP)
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
				float3 TEXCOORD2 : TEXCOORD2;
				float3 TEXCOORD3 : TEXCOORD3;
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
					float4 r0 = 0, r1 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r1.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					o4.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xyzw = r1.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[0].xyzw * r1.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[2].xyzw * r1.zzzz + r0.xyzw;
					o0.xyzw = transpose(unity_MatrixVP)[3].xyzw * r1.wwww + r0.xyzw;
					o1.xy = v3.xy * _TextureArray_ST.xy + _TextureArray_ST.zw;
					o1.zw = v3.xy * _SpecGlossMap_ST.xy + _SpecGlossMap_ST.zw;
					o2.xy = v3.xy * _MetallicGlossMap_ST.xy + _MetallicGlossMap_ST.zw;
					o2.zw = v3.xy * _OcclusionMap_ST.xy + _OcclusionMap_ST.zw;
					r0.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r0.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r0.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					o3.xyz = r0.xyz;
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
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xyzw;
					o.TEXCOORD2 = o3.xyz;
					o.TEXCOORD3 = o4.xyz;
					o.TEXCOORD5 = o5.xyzw;
					o.TEXCOORD6 = o6.xyz;
					return o;
			}
			#elif defined(LIGHTPROBE_SH) && defined(UNITY_HDR_ON) && defined(_EMISSION) && defined(_NORMALMAP) && defined(_SPECGLOSSMAP)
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
				float4 TEXCOORD4 : TEXCOORD4;
				float4 TEXCOORD6 : TEXCOORD6;
				float3 TEXCOORD7 : TEXCOORD7;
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
					o1.xy = v3.xy * _TextureArray_ST.xy + _TextureArray_ST.zw;
					o1.zw = v3.xy * _SpecGlossMap_ST.xy + _SpecGlossMap_ST.zw;
					o2.xy = v3.xy * _BumpMap_ST.xy + _BumpMap_ST.zw;
					o2.zw = v3.xy * _OcclusionMap_ST.xy + _OcclusionMap_ST.zw;
					o3.w = r0.x;
					r1.xyz = v1.yyy * transpose(unity_ObjectToWorld)[1].yzx;
					r1.xyz = transpose(unity_ObjectToWorld)[0].yzx * v1.xxx + r1.xyz;
					r1.xyz = transpose(unity_ObjectToWorld)[2].yzx * v1.zzz + r1.xyz;
					r0.x = dot(r1.xyz, r1.xyz);
					r0.x = rsqrt(r0.x);
					r1.xyz = r0.xxx * r1.xyz;
					o3.x = r1.z;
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
					o3.y = r3.x;
					o3.z = r2.x;
					o4.x = r1.x;
					o5.x = r1.y;
					o4.w = r0.y;
					o5.w = r0.z;
					o4.y = r3.y;
					o5.y = r3.z;
					o4.z = r2.y;
					o5.z = r2.w;
					o6.xyzw = (float4)0;
					r0.x = r2.y * r2.y;
					r0.x = r2.x * r2.x + -r0.x;
					r1.xyzw = r2.ywzx * r2.xyzw;
					r2.x = dot(unity_SHBr.xyzw, r1.xyzw);
					r2.y = dot(unity_SHBg.xyzw, r1.xyzw);
					r2.z = dot(unity_SHBb.xyzw, r1.xyzw);
					o7.xyz = unity_SHC.xyz * r0.xxx + r2.xyz;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xyzw;
					o.TEXCOORD2 = o3.xyzw;
					o.TEXCOORD3 = o4.xyzw;
					o.TEXCOORD4 = o5.xyzw;
					o.TEXCOORD6 = o6.xyzw;
					o.TEXCOORD7 = o7.xyz;
					return o;
			}
			#elif defined(LIGHTPROBE_SH) && defined(UNITY_HDR_ON) && defined(_METALLICGLOSSMAP) && defined(_NORMALMAP) && defined(_SPECGLOSSMAP)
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
				float2 TEXCOORD2 : TEXCOORD2;
				float4 TEXCOORD3 : TEXCOORD3;
				float4 TEXCOORD4 : TEXCOORD4;
				float4 TEXCOORD5 : TEXCOORD5;
				float4 TEXCOORD7 : TEXCOORD7;
				float3 TEXCOORD8 : TEXCOORD8;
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
					float4 o8 = 0;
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
					o1.xy = v3.xy * _TextureArray_ST.xy + _TextureArray_ST.zw;
					o1.zw = v3.xy * _SpecGlossMap_ST.xy + _SpecGlossMap_ST.zw;
					o2.xy = v3.xy * _MetallicGlossMap_ST.xy + _MetallicGlossMap_ST.zw;
					o2.zw = v3.xy * _BumpMap_ST.xy + _BumpMap_ST.zw;
					o3.xy = v3.xy * _OcclusionMap_ST.xy + _OcclusionMap_ST.zw;
					o4.w = r0.x;
					r1.xyz = v1.yyy * transpose(unity_ObjectToWorld)[1].yzx;
					r1.xyz = transpose(unity_ObjectToWorld)[0].yzx * v1.xxx + r1.xyz;
					r1.xyz = transpose(unity_ObjectToWorld)[2].yzx * v1.zzz + r1.xyz;
					r0.x = dot(r1.xyz, r1.xyz);
					r0.x = rsqrt(r0.x);
					r1.xyz = r0.xxx * r1.xyz;
					o4.x = r1.z;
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
					o4.y = r3.x;
					o4.z = r2.x;
					o5.x = r1.x;
					o6.x = r1.y;
					o5.w = r0.y;
					o6.w = r0.z;
					o5.y = r3.y;
					o6.y = r3.z;
					o5.z = r2.y;
					o6.z = r2.w;
					o7.xyzw = (float4)0;
					r0.x = r2.y * r2.y;
					r0.x = r2.x * r2.x + -r0.x;
					r1.xyzw = r2.ywzx * r2.xyzw;
					r2.x = dot(unity_SHBr.xyzw, r1.xyzw);
					r2.y = dot(unity_SHBg.xyzw, r1.xyzw);
					r2.z = dot(unity_SHBb.xyzw, r1.xyzw);
					o8.xyz = unity_SHC.xyz * r0.xxx + r2.xyz;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xyzw;
					o.TEXCOORD2 = o3.xy;
					o.TEXCOORD3 = o4.xyzw;
					o.TEXCOORD4 = o5.xyzw;
					o.TEXCOORD5 = o6.xyzw;
					o.TEXCOORD7 = o7.xyzw;
					o.TEXCOORD8 = o8.xyz;
					return o;
			}
			#elif defined(LIGHTPROBE_SH) && defined(_ALPHATEST_ON) && defined(_EMISSION) && defined(_METALLICGLOSSMAP) && defined(_NORMALMAP)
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
				float4 TEXCOORD4 : TEXCOORD4;
				float4 TEXCOORD6 : TEXCOORD6;
				float3 TEXCOORD7 : TEXCOORD7;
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
					o1.xy = v3.xy * _TextureArray_ST.xy + _TextureArray_ST.zw;
					o1.zw = v3.xy * _MetallicGlossMap_ST.xy + _MetallicGlossMap_ST.zw;
					o2.xy = v3.xy * _BumpMap_ST.xy + _BumpMap_ST.zw;
					o2.zw = v3.xy * _OcclusionMap_ST.xy + _OcclusionMap_ST.zw;
					o3.w = r0.x;
					r1.xyz = v1.yyy * transpose(unity_ObjectToWorld)[1].yzx;
					r1.xyz = transpose(unity_ObjectToWorld)[0].yzx * v1.xxx + r1.xyz;
					r1.xyz = transpose(unity_ObjectToWorld)[2].yzx * v1.zzz + r1.xyz;
					r0.x = dot(r1.xyz, r1.xyz);
					r0.x = rsqrt(r0.x);
					r1.xyz = r0.xxx * r1.xyz;
					o3.x = r1.z;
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
					o3.y = r3.x;
					o3.z = r2.x;
					o4.x = r1.x;
					o5.x = r1.y;
					o4.w = r0.y;
					o5.w = r0.z;
					o4.y = r3.y;
					o5.y = r3.z;
					o4.z = r2.y;
					o5.z = r2.w;
					o6.xyzw = (float4)0;
					r0.x = r2.y * r2.y;
					r0.x = r2.x * r2.x + -r0.x;
					r1.xyzw = r2.ywzx * r2.xyzw;
					r2.x = dot(unity_SHBr.xyzw, r1.xyzw);
					r2.y = dot(unity_SHBg.xyzw, r1.xyzw);
					r2.z = dot(unity_SHBb.xyzw, r1.xyzw);
					o7.xyz = unity_SHC.xyz * r0.xxx + r2.xyz;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xyzw;
					o.TEXCOORD2 = o3.xyzw;
					o.TEXCOORD3 = o4.xyzw;
					o.TEXCOORD4 = o5.xyzw;
					o.TEXCOORD6 = o6.xyzw;
					o.TEXCOORD7 = o7.xyz;
					return o;
			}
			#elif defined(LIGHTPROBE_SH) && defined(_ALPHATEST_ON) && defined(_EMISSION) && defined(_METALLICGLOSSMAP) && defined(_SPECGLOSSMAP)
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
				float3 TEXCOORD2 : TEXCOORD2;
				float3 TEXCOORD3 : TEXCOORD3;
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
					float4 r0 = 0, r1 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r1.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					o4.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xyzw = r1.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[0].xyzw * r1.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[2].xyzw * r1.zzzz + r0.xyzw;
					o0.xyzw = transpose(unity_MatrixVP)[3].xyzw * r1.wwww + r0.xyzw;
					o1.xy = v3.xy * _TextureArray_ST.xy + _TextureArray_ST.zw;
					o1.zw = v3.xy * _SpecGlossMap_ST.xy + _SpecGlossMap_ST.zw;
					o2.xy = v3.xy * _MetallicGlossMap_ST.xy + _MetallicGlossMap_ST.zw;
					o2.zw = v3.xy * _OcclusionMap_ST.xy + _OcclusionMap_ST.zw;
					r0.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r0.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r0.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					o3.xyz = r0.xyz;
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
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xyzw;
					o.TEXCOORD2 = o3.xyz;
					o.TEXCOORD3 = o4.xyz;
					o.TEXCOORD5 = o5.xyzw;
					o.TEXCOORD6 = o6.xyz;
					return o;
			}
			#elif defined(LIGHTPROBE_SH) && defined(_ALPHATEST_ON) && defined(_EMISSION) && defined(_NORMALMAP) && defined(_SPECGLOSSMAP)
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
				float4 TEXCOORD4 : TEXCOORD4;
				float4 TEXCOORD6 : TEXCOORD6;
				float3 TEXCOORD7 : TEXCOORD7;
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
					o1.xy = v3.xy * _TextureArray_ST.xy + _TextureArray_ST.zw;
					o1.zw = v3.xy * _SpecGlossMap_ST.xy + _SpecGlossMap_ST.zw;
					o2.xy = v3.xy * _BumpMap_ST.xy + _BumpMap_ST.zw;
					o2.zw = v3.xy * _OcclusionMap_ST.xy + _OcclusionMap_ST.zw;
					o3.w = r0.x;
					r1.xyz = v1.yyy * transpose(unity_ObjectToWorld)[1].yzx;
					r1.xyz = transpose(unity_ObjectToWorld)[0].yzx * v1.xxx + r1.xyz;
					r1.xyz = transpose(unity_ObjectToWorld)[2].yzx * v1.zzz + r1.xyz;
					r0.x = dot(r1.xyz, r1.xyz);
					r0.x = rsqrt(r0.x);
					r1.xyz = r0.xxx * r1.xyz;
					o3.x = r1.z;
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
					o3.y = r3.x;
					o3.z = r2.x;
					o4.x = r1.x;
					o5.x = r1.y;
					o4.w = r0.y;
					o5.w = r0.z;
					o4.y = r3.y;
					o5.y = r3.z;
					o4.z = r2.y;
					o5.z = r2.w;
					o6.xyzw = (float4)0;
					r0.x = r2.y * r2.y;
					r0.x = r2.x * r2.x + -r0.x;
					r1.xyzw = r2.ywzx * r2.xyzw;
					r2.x = dot(unity_SHBr.xyzw, r1.xyzw);
					r2.y = dot(unity_SHBg.xyzw, r1.xyzw);
					r2.z = dot(unity_SHBb.xyzw, r1.xyzw);
					o7.xyz = unity_SHC.xyz * r0.xxx + r2.xyz;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xyzw;
					o.TEXCOORD2 = o3.xyzw;
					o.TEXCOORD3 = o4.xyzw;
					o.TEXCOORD4 = o5.xyzw;
					o.TEXCOORD6 = o6.xyzw;
					o.TEXCOORD7 = o7.xyz;
					return o;
			}
			#elif defined(LIGHTPROBE_SH) && defined(_ALPHATEST_ON) && defined(_METALLICGLOSSMAP) && defined(_NORMALMAP) && defined(_SPECGLOSSMAP)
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
				float2 TEXCOORD2 : TEXCOORD2;
				float4 TEXCOORD3 : TEXCOORD3;
				float4 TEXCOORD4 : TEXCOORD4;
				float4 TEXCOORD5 : TEXCOORD5;
				float4 TEXCOORD7 : TEXCOORD7;
				float3 TEXCOORD8 : TEXCOORD8;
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
					float4 o8 = 0;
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
					o1.xy = v3.xy * _TextureArray_ST.xy + _TextureArray_ST.zw;
					o1.zw = v3.xy * _SpecGlossMap_ST.xy + _SpecGlossMap_ST.zw;
					o2.xy = v3.xy * _MetallicGlossMap_ST.xy + _MetallicGlossMap_ST.zw;
					o2.zw = v3.xy * _BumpMap_ST.xy + _BumpMap_ST.zw;
					o3.xy = v3.xy * _OcclusionMap_ST.xy + _OcclusionMap_ST.zw;
					o4.w = r0.x;
					r1.xyz = v1.yyy * transpose(unity_ObjectToWorld)[1].yzx;
					r1.xyz = transpose(unity_ObjectToWorld)[0].yzx * v1.xxx + r1.xyz;
					r1.xyz = transpose(unity_ObjectToWorld)[2].yzx * v1.zzz + r1.xyz;
					r0.x = dot(r1.xyz, r1.xyz);
					r0.x = rsqrt(r0.x);
					r1.xyz = r0.xxx * r1.xyz;
					o4.x = r1.z;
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
					o4.y = r3.x;
					o4.z = r2.x;
					o5.x = r1.x;
					o6.x = r1.y;
					o5.w = r0.y;
					o6.w = r0.z;
					o5.y = r3.y;
					o6.y = r3.z;
					o5.z = r2.y;
					o6.z = r2.w;
					o7.xyzw = (float4)0;
					r0.x = r2.y * r2.y;
					r0.x = r2.x * r2.x + -r0.x;
					r1.xyzw = r2.ywzx * r2.xyzw;
					r2.x = dot(unity_SHBr.xyzw, r1.xyzw);
					r2.y = dot(unity_SHBg.xyzw, r1.xyzw);
					r2.z = dot(unity_SHBb.xyzw, r1.xyzw);
					o8.xyz = unity_SHC.xyz * r0.xxx + r2.xyz;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xyzw;
					o.TEXCOORD2 = o3.xy;
					o.TEXCOORD3 = o4.xyzw;
					o.TEXCOORD4 = o5.xyzw;
					o.TEXCOORD5 = o6.xyzw;
					o.TEXCOORD7 = o7.xyzw;
					o.TEXCOORD8 = o8.xyz;
					return o;
			}
			#elif defined(LIGHTPROBE_SH) && defined(_EMISSION) && defined(_METALLICGLOSSMAP) && defined(_NORMALMAP) && defined(_SPECGLOSSMAP)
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
				float2 TEXCOORD2 : TEXCOORD2;
				float4 TEXCOORD3 : TEXCOORD3;
				float4 TEXCOORD4 : TEXCOORD4;
				float4 TEXCOORD5 : TEXCOORD5;
				float4 TEXCOORD7 : TEXCOORD7;
				float3 TEXCOORD8 : TEXCOORD8;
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
					float4 o8 = 0;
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
					o1.xy = v3.xy * _TextureArray_ST.xy + _TextureArray_ST.zw;
					o1.zw = v3.xy * _SpecGlossMap_ST.xy + _SpecGlossMap_ST.zw;
					o2.xy = v3.xy * _MetallicGlossMap_ST.xy + _MetallicGlossMap_ST.zw;
					o2.zw = v3.xy * _BumpMap_ST.xy + _BumpMap_ST.zw;
					o3.xy = v3.xy * _OcclusionMap_ST.xy + _OcclusionMap_ST.zw;
					o4.w = r0.x;
					r1.xyz = v1.yyy * transpose(unity_ObjectToWorld)[1].yzx;
					r1.xyz = transpose(unity_ObjectToWorld)[0].yzx * v1.xxx + r1.xyz;
					r1.xyz = transpose(unity_ObjectToWorld)[2].yzx * v1.zzz + r1.xyz;
					r0.x = dot(r1.xyz, r1.xyz);
					r0.x = rsqrt(r0.x);
					r1.xyz = r0.xxx * r1.xyz;
					o4.x = r1.z;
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
					o4.y = r3.x;
					o4.z = r2.x;
					o5.x = r1.x;
					o6.x = r1.y;
					o5.w = r0.y;
					o6.w = r0.z;
					o5.y = r3.y;
					o6.y = r3.z;
					o5.z = r2.y;
					o6.z = r2.w;
					o7.xyzw = (float4)0;
					r0.x = r2.y * r2.y;
					r0.x = r2.x * r2.x + -r0.x;
					r1.xyzw = r2.ywzx * r2.xyzw;
					r2.x = dot(unity_SHBr.xyzw, r1.xyzw);
					r2.y = dot(unity_SHBg.xyzw, r1.xyzw);
					r2.z = dot(unity_SHBb.xyzw, r1.xyzw);
					o8.xyz = unity_SHC.xyz * r0.xxx + r2.xyz;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xyzw;
					o.TEXCOORD2 = o3.xy;
					o.TEXCOORD3 = o4.xyzw;
					o.TEXCOORD4 = o5.xyzw;
					o.TEXCOORD5 = o6.xyzw;
					o.TEXCOORD7 = o7.xyzw;
					o.TEXCOORD8 = o8.xyz;
					return o;
			}
			#elif defined(UNITY_HDR_ON) && defined(_ALPHATEST_ON) && defined(_EMISSION) && defined(_METALLICGLOSSMAP) && defined(_NORMALMAP)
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
				float4 TEXCOORD4 : TEXCOORD4;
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
					o1.xy = v3.xy * _TextureArray_ST.xy + _TextureArray_ST.zw;
					o1.zw = v3.xy * _MetallicGlossMap_ST.xy + _MetallicGlossMap_ST.zw;
					o2.xy = v3.xy * _BumpMap_ST.xy + _BumpMap_ST.zw;
					o2.zw = v3.xy * _OcclusionMap_ST.xy + _OcclusionMap_ST.zw;
					o3.w = r0.x;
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
					o3.y = r3.x;
					o3.x = r2.z;
					o3.z = r1.y;
					o4.x = r2.x;
					o5.x = r2.y;
					o4.z = r1.z;
					o5.z = r1.x;
					o4.w = r0.y;
					o5.w = r0.z;
					o4.y = r3.y;
					o5.y = r3.z;
					o6.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xyzw;
					o.TEXCOORD2 = o3.xyzw;
					o.TEXCOORD3 = o4.xyzw;
					o.TEXCOORD4 = o5.xyzw;
					o.TEXCOORD6 = o6.xyzw;
					return o;
			}
			#elif defined(UNITY_HDR_ON) && defined(_ALPHATEST_ON) && defined(_EMISSION) && defined(_METALLICGLOSSMAP) && defined(_SPECGLOSSMAP)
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
				float3 TEXCOORD2 : TEXCOORD2;
				float3 TEXCOORD3 : TEXCOORD3;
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
					float4 r0 = 0, r1 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r1.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					o4.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xyzw = r1.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[0].xyzw * r1.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[2].xyzw * r1.zzzz + r0.xyzw;
					o0.xyzw = transpose(unity_MatrixVP)[3].xyzw * r1.wwww + r0.xyzw;
					o1.xy = v3.xy * _TextureArray_ST.xy + _TextureArray_ST.zw;
					o1.zw = v3.xy * _SpecGlossMap_ST.xy + _SpecGlossMap_ST.zw;
					o2.xy = v3.xy * _MetallicGlossMap_ST.xy + _MetallicGlossMap_ST.zw;
					o2.zw = v3.xy * _OcclusionMap_ST.xy + _OcclusionMap_ST.zw;
					r0.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r0.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r0.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					o3.xyz = r0.www * r0.xyz;
					o5.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xyzw;
					o.TEXCOORD2 = o3.xyz;
					o.TEXCOORD3 = o4.xyz;
					o.TEXCOORD5 = o5.xyzw;
					return o;
			}
			#elif defined(UNITY_HDR_ON) && defined(_ALPHATEST_ON) && defined(_EMISSION) && defined(_NORMALMAP) && defined(_SPECGLOSSMAP)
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
				float4 TEXCOORD4 : TEXCOORD4;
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
					o1.xy = v3.xy * _TextureArray_ST.xy + _TextureArray_ST.zw;
					o1.zw = v3.xy * _SpecGlossMap_ST.xy + _SpecGlossMap_ST.zw;
					o2.xy = v3.xy * _BumpMap_ST.xy + _BumpMap_ST.zw;
					o2.zw = v3.xy * _OcclusionMap_ST.xy + _OcclusionMap_ST.zw;
					o3.w = r0.x;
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
					o3.y = r3.x;
					o3.x = r2.z;
					o3.z = r1.y;
					o4.x = r2.x;
					o5.x = r2.y;
					o4.z = r1.z;
					o5.z = r1.x;
					o4.w = r0.y;
					o5.w = r0.z;
					o4.y = r3.y;
					o5.y = r3.z;
					o6.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xyzw;
					o.TEXCOORD2 = o3.xyzw;
					o.TEXCOORD3 = o4.xyzw;
					o.TEXCOORD4 = o5.xyzw;
					o.TEXCOORD6 = o6.xyzw;
					return o;
			}
			#elif defined(UNITY_HDR_ON) && defined(_ALPHATEST_ON) && defined(_METALLICGLOSSMAP) && defined(_NORMALMAP) && defined(_SPECGLOSSMAP)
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
				float2 TEXCOORD2 : TEXCOORD2;
				float4 TEXCOORD3 : TEXCOORD3;
				float4 TEXCOORD4 : TEXCOORD4;
				float4 TEXCOORD5 : TEXCOORD5;
				float4 TEXCOORD7 : TEXCOORD7;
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
					o1.xy = v3.xy * _TextureArray_ST.xy + _TextureArray_ST.zw;
					o1.zw = v3.xy * _SpecGlossMap_ST.xy + _SpecGlossMap_ST.zw;
					o2.xy = v3.xy * _MetallicGlossMap_ST.xy + _MetallicGlossMap_ST.zw;
					o2.zw = v3.xy * _BumpMap_ST.xy + _BumpMap_ST.zw;
					o3.xy = v3.xy * _OcclusionMap_ST.xy + _OcclusionMap_ST.zw;
					o4.w = r0.x;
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
					o4.y = r3.x;
					o4.x = r2.z;
					o4.z = r1.y;
					o5.x = r2.x;
					o6.x = r2.y;
					o5.z = r1.z;
					o6.z = r1.x;
					o5.w = r0.y;
					o6.w = r0.z;
					o5.y = r3.y;
					o6.y = r3.z;
					o7.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xyzw;
					o.TEXCOORD2 = o3.xy;
					o.TEXCOORD3 = o4.xyzw;
					o.TEXCOORD4 = o5.xyzw;
					o.TEXCOORD5 = o6.xyzw;
					o.TEXCOORD7 = o7.xyzw;
					return o;
			}
			#elif defined(UNITY_HDR_ON) && defined(_EMISSION) && defined(_METALLICGLOSSMAP) && defined(_NORMALMAP) && defined(_SPECGLOSSMAP)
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
				float2 TEXCOORD2 : TEXCOORD2;
				float4 TEXCOORD3 : TEXCOORD3;
				float4 TEXCOORD4 : TEXCOORD4;
				float4 TEXCOORD5 : TEXCOORD5;
				float4 TEXCOORD7 : TEXCOORD7;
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
					o1.xy = v3.xy * _TextureArray_ST.xy + _TextureArray_ST.zw;
					o1.zw = v3.xy * _SpecGlossMap_ST.xy + _SpecGlossMap_ST.zw;
					o2.xy = v3.xy * _MetallicGlossMap_ST.xy + _MetallicGlossMap_ST.zw;
					o2.zw = v3.xy * _BumpMap_ST.xy + _BumpMap_ST.zw;
					o3.xy = v3.xy * _OcclusionMap_ST.xy + _OcclusionMap_ST.zw;
					o4.w = r0.x;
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
					o4.y = r3.x;
					o4.x = r2.z;
					o4.z = r1.y;
					o5.x = r2.x;
					o6.x = r2.y;
					o5.z = r1.z;
					o6.z = r1.x;
					o5.w = r0.y;
					o6.w = r0.z;
					o5.y = r3.y;
					o6.y = r3.z;
					o7.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xyzw;
					o.TEXCOORD2 = o3.xy;
					o.TEXCOORD3 = o4.xyzw;
					o.TEXCOORD4 = o5.xyzw;
					o.TEXCOORD5 = o6.xyzw;
					o.TEXCOORD7 = o7.xyzw;
					return o;
			}
			#elif defined(_ALPHATEST_ON) && defined(_EMISSION) && defined(_METALLICGLOSSMAP) && defined(_NORMALMAP) && defined(_SPECGLOSSMAP)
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
				float2 TEXCOORD2 : TEXCOORD2;
				float4 TEXCOORD3 : TEXCOORD3;
				float4 TEXCOORD4 : TEXCOORD4;
				float4 TEXCOORD5 : TEXCOORD5;
				float4 TEXCOORD7 : TEXCOORD7;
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
					o1.xy = v3.xy * _TextureArray_ST.xy + _TextureArray_ST.zw;
					o1.zw = v3.xy * _SpecGlossMap_ST.xy + _SpecGlossMap_ST.zw;
					o2.xy = v3.xy * _MetallicGlossMap_ST.xy + _MetallicGlossMap_ST.zw;
					o2.zw = v3.xy * _BumpMap_ST.xy + _BumpMap_ST.zw;
					o3.xy = v3.xy * _OcclusionMap_ST.xy + _OcclusionMap_ST.zw;
					o4.w = r0.x;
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
					o4.y = r3.x;
					o4.x = r2.z;
					o4.z = r1.y;
					o5.x = r2.x;
					o6.x = r2.y;
					o5.z = r1.z;
					o6.z = r1.x;
					o5.w = r0.y;
					o6.w = r0.z;
					o5.y = r3.y;
					o6.y = r3.z;
					o7.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xyzw;
					o.TEXCOORD2 = o3.xy;
					o.TEXCOORD3 = o4.xyzw;
					o.TEXCOORD4 = o5.xyzw;
					o.TEXCOORD5 = o6.xyzw;
					o.TEXCOORD7 = o7.xyzw;
					return o;
			}
			#elif defined(LIGHTPROBE_SH) && defined(UNITY_HDR_ON) && defined(_ALPHATEST_ON) && defined(_EMISSION)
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
					o1.xy = v3.xy * _TextureArray_ST.xy + _TextureArray_ST.zw;
					o1.zw = v3.xy * _OcclusionMap_ST.xy + _OcclusionMap_ST.zw;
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
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD2 = o3.xyz;
					o.TEXCOORD4 = o4.xyzw;
					o.TEXCOORD5 = o5.xyz;
					return o;
			}
			#elif defined(LIGHTPROBE_SH) && defined(UNITY_HDR_ON) && defined(_ALPHATEST_ON) && defined(_METALLICGLOSSMAP)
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
				float2 TEXCOORD1 : TEXCOORD1;
				float3 TEXCOORD2 : TEXCOORD2;
				float3 TEXCOORD3 : TEXCOORD3;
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
					float4 r0 = 0, r1 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r1.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					o4.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xyzw = r1.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[0].xyzw * r1.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[2].xyzw * r1.zzzz + r0.xyzw;
					o0.xyzw = transpose(unity_MatrixVP)[3].xyzw * r1.wwww + r0.xyzw;
					o1.xy = v3.xy * _TextureArray_ST.xy + _TextureArray_ST.zw;
					o1.zw = v3.xy * _MetallicGlossMap_ST.xy + _MetallicGlossMap_ST.zw;
					o2.xy = v3.xy * _OcclusionMap_ST.xy + _OcclusionMap_ST.zw;
					r0.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r0.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r0.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					o3.xyz = r0.xyz;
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
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xy;
					o.TEXCOORD2 = o3.xyz;
					o.TEXCOORD3 = o4.xyz;
					o.TEXCOORD5 = o5.xyzw;
					o.TEXCOORD6 = o6.xyz;
					return o;
			}
			#elif defined(LIGHTPROBE_SH) && defined(UNITY_HDR_ON) && defined(_ALPHATEST_ON) && defined(_NORMALMAP)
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
				float2 TEXCOORD1 : TEXCOORD1;
				float4 TEXCOORD2 : TEXCOORD2;
				float4 TEXCOORD3 : TEXCOORD3;
				float4 TEXCOORD4 : TEXCOORD4;
				float4 TEXCOORD6 : TEXCOORD6;
				float3 TEXCOORD7 : TEXCOORD7;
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
					o1.xy = v3.xy * _TextureArray_ST.xy + _TextureArray_ST.zw;
					o1.zw = v3.xy * _BumpMap_ST.xy + _BumpMap_ST.zw;
					o2.xy = v3.xy * _OcclusionMap_ST.xy + _OcclusionMap_ST.zw;
					o3.w = r0.x;
					r1.xyz = v1.yyy * transpose(unity_ObjectToWorld)[1].yzx;
					r1.xyz = transpose(unity_ObjectToWorld)[0].yzx * v1.xxx + r1.xyz;
					r1.xyz = transpose(unity_ObjectToWorld)[2].yzx * v1.zzz + r1.xyz;
					r0.x = dot(r1.xyz, r1.xyz);
					r0.x = rsqrt(r0.x);
					r1.xyz = r0.xxx * r1.xyz;
					o3.x = r1.z;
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
					o3.y = r3.x;
					o3.z = r2.x;
					o4.x = r1.x;
					o5.x = r1.y;
					o4.w = r0.y;
					o5.w = r0.z;
					o4.y = r3.y;
					o5.y = r3.z;
					o4.z = r2.y;
					o5.z = r2.w;
					o6.xyzw = (float4)0;
					r0.x = r2.y * r2.y;
					r0.x = r2.x * r2.x + -r0.x;
					r1.xyzw = r2.ywzx * r2.xyzw;
					r2.x = dot(unity_SHBr.xyzw, r1.xyzw);
					r2.y = dot(unity_SHBg.xyzw, r1.xyzw);
					r2.z = dot(unity_SHBb.xyzw, r1.xyzw);
					o7.xyz = unity_SHC.xyz * r0.xxx + r2.xyz;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xy;
					o.TEXCOORD2 = o3.xyzw;
					o.TEXCOORD3 = o4.xyzw;
					o.TEXCOORD4 = o5.xyzw;
					o.TEXCOORD6 = o6.xyzw;
					o.TEXCOORD7 = o7.xyz;
					return o;
			}
			#elif defined(LIGHTPROBE_SH) && defined(UNITY_HDR_ON) && defined(_ALPHATEST_ON) && defined(_SPECGLOSSMAP)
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
				float2 TEXCOORD1 : TEXCOORD1;
				float3 TEXCOORD2 : TEXCOORD2;
				float3 TEXCOORD3 : TEXCOORD3;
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
					float4 r0 = 0, r1 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r1.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					o4.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xyzw = r1.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[0].xyzw * r1.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[2].xyzw * r1.zzzz + r0.xyzw;
					o0.xyzw = transpose(unity_MatrixVP)[3].xyzw * r1.wwww + r0.xyzw;
					o1.xy = v3.xy * _TextureArray_ST.xy + _TextureArray_ST.zw;
					o1.zw = v3.xy * _SpecGlossMap_ST.xy + _SpecGlossMap_ST.zw;
					o2.xy = v3.xy * _OcclusionMap_ST.xy + _OcclusionMap_ST.zw;
					r0.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r0.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r0.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					o3.xyz = r0.xyz;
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
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xy;
					o.TEXCOORD2 = o3.xyz;
					o.TEXCOORD3 = o4.xyz;
					o.TEXCOORD5 = o5.xyzw;
					o.TEXCOORD6 = o6.xyz;
					return o;
			}
			#elif defined(LIGHTPROBE_SH) && defined(UNITY_HDR_ON) && defined(_EMISSION) && defined(_METALLICGLOSSMAP)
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
				float2 TEXCOORD1 : TEXCOORD1;
				float3 TEXCOORD2 : TEXCOORD2;
				float3 TEXCOORD3 : TEXCOORD3;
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
					float4 r0 = 0, r1 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r1.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					o4.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xyzw = r1.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[0].xyzw * r1.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[2].xyzw * r1.zzzz + r0.xyzw;
					o0.xyzw = transpose(unity_MatrixVP)[3].xyzw * r1.wwww + r0.xyzw;
					o1.xy = v3.xy * _TextureArray_ST.xy + _TextureArray_ST.zw;
					o1.zw = v3.xy * _MetallicGlossMap_ST.xy + _MetallicGlossMap_ST.zw;
					o2.xy = v3.xy * _OcclusionMap_ST.xy + _OcclusionMap_ST.zw;
					r0.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r0.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r0.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					o3.xyz = r0.xyz;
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
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xy;
					o.TEXCOORD2 = o3.xyz;
					o.TEXCOORD3 = o4.xyz;
					o.TEXCOORD5 = o5.xyzw;
					o.TEXCOORD6 = o6.xyz;
					return o;
			}
			#elif defined(LIGHTPROBE_SH) && defined(UNITY_HDR_ON) && defined(_EMISSION) && defined(_NORMALMAP)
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
				float2 TEXCOORD1 : TEXCOORD1;
				float4 TEXCOORD2 : TEXCOORD2;
				float4 TEXCOORD3 : TEXCOORD3;
				float4 TEXCOORD4 : TEXCOORD4;
				float4 TEXCOORD6 : TEXCOORD6;
				float3 TEXCOORD7 : TEXCOORD7;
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
					o1.xy = v3.xy * _TextureArray_ST.xy + _TextureArray_ST.zw;
					o1.zw = v3.xy * _BumpMap_ST.xy + _BumpMap_ST.zw;
					o2.xy = v3.xy * _OcclusionMap_ST.xy + _OcclusionMap_ST.zw;
					o3.w = r0.x;
					r1.xyz = v1.yyy * transpose(unity_ObjectToWorld)[1].yzx;
					r1.xyz = transpose(unity_ObjectToWorld)[0].yzx * v1.xxx + r1.xyz;
					r1.xyz = transpose(unity_ObjectToWorld)[2].yzx * v1.zzz + r1.xyz;
					r0.x = dot(r1.xyz, r1.xyz);
					r0.x = rsqrt(r0.x);
					r1.xyz = r0.xxx * r1.xyz;
					o3.x = r1.z;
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
					o3.y = r3.x;
					o3.z = r2.x;
					o4.x = r1.x;
					o5.x = r1.y;
					o4.w = r0.y;
					o5.w = r0.z;
					o4.y = r3.y;
					o5.y = r3.z;
					o4.z = r2.y;
					o5.z = r2.w;
					o6.xyzw = (float4)0;
					r0.x = r2.y * r2.y;
					r0.x = r2.x * r2.x + -r0.x;
					r1.xyzw = r2.ywzx * r2.xyzw;
					r2.x = dot(unity_SHBr.xyzw, r1.xyzw);
					r2.y = dot(unity_SHBg.xyzw, r1.xyzw);
					r2.z = dot(unity_SHBb.xyzw, r1.xyzw);
					o7.xyz = unity_SHC.xyz * r0.xxx + r2.xyz;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xy;
					o.TEXCOORD2 = o3.xyzw;
					o.TEXCOORD3 = o4.xyzw;
					o.TEXCOORD4 = o5.xyzw;
					o.TEXCOORD6 = o6.xyzw;
					o.TEXCOORD7 = o7.xyz;
					return o;
			}
			#elif defined(LIGHTPROBE_SH) && defined(UNITY_HDR_ON) && defined(_EMISSION) && defined(_SPECGLOSSMAP)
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
				float2 TEXCOORD1 : TEXCOORD1;
				float3 TEXCOORD2 : TEXCOORD2;
				float3 TEXCOORD3 : TEXCOORD3;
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
					float4 r0 = 0, r1 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r1.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					o4.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xyzw = r1.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[0].xyzw * r1.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[2].xyzw * r1.zzzz + r0.xyzw;
					o0.xyzw = transpose(unity_MatrixVP)[3].xyzw * r1.wwww + r0.xyzw;
					o1.xy = v3.xy * _TextureArray_ST.xy + _TextureArray_ST.zw;
					o1.zw = v3.xy * _SpecGlossMap_ST.xy + _SpecGlossMap_ST.zw;
					o2.xy = v3.xy * _OcclusionMap_ST.xy + _OcclusionMap_ST.zw;
					r0.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r0.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r0.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					o3.xyz = r0.xyz;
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
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xy;
					o.TEXCOORD2 = o3.xyz;
					o.TEXCOORD3 = o4.xyz;
					o.TEXCOORD5 = o5.xyzw;
					o.TEXCOORD6 = o6.xyz;
					return o;
			}
			#elif defined(LIGHTPROBE_SH) && defined(UNITY_HDR_ON) && defined(_METALLICGLOSSMAP) && defined(_NORMALMAP)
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
				float4 TEXCOORD4 : TEXCOORD4;
				float4 TEXCOORD6 : TEXCOORD6;
				float3 TEXCOORD7 : TEXCOORD7;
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
					o1.xy = v3.xy * _TextureArray_ST.xy + _TextureArray_ST.zw;
					o1.zw = v3.xy * _MetallicGlossMap_ST.xy + _MetallicGlossMap_ST.zw;
					o2.xy = v3.xy * _BumpMap_ST.xy + _BumpMap_ST.zw;
					o2.zw = v3.xy * _OcclusionMap_ST.xy + _OcclusionMap_ST.zw;
					o3.w = r0.x;
					r1.xyz = v1.yyy * transpose(unity_ObjectToWorld)[1].yzx;
					r1.xyz = transpose(unity_ObjectToWorld)[0].yzx * v1.xxx + r1.xyz;
					r1.xyz = transpose(unity_ObjectToWorld)[2].yzx * v1.zzz + r1.xyz;
					r0.x = dot(r1.xyz, r1.xyz);
					r0.x = rsqrt(r0.x);
					r1.xyz = r0.xxx * r1.xyz;
					o3.x = r1.z;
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
					o3.y = r3.x;
					o3.z = r2.x;
					o4.x = r1.x;
					o5.x = r1.y;
					o4.w = r0.y;
					o5.w = r0.z;
					o4.y = r3.y;
					o5.y = r3.z;
					o4.z = r2.y;
					o5.z = r2.w;
					o6.xyzw = (float4)0;
					r0.x = r2.y * r2.y;
					r0.x = r2.x * r2.x + -r0.x;
					r1.xyzw = r2.ywzx * r2.xyzw;
					r2.x = dot(unity_SHBr.xyzw, r1.xyzw);
					r2.y = dot(unity_SHBg.xyzw, r1.xyzw);
					r2.z = dot(unity_SHBb.xyzw, r1.xyzw);
					o7.xyz = unity_SHC.xyz * r0.xxx + r2.xyz;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xyzw;
					o.TEXCOORD2 = o3.xyzw;
					o.TEXCOORD3 = o4.xyzw;
					o.TEXCOORD4 = o5.xyzw;
					o.TEXCOORD6 = o6.xyzw;
					o.TEXCOORD7 = o7.xyz;
					return o;
			}
			#elif defined(LIGHTPROBE_SH) && defined(UNITY_HDR_ON) && defined(_METALLICGLOSSMAP) && defined(_SPECGLOSSMAP)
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
				float3 TEXCOORD2 : TEXCOORD2;
				float3 TEXCOORD3 : TEXCOORD3;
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
					float4 r0 = 0, r1 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r1.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					o4.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xyzw = r1.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[0].xyzw * r1.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[2].xyzw * r1.zzzz + r0.xyzw;
					o0.xyzw = transpose(unity_MatrixVP)[3].xyzw * r1.wwww + r0.xyzw;
					o1.xy = v3.xy * _TextureArray_ST.xy + _TextureArray_ST.zw;
					o1.zw = v3.xy * _SpecGlossMap_ST.xy + _SpecGlossMap_ST.zw;
					o2.xy = v3.xy * _MetallicGlossMap_ST.xy + _MetallicGlossMap_ST.zw;
					o2.zw = v3.xy * _OcclusionMap_ST.xy + _OcclusionMap_ST.zw;
					r0.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r0.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r0.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					o3.xyz = r0.xyz;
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
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xyzw;
					o.TEXCOORD2 = o3.xyz;
					o.TEXCOORD3 = o4.xyz;
					o.TEXCOORD5 = o5.xyzw;
					o.TEXCOORD6 = o6.xyz;
					return o;
			}
			#elif defined(LIGHTPROBE_SH) && defined(UNITY_HDR_ON) && defined(_NORMALMAP) && defined(_SPECGLOSSMAP)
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
				float4 TEXCOORD4 : TEXCOORD4;
				float4 TEXCOORD6 : TEXCOORD6;
				float3 TEXCOORD7 : TEXCOORD7;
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
					o1.xy = v3.xy * _TextureArray_ST.xy + _TextureArray_ST.zw;
					o1.zw = v3.xy * _SpecGlossMap_ST.xy + _SpecGlossMap_ST.zw;
					o2.xy = v3.xy * _BumpMap_ST.xy + _BumpMap_ST.zw;
					o2.zw = v3.xy * _OcclusionMap_ST.xy + _OcclusionMap_ST.zw;
					o3.w = r0.x;
					r1.xyz = v1.yyy * transpose(unity_ObjectToWorld)[1].yzx;
					r1.xyz = transpose(unity_ObjectToWorld)[0].yzx * v1.xxx + r1.xyz;
					r1.xyz = transpose(unity_ObjectToWorld)[2].yzx * v1.zzz + r1.xyz;
					r0.x = dot(r1.xyz, r1.xyz);
					r0.x = rsqrt(r0.x);
					r1.xyz = r0.xxx * r1.xyz;
					o3.x = r1.z;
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
					o3.y = r3.x;
					o3.z = r2.x;
					o4.x = r1.x;
					o5.x = r1.y;
					o4.w = r0.y;
					o5.w = r0.z;
					o4.y = r3.y;
					o5.y = r3.z;
					o4.z = r2.y;
					o5.z = r2.w;
					o6.xyzw = (float4)0;
					r0.x = r2.y * r2.y;
					r0.x = r2.x * r2.x + -r0.x;
					r1.xyzw = r2.ywzx * r2.xyzw;
					r2.x = dot(unity_SHBr.xyzw, r1.xyzw);
					r2.y = dot(unity_SHBg.xyzw, r1.xyzw);
					r2.z = dot(unity_SHBb.xyzw, r1.xyzw);
					o7.xyz = unity_SHC.xyz * r0.xxx + r2.xyz;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xyzw;
					o.TEXCOORD2 = o3.xyzw;
					o.TEXCOORD3 = o4.xyzw;
					o.TEXCOORD4 = o5.xyzw;
					o.TEXCOORD6 = o6.xyzw;
					o.TEXCOORD7 = o7.xyz;
					return o;
			}
			#elif defined(LIGHTPROBE_SH) && defined(_ALPHATEST_ON) && defined(_EMISSION) && defined(_METALLICGLOSSMAP)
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
				float2 TEXCOORD1 : TEXCOORD1;
				float3 TEXCOORD2 : TEXCOORD2;
				float3 TEXCOORD3 : TEXCOORD3;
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
					float4 r0 = 0, r1 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r1.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					o4.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xyzw = r1.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[0].xyzw * r1.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[2].xyzw * r1.zzzz + r0.xyzw;
					o0.xyzw = transpose(unity_MatrixVP)[3].xyzw * r1.wwww + r0.xyzw;
					o1.xy = v3.xy * _TextureArray_ST.xy + _TextureArray_ST.zw;
					o1.zw = v3.xy * _MetallicGlossMap_ST.xy + _MetallicGlossMap_ST.zw;
					o2.xy = v3.xy * _OcclusionMap_ST.xy + _OcclusionMap_ST.zw;
					r0.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r0.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r0.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					o3.xyz = r0.xyz;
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
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xy;
					o.TEXCOORD2 = o3.xyz;
					o.TEXCOORD3 = o4.xyz;
					o.TEXCOORD5 = o5.xyzw;
					o.TEXCOORD6 = o6.xyz;
					return o;
			}
			#elif defined(LIGHTPROBE_SH) && defined(_ALPHATEST_ON) && defined(_EMISSION) && defined(_NORMALMAP)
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
				float2 TEXCOORD1 : TEXCOORD1;
				float4 TEXCOORD2 : TEXCOORD2;
				float4 TEXCOORD3 : TEXCOORD3;
				float4 TEXCOORD4 : TEXCOORD4;
				float4 TEXCOORD6 : TEXCOORD6;
				float3 TEXCOORD7 : TEXCOORD7;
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
					o1.xy = v3.xy * _TextureArray_ST.xy + _TextureArray_ST.zw;
					o1.zw = v3.xy * _BumpMap_ST.xy + _BumpMap_ST.zw;
					o2.xy = v3.xy * _OcclusionMap_ST.xy + _OcclusionMap_ST.zw;
					o3.w = r0.x;
					r1.xyz = v1.yyy * transpose(unity_ObjectToWorld)[1].yzx;
					r1.xyz = transpose(unity_ObjectToWorld)[0].yzx * v1.xxx + r1.xyz;
					r1.xyz = transpose(unity_ObjectToWorld)[2].yzx * v1.zzz + r1.xyz;
					r0.x = dot(r1.xyz, r1.xyz);
					r0.x = rsqrt(r0.x);
					r1.xyz = r0.xxx * r1.xyz;
					o3.x = r1.z;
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
					o3.y = r3.x;
					o3.z = r2.x;
					o4.x = r1.x;
					o5.x = r1.y;
					o4.w = r0.y;
					o5.w = r0.z;
					o4.y = r3.y;
					o5.y = r3.z;
					o4.z = r2.y;
					o5.z = r2.w;
					o6.xyzw = (float4)0;
					r0.x = r2.y * r2.y;
					r0.x = r2.x * r2.x + -r0.x;
					r1.xyzw = r2.ywzx * r2.xyzw;
					r2.x = dot(unity_SHBr.xyzw, r1.xyzw);
					r2.y = dot(unity_SHBg.xyzw, r1.xyzw);
					r2.z = dot(unity_SHBb.xyzw, r1.xyzw);
					o7.xyz = unity_SHC.xyz * r0.xxx + r2.xyz;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xy;
					o.TEXCOORD2 = o3.xyzw;
					o.TEXCOORD3 = o4.xyzw;
					o.TEXCOORD4 = o5.xyzw;
					o.TEXCOORD6 = o6.xyzw;
					o.TEXCOORD7 = o7.xyz;
					return o;
			}
			#elif defined(LIGHTPROBE_SH) && defined(_ALPHATEST_ON) && defined(_EMISSION) && defined(_SPECGLOSSMAP)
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
				float2 TEXCOORD1 : TEXCOORD1;
				float3 TEXCOORD2 : TEXCOORD2;
				float3 TEXCOORD3 : TEXCOORD3;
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
					float4 r0 = 0, r1 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r1.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					o4.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xyzw = r1.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[0].xyzw * r1.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[2].xyzw * r1.zzzz + r0.xyzw;
					o0.xyzw = transpose(unity_MatrixVP)[3].xyzw * r1.wwww + r0.xyzw;
					o1.xy = v3.xy * _TextureArray_ST.xy + _TextureArray_ST.zw;
					o1.zw = v3.xy * _SpecGlossMap_ST.xy + _SpecGlossMap_ST.zw;
					o2.xy = v3.xy * _OcclusionMap_ST.xy + _OcclusionMap_ST.zw;
					r0.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r0.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r0.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					o3.xyz = r0.xyz;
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
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xy;
					o.TEXCOORD2 = o3.xyz;
					o.TEXCOORD3 = o4.xyz;
					o.TEXCOORD5 = o5.xyzw;
					o.TEXCOORD6 = o6.xyz;
					return o;
			}
			#elif defined(LIGHTPROBE_SH) && defined(_ALPHATEST_ON) && defined(_METALLICGLOSSMAP) && defined(_NORMALMAP)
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
				float4 TEXCOORD4 : TEXCOORD4;
				float4 TEXCOORD6 : TEXCOORD6;
				float3 TEXCOORD7 : TEXCOORD7;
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
					o1.xy = v3.xy * _TextureArray_ST.xy + _TextureArray_ST.zw;
					o1.zw = v3.xy * _MetallicGlossMap_ST.xy + _MetallicGlossMap_ST.zw;
					o2.xy = v3.xy * _BumpMap_ST.xy + _BumpMap_ST.zw;
					o2.zw = v3.xy * _OcclusionMap_ST.xy + _OcclusionMap_ST.zw;
					o3.w = r0.x;
					r1.xyz = v1.yyy * transpose(unity_ObjectToWorld)[1].yzx;
					r1.xyz = transpose(unity_ObjectToWorld)[0].yzx * v1.xxx + r1.xyz;
					r1.xyz = transpose(unity_ObjectToWorld)[2].yzx * v1.zzz + r1.xyz;
					r0.x = dot(r1.xyz, r1.xyz);
					r0.x = rsqrt(r0.x);
					r1.xyz = r0.xxx * r1.xyz;
					o3.x = r1.z;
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
					o3.y = r3.x;
					o3.z = r2.x;
					o4.x = r1.x;
					o5.x = r1.y;
					o4.w = r0.y;
					o5.w = r0.z;
					o4.y = r3.y;
					o5.y = r3.z;
					o4.z = r2.y;
					o5.z = r2.w;
					o6.xyzw = (float4)0;
					r0.x = r2.y * r2.y;
					r0.x = r2.x * r2.x + -r0.x;
					r1.xyzw = r2.ywzx * r2.xyzw;
					r2.x = dot(unity_SHBr.xyzw, r1.xyzw);
					r2.y = dot(unity_SHBg.xyzw, r1.xyzw);
					r2.z = dot(unity_SHBb.xyzw, r1.xyzw);
					o7.xyz = unity_SHC.xyz * r0.xxx + r2.xyz;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xyzw;
					o.TEXCOORD2 = o3.xyzw;
					o.TEXCOORD3 = o4.xyzw;
					o.TEXCOORD4 = o5.xyzw;
					o.TEXCOORD6 = o6.xyzw;
					o.TEXCOORD7 = o7.xyz;
					return o;
			}
			#elif defined(LIGHTPROBE_SH) && defined(_ALPHATEST_ON) && defined(_METALLICGLOSSMAP) && defined(_SPECGLOSSMAP)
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
				float3 TEXCOORD2 : TEXCOORD2;
				float3 TEXCOORD3 : TEXCOORD3;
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
					float4 r0 = 0, r1 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r1.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					o4.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xyzw = r1.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[0].xyzw * r1.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[2].xyzw * r1.zzzz + r0.xyzw;
					o0.xyzw = transpose(unity_MatrixVP)[3].xyzw * r1.wwww + r0.xyzw;
					o1.xy = v3.xy * _TextureArray_ST.xy + _TextureArray_ST.zw;
					o1.zw = v3.xy * _SpecGlossMap_ST.xy + _SpecGlossMap_ST.zw;
					o2.xy = v3.xy * _MetallicGlossMap_ST.xy + _MetallicGlossMap_ST.zw;
					o2.zw = v3.xy * _OcclusionMap_ST.xy + _OcclusionMap_ST.zw;
					r0.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r0.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r0.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					o3.xyz = r0.xyz;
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
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xyzw;
					o.TEXCOORD2 = o3.xyz;
					o.TEXCOORD3 = o4.xyz;
					o.TEXCOORD5 = o5.xyzw;
					o.TEXCOORD6 = o6.xyz;
					return o;
			}
			#elif defined(LIGHTPROBE_SH) && defined(_ALPHATEST_ON) && defined(_NORMALMAP) && defined(_SPECGLOSSMAP)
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
				float4 TEXCOORD4 : TEXCOORD4;
				float4 TEXCOORD6 : TEXCOORD6;
				float3 TEXCOORD7 : TEXCOORD7;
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
					o1.xy = v3.xy * _TextureArray_ST.xy + _TextureArray_ST.zw;
					o1.zw = v3.xy * _SpecGlossMap_ST.xy + _SpecGlossMap_ST.zw;
					o2.xy = v3.xy * _BumpMap_ST.xy + _BumpMap_ST.zw;
					o2.zw = v3.xy * _OcclusionMap_ST.xy + _OcclusionMap_ST.zw;
					o3.w = r0.x;
					r1.xyz = v1.yyy * transpose(unity_ObjectToWorld)[1].yzx;
					r1.xyz = transpose(unity_ObjectToWorld)[0].yzx * v1.xxx + r1.xyz;
					r1.xyz = transpose(unity_ObjectToWorld)[2].yzx * v1.zzz + r1.xyz;
					r0.x = dot(r1.xyz, r1.xyz);
					r0.x = rsqrt(r0.x);
					r1.xyz = r0.xxx * r1.xyz;
					o3.x = r1.z;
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
					o3.y = r3.x;
					o3.z = r2.x;
					o4.x = r1.x;
					o5.x = r1.y;
					o4.w = r0.y;
					o5.w = r0.z;
					o4.y = r3.y;
					o5.y = r3.z;
					o4.z = r2.y;
					o5.z = r2.w;
					o6.xyzw = (float4)0;
					r0.x = r2.y * r2.y;
					r0.x = r2.x * r2.x + -r0.x;
					r1.xyzw = r2.ywzx * r2.xyzw;
					r2.x = dot(unity_SHBr.xyzw, r1.xyzw);
					r2.y = dot(unity_SHBg.xyzw, r1.xyzw);
					r2.z = dot(unity_SHBb.xyzw, r1.xyzw);
					o7.xyz = unity_SHC.xyz * r0.xxx + r2.xyz;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xyzw;
					o.TEXCOORD2 = o3.xyzw;
					o.TEXCOORD3 = o4.xyzw;
					o.TEXCOORD4 = o5.xyzw;
					o.TEXCOORD6 = o6.xyzw;
					o.TEXCOORD7 = o7.xyz;
					return o;
			}
			#elif defined(LIGHTPROBE_SH) && defined(_EMISSION) && defined(_METALLICGLOSSMAP) && defined(_NORMALMAP)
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
				float4 TEXCOORD4 : TEXCOORD4;
				float4 TEXCOORD6 : TEXCOORD6;
				float3 TEXCOORD7 : TEXCOORD7;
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
					o1.xy = v3.xy * _TextureArray_ST.xy + _TextureArray_ST.zw;
					o1.zw = v3.xy * _MetallicGlossMap_ST.xy + _MetallicGlossMap_ST.zw;
					o2.xy = v3.xy * _BumpMap_ST.xy + _BumpMap_ST.zw;
					o2.zw = v3.xy * _OcclusionMap_ST.xy + _OcclusionMap_ST.zw;
					o3.w = r0.x;
					r1.xyz = v1.yyy * transpose(unity_ObjectToWorld)[1].yzx;
					r1.xyz = transpose(unity_ObjectToWorld)[0].yzx * v1.xxx + r1.xyz;
					r1.xyz = transpose(unity_ObjectToWorld)[2].yzx * v1.zzz + r1.xyz;
					r0.x = dot(r1.xyz, r1.xyz);
					r0.x = rsqrt(r0.x);
					r1.xyz = r0.xxx * r1.xyz;
					o3.x = r1.z;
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
					o3.y = r3.x;
					o3.z = r2.x;
					o4.x = r1.x;
					o5.x = r1.y;
					o4.w = r0.y;
					o5.w = r0.z;
					o4.y = r3.y;
					o5.y = r3.z;
					o4.z = r2.y;
					o5.z = r2.w;
					o6.xyzw = (float4)0;
					r0.x = r2.y * r2.y;
					r0.x = r2.x * r2.x + -r0.x;
					r1.xyzw = r2.ywzx * r2.xyzw;
					r2.x = dot(unity_SHBr.xyzw, r1.xyzw);
					r2.y = dot(unity_SHBg.xyzw, r1.xyzw);
					r2.z = dot(unity_SHBb.xyzw, r1.xyzw);
					o7.xyz = unity_SHC.xyz * r0.xxx + r2.xyz;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xyzw;
					o.TEXCOORD2 = o3.xyzw;
					o.TEXCOORD3 = o4.xyzw;
					o.TEXCOORD4 = o5.xyzw;
					o.TEXCOORD6 = o6.xyzw;
					o.TEXCOORD7 = o7.xyz;
					return o;
			}
			#elif defined(LIGHTPROBE_SH) && defined(_EMISSION) && defined(_METALLICGLOSSMAP) && defined(_SPECGLOSSMAP)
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
				float3 TEXCOORD2 : TEXCOORD2;
				float3 TEXCOORD3 : TEXCOORD3;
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
					float4 r0 = 0, r1 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r1.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					o4.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xyzw = r1.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[0].xyzw * r1.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[2].xyzw * r1.zzzz + r0.xyzw;
					o0.xyzw = transpose(unity_MatrixVP)[3].xyzw * r1.wwww + r0.xyzw;
					o1.xy = v3.xy * _TextureArray_ST.xy + _TextureArray_ST.zw;
					o1.zw = v3.xy * _SpecGlossMap_ST.xy + _SpecGlossMap_ST.zw;
					o2.xy = v3.xy * _MetallicGlossMap_ST.xy + _MetallicGlossMap_ST.zw;
					o2.zw = v3.xy * _OcclusionMap_ST.xy + _OcclusionMap_ST.zw;
					r0.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r0.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r0.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					o3.xyz = r0.xyz;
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
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xyzw;
					o.TEXCOORD2 = o3.xyz;
					o.TEXCOORD3 = o4.xyz;
					o.TEXCOORD5 = o5.xyzw;
					o.TEXCOORD6 = o6.xyz;
					return o;
			}
			#elif defined(LIGHTPROBE_SH) && defined(_EMISSION) && defined(_NORMALMAP) && defined(_SPECGLOSSMAP)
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
				float4 TEXCOORD4 : TEXCOORD4;
				float4 TEXCOORD6 : TEXCOORD6;
				float3 TEXCOORD7 : TEXCOORD7;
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
					o1.xy = v3.xy * _TextureArray_ST.xy + _TextureArray_ST.zw;
					o1.zw = v3.xy * _SpecGlossMap_ST.xy + _SpecGlossMap_ST.zw;
					o2.xy = v3.xy * _BumpMap_ST.xy + _BumpMap_ST.zw;
					o2.zw = v3.xy * _OcclusionMap_ST.xy + _OcclusionMap_ST.zw;
					o3.w = r0.x;
					r1.xyz = v1.yyy * transpose(unity_ObjectToWorld)[1].yzx;
					r1.xyz = transpose(unity_ObjectToWorld)[0].yzx * v1.xxx + r1.xyz;
					r1.xyz = transpose(unity_ObjectToWorld)[2].yzx * v1.zzz + r1.xyz;
					r0.x = dot(r1.xyz, r1.xyz);
					r0.x = rsqrt(r0.x);
					r1.xyz = r0.xxx * r1.xyz;
					o3.x = r1.z;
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
					o3.y = r3.x;
					o3.z = r2.x;
					o4.x = r1.x;
					o5.x = r1.y;
					o4.w = r0.y;
					o5.w = r0.z;
					o4.y = r3.y;
					o5.y = r3.z;
					o4.z = r2.y;
					o5.z = r2.w;
					o6.xyzw = (float4)0;
					r0.x = r2.y * r2.y;
					r0.x = r2.x * r2.x + -r0.x;
					r1.xyzw = r2.ywzx * r2.xyzw;
					r2.x = dot(unity_SHBr.xyzw, r1.xyzw);
					r2.y = dot(unity_SHBg.xyzw, r1.xyzw);
					r2.z = dot(unity_SHBb.xyzw, r1.xyzw);
					o7.xyz = unity_SHC.xyz * r0.xxx + r2.xyz;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xyzw;
					o.TEXCOORD2 = o3.xyzw;
					o.TEXCOORD3 = o4.xyzw;
					o.TEXCOORD4 = o5.xyzw;
					o.TEXCOORD6 = o6.xyzw;
					o.TEXCOORD7 = o7.xyz;
					return o;
			}
			#elif defined(LIGHTPROBE_SH) && defined(_METALLICGLOSSMAP) && defined(_NORMALMAP) && defined(_SPECGLOSSMAP)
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
				float2 TEXCOORD2 : TEXCOORD2;
				float4 TEXCOORD3 : TEXCOORD3;
				float4 TEXCOORD4 : TEXCOORD4;
				float4 TEXCOORD5 : TEXCOORD5;
				float4 TEXCOORD7 : TEXCOORD7;
				float3 TEXCOORD8 : TEXCOORD8;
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
					float4 o8 = 0;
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
					o1.xy = v3.xy * _TextureArray_ST.xy + _TextureArray_ST.zw;
					o1.zw = v3.xy * _SpecGlossMap_ST.xy + _SpecGlossMap_ST.zw;
					o2.xy = v3.xy * _MetallicGlossMap_ST.xy + _MetallicGlossMap_ST.zw;
					o2.zw = v3.xy * _BumpMap_ST.xy + _BumpMap_ST.zw;
					o3.xy = v3.xy * _OcclusionMap_ST.xy + _OcclusionMap_ST.zw;
					o4.w = r0.x;
					r1.xyz = v1.yyy * transpose(unity_ObjectToWorld)[1].yzx;
					r1.xyz = transpose(unity_ObjectToWorld)[0].yzx * v1.xxx + r1.xyz;
					r1.xyz = transpose(unity_ObjectToWorld)[2].yzx * v1.zzz + r1.xyz;
					r0.x = dot(r1.xyz, r1.xyz);
					r0.x = rsqrt(r0.x);
					r1.xyz = r0.xxx * r1.xyz;
					o4.x = r1.z;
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
					o4.y = r3.x;
					o4.z = r2.x;
					o5.x = r1.x;
					o6.x = r1.y;
					o5.w = r0.y;
					o6.w = r0.z;
					o5.y = r3.y;
					o6.y = r3.z;
					o5.z = r2.y;
					o6.z = r2.w;
					o7.xyzw = (float4)0;
					r0.x = r2.y * r2.y;
					r0.x = r2.x * r2.x + -r0.x;
					r1.xyzw = r2.ywzx * r2.xyzw;
					r2.x = dot(unity_SHBr.xyzw, r1.xyzw);
					r2.y = dot(unity_SHBg.xyzw, r1.xyzw);
					r2.z = dot(unity_SHBb.xyzw, r1.xyzw);
					o8.xyz = unity_SHC.xyz * r0.xxx + r2.xyz;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xyzw;
					o.TEXCOORD2 = o3.xy;
					o.TEXCOORD3 = o4.xyzw;
					o.TEXCOORD4 = o5.xyzw;
					o.TEXCOORD5 = o6.xyzw;
					o.TEXCOORD7 = o7.xyzw;
					o.TEXCOORD8 = o8.xyz;
					return o;
			}
			#elif defined(UNITY_HDR_ON) && defined(_ALPHATEST_ON) && defined(_EMISSION) && defined(_METALLICGLOSSMAP)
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
				float2 TEXCOORD1 : TEXCOORD1;
				float3 TEXCOORD2 : TEXCOORD2;
				float3 TEXCOORD3 : TEXCOORD3;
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
					float4 r0 = 0, r1 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r1.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					o4.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xyzw = r1.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[0].xyzw * r1.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[2].xyzw * r1.zzzz + r0.xyzw;
					o0.xyzw = transpose(unity_MatrixVP)[3].xyzw * r1.wwww + r0.xyzw;
					o1.xy = v3.xy * _TextureArray_ST.xy + _TextureArray_ST.zw;
					o1.zw = v3.xy * _MetallicGlossMap_ST.xy + _MetallicGlossMap_ST.zw;
					o2.xy = v3.xy * _OcclusionMap_ST.xy + _OcclusionMap_ST.zw;
					r0.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r0.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r0.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					o3.xyz = r0.www * r0.xyz;
					o5.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xy;
					o.TEXCOORD2 = o3.xyz;
					o.TEXCOORD3 = o4.xyz;
					o.TEXCOORD5 = o5.xyzw;
					return o;
			}
			#elif defined(UNITY_HDR_ON) && defined(_ALPHATEST_ON) && defined(_EMISSION) && defined(_NORMALMAP)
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
				float2 TEXCOORD1 : TEXCOORD1;
				float4 TEXCOORD2 : TEXCOORD2;
				float4 TEXCOORD3 : TEXCOORD3;
				float4 TEXCOORD4 : TEXCOORD4;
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
					o1.xy = v3.xy * _TextureArray_ST.xy + _TextureArray_ST.zw;
					o1.zw = v3.xy * _BumpMap_ST.xy + _BumpMap_ST.zw;
					o2.xy = v3.xy * _OcclusionMap_ST.xy + _OcclusionMap_ST.zw;
					o3.w = r0.x;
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
					o3.y = r3.x;
					o3.x = r2.z;
					o3.z = r1.y;
					o4.x = r2.x;
					o5.x = r2.y;
					o4.z = r1.z;
					o5.z = r1.x;
					o4.w = r0.y;
					o5.w = r0.z;
					o4.y = r3.y;
					o5.y = r3.z;
					o6.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xy;
					o.TEXCOORD2 = o3.xyzw;
					o.TEXCOORD3 = o4.xyzw;
					o.TEXCOORD4 = o5.xyzw;
					o.TEXCOORD6 = o6.xyzw;
					return o;
			}
			#elif defined(UNITY_HDR_ON) && defined(_ALPHATEST_ON) && defined(_EMISSION) && defined(_SPECGLOSSMAP)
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
				float2 TEXCOORD1 : TEXCOORD1;
				float3 TEXCOORD2 : TEXCOORD2;
				float3 TEXCOORD3 : TEXCOORD3;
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
					float4 r0 = 0, r1 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r1.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					o4.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xyzw = r1.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[0].xyzw * r1.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[2].xyzw * r1.zzzz + r0.xyzw;
					o0.xyzw = transpose(unity_MatrixVP)[3].xyzw * r1.wwww + r0.xyzw;
					o1.xy = v3.xy * _TextureArray_ST.xy + _TextureArray_ST.zw;
					o1.zw = v3.xy * _SpecGlossMap_ST.xy + _SpecGlossMap_ST.zw;
					o2.xy = v3.xy * _OcclusionMap_ST.xy + _OcclusionMap_ST.zw;
					r0.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r0.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r0.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					o3.xyz = r0.www * r0.xyz;
					o5.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xy;
					o.TEXCOORD2 = o3.xyz;
					o.TEXCOORD3 = o4.xyz;
					o.TEXCOORD5 = o5.xyzw;
					return o;
			}
			#elif defined(UNITY_HDR_ON) && defined(_ALPHATEST_ON) && defined(_METALLICGLOSSMAP) && defined(_NORMALMAP)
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
				float4 TEXCOORD4 : TEXCOORD4;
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
					o1.xy = v3.xy * _TextureArray_ST.xy + _TextureArray_ST.zw;
					o1.zw = v3.xy * _MetallicGlossMap_ST.xy + _MetallicGlossMap_ST.zw;
					o2.xy = v3.xy * _BumpMap_ST.xy + _BumpMap_ST.zw;
					o2.zw = v3.xy * _OcclusionMap_ST.xy + _OcclusionMap_ST.zw;
					o3.w = r0.x;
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
					o3.y = r3.x;
					o3.x = r2.z;
					o3.z = r1.y;
					o4.x = r2.x;
					o5.x = r2.y;
					o4.z = r1.z;
					o5.z = r1.x;
					o4.w = r0.y;
					o5.w = r0.z;
					o4.y = r3.y;
					o5.y = r3.z;
					o6.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xyzw;
					o.TEXCOORD2 = o3.xyzw;
					o.TEXCOORD3 = o4.xyzw;
					o.TEXCOORD4 = o5.xyzw;
					o.TEXCOORD6 = o6.xyzw;
					return o;
			}
			#elif defined(UNITY_HDR_ON) && defined(_ALPHATEST_ON) && defined(_METALLICGLOSSMAP) && defined(_SPECGLOSSMAP)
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
				float3 TEXCOORD2 : TEXCOORD2;
				float3 TEXCOORD3 : TEXCOORD3;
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
					float4 r0 = 0, r1 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r1.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					o4.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xyzw = r1.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[0].xyzw * r1.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[2].xyzw * r1.zzzz + r0.xyzw;
					o0.xyzw = transpose(unity_MatrixVP)[3].xyzw * r1.wwww + r0.xyzw;
					o1.xy = v3.xy * _TextureArray_ST.xy + _TextureArray_ST.zw;
					o1.zw = v3.xy * _SpecGlossMap_ST.xy + _SpecGlossMap_ST.zw;
					o2.xy = v3.xy * _MetallicGlossMap_ST.xy + _MetallicGlossMap_ST.zw;
					o2.zw = v3.xy * _OcclusionMap_ST.xy + _OcclusionMap_ST.zw;
					r0.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r0.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r0.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					o3.xyz = r0.www * r0.xyz;
					o5.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xyzw;
					o.TEXCOORD2 = o3.xyz;
					o.TEXCOORD3 = o4.xyz;
					o.TEXCOORD5 = o5.xyzw;
					return o;
			}
			#elif defined(UNITY_HDR_ON) && defined(_ALPHATEST_ON) && defined(_NORMALMAP) && defined(_SPECGLOSSMAP)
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
				float4 TEXCOORD4 : TEXCOORD4;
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
					o1.xy = v3.xy * _TextureArray_ST.xy + _TextureArray_ST.zw;
					o1.zw = v3.xy * _SpecGlossMap_ST.xy + _SpecGlossMap_ST.zw;
					o2.xy = v3.xy * _BumpMap_ST.xy + _BumpMap_ST.zw;
					o2.zw = v3.xy * _OcclusionMap_ST.xy + _OcclusionMap_ST.zw;
					o3.w = r0.x;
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
					o3.y = r3.x;
					o3.x = r2.z;
					o3.z = r1.y;
					o4.x = r2.x;
					o5.x = r2.y;
					o4.z = r1.z;
					o5.z = r1.x;
					o4.w = r0.y;
					o5.w = r0.z;
					o4.y = r3.y;
					o5.y = r3.z;
					o6.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xyzw;
					o.TEXCOORD2 = o3.xyzw;
					o.TEXCOORD3 = o4.xyzw;
					o.TEXCOORD4 = o5.xyzw;
					o.TEXCOORD6 = o6.xyzw;
					return o;
			}
			#elif defined(UNITY_HDR_ON) && defined(_EMISSION) && defined(_METALLICGLOSSMAP) && defined(_NORMALMAP)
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
				float4 TEXCOORD4 : TEXCOORD4;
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
					o1.xy = v3.xy * _TextureArray_ST.xy + _TextureArray_ST.zw;
					o1.zw = v3.xy * _MetallicGlossMap_ST.xy + _MetallicGlossMap_ST.zw;
					o2.xy = v3.xy * _BumpMap_ST.xy + _BumpMap_ST.zw;
					o2.zw = v3.xy * _OcclusionMap_ST.xy + _OcclusionMap_ST.zw;
					o3.w = r0.x;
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
					o3.y = r3.x;
					o3.x = r2.z;
					o3.z = r1.y;
					o4.x = r2.x;
					o5.x = r2.y;
					o4.z = r1.z;
					o5.z = r1.x;
					o4.w = r0.y;
					o5.w = r0.z;
					o4.y = r3.y;
					o5.y = r3.z;
					o6.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xyzw;
					o.TEXCOORD2 = o3.xyzw;
					o.TEXCOORD3 = o4.xyzw;
					o.TEXCOORD4 = o5.xyzw;
					o.TEXCOORD6 = o6.xyzw;
					return o;
			}
			#elif defined(UNITY_HDR_ON) && defined(_EMISSION) && defined(_METALLICGLOSSMAP) && defined(_SPECGLOSSMAP)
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
				float3 TEXCOORD2 : TEXCOORD2;
				float3 TEXCOORD3 : TEXCOORD3;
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
					float4 r0 = 0, r1 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r1.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					o4.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xyzw = r1.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[0].xyzw * r1.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[2].xyzw * r1.zzzz + r0.xyzw;
					o0.xyzw = transpose(unity_MatrixVP)[3].xyzw * r1.wwww + r0.xyzw;
					o1.xy = v3.xy * _TextureArray_ST.xy + _TextureArray_ST.zw;
					o1.zw = v3.xy * _SpecGlossMap_ST.xy + _SpecGlossMap_ST.zw;
					o2.xy = v3.xy * _MetallicGlossMap_ST.xy + _MetallicGlossMap_ST.zw;
					o2.zw = v3.xy * _OcclusionMap_ST.xy + _OcclusionMap_ST.zw;
					r0.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r0.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r0.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					o3.xyz = r0.www * r0.xyz;
					o5.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xyzw;
					o.TEXCOORD2 = o3.xyz;
					o.TEXCOORD3 = o4.xyz;
					o.TEXCOORD5 = o5.xyzw;
					return o;
			}
			#elif defined(UNITY_HDR_ON) && defined(_EMISSION) && defined(_NORMALMAP) && defined(_SPECGLOSSMAP)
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
				float4 TEXCOORD4 : TEXCOORD4;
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
					o1.xy = v3.xy * _TextureArray_ST.xy + _TextureArray_ST.zw;
					o1.zw = v3.xy * _SpecGlossMap_ST.xy + _SpecGlossMap_ST.zw;
					o2.xy = v3.xy * _BumpMap_ST.xy + _BumpMap_ST.zw;
					o2.zw = v3.xy * _OcclusionMap_ST.xy + _OcclusionMap_ST.zw;
					o3.w = r0.x;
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
					o3.y = r3.x;
					o3.x = r2.z;
					o3.z = r1.y;
					o4.x = r2.x;
					o5.x = r2.y;
					o4.z = r1.z;
					o5.z = r1.x;
					o4.w = r0.y;
					o5.w = r0.z;
					o4.y = r3.y;
					o5.y = r3.z;
					o6.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xyzw;
					o.TEXCOORD2 = o3.xyzw;
					o.TEXCOORD3 = o4.xyzw;
					o.TEXCOORD4 = o5.xyzw;
					o.TEXCOORD6 = o6.xyzw;
					return o;
			}
			#elif defined(UNITY_HDR_ON) && defined(_METALLICGLOSSMAP) && defined(_NORMALMAP) && defined(_SPECGLOSSMAP)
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
				float2 TEXCOORD2 : TEXCOORD2;
				float4 TEXCOORD3 : TEXCOORD3;
				float4 TEXCOORD4 : TEXCOORD4;
				float4 TEXCOORD5 : TEXCOORD5;
				float4 TEXCOORD7 : TEXCOORD7;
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
					o1.xy = v3.xy * _TextureArray_ST.xy + _TextureArray_ST.zw;
					o1.zw = v3.xy * _SpecGlossMap_ST.xy + _SpecGlossMap_ST.zw;
					o2.xy = v3.xy * _MetallicGlossMap_ST.xy + _MetallicGlossMap_ST.zw;
					o2.zw = v3.xy * _BumpMap_ST.xy + _BumpMap_ST.zw;
					o3.xy = v3.xy * _OcclusionMap_ST.xy + _OcclusionMap_ST.zw;
					o4.w = r0.x;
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
					o4.y = r3.x;
					o4.x = r2.z;
					o4.z = r1.y;
					o5.x = r2.x;
					o6.x = r2.y;
					o5.z = r1.z;
					o6.z = r1.x;
					o5.w = r0.y;
					o6.w = r0.z;
					o5.y = r3.y;
					o6.y = r3.z;
					o7.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xyzw;
					o.TEXCOORD2 = o3.xy;
					o.TEXCOORD3 = o4.xyzw;
					o.TEXCOORD4 = o5.xyzw;
					o.TEXCOORD5 = o6.xyzw;
					o.TEXCOORD7 = o7.xyzw;
					return o;
			}
			#elif defined(_ALPHATEST_ON) && defined(_EMISSION) && defined(_METALLICGLOSSMAP) && defined(_NORMALMAP)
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
				float4 TEXCOORD4 : TEXCOORD4;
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
					o1.xy = v3.xy * _TextureArray_ST.xy + _TextureArray_ST.zw;
					o1.zw = v3.xy * _MetallicGlossMap_ST.xy + _MetallicGlossMap_ST.zw;
					o2.xy = v3.xy * _BumpMap_ST.xy + _BumpMap_ST.zw;
					o2.zw = v3.xy * _OcclusionMap_ST.xy + _OcclusionMap_ST.zw;
					o3.w = r0.x;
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
					o3.y = r3.x;
					o3.x = r2.z;
					o3.z = r1.y;
					o4.x = r2.x;
					o5.x = r2.y;
					o4.z = r1.z;
					o5.z = r1.x;
					o4.w = r0.y;
					o5.w = r0.z;
					o4.y = r3.y;
					o5.y = r3.z;
					o6.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xyzw;
					o.TEXCOORD2 = o3.xyzw;
					o.TEXCOORD3 = o4.xyzw;
					o.TEXCOORD4 = o5.xyzw;
					o.TEXCOORD6 = o6.xyzw;
					return o;
			}
			#elif defined(_ALPHATEST_ON) && defined(_EMISSION) && defined(_METALLICGLOSSMAP) && defined(_SPECGLOSSMAP)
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
				float3 TEXCOORD2 : TEXCOORD2;
				float3 TEXCOORD3 : TEXCOORD3;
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
					float4 r0 = 0, r1 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r1.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					o4.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xyzw = r1.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[0].xyzw * r1.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[2].xyzw * r1.zzzz + r0.xyzw;
					o0.xyzw = transpose(unity_MatrixVP)[3].xyzw * r1.wwww + r0.xyzw;
					o1.xy = v3.xy * _TextureArray_ST.xy + _TextureArray_ST.zw;
					o1.zw = v3.xy * _SpecGlossMap_ST.xy + _SpecGlossMap_ST.zw;
					o2.xy = v3.xy * _MetallicGlossMap_ST.xy + _MetallicGlossMap_ST.zw;
					o2.zw = v3.xy * _OcclusionMap_ST.xy + _OcclusionMap_ST.zw;
					r0.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r0.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r0.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					o3.xyz = r0.www * r0.xyz;
					o5.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xyzw;
					o.TEXCOORD2 = o3.xyz;
					o.TEXCOORD3 = o4.xyz;
					o.TEXCOORD5 = o5.xyzw;
					return o;
			}
			#elif defined(_ALPHATEST_ON) && defined(_EMISSION) && defined(_NORMALMAP) && defined(_SPECGLOSSMAP)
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
				float4 TEXCOORD4 : TEXCOORD4;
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
					o1.xy = v3.xy * _TextureArray_ST.xy + _TextureArray_ST.zw;
					o1.zw = v3.xy * _SpecGlossMap_ST.xy + _SpecGlossMap_ST.zw;
					o2.xy = v3.xy * _BumpMap_ST.xy + _BumpMap_ST.zw;
					o2.zw = v3.xy * _OcclusionMap_ST.xy + _OcclusionMap_ST.zw;
					o3.w = r0.x;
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
					o3.y = r3.x;
					o3.x = r2.z;
					o3.z = r1.y;
					o4.x = r2.x;
					o5.x = r2.y;
					o4.z = r1.z;
					o5.z = r1.x;
					o4.w = r0.y;
					o5.w = r0.z;
					o4.y = r3.y;
					o5.y = r3.z;
					o6.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xyzw;
					o.TEXCOORD2 = o3.xyzw;
					o.TEXCOORD3 = o4.xyzw;
					o.TEXCOORD4 = o5.xyzw;
					o.TEXCOORD6 = o6.xyzw;
					return o;
			}
			#elif defined(_ALPHATEST_ON) && defined(_METALLICGLOSSMAP) && defined(_NORMALMAP) && defined(_SPECGLOSSMAP)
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
				float2 TEXCOORD2 : TEXCOORD2;
				float4 TEXCOORD3 : TEXCOORD3;
				float4 TEXCOORD4 : TEXCOORD4;
				float4 TEXCOORD5 : TEXCOORD5;
				float4 TEXCOORD7 : TEXCOORD7;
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
					o1.xy = v3.xy * _TextureArray_ST.xy + _TextureArray_ST.zw;
					o1.zw = v3.xy * _SpecGlossMap_ST.xy + _SpecGlossMap_ST.zw;
					o2.xy = v3.xy * _MetallicGlossMap_ST.xy + _MetallicGlossMap_ST.zw;
					o2.zw = v3.xy * _BumpMap_ST.xy + _BumpMap_ST.zw;
					o3.xy = v3.xy * _OcclusionMap_ST.xy + _OcclusionMap_ST.zw;
					o4.w = r0.x;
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
					o4.y = r3.x;
					o4.x = r2.z;
					o4.z = r1.y;
					o5.x = r2.x;
					o6.x = r2.y;
					o5.z = r1.z;
					o6.z = r1.x;
					o5.w = r0.y;
					o6.w = r0.z;
					o5.y = r3.y;
					o6.y = r3.z;
					o7.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xyzw;
					o.TEXCOORD2 = o3.xy;
					o.TEXCOORD3 = o4.xyzw;
					o.TEXCOORD4 = o5.xyzw;
					o.TEXCOORD5 = o6.xyzw;
					o.TEXCOORD7 = o7.xyzw;
					return o;
			}
			#elif defined(_EMISSION) && defined(_METALLICGLOSSMAP) && defined(_NORMALMAP) && defined(_SPECGLOSSMAP)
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
				float2 TEXCOORD2 : TEXCOORD2;
				float4 TEXCOORD3 : TEXCOORD3;
				float4 TEXCOORD4 : TEXCOORD4;
				float4 TEXCOORD5 : TEXCOORD5;
				float4 TEXCOORD7 : TEXCOORD7;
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
					o1.xy = v3.xy * _TextureArray_ST.xy + _TextureArray_ST.zw;
					o1.zw = v3.xy * _SpecGlossMap_ST.xy + _SpecGlossMap_ST.zw;
					o2.xy = v3.xy * _MetallicGlossMap_ST.xy + _MetallicGlossMap_ST.zw;
					o2.zw = v3.xy * _BumpMap_ST.xy + _BumpMap_ST.zw;
					o3.xy = v3.xy * _OcclusionMap_ST.xy + _OcclusionMap_ST.zw;
					o4.w = r0.x;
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
					o4.y = r3.x;
					o4.x = r2.z;
					o4.z = r1.y;
					o5.x = r2.x;
					o6.x = r2.y;
					o5.z = r1.z;
					o6.z = r1.x;
					o5.w = r0.y;
					o6.w = r0.z;
					o5.y = r3.y;
					o6.y = r3.z;
					o7.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xyzw;
					o.TEXCOORD2 = o3.xy;
					o.TEXCOORD3 = o4.xyzw;
					o.TEXCOORD4 = o5.xyzw;
					o.TEXCOORD5 = o6.xyzw;
					o.TEXCOORD7 = o7.xyzw;
					return o;
			}
			#elif defined(LIGHTPROBE_SH) && defined(UNITY_HDR_ON) && defined(_ALPHATEST_ON)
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
					o1.xy = v3.xy * _TextureArray_ST.xy + _TextureArray_ST.zw;
					o1.zw = v3.xy * _OcclusionMap_ST.xy + _OcclusionMap_ST.zw;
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
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD2 = o3.xyz;
					o.TEXCOORD4 = o4.xyzw;
					o.TEXCOORD5 = o5.xyz;
					return o;
			}
			#elif defined(LIGHTPROBE_SH) && defined(UNITY_HDR_ON) && defined(_EMISSION)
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
					o1.xy = v3.xy * _TextureArray_ST.xy + _TextureArray_ST.zw;
					o1.zw = v3.xy * _OcclusionMap_ST.xy + _OcclusionMap_ST.zw;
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
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD2 = o3.xyz;
					o.TEXCOORD4 = o4.xyzw;
					o.TEXCOORD5 = o5.xyz;
					return o;
			}
			#elif defined(LIGHTPROBE_SH) && defined(UNITY_HDR_ON) && defined(_METALLICGLOSSMAP)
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
				float2 TEXCOORD1 : TEXCOORD1;
				float3 TEXCOORD2 : TEXCOORD2;
				float3 TEXCOORD3 : TEXCOORD3;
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
					float4 r0 = 0, r1 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r1.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					o4.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xyzw = r1.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[0].xyzw * r1.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[2].xyzw * r1.zzzz + r0.xyzw;
					o0.xyzw = transpose(unity_MatrixVP)[3].xyzw * r1.wwww + r0.xyzw;
					o1.xy = v3.xy * _TextureArray_ST.xy + _TextureArray_ST.zw;
					o1.zw = v3.xy * _MetallicGlossMap_ST.xy + _MetallicGlossMap_ST.zw;
					o2.xy = v3.xy * _OcclusionMap_ST.xy + _OcclusionMap_ST.zw;
					r0.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r0.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r0.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					o3.xyz = r0.xyz;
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
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xy;
					o.TEXCOORD2 = o3.xyz;
					o.TEXCOORD3 = o4.xyz;
					o.TEXCOORD5 = o5.xyzw;
					o.TEXCOORD6 = o6.xyz;
					return o;
			}
			#elif defined(LIGHTPROBE_SH) && defined(UNITY_HDR_ON) && defined(_NORMALMAP)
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
				float2 TEXCOORD1 : TEXCOORD1;
				float4 TEXCOORD2 : TEXCOORD2;
				float4 TEXCOORD3 : TEXCOORD3;
				float4 TEXCOORD4 : TEXCOORD4;
				float4 TEXCOORD6 : TEXCOORD6;
				float3 TEXCOORD7 : TEXCOORD7;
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
					o1.xy = v3.xy * _TextureArray_ST.xy + _TextureArray_ST.zw;
					o1.zw = v3.xy * _BumpMap_ST.xy + _BumpMap_ST.zw;
					o2.xy = v3.xy * _OcclusionMap_ST.xy + _OcclusionMap_ST.zw;
					o3.w = r0.x;
					r1.xyz = v1.yyy * transpose(unity_ObjectToWorld)[1].yzx;
					r1.xyz = transpose(unity_ObjectToWorld)[0].yzx * v1.xxx + r1.xyz;
					r1.xyz = transpose(unity_ObjectToWorld)[2].yzx * v1.zzz + r1.xyz;
					r0.x = dot(r1.xyz, r1.xyz);
					r0.x = rsqrt(r0.x);
					r1.xyz = r0.xxx * r1.xyz;
					o3.x = r1.z;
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
					o3.y = r3.x;
					o3.z = r2.x;
					o4.x = r1.x;
					o5.x = r1.y;
					o4.w = r0.y;
					o5.w = r0.z;
					o4.y = r3.y;
					o5.y = r3.z;
					o4.z = r2.y;
					o5.z = r2.w;
					o6.xyzw = (float4)0;
					r0.x = r2.y * r2.y;
					r0.x = r2.x * r2.x + -r0.x;
					r1.xyzw = r2.ywzx * r2.xyzw;
					r2.x = dot(unity_SHBr.xyzw, r1.xyzw);
					r2.y = dot(unity_SHBg.xyzw, r1.xyzw);
					r2.z = dot(unity_SHBb.xyzw, r1.xyzw);
					o7.xyz = unity_SHC.xyz * r0.xxx + r2.xyz;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xy;
					o.TEXCOORD2 = o3.xyzw;
					o.TEXCOORD3 = o4.xyzw;
					o.TEXCOORD4 = o5.xyzw;
					o.TEXCOORD6 = o6.xyzw;
					o.TEXCOORD7 = o7.xyz;
					return o;
			}
			#elif defined(LIGHTPROBE_SH) && defined(UNITY_HDR_ON) && defined(_SPECGLOSSMAP)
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
				float2 TEXCOORD1 : TEXCOORD1;
				float3 TEXCOORD2 : TEXCOORD2;
				float3 TEXCOORD3 : TEXCOORD3;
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
					float4 r0 = 0, r1 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r1.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					o4.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xyzw = r1.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[0].xyzw * r1.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[2].xyzw * r1.zzzz + r0.xyzw;
					o0.xyzw = transpose(unity_MatrixVP)[3].xyzw * r1.wwww + r0.xyzw;
					o1.xy = v3.xy * _TextureArray_ST.xy + _TextureArray_ST.zw;
					o1.zw = v3.xy * _SpecGlossMap_ST.xy + _SpecGlossMap_ST.zw;
					o2.xy = v3.xy * _OcclusionMap_ST.xy + _OcclusionMap_ST.zw;
					r0.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r0.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r0.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					o3.xyz = r0.xyz;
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
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xy;
					o.TEXCOORD2 = o3.xyz;
					o.TEXCOORD3 = o4.xyz;
					o.TEXCOORD5 = o5.xyzw;
					o.TEXCOORD6 = o6.xyz;
					return o;
			}
			#elif defined(LIGHTPROBE_SH) && defined(_ALPHATEST_ON) && defined(_EMISSION)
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
					o1.xy = v3.xy * _TextureArray_ST.xy + _TextureArray_ST.zw;
					o1.zw = v3.xy * _OcclusionMap_ST.xy + _OcclusionMap_ST.zw;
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
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD2 = o3.xyz;
					o.TEXCOORD4 = o4.xyzw;
					o.TEXCOORD5 = o5.xyz;
					return o;
			}
			#elif defined(LIGHTPROBE_SH) && defined(_ALPHATEST_ON) && defined(_METALLICGLOSSMAP)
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
				float2 TEXCOORD1 : TEXCOORD1;
				float3 TEXCOORD2 : TEXCOORD2;
				float3 TEXCOORD3 : TEXCOORD3;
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
					float4 r0 = 0, r1 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r1.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					o4.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xyzw = r1.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[0].xyzw * r1.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[2].xyzw * r1.zzzz + r0.xyzw;
					o0.xyzw = transpose(unity_MatrixVP)[3].xyzw * r1.wwww + r0.xyzw;
					o1.xy = v3.xy * _TextureArray_ST.xy + _TextureArray_ST.zw;
					o1.zw = v3.xy * _MetallicGlossMap_ST.xy + _MetallicGlossMap_ST.zw;
					o2.xy = v3.xy * _OcclusionMap_ST.xy + _OcclusionMap_ST.zw;
					r0.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r0.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r0.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					o3.xyz = r0.xyz;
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
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xy;
					o.TEXCOORD2 = o3.xyz;
					o.TEXCOORD3 = o4.xyz;
					o.TEXCOORD5 = o5.xyzw;
					o.TEXCOORD6 = o6.xyz;
					return o;
			}
			#elif defined(LIGHTPROBE_SH) && defined(_ALPHATEST_ON) && defined(_NORMALMAP)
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
				float2 TEXCOORD1 : TEXCOORD1;
				float4 TEXCOORD2 : TEXCOORD2;
				float4 TEXCOORD3 : TEXCOORD3;
				float4 TEXCOORD4 : TEXCOORD4;
				float4 TEXCOORD6 : TEXCOORD6;
				float3 TEXCOORD7 : TEXCOORD7;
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
					o1.xy = v3.xy * _TextureArray_ST.xy + _TextureArray_ST.zw;
					o1.zw = v3.xy * _BumpMap_ST.xy + _BumpMap_ST.zw;
					o2.xy = v3.xy * _OcclusionMap_ST.xy + _OcclusionMap_ST.zw;
					o3.w = r0.x;
					r1.xyz = v1.yyy * transpose(unity_ObjectToWorld)[1].yzx;
					r1.xyz = transpose(unity_ObjectToWorld)[0].yzx * v1.xxx + r1.xyz;
					r1.xyz = transpose(unity_ObjectToWorld)[2].yzx * v1.zzz + r1.xyz;
					r0.x = dot(r1.xyz, r1.xyz);
					r0.x = rsqrt(r0.x);
					r1.xyz = r0.xxx * r1.xyz;
					o3.x = r1.z;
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
					o3.y = r3.x;
					o3.z = r2.x;
					o4.x = r1.x;
					o5.x = r1.y;
					o4.w = r0.y;
					o5.w = r0.z;
					o4.y = r3.y;
					o5.y = r3.z;
					o4.z = r2.y;
					o5.z = r2.w;
					o6.xyzw = (float4)0;
					r0.x = r2.y * r2.y;
					r0.x = r2.x * r2.x + -r0.x;
					r1.xyzw = r2.ywzx * r2.xyzw;
					r2.x = dot(unity_SHBr.xyzw, r1.xyzw);
					r2.y = dot(unity_SHBg.xyzw, r1.xyzw);
					r2.z = dot(unity_SHBb.xyzw, r1.xyzw);
					o7.xyz = unity_SHC.xyz * r0.xxx + r2.xyz;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xy;
					o.TEXCOORD2 = o3.xyzw;
					o.TEXCOORD3 = o4.xyzw;
					o.TEXCOORD4 = o5.xyzw;
					o.TEXCOORD6 = o6.xyzw;
					o.TEXCOORD7 = o7.xyz;
					return o;
			}
			#elif defined(LIGHTPROBE_SH) && defined(_ALPHATEST_ON) && defined(_SPECGLOSSMAP)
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
				float2 TEXCOORD1 : TEXCOORD1;
				float3 TEXCOORD2 : TEXCOORD2;
				float3 TEXCOORD3 : TEXCOORD3;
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
					float4 r0 = 0, r1 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r1.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					o4.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xyzw = r1.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[0].xyzw * r1.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[2].xyzw * r1.zzzz + r0.xyzw;
					o0.xyzw = transpose(unity_MatrixVP)[3].xyzw * r1.wwww + r0.xyzw;
					o1.xy = v3.xy * _TextureArray_ST.xy + _TextureArray_ST.zw;
					o1.zw = v3.xy * _SpecGlossMap_ST.xy + _SpecGlossMap_ST.zw;
					o2.xy = v3.xy * _OcclusionMap_ST.xy + _OcclusionMap_ST.zw;
					r0.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r0.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r0.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					o3.xyz = r0.xyz;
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
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xy;
					o.TEXCOORD2 = o3.xyz;
					o.TEXCOORD3 = o4.xyz;
					o.TEXCOORD5 = o5.xyzw;
					o.TEXCOORD6 = o6.xyz;
					return o;
			}
			#elif defined(LIGHTPROBE_SH) && defined(_EMISSION) && defined(_METALLICGLOSSMAP)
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
				float2 TEXCOORD1 : TEXCOORD1;
				float3 TEXCOORD2 : TEXCOORD2;
				float3 TEXCOORD3 : TEXCOORD3;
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
					float4 r0 = 0, r1 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r1.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					o4.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xyzw = r1.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[0].xyzw * r1.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[2].xyzw * r1.zzzz + r0.xyzw;
					o0.xyzw = transpose(unity_MatrixVP)[3].xyzw * r1.wwww + r0.xyzw;
					o1.xy = v3.xy * _TextureArray_ST.xy + _TextureArray_ST.zw;
					o1.zw = v3.xy * _MetallicGlossMap_ST.xy + _MetallicGlossMap_ST.zw;
					o2.xy = v3.xy * _OcclusionMap_ST.xy + _OcclusionMap_ST.zw;
					r0.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r0.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r0.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					o3.xyz = r0.xyz;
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
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xy;
					o.TEXCOORD2 = o3.xyz;
					o.TEXCOORD3 = o4.xyz;
					o.TEXCOORD5 = o5.xyzw;
					o.TEXCOORD6 = o6.xyz;
					return o;
			}
			#elif defined(LIGHTPROBE_SH) && defined(_EMISSION) && defined(_NORMALMAP)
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
				float2 TEXCOORD1 : TEXCOORD1;
				float4 TEXCOORD2 : TEXCOORD2;
				float4 TEXCOORD3 : TEXCOORD3;
				float4 TEXCOORD4 : TEXCOORD4;
				float4 TEXCOORD6 : TEXCOORD6;
				float3 TEXCOORD7 : TEXCOORD7;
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
					o1.xy = v3.xy * _TextureArray_ST.xy + _TextureArray_ST.zw;
					o1.zw = v3.xy * _BumpMap_ST.xy + _BumpMap_ST.zw;
					o2.xy = v3.xy * _OcclusionMap_ST.xy + _OcclusionMap_ST.zw;
					o3.w = r0.x;
					r1.xyz = v1.yyy * transpose(unity_ObjectToWorld)[1].yzx;
					r1.xyz = transpose(unity_ObjectToWorld)[0].yzx * v1.xxx + r1.xyz;
					r1.xyz = transpose(unity_ObjectToWorld)[2].yzx * v1.zzz + r1.xyz;
					r0.x = dot(r1.xyz, r1.xyz);
					r0.x = rsqrt(r0.x);
					r1.xyz = r0.xxx * r1.xyz;
					o3.x = r1.z;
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
					o3.y = r3.x;
					o3.z = r2.x;
					o4.x = r1.x;
					o5.x = r1.y;
					o4.w = r0.y;
					o5.w = r0.z;
					o4.y = r3.y;
					o5.y = r3.z;
					o4.z = r2.y;
					o5.z = r2.w;
					o6.xyzw = (float4)0;
					r0.x = r2.y * r2.y;
					r0.x = r2.x * r2.x + -r0.x;
					r1.xyzw = r2.ywzx * r2.xyzw;
					r2.x = dot(unity_SHBr.xyzw, r1.xyzw);
					r2.y = dot(unity_SHBg.xyzw, r1.xyzw);
					r2.z = dot(unity_SHBb.xyzw, r1.xyzw);
					o7.xyz = unity_SHC.xyz * r0.xxx + r2.xyz;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xy;
					o.TEXCOORD2 = o3.xyzw;
					o.TEXCOORD3 = o4.xyzw;
					o.TEXCOORD4 = o5.xyzw;
					o.TEXCOORD6 = o6.xyzw;
					o.TEXCOORD7 = o7.xyz;
					return o;
			}
			#elif defined(LIGHTPROBE_SH) && defined(_EMISSION) && defined(_SPECGLOSSMAP)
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
				float2 TEXCOORD1 : TEXCOORD1;
				float3 TEXCOORD2 : TEXCOORD2;
				float3 TEXCOORD3 : TEXCOORD3;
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
					float4 r0 = 0, r1 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r1.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					o4.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xyzw = r1.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[0].xyzw * r1.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[2].xyzw * r1.zzzz + r0.xyzw;
					o0.xyzw = transpose(unity_MatrixVP)[3].xyzw * r1.wwww + r0.xyzw;
					o1.xy = v3.xy * _TextureArray_ST.xy + _TextureArray_ST.zw;
					o1.zw = v3.xy * _SpecGlossMap_ST.xy + _SpecGlossMap_ST.zw;
					o2.xy = v3.xy * _OcclusionMap_ST.xy + _OcclusionMap_ST.zw;
					r0.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r0.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r0.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					o3.xyz = r0.xyz;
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
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xy;
					o.TEXCOORD2 = o3.xyz;
					o.TEXCOORD3 = o4.xyz;
					o.TEXCOORD5 = o5.xyzw;
					o.TEXCOORD6 = o6.xyz;
					return o;
			}
			#elif defined(LIGHTPROBE_SH) && defined(_METALLICGLOSSMAP) && defined(_NORMALMAP)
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
				float4 TEXCOORD4 : TEXCOORD4;
				float4 TEXCOORD6 : TEXCOORD6;
				float3 TEXCOORD7 : TEXCOORD7;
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
					o1.xy = v3.xy * _TextureArray_ST.xy + _TextureArray_ST.zw;
					o1.zw = v3.xy * _MetallicGlossMap_ST.xy + _MetallicGlossMap_ST.zw;
					o2.xy = v3.xy * _BumpMap_ST.xy + _BumpMap_ST.zw;
					o2.zw = v3.xy * _OcclusionMap_ST.xy + _OcclusionMap_ST.zw;
					o3.w = r0.x;
					r1.xyz = v1.yyy * transpose(unity_ObjectToWorld)[1].yzx;
					r1.xyz = transpose(unity_ObjectToWorld)[0].yzx * v1.xxx + r1.xyz;
					r1.xyz = transpose(unity_ObjectToWorld)[2].yzx * v1.zzz + r1.xyz;
					r0.x = dot(r1.xyz, r1.xyz);
					r0.x = rsqrt(r0.x);
					r1.xyz = r0.xxx * r1.xyz;
					o3.x = r1.z;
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
					o3.y = r3.x;
					o3.z = r2.x;
					o4.x = r1.x;
					o5.x = r1.y;
					o4.w = r0.y;
					o5.w = r0.z;
					o4.y = r3.y;
					o5.y = r3.z;
					o4.z = r2.y;
					o5.z = r2.w;
					o6.xyzw = (float4)0;
					r0.x = r2.y * r2.y;
					r0.x = r2.x * r2.x + -r0.x;
					r1.xyzw = r2.ywzx * r2.xyzw;
					r2.x = dot(unity_SHBr.xyzw, r1.xyzw);
					r2.y = dot(unity_SHBg.xyzw, r1.xyzw);
					r2.z = dot(unity_SHBb.xyzw, r1.xyzw);
					o7.xyz = unity_SHC.xyz * r0.xxx + r2.xyz;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xyzw;
					o.TEXCOORD2 = o3.xyzw;
					o.TEXCOORD3 = o4.xyzw;
					o.TEXCOORD4 = o5.xyzw;
					o.TEXCOORD6 = o6.xyzw;
					o.TEXCOORD7 = o7.xyz;
					return o;
			}
			#elif defined(LIGHTPROBE_SH) && defined(_METALLICGLOSSMAP) && defined(_SPECGLOSSMAP)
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
				float3 TEXCOORD2 : TEXCOORD2;
				float3 TEXCOORD3 : TEXCOORD3;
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
					float4 r0 = 0, r1 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r1.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					o4.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xyzw = r1.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[0].xyzw * r1.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[2].xyzw * r1.zzzz + r0.xyzw;
					o0.xyzw = transpose(unity_MatrixVP)[3].xyzw * r1.wwww + r0.xyzw;
					o1.xy = v3.xy * _TextureArray_ST.xy + _TextureArray_ST.zw;
					o1.zw = v3.xy * _SpecGlossMap_ST.xy + _SpecGlossMap_ST.zw;
					o2.xy = v3.xy * _MetallicGlossMap_ST.xy + _MetallicGlossMap_ST.zw;
					o2.zw = v3.xy * _OcclusionMap_ST.xy + _OcclusionMap_ST.zw;
					r0.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r0.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r0.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					o3.xyz = r0.xyz;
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
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xyzw;
					o.TEXCOORD2 = o3.xyz;
					o.TEXCOORD3 = o4.xyz;
					o.TEXCOORD5 = o5.xyzw;
					o.TEXCOORD6 = o6.xyz;
					return o;
			}
			#elif defined(LIGHTPROBE_SH) && defined(_NORMALMAP) && defined(_SPECGLOSSMAP)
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
				float4 TEXCOORD4 : TEXCOORD4;
				float4 TEXCOORD6 : TEXCOORD6;
				float3 TEXCOORD7 : TEXCOORD7;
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
					o1.xy = v3.xy * _TextureArray_ST.xy + _TextureArray_ST.zw;
					o1.zw = v3.xy * _SpecGlossMap_ST.xy + _SpecGlossMap_ST.zw;
					o2.xy = v3.xy * _BumpMap_ST.xy + _BumpMap_ST.zw;
					o2.zw = v3.xy * _OcclusionMap_ST.xy + _OcclusionMap_ST.zw;
					o3.w = r0.x;
					r1.xyz = v1.yyy * transpose(unity_ObjectToWorld)[1].yzx;
					r1.xyz = transpose(unity_ObjectToWorld)[0].yzx * v1.xxx + r1.xyz;
					r1.xyz = transpose(unity_ObjectToWorld)[2].yzx * v1.zzz + r1.xyz;
					r0.x = dot(r1.xyz, r1.xyz);
					r0.x = rsqrt(r0.x);
					r1.xyz = r0.xxx * r1.xyz;
					o3.x = r1.z;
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
					o3.y = r3.x;
					o3.z = r2.x;
					o4.x = r1.x;
					o5.x = r1.y;
					o4.w = r0.y;
					o5.w = r0.z;
					o4.y = r3.y;
					o5.y = r3.z;
					o4.z = r2.y;
					o5.z = r2.w;
					o6.xyzw = (float4)0;
					r0.x = r2.y * r2.y;
					r0.x = r2.x * r2.x + -r0.x;
					r1.xyzw = r2.ywzx * r2.xyzw;
					r2.x = dot(unity_SHBr.xyzw, r1.xyzw);
					r2.y = dot(unity_SHBg.xyzw, r1.xyzw);
					r2.z = dot(unity_SHBb.xyzw, r1.xyzw);
					o7.xyz = unity_SHC.xyz * r0.xxx + r2.xyz;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xyzw;
					o.TEXCOORD2 = o3.xyzw;
					o.TEXCOORD3 = o4.xyzw;
					o.TEXCOORD4 = o5.xyzw;
					o.TEXCOORD6 = o6.xyzw;
					o.TEXCOORD7 = o7.xyz;
					return o;
			}
			#elif defined(UNITY_HDR_ON) && defined(_ALPHATEST_ON) && defined(_EMISSION)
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
					o1.xy = v3.xy * _TextureArray_ST.xy + _TextureArray_ST.zw;
					o1.zw = v3.xy * _OcclusionMap_ST.xy + _OcclusionMap_ST.zw;
					r0.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r0.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r0.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					o2.xyz = r0.www * r0.xyz;
					o4.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD2 = o3.xyz;
					o.TEXCOORD4 = o4.xyzw;
					return o;
			}
			#elif defined(UNITY_HDR_ON) && defined(_ALPHATEST_ON) && defined(_METALLICGLOSSMAP)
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
				float2 TEXCOORD1 : TEXCOORD1;
				float3 TEXCOORD2 : TEXCOORD2;
				float3 TEXCOORD3 : TEXCOORD3;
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
					float4 r0 = 0, r1 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r1.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					o4.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xyzw = r1.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[0].xyzw * r1.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[2].xyzw * r1.zzzz + r0.xyzw;
					o0.xyzw = transpose(unity_MatrixVP)[3].xyzw * r1.wwww + r0.xyzw;
					o1.xy = v3.xy * _TextureArray_ST.xy + _TextureArray_ST.zw;
					o1.zw = v3.xy * _MetallicGlossMap_ST.xy + _MetallicGlossMap_ST.zw;
					o2.xy = v3.xy * _OcclusionMap_ST.xy + _OcclusionMap_ST.zw;
					r0.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r0.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r0.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					o3.xyz = r0.www * r0.xyz;
					o5.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xy;
					o.TEXCOORD2 = o3.xyz;
					o.TEXCOORD3 = o4.xyz;
					o.TEXCOORD5 = o5.xyzw;
					return o;
			}
			#elif defined(UNITY_HDR_ON) && defined(_ALPHATEST_ON) && defined(_NORMALMAP)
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
				float2 TEXCOORD1 : TEXCOORD1;
				float4 TEXCOORD2 : TEXCOORD2;
				float4 TEXCOORD3 : TEXCOORD3;
				float4 TEXCOORD4 : TEXCOORD4;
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
					o1.xy = v3.xy * _TextureArray_ST.xy + _TextureArray_ST.zw;
					o1.zw = v3.xy * _BumpMap_ST.xy + _BumpMap_ST.zw;
					o2.xy = v3.xy * _OcclusionMap_ST.xy + _OcclusionMap_ST.zw;
					o3.w = r0.x;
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
					o3.y = r3.x;
					o3.x = r2.z;
					o3.z = r1.y;
					o4.x = r2.x;
					o5.x = r2.y;
					o4.z = r1.z;
					o5.z = r1.x;
					o4.w = r0.y;
					o5.w = r0.z;
					o4.y = r3.y;
					o5.y = r3.z;
					o6.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xy;
					o.TEXCOORD2 = o3.xyzw;
					o.TEXCOORD3 = o4.xyzw;
					o.TEXCOORD4 = o5.xyzw;
					o.TEXCOORD6 = o6.xyzw;
					return o;
			}
			#elif defined(UNITY_HDR_ON) && defined(_ALPHATEST_ON) && defined(_SPECGLOSSMAP)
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
				float2 TEXCOORD1 : TEXCOORD1;
				float3 TEXCOORD2 : TEXCOORD2;
				float3 TEXCOORD3 : TEXCOORD3;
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
					float4 r0 = 0, r1 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r1.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					o4.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xyzw = r1.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[0].xyzw * r1.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[2].xyzw * r1.zzzz + r0.xyzw;
					o0.xyzw = transpose(unity_MatrixVP)[3].xyzw * r1.wwww + r0.xyzw;
					o1.xy = v3.xy * _TextureArray_ST.xy + _TextureArray_ST.zw;
					o1.zw = v3.xy * _SpecGlossMap_ST.xy + _SpecGlossMap_ST.zw;
					o2.xy = v3.xy * _OcclusionMap_ST.xy + _OcclusionMap_ST.zw;
					r0.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r0.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r0.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					o3.xyz = r0.www * r0.xyz;
					o5.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xy;
					o.TEXCOORD2 = o3.xyz;
					o.TEXCOORD3 = o4.xyz;
					o.TEXCOORD5 = o5.xyzw;
					return o;
			}
			#elif defined(UNITY_HDR_ON) && defined(_EMISSION) && defined(_METALLICGLOSSMAP)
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
				float2 TEXCOORD1 : TEXCOORD1;
				float3 TEXCOORD2 : TEXCOORD2;
				float3 TEXCOORD3 : TEXCOORD3;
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
					float4 r0 = 0, r1 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r1.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					o4.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xyzw = r1.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[0].xyzw * r1.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[2].xyzw * r1.zzzz + r0.xyzw;
					o0.xyzw = transpose(unity_MatrixVP)[3].xyzw * r1.wwww + r0.xyzw;
					o1.xy = v3.xy * _TextureArray_ST.xy + _TextureArray_ST.zw;
					o1.zw = v3.xy * _MetallicGlossMap_ST.xy + _MetallicGlossMap_ST.zw;
					o2.xy = v3.xy * _OcclusionMap_ST.xy + _OcclusionMap_ST.zw;
					r0.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r0.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r0.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					o3.xyz = r0.www * r0.xyz;
					o5.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xy;
					o.TEXCOORD2 = o3.xyz;
					o.TEXCOORD3 = o4.xyz;
					o.TEXCOORD5 = o5.xyzw;
					return o;
			}
			#elif defined(UNITY_HDR_ON) && defined(_EMISSION) && defined(_NORMALMAP)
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
				float2 TEXCOORD1 : TEXCOORD1;
				float4 TEXCOORD2 : TEXCOORD2;
				float4 TEXCOORD3 : TEXCOORD3;
				float4 TEXCOORD4 : TEXCOORD4;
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
					o1.xy = v3.xy * _TextureArray_ST.xy + _TextureArray_ST.zw;
					o1.zw = v3.xy * _BumpMap_ST.xy + _BumpMap_ST.zw;
					o2.xy = v3.xy * _OcclusionMap_ST.xy + _OcclusionMap_ST.zw;
					o3.w = r0.x;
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
					o3.y = r3.x;
					o3.x = r2.z;
					o3.z = r1.y;
					o4.x = r2.x;
					o5.x = r2.y;
					o4.z = r1.z;
					o5.z = r1.x;
					o4.w = r0.y;
					o5.w = r0.z;
					o4.y = r3.y;
					o5.y = r3.z;
					o6.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xy;
					o.TEXCOORD2 = o3.xyzw;
					o.TEXCOORD3 = o4.xyzw;
					o.TEXCOORD4 = o5.xyzw;
					o.TEXCOORD6 = o6.xyzw;
					return o;
			}
			#elif defined(UNITY_HDR_ON) && defined(_EMISSION) && defined(_SPECGLOSSMAP)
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
				float2 TEXCOORD1 : TEXCOORD1;
				float3 TEXCOORD2 : TEXCOORD2;
				float3 TEXCOORD3 : TEXCOORD3;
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
					float4 r0 = 0, r1 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r1.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					o4.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xyzw = r1.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[0].xyzw * r1.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[2].xyzw * r1.zzzz + r0.xyzw;
					o0.xyzw = transpose(unity_MatrixVP)[3].xyzw * r1.wwww + r0.xyzw;
					o1.xy = v3.xy * _TextureArray_ST.xy + _TextureArray_ST.zw;
					o1.zw = v3.xy * _SpecGlossMap_ST.xy + _SpecGlossMap_ST.zw;
					o2.xy = v3.xy * _OcclusionMap_ST.xy + _OcclusionMap_ST.zw;
					r0.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r0.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r0.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					o3.xyz = r0.www * r0.xyz;
					o5.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xy;
					o.TEXCOORD2 = o3.xyz;
					o.TEXCOORD3 = o4.xyz;
					o.TEXCOORD5 = o5.xyzw;
					return o;
			}
			#elif defined(UNITY_HDR_ON) && defined(_METALLICGLOSSMAP) && defined(_NORMALMAP)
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
				float4 TEXCOORD4 : TEXCOORD4;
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
					o1.xy = v3.xy * _TextureArray_ST.xy + _TextureArray_ST.zw;
					o1.zw = v3.xy * _MetallicGlossMap_ST.xy + _MetallicGlossMap_ST.zw;
					o2.xy = v3.xy * _BumpMap_ST.xy + _BumpMap_ST.zw;
					o2.zw = v3.xy * _OcclusionMap_ST.xy + _OcclusionMap_ST.zw;
					o3.w = r0.x;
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
					o3.y = r3.x;
					o3.x = r2.z;
					o3.z = r1.y;
					o4.x = r2.x;
					o5.x = r2.y;
					o4.z = r1.z;
					o5.z = r1.x;
					o4.w = r0.y;
					o5.w = r0.z;
					o4.y = r3.y;
					o5.y = r3.z;
					o6.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xyzw;
					o.TEXCOORD2 = o3.xyzw;
					o.TEXCOORD3 = o4.xyzw;
					o.TEXCOORD4 = o5.xyzw;
					o.TEXCOORD6 = o6.xyzw;
					return o;
			}
			#elif defined(UNITY_HDR_ON) && defined(_METALLICGLOSSMAP) && defined(_SPECGLOSSMAP)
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
				float3 TEXCOORD2 : TEXCOORD2;
				float3 TEXCOORD3 : TEXCOORD3;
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
					float4 r0 = 0, r1 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r1.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					o4.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xyzw = r1.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[0].xyzw * r1.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[2].xyzw * r1.zzzz + r0.xyzw;
					o0.xyzw = transpose(unity_MatrixVP)[3].xyzw * r1.wwww + r0.xyzw;
					o1.xy = v3.xy * _TextureArray_ST.xy + _TextureArray_ST.zw;
					o1.zw = v3.xy * _SpecGlossMap_ST.xy + _SpecGlossMap_ST.zw;
					o2.xy = v3.xy * _MetallicGlossMap_ST.xy + _MetallicGlossMap_ST.zw;
					o2.zw = v3.xy * _OcclusionMap_ST.xy + _OcclusionMap_ST.zw;
					r0.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r0.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r0.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					o3.xyz = r0.www * r0.xyz;
					o5.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xyzw;
					o.TEXCOORD2 = o3.xyz;
					o.TEXCOORD3 = o4.xyz;
					o.TEXCOORD5 = o5.xyzw;
					return o;
			}
			#elif defined(UNITY_HDR_ON) && defined(_NORMALMAP) && defined(_SPECGLOSSMAP)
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
				float4 TEXCOORD4 : TEXCOORD4;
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
					o1.xy = v3.xy * _TextureArray_ST.xy + _TextureArray_ST.zw;
					o1.zw = v3.xy * _SpecGlossMap_ST.xy + _SpecGlossMap_ST.zw;
					o2.xy = v3.xy * _BumpMap_ST.xy + _BumpMap_ST.zw;
					o2.zw = v3.xy * _OcclusionMap_ST.xy + _OcclusionMap_ST.zw;
					o3.w = r0.x;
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
					o3.y = r3.x;
					o3.x = r2.z;
					o3.z = r1.y;
					o4.x = r2.x;
					o5.x = r2.y;
					o4.z = r1.z;
					o5.z = r1.x;
					o4.w = r0.y;
					o5.w = r0.z;
					o4.y = r3.y;
					o5.y = r3.z;
					o6.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xyzw;
					o.TEXCOORD2 = o3.xyzw;
					o.TEXCOORD3 = o4.xyzw;
					o.TEXCOORD4 = o5.xyzw;
					o.TEXCOORD6 = o6.xyzw;
					return o;
			}
			#elif defined(_ALPHATEST_ON) && defined(_EMISSION) && defined(_METALLICGLOSSMAP)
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
				float2 TEXCOORD1 : TEXCOORD1;
				float3 TEXCOORD2 : TEXCOORD2;
				float3 TEXCOORD3 : TEXCOORD3;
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
					float4 r0 = 0, r1 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r1.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					o4.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xyzw = r1.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[0].xyzw * r1.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[2].xyzw * r1.zzzz + r0.xyzw;
					o0.xyzw = transpose(unity_MatrixVP)[3].xyzw * r1.wwww + r0.xyzw;
					o1.xy = v3.xy * _TextureArray_ST.xy + _TextureArray_ST.zw;
					o1.zw = v3.xy * _MetallicGlossMap_ST.xy + _MetallicGlossMap_ST.zw;
					o2.xy = v3.xy * _OcclusionMap_ST.xy + _OcclusionMap_ST.zw;
					r0.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r0.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r0.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					o3.xyz = r0.www * r0.xyz;
					o5.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xy;
					o.TEXCOORD2 = o3.xyz;
					o.TEXCOORD3 = o4.xyz;
					o.TEXCOORD5 = o5.xyzw;
					return o;
			}
			#elif defined(_ALPHATEST_ON) && defined(_EMISSION) && defined(_NORMALMAP)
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
				float2 TEXCOORD1 : TEXCOORD1;
				float4 TEXCOORD2 : TEXCOORD2;
				float4 TEXCOORD3 : TEXCOORD3;
				float4 TEXCOORD4 : TEXCOORD4;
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
					o1.xy = v3.xy * _TextureArray_ST.xy + _TextureArray_ST.zw;
					o1.zw = v3.xy * _BumpMap_ST.xy + _BumpMap_ST.zw;
					o2.xy = v3.xy * _OcclusionMap_ST.xy + _OcclusionMap_ST.zw;
					o3.w = r0.x;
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
					o3.y = r3.x;
					o3.x = r2.z;
					o3.z = r1.y;
					o4.x = r2.x;
					o5.x = r2.y;
					o4.z = r1.z;
					o5.z = r1.x;
					o4.w = r0.y;
					o5.w = r0.z;
					o4.y = r3.y;
					o5.y = r3.z;
					o6.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xy;
					o.TEXCOORD2 = o3.xyzw;
					o.TEXCOORD3 = o4.xyzw;
					o.TEXCOORD4 = o5.xyzw;
					o.TEXCOORD6 = o6.xyzw;
					return o;
			}
			#elif defined(_ALPHATEST_ON) && defined(_EMISSION) && defined(_SPECGLOSSMAP)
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
				float2 TEXCOORD1 : TEXCOORD1;
				float3 TEXCOORD2 : TEXCOORD2;
				float3 TEXCOORD3 : TEXCOORD3;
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
					float4 r0 = 0, r1 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r1.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					o4.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xyzw = r1.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[0].xyzw * r1.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[2].xyzw * r1.zzzz + r0.xyzw;
					o0.xyzw = transpose(unity_MatrixVP)[3].xyzw * r1.wwww + r0.xyzw;
					o1.xy = v3.xy * _TextureArray_ST.xy + _TextureArray_ST.zw;
					o1.zw = v3.xy * _SpecGlossMap_ST.xy + _SpecGlossMap_ST.zw;
					o2.xy = v3.xy * _OcclusionMap_ST.xy + _OcclusionMap_ST.zw;
					r0.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r0.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r0.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					o3.xyz = r0.www * r0.xyz;
					o5.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xy;
					o.TEXCOORD2 = o3.xyz;
					o.TEXCOORD3 = o4.xyz;
					o.TEXCOORD5 = o5.xyzw;
					return o;
			}
			#elif defined(_ALPHATEST_ON) && defined(_METALLICGLOSSMAP) && defined(_NORMALMAP)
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
				float4 TEXCOORD4 : TEXCOORD4;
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
					o1.xy = v3.xy * _TextureArray_ST.xy + _TextureArray_ST.zw;
					o1.zw = v3.xy * _MetallicGlossMap_ST.xy + _MetallicGlossMap_ST.zw;
					o2.xy = v3.xy * _BumpMap_ST.xy + _BumpMap_ST.zw;
					o2.zw = v3.xy * _OcclusionMap_ST.xy + _OcclusionMap_ST.zw;
					o3.w = r0.x;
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
					o3.y = r3.x;
					o3.x = r2.z;
					o3.z = r1.y;
					o4.x = r2.x;
					o5.x = r2.y;
					o4.z = r1.z;
					o5.z = r1.x;
					o4.w = r0.y;
					o5.w = r0.z;
					o4.y = r3.y;
					o5.y = r3.z;
					o6.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xyzw;
					o.TEXCOORD2 = o3.xyzw;
					o.TEXCOORD3 = o4.xyzw;
					o.TEXCOORD4 = o5.xyzw;
					o.TEXCOORD6 = o6.xyzw;
					return o;
			}
			#elif defined(_ALPHATEST_ON) && defined(_METALLICGLOSSMAP) && defined(_SPECGLOSSMAP)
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
				float3 TEXCOORD2 : TEXCOORD2;
				float3 TEXCOORD3 : TEXCOORD3;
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
					float4 r0 = 0, r1 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r1.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					o4.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xyzw = r1.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[0].xyzw * r1.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[2].xyzw * r1.zzzz + r0.xyzw;
					o0.xyzw = transpose(unity_MatrixVP)[3].xyzw * r1.wwww + r0.xyzw;
					o1.xy = v3.xy * _TextureArray_ST.xy + _TextureArray_ST.zw;
					o1.zw = v3.xy * _SpecGlossMap_ST.xy + _SpecGlossMap_ST.zw;
					o2.xy = v3.xy * _MetallicGlossMap_ST.xy + _MetallicGlossMap_ST.zw;
					o2.zw = v3.xy * _OcclusionMap_ST.xy + _OcclusionMap_ST.zw;
					r0.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r0.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r0.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					o3.xyz = r0.www * r0.xyz;
					o5.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xyzw;
					o.TEXCOORD2 = o3.xyz;
					o.TEXCOORD3 = o4.xyz;
					o.TEXCOORD5 = o5.xyzw;
					return o;
			}
			#elif defined(_ALPHATEST_ON) && defined(_NORMALMAP) && defined(_SPECGLOSSMAP)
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
				float4 TEXCOORD4 : TEXCOORD4;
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
					o1.xy = v3.xy * _TextureArray_ST.xy + _TextureArray_ST.zw;
					o1.zw = v3.xy * _SpecGlossMap_ST.xy + _SpecGlossMap_ST.zw;
					o2.xy = v3.xy * _BumpMap_ST.xy + _BumpMap_ST.zw;
					o2.zw = v3.xy * _OcclusionMap_ST.xy + _OcclusionMap_ST.zw;
					o3.w = r0.x;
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
					o3.y = r3.x;
					o3.x = r2.z;
					o3.z = r1.y;
					o4.x = r2.x;
					o5.x = r2.y;
					o4.z = r1.z;
					o5.z = r1.x;
					o4.w = r0.y;
					o5.w = r0.z;
					o4.y = r3.y;
					o5.y = r3.z;
					o6.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xyzw;
					o.TEXCOORD2 = o3.xyzw;
					o.TEXCOORD3 = o4.xyzw;
					o.TEXCOORD4 = o5.xyzw;
					o.TEXCOORD6 = o6.xyzw;
					return o;
			}
			#elif defined(_EMISSION) && defined(_METALLICGLOSSMAP) && defined(_NORMALMAP)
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
				float4 TEXCOORD4 : TEXCOORD4;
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
					o1.xy = v3.xy * _TextureArray_ST.xy + _TextureArray_ST.zw;
					o1.zw = v3.xy * _MetallicGlossMap_ST.xy + _MetallicGlossMap_ST.zw;
					o2.xy = v3.xy * _BumpMap_ST.xy + _BumpMap_ST.zw;
					o2.zw = v3.xy * _OcclusionMap_ST.xy + _OcclusionMap_ST.zw;
					o3.w = r0.x;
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
					o3.y = r3.x;
					o3.x = r2.z;
					o3.z = r1.y;
					o4.x = r2.x;
					o5.x = r2.y;
					o4.z = r1.z;
					o5.z = r1.x;
					o4.w = r0.y;
					o5.w = r0.z;
					o4.y = r3.y;
					o5.y = r3.z;
					o6.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xyzw;
					o.TEXCOORD2 = o3.xyzw;
					o.TEXCOORD3 = o4.xyzw;
					o.TEXCOORD4 = o5.xyzw;
					o.TEXCOORD6 = o6.xyzw;
					return o;
			}
			#elif defined(_EMISSION) && defined(_METALLICGLOSSMAP) && defined(_SPECGLOSSMAP)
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
				float3 TEXCOORD2 : TEXCOORD2;
				float3 TEXCOORD3 : TEXCOORD3;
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
					float4 r0 = 0, r1 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r1.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					o4.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xyzw = r1.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[0].xyzw * r1.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[2].xyzw * r1.zzzz + r0.xyzw;
					o0.xyzw = transpose(unity_MatrixVP)[3].xyzw * r1.wwww + r0.xyzw;
					o1.xy = v3.xy * _TextureArray_ST.xy + _TextureArray_ST.zw;
					o1.zw = v3.xy * _SpecGlossMap_ST.xy + _SpecGlossMap_ST.zw;
					o2.xy = v3.xy * _MetallicGlossMap_ST.xy + _MetallicGlossMap_ST.zw;
					o2.zw = v3.xy * _OcclusionMap_ST.xy + _OcclusionMap_ST.zw;
					r0.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r0.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r0.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					o3.xyz = r0.www * r0.xyz;
					o5.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xyzw;
					o.TEXCOORD2 = o3.xyz;
					o.TEXCOORD3 = o4.xyz;
					o.TEXCOORD5 = o5.xyzw;
					return o;
			}
			#elif defined(_EMISSION) && defined(_NORMALMAP) && defined(_SPECGLOSSMAP)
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
				float4 TEXCOORD4 : TEXCOORD4;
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
					o1.xy = v3.xy * _TextureArray_ST.xy + _TextureArray_ST.zw;
					o1.zw = v3.xy * _SpecGlossMap_ST.xy + _SpecGlossMap_ST.zw;
					o2.xy = v3.xy * _BumpMap_ST.xy + _BumpMap_ST.zw;
					o2.zw = v3.xy * _OcclusionMap_ST.xy + _OcclusionMap_ST.zw;
					o3.w = r0.x;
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
					o3.y = r3.x;
					o3.x = r2.z;
					o3.z = r1.y;
					o4.x = r2.x;
					o5.x = r2.y;
					o4.z = r1.z;
					o5.z = r1.x;
					o4.w = r0.y;
					o5.w = r0.z;
					o4.y = r3.y;
					o5.y = r3.z;
					o6.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xyzw;
					o.TEXCOORD2 = o3.xyzw;
					o.TEXCOORD3 = o4.xyzw;
					o.TEXCOORD4 = o5.xyzw;
					o.TEXCOORD6 = o6.xyzw;
					return o;
			}
			#elif defined(_METALLICGLOSSMAP) && defined(_NORMALMAP) && defined(_SPECGLOSSMAP)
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
				float2 TEXCOORD2 : TEXCOORD2;
				float4 TEXCOORD3 : TEXCOORD3;
				float4 TEXCOORD4 : TEXCOORD4;
				float4 TEXCOORD5 : TEXCOORD5;
				float4 TEXCOORD7 : TEXCOORD7;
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
					o1.xy = v3.xy * _TextureArray_ST.xy + _TextureArray_ST.zw;
					o1.zw = v3.xy * _SpecGlossMap_ST.xy + _SpecGlossMap_ST.zw;
					o2.xy = v3.xy * _MetallicGlossMap_ST.xy + _MetallicGlossMap_ST.zw;
					o2.zw = v3.xy * _BumpMap_ST.xy + _BumpMap_ST.zw;
					o3.xy = v3.xy * _OcclusionMap_ST.xy + _OcclusionMap_ST.zw;
					o4.w = r0.x;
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
					o4.y = r3.x;
					o4.x = r2.z;
					o4.z = r1.y;
					o5.x = r2.x;
					o6.x = r2.y;
					o5.z = r1.z;
					o6.z = r1.x;
					o5.w = r0.y;
					o6.w = r0.z;
					o5.y = r3.y;
					o6.y = r3.z;
					o7.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xyzw;
					o.TEXCOORD2 = o3.xy;
					o.TEXCOORD3 = o4.xyzw;
					o.TEXCOORD4 = o5.xyzw;
					o.TEXCOORD5 = o6.xyzw;
					o.TEXCOORD7 = o7.xyzw;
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
				float4 TEXCOORD0 : TEXCOORD0;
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
					o1.xy = v3.xy * _TextureArray_ST.xy + _TextureArray_ST.zw;
					o1.zw = v3.xy * _OcclusionMap_ST.xy + _OcclusionMap_ST.zw;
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
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD2 = o3.xyz;
					o.TEXCOORD4 = o4.xyzw;
					o.TEXCOORD5 = o5.xyz;
					return o;
			}
			#elif defined(LIGHTPROBE_SH) && defined(_ALPHATEST_ON)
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
					o1.xy = v3.xy * _TextureArray_ST.xy + _TextureArray_ST.zw;
					o1.zw = v3.xy * _OcclusionMap_ST.xy + _OcclusionMap_ST.zw;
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
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD2 = o3.xyz;
					o.TEXCOORD4 = o4.xyzw;
					o.TEXCOORD5 = o5.xyz;
					return o;
			}
			#elif defined(LIGHTPROBE_SH) && defined(_EMISSION)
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
					o1.xy = v3.xy * _TextureArray_ST.xy + _TextureArray_ST.zw;
					o1.zw = v3.xy * _OcclusionMap_ST.xy + _OcclusionMap_ST.zw;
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
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD2 = o3.xyz;
					o.TEXCOORD4 = o4.xyzw;
					o.TEXCOORD5 = o5.xyz;
					return o;
			}
			#elif defined(LIGHTPROBE_SH) && defined(_METALLICGLOSSMAP)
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
				float2 TEXCOORD1 : TEXCOORD1;
				float3 TEXCOORD2 : TEXCOORD2;
				float3 TEXCOORD3 : TEXCOORD3;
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
					float4 r0 = 0, r1 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r1.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					o4.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xyzw = r1.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[0].xyzw * r1.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[2].xyzw * r1.zzzz + r0.xyzw;
					o0.xyzw = transpose(unity_MatrixVP)[3].xyzw * r1.wwww + r0.xyzw;
					o1.xy = v3.xy * _TextureArray_ST.xy + _TextureArray_ST.zw;
					o1.zw = v3.xy * _MetallicGlossMap_ST.xy + _MetallicGlossMap_ST.zw;
					o2.xy = v3.xy * _OcclusionMap_ST.xy + _OcclusionMap_ST.zw;
					r0.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r0.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r0.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					o3.xyz = r0.xyz;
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
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xy;
					o.TEXCOORD2 = o3.xyz;
					o.TEXCOORD3 = o4.xyz;
					o.TEXCOORD5 = o5.xyzw;
					o.TEXCOORD6 = o6.xyz;
					return o;
			}
			#elif defined(LIGHTPROBE_SH) && defined(_NORMALMAP)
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
				float2 TEXCOORD1 : TEXCOORD1;
				float4 TEXCOORD2 : TEXCOORD2;
				float4 TEXCOORD3 : TEXCOORD3;
				float4 TEXCOORD4 : TEXCOORD4;
				float4 TEXCOORD6 : TEXCOORD6;
				float3 TEXCOORD7 : TEXCOORD7;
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
					o1.xy = v3.xy * _TextureArray_ST.xy + _TextureArray_ST.zw;
					o1.zw = v3.xy * _BumpMap_ST.xy + _BumpMap_ST.zw;
					o2.xy = v3.xy * _OcclusionMap_ST.xy + _OcclusionMap_ST.zw;
					o3.w = r0.x;
					r1.xyz = v1.yyy * transpose(unity_ObjectToWorld)[1].yzx;
					r1.xyz = transpose(unity_ObjectToWorld)[0].yzx * v1.xxx + r1.xyz;
					r1.xyz = transpose(unity_ObjectToWorld)[2].yzx * v1.zzz + r1.xyz;
					r0.x = dot(r1.xyz, r1.xyz);
					r0.x = rsqrt(r0.x);
					r1.xyz = r0.xxx * r1.xyz;
					o3.x = r1.z;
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
					o3.y = r3.x;
					o3.z = r2.x;
					o4.x = r1.x;
					o5.x = r1.y;
					o4.w = r0.y;
					o5.w = r0.z;
					o4.y = r3.y;
					o5.y = r3.z;
					o4.z = r2.y;
					o5.z = r2.w;
					o6.xyzw = (float4)0;
					r0.x = r2.y * r2.y;
					r0.x = r2.x * r2.x + -r0.x;
					r1.xyzw = r2.ywzx * r2.xyzw;
					r2.x = dot(unity_SHBr.xyzw, r1.xyzw);
					r2.y = dot(unity_SHBg.xyzw, r1.xyzw);
					r2.z = dot(unity_SHBb.xyzw, r1.xyzw);
					o7.xyz = unity_SHC.xyz * r0.xxx + r2.xyz;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xy;
					o.TEXCOORD2 = o3.xyzw;
					o.TEXCOORD3 = o4.xyzw;
					o.TEXCOORD4 = o5.xyzw;
					o.TEXCOORD6 = o6.xyzw;
					o.TEXCOORD7 = o7.xyz;
					return o;
			}
			#elif defined(LIGHTPROBE_SH) && defined(_SPECGLOSSMAP)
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
				float2 TEXCOORD1 : TEXCOORD1;
				float3 TEXCOORD2 : TEXCOORD2;
				float3 TEXCOORD3 : TEXCOORD3;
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
					float4 r0 = 0, r1 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r1.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					o4.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xyzw = r1.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[0].xyzw * r1.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[2].xyzw * r1.zzzz + r0.xyzw;
					o0.xyzw = transpose(unity_MatrixVP)[3].xyzw * r1.wwww + r0.xyzw;
					o1.xy = v3.xy * _TextureArray_ST.xy + _TextureArray_ST.zw;
					o1.zw = v3.xy * _SpecGlossMap_ST.xy + _SpecGlossMap_ST.zw;
					o2.xy = v3.xy * _OcclusionMap_ST.xy + _OcclusionMap_ST.zw;
					r0.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r0.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r0.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					o3.xyz = r0.xyz;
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
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xy;
					o.TEXCOORD2 = o3.xyz;
					o.TEXCOORD3 = o4.xyz;
					o.TEXCOORD5 = o5.xyzw;
					o.TEXCOORD6 = o6.xyz;
					return o;
			}
			#elif defined(UNITY_HDR_ON) && defined(_ALPHATEST_ON)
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
					o1.xy = v3.xy * _TextureArray_ST.xy + _TextureArray_ST.zw;
					o1.zw = v3.xy * _OcclusionMap_ST.xy + _OcclusionMap_ST.zw;
					r0.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r0.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r0.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					o2.xyz = r0.www * r0.xyz;
					o4.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD2 = o3.xyz;
					o.TEXCOORD4 = o4.xyzw;
					return o;
			}
			#elif defined(UNITY_HDR_ON) && defined(_EMISSION)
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
					o1.xy = v3.xy * _TextureArray_ST.xy + _TextureArray_ST.zw;
					o1.zw = v3.xy * _OcclusionMap_ST.xy + _OcclusionMap_ST.zw;
					r0.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r0.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r0.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					o2.xyz = r0.www * r0.xyz;
					o4.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD2 = o3.xyz;
					o.TEXCOORD4 = o4.xyzw;
					return o;
			}
			#elif defined(UNITY_HDR_ON) && defined(_METALLICGLOSSMAP)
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
				float2 TEXCOORD1 : TEXCOORD1;
				float3 TEXCOORD2 : TEXCOORD2;
				float3 TEXCOORD3 : TEXCOORD3;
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
					float4 r0 = 0, r1 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r1.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					o4.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xyzw = r1.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[0].xyzw * r1.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[2].xyzw * r1.zzzz + r0.xyzw;
					o0.xyzw = transpose(unity_MatrixVP)[3].xyzw * r1.wwww + r0.xyzw;
					o1.xy = v3.xy * _TextureArray_ST.xy + _TextureArray_ST.zw;
					o1.zw = v3.xy * _MetallicGlossMap_ST.xy + _MetallicGlossMap_ST.zw;
					o2.xy = v3.xy * _OcclusionMap_ST.xy + _OcclusionMap_ST.zw;
					r0.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r0.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r0.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					o3.xyz = r0.www * r0.xyz;
					o5.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xy;
					o.TEXCOORD2 = o3.xyz;
					o.TEXCOORD3 = o4.xyz;
					o.TEXCOORD5 = o5.xyzw;
					return o;
			}
			#elif defined(UNITY_HDR_ON) && defined(_NORMALMAP)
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
				float2 TEXCOORD1 : TEXCOORD1;
				float4 TEXCOORD2 : TEXCOORD2;
				float4 TEXCOORD3 : TEXCOORD3;
				float4 TEXCOORD4 : TEXCOORD4;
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
					o1.xy = v3.xy * _TextureArray_ST.xy + _TextureArray_ST.zw;
					o1.zw = v3.xy * _BumpMap_ST.xy + _BumpMap_ST.zw;
					o2.xy = v3.xy * _OcclusionMap_ST.xy + _OcclusionMap_ST.zw;
					o3.w = r0.x;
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
					o3.y = r3.x;
					o3.x = r2.z;
					o3.z = r1.y;
					o4.x = r2.x;
					o5.x = r2.y;
					o4.z = r1.z;
					o5.z = r1.x;
					o4.w = r0.y;
					o5.w = r0.z;
					o4.y = r3.y;
					o5.y = r3.z;
					o6.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xy;
					o.TEXCOORD2 = o3.xyzw;
					o.TEXCOORD3 = o4.xyzw;
					o.TEXCOORD4 = o5.xyzw;
					o.TEXCOORD6 = o6.xyzw;
					return o;
			}
			#elif defined(UNITY_HDR_ON) && defined(_SPECGLOSSMAP)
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
				float2 TEXCOORD1 : TEXCOORD1;
				float3 TEXCOORD2 : TEXCOORD2;
				float3 TEXCOORD3 : TEXCOORD3;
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
					float4 r0 = 0, r1 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r1.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					o4.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xyzw = r1.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[0].xyzw * r1.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[2].xyzw * r1.zzzz + r0.xyzw;
					o0.xyzw = transpose(unity_MatrixVP)[3].xyzw * r1.wwww + r0.xyzw;
					o1.xy = v3.xy * _TextureArray_ST.xy + _TextureArray_ST.zw;
					o1.zw = v3.xy * _SpecGlossMap_ST.xy + _SpecGlossMap_ST.zw;
					o2.xy = v3.xy * _OcclusionMap_ST.xy + _OcclusionMap_ST.zw;
					r0.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r0.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r0.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					o3.xyz = r0.www * r0.xyz;
					o5.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xy;
					o.TEXCOORD2 = o3.xyz;
					o.TEXCOORD3 = o4.xyz;
					o.TEXCOORD5 = o5.xyzw;
					return o;
			}
			#elif defined(_ALPHATEST_ON) && defined(_EMISSION)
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
					o1.xy = v3.xy * _TextureArray_ST.xy + _TextureArray_ST.zw;
					o1.zw = v3.xy * _OcclusionMap_ST.xy + _OcclusionMap_ST.zw;
					r0.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r0.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r0.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					o2.xyz = r0.www * r0.xyz;
					o4.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD2 = o3.xyz;
					o.TEXCOORD4 = o4.xyzw;
					return o;
			}
			#elif defined(_ALPHATEST_ON) && defined(_METALLICGLOSSMAP)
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
				float2 TEXCOORD1 : TEXCOORD1;
				float3 TEXCOORD2 : TEXCOORD2;
				float3 TEXCOORD3 : TEXCOORD3;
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
					float4 r0 = 0, r1 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r1.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					o4.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xyzw = r1.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[0].xyzw * r1.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[2].xyzw * r1.zzzz + r0.xyzw;
					o0.xyzw = transpose(unity_MatrixVP)[3].xyzw * r1.wwww + r0.xyzw;
					o1.xy = v3.xy * _TextureArray_ST.xy + _TextureArray_ST.zw;
					o1.zw = v3.xy * _MetallicGlossMap_ST.xy + _MetallicGlossMap_ST.zw;
					o2.xy = v3.xy * _OcclusionMap_ST.xy + _OcclusionMap_ST.zw;
					r0.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r0.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r0.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					o3.xyz = r0.www * r0.xyz;
					o5.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xy;
					o.TEXCOORD2 = o3.xyz;
					o.TEXCOORD3 = o4.xyz;
					o.TEXCOORD5 = o5.xyzw;
					return o;
			}
			#elif defined(_ALPHATEST_ON) && defined(_NORMALMAP)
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
				float2 TEXCOORD1 : TEXCOORD1;
				float4 TEXCOORD2 : TEXCOORD2;
				float4 TEXCOORD3 : TEXCOORD3;
				float4 TEXCOORD4 : TEXCOORD4;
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
					o1.xy = v3.xy * _TextureArray_ST.xy + _TextureArray_ST.zw;
					o1.zw = v3.xy * _BumpMap_ST.xy + _BumpMap_ST.zw;
					o2.xy = v3.xy * _OcclusionMap_ST.xy + _OcclusionMap_ST.zw;
					o3.w = r0.x;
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
					o3.y = r3.x;
					o3.x = r2.z;
					o3.z = r1.y;
					o4.x = r2.x;
					o5.x = r2.y;
					o4.z = r1.z;
					o5.z = r1.x;
					o4.w = r0.y;
					o5.w = r0.z;
					o4.y = r3.y;
					o5.y = r3.z;
					o6.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xy;
					o.TEXCOORD2 = o3.xyzw;
					o.TEXCOORD3 = o4.xyzw;
					o.TEXCOORD4 = o5.xyzw;
					o.TEXCOORD6 = o6.xyzw;
					return o;
			}
			#elif defined(_ALPHATEST_ON) && defined(_SPECGLOSSMAP)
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
				float2 TEXCOORD1 : TEXCOORD1;
				float3 TEXCOORD2 : TEXCOORD2;
				float3 TEXCOORD3 : TEXCOORD3;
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
					float4 r0 = 0, r1 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r1.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					o4.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xyzw = r1.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[0].xyzw * r1.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[2].xyzw * r1.zzzz + r0.xyzw;
					o0.xyzw = transpose(unity_MatrixVP)[3].xyzw * r1.wwww + r0.xyzw;
					o1.xy = v3.xy * _TextureArray_ST.xy + _TextureArray_ST.zw;
					o1.zw = v3.xy * _SpecGlossMap_ST.xy + _SpecGlossMap_ST.zw;
					o2.xy = v3.xy * _OcclusionMap_ST.xy + _OcclusionMap_ST.zw;
					r0.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r0.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r0.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					o3.xyz = r0.www * r0.xyz;
					o5.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xy;
					o.TEXCOORD2 = o3.xyz;
					o.TEXCOORD3 = o4.xyz;
					o.TEXCOORD5 = o5.xyzw;
					return o;
			}
			#elif defined(_EMISSION) && defined(_METALLICGLOSSMAP)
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
				float2 TEXCOORD1 : TEXCOORD1;
				float3 TEXCOORD2 : TEXCOORD2;
				float3 TEXCOORD3 : TEXCOORD3;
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
					float4 r0 = 0, r1 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r1.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					o4.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xyzw = r1.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[0].xyzw * r1.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[2].xyzw * r1.zzzz + r0.xyzw;
					o0.xyzw = transpose(unity_MatrixVP)[3].xyzw * r1.wwww + r0.xyzw;
					o1.xy = v3.xy * _TextureArray_ST.xy + _TextureArray_ST.zw;
					o1.zw = v3.xy * _MetallicGlossMap_ST.xy + _MetallicGlossMap_ST.zw;
					o2.xy = v3.xy * _OcclusionMap_ST.xy + _OcclusionMap_ST.zw;
					r0.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r0.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r0.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					o3.xyz = r0.www * r0.xyz;
					o5.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xy;
					o.TEXCOORD2 = o3.xyz;
					o.TEXCOORD3 = o4.xyz;
					o.TEXCOORD5 = o5.xyzw;
					return o;
			}
			#elif defined(_EMISSION) && defined(_NORMALMAP)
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
				float2 TEXCOORD1 : TEXCOORD1;
				float4 TEXCOORD2 : TEXCOORD2;
				float4 TEXCOORD3 : TEXCOORD3;
				float4 TEXCOORD4 : TEXCOORD4;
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
					o1.xy = v3.xy * _TextureArray_ST.xy + _TextureArray_ST.zw;
					o1.zw = v3.xy * _BumpMap_ST.xy + _BumpMap_ST.zw;
					o2.xy = v3.xy * _OcclusionMap_ST.xy + _OcclusionMap_ST.zw;
					o3.w = r0.x;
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
					o3.y = r3.x;
					o3.x = r2.z;
					o3.z = r1.y;
					o4.x = r2.x;
					o5.x = r2.y;
					o4.z = r1.z;
					o5.z = r1.x;
					o4.w = r0.y;
					o5.w = r0.z;
					o4.y = r3.y;
					o5.y = r3.z;
					o6.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xy;
					o.TEXCOORD2 = o3.xyzw;
					o.TEXCOORD3 = o4.xyzw;
					o.TEXCOORD4 = o5.xyzw;
					o.TEXCOORD6 = o6.xyzw;
					return o;
			}
			#elif defined(_EMISSION) && defined(_SPECGLOSSMAP)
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
				float2 TEXCOORD1 : TEXCOORD1;
				float3 TEXCOORD2 : TEXCOORD2;
				float3 TEXCOORD3 : TEXCOORD3;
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
					float4 r0 = 0, r1 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r1.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					o4.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xyzw = r1.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[0].xyzw * r1.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[2].xyzw * r1.zzzz + r0.xyzw;
					o0.xyzw = transpose(unity_MatrixVP)[3].xyzw * r1.wwww + r0.xyzw;
					o1.xy = v3.xy * _TextureArray_ST.xy + _TextureArray_ST.zw;
					o1.zw = v3.xy * _SpecGlossMap_ST.xy + _SpecGlossMap_ST.zw;
					o2.xy = v3.xy * _OcclusionMap_ST.xy + _OcclusionMap_ST.zw;
					r0.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r0.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r0.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					o3.xyz = r0.www * r0.xyz;
					o5.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xy;
					o.TEXCOORD2 = o3.xyz;
					o.TEXCOORD3 = o4.xyz;
					o.TEXCOORD5 = o5.xyzw;
					return o;
			}
			#elif defined(_METALLICGLOSSMAP) && defined(_NORMALMAP)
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
				float4 TEXCOORD4 : TEXCOORD4;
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
					o1.xy = v3.xy * _TextureArray_ST.xy + _TextureArray_ST.zw;
					o1.zw = v3.xy * _MetallicGlossMap_ST.xy + _MetallicGlossMap_ST.zw;
					o2.xy = v3.xy * _BumpMap_ST.xy + _BumpMap_ST.zw;
					o2.zw = v3.xy * _OcclusionMap_ST.xy + _OcclusionMap_ST.zw;
					o3.w = r0.x;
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
					o3.y = r3.x;
					o3.x = r2.z;
					o3.z = r1.y;
					o4.x = r2.x;
					o5.x = r2.y;
					o4.z = r1.z;
					o5.z = r1.x;
					o4.w = r0.y;
					o5.w = r0.z;
					o4.y = r3.y;
					o5.y = r3.z;
					o6.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xyzw;
					o.TEXCOORD2 = o3.xyzw;
					o.TEXCOORD3 = o4.xyzw;
					o.TEXCOORD4 = o5.xyzw;
					o.TEXCOORD6 = o6.xyzw;
					return o;
			}
			#elif defined(_METALLICGLOSSMAP) && defined(_SPECGLOSSMAP)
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
				float3 TEXCOORD2 : TEXCOORD2;
				float3 TEXCOORD3 : TEXCOORD3;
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
					float4 r0 = 0, r1 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r1.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					o4.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xyzw = r1.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[0].xyzw * r1.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[2].xyzw * r1.zzzz + r0.xyzw;
					o0.xyzw = transpose(unity_MatrixVP)[3].xyzw * r1.wwww + r0.xyzw;
					o1.xy = v3.xy * _TextureArray_ST.xy + _TextureArray_ST.zw;
					o1.zw = v3.xy * _SpecGlossMap_ST.xy + _SpecGlossMap_ST.zw;
					o2.xy = v3.xy * _MetallicGlossMap_ST.xy + _MetallicGlossMap_ST.zw;
					o2.zw = v3.xy * _OcclusionMap_ST.xy + _OcclusionMap_ST.zw;
					r0.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r0.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r0.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					o3.xyz = r0.www * r0.xyz;
					o5.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xyzw;
					o.TEXCOORD2 = o3.xyz;
					o.TEXCOORD3 = o4.xyz;
					o.TEXCOORD5 = o5.xyzw;
					return o;
			}
			#elif defined(_NORMALMAP) && defined(_SPECGLOSSMAP)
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
				float4 TEXCOORD4 : TEXCOORD4;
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
					o1.xy = v3.xy * _TextureArray_ST.xy + _TextureArray_ST.zw;
					o1.zw = v3.xy * _SpecGlossMap_ST.xy + _SpecGlossMap_ST.zw;
					o2.xy = v3.xy * _BumpMap_ST.xy + _BumpMap_ST.zw;
					o2.zw = v3.xy * _OcclusionMap_ST.xy + _OcclusionMap_ST.zw;
					o3.w = r0.x;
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
					o3.y = r3.x;
					o3.x = r2.z;
					o3.z = r1.y;
					o4.x = r2.x;
					o5.x = r2.y;
					o4.z = r1.z;
					o5.z = r1.x;
					o4.w = r0.y;
					o5.w = r0.z;
					o4.y = r3.y;
					o5.y = r3.z;
					o6.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xyzw;
					o.TEXCOORD2 = o3.xyzw;
					o.TEXCOORD3 = o4.xyzw;
					o.TEXCOORD4 = o5.xyzw;
					o.TEXCOORD6 = o6.xyzw;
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
				float4 TEXCOORD0 : TEXCOORD0;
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
					o1.xy = v3.xy * _TextureArray_ST.xy + _TextureArray_ST.zw;
					o1.zw = v3.xy * _OcclusionMap_ST.xy + _OcclusionMap_ST.zw;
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
					o.TEXCOORD0 = o1.xyzw;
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
				float4 TEXCOORD0 : TEXCOORD0;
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
					o1.xy = v3.xy * _TextureArray_ST.xy + _TextureArray_ST.zw;
					o1.zw = v3.xy * _OcclusionMap_ST.xy + _OcclusionMap_ST.zw;
					r0.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r0.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r0.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					o2.xyz = r0.www * r0.xyz;
					o4.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD2 = o3.xyz;
					o.TEXCOORD4 = o4.xyzw;
					return o;
			}
			#elif defined(_ALPHATEST_ON)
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
					o1.xy = v3.xy * _TextureArray_ST.xy + _TextureArray_ST.zw;
					o1.zw = v3.xy * _OcclusionMap_ST.xy + _OcclusionMap_ST.zw;
					r0.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r0.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r0.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					o2.xyz = r0.www * r0.xyz;
					o4.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD2 = o3.xyz;
					o.TEXCOORD4 = o4.xyzw;
					return o;
			}
			#elif defined(_EMISSION)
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
					o1.xy = v3.xy * _TextureArray_ST.xy + _TextureArray_ST.zw;
					o1.zw = v3.xy * _OcclusionMap_ST.xy + _OcclusionMap_ST.zw;
					r0.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r0.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r0.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					o2.xyz = r0.www * r0.xyz;
					o4.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD2 = o3.xyz;
					o.TEXCOORD4 = o4.xyzw;
					return o;
			}
			#elif defined(_METALLICGLOSSMAP)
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
				float2 TEXCOORD1 : TEXCOORD1;
				float3 TEXCOORD2 : TEXCOORD2;
				float3 TEXCOORD3 : TEXCOORD3;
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
					float4 r0 = 0, r1 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r1.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					o4.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xyzw = r1.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[0].xyzw * r1.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[2].xyzw * r1.zzzz + r0.xyzw;
					o0.xyzw = transpose(unity_MatrixVP)[3].xyzw * r1.wwww + r0.xyzw;
					o1.xy = v3.xy * _TextureArray_ST.xy + _TextureArray_ST.zw;
					o1.zw = v3.xy * _MetallicGlossMap_ST.xy + _MetallicGlossMap_ST.zw;
					o2.xy = v3.xy * _OcclusionMap_ST.xy + _OcclusionMap_ST.zw;
					r0.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r0.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r0.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					o3.xyz = r0.www * r0.xyz;
					o5.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xy;
					o.TEXCOORD2 = o3.xyz;
					o.TEXCOORD3 = o4.xyz;
					o.TEXCOORD5 = o5.xyzw;
					return o;
			}
			#elif defined(_NORMALMAP)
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
				float2 TEXCOORD1 : TEXCOORD1;
				float4 TEXCOORD2 : TEXCOORD2;
				float4 TEXCOORD3 : TEXCOORD3;
				float4 TEXCOORD4 : TEXCOORD4;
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
					o1.xy = v3.xy * _TextureArray_ST.xy + _TextureArray_ST.zw;
					o1.zw = v3.xy * _BumpMap_ST.xy + _BumpMap_ST.zw;
					o2.xy = v3.xy * _OcclusionMap_ST.xy + _OcclusionMap_ST.zw;
					o3.w = r0.x;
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
					o3.y = r3.x;
					o3.x = r2.z;
					o3.z = r1.y;
					o4.x = r2.x;
					o5.x = r2.y;
					o4.z = r1.z;
					o5.z = r1.x;
					o4.w = r0.y;
					o5.w = r0.z;
					o4.y = r3.y;
					o5.y = r3.z;
					o6.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xy;
					o.TEXCOORD2 = o3.xyzw;
					o.TEXCOORD3 = o4.xyzw;
					o.TEXCOORD4 = o5.xyzw;
					o.TEXCOORD6 = o6.xyzw;
					return o;
			}
			#elif defined(_SPECGLOSSMAP)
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
				float2 TEXCOORD1 : TEXCOORD1;
				float3 TEXCOORD2 : TEXCOORD2;
				float3 TEXCOORD3 : TEXCOORD3;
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
					float4 r0 = 0, r1 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r1.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					o4.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xyzw = r1.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[0].xyzw * r1.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[2].xyzw * r1.zzzz + r0.xyzw;
					o0.xyzw = transpose(unity_MatrixVP)[3].xyzw * r1.wwww + r0.xyzw;
					o1.xy = v3.xy * _TextureArray_ST.xy + _TextureArray_ST.zw;
					o1.zw = v3.xy * _SpecGlossMap_ST.xy + _SpecGlossMap_ST.zw;
					o2.xy = v3.xy * _OcclusionMap_ST.xy + _OcclusionMap_ST.zw;
					r0.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r0.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r0.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					o3.xyz = r0.www * r0.xyz;
					o5.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xy;
					o.TEXCOORD2 = o3.xyz;
					o.TEXCOORD3 = o4.xyz;
					o.TEXCOORD5 = o5.xyzw;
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
				float4 TEXCOORD0 : TEXCOORD0;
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
					o1.xy = v3.xy * _TextureArray_ST.xy + _TextureArray_ST.zw;
					o1.zw = v3.xy * _OcclusionMap_ST.xy + _OcclusionMap_ST.zw;
					r0.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r0.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r0.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					o2.xyz = r0.www * r0.xyz;
					o4.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD2 = o3.xyz;
					o.TEXCOORD4 = o4.xyzw;
					return o;
			}
			#endif

			#if defined(LIGHTPROBE_SH) && defined(UNITY_HDR_ON) && defined(_ALPHATEST_ON) && defined(_EMISSION) && defined(_METALLICGLOSSMAP) && defined(_NORMALMAP) && defined(_SPECGLOSSMAP)
			void frag(v2f i, out float4 o0 : SV_Target0, out float4 o1 : SV_Target1, out float4 o2 : SV_Target2, out float4 o3 : SV_Target3)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					float4 v2 = 0;
					float4 v3 = 0;
					float4 v4 = 0;
					float4 v5 = 0;
					float4 v6 = 0;
					float4 v7 = 0;
					float4 v8 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xyzw = i.TEXCOORD0;
					v2.xyzw = i.TEXCOORD1;
					v3.xy = i.TEXCOORD2;
					v4.xyzw = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD4;
					v6.xyzw = i.TEXCOORD5;
					v7.xyzw = i.TEXCOORD7;
					v8.xyz = i.TEXCOORD8;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0, r7 = 0;
					r0.xy = v1.xy;
					r0.z = _TextureIndex.x;
					r0.xyzw = _TextureArray.Sample(sampler_TextureArray, r0.xyz).xyzw;
					r1.x = r0.w + -_Cutoff.x;
					r1.x = asfloat((uint)((r1.x) < (0)) * 0xffffffffu);
					if (asuint(r1.x) != 0u) discard;
					r0.xyz = r0.xyz * _Color.xyz;
					r1.xyz = r0.www * r0.xyz;
					r2.xyzw = _MetallicGlossMap.Sample(sampler_MetallicGlossMap, v2.xy).xyzw;
					r3.xyzw = _SpecGlossMap.Sample(sampler_SpecGlossMap, v1.zw).xyzw;
					o1.w = -r3.x + 1.0;
					r3.xyzw = _BumpMap.Sample(sampler_BumpMap, v2.zw).xyzw;
					r3.x = r3.w * r3.x;
					r2.yz = r3.xy * (float2)2.0 + (float2)-1.0;
					r3.xy = r2.yz * _BumpScale.xx;
					r1.w = dot(r3.xy, r3.xy);
					r1.w = min(r1.w, 1.0);
					r1.w = -r1.w + 1.0;
					r3.z = sqrt(r1.w);
					r4.xyzw = _OcclusionMap.Sample(sampler_OcclusionMap, v3.xy).xyzw;
					r1.w = r4.y + -1.0;
					r4.w = _OcclusionStrength.x * r1.w + 1.0;
					r5.x = dot(v4.xyz, r3.xyz);
					r5.y = dot(v5.xyz, r3.xyz);
					r5.z = dot(v6.xyz, r3.xyz);
					r1.w = dot(r5.xyz, r5.xyz);
					r1.w = rsqrt(r1.w);
					r3.xyz = r1.www * r5.xyz;
					r1.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r1.w) != 0u)
					{
						r1.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r2.yzw = v5.www * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r2.yzw = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v4.www + r2.yzw;
						r2.yzw = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v6.www + r2.yzw;
						r2.yzw = r2.yzw + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r5.y = v4.w;
						r5.z = v5.w;
						r5.w = v6.w;
						r2.yzw = (asuint(r1.www) != 0u) ? r2.yzw : r5.yzw;
						r2.yzw = r2.yzw + -unity_ProbeVolumeMin.xyz;
						r5.yzw = r2.yzw * unity_ProbeVolumeSizeInv.xyz;
						r1.w = r5.y * 0.25;
						r2.y = unity_ProbeVolumeParams.z * 0.5;
						r2.z = -unity_ProbeVolumeParams.z * 0.5 + 0.25;
						r1.w = max(r1.w, r2.y);
						r5.x = min(r2.z, r1.w);
						r6.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r5.xzw).xyzw;
						r2.yzw = r5.xzw + float3(0.25, 0, 0);
						r7.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.yzw).xyzw;
						r2.yzw = r5.xzw + float3(0.5, 0, 0);
						r5.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.yzw).xyzw;
						r3.w = 1.0;
						r6.x = dot(r6.xyzw, r3.xyzw);
						r6.y = dot(r7.xyzw, r3.xyzw);
						r6.z = dot(r5.xyzw, r3.xyzw);
					}
					else
					{
						r3.w = 1.0;
						r6.x = dot(unity_SHAr.xyzw, r3.xyzw);
						r6.y = dot(unity_SHAg.xyzw, r3.xyzw);
						r6.z = dot(unity_SHAb.xyzw, r3.xyzw);
					}
					r2.yzw = r6.xyz + v8.xyz;
					r2.yzw = max(r2.yzw, (float3)0);
					r2.yzw = r4.www * r2.yzw;
					r5.xyz = r0.xyz * r0.www + (float3)-0.04;
					o1.xyz = r2.xxx * r5.xyz + (float3)0.04;
					r0.w = -r2.x * 0.96 + 0.96;
					r4.xyz = r0.www * r1.xyz;
					r1.xyz = r2.yzw * r4.xyz;
					o2.xyz = r3.xyz * (float3)0.5 + (float3)0.5;
					o3.xyz = r0.xyz * _EmissionColor.xyz + r1.xyz;
					o0.xyzw = r4.xyzw;
					o2.w = 1.0;
					o3.w = 1.0;
			}
			#elif defined(LIGHTPROBE_SH) && defined(UNITY_HDR_ON) && defined(_ALPHATEST_ON) && defined(_EMISSION) && defined(_METALLICGLOSSMAP) && defined(_NORMALMAP)
			void frag(v2f i, out float4 o0 : SV_Target0, out float4 o1 : SV_Target1, out float4 o2 : SV_Target2, out float4 o3 : SV_Target3)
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
					v1.xyzw = i.TEXCOORD0;
					v2.xyzw = i.TEXCOORD1;
					v3.xyzw = i.TEXCOORD2;
					v4.xyzw = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD4;
					v6.xyzw = i.TEXCOORD6;
					v7.xyz = i.TEXCOORD7;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0, r7 = 0;
					r0.xy = v1.xy;
					r0.z = _TextureIndex.x;
					r0.xyzw = _TextureArray.Sample(sampler_TextureArray, r0.xyz).xyzw;
					r1.x = r0.w + -_Cutoff.x;
					r1.x = asfloat((uint)((r1.x) < (0)) * 0xffffffffu);
					if (asuint(r1.x) != 0u) discard;
					r0.xyz = r0.xyz * _Color.xyz;
					r1.xyz = r0.www * r0.xyz;
					r2.xyzw = _MetallicGlossMap.Sample(sampler_MetallicGlossMap, v1.zw).xyzw;
					o1.w = -_Glossiness.x + 1.0;
					r3.xyzw = _BumpMap.Sample(sampler_BumpMap, v2.xy).xyzw;
					r3.x = r3.w * r3.x;
					r2.yz = r3.xy * (float2)2.0 + (float2)-1.0;
					r3.xy = r2.yz * _BumpScale.xx;
					r1.w = dot(r3.xy, r3.xy);
					r1.w = min(r1.w, 1.0);
					r1.w = -r1.w + 1.0;
					r3.z = sqrt(r1.w);
					r4.xyzw = _OcclusionMap.Sample(sampler_OcclusionMap, v2.zw).xyzw;
					r1.w = r4.y + -1.0;
					r4.w = _OcclusionStrength.x * r1.w + 1.0;
					r5.x = dot(v3.xyz, r3.xyz);
					r5.y = dot(v4.xyz, r3.xyz);
					r5.z = dot(v5.xyz, r3.xyz);
					r1.w = dot(r5.xyz, r5.xyz);
					r1.w = rsqrt(r1.w);
					r3.xyz = r1.www * r5.xyz;
					r1.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r1.w) != 0u)
					{
						r1.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r2.yzw = v4.www * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r2.yzw = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v3.www + r2.yzw;
						r2.yzw = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v5.www + r2.yzw;
						r2.yzw = r2.yzw + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r5.y = v3.w;
						r5.z = v4.w;
						r5.w = v5.w;
						r2.yzw = (asuint(r1.www) != 0u) ? r2.yzw : r5.yzw;
						r2.yzw = r2.yzw + -unity_ProbeVolumeMin.xyz;
						r5.yzw = r2.yzw * unity_ProbeVolumeSizeInv.xyz;
						r1.w = r5.y * 0.25;
						r2.y = unity_ProbeVolumeParams.z * 0.5;
						r2.z = -unity_ProbeVolumeParams.z * 0.5 + 0.25;
						r1.w = max(r1.w, r2.y);
						r5.x = min(r2.z, r1.w);
						r6.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r5.xzw).xyzw;
						r2.yzw = r5.xzw + float3(0.25, 0, 0);
						r7.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.yzw).xyzw;
						r2.yzw = r5.xzw + float3(0.5, 0, 0);
						r5.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.yzw).xyzw;
						r3.w = 1.0;
						r6.x = dot(r6.xyzw, r3.xyzw);
						r6.y = dot(r7.xyzw, r3.xyzw);
						r6.z = dot(r5.xyzw, r3.xyzw);
					}
					else
					{
						r3.w = 1.0;
						r6.x = dot(unity_SHAr.xyzw, r3.xyzw);
						r6.y = dot(unity_SHAg.xyzw, r3.xyzw);
						r6.z = dot(unity_SHAb.xyzw, r3.xyzw);
					}
					r2.yzw = r6.xyz + v7.xyz;
					r2.yzw = max(r2.yzw, (float3)0);
					r2.yzw = r4.www * r2.yzw;
					r5.xyz = r0.xyz * r0.www + (float3)-0.04;
					o1.xyz = r2.xxx * r5.xyz + (float3)0.04;
					r0.w = -r2.x * 0.96 + 0.96;
					r4.xyz = r0.www * r1.xyz;
					r1.xyz = r2.yzw * r4.xyz;
					o2.xyz = r3.xyz * (float3)0.5 + (float3)0.5;
					o3.xyz = r0.xyz * _EmissionColor.xyz + r1.xyz;
					o0.xyzw = r4.xyzw;
					o2.w = 1.0;
					o3.w = 1.0;
			}
			#elif defined(LIGHTPROBE_SH) && defined(UNITY_HDR_ON) && defined(_ALPHATEST_ON) && defined(_EMISSION) && defined(_METALLICGLOSSMAP) && defined(_SPECGLOSSMAP)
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
					v3.xyz = i.TEXCOORD2;
					v4.xyz = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD5;
					v6.xyz = i.TEXCOORD6;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0, r7 = 0;
					r0.xy = v1.xy;
					r0.z = _TextureIndex.x;
					r0.xyzw = _TextureArray.Sample(sampler_TextureArray, r0.xyz).xyzw;
					r1.x = r0.w + -_Cutoff.x;
					r1.x = asfloat((uint)((r1.x) < (0)) * 0xffffffffu);
					if (asuint(r1.x) != 0u) discard;
					r0.xyz = r0.xyz * _Color.xyz;
					r1.xyz = r0.www * r0.xyz;
					r2.xyzw = _MetallicGlossMap.Sample(sampler_MetallicGlossMap, v2.xy).xyzw;
					r3.xyzw = _SpecGlossMap.Sample(sampler_SpecGlossMap, v1.zw).xyzw;
					o1.w = -r3.x + 1.0;
					r3.xyzw = _OcclusionMap.Sample(sampler_OcclusionMap, v2.zw).xyzw;
					r1.w = r3.y + -1.0;
					r3.w = _OcclusionStrength.x * r1.w + 1.0;
					r1.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r1.w) != 0u)
					{
						r1.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r2.yzw = v4.yyy * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r2.yzw = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v4.xxx + r2.yzw;
						r2.yzw = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v4.zzz + r2.yzw;
						r2.yzw = r2.yzw + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r2.yzw = (asuint(r1.www) != 0u) ? r2.yzw : v4.xyz;
						r2.yzw = r2.yzw + -unity_ProbeVolumeMin.xyz;
						r4.yzw = r2.yzw * unity_ProbeVolumeSizeInv.xyz;
						r1.w = r4.y * 0.25;
						r2.y = unity_ProbeVolumeParams.z * 0.5;
						r2.z = -unity_ProbeVolumeParams.z * 0.5 + 0.25;
						r1.w = max(r1.w, r2.y);
						r4.x = min(r2.z, r1.w);
						r5.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r4.xzw).xyzw;
						r2.yzw = r4.xzw + float3(0.25, 0, 0);
						r6.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.yzw).xyzw;
						r2.yzw = r4.xzw + float3(0.5, 0, 0);
						r4.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.yzw).xyzw;
						r7.xyz = v3.xyz;
						r7.w = 1.0;
						r5.x = dot(r5.xyzw, r7.xyzw);
						r5.y = dot(r6.xyzw, r7.xyzw);
						r5.z = dot(r4.xyzw, r7.xyzw);
					}
					else
					{
						r4.xyz = v3.xyz;
						r4.w = 1.0;
						r5.x = dot(unity_SHAr.xyzw, r4.xyzw);
						r5.y = dot(unity_SHAg.xyzw, r4.xyzw);
						r5.z = dot(unity_SHAb.xyzw, r4.xyzw);
					}
					r2.yzw = r5.xyz + v6.xyz;
					r2.yzw = max(r2.yzw, (float3)0);
					r2.yzw = r3.www * r2.yzw;
					r4.xyz = r0.xyz * r0.www + (float3)-0.04;
					o1.xyz = r2.xxx * r4.xyz + (float3)0.04;
					r0.w = -r2.x * 0.96 + 0.96;
					r3.xyz = r0.www * r1.xyz;
					r1.xyz = r2.yzw * r3.xyz;
					o3.xyz = r0.xyz * _EmissionColor.xyz + r1.xyz;
					o0.xyzw = r3.xyzw;
					o2.xyz = v3.xyz * (float3)0.5 + (float3)0.5;
					o2.w = 1.0;
					o3.w = 1.0;
			}
			#elif defined(LIGHTPROBE_SH) && defined(UNITY_HDR_ON) && defined(_ALPHATEST_ON) && defined(_EMISSION) && defined(_NORMALMAP) && defined(_SPECGLOSSMAP)
			void frag(v2f i, out float4 o0 : SV_Target0, out float4 o1 : SV_Target1, out float4 o2 : SV_Target2, out float4 o3 : SV_Target3)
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
					v1.xyzw = i.TEXCOORD0;
					v2.xyzw = i.TEXCOORD1;
					v3.xyzw = i.TEXCOORD2;
					v4.xyzw = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD4;
					v6.xyzw = i.TEXCOORD6;
					v7.xyz = i.TEXCOORD7;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0;
					r0.xy = v1.xy;
					r0.z = _TextureIndex.x;
					r0.xyzw = _TextureArray.Sample(sampler_TextureArray, r0.xyz).xyzw;
					r1.x = r0.w + -_Cutoff.x;
					r1.x = asfloat((uint)((r1.x) < (0)) * 0xffffffffu);
					if (asuint(r1.x) != 0u) discard;
					r0.xyz = r0.xyz * _Color.xyz;
					r1.xyz = r0.www * r0.xyz;
					r2.xyzw = _SpecGlossMap.Sample(sampler_SpecGlossMap, v1.zw).xyzw;
					o1.w = -r2.x + 1.0;
					r2.xyzw = _BumpMap.Sample(sampler_BumpMap, v2.xy).xyzw;
					r2.x = r2.w * r2.x;
					r2.xy = r2.xy * (float2)2.0 + (float2)-1.0;
					r2.xy = r2.xy * _BumpScale.xx;
					r1.w = dot(r2.xy, r2.xy);
					r1.w = min(r1.w, 1.0);
					r1.w = -r1.w + 1.0;
					r2.z = sqrt(r1.w);
					r3.xyzw = _OcclusionMap.Sample(sampler_OcclusionMap, v2.zw).xyzw;
					r1.w = r3.y + -1.0;
					r3.w = _OcclusionStrength.x * r1.w + 1.0;
					r4.x = dot(v3.xyz, r2.xyz);
					r4.y = dot(v4.xyz, r2.xyz);
					r4.z = dot(v5.xyz, r2.xyz);
					r1.w = dot(r4.xyz, r4.xyz);
					r1.w = rsqrt(r1.w);
					r2.xyz = r1.www * r4.xyz;
					r1.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r1.w) != 0u)
					{
						r1.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r4.xyz = v4.www * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r4.xyz = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v3.www + r4.xyz;
						r4.xyz = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v5.www + r4.xyz;
						r4.xyz = r4.xyz + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r5.y = v3.w;
						r5.z = v4.w;
						r5.w = v5.w;
						r4.xyz = (asuint(r1.www) != 0u) ? r4.xyz : r5.yzw;
						r4.xyz = r4.xyz + -unity_ProbeVolumeMin.xyz;
						r4.yzw = r4.xyz * unity_ProbeVolumeSizeInv.xyz;
						r1.w = r4.y * 0.25;
						r4.y = unity_ProbeVolumeParams.z * 0.5;
						r5.x = -unity_ProbeVolumeParams.z * 0.5 + 0.25;
						r1.w = max(r1.w, r4.y);
						r4.x = min(r5.x, r1.w);
						r5.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r4.xzw).xyzw;
						r6.xyz = r4.xzw + float3(0.25, 0, 0);
						r6.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r6.xyz).xyzw;
						r4.xyz = r4.xzw + float3(0.5, 0, 0);
						r4.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r4.xyz).xyzw;
						r2.w = 1.0;
						r5.x = dot(r5.xyzw, r2.xyzw);
						r5.y = dot(r6.xyzw, r2.xyzw);
						r5.z = dot(r4.xyzw, r2.xyzw);
					}
					else
					{
						r2.w = 1.0;
						r5.x = dot(unity_SHAr.xyzw, r2.xyzw);
						r5.y = dot(unity_SHAg.xyzw, r2.xyzw);
						r5.z = dot(unity_SHAb.xyzw, r2.xyzw);
					}
					r4.xyz = r5.xyz + v7.xyz;
					r4.xyz = max(r4.xyz, (float3)0);
					r4.xyz = r3.www * r4.xyz;
					r5.xyz = r0.xyz * r0.www + (float3)-0.04;
					o1.xyz = _Metallic.xxx * r5.xyz + (float3)0.04;
					r0.w = -_Metallic.x * 0.96 + 0.96;
					r3.xyz = r0.www * r1.xyz;
					r1.xyz = r4.xyz * r3.xyz;
					o2.xyz = r2.xyz * (float3)0.5 + (float3)0.5;
					o3.xyz = r0.xyz * _EmissionColor.xyz + r1.xyz;
					o0.xyzw = r3.xyzw;
					o2.w = 1.0;
					o3.w = 1.0;
			}
			#elif defined(LIGHTPROBE_SH) && defined(UNITY_HDR_ON) && defined(_ALPHATEST_ON) && defined(_METALLICGLOSSMAP) && defined(_NORMALMAP) && defined(_SPECGLOSSMAP)
			void frag(v2f i, out float4 o0 : SV_Target0, out float4 o1 : SV_Target1, out float4 o2 : SV_Target2, out float4 o3 : SV_Target3)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					float4 v2 = 0;
					float4 v3 = 0;
					float4 v4 = 0;
					float4 v5 = 0;
					float4 v6 = 0;
					float4 v7 = 0;
					float4 v8 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xyzw = i.TEXCOORD0;
					v2.xyzw = i.TEXCOORD1;
					v3.xy = i.TEXCOORD2;
					v4.xyzw = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD4;
					v6.xyzw = i.TEXCOORD5;
					v7.xyzw = i.TEXCOORD7;
					v8.xyz = i.TEXCOORD8;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0, r7 = 0;
					r0.xy = v1.xy;
					r0.z = _TextureIndex.x;
					r0.xyzw = _TextureArray.Sample(sampler_TextureArray, r0.xyz).xyzw;
					r0.w = r0.w + -_Cutoff.x;
					r0.w = asfloat((uint)((r0.w) < (0)) * 0xffffffffu);
					if (asuint(r0.w) != 0u) discard;
					r1.xyz = r0.xyz * _Color.xyz;
					r2.xyzw = _MetallicGlossMap.Sample(sampler_MetallicGlossMap, v2.xy).xyzw;
					r3.xyzw = _SpecGlossMap.Sample(sampler_SpecGlossMap, v1.zw).xyzw;
					o1.w = -r3.x + 1.0;
					r3.xyzw = _BumpMap.Sample(sampler_BumpMap, v2.zw).xyzw;
					r3.x = r3.w * r3.x;
					r2.yz = r3.xy * (float2)2.0 + (float2)-1.0;
					r3.xy = r2.yz * _BumpScale.xx;
					r0.w = dot(r3.xy, r3.xy);
					r0.w = min(r0.w, 1.0);
					r0.w = -r0.w + 1.0;
					r3.z = sqrt(r0.w);
					r4.xyzw = _OcclusionMap.Sample(sampler_OcclusionMap, v3.xy).xyzw;
					r0.w = r4.y + -1.0;
					r4.w = _OcclusionStrength.x * r0.w + 1.0;
					r5.x = dot(v4.xyz, r3.xyz);
					r5.y = dot(v5.xyz, r3.xyz);
					r5.z = dot(v6.xyz, r3.xyz);
					r0.w = dot(r5.xyz, r5.xyz);
					r0.w = rsqrt(r0.w);
					r3.xyz = r0.www * r5.xyz;
					r0.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r0.w) != 0u)
					{
						r0.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r2.yzw = v5.www * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r2.yzw = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v4.www + r2.yzw;
						r2.yzw = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v6.www + r2.yzw;
						r2.yzw = r2.yzw + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r5.y = v4.w;
						r5.z = v5.w;
						r5.w = v6.w;
						r2.yzw = (asuint(r0.www) != 0u) ? r2.yzw : r5.yzw;
						r2.yzw = r2.yzw + -unity_ProbeVolumeMin.xyz;
						r5.yzw = r2.yzw * unity_ProbeVolumeSizeInv.xyz;
						r0.w = r5.y * 0.25;
						r1.w = unity_ProbeVolumeParams.z * 0.5;
						r2.y = -unity_ProbeVolumeParams.z * 0.5 + 0.25;
						r0.w = max(r0.w, r1.w);
						r5.x = min(r2.y, r0.w);
						r6.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r5.xzw).xyzw;
						r2.yzw = r5.xzw + float3(0.25, 0, 0);
						r7.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.yzw).xyzw;
						r2.yzw = r5.xzw + float3(0.5, 0, 0);
						r5.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.yzw).xyzw;
						r3.w = 1.0;
						r6.x = dot(r6.xyzw, r3.xyzw);
						r6.y = dot(r7.xyzw, r3.xyzw);
						r6.z = dot(r5.xyzw, r3.xyzw);
					}
					else
					{
						r3.w = 1.0;
						r6.x = dot(unity_SHAr.xyzw, r3.xyzw);
						r6.y = dot(unity_SHAg.xyzw, r3.xyzw);
						r6.z = dot(unity_SHAb.xyzw, r3.xyzw);
					}
					r2.yzw = r6.xyz + v8.xyz;
					r2.yzw = max(r2.yzw, (float3)0);
					r2.yzw = r4.www * r2.yzw;
					r0.xyz = r0.xyz * _Color.xyz + (float3)-0.04;
					o1.xyz = r2.xxx * r0.xyz + (float3)0.04;
					r0.x = -r2.x * 0.96 + 0.96;
					r4.xyz = r0.xxx * r1.xyz;
					o3.xyz = r2.yzw * r4.xyz;
					o2.xyz = r3.xyz * (float3)0.5 + (float3)0.5;
					o0.xyzw = r4.xyzw;
					o2.w = 1.0;
					o3.w = 1.0;
			}
			#elif defined(LIGHTPROBE_SH) && defined(UNITY_HDR_ON) && defined(_EMISSION) && defined(_METALLICGLOSSMAP) && defined(_NORMALMAP) && defined(_SPECGLOSSMAP)
			void frag(v2f i, out float4 o0 : SV_Target0, out float4 o1 : SV_Target1, out float4 o2 : SV_Target2, out float4 o3 : SV_Target3)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					float4 v2 = 0;
					float4 v3 = 0;
					float4 v4 = 0;
					float4 v5 = 0;
					float4 v6 = 0;
					float4 v7 = 0;
					float4 v8 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xyzw = i.TEXCOORD0;
					v2.xyzw = i.TEXCOORD1;
					v3.xy = i.TEXCOORD2;
					v4.xyzw = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD4;
					v6.xyzw = i.TEXCOORD5;
					v7.xyzw = i.TEXCOORD7;
					v8.xyz = i.TEXCOORD8;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0, r7 = 0;
					r0.xy = v1.xy;
					r0.z = _TextureIndex.x;
					r0.xyzw = _TextureArray.Sample(sampler_TextureArray, r0.xyz).xyzw;
					r0.xyz = r0.xyz * _Color.xyz;
					r1.xyz = r0.www * r0.xyz;
					r2.xyzw = _MetallicGlossMap.Sample(sampler_MetallicGlossMap, v2.xy).xyzw;
					r3.xyzw = _SpecGlossMap.Sample(sampler_SpecGlossMap, v1.zw).xyzw;
					o1.w = -r3.x + 1.0;
					r3.xyzw = _BumpMap.Sample(sampler_BumpMap, v2.zw).xyzw;
					r3.x = r3.w * r3.x;
					r2.yz = r3.xy * (float2)2.0 + (float2)-1.0;
					r3.xy = r2.yz * _BumpScale.xx;
					r1.w = dot(r3.xy, r3.xy);
					r1.w = min(r1.w, 1.0);
					r1.w = -r1.w + 1.0;
					r3.z = sqrt(r1.w);
					r4.xyzw = _OcclusionMap.Sample(sampler_OcclusionMap, v3.xy).xyzw;
					r1.w = r4.y + -1.0;
					r4.w = _OcclusionStrength.x * r1.w + 1.0;
					r5.x = dot(v4.xyz, r3.xyz);
					r5.y = dot(v5.xyz, r3.xyz);
					r5.z = dot(v6.xyz, r3.xyz);
					r1.w = dot(r5.xyz, r5.xyz);
					r1.w = rsqrt(r1.w);
					r3.xyz = r1.www * r5.xyz;
					r1.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r1.w) != 0u)
					{
						r1.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r2.yzw = v5.www * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r2.yzw = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v4.www + r2.yzw;
						r2.yzw = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v6.www + r2.yzw;
						r2.yzw = r2.yzw + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r5.y = v4.w;
						r5.z = v5.w;
						r5.w = v6.w;
						r2.yzw = (asuint(r1.www) != 0u) ? r2.yzw : r5.yzw;
						r2.yzw = r2.yzw + -unity_ProbeVolumeMin.xyz;
						r5.yzw = r2.yzw * unity_ProbeVolumeSizeInv.xyz;
						r1.w = r5.y * 0.25;
						r2.y = unity_ProbeVolumeParams.z * 0.5;
						r2.z = -unity_ProbeVolumeParams.z * 0.5 + 0.25;
						r1.w = max(r1.w, r2.y);
						r5.x = min(r2.z, r1.w);
						r6.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r5.xzw).xyzw;
						r2.yzw = r5.xzw + float3(0.25, 0, 0);
						r7.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.yzw).xyzw;
						r2.yzw = r5.xzw + float3(0.5, 0, 0);
						r5.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.yzw).xyzw;
						r3.w = 1.0;
						r6.x = dot(r6.xyzw, r3.xyzw);
						r6.y = dot(r7.xyzw, r3.xyzw);
						r6.z = dot(r5.xyzw, r3.xyzw);
					}
					else
					{
						r3.w = 1.0;
						r6.x = dot(unity_SHAr.xyzw, r3.xyzw);
						r6.y = dot(unity_SHAg.xyzw, r3.xyzw);
						r6.z = dot(unity_SHAb.xyzw, r3.xyzw);
					}
					r2.yzw = r6.xyz + v8.xyz;
					r2.yzw = max(r2.yzw, (float3)0);
					r2.yzw = r4.www * r2.yzw;
					r5.xyz = r0.xyz * r0.www + (float3)-0.04;
					o1.xyz = r2.xxx * r5.xyz + (float3)0.04;
					r0.w = -r2.x * 0.96 + 0.96;
					r4.xyz = r0.www * r1.xyz;
					r1.xyz = r2.yzw * r4.xyz;
					o2.xyz = r3.xyz * (float3)0.5 + (float3)0.5;
					o3.xyz = r0.xyz * _EmissionColor.xyz + r1.xyz;
					o0.xyzw = r4.xyzw;
					o2.w = 1.0;
					o3.w = 1.0;
			}
			#elif defined(LIGHTPROBE_SH) && defined(_ALPHATEST_ON) && defined(_EMISSION) && defined(_METALLICGLOSSMAP) && defined(_NORMALMAP) && defined(_SPECGLOSSMAP)
			void frag(v2f i, out float4 o0 : SV_Target0, out float4 o1 : SV_Target1, out float4 o2 : SV_Target2, out float4 o3 : SV_Target3)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					float4 v2 = 0;
					float4 v3 = 0;
					float4 v4 = 0;
					float4 v5 = 0;
					float4 v6 = 0;
					float4 v7 = 0;
					float4 v8 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xyzw = i.TEXCOORD0;
					v2.xyzw = i.TEXCOORD1;
					v3.xy = i.TEXCOORD2;
					v4.xyzw = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD4;
					v6.xyzw = i.TEXCOORD5;
					v7.xyzw = i.TEXCOORD7;
					v8.xyz = i.TEXCOORD8;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0, r7 = 0;
					r0.xy = v1.xy;
					r0.z = _TextureIndex.x;
					r0.xyzw = _TextureArray.Sample(sampler_TextureArray, r0.xyz).xyzw;
					r1.x = r0.w + -_Cutoff.x;
					r1.x = asfloat((uint)((r1.x) < (0)) * 0xffffffffu);
					if (asuint(r1.x) != 0u) discard;
					r0.xyz = r0.xyz * _Color.xyz;
					r1.xyz = r0.www * r0.xyz;
					r2.xyzw = _MetallicGlossMap.Sample(sampler_MetallicGlossMap, v2.xy).xyzw;
					r3.xyzw = _SpecGlossMap.Sample(sampler_SpecGlossMap, v1.zw).xyzw;
					o1.w = -r3.x + 1.0;
					r3.xyzw = _BumpMap.Sample(sampler_BumpMap, v2.zw).xyzw;
					r3.x = r3.w * r3.x;
					r2.yz = r3.xy * (float2)2.0 + (float2)-1.0;
					r3.xy = r2.yz * _BumpScale.xx;
					r1.w = dot(r3.xy, r3.xy);
					r1.w = min(r1.w, 1.0);
					r1.w = -r1.w + 1.0;
					r3.z = sqrt(r1.w);
					r4.xyzw = _OcclusionMap.Sample(sampler_OcclusionMap, v3.xy).xyzw;
					r1.w = r4.y + -1.0;
					r4.w = _OcclusionStrength.x * r1.w + 1.0;
					r5.x = dot(v4.xyz, r3.xyz);
					r5.y = dot(v5.xyz, r3.xyz);
					r5.z = dot(v6.xyz, r3.xyz);
					r1.w = dot(r5.xyz, r5.xyz);
					r1.w = rsqrt(r1.w);
					r3.xyz = r1.www * r5.xyz;
					r1.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r1.w) != 0u)
					{
						r1.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r2.yzw = v5.www * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r2.yzw = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v4.www + r2.yzw;
						r2.yzw = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v6.www + r2.yzw;
						r2.yzw = r2.yzw + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r5.y = v4.w;
						r5.z = v5.w;
						r5.w = v6.w;
						r2.yzw = (asuint(r1.www) != 0u) ? r2.yzw : r5.yzw;
						r2.yzw = r2.yzw + -unity_ProbeVolumeMin.xyz;
						r5.yzw = r2.yzw * unity_ProbeVolumeSizeInv.xyz;
						r1.w = r5.y * 0.25;
						r2.y = unity_ProbeVolumeParams.z * 0.5;
						r2.z = -unity_ProbeVolumeParams.z * 0.5 + 0.25;
						r1.w = max(r1.w, r2.y);
						r5.x = min(r2.z, r1.w);
						r6.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r5.xzw).xyzw;
						r2.yzw = r5.xzw + float3(0.25, 0, 0);
						r7.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.yzw).xyzw;
						r2.yzw = r5.xzw + float3(0.5, 0, 0);
						r5.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.yzw).xyzw;
						r3.w = 1.0;
						r6.x = dot(r6.xyzw, r3.xyzw);
						r6.y = dot(r7.xyzw, r3.xyzw);
						r6.z = dot(r5.xyzw, r3.xyzw);
					}
					else
					{
						r3.w = 1.0;
						r6.x = dot(unity_SHAr.xyzw, r3.xyzw);
						r6.y = dot(unity_SHAg.xyzw, r3.xyzw);
						r6.z = dot(unity_SHAb.xyzw, r3.xyzw);
					}
					r2.yzw = r6.xyz + v8.xyz;
					r2.yzw = max(r2.yzw, (float3)0);
					r2.yzw = r4.www * r2.yzw;
					r5.xyz = r0.xyz * r0.www + (float3)-0.04;
					o1.xyz = r2.xxx * r5.xyz + (float3)0.04;
					r0.w = -r2.x * 0.96 + 0.96;
					r4.xyz = r0.www * r1.xyz;
					r1.xyz = r2.yzw * r4.xyz;
					o2.xyz = r3.xyz * (float3)0.5 + (float3)0.5;
					r0.xyz = r0.xyz * _EmissionColor.xyz + r1.xyz;
					o3.xyz = exp2(-r0.xyz);
					o0.xyzw = r4.xyzw;
					o2.w = 1.0;
					o3.w = 1.0;
			}
			#elif defined(UNITY_HDR_ON) && defined(_ALPHATEST_ON) && defined(_EMISSION) && defined(_METALLICGLOSSMAP) && defined(_NORMALMAP) && defined(_SPECGLOSSMAP)
			void frag(v2f i, out float4 o0 : SV_Target0, out float4 o1 : SV_Target1, out float4 o2 : SV_Target2, out float4 o3 : SV_Target3)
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
					v1.xyzw = i.TEXCOORD0;
					v2.xyzw = i.TEXCOORD1;
					v3.xy = i.TEXCOORD2;
					v4.xyzw = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD4;
					v6.xyzw = i.TEXCOORD5;
					v7.xyzw = i.TEXCOORD7;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0;
					r0.xy = v1.xy;
					r0.z = _TextureIndex.x;
					r0.xyzw = _TextureArray.Sample(sampler_TextureArray, r0.xyz).xyzw;
					r1.x = r0.w + -_Cutoff.x;
					r1.x = asfloat((uint)((r1.x) < (0)) * 0xffffffffu);
					if (asuint(r1.x) != 0u) discard;
					r1.xyzw = _OcclusionMap.Sample(sampler_OcclusionMap, v3.xy).xyzw;
					r1.x = r1.y + -1.0;
					o0.w = _OcclusionStrength.x * r1.x + 1.0;
					r0.xyz = r0.xyz * _Color.xyz;
					r1.xyz = r0.www * r0.xyz;
					r2.xyz = r0.xyz * r0.www + (float3)-0.04;
					o3.xyz = r0.xyz * _EmissionColor.xyz;
					r0.xyzw = _MetallicGlossMap.Sample(sampler_MetallicGlossMap, v2.xy).xyzw;
					r0.y = -r0.x * 0.96 + 0.96;
					o1.xyz = r0.xxx * r2.xyz + (float3)0.04;
					o0.xyz = r0.yyy * r1.xyz;
					r0.xyzw = _SpecGlossMap.Sample(sampler_SpecGlossMap, v1.zw).xyzw;
					o1.w = -r0.x + 1.0;
					r0.xyzw = _BumpMap.Sample(sampler_BumpMap, v2.zw).xyzw;
					r0.x = r0.w * r0.x;
					r0.xy = r0.xy * (float2)2.0 + (float2)-1.0;
					r0.xy = r0.xy * _BumpScale.xx;
					r0.w = dot(r0.xy, r0.xy);
					r0.w = min(r0.w, 1.0);
					r0.w = -r0.w + 1.0;
					r0.z = sqrt(r0.w);
					r1.x = dot(v4.xyz, r0.xyz);
					r1.y = dot(v5.xyz, r0.xyz);
					r1.z = dot(v6.xyz, r0.xyz);
					r0.x = dot(r1.xyz, r1.xyz);
					r0.x = rsqrt(r0.x);
					r0.xyz = r0.xxx * r1.xyz;
					o2.xyz = r0.xyz * (float3)0.5 + (float3)0.5;
					o2.w = 1.0;
					o3.w = 1.0;
			}
			#elif defined(LIGHTPROBE_SH) && defined(UNITY_HDR_ON) && defined(_ALPHATEST_ON) && defined(_EMISSION) && defined(_METALLICGLOSSMAP)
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
					v2.xy = i.TEXCOORD1;
					v3.xyz = i.TEXCOORD2;
					v4.xyz = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD5;
					v6.xyz = i.TEXCOORD6;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0, r7 = 0;
					r0.xy = v1.xy;
					r0.z = _TextureIndex.x;
					r0.xyzw = _TextureArray.Sample(sampler_TextureArray, r0.xyz).xyzw;
					r1.x = r0.w + -_Cutoff.x;
					r1.x = asfloat((uint)((r1.x) < (0)) * 0xffffffffu);
					if (asuint(r1.x) != 0u) discard;
					r0.xyz = r0.xyz * _Color.xyz;
					r1.xyz = r0.www * r0.xyz;
					r2.xyzw = _MetallicGlossMap.Sample(sampler_MetallicGlossMap, v1.zw).xyzw;
					o1.w = -_Glossiness.x + 1.0;
					r3.xyzw = _OcclusionMap.Sample(sampler_OcclusionMap, v2.xy).xyzw;
					r1.w = r3.y + -1.0;
					r3.w = _OcclusionStrength.x * r1.w + 1.0;
					r1.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r1.w) != 0u)
					{
						r1.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r2.yzw = v4.yyy * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r2.yzw = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v4.xxx + r2.yzw;
						r2.yzw = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v4.zzz + r2.yzw;
						r2.yzw = r2.yzw + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r2.yzw = (asuint(r1.www) != 0u) ? r2.yzw : v4.xyz;
						r2.yzw = r2.yzw + -unity_ProbeVolumeMin.xyz;
						r4.yzw = r2.yzw * unity_ProbeVolumeSizeInv.xyz;
						r1.w = r4.y * 0.25;
						r2.y = unity_ProbeVolumeParams.z * 0.5;
						r2.z = -unity_ProbeVolumeParams.z * 0.5 + 0.25;
						r1.w = max(r1.w, r2.y);
						r4.x = min(r2.z, r1.w);
						r5.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r4.xzw).xyzw;
						r2.yzw = r4.xzw + float3(0.25, 0, 0);
						r6.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.yzw).xyzw;
						r2.yzw = r4.xzw + float3(0.5, 0, 0);
						r4.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.yzw).xyzw;
						r7.xyz = v3.xyz;
						r7.w = 1.0;
						r5.x = dot(r5.xyzw, r7.xyzw);
						r5.y = dot(r6.xyzw, r7.xyzw);
						r5.z = dot(r4.xyzw, r7.xyzw);
					}
					else
					{
						r4.xyz = v3.xyz;
						r4.w = 1.0;
						r5.x = dot(unity_SHAr.xyzw, r4.xyzw);
						r5.y = dot(unity_SHAg.xyzw, r4.xyzw);
						r5.z = dot(unity_SHAb.xyzw, r4.xyzw);
					}
					r2.yzw = r5.xyz + v6.xyz;
					r2.yzw = max(r2.yzw, (float3)0);
					r2.yzw = r3.www * r2.yzw;
					r4.xyz = r0.xyz * r0.www + (float3)-0.04;
					o1.xyz = r2.xxx * r4.xyz + (float3)0.04;
					r0.w = -r2.x * 0.96 + 0.96;
					r3.xyz = r0.www * r1.xyz;
					r1.xyz = r2.yzw * r3.xyz;
					o3.xyz = r0.xyz * _EmissionColor.xyz + r1.xyz;
					o0.xyzw = r3.xyzw;
					o2.xyz = v3.xyz * (float3)0.5 + (float3)0.5;
					o2.w = 1.0;
					o3.w = 1.0;
			}
			#elif defined(LIGHTPROBE_SH) && defined(UNITY_HDR_ON) && defined(_ALPHATEST_ON) && defined(_EMISSION) && defined(_NORMALMAP)
			void frag(v2f i, out float4 o0 : SV_Target0, out float4 o1 : SV_Target1, out float4 o2 : SV_Target2, out float4 o3 : SV_Target3)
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
					v1.xyzw = i.TEXCOORD0;
					v2.xy = i.TEXCOORD1;
					v3.xyzw = i.TEXCOORD2;
					v4.xyzw = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD4;
					v6.xyzw = i.TEXCOORD6;
					v7.xyz = i.TEXCOORD7;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0;
					r0.xy = v1.xy;
					r0.z = _TextureIndex.x;
					r0.xyzw = _TextureArray.Sample(sampler_TextureArray, r0.xyz).xyzw;
					r1.x = r0.w + -_Cutoff.x;
					r1.x = asfloat((uint)((r1.x) < (0)) * 0xffffffffu);
					if (asuint(r1.x) != 0u) discard;
					r0.xyz = r0.xyz * _Color.xyz;
					r1.xyz = r0.www * r0.xyz;
					o1.w = -_Glossiness.x + 1.0;
					r2.xyzw = _BumpMap.Sample(sampler_BumpMap, v1.zw).xyzw;
					r2.x = r2.w * r2.x;
					r2.xy = r2.xy * (float2)2.0 + (float2)-1.0;
					r2.xy = r2.xy * _BumpScale.xx;
					r1.w = dot(r2.xy, r2.xy);
					r1.w = min(r1.w, 1.0);
					r1.w = -r1.w + 1.0;
					r2.z = sqrt(r1.w);
					r3.xyzw = _OcclusionMap.Sample(sampler_OcclusionMap, v2.xy).xyzw;
					r1.w = r3.y + -1.0;
					r3.w = _OcclusionStrength.x * r1.w + 1.0;
					r4.x = dot(v3.xyz, r2.xyz);
					r4.y = dot(v4.xyz, r2.xyz);
					r4.z = dot(v5.xyz, r2.xyz);
					r1.w = dot(r4.xyz, r4.xyz);
					r1.w = rsqrt(r1.w);
					r2.xyz = r1.www * r4.xyz;
					r1.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r1.w) != 0u)
					{
						r1.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r4.xyz = v4.www * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r4.xyz = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v3.www + r4.xyz;
						r4.xyz = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v5.www + r4.xyz;
						r4.xyz = r4.xyz + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r5.y = v3.w;
						r5.z = v4.w;
						r5.w = v5.w;
						r4.xyz = (asuint(r1.www) != 0u) ? r4.xyz : r5.yzw;
						r4.xyz = r4.xyz + -unity_ProbeVolumeMin.xyz;
						r4.yzw = r4.xyz * unity_ProbeVolumeSizeInv.xyz;
						r1.w = r4.y * 0.25;
						r4.y = unity_ProbeVolumeParams.z * 0.5;
						r5.x = -unity_ProbeVolumeParams.z * 0.5 + 0.25;
						r1.w = max(r1.w, r4.y);
						r4.x = min(r5.x, r1.w);
						r5.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r4.xzw).xyzw;
						r6.xyz = r4.xzw + float3(0.25, 0, 0);
						r6.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r6.xyz).xyzw;
						r4.xyz = r4.xzw + float3(0.5, 0, 0);
						r4.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r4.xyz).xyzw;
						r2.w = 1.0;
						r5.x = dot(r5.xyzw, r2.xyzw);
						r5.y = dot(r6.xyzw, r2.xyzw);
						r5.z = dot(r4.xyzw, r2.xyzw);
					}
					else
					{
						r2.w = 1.0;
						r5.x = dot(unity_SHAr.xyzw, r2.xyzw);
						r5.y = dot(unity_SHAg.xyzw, r2.xyzw);
						r5.z = dot(unity_SHAb.xyzw, r2.xyzw);
					}
					r4.xyz = r5.xyz + v7.xyz;
					r4.xyz = max(r4.xyz, (float3)0);
					r4.xyz = r3.www * r4.xyz;
					r5.xyz = r0.xyz * r0.www + (float3)-0.04;
					o1.xyz = _Metallic.xxx * r5.xyz + (float3)0.04;
					r0.w = -_Metallic.x * 0.96 + 0.96;
					r3.xyz = r0.www * r1.xyz;
					r1.xyz = r4.xyz * r3.xyz;
					o2.xyz = r2.xyz * (float3)0.5 + (float3)0.5;
					o3.xyz = r0.xyz * _EmissionColor.xyz + r1.xyz;
					o0.xyzw = r3.xyzw;
					o2.w = 1.0;
					o3.w = 1.0;
			}
			#elif defined(LIGHTPROBE_SH) && defined(UNITY_HDR_ON) && defined(_ALPHATEST_ON) && defined(_EMISSION) && defined(_SPECGLOSSMAP)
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
					v2.xy = i.TEXCOORD1;
					v3.xyz = i.TEXCOORD2;
					v4.xyz = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD5;
					v6.xyz = i.TEXCOORD6;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0;
					r0.xy = v1.xy;
					r0.z = _TextureIndex.x;
					r0.xyzw = _TextureArray.Sample(sampler_TextureArray, r0.xyz).xyzw;
					r1.x = r0.w + -_Cutoff.x;
					r1.x = asfloat((uint)((r1.x) < (0)) * 0xffffffffu);
					if (asuint(r1.x) != 0u) discard;
					r0.xyz = r0.xyz * _Color.xyz;
					r1.xyz = r0.www * r0.xyz;
					r2.xyzw = _SpecGlossMap.Sample(sampler_SpecGlossMap, v1.zw).xyzw;
					o1.w = -r2.x + 1.0;
					r2.xyzw = _OcclusionMap.Sample(sampler_OcclusionMap, v2.xy).xyzw;
					r1.w = r2.y + -1.0;
					r2.w = _OcclusionStrength.x * r1.w + 1.0;
					r1.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r1.w) != 0u)
					{
						r1.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r3.xyz = v4.yyy * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r3.xyz = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v4.xxx + r3.xyz;
						r3.xyz = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v4.zzz + r3.xyz;
						r3.xyz = r3.xyz + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r3.xyz = (asuint(r1.www) != 0u) ? r3.xyz : v4.xyz;
						r3.xyz = r3.xyz + -unity_ProbeVolumeMin.xyz;
						r3.yzw = r3.xyz * unity_ProbeVolumeSizeInv.xyz;
						r1.w = r3.y * 0.25;
						r3.y = unity_ProbeVolumeParams.z * 0.5;
						r4.x = -unity_ProbeVolumeParams.z * 0.5 + 0.25;
						r1.w = max(r1.w, r3.y);
						r3.x = min(r4.x, r1.w);
						r4.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r3.xzw).xyzw;
						r5.xyz = r3.xzw + float3(0.25, 0, 0);
						r5.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r5.xyz).xyzw;
						r3.xyz = r3.xzw + float3(0.5, 0, 0);
						r3.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r3.xyz).xyzw;
						r6.xyz = v3.xyz;
						r6.w = 1.0;
						r4.x = dot(r4.xyzw, r6.xyzw);
						r4.y = dot(r5.xyzw, r6.xyzw);
						r4.z = dot(r3.xyzw, r6.xyzw);
					}
					else
					{
						r3.xyz = v3.xyz;
						r3.w = 1.0;
						r4.x = dot(unity_SHAr.xyzw, r3.xyzw);
						r4.y = dot(unity_SHAg.xyzw, r3.xyzw);
						r4.z = dot(unity_SHAb.xyzw, r3.xyzw);
					}
					r3.xyz = r4.xyz + v6.xyz;
					r3.xyz = max(r3.xyz, (float3)0);
					r3.xyz = r2.www * r3.xyz;
					r4.xyz = r0.xyz * r0.www + (float3)-0.04;
					o1.xyz = _Metallic.xxx * r4.xyz + (float3)0.04;
					r0.w = -_Metallic.x * 0.96 + 0.96;
					r2.xyz = r0.www * r1.xyz;
					r1.xyz = r3.xyz * r2.xyz;
					o3.xyz = r0.xyz * _EmissionColor.xyz + r1.xyz;
					o0.xyzw = r2.xyzw;
					o2.xyz = v3.xyz * (float3)0.5 + (float3)0.5;
					o2.w = 1.0;
					o3.w = 1.0;
			}
			#elif defined(LIGHTPROBE_SH) && defined(UNITY_HDR_ON) && defined(_ALPHATEST_ON) && defined(_METALLICGLOSSMAP) && defined(_NORMALMAP)
			void frag(v2f i, out float4 o0 : SV_Target0, out float4 o1 : SV_Target1, out float4 o2 : SV_Target2, out float4 o3 : SV_Target3)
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
					v1.xyzw = i.TEXCOORD0;
					v2.xyzw = i.TEXCOORD1;
					v3.xyzw = i.TEXCOORD2;
					v4.xyzw = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD4;
					v6.xyzw = i.TEXCOORD6;
					v7.xyz = i.TEXCOORD7;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0, r7 = 0;
					r0.xy = v1.xy;
					r0.z = _TextureIndex.x;
					r0.xyzw = _TextureArray.Sample(sampler_TextureArray, r0.xyz).xyzw;
					r0.w = r0.w + -_Cutoff.x;
					r0.w = asfloat((uint)((r0.w) < (0)) * 0xffffffffu);
					if (asuint(r0.w) != 0u) discard;
					r1.xyz = r0.xyz * _Color.xyz;
					r2.xyzw = _MetallicGlossMap.Sample(sampler_MetallicGlossMap, v1.zw).xyzw;
					o1.w = -_Glossiness.x + 1.0;
					r3.xyzw = _BumpMap.Sample(sampler_BumpMap, v2.xy).xyzw;
					r3.x = r3.w * r3.x;
					r2.yz = r3.xy * (float2)2.0 + (float2)-1.0;
					r3.xy = r2.yz * _BumpScale.xx;
					r0.w = dot(r3.xy, r3.xy);
					r0.w = min(r0.w, 1.0);
					r0.w = -r0.w + 1.0;
					r3.z = sqrt(r0.w);
					r4.xyzw = _OcclusionMap.Sample(sampler_OcclusionMap, v2.zw).xyzw;
					r0.w = r4.y + -1.0;
					r4.w = _OcclusionStrength.x * r0.w + 1.0;
					r5.x = dot(v3.xyz, r3.xyz);
					r5.y = dot(v4.xyz, r3.xyz);
					r5.z = dot(v5.xyz, r3.xyz);
					r0.w = dot(r5.xyz, r5.xyz);
					r0.w = rsqrt(r0.w);
					r3.xyz = r0.www * r5.xyz;
					r0.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r0.w) != 0u)
					{
						r0.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r2.yzw = v4.www * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r2.yzw = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v3.www + r2.yzw;
						r2.yzw = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v5.www + r2.yzw;
						r2.yzw = r2.yzw + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r5.y = v3.w;
						r5.z = v4.w;
						r5.w = v5.w;
						r2.yzw = (asuint(r0.www) != 0u) ? r2.yzw : r5.yzw;
						r2.yzw = r2.yzw + -unity_ProbeVolumeMin.xyz;
						r5.yzw = r2.yzw * unity_ProbeVolumeSizeInv.xyz;
						r0.w = r5.y * 0.25;
						r1.w = unity_ProbeVolumeParams.z * 0.5;
						r2.y = -unity_ProbeVolumeParams.z * 0.5 + 0.25;
						r0.w = max(r0.w, r1.w);
						r5.x = min(r2.y, r0.w);
						r6.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r5.xzw).xyzw;
						r2.yzw = r5.xzw + float3(0.25, 0, 0);
						r7.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.yzw).xyzw;
						r2.yzw = r5.xzw + float3(0.5, 0, 0);
						r5.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.yzw).xyzw;
						r3.w = 1.0;
						r6.x = dot(r6.xyzw, r3.xyzw);
						r6.y = dot(r7.xyzw, r3.xyzw);
						r6.z = dot(r5.xyzw, r3.xyzw);
					}
					else
					{
						r3.w = 1.0;
						r6.x = dot(unity_SHAr.xyzw, r3.xyzw);
						r6.y = dot(unity_SHAg.xyzw, r3.xyzw);
						r6.z = dot(unity_SHAb.xyzw, r3.xyzw);
					}
					r2.yzw = r6.xyz + v7.xyz;
					r2.yzw = max(r2.yzw, (float3)0);
					r2.yzw = r4.www * r2.yzw;
					r0.xyz = r0.xyz * _Color.xyz + (float3)-0.04;
					o1.xyz = r2.xxx * r0.xyz + (float3)0.04;
					r0.x = -r2.x * 0.96 + 0.96;
					r4.xyz = r0.xxx * r1.xyz;
					o3.xyz = r2.yzw * r4.xyz;
					o2.xyz = r3.xyz * (float3)0.5 + (float3)0.5;
					o0.xyzw = r4.xyzw;
					o2.w = 1.0;
					o3.w = 1.0;
			}
			#elif defined(LIGHTPROBE_SH) && defined(UNITY_HDR_ON) && defined(_ALPHATEST_ON) && defined(_METALLICGLOSSMAP) && defined(_SPECGLOSSMAP)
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
					v3.xyz = i.TEXCOORD2;
					v4.xyz = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD5;
					v6.xyz = i.TEXCOORD6;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0, r7 = 0;
					r0.xy = v1.xy;
					r0.z = _TextureIndex.x;
					r0.xyzw = _TextureArray.Sample(sampler_TextureArray, r0.xyz).xyzw;
					r0.w = r0.w + -_Cutoff.x;
					r0.w = asfloat((uint)((r0.w) < (0)) * 0xffffffffu);
					if (asuint(r0.w) != 0u) discard;
					r1.xyz = r0.xyz * _Color.xyz;
					r2.xyzw = _MetallicGlossMap.Sample(sampler_MetallicGlossMap, v2.xy).xyzw;
					r3.xyzw = _SpecGlossMap.Sample(sampler_SpecGlossMap, v1.zw).xyzw;
					o1.w = -r3.x + 1.0;
					r3.xyzw = _OcclusionMap.Sample(sampler_OcclusionMap, v2.zw).xyzw;
					r0.w = r3.y + -1.0;
					r3.w = _OcclusionStrength.x * r0.w + 1.0;
					r0.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r0.w) != 0u)
					{
						r0.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r2.yzw = v4.yyy * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r2.yzw = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v4.xxx + r2.yzw;
						r2.yzw = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v4.zzz + r2.yzw;
						r2.yzw = r2.yzw + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r2.yzw = (asuint(r0.www) != 0u) ? r2.yzw : v4.xyz;
						r2.yzw = r2.yzw + -unity_ProbeVolumeMin.xyz;
						r4.yzw = r2.yzw * unity_ProbeVolumeSizeInv.xyz;
						r0.w = r4.y * 0.25;
						r1.w = unity_ProbeVolumeParams.z * 0.5;
						r2.y = -unity_ProbeVolumeParams.z * 0.5 + 0.25;
						r0.w = max(r0.w, r1.w);
						r4.x = min(r2.y, r0.w);
						r5.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r4.xzw).xyzw;
						r2.yzw = r4.xzw + float3(0.25, 0, 0);
						r6.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.yzw).xyzw;
						r2.yzw = r4.xzw + float3(0.5, 0, 0);
						r4.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.yzw).xyzw;
						r7.xyz = v3.xyz;
						r7.w = 1.0;
						r5.x = dot(r5.xyzw, r7.xyzw);
						r5.y = dot(r6.xyzw, r7.xyzw);
						r5.z = dot(r4.xyzw, r7.xyzw);
					}
					else
					{
						r4.xyz = v3.xyz;
						r4.w = 1.0;
						r5.x = dot(unity_SHAr.xyzw, r4.xyzw);
						r5.y = dot(unity_SHAg.xyzw, r4.xyzw);
						r5.z = dot(unity_SHAb.xyzw, r4.xyzw);
					}
					r2.yzw = r5.xyz + v6.xyz;
					r2.yzw = max(r2.yzw, (float3)0);
					r2.yzw = r3.www * r2.yzw;
					r0.xyz = r0.xyz * _Color.xyz + (float3)-0.04;
					o1.xyz = r2.xxx * r0.xyz + (float3)0.04;
					r0.x = -r2.x * 0.96 + 0.96;
					r3.xyz = r0.xxx * r1.xyz;
					o3.xyz = r2.yzw * r3.xyz;
					o0.xyzw = r3.xyzw;
					o2.xyz = v3.xyz * (float3)0.5 + (float3)0.5;
					o2.w = 1.0;
					o3.w = 1.0;
			}
			#elif defined(LIGHTPROBE_SH) && defined(UNITY_HDR_ON) && defined(_ALPHATEST_ON) && defined(_NORMALMAP) && defined(_SPECGLOSSMAP)
			void frag(v2f i, out float4 o0 : SV_Target0, out float4 o1 : SV_Target1, out float4 o2 : SV_Target2, out float4 o3 : SV_Target3)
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
					v1.xyzw = i.TEXCOORD0;
					v2.xyzw = i.TEXCOORD1;
					v3.xyzw = i.TEXCOORD2;
					v4.xyzw = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD4;
					v6.xyzw = i.TEXCOORD6;
					v7.xyz = i.TEXCOORD7;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0;
					r0.xy = v1.xy;
					r0.z = _TextureIndex.x;
					r0.xyzw = _TextureArray.Sample(sampler_TextureArray, r0.xyz).xyzw;
					r0.w = r0.w + -_Cutoff.x;
					r0.w = asfloat((uint)((r0.w) < (0)) * 0xffffffffu);
					if (asuint(r0.w) != 0u) discard;
					r1.xyz = r0.xyz * _Color.xyz;
					r2.xyzw = _SpecGlossMap.Sample(sampler_SpecGlossMap, v1.zw).xyzw;
					o1.w = -r2.x + 1.0;
					r2.xyzw = _BumpMap.Sample(sampler_BumpMap, v2.xy).xyzw;
					r2.x = r2.w * r2.x;
					r2.xy = r2.xy * (float2)2.0 + (float2)-1.0;
					r2.xy = r2.xy * _BumpScale.xx;
					r0.w = dot(r2.xy, r2.xy);
					r0.w = min(r0.w, 1.0);
					r0.w = -r0.w + 1.0;
					r2.z = sqrt(r0.w);
					r3.xyzw = _OcclusionMap.Sample(sampler_OcclusionMap, v2.zw).xyzw;
					r0.w = r3.y + -1.0;
					r3.w = _OcclusionStrength.x * r0.w + 1.0;
					r4.x = dot(v3.xyz, r2.xyz);
					r4.y = dot(v4.xyz, r2.xyz);
					r4.z = dot(v5.xyz, r2.xyz);
					r0.w = dot(r4.xyz, r4.xyz);
					r0.w = rsqrt(r0.w);
					r2.xyz = r0.www * r4.xyz;
					r0.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r0.w) != 0u)
					{
						r0.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r4.xyz = v4.www * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r4.xyz = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v3.www + r4.xyz;
						r4.xyz = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v5.www + r4.xyz;
						r4.xyz = r4.xyz + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r5.y = v3.w;
						r5.z = v4.w;
						r5.w = v5.w;
						r4.xyz = (asuint(r0.www) != 0u) ? r4.xyz : r5.yzw;
						r4.xyz = r4.xyz + -unity_ProbeVolumeMin.xyz;
						r4.yzw = r4.xyz * unity_ProbeVolumeSizeInv.xyz;
						r0.w = r4.y * 0.25;
						r1.w = unity_ProbeVolumeParams.z * 0.5;
						r4.y = -unity_ProbeVolumeParams.z * 0.5 + 0.25;
						r0.w = max(r0.w, r1.w);
						r4.x = min(r4.y, r0.w);
						r5.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r4.xzw).xyzw;
						r6.xyz = r4.xzw + float3(0.25, 0, 0);
						r6.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r6.xyz).xyzw;
						r4.xyz = r4.xzw + float3(0.5, 0, 0);
						r4.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r4.xyz).xyzw;
						r2.w = 1.0;
						r5.x = dot(r5.xyzw, r2.xyzw);
						r5.y = dot(r6.xyzw, r2.xyzw);
						r5.z = dot(r4.xyzw, r2.xyzw);
					}
					else
					{
						r2.w = 1.0;
						r5.x = dot(unity_SHAr.xyzw, r2.xyzw);
						r5.y = dot(unity_SHAg.xyzw, r2.xyzw);
						r5.z = dot(unity_SHAb.xyzw, r2.xyzw);
					}
					r4.xyz = r5.xyz + v7.xyz;
					r4.xyz = max(r4.xyz, (float3)0);
					r4.xyz = r3.www * r4.xyz;
					r0.xyz = r0.xyz * _Color.xyz + (float3)-0.04;
					o1.xyz = _Metallic.xxx * r0.xyz + (float3)0.04;
					r0.x = -_Metallic.x * 0.96 + 0.96;
					r3.xyz = r0.xxx * r1.xyz;
					o3.xyz = r4.xyz * r3.xyz;
					o2.xyz = r2.xyz * (float3)0.5 + (float3)0.5;
					o0.xyzw = r3.xyzw;
					o2.w = 1.0;
					o3.w = 1.0;
			}
			#elif defined(LIGHTPROBE_SH) && defined(UNITY_HDR_ON) && defined(_EMISSION) && defined(_METALLICGLOSSMAP) && defined(_NORMALMAP)
			void frag(v2f i, out float4 o0 : SV_Target0, out float4 o1 : SV_Target1, out float4 o2 : SV_Target2, out float4 o3 : SV_Target3)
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
					v1.xyzw = i.TEXCOORD0;
					v2.xyzw = i.TEXCOORD1;
					v3.xyzw = i.TEXCOORD2;
					v4.xyzw = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD4;
					v6.xyzw = i.TEXCOORD6;
					v7.xyz = i.TEXCOORD7;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0, r7 = 0;
					r0.xy = v1.xy;
					r0.z = _TextureIndex.x;
					r0.xyzw = _TextureArray.Sample(sampler_TextureArray, r0.xyz).xyzw;
					r0.xyz = r0.xyz * _Color.xyz;
					r1.xyz = r0.www * r0.xyz;
					r2.xyzw = _MetallicGlossMap.Sample(sampler_MetallicGlossMap, v1.zw).xyzw;
					o1.w = -_Glossiness.x + 1.0;
					r3.xyzw = _BumpMap.Sample(sampler_BumpMap, v2.xy).xyzw;
					r3.x = r3.w * r3.x;
					r2.yz = r3.xy * (float2)2.0 + (float2)-1.0;
					r3.xy = r2.yz * _BumpScale.xx;
					r1.w = dot(r3.xy, r3.xy);
					r1.w = min(r1.w, 1.0);
					r1.w = -r1.w + 1.0;
					r3.z = sqrt(r1.w);
					r4.xyzw = _OcclusionMap.Sample(sampler_OcclusionMap, v2.zw).xyzw;
					r1.w = r4.y + -1.0;
					r4.w = _OcclusionStrength.x * r1.w + 1.0;
					r5.x = dot(v3.xyz, r3.xyz);
					r5.y = dot(v4.xyz, r3.xyz);
					r5.z = dot(v5.xyz, r3.xyz);
					r1.w = dot(r5.xyz, r5.xyz);
					r1.w = rsqrt(r1.w);
					r3.xyz = r1.www * r5.xyz;
					r1.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r1.w) != 0u)
					{
						r1.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r2.yzw = v4.www * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r2.yzw = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v3.www + r2.yzw;
						r2.yzw = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v5.www + r2.yzw;
						r2.yzw = r2.yzw + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r5.y = v3.w;
						r5.z = v4.w;
						r5.w = v5.w;
						r2.yzw = (asuint(r1.www) != 0u) ? r2.yzw : r5.yzw;
						r2.yzw = r2.yzw + -unity_ProbeVolumeMin.xyz;
						r5.yzw = r2.yzw * unity_ProbeVolumeSizeInv.xyz;
						r1.w = r5.y * 0.25;
						r2.y = unity_ProbeVolumeParams.z * 0.5;
						r2.z = -unity_ProbeVolumeParams.z * 0.5 + 0.25;
						r1.w = max(r1.w, r2.y);
						r5.x = min(r2.z, r1.w);
						r6.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r5.xzw).xyzw;
						r2.yzw = r5.xzw + float3(0.25, 0, 0);
						r7.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.yzw).xyzw;
						r2.yzw = r5.xzw + float3(0.5, 0, 0);
						r5.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.yzw).xyzw;
						r3.w = 1.0;
						r6.x = dot(r6.xyzw, r3.xyzw);
						r6.y = dot(r7.xyzw, r3.xyzw);
						r6.z = dot(r5.xyzw, r3.xyzw);
					}
					else
					{
						r3.w = 1.0;
						r6.x = dot(unity_SHAr.xyzw, r3.xyzw);
						r6.y = dot(unity_SHAg.xyzw, r3.xyzw);
						r6.z = dot(unity_SHAb.xyzw, r3.xyzw);
					}
					r2.yzw = r6.xyz + v7.xyz;
					r2.yzw = max(r2.yzw, (float3)0);
					r2.yzw = r4.www * r2.yzw;
					r5.xyz = r0.xyz * r0.www + (float3)-0.04;
					o1.xyz = r2.xxx * r5.xyz + (float3)0.04;
					r0.w = -r2.x * 0.96 + 0.96;
					r4.xyz = r0.www * r1.xyz;
					r1.xyz = r2.yzw * r4.xyz;
					o2.xyz = r3.xyz * (float3)0.5 + (float3)0.5;
					o3.xyz = r0.xyz * _EmissionColor.xyz + r1.xyz;
					o0.xyzw = r4.xyzw;
					o2.w = 1.0;
					o3.w = 1.0;
			}
			#elif defined(LIGHTPROBE_SH) && defined(UNITY_HDR_ON) && defined(_EMISSION) && defined(_METALLICGLOSSMAP) && defined(_SPECGLOSSMAP)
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
					v3.xyz = i.TEXCOORD2;
					v4.xyz = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD5;
					v6.xyz = i.TEXCOORD6;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0, r7 = 0;
					r0.xy = v1.xy;
					r0.z = _TextureIndex.x;
					r0.xyzw = _TextureArray.Sample(sampler_TextureArray, r0.xyz).xyzw;
					r0.xyz = r0.xyz * _Color.xyz;
					r1.xyz = r0.www * r0.xyz;
					r2.xyzw = _MetallicGlossMap.Sample(sampler_MetallicGlossMap, v2.xy).xyzw;
					r3.xyzw = _SpecGlossMap.Sample(sampler_SpecGlossMap, v1.zw).xyzw;
					o1.w = -r3.x + 1.0;
					r3.xyzw = _OcclusionMap.Sample(sampler_OcclusionMap, v2.zw).xyzw;
					r1.w = r3.y + -1.0;
					r3.w = _OcclusionStrength.x * r1.w + 1.0;
					r1.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r1.w) != 0u)
					{
						r1.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r2.yzw = v4.yyy * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r2.yzw = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v4.xxx + r2.yzw;
						r2.yzw = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v4.zzz + r2.yzw;
						r2.yzw = r2.yzw + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r2.yzw = (asuint(r1.www) != 0u) ? r2.yzw : v4.xyz;
						r2.yzw = r2.yzw + -unity_ProbeVolumeMin.xyz;
						r4.yzw = r2.yzw * unity_ProbeVolumeSizeInv.xyz;
						r1.w = r4.y * 0.25;
						r2.y = unity_ProbeVolumeParams.z * 0.5;
						r2.z = -unity_ProbeVolumeParams.z * 0.5 + 0.25;
						r1.w = max(r1.w, r2.y);
						r4.x = min(r2.z, r1.w);
						r5.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r4.xzw).xyzw;
						r2.yzw = r4.xzw + float3(0.25, 0, 0);
						r6.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.yzw).xyzw;
						r2.yzw = r4.xzw + float3(0.5, 0, 0);
						r4.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.yzw).xyzw;
						r7.xyz = v3.xyz;
						r7.w = 1.0;
						r5.x = dot(r5.xyzw, r7.xyzw);
						r5.y = dot(r6.xyzw, r7.xyzw);
						r5.z = dot(r4.xyzw, r7.xyzw);
					}
					else
					{
						r4.xyz = v3.xyz;
						r4.w = 1.0;
						r5.x = dot(unity_SHAr.xyzw, r4.xyzw);
						r5.y = dot(unity_SHAg.xyzw, r4.xyzw);
						r5.z = dot(unity_SHAb.xyzw, r4.xyzw);
					}
					r2.yzw = r5.xyz + v6.xyz;
					r2.yzw = max(r2.yzw, (float3)0);
					r2.yzw = r3.www * r2.yzw;
					r4.xyz = r0.xyz * r0.www + (float3)-0.04;
					o1.xyz = r2.xxx * r4.xyz + (float3)0.04;
					r0.w = -r2.x * 0.96 + 0.96;
					r3.xyz = r0.www * r1.xyz;
					r1.xyz = r2.yzw * r3.xyz;
					o3.xyz = r0.xyz * _EmissionColor.xyz + r1.xyz;
					o0.xyzw = r3.xyzw;
					o2.xyz = v3.xyz * (float3)0.5 + (float3)0.5;
					o2.w = 1.0;
					o3.w = 1.0;
			}
			#elif defined(LIGHTPROBE_SH) && defined(UNITY_HDR_ON) && defined(_EMISSION) && defined(_NORMALMAP) && defined(_SPECGLOSSMAP)
			void frag(v2f i, out float4 o0 : SV_Target0, out float4 o1 : SV_Target1, out float4 o2 : SV_Target2, out float4 o3 : SV_Target3)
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
					v1.xyzw = i.TEXCOORD0;
					v2.xyzw = i.TEXCOORD1;
					v3.xyzw = i.TEXCOORD2;
					v4.xyzw = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD4;
					v6.xyzw = i.TEXCOORD6;
					v7.xyz = i.TEXCOORD7;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0;
					r0.xy = v1.xy;
					r0.z = _TextureIndex.x;
					r0.xyzw = _TextureArray.Sample(sampler_TextureArray, r0.xyz).xyzw;
					r0.xyz = r0.xyz * _Color.xyz;
					r1.xyz = r0.www * r0.xyz;
					r2.xyzw = _SpecGlossMap.Sample(sampler_SpecGlossMap, v1.zw).xyzw;
					o1.w = -r2.x + 1.0;
					r2.xyzw = _BumpMap.Sample(sampler_BumpMap, v2.xy).xyzw;
					r2.x = r2.w * r2.x;
					r2.xy = r2.xy * (float2)2.0 + (float2)-1.0;
					r2.xy = r2.xy * _BumpScale.xx;
					r1.w = dot(r2.xy, r2.xy);
					r1.w = min(r1.w, 1.0);
					r1.w = -r1.w + 1.0;
					r2.z = sqrt(r1.w);
					r3.xyzw = _OcclusionMap.Sample(sampler_OcclusionMap, v2.zw).xyzw;
					r1.w = r3.y + -1.0;
					r3.w = _OcclusionStrength.x * r1.w + 1.0;
					r4.x = dot(v3.xyz, r2.xyz);
					r4.y = dot(v4.xyz, r2.xyz);
					r4.z = dot(v5.xyz, r2.xyz);
					r1.w = dot(r4.xyz, r4.xyz);
					r1.w = rsqrt(r1.w);
					r2.xyz = r1.www * r4.xyz;
					r1.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r1.w) != 0u)
					{
						r1.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r4.xyz = v4.www * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r4.xyz = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v3.www + r4.xyz;
						r4.xyz = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v5.www + r4.xyz;
						r4.xyz = r4.xyz + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r5.y = v3.w;
						r5.z = v4.w;
						r5.w = v5.w;
						r4.xyz = (asuint(r1.www) != 0u) ? r4.xyz : r5.yzw;
						r4.xyz = r4.xyz + -unity_ProbeVolumeMin.xyz;
						r4.yzw = r4.xyz * unity_ProbeVolumeSizeInv.xyz;
						r1.w = r4.y * 0.25;
						r4.y = unity_ProbeVolumeParams.z * 0.5;
						r5.x = -unity_ProbeVolumeParams.z * 0.5 + 0.25;
						r1.w = max(r1.w, r4.y);
						r4.x = min(r5.x, r1.w);
						r5.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r4.xzw).xyzw;
						r6.xyz = r4.xzw + float3(0.25, 0, 0);
						r6.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r6.xyz).xyzw;
						r4.xyz = r4.xzw + float3(0.5, 0, 0);
						r4.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r4.xyz).xyzw;
						r2.w = 1.0;
						r5.x = dot(r5.xyzw, r2.xyzw);
						r5.y = dot(r6.xyzw, r2.xyzw);
						r5.z = dot(r4.xyzw, r2.xyzw);
					}
					else
					{
						r2.w = 1.0;
						r5.x = dot(unity_SHAr.xyzw, r2.xyzw);
						r5.y = dot(unity_SHAg.xyzw, r2.xyzw);
						r5.z = dot(unity_SHAb.xyzw, r2.xyzw);
					}
					r4.xyz = r5.xyz + v7.xyz;
					r4.xyz = max(r4.xyz, (float3)0);
					r4.xyz = r3.www * r4.xyz;
					r5.xyz = r0.xyz * r0.www + (float3)-0.04;
					o1.xyz = _Metallic.xxx * r5.xyz + (float3)0.04;
					r0.w = -_Metallic.x * 0.96 + 0.96;
					r3.xyz = r0.www * r1.xyz;
					r1.xyz = r4.xyz * r3.xyz;
					o2.xyz = r2.xyz * (float3)0.5 + (float3)0.5;
					o3.xyz = r0.xyz * _EmissionColor.xyz + r1.xyz;
					o0.xyzw = r3.xyzw;
					o2.w = 1.0;
					o3.w = 1.0;
			}
			#elif defined(LIGHTPROBE_SH) && defined(UNITY_HDR_ON) && defined(_METALLICGLOSSMAP) && defined(_NORMALMAP) && defined(_SPECGLOSSMAP)
			void frag(v2f i, out float4 o0 : SV_Target0, out float4 o1 : SV_Target1, out float4 o2 : SV_Target2, out float4 o3 : SV_Target3)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					float4 v2 = 0;
					float4 v3 = 0;
					float4 v4 = 0;
					float4 v5 = 0;
					float4 v6 = 0;
					float4 v7 = 0;
					float4 v8 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xyzw = i.TEXCOORD0;
					v2.xyzw = i.TEXCOORD1;
					v3.xy = i.TEXCOORD2;
					v4.xyzw = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD4;
					v6.xyzw = i.TEXCOORD5;
					v7.xyzw = i.TEXCOORD7;
					v8.xyz = i.TEXCOORD8;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0, r7 = 0;
					r0.xy = v1.xy;
					r0.z = _TextureIndex.x;
					r0.xyzw = _TextureArray.Sample(sampler_TextureArray, r0.xyz).xyzw;
					r1.xyz = r0.xyz * _Color.xyz;
					r2.xyzw = _MetallicGlossMap.Sample(sampler_MetallicGlossMap, v2.xy).xyzw;
					r3.xyzw = _SpecGlossMap.Sample(sampler_SpecGlossMap, v1.zw).xyzw;
					o1.w = -r3.x + 1.0;
					r3.xyzw = _BumpMap.Sample(sampler_BumpMap, v2.zw).xyzw;
					r3.x = r3.w * r3.x;
					r2.yz = r3.xy * (float2)2.0 + (float2)-1.0;
					r3.xy = r2.yz * _BumpScale.xx;
					r0.w = dot(r3.xy, r3.xy);
					r0.w = min(r0.w, 1.0);
					r0.w = -r0.w + 1.0;
					r3.z = sqrt(r0.w);
					r4.xyzw = _OcclusionMap.Sample(sampler_OcclusionMap, v3.xy).xyzw;
					r0.w = r4.y + -1.0;
					r4.w = _OcclusionStrength.x * r0.w + 1.0;
					r5.x = dot(v4.xyz, r3.xyz);
					r5.y = dot(v5.xyz, r3.xyz);
					r5.z = dot(v6.xyz, r3.xyz);
					r0.w = dot(r5.xyz, r5.xyz);
					r0.w = rsqrt(r0.w);
					r3.xyz = r0.www * r5.xyz;
					r0.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r0.w) != 0u)
					{
						r0.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r2.yzw = v5.www * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r2.yzw = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v4.www + r2.yzw;
						r2.yzw = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v6.www + r2.yzw;
						r2.yzw = r2.yzw + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r5.y = v4.w;
						r5.z = v5.w;
						r5.w = v6.w;
						r2.yzw = (asuint(r0.www) != 0u) ? r2.yzw : r5.yzw;
						r2.yzw = r2.yzw + -unity_ProbeVolumeMin.xyz;
						r5.yzw = r2.yzw * unity_ProbeVolumeSizeInv.xyz;
						r0.w = r5.y * 0.25;
						r1.w = unity_ProbeVolumeParams.z * 0.5;
						r2.y = -unity_ProbeVolumeParams.z * 0.5 + 0.25;
						r0.w = max(r0.w, r1.w);
						r5.x = min(r2.y, r0.w);
						r6.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r5.xzw).xyzw;
						r2.yzw = r5.xzw + float3(0.25, 0, 0);
						r7.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.yzw).xyzw;
						r2.yzw = r5.xzw + float3(0.5, 0, 0);
						r5.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.yzw).xyzw;
						r3.w = 1.0;
						r6.x = dot(r6.xyzw, r3.xyzw);
						r6.y = dot(r7.xyzw, r3.xyzw);
						r6.z = dot(r5.xyzw, r3.xyzw);
					}
					else
					{
						r3.w = 1.0;
						r6.x = dot(unity_SHAr.xyzw, r3.xyzw);
						r6.y = dot(unity_SHAg.xyzw, r3.xyzw);
						r6.z = dot(unity_SHAb.xyzw, r3.xyzw);
					}
					r2.yzw = r6.xyz + v8.xyz;
					r2.yzw = max(r2.yzw, (float3)0);
					r2.yzw = r4.www * r2.yzw;
					r0.xyz = r0.xyz * _Color.xyz + (float3)-0.04;
					o1.xyz = r2.xxx * r0.xyz + (float3)0.04;
					r0.x = -r2.x * 0.96 + 0.96;
					r4.xyz = r0.xxx * r1.xyz;
					o3.xyz = r2.yzw * r4.xyz;
					o2.xyz = r3.xyz * (float3)0.5 + (float3)0.5;
					o0.xyzw = r4.xyzw;
					o2.w = 1.0;
					o3.w = 1.0;
			}
			#elif defined(LIGHTPROBE_SH) && defined(_ALPHATEST_ON) && defined(_EMISSION) && defined(_METALLICGLOSSMAP) && defined(_NORMALMAP)
			void frag(v2f i, out float4 o0 : SV_Target0, out float4 o1 : SV_Target1, out float4 o2 : SV_Target2, out float4 o3 : SV_Target3)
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
					v1.xyzw = i.TEXCOORD0;
					v2.xyzw = i.TEXCOORD1;
					v3.xyzw = i.TEXCOORD2;
					v4.xyzw = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD4;
					v6.xyzw = i.TEXCOORD6;
					v7.xyz = i.TEXCOORD7;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0, r7 = 0;
					r0.xy = v1.xy;
					r0.z = _TextureIndex.x;
					r0.xyzw = _TextureArray.Sample(sampler_TextureArray, r0.xyz).xyzw;
					r1.x = r0.w + -_Cutoff.x;
					r1.x = asfloat((uint)((r1.x) < (0)) * 0xffffffffu);
					if (asuint(r1.x) != 0u) discard;
					r0.xyz = r0.xyz * _Color.xyz;
					r1.xyz = r0.www * r0.xyz;
					r2.xyzw = _MetallicGlossMap.Sample(sampler_MetallicGlossMap, v1.zw).xyzw;
					o1.w = -_Glossiness.x + 1.0;
					r3.xyzw = _BumpMap.Sample(sampler_BumpMap, v2.xy).xyzw;
					r3.x = r3.w * r3.x;
					r2.yz = r3.xy * (float2)2.0 + (float2)-1.0;
					r3.xy = r2.yz * _BumpScale.xx;
					r1.w = dot(r3.xy, r3.xy);
					r1.w = min(r1.w, 1.0);
					r1.w = -r1.w + 1.0;
					r3.z = sqrt(r1.w);
					r4.xyzw = _OcclusionMap.Sample(sampler_OcclusionMap, v2.zw).xyzw;
					r1.w = r4.y + -1.0;
					r4.w = _OcclusionStrength.x * r1.w + 1.0;
					r5.x = dot(v3.xyz, r3.xyz);
					r5.y = dot(v4.xyz, r3.xyz);
					r5.z = dot(v5.xyz, r3.xyz);
					r1.w = dot(r5.xyz, r5.xyz);
					r1.w = rsqrt(r1.w);
					r3.xyz = r1.www * r5.xyz;
					r1.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r1.w) != 0u)
					{
						r1.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r2.yzw = v4.www * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r2.yzw = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v3.www + r2.yzw;
						r2.yzw = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v5.www + r2.yzw;
						r2.yzw = r2.yzw + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r5.y = v3.w;
						r5.z = v4.w;
						r5.w = v5.w;
						r2.yzw = (asuint(r1.www) != 0u) ? r2.yzw : r5.yzw;
						r2.yzw = r2.yzw + -unity_ProbeVolumeMin.xyz;
						r5.yzw = r2.yzw * unity_ProbeVolumeSizeInv.xyz;
						r1.w = r5.y * 0.25;
						r2.y = unity_ProbeVolumeParams.z * 0.5;
						r2.z = -unity_ProbeVolumeParams.z * 0.5 + 0.25;
						r1.w = max(r1.w, r2.y);
						r5.x = min(r2.z, r1.w);
						r6.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r5.xzw).xyzw;
						r2.yzw = r5.xzw + float3(0.25, 0, 0);
						r7.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.yzw).xyzw;
						r2.yzw = r5.xzw + float3(0.5, 0, 0);
						r5.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.yzw).xyzw;
						r3.w = 1.0;
						r6.x = dot(r6.xyzw, r3.xyzw);
						r6.y = dot(r7.xyzw, r3.xyzw);
						r6.z = dot(r5.xyzw, r3.xyzw);
					}
					else
					{
						r3.w = 1.0;
						r6.x = dot(unity_SHAr.xyzw, r3.xyzw);
						r6.y = dot(unity_SHAg.xyzw, r3.xyzw);
						r6.z = dot(unity_SHAb.xyzw, r3.xyzw);
					}
					r2.yzw = r6.xyz + v7.xyz;
					r2.yzw = max(r2.yzw, (float3)0);
					r2.yzw = r4.www * r2.yzw;
					r5.xyz = r0.xyz * r0.www + (float3)-0.04;
					o1.xyz = r2.xxx * r5.xyz + (float3)0.04;
					r0.w = -r2.x * 0.96 + 0.96;
					r4.xyz = r0.www * r1.xyz;
					r1.xyz = r2.yzw * r4.xyz;
					o2.xyz = r3.xyz * (float3)0.5 + (float3)0.5;
					r0.xyz = r0.xyz * _EmissionColor.xyz + r1.xyz;
					o3.xyz = exp2(-r0.xyz);
					o0.xyzw = r4.xyzw;
					o2.w = 1.0;
					o3.w = 1.0;
			}
			#elif defined(LIGHTPROBE_SH) && defined(_ALPHATEST_ON) && defined(_EMISSION) && defined(_METALLICGLOSSMAP) && defined(_SPECGLOSSMAP)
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
					v3.xyz = i.TEXCOORD2;
					v4.xyz = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD5;
					v6.xyz = i.TEXCOORD6;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0, r7 = 0;
					r0.xy = v1.xy;
					r0.z = _TextureIndex.x;
					r0.xyzw = _TextureArray.Sample(sampler_TextureArray, r0.xyz).xyzw;
					r1.x = r0.w + -_Cutoff.x;
					r1.x = asfloat((uint)((r1.x) < (0)) * 0xffffffffu);
					if (asuint(r1.x) != 0u) discard;
					r0.xyz = r0.xyz * _Color.xyz;
					r1.xyz = r0.www * r0.xyz;
					r2.xyzw = _MetallicGlossMap.Sample(sampler_MetallicGlossMap, v2.xy).xyzw;
					r3.xyzw = _SpecGlossMap.Sample(sampler_SpecGlossMap, v1.zw).xyzw;
					o1.w = -r3.x + 1.0;
					r3.xyzw = _OcclusionMap.Sample(sampler_OcclusionMap, v2.zw).xyzw;
					r1.w = r3.y + -1.0;
					r3.w = _OcclusionStrength.x * r1.w + 1.0;
					r1.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r1.w) != 0u)
					{
						r1.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r2.yzw = v4.yyy * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r2.yzw = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v4.xxx + r2.yzw;
						r2.yzw = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v4.zzz + r2.yzw;
						r2.yzw = r2.yzw + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r2.yzw = (asuint(r1.www) != 0u) ? r2.yzw : v4.xyz;
						r2.yzw = r2.yzw + -unity_ProbeVolumeMin.xyz;
						r4.yzw = r2.yzw * unity_ProbeVolumeSizeInv.xyz;
						r1.w = r4.y * 0.25;
						r2.y = unity_ProbeVolumeParams.z * 0.5;
						r2.z = -unity_ProbeVolumeParams.z * 0.5 + 0.25;
						r1.w = max(r1.w, r2.y);
						r4.x = min(r2.z, r1.w);
						r5.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r4.xzw).xyzw;
						r2.yzw = r4.xzw + float3(0.25, 0, 0);
						r6.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.yzw).xyzw;
						r2.yzw = r4.xzw + float3(0.5, 0, 0);
						r4.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.yzw).xyzw;
						r7.xyz = v3.xyz;
						r7.w = 1.0;
						r5.x = dot(r5.xyzw, r7.xyzw);
						r5.y = dot(r6.xyzw, r7.xyzw);
						r5.z = dot(r4.xyzw, r7.xyzw);
					}
					else
					{
						r4.xyz = v3.xyz;
						r4.w = 1.0;
						r5.x = dot(unity_SHAr.xyzw, r4.xyzw);
						r5.y = dot(unity_SHAg.xyzw, r4.xyzw);
						r5.z = dot(unity_SHAb.xyzw, r4.xyzw);
					}
					r2.yzw = r5.xyz + v6.xyz;
					r2.yzw = max(r2.yzw, (float3)0);
					r2.yzw = r3.www * r2.yzw;
					r4.xyz = r0.xyz * r0.www + (float3)-0.04;
					o1.xyz = r2.xxx * r4.xyz + (float3)0.04;
					r0.w = -r2.x * 0.96 + 0.96;
					r3.xyz = r0.www * r1.xyz;
					r1.xyz = r2.yzw * r3.xyz;
					r0.xyz = r0.xyz * _EmissionColor.xyz + r1.xyz;
					o3.xyz = exp2(-r0.xyz);
					o0.xyzw = r3.xyzw;
					o2.xyz = v3.xyz * (float3)0.5 + (float3)0.5;
					o2.w = 1.0;
					o3.w = 1.0;
			}
			#elif defined(LIGHTPROBE_SH) && defined(_ALPHATEST_ON) && defined(_EMISSION) && defined(_NORMALMAP) && defined(_SPECGLOSSMAP)
			void frag(v2f i, out float4 o0 : SV_Target0, out float4 o1 : SV_Target1, out float4 o2 : SV_Target2, out float4 o3 : SV_Target3)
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
					v1.xyzw = i.TEXCOORD0;
					v2.xyzw = i.TEXCOORD1;
					v3.xyzw = i.TEXCOORD2;
					v4.xyzw = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD4;
					v6.xyzw = i.TEXCOORD6;
					v7.xyz = i.TEXCOORD7;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0;
					r0.xy = v1.xy;
					r0.z = _TextureIndex.x;
					r0.xyzw = _TextureArray.Sample(sampler_TextureArray, r0.xyz).xyzw;
					r1.x = r0.w + -_Cutoff.x;
					r1.x = asfloat((uint)((r1.x) < (0)) * 0xffffffffu);
					if (asuint(r1.x) != 0u) discard;
					r0.xyz = r0.xyz * _Color.xyz;
					r1.xyz = r0.www * r0.xyz;
					r2.xyzw = _SpecGlossMap.Sample(sampler_SpecGlossMap, v1.zw).xyzw;
					o1.w = -r2.x + 1.0;
					r2.xyzw = _BumpMap.Sample(sampler_BumpMap, v2.xy).xyzw;
					r2.x = r2.w * r2.x;
					r2.xy = r2.xy * (float2)2.0 + (float2)-1.0;
					r2.xy = r2.xy * _BumpScale.xx;
					r1.w = dot(r2.xy, r2.xy);
					r1.w = min(r1.w, 1.0);
					r1.w = -r1.w + 1.0;
					r2.z = sqrt(r1.w);
					r3.xyzw = _OcclusionMap.Sample(sampler_OcclusionMap, v2.zw).xyzw;
					r1.w = r3.y + -1.0;
					r3.w = _OcclusionStrength.x * r1.w + 1.0;
					r4.x = dot(v3.xyz, r2.xyz);
					r4.y = dot(v4.xyz, r2.xyz);
					r4.z = dot(v5.xyz, r2.xyz);
					r1.w = dot(r4.xyz, r4.xyz);
					r1.w = rsqrt(r1.w);
					r2.xyz = r1.www * r4.xyz;
					r1.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r1.w) != 0u)
					{
						r1.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r4.xyz = v4.www * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r4.xyz = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v3.www + r4.xyz;
						r4.xyz = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v5.www + r4.xyz;
						r4.xyz = r4.xyz + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r5.y = v3.w;
						r5.z = v4.w;
						r5.w = v5.w;
						r4.xyz = (asuint(r1.www) != 0u) ? r4.xyz : r5.yzw;
						r4.xyz = r4.xyz + -unity_ProbeVolumeMin.xyz;
						r4.yzw = r4.xyz * unity_ProbeVolumeSizeInv.xyz;
						r1.w = r4.y * 0.25;
						r4.y = unity_ProbeVolumeParams.z * 0.5;
						r5.x = -unity_ProbeVolumeParams.z * 0.5 + 0.25;
						r1.w = max(r1.w, r4.y);
						r4.x = min(r5.x, r1.w);
						r5.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r4.xzw).xyzw;
						r6.xyz = r4.xzw + float3(0.25, 0, 0);
						r6.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r6.xyz).xyzw;
						r4.xyz = r4.xzw + float3(0.5, 0, 0);
						r4.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r4.xyz).xyzw;
						r2.w = 1.0;
						r5.x = dot(r5.xyzw, r2.xyzw);
						r5.y = dot(r6.xyzw, r2.xyzw);
						r5.z = dot(r4.xyzw, r2.xyzw);
					}
					else
					{
						r2.w = 1.0;
						r5.x = dot(unity_SHAr.xyzw, r2.xyzw);
						r5.y = dot(unity_SHAg.xyzw, r2.xyzw);
						r5.z = dot(unity_SHAb.xyzw, r2.xyzw);
					}
					r4.xyz = r5.xyz + v7.xyz;
					r4.xyz = max(r4.xyz, (float3)0);
					r4.xyz = r3.www * r4.xyz;
					r5.xyz = r0.xyz * r0.www + (float3)-0.04;
					o1.xyz = _Metallic.xxx * r5.xyz + (float3)0.04;
					r0.w = -_Metallic.x * 0.96 + 0.96;
					r3.xyz = r0.www * r1.xyz;
					r1.xyz = r4.xyz * r3.xyz;
					o2.xyz = r2.xyz * (float3)0.5 + (float3)0.5;
					r0.xyz = r0.xyz * _EmissionColor.xyz + r1.xyz;
					o3.xyz = exp2(-r0.xyz);
					o0.xyzw = r3.xyzw;
					o2.w = 1.0;
					o3.w = 1.0;
			}
			#elif defined(LIGHTPROBE_SH) && defined(_ALPHATEST_ON) && defined(_METALLICGLOSSMAP) && defined(_NORMALMAP) && defined(_SPECGLOSSMAP)
			void frag(v2f i, out float4 o0 : SV_Target0, out float4 o1 : SV_Target1, out float4 o2 : SV_Target2, out float4 o3 : SV_Target3)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					float4 v2 = 0;
					float4 v3 = 0;
					float4 v4 = 0;
					float4 v5 = 0;
					float4 v6 = 0;
					float4 v7 = 0;
					float4 v8 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xyzw = i.TEXCOORD0;
					v2.xyzw = i.TEXCOORD1;
					v3.xy = i.TEXCOORD2;
					v4.xyzw = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD4;
					v6.xyzw = i.TEXCOORD5;
					v7.xyzw = i.TEXCOORD7;
					v8.xyz = i.TEXCOORD8;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0, r7 = 0;
					r0.xy = v1.xy;
					r0.z = _TextureIndex.x;
					r0.xyzw = _TextureArray.Sample(sampler_TextureArray, r0.xyz).xyzw;
					r0.w = r0.w + -_Cutoff.x;
					r0.w = asfloat((uint)((r0.w) < (0)) * 0xffffffffu);
					if (asuint(r0.w) != 0u) discard;
					r1.xyz = r0.xyz * _Color.xyz;
					r2.xyzw = _MetallicGlossMap.Sample(sampler_MetallicGlossMap, v2.xy).xyzw;
					r3.xyzw = _SpecGlossMap.Sample(sampler_SpecGlossMap, v1.zw).xyzw;
					o1.w = -r3.x + 1.0;
					r3.xyzw = _BumpMap.Sample(sampler_BumpMap, v2.zw).xyzw;
					r3.x = r3.w * r3.x;
					r2.yz = r3.xy * (float2)2.0 + (float2)-1.0;
					r3.xy = r2.yz * _BumpScale.xx;
					r0.w = dot(r3.xy, r3.xy);
					r0.w = min(r0.w, 1.0);
					r0.w = -r0.w + 1.0;
					r3.z = sqrt(r0.w);
					r4.xyzw = _OcclusionMap.Sample(sampler_OcclusionMap, v3.xy).xyzw;
					r0.w = r4.y + -1.0;
					r4.w = _OcclusionStrength.x * r0.w + 1.0;
					r5.x = dot(v4.xyz, r3.xyz);
					r5.y = dot(v5.xyz, r3.xyz);
					r5.z = dot(v6.xyz, r3.xyz);
					r0.w = dot(r5.xyz, r5.xyz);
					r0.w = rsqrt(r0.w);
					r3.xyz = r0.www * r5.xyz;
					r0.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r0.w) != 0u)
					{
						r0.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r2.yzw = v5.www * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r2.yzw = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v4.www + r2.yzw;
						r2.yzw = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v6.www + r2.yzw;
						r2.yzw = r2.yzw + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r5.y = v4.w;
						r5.z = v5.w;
						r5.w = v6.w;
						r2.yzw = (asuint(r0.www) != 0u) ? r2.yzw : r5.yzw;
						r2.yzw = r2.yzw + -unity_ProbeVolumeMin.xyz;
						r5.yzw = r2.yzw * unity_ProbeVolumeSizeInv.xyz;
						r0.w = r5.y * 0.25;
						r1.w = unity_ProbeVolumeParams.z * 0.5;
						r2.y = -unity_ProbeVolumeParams.z * 0.5 + 0.25;
						r0.w = max(r0.w, r1.w);
						r5.x = min(r2.y, r0.w);
						r6.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r5.xzw).xyzw;
						r2.yzw = r5.xzw + float3(0.25, 0, 0);
						r7.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.yzw).xyzw;
						r2.yzw = r5.xzw + float3(0.5, 0, 0);
						r5.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.yzw).xyzw;
						r3.w = 1.0;
						r6.x = dot(r6.xyzw, r3.xyzw);
						r6.y = dot(r7.xyzw, r3.xyzw);
						r6.z = dot(r5.xyzw, r3.xyzw);
					}
					else
					{
						r3.w = 1.0;
						r6.x = dot(unity_SHAr.xyzw, r3.xyzw);
						r6.y = dot(unity_SHAg.xyzw, r3.xyzw);
						r6.z = dot(unity_SHAb.xyzw, r3.xyzw);
					}
					r2.yzw = r6.xyz + v8.xyz;
					r2.yzw = max(r2.yzw, (float3)0);
					r2.yzw = r4.www * r2.yzw;
					r0.xyz = r0.xyz * _Color.xyz + (float3)-0.04;
					o1.xyz = r2.xxx * r0.xyz + (float3)0.04;
					r0.x = -r2.x * 0.96 + 0.96;
					r4.xyz = r0.xxx * r1.xyz;
					r0.xyz = r2.yzw * r4.xyz;
					o2.xyz = r3.xyz * (float3)0.5 + (float3)0.5;
					o3.xyz = exp2(-r0.xyz);
					o0.xyzw = r4.xyzw;
					o2.w = 1.0;
					o3.w = 1.0;
			}
			#elif defined(LIGHTPROBE_SH) && defined(_EMISSION) && defined(_METALLICGLOSSMAP) && defined(_NORMALMAP) && defined(_SPECGLOSSMAP)
			void frag(v2f i, out float4 o0 : SV_Target0, out float4 o1 : SV_Target1, out float4 o2 : SV_Target2, out float4 o3 : SV_Target3)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					float4 v2 = 0;
					float4 v3 = 0;
					float4 v4 = 0;
					float4 v5 = 0;
					float4 v6 = 0;
					float4 v7 = 0;
					float4 v8 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xyzw = i.TEXCOORD0;
					v2.xyzw = i.TEXCOORD1;
					v3.xy = i.TEXCOORD2;
					v4.xyzw = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD4;
					v6.xyzw = i.TEXCOORD5;
					v7.xyzw = i.TEXCOORD7;
					v8.xyz = i.TEXCOORD8;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0, r7 = 0;
					r0.xy = v1.xy;
					r0.z = _TextureIndex.x;
					r0.xyzw = _TextureArray.Sample(sampler_TextureArray, r0.xyz).xyzw;
					r0.xyz = r0.xyz * _Color.xyz;
					r1.xyz = r0.www * r0.xyz;
					r2.xyzw = _MetallicGlossMap.Sample(sampler_MetallicGlossMap, v2.xy).xyzw;
					r3.xyzw = _SpecGlossMap.Sample(sampler_SpecGlossMap, v1.zw).xyzw;
					o1.w = -r3.x + 1.0;
					r3.xyzw = _BumpMap.Sample(sampler_BumpMap, v2.zw).xyzw;
					r3.x = r3.w * r3.x;
					r2.yz = r3.xy * (float2)2.0 + (float2)-1.0;
					r3.xy = r2.yz * _BumpScale.xx;
					r1.w = dot(r3.xy, r3.xy);
					r1.w = min(r1.w, 1.0);
					r1.w = -r1.w + 1.0;
					r3.z = sqrt(r1.w);
					r4.xyzw = _OcclusionMap.Sample(sampler_OcclusionMap, v3.xy).xyzw;
					r1.w = r4.y + -1.0;
					r4.w = _OcclusionStrength.x * r1.w + 1.0;
					r5.x = dot(v4.xyz, r3.xyz);
					r5.y = dot(v5.xyz, r3.xyz);
					r5.z = dot(v6.xyz, r3.xyz);
					r1.w = dot(r5.xyz, r5.xyz);
					r1.w = rsqrt(r1.w);
					r3.xyz = r1.www * r5.xyz;
					r1.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r1.w) != 0u)
					{
						r1.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r2.yzw = v5.www * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r2.yzw = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v4.www + r2.yzw;
						r2.yzw = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v6.www + r2.yzw;
						r2.yzw = r2.yzw + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r5.y = v4.w;
						r5.z = v5.w;
						r5.w = v6.w;
						r2.yzw = (asuint(r1.www) != 0u) ? r2.yzw : r5.yzw;
						r2.yzw = r2.yzw + -unity_ProbeVolumeMin.xyz;
						r5.yzw = r2.yzw * unity_ProbeVolumeSizeInv.xyz;
						r1.w = r5.y * 0.25;
						r2.y = unity_ProbeVolumeParams.z * 0.5;
						r2.z = -unity_ProbeVolumeParams.z * 0.5 + 0.25;
						r1.w = max(r1.w, r2.y);
						r5.x = min(r2.z, r1.w);
						r6.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r5.xzw).xyzw;
						r2.yzw = r5.xzw + float3(0.25, 0, 0);
						r7.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.yzw).xyzw;
						r2.yzw = r5.xzw + float3(0.5, 0, 0);
						r5.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.yzw).xyzw;
						r3.w = 1.0;
						r6.x = dot(r6.xyzw, r3.xyzw);
						r6.y = dot(r7.xyzw, r3.xyzw);
						r6.z = dot(r5.xyzw, r3.xyzw);
					}
					else
					{
						r3.w = 1.0;
						r6.x = dot(unity_SHAr.xyzw, r3.xyzw);
						r6.y = dot(unity_SHAg.xyzw, r3.xyzw);
						r6.z = dot(unity_SHAb.xyzw, r3.xyzw);
					}
					r2.yzw = r6.xyz + v8.xyz;
					r2.yzw = max(r2.yzw, (float3)0);
					r2.yzw = r4.www * r2.yzw;
					r5.xyz = r0.xyz * r0.www + (float3)-0.04;
					o1.xyz = r2.xxx * r5.xyz + (float3)0.04;
					r0.w = -r2.x * 0.96 + 0.96;
					r4.xyz = r0.www * r1.xyz;
					r1.xyz = r2.yzw * r4.xyz;
					o2.xyz = r3.xyz * (float3)0.5 + (float3)0.5;
					r0.xyz = r0.xyz * _EmissionColor.xyz + r1.xyz;
					o3.xyz = exp2(-r0.xyz);
					o0.xyzw = r4.xyzw;
					o2.w = 1.0;
					o3.w = 1.0;
			}
			#elif defined(UNITY_HDR_ON) && defined(_ALPHATEST_ON) && defined(_EMISSION) && defined(_METALLICGLOSSMAP) && defined(_NORMALMAP)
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
					v5.xyzw = i.TEXCOORD4;
					v6.xyzw = i.TEXCOORD6;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0;
					r0.xy = v1.xy;
					r0.z = _TextureIndex.x;
					r0.xyzw = _TextureArray.Sample(sampler_TextureArray, r0.xyz).xyzw;
					r1.x = r0.w + -_Cutoff.x;
					r1.x = asfloat((uint)((r1.x) < (0)) * 0xffffffffu);
					if (asuint(r1.x) != 0u) discard;
					r1.xyzw = _OcclusionMap.Sample(sampler_OcclusionMap, v2.zw).xyzw;
					r1.x = r1.y + -1.0;
					o0.w = _OcclusionStrength.x * r1.x + 1.0;
					r0.xyz = r0.xyz * _Color.xyz;
					r1.xyz = r0.www * r0.xyz;
					r2.xyz = r0.xyz * r0.www + (float3)-0.04;
					o3.xyz = r0.xyz * _EmissionColor.xyz;
					r0.xyzw = _MetallicGlossMap.Sample(sampler_MetallicGlossMap, v1.zw).xyzw;
					r0.y = -r0.x * 0.96 + 0.96;
					o1.xyz = r0.xxx * r2.xyz + (float3)0.04;
					o0.xyz = r0.yyy * r1.xyz;
					o1.w = -_Glossiness.x + 1.0;
					r0.xyzw = _BumpMap.Sample(sampler_BumpMap, v2.xy).xyzw;
					r0.x = r0.w * r0.x;
					r0.xy = r0.xy * (float2)2.0 + (float2)-1.0;
					r0.xy = r0.xy * _BumpScale.xx;
					r0.w = dot(r0.xy, r0.xy);
					r0.w = min(r0.w, 1.0);
					r0.w = -r0.w + 1.0;
					r0.z = sqrt(r0.w);
					r1.x = dot(v3.xyz, r0.xyz);
					r1.y = dot(v4.xyz, r0.xyz);
					r1.z = dot(v5.xyz, r0.xyz);
					r0.x = dot(r1.xyz, r1.xyz);
					r0.x = rsqrt(r0.x);
					r0.xyz = r0.xxx * r1.xyz;
					o2.xyz = r0.xyz * (float3)0.5 + (float3)0.5;
					o2.w = 1.0;
					o3.w = 1.0;
			}
			#elif defined(UNITY_HDR_ON) && defined(_ALPHATEST_ON) && defined(_EMISSION) && defined(_METALLICGLOSSMAP) && defined(_SPECGLOSSMAP)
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
					v3.xyz = i.TEXCOORD2;
					v4.xyz = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD5;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0;
					r0.xy = v1.xy;
					r0.z = _TextureIndex.x;
					r0.xyzw = _TextureArray.Sample(sampler_TextureArray, r0.xyz).xyzw;
					r1.x = r0.w + -_Cutoff.x;
					r1.x = asfloat((uint)((r1.x) < (0)) * 0xffffffffu);
					if (asuint(r1.x) != 0u) discard;
					r1.xyzw = _OcclusionMap.Sample(sampler_OcclusionMap, v2.zw).xyzw;
					r1.x = r1.y + -1.0;
					o0.w = _OcclusionStrength.x * r1.x + 1.0;
					r0.xyz = r0.xyz * _Color.xyz;
					r1.xyz = r0.www * r0.xyz;
					r2.xyz = r0.xyz * r0.www + (float3)-0.04;
					o3.xyz = r0.xyz * _EmissionColor.xyz;
					r0.xyzw = _MetallicGlossMap.Sample(sampler_MetallicGlossMap, v2.xy).xyzw;
					r0.y = -r0.x * 0.96 + 0.96;
					o1.xyz = r0.xxx * r2.xyz + (float3)0.04;
					o0.xyz = r0.yyy * r1.xyz;
					r0.xyzw = _SpecGlossMap.Sample(sampler_SpecGlossMap, v1.zw).xyzw;
					o1.w = -r0.x + 1.0;
					o2.xyz = v3.xyz * (float3)0.5 + (float3)0.5;
					o2.w = 1.0;
					o3.w = 1.0;
			}
			#elif defined(UNITY_HDR_ON) && defined(_ALPHATEST_ON) && defined(_EMISSION) && defined(_NORMALMAP) && defined(_SPECGLOSSMAP)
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
					v5.xyzw = i.TEXCOORD4;
					v6.xyzw = i.TEXCOORD6;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0;
					r0.xy = v1.xy;
					r0.z = _TextureIndex.x;
					r0.xyzw = _TextureArray.Sample(sampler_TextureArray, r0.xyz).xyzw;
					r1.x = r0.w + -_Cutoff.x;
					r1.x = asfloat((uint)((r1.x) < (0)) * 0xffffffffu);
					if (asuint(r1.x) != 0u) discard;
					r1.xyzw = _OcclusionMap.Sample(sampler_OcclusionMap, v2.zw).xyzw;
					r1.x = r1.y + -1.0;
					o0.w = _OcclusionStrength.x * r1.x + 1.0;
					r0.xyz = r0.xyz * _Color.xyz;
					r1.xyz = r0.www * r0.xyz;
					r2.xyz = r0.xyz * r0.www + (float3)-0.04;
					o3.xyz = r0.xyz * _EmissionColor.xyz;
					o1.xyz = _Metallic.xxx * r2.xyz + (float3)0.04;
					r0.x = -_Metallic.x * 0.96 + 0.96;
					o0.xyz = r0.xxx * r1.xyz;
					r0.xyzw = _SpecGlossMap.Sample(sampler_SpecGlossMap, v1.zw).xyzw;
					o1.w = -r0.x + 1.0;
					r0.xyzw = _BumpMap.Sample(sampler_BumpMap, v2.xy).xyzw;
					r0.x = r0.w * r0.x;
					r0.xy = r0.xy * (float2)2.0 + (float2)-1.0;
					r0.xy = r0.xy * _BumpScale.xx;
					r0.w = dot(r0.xy, r0.xy);
					r0.w = min(r0.w, 1.0);
					r0.w = -r0.w + 1.0;
					r0.z = sqrt(r0.w);
					r1.x = dot(v3.xyz, r0.xyz);
					r1.y = dot(v4.xyz, r0.xyz);
					r1.z = dot(v5.xyz, r0.xyz);
					r0.x = dot(r1.xyz, r1.xyz);
					r0.x = rsqrt(r0.x);
					r0.xyz = r0.xxx * r1.xyz;
					o2.xyz = r0.xyz * (float3)0.5 + (float3)0.5;
					o2.w = 1.0;
					o3.w = 1.0;
			}
			#elif defined(UNITY_HDR_ON) && defined(_ALPHATEST_ON) && defined(_METALLICGLOSSMAP) && defined(_NORMALMAP) && defined(_SPECGLOSSMAP)
			void frag(v2f i, out float4 o0 : SV_Target0, out float4 o1 : SV_Target1, out float4 o2 : SV_Target2, out float4 o3 : SV_Target3)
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
					v1.xyzw = i.TEXCOORD0;
					v2.xyzw = i.TEXCOORD1;
					v3.xy = i.TEXCOORD2;
					v4.xyzw = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD4;
					v6.xyzw = i.TEXCOORD5;
					v7.xyzw = i.TEXCOORD7;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0;
					r0.xy = v1.xy;
					r0.z = _TextureIndex.x;
					r0.xyzw = _TextureArray.Sample(sampler_TextureArray, r0.xyz).xyzw;
					r0.w = r0.w + -_Cutoff.x;
					r0.w = asfloat((uint)((r0.w) < (0)) * 0xffffffffu);
					if (asuint(r0.w) != 0u) discard;
					r1.xyzw = _OcclusionMap.Sample(sampler_OcclusionMap, v3.xy).xyzw;
					r0.w = r1.y + -1.0;
					o0.w = _OcclusionStrength.x * r0.w + 1.0;
					r1.xyz = r0.xyz * _Color.xyz;
					r0.xyz = r0.xyz * _Color.xyz + (float3)-0.04;
					r2.xyzw = _MetallicGlossMap.Sample(sampler_MetallicGlossMap, v2.xy).xyzw;
					r0.w = -r2.x * 0.96 + 0.96;
					o1.xyz = r2.xxx * r0.xyz + (float3)0.04;
					o0.xyz = r0.www * r1.xyz;
					r0.xyzw = _SpecGlossMap.Sample(sampler_SpecGlossMap, v1.zw).xyzw;
					o1.w = -r0.x + 1.0;
					r0.xyzw = _BumpMap.Sample(sampler_BumpMap, v2.zw).xyzw;
					r0.x = r0.w * r0.x;
					r0.xy = r0.xy * (float2)2.0 + (float2)-1.0;
					r0.xy = r0.xy * _BumpScale.xx;
					r0.w = dot(r0.xy, r0.xy);
					r0.w = min(r0.w, 1.0);
					r0.w = -r0.w + 1.0;
					r0.z = sqrt(r0.w);
					r1.x = dot(v4.xyz, r0.xyz);
					r1.y = dot(v5.xyz, r0.xyz);
					r1.z = dot(v6.xyz, r0.xyz);
					r0.x = dot(r1.xyz, r1.xyz);
					r0.x = rsqrt(r0.x);
					r0.xyz = r0.xxx * r1.xyz;
					o2.xyz = r0.xyz * (float3)0.5 + (float3)0.5;
					o2.w = 1.0;
					o3.xyzw = float4(0, 0, 0, 1.0);
			}
			#elif defined(UNITY_HDR_ON) && defined(_EMISSION) && defined(_METALLICGLOSSMAP) && defined(_NORMALMAP) && defined(_SPECGLOSSMAP)
			void frag(v2f i, out float4 o0 : SV_Target0, out float4 o1 : SV_Target1, out float4 o2 : SV_Target2, out float4 o3 : SV_Target3)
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
					v1.xyzw = i.TEXCOORD0;
					v2.xyzw = i.TEXCOORD1;
					v3.xy = i.TEXCOORD2;
					v4.xyzw = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD4;
					v6.xyzw = i.TEXCOORD5;
					v7.xyzw = i.TEXCOORD7;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0;
					r0.xyzw = _OcclusionMap.Sample(sampler_OcclusionMap, v3.xy).xyzw;
					r0.x = r0.y + -1.0;
					o0.w = _OcclusionStrength.x * r0.x + 1.0;
					r0.xy = v1.xy;
					r0.z = _TextureIndex.x;
					r0.xyzw = _TextureArray.Sample(sampler_TextureArray, r0.xyz).xyzw;
					r0.xyz = r0.xyz * _Color.xyz;
					r1.xyz = r0.www * r0.xyz;
					r2.xyz = r0.xyz * r0.www + (float3)-0.04;
					o3.xyz = r0.xyz * _EmissionColor.xyz;
					r0.xyzw = _MetallicGlossMap.Sample(sampler_MetallicGlossMap, v2.xy).xyzw;
					r0.y = -r0.x * 0.96 + 0.96;
					o1.xyz = r0.xxx * r2.xyz + (float3)0.04;
					o0.xyz = r0.yyy * r1.xyz;
					r0.xyzw = _SpecGlossMap.Sample(sampler_SpecGlossMap, v1.zw).xyzw;
					o1.w = -r0.x + 1.0;
					r0.xyzw = _BumpMap.Sample(sampler_BumpMap, v2.zw).xyzw;
					r0.x = r0.w * r0.x;
					r0.xy = r0.xy * (float2)2.0 + (float2)-1.0;
					r0.xy = r0.xy * _BumpScale.xx;
					r0.w = dot(r0.xy, r0.xy);
					r0.w = min(r0.w, 1.0);
					r0.w = -r0.w + 1.0;
					r0.z = sqrt(r0.w);
					r1.x = dot(v4.xyz, r0.xyz);
					r1.y = dot(v5.xyz, r0.xyz);
					r1.z = dot(v6.xyz, r0.xyz);
					r0.x = dot(r1.xyz, r1.xyz);
					r0.x = rsqrt(r0.x);
					r0.xyz = r0.xxx * r1.xyz;
					o2.xyz = r0.xyz * (float3)0.5 + (float3)0.5;
					o2.w = 1.0;
					o3.w = 1.0;
			}
			#elif defined(_ALPHATEST_ON) && defined(_EMISSION) && defined(_METALLICGLOSSMAP) && defined(_NORMALMAP) && defined(_SPECGLOSSMAP)
			void frag(v2f i, out float4 o0 : SV_Target0, out float4 o1 : SV_Target1, out float4 o2 : SV_Target2, out float4 o3 : SV_Target3)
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
					v1.xyzw = i.TEXCOORD0;
					v2.xyzw = i.TEXCOORD1;
					v3.xy = i.TEXCOORD2;
					v4.xyzw = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD4;
					v6.xyzw = i.TEXCOORD5;
					v7.xyzw = i.TEXCOORD7;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0;
					r0.xy = v1.xy;
					r0.z = _TextureIndex.x;
					r0.xyzw = _TextureArray.Sample(sampler_TextureArray, r0.xyz).xyzw;
					r1.x = r0.w + -_Cutoff.x;
					r1.x = asfloat((uint)((r1.x) < (0)) * 0xffffffffu);
					if (asuint(r1.x) != 0u) discard;
					r1.xyzw = _OcclusionMap.Sample(sampler_OcclusionMap, v3.xy).xyzw;
					r1.x = r1.y + -1.0;
					o0.w = _OcclusionStrength.x * r1.x + 1.0;
					r0.xyz = r0.xyz * _Color.xyz;
					r1.xyz = r0.www * r0.xyz;
					r2.xyz = r0.xyz * r0.www + (float3)-0.04;
					r0.xyz = r0.xyz * _EmissionColor.xyz;
					o3.xyz = exp2(-r0.xyz);
					r0.xyzw = _MetallicGlossMap.Sample(sampler_MetallicGlossMap, v2.xy).xyzw;
					r0.y = -r0.x * 0.96 + 0.96;
					o1.xyz = r0.xxx * r2.xyz + (float3)0.04;
					o0.xyz = r0.yyy * r1.xyz;
					r0.xyzw = _SpecGlossMap.Sample(sampler_SpecGlossMap, v1.zw).xyzw;
					o1.w = -r0.x + 1.0;
					r0.xyzw = _BumpMap.Sample(sampler_BumpMap, v2.zw).xyzw;
					r0.x = r0.w * r0.x;
					r0.xy = r0.xy * (float2)2.0 + (float2)-1.0;
					r0.xy = r0.xy * _BumpScale.xx;
					r0.w = dot(r0.xy, r0.xy);
					r0.w = min(r0.w, 1.0);
					r0.w = -r0.w + 1.0;
					r0.z = sqrt(r0.w);
					r1.x = dot(v4.xyz, r0.xyz);
					r1.y = dot(v5.xyz, r0.xyz);
					r1.z = dot(v6.xyz, r0.xyz);
					r0.x = dot(r1.xyz, r1.xyz);
					r0.x = rsqrt(r0.x);
					r0.xyz = r0.xxx * r1.xyz;
					o2.xyz = r0.xyz * (float3)0.5 + (float3)0.5;
					o2.w = 1.0;
					o3.w = 1.0;
			}
			#elif defined(LIGHTPROBE_SH) && defined(UNITY_HDR_ON) && defined(_ALPHATEST_ON) && defined(_EMISSION)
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
					v2.xyz = i.TEXCOORD1;
					v3.xyz = i.TEXCOORD2;
					v4.xyzw = i.TEXCOORD4;
					v5.xyz = i.TEXCOORD5;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0;
					r0.xy = v1.xy;
					r0.z = _TextureIndex.x;
					r0.xyzw = _TextureArray.Sample(sampler_TextureArray, r0.xyz).xyzw;
					r1.x = r0.w + -_Cutoff.x;
					r1.x = asfloat((uint)((r1.x) < (0)) * 0xffffffffu);
					if (asuint(r1.x) != 0u) discard;
					r0.xyz = r0.xyz * _Color.xyz;
					r1.xyz = r0.www * r0.xyz;
					o1.w = -_Glossiness.x + 1.0;
					r2.xyzw = _OcclusionMap.Sample(sampler_OcclusionMap, v1.zw).xyzw;
					r1.w = r2.y + -1.0;
					r2.w = _OcclusionStrength.x * r1.w + 1.0;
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
						r1.w = r3.y * 0.25;
						r3.y = unity_ProbeVolumeParams.z * 0.5;
						r4.x = -unity_ProbeVolumeParams.z * 0.5 + 0.25;
						r1.w = max(r1.w, r3.y);
						r3.x = min(r4.x, r1.w);
						r4.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r3.xzw).xyzw;
						r5.xyz = r3.xzw + float3(0.25, 0, 0);
						r5.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r5.xyz).xyzw;
						r3.xyz = r3.xzw + float3(0.5, 0, 0);
						r3.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r3.xyz).xyzw;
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
					r3.xyz = r4.xyz + v5.xyz;
					r3.xyz = max(r3.xyz, (float3)0);
					r3.xyz = r2.www * r3.xyz;
					r4.xyz = r0.xyz * r0.www + (float3)-0.04;
					o1.xyz = _Metallic.xxx * r4.xyz + (float3)0.04;
					r0.w = -_Metallic.x * 0.96 + 0.96;
					r2.xyz = r0.www * r1.xyz;
					r1.xyz = r3.xyz * r2.xyz;
					o3.xyz = r0.xyz * _EmissionColor.xyz + r1.xyz;
					o0.xyzw = r2.xyzw;
					o2.xyz = v2.xyz * (float3)0.5 + (float3)0.5;
					o2.w = 1.0;
					o3.w = 1.0;
			}
			#elif defined(LIGHTPROBE_SH) && defined(UNITY_HDR_ON) && defined(_ALPHATEST_ON) && defined(_METALLICGLOSSMAP)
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
					v2.xy = i.TEXCOORD1;
					v3.xyz = i.TEXCOORD2;
					v4.xyz = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD5;
					v6.xyz = i.TEXCOORD6;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0, r7 = 0;
					r0.xy = v1.xy;
					r0.z = _TextureIndex.x;
					r0.xyzw = _TextureArray.Sample(sampler_TextureArray, r0.xyz).xyzw;
					r0.w = r0.w + -_Cutoff.x;
					r0.w = asfloat((uint)((r0.w) < (0)) * 0xffffffffu);
					if (asuint(r0.w) != 0u) discard;
					r1.xyz = r0.xyz * _Color.xyz;
					r2.xyzw = _MetallicGlossMap.Sample(sampler_MetallicGlossMap, v1.zw).xyzw;
					o1.w = -_Glossiness.x + 1.0;
					r3.xyzw = _OcclusionMap.Sample(sampler_OcclusionMap, v2.xy).xyzw;
					r0.w = r3.y + -1.0;
					r3.w = _OcclusionStrength.x * r0.w + 1.0;
					r0.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r0.w) != 0u)
					{
						r0.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r2.yzw = v4.yyy * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r2.yzw = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v4.xxx + r2.yzw;
						r2.yzw = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v4.zzz + r2.yzw;
						r2.yzw = r2.yzw + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r2.yzw = (asuint(r0.www) != 0u) ? r2.yzw : v4.xyz;
						r2.yzw = r2.yzw + -unity_ProbeVolumeMin.xyz;
						r4.yzw = r2.yzw * unity_ProbeVolumeSizeInv.xyz;
						r0.w = r4.y * 0.25;
						r1.w = unity_ProbeVolumeParams.z * 0.5;
						r2.y = -unity_ProbeVolumeParams.z * 0.5 + 0.25;
						r0.w = max(r0.w, r1.w);
						r4.x = min(r2.y, r0.w);
						r5.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r4.xzw).xyzw;
						r2.yzw = r4.xzw + float3(0.25, 0, 0);
						r6.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.yzw).xyzw;
						r2.yzw = r4.xzw + float3(0.5, 0, 0);
						r4.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.yzw).xyzw;
						r7.xyz = v3.xyz;
						r7.w = 1.0;
						r5.x = dot(r5.xyzw, r7.xyzw);
						r5.y = dot(r6.xyzw, r7.xyzw);
						r5.z = dot(r4.xyzw, r7.xyzw);
					}
					else
					{
						r4.xyz = v3.xyz;
						r4.w = 1.0;
						r5.x = dot(unity_SHAr.xyzw, r4.xyzw);
						r5.y = dot(unity_SHAg.xyzw, r4.xyzw);
						r5.z = dot(unity_SHAb.xyzw, r4.xyzw);
					}
					r2.yzw = r5.xyz + v6.xyz;
					r2.yzw = max(r2.yzw, (float3)0);
					r2.yzw = r3.www * r2.yzw;
					r0.xyz = r0.xyz * _Color.xyz + (float3)-0.04;
					o1.xyz = r2.xxx * r0.xyz + (float3)0.04;
					r0.x = -r2.x * 0.96 + 0.96;
					r3.xyz = r0.xxx * r1.xyz;
					o3.xyz = r2.yzw * r3.xyz;
					o0.xyzw = r3.xyzw;
					o2.xyz = v3.xyz * (float3)0.5 + (float3)0.5;
					o2.w = 1.0;
					o3.w = 1.0;
			}
			#elif defined(LIGHTPROBE_SH) && defined(UNITY_HDR_ON) && defined(_ALPHATEST_ON) && defined(_NORMALMAP)
			void frag(v2f i, out float4 o0 : SV_Target0, out float4 o1 : SV_Target1, out float4 o2 : SV_Target2, out float4 o3 : SV_Target3)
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
					v1.xyzw = i.TEXCOORD0;
					v2.xy = i.TEXCOORD1;
					v3.xyzw = i.TEXCOORD2;
					v4.xyzw = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD4;
					v6.xyzw = i.TEXCOORD6;
					v7.xyz = i.TEXCOORD7;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0;
					r0.xy = v1.xy;
					r0.z = _TextureIndex.x;
					r0.xyzw = _TextureArray.Sample(sampler_TextureArray, r0.xyz).xyzw;
					r0.w = r0.w + -_Cutoff.x;
					r0.w = asfloat((uint)((r0.w) < (0)) * 0xffffffffu);
					if (asuint(r0.w) != 0u) discard;
					r1.xyz = r0.xyz * _Color.xyz;
					o1.w = -_Glossiness.x + 1.0;
					r2.xyzw = _BumpMap.Sample(sampler_BumpMap, v1.zw).xyzw;
					r2.x = r2.w * r2.x;
					r2.xy = r2.xy * (float2)2.0 + (float2)-1.0;
					r2.xy = r2.xy * _BumpScale.xx;
					r0.w = dot(r2.xy, r2.xy);
					r0.w = min(r0.w, 1.0);
					r0.w = -r0.w + 1.0;
					r2.z = sqrt(r0.w);
					r3.xyzw = _OcclusionMap.Sample(sampler_OcclusionMap, v2.xy).xyzw;
					r0.w = r3.y + -1.0;
					r3.w = _OcclusionStrength.x * r0.w + 1.0;
					r4.x = dot(v3.xyz, r2.xyz);
					r4.y = dot(v4.xyz, r2.xyz);
					r4.z = dot(v5.xyz, r2.xyz);
					r0.w = dot(r4.xyz, r4.xyz);
					r0.w = rsqrt(r0.w);
					r2.xyz = r0.www * r4.xyz;
					r0.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r0.w) != 0u)
					{
						r0.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r4.xyz = v4.www * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r4.xyz = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v3.www + r4.xyz;
						r4.xyz = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v5.www + r4.xyz;
						r4.xyz = r4.xyz + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r5.y = v3.w;
						r5.z = v4.w;
						r5.w = v5.w;
						r4.xyz = (asuint(r0.www) != 0u) ? r4.xyz : r5.yzw;
						r4.xyz = r4.xyz + -unity_ProbeVolumeMin.xyz;
						r4.yzw = r4.xyz * unity_ProbeVolumeSizeInv.xyz;
						r0.w = r4.y * 0.25;
						r1.w = unity_ProbeVolumeParams.z * 0.5;
						r4.y = -unity_ProbeVolumeParams.z * 0.5 + 0.25;
						r0.w = max(r0.w, r1.w);
						r4.x = min(r4.y, r0.w);
						r5.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r4.xzw).xyzw;
						r6.xyz = r4.xzw + float3(0.25, 0, 0);
						r6.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r6.xyz).xyzw;
						r4.xyz = r4.xzw + float3(0.5, 0, 0);
						r4.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r4.xyz).xyzw;
						r2.w = 1.0;
						r5.x = dot(r5.xyzw, r2.xyzw);
						r5.y = dot(r6.xyzw, r2.xyzw);
						r5.z = dot(r4.xyzw, r2.xyzw);
					}
					else
					{
						r2.w = 1.0;
						r5.x = dot(unity_SHAr.xyzw, r2.xyzw);
						r5.y = dot(unity_SHAg.xyzw, r2.xyzw);
						r5.z = dot(unity_SHAb.xyzw, r2.xyzw);
					}
					r4.xyz = r5.xyz + v7.xyz;
					r4.xyz = max(r4.xyz, (float3)0);
					r4.xyz = r3.www * r4.xyz;
					r0.xyz = r0.xyz * _Color.xyz + (float3)-0.04;
					o1.xyz = _Metallic.xxx * r0.xyz + (float3)0.04;
					r0.x = -_Metallic.x * 0.96 + 0.96;
					r3.xyz = r0.xxx * r1.xyz;
					o3.xyz = r4.xyz * r3.xyz;
					o2.xyz = r2.xyz * (float3)0.5 + (float3)0.5;
					o0.xyzw = r3.xyzw;
					o2.w = 1.0;
					o3.w = 1.0;
			}
			#elif defined(LIGHTPROBE_SH) && defined(UNITY_HDR_ON) && defined(_ALPHATEST_ON) && defined(_SPECGLOSSMAP)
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
					v2.xy = i.TEXCOORD1;
					v3.xyz = i.TEXCOORD2;
					v4.xyz = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD5;
					v6.xyz = i.TEXCOORD6;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0;
					r0.xy = v1.xy;
					r0.z = _TextureIndex.x;
					r0.xyzw = _TextureArray.Sample(sampler_TextureArray, r0.xyz).xyzw;
					r0.w = r0.w + -_Cutoff.x;
					r0.w = asfloat((uint)((r0.w) < (0)) * 0xffffffffu);
					if (asuint(r0.w) != 0u) discard;
					r1.xyz = r0.xyz * _Color.xyz;
					r2.xyzw = _SpecGlossMap.Sample(sampler_SpecGlossMap, v1.zw).xyzw;
					o1.w = -r2.x + 1.0;
					r2.xyzw = _OcclusionMap.Sample(sampler_OcclusionMap, v2.xy).xyzw;
					r0.w = r2.y + -1.0;
					r2.w = _OcclusionStrength.x * r0.w + 1.0;
					r0.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r0.w) != 0u)
					{
						r0.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r3.xyz = v4.yyy * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r3.xyz = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v4.xxx + r3.xyz;
						r3.xyz = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v4.zzz + r3.xyz;
						r3.xyz = r3.xyz + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r3.xyz = (asuint(r0.www) != 0u) ? r3.xyz : v4.xyz;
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
						r6.xyz = v3.xyz;
						r6.w = 1.0;
						r4.x = dot(r4.xyzw, r6.xyzw);
						r4.y = dot(r5.xyzw, r6.xyzw);
						r4.z = dot(r3.xyzw, r6.xyzw);
					}
					else
					{
						r3.xyz = v3.xyz;
						r3.w = 1.0;
						r4.x = dot(unity_SHAr.xyzw, r3.xyzw);
						r4.y = dot(unity_SHAg.xyzw, r3.xyzw);
						r4.z = dot(unity_SHAb.xyzw, r3.xyzw);
					}
					r3.xyz = r4.xyz + v6.xyz;
					r3.xyz = max(r3.xyz, (float3)0);
					r3.xyz = r2.www * r3.xyz;
					r0.xyz = r0.xyz * _Color.xyz + (float3)-0.04;
					o1.xyz = _Metallic.xxx * r0.xyz + (float3)0.04;
					r0.x = -_Metallic.x * 0.96 + 0.96;
					r2.xyz = r0.xxx * r1.xyz;
					o3.xyz = r3.xyz * r2.xyz;
					o0.xyzw = r2.xyzw;
					o2.xyz = v3.xyz * (float3)0.5 + (float3)0.5;
					o2.w = 1.0;
					o3.w = 1.0;
			}
			#elif defined(LIGHTPROBE_SH) && defined(UNITY_HDR_ON) && defined(_EMISSION) && defined(_METALLICGLOSSMAP)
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
					v2.xy = i.TEXCOORD1;
					v3.xyz = i.TEXCOORD2;
					v4.xyz = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD5;
					v6.xyz = i.TEXCOORD6;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0, r7 = 0;
					r0.xy = v1.xy;
					r0.z = _TextureIndex.x;
					r0.xyzw = _TextureArray.Sample(sampler_TextureArray, r0.xyz).xyzw;
					r0.xyz = r0.xyz * _Color.xyz;
					r1.xyz = r0.www * r0.xyz;
					r2.xyzw = _MetallicGlossMap.Sample(sampler_MetallicGlossMap, v1.zw).xyzw;
					o1.w = -_Glossiness.x + 1.0;
					r3.xyzw = _OcclusionMap.Sample(sampler_OcclusionMap, v2.xy).xyzw;
					r1.w = r3.y + -1.0;
					r3.w = _OcclusionStrength.x * r1.w + 1.0;
					r1.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r1.w) != 0u)
					{
						r1.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r2.yzw = v4.yyy * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r2.yzw = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v4.xxx + r2.yzw;
						r2.yzw = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v4.zzz + r2.yzw;
						r2.yzw = r2.yzw + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r2.yzw = (asuint(r1.www) != 0u) ? r2.yzw : v4.xyz;
						r2.yzw = r2.yzw + -unity_ProbeVolumeMin.xyz;
						r4.yzw = r2.yzw * unity_ProbeVolumeSizeInv.xyz;
						r1.w = r4.y * 0.25;
						r2.y = unity_ProbeVolumeParams.z * 0.5;
						r2.z = -unity_ProbeVolumeParams.z * 0.5 + 0.25;
						r1.w = max(r1.w, r2.y);
						r4.x = min(r2.z, r1.w);
						r5.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r4.xzw).xyzw;
						r2.yzw = r4.xzw + float3(0.25, 0, 0);
						r6.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.yzw).xyzw;
						r2.yzw = r4.xzw + float3(0.5, 0, 0);
						r4.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.yzw).xyzw;
						r7.xyz = v3.xyz;
						r7.w = 1.0;
						r5.x = dot(r5.xyzw, r7.xyzw);
						r5.y = dot(r6.xyzw, r7.xyzw);
						r5.z = dot(r4.xyzw, r7.xyzw);
					}
					else
					{
						r4.xyz = v3.xyz;
						r4.w = 1.0;
						r5.x = dot(unity_SHAr.xyzw, r4.xyzw);
						r5.y = dot(unity_SHAg.xyzw, r4.xyzw);
						r5.z = dot(unity_SHAb.xyzw, r4.xyzw);
					}
					r2.yzw = r5.xyz + v6.xyz;
					r2.yzw = max(r2.yzw, (float3)0);
					r2.yzw = r3.www * r2.yzw;
					r4.xyz = r0.xyz * r0.www + (float3)-0.04;
					o1.xyz = r2.xxx * r4.xyz + (float3)0.04;
					r0.w = -r2.x * 0.96 + 0.96;
					r3.xyz = r0.www * r1.xyz;
					r1.xyz = r2.yzw * r3.xyz;
					o3.xyz = r0.xyz * _EmissionColor.xyz + r1.xyz;
					o0.xyzw = r3.xyzw;
					o2.xyz = v3.xyz * (float3)0.5 + (float3)0.5;
					o2.w = 1.0;
					o3.w = 1.0;
			}
			#elif defined(LIGHTPROBE_SH) && defined(UNITY_HDR_ON) && defined(_EMISSION) && defined(_NORMALMAP)
			void frag(v2f i, out float4 o0 : SV_Target0, out float4 o1 : SV_Target1, out float4 o2 : SV_Target2, out float4 o3 : SV_Target3)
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
					v1.xyzw = i.TEXCOORD0;
					v2.xy = i.TEXCOORD1;
					v3.xyzw = i.TEXCOORD2;
					v4.xyzw = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD4;
					v6.xyzw = i.TEXCOORD6;
					v7.xyz = i.TEXCOORD7;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0;
					r0.xy = v1.xy;
					r0.z = _TextureIndex.x;
					r0.xyzw = _TextureArray.Sample(sampler_TextureArray, r0.xyz).xyzw;
					r0.xyz = r0.xyz * _Color.xyz;
					r1.xyz = r0.www * r0.xyz;
					o1.w = -_Glossiness.x + 1.0;
					r2.xyzw = _BumpMap.Sample(sampler_BumpMap, v1.zw).xyzw;
					r2.x = r2.w * r2.x;
					r2.xy = r2.xy * (float2)2.0 + (float2)-1.0;
					r2.xy = r2.xy * _BumpScale.xx;
					r1.w = dot(r2.xy, r2.xy);
					r1.w = min(r1.w, 1.0);
					r1.w = -r1.w + 1.0;
					r2.z = sqrt(r1.w);
					r3.xyzw = _OcclusionMap.Sample(sampler_OcclusionMap, v2.xy).xyzw;
					r1.w = r3.y + -1.0;
					r3.w = _OcclusionStrength.x * r1.w + 1.0;
					r4.x = dot(v3.xyz, r2.xyz);
					r4.y = dot(v4.xyz, r2.xyz);
					r4.z = dot(v5.xyz, r2.xyz);
					r1.w = dot(r4.xyz, r4.xyz);
					r1.w = rsqrt(r1.w);
					r2.xyz = r1.www * r4.xyz;
					r1.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r1.w) != 0u)
					{
						r1.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r4.xyz = v4.www * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r4.xyz = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v3.www + r4.xyz;
						r4.xyz = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v5.www + r4.xyz;
						r4.xyz = r4.xyz + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r5.y = v3.w;
						r5.z = v4.w;
						r5.w = v5.w;
						r4.xyz = (asuint(r1.www) != 0u) ? r4.xyz : r5.yzw;
						r4.xyz = r4.xyz + -unity_ProbeVolumeMin.xyz;
						r4.yzw = r4.xyz * unity_ProbeVolumeSizeInv.xyz;
						r1.w = r4.y * 0.25;
						r4.y = unity_ProbeVolumeParams.z * 0.5;
						r5.x = -unity_ProbeVolumeParams.z * 0.5 + 0.25;
						r1.w = max(r1.w, r4.y);
						r4.x = min(r5.x, r1.w);
						r5.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r4.xzw).xyzw;
						r6.xyz = r4.xzw + float3(0.25, 0, 0);
						r6.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r6.xyz).xyzw;
						r4.xyz = r4.xzw + float3(0.5, 0, 0);
						r4.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r4.xyz).xyzw;
						r2.w = 1.0;
						r5.x = dot(r5.xyzw, r2.xyzw);
						r5.y = dot(r6.xyzw, r2.xyzw);
						r5.z = dot(r4.xyzw, r2.xyzw);
					}
					else
					{
						r2.w = 1.0;
						r5.x = dot(unity_SHAr.xyzw, r2.xyzw);
						r5.y = dot(unity_SHAg.xyzw, r2.xyzw);
						r5.z = dot(unity_SHAb.xyzw, r2.xyzw);
					}
					r4.xyz = r5.xyz + v7.xyz;
					r4.xyz = max(r4.xyz, (float3)0);
					r4.xyz = r3.www * r4.xyz;
					r5.xyz = r0.xyz * r0.www + (float3)-0.04;
					o1.xyz = _Metallic.xxx * r5.xyz + (float3)0.04;
					r0.w = -_Metallic.x * 0.96 + 0.96;
					r3.xyz = r0.www * r1.xyz;
					r1.xyz = r4.xyz * r3.xyz;
					o2.xyz = r2.xyz * (float3)0.5 + (float3)0.5;
					o3.xyz = r0.xyz * _EmissionColor.xyz + r1.xyz;
					o0.xyzw = r3.xyzw;
					o2.w = 1.0;
					o3.w = 1.0;
			}
			#elif defined(LIGHTPROBE_SH) && defined(UNITY_HDR_ON) && defined(_EMISSION) && defined(_SPECGLOSSMAP)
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
					v2.xy = i.TEXCOORD1;
					v3.xyz = i.TEXCOORD2;
					v4.xyz = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD5;
					v6.xyz = i.TEXCOORD6;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0;
					r0.xy = v1.xy;
					r0.z = _TextureIndex.x;
					r0.xyzw = _TextureArray.Sample(sampler_TextureArray, r0.xyz).xyzw;
					r0.xyz = r0.xyz * _Color.xyz;
					r1.xyz = r0.www * r0.xyz;
					r2.xyzw = _SpecGlossMap.Sample(sampler_SpecGlossMap, v1.zw).xyzw;
					o1.w = -r2.x + 1.0;
					r2.xyzw = _OcclusionMap.Sample(sampler_OcclusionMap, v2.xy).xyzw;
					r1.w = r2.y + -1.0;
					r2.w = _OcclusionStrength.x * r1.w + 1.0;
					r1.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r1.w) != 0u)
					{
						r1.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r3.xyz = v4.yyy * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r3.xyz = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v4.xxx + r3.xyz;
						r3.xyz = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v4.zzz + r3.xyz;
						r3.xyz = r3.xyz + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r3.xyz = (asuint(r1.www) != 0u) ? r3.xyz : v4.xyz;
						r3.xyz = r3.xyz + -unity_ProbeVolumeMin.xyz;
						r3.yzw = r3.xyz * unity_ProbeVolumeSizeInv.xyz;
						r1.w = r3.y * 0.25;
						r3.y = unity_ProbeVolumeParams.z * 0.5;
						r4.x = -unity_ProbeVolumeParams.z * 0.5 + 0.25;
						r1.w = max(r1.w, r3.y);
						r3.x = min(r4.x, r1.w);
						r4.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r3.xzw).xyzw;
						r5.xyz = r3.xzw + float3(0.25, 0, 0);
						r5.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r5.xyz).xyzw;
						r3.xyz = r3.xzw + float3(0.5, 0, 0);
						r3.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r3.xyz).xyzw;
						r6.xyz = v3.xyz;
						r6.w = 1.0;
						r4.x = dot(r4.xyzw, r6.xyzw);
						r4.y = dot(r5.xyzw, r6.xyzw);
						r4.z = dot(r3.xyzw, r6.xyzw);
					}
					else
					{
						r3.xyz = v3.xyz;
						r3.w = 1.0;
						r4.x = dot(unity_SHAr.xyzw, r3.xyzw);
						r4.y = dot(unity_SHAg.xyzw, r3.xyzw);
						r4.z = dot(unity_SHAb.xyzw, r3.xyzw);
					}
					r3.xyz = r4.xyz + v6.xyz;
					r3.xyz = max(r3.xyz, (float3)0);
					r3.xyz = r2.www * r3.xyz;
					r4.xyz = r0.xyz * r0.www + (float3)-0.04;
					o1.xyz = _Metallic.xxx * r4.xyz + (float3)0.04;
					r0.w = -_Metallic.x * 0.96 + 0.96;
					r2.xyz = r0.www * r1.xyz;
					r1.xyz = r3.xyz * r2.xyz;
					o3.xyz = r0.xyz * _EmissionColor.xyz + r1.xyz;
					o0.xyzw = r2.xyzw;
					o2.xyz = v3.xyz * (float3)0.5 + (float3)0.5;
					o2.w = 1.0;
					o3.w = 1.0;
			}
			#elif defined(LIGHTPROBE_SH) && defined(UNITY_HDR_ON) && defined(_METALLICGLOSSMAP) && defined(_NORMALMAP)
			void frag(v2f i, out float4 o0 : SV_Target0, out float4 o1 : SV_Target1, out float4 o2 : SV_Target2, out float4 o3 : SV_Target3)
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
					v1.xyzw = i.TEXCOORD0;
					v2.xyzw = i.TEXCOORD1;
					v3.xyzw = i.TEXCOORD2;
					v4.xyzw = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD4;
					v6.xyzw = i.TEXCOORD6;
					v7.xyz = i.TEXCOORD7;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0, r7 = 0;
					r0.xy = v1.xy;
					r0.z = _TextureIndex.x;
					r0.xyzw = _TextureArray.Sample(sampler_TextureArray, r0.xyz).xyzw;
					r1.xyz = r0.xyz * _Color.xyz;
					r2.xyzw = _MetallicGlossMap.Sample(sampler_MetallicGlossMap, v1.zw).xyzw;
					o1.w = -_Glossiness.x + 1.0;
					r3.xyzw = _BumpMap.Sample(sampler_BumpMap, v2.xy).xyzw;
					r3.x = r3.w * r3.x;
					r2.yz = r3.xy * (float2)2.0 + (float2)-1.0;
					r3.xy = r2.yz * _BumpScale.xx;
					r0.w = dot(r3.xy, r3.xy);
					r0.w = min(r0.w, 1.0);
					r0.w = -r0.w + 1.0;
					r3.z = sqrt(r0.w);
					r4.xyzw = _OcclusionMap.Sample(sampler_OcclusionMap, v2.zw).xyzw;
					r0.w = r4.y + -1.0;
					r4.w = _OcclusionStrength.x * r0.w + 1.0;
					r5.x = dot(v3.xyz, r3.xyz);
					r5.y = dot(v4.xyz, r3.xyz);
					r5.z = dot(v5.xyz, r3.xyz);
					r0.w = dot(r5.xyz, r5.xyz);
					r0.w = rsqrt(r0.w);
					r3.xyz = r0.www * r5.xyz;
					r0.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r0.w) != 0u)
					{
						r0.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r2.yzw = v4.www * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r2.yzw = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v3.www + r2.yzw;
						r2.yzw = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v5.www + r2.yzw;
						r2.yzw = r2.yzw + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r5.y = v3.w;
						r5.z = v4.w;
						r5.w = v5.w;
						r2.yzw = (asuint(r0.www) != 0u) ? r2.yzw : r5.yzw;
						r2.yzw = r2.yzw + -unity_ProbeVolumeMin.xyz;
						r5.yzw = r2.yzw * unity_ProbeVolumeSizeInv.xyz;
						r0.w = r5.y * 0.25;
						r1.w = unity_ProbeVolumeParams.z * 0.5;
						r2.y = -unity_ProbeVolumeParams.z * 0.5 + 0.25;
						r0.w = max(r0.w, r1.w);
						r5.x = min(r2.y, r0.w);
						r6.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r5.xzw).xyzw;
						r2.yzw = r5.xzw + float3(0.25, 0, 0);
						r7.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.yzw).xyzw;
						r2.yzw = r5.xzw + float3(0.5, 0, 0);
						r5.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.yzw).xyzw;
						r3.w = 1.0;
						r6.x = dot(r6.xyzw, r3.xyzw);
						r6.y = dot(r7.xyzw, r3.xyzw);
						r6.z = dot(r5.xyzw, r3.xyzw);
					}
					else
					{
						r3.w = 1.0;
						r6.x = dot(unity_SHAr.xyzw, r3.xyzw);
						r6.y = dot(unity_SHAg.xyzw, r3.xyzw);
						r6.z = dot(unity_SHAb.xyzw, r3.xyzw);
					}
					r2.yzw = r6.xyz + v7.xyz;
					r2.yzw = max(r2.yzw, (float3)0);
					r2.yzw = r4.www * r2.yzw;
					r0.xyz = r0.xyz * _Color.xyz + (float3)-0.04;
					o1.xyz = r2.xxx * r0.xyz + (float3)0.04;
					r0.x = -r2.x * 0.96 + 0.96;
					r4.xyz = r0.xxx * r1.xyz;
					o3.xyz = r2.yzw * r4.xyz;
					o2.xyz = r3.xyz * (float3)0.5 + (float3)0.5;
					o0.xyzw = r4.xyzw;
					o2.w = 1.0;
					o3.w = 1.0;
			}
			#elif defined(LIGHTPROBE_SH) && defined(UNITY_HDR_ON) && defined(_METALLICGLOSSMAP) && defined(_SPECGLOSSMAP)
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
					v3.xyz = i.TEXCOORD2;
					v4.xyz = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD5;
					v6.xyz = i.TEXCOORD6;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0, r7 = 0;
					r0.xy = v1.xy;
					r0.z = _TextureIndex.x;
					r0.xyzw = _TextureArray.Sample(sampler_TextureArray, r0.xyz).xyzw;
					r1.xyz = r0.xyz * _Color.xyz;
					r2.xyzw = _MetallicGlossMap.Sample(sampler_MetallicGlossMap, v2.xy).xyzw;
					r3.xyzw = _SpecGlossMap.Sample(sampler_SpecGlossMap, v1.zw).xyzw;
					o1.w = -r3.x + 1.0;
					r3.xyzw = _OcclusionMap.Sample(sampler_OcclusionMap, v2.zw).xyzw;
					r0.w = r3.y + -1.0;
					r3.w = _OcclusionStrength.x * r0.w + 1.0;
					r0.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r0.w) != 0u)
					{
						r0.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r2.yzw = v4.yyy * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r2.yzw = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v4.xxx + r2.yzw;
						r2.yzw = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v4.zzz + r2.yzw;
						r2.yzw = r2.yzw + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r2.yzw = (asuint(r0.www) != 0u) ? r2.yzw : v4.xyz;
						r2.yzw = r2.yzw + -unity_ProbeVolumeMin.xyz;
						r4.yzw = r2.yzw * unity_ProbeVolumeSizeInv.xyz;
						r0.w = r4.y * 0.25;
						r1.w = unity_ProbeVolumeParams.z * 0.5;
						r2.y = -unity_ProbeVolumeParams.z * 0.5 + 0.25;
						r0.w = max(r0.w, r1.w);
						r4.x = min(r2.y, r0.w);
						r5.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r4.xzw).xyzw;
						r2.yzw = r4.xzw + float3(0.25, 0, 0);
						r6.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.yzw).xyzw;
						r2.yzw = r4.xzw + float3(0.5, 0, 0);
						r4.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.yzw).xyzw;
						r7.xyz = v3.xyz;
						r7.w = 1.0;
						r5.x = dot(r5.xyzw, r7.xyzw);
						r5.y = dot(r6.xyzw, r7.xyzw);
						r5.z = dot(r4.xyzw, r7.xyzw);
					}
					else
					{
						r4.xyz = v3.xyz;
						r4.w = 1.0;
						r5.x = dot(unity_SHAr.xyzw, r4.xyzw);
						r5.y = dot(unity_SHAg.xyzw, r4.xyzw);
						r5.z = dot(unity_SHAb.xyzw, r4.xyzw);
					}
					r2.yzw = r5.xyz + v6.xyz;
					r2.yzw = max(r2.yzw, (float3)0);
					r2.yzw = r3.www * r2.yzw;
					r0.xyz = r0.xyz * _Color.xyz + (float3)-0.04;
					o1.xyz = r2.xxx * r0.xyz + (float3)0.04;
					r0.x = -r2.x * 0.96 + 0.96;
					r3.xyz = r0.xxx * r1.xyz;
					o3.xyz = r2.yzw * r3.xyz;
					o0.xyzw = r3.xyzw;
					o2.xyz = v3.xyz * (float3)0.5 + (float3)0.5;
					o2.w = 1.0;
					o3.w = 1.0;
			}
			#elif defined(LIGHTPROBE_SH) && defined(UNITY_HDR_ON) && defined(_NORMALMAP) && defined(_SPECGLOSSMAP)
			void frag(v2f i, out float4 o0 : SV_Target0, out float4 o1 : SV_Target1, out float4 o2 : SV_Target2, out float4 o3 : SV_Target3)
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
					v1.xyzw = i.TEXCOORD0;
					v2.xyzw = i.TEXCOORD1;
					v3.xyzw = i.TEXCOORD2;
					v4.xyzw = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD4;
					v6.xyzw = i.TEXCOORD6;
					v7.xyz = i.TEXCOORD7;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0;
					r0.xy = v1.xy;
					r0.z = _TextureIndex.x;
					r0.xyzw = _TextureArray.Sample(sampler_TextureArray, r0.xyz).xyzw;
					r1.xyz = r0.xyz * _Color.xyz;
					r2.xyzw = _SpecGlossMap.Sample(sampler_SpecGlossMap, v1.zw).xyzw;
					o1.w = -r2.x + 1.0;
					r2.xyzw = _BumpMap.Sample(sampler_BumpMap, v2.xy).xyzw;
					r2.x = r2.w * r2.x;
					r2.xy = r2.xy * (float2)2.0 + (float2)-1.0;
					r2.xy = r2.xy * _BumpScale.xx;
					r0.w = dot(r2.xy, r2.xy);
					r0.w = min(r0.w, 1.0);
					r0.w = -r0.w + 1.0;
					r2.z = sqrt(r0.w);
					r3.xyzw = _OcclusionMap.Sample(sampler_OcclusionMap, v2.zw).xyzw;
					r0.w = r3.y + -1.0;
					r3.w = _OcclusionStrength.x * r0.w + 1.0;
					r4.x = dot(v3.xyz, r2.xyz);
					r4.y = dot(v4.xyz, r2.xyz);
					r4.z = dot(v5.xyz, r2.xyz);
					r0.w = dot(r4.xyz, r4.xyz);
					r0.w = rsqrt(r0.w);
					r2.xyz = r0.www * r4.xyz;
					r0.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r0.w) != 0u)
					{
						r0.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r4.xyz = v4.www * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r4.xyz = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v3.www + r4.xyz;
						r4.xyz = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v5.www + r4.xyz;
						r4.xyz = r4.xyz + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r5.y = v3.w;
						r5.z = v4.w;
						r5.w = v5.w;
						r4.xyz = (asuint(r0.www) != 0u) ? r4.xyz : r5.yzw;
						r4.xyz = r4.xyz + -unity_ProbeVolumeMin.xyz;
						r4.yzw = r4.xyz * unity_ProbeVolumeSizeInv.xyz;
						r0.w = r4.y * 0.25;
						r1.w = unity_ProbeVolumeParams.z * 0.5;
						r4.y = -unity_ProbeVolumeParams.z * 0.5 + 0.25;
						r0.w = max(r0.w, r1.w);
						r4.x = min(r4.y, r0.w);
						r5.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r4.xzw).xyzw;
						r6.xyz = r4.xzw + float3(0.25, 0, 0);
						r6.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r6.xyz).xyzw;
						r4.xyz = r4.xzw + float3(0.5, 0, 0);
						r4.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r4.xyz).xyzw;
						r2.w = 1.0;
						r5.x = dot(r5.xyzw, r2.xyzw);
						r5.y = dot(r6.xyzw, r2.xyzw);
						r5.z = dot(r4.xyzw, r2.xyzw);
					}
					else
					{
						r2.w = 1.0;
						r5.x = dot(unity_SHAr.xyzw, r2.xyzw);
						r5.y = dot(unity_SHAg.xyzw, r2.xyzw);
						r5.z = dot(unity_SHAb.xyzw, r2.xyzw);
					}
					r4.xyz = r5.xyz + v7.xyz;
					r4.xyz = max(r4.xyz, (float3)0);
					r4.xyz = r3.www * r4.xyz;
					r0.xyz = r0.xyz * _Color.xyz + (float3)-0.04;
					o1.xyz = _Metallic.xxx * r0.xyz + (float3)0.04;
					r0.x = -_Metallic.x * 0.96 + 0.96;
					r3.xyz = r0.xxx * r1.xyz;
					o3.xyz = r4.xyz * r3.xyz;
					o2.xyz = r2.xyz * (float3)0.5 + (float3)0.5;
					o0.xyzw = r3.xyzw;
					o2.w = 1.0;
					o3.w = 1.0;
			}
			#elif defined(LIGHTPROBE_SH) && defined(_ALPHATEST_ON) && defined(_EMISSION) && defined(_METALLICGLOSSMAP)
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
					v2.xy = i.TEXCOORD1;
					v3.xyz = i.TEXCOORD2;
					v4.xyz = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD5;
					v6.xyz = i.TEXCOORD6;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0, r7 = 0;
					r0.xy = v1.xy;
					r0.z = _TextureIndex.x;
					r0.xyzw = _TextureArray.Sample(sampler_TextureArray, r0.xyz).xyzw;
					r1.x = r0.w + -_Cutoff.x;
					r1.x = asfloat((uint)((r1.x) < (0)) * 0xffffffffu);
					if (asuint(r1.x) != 0u) discard;
					r0.xyz = r0.xyz * _Color.xyz;
					r1.xyz = r0.www * r0.xyz;
					r2.xyzw = _MetallicGlossMap.Sample(sampler_MetallicGlossMap, v1.zw).xyzw;
					o1.w = -_Glossiness.x + 1.0;
					r3.xyzw = _OcclusionMap.Sample(sampler_OcclusionMap, v2.xy).xyzw;
					r1.w = r3.y + -1.0;
					r3.w = _OcclusionStrength.x * r1.w + 1.0;
					r1.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r1.w) != 0u)
					{
						r1.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r2.yzw = v4.yyy * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r2.yzw = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v4.xxx + r2.yzw;
						r2.yzw = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v4.zzz + r2.yzw;
						r2.yzw = r2.yzw + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r2.yzw = (asuint(r1.www) != 0u) ? r2.yzw : v4.xyz;
						r2.yzw = r2.yzw + -unity_ProbeVolumeMin.xyz;
						r4.yzw = r2.yzw * unity_ProbeVolumeSizeInv.xyz;
						r1.w = r4.y * 0.25;
						r2.y = unity_ProbeVolumeParams.z * 0.5;
						r2.z = -unity_ProbeVolumeParams.z * 0.5 + 0.25;
						r1.w = max(r1.w, r2.y);
						r4.x = min(r2.z, r1.w);
						r5.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r4.xzw).xyzw;
						r2.yzw = r4.xzw + float3(0.25, 0, 0);
						r6.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.yzw).xyzw;
						r2.yzw = r4.xzw + float3(0.5, 0, 0);
						r4.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.yzw).xyzw;
						r7.xyz = v3.xyz;
						r7.w = 1.0;
						r5.x = dot(r5.xyzw, r7.xyzw);
						r5.y = dot(r6.xyzw, r7.xyzw);
						r5.z = dot(r4.xyzw, r7.xyzw);
					}
					else
					{
						r4.xyz = v3.xyz;
						r4.w = 1.0;
						r5.x = dot(unity_SHAr.xyzw, r4.xyzw);
						r5.y = dot(unity_SHAg.xyzw, r4.xyzw);
						r5.z = dot(unity_SHAb.xyzw, r4.xyzw);
					}
					r2.yzw = r5.xyz + v6.xyz;
					r2.yzw = max(r2.yzw, (float3)0);
					r2.yzw = r3.www * r2.yzw;
					r4.xyz = r0.xyz * r0.www + (float3)-0.04;
					o1.xyz = r2.xxx * r4.xyz + (float3)0.04;
					r0.w = -r2.x * 0.96 + 0.96;
					r3.xyz = r0.www * r1.xyz;
					r1.xyz = r2.yzw * r3.xyz;
					r0.xyz = r0.xyz * _EmissionColor.xyz + r1.xyz;
					o3.xyz = exp2(-r0.xyz);
					o0.xyzw = r3.xyzw;
					o2.xyz = v3.xyz * (float3)0.5 + (float3)0.5;
					o2.w = 1.0;
					o3.w = 1.0;
			}
			#elif defined(LIGHTPROBE_SH) && defined(_ALPHATEST_ON) && defined(_EMISSION) && defined(_NORMALMAP)
			void frag(v2f i, out float4 o0 : SV_Target0, out float4 o1 : SV_Target1, out float4 o2 : SV_Target2, out float4 o3 : SV_Target3)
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
					v1.xyzw = i.TEXCOORD0;
					v2.xy = i.TEXCOORD1;
					v3.xyzw = i.TEXCOORD2;
					v4.xyzw = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD4;
					v6.xyzw = i.TEXCOORD6;
					v7.xyz = i.TEXCOORD7;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0;
					r0.xy = v1.xy;
					r0.z = _TextureIndex.x;
					r0.xyzw = _TextureArray.Sample(sampler_TextureArray, r0.xyz).xyzw;
					r1.x = r0.w + -_Cutoff.x;
					r1.x = asfloat((uint)((r1.x) < (0)) * 0xffffffffu);
					if (asuint(r1.x) != 0u) discard;
					r0.xyz = r0.xyz * _Color.xyz;
					r1.xyz = r0.www * r0.xyz;
					o1.w = -_Glossiness.x + 1.0;
					r2.xyzw = _BumpMap.Sample(sampler_BumpMap, v1.zw).xyzw;
					r2.x = r2.w * r2.x;
					r2.xy = r2.xy * (float2)2.0 + (float2)-1.0;
					r2.xy = r2.xy * _BumpScale.xx;
					r1.w = dot(r2.xy, r2.xy);
					r1.w = min(r1.w, 1.0);
					r1.w = -r1.w + 1.0;
					r2.z = sqrt(r1.w);
					r3.xyzw = _OcclusionMap.Sample(sampler_OcclusionMap, v2.xy).xyzw;
					r1.w = r3.y + -1.0;
					r3.w = _OcclusionStrength.x * r1.w + 1.0;
					r4.x = dot(v3.xyz, r2.xyz);
					r4.y = dot(v4.xyz, r2.xyz);
					r4.z = dot(v5.xyz, r2.xyz);
					r1.w = dot(r4.xyz, r4.xyz);
					r1.w = rsqrt(r1.w);
					r2.xyz = r1.www * r4.xyz;
					r1.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r1.w) != 0u)
					{
						r1.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r4.xyz = v4.www * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r4.xyz = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v3.www + r4.xyz;
						r4.xyz = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v5.www + r4.xyz;
						r4.xyz = r4.xyz + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r5.y = v3.w;
						r5.z = v4.w;
						r5.w = v5.w;
						r4.xyz = (asuint(r1.www) != 0u) ? r4.xyz : r5.yzw;
						r4.xyz = r4.xyz + -unity_ProbeVolumeMin.xyz;
						r4.yzw = r4.xyz * unity_ProbeVolumeSizeInv.xyz;
						r1.w = r4.y * 0.25;
						r4.y = unity_ProbeVolumeParams.z * 0.5;
						r5.x = -unity_ProbeVolumeParams.z * 0.5 + 0.25;
						r1.w = max(r1.w, r4.y);
						r4.x = min(r5.x, r1.w);
						r5.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r4.xzw).xyzw;
						r6.xyz = r4.xzw + float3(0.25, 0, 0);
						r6.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r6.xyz).xyzw;
						r4.xyz = r4.xzw + float3(0.5, 0, 0);
						r4.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r4.xyz).xyzw;
						r2.w = 1.0;
						r5.x = dot(r5.xyzw, r2.xyzw);
						r5.y = dot(r6.xyzw, r2.xyzw);
						r5.z = dot(r4.xyzw, r2.xyzw);
					}
					else
					{
						r2.w = 1.0;
						r5.x = dot(unity_SHAr.xyzw, r2.xyzw);
						r5.y = dot(unity_SHAg.xyzw, r2.xyzw);
						r5.z = dot(unity_SHAb.xyzw, r2.xyzw);
					}
					r4.xyz = r5.xyz + v7.xyz;
					r4.xyz = max(r4.xyz, (float3)0);
					r4.xyz = r3.www * r4.xyz;
					r5.xyz = r0.xyz * r0.www + (float3)-0.04;
					o1.xyz = _Metallic.xxx * r5.xyz + (float3)0.04;
					r0.w = -_Metallic.x * 0.96 + 0.96;
					r3.xyz = r0.www * r1.xyz;
					r1.xyz = r4.xyz * r3.xyz;
					o2.xyz = r2.xyz * (float3)0.5 + (float3)0.5;
					r0.xyz = r0.xyz * _EmissionColor.xyz + r1.xyz;
					o3.xyz = exp2(-r0.xyz);
					o0.xyzw = r3.xyzw;
					o2.w = 1.0;
					o3.w = 1.0;
			}
			#elif defined(LIGHTPROBE_SH) && defined(_ALPHATEST_ON) && defined(_EMISSION) && defined(_SPECGLOSSMAP)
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
					v2.xy = i.TEXCOORD1;
					v3.xyz = i.TEXCOORD2;
					v4.xyz = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD5;
					v6.xyz = i.TEXCOORD6;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0;
					r0.xy = v1.xy;
					r0.z = _TextureIndex.x;
					r0.xyzw = _TextureArray.Sample(sampler_TextureArray, r0.xyz).xyzw;
					r1.x = r0.w + -_Cutoff.x;
					r1.x = asfloat((uint)((r1.x) < (0)) * 0xffffffffu);
					if (asuint(r1.x) != 0u) discard;
					r0.xyz = r0.xyz * _Color.xyz;
					r1.xyz = r0.www * r0.xyz;
					r2.xyzw = _SpecGlossMap.Sample(sampler_SpecGlossMap, v1.zw).xyzw;
					o1.w = -r2.x + 1.0;
					r2.xyzw = _OcclusionMap.Sample(sampler_OcclusionMap, v2.xy).xyzw;
					r1.w = r2.y + -1.0;
					r2.w = _OcclusionStrength.x * r1.w + 1.0;
					r1.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r1.w) != 0u)
					{
						r1.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r3.xyz = v4.yyy * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r3.xyz = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v4.xxx + r3.xyz;
						r3.xyz = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v4.zzz + r3.xyz;
						r3.xyz = r3.xyz + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r3.xyz = (asuint(r1.www) != 0u) ? r3.xyz : v4.xyz;
						r3.xyz = r3.xyz + -unity_ProbeVolumeMin.xyz;
						r3.yzw = r3.xyz * unity_ProbeVolumeSizeInv.xyz;
						r1.w = r3.y * 0.25;
						r3.y = unity_ProbeVolumeParams.z * 0.5;
						r4.x = -unity_ProbeVolumeParams.z * 0.5 + 0.25;
						r1.w = max(r1.w, r3.y);
						r3.x = min(r4.x, r1.w);
						r4.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r3.xzw).xyzw;
						r5.xyz = r3.xzw + float3(0.25, 0, 0);
						r5.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r5.xyz).xyzw;
						r3.xyz = r3.xzw + float3(0.5, 0, 0);
						r3.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r3.xyz).xyzw;
						r6.xyz = v3.xyz;
						r6.w = 1.0;
						r4.x = dot(r4.xyzw, r6.xyzw);
						r4.y = dot(r5.xyzw, r6.xyzw);
						r4.z = dot(r3.xyzw, r6.xyzw);
					}
					else
					{
						r3.xyz = v3.xyz;
						r3.w = 1.0;
						r4.x = dot(unity_SHAr.xyzw, r3.xyzw);
						r4.y = dot(unity_SHAg.xyzw, r3.xyzw);
						r4.z = dot(unity_SHAb.xyzw, r3.xyzw);
					}
					r3.xyz = r4.xyz + v6.xyz;
					r3.xyz = max(r3.xyz, (float3)0);
					r3.xyz = r2.www * r3.xyz;
					r4.xyz = r0.xyz * r0.www + (float3)-0.04;
					o1.xyz = _Metallic.xxx * r4.xyz + (float3)0.04;
					r0.w = -_Metallic.x * 0.96 + 0.96;
					r2.xyz = r0.www * r1.xyz;
					r1.xyz = r3.xyz * r2.xyz;
					r0.xyz = r0.xyz * _EmissionColor.xyz + r1.xyz;
					o3.xyz = exp2(-r0.xyz);
					o0.xyzw = r2.xyzw;
					o2.xyz = v3.xyz * (float3)0.5 + (float3)0.5;
					o2.w = 1.0;
					o3.w = 1.0;
			}
			#elif defined(LIGHTPROBE_SH) && defined(_ALPHATEST_ON) && defined(_METALLICGLOSSMAP) && defined(_NORMALMAP)
			void frag(v2f i, out float4 o0 : SV_Target0, out float4 o1 : SV_Target1, out float4 o2 : SV_Target2, out float4 o3 : SV_Target3)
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
					v1.xyzw = i.TEXCOORD0;
					v2.xyzw = i.TEXCOORD1;
					v3.xyzw = i.TEXCOORD2;
					v4.xyzw = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD4;
					v6.xyzw = i.TEXCOORD6;
					v7.xyz = i.TEXCOORD7;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0, r7 = 0;
					r0.xy = v1.xy;
					r0.z = _TextureIndex.x;
					r0.xyzw = _TextureArray.Sample(sampler_TextureArray, r0.xyz).xyzw;
					r0.w = r0.w + -_Cutoff.x;
					r0.w = asfloat((uint)((r0.w) < (0)) * 0xffffffffu);
					if (asuint(r0.w) != 0u) discard;
					r1.xyz = r0.xyz * _Color.xyz;
					r2.xyzw = _MetallicGlossMap.Sample(sampler_MetallicGlossMap, v1.zw).xyzw;
					o1.w = -_Glossiness.x + 1.0;
					r3.xyzw = _BumpMap.Sample(sampler_BumpMap, v2.xy).xyzw;
					r3.x = r3.w * r3.x;
					r2.yz = r3.xy * (float2)2.0 + (float2)-1.0;
					r3.xy = r2.yz * _BumpScale.xx;
					r0.w = dot(r3.xy, r3.xy);
					r0.w = min(r0.w, 1.0);
					r0.w = -r0.w + 1.0;
					r3.z = sqrt(r0.w);
					r4.xyzw = _OcclusionMap.Sample(sampler_OcclusionMap, v2.zw).xyzw;
					r0.w = r4.y + -1.0;
					r4.w = _OcclusionStrength.x * r0.w + 1.0;
					r5.x = dot(v3.xyz, r3.xyz);
					r5.y = dot(v4.xyz, r3.xyz);
					r5.z = dot(v5.xyz, r3.xyz);
					r0.w = dot(r5.xyz, r5.xyz);
					r0.w = rsqrt(r0.w);
					r3.xyz = r0.www * r5.xyz;
					r0.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r0.w) != 0u)
					{
						r0.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r2.yzw = v4.www * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r2.yzw = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v3.www + r2.yzw;
						r2.yzw = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v5.www + r2.yzw;
						r2.yzw = r2.yzw + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r5.y = v3.w;
						r5.z = v4.w;
						r5.w = v5.w;
						r2.yzw = (asuint(r0.www) != 0u) ? r2.yzw : r5.yzw;
						r2.yzw = r2.yzw + -unity_ProbeVolumeMin.xyz;
						r5.yzw = r2.yzw * unity_ProbeVolumeSizeInv.xyz;
						r0.w = r5.y * 0.25;
						r1.w = unity_ProbeVolumeParams.z * 0.5;
						r2.y = -unity_ProbeVolumeParams.z * 0.5 + 0.25;
						r0.w = max(r0.w, r1.w);
						r5.x = min(r2.y, r0.w);
						r6.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r5.xzw).xyzw;
						r2.yzw = r5.xzw + float3(0.25, 0, 0);
						r7.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.yzw).xyzw;
						r2.yzw = r5.xzw + float3(0.5, 0, 0);
						r5.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.yzw).xyzw;
						r3.w = 1.0;
						r6.x = dot(r6.xyzw, r3.xyzw);
						r6.y = dot(r7.xyzw, r3.xyzw);
						r6.z = dot(r5.xyzw, r3.xyzw);
					}
					else
					{
						r3.w = 1.0;
						r6.x = dot(unity_SHAr.xyzw, r3.xyzw);
						r6.y = dot(unity_SHAg.xyzw, r3.xyzw);
						r6.z = dot(unity_SHAb.xyzw, r3.xyzw);
					}
					r2.yzw = r6.xyz + v7.xyz;
					r2.yzw = max(r2.yzw, (float3)0);
					r2.yzw = r4.www * r2.yzw;
					r0.xyz = r0.xyz * _Color.xyz + (float3)-0.04;
					o1.xyz = r2.xxx * r0.xyz + (float3)0.04;
					r0.x = -r2.x * 0.96 + 0.96;
					r4.xyz = r0.xxx * r1.xyz;
					r0.xyz = r2.yzw * r4.xyz;
					o2.xyz = r3.xyz * (float3)0.5 + (float3)0.5;
					o3.xyz = exp2(-r0.xyz);
					o0.xyzw = r4.xyzw;
					o2.w = 1.0;
					o3.w = 1.0;
			}
			#elif defined(LIGHTPROBE_SH) && defined(_ALPHATEST_ON) && defined(_METALLICGLOSSMAP) && defined(_SPECGLOSSMAP)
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
					v3.xyz = i.TEXCOORD2;
					v4.xyz = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD5;
					v6.xyz = i.TEXCOORD6;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0, r7 = 0;
					r0.xy = v1.xy;
					r0.z = _TextureIndex.x;
					r0.xyzw = _TextureArray.Sample(sampler_TextureArray, r0.xyz).xyzw;
					r0.w = r0.w + -_Cutoff.x;
					r0.w = asfloat((uint)((r0.w) < (0)) * 0xffffffffu);
					if (asuint(r0.w) != 0u) discard;
					r1.xyz = r0.xyz * _Color.xyz;
					r2.xyzw = _MetallicGlossMap.Sample(sampler_MetallicGlossMap, v2.xy).xyzw;
					r3.xyzw = _SpecGlossMap.Sample(sampler_SpecGlossMap, v1.zw).xyzw;
					o1.w = -r3.x + 1.0;
					r3.xyzw = _OcclusionMap.Sample(sampler_OcclusionMap, v2.zw).xyzw;
					r0.w = r3.y + -1.0;
					r3.w = _OcclusionStrength.x * r0.w + 1.0;
					r0.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r0.w) != 0u)
					{
						r0.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r2.yzw = v4.yyy * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r2.yzw = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v4.xxx + r2.yzw;
						r2.yzw = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v4.zzz + r2.yzw;
						r2.yzw = r2.yzw + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r2.yzw = (asuint(r0.www) != 0u) ? r2.yzw : v4.xyz;
						r2.yzw = r2.yzw + -unity_ProbeVolumeMin.xyz;
						r4.yzw = r2.yzw * unity_ProbeVolumeSizeInv.xyz;
						r0.w = r4.y * 0.25;
						r1.w = unity_ProbeVolumeParams.z * 0.5;
						r2.y = -unity_ProbeVolumeParams.z * 0.5 + 0.25;
						r0.w = max(r0.w, r1.w);
						r4.x = min(r2.y, r0.w);
						r5.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r4.xzw).xyzw;
						r2.yzw = r4.xzw + float3(0.25, 0, 0);
						r6.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.yzw).xyzw;
						r2.yzw = r4.xzw + float3(0.5, 0, 0);
						r4.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.yzw).xyzw;
						r7.xyz = v3.xyz;
						r7.w = 1.0;
						r5.x = dot(r5.xyzw, r7.xyzw);
						r5.y = dot(r6.xyzw, r7.xyzw);
						r5.z = dot(r4.xyzw, r7.xyzw);
					}
					else
					{
						r4.xyz = v3.xyz;
						r4.w = 1.0;
						r5.x = dot(unity_SHAr.xyzw, r4.xyzw);
						r5.y = dot(unity_SHAg.xyzw, r4.xyzw);
						r5.z = dot(unity_SHAb.xyzw, r4.xyzw);
					}
					r2.yzw = r5.xyz + v6.xyz;
					r2.yzw = max(r2.yzw, (float3)0);
					r2.yzw = r3.www * r2.yzw;
					r0.xyz = r0.xyz * _Color.xyz + (float3)-0.04;
					o1.xyz = r2.xxx * r0.xyz + (float3)0.04;
					r0.x = -r2.x * 0.96 + 0.96;
					r3.xyz = r0.xxx * r1.xyz;
					r0.xyz = r2.yzw * r3.xyz;
					o3.xyz = exp2(-r0.xyz);
					o0.xyzw = r3.xyzw;
					o2.xyz = v3.xyz * (float3)0.5 + (float3)0.5;
					o2.w = 1.0;
					o3.w = 1.0;
			}
			#elif defined(LIGHTPROBE_SH) && defined(_ALPHATEST_ON) && defined(_NORMALMAP) && defined(_SPECGLOSSMAP)
			void frag(v2f i, out float4 o0 : SV_Target0, out float4 o1 : SV_Target1, out float4 o2 : SV_Target2, out float4 o3 : SV_Target3)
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
					v1.xyzw = i.TEXCOORD0;
					v2.xyzw = i.TEXCOORD1;
					v3.xyzw = i.TEXCOORD2;
					v4.xyzw = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD4;
					v6.xyzw = i.TEXCOORD6;
					v7.xyz = i.TEXCOORD7;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0;
					r0.xy = v1.xy;
					r0.z = _TextureIndex.x;
					r0.xyzw = _TextureArray.Sample(sampler_TextureArray, r0.xyz).xyzw;
					r0.w = r0.w + -_Cutoff.x;
					r0.w = asfloat((uint)((r0.w) < (0)) * 0xffffffffu);
					if (asuint(r0.w) != 0u) discard;
					r1.xyz = r0.xyz * _Color.xyz;
					r2.xyzw = _SpecGlossMap.Sample(sampler_SpecGlossMap, v1.zw).xyzw;
					o1.w = -r2.x + 1.0;
					r2.xyzw = _BumpMap.Sample(sampler_BumpMap, v2.xy).xyzw;
					r2.x = r2.w * r2.x;
					r2.xy = r2.xy * (float2)2.0 + (float2)-1.0;
					r2.xy = r2.xy * _BumpScale.xx;
					r0.w = dot(r2.xy, r2.xy);
					r0.w = min(r0.w, 1.0);
					r0.w = -r0.w + 1.0;
					r2.z = sqrt(r0.w);
					r3.xyzw = _OcclusionMap.Sample(sampler_OcclusionMap, v2.zw).xyzw;
					r0.w = r3.y + -1.0;
					r3.w = _OcclusionStrength.x * r0.w + 1.0;
					r4.x = dot(v3.xyz, r2.xyz);
					r4.y = dot(v4.xyz, r2.xyz);
					r4.z = dot(v5.xyz, r2.xyz);
					r0.w = dot(r4.xyz, r4.xyz);
					r0.w = rsqrt(r0.w);
					r2.xyz = r0.www * r4.xyz;
					r0.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r0.w) != 0u)
					{
						r0.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r4.xyz = v4.www * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r4.xyz = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v3.www + r4.xyz;
						r4.xyz = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v5.www + r4.xyz;
						r4.xyz = r4.xyz + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r5.y = v3.w;
						r5.z = v4.w;
						r5.w = v5.w;
						r4.xyz = (asuint(r0.www) != 0u) ? r4.xyz : r5.yzw;
						r4.xyz = r4.xyz + -unity_ProbeVolumeMin.xyz;
						r4.yzw = r4.xyz * unity_ProbeVolumeSizeInv.xyz;
						r0.w = r4.y * 0.25;
						r1.w = unity_ProbeVolumeParams.z * 0.5;
						r4.y = -unity_ProbeVolumeParams.z * 0.5 + 0.25;
						r0.w = max(r0.w, r1.w);
						r4.x = min(r4.y, r0.w);
						r5.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r4.xzw).xyzw;
						r6.xyz = r4.xzw + float3(0.25, 0, 0);
						r6.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r6.xyz).xyzw;
						r4.xyz = r4.xzw + float3(0.5, 0, 0);
						r4.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r4.xyz).xyzw;
						r2.w = 1.0;
						r5.x = dot(r5.xyzw, r2.xyzw);
						r5.y = dot(r6.xyzw, r2.xyzw);
						r5.z = dot(r4.xyzw, r2.xyzw);
					}
					else
					{
						r2.w = 1.0;
						r5.x = dot(unity_SHAr.xyzw, r2.xyzw);
						r5.y = dot(unity_SHAg.xyzw, r2.xyzw);
						r5.z = dot(unity_SHAb.xyzw, r2.xyzw);
					}
					r4.xyz = r5.xyz + v7.xyz;
					r4.xyz = max(r4.xyz, (float3)0);
					r4.xyz = r3.www * r4.xyz;
					r0.xyz = r0.xyz * _Color.xyz + (float3)-0.04;
					o1.xyz = _Metallic.xxx * r0.xyz + (float3)0.04;
					r0.x = -_Metallic.x * 0.96 + 0.96;
					r3.xyz = r0.xxx * r1.xyz;
					r0.xyz = r4.xyz * r3.xyz;
					o2.xyz = r2.xyz * (float3)0.5 + (float3)0.5;
					o3.xyz = exp2(-r0.xyz);
					o0.xyzw = r3.xyzw;
					o2.w = 1.0;
					o3.w = 1.0;
			}
			#elif defined(LIGHTPROBE_SH) && defined(_EMISSION) && defined(_METALLICGLOSSMAP) && defined(_NORMALMAP)
			void frag(v2f i, out float4 o0 : SV_Target0, out float4 o1 : SV_Target1, out float4 o2 : SV_Target2, out float4 o3 : SV_Target3)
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
					v1.xyzw = i.TEXCOORD0;
					v2.xyzw = i.TEXCOORD1;
					v3.xyzw = i.TEXCOORD2;
					v4.xyzw = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD4;
					v6.xyzw = i.TEXCOORD6;
					v7.xyz = i.TEXCOORD7;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0, r7 = 0;
					r0.xy = v1.xy;
					r0.z = _TextureIndex.x;
					r0.xyzw = _TextureArray.Sample(sampler_TextureArray, r0.xyz).xyzw;
					r0.xyz = r0.xyz * _Color.xyz;
					r1.xyz = r0.www * r0.xyz;
					r2.xyzw = _MetallicGlossMap.Sample(sampler_MetallicGlossMap, v1.zw).xyzw;
					o1.w = -_Glossiness.x + 1.0;
					r3.xyzw = _BumpMap.Sample(sampler_BumpMap, v2.xy).xyzw;
					r3.x = r3.w * r3.x;
					r2.yz = r3.xy * (float2)2.0 + (float2)-1.0;
					r3.xy = r2.yz * _BumpScale.xx;
					r1.w = dot(r3.xy, r3.xy);
					r1.w = min(r1.w, 1.0);
					r1.w = -r1.w + 1.0;
					r3.z = sqrt(r1.w);
					r4.xyzw = _OcclusionMap.Sample(sampler_OcclusionMap, v2.zw).xyzw;
					r1.w = r4.y + -1.0;
					r4.w = _OcclusionStrength.x * r1.w + 1.0;
					r5.x = dot(v3.xyz, r3.xyz);
					r5.y = dot(v4.xyz, r3.xyz);
					r5.z = dot(v5.xyz, r3.xyz);
					r1.w = dot(r5.xyz, r5.xyz);
					r1.w = rsqrt(r1.w);
					r3.xyz = r1.www * r5.xyz;
					r1.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r1.w) != 0u)
					{
						r1.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r2.yzw = v4.www * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r2.yzw = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v3.www + r2.yzw;
						r2.yzw = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v5.www + r2.yzw;
						r2.yzw = r2.yzw + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r5.y = v3.w;
						r5.z = v4.w;
						r5.w = v5.w;
						r2.yzw = (asuint(r1.www) != 0u) ? r2.yzw : r5.yzw;
						r2.yzw = r2.yzw + -unity_ProbeVolumeMin.xyz;
						r5.yzw = r2.yzw * unity_ProbeVolumeSizeInv.xyz;
						r1.w = r5.y * 0.25;
						r2.y = unity_ProbeVolumeParams.z * 0.5;
						r2.z = -unity_ProbeVolumeParams.z * 0.5 + 0.25;
						r1.w = max(r1.w, r2.y);
						r5.x = min(r2.z, r1.w);
						r6.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r5.xzw).xyzw;
						r2.yzw = r5.xzw + float3(0.25, 0, 0);
						r7.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.yzw).xyzw;
						r2.yzw = r5.xzw + float3(0.5, 0, 0);
						r5.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.yzw).xyzw;
						r3.w = 1.0;
						r6.x = dot(r6.xyzw, r3.xyzw);
						r6.y = dot(r7.xyzw, r3.xyzw);
						r6.z = dot(r5.xyzw, r3.xyzw);
					}
					else
					{
						r3.w = 1.0;
						r6.x = dot(unity_SHAr.xyzw, r3.xyzw);
						r6.y = dot(unity_SHAg.xyzw, r3.xyzw);
						r6.z = dot(unity_SHAb.xyzw, r3.xyzw);
					}
					r2.yzw = r6.xyz + v7.xyz;
					r2.yzw = max(r2.yzw, (float3)0);
					r2.yzw = r4.www * r2.yzw;
					r5.xyz = r0.xyz * r0.www + (float3)-0.04;
					o1.xyz = r2.xxx * r5.xyz + (float3)0.04;
					r0.w = -r2.x * 0.96 + 0.96;
					r4.xyz = r0.www * r1.xyz;
					r1.xyz = r2.yzw * r4.xyz;
					o2.xyz = r3.xyz * (float3)0.5 + (float3)0.5;
					r0.xyz = r0.xyz * _EmissionColor.xyz + r1.xyz;
					o3.xyz = exp2(-r0.xyz);
					o0.xyzw = r4.xyzw;
					o2.w = 1.0;
					o3.w = 1.0;
			}
			#elif defined(LIGHTPROBE_SH) && defined(_EMISSION) && defined(_METALLICGLOSSMAP) && defined(_SPECGLOSSMAP)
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
					v3.xyz = i.TEXCOORD2;
					v4.xyz = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD5;
					v6.xyz = i.TEXCOORD6;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0, r7 = 0;
					r0.xy = v1.xy;
					r0.z = _TextureIndex.x;
					r0.xyzw = _TextureArray.Sample(sampler_TextureArray, r0.xyz).xyzw;
					r0.xyz = r0.xyz * _Color.xyz;
					r1.xyz = r0.www * r0.xyz;
					r2.xyzw = _MetallicGlossMap.Sample(sampler_MetallicGlossMap, v2.xy).xyzw;
					r3.xyzw = _SpecGlossMap.Sample(sampler_SpecGlossMap, v1.zw).xyzw;
					o1.w = -r3.x + 1.0;
					r3.xyzw = _OcclusionMap.Sample(sampler_OcclusionMap, v2.zw).xyzw;
					r1.w = r3.y + -1.0;
					r3.w = _OcclusionStrength.x * r1.w + 1.0;
					r1.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r1.w) != 0u)
					{
						r1.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r2.yzw = v4.yyy * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r2.yzw = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v4.xxx + r2.yzw;
						r2.yzw = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v4.zzz + r2.yzw;
						r2.yzw = r2.yzw + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r2.yzw = (asuint(r1.www) != 0u) ? r2.yzw : v4.xyz;
						r2.yzw = r2.yzw + -unity_ProbeVolumeMin.xyz;
						r4.yzw = r2.yzw * unity_ProbeVolumeSizeInv.xyz;
						r1.w = r4.y * 0.25;
						r2.y = unity_ProbeVolumeParams.z * 0.5;
						r2.z = -unity_ProbeVolumeParams.z * 0.5 + 0.25;
						r1.w = max(r1.w, r2.y);
						r4.x = min(r2.z, r1.w);
						r5.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r4.xzw).xyzw;
						r2.yzw = r4.xzw + float3(0.25, 0, 0);
						r6.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.yzw).xyzw;
						r2.yzw = r4.xzw + float3(0.5, 0, 0);
						r4.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.yzw).xyzw;
						r7.xyz = v3.xyz;
						r7.w = 1.0;
						r5.x = dot(r5.xyzw, r7.xyzw);
						r5.y = dot(r6.xyzw, r7.xyzw);
						r5.z = dot(r4.xyzw, r7.xyzw);
					}
					else
					{
						r4.xyz = v3.xyz;
						r4.w = 1.0;
						r5.x = dot(unity_SHAr.xyzw, r4.xyzw);
						r5.y = dot(unity_SHAg.xyzw, r4.xyzw);
						r5.z = dot(unity_SHAb.xyzw, r4.xyzw);
					}
					r2.yzw = r5.xyz + v6.xyz;
					r2.yzw = max(r2.yzw, (float3)0);
					r2.yzw = r3.www * r2.yzw;
					r4.xyz = r0.xyz * r0.www + (float3)-0.04;
					o1.xyz = r2.xxx * r4.xyz + (float3)0.04;
					r0.w = -r2.x * 0.96 + 0.96;
					r3.xyz = r0.www * r1.xyz;
					r1.xyz = r2.yzw * r3.xyz;
					r0.xyz = r0.xyz * _EmissionColor.xyz + r1.xyz;
					o3.xyz = exp2(-r0.xyz);
					o0.xyzw = r3.xyzw;
					o2.xyz = v3.xyz * (float3)0.5 + (float3)0.5;
					o2.w = 1.0;
					o3.w = 1.0;
			}
			#elif defined(LIGHTPROBE_SH) && defined(_EMISSION) && defined(_NORMALMAP) && defined(_SPECGLOSSMAP)
			void frag(v2f i, out float4 o0 : SV_Target0, out float4 o1 : SV_Target1, out float4 o2 : SV_Target2, out float4 o3 : SV_Target3)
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
					v1.xyzw = i.TEXCOORD0;
					v2.xyzw = i.TEXCOORD1;
					v3.xyzw = i.TEXCOORD2;
					v4.xyzw = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD4;
					v6.xyzw = i.TEXCOORD6;
					v7.xyz = i.TEXCOORD7;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0;
					r0.xy = v1.xy;
					r0.z = _TextureIndex.x;
					r0.xyzw = _TextureArray.Sample(sampler_TextureArray, r0.xyz).xyzw;
					r0.xyz = r0.xyz * _Color.xyz;
					r1.xyz = r0.www * r0.xyz;
					r2.xyzw = _SpecGlossMap.Sample(sampler_SpecGlossMap, v1.zw).xyzw;
					o1.w = -r2.x + 1.0;
					r2.xyzw = _BumpMap.Sample(sampler_BumpMap, v2.xy).xyzw;
					r2.x = r2.w * r2.x;
					r2.xy = r2.xy * (float2)2.0 + (float2)-1.0;
					r2.xy = r2.xy * _BumpScale.xx;
					r1.w = dot(r2.xy, r2.xy);
					r1.w = min(r1.w, 1.0);
					r1.w = -r1.w + 1.0;
					r2.z = sqrt(r1.w);
					r3.xyzw = _OcclusionMap.Sample(sampler_OcclusionMap, v2.zw).xyzw;
					r1.w = r3.y + -1.0;
					r3.w = _OcclusionStrength.x * r1.w + 1.0;
					r4.x = dot(v3.xyz, r2.xyz);
					r4.y = dot(v4.xyz, r2.xyz);
					r4.z = dot(v5.xyz, r2.xyz);
					r1.w = dot(r4.xyz, r4.xyz);
					r1.w = rsqrt(r1.w);
					r2.xyz = r1.www * r4.xyz;
					r1.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r1.w) != 0u)
					{
						r1.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r4.xyz = v4.www * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r4.xyz = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v3.www + r4.xyz;
						r4.xyz = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v5.www + r4.xyz;
						r4.xyz = r4.xyz + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r5.y = v3.w;
						r5.z = v4.w;
						r5.w = v5.w;
						r4.xyz = (asuint(r1.www) != 0u) ? r4.xyz : r5.yzw;
						r4.xyz = r4.xyz + -unity_ProbeVolumeMin.xyz;
						r4.yzw = r4.xyz * unity_ProbeVolumeSizeInv.xyz;
						r1.w = r4.y * 0.25;
						r4.y = unity_ProbeVolumeParams.z * 0.5;
						r5.x = -unity_ProbeVolumeParams.z * 0.5 + 0.25;
						r1.w = max(r1.w, r4.y);
						r4.x = min(r5.x, r1.w);
						r5.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r4.xzw).xyzw;
						r6.xyz = r4.xzw + float3(0.25, 0, 0);
						r6.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r6.xyz).xyzw;
						r4.xyz = r4.xzw + float3(0.5, 0, 0);
						r4.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r4.xyz).xyzw;
						r2.w = 1.0;
						r5.x = dot(r5.xyzw, r2.xyzw);
						r5.y = dot(r6.xyzw, r2.xyzw);
						r5.z = dot(r4.xyzw, r2.xyzw);
					}
					else
					{
						r2.w = 1.0;
						r5.x = dot(unity_SHAr.xyzw, r2.xyzw);
						r5.y = dot(unity_SHAg.xyzw, r2.xyzw);
						r5.z = dot(unity_SHAb.xyzw, r2.xyzw);
					}
					r4.xyz = r5.xyz + v7.xyz;
					r4.xyz = max(r4.xyz, (float3)0);
					r4.xyz = r3.www * r4.xyz;
					r5.xyz = r0.xyz * r0.www + (float3)-0.04;
					o1.xyz = _Metallic.xxx * r5.xyz + (float3)0.04;
					r0.w = -_Metallic.x * 0.96 + 0.96;
					r3.xyz = r0.www * r1.xyz;
					r1.xyz = r4.xyz * r3.xyz;
					o2.xyz = r2.xyz * (float3)0.5 + (float3)0.5;
					r0.xyz = r0.xyz * _EmissionColor.xyz + r1.xyz;
					o3.xyz = exp2(-r0.xyz);
					o0.xyzw = r3.xyzw;
					o2.w = 1.0;
					o3.w = 1.0;
			}
			#elif defined(LIGHTPROBE_SH) && defined(_METALLICGLOSSMAP) && defined(_NORMALMAP) && defined(_SPECGLOSSMAP)
			void frag(v2f i, out float4 o0 : SV_Target0, out float4 o1 : SV_Target1, out float4 o2 : SV_Target2, out float4 o3 : SV_Target3)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					float4 v2 = 0;
					float4 v3 = 0;
					float4 v4 = 0;
					float4 v5 = 0;
					float4 v6 = 0;
					float4 v7 = 0;
					float4 v8 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xyzw = i.TEXCOORD0;
					v2.xyzw = i.TEXCOORD1;
					v3.xy = i.TEXCOORD2;
					v4.xyzw = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD4;
					v6.xyzw = i.TEXCOORD5;
					v7.xyzw = i.TEXCOORD7;
					v8.xyz = i.TEXCOORD8;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0, r7 = 0;
					r0.xy = v1.xy;
					r0.z = _TextureIndex.x;
					r0.xyzw = _TextureArray.Sample(sampler_TextureArray, r0.xyz).xyzw;
					r1.xyz = r0.xyz * _Color.xyz;
					r2.xyzw = _MetallicGlossMap.Sample(sampler_MetallicGlossMap, v2.xy).xyzw;
					r3.xyzw = _SpecGlossMap.Sample(sampler_SpecGlossMap, v1.zw).xyzw;
					o1.w = -r3.x + 1.0;
					r3.xyzw = _BumpMap.Sample(sampler_BumpMap, v2.zw).xyzw;
					r3.x = r3.w * r3.x;
					r2.yz = r3.xy * (float2)2.0 + (float2)-1.0;
					r3.xy = r2.yz * _BumpScale.xx;
					r0.w = dot(r3.xy, r3.xy);
					r0.w = min(r0.w, 1.0);
					r0.w = -r0.w + 1.0;
					r3.z = sqrt(r0.w);
					r4.xyzw = _OcclusionMap.Sample(sampler_OcclusionMap, v3.xy).xyzw;
					r0.w = r4.y + -1.0;
					r4.w = _OcclusionStrength.x * r0.w + 1.0;
					r5.x = dot(v4.xyz, r3.xyz);
					r5.y = dot(v5.xyz, r3.xyz);
					r5.z = dot(v6.xyz, r3.xyz);
					r0.w = dot(r5.xyz, r5.xyz);
					r0.w = rsqrt(r0.w);
					r3.xyz = r0.www * r5.xyz;
					r0.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r0.w) != 0u)
					{
						r0.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r2.yzw = v5.www * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r2.yzw = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v4.www + r2.yzw;
						r2.yzw = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v6.www + r2.yzw;
						r2.yzw = r2.yzw + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r5.y = v4.w;
						r5.z = v5.w;
						r5.w = v6.w;
						r2.yzw = (asuint(r0.www) != 0u) ? r2.yzw : r5.yzw;
						r2.yzw = r2.yzw + -unity_ProbeVolumeMin.xyz;
						r5.yzw = r2.yzw * unity_ProbeVolumeSizeInv.xyz;
						r0.w = r5.y * 0.25;
						r1.w = unity_ProbeVolumeParams.z * 0.5;
						r2.y = -unity_ProbeVolumeParams.z * 0.5 + 0.25;
						r0.w = max(r0.w, r1.w);
						r5.x = min(r2.y, r0.w);
						r6.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r5.xzw).xyzw;
						r2.yzw = r5.xzw + float3(0.25, 0, 0);
						r7.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.yzw).xyzw;
						r2.yzw = r5.xzw + float3(0.5, 0, 0);
						r5.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.yzw).xyzw;
						r3.w = 1.0;
						r6.x = dot(r6.xyzw, r3.xyzw);
						r6.y = dot(r7.xyzw, r3.xyzw);
						r6.z = dot(r5.xyzw, r3.xyzw);
					}
					else
					{
						r3.w = 1.0;
						r6.x = dot(unity_SHAr.xyzw, r3.xyzw);
						r6.y = dot(unity_SHAg.xyzw, r3.xyzw);
						r6.z = dot(unity_SHAb.xyzw, r3.xyzw);
					}
					r2.yzw = r6.xyz + v8.xyz;
					r2.yzw = max(r2.yzw, (float3)0);
					r2.yzw = r4.www * r2.yzw;
					r0.xyz = r0.xyz * _Color.xyz + (float3)-0.04;
					o1.xyz = r2.xxx * r0.xyz + (float3)0.04;
					r0.x = -r2.x * 0.96 + 0.96;
					r4.xyz = r0.xxx * r1.xyz;
					r0.xyz = r2.yzw * r4.xyz;
					o2.xyz = r3.xyz * (float3)0.5 + (float3)0.5;
					o3.xyz = exp2(-r0.xyz);
					o0.xyzw = r4.xyzw;
					o2.w = 1.0;
					o3.w = 1.0;
			}
			#elif defined(UNITY_HDR_ON) && defined(_ALPHATEST_ON) && defined(_EMISSION) && defined(_METALLICGLOSSMAP)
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
					v2.xy = i.TEXCOORD1;
					v3.xyz = i.TEXCOORD2;
					v4.xyz = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD5;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0;
					r0.xy = v1.xy;
					r0.z = _TextureIndex.x;
					r0.xyzw = _TextureArray.Sample(sampler_TextureArray, r0.xyz).xyzw;
					r1.x = r0.w + -_Cutoff.x;
					r1.x = asfloat((uint)((r1.x) < (0)) * 0xffffffffu);
					if (asuint(r1.x) != 0u) discard;
					r1.xyzw = _OcclusionMap.Sample(sampler_OcclusionMap, v2.xy).xyzw;
					r1.x = r1.y + -1.0;
					o0.w = _OcclusionStrength.x * r1.x + 1.0;
					r0.xyz = r0.xyz * _Color.xyz;
					r1.xyz = r0.www * r0.xyz;
					r2.xyz = r0.xyz * r0.www + (float3)-0.04;
					o3.xyz = r0.xyz * _EmissionColor.xyz;
					r0.xyzw = _MetallicGlossMap.Sample(sampler_MetallicGlossMap, v1.zw).xyzw;
					r0.y = -r0.x * 0.96 + 0.96;
					o1.xyz = r0.xxx * r2.xyz + (float3)0.04;
					o0.xyz = r0.yyy * r1.xyz;
					o1.w = -_Glossiness.x + 1.0;
					o2.xyz = v3.xyz * (float3)0.5 + (float3)0.5;
					o2.w = 1.0;
					o3.w = 1.0;
			}
			#elif defined(UNITY_HDR_ON) && defined(_ALPHATEST_ON) && defined(_EMISSION) && defined(_NORMALMAP)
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
					v2.xy = i.TEXCOORD1;
					v3.xyzw = i.TEXCOORD2;
					v4.xyzw = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD4;
					v6.xyzw = i.TEXCOORD6;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0;
					r0.xy = v1.xy;
					r0.z = _TextureIndex.x;
					r0.xyzw = _TextureArray.Sample(sampler_TextureArray, r0.xyz).xyzw;
					r1.x = r0.w + -_Cutoff.x;
					r1.x = asfloat((uint)((r1.x) < (0)) * 0xffffffffu);
					if (asuint(r1.x) != 0u) discard;
					r1.xyzw = _OcclusionMap.Sample(sampler_OcclusionMap, v2.xy).xyzw;
					r1.x = r1.y + -1.0;
					o0.w = _OcclusionStrength.x * r1.x + 1.0;
					r0.xyz = r0.xyz * _Color.xyz;
					r1.xyz = r0.www * r0.xyz;
					r2.xyz = r0.xyz * r0.www + (float3)-0.04;
					o3.xyz = r0.xyz * _EmissionColor.xyz;
					o1.xyz = _Metallic.xxx * r2.xyz + (float3)0.04;
					r0.x = -_Metallic.x * 0.96 + 0.96;
					o0.xyz = r0.xxx * r1.xyz;
					o1.w = -_Glossiness.x + 1.0;
					r0.xyzw = _BumpMap.Sample(sampler_BumpMap, v1.zw).xyzw;
					r0.x = r0.w * r0.x;
					r0.xy = r0.xy * (float2)2.0 + (float2)-1.0;
					r0.xy = r0.xy * _BumpScale.xx;
					r0.w = dot(r0.xy, r0.xy);
					r0.w = min(r0.w, 1.0);
					r0.w = -r0.w + 1.0;
					r0.z = sqrt(r0.w);
					r1.x = dot(v3.xyz, r0.xyz);
					r1.y = dot(v4.xyz, r0.xyz);
					r1.z = dot(v5.xyz, r0.xyz);
					r0.x = dot(r1.xyz, r1.xyz);
					r0.x = rsqrt(r0.x);
					r0.xyz = r0.xxx * r1.xyz;
					o2.xyz = r0.xyz * (float3)0.5 + (float3)0.5;
					o2.w = 1.0;
					o3.w = 1.0;
			}
			#elif defined(UNITY_HDR_ON) && defined(_ALPHATEST_ON) && defined(_EMISSION) && defined(_SPECGLOSSMAP)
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
					v2.xy = i.TEXCOORD1;
					v3.xyz = i.TEXCOORD2;
					v4.xyz = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD5;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0;
					r0.xy = v1.xy;
					r0.z = _TextureIndex.x;
					r0.xyzw = _TextureArray.Sample(sampler_TextureArray, r0.xyz).xyzw;
					r1.x = r0.w + -_Cutoff.x;
					r1.x = asfloat((uint)((r1.x) < (0)) * 0xffffffffu);
					if (asuint(r1.x) != 0u) discard;
					r1.xyzw = _OcclusionMap.Sample(sampler_OcclusionMap, v2.xy).xyzw;
					r1.x = r1.y + -1.0;
					o0.w = _OcclusionStrength.x * r1.x + 1.0;
					r0.xyz = r0.xyz * _Color.xyz;
					r1.xyz = r0.www * r0.xyz;
					r2.xyz = r0.xyz * r0.www + (float3)-0.04;
					o3.xyz = r0.xyz * _EmissionColor.xyz;
					o1.xyz = _Metallic.xxx * r2.xyz + (float3)0.04;
					r0.x = -_Metallic.x * 0.96 + 0.96;
					o0.xyz = r0.xxx * r1.xyz;
					r0.xyzw = _SpecGlossMap.Sample(sampler_SpecGlossMap, v1.zw).xyzw;
					o1.w = -r0.x + 1.0;
					o2.xyz = v3.xyz * (float3)0.5 + (float3)0.5;
					o2.w = 1.0;
					o3.w = 1.0;
			}
			#elif defined(UNITY_HDR_ON) && defined(_ALPHATEST_ON) && defined(_METALLICGLOSSMAP) && defined(_NORMALMAP)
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
					v5.xyzw = i.TEXCOORD4;
					v6.xyzw = i.TEXCOORD6;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0;
					r0.xy = v1.xy;
					r0.z = _TextureIndex.x;
					r0.xyzw = _TextureArray.Sample(sampler_TextureArray, r0.xyz).xyzw;
					r0.w = r0.w + -_Cutoff.x;
					r0.w = asfloat((uint)((r0.w) < (0)) * 0xffffffffu);
					if (asuint(r0.w) != 0u) discard;
					r1.xyzw = _OcclusionMap.Sample(sampler_OcclusionMap, v2.zw).xyzw;
					r0.w = r1.y + -1.0;
					o0.w = _OcclusionStrength.x * r0.w + 1.0;
					r1.xyz = r0.xyz * _Color.xyz;
					r0.xyz = r0.xyz * _Color.xyz + (float3)-0.04;
					r2.xyzw = _MetallicGlossMap.Sample(sampler_MetallicGlossMap, v1.zw).xyzw;
					r0.w = -r2.x * 0.96 + 0.96;
					o1.xyz = r2.xxx * r0.xyz + (float3)0.04;
					o0.xyz = r0.www * r1.xyz;
					o1.w = -_Glossiness.x + 1.0;
					r0.xyzw = _BumpMap.Sample(sampler_BumpMap, v2.xy).xyzw;
					r0.x = r0.w * r0.x;
					r0.xy = r0.xy * (float2)2.0 + (float2)-1.0;
					r0.xy = r0.xy * _BumpScale.xx;
					r0.w = dot(r0.xy, r0.xy);
					r0.w = min(r0.w, 1.0);
					r0.w = -r0.w + 1.0;
					r0.z = sqrt(r0.w);
					r1.x = dot(v3.xyz, r0.xyz);
					r1.y = dot(v4.xyz, r0.xyz);
					r1.z = dot(v5.xyz, r0.xyz);
					r0.x = dot(r1.xyz, r1.xyz);
					r0.x = rsqrt(r0.x);
					r0.xyz = r0.xxx * r1.xyz;
					o2.xyz = r0.xyz * (float3)0.5 + (float3)0.5;
					o2.w = 1.0;
					o3.xyzw = float4(0, 0, 0, 1.0);
			}
			#elif defined(UNITY_HDR_ON) && defined(_ALPHATEST_ON) && defined(_METALLICGLOSSMAP) && defined(_SPECGLOSSMAP)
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
					v3.xyz = i.TEXCOORD2;
					v4.xyz = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD5;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0;
					r0.xy = v1.xy;
					r0.z = _TextureIndex.x;
					r0.xyzw = _TextureArray.Sample(sampler_TextureArray, r0.xyz).xyzw;
					r0.w = r0.w + -_Cutoff.x;
					r0.w = asfloat((uint)((r0.w) < (0)) * 0xffffffffu);
					if (asuint(r0.w) != 0u) discard;
					r1.xyzw = _OcclusionMap.Sample(sampler_OcclusionMap, v2.zw).xyzw;
					r0.w = r1.y + -1.0;
					o0.w = _OcclusionStrength.x * r0.w + 1.0;
					r1.xyz = r0.xyz * _Color.xyz;
					r0.xyz = r0.xyz * _Color.xyz + (float3)-0.04;
					r2.xyzw = _MetallicGlossMap.Sample(sampler_MetallicGlossMap, v2.xy).xyzw;
					r0.w = -r2.x * 0.96 + 0.96;
					o1.xyz = r2.xxx * r0.xyz + (float3)0.04;
					o0.xyz = r0.www * r1.xyz;
					r0.xyzw = _SpecGlossMap.Sample(sampler_SpecGlossMap, v1.zw).xyzw;
					o1.w = -r0.x + 1.0;
					o2.xyz = v3.xyz * (float3)0.5 + (float3)0.5;
					o2.w = 1.0;
					o3.xyzw = float4(0, 0, 0, 1.0);
			}
			#elif defined(UNITY_HDR_ON) && defined(_ALPHATEST_ON) && defined(_NORMALMAP) && defined(_SPECGLOSSMAP)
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
					v5.xyzw = i.TEXCOORD4;
					v6.xyzw = i.TEXCOORD6;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0;
					r0.xy = v1.xy;
					r0.z = _TextureIndex.x;
					r0.xyzw = _TextureArray.Sample(sampler_TextureArray, r0.xyz).xyzw;
					r0.w = r0.w + -_Cutoff.x;
					r0.w = asfloat((uint)((r0.w) < (0)) * 0xffffffffu);
					if (asuint(r0.w) != 0u) discard;
					r1.xyz = r0.xyz * _Color.xyz;
					r0.xyz = r0.xyz * _Color.xyz + (float3)-0.04;
					o1.xyz = _Metallic.xxx * r0.xyz + (float3)0.04;
					r0.x = -_Metallic.x * 0.96 + 0.96;
					o0.xyz = r0.xxx * r1.xyz;
					r0.xyzw = _OcclusionMap.Sample(sampler_OcclusionMap, v2.zw).xyzw;
					r0.x = r0.y + -1.0;
					o0.w = _OcclusionStrength.x * r0.x + 1.0;
					r0.xyzw = _SpecGlossMap.Sample(sampler_SpecGlossMap, v1.zw).xyzw;
					o1.w = -r0.x + 1.0;
					r0.xyzw = _BumpMap.Sample(sampler_BumpMap, v2.xy).xyzw;
					r0.x = r0.w * r0.x;
					r0.xy = r0.xy * (float2)2.0 + (float2)-1.0;
					r0.xy = r0.xy * _BumpScale.xx;
					r0.w = dot(r0.xy, r0.xy);
					r0.w = min(r0.w, 1.0);
					r0.w = -r0.w + 1.0;
					r0.z = sqrt(r0.w);
					r1.x = dot(v3.xyz, r0.xyz);
					r1.y = dot(v4.xyz, r0.xyz);
					r1.z = dot(v5.xyz, r0.xyz);
					r0.x = dot(r1.xyz, r1.xyz);
					r0.x = rsqrt(r0.x);
					r0.xyz = r0.xxx * r1.xyz;
					o2.xyz = r0.xyz * (float3)0.5 + (float3)0.5;
					o2.w = 1.0;
					o3.xyzw = float4(0, 0, 0, 1.0);
			}
			#elif defined(UNITY_HDR_ON) && defined(_EMISSION) && defined(_METALLICGLOSSMAP) && defined(_NORMALMAP)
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
					v5.xyzw = i.TEXCOORD4;
					v6.xyzw = i.TEXCOORD6;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0;
					r0.xyzw = _OcclusionMap.Sample(sampler_OcclusionMap, v2.zw).xyzw;
					r0.x = r0.y + -1.0;
					o0.w = _OcclusionStrength.x * r0.x + 1.0;
					r0.xy = v1.xy;
					r0.z = _TextureIndex.x;
					r0.xyzw = _TextureArray.Sample(sampler_TextureArray, r0.xyz).xyzw;
					r0.xyz = r0.xyz * _Color.xyz;
					r1.xyz = r0.www * r0.xyz;
					r2.xyz = r0.xyz * r0.www + (float3)-0.04;
					o3.xyz = r0.xyz * _EmissionColor.xyz;
					r0.xyzw = _MetallicGlossMap.Sample(sampler_MetallicGlossMap, v1.zw).xyzw;
					r0.y = -r0.x * 0.96 + 0.96;
					o1.xyz = r0.xxx * r2.xyz + (float3)0.04;
					o0.xyz = r0.yyy * r1.xyz;
					o1.w = -_Glossiness.x + 1.0;
					r0.xyzw = _BumpMap.Sample(sampler_BumpMap, v2.xy).xyzw;
					r0.x = r0.w * r0.x;
					r0.xy = r0.xy * (float2)2.0 + (float2)-1.0;
					r0.xy = r0.xy * _BumpScale.xx;
					r0.w = dot(r0.xy, r0.xy);
					r0.w = min(r0.w, 1.0);
					r0.w = -r0.w + 1.0;
					r0.z = sqrt(r0.w);
					r1.x = dot(v3.xyz, r0.xyz);
					r1.y = dot(v4.xyz, r0.xyz);
					r1.z = dot(v5.xyz, r0.xyz);
					r0.x = dot(r1.xyz, r1.xyz);
					r0.x = rsqrt(r0.x);
					r0.xyz = r0.xxx * r1.xyz;
					o2.xyz = r0.xyz * (float3)0.5 + (float3)0.5;
					o2.w = 1.0;
					o3.w = 1.0;
			}
			#elif defined(UNITY_HDR_ON) && defined(_EMISSION) && defined(_METALLICGLOSSMAP) && defined(_SPECGLOSSMAP)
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
					v3.xyz = i.TEXCOORD2;
					v4.xyz = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD5;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0;
					r0.xyzw = _OcclusionMap.Sample(sampler_OcclusionMap, v2.zw).xyzw;
					r0.x = r0.y + -1.0;
					o0.w = _OcclusionStrength.x * r0.x + 1.0;
					r0.xy = v1.xy;
					r0.z = _TextureIndex.x;
					r0.xyzw = _TextureArray.Sample(sampler_TextureArray, r0.xyz).xyzw;
					r0.xyz = r0.xyz * _Color.xyz;
					r1.xyz = r0.www * r0.xyz;
					r2.xyz = r0.xyz * r0.www + (float3)-0.04;
					o3.xyz = r0.xyz * _EmissionColor.xyz;
					r0.xyzw = _MetallicGlossMap.Sample(sampler_MetallicGlossMap, v2.xy).xyzw;
					r0.y = -r0.x * 0.96 + 0.96;
					o1.xyz = r0.xxx * r2.xyz + (float3)0.04;
					o0.xyz = r0.yyy * r1.xyz;
					r0.xyzw = _SpecGlossMap.Sample(sampler_SpecGlossMap, v1.zw).xyzw;
					o1.w = -r0.x + 1.0;
					o2.xyz = v3.xyz * (float3)0.5 + (float3)0.5;
					o2.w = 1.0;
					o3.w = 1.0;
			}
			#elif defined(UNITY_HDR_ON) && defined(_EMISSION) && defined(_NORMALMAP) && defined(_SPECGLOSSMAP)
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
					v5.xyzw = i.TEXCOORD4;
					v6.xyzw = i.TEXCOORD6;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0;
					r0.xyzw = _OcclusionMap.Sample(sampler_OcclusionMap, v2.zw).xyzw;
					r0.x = r0.y + -1.0;
					o0.w = _OcclusionStrength.x * r0.x + 1.0;
					r0.x = -_Metallic.x * 0.96 + 0.96;
					r1.xy = v1.xy;
					r1.z = _TextureIndex.x;
					r1.xyzw = _TextureArray.Sample(sampler_TextureArray, r1.xyz).xyzw;
					r0.yzw = r1.xyz * _Color.xyz;
					r1.xyz = r1.www * r0.yzw;
					r2.xyz = r0.yzw * r1.www + (float3)-0.04;
					o3.xyz = r0.yzw * _EmissionColor.xyz;
					o1.xyz = _Metallic.xxx * r2.xyz + (float3)0.04;
					o0.xyz = r0.xxx * r1.xyz;
					r0.xyzw = _SpecGlossMap.Sample(sampler_SpecGlossMap, v1.zw).xyzw;
					o1.w = -r0.x + 1.0;
					r0.xyzw = _BumpMap.Sample(sampler_BumpMap, v2.xy).xyzw;
					r0.x = r0.w * r0.x;
					r0.xy = r0.xy * (float2)2.0 + (float2)-1.0;
					r0.xy = r0.xy * _BumpScale.xx;
					r0.w = dot(r0.xy, r0.xy);
					r0.w = min(r0.w, 1.0);
					r0.w = -r0.w + 1.0;
					r0.z = sqrt(r0.w);
					r1.x = dot(v3.xyz, r0.xyz);
					r1.y = dot(v4.xyz, r0.xyz);
					r1.z = dot(v5.xyz, r0.xyz);
					r0.x = dot(r1.xyz, r1.xyz);
					r0.x = rsqrt(r0.x);
					r0.xyz = r0.xxx * r1.xyz;
					o2.xyz = r0.xyz * (float3)0.5 + (float3)0.5;
					o2.w = 1.0;
					o3.w = 1.0;
			}
			#elif defined(UNITY_HDR_ON) && defined(_METALLICGLOSSMAP) && defined(_NORMALMAP) && defined(_SPECGLOSSMAP)
			void frag(v2f i, out float4 o0 : SV_Target0, out float4 o1 : SV_Target1, out float4 o2 : SV_Target2, out float4 o3 : SV_Target3)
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
					v1.xyzw = i.TEXCOORD0;
					v2.xyzw = i.TEXCOORD1;
					v3.xy = i.TEXCOORD2;
					v4.xyzw = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD4;
					v6.xyzw = i.TEXCOORD5;
					v7.xyzw = i.TEXCOORD7;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0;
					r0.xyzw = _OcclusionMap.Sample(sampler_OcclusionMap, v3.xy).xyzw;
					r0.x = r0.y + -1.0;
					o0.w = _OcclusionStrength.x * r0.x + 1.0;
					r0.xy = v1.xy;
					r0.z = _TextureIndex.x;
					r0.xyzw = _TextureArray.Sample(sampler_TextureArray, r0.xyz).xyzw;
					r1.xyz = r0.xyz * _Color.xyz;
					r0.xyz = r0.xyz * _Color.xyz + (float3)-0.04;
					r2.xyzw = _MetallicGlossMap.Sample(sampler_MetallicGlossMap, v2.xy).xyzw;
					r0.w = -r2.x * 0.96 + 0.96;
					o1.xyz = r2.xxx * r0.xyz + (float3)0.04;
					o0.xyz = r0.www * r1.xyz;
					r0.xyzw = _SpecGlossMap.Sample(sampler_SpecGlossMap, v1.zw).xyzw;
					o1.w = -r0.x + 1.0;
					r0.xyzw = _BumpMap.Sample(sampler_BumpMap, v2.zw).xyzw;
					r0.x = r0.w * r0.x;
					r0.xy = r0.xy * (float2)2.0 + (float2)-1.0;
					r0.xy = r0.xy * _BumpScale.xx;
					r0.w = dot(r0.xy, r0.xy);
					r0.w = min(r0.w, 1.0);
					r0.w = -r0.w + 1.0;
					r0.z = sqrt(r0.w);
					r1.x = dot(v4.xyz, r0.xyz);
					r1.y = dot(v5.xyz, r0.xyz);
					r1.z = dot(v6.xyz, r0.xyz);
					r0.x = dot(r1.xyz, r1.xyz);
					r0.x = rsqrt(r0.x);
					r0.xyz = r0.xxx * r1.xyz;
					o2.xyz = r0.xyz * (float3)0.5 + (float3)0.5;
					o2.w = 1.0;
					o3.xyzw = float4(0, 0, 0, 1.0);
			}
			#elif defined(_ALPHATEST_ON) && defined(_EMISSION) && defined(_METALLICGLOSSMAP) && defined(_NORMALMAP)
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
					v5.xyzw = i.TEXCOORD4;
					v6.xyzw = i.TEXCOORD6;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0;
					r0.xy = v1.xy;
					r0.z = _TextureIndex.x;
					r0.xyzw = _TextureArray.Sample(sampler_TextureArray, r0.xyz).xyzw;
					r1.x = r0.w + -_Cutoff.x;
					r1.x = asfloat((uint)((r1.x) < (0)) * 0xffffffffu);
					if (asuint(r1.x) != 0u) discard;
					r1.xyzw = _OcclusionMap.Sample(sampler_OcclusionMap, v2.zw).xyzw;
					r1.x = r1.y + -1.0;
					o0.w = _OcclusionStrength.x * r1.x + 1.0;
					r0.xyz = r0.xyz * _Color.xyz;
					r1.xyz = r0.www * r0.xyz;
					r2.xyz = r0.xyz * r0.www + (float3)-0.04;
					r0.xyz = r0.xyz * _EmissionColor.xyz;
					o3.xyz = exp2(-r0.xyz);
					r0.xyzw = _MetallicGlossMap.Sample(sampler_MetallicGlossMap, v1.zw).xyzw;
					r0.y = -r0.x * 0.96 + 0.96;
					o1.xyz = r0.xxx * r2.xyz + (float3)0.04;
					o0.xyz = r0.yyy * r1.xyz;
					o1.w = -_Glossiness.x + 1.0;
					r0.xyzw = _BumpMap.Sample(sampler_BumpMap, v2.xy).xyzw;
					r0.x = r0.w * r0.x;
					r0.xy = r0.xy * (float2)2.0 + (float2)-1.0;
					r0.xy = r0.xy * _BumpScale.xx;
					r0.w = dot(r0.xy, r0.xy);
					r0.w = min(r0.w, 1.0);
					r0.w = -r0.w + 1.0;
					r0.z = sqrt(r0.w);
					r1.x = dot(v3.xyz, r0.xyz);
					r1.y = dot(v4.xyz, r0.xyz);
					r1.z = dot(v5.xyz, r0.xyz);
					r0.x = dot(r1.xyz, r1.xyz);
					r0.x = rsqrt(r0.x);
					r0.xyz = r0.xxx * r1.xyz;
					o2.xyz = r0.xyz * (float3)0.5 + (float3)0.5;
					o2.w = 1.0;
					o3.w = 1.0;
			}
			#elif defined(_ALPHATEST_ON) && defined(_EMISSION) && defined(_METALLICGLOSSMAP) && defined(_SPECGLOSSMAP)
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
					v3.xyz = i.TEXCOORD2;
					v4.xyz = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD5;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0;
					r0.xy = v1.xy;
					r0.z = _TextureIndex.x;
					r0.xyzw = _TextureArray.Sample(sampler_TextureArray, r0.xyz).xyzw;
					r1.x = r0.w + -_Cutoff.x;
					r1.x = asfloat((uint)((r1.x) < (0)) * 0xffffffffu);
					if (asuint(r1.x) != 0u) discard;
					r1.xyzw = _OcclusionMap.Sample(sampler_OcclusionMap, v2.zw).xyzw;
					r1.x = r1.y + -1.0;
					o0.w = _OcclusionStrength.x * r1.x + 1.0;
					r0.xyz = r0.xyz * _Color.xyz;
					r1.xyz = r0.www * r0.xyz;
					r2.xyz = r0.xyz * r0.www + (float3)-0.04;
					r0.xyz = r0.xyz * _EmissionColor.xyz;
					o3.xyz = exp2(-r0.xyz);
					r0.xyzw = _MetallicGlossMap.Sample(sampler_MetallicGlossMap, v2.xy).xyzw;
					r0.y = -r0.x * 0.96 + 0.96;
					o1.xyz = r0.xxx * r2.xyz + (float3)0.04;
					o0.xyz = r0.yyy * r1.xyz;
					r0.xyzw = _SpecGlossMap.Sample(sampler_SpecGlossMap, v1.zw).xyzw;
					o1.w = -r0.x + 1.0;
					o2.xyz = v3.xyz * (float3)0.5 + (float3)0.5;
					o2.w = 1.0;
					o3.w = 1.0;
			}
			#elif defined(_ALPHATEST_ON) && defined(_EMISSION) && defined(_NORMALMAP) && defined(_SPECGLOSSMAP)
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
					v5.xyzw = i.TEXCOORD4;
					v6.xyzw = i.TEXCOORD6;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0;
					r0.xy = v1.xy;
					r0.z = _TextureIndex.x;
					r0.xyzw = _TextureArray.Sample(sampler_TextureArray, r0.xyz).xyzw;
					r1.x = r0.w + -_Cutoff.x;
					r1.x = asfloat((uint)((r1.x) < (0)) * 0xffffffffu);
					if (asuint(r1.x) != 0u) discard;
					r1.xyzw = _OcclusionMap.Sample(sampler_OcclusionMap, v2.zw).xyzw;
					r1.x = r1.y + -1.0;
					o0.w = _OcclusionStrength.x * r1.x + 1.0;
					r0.xyz = r0.xyz * _Color.xyz;
					r1.xyz = r0.www * r0.xyz;
					r2.xyz = r0.xyz * r0.www + (float3)-0.04;
					r0.xyz = r0.xyz * _EmissionColor.xyz;
					o3.xyz = exp2(-r0.xyz);
					o1.xyz = _Metallic.xxx * r2.xyz + (float3)0.04;
					r0.x = -_Metallic.x * 0.96 + 0.96;
					o0.xyz = r0.xxx * r1.xyz;
					r0.xyzw = _SpecGlossMap.Sample(sampler_SpecGlossMap, v1.zw).xyzw;
					o1.w = -r0.x + 1.0;
					r0.xyzw = _BumpMap.Sample(sampler_BumpMap, v2.xy).xyzw;
					r0.x = r0.w * r0.x;
					r0.xy = r0.xy * (float2)2.0 + (float2)-1.0;
					r0.xy = r0.xy * _BumpScale.xx;
					r0.w = dot(r0.xy, r0.xy);
					r0.w = min(r0.w, 1.0);
					r0.w = -r0.w + 1.0;
					r0.z = sqrt(r0.w);
					r1.x = dot(v3.xyz, r0.xyz);
					r1.y = dot(v4.xyz, r0.xyz);
					r1.z = dot(v5.xyz, r0.xyz);
					r0.x = dot(r1.xyz, r1.xyz);
					r0.x = rsqrt(r0.x);
					r0.xyz = r0.xxx * r1.xyz;
					o2.xyz = r0.xyz * (float3)0.5 + (float3)0.5;
					o2.w = 1.0;
					o3.w = 1.0;
			}
			#elif defined(_ALPHATEST_ON) && defined(_METALLICGLOSSMAP) && defined(_NORMALMAP) && defined(_SPECGLOSSMAP)
			void frag(v2f i, out float4 o0 : SV_Target0, out float4 o1 : SV_Target1, out float4 o2 : SV_Target2, out float4 o3 : SV_Target3)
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
					v1.xyzw = i.TEXCOORD0;
					v2.xyzw = i.TEXCOORD1;
					v3.xy = i.TEXCOORD2;
					v4.xyzw = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD4;
					v6.xyzw = i.TEXCOORD5;
					v7.xyzw = i.TEXCOORD7;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0;
					r0.xy = v1.xy;
					r0.z = _TextureIndex.x;
					r0.xyzw = _TextureArray.Sample(sampler_TextureArray, r0.xyz).xyzw;
					r0.w = r0.w + -_Cutoff.x;
					r0.w = asfloat((uint)((r0.w) < (0)) * 0xffffffffu);
					if (asuint(r0.w) != 0u) discard;
					r1.xyzw = _OcclusionMap.Sample(sampler_OcclusionMap, v3.xy).xyzw;
					r0.w = r1.y + -1.0;
					o0.w = _OcclusionStrength.x * r0.w + 1.0;
					r1.xyz = r0.xyz * _Color.xyz;
					r0.xyz = r0.xyz * _Color.xyz + (float3)-0.04;
					r2.xyzw = _MetallicGlossMap.Sample(sampler_MetallicGlossMap, v2.xy).xyzw;
					r0.w = -r2.x * 0.96 + 0.96;
					o1.xyz = r2.xxx * r0.xyz + (float3)0.04;
					o0.xyz = r0.www * r1.xyz;
					r0.xyzw = _SpecGlossMap.Sample(sampler_SpecGlossMap, v1.zw).xyzw;
					o1.w = -r0.x + 1.0;
					r0.xyzw = _BumpMap.Sample(sampler_BumpMap, v2.zw).xyzw;
					r0.x = r0.w * r0.x;
					r0.xy = r0.xy * (float2)2.0 + (float2)-1.0;
					r0.xy = r0.xy * _BumpScale.xx;
					r0.w = dot(r0.xy, r0.xy);
					r0.w = min(r0.w, 1.0);
					r0.w = -r0.w + 1.0;
					r0.z = sqrt(r0.w);
					r1.x = dot(v4.xyz, r0.xyz);
					r1.y = dot(v5.xyz, r0.xyz);
					r1.z = dot(v6.xyz, r0.xyz);
					r0.x = dot(r1.xyz, r1.xyz);
					r0.x = rsqrt(r0.x);
					r0.xyz = r0.xxx * r1.xyz;
					o2.xyz = r0.xyz * (float3)0.5 + (float3)0.5;
					o2.w = 1.0;
					o3.xyzw = (float4)1.0;
			}
			#elif defined(_EMISSION) && defined(_METALLICGLOSSMAP) && defined(_NORMALMAP) && defined(_SPECGLOSSMAP)
			void frag(v2f i, out float4 o0 : SV_Target0, out float4 o1 : SV_Target1, out float4 o2 : SV_Target2, out float4 o3 : SV_Target3)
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
					v1.xyzw = i.TEXCOORD0;
					v2.xyzw = i.TEXCOORD1;
					v3.xy = i.TEXCOORD2;
					v4.xyzw = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD4;
					v6.xyzw = i.TEXCOORD5;
					v7.xyzw = i.TEXCOORD7;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0;
					r0.xyzw = _OcclusionMap.Sample(sampler_OcclusionMap, v3.xy).xyzw;
					r0.x = r0.y + -1.0;
					o0.w = _OcclusionStrength.x * r0.x + 1.0;
					r0.xy = v1.xy;
					r0.z = _TextureIndex.x;
					r0.xyzw = _TextureArray.Sample(sampler_TextureArray, r0.xyz).xyzw;
					r0.xyz = r0.xyz * _Color.xyz;
					r1.xyz = r0.www * r0.xyz;
					r2.xyz = r0.xyz * r0.www + (float3)-0.04;
					r0.xyz = r0.xyz * _EmissionColor.xyz;
					o3.xyz = exp2(-r0.xyz);
					r0.xyzw = _MetallicGlossMap.Sample(sampler_MetallicGlossMap, v2.xy).xyzw;
					r0.y = -r0.x * 0.96 + 0.96;
					o1.xyz = r0.xxx * r2.xyz + (float3)0.04;
					o0.xyz = r0.yyy * r1.xyz;
					r0.xyzw = _SpecGlossMap.Sample(sampler_SpecGlossMap, v1.zw).xyzw;
					o1.w = -r0.x + 1.0;
					r0.xyzw = _BumpMap.Sample(sampler_BumpMap, v2.zw).xyzw;
					r0.x = r0.w * r0.x;
					r0.xy = r0.xy * (float2)2.0 + (float2)-1.0;
					r0.xy = r0.xy * _BumpScale.xx;
					r0.w = dot(r0.xy, r0.xy);
					r0.w = min(r0.w, 1.0);
					r0.w = -r0.w + 1.0;
					r0.z = sqrt(r0.w);
					r1.x = dot(v4.xyz, r0.xyz);
					r1.y = dot(v5.xyz, r0.xyz);
					r1.z = dot(v6.xyz, r0.xyz);
					r0.x = dot(r1.xyz, r1.xyz);
					r0.x = rsqrt(r0.x);
					r0.xyz = r0.xxx * r1.xyz;
					o2.xyz = r0.xyz * (float3)0.5 + (float3)0.5;
					o2.w = 1.0;
					o3.w = 1.0;
			}
			#elif defined(LIGHTPROBE_SH) && defined(UNITY_HDR_ON) && defined(_ALPHATEST_ON)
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
					v2.xyz = i.TEXCOORD1;
					v3.xyz = i.TEXCOORD2;
					v4.xyzw = i.TEXCOORD4;
					v5.xyz = i.TEXCOORD5;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0;
					r0.xy = v1.xy;
					r0.z = _TextureIndex.x;
					r0.xyzw = _TextureArray.Sample(sampler_TextureArray, r0.xyz).xyzw;
					r0.w = r0.w + -_Cutoff.x;
					r0.w = asfloat((uint)((r0.w) < (0)) * 0xffffffffu);
					if (asuint(r0.w) != 0u) discard;
					r1.xyz = r0.xyz * _Color.xyz;
					o1.w = -_Glossiness.x + 1.0;
					r2.xyzw = _OcclusionMap.Sample(sampler_OcclusionMap, v1.zw).xyzw;
					r0.w = r2.y + -1.0;
					r2.w = _OcclusionStrength.x * r0.w + 1.0;
					r0.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r0.w) != 0u)
					{
						r0.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r3.xyz = v3.yyy * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r3.xyz = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v3.xxx + r3.xyz;
						r3.xyz = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v3.zzz + r3.xyz;
						r3.xyz = r3.xyz + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r3.xyz = (asuint(r0.www) != 0u) ? r3.xyz : v3.xyz;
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
					r3.xyz = r4.xyz + v5.xyz;
					r3.xyz = max(r3.xyz, (float3)0);
					r3.xyz = r2.www * r3.xyz;
					r0.xyz = r0.xyz * _Color.xyz + (float3)-0.04;
					o1.xyz = _Metallic.xxx * r0.xyz + (float3)0.04;
					r0.x = -_Metallic.x * 0.96 + 0.96;
					r2.xyz = r0.xxx * r1.xyz;
					o3.xyz = r3.xyz * r2.xyz;
					o0.xyzw = r2.xyzw;
					o2.xyz = v2.xyz * (float3)0.5 + (float3)0.5;
					o2.w = 1.0;
					o3.w = 1.0;
			}
			#elif defined(LIGHTPROBE_SH) && defined(UNITY_HDR_ON) && defined(_EMISSION)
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
					v2.xyz = i.TEXCOORD1;
					v3.xyz = i.TEXCOORD2;
					v4.xyzw = i.TEXCOORD4;
					v5.xyz = i.TEXCOORD5;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0;
					r0.xy = v1.xy;
					r0.z = _TextureIndex.x;
					r0.xyzw = _TextureArray.Sample(sampler_TextureArray, r0.xyz).xyzw;
					r0.xyz = r0.xyz * _Color.xyz;
					r1.xyz = r0.www * r0.xyz;
					o1.w = -_Glossiness.x + 1.0;
					r2.xyzw = _OcclusionMap.Sample(sampler_OcclusionMap, v1.zw).xyzw;
					r1.w = r2.y + -1.0;
					r2.w = _OcclusionStrength.x * r1.w + 1.0;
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
						r1.w = r3.y * 0.25;
						r3.y = unity_ProbeVolumeParams.z * 0.5;
						r4.x = -unity_ProbeVolumeParams.z * 0.5 + 0.25;
						r1.w = max(r1.w, r3.y);
						r3.x = min(r4.x, r1.w);
						r4.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r3.xzw).xyzw;
						r5.xyz = r3.xzw + float3(0.25, 0, 0);
						r5.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r5.xyz).xyzw;
						r3.xyz = r3.xzw + float3(0.5, 0, 0);
						r3.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r3.xyz).xyzw;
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
					r3.xyz = r4.xyz + v5.xyz;
					r3.xyz = max(r3.xyz, (float3)0);
					r3.xyz = r2.www * r3.xyz;
					r4.xyz = r0.xyz * r0.www + (float3)-0.04;
					o1.xyz = _Metallic.xxx * r4.xyz + (float3)0.04;
					r0.w = -_Metallic.x * 0.96 + 0.96;
					r2.xyz = r0.www * r1.xyz;
					r1.xyz = r3.xyz * r2.xyz;
					o3.xyz = r0.xyz * _EmissionColor.xyz + r1.xyz;
					o0.xyzw = r2.xyzw;
					o2.xyz = v2.xyz * (float3)0.5 + (float3)0.5;
					o2.w = 1.0;
					o3.w = 1.0;
			}
			#elif defined(LIGHTPROBE_SH) && defined(UNITY_HDR_ON) && defined(_METALLICGLOSSMAP)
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
					v2.xy = i.TEXCOORD1;
					v3.xyz = i.TEXCOORD2;
					v4.xyz = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD5;
					v6.xyz = i.TEXCOORD6;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0, r7 = 0;
					r0.xy = v1.xy;
					r0.z = _TextureIndex.x;
					r0.xyzw = _TextureArray.Sample(sampler_TextureArray, r0.xyz).xyzw;
					r1.xyz = r0.xyz * _Color.xyz;
					r2.xyzw = _MetallicGlossMap.Sample(sampler_MetallicGlossMap, v1.zw).xyzw;
					o1.w = -_Glossiness.x + 1.0;
					r3.xyzw = _OcclusionMap.Sample(sampler_OcclusionMap, v2.xy).xyzw;
					r0.w = r3.y + -1.0;
					r3.w = _OcclusionStrength.x * r0.w + 1.0;
					r0.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r0.w) != 0u)
					{
						r0.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r2.yzw = v4.yyy * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r2.yzw = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v4.xxx + r2.yzw;
						r2.yzw = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v4.zzz + r2.yzw;
						r2.yzw = r2.yzw + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r2.yzw = (asuint(r0.www) != 0u) ? r2.yzw : v4.xyz;
						r2.yzw = r2.yzw + -unity_ProbeVolumeMin.xyz;
						r4.yzw = r2.yzw * unity_ProbeVolumeSizeInv.xyz;
						r0.w = r4.y * 0.25;
						r1.w = unity_ProbeVolumeParams.z * 0.5;
						r2.y = -unity_ProbeVolumeParams.z * 0.5 + 0.25;
						r0.w = max(r0.w, r1.w);
						r4.x = min(r2.y, r0.w);
						r5.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r4.xzw).xyzw;
						r2.yzw = r4.xzw + float3(0.25, 0, 0);
						r6.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.yzw).xyzw;
						r2.yzw = r4.xzw + float3(0.5, 0, 0);
						r4.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.yzw).xyzw;
						r7.xyz = v3.xyz;
						r7.w = 1.0;
						r5.x = dot(r5.xyzw, r7.xyzw);
						r5.y = dot(r6.xyzw, r7.xyzw);
						r5.z = dot(r4.xyzw, r7.xyzw);
					}
					else
					{
						r4.xyz = v3.xyz;
						r4.w = 1.0;
						r5.x = dot(unity_SHAr.xyzw, r4.xyzw);
						r5.y = dot(unity_SHAg.xyzw, r4.xyzw);
						r5.z = dot(unity_SHAb.xyzw, r4.xyzw);
					}
					r2.yzw = r5.xyz + v6.xyz;
					r2.yzw = max(r2.yzw, (float3)0);
					r2.yzw = r3.www * r2.yzw;
					r0.xyz = r0.xyz * _Color.xyz + (float3)-0.04;
					o1.xyz = r2.xxx * r0.xyz + (float3)0.04;
					r0.x = -r2.x * 0.96 + 0.96;
					r3.xyz = r0.xxx * r1.xyz;
					o3.xyz = r2.yzw * r3.xyz;
					o0.xyzw = r3.xyzw;
					o2.xyz = v3.xyz * (float3)0.5 + (float3)0.5;
					o2.w = 1.0;
					o3.w = 1.0;
			}
			#elif defined(LIGHTPROBE_SH) && defined(UNITY_HDR_ON) && defined(_NORMALMAP)
			void frag(v2f i, out float4 o0 : SV_Target0, out float4 o1 : SV_Target1, out float4 o2 : SV_Target2, out float4 o3 : SV_Target3)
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
					v1.xyzw = i.TEXCOORD0;
					v2.xy = i.TEXCOORD1;
					v3.xyzw = i.TEXCOORD2;
					v4.xyzw = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD4;
					v6.xyzw = i.TEXCOORD6;
					v7.xyz = i.TEXCOORD7;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0;
					r0.xy = v1.xy;
					r0.z = _TextureIndex.x;
					r0.xyzw = _TextureArray.Sample(sampler_TextureArray, r0.xyz).xyzw;
					r1.xyz = r0.xyz * _Color.xyz;
					o1.w = -_Glossiness.x + 1.0;
					r2.xyzw = _BumpMap.Sample(sampler_BumpMap, v1.zw).xyzw;
					r2.x = r2.w * r2.x;
					r2.xy = r2.xy * (float2)2.0 + (float2)-1.0;
					r2.xy = r2.xy * _BumpScale.xx;
					r0.w = dot(r2.xy, r2.xy);
					r0.w = min(r0.w, 1.0);
					r0.w = -r0.w + 1.0;
					r2.z = sqrt(r0.w);
					r3.xyzw = _OcclusionMap.Sample(sampler_OcclusionMap, v2.xy).xyzw;
					r0.w = r3.y + -1.0;
					r3.w = _OcclusionStrength.x * r0.w + 1.0;
					r4.x = dot(v3.xyz, r2.xyz);
					r4.y = dot(v4.xyz, r2.xyz);
					r4.z = dot(v5.xyz, r2.xyz);
					r0.w = dot(r4.xyz, r4.xyz);
					r0.w = rsqrt(r0.w);
					r2.xyz = r0.www * r4.xyz;
					r0.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r0.w) != 0u)
					{
						r0.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r4.xyz = v4.www * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r4.xyz = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v3.www + r4.xyz;
						r4.xyz = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v5.www + r4.xyz;
						r4.xyz = r4.xyz + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r5.y = v3.w;
						r5.z = v4.w;
						r5.w = v5.w;
						r4.xyz = (asuint(r0.www) != 0u) ? r4.xyz : r5.yzw;
						r4.xyz = r4.xyz + -unity_ProbeVolumeMin.xyz;
						r4.yzw = r4.xyz * unity_ProbeVolumeSizeInv.xyz;
						r0.w = r4.y * 0.25;
						r1.w = unity_ProbeVolumeParams.z * 0.5;
						r4.y = -unity_ProbeVolumeParams.z * 0.5 + 0.25;
						r0.w = max(r0.w, r1.w);
						r4.x = min(r4.y, r0.w);
						r5.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r4.xzw).xyzw;
						r6.xyz = r4.xzw + float3(0.25, 0, 0);
						r6.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r6.xyz).xyzw;
						r4.xyz = r4.xzw + float3(0.5, 0, 0);
						r4.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r4.xyz).xyzw;
						r2.w = 1.0;
						r5.x = dot(r5.xyzw, r2.xyzw);
						r5.y = dot(r6.xyzw, r2.xyzw);
						r5.z = dot(r4.xyzw, r2.xyzw);
					}
					else
					{
						r2.w = 1.0;
						r5.x = dot(unity_SHAr.xyzw, r2.xyzw);
						r5.y = dot(unity_SHAg.xyzw, r2.xyzw);
						r5.z = dot(unity_SHAb.xyzw, r2.xyzw);
					}
					r4.xyz = r5.xyz + v7.xyz;
					r4.xyz = max(r4.xyz, (float3)0);
					r4.xyz = r3.www * r4.xyz;
					r0.xyz = r0.xyz * _Color.xyz + (float3)-0.04;
					o1.xyz = _Metallic.xxx * r0.xyz + (float3)0.04;
					r0.x = -_Metallic.x * 0.96 + 0.96;
					r3.xyz = r0.xxx * r1.xyz;
					o3.xyz = r4.xyz * r3.xyz;
					o2.xyz = r2.xyz * (float3)0.5 + (float3)0.5;
					o0.xyzw = r3.xyzw;
					o2.w = 1.0;
					o3.w = 1.0;
			}
			#elif defined(LIGHTPROBE_SH) && defined(UNITY_HDR_ON) && defined(_SPECGLOSSMAP)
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
					v2.xy = i.TEXCOORD1;
					v3.xyz = i.TEXCOORD2;
					v4.xyz = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD5;
					v6.xyz = i.TEXCOORD6;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0;
					r0.xy = v1.xy;
					r0.z = _TextureIndex.x;
					r0.xyzw = _TextureArray.Sample(sampler_TextureArray, r0.xyz).xyzw;
					r1.xyz = r0.xyz * _Color.xyz;
					r2.xyzw = _SpecGlossMap.Sample(sampler_SpecGlossMap, v1.zw).xyzw;
					o1.w = -r2.x + 1.0;
					r2.xyzw = _OcclusionMap.Sample(sampler_OcclusionMap, v2.xy).xyzw;
					r0.w = r2.y + -1.0;
					r2.w = _OcclusionStrength.x * r0.w + 1.0;
					r0.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r0.w) != 0u)
					{
						r0.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r3.xyz = v4.yyy * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r3.xyz = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v4.xxx + r3.xyz;
						r3.xyz = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v4.zzz + r3.xyz;
						r3.xyz = r3.xyz + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r3.xyz = (asuint(r0.www) != 0u) ? r3.xyz : v4.xyz;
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
						r6.xyz = v3.xyz;
						r6.w = 1.0;
						r4.x = dot(r4.xyzw, r6.xyzw);
						r4.y = dot(r5.xyzw, r6.xyzw);
						r4.z = dot(r3.xyzw, r6.xyzw);
					}
					else
					{
						r3.xyz = v3.xyz;
						r3.w = 1.0;
						r4.x = dot(unity_SHAr.xyzw, r3.xyzw);
						r4.y = dot(unity_SHAg.xyzw, r3.xyzw);
						r4.z = dot(unity_SHAb.xyzw, r3.xyzw);
					}
					r3.xyz = r4.xyz + v6.xyz;
					r3.xyz = max(r3.xyz, (float3)0);
					r3.xyz = r2.www * r3.xyz;
					r0.xyz = r0.xyz * _Color.xyz + (float3)-0.04;
					o1.xyz = _Metallic.xxx * r0.xyz + (float3)0.04;
					r0.x = -_Metallic.x * 0.96 + 0.96;
					r2.xyz = r0.xxx * r1.xyz;
					o3.xyz = r3.xyz * r2.xyz;
					o0.xyzw = r2.xyzw;
					o2.xyz = v3.xyz * (float3)0.5 + (float3)0.5;
					o2.w = 1.0;
					o3.w = 1.0;
			}
			#elif defined(LIGHTPROBE_SH) && defined(_ALPHATEST_ON) && defined(_EMISSION)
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
					v2.xyz = i.TEXCOORD1;
					v3.xyz = i.TEXCOORD2;
					v4.xyzw = i.TEXCOORD4;
					v5.xyz = i.TEXCOORD5;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0;
					r0.xy = v1.xy;
					r0.z = _TextureIndex.x;
					r0.xyzw = _TextureArray.Sample(sampler_TextureArray, r0.xyz).xyzw;
					r1.x = r0.w + -_Cutoff.x;
					r1.x = asfloat((uint)((r1.x) < (0)) * 0xffffffffu);
					if (asuint(r1.x) != 0u) discard;
					r0.xyz = r0.xyz * _Color.xyz;
					r1.xyz = r0.www * r0.xyz;
					o1.w = -_Glossiness.x + 1.0;
					r2.xyzw = _OcclusionMap.Sample(sampler_OcclusionMap, v1.zw).xyzw;
					r1.w = r2.y + -1.0;
					r2.w = _OcclusionStrength.x * r1.w + 1.0;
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
						r1.w = r3.y * 0.25;
						r3.y = unity_ProbeVolumeParams.z * 0.5;
						r4.x = -unity_ProbeVolumeParams.z * 0.5 + 0.25;
						r1.w = max(r1.w, r3.y);
						r3.x = min(r4.x, r1.w);
						r4.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r3.xzw).xyzw;
						r5.xyz = r3.xzw + float3(0.25, 0, 0);
						r5.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r5.xyz).xyzw;
						r3.xyz = r3.xzw + float3(0.5, 0, 0);
						r3.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r3.xyz).xyzw;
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
					r3.xyz = r4.xyz + v5.xyz;
					r3.xyz = max(r3.xyz, (float3)0);
					r3.xyz = r2.www * r3.xyz;
					r4.xyz = r0.xyz * r0.www + (float3)-0.04;
					o1.xyz = _Metallic.xxx * r4.xyz + (float3)0.04;
					r0.w = -_Metallic.x * 0.96 + 0.96;
					r2.xyz = r0.www * r1.xyz;
					r1.xyz = r3.xyz * r2.xyz;
					r0.xyz = r0.xyz * _EmissionColor.xyz + r1.xyz;
					o3.xyz = exp2(-r0.xyz);
					o0.xyzw = r2.xyzw;
					o2.xyz = v2.xyz * (float3)0.5 + (float3)0.5;
					o2.w = 1.0;
					o3.w = 1.0;
			}
			#elif defined(LIGHTPROBE_SH) && defined(_ALPHATEST_ON) && defined(_METALLICGLOSSMAP)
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
					v2.xy = i.TEXCOORD1;
					v3.xyz = i.TEXCOORD2;
					v4.xyz = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD5;
					v6.xyz = i.TEXCOORD6;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0, r7 = 0;
					r0.xy = v1.xy;
					r0.z = _TextureIndex.x;
					r0.xyzw = _TextureArray.Sample(sampler_TextureArray, r0.xyz).xyzw;
					r0.w = r0.w + -_Cutoff.x;
					r0.w = asfloat((uint)((r0.w) < (0)) * 0xffffffffu);
					if (asuint(r0.w) != 0u) discard;
					r1.xyz = r0.xyz * _Color.xyz;
					r2.xyzw = _MetallicGlossMap.Sample(sampler_MetallicGlossMap, v1.zw).xyzw;
					o1.w = -_Glossiness.x + 1.0;
					r3.xyzw = _OcclusionMap.Sample(sampler_OcclusionMap, v2.xy).xyzw;
					r0.w = r3.y + -1.0;
					r3.w = _OcclusionStrength.x * r0.w + 1.0;
					r0.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r0.w) != 0u)
					{
						r0.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r2.yzw = v4.yyy * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r2.yzw = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v4.xxx + r2.yzw;
						r2.yzw = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v4.zzz + r2.yzw;
						r2.yzw = r2.yzw + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r2.yzw = (asuint(r0.www) != 0u) ? r2.yzw : v4.xyz;
						r2.yzw = r2.yzw + -unity_ProbeVolumeMin.xyz;
						r4.yzw = r2.yzw * unity_ProbeVolumeSizeInv.xyz;
						r0.w = r4.y * 0.25;
						r1.w = unity_ProbeVolumeParams.z * 0.5;
						r2.y = -unity_ProbeVolumeParams.z * 0.5 + 0.25;
						r0.w = max(r0.w, r1.w);
						r4.x = min(r2.y, r0.w);
						r5.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r4.xzw).xyzw;
						r2.yzw = r4.xzw + float3(0.25, 0, 0);
						r6.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.yzw).xyzw;
						r2.yzw = r4.xzw + float3(0.5, 0, 0);
						r4.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.yzw).xyzw;
						r7.xyz = v3.xyz;
						r7.w = 1.0;
						r5.x = dot(r5.xyzw, r7.xyzw);
						r5.y = dot(r6.xyzw, r7.xyzw);
						r5.z = dot(r4.xyzw, r7.xyzw);
					}
					else
					{
						r4.xyz = v3.xyz;
						r4.w = 1.0;
						r5.x = dot(unity_SHAr.xyzw, r4.xyzw);
						r5.y = dot(unity_SHAg.xyzw, r4.xyzw);
						r5.z = dot(unity_SHAb.xyzw, r4.xyzw);
					}
					r2.yzw = r5.xyz + v6.xyz;
					r2.yzw = max(r2.yzw, (float3)0);
					r2.yzw = r3.www * r2.yzw;
					r0.xyz = r0.xyz * _Color.xyz + (float3)-0.04;
					o1.xyz = r2.xxx * r0.xyz + (float3)0.04;
					r0.x = -r2.x * 0.96 + 0.96;
					r3.xyz = r0.xxx * r1.xyz;
					r0.xyz = r2.yzw * r3.xyz;
					o3.xyz = exp2(-r0.xyz);
					o0.xyzw = r3.xyzw;
					o2.xyz = v3.xyz * (float3)0.5 + (float3)0.5;
					o2.w = 1.0;
					o3.w = 1.0;
			}
			#elif defined(LIGHTPROBE_SH) && defined(_ALPHATEST_ON) && defined(_NORMALMAP)
			void frag(v2f i, out float4 o0 : SV_Target0, out float4 o1 : SV_Target1, out float4 o2 : SV_Target2, out float4 o3 : SV_Target3)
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
					v1.xyzw = i.TEXCOORD0;
					v2.xy = i.TEXCOORD1;
					v3.xyzw = i.TEXCOORD2;
					v4.xyzw = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD4;
					v6.xyzw = i.TEXCOORD6;
					v7.xyz = i.TEXCOORD7;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0;
					r0.xy = v1.xy;
					r0.z = _TextureIndex.x;
					r0.xyzw = _TextureArray.Sample(sampler_TextureArray, r0.xyz).xyzw;
					r0.w = r0.w + -_Cutoff.x;
					r0.w = asfloat((uint)((r0.w) < (0)) * 0xffffffffu);
					if (asuint(r0.w) != 0u) discard;
					r1.xyz = r0.xyz * _Color.xyz;
					o1.w = -_Glossiness.x + 1.0;
					r2.xyzw = _BumpMap.Sample(sampler_BumpMap, v1.zw).xyzw;
					r2.x = r2.w * r2.x;
					r2.xy = r2.xy * (float2)2.0 + (float2)-1.0;
					r2.xy = r2.xy * _BumpScale.xx;
					r0.w = dot(r2.xy, r2.xy);
					r0.w = min(r0.w, 1.0);
					r0.w = -r0.w + 1.0;
					r2.z = sqrt(r0.w);
					r3.xyzw = _OcclusionMap.Sample(sampler_OcclusionMap, v2.xy).xyzw;
					r0.w = r3.y + -1.0;
					r3.w = _OcclusionStrength.x * r0.w + 1.0;
					r4.x = dot(v3.xyz, r2.xyz);
					r4.y = dot(v4.xyz, r2.xyz);
					r4.z = dot(v5.xyz, r2.xyz);
					r0.w = dot(r4.xyz, r4.xyz);
					r0.w = rsqrt(r0.w);
					r2.xyz = r0.www * r4.xyz;
					r0.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r0.w) != 0u)
					{
						r0.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r4.xyz = v4.www * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r4.xyz = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v3.www + r4.xyz;
						r4.xyz = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v5.www + r4.xyz;
						r4.xyz = r4.xyz + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r5.y = v3.w;
						r5.z = v4.w;
						r5.w = v5.w;
						r4.xyz = (asuint(r0.www) != 0u) ? r4.xyz : r5.yzw;
						r4.xyz = r4.xyz + -unity_ProbeVolumeMin.xyz;
						r4.yzw = r4.xyz * unity_ProbeVolumeSizeInv.xyz;
						r0.w = r4.y * 0.25;
						r1.w = unity_ProbeVolumeParams.z * 0.5;
						r4.y = -unity_ProbeVolumeParams.z * 0.5 + 0.25;
						r0.w = max(r0.w, r1.w);
						r4.x = min(r4.y, r0.w);
						r5.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r4.xzw).xyzw;
						r6.xyz = r4.xzw + float3(0.25, 0, 0);
						r6.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r6.xyz).xyzw;
						r4.xyz = r4.xzw + float3(0.5, 0, 0);
						r4.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r4.xyz).xyzw;
						r2.w = 1.0;
						r5.x = dot(r5.xyzw, r2.xyzw);
						r5.y = dot(r6.xyzw, r2.xyzw);
						r5.z = dot(r4.xyzw, r2.xyzw);
					}
					else
					{
						r2.w = 1.0;
						r5.x = dot(unity_SHAr.xyzw, r2.xyzw);
						r5.y = dot(unity_SHAg.xyzw, r2.xyzw);
						r5.z = dot(unity_SHAb.xyzw, r2.xyzw);
					}
					r4.xyz = r5.xyz + v7.xyz;
					r4.xyz = max(r4.xyz, (float3)0);
					r4.xyz = r3.www * r4.xyz;
					r0.xyz = r0.xyz * _Color.xyz + (float3)-0.04;
					o1.xyz = _Metallic.xxx * r0.xyz + (float3)0.04;
					r0.x = -_Metallic.x * 0.96 + 0.96;
					r3.xyz = r0.xxx * r1.xyz;
					r0.xyz = r4.xyz * r3.xyz;
					o2.xyz = r2.xyz * (float3)0.5 + (float3)0.5;
					o3.xyz = exp2(-r0.xyz);
					o0.xyzw = r3.xyzw;
					o2.w = 1.0;
					o3.w = 1.0;
			}
			#elif defined(LIGHTPROBE_SH) && defined(_ALPHATEST_ON) && defined(_SPECGLOSSMAP)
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
					v2.xy = i.TEXCOORD1;
					v3.xyz = i.TEXCOORD2;
					v4.xyz = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD5;
					v6.xyz = i.TEXCOORD6;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0;
					r0.xy = v1.xy;
					r0.z = _TextureIndex.x;
					r0.xyzw = _TextureArray.Sample(sampler_TextureArray, r0.xyz).xyzw;
					r0.w = r0.w + -_Cutoff.x;
					r0.w = asfloat((uint)((r0.w) < (0)) * 0xffffffffu);
					if (asuint(r0.w) != 0u) discard;
					r1.xyz = r0.xyz * _Color.xyz;
					r2.xyzw = _SpecGlossMap.Sample(sampler_SpecGlossMap, v1.zw).xyzw;
					o1.w = -r2.x + 1.0;
					r2.xyzw = _OcclusionMap.Sample(sampler_OcclusionMap, v2.xy).xyzw;
					r0.w = r2.y + -1.0;
					r2.w = _OcclusionStrength.x * r0.w + 1.0;
					r0.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r0.w) != 0u)
					{
						r0.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r3.xyz = v4.yyy * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r3.xyz = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v4.xxx + r3.xyz;
						r3.xyz = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v4.zzz + r3.xyz;
						r3.xyz = r3.xyz + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r3.xyz = (asuint(r0.www) != 0u) ? r3.xyz : v4.xyz;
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
						r6.xyz = v3.xyz;
						r6.w = 1.0;
						r4.x = dot(r4.xyzw, r6.xyzw);
						r4.y = dot(r5.xyzw, r6.xyzw);
						r4.z = dot(r3.xyzw, r6.xyzw);
					}
					else
					{
						r3.xyz = v3.xyz;
						r3.w = 1.0;
						r4.x = dot(unity_SHAr.xyzw, r3.xyzw);
						r4.y = dot(unity_SHAg.xyzw, r3.xyzw);
						r4.z = dot(unity_SHAb.xyzw, r3.xyzw);
					}
					r3.xyz = r4.xyz + v6.xyz;
					r3.xyz = max(r3.xyz, (float3)0);
					r3.xyz = r2.www * r3.xyz;
					r0.xyz = r0.xyz * _Color.xyz + (float3)-0.04;
					o1.xyz = _Metallic.xxx * r0.xyz + (float3)0.04;
					r0.x = -_Metallic.x * 0.96 + 0.96;
					r2.xyz = r0.xxx * r1.xyz;
					r0.xyz = r3.xyz * r2.xyz;
					o3.xyz = exp2(-r0.xyz);
					o0.xyzw = r2.xyzw;
					o2.xyz = v3.xyz * (float3)0.5 + (float3)0.5;
					o2.w = 1.0;
					o3.w = 1.0;
			}
			#elif defined(LIGHTPROBE_SH) && defined(_EMISSION) && defined(_METALLICGLOSSMAP)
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
					v2.xy = i.TEXCOORD1;
					v3.xyz = i.TEXCOORD2;
					v4.xyz = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD5;
					v6.xyz = i.TEXCOORD6;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0, r7 = 0;
					r0.xy = v1.xy;
					r0.z = _TextureIndex.x;
					r0.xyzw = _TextureArray.Sample(sampler_TextureArray, r0.xyz).xyzw;
					r0.xyz = r0.xyz * _Color.xyz;
					r1.xyz = r0.www * r0.xyz;
					r2.xyzw = _MetallicGlossMap.Sample(sampler_MetallicGlossMap, v1.zw).xyzw;
					o1.w = -_Glossiness.x + 1.0;
					r3.xyzw = _OcclusionMap.Sample(sampler_OcclusionMap, v2.xy).xyzw;
					r1.w = r3.y + -1.0;
					r3.w = _OcclusionStrength.x * r1.w + 1.0;
					r1.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r1.w) != 0u)
					{
						r1.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r2.yzw = v4.yyy * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r2.yzw = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v4.xxx + r2.yzw;
						r2.yzw = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v4.zzz + r2.yzw;
						r2.yzw = r2.yzw + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r2.yzw = (asuint(r1.www) != 0u) ? r2.yzw : v4.xyz;
						r2.yzw = r2.yzw + -unity_ProbeVolumeMin.xyz;
						r4.yzw = r2.yzw * unity_ProbeVolumeSizeInv.xyz;
						r1.w = r4.y * 0.25;
						r2.y = unity_ProbeVolumeParams.z * 0.5;
						r2.z = -unity_ProbeVolumeParams.z * 0.5 + 0.25;
						r1.w = max(r1.w, r2.y);
						r4.x = min(r2.z, r1.w);
						r5.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r4.xzw).xyzw;
						r2.yzw = r4.xzw + float3(0.25, 0, 0);
						r6.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.yzw).xyzw;
						r2.yzw = r4.xzw + float3(0.5, 0, 0);
						r4.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.yzw).xyzw;
						r7.xyz = v3.xyz;
						r7.w = 1.0;
						r5.x = dot(r5.xyzw, r7.xyzw);
						r5.y = dot(r6.xyzw, r7.xyzw);
						r5.z = dot(r4.xyzw, r7.xyzw);
					}
					else
					{
						r4.xyz = v3.xyz;
						r4.w = 1.0;
						r5.x = dot(unity_SHAr.xyzw, r4.xyzw);
						r5.y = dot(unity_SHAg.xyzw, r4.xyzw);
						r5.z = dot(unity_SHAb.xyzw, r4.xyzw);
					}
					r2.yzw = r5.xyz + v6.xyz;
					r2.yzw = max(r2.yzw, (float3)0);
					r2.yzw = r3.www * r2.yzw;
					r4.xyz = r0.xyz * r0.www + (float3)-0.04;
					o1.xyz = r2.xxx * r4.xyz + (float3)0.04;
					r0.w = -r2.x * 0.96 + 0.96;
					r3.xyz = r0.www * r1.xyz;
					r1.xyz = r2.yzw * r3.xyz;
					r0.xyz = r0.xyz * _EmissionColor.xyz + r1.xyz;
					o3.xyz = exp2(-r0.xyz);
					o0.xyzw = r3.xyzw;
					o2.xyz = v3.xyz * (float3)0.5 + (float3)0.5;
					o2.w = 1.0;
					o3.w = 1.0;
			}
			#elif defined(LIGHTPROBE_SH) && defined(_EMISSION) && defined(_NORMALMAP)
			void frag(v2f i, out float4 o0 : SV_Target0, out float4 o1 : SV_Target1, out float4 o2 : SV_Target2, out float4 o3 : SV_Target3)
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
					v1.xyzw = i.TEXCOORD0;
					v2.xy = i.TEXCOORD1;
					v3.xyzw = i.TEXCOORD2;
					v4.xyzw = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD4;
					v6.xyzw = i.TEXCOORD6;
					v7.xyz = i.TEXCOORD7;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0;
					r0.xy = v1.xy;
					r0.z = _TextureIndex.x;
					r0.xyzw = _TextureArray.Sample(sampler_TextureArray, r0.xyz).xyzw;
					r0.xyz = r0.xyz * _Color.xyz;
					r1.xyz = r0.www * r0.xyz;
					o1.w = -_Glossiness.x + 1.0;
					r2.xyzw = _BumpMap.Sample(sampler_BumpMap, v1.zw).xyzw;
					r2.x = r2.w * r2.x;
					r2.xy = r2.xy * (float2)2.0 + (float2)-1.0;
					r2.xy = r2.xy * _BumpScale.xx;
					r1.w = dot(r2.xy, r2.xy);
					r1.w = min(r1.w, 1.0);
					r1.w = -r1.w + 1.0;
					r2.z = sqrt(r1.w);
					r3.xyzw = _OcclusionMap.Sample(sampler_OcclusionMap, v2.xy).xyzw;
					r1.w = r3.y + -1.0;
					r3.w = _OcclusionStrength.x * r1.w + 1.0;
					r4.x = dot(v3.xyz, r2.xyz);
					r4.y = dot(v4.xyz, r2.xyz);
					r4.z = dot(v5.xyz, r2.xyz);
					r1.w = dot(r4.xyz, r4.xyz);
					r1.w = rsqrt(r1.w);
					r2.xyz = r1.www * r4.xyz;
					r1.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r1.w) != 0u)
					{
						r1.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r4.xyz = v4.www * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r4.xyz = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v3.www + r4.xyz;
						r4.xyz = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v5.www + r4.xyz;
						r4.xyz = r4.xyz + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r5.y = v3.w;
						r5.z = v4.w;
						r5.w = v5.w;
						r4.xyz = (asuint(r1.www) != 0u) ? r4.xyz : r5.yzw;
						r4.xyz = r4.xyz + -unity_ProbeVolumeMin.xyz;
						r4.yzw = r4.xyz * unity_ProbeVolumeSizeInv.xyz;
						r1.w = r4.y * 0.25;
						r4.y = unity_ProbeVolumeParams.z * 0.5;
						r5.x = -unity_ProbeVolumeParams.z * 0.5 + 0.25;
						r1.w = max(r1.w, r4.y);
						r4.x = min(r5.x, r1.w);
						r5.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r4.xzw).xyzw;
						r6.xyz = r4.xzw + float3(0.25, 0, 0);
						r6.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r6.xyz).xyzw;
						r4.xyz = r4.xzw + float3(0.5, 0, 0);
						r4.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r4.xyz).xyzw;
						r2.w = 1.0;
						r5.x = dot(r5.xyzw, r2.xyzw);
						r5.y = dot(r6.xyzw, r2.xyzw);
						r5.z = dot(r4.xyzw, r2.xyzw);
					}
					else
					{
						r2.w = 1.0;
						r5.x = dot(unity_SHAr.xyzw, r2.xyzw);
						r5.y = dot(unity_SHAg.xyzw, r2.xyzw);
						r5.z = dot(unity_SHAb.xyzw, r2.xyzw);
					}
					r4.xyz = r5.xyz + v7.xyz;
					r4.xyz = max(r4.xyz, (float3)0);
					r4.xyz = r3.www * r4.xyz;
					r5.xyz = r0.xyz * r0.www + (float3)-0.04;
					o1.xyz = _Metallic.xxx * r5.xyz + (float3)0.04;
					r0.w = -_Metallic.x * 0.96 + 0.96;
					r3.xyz = r0.www * r1.xyz;
					r1.xyz = r4.xyz * r3.xyz;
					o2.xyz = r2.xyz * (float3)0.5 + (float3)0.5;
					r0.xyz = r0.xyz * _EmissionColor.xyz + r1.xyz;
					o3.xyz = exp2(-r0.xyz);
					o0.xyzw = r3.xyzw;
					o2.w = 1.0;
					o3.w = 1.0;
			}
			#elif defined(LIGHTPROBE_SH) && defined(_EMISSION) && defined(_SPECGLOSSMAP)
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
					v2.xy = i.TEXCOORD1;
					v3.xyz = i.TEXCOORD2;
					v4.xyz = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD5;
					v6.xyz = i.TEXCOORD6;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0;
					r0.xy = v1.xy;
					r0.z = _TextureIndex.x;
					r0.xyzw = _TextureArray.Sample(sampler_TextureArray, r0.xyz).xyzw;
					r0.xyz = r0.xyz * _Color.xyz;
					r1.xyz = r0.www * r0.xyz;
					r2.xyzw = _SpecGlossMap.Sample(sampler_SpecGlossMap, v1.zw).xyzw;
					o1.w = -r2.x + 1.0;
					r2.xyzw = _OcclusionMap.Sample(sampler_OcclusionMap, v2.xy).xyzw;
					r1.w = r2.y + -1.0;
					r2.w = _OcclusionStrength.x * r1.w + 1.0;
					r1.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r1.w) != 0u)
					{
						r1.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r3.xyz = v4.yyy * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r3.xyz = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v4.xxx + r3.xyz;
						r3.xyz = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v4.zzz + r3.xyz;
						r3.xyz = r3.xyz + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r3.xyz = (asuint(r1.www) != 0u) ? r3.xyz : v4.xyz;
						r3.xyz = r3.xyz + -unity_ProbeVolumeMin.xyz;
						r3.yzw = r3.xyz * unity_ProbeVolumeSizeInv.xyz;
						r1.w = r3.y * 0.25;
						r3.y = unity_ProbeVolumeParams.z * 0.5;
						r4.x = -unity_ProbeVolumeParams.z * 0.5 + 0.25;
						r1.w = max(r1.w, r3.y);
						r3.x = min(r4.x, r1.w);
						r4.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r3.xzw).xyzw;
						r5.xyz = r3.xzw + float3(0.25, 0, 0);
						r5.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r5.xyz).xyzw;
						r3.xyz = r3.xzw + float3(0.5, 0, 0);
						r3.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r3.xyz).xyzw;
						r6.xyz = v3.xyz;
						r6.w = 1.0;
						r4.x = dot(r4.xyzw, r6.xyzw);
						r4.y = dot(r5.xyzw, r6.xyzw);
						r4.z = dot(r3.xyzw, r6.xyzw);
					}
					else
					{
						r3.xyz = v3.xyz;
						r3.w = 1.0;
						r4.x = dot(unity_SHAr.xyzw, r3.xyzw);
						r4.y = dot(unity_SHAg.xyzw, r3.xyzw);
						r4.z = dot(unity_SHAb.xyzw, r3.xyzw);
					}
					r3.xyz = r4.xyz + v6.xyz;
					r3.xyz = max(r3.xyz, (float3)0);
					r3.xyz = r2.www * r3.xyz;
					r4.xyz = r0.xyz * r0.www + (float3)-0.04;
					o1.xyz = _Metallic.xxx * r4.xyz + (float3)0.04;
					r0.w = -_Metallic.x * 0.96 + 0.96;
					r2.xyz = r0.www * r1.xyz;
					r1.xyz = r3.xyz * r2.xyz;
					r0.xyz = r0.xyz * _EmissionColor.xyz + r1.xyz;
					o3.xyz = exp2(-r0.xyz);
					o0.xyzw = r2.xyzw;
					o2.xyz = v3.xyz * (float3)0.5 + (float3)0.5;
					o2.w = 1.0;
					o3.w = 1.0;
			}
			#elif defined(LIGHTPROBE_SH) && defined(_METALLICGLOSSMAP) && defined(_NORMALMAP)
			void frag(v2f i, out float4 o0 : SV_Target0, out float4 o1 : SV_Target1, out float4 o2 : SV_Target2, out float4 o3 : SV_Target3)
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
					v1.xyzw = i.TEXCOORD0;
					v2.xyzw = i.TEXCOORD1;
					v3.xyzw = i.TEXCOORD2;
					v4.xyzw = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD4;
					v6.xyzw = i.TEXCOORD6;
					v7.xyz = i.TEXCOORD7;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0, r7 = 0;
					r0.xy = v1.xy;
					r0.z = _TextureIndex.x;
					r0.xyzw = _TextureArray.Sample(sampler_TextureArray, r0.xyz).xyzw;
					r1.xyz = r0.xyz * _Color.xyz;
					r2.xyzw = _MetallicGlossMap.Sample(sampler_MetallicGlossMap, v1.zw).xyzw;
					o1.w = -_Glossiness.x + 1.0;
					r3.xyzw = _BumpMap.Sample(sampler_BumpMap, v2.xy).xyzw;
					r3.x = r3.w * r3.x;
					r2.yz = r3.xy * (float2)2.0 + (float2)-1.0;
					r3.xy = r2.yz * _BumpScale.xx;
					r0.w = dot(r3.xy, r3.xy);
					r0.w = min(r0.w, 1.0);
					r0.w = -r0.w + 1.0;
					r3.z = sqrt(r0.w);
					r4.xyzw = _OcclusionMap.Sample(sampler_OcclusionMap, v2.zw).xyzw;
					r0.w = r4.y + -1.0;
					r4.w = _OcclusionStrength.x * r0.w + 1.0;
					r5.x = dot(v3.xyz, r3.xyz);
					r5.y = dot(v4.xyz, r3.xyz);
					r5.z = dot(v5.xyz, r3.xyz);
					r0.w = dot(r5.xyz, r5.xyz);
					r0.w = rsqrt(r0.w);
					r3.xyz = r0.www * r5.xyz;
					r0.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r0.w) != 0u)
					{
						r0.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r2.yzw = v4.www * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r2.yzw = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v3.www + r2.yzw;
						r2.yzw = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v5.www + r2.yzw;
						r2.yzw = r2.yzw + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r5.y = v3.w;
						r5.z = v4.w;
						r5.w = v5.w;
						r2.yzw = (asuint(r0.www) != 0u) ? r2.yzw : r5.yzw;
						r2.yzw = r2.yzw + -unity_ProbeVolumeMin.xyz;
						r5.yzw = r2.yzw * unity_ProbeVolumeSizeInv.xyz;
						r0.w = r5.y * 0.25;
						r1.w = unity_ProbeVolumeParams.z * 0.5;
						r2.y = -unity_ProbeVolumeParams.z * 0.5 + 0.25;
						r0.w = max(r0.w, r1.w);
						r5.x = min(r2.y, r0.w);
						r6.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r5.xzw).xyzw;
						r2.yzw = r5.xzw + float3(0.25, 0, 0);
						r7.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.yzw).xyzw;
						r2.yzw = r5.xzw + float3(0.5, 0, 0);
						r5.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.yzw).xyzw;
						r3.w = 1.0;
						r6.x = dot(r6.xyzw, r3.xyzw);
						r6.y = dot(r7.xyzw, r3.xyzw);
						r6.z = dot(r5.xyzw, r3.xyzw);
					}
					else
					{
						r3.w = 1.0;
						r6.x = dot(unity_SHAr.xyzw, r3.xyzw);
						r6.y = dot(unity_SHAg.xyzw, r3.xyzw);
						r6.z = dot(unity_SHAb.xyzw, r3.xyzw);
					}
					r2.yzw = r6.xyz + v7.xyz;
					r2.yzw = max(r2.yzw, (float3)0);
					r2.yzw = r4.www * r2.yzw;
					r0.xyz = r0.xyz * _Color.xyz + (float3)-0.04;
					o1.xyz = r2.xxx * r0.xyz + (float3)0.04;
					r0.x = -r2.x * 0.96 + 0.96;
					r4.xyz = r0.xxx * r1.xyz;
					r0.xyz = r2.yzw * r4.xyz;
					o2.xyz = r3.xyz * (float3)0.5 + (float3)0.5;
					o3.xyz = exp2(-r0.xyz);
					o0.xyzw = r4.xyzw;
					o2.w = 1.0;
					o3.w = 1.0;
			}
			#elif defined(LIGHTPROBE_SH) && defined(_METALLICGLOSSMAP) && defined(_SPECGLOSSMAP)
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
					v3.xyz = i.TEXCOORD2;
					v4.xyz = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD5;
					v6.xyz = i.TEXCOORD6;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0, r7 = 0;
					r0.xy = v1.xy;
					r0.z = _TextureIndex.x;
					r0.xyzw = _TextureArray.Sample(sampler_TextureArray, r0.xyz).xyzw;
					r1.xyz = r0.xyz * _Color.xyz;
					r2.xyzw = _MetallicGlossMap.Sample(sampler_MetallicGlossMap, v2.xy).xyzw;
					r3.xyzw = _SpecGlossMap.Sample(sampler_SpecGlossMap, v1.zw).xyzw;
					o1.w = -r3.x + 1.0;
					r3.xyzw = _OcclusionMap.Sample(sampler_OcclusionMap, v2.zw).xyzw;
					r0.w = r3.y + -1.0;
					r3.w = _OcclusionStrength.x * r0.w + 1.0;
					r0.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r0.w) != 0u)
					{
						r0.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r2.yzw = v4.yyy * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r2.yzw = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v4.xxx + r2.yzw;
						r2.yzw = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v4.zzz + r2.yzw;
						r2.yzw = r2.yzw + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r2.yzw = (asuint(r0.www) != 0u) ? r2.yzw : v4.xyz;
						r2.yzw = r2.yzw + -unity_ProbeVolumeMin.xyz;
						r4.yzw = r2.yzw * unity_ProbeVolumeSizeInv.xyz;
						r0.w = r4.y * 0.25;
						r1.w = unity_ProbeVolumeParams.z * 0.5;
						r2.y = -unity_ProbeVolumeParams.z * 0.5 + 0.25;
						r0.w = max(r0.w, r1.w);
						r4.x = min(r2.y, r0.w);
						r5.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r4.xzw).xyzw;
						r2.yzw = r4.xzw + float3(0.25, 0, 0);
						r6.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.yzw).xyzw;
						r2.yzw = r4.xzw + float3(0.5, 0, 0);
						r4.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.yzw).xyzw;
						r7.xyz = v3.xyz;
						r7.w = 1.0;
						r5.x = dot(r5.xyzw, r7.xyzw);
						r5.y = dot(r6.xyzw, r7.xyzw);
						r5.z = dot(r4.xyzw, r7.xyzw);
					}
					else
					{
						r4.xyz = v3.xyz;
						r4.w = 1.0;
						r5.x = dot(unity_SHAr.xyzw, r4.xyzw);
						r5.y = dot(unity_SHAg.xyzw, r4.xyzw);
						r5.z = dot(unity_SHAb.xyzw, r4.xyzw);
					}
					r2.yzw = r5.xyz + v6.xyz;
					r2.yzw = max(r2.yzw, (float3)0);
					r2.yzw = r3.www * r2.yzw;
					r0.xyz = r0.xyz * _Color.xyz + (float3)-0.04;
					o1.xyz = r2.xxx * r0.xyz + (float3)0.04;
					r0.x = -r2.x * 0.96 + 0.96;
					r3.xyz = r0.xxx * r1.xyz;
					r0.xyz = r2.yzw * r3.xyz;
					o3.xyz = exp2(-r0.xyz);
					o0.xyzw = r3.xyzw;
					o2.xyz = v3.xyz * (float3)0.5 + (float3)0.5;
					o2.w = 1.0;
					o3.w = 1.0;
			}
			#elif defined(LIGHTPROBE_SH) && defined(_NORMALMAP) && defined(_SPECGLOSSMAP)
			void frag(v2f i, out float4 o0 : SV_Target0, out float4 o1 : SV_Target1, out float4 o2 : SV_Target2, out float4 o3 : SV_Target3)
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
					v1.xyzw = i.TEXCOORD0;
					v2.xyzw = i.TEXCOORD1;
					v3.xyzw = i.TEXCOORD2;
					v4.xyzw = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD4;
					v6.xyzw = i.TEXCOORD6;
					v7.xyz = i.TEXCOORD7;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0;
					r0.xy = v1.xy;
					r0.z = _TextureIndex.x;
					r0.xyzw = _TextureArray.Sample(sampler_TextureArray, r0.xyz).xyzw;
					r1.xyz = r0.xyz * _Color.xyz;
					r2.xyzw = _SpecGlossMap.Sample(sampler_SpecGlossMap, v1.zw).xyzw;
					o1.w = -r2.x + 1.0;
					r2.xyzw = _BumpMap.Sample(sampler_BumpMap, v2.xy).xyzw;
					r2.x = r2.w * r2.x;
					r2.xy = r2.xy * (float2)2.0 + (float2)-1.0;
					r2.xy = r2.xy * _BumpScale.xx;
					r0.w = dot(r2.xy, r2.xy);
					r0.w = min(r0.w, 1.0);
					r0.w = -r0.w + 1.0;
					r2.z = sqrt(r0.w);
					r3.xyzw = _OcclusionMap.Sample(sampler_OcclusionMap, v2.zw).xyzw;
					r0.w = r3.y + -1.0;
					r3.w = _OcclusionStrength.x * r0.w + 1.0;
					r4.x = dot(v3.xyz, r2.xyz);
					r4.y = dot(v4.xyz, r2.xyz);
					r4.z = dot(v5.xyz, r2.xyz);
					r0.w = dot(r4.xyz, r4.xyz);
					r0.w = rsqrt(r0.w);
					r2.xyz = r0.www * r4.xyz;
					r0.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r0.w) != 0u)
					{
						r0.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r4.xyz = v4.www * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r4.xyz = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v3.www + r4.xyz;
						r4.xyz = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v5.www + r4.xyz;
						r4.xyz = r4.xyz + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r5.y = v3.w;
						r5.z = v4.w;
						r5.w = v5.w;
						r4.xyz = (asuint(r0.www) != 0u) ? r4.xyz : r5.yzw;
						r4.xyz = r4.xyz + -unity_ProbeVolumeMin.xyz;
						r4.yzw = r4.xyz * unity_ProbeVolumeSizeInv.xyz;
						r0.w = r4.y * 0.25;
						r1.w = unity_ProbeVolumeParams.z * 0.5;
						r4.y = -unity_ProbeVolumeParams.z * 0.5 + 0.25;
						r0.w = max(r0.w, r1.w);
						r4.x = min(r4.y, r0.w);
						r5.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r4.xzw).xyzw;
						r6.xyz = r4.xzw + float3(0.25, 0, 0);
						r6.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r6.xyz).xyzw;
						r4.xyz = r4.xzw + float3(0.5, 0, 0);
						r4.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r4.xyz).xyzw;
						r2.w = 1.0;
						r5.x = dot(r5.xyzw, r2.xyzw);
						r5.y = dot(r6.xyzw, r2.xyzw);
						r5.z = dot(r4.xyzw, r2.xyzw);
					}
					else
					{
						r2.w = 1.0;
						r5.x = dot(unity_SHAr.xyzw, r2.xyzw);
						r5.y = dot(unity_SHAg.xyzw, r2.xyzw);
						r5.z = dot(unity_SHAb.xyzw, r2.xyzw);
					}
					r4.xyz = r5.xyz + v7.xyz;
					r4.xyz = max(r4.xyz, (float3)0);
					r4.xyz = r3.www * r4.xyz;
					r0.xyz = r0.xyz * _Color.xyz + (float3)-0.04;
					o1.xyz = _Metallic.xxx * r0.xyz + (float3)0.04;
					r0.x = -_Metallic.x * 0.96 + 0.96;
					r3.xyz = r0.xxx * r1.xyz;
					r0.xyz = r4.xyz * r3.xyz;
					o2.xyz = r2.xyz * (float3)0.5 + (float3)0.5;
					o3.xyz = exp2(-r0.xyz);
					o0.xyzw = r3.xyzw;
					o2.w = 1.0;
					o3.w = 1.0;
			}
			#elif defined(UNITY_HDR_ON) && defined(_ALPHATEST_ON) && defined(_EMISSION)
			void frag(v2f i, out float4 o0 : SV_Target0, out float4 o1 : SV_Target1, out float4 o2 : SV_Target2, out float4 o3 : SV_Target3)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					float4 v2 = 0;
					float4 v3 = 0;
					float4 v4 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xyzw = i.TEXCOORD0;
					v2.xyz = i.TEXCOORD1;
					v3.xyz = i.TEXCOORD2;
					v4.xyzw = i.TEXCOORD4;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0;
					r0.xy = v1.xy;
					r0.z = _TextureIndex.x;
					r0.xyzw = _TextureArray.Sample(sampler_TextureArray, r0.xyz).xyzw;
					r1.x = r0.w + -_Cutoff.x;
					r1.x = asfloat((uint)((r1.x) < (0)) * 0xffffffffu);
					if (asuint(r1.x) != 0u) discard;
					r1.xyzw = _OcclusionMap.Sample(sampler_OcclusionMap, v1.zw).xyzw;
					r1.x = r1.y + -1.0;
					o0.w = _OcclusionStrength.x * r1.x + 1.0;
					r0.xyz = r0.xyz * _Color.xyz;
					r1.xyz = r0.www * r0.xyz;
					r2.xyz = r0.xyz * r0.www + (float3)-0.04;
					o3.xyz = r0.xyz * _EmissionColor.xyz;
					o1.xyz = _Metallic.xxx * r2.xyz + (float3)0.04;
					r0.x = -_Metallic.x * 0.96 + 0.96;
					o0.xyz = r0.xxx * r1.xyz;
					o1.w = -_Glossiness.x + 1.0;
					o2.xyz = v2.xyz * (float3)0.5 + (float3)0.5;
					o2.w = 1.0;
					o3.w = 1.0;
			}
			#elif defined(UNITY_HDR_ON) && defined(_ALPHATEST_ON) && defined(_METALLICGLOSSMAP)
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
					v2.xy = i.TEXCOORD1;
					v3.xyz = i.TEXCOORD2;
					v4.xyz = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD5;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0;
					r0.xy = v1.xy;
					r0.z = _TextureIndex.x;
					r0.xyzw = _TextureArray.Sample(sampler_TextureArray, r0.xyz).xyzw;
					r0.w = r0.w + -_Cutoff.x;
					r0.w = asfloat((uint)((r0.w) < (0)) * 0xffffffffu);
					if (asuint(r0.w) != 0u) discard;
					r1.xyzw = _OcclusionMap.Sample(sampler_OcclusionMap, v2.xy).xyzw;
					r0.w = r1.y + -1.0;
					o0.w = _OcclusionStrength.x * r0.w + 1.0;
					r1.xyz = r0.xyz * _Color.xyz;
					r0.xyz = r0.xyz * _Color.xyz + (float3)-0.04;
					r2.xyzw = _MetallicGlossMap.Sample(sampler_MetallicGlossMap, v1.zw).xyzw;
					r0.w = -r2.x * 0.96 + 0.96;
					o1.xyz = r2.xxx * r0.xyz + (float3)0.04;
					o0.xyz = r0.www * r1.xyz;
					o1.w = -_Glossiness.x + 1.0;
					o2.xyz = v3.xyz * (float3)0.5 + (float3)0.5;
					o2.w = 1.0;
					o3.xyzw = float4(0, 0, 0, 1.0);
			}
			#elif defined(UNITY_HDR_ON) && defined(_ALPHATEST_ON) && defined(_NORMALMAP)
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
					v2.xy = i.TEXCOORD1;
					v3.xyzw = i.TEXCOORD2;
					v4.xyzw = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD4;
					v6.xyzw = i.TEXCOORD6;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0;
					r0.xy = v1.xy;
					r0.z = _TextureIndex.x;
					r0.xyzw = _TextureArray.Sample(sampler_TextureArray, r0.xyz).xyzw;
					r0.w = r0.w + -_Cutoff.x;
					r0.w = asfloat((uint)((r0.w) < (0)) * 0xffffffffu);
					if (asuint(r0.w) != 0u) discard;
					r1.xyz = r0.xyz * _Color.xyz;
					r0.xyz = r0.xyz * _Color.xyz + (float3)-0.04;
					o1.xyz = _Metallic.xxx * r0.xyz + (float3)0.04;
					r0.x = -_Metallic.x * 0.96 + 0.96;
					o0.xyz = r0.xxx * r1.xyz;
					r0.xyzw = _OcclusionMap.Sample(sampler_OcclusionMap, v2.xy).xyzw;
					r0.x = r0.y + -1.0;
					o0.w = _OcclusionStrength.x * r0.x + 1.0;
					o1.w = -_Glossiness.x + 1.0;
					r0.xyzw = _BumpMap.Sample(sampler_BumpMap, v1.zw).xyzw;
					r0.x = r0.w * r0.x;
					r0.xy = r0.xy * (float2)2.0 + (float2)-1.0;
					r0.xy = r0.xy * _BumpScale.xx;
					r0.w = dot(r0.xy, r0.xy);
					r0.w = min(r0.w, 1.0);
					r0.w = -r0.w + 1.0;
					r0.z = sqrt(r0.w);
					r1.x = dot(v3.xyz, r0.xyz);
					r1.y = dot(v4.xyz, r0.xyz);
					r1.z = dot(v5.xyz, r0.xyz);
					r0.x = dot(r1.xyz, r1.xyz);
					r0.x = rsqrt(r0.x);
					r0.xyz = r0.xxx * r1.xyz;
					o2.xyz = r0.xyz * (float3)0.5 + (float3)0.5;
					o2.w = 1.0;
					o3.xyzw = float4(0, 0, 0, 1.0);
			}
			#elif defined(UNITY_HDR_ON) && defined(_ALPHATEST_ON) && defined(_SPECGLOSSMAP)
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
					v2.xy = i.TEXCOORD1;
					v3.xyz = i.TEXCOORD2;
					v4.xyz = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD5;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0;
					r0.xy = v1.xy;
					r0.z = _TextureIndex.x;
					r0.xyzw = _TextureArray.Sample(sampler_TextureArray, r0.xyz).xyzw;
					r0.w = r0.w + -_Cutoff.x;
					r0.w = asfloat((uint)((r0.w) < (0)) * 0xffffffffu);
					if (asuint(r0.w) != 0u) discard;
					r1.xyz = r0.xyz * _Color.xyz;
					r0.xyz = r0.xyz * _Color.xyz + (float3)-0.04;
					o1.xyz = _Metallic.xxx * r0.xyz + (float3)0.04;
					r0.x = -_Metallic.x * 0.96 + 0.96;
					o0.xyz = r0.xxx * r1.xyz;
					r0.xyzw = _OcclusionMap.Sample(sampler_OcclusionMap, v2.xy).xyzw;
					r0.x = r0.y + -1.0;
					o0.w = _OcclusionStrength.x * r0.x + 1.0;
					r0.xyzw = _SpecGlossMap.Sample(sampler_SpecGlossMap, v1.zw).xyzw;
					o1.w = -r0.x + 1.0;
					o2.xyz = v3.xyz * (float3)0.5 + (float3)0.5;
					o2.w = 1.0;
					o3.xyzw = float4(0, 0, 0, 1.0);
			}
			#elif defined(UNITY_HDR_ON) && defined(_EMISSION) && defined(_METALLICGLOSSMAP)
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
					v2.xy = i.TEXCOORD1;
					v3.xyz = i.TEXCOORD2;
					v4.xyz = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD5;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0;
					r0.xyzw = _OcclusionMap.Sample(sampler_OcclusionMap, v2.xy).xyzw;
					r0.x = r0.y + -1.0;
					o0.w = _OcclusionStrength.x * r0.x + 1.0;
					r0.xy = v1.xy;
					r0.z = _TextureIndex.x;
					r0.xyzw = _TextureArray.Sample(sampler_TextureArray, r0.xyz).xyzw;
					r0.xyz = r0.xyz * _Color.xyz;
					r1.xyz = r0.www * r0.xyz;
					r2.xyz = r0.xyz * r0.www + (float3)-0.04;
					o3.xyz = r0.xyz * _EmissionColor.xyz;
					r0.xyzw = _MetallicGlossMap.Sample(sampler_MetallicGlossMap, v1.zw).xyzw;
					r0.y = -r0.x * 0.96 + 0.96;
					o1.xyz = r0.xxx * r2.xyz + (float3)0.04;
					o0.xyz = r0.yyy * r1.xyz;
					o1.w = -_Glossiness.x + 1.0;
					o2.xyz = v3.xyz * (float3)0.5 + (float3)0.5;
					o2.w = 1.0;
					o3.w = 1.0;
			}
			#elif defined(UNITY_HDR_ON) && defined(_EMISSION) && defined(_NORMALMAP)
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
					v2.xy = i.TEXCOORD1;
					v3.xyzw = i.TEXCOORD2;
					v4.xyzw = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD4;
					v6.xyzw = i.TEXCOORD6;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0;
					r0.xyzw = _OcclusionMap.Sample(sampler_OcclusionMap, v2.xy).xyzw;
					r0.x = r0.y + -1.0;
					o0.w = _OcclusionStrength.x * r0.x + 1.0;
					r0.x = -_Metallic.x * 0.96 + 0.96;
					r1.xy = v1.xy;
					r1.z = _TextureIndex.x;
					r1.xyzw = _TextureArray.Sample(sampler_TextureArray, r1.xyz).xyzw;
					r0.yzw = r1.xyz * _Color.xyz;
					r1.xyz = r1.www * r0.yzw;
					r2.xyz = r0.yzw * r1.www + (float3)-0.04;
					o3.xyz = r0.yzw * _EmissionColor.xyz;
					o1.xyz = _Metallic.xxx * r2.xyz + (float3)0.04;
					o0.xyz = r0.xxx * r1.xyz;
					o1.w = -_Glossiness.x + 1.0;
					r0.xyzw = _BumpMap.Sample(sampler_BumpMap, v1.zw).xyzw;
					r0.x = r0.w * r0.x;
					r0.xy = r0.xy * (float2)2.0 + (float2)-1.0;
					r0.xy = r0.xy * _BumpScale.xx;
					r0.w = dot(r0.xy, r0.xy);
					r0.w = min(r0.w, 1.0);
					r0.w = -r0.w + 1.0;
					r0.z = sqrt(r0.w);
					r1.x = dot(v3.xyz, r0.xyz);
					r1.y = dot(v4.xyz, r0.xyz);
					r1.z = dot(v5.xyz, r0.xyz);
					r0.x = dot(r1.xyz, r1.xyz);
					r0.x = rsqrt(r0.x);
					r0.xyz = r0.xxx * r1.xyz;
					o2.xyz = r0.xyz * (float3)0.5 + (float3)0.5;
					o2.w = 1.0;
					o3.w = 1.0;
			}
			#elif defined(UNITY_HDR_ON) && defined(_EMISSION) && defined(_SPECGLOSSMAP)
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
					v2.xy = i.TEXCOORD1;
					v3.xyz = i.TEXCOORD2;
					v4.xyz = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD5;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0;
					r0.xyzw = _OcclusionMap.Sample(sampler_OcclusionMap, v2.xy).xyzw;
					r0.x = r0.y + -1.0;
					o0.w = _OcclusionStrength.x * r0.x + 1.0;
					r0.x = -_Metallic.x * 0.96 + 0.96;
					r1.xy = v1.xy;
					r1.z = _TextureIndex.x;
					r1.xyzw = _TextureArray.Sample(sampler_TextureArray, r1.xyz).xyzw;
					r0.yzw = r1.xyz * _Color.xyz;
					r1.xyz = r1.www * r0.yzw;
					r2.xyz = r0.yzw * r1.www + (float3)-0.04;
					o3.xyz = r0.yzw * _EmissionColor.xyz;
					o1.xyz = _Metallic.xxx * r2.xyz + (float3)0.04;
					o0.xyz = r0.xxx * r1.xyz;
					r0.xyzw = _SpecGlossMap.Sample(sampler_SpecGlossMap, v1.zw).xyzw;
					o1.w = -r0.x + 1.0;
					o2.xyz = v3.xyz * (float3)0.5 + (float3)0.5;
					o2.w = 1.0;
					o3.w = 1.0;
			}
			#elif defined(UNITY_HDR_ON) && defined(_METALLICGLOSSMAP) && defined(_NORMALMAP)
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
					v5.xyzw = i.TEXCOORD4;
					v6.xyzw = i.TEXCOORD6;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0;
					r0.xyzw = _OcclusionMap.Sample(sampler_OcclusionMap, v2.zw).xyzw;
					r0.x = r0.y + -1.0;
					o0.w = _OcclusionStrength.x * r0.x + 1.0;
					r0.xy = v1.xy;
					r0.z = _TextureIndex.x;
					r0.xyzw = _TextureArray.Sample(sampler_TextureArray, r0.xyz).xyzw;
					r1.xyz = r0.xyz * _Color.xyz;
					r0.xyz = r0.xyz * _Color.xyz + (float3)-0.04;
					r2.xyzw = _MetallicGlossMap.Sample(sampler_MetallicGlossMap, v1.zw).xyzw;
					r0.w = -r2.x * 0.96 + 0.96;
					o1.xyz = r2.xxx * r0.xyz + (float3)0.04;
					o0.xyz = r0.www * r1.xyz;
					o1.w = -_Glossiness.x + 1.0;
					r0.xyzw = _BumpMap.Sample(sampler_BumpMap, v2.xy).xyzw;
					r0.x = r0.w * r0.x;
					r0.xy = r0.xy * (float2)2.0 + (float2)-1.0;
					r0.xy = r0.xy * _BumpScale.xx;
					r0.w = dot(r0.xy, r0.xy);
					r0.w = min(r0.w, 1.0);
					r0.w = -r0.w + 1.0;
					r0.z = sqrt(r0.w);
					r1.x = dot(v3.xyz, r0.xyz);
					r1.y = dot(v4.xyz, r0.xyz);
					r1.z = dot(v5.xyz, r0.xyz);
					r0.x = dot(r1.xyz, r1.xyz);
					r0.x = rsqrt(r0.x);
					r0.xyz = r0.xxx * r1.xyz;
					o2.xyz = r0.xyz * (float3)0.5 + (float3)0.5;
					o2.w = 1.0;
					o3.xyzw = float4(0, 0, 0, 1.0);
			}
			#elif defined(UNITY_HDR_ON) && defined(_METALLICGLOSSMAP) && defined(_SPECGLOSSMAP)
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
					v3.xyz = i.TEXCOORD2;
					v4.xyz = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD5;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0;
					r0.xyzw = _OcclusionMap.Sample(sampler_OcclusionMap, v2.zw).xyzw;
					r0.x = r0.y + -1.0;
					o0.w = _OcclusionStrength.x * r0.x + 1.0;
					r0.xy = v1.xy;
					r0.z = _TextureIndex.x;
					r0.xyzw = _TextureArray.Sample(sampler_TextureArray, r0.xyz).xyzw;
					r1.xyz = r0.xyz * _Color.xyz;
					r0.xyz = r0.xyz * _Color.xyz + (float3)-0.04;
					r2.xyzw = _MetallicGlossMap.Sample(sampler_MetallicGlossMap, v2.xy).xyzw;
					r0.w = -r2.x * 0.96 + 0.96;
					o1.xyz = r2.xxx * r0.xyz + (float3)0.04;
					o0.xyz = r0.www * r1.xyz;
					r0.xyzw = _SpecGlossMap.Sample(sampler_SpecGlossMap, v1.zw).xyzw;
					o1.w = -r0.x + 1.0;
					o2.xyz = v3.xyz * (float3)0.5 + (float3)0.5;
					o2.w = 1.0;
					o3.xyzw = float4(0, 0, 0, 1.0);
			}
			#elif defined(UNITY_HDR_ON) && defined(_NORMALMAP) && defined(_SPECGLOSSMAP)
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
					v5.xyzw = i.TEXCOORD4;
					v6.xyzw = i.TEXCOORD6;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0;
					r0.xyzw = _OcclusionMap.Sample(sampler_OcclusionMap, v2.zw).xyzw;
					r0.x = r0.y + -1.0;
					o0.w = _OcclusionStrength.x * r0.x + 1.0;
					r0.xy = v1.xy;
					r0.z = _TextureIndex.x;
					r0.xyzw = _TextureArray.Sample(sampler_TextureArray, r0.xyz).xyzw;
					r1.xyz = r0.xyz * _Color.xyz;
					r0.xyz = r0.xyz * _Color.xyz + (float3)-0.04;
					o1.xyz = _Metallic.xxx * r0.xyz + (float3)0.04;
					r0.x = -_Metallic.x * 0.96 + 0.96;
					o0.xyz = r0.xxx * r1.xyz;
					r0.xyzw = _SpecGlossMap.Sample(sampler_SpecGlossMap, v1.zw).xyzw;
					o1.w = -r0.x + 1.0;
					r0.xyzw = _BumpMap.Sample(sampler_BumpMap, v2.xy).xyzw;
					r0.x = r0.w * r0.x;
					r0.xy = r0.xy * (float2)2.0 + (float2)-1.0;
					r0.xy = r0.xy * _BumpScale.xx;
					r0.w = dot(r0.xy, r0.xy);
					r0.w = min(r0.w, 1.0);
					r0.w = -r0.w + 1.0;
					r0.z = sqrt(r0.w);
					r1.x = dot(v3.xyz, r0.xyz);
					r1.y = dot(v4.xyz, r0.xyz);
					r1.z = dot(v5.xyz, r0.xyz);
					r0.x = dot(r1.xyz, r1.xyz);
					r0.x = rsqrt(r0.x);
					r0.xyz = r0.xxx * r1.xyz;
					o2.xyz = r0.xyz * (float3)0.5 + (float3)0.5;
					o2.w = 1.0;
					o3.xyzw = float4(0, 0, 0, 1.0);
			}
			#elif defined(_ALPHATEST_ON) && defined(_EMISSION) && defined(_METALLICGLOSSMAP)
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
					v2.xy = i.TEXCOORD1;
					v3.xyz = i.TEXCOORD2;
					v4.xyz = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD5;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0;
					r0.xy = v1.xy;
					r0.z = _TextureIndex.x;
					r0.xyzw = _TextureArray.Sample(sampler_TextureArray, r0.xyz).xyzw;
					r1.x = r0.w + -_Cutoff.x;
					r1.x = asfloat((uint)((r1.x) < (0)) * 0xffffffffu);
					if (asuint(r1.x) != 0u) discard;
					r1.xyzw = _OcclusionMap.Sample(sampler_OcclusionMap, v2.xy).xyzw;
					r1.x = r1.y + -1.0;
					o0.w = _OcclusionStrength.x * r1.x + 1.0;
					r0.xyz = r0.xyz * _Color.xyz;
					r1.xyz = r0.www * r0.xyz;
					r2.xyz = r0.xyz * r0.www + (float3)-0.04;
					r0.xyz = r0.xyz * _EmissionColor.xyz;
					o3.xyz = exp2(-r0.xyz);
					r0.xyzw = _MetallicGlossMap.Sample(sampler_MetallicGlossMap, v1.zw).xyzw;
					r0.y = -r0.x * 0.96 + 0.96;
					o1.xyz = r0.xxx * r2.xyz + (float3)0.04;
					o0.xyz = r0.yyy * r1.xyz;
					o1.w = -_Glossiness.x + 1.0;
					o2.xyz = v3.xyz * (float3)0.5 + (float3)0.5;
					o2.w = 1.0;
					o3.w = 1.0;
			}
			#elif defined(_ALPHATEST_ON) && defined(_EMISSION) && defined(_NORMALMAP)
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
					v2.xy = i.TEXCOORD1;
					v3.xyzw = i.TEXCOORD2;
					v4.xyzw = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD4;
					v6.xyzw = i.TEXCOORD6;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0;
					r0.xy = v1.xy;
					r0.z = _TextureIndex.x;
					r0.xyzw = _TextureArray.Sample(sampler_TextureArray, r0.xyz).xyzw;
					r1.x = r0.w + -_Cutoff.x;
					r1.x = asfloat((uint)((r1.x) < (0)) * 0xffffffffu);
					if (asuint(r1.x) != 0u) discard;
					r1.xyzw = _OcclusionMap.Sample(sampler_OcclusionMap, v2.xy).xyzw;
					r1.x = r1.y + -1.0;
					o0.w = _OcclusionStrength.x * r1.x + 1.0;
					r0.xyz = r0.xyz * _Color.xyz;
					r1.xyz = r0.www * r0.xyz;
					r2.xyz = r0.xyz * r0.www + (float3)-0.04;
					r0.xyz = r0.xyz * _EmissionColor.xyz;
					o3.xyz = exp2(-r0.xyz);
					o1.xyz = _Metallic.xxx * r2.xyz + (float3)0.04;
					r0.x = -_Metallic.x * 0.96 + 0.96;
					o0.xyz = r0.xxx * r1.xyz;
					o1.w = -_Glossiness.x + 1.0;
					r0.xyzw = _BumpMap.Sample(sampler_BumpMap, v1.zw).xyzw;
					r0.x = r0.w * r0.x;
					r0.xy = r0.xy * (float2)2.0 + (float2)-1.0;
					r0.xy = r0.xy * _BumpScale.xx;
					r0.w = dot(r0.xy, r0.xy);
					r0.w = min(r0.w, 1.0);
					r0.w = -r0.w + 1.0;
					r0.z = sqrt(r0.w);
					r1.x = dot(v3.xyz, r0.xyz);
					r1.y = dot(v4.xyz, r0.xyz);
					r1.z = dot(v5.xyz, r0.xyz);
					r0.x = dot(r1.xyz, r1.xyz);
					r0.x = rsqrt(r0.x);
					r0.xyz = r0.xxx * r1.xyz;
					o2.xyz = r0.xyz * (float3)0.5 + (float3)0.5;
					o2.w = 1.0;
					o3.w = 1.0;
			}
			#elif defined(_ALPHATEST_ON) && defined(_EMISSION) && defined(_SPECGLOSSMAP)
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
					v2.xy = i.TEXCOORD1;
					v3.xyz = i.TEXCOORD2;
					v4.xyz = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD5;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0;
					r0.xy = v1.xy;
					r0.z = _TextureIndex.x;
					r0.xyzw = _TextureArray.Sample(sampler_TextureArray, r0.xyz).xyzw;
					r1.x = r0.w + -_Cutoff.x;
					r1.x = asfloat((uint)((r1.x) < (0)) * 0xffffffffu);
					if (asuint(r1.x) != 0u) discard;
					r1.xyzw = _OcclusionMap.Sample(sampler_OcclusionMap, v2.xy).xyzw;
					r1.x = r1.y + -1.0;
					o0.w = _OcclusionStrength.x * r1.x + 1.0;
					r0.xyz = r0.xyz * _Color.xyz;
					r1.xyz = r0.www * r0.xyz;
					r2.xyz = r0.xyz * r0.www + (float3)-0.04;
					r0.xyz = r0.xyz * _EmissionColor.xyz;
					o3.xyz = exp2(-r0.xyz);
					o1.xyz = _Metallic.xxx * r2.xyz + (float3)0.04;
					r0.x = -_Metallic.x * 0.96 + 0.96;
					o0.xyz = r0.xxx * r1.xyz;
					r0.xyzw = _SpecGlossMap.Sample(sampler_SpecGlossMap, v1.zw).xyzw;
					o1.w = -r0.x + 1.0;
					o2.xyz = v3.xyz * (float3)0.5 + (float3)0.5;
					o2.w = 1.0;
					o3.w = 1.0;
			}
			#elif defined(_ALPHATEST_ON) && defined(_METALLICGLOSSMAP) && defined(_NORMALMAP)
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
					v5.xyzw = i.TEXCOORD4;
					v6.xyzw = i.TEXCOORD6;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0;
					r0.xy = v1.xy;
					r0.z = _TextureIndex.x;
					r0.xyzw = _TextureArray.Sample(sampler_TextureArray, r0.xyz).xyzw;
					r0.w = r0.w + -_Cutoff.x;
					r0.w = asfloat((uint)((r0.w) < (0)) * 0xffffffffu);
					if (asuint(r0.w) != 0u) discard;
					r1.xyzw = _OcclusionMap.Sample(sampler_OcclusionMap, v2.zw).xyzw;
					r0.w = r1.y + -1.0;
					o0.w = _OcclusionStrength.x * r0.w + 1.0;
					r1.xyz = r0.xyz * _Color.xyz;
					r0.xyz = r0.xyz * _Color.xyz + (float3)-0.04;
					r2.xyzw = _MetallicGlossMap.Sample(sampler_MetallicGlossMap, v1.zw).xyzw;
					r0.w = -r2.x * 0.96 + 0.96;
					o1.xyz = r2.xxx * r0.xyz + (float3)0.04;
					o0.xyz = r0.www * r1.xyz;
					o1.w = -_Glossiness.x + 1.0;
					r0.xyzw = _BumpMap.Sample(sampler_BumpMap, v2.xy).xyzw;
					r0.x = r0.w * r0.x;
					r0.xy = r0.xy * (float2)2.0 + (float2)-1.0;
					r0.xy = r0.xy * _BumpScale.xx;
					r0.w = dot(r0.xy, r0.xy);
					r0.w = min(r0.w, 1.0);
					r0.w = -r0.w + 1.0;
					r0.z = sqrt(r0.w);
					r1.x = dot(v3.xyz, r0.xyz);
					r1.y = dot(v4.xyz, r0.xyz);
					r1.z = dot(v5.xyz, r0.xyz);
					r0.x = dot(r1.xyz, r1.xyz);
					r0.x = rsqrt(r0.x);
					r0.xyz = r0.xxx * r1.xyz;
					o2.xyz = r0.xyz * (float3)0.5 + (float3)0.5;
					o2.w = 1.0;
					o3.xyzw = (float4)1.0;
			}
			#elif defined(_ALPHATEST_ON) && defined(_METALLICGLOSSMAP) && defined(_SPECGLOSSMAP)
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
					v3.xyz = i.TEXCOORD2;
					v4.xyz = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD5;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0;
					r0.xy = v1.xy;
					r0.z = _TextureIndex.x;
					r0.xyzw = _TextureArray.Sample(sampler_TextureArray, r0.xyz).xyzw;
					r0.w = r0.w + -_Cutoff.x;
					r0.w = asfloat((uint)((r0.w) < (0)) * 0xffffffffu);
					if (asuint(r0.w) != 0u) discard;
					r1.xyzw = _OcclusionMap.Sample(sampler_OcclusionMap, v2.zw).xyzw;
					r0.w = r1.y + -1.0;
					o0.w = _OcclusionStrength.x * r0.w + 1.0;
					r1.xyz = r0.xyz * _Color.xyz;
					r0.xyz = r0.xyz * _Color.xyz + (float3)-0.04;
					r2.xyzw = _MetallicGlossMap.Sample(sampler_MetallicGlossMap, v2.xy).xyzw;
					r0.w = -r2.x * 0.96 + 0.96;
					o1.xyz = r2.xxx * r0.xyz + (float3)0.04;
					o0.xyz = r0.www * r1.xyz;
					r0.xyzw = _SpecGlossMap.Sample(sampler_SpecGlossMap, v1.zw).xyzw;
					o1.w = -r0.x + 1.0;
					o2.xyz = v3.xyz * (float3)0.5 + (float3)0.5;
					o2.w = 1.0;
					o3.xyzw = (float4)1.0;
			}
			#elif defined(_ALPHATEST_ON) && defined(_NORMALMAP) && defined(_SPECGLOSSMAP)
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
					v5.xyzw = i.TEXCOORD4;
					v6.xyzw = i.TEXCOORD6;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0;
					r0.xy = v1.xy;
					r0.z = _TextureIndex.x;
					r0.xyzw = _TextureArray.Sample(sampler_TextureArray, r0.xyz).xyzw;
					r0.w = r0.w + -_Cutoff.x;
					r0.w = asfloat((uint)((r0.w) < (0)) * 0xffffffffu);
					if (asuint(r0.w) != 0u) discard;
					r1.xyz = r0.xyz * _Color.xyz;
					r0.xyz = r0.xyz * _Color.xyz + (float3)-0.04;
					o1.xyz = _Metallic.xxx * r0.xyz + (float3)0.04;
					r0.x = -_Metallic.x * 0.96 + 0.96;
					o0.xyz = r0.xxx * r1.xyz;
					r0.xyzw = _OcclusionMap.Sample(sampler_OcclusionMap, v2.zw).xyzw;
					r0.x = r0.y + -1.0;
					o0.w = _OcclusionStrength.x * r0.x + 1.0;
					r0.xyzw = _SpecGlossMap.Sample(sampler_SpecGlossMap, v1.zw).xyzw;
					o1.w = -r0.x + 1.0;
					r0.xyzw = _BumpMap.Sample(sampler_BumpMap, v2.xy).xyzw;
					r0.x = r0.w * r0.x;
					r0.xy = r0.xy * (float2)2.0 + (float2)-1.0;
					r0.xy = r0.xy * _BumpScale.xx;
					r0.w = dot(r0.xy, r0.xy);
					r0.w = min(r0.w, 1.0);
					r0.w = -r0.w + 1.0;
					r0.z = sqrt(r0.w);
					r1.x = dot(v3.xyz, r0.xyz);
					r1.y = dot(v4.xyz, r0.xyz);
					r1.z = dot(v5.xyz, r0.xyz);
					r0.x = dot(r1.xyz, r1.xyz);
					r0.x = rsqrt(r0.x);
					r0.xyz = r0.xxx * r1.xyz;
					o2.xyz = r0.xyz * (float3)0.5 + (float3)0.5;
					o2.w = 1.0;
					o3.xyzw = (float4)1.0;
			}
			#elif defined(_EMISSION) && defined(_METALLICGLOSSMAP) && defined(_NORMALMAP)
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
					v5.xyzw = i.TEXCOORD4;
					v6.xyzw = i.TEXCOORD6;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0;
					r0.xyzw = _OcclusionMap.Sample(sampler_OcclusionMap, v2.zw).xyzw;
					r0.x = r0.y + -1.0;
					o0.w = _OcclusionStrength.x * r0.x + 1.0;
					r0.xy = v1.xy;
					r0.z = _TextureIndex.x;
					r0.xyzw = _TextureArray.Sample(sampler_TextureArray, r0.xyz).xyzw;
					r0.xyz = r0.xyz * _Color.xyz;
					r1.xyz = r0.www * r0.xyz;
					r2.xyz = r0.xyz * r0.www + (float3)-0.04;
					r0.xyz = r0.xyz * _EmissionColor.xyz;
					o3.xyz = exp2(-r0.xyz);
					r0.xyzw = _MetallicGlossMap.Sample(sampler_MetallicGlossMap, v1.zw).xyzw;
					r0.y = -r0.x * 0.96 + 0.96;
					o1.xyz = r0.xxx * r2.xyz + (float3)0.04;
					o0.xyz = r0.yyy * r1.xyz;
					o1.w = -_Glossiness.x + 1.0;
					r0.xyzw = _BumpMap.Sample(sampler_BumpMap, v2.xy).xyzw;
					r0.x = r0.w * r0.x;
					r0.xy = r0.xy * (float2)2.0 + (float2)-1.0;
					r0.xy = r0.xy * _BumpScale.xx;
					r0.w = dot(r0.xy, r0.xy);
					r0.w = min(r0.w, 1.0);
					r0.w = -r0.w + 1.0;
					r0.z = sqrt(r0.w);
					r1.x = dot(v3.xyz, r0.xyz);
					r1.y = dot(v4.xyz, r0.xyz);
					r1.z = dot(v5.xyz, r0.xyz);
					r0.x = dot(r1.xyz, r1.xyz);
					r0.x = rsqrt(r0.x);
					r0.xyz = r0.xxx * r1.xyz;
					o2.xyz = r0.xyz * (float3)0.5 + (float3)0.5;
					o2.w = 1.0;
					o3.w = 1.0;
			}
			#elif defined(_EMISSION) && defined(_METALLICGLOSSMAP) && defined(_SPECGLOSSMAP)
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
					v3.xyz = i.TEXCOORD2;
					v4.xyz = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD5;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0;
					r0.xyzw = _OcclusionMap.Sample(sampler_OcclusionMap, v2.zw).xyzw;
					r0.x = r0.y + -1.0;
					o0.w = _OcclusionStrength.x * r0.x + 1.0;
					r0.xy = v1.xy;
					r0.z = _TextureIndex.x;
					r0.xyzw = _TextureArray.Sample(sampler_TextureArray, r0.xyz).xyzw;
					r0.xyz = r0.xyz * _Color.xyz;
					r1.xyz = r0.www * r0.xyz;
					r2.xyz = r0.xyz * r0.www + (float3)-0.04;
					r0.xyz = r0.xyz * _EmissionColor.xyz;
					o3.xyz = exp2(-r0.xyz);
					r0.xyzw = _MetallicGlossMap.Sample(sampler_MetallicGlossMap, v2.xy).xyzw;
					r0.y = -r0.x * 0.96 + 0.96;
					o1.xyz = r0.xxx * r2.xyz + (float3)0.04;
					o0.xyz = r0.yyy * r1.xyz;
					r0.xyzw = _SpecGlossMap.Sample(sampler_SpecGlossMap, v1.zw).xyzw;
					o1.w = -r0.x + 1.0;
					o2.xyz = v3.xyz * (float3)0.5 + (float3)0.5;
					o2.w = 1.0;
					o3.w = 1.0;
			}
			#elif defined(_EMISSION) && defined(_NORMALMAP) && defined(_SPECGLOSSMAP)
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
					v5.xyzw = i.TEXCOORD4;
					v6.xyzw = i.TEXCOORD6;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0;
					r0.xyzw = _OcclusionMap.Sample(sampler_OcclusionMap, v2.zw).xyzw;
					r0.x = r0.y + -1.0;
					o0.w = _OcclusionStrength.x * r0.x + 1.0;
					r0.x = -_Metallic.x * 0.96 + 0.96;
					r1.xy = v1.xy;
					r1.z = _TextureIndex.x;
					r1.xyzw = _TextureArray.Sample(sampler_TextureArray, r1.xyz).xyzw;
					r0.yzw = r1.xyz * _Color.xyz;
					r1.xyz = r1.www * r0.yzw;
					r2.xyz = r0.yzw * r1.www + (float3)-0.04;
					r0.yzw = r0.yzw * _EmissionColor.xyz;
					o3.xyz = exp2(-r0.yzw);
					o1.xyz = _Metallic.xxx * r2.xyz + (float3)0.04;
					o0.xyz = r0.xxx * r1.xyz;
					r0.xyzw = _SpecGlossMap.Sample(sampler_SpecGlossMap, v1.zw).xyzw;
					o1.w = -r0.x + 1.0;
					r0.xyzw = _BumpMap.Sample(sampler_BumpMap, v2.xy).xyzw;
					r0.x = r0.w * r0.x;
					r0.xy = r0.xy * (float2)2.0 + (float2)-1.0;
					r0.xy = r0.xy * _BumpScale.xx;
					r0.w = dot(r0.xy, r0.xy);
					r0.w = min(r0.w, 1.0);
					r0.w = -r0.w + 1.0;
					r0.z = sqrt(r0.w);
					r1.x = dot(v3.xyz, r0.xyz);
					r1.y = dot(v4.xyz, r0.xyz);
					r1.z = dot(v5.xyz, r0.xyz);
					r0.x = dot(r1.xyz, r1.xyz);
					r0.x = rsqrt(r0.x);
					r0.xyz = r0.xxx * r1.xyz;
					o2.xyz = r0.xyz * (float3)0.5 + (float3)0.5;
					o2.w = 1.0;
					o3.w = 1.0;
			}
			#elif defined(_METALLICGLOSSMAP) && defined(_NORMALMAP) && defined(_SPECGLOSSMAP)
			void frag(v2f i, out float4 o0 : SV_Target0, out float4 o1 : SV_Target1, out float4 o2 : SV_Target2, out float4 o3 : SV_Target3)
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
					v1.xyzw = i.TEXCOORD0;
					v2.xyzw = i.TEXCOORD1;
					v3.xy = i.TEXCOORD2;
					v4.xyzw = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD4;
					v6.xyzw = i.TEXCOORD5;
					v7.xyzw = i.TEXCOORD7;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0;
					r0.xyzw = _OcclusionMap.Sample(sampler_OcclusionMap, v3.xy).xyzw;
					r0.x = r0.y + -1.0;
					o0.w = _OcclusionStrength.x * r0.x + 1.0;
					r0.xy = v1.xy;
					r0.z = _TextureIndex.x;
					r0.xyzw = _TextureArray.Sample(sampler_TextureArray, r0.xyz).xyzw;
					r1.xyz = r0.xyz * _Color.xyz;
					r0.xyz = r0.xyz * _Color.xyz + (float3)-0.04;
					r2.xyzw = _MetallicGlossMap.Sample(sampler_MetallicGlossMap, v2.xy).xyzw;
					r0.w = -r2.x * 0.96 + 0.96;
					o1.xyz = r2.xxx * r0.xyz + (float3)0.04;
					o0.xyz = r0.www * r1.xyz;
					r0.xyzw = _SpecGlossMap.Sample(sampler_SpecGlossMap, v1.zw).xyzw;
					o1.w = -r0.x + 1.0;
					r0.xyzw = _BumpMap.Sample(sampler_BumpMap, v2.zw).xyzw;
					r0.x = r0.w * r0.x;
					r0.xy = r0.xy * (float2)2.0 + (float2)-1.0;
					r0.xy = r0.xy * _BumpScale.xx;
					r0.w = dot(r0.xy, r0.xy);
					r0.w = min(r0.w, 1.0);
					r0.w = -r0.w + 1.0;
					r0.z = sqrt(r0.w);
					r1.x = dot(v4.xyz, r0.xyz);
					r1.y = dot(v5.xyz, r0.xyz);
					r1.z = dot(v6.xyz, r0.xyz);
					r0.x = dot(r1.xyz, r1.xyz);
					r0.x = rsqrt(r0.x);
					r0.xyz = r0.xxx * r1.xyz;
					o2.xyz = r0.xyz * (float3)0.5 + (float3)0.5;
					o2.w = 1.0;
					o3.xyzw = (float4)1.0;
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
					v1.xyzw = i.TEXCOORD0;
					v2.xyz = i.TEXCOORD1;
					v3.xyz = i.TEXCOORD2;
					v4.xyzw = i.TEXCOORD4;
					v5.xyz = i.TEXCOORD5;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0;
					r0.xy = v1.xy;
					r0.z = _TextureIndex.x;
					r0.xyzw = _TextureArray.Sample(sampler_TextureArray, r0.xyz).xyzw;
					r1.xyz = r0.xyz * _Color.xyz;
					o1.w = -_Glossiness.x + 1.0;
					r2.xyzw = _OcclusionMap.Sample(sampler_OcclusionMap, v1.zw).xyzw;
					r0.w = r2.y + -1.0;
					r2.w = _OcclusionStrength.x * r0.w + 1.0;
					r0.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r0.w) != 0u)
					{
						r0.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r3.xyz = v3.yyy * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r3.xyz = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v3.xxx + r3.xyz;
						r3.xyz = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v3.zzz + r3.xyz;
						r3.xyz = r3.xyz + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r3.xyz = (asuint(r0.www) != 0u) ? r3.xyz : v3.xyz;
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
					r3.xyz = r4.xyz + v5.xyz;
					r3.xyz = max(r3.xyz, (float3)0);
					r3.xyz = r2.www * r3.xyz;
					r0.xyz = r0.xyz * _Color.xyz + (float3)-0.04;
					o1.xyz = _Metallic.xxx * r0.xyz + (float3)0.04;
					r0.x = -_Metallic.x * 0.96 + 0.96;
					r2.xyz = r0.xxx * r1.xyz;
					o3.xyz = r3.xyz * r2.xyz;
					o0.xyzw = r2.xyzw;
					o2.xyz = v2.xyz * (float3)0.5 + (float3)0.5;
					o2.w = 1.0;
					o3.w = 1.0;
			}
			#elif defined(LIGHTPROBE_SH) && defined(_ALPHATEST_ON)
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
					v2.xyz = i.TEXCOORD1;
					v3.xyz = i.TEXCOORD2;
					v4.xyzw = i.TEXCOORD4;
					v5.xyz = i.TEXCOORD5;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0;
					r0.xy = v1.xy;
					r0.z = _TextureIndex.x;
					r0.xyzw = _TextureArray.Sample(sampler_TextureArray, r0.xyz).xyzw;
					r0.w = r0.w + -_Cutoff.x;
					r0.w = asfloat((uint)((r0.w) < (0)) * 0xffffffffu);
					if (asuint(r0.w) != 0u) discard;
					r1.xyz = r0.xyz * _Color.xyz;
					o1.w = -_Glossiness.x + 1.0;
					r2.xyzw = _OcclusionMap.Sample(sampler_OcclusionMap, v1.zw).xyzw;
					r0.w = r2.y + -1.0;
					r2.w = _OcclusionStrength.x * r0.w + 1.0;
					r0.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r0.w) != 0u)
					{
						r0.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r3.xyz = v3.yyy * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r3.xyz = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v3.xxx + r3.xyz;
						r3.xyz = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v3.zzz + r3.xyz;
						r3.xyz = r3.xyz + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r3.xyz = (asuint(r0.www) != 0u) ? r3.xyz : v3.xyz;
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
					r3.xyz = r4.xyz + v5.xyz;
					r3.xyz = max(r3.xyz, (float3)0);
					r3.xyz = r2.www * r3.xyz;
					r0.xyz = r0.xyz * _Color.xyz + (float3)-0.04;
					o1.xyz = _Metallic.xxx * r0.xyz + (float3)0.04;
					r0.x = -_Metallic.x * 0.96 + 0.96;
					r2.xyz = r0.xxx * r1.xyz;
					r0.xyz = r3.xyz * r2.xyz;
					o3.xyz = exp2(-r0.xyz);
					o0.xyzw = r2.xyzw;
					o2.xyz = v2.xyz * (float3)0.5 + (float3)0.5;
					o2.w = 1.0;
					o3.w = 1.0;
			}
			#elif defined(LIGHTPROBE_SH) && defined(_EMISSION)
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
					v2.xyz = i.TEXCOORD1;
					v3.xyz = i.TEXCOORD2;
					v4.xyzw = i.TEXCOORD4;
					v5.xyz = i.TEXCOORD5;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0;
					r0.xy = v1.xy;
					r0.z = _TextureIndex.x;
					r0.xyzw = _TextureArray.Sample(sampler_TextureArray, r0.xyz).xyzw;
					r0.xyz = r0.xyz * _Color.xyz;
					r1.xyz = r0.www * r0.xyz;
					o1.w = -_Glossiness.x + 1.0;
					r2.xyzw = _OcclusionMap.Sample(sampler_OcclusionMap, v1.zw).xyzw;
					r1.w = r2.y + -1.0;
					r2.w = _OcclusionStrength.x * r1.w + 1.0;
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
						r1.w = r3.y * 0.25;
						r3.y = unity_ProbeVolumeParams.z * 0.5;
						r4.x = -unity_ProbeVolumeParams.z * 0.5 + 0.25;
						r1.w = max(r1.w, r3.y);
						r3.x = min(r4.x, r1.w);
						r4.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r3.xzw).xyzw;
						r5.xyz = r3.xzw + float3(0.25, 0, 0);
						r5.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r5.xyz).xyzw;
						r3.xyz = r3.xzw + float3(0.5, 0, 0);
						r3.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r3.xyz).xyzw;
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
					r3.xyz = r4.xyz + v5.xyz;
					r3.xyz = max(r3.xyz, (float3)0);
					r3.xyz = r2.www * r3.xyz;
					r4.xyz = r0.xyz * r0.www + (float3)-0.04;
					o1.xyz = _Metallic.xxx * r4.xyz + (float3)0.04;
					r0.w = -_Metallic.x * 0.96 + 0.96;
					r2.xyz = r0.www * r1.xyz;
					r1.xyz = r3.xyz * r2.xyz;
					r0.xyz = r0.xyz * _EmissionColor.xyz + r1.xyz;
					o3.xyz = exp2(-r0.xyz);
					o0.xyzw = r2.xyzw;
					o2.xyz = v2.xyz * (float3)0.5 + (float3)0.5;
					o2.w = 1.0;
					o3.w = 1.0;
			}
			#elif defined(LIGHTPROBE_SH) && defined(_METALLICGLOSSMAP)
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
					v2.xy = i.TEXCOORD1;
					v3.xyz = i.TEXCOORD2;
					v4.xyz = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD5;
					v6.xyz = i.TEXCOORD6;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0, r7 = 0;
					r0.xy = v1.xy;
					r0.z = _TextureIndex.x;
					r0.xyzw = _TextureArray.Sample(sampler_TextureArray, r0.xyz).xyzw;
					r1.xyz = r0.xyz * _Color.xyz;
					r2.xyzw = _MetallicGlossMap.Sample(sampler_MetallicGlossMap, v1.zw).xyzw;
					o1.w = -_Glossiness.x + 1.0;
					r3.xyzw = _OcclusionMap.Sample(sampler_OcclusionMap, v2.xy).xyzw;
					r0.w = r3.y + -1.0;
					r3.w = _OcclusionStrength.x * r0.w + 1.0;
					r0.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r0.w) != 0u)
					{
						r0.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r2.yzw = v4.yyy * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r2.yzw = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v4.xxx + r2.yzw;
						r2.yzw = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v4.zzz + r2.yzw;
						r2.yzw = r2.yzw + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r2.yzw = (asuint(r0.www) != 0u) ? r2.yzw : v4.xyz;
						r2.yzw = r2.yzw + -unity_ProbeVolumeMin.xyz;
						r4.yzw = r2.yzw * unity_ProbeVolumeSizeInv.xyz;
						r0.w = r4.y * 0.25;
						r1.w = unity_ProbeVolumeParams.z * 0.5;
						r2.y = -unity_ProbeVolumeParams.z * 0.5 + 0.25;
						r0.w = max(r0.w, r1.w);
						r4.x = min(r2.y, r0.w);
						r5.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r4.xzw).xyzw;
						r2.yzw = r4.xzw + float3(0.25, 0, 0);
						r6.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.yzw).xyzw;
						r2.yzw = r4.xzw + float3(0.5, 0, 0);
						r4.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.yzw).xyzw;
						r7.xyz = v3.xyz;
						r7.w = 1.0;
						r5.x = dot(r5.xyzw, r7.xyzw);
						r5.y = dot(r6.xyzw, r7.xyzw);
						r5.z = dot(r4.xyzw, r7.xyzw);
					}
					else
					{
						r4.xyz = v3.xyz;
						r4.w = 1.0;
						r5.x = dot(unity_SHAr.xyzw, r4.xyzw);
						r5.y = dot(unity_SHAg.xyzw, r4.xyzw);
						r5.z = dot(unity_SHAb.xyzw, r4.xyzw);
					}
					r2.yzw = r5.xyz + v6.xyz;
					r2.yzw = max(r2.yzw, (float3)0);
					r2.yzw = r3.www * r2.yzw;
					r0.xyz = r0.xyz * _Color.xyz + (float3)-0.04;
					o1.xyz = r2.xxx * r0.xyz + (float3)0.04;
					r0.x = -r2.x * 0.96 + 0.96;
					r3.xyz = r0.xxx * r1.xyz;
					r0.xyz = r2.yzw * r3.xyz;
					o3.xyz = exp2(-r0.xyz);
					o0.xyzw = r3.xyzw;
					o2.xyz = v3.xyz * (float3)0.5 + (float3)0.5;
					o2.w = 1.0;
					o3.w = 1.0;
			}
			#elif defined(LIGHTPROBE_SH) && defined(_NORMALMAP)
			void frag(v2f i, out float4 o0 : SV_Target0, out float4 o1 : SV_Target1, out float4 o2 : SV_Target2, out float4 o3 : SV_Target3)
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
					v1.xyzw = i.TEXCOORD0;
					v2.xy = i.TEXCOORD1;
					v3.xyzw = i.TEXCOORD2;
					v4.xyzw = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD4;
					v6.xyzw = i.TEXCOORD6;
					v7.xyz = i.TEXCOORD7;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0;
					r0.xy = v1.xy;
					r0.z = _TextureIndex.x;
					r0.xyzw = _TextureArray.Sample(sampler_TextureArray, r0.xyz).xyzw;
					r1.xyz = r0.xyz * _Color.xyz;
					o1.w = -_Glossiness.x + 1.0;
					r2.xyzw = _BumpMap.Sample(sampler_BumpMap, v1.zw).xyzw;
					r2.x = r2.w * r2.x;
					r2.xy = r2.xy * (float2)2.0 + (float2)-1.0;
					r2.xy = r2.xy * _BumpScale.xx;
					r0.w = dot(r2.xy, r2.xy);
					r0.w = min(r0.w, 1.0);
					r0.w = -r0.w + 1.0;
					r2.z = sqrt(r0.w);
					r3.xyzw = _OcclusionMap.Sample(sampler_OcclusionMap, v2.xy).xyzw;
					r0.w = r3.y + -1.0;
					r3.w = _OcclusionStrength.x * r0.w + 1.0;
					r4.x = dot(v3.xyz, r2.xyz);
					r4.y = dot(v4.xyz, r2.xyz);
					r4.z = dot(v5.xyz, r2.xyz);
					r0.w = dot(r4.xyz, r4.xyz);
					r0.w = rsqrt(r0.w);
					r2.xyz = r0.www * r4.xyz;
					r0.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r0.w) != 0u)
					{
						r0.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r4.xyz = v4.www * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r4.xyz = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v3.www + r4.xyz;
						r4.xyz = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v5.www + r4.xyz;
						r4.xyz = r4.xyz + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r5.y = v3.w;
						r5.z = v4.w;
						r5.w = v5.w;
						r4.xyz = (asuint(r0.www) != 0u) ? r4.xyz : r5.yzw;
						r4.xyz = r4.xyz + -unity_ProbeVolumeMin.xyz;
						r4.yzw = r4.xyz * unity_ProbeVolumeSizeInv.xyz;
						r0.w = r4.y * 0.25;
						r1.w = unity_ProbeVolumeParams.z * 0.5;
						r4.y = -unity_ProbeVolumeParams.z * 0.5 + 0.25;
						r0.w = max(r0.w, r1.w);
						r4.x = min(r4.y, r0.w);
						r5.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r4.xzw).xyzw;
						r6.xyz = r4.xzw + float3(0.25, 0, 0);
						r6.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r6.xyz).xyzw;
						r4.xyz = r4.xzw + float3(0.5, 0, 0);
						r4.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r4.xyz).xyzw;
						r2.w = 1.0;
						r5.x = dot(r5.xyzw, r2.xyzw);
						r5.y = dot(r6.xyzw, r2.xyzw);
						r5.z = dot(r4.xyzw, r2.xyzw);
					}
					else
					{
						r2.w = 1.0;
						r5.x = dot(unity_SHAr.xyzw, r2.xyzw);
						r5.y = dot(unity_SHAg.xyzw, r2.xyzw);
						r5.z = dot(unity_SHAb.xyzw, r2.xyzw);
					}
					r4.xyz = r5.xyz + v7.xyz;
					r4.xyz = max(r4.xyz, (float3)0);
					r4.xyz = r3.www * r4.xyz;
					r0.xyz = r0.xyz * _Color.xyz + (float3)-0.04;
					o1.xyz = _Metallic.xxx * r0.xyz + (float3)0.04;
					r0.x = -_Metallic.x * 0.96 + 0.96;
					r3.xyz = r0.xxx * r1.xyz;
					r0.xyz = r4.xyz * r3.xyz;
					o2.xyz = r2.xyz * (float3)0.5 + (float3)0.5;
					o3.xyz = exp2(-r0.xyz);
					o0.xyzw = r3.xyzw;
					o2.w = 1.0;
					o3.w = 1.0;
			}
			#elif defined(LIGHTPROBE_SH) && defined(_SPECGLOSSMAP)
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
					v2.xy = i.TEXCOORD1;
					v3.xyz = i.TEXCOORD2;
					v4.xyz = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD5;
					v6.xyz = i.TEXCOORD6;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0;
					r0.xy = v1.xy;
					r0.z = _TextureIndex.x;
					r0.xyzw = _TextureArray.Sample(sampler_TextureArray, r0.xyz).xyzw;
					r1.xyz = r0.xyz * _Color.xyz;
					r2.xyzw = _SpecGlossMap.Sample(sampler_SpecGlossMap, v1.zw).xyzw;
					o1.w = -r2.x + 1.0;
					r2.xyzw = _OcclusionMap.Sample(sampler_OcclusionMap, v2.xy).xyzw;
					r0.w = r2.y + -1.0;
					r2.w = _OcclusionStrength.x * r0.w + 1.0;
					r0.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r0.w) != 0u)
					{
						r0.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r3.xyz = v4.yyy * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r3.xyz = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v4.xxx + r3.xyz;
						r3.xyz = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v4.zzz + r3.xyz;
						r3.xyz = r3.xyz + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r3.xyz = (asuint(r0.www) != 0u) ? r3.xyz : v4.xyz;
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
						r6.xyz = v3.xyz;
						r6.w = 1.0;
						r4.x = dot(r4.xyzw, r6.xyzw);
						r4.y = dot(r5.xyzw, r6.xyzw);
						r4.z = dot(r3.xyzw, r6.xyzw);
					}
					else
					{
						r3.xyz = v3.xyz;
						r3.w = 1.0;
						r4.x = dot(unity_SHAr.xyzw, r3.xyzw);
						r4.y = dot(unity_SHAg.xyzw, r3.xyzw);
						r4.z = dot(unity_SHAb.xyzw, r3.xyzw);
					}
					r3.xyz = r4.xyz + v6.xyz;
					r3.xyz = max(r3.xyz, (float3)0);
					r3.xyz = r2.www * r3.xyz;
					r0.xyz = r0.xyz * _Color.xyz + (float3)-0.04;
					o1.xyz = _Metallic.xxx * r0.xyz + (float3)0.04;
					r0.x = -_Metallic.x * 0.96 + 0.96;
					r2.xyz = r0.xxx * r1.xyz;
					r0.xyz = r3.xyz * r2.xyz;
					o3.xyz = exp2(-r0.xyz);
					o0.xyzw = r2.xyzw;
					o2.xyz = v3.xyz * (float3)0.5 + (float3)0.5;
					o2.w = 1.0;
					o3.w = 1.0;
			}
			#elif defined(UNITY_HDR_ON) && defined(_ALPHATEST_ON)
			void frag(v2f i, out float4 o0 : SV_Target0, out float4 o1 : SV_Target1, out float4 o2 : SV_Target2, out float4 o3 : SV_Target3)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					float4 v2 = 0;
					float4 v3 = 0;
					float4 v4 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xyzw = i.TEXCOORD0;
					v2.xyz = i.TEXCOORD1;
					v3.xyz = i.TEXCOORD2;
					v4.xyzw = i.TEXCOORD4;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0;
					r0.xy = v1.xy;
					r0.z = _TextureIndex.x;
					r0.xyzw = _TextureArray.Sample(sampler_TextureArray, r0.xyz).xyzw;
					r0.w = r0.w + -_Cutoff.x;
					r0.w = asfloat((uint)((r0.w) < (0)) * 0xffffffffu);
					if (asuint(r0.w) != 0u) discard;
					r1.xyz = r0.xyz * _Color.xyz;
					r0.xyz = r0.xyz * _Color.xyz + (float3)-0.04;
					o1.xyz = _Metallic.xxx * r0.xyz + (float3)0.04;
					r0.x = -_Metallic.x * 0.96 + 0.96;
					o0.xyz = r0.xxx * r1.xyz;
					r0.xyzw = _OcclusionMap.Sample(sampler_OcclusionMap, v1.zw).xyzw;
					r0.x = r0.y + -1.0;
					o0.w = _OcclusionStrength.x * r0.x + 1.0;
					o1.w = -_Glossiness.x + 1.0;
					o2.xyz = v2.xyz * (float3)0.5 + (float3)0.5;
					o2.w = 1.0;
					o3.xyzw = float4(0, 0, 0, 1.0);
			}
			#elif defined(UNITY_HDR_ON) && defined(_EMISSION)
			void frag(v2f i, out float4 o0 : SV_Target0, out float4 o1 : SV_Target1, out float4 o2 : SV_Target2, out float4 o3 : SV_Target3)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					float4 v2 = 0;
					float4 v3 = 0;
					float4 v4 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xyzw = i.TEXCOORD0;
					v2.xyz = i.TEXCOORD1;
					v3.xyz = i.TEXCOORD2;
					v4.xyzw = i.TEXCOORD4;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0;
					r0.xyzw = _OcclusionMap.Sample(sampler_OcclusionMap, v1.zw).xyzw;
					r0.x = r0.y + -1.0;
					o0.w = _OcclusionStrength.x * r0.x + 1.0;
					r0.x = -_Metallic.x * 0.96 + 0.96;
					r1.xy = v1.xy;
					r1.z = _TextureIndex.x;
					r1.xyzw = _TextureArray.Sample(sampler_TextureArray, r1.xyz).xyzw;
					r0.yzw = r1.xyz * _Color.xyz;
					r1.xyz = r1.www * r0.yzw;
					r2.xyz = r0.yzw * r1.www + (float3)-0.04;
					o3.xyz = r0.yzw * _EmissionColor.xyz;
					o1.xyz = _Metallic.xxx * r2.xyz + (float3)0.04;
					o0.xyz = r0.xxx * r1.xyz;
					o1.w = -_Glossiness.x + 1.0;
					o2.xyz = v2.xyz * (float3)0.5 + (float3)0.5;
					o2.w = 1.0;
					o3.w = 1.0;
			}
			#elif defined(UNITY_HDR_ON) && defined(_METALLICGLOSSMAP)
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
					v2.xy = i.TEXCOORD1;
					v3.xyz = i.TEXCOORD2;
					v4.xyz = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD5;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0;
					r0.xyzw = _OcclusionMap.Sample(sampler_OcclusionMap, v2.xy).xyzw;
					r0.x = r0.y + -1.0;
					o0.w = _OcclusionStrength.x * r0.x + 1.0;
					r0.xy = v1.xy;
					r0.z = _TextureIndex.x;
					r0.xyzw = _TextureArray.Sample(sampler_TextureArray, r0.xyz).xyzw;
					r1.xyz = r0.xyz * _Color.xyz;
					r0.xyz = r0.xyz * _Color.xyz + (float3)-0.04;
					r2.xyzw = _MetallicGlossMap.Sample(sampler_MetallicGlossMap, v1.zw).xyzw;
					r0.w = -r2.x * 0.96 + 0.96;
					o1.xyz = r2.xxx * r0.xyz + (float3)0.04;
					o0.xyz = r0.www * r1.xyz;
					o1.w = -_Glossiness.x + 1.0;
					o2.xyz = v3.xyz * (float3)0.5 + (float3)0.5;
					o2.w = 1.0;
					o3.xyzw = float4(0, 0, 0, 1.0);
			}
			#elif defined(UNITY_HDR_ON) && defined(_NORMALMAP)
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
					v2.xy = i.TEXCOORD1;
					v3.xyzw = i.TEXCOORD2;
					v4.xyzw = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD4;
					v6.xyzw = i.TEXCOORD6;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0;
					r0.xyzw = _OcclusionMap.Sample(sampler_OcclusionMap, v2.xy).xyzw;
					r0.x = r0.y + -1.0;
					o0.w = _OcclusionStrength.x * r0.x + 1.0;
					r0.xy = v1.xy;
					r0.z = _TextureIndex.x;
					r0.xyzw = _TextureArray.Sample(sampler_TextureArray, r0.xyz).xyzw;
					r1.xyz = r0.xyz * _Color.xyz;
					r0.xyz = r0.xyz * _Color.xyz + (float3)-0.04;
					o1.xyz = _Metallic.xxx * r0.xyz + (float3)0.04;
					r0.x = -_Metallic.x * 0.96 + 0.96;
					o0.xyz = r0.xxx * r1.xyz;
					o1.w = -_Glossiness.x + 1.0;
					r0.xyzw = _BumpMap.Sample(sampler_BumpMap, v1.zw).xyzw;
					r0.x = r0.w * r0.x;
					r0.xy = r0.xy * (float2)2.0 + (float2)-1.0;
					r0.xy = r0.xy * _BumpScale.xx;
					r0.w = dot(r0.xy, r0.xy);
					r0.w = min(r0.w, 1.0);
					r0.w = -r0.w + 1.0;
					r0.z = sqrt(r0.w);
					r1.x = dot(v3.xyz, r0.xyz);
					r1.y = dot(v4.xyz, r0.xyz);
					r1.z = dot(v5.xyz, r0.xyz);
					r0.x = dot(r1.xyz, r1.xyz);
					r0.x = rsqrt(r0.x);
					r0.xyz = r0.xxx * r1.xyz;
					o2.xyz = r0.xyz * (float3)0.5 + (float3)0.5;
					o2.w = 1.0;
					o3.xyzw = float4(0, 0, 0, 1.0);
			}
			#elif defined(UNITY_HDR_ON) && defined(_SPECGLOSSMAP)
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
					v2.xy = i.TEXCOORD1;
					v3.xyz = i.TEXCOORD2;
					v4.xyz = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD5;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0;
					r0.xyzw = _OcclusionMap.Sample(sampler_OcclusionMap, v2.xy).xyzw;
					r0.x = r0.y + -1.0;
					o0.w = _OcclusionStrength.x * r0.x + 1.0;
					r0.xy = v1.xy;
					r0.z = _TextureIndex.x;
					r0.xyzw = _TextureArray.Sample(sampler_TextureArray, r0.xyz).xyzw;
					r1.xyz = r0.xyz * _Color.xyz;
					r0.xyz = r0.xyz * _Color.xyz + (float3)-0.04;
					o1.xyz = _Metallic.xxx * r0.xyz + (float3)0.04;
					r0.x = -_Metallic.x * 0.96 + 0.96;
					o0.xyz = r0.xxx * r1.xyz;
					r0.xyzw = _SpecGlossMap.Sample(sampler_SpecGlossMap, v1.zw).xyzw;
					o1.w = -r0.x + 1.0;
					o2.xyz = v3.xyz * (float3)0.5 + (float3)0.5;
					o2.w = 1.0;
					o3.xyzw = float4(0, 0, 0, 1.0);
			}
			#elif defined(_ALPHATEST_ON) && defined(_EMISSION)
			void frag(v2f i, out float4 o0 : SV_Target0, out float4 o1 : SV_Target1, out float4 o2 : SV_Target2, out float4 o3 : SV_Target3)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					float4 v2 = 0;
					float4 v3 = 0;
					float4 v4 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xyzw = i.TEXCOORD0;
					v2.xyz = i.TEXCOORD1;
					v3.xyz = i.TEXCOORD2;
					v4.xyzw = i.TEXCOORD4;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0;
					r0.xy = v1.xy;
					r0.z = _TextureIndex.x;
					r0.xyzw = _TextureArray.Sample(sampler_TextureArray, r0.xyz).xyzw;
					r1.x = r0.w + -_Cutoff.x;
					r1.x = asfloat((uint)((r1.x) < (0)) * 0xffffffffu);
					if (asuint(r1.x) != 0u) discard;
					r1.xyzw = _OcclusionMap.Sample(sampler_OcclusionMap, v1.zw).xyzw;
					r1.x = r1.y + -1.0;
					o0.w = _OcclusionStrength.x * r1.x + 1.0;
					r0.xyz = r0.xyz * _Color.xyz;
					r1.xyz = r0.www * r0.xyz;
					r2.xyz = r0.xyz * r0.www + (float3)-0.04;
					r0.xyz = r0.xyz * _EmissionColor.xyz;
					o3.xyz = exp2(-r0.xyz);
					o1.xyz = _Metallic.xxx * r2.xyz + (float3)0.04;
					r0.x = -_Metallic.x * 0.96 + 0.96;
					o0.xyz = r0.xxx * r1.xyz;
					o1.w = -_Glossiness.x + 1.0;
					o2.xyz = v2.xyz * (float3)0.5 + (float3)0.5;
					o2.w = 1.0;
					o3.w = 1.0;
			}
			#elif defined(_ALPHATEST_ON) && defined(_METALLICGLOSSMAP)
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
					v2.xy = i.TEXCOORD1;
					v3.xyz = i.TEXCOORD2;
					v4.xyz = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD5;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0;
					r0.xy = v1.xy;
					r0.z = _TextureIndex.x;
					r0.xyzw = _TextureArray.Sample(sampler_TextureArray, r0.xyz).xyzw;
					r0.w = r0.w + -_Cutoff.x;
					r0.w = asfloat((uint)((r0.w) < (0)) * 0xffffffffu);
					if (asuint(r0.w) != 0u) discard;
					r1.xyzw = _OcclusionMap.Sample(sampler_OcclusionMap, v2.xy).xyzw;
					r0.w = r1.y + -1.0;
					o0.w = _OcclusionStrength.x * r0.w + 1.0;
					r1.xyz = r0.xyz * _Color.xyz;
					r0.xyz = r0.xyz * _Color.xyz + (float3)-0.04;
					r2.xyzw = _MetallicGlossMap.Sample(sampler_MetallicGlossMap, v1.zw).xyzw;
					r0.w = -r2.x * 0.96 + 0.96;
					o1.xyz = r2.xxx * r0.xyz + (float3)0.04;
					o0.xyz = r0.www * r1.xyz;
					o1.w = -_Glossiness.x + 1.0;
					o2.xyz = v3.xyz * (float3)0.5 + (float3)0.5;
					o2.w = 1.0;
					o3.xyzw = (float4)1.0;
			}
			#elif defined(_ALPHATEST_ON) && defined(_NORMALMAP)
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
					v2.xy = i.TEXCOORD1;
					v3.xyzw = i.TEXCOORD2;
					v4.xyzw = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD4;
					v6.xyzw = i.TEXCOORD6;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0;
					r0.xy = v1.xy;
					r0.z = _TextureIndex.x;
					r0.xyzw = _TextureArray.Sample(sampler_TextureArray, r0.xyz).xyzw;
					r0.w = r0.w + -_Cutoff.x;
					r0.w = asfloat((uint)((r0.w) < (0)) * 0xffffffffu);
					if (asuint(r0.w) != 0u) discard;
					r1.xyz = r0.xyz * _Color.xyz;
					r0.xyz = r0.xyz * _Color.xyz + (float3)-0.04;
					o1.xyz = _Metallic.xxx * r0.xyz + (float3)0.04;
					r0.x = -_Metallic.x * 0.96 + 0.96;
					o0.xyz = r0.xxx * r1.xyz;
					r0.xyzw = _OcclusionMap.Sample(sampler_OcclusionMap, v2.xy).xyzw;
					r0.x = r0.y + -1.0;
					o0.w = _OcclusionStrength.x * r0.x + 1.0;
					o1.w = -_Glossiness.x + 1.0;
					r0.xyzw = _BumpMap.Sample(sampler_BumpMap, v1.zw).xyzw;
					r0.x = r0.w * r0.x;
					r0.xy = r0.xy * (float2)2.0 + (float2)-1.0;
					r0.xy = r0.xy * _BumpScale.xx;
					r0.w = dot(r0.xy, r0.xy);
					r0.w = min(r0.w, 1.0);
					r0.w = -r0.w + 1.0;
					r0.z = sqrt(r0.w);
					r1.x = dot(v3.xyz, r0.xyz);
					r1.y = dot(v4.xyz, r0.xyz);
					r1.z = dot(v5.xyz, r0.xyz);
					r0.x = dot(r1.xyz, r1.xyz);
					r0.x = rsqrt(r0.x);
					r0.xyz = r0.xxx * r1.xyz;
					o2.xyz = r0.xyz * (float3)0.5 + (float3)0.5;
					o2.w = 1.0;
					o3.xyzw = (float4)1.0;
			}
			#elif defined(_ALPHATEST_ON) && defined(_SPECGLOSSMAP)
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
					v2.xy = i.TEXCOORD1;
					v3.xyz = i.TEXCOORD2;
					v4.xyz = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD5;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0;
					r0.xy = v1.xy;
					r0.z = _TextureIndex.x;
					r0.xyzw = _TextureArray.Sample(sampler_TextureArray, r0.xyz).xyzw;
					r0.w = r0.w + -_Cutoff.x;
					r0.w = asfloat((uint)((r0.w) < (0)) * 0xffffffffu);
					if (asuint(r0.w) != 0u) discard;
					r1.xyz = r0.xyz * _Color.xyz;
					r0.xyz = r0.xyz * _Color.xyz + (float3)-0.04;
					o1.xyz = _Metallic.xxx * r0.xyz + (float3)0.04;
					r0.x = -_Metallic.x * 0.96 + 0.96;
					o0.xyz = r0.xxx * r1.xyz;
					r0.xyzw = _OcclusionMap.Sample(sampler_OcclusionMap, v2.xy).xyzw;
					r0.x = r0.y + -1.0;
					o0.w = _OcclusionStrength.x * r0.x + 1.0;
					r0.xyzw = _SpecGlossMap.Sample(sampler_SpecGlossMap, v1.zw).xyzw;
					o1.w = -r0.x + 1.0;
					o2.xyz = v3.xyz * (float3)0.5 + (float3)0.5;
					o2.w = 1.0;
					o3.xyzw = (float4)1.0;
			}
			#elif defined(_EMISSION) && defined(_METALLICGLOSSMAP)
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
					v2.xy = i.TEXCOORD1;
					v3.xyz = i.TEXCOORD2;
					v4.xyz = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD5;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0;
					r0.xyzw = _OcclusionMap.Sample(sampler_OcclusionMap, v2.xy).xyzw;
					r0.x = r0.y + -1.0;
					o0.w = _OcclusionStrength.x * r0.x + 1.0;
					r0.xy = v1.xy;
					r0.z = _TextureIndex.x;
					r0.xyzw = _TextureArray.Sample(sampler_TextureArray, r0.xyz).xyzw;
					r0.xyz = r0.xyz * _Color.xyz;
					r1.xyz = r0.www * r0.xyz;
					r2.xyz = r0.xyz * r0.www + (float3)-0.04;
					r0.xyz = r0.xyz * _EmissionColor.xyz;
					o3.xyz = exp2(-r0.xyz);
					r0.xyzw = _MetallicGlossMap.Sample(sampler_MetallicGlossMap, v1.zw).xyzw;
					r0.y = -r0.x * 0.96 + 0.96;
					o1.xyz = r0.xxx * r2.xyz + (float3)0.04;
					o0.xyz = r0.yyy * r1.xyz;
					o1.w = -_Glossiness.x + 1.0;
					o2.xyz = v3.xyz * (float3)0.5 + (float3)0.5;
					o2.w = 1.0;
					o3.w = 1.0;
			}
			#elif defined(_EMISSION) && defined(_NORMALMAP)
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
					v2.xy = i.TEXCOORD1;
					v3.xyzw = i.TEXCOORD2;
					v4.xyzw = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD4;
					v6.xyzw = i.TEXCOORD6;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0;
					r0.xyzw = _OcclusionMap.Sample(sampler_OcclusionMap, v2.xy).xyzw;
					r0.x = r0.y + -1.0;
					o0.w = _OcclusionStrength.x * r0.x + 1.0;
					r0.x = -_Metallic.x * 0.96 + 0.96;
					r1.xy = v1.xy;
					r1.z = _TextureIndex.x;
					r1.xyzw = _TextureArray.Sample(sampler_TextureArray, r1.xyz).xyzw;
					r0.yzw = r1.xyz * _Color.xyz;
					r1.xyz = r1.www * r0.yzw;
					r2.xyz = r0.yzw * r1.www + (float3)-0.04;
					r0.yzw = r0.yzw * _EmissionColor.xyz;
					o3.xyz = exp2(-r0.yzw);
					o1.xyz = _Metallic.xxx * r2.xyz + (float3)0.04;
					o0.xyz = r0.xxx * r1.xyz;
					o1.w = -_Glossiness.x + 1.0;
					r0.xyzw = _BumpMap.Sample(sampler_BumpMap, v1.zw).xyzw;
					r0.x = r0.w * r0.x;
					r0.xy = r0.xy * (float2)2.0 + (float2)-1.0;
					r0.xy = r0.xy * _BumpScale.xx;
					r0.w = dot(r0.xy, r0.xy);
					r0.w = min(r0.w, 1.0);
					r0.w = -r0.w + 1.0;
					r0.z = sqrt(r0.w);
					r1.x = dot(v3.xyz, r0.xyz);
					r1.y = dot(v4.xyz, r0.xyz);
					r1.z = dot(v5.xyz, r0.xyz);
					r0.x = dot(r1.xyz, r1.xyz);
					r0.x = rsqrt(r0.x);
					r0.xyz = r0.xxx * r1.xyz;
					o2.xyz = r0.xyz * (float3)0.5 + (float3)0.5;
					o2.w = 1.0;
					o3.w = 1.0;
			}
			#elif defined(_EMISSION) && defined(_SPECGLOSSMAP)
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
					v2.xy = i.TEXCOORD1;
					v3.xyz = i.TEXCOORD2;
					v4.xyz = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD5;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0;
					r0.xyzw = _OcclusionMap.Sample(sampler_OcclusionMap, v2.xy).xyzw;
					r0.x = r0.y + -1.0;
					o0.w = _OcclusionStrength.x * r0.x + 1.0;
					r0.x = -_Metallic.x * 0.96 + 0.96;
					r1.xy = v1.xy;
					r1.z = _TextureIndex.x;
					r1.xyzw = _TextureArray.Sample(sampler_TextureArray, r1.xyz).xyzw;
					r0.yzw = r1.xyz * _Color.xyz;
					r1.xyz = r1.www * r0.yzw;
					r2.xyz = r0.yzw * r1.www + (float3)-0.04;
					r0.yzw = r0.yzw * _EmissionColor.xyz;
					o3.xyz = exp2(-r0.yzw);
					o1.xyz = _Metallic.xxx * r2.xyz + (float3)0.04;
					o0.xyz = r0.xxx * r1.xyz;
					r0.xyzw = _SpecGlossMap.Sample(sampler_SpecGlossMap, v1.zw).xyzw;
					o1.w = -r0.x + 1.0;
					o2.xyz = v3.xyz * (float3)0.5 + (float3)0.5;
					o2.w = 1.0;
					o3.w = 1.0;
			}
			#elif defined(_METALLICGLOSSMAP) && defined(_NORMALMAP)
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
					v5.xyzw = i.TEXCOORD4;
					v6.xyzw = i.TEXCOORD6;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0;
					r0.xyzw = _OcclusionMap.Sample(sampler_OcclusionMap, v2.zw).xyzw;
					r0.x = r0.y + -1.0;
					o0.w = _OcclusionStrength.x * r0.x + 1.0;
					r0.xy = v1.xy;
					r0.z = _TextureIndex.x;
					r0.xyzw = _TextureArray.Sample(sampler_TextureArray, r0.xyz).xyzw;
					r1.xyz = r0.xyz * _Color.xyz;
					r0.xyz = r0.xyz * _Color.xyz + (float3)-0.04;
					r2.xyzw = _MetallicGlossMap.Sample(sampler_MetallicGlossMap, v1.zw).xyzw;
					r0.w = -r2.x * 0.96 + 0.96;
					o1.xyz = r2.xxx * r0.xyz + (float3)0.04;
					o0.xyz = r0.www * r1.xyz;
					o1.w = -_Glossiness.x + 1.0;
					r0.xyzw = _BumpMap.Sample(sampler_BumpMap, v2.xy).xyzw;
					r0.x = r0.w * r0.x;
					r0.xy = r0.xy * (float2)2.0 + (float2)-1.0;
					r0.xy = r0.xy * _BumpScale.xx;
					r0.w = dot(r0.xy, r0.xy);
					r0.w = min(r0.w, 1.0);
					r0.w = -r0.w + 1.0;
					r0.z = sqrt(r0.w);
					r1.x = dot(v3.xyz, r0.xyz);
					r1.y = dot(v4.xyz, r0.xyz);
					r1.z = dot(v5.xyz, r0.xyz);
					r0.x = dot(r1.xyz, r1.xyz);
					r0.x = rsqrt(r0.x);
					r0.xyz = r0.xxx * r1.xyz;
					o2.xyz = r0.xyz * (float3)0.5 + (float3)0.5;
					o2.w = 1.0;
					o3.xyzw = (float4)1.0;
			}
			#elif defined(_METALLICGLOSSMAP) && defined(_SPECGLOSSMAP)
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
					v3.xyz = i.TEXCOORD2;
					v4.xyz = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD5;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0;
					r0.xyzw = _OcclusionMap.Sample(sampler_OcclusionMap, v2.zw).xyzw;
					r0.x = r0.y + -1.0;
					o0.w = _OcclusionStrength.x * r0.x + 1.0;
					r0.xy = v1.xy;
					r0.z = _TextureIndex.x;
					r0.xyzw = _TextureArray.Sample(sampler_TextureArray, r0.xyz).xyzw;
					r1.xyz = r0.xyz * _Color.xyz;
					r0.xyz = r0.xyz * _Color.xyz + (float3)-0.04;
					r2.xyzw = _MetallicGlossMap.Sample(sampler_MetallicGlossMap, v2.xy).xyzw;
					r0.w = -r2.x * 0.96 + 0.96;
					o1.xyz = r2.xxx * r0.xyz + (float3)0.04;
					o0.xyz = r0.www * r1.xyz;
					r0.xyzw = _SpecGlossMap.Sample(sampler_SpecGlossMap, v1.zw).xyzw;
					o1.w = -r0.x + 1.0;
					o2.xyz = v3.xyz * (float3)0.5 + (float3)0.5;
					o2.w = 1.0;
					o3.xyzw = (float4)1.0;
			}
			#elif defined(_NORMALMAP) && defined(_SPECGLOSSMAP)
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
					v5.xyzw = i.TEXCOORD4;
					v6.xyzw = i.TEXCOORD6;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0;
					r0.xyzw = _OcclusionMap.Sample(sampler_OcclusionMap, v2.zw).xyzw;
					r0.x = r0.y + -1.0;
					o0.w = _OcclusionStrength.x * r0.x + 1.0;
					r0.xy = v1.xy;
					r0.z = _TextureIndex.x;
					r0.xyzw = _TextureArray.Sample(sampler_TextureArray, r0.xyz).xyzw;
					r1.xyz = r0.xyz * _Color.xyz;
					r0.xyz = r0.xyz * _Color.xyz + (float3)-0.04;
					o1.xyz = _Metallic.xxx * r0.xyz + (float3)0.04;
					r0.x = -_Metallic.x * 0.96 + 0.96;
					o0.xyz = r0.xxx * r1.xyz;
					r0.xyzw = _SpecGlossMap.Sample(sampler_SpecGlossMap, v1.zw).xyzw;
					o1.w = -r0.x + 1.0;
					r0.xyzw = _BumpMap.Sample(sampler_BumpMap, v2.xy).xyzw;
					r0.x = r0.w * r0.x;
					r0.xy = r0.xy * (float2)2.0 + (float2)-1.0;
					r0.xy = r0.xy * _BumpScale.xx;
					r0.w = dot(r0.xy, r0.xy);
					r0.w = min(r0.w, 1.0);
					r0.w = -r0.w + 1.0;
					r0.z = sqrt(r0.w);
					r1.x = dot(v3.xyz, r0.xyz);
					r1.y = dot(v4.xyz, r0.xyz);
					r1.z = dot(v5.xyz, r0.xyz);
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
					v1.xyzw = i.TEXCOORD0;
					v2.xyz = i.TEXCOORD1;
					v3.xyz = i.TEXCOORD2;
					v4.xyzw = i.TEXCOORD4;
					v5.xyz = i.TEXCOORD5;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0;
					r0.xy = v1.xy;
					r0.z = _TextureIndex.x;
					r0.xyzw = _TextureArray.Sample(sampler_TextureArray, r0.xyz).xyzw;
					r1.xyz = r0.xyz * _Color.xyz;
					o1.w = -_Glossiness.x + 1.0;
					r2.xyzw = _OcclusionMap.Sample(sampler_OcclusionMap, v1.zw).xyzw;
					r0.w = r2.y + -1.0;
					r2.w = _OcclusionStrength.x * r0.w + 1.0;
					r0.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r0.w) != 0u)
					{
						r0.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r3.xyz = v3.yyy * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r3.xyz = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v3.xxx + r3.xyz;
						r3.xyz = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v3.zzz + r3.xyz;
						r3.xyz = r3.xyz + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r3.xyz = (asuint(r0.www) != 0u) ? r3.xyz : v3.xyz;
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
					r3.xyz = r4.xyz + v5.xyz;
					r3.xyz = max(r3.xyz, (float3)0);
					r3.xyz = r2.www * r3.xyz;
					r0.xyz = r0.xyz * _Color.xyz + (float3)-0.04;
					o1.xyz = _Metallic.xxx * r0.xyz + (float3)0.04;
					r0.x = -_Metallic.x * 0.96 + 0.96;
					r2.xyz = r0.xxx * r1.xyz;
					r0.xyz = r3.xyz * r2.xyz;
					o3.xyz = exp2(-r0.xyz);
					o0.xyzw = r2.xyzw;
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
					v1.xyzw = i.TEXCOORD0;
					v2.xyz = i.TEXCOORD1;
					v3.xyz = i.TEXCOORD2;
					v4.xyzw = i.TEXCOORD4;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0;
					r0.xyzw = _OcclusionMap.Sample(sampler_OcclusionMap, v1.zw).xyzw;
					r0.x = r0.y + -1.0;
					o0.w = _OcclusionStrength.x * r0.x + 1.0;
					r0.xy = v1.xy;
					r0.z = _TextureIndex.x;
					r0.xyzw = _TextureArray.Sample(sampler_TextureArray, r0.xyz).xyzw;
					r1.xyz = r0.xyz * _Color.xyz;
					r0.xyz = r0.xyz * _Color.xyz + (float3)-0.04;
					o1.xyz = _Metallic.xxx * r0.xyz + (float3)0.04;
					r0.x = -_Metallic.x * 0.96 + 0.96;
					o0.xyz = r0.xxx * r1.xyz;
					o1.w = -_Glossiness.x + 1.0;
					o2.xyz = v2.xyz * (float3)0.5 + (float3)0.5;
					o2.w = 1.0;
					o3.xyzw = float4(0, 0, 0, 1.0);
			}
			#elif defined(_ALPHATEST_ON)
			void frag(v2f i, out float4 o0 : SV_Target0, out float4 o1 : SV_Target1, out float4 o2 : SV_Target2, out float4 o3 : SV_Target3)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					float4 v2 = 0;
					float4 v3 = 0;
					float4 v4 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xyzw = i.TEXCOORD0;
					v2.xyz = i.TEXCOORD1;
					v3.xyz = i.TEXCOORD2;
					v4.xyzw = i.TEXCOORD4;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0;
					r0.xy = v1.xy;
					r0.z = _TextureIndex.x;
					r0.xyzw = _TextureArray.Sample(sampler_TextureArray, r0.xyz).xyzw;
					r0.w = r0.w + -_Cutoff.x;
					r0.w = asfloat((uint)((r0.w) < (0)) * 0xffffffffu);
					if (asuint(r0.w) != 0u) discard;
					r1.xyz = r0.xyz * _Color.xyz;
					r0.xyz = r0.xyz * _Color.xyz + (float3)-0.04;
					o1.xyz = _Metallic.xxx * r0.xyz + (float3)0.04;
					r0.x = -_Metallic.x * 0.96 + 0.96;
					o0.xyz = r0.xxx * r1.xyz;
					r0.xyzw = _OcclusionMap.Sample(sampler_OcclusionMap, v1.zw).xyzw;
					r0.x = r0.y + -1.0;
					o0.w = _OcclusionStrength.x * r0.x + 1.0;
					o1.w = -_Glossiness.x + 1.0;
					o2.xyz = v2.xyz * (float3)0.5 + (float3)0.5;
					o2.w = 1.0;
					o3.xyzw = (float4)1.0;
			}
			#elif defined(_EMISSION)
			void frag(v2f i, out float4 o0 : SV_Target0, out float4 o1 : SV_Target1, out float4 o2 : SV_Target2, out float4 o3 : SV_Target3)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					float4 v2 = 0;
					float4 v3 = 0;
					float4 v4 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xyzw = i.TEXCOORD0;
					v2.xyz = i.TEXCOORD1;
					v3.xyz = i.TEXCOORD2;
					v4.xyzw = i.TEXCOORD4;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0;
					r0.xyzw = _OcclusionMap.Sample(sampler_OcclusionMap, v1.zw).xyzw;
					r0.x = r0.y + -1.0;
					o0.w = _OcclusionStrength.x * r0.x + 1.0;
					r0.x = -_Metallic.x * 0.96 + 0.96;
					r1.xy = v1.xy;
					r1.z = _TextureIndex.x;
					r1.xyzw = _TextureArray.Sample(sampler_TextureArray, r1.xyz).xyzw;
					r0.yzw = r1.xyz * _Color.xyz;
					r1.xyz = r1.www * r0.yzw;
					r2.xyz = r0.yzw * r1.www + (float3)-0.04;
					r0.yzw = r0.yzw * _EmissionColor.xyz;
					o3.xyz = exp2(-r0.yzw);
					o1.xyz = _Metallic.xxx * r2.xyz + (float3)0.04;
					o0.xyz = r0.xxx * r1.xyz;
					o1.w = -_Glossiness.x + 1.0;
					o2.xyz = v2.xyz * (float3)0.5 + (float3)0.5;
					o2.w = 1.0;
					o3.w = 1.0;
			}
			#elif defined(_METALLICGLOSSMAP)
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
					v2.xy = i.TEXCOORD1;
					v3.xyz = i.TEXCOORD2;
					v4.xyz = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD5;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0;
					r0.xyzw = _OcclusionMap.Sample(sampler_OcclusionMap, v2.xy).xyzw;
					r0.x = r0.y + -1.0;
					o0.w = _OcclusionStrength.x * r0.x + 1.0;
					r0.xy = v1.xy;
					r0.z = _TextureIndex.x;
					r0.xyzw = _TextureArray.Sample(sampler_TextureArray, r0.xyz).xyzw;
					r1.xyz = r0.xyz * _Color.xyz;
					r0.xyz = r0.xyz * _Color.xyz + (float3)-0.04;
					r2.xyzw = _MetallicGlossMap.Sample(sampler_MetallicGlossMap, v1.zw).xyzw;
					r0.w = -r2.x * 0.96 + 0.96;
					o1.xyz = r2.xxx * r0.xyz + (float3)0.04;
					o0.xyz = r0.www * r1.xyz;
					o1.w = -_Glossiness.x + 1.0;
					o2.xyz = v3.xyz * (float3)0.5 + (float3)0.5;
					o2.w = 1.0;
					o3.xyzw = (float4)1.0;
			}
			#elif defined(_NORMALMAP)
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
					v2.xy = i.TEXCOORD1;
					v3.xyzw = i.TEXCOORD2;
					v4.xyzw = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD4;
					v6.xyzw = i.TEXCOORD6;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0;
					r0.xyzw = _OcclusionMap.Sample(sampler_OcclusionMap, v2.xy).xyzw;
					r0.x = r0.y + -1.0;
					o0.w = _OcclusionStrength.x * r0.x + 1.0;
					r0.xy = v1.xy;
					r0.z = _TextureIndex.x;
					r0.xyzw = _TextureArray.Sample(sampler_TextureArray, r0.xyz).xyzw;
					r1.xyz = r0.xyz * _Color.xyz;
					r0.xyz = r0.xyz * _Color.xyz + (float3)-0.04;
					o1.xyz = _Metallic.xxx * r0.xyz + (float3)0.04;
					r0.x = -_Metallic.x * 0.96 + 0.96;
					o0.xyz = r0.xxx * r1.xyz;
					o1.w = -_Glossiness.x + 1.0;
					r0.xyzw = _BumpMap.Sample(sampler_BumpMap, v1.zw).xyzw;
					r0.x = r0.w * r0.x;
					r0.xy = r0.xy * (float2)2.0 + (float2)-1.0;
					r0.xy = r0.xy * _BumpScale.xx;
					r0.w = dot(r0.xy, r0.xy);
					r0.w = min(r0.w, 1.0);
					r0.w = -r0.w + 1.0;
					r0.z = sqrt(r0.w);
					r1.x = dot(v3.xyz, r0.xyz);
					r1.y = dot(v4.xyz, r0.xyz);
					r1.z = dot(v5.xyz, r0.xyz);
					r0.x = dot(r1.xyz, r1.xyz);
					r0.x = rsqrt(r0.x);
					r0.xyz = r0.xxx * r1.xyz;
					o2.xyz = r0.xyz * (float3)0.5 + (float3)0.5;
					o2.w = 1.0;
					o3.xyzw = (float4)1.0;
			}
			#elif defined(_SPECGLOSSMAP)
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
					v2.xy = i.TEXCOORD1;
					v3.xyz = i.TEXCOORD2;
					v4.xyz = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD5;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0;
					r0.xyzw = _OcclusionMap.Sample(sampler_OcclusionMap, v2.xy).xyzw;
					r0.x = r0.y + -1.0;
					o0.w = _OcclusionStrength.x * r0.x + 1.0;
					r0.xy = v1.xy;
					r0.z = _TextureIndex.x;
					r0.xyzw = _TextureArray.Sample(sampler_TextureArray, r0.xyz).xyzw;
					r1.xyz = r0.xyz * _Color.xyz;
					r0.xyz = r0.xyz * _Color.xyz + (float3)-0.04;
					o1.xyz = _Metallic.xxx * r0.xyz + (float3)0.04;
					r0.x = -_Metallic.x * 0.96 + 0.96;
					o0.xyz = r0.xxx * r1.xyz;
					r0.xyzw = _SpecGlossMap.Sample(sampler_SpecGlossMap, v1.zw).xyzw;
					o1.w = -r0.x + 1.0;
					o2.xyz = v3.xyz * (float3)0.5 + (float3)0.5;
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
					v1.xyzw = i.TEXCOORD0;
					v2.xyz = i.TEXCOORD1;
					v3.xyz = i.TEXCOORD2;
					v4.xyzw = i.TEXCOORD4;
					o0 = 0;
					o1 = 0;
					o2 = 0;
					o3 = 0;
					float4 r0 = 0, r1 = 0;
					r0.xyzw = _OcclusionMap.Sample(sampler_OcclusionMap, v1.zw).xyzw;
					r0.x = r0.y + -1.0;
					o0.w = _OcclusionStrength.x * r0.x + 1.0;
					r0.xy = v1.xy;
					r0.z = _TextureIndex.x;
					r0.xyzw = _TextureArray.Sample(sampler_TextureArray, r0.xyz).xyzw;
					r1.xyz = r0.xyz * _Color.xyz;
					r0.xyz = r0.xyz * _Color.xyz + (float3)-0.04;
					o1.xyz = _Metallic.xxx * r0.xyz + (float3)0.04;
					r0.x = -_Metallic.x * 0.96 + 0.96;
					o0.xyz = r0.xxx * r1.xyz;
					o1.w = -_Glossiness.x + 1.0;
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
