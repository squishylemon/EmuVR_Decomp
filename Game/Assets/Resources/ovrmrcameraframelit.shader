// Reconstructed from the original D3D11 bytecode in the Unity 2018 build of the game.
Shader "Oculus/OVRMRCameraFrameLit"
{
	Properties
	{
		_Color ("Color", Color) = (1,1,1,1)
		_MainTex ("Albedo (RGB)", 2D) = "white" {}
		_DepthTex ("Depth (cm)", 2D) = "black" {}
		_InconfidenceTex ("Inconfidence (0-100)", 2D) = "black" {}
		_Visible ("Visible", Range(0, 1)) = 1
	}
	SubShader
	{
		Tags { "QUEUE"="Transparent" "RenderType"="Transparent" }
		LOD 200
		Pass
		{
			Name "FORWARD"
			Tags { "LightMode"="ForwardBase" }
			Blend SrcAlpha OneMinusSrcAlpha
			ColorMask RGB
			ZTest LEqual
			ZWrite Off
			Cull Back
			CGPROGRAM
			#pragma vertex vert
			#pragma fragment frag
			#pragma target 4.0
			#pragma only_renderers d3d11
			#pragma multi_compile DIRECTIONAL
			#pragma multi_compile _ FOG_EXP2
			#pragma multi_compile _ LIGHTPROBE_SH
			#pragma multi_compile _ VERTEXLIGHT_ON

			Texture2D _MaskTex; SamplerState sampler_MaskTex;
			Texture2D _MainTex; SamplerState sampler_MainTex;
			Texture2D _DepthTex; SamplerState sampler_DepthTex;
			float4 _FlipParams;
			float4 _ChromaKeyColor;
			float4 _TextureDimension;
			float4 _Color;
			float _CullingDistance;
			float _ChromaKeySimilarity;
			float _ChromaKeySmoothRange;
			float _ChromaKeySpillRange;
			float _DepthVariationClamp;
			float4 _TextureWorldSize;
			float _SmoothFactor;
			float _Visible;
			float4 _LightColor0;

			#if defined(DIRECTIONAL) && defined(FOG_EXP2) && defined(LIGHTPROBE_SH) && defined(VERTEXLIGHT_ON)
			struct appdata
			{
				float4 POSITION0 : POSITION0;
				float4 TANGENT0 : TANGENT0;
				float4 NORMAL0 : NORMAL0;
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
				float3 TEXCOORD4 : TEXCOORD4;
				float TEXCOORD5 : TEXCOORD5;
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
					r2.xyz = v1.yyy * transpose(unity_ObjectToWorld)[1].yzx;
					r2.xyz = transpose(unity_ObjectToWorld)[0].yzx * v1.xxx + r2.xyz;
					r2.xyz = transpose(unity_ObjectToWorld)[2].yzx * v1.zzz + r2.xyz;
					r0.w = dot(r2.xyz, r2.xyz);
					r0.w = rsqrt(r0.w);
					r2.xyz = r0.www * r2.xyz;
					o1.x = r2.z;
					r0.w = v1.w * unity_WorldTransformParams.w;
					r3.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r3.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r3.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r2.w = dot(r3.xyz, r3.xyz);
					r2.w = rsqrt(r2.w);
					r3.xyzw = r2.wwww * r3.xyzz;
					r4.xyz = r2.xyz * r3.wxy;
					r4.xyz = r3.ywx * r2.yzx + -r4.xyz;
					r4.xyz = r0.www * r4.xyz;
					o1.y = r4.x;
					o1.w = r0.x;
					o1.z = r3.x;
					o2.x = r2.x;
					o3.x = r2.y;
					o2.y = r4.y;
					o3.y = r4.z;
					o2.w = r0.y;
					o2.z = r3.y;
					o3.w = r0.z;
					o3.z = r3.w;
					r0.w = r1.y * _ProjectionParams.x;
					r2.w = r0.w * 0.5;
					r2.xz = r1.xw * (float2)0.5;
					o4.xy = r2.zz + r2.xw;
					o4.zw = r1.zw;
					o5.w = r1.z;
					r1.xyzw = -r0.xxxx + unity_4LightPosX0.xyzw;
					r2.xyzw = -r0.yyyy + unity_4LightPosY0.xyzw;
					r0.xyzw = -r0.zzzz + unity_4LightPosZ0.xyzw;
					r4.xyzw = r3.yyyy * r2.xyzw;
					r2.xyzw = r2.xyzw * r2.xyzw;
					r2.xyzw = r1.xyzw * r1.xyzw + r2.xyzw;
					r1.xyzw = r1.xyzw * r3.xxxx + r4.xyzw;
					r1.xyzw = r0.xyzw * r3.wwzw + r1.xyzw;
					r0.xyzw = r0.xyzw * r0.xyzw + r2.xyzw;
					r0.xyzw = max(r0.xyzw, (float4)1e-06);
					r2.xyzw = rsqrt(r0.xyzw);
					r0.xyzw = r0.xyzw * unity_4LightAtten0.xyzw + (float4)1.0;
					r0.xyzw = (float4)1.0 / r0.xyzw;
					r1.xyzw = r1.xyzw * r2.xyzw;
					r1.xyzw = max(r1.xyzw, (float4)0);
					r0.xyzw = r0.xyzw * r1.xyzw;
					r1.xyz = r0.yyy * unity_LightColor[1].xyz;
					r1.xyz = unity_LightColor[0].xyz * r0.xxx + r1.xyz;
					r0.xyz = unity_LightColor[2].xyz * r0.zzz + r1.xyz;
					r0.xyz = unity_LightColor[3].xyz * r0.www + r0.xyz;
					r0.w = r3.y * r3.y;
					r0.w = r3.x * r3.x + -r0.w;
					r1.xyzw = r3.ywzx * r3.xyzw;
					r2.x = dot(unity_SHBr.xyzw, r1.xyzw);
					r2.y = dot(unity_SHBg.xyzw, r1.xyzw);
					r2.z = dot(unity_SHBb.xyzw, r1.xyzw);
					r1.xyz = unity_SHC.xyz * r0.www + r2.xyz;
					o5.xyz = r0.xyz + r1.xyz;
					o6.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xyzw;
					o.TEXCOORD2 = o3.xyzw;
					o.TEXCOORD3 = o4.xyzw;
					o.TEXCOORD4 = o5.xyz;
					o.TEXCOORD5 = o5.w;
					o.TEXCOORD7 = o6.xyzw;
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
				float4 TEXCOORD0 : TEXCOORD0;
				float4 TEXCOORD1 : TEXCOORD1;
				float4 TEXCOORD2 : TEXCOORD2;
				float4 TEXCOORD3 : TEXCOORD3;
				float3 TEXCOORD4 : TEXCOORD4;
				float TEXCOORD5 : TEXCOORD5;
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
					o1.w = r0.x;
					r2.xyz = v1.yyy * transpose(unity_ObjectToWorld)[1].yzx;
					r2.xyz = transpose(unity_ObjectToWorld)[0].yzx * v1.xxx + r2.xyz;
					r2.xyz = transpose(unity_ObjectToWorld)[2].yzx * v1.zzz + r2.xyz;
					r0.x = dot(r2.xyz, r2.xyz);
					r0.x = rsqrt(r0.x);
					r2.xyz = r0.xxx * r2.xyz;
					o1.x = r2.z;
					r3.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r3.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r3.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r0.x = dot(r3.xyz, r3.xyz);
					r0.x = rsqrt(r0.x);
					r3.xyzw = r0.xxxx * r3.xyzz;
					r4.xyz = r2.xyz * r3.wxy;
					r4.xyz = r3.ywx * r2.yzx + -r4.xyz;
					r0.x = v1.w * unity_WorldTransformParams.w;
					r4.xyz = r0.xxx * r4.xyz;
					o1.y = r4.x;
					o1.z = r3.x;
					o2.x = r2.x;
					o3.x = r2.y;
					o2.w = r0.y;
					o3.w = r0.z;
					o2.y = r4.y;
					o3.y = r4.z;
					o2.z = r3.y;
					o3.z = r3.w;
					r0.x = r1.y * _ProjectionParams.x;
					r0.w = r0.x * 0.5;
					r0.xz = r1.xw * (float2)0.5;
					o4.xy = r0.zz + r0.xw;
					o4.zw = r1.zw;
					o5.w = r1.z;
					r0.x = r3.y * r3.y;
					r0.x = r3.x * r3.x + -r0.x;
					r1.xyzw = r3.ywzx * r3.xyzw;
					r2.x = dot(unity_SHBr.xyzw, r1.xyzw);
					r2.y = dot(unity_SHBg.xyzw, r1.xyzw);
					r2.z = dot(unity_SHBb.xyzw, r1.xyzw);
					o5.xyz = unity_SHC.xyz * r0.xxx + r2.xyz;
					o6.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xyzw;
					o.TEXCOORD2 = o3.xyzw;
					o.TEXCOORD3 = o4.xyzw;
					o.TEXCOORD4 = o5.xyz;
					o.TEXCOORD5 = o5.w;
					o.TEXCOORD7 = o6.xyzw;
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
				float4 TEXCOORD0 : TEXCOORD0;
				float4 TEXCOORD1 : TEXCOORD1;
				float4 TEXCOORD2 : TEXCOORD2;
				float4 TEXCOORD3 : TEXCOORD3;
				float3 TEXCOORD4 : TEXCOORD4;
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
					r2.xyz = v1.yyy * transpose(unity_ObjectToWorld)[1].yzx;
					r2.xyz = transpose(unity_ObjectToWorld)[0].yzx * v1.xxx + r2.xyz;
					r2.xyz = transpose(unity_ObjectToWorld)[2].yzx * v1.zzz + r2.xyz;
					r0.w = dot(r2.xyz, r2.xyz);
					r0.w = rsqrt(r0.w);
					r2.xyz = r0.www * r2.xyz;
					o1.x = r2.z;
					r0.w = v1.w * unity_WorldTransformParams.w;
					r3.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r3.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r3.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r2.w = dot(r3.xyz, r3.xyz);
					r2.w = rsqrt(r2.w);
					r3.xyzw = r2.wwww * r3.xyzz;
					r4.xyz = r2.xyz * r3.wxy;
					r4.xyz = r3.ywx * r2.yzx + -r4.xyz;
					r4.xyz = r0.www * r4.xyz;
					o1.y = r4.x;
					o1.w = r0.x;
					o1.z = r3.x;
					o2.x = r2.x;
					o3.x = r2.y;
					o2.y = r4.y;
					o3.y = r4.z;
					o2.w = r0.y;
					o2.z = r3.y;
					o3.w = r0.z;
					o3.z = r3.w;
					r0.w = r1.y * _ProjectionParams.x;
					r2.w = r0.w * 0.5;
					r2.xz = r1.xw * (float2)0.5;
					o4.zw = r1.zw;
					o4.xy = r2.zz + r2.xw;
					r1.xyzw = -r0.xxxx + unity_4LightPosX0.xyzw;
					r2.xyzw = -r0.yyyy + unity_4LightPosY0.xyzw;
					r0.xyzw = -r0.zzzz + unity_4LightPosZ0.xyzw;
					r4.xyzw = r3.yyyy * r2.xyzw;
					r2.xyzw = r2.xyzw * r2.xyzw;
					r2.xyzw = r1.xyzw * r1.xyzw + r2.xyzw;
					r1.xyzw = r1.xyzw * r3.xxxx + r4.xyzw;
					r1.xyzw = r0.xyzw * r3.wwzw + r1.xyzw;
					r0.xyzw = r0.xyzw * r0.xyzw + r2.xyzw;
					r0.xyzw = max(r0.xyzw, (float4)1e-06);
					r2.xyzw = rsqrt(r0.xyzw);
					r0.xyzw = r0.xyzw * unity_4LightAtten0.xyzw + (float4)1.0;
					r0.xyzw = (float4)1.0 / r0.xyzw;
					r1.xyzw = r1.xyzw * r2.xyzw;
					r1.xyzw = max(r1.xyzw, (float4)0);
					r0.xyzw = r0.xyzw * r1.xyzw;
					r1.xyz = r0.yyy * unity_LightColor[1].xyz;
					r1.xyz = unity_LightColor[0].xyz * r0.xxx + r1.xyz;
					r0.xyz = unity_LightColor[2].xyz * r0.zzz + r1.xyz;
					r0.xyz = unity_LightColor[3].xyz * r0.www + r0.xyz;
					r0.w = r3.y * r3.y;
					r0.w = r3.x * r3.x + -r0.w;
					r1.xyzw = r3.ywzx * r3.xyzw;
					r2.x = dot(unity_SHBr.xyzw, r1.xyzw);
					r2.y = dot(unity_SHBg.xyzw, r1.xyzw);
					r2.z = dot(unity_SHBb.xyzw, r1.xyzw);
					r1.xyz = unity_SHC.xyz * r0.www + r2.xyz;
					o5.xyz = r0.xyz + r1.xyz;
					o6.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xyzw;
					o.TEXCOORD2 = o3.xyzw;
					o.TEXCOORD3 = o4.xyzw;
					o.TEXCOORD4 = o5.xyz;
					o.TEXCOORD7 = o6.xyzw;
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
				float4 TEXCOORD0 : TEXCOORD0;
				float4 TEXCOORD1 : TEXCOORD1;
				float4 TEXCOORD2 : TEXCOORD2;
				float4 TEXCOORD3 : TEXCOORD3;
				float TEXCOORD5 : TEXCOORD5;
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
					o1.w = r0.x;
					r2.y = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r2.z = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r2.x = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r0.x = dot(r2.xyz, r2.xyz);
					r0.x = rsqrt(r0.x);
					r2.xyz = r0.xxx * r2.xyz;
					r3.xyz = v1.yyy * transpose(unity_ObjectToWorld)[1].yzx;
					r3.xyz = transpose(unity_ObjectToWorld)[0].yzx * v1.xxx + r3.xyz;
					r3.xyz = transpose(unity_ObjectToWorld)[2].yzx * v1.zzz + r3.xyz;
					r0.x = dot(r3.xyz, r3.xyz);
					r0.x = rsqrt(r0.x);
					r3.xyz = r0.xxx * r3.xyz;
					r4.xyz = r2.xyz * r3.xyz;
					r4.xyz = r2.zxy * r3.yzx + -r4.xyz;
					r0.x = v1.w * unity_WorldTransformParams.w;
					r4.xyz = r0.xxx * r4.xyz;
					o1.y = r4.x;
					o1.x = r3.z;
					o1.z = r2.y;
					o2.x = r3.x;
					o3.x = r3.y;
					o2.z = r2.z;
					o3.z = r2.x;
					o2.w = r0.y;
					o3.w = r0.z;
					o2.y = r4.y;
					o3.y = r4.z;
					r0.x = r1.y * _ProjectionParams.x;
					r0.w = r0.x * 0.5;
					r0.xz = r1.xw * (float2)0.5;
					o4.xy = r0.zz + r0.xw;
					o4.zw = r1.zw;
					o5.x = r1.z;
					o6.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xyzw;
					o.TEXCOORD2 = o3.xyzw;
					o.TEXCOORD3 = o4.xyzw;
					o.TEXCOORD5 = o5.x;
					o.TEXCOORD7 = o6.xyzw;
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
				float4 TEXCOORD0 : TEXCOORD0;
				float4 TEXCOORD1 : TEXCOORD1;
				float4 TEXCOORD2 : TEXCOORD2;
				float4 TEXCOORD3 : TEXCOORD3;
				float3 TEXCOORD4 : TEXCOORD4;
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
					o1.w = r0.x;
					r2.xyz = v1.yyy * transpose(unity_ObjectToWorld)[1].yzx;
					r2.xyz = transpose(unity_ObjectToWorld)[0].yzx * v1.xxx + r2.xyz;
					r2.xyz = transpose(unity_ObjectToWorld)[2].yzx * v1.zzz + r2.xyz;
					r0.x = dot(r2.xyz, r2.xyz);
					r0.x = rsqrt(r0.x);
					r2.xyz = r0.xxx * r2.xyz;
					o1.x = r2.z;
					r3.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r3.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r3.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r0.x = dot(r3.xyz, r3.xyz);
					r0.x = rsqrt(r0.x);
					r3.xyzw = r0.xxxx * r3.xyzz;
					r4.xyz = r2.xyz * r3.wxy;
					r4.xyz = r3.ywx * r2.yzx + -r4.xyz;
					r0.x = v1.w * unity_WorldTransformParams.w;
					r4.xyz = r0.xxx * r4.xyz;
					o1.y = r4.x;
					o1.z = r3.x;
					o2.x = r2.x;
					o3.x = r2.y;
					o2.w = r0.y;
					o3.w = r0.z;
					o2.y = r4.y;
					o3.y = r4.z;
					o2.z = r3.y;
					o3.z = r3.w;
					r0.x = r1.y * _ProjectionParams.x;
					r0.w = r0.x * 0.5;
					r0.xz = r1.xw * (float2)0.5;
					o4.zw = r1.zw;
					o4.xy = r0.zz + r0.xw;
					r0.x = r3.y * r3.y;
					r0.x = r3.x * r3.x + -r0.x;
					r1.xyzw = r3.ywzx * r3.xyzw;
					r2.x = dot(unity_SHBr.xyzw, r1.xyzw);
					r2.y = dot(unity_SHBg.xyzw, r1.xyzw);
					r2.z = dot(unity_SHBb.xyzw, r1.xyzw);
					o5.xyz = unity_SHC.xyz * r0.xxx + r2.xyz;
					o6.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xyzw;
					o.TEXCOORD2 = o3.xyzw;
					o.TEXCOORD3 = o4.xyzw;
					o.TEXCOORD4 = o5.xyz;
					o.TEXCOORD7 = o6.xyzw;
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
				float4 TEXCOORD0 : TEXCOORD0;
				float4 TEXCOORD1 : TEXCOORD1;
				float4 TEXCOORD2 : TEXCOORD2;
				float4 TEXCOORD3 : TEXCOORD3;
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
					o1.w = r0.x;
					r2.y = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r2.z = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r2.x = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r0.x = dot(r2.xyz, r2.xyz);
					r0.x = rsqrt(r0.x);
					r2.xyz = r0.xxx * r2.xyz;
					r3.xyz = v1.yyy * transpose(unity_ObjectToWorld)[1].yzx;
					r3.xyz = transpose(unity_ObjectToWorld)[0].yzx * v1.xxx + r3.xyz;
					r3.xyz = transpose(unity_ObjectToWorld)[2].yzx * v1.zzz + r3.xyz;
					r0.x = dot(r3.xyz, r3.xyz);
					r0.x = rsqrt(r0.x);
					r3.xyz = r0.xxx * r3.xyz;
					r4.xyz = r2.xyz * r3.xyz;
					r4.xyz = r2.zxy * r3.yzx + -r4.xyz;
					r0.x = v1.w * unity_WorldTransformParams.w;
					r4.xyz = r0.xxx * r4.xyz;
					o1.y = r4.x;
					o1.x = r3.z;
					o1.z = r2.y;
					o2.x = r3.x;
					o3.x = r3.y;
					o2.z = r2.z;
					o3.z = r2.x;
					o2.w = r0.y;
					o3.w = r0.z;
					o2.y = r4.y;
					o3.y = r4.z;
					r0.x = r1.y * _ProjectionParams.x;
					r0.w = r0.x * 0.5;
					r0.xz = r1.xw * (float2)0.5;
					o4.zw = r1.zw;
					o4.xy = r0.zz + r0.xw;
					o5.xyzw = (float4)0;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyzw;
					o.TEXCOORD1 = o2.xyzw;
					o.TEXCOORD2 = o3.xyzw;
					o.TEXCOORD3 = o4.xyzw;
					o.TEXCOORD7 = o5.xyzw;
					return o;
			}
			#endif

			#if defined(DIRECTIONAL) && defined(FOG_EXP2) && defined(LIGHTPROBE_SH)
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
					v1.xyzw = i.TEXCOORD0;
					v2.xyzw = i.TEXCOORD1;
					v3.xyzw = i.TEXCOORD2;
					v4.xyzw = i.TEXCOORD3;
					v5.xyz = i.TEXCOORD4;
					v5.w = i.TEXCOORD5;
					v6.xyzw = i.TEXCOORD7;
					o0 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0;
					r0.xy = v4.yx / v4.ww;
					r0.zw = asfloat((uint2)(((float2)0) < (_FlipParams.xy)) * 0xffffffffu);
					r1.xy = -r0.xy + (float2)1.0;
					r0.x = (asuint(r0.z) != 0u) ? r1.y : r0.y;
					r0.z = -r1.x + 1.0;
					r0.y = (asuint(r0.w) != 0u) ? r0.z : r1.x;
					r1.xyzw = _MaskTex.Sample(sampler_MaskTex, r0.xy).xyzw;
					r0.z = asfloat((uint)((r1.x) == (0)) * 0xffffffffu);
					if (asuint(r0.z) != 0u) discard;
					r0.z = _ChromaKeyColor.y * 0.33609;
					r0.z = _ChromaKeyColor.x * -0.09991 + -r0.z;
					r1.x = _ChromaKeyColor.z * 0.436 + r0.z;
					r0.z = _ChromaKeyColor.y * 0.55861;
					r0.z = _ChromaKeyColor.x * 0.615 + -r0.z;
					r1.y = -_ChromaKeyColor.z * 0.05639 + r0.z;
					r0.zw = (float2)0;
					while (true)
					{
						r1.z = asfloat((uint)((asint(r0.w)) >= (3)) * 0xffffffffu);
						if (asuint(r1.z) != 0u) break;
						r1.z = (float)asint(r0.w);
						r2.x = r1.z + -1.0;
						r1.z = r0.z;
						r1.w = 0;
						while (true)
						{
							r2.z = asfloat((uint)((asint(r1.w)) >= (3)) * 0xffffffffu);
							if (asuint(r2.z) != 0u) break;
							r2.z = (float)asint(r1.w);
							r2.y = r2.z + -1.0;
							r2.yz = r2.xy * _TextureDimension.zw + r0.xy;
							r3.xyzw = _MainTex.Sample(sampler_MainTex, r2.yz).xyzw;
							r3.xyzw = r3.xyzx * _Color.xyzx;
							r2.y = dot(r3.wyz, float3(0.2126, 0.7152, 0.0722));
							r2.z = r3.y * 0.33609;
							r2.z = r3.x * -0.09991 + -r2.z;
							r4.x = r3.z * 0.436 + r2.z;
							r2.z = r3.y * 0.55861;
							r2.z = r3.w * 0.615 + -r2.z;
							r4.y = -r3.z * 0.05639 + r2.z;
							r2.zw = -r1.xy + r4.xy;
							r2.z = dot(r2.zw, r2.zw);
							r2.z = sqrt(r2.z);
							r2.y = saturate(r2.y + -0.9);
							r2.y = r2.y + r2.z;
							r1.z = r1.z + r2.y;
							r1.w = asfloat(asint(r1.w) + 1);
						}
						r0.z = r1.z;
						r0.w = asfloat(asint(r0.w) + 1);
					}
					r1.xyzw = _DepthTex.Sample(sampler_DepthTex, r0.xy).xyzw;
					r0.w = r1.x * 0.01;
					r0.w = asfloat((uint)((_CullingDistance.x) < (r0.w)) * 0xffffffffu);
					if (asuint(r0.w) != 0u) discard;
					r1.xyzw = _MainTex.Sample(sampler_MainTex, r0.xy).xyzw;
					r2.xyz = r1.xyz * _Color.xyz;
					r0.z = r0.z * 0.11111111 + -_ChromaKeySimilarity.x;
					r3.xy = (float2)1.0 / float2(_ChromaKeySmoothRange.x, _ChromaKeySpillRange.x);
					r0.zw = saturate(r0.zz * r3.xy);
					r3.xy = r0.zw * (float2)-2.0 + (float2)3.0;
					r0.zw = r0.zw * r0.zw;
					r0.zw = r0.zw * r3.xy;
					r3.xy = r0.zw * r0.zw;
					r0.z = r0.w * r3.y;
					r0.w = dot(r2.xyz, float3(0.2126, 0.7152, 0.0722));
					r1.xyz = r1.xyz * _Color.xyz + -r0.www;
					r1.xyz = r0.zzz * r1.xyz + r0.www;
					r2.xw = _TextureDimension.zw;
					r2.yz = (float2)0;
					r4.xyzw = r0.xyxy + r2.xyzw;
					r5.xyzw = _DepthTex.Sample(sampler_DepthTex, r4.xy).xyzw;
					r0.xyzw = r0.xyxy + -r2.xyzw;
					r2.xyzw = _DepthTex.Sample(sampler_DepthTex, r0.xy).xyzw;
					r0.x = r2.x * 0.01;
					r0.x = r5.x * 0.01 + -r0.x;
					r2.xyzw = _DepthTex.Sample(sampler_DepthTex, r4.zw).xyzw;
					r4.xyzw = _DepthTex.Sample(sampler_DepthTex, r0.zw).xyzw;
					r0.y = r4.x * 0.01;
					r0.y = r2.x * 0.01 + -r0.y;
					r0.x = max(r0.x, -_DepthVariationClamp.x);
					r2.y = min(r0.x, _DepthVariationClamp.x);
					r0.x = max(r0.y, -_DepthVariationClamp.x);
					r2.x = min(r0.x, _DepthVariationClamp.x);
					r0.xy = _TextureDimension.zw * _TextureWorldSize.xy;
					r4.z = dot(r0.xx, _SmoothFactor.xx);
					r2.z = dot(r0.yy, _SmoothFactor.xx);
					r4.xy = (float2)0;
					r2.w = r4.z;
					r0.xy = r2.zx * r2.yw;
					r0.z = 0;
					r0.xyz = r4.xyz * r2.xyz + -r0.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					r2.w = r3.x * _Visible.x;
					r0.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r0.w) != 0u)
					{
						r1.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r3.xyz = v2.www * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r3.xyz = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v1.www + r3.xyz;
						r3.xyz = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v3.www + r3.xyz;
						r3.xyz = r3.xyz + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r4.y = v1.w;
						r4.z = v2.w;
						r4.w = v3.w;
						r3.xyz = (asuint(r1.www) != 0u) ? r3.xyz : r4.yzw;
						r3.xyz = r3.xyz + -unity_ProbeVolumeMin.xyz;
						r3.yzw = r3.xyz * unity_ProbeVolumeSizeInv.xyz;
						r1.w = r3.y * 0.25 + 0.75;
						r3.y = unity_ProbeVolumeParams.z * 0.5 + 0.75;
						r3.x = max(r1.w, r3.y);
						r3.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r3.xzw).xyzw;
					}
					else
					{
						r3.xyzw = (float4)1.0;
					}
					r1.w = saturate(dot(r3.xyzw, unity_OcclusionMaskSelector.xyzw));
					r3.x = dot(v1.xyz, r0.xyz);
					r3.y = dot(v2.xyz, r0.xyz);
					r3.z = dot(v3.xyz, r0.xyz);
					r0.x = dot(r3.xyz, r3.xyz);
					r0.x = rsqrt(r0.x);
					r3.xyz = r0.xxx * r3.xyz;
					r0.xyz = r1.www * _LightColor0.xyz;
					if (asuint(r0.w) != 0u)
					{
						r0.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r4.xyz = v2.www * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r4.xyz = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v1.www + r4.xyz;
						r4.xyz = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v3.www + r4.xyz;
						r4.xyz = r4.xyz + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r5.y = v1.w;
						r5.z = v2.w;
						r5.w = v3.w;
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
					r4.xyz = r5.xyz + v5.xyz;
					r4.xyz = max(r4.xyz, (float3)0);
					r0.w = dot(r3.xyz, _WorldSpaceLightPos0.xyz);
					r0.w = max(r0.w, 0);
					r0.xyz = r0.xyz * r1.xyz;
					r1.xyz = r1.xyz * r4.xyz;
					r0.xyz = r0.xyz * r0.www + r1.xyz;
					r0.w = v5.w / _ProjectionParams.y;
					r0.w = -r0.w + 1.0;
					r0.w = r0.w * _ProjectionParams.z;
					r0.w = max(r0.w, 0);
					r0.w = r0.w * unity_FogParams.x;
					r0.w = r0.w * -r0.w;
					r0.w = exp2(r0.w);
					r0.xyz = r0.xyz + -unity_FogColor.xyz;
					r2.xyz = r0.www * r0.xyz + unity_FogColor.xyz;
					o0.xyzw = r2.xyzw;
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
					v1.xyzw = i.TEXCOORD0;
					v2.xyzw = i.TEXCOORD1;
					v3.xyzw = i.TEXCOORD2;
					v4.xyzw = i.TEXCOORD3;
					v5.x = i.TEXCOORD5;
					v6.xyzw = i.TEXCOORD7;
					o0 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0;
					r0.xy = v4.yx / v4.ww;
					r0.zw = asfloat((uint2)(((float2)0) < (_FlipParams.xy)) * 0xffffffffu);
					r1.xy = -r0.xy + (float2)1.0;
					r0.x = (asuint(r0.z) != 0u) ? r1.y : r0.y;
					r0.z = -r1.x + 1.0;
					r0.y = (asuint(r0.w) != 0u) ? r0.z : r1.x;
					r1.xyzw = _MaskTex.Sample(sampler_MaskTex, r0.xy).xyzw;
					r0.z = asfloat((uint)((r1.x) == (0)) * 0xffffffffu);
					if (asuint(r0.z) != 0u) discard;
					r0.z = _ChromaKeyColor.y * 0.33609;
					r0.z = _ChromaKeyColor.x * -0.09991 + -r0.z;
					r1.x = _ChromaKeyColor.z * 0.436 + r0.z;
					r0.z = _ChromaKeyColor.y * 0.55861;
					r0.z = _ChromaKeyColor.x * 0.615 + -r0.z;
					r1.y = -_ChromaKeyColor.z * 0.05639 + r0.z;
					r0.zw = (float2)0;
					while (true)
					{
						r1.z = asfloat((uint)((asint(r0.w)) >= (3)) * 0xffffffffu);
						if (asuint(r1.z) != 0u) break;
						r1.z = (float)asint(r0.w);
						r2.x = r1.z + -1.0;
						r1.z = r0.z;
						r1.w = 0;
						while (true)
						{
							r2.z = asfloat((uint)((asint(r1.w)) >= (3)) * 0xffffffffu);
							if (asuint(r2.z) != 0u) break;
							r2.z = (float)asint(r1.w);
							r2.y = r2.z + -1.0;
							r2.yz = r2.xy * _TextureDimension.zw + r0.xy;
							r3.xyzw = _MainTex.Sample(sampler_MainTex, r2.yz).xyzw;
							r3.xyzw = r3.xyzx * _Color.xyzx;
							r2.y = dot(r3.wyz, float3(0.2126, 0.7152, 0.0722));
							r2.z = r3.y * 0.33609;
							r2.z = r3.x * -0.09991 + -r2.z;
							r4.x = r3.z * 0.436 + r2.z;
							r2.z = r3.y * 0.55861;
							r2.z = r3.w * 0.615 + -r2.z;
							r4.y = -r3.z * 0.05639 + r2.z;
							r2.zw = -r1.xy + r4.xy;
							r2.z = dot(r2.zw, r2.zw);
							r2.z = sqrt(r2.z);
							r2.y = saturate(r2.y + -0.9);
							r2.y = r2.y + r2.z;
							r1.z = r1.z + r2.y;
							r1.w = asfloat(asint(r1.w) + 1);
						}
						r0.z = r1.z;
						r0.w = asfloat(asint(r0.w) + 1);
					}
					r1.xyzw = _DepthTex.Sample(sampler_DepthTex, r0.xy).xyzw;
					r0.w = r1.x * 0.01;
					r0.w = asfloat((uint)((_CullingDistance.x) < (r0.w)) * 0xffffffffu);
					if (asuint(r0.w) != 0u) discard;
					r1.xyzw = _MainTex.Sample(sampler_MainTex, r0.xy).xyzw;
					r2.xyz = r1.xyz * _Color.xyz;
					r0.z = r0.z * 0.11111111 + -_ChromaKeySimilarity.x;
					r3.xy = (float2)1.0 / float2(_ChromaKeySmoothRange.x, _ChromaKeySpillRange.x);
					r0.zw = saturate(r0.zz * r3.xy);
					r3.xy = r0.zw * (float2)-2.0 + (float2)3.0;
					r0.zw = r0.zw * r0.zw;
					r0.zw = r0.zw * r3.xy;
					r3.xy = r0.zw * r0.zw;
					r0.z = r0.w * r3.y;
					r0.w = dot(r2.xyz, float3(0.2126, 0.7152, 0.0722));
					r1.xyz = r1.xyz * _Color.xyz + -r0.www;
					r1.xyz = r0.zzz * r1.xyz + r0.www;
					r2.xw = _TextureDimension.zw;
					r2.yz = (float2)0;
					r4.xyzw = r0.xyxy + r2.xyzw;
					r5.xyzw = _DepthTex.Sample(sampler_DepthTex, r4.xy).xyzw;
					r0.xyzw = r0.xyxy + -r2.xyzw;
					r2.xyzw = _DepthTex.Sample(sampler_DepthTex, r0.xy).xyzw;
					r0.x = r2.x * 0.01;
					r0.x = r5.x * 0.01 + -r0.x;
					r2.xyzw = _DepthTex.Sample(sampler_DepthTex, r4.zw).xyzw;
					r4.xyzw = _DepthTex.Sample(sampler_DepthTex, r0.zw).xyzw;
					r0.y = r4.x * 0.01;
					r0.y = r2.x * 0.01 + -r0.y;
					r0.x = max(r0.x, -_DepthVariationClamp.x);
					r2.y = min(r0.x, _DepthVariationClamp.x);
					r0.x = max(r0.y, -_DepthVariationClamp.x);
					r2.x = min(r0.x, _DepthVariationClamp.x);
					r0.xy = _TextureDimension.zw * _TextureWorldSize.xy;
					r4.z = dot(r0.xx, _SmoothFactor.xx);
					r2.z = dot(r0.yy, _SmoothFactor.xx);
					r4.xy = (float2)0;
					r2.w = r4.z;
					r0.xy = r2.zx * r2.yw;
					r0.z = 0;
					r0.xyz = r4.xyz * r2.xyz + -r0.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					r2.w = r3.x * _Visible.x;
					r0.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r0.w) != 0u)
					{
						r0.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r3.xyz = v2.www * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r3.xyz = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v1.www + r3.xyz;
						r3.xyz = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v3.www + r3.xyz;
						r3.xyz = r3.xyz + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r4.y = v1.w;
						r4.z = v2.w;
						r4.w = v3.w;
						r3.xyz = (asuint(r0.www) != 0u) ? r3.xyz : r4.yzw;
						r3.xyz = r3.xyz + -unity_ProbeVolumeMin.xyz;
						r3.yzw = r3.xyz * unity_ProbeVolumeSizeInv.xyz;
						r0.w = r3.y * 0.25 + 0.75;
						r1.w = unity_ProbeVolumeParams.z * 0.5 + 0.75;
						r3.x = max(r0.w, r1.w);
						r3.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r3.xzw).xyzw;
					}
					else
					{
						r3.xyzw = (float4)1.0;
					}
					r0.w = saturate(dot(r3.xyzw, unity_OcclusionMaskSelector.xyzw));
					r3.x = dot(v1.xyz, r0.xyz);
					r3.y = dot(v2.xyz, r0.xyz);
					r3.z = dot(v3.xyz, r0.xyz);
					r0.x = dot(r3.xyz, r3.xyz);
					r0.x = rsqrt(r0.x);
					r0.xyz = r0.xxx * r3.xyz;
					r3.xyz = r0.www * _LightColor0.xyz;
					r0.x = dot(r0.xyz, _WorldSpaceLightPos0.xyz);
					r0.x = max(r0.x, 0);
					r0.yzw = r1.xyz * r3.xyz;
					r1.x = v5.x / _ProjectionParams.y;
					r1.x = -r1.x + 1.0;
					r1.x = r1.x * _ProjectionParams.z;
					r1.x = max(r1.x, 0);
					r1.x = r1.x * unity_FogParams.x;
					r1.x = r1.x * -r1.x;
					r1.x = exp2(r1.x);
					r0.xyz = r0.yzw * r0.xxx + -unity_FogColor.xyz;
					r2.xyz = r1.xxx * r0.xyz + unity_FogColor.xyz;
					o0.xyzw = r2.xyzw;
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
					v0.xyzw = i.SV_POSITION;
					v1.xyzw = i.TEXCOORD0;
					v2.xyzw = i.TEXCOORD1;
					v3.xyzw = i.TEXCOORD2;
					v4.xyzw = i.TEXCOORD3;
					v5.xyz = i.TEXCOORD4;
					v6.xyzw = i.TEXCOORD7;
					o0 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0;
					r0.xy = v4.yx / v4.ww;
					r0.zw = asfloat((uint2)(((float2)0) < (_FlipParams.xy)) * 0xffffffffu);
					r1.xy = -r0.xy + (float2)1.0;
					r0.x = (asuint(r0.z) != 0u) ? r1.y : r0.y;
					r0.z = -r1.x + 1.0;
					r0.y = (asuint(r0.w) != 0u) ? r0.z : r1.x;
					r1.xyzw = _MaskTex.Sample(sampler_MaskTex, r0.xy).xyzw;
					r0.z = asfloat((uint)((r1.x) == (0)) * 0xffffffffu);
					if (asuint(r0.z) != 0u) discard;
					r0.z = _ChromaKeyColor.y * 0.33609;
					r0.z = _ChromaKeyColor.x * -0.09991 + -r0.z;
					r1.x = _ChromaKeyColor.z * 0.436 + r0.z;
					r0.z = _ChromaKeyColor.y * 0.55861;
					r0.z = _ChromaKeyColor.x * 0.615 + -r0.z;
					r1.y = -_ChromaKeyColor.z * 0.05639 + r0.z;
					r0.zw = (float2)0;
					while (true)
					{
						r1.z = asfloat((uint)((asint(r0.w)) >= (3)) * 0xffffffffu);
						if (asuint(r1.z) != 0u) break;
						r1.z = (float)asint(r0.w);
						r2.x = r1.z + -1.0;
						r1.z = r0.z;
						r1.w = 0;
						while (true)
						{
							r2.z = asfloat((uint)((asint(r1.w)) >= (3)) * 0xffffffffu);
							if (asuint(r2.z) != 0u) break;
							r2.z = (float)asint(r1.w);
							r2.y = r2.z + -1.0;
							r2.yz = r2.xy * _TextureDimension.zw + r0.xy;
							r3.xyzw = _MainTex.Sample(sampler_MainTex, r2.yz).xyzw;
							r3.xyzw = r3.xyzx * _Color.xyzx;
							r2.y = dot(r3.wyz, float3(0.2126, 0.7152, 0.0722));
							r2.z = r3.y * 0.33609;
							r2.z = r3.x * -0.09991 + -r2.z;
							r4.x = r3.z * 0.436 + r2.z;
							r2.z = r3.y * 0.55861;
							r2.z = r3.w * 0.615 + -r2.z;
							r4.y = -r3.z * 0.05639 + r2.z;
							r2.zw = -r1.xy + r4.xy;
							r2.z = dot(r2.zw, r2.zw);
							r2.z = sqrt(r2.z);
							r2.y = saturate(r2.y + -0.9);
							r2.y = r2.y + r2.z;
							r1.z = r1.z + r2.y;
							r1.w = asfloat(asint(r1.w) + 1);
						}
						r0.z = r1.z;
						r0.w = asfloat(asint(r0.w) + 1);
					}
					r1.xyzw = _DepthTex.Sample(sampler_DepthTex, r0.xy).xyzw;
					r0.w = r1.x * 0.01;
					r0.w = asfloat((uint)((_CullingDistance.x) < (r0.w)) * 0xffffffffu);
					if (asuint(r0.w) != 0u) discard;
					r1.xyzw = _MainTex.Sample(sampler_MainTex, r0.xy).xyzw;
					r2.xyz = r1.xyz * _Color.xyz;
					r0.z = r0.z * 0.11111111 + -_ChromaKeySimilarity.x;
					r3.xy = (float2)1.0 / float2(_ChromaKeySmoothRange.x, _ChromaKeySpillRange.x);
					r0.zw = saturate(r0.zz * r3.xy);
					r3.xy = r0.zw * (float2)-2.0 + (float2)3.0;
					r0.zw = r0.zw * r0.zw;
					r0.zw = r0.zw * r3.xy;
					r3.xy = r0.zw * r0.zw;
					r0.z = r0.w * r3.y;
					r0.w = dot(r2.xyz, float3(0.2126, 0.7152, 0.0722));
					r1.xyz = r1.xyz * _Color.xyz + -r0.www;
					r1.xyz = r0.zzz * r1.xyz + r0.www;
					r2.xw = _TextureDimension.zw;
					r2.yz = (float2)0;
					r4.xyzw = r0.xyxy + r2.xyzw;
					r5.xyzw = _DepthTex.Sample(sampler_DepthTex, r4.xy).xyzw;
					r0.xyzw = r0.xyxy + -r2.xyzw;
					r2.xyzw = _DepthTex.Sample(sampler_DepthTex, r0.xy).xyzw;
					r0.x = r2.x * 0.01;
					r0.x = r5.x * 0.01 + -r0.x;
					r2.xyzw = _DepthTex.Sample(sampler_DepthTex, r4.zw).xyzw;
					r4.xyzw = _DepthTex.Sample(sampler_DepthTex, r0.zw).xyzw;
					r0.y = r4.x * 0.01;
					r0.y = r2.x * 0.01 + -r0.y;
					r0.x = max(r0.x, -_DepthVariationClamp.x);
					r2.y = min(r0.x, _DepthVariationClamp.x);
					r0.x = max(r0.y, -_DepthVariationClamp.x);
					r2.x = min(r0.x, _DepthVariationClamp.x);
					r0.xy = _TextureDimension.zw * _TextureWorldSize.xy;
					r4.z = dot(r0.xx, _SmoothFactor.xx);
					r2.z = dot(r0.yy, _SmoothFactor.xx);
					r4.xy = (float2)0;
					r2.w = r4.z;
					r0.xy = r2.zx * r2.yw;
					r0.z = 0;
					r0.xyz = r4.xyz * r2.xyz + -r0.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					r2.w = r3.x * _Visible.x;
					r0.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r0.w) != 0u)
					{
						r1.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r3.xyz = v2.www * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r3.xyz = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v1.www + r3.xyz;
						r3.xyz = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v3.www + r3.xyz;
						r3.xyz = r3.xyz + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r4.y = v1.w;
						r4.z = v2.w;
						r4.w = v3.w;
						r3.xyz = (asuint(r1.www) != 0u) ? r3.xyz : r4.yzw;
						r3.xyz = r3.xyz + -unity_ProbeVolumeMin.xyz;
						r3.yzw = r3.xyz * unity_ProbeVolumeSizeInv.xyz;
						r1.w = r3.y * 0.25 + 0.75;
						r3.y = unity_ProbeVolumeParams.z * 0.5 + 0.75;
						r3.x = max(r1.w, r3.y);
						r3.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r3.xzw).xyzw;
					}
					else
					{
						r3.xyzw = (float4)1.0;
					}
					r1.w = saturate(dot(r3.xyzw, unity_OcclusionMaskSelector.xyzw));
					r3.x = dot(v1.xyz, r0.xyz);
					r3.y = dot(v2.xyz, r0.xyz);
					r3.z = dot(v3.xyz, r0.xyz);
					r0.x = dot(r3.xyz, r3.xyz);
					r0.x = rsqrt(r0.x);
					r3.xyz = r0.xxx * r3.xyz;
					r0.xyz = r1.www * _LightColor0.xyz;
					if (asuint(r0.w) != 0u)
					{
						r0.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r4.xyz = v2.www * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r4.xyz = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v1.www + r4.xyz;
						r4.xyz = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v3.www + r4.xyz;
						r4.xyz = r4.xyz + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r5.y = v1.w;
						r5.z = v2.w;
						r5.w = v3.w;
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
					r4.xyz = r5.xyz + v5.xyz;
					r4.xyz = max(r4.xyz, (float3)0);
					r0.w = dot(r3.xyz, _WorldSpaceLightPos0.xyz);
					r0.w = max(r0.w, 0);
					r0.xyz = r0.xyz * r1.xyz;
					r1.xyz = r1.xyz * r4.xyz;
					r2.xyz = r0.xyz * r0.www + r1.xyz;
					o0.xyzw = r2.xyzw;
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
					v0.xyzw = i.SV_POSITION;
					v1.xyzw = i.TEXCOORD0;
					v2.xyzw = i.TEXCOORD1;
					v3.xyzw = i.TEXCOORD2;
					v4.xyzw = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD7;
					o0 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0;
					r0.xy = v4.yx / v4.ww;
					r0.zw = asfloat((uint2)(((float2)0) < (_FlipParams.xy)) * 0xffffffffu);
					r1.xy = -r0.xy + (float2)1.0;
					r0.x = (asuint(r0.z) != 0u) ? r1.y : r0.y;
					r0.z = -r1.x + 1.0;
					r0.y = (asuint(r0.w) != 0u) ? r0.z : r1.x;
					r1.xyzw = _MaskTex.Sample(sampler_MaskTex, r0.xy).xyzw;
					r0.z = asfloat((uint)((r1.x) == (0)) * 0xffffffffu);
					if (asuint(r0.z) != 0u) discard;
					r0.z = _ChromaKeyColor.y * 0.33609;
					r0.z = _ChromaKeyColor.x * -0.09991 + -r0.z;
					r1.x = _ChromaKeyColor.z * 0.436 + r0.z;
					r0.z = _ChromaKeyColor.y * 0.55861;
					r0.z = _ChromaKeyColor.x * 0.615 + -r0.z;
					r1.y = -_ChromaKeyColor.z * 0.05639 + r0.z;
					r0.zw = (float2)0;
					while (true)
					{
						r1.z = asfloat((uint)((asint(r0.w)) >= (3)) * 0xffffffffu);
						if (asuint(r1.z) != 0u) break;
						r1.z = (float)asint(r0.w);
						r2.x = r1.z + -1.0;
						r1.z = r0.z;
						r1.w = 0;
						while (true)
						{
							r2.z = asfloat((uint)((asint(r1.w)) >= (3)) * 0xffffffffu);
							if (asuint(r2.z) != 0u) break;
							r2.z = (float)asint(r1.w);
							r2.y = r2.z + -1.0;
							r2.yz = r2.xy * _TextureDimension.zw + r0.xy;
							r3.xyzw = _MainTex.Sample(sampler_MainTex, r2.yz).xyzw;
							r3.xyzw = r3.xyzx * _Color.xyzx;
							r2.y = dot(r3.wyz, float3(0.2126, 0.7152, 0.0722));
							r2.z = r3.y * 0.33609;
							r2.z = r3.x * -0.09991 + -r2.z;
							r4.x = r3.z * 0.436 + r2.z;
							r2.z = r3.y * 0.55861;
							r2.z = r3.w * 0.615 + -r2.z;
							r4.y = -r3.z * 0.05639 + r2.z;
							r2.zw = -r1.xy + r4.xy;
							r2.z = dot(r2.zw, r2.zw);
							r2.z = sqrt(r2.z);
							r2.y = saturate(r2.y + -0.9);
							r2.y = r2.y + r2.z;
							r1.z = r1.z + r2.y;
							r1.w = asfloat(asint(r1.w) + 1);
						}
						r0.z = r1.z;
						r0.w = asfloat(asint(r0.w) + 1);
					}
					r1.xyzw = _DepthTex.Sample(sampler_DepthTex, r0.xy).xyzw;
					r0.w = r1.x * 0.01;
					r0.w = asfloat((uint)((_CullingDistance.x) < (r0.w)) * 0xffffffffu);
					if (asuint(r0.w) != 0u) discard;
					r1.xyzw = _MainTex.Sample(sampler_MainTex, r0.xy).xyzw;
					r2.xyz = r1.xyz * _Color.xyz;
					r0.z = r0.z * 0.11111111 + -_ChromaKeySimilarity.x;
					r3.xy = (float2)1.0 / float2(_ChromaKeySmoothRange.x, _ChromaKeySpillRange.x);
					r0.zw = saturate(r0.zz * r3.xy);
					r3.xy = r0.zw * (float2)-2.0 + (float2)3.0;
					r0.zw = r0.zw * r0.zw;
					r0.zw = r0.zw * r3.xy;
					r3.xy = r0.zw * r0.zw;
					r0.z = r0.w * r3.y;
					r0.w = dot(r2.xyz, float3(0.2126, 0.7152, 0.0722));
					r1.xyz = r1.xyz * _Color.xyz + -r0.www;
					r1.xyz = r0.zzz * r1.xyz + r0.www;
					r2.xw = _TextureDimension.zw;
					r2.yz = (float2)0;
					r4.xyzw = r0.xyxy + r2.xyzw;
					r5.xyzw = _DepthTex.Sample(sampler_DepthTex, r4.xy).xyzw;
					r0.xyzw = r0.xyxy + -r2.xyzw;
					r2.xyzw = _DepthTex.Sample(sampler_DepthTex, r0.xy).xyzw;
					r0.x = r2.x * 0.01;
					r0.x = r5.x * 0.01 + -r0.x;
					r2.xyzw = _DepthTex.Sample(sampler_DepthTex, r4.zw).xyzw;
					r4.xyzw = _DepthTex.Sample(sampler_DepthTex, r0.zw).xyzw;
					r0.y = r4.x * 0.01;
					r0.y = r2.x * 0.01 + -r0.y;
					r0.x = max(r0.x, -_DepthVariationClamp.x);
					r2.y = min(r0.x, _DepthVariationClamp.x);
					r0.x = max(r0.y, -_DepthVariationClamp.x);
					r2.x = min(r0.x, _DepthVariationClamp.x);
					r0.xy = _TextureDimension.zw * _TextureWorldSize.xy;
					r4.z = dot(r0.xx, _SmoothFactor.xx);
					r2.z = dot(r0.yy, _SmoothFactor.xx);
					r4.xy = (float2)0;
					r2.w = r4.z;
					r0.xy = r2.zx * r2.yw;
					r0.z = 0;
					r0.xyz = r4.xyz * r2.xyz + -r0.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					r2.w = r3.x * _Visible.x;
					r0.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r0.w) != 0u)
					{
						r0.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r3.xyz = v2.www * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r3.xyz = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v1.www + r3.xyz;
						r3.xyz = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v3.www + r3.xyz;
						r3.xyz = r3.xyz + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r4.y = v1.w;
						r4.z = v2.w;
						r4.w = v3.w;
						r3.xyz = (asuint(r0.www) != 0u) ? r3.xyz : r4.yzw;
						r3.xyz = r3.xyz + -unity_ProbeVolumeMin.xyz;
						r3.yzw = r3.xyz * unity_ProbeVolumeSizeInv.xyz;
						r0.w = r3.y * 0.25 + 0.75;
						r1.w = unity_ProbeVolumeParams.z * 0.5 + 0.75;
						r3.x = max(r0.w, r1.w);
						r3.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r3.xzw).xyzw;
					}
					else
					{
						r3.xyzw = (float4)1.0;
					}
					r0.w = saturate(dot(r3.xyzw, unity_OcclusionMaskSelector.xyzw));
					r3.x = dot(v1.xyz, r0.xyz);
					r3.y = dot(v2.xyz, r0.xyz);
					r3.z = dot(v3.xyz, r0.xyz);
					r0.x = dot(r3.xyz, r3.xyz);
					r0.x = rsqrt(r0.x);
					r0.xyz = r0.xxx * r3.xyz;
					r3.xyz = r0.www * _LightColor0.xyz;
					r0.x = dot(r0.xyz, _WorldSpaceLightPos0.xyz);
					r0.x = max(r0.x, 0);
					r0.yzw = r1.xyz * r3.xyz;
					r2.xyz = r0.xxx * r0.yzw;
					o0.xyzw = r2.xyzw;
			}
			#endif
			ENDCG
		}
		Pass
		{
			Name "FORWARD"
			Tags { "LightMode"="ForwardAdd" }
			Blend SrcAlpha One
			ColorMask RGB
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
			Texture2D _MaskTex; SamplerState sampler_MaskTex;
			Texture2D _MainTex; SamplerState sampler_MainTex;
			Texture2D _DepthTex; SamplerState sampler_DepthTex;
			float4 _FlipParams;
			float4 _ChromaKeyColor;
			float4 _TextureDimension;
			float4 _Color;
			float _CullingDistance;
			float _ChromaKeySimilarity;
			float _ChromaKeySmoothRange;
			float _ChromaKeySpillRange;
			float _DepthVariationClamp;
			float4 _TextureWorldSize;
			float _SmoothFactor;
			float _Visible;
			float4 _LightColor0;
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
				float TEXCOORD6 : TEXCOORD6;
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
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r1.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					o4.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xyzw = r1.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[0].xyzw * r1.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[2].xyzw * r1.zzzz + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[3].xyzw * r1.wwww + r0.xyzw;
					o0.xyzw = r0.xyzw;
					o1.w = r0.z;
					r1.y = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r1.z = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r1.x = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r1.w = dot(r1.xyz, r1.xyz);
					r1.w = rsqrt(r1.w);
					r1.xyz = r1.www * r1.xyz;
					r2.xyz = v1.yyy * transpose(unity_ObjectToWorld)[1].yzx;
					r2.xyz = transpose(unity_ObjectToWorld)[0].yzx * v1.xxx + r2.xyz;
					r2.xyz = transpose(unity_ObjectToWorld)[2].yzx * v1.zzz + r2.xyz;
					r1.w = dot(r2.xyz, r2.xyz);
					r1.w = rsqrt(r1.w);
					r2.xyz = r1.www * r2.xyz;
					r3.xyz = r1.xyz * r2.xyz;
					r3.xyz = r1.zxy * r2.yzx + -r3.xyz;
					r1.w = v1.w * unity_WorldTransformParams.w;
					r3.xyz = r1.www * r3.xyz;
					o1.y = r3.x;
					o1.x = r2.z;
					o1.z = r1.y;
					o2.x = r2.x;
					o3.x = r2.y;
					o2.z = r1.z;
					o3.z = r1.x;
					o2.y = r3.y;
					o3.y = r3.z;
					r0.y = r0.y * _ProjectionParams.x;
					r1.xzw = r0.xwy * (float3)0.5;
					o5.zw = r0.zw;
					o5.xy = r1.zz + r1.xw;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyz;
					o.TEXCOORD6 = o1.w;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD2 = o3.xyz;
					o.TEXCOORD3 = o4.xyz;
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
				float3 TEXCOORD0 : TEXCOORD0;
				float3 TEXCOORD1 : TEXCOORD1;
				float3 TEXCOORD2 : TEXCOORD2;
				float3 TEXCOORD3 : TEXCOORD3;
				float4 TEXCOORD4 : TEXCOORD4;
				float2 TEXCOORD5 : TEXCOORD5;
				float TEXCOORD6 : TEXCOORD6;
			};
			v2f vert(appdata i)
			{
					float4 v0 = i.POSITION0;
					float4 v1 = i.TANGENT0;
					float4 v2 = i.NORMAL0;
					float4 v3 = i.TEXCOORD0;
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
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r1.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					r2.xyzw = r1.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r2.xyzw = transpose(unity_MatrixVP)[0].xyzw * r1.xxxx + r2.xyzw;
					r2.xyzw = transpose(unity_MatrixVP)[2].xyzw * r1.zzzz + r2.xyzw;
					r1.xyzw = transpose(unity_MatrixVP)[3].xyzw * r1.wwww + r2.xyzw;
					o0.xyzw = r1.xyzw;
					r2.y = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r2.z = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r2.x = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r2.w = dot(r2.xyz, r2.xyz);
					r2.w = rsqrt(r2.w);
					r2.xyz = r2.www * r2.xyz;
					r3.xyz = v1.yyy * transpose(unity_ObjectToWorld)[1].yzx;
					r3.xyz = transpose(unity_ObjectToWorld)[0].yzx * v1.xxx + r3.xyz;
					r3.xyz = transpose(unity_ObjectToWorld)[2].yzx * v1.zzz + r3.xyz;
					r2.w = dot(r3.xyz, r3.xyz);
					r2.w = rsqrt(r2.w);
					r3.xyz = r2.www * r3.xyz;
					r4.xyz = r2.xyz * r3.xyz;
					r4.xyz = r2.zxy * r3.yzx + -r4.xyz;
					r2.w = v1.w * unity_WorldTransformParams.w;
					r4.xyz = r2.www * r4.xyz;
					o1.y = r4.x;
					o1.x = r3.z;
					o1.z = r2.y;
					o2.x = r3.x;
					o3.x = r3.y;
					o2.z = r2.z;
					o3.z = r2.x;
					o2.y = r4.y;
					o3.y = r4.z;
					o4.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xyzw = transpose(unity_ObjectToWorld)[3].xyzw * v0.wwww + r0.xyzw;
					r1.y = r1.y * _ProjectionParams.x;
					r2.xzw = r1.xwy * (float3)0.5;
					o5.xy = r2.zz + r2.xw;
					o5.zw = r1.zw;
					o6.z = r1.z;
					r1.xy = r0.yy * transpose(unity_WorldToLight)[1].xy;
					r0.xy = transpose(unity_WorldToLight)[0].xy * r0.xx + r1.xy;
					r0.xy = transpose(unity_WorldToLight)[2].xy * r0.zz + r0.xy;
					o6.xy = transpose(unity_WorldToLight)[3].xy * r0.ww + r0.xy;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyz;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD2 = o3.xyz;
					o.TEXCOORD3 = o4.xyz;
					o.TEXCOORD4 = o5.xyzw;
					o.TEXCOORD5 = o6.xy;
					o.TEXCOORD6 = o6.z;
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
				float TEXCOORD6 : TEXCOORD6;
				float3 TEXCOORD1 : TEXCOORD1;
				float3 TEXCOORD2 : TEXCOORD2;
				float3 TEXCOORD3 : TEXCOORD3;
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
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r1.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					r2.xyzw = r1.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r2.xyzw = transpose(unity_MatrixVP)[0].xyzw * r1.xxxx + r2.xyzw;
					r2.xyzw = transpose(unity_MatrixVP)[2].xyzw * r1.zzzz + r2.xyzw;
					r1.xyzw = transpose(unity_MatrixVP)[3].xyzw * r1.wwww + r2.xyzw;
					o0.xyzw = r1.xyzw;
					r2.y = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r2.z = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r2.x = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r2.w = dot(r2.xyz, r2.xyz);
					r2.w = rsqrt(r2.w);
					r2.xyz = r2.www * r2.xyz;
					r3.xyz = v1.yyy * transpose(unity_ObjectToWorld)[1].yzx;
					r3.xyz = transpose(unity_ObjectToWorld)[0].yzx * v1.xxx + r3.xyz;
					r3.xyz = transpose(unity_ObjectToWorld)[2].yzx * v1.zzz + r3.xyz;
					r2.w = dot(r3.xyz, r3.xyz);
					r2.w = rsqrt(r2.w);
					r3.xyz = r2.www * r3.xyz;
					r4.xyz = r2.xyz * r3.xyz;
					r4.xyz = r2.zxy * r3.yzx + -r4.xyz;
					r2.w = v1.w * unity_WorldTransformParams.w;
					r4.xyz = r2.www * r4.xyz;
					o1.y = r4.x;
					o1.w = r1.z;
					o1.x = r3.z;
					o1.z = r2.y;
					o2.x = r3.x;
					o3.x = r3.y;
					o2.z = r2.z;
					o3.z = r2.x;
					o2.y = r4.y;
					o3.y = r4.z;
					o4.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xyzw = transpose(unity_ObjectToWorld)[3].xyzw * v0.wwww + r0.xyzw;
					r1.y = r1.y * _ProjectionParams.x;
					r2.xzw = r1.xwy * (float3)0.5;
					o5.zw = r1.zw;
					o5.xy = r2.zz + r2.xw;
					r1.xyz = r0.yyy * transpose(unity_WorldToLight)[1].xyz;
					r1.xyz = transpose(unity_WorldToLight)[0].xyz * r0.xxx + r1.xyz;
					r0.xyz = transpose(unity_WorldToLight)[2].xyz * r0.zzz + r1.xyz;
					o6.xyz = transpose(unity_WorldToLight)[3].xyz * r0.www + r0.xyz;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyz;
					o.TEXCOORD6 = o1.w;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD2 = o3.xyz;
					o.TEXCOORD3 = o4.xyz;
					o.TEXCOORD4 = o5.xyzw;
					o.TEXCOORD5 = o6.xyz;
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
				float TEXCOORD6 : TEXCOORD6;
				float3 TEXCOORD1 : TEXCOORD1;
				float3 TEXCOORD2 : TEXCOORD2;
				float3 TEXCOORD3 : TEXCOORD3;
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
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r1.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					r2.xyzw = r1.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r2.xyzw = transpose(unity_MatrixVP)[0].xyzw * r1.xxxx + r2.xyzw;
					r2.xyzw = transpose(unity_MatrixVP)[2].xyzw * r1.zzzz + r2.xyzw;
					r1.xyzw = transpose(unity_MatrixVP)[3].xyzw * r1.wwww + r2.xyzw;
					o0.xyzw = r1.xyzw;
					r2.y = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r2.z = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r2.x = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r2.w = dot(r2.xyz, r2.xyz);
					r2.w = rsqrt(r2.w);
					r2.xyz = r2.www * r2.xyz;
					r3.xyz = v1.yyy * transpose(unity_ObjectToWorld)[1].yzx;
					r3.xyz = transpose(unity_ObjectToWorld)[0].yzx * v1.xxx + r3.xyz;
					r3.xyz = transpose(unity_ObjectToWorld)[2].yzx * v1.zzz + r3.xyz;
					r2.w = dot(r3.xyz, r3.xyz);
					r2.w = rsqrt(r2.w);
					r3.xyz = r2.www * r3.xyz;
					r4.xyz = r2.xyz * r3.xyz;
					r4.xyz = r2.zxy * r3.yzx + -r4.xyz;
					r2.w = v1.w * unity_WorldTransformParams.w;
					r4.xyz = r2.www * r4.xyz;
					o1.y = r4.x;
					o1.w = r1.z;
					o1.x = r3.z;
					o1.z = r2.y;
					o2.x = r3.x;
					o3.x = r3.y;
					o2.z = r2.z;
					o3.z = r2.x;
					o2.y = r4.y;
					o3.y = r4.z;
					o4.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xyzw = transpose(unity_ObjectToWorld)[3].xyzw * v0.wwww + r0.xyzw;
					r1.y = r1.y * _ProjectionParams.x;
					r2.xzw = r1.xwy * (float3)0.5;
					o5.zw = r1.zw;
					o5.xy = r2.zz + r2.xw;
					r1.xyz = r0.yyy * transpose(unity_WorldToLight)[1].xyz;
					r1.xyz = transpose(unity_WorldToLight)[0].xyz * r0.xxx + r1.xyz;
					r0.xyz = transpose(unity_WorldToLight)[2].xyz * r0.zzz + r1.xyz;
					o6.xyz = transpose(unity_WorldToLight)[3].xyz * r0.www + r0.xyz;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyz;
					o.TEXCOORD6 = o1.w;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD2 = o3.xyz;
					o.TEXCOORD3 = o4.xyz;
					o.TEXCOORD4 = o5.xyzw;
					o.TEXCOORD5 = o6.xyz;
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
				float TEXCOORD6 : TEXCOORD6;
				float3 TEXCOORD1 : TEXCOORD1;
				float3 TEXCOORD2 : TEXCOORD2;
				float3 TEXCOORD3 : TEXCOORD3;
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
					float4 o6 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r1.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					r2.xyzw = r1.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r2.xyzw = transpose(unity_MatrixVP)[0].xyzw * r1.xxxx + r2.xyzw;
					r2.xyzw = transpose(unity_MatrixVP)[2].xyzw * r1.zzzz + r2.xyzw;
					r1.xyzw = transpose(unity_MatrixVP)[3].xyzw * r1.wwww + r2.xyzw;
					o0.xyzw = r1.xyzw;
					r2.y = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r2.z = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r2.x = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r2.w = dot(r2.xyz, r2.xyz);
					r2.w = rsqrt(r2.w);
					r2.xyz = r2.www * r2.xyz;
					r3.xyz = v1.yyy * transpose(unity_ObjectToWorld)[1].yzx;
					r3.xyz = transpose(unity_ObjectToWorld)[0].yzx * v1.xxx + r3.xyz;
					r3.xyz = transpose(unity_ObjectToWorld)[2].yzx * v1.zzz + r3.xyz;
					r2.w = dot(r3.xyz, r3.xyz);
					r2.w = rsqrt(r2.w);
					r3.xyz = r2.www * r3.xyz;
					r4.xyz = r2.xyz * r3.xyz;
					r4.xyz = r2.zxy * r3.yzx + -r4.xyz;
					r2.w = v1.w * unity_WorldTransformParams.w;
					r4.xyz = r2.www * r4.xyz;
					o1.y = r4.x;
					o1.w = r1.z;
					o1.x = r3.z;
					o1.z = r2.y;
					o2.x = r3.x;
					o3.x = r3.y;
					o2.z = r2.z;
					o3.z = r2.x;
					o2.y = r4.y;
					o3.y = r4.z;
					o4.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xyzw = transpose(unity_ObjectToWorld)[3].xyzw * v0.wwww + r0.xyzw;
					r1.y = r1.y * _ProjectionParams.x;
					r2.xzw = r1.xwy * (float3)0.5;
					o5.zw = r1.zw;
					o5.xy = r2.zz + r2.xw;
					r1.xyzw = r0.yyyy * transpose(unity_WorldToLight)[1].xyzw;
					r1.xyzw = transpose(unity_WorldToLight)[0].xyzw * r0.xxxx + r1.xyzw;
					r1.xyzw = transpose(unity_WorldToLight)[2].xyzw * r0.zzzz + r1.xyzw;
					o6.xyzw = transpose(unity_WorldToLight)[3].xyzw * r0.wwww + r1.xyzw;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyz;
					o.TEXCOORD6 = o1.w;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD2 = o3.xyz;
					o.TEXCOORD3 = o4.xyz;
					o.TEXCOORD4 = o5.xyzw;
					o.TEXCOORD5 = o6.xyzw;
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
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r1.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					o4.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xyzw = r1.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[0].xyzw * r1.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[2].xyzw * r1.zzzz + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[3].xyzw * r1.wwww + r0.xyzw;
					o0.xyzw = r0.xyzw;
					r1.y = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r1.z = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r1.x = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r1.w = dot(r1.xyz, r1.xyz);
					r1.w = rsqrt(r1.w);
					r1.xyz = r1.www * r1.xyz;
					r2.xyz = v1.yyy * transpose(unity_ObjectToWorld)[1].yzx;
					r2.xyz = transpose(unity_ObjectToWorld)[0].yzx * v1.xxx + r2.xyz;
					r2.xyz = transpose(unity_ObjectToWorld)[2].yzx * v1.zzz + r2.xyz;
					r1.w = dot(r2.xyz, r2.xyz);
					r1.w = rsqrt(r1.w);
					r2.xyz = r1.www * r2.xyz;
					r3.xyz = r1.xyz * r2.xyz;
					r3.xyz = r1.zxy * r2.yzx + -r3.xyz;
					r1.w = v1.w * unity_WorldTransformParams.w;
					r3.xyz = r1.www * r3.xyz;
					o1.y = r3.x;
					o1.x = r2.z;
					o1.z = r1.y;
					o2.x = r2.x;
					o3.x = r2.y;
					o2.z = r1.z;
					o3.z = r1.x;
					o2.y = r3.y;
					o3.y = r3.z;
					r0.y = r0.y * _ProjectionParams.x;
					r1.xzw = r0.xwy * (float3)0.5;
					o5.zw = r0.zw;
					o5.xy = r1.zz + r1.xw;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyz;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD2 = o3.xyz;
					o.TEXCOORD3 = o4.xyz;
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
				float3 TEXCOORD0 : TEXCOORD0;
				float3 TEXCOORD1 : TEXCOORD1;
				float3 TEXCOORD2 : TEXCOORD2;
				float3 TEXCOORD3 : TEXCOORD3;
				float4 TEXCOORD4 : TEXCOORD4;
				float2 TEXCOORD5 : TEXCOORD5;
			};
			v2f vert(appdata i)
			{
					float4 v0 = i.POSITION0;
					float4 v1 = i.TANGENT0;
					float4 v2 = i.NORMAL0;
					float4 v3 = i.TEXCOORD0;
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
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r1.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					r2.xyzw = r1.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r2.xyzw = transpose(unity_MatrixVP)[0].xyzw * r1.xxxx + r2.xyzw;
					r2.xyzw = transpose(unity_MatrixVP)[2].xyzw * r1.zzzz + r2.xyzw;
					r1.xyzw = transpose(unity_MatrixVP)[3].xyzw * r1.wwww + r2.xyzw;
					o0.xyzw = r1.xyzw;
					r2.y = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r2.z = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r2.x = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r2.w = dot(r2.xyz, r2.xyz);
					r2.w = rsqrt(r2.w);
					r2.xyz = r2.www * r2.xyz;
					r3.xyz = v1.yyy * transpose(unity_ObjectToWorld)[1].yzx;
					r3.xyz = transpose(unity_ObjectToWorld)[0].yzx * v1.xxx + r3.xyz;
					r3.xyz = transpose(unity_ObjectToWorld)[2].yzx * v1.zzz + r3.xyz;
					r2.w = dot(r3.xyz, r3.xyz);
					r2.w = rsqrt(r2.w);
					r3.xyz = r2.www * r3.xyz;
					r4.xyz = r2.xyz * r3.xyz;
					r4.xyz = r2.zxy * r3.yzx + -r4.xyz;
					r2.w = v1.w * unity_WorldTransformParams.w;
					r4.xyz = r2.www * r4.xyz;
					o1.y = r4.x;
					o1.x = r3.z;
					o1.z = r2.y;
					o2.x = r3.x;
					o3.x = r3.y;
					o2.z = r2.z;
					o3.z = r2.x;
					o2.y = r4.y;
					o3.y = r4.z;
					o4.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xyzw = transpose(unity_ObjectToWorld)[3].xyzw * v0.wwww + r0.xyzw;
					r1.y = r1.y * _ProjectionParams.x;
					r2.xzw = r1.xwy * (float3)0.5;
					o5.zw = r1.zw;
					o5.xy = r2.zz + r2.xw;
					r1.xy = r0.yy * transpose(unity_WorldToLight)[1].xy;
					r0.xy = transpose(unity_WorldToLight)[0].xy * r0.xx + r1.xy;
					r0.xy = transpose(unity_WorldToLight)[2].xy * r0.zz + r0.xy;
					o6.xy = transpose(unity_WorldToLight)[3].xy * r0.ww + r0.xy;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyz;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD2 = o3.xyz;
					o.TEXCOORD3 = o4.xyz;
					o.TEXCOORD4 = o5.xyzw;
					o.TEXCOORD5 = o6.xy;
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
				float3 TEXCOORD3 : TEXCOORD3;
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
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r1.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					r2.xyzw = r1.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r2.xyzw = transpose(unity_MatrixVP)[0].xyzw * r1.xxxx + r2.xyzw;
					r2.xyzw = transpose(unity_MatrixVP)[2].xyzw * r1.zzzz + r2.xyzw;
					r1.xyzw = transpose(unity_MatrixVP)[3].xyzw * r1.wwww + r2.xyzw;
					o0.xyzw = r1.xyzw;
					r2.y = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r2.z = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r2.x = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r2.w = dot(r2.xyz, r2.xyz);
					r2.w = rsqrt(r2.w);
					r2.xyz = r2.www * r2.xyz;
					r3.xyz = v1.yyy * transpose(unity_ObjectToWorld)[1].yzx;
					r3.xyz = transpose(unity_ObjectToWorld)[0].yzx * v1.xxx + r3.xyz;
					r3.xyz = transpose(unity_ObjectToWorld)[2].yzx * v1.zzz + r3.xyz;
					r2.w = dot(r3.xyz, r3.xyz);
					r2.w = rsqrt(r2.w);
					r3.xyz = r2.www * r3.xyz;
					r4.xyz = r2.xyz * r3.xyz;
					r4.xyz = r2.zxy * r3.yzx + -r4.xyz;
					r2.w = v1.w * unity_WorldTransformParams.w;
					r4.xyz = r2.www * r4.xyz;
					o1.y = r4.x;
					o1.x = r3.z;
					o1.z = r2.y;
					o2.x = r3.x;
					o3.x = r3.y;
					o2.z = r2.z;
					o3.z = r2.x;
					o2.y = r4.y;
					o3.y = r4.z;
					o4.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xyzw = transpose(unity_ObjectToWorld)[3].xyzw * v0.wwww + r0.xyzw;
					r1.y = r1.y * _ProjectionParams.x;
					r2.xzw = r1.xwy * (float3)0.5;
					o5.zw = r1.zw;
					o5.xy = r2.zz + r2.xw;
					r1.xyz = r0.yyy * transpose(unity_WorldToLight)[1].xyz;
					r1.xyz = transpose(unity_WorldToLight)[0].xyz * r0.xxx + r1.xyz;
					r0.xyz = transpose(unity_WorldToLight)[2].xyz * r0.zzz + r1.xyz;
					o6.xyz = transpose(unity_WorldToLight)[3].xyz * r0.www + r0.xyz;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyz;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD2 = o3.xyz;
					o.TEXCOORD3 = o4.xyz;
					o.TEXCOORD4 = o5.xyzw;
					o.TEXCOORD5 = o6.xyz;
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
				float3 TEXCOORD3 : TEXCOORD3;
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
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r1.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					r2.xyzw = r1.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r2.xyzw = transpose(unity_MatrixVP)[0].xyzw * r1.xxxx + r2.xyzw;
					r2.xyzw = transpose(unity_MatrixVP)[2].xyzw * r1.zzzz + r2.xyzw;
					r1.xyzw = transpose(unity_MatrixVP)[3].xyzw * r1.wwww + r2.xyzw;
					o0.xyzw = r1.xyzw;
					r2.y = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r2.z = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r2.x = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r2.w = dot(r2.xyz, r2.xyz);
					r2.w = rsqrt(r2.w);
					r2.xyz = r2.www * r2.xyz;
					r3.xyz = v1.yyy * transpose(unity_ObjectToWorld)[1].yzx;
					r3.xyz = transpose(unity_ObjectToWorld)[0].yzx * v1.xxx + r3.xyz;
					r3.xyz = transpose(unity_ObjectToWorld)[2].yzx * v1.zzz + r3.xyz;
					r2.w = dot(r3.xyz, r3.xyz);
					r2.w = rsqrt(r2.w);
					r3.xyz = r2.www * r3.xyz;
					r4.xyz = r2.xyz * r3.xyz;
					r4.xyz = r2.zxy * r3.yzx + -r4.xyz;
					r2.w = v1.w * unity_WorldTransformParams.w;
					r4.xyz = r2.www * r4.xyz;
					o1.y = r4.x;
					o1.x = r3.z;
					o1.z = r2.y;
					o2.x = r3.x;
					o3.x = r3.y;
					o2.z = r2.z;
					o3.z = r2.x;
					o2.y = r4.y;
					o3.y = r4.z;
					o4.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xyzw = transpose(unity_ObjectToWorld)[3].xyzw * v0.wwww + r0.xyzw;
					r1.y = r1.y * _ProjectionParams.x;
					r2.xzw = r1.xwy * (float3)0.5;
					o5.zw = r1.zw;
					o5.xy = r2.zz + r2.xw;
					r1.xyz = r0.yyy * transpose(unity_WorldToLight)[1].xyz;
					r1.xyz = transpose(unity_WorldToLight)[0].xyz * r0.xxx + r1.xyz;
					r0.xyz = transpose(unity_WorldToLight)[2].xyz * r0.zzz + r1.xyz;
					o6.xyz = transpose(unity_WorldToLight)[3].xyz * r0.www + r0.xyz;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyz;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD2 = o3.xyz;
					o.TEXCOORD3 = o4.xyz;
					o.TEXCOORD4 = o5.xyzw;
					o.TEXCOORD5 = o6.xyz;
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
				float3 TEXCOORD2 : TEXCOORD2;
				float3 TEXCOORD3 : TEXCOORD3;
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
					float4 o6 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r1.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					r2.xyzw = r1.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r2.xyzw = transpose(unity_MatrixVP)[0].xyzw * r1.xxxx + r2.xyzw;
					r2.xyzw = transpose(unity_MatrixVP)[2].xyzw * r1.zzzz + r2.xyzw;
					r1.xyzw = transpose(unity_MatrixVP)[3].xyzw * r1.wwww + r2.xyzw;
					o0.xyzw = r1.xyzw;
					r2.y = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r2.z = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r2.x = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r2.w = dot(r2.xyz, r2.xyz);
					r2.w = rsqrt(r2.w);
					r2.xyz = r2.www * r2.xyz;
					r3.xyz = v1.yyy * transpose(unity_ObjectToWorld)[1].yzx;
					r3.xyz = transpose(unity_ObjectToWorld)[0].yzx * v1.xxx + r3.xyz;
					r3.xyz = transpose(unity_ObjectToWorld)[2].yzx * v1.zzz + r3.xyz;
					r2.w = dot(r3.xyz, r3.xyz);
					r2.w = rsqrt(r2.w);
					r3.xyz = r2.www * r3.xyz;
					r4.xyz = r2.xyz * r3.xyz;
					r4.xyz = r2.zxy * r3.yzx + -r4.xyz;
					r2.w = v1.w * unity_WorldTransformParams.w;
					r4.xyz = r2.www * r4.xyz;
					o1.y = r4.x;
					o1.x = r3.z;
					o1.z = r2.y;
					o2.x = r3.x;
					o3.x = r3.y;
					o2.z = r2.z;
					o3.z = r2.x;
					o2.y = r4.y;
					o3.y = r4.z;
					o4.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xyzw = transpose(unity_ObjectToWorld)[3].xyzw * v0.wwww + r0.xyzw;
					r1.y = r1.y * _ProjectionParams.x;
					r2.xzw = r1.xwy * (float3)0.5;
					o5.zw = r1.zw;
					o5.xy = r2.zz + r2.xw;
					r1.xyzw = r0.yyyy * transpose(unity_WorldToLight)[1].xyzw;
					r1.xyzw = transpose(unity_WorldToLight)[0].xyzw * r0.xxxx + r1.xyzw;
					r1.xyzw = transpose(unity_WorldToLight)[2].xyzw * r0.zzzz + r1.xyzw;
					o6.xyzw = transpose(unity_WorldToLight)[3].xyzw * r0.wwww + r1.xyzw;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyz;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD2 = o3.xyz;
					o.TEXCOORD3 = o4.xyz;
					o.TEXCOORD4 = o5.xyzw;
					o.TEXCOORD5 = o6.xyzw;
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
					float4 v4 = 0;
					float4 v5 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xyz = i.TEXCOORD0;
					v1.w = i.TEXCOORD6;
					v2.xyz = i.TEXCOORD1;
					v3.xyz = i.TEXCOORD2;
					v4.xyz = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD4;
					o0 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0;
					r0.xy = v5.yx / v5.ww;
					r0.zw = asfloat((uint2)(((float2)0) < (_FlipParams.xy)) * 0xffffffffu);
					r1.xy = -r0.xy + (float2)1.0;
					r0.x = (asuint(r0.z) != 0u) ? r1.y : r0.y;
					r0.z = -r1.x + 1.0;
					r0.y = (asuint(r0.w) != 0u) ? r0.z : r1.x;
					r1.xyzw = _MaskTex.Sample(sampler_MaskTex, r0.xy).xyzw;
					r0.z = asfloat((uint)((r1.x) == (0)) * 0xffffffffu);
					if (asuint(r0.z) != 0u) discard;
					r0.z = _ChromaKeyColor.y * 0.33609;
					r0.z = _ChromaKeyColor.x * -0.09991 + -r0.z;
					r1.x = _ChromaKeyColor.z * 0.436 + r0.z;
					r0.z = _ChromaKeyColor.y * 0.55861;
					r0.z = _ChromaKeyColor.x * 0.615 + -r0.z;
					r1.y = -_ChromaKeyColor.z * 0.05639 + r0.z;
					r0.zw = (float2)0;
					while (true)
					{
						r1.z = asfloat((uint)((asint(r0.w)) >= (3)) * 0xffffffffu);
						if (asuint(r1.z) != 0u) break;
						r1.z = (float)asint(r0.w);
						r2.x = r1.z + -1.0;
						r1.z = r0.z;
						r1.w = 0;
						while (true)
						{
							r2.z = asfloat((uint)((asint(r1.w)) >= (3)) * 0xffffffffu);
							if (asuint(r2.z) != 0u) break;
							r2.z = (float)asint(r1.w);
							r2.y = r2.z + -1.0;
							r2.yz = r2.xy * _TextureDimension.zw + r0.xy;
							r3.xyzw = _MainTex.Sample(sampler_MainTex, r2.yz).xyzw;
							r3.xyzw = r3.xyzx * _Color.xyzx;
							r2.y = dot(r3.wyz, float3(0.2126, 0.7152, 0.0722));
							r2.z = r3.y * 0.33609;
							r2.z = r3.x * -0.09991 + -r2.z;
							r4.x = r3.z * 0.436 + r2.z;
							r2.z = r3.y * 0.55861;
							r2.z = r3.w * 0.615 + -r2.z;
							r4.y = -r3.z * 0.05639 + r2.z;
							r2.zw = -r1.xy + r4.xy;
							r2.z = dot(r2.zw, r2.zw);
							r2.z = sqrt(r2.z);
							r2.y = saturate(r2.y + -0.9);
							r2.y = r2.y + r2.z;
							r1.z = r1.z + r2.y;
							r1.w = asfloat(asint(r1.w) + 1);
						}
						r0.z = r1.z;
						r0.w = asfloat(asint(r0.w) + 1);
					}
					r1.xyzw = _DepthTex.Sample(sampler_DepthTex, r0.xy).xyzw;
					r0.w = r1.x * 0.01;
					r0.w = asfloat((uint)((_CullingDistance.x) < (r0.w)) * 0xffffffffu);
					if (asuint(r0.w) != 0u) discard;
					r1.xyzw = _MainTex.Sample(sampler_MainTex, r0.xy).xyzw;
					r2.xyz = r1.xyz * _Color.xyz;
					r0.z = r0.z * 0.11111111 + -_ChromaKeySimilarity.x;
					r3.xy = (float2)1.0 / float2(_ChromaKeySmoothRange.x, _ChromaKeySpillRange.x);
					r0.zw = saturate(r0.zz * r3.xy);
					r3.xy = r0.zw * (float2)-2.0 + (float2)3.0;
					r0.zw = r0.zw * r0.zw;
					r0.zw = r0.zw * r3.xy;
					r3.xy = r0.zw * r0.zw;
					r0.z = r0.w * r3.y;
					r0.w = dot(r2.xyz, float3(0.2126, 0.7152, 0.0722));
					r1.xyz = r1.xyz * _Color.xyz + -r0.www;
					r1.xyz = r0.zzz * r1.xyz + r0.www;
					r2.xw = _TextureDimension.zw;
					r2.yz = (float2)0;
					r4.xyzw = r0.xyxy + r2.xyzw;
					r5.xyzw = _DepthTex.Sample(sampler_DepthTex, r4.xy).xyzw;
					r0.xyzw = r0.xyxy + -r2.xyzw;
					r2.xyzw = _DepthTex.Sample(sampler_DepthTex, r0.xy).xyzw;
					r0.x = r2.x * 0.01;
					r0.x = r5.x * 0.01 + -r0.x;
					r2.xyzw = _DepthTex.Sample(sampler_DepthTex, r4.zw).xyzw;
					r4.xyzw = _DepthTex.Sample(sampler_DepthTex, r0.zw).xyzw;
					r0.y = r4.x * 0.01;
					r0.y = r2.x * 0.01 + -r0.y;
					r0.x = max(r0.x, -_DepthVariationClamp.x);
					r2.y = min(r0.x, _DepthVariationClamp.x);
					r0.x = max(r0.y, -_DepthVariationClamp.x);
					r2.x = min(r0.x, _DepthVariationClamp.x);
					r0.xy = _TextureDimension.zw * _TextureWorldSize.xy;
					r4.z = dot(r0.xx, _SmoothFactor.xx);
					r2.z = dot(r0.yy, _SmoothFactor.xx);
					r4.xy = (float2)0;
					r2.w = r4.z;
					r0.xy = r2.zx * r2.yw;
					r0.z = 0;
					r0.xyz = r4.xyz * r2.xyz + -r0.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					r2.w = r3.x * _Visible.x;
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
						r0.w = r3.y * 0.25 + 0.75;
						r1.w = unity_ProbeVolumeParams.z * 0.5 + 0.75;
						r3.x = max(r0.w, r1.w);
						r3.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r3.xzw).xyzw;
					}
					else
					{
						r3.xyzw = (float4)1.0;
					}
					r0.w = saturate(dot(r3.xyzw, unity_OcclusionMaskSelector.xyzw));
					r3.x = dot(v1.xyz, r0.xyz);
					r3.y = dot(v2.xyz, r0.xyz);
					r3.z = dot(v3.xyz, r0.xyz);
					r0.x = dot(r3.xyz, r3.xyz);
					r0.x = rsqrt(r0.x);
					r0.xyz = r0.xxx * r3.xyz;
					r3.xyz = r0.www * _LightColor0.xyz;
					r0.x = dot(r0.xyz, _WorldSpaceLightPos0.xyz);
					r0.x = max(r0.x, 0);
					r0.yzw = r1.xyz * r3.xyz;
					r0.xyz = r0.xxx * r0.yzw;
					r0.w = v1.w / _ProjectionParams.y;
					r0.w = -r0.w + 1.0;
					r0.w = r0.w * _ProjectionParams.z;
					r0.w = max(r0.w, 0);
					r0.w = r0.w * unity_FogParams.x;
					r0.w = r0.w * -r0.w;
					r0.w = exp2(r0.w);
					r2.xyz = r0.xyz * r0.www;
					o0.xyzw = r2.xyzw;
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
					float4 v6 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xyz = i.TEXCOORD0;
					v2.xyz = i.TEXCOORD1;
					v3.xyz = i.TEXCOORD2;
					v4.xyz = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD4;
					v6.xy = i.TEXCOORD5;
					v6.z = i.TEXCOORD6;
					o0 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0;
					r0.xy = v5.yx / v5.ww;
					r0.zw = asfloat((uint2)(((float2)0) < (_FlipParams.xy)) * 0xffffffffu);
					r1.xy = -r0.xy + (float2)1.0;
					r0.x = (asuint(r0.z) != 0u) ? r1.y : r0.y;
					r0.z = -r1.x + 1.0;
					r0.y = (asuint(r0.w) != 0u) ? r0.z : r1.x;
					r1.xyzw = _MaskTex.Sample(sampler_MaskTex, r0.xy).xyzw;
					r0.z = asfloat((uint)((r1.x) == (0)) * 0xffffffffu);
					if (asuint(r0.z) != 0u) discard;
					r0.z = _ChromaKeyColor.y * 0.33609;
					r0.z = _ChromaKeyColor.x * -0.09991 + -r0.z;
					r1.x = _ChromaKeyColor.z * 0.436 + r0.z;
					r0.z = _ChromaKeyColor.y * 0.55861;
					r0.z = _ChromaKeyColor.x * 0.615 + -r0.z;
					r1.y = -_ChromaKeyColor.z * 0.05639 + r0.z;
					r0.zw = (float2)0;
					while (true)
					{
						r1.z = asfloat((uint)((asint(r0.w)) >= (3)) * 0xffffffffu);
						if (asuint(r1.z) != 0u) break;
						r1.z = (float)asint(r0.w);
						r2.x = r1.z + -1.0;
						r1.z = r0.z;
						r1.w = 0;
						while (true)
						{
							r2.z = asfloat((uint)((asint(r1.w)) >= (3)) * 0xffffffffu);
							if (asuint(r2.z) != 0u) break;
							r2.z = (float)asint(r1.w);
							r2.y = r2.z + -1.0;
							r2.yz = r2.xy * _TextureDimension.zw + r0.xy;
							r3.xyzw = _MainTex.Sample(sampler_MainTex, r2.yz).xyzw;
							r3.xyzw = r3.xyzx * _Color.xyzx;
							r2.y = dot(r3.wyz, float3(0.2126, 0.7152, 0.0722));
							r2.z = r3.y * 0.33609;
							r2.z = r3.x * -0.09991 + -r2.z;
							r4.x = r3.z * 0.436 + r2.z;
							r2.z = r3.y * 0.55861;
							r2.z = r3.w * 0.615 + -r2.z;
							r4.y = -r3.z * 0.05639 + r2.z;
							r2.zw = -r1.xy + r4.xy;
							r2.z = dot(r2.zw, r2.zw);
							r2.z = sqrt(r2.z);
							r2.y = saturate(r2.y + -0.9);
							r2.y = r2.y + r2.z;
							r1.z = r1.z + r2.y;
							r1.w = asfloat(asint(r1.w) + 1);
						}
						r0.z = r1.z;
						r0.w = asfloat(asint(r0.w) + 1);
					}
					r1.xyzw = _DepthTex.Sample(sampler_DepthTex, r0.xy).xyzw;
					r0.w = r1.x * 0.01;
					r0.w = asfloat((uint)((_CullingDistance.x) < (r0.w)) * 0xffffffffu);
					if (asuint(r0.w) != 0u) discard;
					r1.xyzw = _MainTex.Sample(sampler_MainTex, r0.xy).xyzw;
					r2.xyz = r1.xyz * _Color.xyz;
					r0.z = r0.z * 0.11111111 + -_ChromaKeySimilarity.x;
					r3.xy = (float2)1.0 / float2(_ChromaKeySmoothRange.x, _ChromaKeySpillRange.x);
					r0.zw = saturate(r0.zz * r3.xy);
					r3.xy = r0.zw * (float2)-2.0 + (float2)3.0;
					r0.zw = r0.zw * r0.zw;
					r0.zw = r0.zw * r3.xy;
					r3.xy = r0.zw * r0.zw;
					r0.z = r0.w * r3.y;
					r0.w = dot(r2.xyz, float3(0.2126, 0.7152, 0.0722));
					r1.xyz = r1.xyz * _Color.xyz + -r0.www;
					r1.xyz = r0.zzz * r1.xyz + r0.www;
					r2.xw = _TextureDimension.zw;
					r2.yz = (float2)0;
					r4.xyzw = r0.xyxy + r2.xyzw;
					r5.xyzw = _DepthTex.Sample(sampler_DepthTex, r4.xy).xyzw;
					r0.xyzw = r0.xyxy + -r2.xyzw;
					r2.xyzw = _DepthTex.Sample(sampler_DepthTex, r0.xy).xyzw;
					r0.x = r2.x * 0.01;
					r0.x = r5.x * 0.01 + -r0.x;
					r2.xyzw = _DepthTex.Sample(sampler_DepthTex, r4.zw).xyzw;
					r4.xyzw = _DepthTex.Sample(sampler_DepthTex, r0.zw).xyzw;
					r0.y = r4.x * 0.01;
					r0.y = r2.x * 0.01 + -r0.y;
					r0.x = max(r0.x, -_DepthVariationClamp.x);
					r2.y = min(r0.x, _DepthVariationClamp.x);
					r0.x = max(r0.y, -_DepthVariationClamp.x);
					r2.x = min(r0.x, _DepthVariationClamp.x);
					r0.xy = _TextureDimension.zw * _TextureWorldSize.xy;
					r4.z = dot(r0.xx, _SmoothFactor.xx);
					r2.z = dot(r0.yy, _SmoothFactor.xx);
					r4.xy = (float2)0;
					r2.w = r4.z;
					r0.xy = r2.zx * r2.yw;
					r0.z = 0;
					r0.xyz = r4.xyz * r2.xyz + -r0.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					r2.w = r3.x * _Visible.x;
					r3.xy = v4.yy * transpose(unity_WorldToLight)[1].xy;
					r3.xy = transpose(unity_WorldToLight)[0].xy * v4.xx + r3.xy;
					r3.xy = transpose(unity_WorldToLight)[2].xy * v4.zz + r3.xy;
					r3.xy = r3.xy + transpose(unity_WorldToLight)[3].xy;
					r0.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r0.w) != 0u)
					{
						r0.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r4.xyz = v4.yyy * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r4.xyz = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v4.xxx + r4.xyz;
						r4.xyz = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v4.zzz + r4.xyz;
						r4.xyz = r4.xyz + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r4.xyz = (asuint(r0.www) != 0u) ? r4.xyz : v4.xyz;
						r4.xyz = r4.xyz + -unity_ProbeVolumeMin.xyz;
						r4.yzw = r4.xyz * unity_ProbeVolumeSizeInv.xyz;
						r0.w = r4.y * 0.25 + 0.75;
						r1.w = unity_ProbeVolumeParams.z * 0.5 + 0.75;
						r4.x = max(r0.w, r1.w);
						r4.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r4.xzw).xyzw;
					}
					else
					{
						r4.xyzw = (float4)1.0;
					}
					r0.w = saturate(dot(r4.xyzw, unity_OcclusionMaskSelector.xyzw));
					r3.xyzw = _LightTexture0.Sample(sampler_LightTexture0, r3.xy).xyzw;
					r0.w = r0.w * r3.w;
					r3.x = dot(v1.xyz, r0.xyz);
					r3.y = dot(v2.xyz, r0.xyz);
					r3.z = dot(v3.xyz, r0.xyz);
					r0.x = dot(r3.xyz, r3.xyz);
					r0.x = rsqrt(r0.x);
					r0.xyz = r0.xxx * r3.xyz;
					r3.xyz = r0.www * _LightColor0.xyz;
					r0.x = dot(r0.xyz, _WorldSpaceLightPos0.xyz);
					r0.x = max(r0.x, 0);
					r0.yzw = r1.xyz * r3.xyz;
					r0.xyz = r0.xxx * r0.yzw;
					r0.w = v6.z / _ProjectionParams.y;
					r0.w = -r0.w + 1.0;
					r0.w = r0.w * _ProjectionParams.z;
					r0.w = max(r0.w, 0);
					r0.w = r0.w * unity_FogParams.x;
					r0.w = r0.w * -r0.w;
					r0.w = exp2(r0.w);
					r2.xyz = r0.xyz * r0.www;
					o0.xyzw = r2.xyzw;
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
					v1.xyz = i.TEXCOORD0;
					v1.w = i.TEXCOORD6;
					v2.xyz = i.TEXCOORD1;
					v3.xyz = i.TEXCOORD2;
					v4.xyz = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD4;
					v6.xyz = i.TEXCOORD5;
					o0 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0;
					r0.xy = v5.yx / v5.ww;
					r0.zw = asfloat((uint2)(((float2)0) < (_FlipParams.xy)) * 0xffffffffu);
					r1.xy = -r0.xy + (float2)1.0;
					r0.x = (asuint(r0.z) != 0u) ? r1.y : r0.y;
					r0.z = -r1.x + 1.0;
					r0.y = (asuint(r0.w) != 0u) ? r0.z : r1.x;
					r1.xyzw = _MaskTex.Sample(sampler_MaskTex, r0.xy).xyzw;
					r0.z = asfloat((uint)((r1.x) == (0)) * 0xffffffffu);
					if (asuint(r0.z) != 0u) discard;
					r0.z = _ChromaKeyColor.y * 0.33609;
					r0.z = _ChromaKeyColor.x * -0.09991 + -r0.z;
					r1.x = _ChromaKeyColor.z * 0.436 + r0.z;
					r0.z = _ChromaKeyColor.y * 0.55861;
					r0.z = _ChromaKeyColor.x * 0.615 + -r0.z;
					r1.y = -_ChromaKeyColor.z * 0.05639 + r0.z;
					r0.zw = (float2)0;
					while (true)
					{
						r1.z = asfloat((uint)((asint(r0.w)) >= (3)) * 0xffffffffu);
						if (asuint(r1.z) != 0u) break;
						r1.z = (float)asint(r0.w);
						r2.x = r1.z + -1.0;
						r1.z = r0.z;
						r1.w = 0;
						while (true)
						{
							r2.z = asfloat((uint)((asint(r1.w)) >= (3)) * 0xffffffffu);
							if (asuint(r2.z) != 0u) break;
							r2.z = (float)asint(r1.w);
							r2.y = r2.z + -1.0;
							r2.yz = r2.xy * _TextureDimension.zw + r0.xy;
							r3.xyzw = _MainTex.Sample(sampler_MainTex, r2.yz).xyzw;
							r3.xyzw = r3.xyzx * _Color.xyzx;
							r2.y = dot(r3.wyz, float3(0.2126, 0.7152, 0.0722));
							r2.z = r3.y * 0.33609;
							r2.z = r3.x * -0.09991 + -r2.z;
							r4.x = r3.z * 0.436 + r2.z;
							r2.z = r3.y * 0.55861;
							r2.z = r3.w * 0.615 + -r2.z;
							r4.y = -r3.z * 0.05639 + r2.z;
							r2.zw = -r1.xy + r4.xy;
							r2.z = dot(r2.zw, r2.zw);
							r2.z = sqrt(r2.z);
							r2.y = saturate(r2.y + -0.9);
							r2.y = r2.y + r2.z;
							r1.z = r1.z + r2.y;
							r1.w = asfloat(asint(r1.w) + 1);
						}
						r0.z = r1.z;
						r0.w = asfloat(asint(r0.w) + 1);
					}
					r1.xyzw = _DepthTex.Sample(sampler_DepthTex, r0.xy).xyzw;
					r0.w = r1.x * 0.01;
					r0.w = asfloat((uint)((_CullingDistance.x) < (r0.w)) * 0xffffffffu);
					if (asuint(r0.w) != 0u) discard;
					r1.xyzw = _MainTex.Sample(sampler_MainTex, r0.xy).xyzw;
					r2.xyz = r1.xyz * _Color.xyz;
					r0.z = r0.z * 0.11111111 + -_ChromaKeySimilarity.x;
					r3.xy = (float2)1.0 / float2(_ChromaKeySmoothRange.x, _ChromaKeySpillRange.x);
					r0.zw = saturate(r0.zz * r3.xy);
					r3.xy = r0.zw * (float2)-2.0 + (float2)3.0;
					r0.zw = r0.zw * r0.zw;
					r0.zw = r0.zw * r3.xy;
					r3.xy = r0.zw * r0.zw;
					r0.z = r0.w * r3.y;
					r0.w = dot(r2.xyz, float3(0.2126, 0.7152, 0.0722));
					r1.xyz = r1.xyz * _Color.xyz + -r0.www;
					r1.xyz = r0.zzz * r1.xyz + r0.www;
					r2.xw = _TextureDimension.zw;
					r2.yz = (float2)0;
					r4.xyzw = r0.xyxy + r2.xyzw;
					r5.xyzw = _DepthTex.Sample(sampler_DepthTex, r4.xy).xyzw;
					r0.xyzw = r0.xyxy + -r2.xyzw;
					r2.xyzw = _DepthTex.Sample(sampler_DepthTex, r0.xy).xyzw;
					r0.x = r2.x * 0.01;
					r0.x = r5.x * 0.01 + -r0.x;
					r2.xyzw = _DepthTex.Sample(sampler_DepthTex, r4.zw).xyzw;
					r4.xyzw = _DepthTex.Sample(sampler_DepthTex, r0.zw).xyzw;
					r0.y = r4.x * 0.01;
					r0.y = r2.x * 0.01 + -r0.y;
					r0.x = max(r0.x, -_DepthVariationClamp.x);
					r2.y = min(r0.x, _DepthVariationClamp.x);
					r0.x = max(r0.y, -_DepthVariationClamp.x);
					r2.x = min(r0.x, _DepthVariationClamp.x);
					r0.xy = _TextureDimension.zw * _TextureWorldSize.xy;
					r4.z = dot(r0.xx, _SmoothFactor.xx);
					r2.z = dot(r0.yy, _SmoothFactor.xx);
					r4.xy = (float2)0;
					r2.w = r4.z;
					r0.xy = r2.zx * r2.yw;
					r0.z = 0;
					r0.xyz = r4.xyz * r2.xyz + -r0.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					r2.w = r3.x * _Visible.x;
					r3.xyz = -v4.xyz + _WorldSpaceLightPos0.xyz;
					r0.w = dot(r3.xyz, r3.xyz);
					r0.w = rsqrt(r0.w);
					r3.xyz = r0.www * r3.xyz;
					r4.xyz = v4.yyy * transpose(unity_WorldToLight)[1].xyz;
					r4.xyz = transpose(unity_WorldToLight)[0].xyz * v4.xxx + r4.xyz;
					r4.xyz = transpose(unity_WorldToLight)[2].xyz * v4.zzz + r4.xyz;
					r4.xyz = r4.xyz + transpose(unity_WorldToLight)[3].xyz;
					r0.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r0.w) != 0u)
					{
						r0.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r5.xyz = v4.yyy * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r5.xyz = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v4.xxx + r5.xyz;
						r5.xyz = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v4.zzz + r5.xyz;
						r5.xyz = r5.xyz + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r5.xyz = (asuint(r0.www) != 0u) ? r5.xyz : v4.xyz;
						r5.xyz = r5.xyz + -unity_ProbeVolumeMin.xyz;
						r5.yzw = r5.xyz * unity_ProbeVolumeSizeInv.xyz;
						r0.w = r5.y * 0.25 + 0.75;
						r1.w = unity_ProbeVolumeParams.z * 0.5 + 0.75;
						r5.x = max(r0.w, r1.w);
						r5.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r5.xzw).xyzw;
					}
					else
					{
						r5.xyzw = (float4)1.0;
					}
					r0.w = saturate(dot(r5.xyzw, unity_OcclusionMaskSelector.xyzw));
					r1.w = dot(r4.xyz, r4.xyz);
					r4.xyzw = _LightTexture0.Sample(sampler_LightTexture0, r1.ww).xyzw;
					r0.w = r0.w * r4.x;
					r4.x = dot(v1.xyz, r0.xyz);
					r4.y = dot(v2.xyz, r0.xyz);
					r4.z = dot(v3.xyz, r0.xyz);
					r0.x = dot(r4.xyz, r4.xyz);
					r0.x = rsqrt(r0.x);
					r0.xyz = r0.xxx * r4.xyz;
					r4.xyz = r0.www * _LightColor0.xyz;
					r0.x = dot(r0.xyz, r3.xyz);
					r0.x = max(r0.x, 0);
					r0.yzw = r1.xyz * r4.xyz;
					r0.xyz = r0.xxx * r0.yzw;
					r0.w = v1.w / _ProjectionParams.y;
					r0.w = -r0.w + 1.0;
					r0.w = r0.w * _ProjectionParams.z;
					r0.w = max(r0.w, 0);
					r0.w = r0.w * unity_FogParams.x;
					r0.w = r0.w * -r0.w;
					r0.w = exp2(r0.w);
					r2.xyz = r0.xyz * r0.www;
					o0.xyzw = r2.xyzw;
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
					v1.xyz = i.TEXCOORD0;
					v1.w = i.TEXCOORD6;
					v2.xyz = i.TEXCOORD1;
					v3.xyz = i.TEXCOORD2;
					v4.xyz = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD4;
					v6.xyz = i.TEXCOORD5;
					o0 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0;
					r0.xy = v5.yx / v5.ww;
					r0.zw = asfloat((uint2)(((float2)0) < (_FlipParams.xy)) * 0xffffffffu);
					r1.xy = -r0.xy + (float2)1.0;
					r0.x = (asuint(r0.z) != 0u) ? r1.y : r0.y;
					r0.z = -r1.x + 1.0;
					r0.y = (asuint(r0.w) != 0u) ? r0.z : r1.x;
					r1.xyzw = _MaskTex.Sample(sampler_MaskTex, r0.xy).xyzw;
					r0.z = asfloat((uint)((r1.x) == (0)) * 0xffffffffu);
					if (asuint(r0.z) != 0u) discard;
					r0.z = _ChromaKeyColor.y * 0.33609;
					r0.z = _ChromaKeyColor.x * -0.09991 + -r0.z;
					r1.x = _ChromaKeyColor.z * 0.436 + r0.z;
					r0.z = _ChromaKeyColor.y * 0.55861;
					r0.z = _ChromaKeyColor.x * 0.615 + -r0.z;
					r1.y = -_ChromaKeyColor.z * 0.05639 + r0.z;
					r0.zw = (float2)0;
					while (true)
					{
						r1.z = asfloat((uint)((asint(r0.w)) >= (3)) * 0xffffffffu);
						if (asuint(r1.z) != 0u) break;
						r1.z = (float)asint(r0.w);
						r2.x = r1.z + -1.0;
						r1.z = r0.z;
						r1.w = 0;
						while (true)
						{
							r2.z = asfloat((uint)((asint(r1.w)) >= (3)) * 0xffffffffu);
							if (asuint(r2.z) != 0u) break;
							r2.z = (float)asint(r1.w);
							r2.y = r2.z + -1.0;
							r2.yz = r2.xy * _TextureDimension.zw + r0.xy;
							r3.xyzw = _MainTex.Sample(sampler_MainTex, r2.yz).xyzw;
							r3.xyzw = r3.xyzx * _Color.xyzx;
							r2.y = dot(r3.wyz, float3(0.2126, 0.7152, 0.0722));
							r2.z = r3.y * 0.33609;
							r2.z = r3.x * -0.09991 + -r2.z;
							r4.x = r3.z * 0.436 + r2.z;
							r2.z = r3.y * 0.55861;
							r2.z = r3.w * 0.615 + -r2.z;
							r4.y = -r3.z * 0.05639 + r2.z;
							r2.zw = -r1.xy + r4.xy;
							r2.z = dot(r2.zw, r2.zw);
							r2.z = sqrt(r2.z);
							r2.y = saturate(r2.y + -0.9);
							r2.y = r2.y + r2.z;
							r1.z = r1.z + r2.y;
							r1.w = asfloat(asint(r1.w) + 1);
						}
						r0.z = r1.z;
						r0.w = asfloat(asint(r0.w) + 1);
					}
					r1.xyzw = _DepthTex.Sample(sampler_DepthTex, r0.xy).xyzw;
					r0.w = r1.x * 0.01;
					r0.w = asfloat((uint)((_CullingDistance.x) < (r0.w)) * 0xffffffffu);
					if (asuint(r0.w) != 0u) discard;
					r1.xyzw = _MainTex.Sample(sampler_MainTex, r0.xy).xyzw;
					r2.xyz = r1.xyz * _Color.xyz;
					r0.z = r0.z * 0.11111111 + -_ChromaKeySimilarity.x;
					r3.xy = (float2)1.0 / float2(_ChromaKeySmoothRange.x, _ChromaKeySpillRange.x);
					r0.zw = saturate(r0.zz * r3.xy);
					r3.xy = r0.zw * (float2)-2.0 + (float2)3.0;
					r0.zw = r0.zw * r0.zw;
					r0.zw = r0.zw * r3.xy;
					r3.xy = r0.zw * r0.zw;
					r0.z = r0.w * r3.y;
					r0.w = dot(r2.xyz, float3(0.2126, 0.7152, 0.0722));
					r1.xyz = r1.xyz * _Color.xyz + -r0.www;
					r1.xyz = r0.zzz * r1.xyz + r0.www;
					r2.xw = _TextureDimension.zw;
					r2.yz = (float2)0;
					r4.xyzw = r0.xyxy + r2.xyzw;
					r5.xyzw = _DepthTex.Sample(sampler_DepthTex, r4.xy).xyzw;
					r0.xyzw = r0.xyxy + -r2.xyzw;
					r2.xyzw = _DepthTex.Sample(sampler_DepthTex, r0.xy).xyzw;
					r0.x = r2.x * 0.01;
					r0.x = r5.x * 0.01 + -r0.x;
					r2.xyzw = _DepthTex.Sample(sampler_DepthTex, r4.zw).xyzw;
					r4.xyzw = _DepthTex.Sample(sampler_DepthTex, r0.zw).xyzw;
					r0.y = r4.x * 0.01;
					r0.y = r2.x * 0.01 + -r0.y;
					r0.x = max(r0.x, -_DepthVariationClamp.x);
					r2.y = min(r0.x, _DepthVariationClamp.x);
					r0.x = max(r0.y, -_DepthVariationClamp.x);
					r2.x = min(r0.x, _DepthVariationClamp.x);
					r0.xy = _TextureDimension.zw * _TextureWorldSize.xy;
					r4.z = dot(r0.xx, _SmoothFactor.xx);
					r2.z = dot(r0.yy, _SmoothFactor.xx);
					r4.xy = (float2)0;
					r2.w = r4.z;
					r0.xy = r2.zx * r2.yw;
					r0.z = 0;
					r0.xyz = r4.xyz * r2.xyz + -r0.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					r2.w = r3.x * _Visible.x;
					r3.xyz = -v4.xyz + _WorldSpaceLightPos0.xyz;
					r0.w = dot(r3.xyz, r3.xyz);
					r0.w = rsqrt(r0.w);
					r3.xyz = r0.www * r3.xyz;
					r4.xyz = v4.yyy * transpose(unity_WorldToLight)[1].xyz;
					r4.xyz = transpose(unity_WorldToLight)[0].xyz * v4.xxx + r4.xyz;
					r4.xyz = transpose(unity_WorldToLight)[2].xyz * v4.zzz + r4.xyz;
					r4.xyz = r4.xyz + transpose(unity_WorldToLight)[3].xyz;
					r0.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r0.w) != 0u)
					{
						r0.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r5.xyz = v4.yyy * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r5.xyz = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v4.xxx + r5.xyz;
						r5.xyz = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v4.zzz + r5.xyz;
						r5.xyz = r5.xyz + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r5.xyz = (asuint(r0.www) != 0u) ? r5.xyz : v4.xyz;
						r5.xyz = r5.xyz + -unity_ProbeVolumeMin.xyz;
						r5.yzw = r5.xyz * unity_ProbeVolumeSizeInv.xyz;
						r0.w = r5.y * 0.25 + 0.75;
						r1.w = unity_ProbeVolumeParams.z * 0.5 + 0.75;
						r5.x = max(r0.w, r1.w);
						r5.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r5.xzw).xyzw;
					}
					else
					{
						r5.xyzw = (float4)1.0;
					}
					r0.w = saturate(dot(r5.xyzw, unity_OcclusionMaskSelector.xyzw));
					r1.w = dot(r4.xyz, r4.xyz);
					r5.xyzw = _LightTextureB0.Sample(sampler_LightTextureB0, r1.ww).xyzw;
					r4.xyzw = _LightTexture0.Sample(sampler_LightTexture0, r4.xyz).xyzw;
					r1.w = r4.w * r5.x;
					r0.w = r0.w * r1.w;
					r4.x = dot(v1.xyz, r0.xyz);
					r4.y = dot(v2.xyz, r0.xyz);
					r4.z = dot(v3.xyz, r0.xyz);
					r0.x = dot(r4.xyz, r4.xyz);
					r0.x = rsqrt(r0.x);
					r0.xyz = r0.xxx * r4.xyz;
					r4.xyz = r0.www * _LightColor0.xyz;
					r0.x = dot(r0.xyz, r3.xyz);
					r0.x = max(r0.x, 0);
					r0.yzw = r1.xyz * r4.xyz;
					r0.xyz = r0.xxx * r0.yzw;
					r0.w = v1.w / _ProjectionParams.y;
					r0.w = -r0.w + 1.0;
					r0.w = r0.w * _ProjectionParams.z;
					r0.w = max(r0.w, 0);
					r0.w = r0.w * unity_FogParams.x;
					r0.w = r0.w * -r0.w;
					r0.w = exp2(r0.w);
					r2.xyz = r0.xyz * r0.www;
					o0.xyzw = r2.xyzw;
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
					v1.xyz = i.TEXCOORD0;
					v1.w = i.TEXCOORD6;
					v2.xyz = i.TEXCOORD1;
					v3.xyz = i.TEXCOORD2;
					v4.xyz = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD4;
					v6.xyzw = i.TEXCOORD5;
					o0 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0;
					r0.xy = v5.yx / v5.ww;
					r0.zw = asfloat((uint2)(((float2)0) < (_FlipParams.xy)) * 0xffffffffu);
					r1.xy = -r0.xy + (float2)1.0;
					r0.x = (asuint(r0.z) != 0u) ? r1.y : r0.y;
					r0.z = -r1.x + 1.0;
					r0.y = (asuint(r0.w) != 0u) ? r0.z : r1.x;
					r1.xyzw = _MaskTex.Sample(sampler_MaskTex, r0.xy).xyzw;
					r0.z = asfloat((uint)((r1.x) == (0)) * 0xffffffffu);
					if (asuint(r0.z) != 0u) discard;
					r0.z = _ChromaKeyColor.y * 0.33609;
					r0.z = _ChromaKeyColor.x * -0.09991 + -r0.z;
					r1.x = _ChromaKeyColor.z * 0.436 + r0.z;
					r0.z = _ChromaKeyColor.y * 0.55861;
					r0.z = _ChromaKeyColor.x * 0.615 + -r0.z;
					r1.y = -_ChromaKeyColor.z * 0.05639 + r0.z;
					r0.zw = (float2)0;
					while (true)
					{
						r1.z = asfloat((uint)((asint(r0.w)) >= (3)) * 0xffffffffu);
						if (asuint(r1.z) != 0u) break;
						r1.z = (float)asint(r0.w);
						r2.x = r1.z + -1.0;
						r1.z = r0.z;
						r1.w = 0;
						while (true)
						{
							r2.z = asfloat((uint)((asint(r1.w)) >= (3)) * 0xffffffffu);
							if (asuint(r2.z) != 0u) break;
							r2.z = (float)asint(r1.w);
							r2.y = r2.z + -1.0;
							r2.yz = r2.xy * _TextureDimension.zw + r0.xy;
							r3.xyzw = _MainTex.Sample(sampler_MainTex, r2.yz).xyzw;
							r3.xyzw = r3.xyzx * _Color.xyzx;
							r2.y = dot(r3.wyz, float3(0.2126, 0.7152, 0.0722));
							r2.z = r3.y * 0.33609;
							r2.z = r3.x * -0.09991 + -r2.z;
							r4.x = r3.z * 0.436 + r2.z;
							r2.z = r3.y * 0.55861;
							r2.z = r3.w * 0.615 + -r2.z;
							r4.y = -r3.z * 0.05639 + r2.z;
							r2.zw = -r1.xy + r4.xy;
							r2.z = dot(r2.zw, r2.zw);
							r2.z = sqrt(r2.z);
							r2.y = saturate(r2.y + -0.9);
							r2.y = r2.y + r2.z;
							r1.z = r1.z + r2.y;
							r1.w = asfloat(asint(r1.w) + 1);
						}
						r0.z = r1.z;
						r0.w = asfloat(asint(r0.w) + 1);
					}
					r1.xyzw = _DepthTex.Sample(sampler_DepthTex, r0.xy).xyzw;
					r0.w = r1.x * 0.01;
					r0.w = asfloat((uint)((_CullingDistance.x) < (r0.w)) * 0xffffffffu);
					if (asuint(r0.w) != 0u) discard;
					r1.xyzw = _MainTex.Sample(sampler_MainTex, r0.xy).xyzw;
					r2.xyz = r1.xyz * _Color.xyz;
					r0.z = r0.z * 0.11111111 + -_ChromaKeySimilarity.x;
					r3.xy = (float2)1.0 / float2(_ChromaKeySmoothRange.x, _ChromaKeySpillRange.x);
					r0.zw = saturate(r0.zz * r3.xy);
					r3.xy = r0.zw * (float2)-2.0 + (float2)3.0;
					r0.zw = r0.zw * r0.zw;
					r0.zw = r0.zw * r3.xy;
					r3.xy = r0.zw * r0.zw;
					r0.z = r0.w * r3.y;
					r0.w = dot(r2.xyz, float3(0.2126, 0.7152, 0.0722));
					r1.xyz = r1.xyz * _Color.xyz + -r0.www;
					r1.xyz = r0.zzz * r1.xyz + r0.www;
					r2.xw = _TextureDimension.zw;
					r2.yz = (float2)0;
					r4.xyzw = r0.xyxy + r2.xyzw;
					r5.xyzw = _DepthTex.Sample(sampler_DepthTex, r4.xy).xyzw;
					r0.xyzw = r0.xyxy + -r2.xyzw;
					r2.xyzw = _DepthTex.Sample(sampler_DepthTex, r0.xy).xyzw;
					r0.x = r2.x * 0.01;
					r0.x = r5.x * 0.01 + -r0.x;
					r2.xyzw = _DepthTex.Sample(sampler_DepthTex, r4.zw).xyzw;
					r4.xyzw = _DepthTex.Sample(sampler_DepthTex, r0.zw).xyzw;
					r0.y = r4.x * 0.01;
					r0.y = r2.x * 0.01 + -r0.y;
					r0.x = max(r0.x, -_DepthVariationClamp.x);
					r2.y = min(r0.x, _DepthVariationClamp.x);
					r0.x = max(r0.y, -_DepthVariationClamp.x);
					r2.x = min(r0.x, _DepthVariationClamp.x);
					r0.xy = _TextureDimension.zw * _TextureWorldSize.xy;
					r4.z = dot(r0.xx, _SmoothFactor.xx);
					r2.z = dot(r0.yy, _SmoothFactor.xx);
					r4.xy = (float2)0;
					r2.w = r4.z;
					r0.xy = r2.zx * r2.yw;
					r0.z = 0;
					r0.xyz = r4.xyz * r2.xyz + -r0.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					r2.w = r3.x * _Visible.x;
					r3.xyz = -v4.xyz + _WorldSpaceLightPos0.xyz;
					r0.w = dot(r3.xyz, r3.xyz);
					r0.w = rsqrt(r0.w);
					r3.xyz = r0.www * r3.xyz;
					r4.xyzw = v4.yyyy * transpose(unity_WorldToLight)[1].xyzw;
					r4.xyzw = transpose(unity_WorldToLight)[0].xyzw * v4.xxxx + r4.xyzw;
					r4.xyzw = transpose(unity_WorldToLight)[2].xyzw * v4.zzzz + r4.xyzw;
					r4.xyzw = r4.xyzw + transpose(unity_WorldToLight)[3].xyzw;
					r0.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r0.w) != 0u)
					{
						r0.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r5.xyz = v4.yyy * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r5.xyz = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v4.xxx + r5.xyz;
						r5.xyz = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v4.zzz + r5.xyz;
						r5.xyz = r5.xyz + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r5.xyz = (asuint(r0.www) != 0u) ? r5.xyz : v4.xyz;
						r5.xyz = r5.xyz + -unity_ProbeVolumeMin.xyz;
						r5.yzw = r5.xyz * unity_ProbeVolumeSizeInv.xyz;
						r0.w = r5.y * 0.25 + 0.75;
						r1.w = unity_ProbeVolumeParams.z * 0.5 + 0.75;
						r5.x = max(r0.w, r1.w);
						r5.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r5.xzw).xyzw;
					}
					else
					{
						r5.xyzw = (float4)1.0;
					}
					r0.w = saturate(dot(r5.xyzw, unity_OcclusionMaskSelector.xyzw));
					r1.w = asfloat((uint)((0) < (r4.z)) * 0xffffffffu);
					r1.w = asfloat(asuint(r1.w) & 0x3f800000u);
					r5.xy = r4.xy / r4.ww;
					r5.xy = r5.xy + (float2)0.5;
					r5.xyzw = _LightTexture0.Sample(sampler_LightTexture0, r5.xy).xyzw;
					r1.w = r1.w * r5.w;
					r3.w = dot(r4.xyz, r4.xyz);
					r4.xyzw = _LightTextureB0.Sample(sampler_LightTextureB0, r3.ww).xyzw;
					r1.w = r1.w * r4.x;
					r0.w = r0.w * r1.w;
					r4.x = dot(v1.xyz, r0.xyz);
					r4.y = dot(v2.xyz, r0.xyz);
					r4.z = dot(v3.xyz, r0.xyz);
					r0.x = dot(r4.xyz, r4.xyz);
					r0.x = rsqrt(r0.x);
					r0.xyz = r0.xxx * r4.xyz;
					r4.xyz = r0.www * _LightColor0.xyz;
					r0.x = dot(r0.xyz, r3.xyz);
					r0.x = max(r0.x, 0);
					r0.yzw = r1.xyz * r4.xyz;
					r0.xyz = r0.xxx * r0.yzw;
					r0.w = v1.w / _ProjectionParams.y;
					r0.w = -r0.w + 1.0;
					r0.w = r0.w * _ProjectionParams.z;
					r0.w = max(r0.w, 0);
					r0.w = r0.w * unity_FogParams.x;
					r0.w = r0.w * -r0.w;
					r0.w = exp2(r0.w);
					r2.xyz = r0.xyz * r0.www;
					o0.xyzw = r2.xyzw;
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
					v1.xyz = i.TEXCOORD0;
					v2.xyz = i.TEXCOORD1;
					v3.xyz = i.TEXCOORD2;
					v4.xyz = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD4;
					o0 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0;
					r0.xy = v5.yx / v5.ww;
					r0.zw = asfloat((uint2)(((float2)0) < (_FlipParams.xy)) * 0xffffffffu);
					r1.xy = -r0.xy + (float2)1.0;
					r0.x = (asuint(r0.z) != 0u) ? r1.y : r0.y;
					r0.z = -r1.x + 1.0;
					r0.y = (asuint(r0.w) != 0u) ? r0.z : r1.x;
					r1.xyzw = _MaskTex.Sample(sampler_MaskTex, r0.xy).xyzw;
					r0.z = asfloat((uint)((r1.x) == (0)) * 0xffffffffu);
					if (asuint(r0.z) != 0u) discard;
					r0.z = _ChromaKeyColor.y * 0.33609;
					r0.z = _ChromaKeyColor.x * -0.09991 + -r0.z;
					r1.x = _ChromaKeyColor.z * 0.436 + r0.z;
					r0.z = _ChromaKeyColor.y * 0.55861;
					r0.z = _ChromaKeyColor.x * 0.615 + -r0.z;
					r1.y = -_ChromaKeyColor.z * 0.05639 + r0.z;
					r0.zw = (float2)0;
					while (true)
					{
						r1.z = asfloat((uint)((asint(r0.w)) >= (3)) * 0xffffffffu);
						if (asuint(r1.z) != 0u) break;
						r1.z = (float)asint(r0.w);
						r2.x = r1.z + -1.0;
						r1.z = r0.z;
						r1.w = 0;
						while (true)
						{
							r2.z = asfloat((uint)((asint(r1.w)) >= (3)) * 0xffffffffu);
							if (asuint(r2.z) != 0u) break;
							r2.z = (float)asint(r1.w);
							r2.y = r2.z + -1.0;
							r2.yz = r2.xy * _TextureDimension.zw + r0.xy;
							r3.xyzw = _MainTex.Sample(sampler_MainTex, r2.yz).xyzw;
							r3.xyzw = r3.xyzx * _Color.xyzx;
							r2.y = dot(r3.wyz, float3(0.2126, 0.7152, 0.0722));
							r2.z = r3.y * 0.33609;
							r2.z = r3.x * -0.09991 + -r2.z;
							r4.x = r3.z * 0.436 + r2.z;
							r2.z = r3.y * 0.55861;
							r2.z = r3.w * 0.615 + -r2.z;
							r4.y = -r3.z * 0.05639 + r2.z;
							r2.zw = -r1.xy + r4.xy;
							r2.z = dot(r2.zw, r2.zw);
							r2.z = sqrt(r2.z);
							r2.y = saturate(r2.y + -0.9);
							r2.y = r2.y + r2.z;
							r1.z = r1.z + r2.y;
							r1.w = asfloat(asint(r1.w) + 1);
						}
						r0.z = r1.z;
						r0.w = asfloat(asint(r0.w) + 1);
					}
					r1.xyzw = _DepthTex.Sample(sampler_DepthTex, r0.xy).xyzw;
					r0.w = r1.x * 0.01;
					r0.w = asfloat((uint)((_CullingDistance.x) < (r0.w)) * 0xffffffffu);
					if (asuint(r0.w) != 0u) discard;
					r1.xyzw = _MainTex.Sample(sampler_MainTex, r0.xy).xyzw;
					r2.xyz = r1.xyz * _Color.xyz;
					r0.z = r0.z * 0.11111111 + -_ChromaKeySimilarity.x;
					r3.xy = (float2)1.0 / float2(_ChromaKeySmoothRange.x, _ChromaKeySpillRange.x);
					r0.zw = saturate(r0.zz * r3.xy);
					r3.xy = r0.zw * (float2)-2.0 + (float2)3.0;
					r0.zw = r0.zw * r0.zw;
					r0.zw = r0.zw * r3.xy;
					r3.xy = r0.zw * r0.zw;
					r0.z = r0.w * r3.y;
					r0.w = dot(r2.xyz, float3(0.2126, 0.7152, 0.0722));
					r1.xyz = r1.xyz * _Color.xyz + -r0.www;
					r1.xyz = r0.zzz * r1.xyz + r0.www;
					r2.xw = _TextureDimension.zw;
					r2.yz = (float2)0;
					r4.xyzw = r0.xyxy + r2.xyzw;
					r5.xyzw = _DepthTex.Sample(sampler_DepthTex, r4.xy).xyzw;
					r0.xyzw = r0.xyxy + -r2.xyzw;
					r2.xyzw = _DepthTex.Sample(sampler_DepthTex, r0.xy).xyzw;
					r0.x = r2.x * 0.01;
					r0.x = r5.x * 0.01 + -r0.x;
					r2.xyzw = _DepthTex.Sample(sampler_DepthTex, r4.zw).xyzw;
					r4.xyzw = _DepthTex.Sample(sampler_DepthTex, r0.zw).xyzw;
					r0.y = r4.x * 0.01;
					r0.y = r2.x * 0.01 + -r0.y;
					r0.x = max(r0.x, -_DepthVariationClamp.x);
					r2.y = min(r0.x, _DepthVariationClamp.x);
					r0.x = max(r0.y, -_DepthVariationClamp.x);
					r2.x = min(r0.x, _DepthVariationClamp.x);
					r0.xy = _TextureDimension.zw * _TextureWorldSize.xy;
					r4.z = dot(r0.xx, _SmoothFactor.xx);
					r2.z = dot(r0.yy, _SmoothFactor.xx);
					r4.xy = (float2)0;
					r2.w = r4.z;
					r0.xy = r2.zx * r2.yw;
					r0.z = 0;
					r0.xyz = r4.xyz * r2.xyz + -r0.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					r2.w = r3.x * _Visible.x;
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
						r0.w = r3.y * 0.25 + 0.75;
						r1.w = unity_ProbeVolumeParams.z * 0.5 + 0.75;
						r3.x = max(r0.w, r1.w);
						r3.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r3.xzw).xyzw;
					}
					else
					{
						r3.xyzw = (float4)1.0;
					}
					r0.w = saturate(dot(r3.xyzw, unity_OcclusionMaskSelector.xyzw));
					r3.x = dot(v1.xyz, r0.xyz);
					r3.y = dot(v2.xyz, r0.xyz);
					r3.z = dot(v3.xyz, r0.xyz);
					r0.x = dot(r3.xyz, r3.xyz);
					r0.x = rsqrt(r0.x);
					r0.xyz = r0.xxx * r3.xyz;
					r3.xyz = r0.www * _LightColor0.xyz;
					r0.x = dot(r0.xyz, _WorldSpaceLightPos0.xyz);
					r0.x = max(r0.x, 0);
					r0.yzw = r1.xyz * r3.xyz;
					r2.xyz = r0.xxx * r0.yzw;
					o0.xyzw = r2.xyzw;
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
					float4 v6 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xyz = i.TEXCOORD0;
					v2.xyz = i.TEXCOORD1;
					v3.xyz = i.TEXCOORD2;
					v4.xyz = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD4;
					v6.xy = i.TEXCOORD5;
					o0 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0;
					r0.xy = v5.yx / v5.ww;
					r0.zw = asfloat((uint2)(((float2)0) < (_FlipParams.xy)) * 0xffffffffu);
					r1.xy = -r0.xy + (float2)1.0;
					r0.x = (asuint(r0.z) != 0u) ? r1.y : r0.y;
					r0.z = -r1.x + 1.0;
					r0.y = (asuint(r0.w) != 0u) ? r0.z : r1.x;
					r1.xyzw = _MaskTex.Sample(sampler_MaskTex, r0.xy).xyzw;
					r0.z = asfloat((uint)((r1.x) == (0)) * 0xffffffffu);
					if (asuint(r0.z) != 0u) discard;
					r0.z = _ChromaKeyColor.y * 0.33609;
					r0.z = _ChromaKeyColor.x * -0.09991 + -r0.z;
					r1.x = _ChromaKeyColor.z * 0.436 + r0.z;
					r0.z = _ChromaKeyColor.y * 0.55861;
					r0.z = _ChromaKeyColor.x * 0.615 + -r0.z;
					r1.y = -_ChromaKeyColor.z * 0.05639 + r0.z;
					r0.zw = (float2)0;
					while (true)
					{
						r1.z = asfloat((uint)((asint(r0.w)) >= (3)) * 0xffffffffu);
						if (asuint(r1.z) != 0u) break;
						r1.z = (float)asint(r0.w);
						r2.x = r1.z + -1.0;
						r1.z = r0.z;
						r1.w = 0;
						while (true)
						{
							r2.z = asfloat((uint)((asint(r1.w)) >= (3)) * 0xffffffffu);
							if (asuint(r2.z) != 0u) break;
							r2.z = (float)asint(r1.w);
							r2.y = r2.z + -1.0;
							r2.yz = r2.xy * _TextureDimension.zw + r0.xy;
							r3.xyzw = _MainTex.Sample(sampler_MainTex, r2.yz).xyzw;
							r3.xyzw = r3.xyzx * _Color.xyzx;
							r2.y = dot(r3.wyz, float3(0.2126, 0.7152, 0.0722));
							r2.z = r3.y * 0.33609;
							r2.z = r3.x * -0.09991 + -r2.z;
							r4.x = r3.z * 0.436 + r2.z;
							r2.z = r3.y * 0.55861;
							r2.z = r3.w * 0.615 + -r2.z;
							r4.y = -r3.z * 0.05639 + r2.z;
							r2.zw = -r1.xy + r4.xy;
							r2.z = dot(r2.zw, r2.zw);
							r2.z = sqrt(r2.z);
							r2.y = saturate(r2.y + -0.9);
							r2.y = r2.y + r2.z;
							r1.z = r1.z + r2.y;
							r1.w = asfloat(asint(r1.w) + 1);
						}
						r0.z = r1.z;
						r0.w = asfloat(asint(r0.w) + 1);
					}
					r1.xyzw = _DepthTex.Sample(sampler_DepthTex, r0.xy).xyzw;
					r0.w = r1.x * 0.01;
					r0.w = asfloat((uint)((_CullingDistance.x) < (r0.w)) * 0xffffffffu);
					if (asuint(r0.w) != 0u) discard;
					r1.xyzw = _MainTex.Sample(sampler_MainTex, r0.xy).xyzw;
					r2.xyz = r1.xyz * _Color.xyz;
					r0.z = r0.z * 0.11111111 + -_ChromaKeySimilarity.x;
					r3.xy = (float2)1.0 / float2(_ChromaKeySmoothRange.x, _ChromaKeySpillRange.x);
					r0.zw = saturate(r0.zz * r3.xy);
					r3.xy = r0.zw * (float2)-2.0 + (float2)3.0;
					r0.zw = r0.zw * r0.zw;
					r0.zw = r0.zw * r3.xy;
					r3.xy = r0.zw * r0.zw;
					r0.z = r0.w * r3.y;
					r0.w = dot(r2.xyz, float3(0.2126, 0.7152, 0.0722));
					r1.xyz = r1.xyz * _Color.xyz + -r0.www;
					r1.xyz = r0.zzz * r1.xyz + r0.www;
					r2.xw = _TextureDimension.zw;
					r2.yz = (float2)0;
					r4.xyzw = r0.xyxy + r2.xyzw;
					r5.xyzw = _DepthTex.Sample(sampler_DepthTex, r4.xy).xyzw;
					r0.xyzw = r0.xyxy + -r2.xyzw;
					r2.xyzw = _DepthTex.Sample(sampler_DepthTex, r0.xy).xyzw;
					r0.x = r2.x * 0.01;
					r0.x = r5.x * 0.01 + -r0.x;
					r2.xyzw = _DepthTex.Sample(sampler_DepthTex, r4.zw).xyzw;
					r4.xyzw = _DepthTex.Sample(sampler_DepthTex, r0.zw).xyzw;
					r0.y = r4.x * 0.01;
					r0.y = r2.x * 0.01 + -r0.y;
					r0.x = max(r0.x, -_DepthVariationClamp.x);
					r2.y = min(r0.x, _DepthVariationClamp.x);
					r0.x = max(r0.y, -_DepthVariationClamp.x);
					r2.x = min(r0.x, _DepthVariationClamp.x);
					r0.xy = _TextureDimension.zw * _TextureWorldSize.xy;
					r4.z = dot(r0.xx, _SmoothFactor.xx);
					r2.z = dot(r0.yy, _SmoothFactor.xx);
					r4.xy = (float2)0;
					r2.w = r4.z;
					r0.xy = r2.zx * r2.yw;
					r0.z = 0;
					r0.xyz = r4.xyz * r2.xyz + -r0.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					r2.w = r3.x * _Visible.x;
					r3.xy = v4.yy * transpose(unity_WorldToLight)[1].xy;
					r3.xy = transpose(unity_WorldToLight)[0].xy * v4.xx + r3.xy;
					r3.xy = transpose(unity_WorldToLight)[2].xy * v4.zz + r3.xy;
					r3.xy = r3.xy + transpose(unity_WorldToLight)[3].xy;
					r0.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r0.w) != 0u)
					{
						r0.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r4.xyz = v4.yyy * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r4.xyz = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v4.xxx + r4.xyz;
						r4.xyz = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v4.zzz + r4.xyz;
						r4.xyz = r4.xyz + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r4.xyz = (asuint(r0.www) != 0u) ? r4.xyz : v4.xyz;
						r4.xyz = r4.xyz + -unity_ProbeVolumeMin.xyz;
						r4.yzw = r4.xyz * unity_ProbeVolumeSizeInv.xyz;
						r0.w = r4.y * 0.25 + 0.75;
						r1.w = unity_ProbeVolumeParams.z * 0.5 + 0.75;
						r4.x = max(r0.w, r1.w);
						r4.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r4.xzw).xyzw;
					}
					else
					{
						r4.xyzw = (float4)1.0;
					}
					r0.w = saturate(dot(r4.xyzw, unity_OcclusionMaskSelector.xyzw));
					r3.xyzw = _LightTexture0.Sample(sampler_LightTexture0, r3.xy).xyzw;
					r0.w = r0.w * r3.w;
					r3.x = dot(v1.xyz, r0.xyz);
					r3.y = dot(v2.xyz, r0.xyz);
					r3.z = dot(v3.xyz, r0.xyz);
					r0.x = dot(r3.xyz, r3.xyz);
					r0.x = rsqrt(r0.x);
					r0.xyz = r0.xxx * r3.xyz;
					r3.xyz = r0.www * _LightColor0.xyz;
					r0.x = dot(r0.xyz, _WorldSpaceLightPos0.xyz);
					r0.x = max(r0.x, 0);
					r0.yzw = r1.xyz * r3.xyz;
					r2.xyz = r0.xxx * r0.yzw;
					o0.xyzw = r2.xyzw;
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
					v1.xyz = i.TEXCOORD0;
					v2.xyz = i.TEXCOORD1;
					v3.xyz = i.TEXCOORD2;
					v4.xyz = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD4;
					v6.xyz = i.TEXCOORD5;
					o0 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0;
					r0.xy = v5.yx / v5.ww;
					r0.zw = asfloat((uint2)(((float2)0) < (_FlipParams.xy)) * 0xffffffffu);
					r1.xy = -r0.xy + (float2)1.0;
					r0.x = (asuint(r0.z) != 0u) ? r1.y : r0.y;
					r0.z = -r1.x + 1.0;
					r0.y = (asuint(r0.w) != 0u) ? r0.z : r1.x;
					r1.xyzw = _MaskTex.Sample(sampler_MaskTex, r0.xy).xyzw;
					r0.z = asfloat((uint)((r1.x) == (0)) * 0xffffffffu);
					if (asuint(r0.z) != 0u) discard;
					r0.z = _ChromaKeyColor.y * 0.33609;
					r0.z = _ChromaKeyColor.x * -0.09991 + -r0.z;
					r1.x = _ChromaKeyColor.z * 0.436 + r0.z;
					r0.z = _ChromaKeyColor.y * 0.55861;
					r0.z = _ChromaKeyColor.x * 0.615 + -r0.z;
					r1.y = -_ChromaKeyColor.z * 0.05639 + r0.z;
					r0.zw = (float2)0;
					while (true)
					{
						r1.z = asfloat((uint)((asint(r0.w)) >= (3)) * 0xffffffffu);
						if (asuint(r1.z) != 0u) break;
						r1.z = (float)asint(r0.w);
						r2.x = r1.z + -1.0;
						r1.z = r0.z;
						r1.w = 0;
						while (true)
						{
							r2.z = asfloat((uint)((asint(r1.w)) >= (3)) * 0xffffffffu);
							if (asuint(r2.z) != 0u) break;
							r2.z = (float)asint(r1.w);
							r2.y = r2.z + -1.0;
							r2.yz = r2.xy * _TextureDimension.zw + r0.xy;
							r3.xyzw = _MainTex.Sample(sampler_MainTex, r2.yz).xyzw;
							r3.xyzw = r3.xyzx * _Color.xyzx;
							r2.y = dot(r3.wyz, float3(0.2126, 0.7152, 0.0722));
							r2.z = r3.y * 0.33609;
							r2.z = r3.x * -0.09991 + -r2.z;
							r4.x = r3.z * 0.436 + r2.z;
							r2.z = r3.y * 0.55861;
							r2.z = r3.w * 0.615 + -r2.z;
							r4.y = -r3.z * 0.05639 + r2.z;
							r2.zw = -r1.xy + r4.xy;
							r2.z = dot(r2.zw, r2.zw);
							r2.z = sqrt(r2.z);
							r2.y = saturate(r2.y + -0.9);
							r2.y = r2.y + r2.z;
							r1.z = r1.z + r2.y;
							r1.w = asfloat(asint(r1.w) + 1);
						}
						r0.z = r1.z;
						r0.w = asfloat(asint(r0.w) + 1);
					}
					r1.xyzw = _DepthTex.Sample(sampler_DepthTex, r0.xy).xyzw;
					r0.w = r1.x * 0.01;
					r0.w = asfloat((uint)((_CullingDistance.x) < (r0.w)) * 0xffffffffu);
					if (asuint(r0.w) != 0u) discard;
					r1.xyzw = _MainTex.Sample(sampler_MainTex, r0.xy).xyzw;
					r2.xyz = r1.xyz * _Color.xyz;
					r0.z = r0.z * 0.11111111 + -_ChromaKeySimilarity.x;
					r3.xy = (float2)1.0 / float2(_ChromaKeySmoothRange.x, _ChromaKeySpillRange.x);
					r0.zw = saturate(r0.zz * r3.xy);
					r3.xy = r0.zw * (float2)-2.0 + (float2)3.0;
					r0.zw = r0.zw * r0.zw;
					r0.zw = r0.zw * r3.xy;
					r3.xy = r0.zw * r0.zw;
					r0.z = r0.w * r3.y;
					r0.w = dot(r2.xyz, float3(0.2126, 0.7152, 0.0722));
					r1.xyz = r1.xyz * _Color.xyz + -r0.www;
					r1.xyz = r0.zzz * r1.xyz + r0.www;
					r2.xw = _TextureDimension.zw;
					r2.yz = (float2)0;
					r4.xyzw = r0.xyxy + r2.xyzw;
					r5.xyzw = _DepthTex.Sample(sampler_DepthTex, r4.xy).xyzw;
					r0.xyzw = r0.xyxy + -r2.xyzw;
					r2.xyzw = _DepthTex.Sample(sampler_DepthTex, r0.xy).xyzw;
					r0.x = r2.x * 0.01;
					r0.x = r5.x * 0.01 + -r0.x;
					r2.xyzw = _DepthTex.Sample(sampler_DepthTex, r4.zw).xyzw;
					r4.xyzw = _DepthTex.Sample(sampler_DepthTex, r0.zw).xyzw;
					r0.y = r4.x * 0.01;
					r0.y = r2.x * 0.01 + -r0.y;
					r0.x = max(r0.x, -_DepthVariationClamp.x);
					r2.y = min(r0.x, _DepthVariationClamp.x);
					r0.x = max(r0.y, -_DepthVariationClamp.x);
					r2.x = min(r0.x, _DepthVariationClamp.x);
					r0.xy = _TextureDimension.zw * _TextureWorldSize.xy;
					r4.z = dot(r0.xx, _SmoothFactor.xx);
					r2.z = dot(r0.yy, _SmoothFactor.xx);
					r4.xy = (float2)0;
					r2.w = r4.z;
					r0.xy = r2.zx * r2.yw;
					r0.z = 0;
					r0.xyz = r4.xyz * r2.xyz + -r0.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					r2.w = r3.x * _Visible.x;
					r3.xyz = -v4.xyz + _WorldSpaceLightPos0.xyz;
					r0.w = dot(r3.xyz, r3.xyz);
					r0.w = rsqrt(r0.w);
					r3.xyz = r0.www * r3.xyz;
					r4.xyz = v4.yyy * transpose(unity_WorldToLight)[1].xyz;
					r4.xyz = transpose(unity_WorldToLight)[0].xyz * v4.xxx + r4.xyz;
					r4.xyz = transpose(unity_WorldToLight)[2].xyz * v4.zzz + r4.xyz;
					r4.xyz = r4.xyz + transpose(unity_WorldToLight)[3].xyz;
					r0.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r0.w) != 0u)
					{
						r0.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r5.xyz = v4.yyy * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r5.xyz = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v4.xxx + r5.xyz;
						r5.xyz = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v4.zzz + r5.xyz;
						r5.xyz = r5.xyz + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r5.xyz = (asuint(r0.www) != 0u) ? r5.xyz : v4.xyz;
						r5.xyz = r5.xyz + -unity_ProbeVolumeMin.xyz;
						r5.yzw = r5.xyz * unity_ProbeVolumeSizeInv.xyz;
						r0.w = r5.y * 0.25 + 0.75;
						r1.w = unity_ProbeVolumeParams.z * 0.5 + 0.75;
						r5.x = max(r0.w, r1.w);
						r5.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r5.xzw).xyzw;
					}
					else
					{
						r5.xyzw = (float4)1.0;
					}
					r0.w = saturate(dot(r5.xyzw, unity_OcclusionMaskSelector.xyzw));
					r1.w = dot(r4.xyz, r4.xyz);
					r4.xyzw = _LightTexture0.Sample(sampler_LightTexture0, r1.ww).xyzw;
					r0.w = r0.w * r4.x;
					r4.x = dot(v1.xyz, r0.xyz);
					r4.y = dot(v2.xyz, r0.xyz);
					r4.z = dot(v3.xyz, r0.xyz);
					r0.x = dot(r4.xyz, r4.xyz);
					r0.x = rsqrt(r0.x);
					r0.xyz = r0.xxx * r4.xyz;
					r4.xyz = r0.www * _LightColor0.xyz;
					r0.x = dot(r0.xyz, r3.xyz);
					r0.x = max(r0.x, 0);
					r0.yzw = r1.xyz * r4.xyz;
					r2.xyz = r0.xxx * r0.yzw;
					o0.xyzw = r2.xyzw;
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
					v1.xyz = i.TEXCOORD0;
					v2.xyz = i.TEXCOORD1;
					v3.xyz = i.TEXCOORD2;
					v4.xyz = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD4;
					v6.xyz = i.TEXCOORD5;
					o0 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0;
					r0.xy = v5.yx / v5.ww;
					r0.zw = asfloat((uint2)(((float2)0) < (_FlipParams.xy)) * 0xffffffffu);
					r1.xy = -r0.xy + (float2)1.0;
					r0.x = (asuint(r0.z) != 0u) ? r1.y : r0.y;
					r0.z = -r1.x + 1.0;
					r0.y = (asuint(r0.w) != 0u) ? r0.z : r1.x;
					r1.xyzw = _MaskTex.Sample(sampler_MaskTex, r0.xy).xyzw;
					r0.z = asfloat((uint)((r1.x) == (0)) * 0xffffffffu);
					if (asuint(r0.z) != 0u) discard;
					r0.z = _ChromaKeyColor.y * 0.33609;
					r0.z = _ChromaKeyColor.x * -0.09991 + -r0.z;
					r1.x = _ChromaKeyColor.z * 0.436 + r0.z;
					r0.z = _ChromaKeyColor.y * 0.55861;
					r0.z = _ChromaKeyColor.x * 0.615 + -r0.z;
					r1.y = -_ChromaKeyColor.z * 0.05639 + r0.z;
					r0.zw = (float2)0;
					while (true)
					{
						r1.z = asfloat((uint)((asint(r0.w)) >= (3)) * 0xffffffffu);
						if (asuint(r1.z) != 0u) break;
						r1.z = (float)asint(r0.w);
						r2.x = r1.z + -1.0;
						r1.z = r0.z;
						r1.w = 0;
						while (true)
						{
							r2.z = asfloat((uint)((asint(r1.w)) >= (3)) * 0xffffffffu);
							if (asuint(r2.z) != 0u) break;
							r2.z = (float)asint(r1.w);
							r2.y = r2.z + -1.0;
							r2.yz = r2.xy * _TextureDimension.zw + r0.xy;
							r3.xyzw = _MainTex.Sample(sampler_MainTex, r2.yz).xyzw;
							r3.xyzw = r3.xyzx * _Color.xyzx;
							r2.y = dot(r3.wyz, float3(0.2126, 0.7152, 0.0722));
							r2.z = r3.y * 0.33609;
							r2.z = r3.x * -0.09991 + -r2.z;
							r4.x = r3.z * 0.436 + r2.z;
							r2.z = r3.y * 0.55861;
							r2.z = r3.w * 0.615 + -r2.z;
							r4.y = -r3.z * 0.05639 + r2.z;
							r2.zw = -r1.xy + r4.xy;
							r2.z = dot(r2.zw, r2.zw);
							r2.z = sqrt(r2.z);
							r2.y = saturate(r2.y + -0.9);
							r2.y = r2.y + r2.z;
							r1.z = r1.z + r2.y;
							r1.w = asfloat(asint(r1.w) + 1);
						}
						r0.z = r1.z;
						r0.w = asfloat(asint(r0.w) + 1);
					}
					r1.xyzw = _DepthTex.Sample(sampler_DepthTex, r0.xy).xyzw;
					r0.w = r1.x * 0.01;
					r0.w = asfloat((uint)((_CullingDistance.x) < (r0.w)) * 0xffffffffu);
					if (asuint(r0.w) != 0u) discard;
					r1.xyzw = _MainTex.Sample(sampler_MainTex, r0.xy).xyzw;
					r2.xyz = r1.xyz * _Color.xyz;
					r0.z = r0.z * 0.11111111 + -_ChromaKeySimilarity.x;
					r3.xy = (float2)1.0 / float2(_ChromaKeySmoothRange.x, _ChromaKeySpillRange.x);
					r0.zw = saturate(r0.zz * r3.xy);
					r3.xy = r0.zw * (float2)-2.0 + (float2)3.0;
					r0.zw = r0.zw * r0.zw;
					r0.zw = r0.zw * r3.xy;
					r3.xy = r0.zw * r0.zw;
					r0.z = r0.w * r3.y;
					r0.w = dot(r2.xyz, float3(0.2126, 0.7152, 0.0722));
					r1.xyz = r1.xyz * _Color.xyz + -r0.www;
					r1.xyz = r0.zzz * r1.xyz + r0.www;
					r2.xw = _TextureDimension.zw;
					r2.yz = (float2)0;
					r4.xyzw = r0.xyxy + r2.xyzw;
					r5.xyzw = _DepthTex.Sample(sampler_DepthTex, r4.xy).xyzw;
					r0.xyzw = r0.xyxy + -r2.xyzw;
					r2.xyzw = _DepthTex.Sample(sampler_DepthTex, r0.xy).xyzw;
					r0.x = r2.x * 0.01;
					r0.x = r5.x * 0.01 + -r0.x;
					r2.xyzw = _DepthTex.Sample(sampler_DepthTex, r4.zw).xyzw;
					r4.xyzw = _DepthTex.Sample(sampler_DepthTex, r0.zw).xyzw;
					r0.y = r4.x * 0.01;
					r0.y = r2.x * 0.01 + -r0.y;
					r0.x = max(r0.x, -_DepthVariationClamp.x);
					r2.y = min(r0.x, _DepthVariationClamp.x);
					r0.x = max(r0.y, -_DepthVariationClamp.x);
					r2.x = min(r0.x, _DepthVariationClamp.x);
					r0.xy = _TextureDimension.zw * _TextureWorldSize.xy;
					r4.z = dot(r0.xx, _SmoothFactor.xx);
					r2.z = dot(r0.yy, _SmoothFactor.xx);
					r4.xy = (float2)0;
					r2.w = r4.z;
					r0.xy = r2.zx * r2.yw;
					r0.z = 0;
					r0.xyz = r4.xyz * r2.xyz + -r0.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					r2.w = r3.x * _Visible.x;
					r3.xyz = -v4.xyz + _WorldSpaceLightPos0.xyz;
					r0.w = dot(r3.xyz, r3.xyz);
					r0.w = rsqrt(r0.w);
					r3.xyz = r0.www * r3.xyz;
					r4.xyz = v4.yyy * transpose(unity_WorldToLight)[1].xyz;
					r4.xyz = transpose(unity_WorldToLight)[0].xyz * v4.xxx + r4.xyz;
					r4.xyz = transpose(unity_WorldToLight)[2].xyz * v4.zzz + r4.xyz;
					r4.xyz = r4.xyz + transpose(unity_WorldToLight)[3].xyz;
					r0.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r0.w) != 0u)
					{
						r0.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r5.xyz = v4.yyy * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r5.xyz = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v4.xxx + r5.xyz;
						r5.xyz = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v4.zzz + r5.xyz;
						r5.xyz = r5.xyz + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r5.xyz = (asuint(r0.www) != 0u) ? r5.xyz : v4.xyz;
						r5.xyz = r5.xyz + -unity_ProbeVolumeMin.xyz;
						r5.yzw = r5.xyz * unity_ProbeVolumeSizeInv.xyz;
						r0.w = r5.y * 0.25 + 0.75;
						r1.w = unity_ProbeVolumeParams.z * 0.5 + 0.75;
						r5.x = max(r0.w, r1.w);
						r5.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r5.xzw).xyzw;
					}
					else
					{
						r5.xyzw = (float4)1.0;
					}
					r0.w = saturate(dot(r5.xyzw, unity_OcclusionMaskSelector.xyzw));
					r1.w = dot(r4.xyz, r4.xyz);
					r5.xyzw = _LightTextureB0.Sample(sampler_LightTextureB0, r1.ww).xyzw;
					r4.xyzw = _LightTexture0.Sample(sampler_LightTexture0, r4.xyz).xyzw;
					r1.w = r4.w * r5.x;
					r0.w = r0.w * r1.w;
					r4.x = dot(v1.xyz, r0.xyz);
					r4.y = dot(v2.xyz, r0.xyz);
					r4.z = dot(v3.xyz, r0.xyz);
					r0.x = dot(r4.xyz, r4.xyz);
					r0.x = rsqrt(r0.x);
					r0.xyz = r0.xxx * r4.xyz;
					r4.xyz = r0.www * _LightColor0.xyz;
					r0.x = dot(r0.xyz, r3.xyz);
					r0.x = max(r0.x, 0);
					r0.yzw = r1.xyz * r4.xyz;
					r2.xyz = r0.xxx * r0.yzw;
					o0.xyzw = r2.xyzw;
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
					v1.xyz = i.TEXCOORD0;
					v2.xyz = i.TEXCOORD1;
					v3.xyz = i.TEXCOORD2;
					v4.xyz = i.TEXCOORD3;
					v5.xyzw = i.TEXCOORD4;
					v6.xyzw = i.TEXCOORD5;
					o0 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0;
					r0.xy = v5.yx / v5.ww;
					r0.zw = asfloat((uint2)(((float2)0) < (_FlipParams.xy)) * 0xffffffffu);
					r1.xy = -r0.xy + (float2)1.0;
					r0.x = (asuint(r0.z) != 0u) ? r1.y : r0.y;
					r0.z = -r1.x + 1.0;
					r0.y = (asuint(r0.w) != 0u) ? r0.z : r1.x;
					r1.xyzw = _MaskTex.Sample(sampler_MaskTex, r0.xy).xyzw;
					r0.z = asfloat((uint)((r1.x) == (0)) * 0xffffffffu);
					if (asuint(r0.z) != 0u) discard;
					r0.z = _ChromaKeyColor.y * 0.33609;
					r0.z = _ChromaKeyColor.x * -0.09991 + -r0.z;
					r1.x = _ChromaKeyColor.z * 0.436 + r0.z;
					r0.z = _ChromaKeyColor.y * 0.55861;
					r0.z = _ChromaKeyColor.x * 0.615 + -r0.z;
					r1.y = -_ChromaKeyColor.z * 0.05639 + r0.z;
					r0.zw = (float2)0;
					while (true)
					{
						r1.z = asfloat((uint)((asint(r0.w)) >= (3)) * 0xffffffffu);
						if (asuint(r1.z) != 0u) break;
						r1.z = (float)asint(r0.w);
						r2.x = r1.z + -1.0;
						r1.z = r0.z;
						r1.w = 0;
						while (true)
						{
							r2.z = asfloat((uint)((asint(r1.w)) >= (3)) * 0xffffffffu);
							if (asuint(r2.z) != 0u) break;
							r2.z = (float)asint(r1.w);
							r2.y = r2.z + -1.0;
							r2.yz = r2.xy * _TextureDimension.zw + r0.xy;
							r3.xyzw = _MainTex.Sample(sampler_MainTex, r2.yz).xyzw;
							r3.xyzw = r3.xyzx * _Color.xyzx;
							r2.y = dot(r3.wyz, float3(0.2126, 0.7152, 0.0722));
							r2.z = r3.y * 0.33609;
							r2.z = r3.x * -0.09991 + -r2.z;
							r4.x = r3.z * 0.436 + r2.z;
							r2.z = r3.y * 0.55861;
							r2.z = r3.w * 0.615 + -r2.z;
							r4.y = -r3.z * 0.05639 + r2.z;
							r2.zw = -r1.xy + r4.xy;
							r2.z = dot(r2.zw, r2.zw);
							r2.z = sqrt(r2.z);
							r2.y = saturate(r2.y + -0.9);
							r2.y = r2.y + r2.z;
							r1.z = r1.z + r2.y;
							r1.w = asfloat(asint(r1.w) + 1);
						}
						r0.z = r1.z;
						r0.w = asfloat(asint(r0.w) + 1);
					}
					r1.xyzw = _DepthTex.Sample(sampler_DepthTex, r0.xy).xyzw;
					r0.w = r1.x * 0.01;
					r0.w = asfloat((uint)((_CullingDistance.x) < (r0.w)) * 0xffffffffu);
					if (asuint(r0.w) != 0u) discard;
					r1.xyzw = _MainTex.Sample(sampler_MainTex, r0.xy).xyzw;
					r2.xyz = r1.xyz * _Color.xyz;
					r0.z = r0.z * 0.11111111 + -_ChromaKeySimilarity.x;
					r3.xy = (float2)1.0 / float2(_ChromaKeySmoothRange.x, _ChromaKeySpillRange.x);
					r0.zw = saturate(r0.zz * r3.xy);
					r3.xy = r0.zw * (float2)-2.0 + (float2)3.0;
					r0.zw = r0.zw * r0.zw;
					r0.zw = r0.zw * r3.xy;
					r3.xy = r0.zw * r0.zw;
					r0.z = r0.w * r3.y;
					r0.w = dot(r2.xyz, float3(0.2126, 0.7152, 0.0722));
					r1.xyz = r1.xyz * _Color.xyz + -r0.www;
					r1.xyz = r0.zzz * r1.xyz + r0.www;
					r2.xw = _TextureDimension.zw;
					r2.yz = (float2)0;
					r4.xyzw = r0.xyxy + r2.xyzw;
					r5.xyzw = _DepthTex.Sample(sampler_DepthTex, r4.xy).xyzw;
					r0.xyzw = r0.xyxy + -r2.xyzw;
					r2.xyzw = _DepthTex.Sample(sampler_DepthTex, r0.xy).xyzw;
					r0.x = r2.x * 0.01;
					r0.x = r5.x * 0.01 + -r0.x;
					r2.xyzw = _DepthTex.Sample(sampler_DepthTex, r4.zw).xyzw;
					r4.xyzw = _DepthTex.Sample(sampler_DepthTex, r0.zw).xyzw;
					r0.y = r4.x * 0.01;
					r0.y = r2.x * 0.01 + -r0.y;
					r0.x = max(r0.x, -_DepthVariationClamp.x);
					r2.y = min(r0.x, _DepthVariationClamp.x);
					r0.x = max(r0.y, -_DepthVariationClamp.x);
					r2.x = min(r0.x, _DepthVariationClamp.x);
					r0.xy = _TextureDimension.zw * _TextureWorldSize.xy;
					r4.z = dot(r0.xx, _SmoothFactor.xx);
					r2.z = dot(r0.yy, _SmoothFactor.xx);
					r4.xy = (float2)0;
					r2.w = r4.z;
					r0.xy = r2.zx * r2.yw;
					r0.z = 0;
					r0.xyz = r4.xyz * r2.xyz + -r0.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					r2.w = r3.x * _Visible.x;
					r3.xyz = -v4.xyz + _WorldSpaceLightPos0.xyz;
					r0.w = dot(r3.xyz, r3.xyz);
					r0.w = rsqrt(r0.w);
					r3.xyz = r0.www * r3.xyz;
					r4.xyzw = v4.yyyy * transpose(unity_WorldToLight)[1].xyzw;
					r4.xyzw = transpose(unity_WorldToLight)[0].xyzw * v4.xxxx + r4.xyzw;
					r4.xyzw = transpose(unity_WorldToLight)[2].xyzw * v4.zzzz + r4.xyzw;
					r4.xyzw = r4.xyzw + transpose(unity_WorldToLight)[3].xyzw;
					r0.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r0.w) != 0u)
					{
						r0.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r5.xyz = v4.yyy * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r5.xyz = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v4.xxx + r5.xyz;
						r5.xyz = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v4.zzz + r5.xyz;
						r5.xyz = r5.xyz + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r5.xyz = (asuint(r0.www) != 0u) ? r5.xyz : v4.xyz;
						r5.xyz = r5.xyz + -unity_ProbeVolumeMin.xyz;
						r5.yzw = r5.xyz * unity_ProbeVolumeSizeInv.xyz;
						r0.w = r5.y * 0.25 + 0.75;
						r1.w = unity_ProbeVolumeParams.z * 0.5 + 0.75;
						r5.x = max(r0.w, r1.w);
						r5.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r5.xzw).xyzw;
					}
					else
					{
						r5.xyzw = (float4)1.0;
					}
					r0.w = saturate(dot(r5.xyzw, unity_OcclusionMaskSelector.xyzw));
					r1.w = asfloat((uint)((0) < (r4.z)) * 0xffffffffu);
					r1.w = asfloat(asuint(r1.w) & 0x3f800000u);
					r5.xy = r4.xy / r4.ww;
					r5.xy = r5.xy + (float2)0.5;
					r5.xyzw = _LightTexture0.Sample(sampler_LightTexture0, r5.xy).xyzw;
					r1.w = r1.w * r5.w;
					r3.w = dot(r4.xyz, r4.xyz);
					r4.xyzw = _LightTextureB0.Sample(sampler_LightTextureB0, r3.ww).xyzw;
					r1.w = r1.w * r4.x;
					r0.w = r0.w * r1.w;
					r4.x = dot(v1.xyz, r0.xyz);
					r4.y = dot(v2.xyz, r0.xyz);
					r4.z = dot(v3.xyz, r0.xyz);
					r0.x = dot(r4.xyz, r4.xyz);
					r0.x = rsqrt(r0.x);
					r0.xyz = r0.xxx * r4.xyz;
					r4.xyz = r0.www * _LightColor0.xyz;
					r0.x = dot(r0.xyz, r3.xyz);
					r0.x = max(r0.x, 0);
					r0.yzw = r1.xyz * r4.xyz;
					r2.xyz = r0.xxx * r0.yzw;
					o0.xyzw = r2.xyzw;
			}
			#endif
			ENDCG
		}
	}
	Fallback "Alpha-Diffuse"
}
