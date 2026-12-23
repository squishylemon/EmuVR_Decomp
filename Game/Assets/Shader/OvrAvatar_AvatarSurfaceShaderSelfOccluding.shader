// Reconstructed from the original D3D11 bytecode in the Unity 2018 build of the game.
Shader "OvrAvatar/AvatarSurfaceShaderSelfOccluding"
{
	Properties
	{
		_Alpha ("Alpha", Range(0, 1)) = 1
		_BaseColor ("Base Color", Color) = (0,0,0,0)
		_BaseMaskParameters ("Base Mask Parameters", Vector) = (0,0,0,0)
		_AlphaMask ("Alpha Mask", 2D) = "white" {}
		_LayerSampleParameters0 ("Layer Sample Parameters 0", Vector) = (0,0,0,0)
		_LayerMaskParameters0 ("Layer Mask Parameters 0", Vector) = (0,0,0,0)
	}
	SubShader
	{
		Tags { "QUEUE"="Transparent" "RenderType"="Transparent" }
		LOD 200
		Pass
		{
			ColorMask 0
			ZTest LEqual
			ZWrite On
			Cull Off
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
			};
			v2f vert(appdata i)
			{
					float4 v0 = i.POSITION0;
					float4 v1 = i.TANGENT0;
					float4 v2 = i.NORMAL0;
					float4 v3 = i.TEXCOORD0;
					float4 v4 = i.TEXCOORD1;
					float4 v5 = i.TEXCOORD2;
					float4 v6 = i.TEXCOORD3;
					float4 v7 = i.COLOR0;
					float4 o0 = 0;
					float4 r0 = 0, r1 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r0.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					r1.xyzw = r0.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r1.xyzw = transpose(unity_MatrixVP)[0].xyzw * r0.xxxx + r1.xyzw;
					r1.xyzw = transpose(unity_MatrixVP)[2].xyzw * r0.zzzz + r1.xyzw;
					o0.xyzw = transpose(unity_MatrixVP)[3].xyzw * r0.wwww + r1.xyzw;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					return o;
			}

			void frag(v2f i, out float4 o0 : SV_Target0)
			{
					float4 v0 = 0;
					v0.xyzw = i.SV_POSITION;
					o0 = 0;
					o0.xyzw = (float4)0;
			}
			ENDCG
		}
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

			Texture2D _AlphaMask; SamplerState sampler_AlphaMask;
			float4 _LayerMaskParameters0;
			float4 _BaseColor;
			float4 _AlphaMask_ST;
			float _Speaking;
			float _Alpha;
			float4 _BaseMaskParameters;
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
				float3 TEXCOORD0 : TEXCOORD0;
				float3 TEXCOORD1 : TEXCOORD1;
				float2 TEXCOORD2 : TEXCOORD2;
				float TEXCOORD4 : TEXCOORD4;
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
					o3.z = exp2(r0.w);
					r1.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r1.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r1.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r0.w = dot(r1.xyz, r1.xyz);
					r0.w = rsqrt(r0.w);
					r1.xyz = r0.www * r1.xyz;
					o1.xyz = r1.xyz;
					o2.xyz = r0.xyz;
					o3.xy = v3.xy;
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
					o4.xyz = r2.xyz + r0.xyz;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyz;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD2 = o3.xy;
					o.TEXCOORD4 = o3.z;
					o.TEXCOORD3 = o4.xyz;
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
				float3 TEXCOORD1 : TEXCOORD1;
				float2 TEXCOORD2 : TEXCOORD2;
				float TEXCOORD4 : TEXCOORD4;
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
					r0.xyzw = transpose(unity_MatrixVP)[3].xyzw * r1.wwww + r0.xyzw;
					o0.xyzw = r0.xyzw;
					r0.x = r0.z / _ProjectionParams.y;
					r0.x = -r0.x + 1.0;
					r0.x = r0.x * _ProjectionParams.z;
					r0.x = max(r0.x, 0);
					r0.x = r0.x * unity_FogParams.x;
					r0.x = r0.x * -r0.x;
					o3.z = exp2(r0.x);
					r0.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r0.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r0.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					o1.xyz = r0.xyz;
					o3.xy = v3.xy;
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
					o.TEXCOORD2 = o3.xy;
					o.TEXCOORD4 = o3.z;
					o.TEXCOORD3 = o4.xyz;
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
				float2 TEXCOORD2 : TEXCOORD2;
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
					o3.xy = v3.xy;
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
					o4.xyz = r2.xyz + r0.xyz;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyz;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD2 = o3.xy;
					o.TEXCOORD3 = o4.xyz;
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
				float3 TEXCOORD1 : TEXCOORD1;
				float2 TEXCOORD2 : TEXCOORD2;
				float TEXCOORD4 : TEXCOORD4;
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
					r0.xyzw = transpose(unity_MatrixVP)[3].xyzw * r1.wwww + r0.xyzw;
					o0.xyzw = r0.xyzw;
					r0.x = r0.z / _ProjectionParams.y;
					r0.x = -r0.x + 1.0;
					r0.x = r0.x * _ProjectionParams.z;
					r0.x = max(r0.x, 0);
					r0.x = r0.x * unity_FogParams.x;
					r0.x = r0.x * -r0.x;
					o3.z = exp2(r0.x);
					r0.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r0.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r0.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					o1.xyz = r0.xyz;
					o3.xy = v3.xy;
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
					o.TEXCOORD2 = o3.xy;
					o.TEXCOORD4 = o3.z;
					o.TEXCOORD3 = o4.xyz;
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
				float2 TEXCOORD2 : TEXCOORD2;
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
					o3.xy = v3.xy;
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
					o.TEXCOORD2 = o3.xy;
					o.TEXCOORD3 = o4.xyz;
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
				float2 TEXCOORD2 : TEXCOORD2;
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
					o3.xy = v3.xy;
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
					o.TEXCOORD2 = o3.xy;
					o.TEXCOORD3 = o4.xyz;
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
					v0.xyzw = i.SV_POSITION;
					v1.xyz = i.TEXCOORD0;
					v2.xyz = i.TEXCOORD1;
					v3.xy = i.TEXCOORD2;
					v3.z = i.TEXCOORD4;
					v4.xyz = i.TEXCOORD3;
					o0 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0;
					r0.xyz = -v2.xyz + _WorldSpaceCameraPos.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					r0.w = dot(v1.xyz, v1.xyz);
					r0.w = rsqrt(r0.w);
					r1.xyz = r0.www * v1.xyz;
					r0.x = dot(r0.xyz, r1.xyz);
					r0.x = max(r0.x, 0);
					r0.x = -r0.x + 1.0;
					r0.x = log2(r0.x);
					r0.y = r0.x * _LayerMaskParameters0.x;
					r0.y = exp2(r0.y);
					r0.z = -_LayerMaskParameters0.y + _LayerMaskParameters0.z;
					r0.y = saturate(r0.y * r0.z + _LayerMaskParameters0.y);
					r1.xyz = _BaseColor.xyz * r0.yyy + _BaseColor.xyz;
					r0.zw = v3.xy * _AlphaMask_ST.xy + _AlphaMask_ST.zw;
					r2.xyzw = _AlphaMask.Sample(sampler_AlphaMask, r0.zw).xyzw;
					r0.z = r2.y * _Speaking.x;
					r2.yzw = -r1.xyz + (float3)1.0;
					r2.yzw = r0.zzz * r2.yzw + r1.xyz;
					r1.xyz = r0.yyy * r1.xyz;
					r0.yz = r0.zz * float2(0.02, 0.6);
					r1.xyz = r1.xyz * (float3)0.0025 + r0.yyy;
					r0.y = _Alpha.x * _BaseColor.w;
					r0.y = r2.x * r0.y;
					r0.x = r0.x * _BaseMaskParameters.x;
					r0.x = exp2(r0.x);
					r0.w = -_BaseMaskParameters.y + _BaseMaskParameters.z;
					r0.x = saturate(r0.x * r0.w + _BaseMaskParameters.y);
					o0.w = saturate(r0.y * r0.x + r0.z);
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
						r1.w = unity_ProbeVolumeParams.z * 0.5 + 0.75;
						r0.x = max(r0.y, r1.w);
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
					r0.xyz = r0.xyz * r2.yzw;
					r2.xyz = r2.yzw * v4.xyz;
					r0.xyz = r0.xyz * r0.www + r2.xyz;
					r0.xyz = r1.xyz + r0.xyz;
					r0.w = saturate(v3.z);
					r0.xyz = r0.xyz + -unity_FogColor.xyz;
					o0.xyz = r0.www * r0.xyz + unity_FogColor.xyz;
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
					v1.xyz = i.TEXCOORD0;
					v2.xyz = i.TEXCOORD1;
					v3.xy = i.TEXCOORD2;
					v3.z = i.TEXCOORD4;
					v4.xyz = i.TEXCOORD3;
					o0 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0;
					r0.xyz = -v2.xyz + _WorldSpaceCameraPos.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					r0.w = dot(v1.xyz, v1.xyz);
					r0.w = rsqrt(r0.w);
					r1.xyz = r0.www * v1.xyz;
					r0.x = dot(r0.xyz, r1.xyz);
					r0.x = max(r0.x, 0);
					r0.x = -r0.x + 1.0;
					r0.x = log2(r0.x);
					r0.y = r0.x * _LayerMaskParameters0.x;
					r0.y = exp2(r0.y);
					r0.z = -_LayerMaskParameters0.y + _LayerMaskParameters0.z;
					r0.y = saturate(r0.y * r0.z + _LayerMaskParameters0.y);
					r1.xyz = _BaseColor.xyz * r0.yyy + _BaseColor.xyz;
					r0.zw = v3.xy * _AlphaMask_ST.xy + _AlphaMask_ST.zw;
					r2.xyzw = _AlphaMask.Sample(sampler_AlphaMask, r0.zw).xyzw;
					r0.z = r2.y * _Speaking.x;
					r2.yzw = -r1.xyz + (float3)1.0;
					r2.yzw = r0.zzz * r2.yzw + r1.xyz;
					r1.xyz = r0.yyy * r1.xyz;
					r0.yz = r0.zz * float2(0.02, 0.6);
					r1.xyz = r1.xyz * (float3)0.0025 + r0.yyy;
					r0.y = _Alpha.x * _BaseColor.w;
					r0.y = r2.x * r0.y;
					r0.x = r0.x * _BaseMaskParameters.x;
					r0.x = exp2(r0.x);
					r0.w = -_BaseMaskParameters.y + _BaseMaskParameters.z;
					r0.x = saturate(r0.x * r0.w + _BaseMaskParameters.y);
					o0.w = saturate(r0.y * r0.x + r0.z);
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
						r1.w = unity_ProbeVolumeParams.z * 0.5 + 0.75;
						r0.x = max(r0.y, r1.w);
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
					r0.xyz = r0.xyz * r2.yzw;
					r2.xyz = r2.yzw * v4.xyz;
					r0.xyz = r0.xyz * r0.www + r2.xyz;
					r0.xyz = r1.xyz + r0.xyz;
					r0.w = saturate(v3.z);
					r0.xyz = r0.xyz + -unity_FogColor.xyz;
					o0.xyz = r0.www * r0.xyz + unity_FogColor.xyz;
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
					v3.xy = i.TEXCOORD2;
					v4.xyz = i.TEXCOORD3;
					o0 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0;
					r0.xyz = -v2.xyz + _WorldSpaceCameraPos.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					r0.w = dot(v1.xyz, v1.xyz);
					r0.w = rsqrt(r0.w);
					r1.xyz = r0.www * v1.xyz;
					r0.x = dot(r0.xyz, r1.xyz);
					r0.x = max(r0.x, 0);
					r0.x = -r0.x + 1.0;
					r0.x = log2(r0.x);
					r0.y = r0.x * _LayerMaskParameters0.x;
					r0.y = exp2(r0.y);
					r0.z = -_LayerMaskParameters0.y + _LayerMaskParameters0.z;
					r0.y = saturate(r0.y * r0.z + _LayerMaskParameters0.y);
					r1.xyz = _BaseColor.xyz * r0.yyy + _BaseColor.xyz;
					r0.zw = v3.xy * _AlphaMask_ST.xy + _AlphaMask_ST.zw;
					r2.xyzw = _AlphaMask.Sample(sampler_AlphaMask, r0.zw).xyzw;
					r0.z = r2.y * _Speaking.x;
					r2.yzw = -r1.xyz + (float3)1.0;
					r2.yzw = r0.zzz * r2.yzw + r1.xyz;
					r1.xyz = r0.yyy * r1.xyz;
					r0.yz = r0.zz * float2(0.02, 0.6);
					r1.xyz = r1.xyz * (float3)0.0025 + r0.yyy;
					r0.y = _Alpha.x * _BaseColor.w;
					r0.y = r2.x * r0.y;
					r0.x = r0.x * _BaseMaskParameters.x;
					r0.x = exp2(r0.x);
					r0.w = -_BaseMaskParameters.y + _BaseMaskParameters.z;
					r0.x = saturate(r0.x * r0.w + _BaseMaskParameters.y);
					o0.w = saturate(r0.y * r0.x + r0.z);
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
						r1.w = unity_ProbeVolumeParams.z * 0.5 + 0.75;
						r0.x = max(r0.y, r1.w);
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
					r0.xyz = r0.xyz * r2.yzw;
					r2.xyz = r2.yzw * v4.xyz;
					r0.xyz = r0.xyz * r0.www + r2.xyz;
					o0.xyz = r1.xyz + r0.xyz;
			}
			#else // DIRECTIONAL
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
					v4.xyz = i.TEXCOORD3;
					o0 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0;
					r0.xyz = -v2.xyz + _WorldSpaceCameraPos.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					r0.w = dot(v1.xyz, v1.xyz);
					r0.w = rsqrt(r0.w);
					r1.xyz = r0.www * v1.xyz;
					r0.x = dot(r0.xyz, r1.xyz);
					r0.x = max(r0.x, 0);
					r0.x = -r0.x + 1.0;
					r0.x = log2(r0.x);
					r0.y = r0.x * _LayerMaskParameters0.x;
					r0.y = exp2(r0.y);
					r0.z = -_LayerMaskParameters0.y + _LayerMaskParameters0.z;
					r0.y = saturate(r0.y * r0.z + _LayerMaskParameters0.y);
					r1.xyz = _BaseColor.xyz * r0.yyy + _BaseColor.xyz;
					r0.zw = v3.xy * _AlphaMask_ST.xy + _AlphaMask_ST.zw;
					r2.xyzw = _AlphaMask.Sample(sampler_AlphaMask, r0.zw).xyzw;
					r0.z = r2.y * _Speaking.x;
					r2.yzw = -r1.xyz + (float3)1.0;
					r2.yzw = r0.zzz * r2.yzw + r1.xyz;
					r1.xyz = r0.yyy * r1.xyz;
					r0.yz = r0.zz * float2(0.02, 0.6);
					r1.xyz = r1.xyz * (float3)0.0025 + r0.yyy;
					r0.y = _Alpha.x * _BaseColor.w;
					r0.y = r2.x * r0.y;
					r0.x = r0.x * _BaseMaskParameters.x;
					r0.x = exp2(r0.x);
					r0.w = -_BaseMaskParameters.y + _BaseMaskParameters.z;
					r0.x = saturate(r0.x * r0.w + _BaseMaskParameters.y);
					o0.w = saturate(r0.y * r0.x + r0.z);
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
						r1.w = unity_ProbeVolumeParams.z * 0.5 + 0.75;
						r0.x = max(r0.y, r1.w);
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
					r0.xyz = r0.xyz * r2.yzw;
					r2.xyz = r2.yzw * v4.xyz;
					r0.xyz = r0.xyz * r0.www + r2.xyz;
					o0.xyz = r1.xyz + r0.xyz;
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
			Texture2D _AlphaMask; SamplerState sampler_AlphaMask;
			float4 _LayerMaskParameters0;
			float4 _BaseColor;
			float4 _AlphaMask_ST;
			float _Speaking;
			float _Alpha;
			float4 _BaseMaskParameters;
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
				float3 TEXCOORD1 : TEXCOORD1;
				float2 TEXCOORD2 : TEXCOORD2;
				float TEXCOORD4 : TEXCOORD4;
			};
			v2f vert(appdata i)
			{
					float4 v0 = i.POSITION0;
					float4 v1 = i.TANGENT0;
					float4 v2 = i.NORMAL0;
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
					o3.z = exp2(r0.x);
					r0.x = dot(v2.xyz, transpose(unity_WorldToObject)[0].xyz);
					r0.y = dot(v2.xyz, transpose(unity_WorldToObject)[1].xyz);
					r0.z = dot(v2.xyz, transpose(unity_WorldToObject)[2].xyz);
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					o1.xyz = r0.www * r0.xyz;
					o3.xy = v3.xy;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyz;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD2 = o3.xy;
					o.TEXCOORD4 = o3.z;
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
				float TEXCOORD4 : TEXCOORD4;
				float3 TEXCOORD1 : TEXCOORD1;
				float2 TEXCOORD2 : TEXCOORD2;
				float2 TEXCOORD3 : TEXCOORD3;
			};
			v2f vert(appdata i)
			{
					float4 v0 = i.POSITION0;
					float4 v1 = i.TANGENT0;
					float4 v2 = i.NORMAL0;
					float4 v3 = i.TEXCOORD0;
					float4 v4 = i.TEXCOORD1;
					float4 v5 = i.TEXCOORD2;
					float4 v6 = i.TEXCOORD3;
					float4 v7 = i.COLOR0;
					float4 o0 = 0;
					float4 o1 = 0;
					float4 o2 = 0;
					float4 o3 = 0;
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
					r1.xy = r0.yy * transpose(unity_WorldToLight)[1].xy;
					r0.xy = transpose(unity_WorldToLight)[0].xy * r0.xx + r1.xy;
					r0.xy = transpose(unity_WorldToLight)[2].xy * r0.zz + r0.xy;
					o3.zw = transpose(unity_WorldToLight)[3].xy * r0.ww + r0.xy;
					o3.xy = v3.xy;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyz;
					o.TEXCOORD4 = o1.w;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD2 = o3.xy;
					o.TEXCOORD3 = o3.zw;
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
				float3 TEXCOORD1 : TEXCOORD1;
				float2 TEXCOORD2 : TEXCOORD2;
				float TEXCOORD4 : TEXCOORD4;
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
					o3.xy = v3.xy;
					r1.xyz = r0.yyy * transpose(unity_WorldToLight)[1].xyz;
					r1.xyz = transpose(unity_WorldToLight)[0].xyz * r0.xxx + r1.xyz;
					r0.xyz = transpose(unity_WorldToLight)[2].xyz * r0.zzz + r1.xyz;
					o4.xyz = transpose(unity_WorldToLight)[3].xyz * r0.www + r0.xyz;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyz;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD2 = o3.xy;
					o.TEXCOORD4 = o3.z;
					o.TEXCOORD3 = o4.xyz;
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
				float3 TEXCOORD1 : TEXCOORD1;
				float2 TEXCOORD2 : TEXCOORD2;
				float TEXCOORD4 : TEXCOORD4;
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
					o3.xy = v3.xy;
					r1.xyz = r0.yyy * transpose(unity_WorldToLight)[1].xyz;
					r1.xyz = transpose(unity_WorldToLight)[0].xyz * r0.xxx + r1.xyz;
					r0.xyz = transpose(unity_WorldToLight)[2].xyz * r0.zzz + r1.xyz;
					o4.xyz = transpose(unity_WorldToLight)[3].xyz * r0.www + r0.xyz;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyz;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD2 = o3.xy;
					o.TEXCOORD4 = o3.z;
					o.TEXCOORD3 = o4.xyz;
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
					o3.xy = v3.xy;
					r1.xyzw = r0.yyyy * transpose(unity_WorldToLight)[1].xyzw;
					r1.xyzw = transpose(unity_WorldToLight)[0].xyzw * r0.xxxx + r1.xyzw;
					r1.xyzw = transpose(unity_WorldToLight)[2].xyzw * r0.zzzz + r1.xyzw;
					o4.xyzw = transpose(unity_WorldToLight)[3].xyzw * r0.wwww + r1.xyzw;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyz;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD2 = o3.xy;
					o.TEXCOORD4 = o3.z;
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
				float2 TEXCOORD2 : TEXCOORD2;
			};
			v2f vert(appdata i)
			{
					float4 v0 = i.POSITION0;
					float4 v1 = i.TANGENT0;
					float4 v2 = i.NORMAL0;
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
					o3.xy = v3.xy;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyz;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD2 = o3.xy;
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
				float2 TEXCOORD3 : TEXCOORD3;
			};
			v2f vert(appdata i)
			{
					float4 v0 = i.POSITION0;
					float4 v1 = i.TANGENT0;
					float4 v2 = i.NORMAL0;
					float4 v3 = i.TEXCOORD0;
					float4 v4 = i.TEXCOORD1;
					float4 v5 = i.TEXCOORD2;
					float4 v6 = i.TEXCOORD3;
					float4 v7 = i.COLOR0;
					float4 o0 = 0;
					float4 o1 = 0;
					float4 o2 = 0;
					float4 o3 = 0;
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
					o3.zw = transpose(unity_WorldToLight)[3].xy * r0.ww + r0.xy;
					o3.xy = v3.xy;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyz;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD2 = o3.xy;
					o.TEXCOORD3 = o3.zw;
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
				float2 TEXCOORD2 : TEXCOORD2;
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
					o3.xy = v3.xy;
					r1.xyz = r0.yyy * transpose(unity_WorldToLight)[1].xyz;
					r1.xyz = transpose(unity_WorldToLight)[0].xyz * r0.xxx + r1.xyz;
					r0.xyz = transpose(unity_WorldToLight)[2].xyz * r0.zzz + r1.xyz;
					o4.xyz = transpose(unity_WorldToLight)[3].xyz * r0.www + r0.xyz;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyz;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD2 = o3.xy;
					o.TEXCOORD3 = o4.xyz;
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
				float2 TEXCOORD2 : TEXCOORD2;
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
					o3.xy = v3.xy;
					r1.xyz = r0.yyy * transpose(unity_WorldToLight)[1].xyz;
					r1.xyz = transpose(unity_WorldToLight)[0].xyz * r0.xxx + r1.xyz;
					r0.xyz = transpose(unity_WorldToLight)[2].xyz * r0.zzz + r1.xyz;
					o4.xyz = transpose(unity_WorldToLight)[3].xyz * r0.www + r0.xyz;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyz;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD2 = o3.xy;
					o.TEXCOORD3 = o4.xyz;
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
					o3.xy = v3.xy;
					r1.xyzw = r0.yyyy * transpose(unity_WorldToLight)[1].xyzw;
					r1.xyzw = transpose(unity_WorldToLight)[0].xyzw * r0.xxxx + r1.xyzw;
					r1.xyzw = transpose(unity_WorldToLight)[2].xyzw * r0.zzzz + r1.xyzw;
					o4.xyzw = transpose(unity_WorldToLight)[3].xyzw * r0.wwww + r1.xyzw;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyz;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD2 = o3.xy;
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
					v2.xyz = i.TEXCOORD1;
					v3.xy = i.TEXCOORD2;
					v3.z = i.TEXCOORD4;
					o0 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0;
					r0.xyz = -v2.xyz + _WorldSpaceCameraPos.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					r0.w = dot(v1.xyz, v1.xyz);
					r0.w = rsqrt(r0.w);
					r1.xyz = r0.www * v1.xyz;
					r0.x = dot(r0.xyz, r1.xyz);
					r0.x = max(r0.x, 0);
					r0.x = -r0.x + 1.0;
					r0.x = log2(r0.x);
					r0.y = r0.x * _LayerMaskParameters0.x;
					r0.y = exp2(r0.y);
					r0.z = -_LayerMaskParameters0.y + _LayerMaskParameters0.z;
					r0.y = saturate(r0.y * r0.z + _LayerMaskParameters0.y);
					r0.yzw = _BaseColor.xyz * r0.yyy + _BaseColor.xyz;
					r1.xy = v3.xy * _AlphaMask_ST.xy + _AlphaMask_ST.zw;
					r1.xyzw = _AlphaMask.Sample(sampler_AlphaMask, r1.xy).xyzw;
					r1.y = r1.y * _Speaking.x;
					r2.xyz = -r0.yzw + (float3)1.0;
					r0.yzw = r1.yyy * r2.xyz + r0.yzw;
					r1.z = _Alpha.x * _BaseColor.w;
					r1.x = r1.x * r1.z;
					r0.x = r0.x * _BaseMaskParameters.x;
					r0.x = exp2(r0.x);
					r1.z = -_BaseMaskParameters.y + _BaseMaskParameters.z;
					r0.x = saturate(r0.x * r1.z + _BaseMaskParameters.y);
					r1.y = r1.y * 0.6;
					o0.w = saturate(r1.x * r0.x + r1.y);
					r0.x = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r0.x) != 0u)
					{
						r0.x = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r1.xyz = v2.yyy * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r1.xyz = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v2.xxx + r1.xyz;
						r1.xyz = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v2.zzz + r1.xyz;
						r1.xyz = r1.xyz + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r1.xyz = (asuint(r0.xxx) != 0u) ? r1.xyz : v2.xyz;
						r1.xyz = r1.xyz + -unity_ProbeVolumeMin.xyz;
						r1.yzw = r1.xyz * unity_ProbeVolumeSizeInv.xyz;
						r0.x = r1.y * 0.25 + 0.75;
						r1.y = unity_ProbeVolumeParams.z * 0.5 + 0.75;
						r1.x = max(r0.x, r1.y);
						r1.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r1.xzw).xyzw;
					}
					else
					{
						r1.xyzw = (float4)1.0;
					}
					r0.x = saturate(dot(r1.xyzw, unity_OcclusionMaskSelector.xyzw));
					r1.xyz = r0.xxx * _LightColor0.xyz;
					r0.x = dot(v1.xyz, _WorldSpaceLightPos0.xyz);
					r0.x = max(r0.x, 0);
					r0.yzw = r0.yzw * r1.xyz;
					r0.xyz = r0.xxx * r0.yzw;
					r0.w = saturate(v3.z);
					o0.xyz = r0.xyz * r0.www;
			}
			#elif defined(DIRECTIONAL_COOKIE) && defined(FOG_EXP2)
			Texture2D _LightTexture0; SamplerState sampler_LightTexture0;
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
					v3.xy = i.TEXCOORD2;
					v3.zw = i.TEXCOORD3;
					o0 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0;
					r0.xyz = -v2.xyz + _WorldSpaceCameraPos.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					r0.w = dot(v1.xyz, v1.xyz);
					r0.w = rsqrt(r0.w);
					r1.xyz = r0.www * v1.xyz;
					r0.x = dot(r0.xyz, r1.xyz);
					r0.x = max(r0.x, 0);
					r0.x = -r0.x + 1.0;
					r0.x = log2(r0.x);
					r0.y = r0.x * _LayerMaskParameters0.x;
					r0.y = exp2(r0.y);
					r0.z = -_LayerMaskParameters0.y + _LayerMaskParameters0.z;
					r0.y = saturate(r0.y * r0.z + _LayerMaskParameters0.y);
					r0.yzw = _BaseColor.xyz * r0.yyy + _BaseColor.xyz;
					r1.xy = v3.xy * _AlphaMask_ST.xy + _AlphaMask_ST.zw;
					r1.xyzw = _AlphaMask.Sample(sampler_AlphaMask, r1.xy).xyzw;
					r1.y = r1.y * _Speaking.x;
					r2.xyz = -r0.yzw + (float3)1.0;
					r0.yzw = r1.yyy * r2.xyz + r0.yzw;
					r1.z = _Alpha.x * _BaseColor.w;
					r1.x = r1.x * r1.z;
					r0.x = r0.x * _BaseMaskParameters.x;
					r0.x = exp2(r0.x);
					r1.z = -_BaseMaskParameters.y + _BaseMaskParameters.z;
					r0.x = saturate(r0.x * r1.z + _BaseMaskParameters.y);
					r1.y = r1.y * 0.6;
					o0.w = saturate(r1.x * r0.x + r1.y);
					r1.xy = v2.yy * transpose(unity_WorldToLight)[1].xy;
					r1.xy = transpose(unity_WorldToLight)[0].xy * v2.xx + r1.xy;
					r1.xy = transpose(unity_WorldToLight)[2].xy * v2.zz + r1.xy;
					r1.xy = r1.xy + transpose(unity_WorldToLight)[3].xy;
					r0.x = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r0.x) != 0u)
					{
						r0.x = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r2.xyz = v2.yyy * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r2.xyz = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v2.xxx + r2.xyz;
						r2.xyz = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v2.zzz + r2.xyz;
						r2.xyz = r2.xyz + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r2.xyz = (asuint(r0.xxx) != 0u) ? r2.xyz : v2.xyz;
						r2.xyz = r2.xyz + -unity_ProbeVolumeMin.xyz;
						r2.yzw = r2.xyz * unity_ProbeVolumeSizeInv.xyz;
						r0.x = r2.y * 0.25 + 0.75;
						r1.z = unity_ProbeVolumeParams.z * 0.5 + 0.75;
						r2.x = max(r0.x, r1.z);
						r2.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.xzw).xyzw;
					}
					else
					{
						r2.xyzw = (float4)1.0;
					}
					r0.x = saturate(dot(r2.xyzw, unity_OcclusionMaskSelector.xyzw));
					r1.xyzw = _LightTexture0.Sample(sampler_LightTexture0, r1.xy).xyzw;
					r0.x = r0.x * r1.w;
					r1.xyz = r0.xxx * _LightColor0.xyz;
					r0.x = dot(v1.xyz, _WorldSpaceLightPos0.xyz);
					r0.x = max(r0.x, 0);
					r0.yzw = r0.yzw * r1.xyz;
					r0.xyz = r0.xxx * r0.yzw;
					r0.w = saturate(v1.w);
					o0.xyz = r0.xyz * r0.www;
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
					v2.xyz = i.TEXCOORD1;
					v3.xy = i.TEXCOORD2;
					v3.z = i.TEXCOORD4;
					v4.xyz = i.TEXCOORD3;
					o0 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0;
					r0.xyz = -v2.xyz + _WorldSpaceLightPos0.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					r1.xyz = -v2.xyz + _WorldSpaceCameraPos.xyz;
					r0.w = dot(r1.xyz, r1.xyz);
					r0.w = rsqrt(r0.w);
					r1.xyz = r0.www * r1.xyz;
					r0.w = dot(v1.xyz, v1.xyz);
					r0.w = rsqrt(r0.w);
					r2.xyz = r0.www * v1.xyz;
					r0.w = dot(r1.xyz, r2.xyz);
					r0.w = max(r0.w, 0);
					r0.w = -r0.w + 1.0;
					r0.w = log2(r0.w);
					r1.x = r0.w * _LayerMaskParameters0.x;
					r1.x = exp2(r1.x);
					r1.y = -_LayerMaskParameters0.y + _LayerMaskParameters0.z;
					r1.x = saturate(r1.x * r1.y + _LayerMaskParameters0.y);
					r1.xyz = _BaseColor.xyz * r1.xxx + _BaseColor.xyz;
					r2.xy = v3.xy * _AlphaMask_ST.xy + _AlphaMask_ST.zw;
					r2.xyzw = _AlphaMask.Sample(sampler_AlphaMask, r2.xy).xyzw;
					r1.w = r2.y * _Speaking.x;
					r2.yzw = -r1.xyz + (float3)1.0;
					r1.xyz = r1.www * r2.yzw + r1.xyz;
					r2.y = _Alpha.x * _BaseColor.w;
					r2.x = r2.x * r2.y;
					r0.w = r0.w * _BaseMaskParameters.x;
					r0.w = exp2(r0.w);
					r2.y = -_BaseMaskParameters.y + _BaseMaskParameters.z;
					r0.w = saturate(r0.w * r2.y + _BaseMaskParameters.y);
					r1.w = r1.w * 0.6;
					o0.w = saturate(r2.x * r0.w + r1.w);
					r2.xyz = v2.yyy * transpose(unity_WorldToLight)[1].xyz;
					r2.xyz = transpose(unity_WorldToLight)[0].xyz * v2.xxx + r2.xyz;
					r2.xyz = transpose(unity_WorldToLight)[2].xyz * v2.zzz + r2.xyz;
					r2.xyz = r2.xyz + transpose(unity_WorldToLight)[3].xyz;
					r0.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r0.w) != 0u)
					{
						r0.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r3.xyz = v2.yyy * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r3.xyz = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v2.xxx + r3.xyz;
						r3.xyz = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v2.zzz + r3.xyz;
						r3.xyz = r3.xyz + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r3.xyz = (asuint(r0.www) != 0u) ? r3.xyz : v2.xyz;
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
					r1.w = dot(r2.xyz, r2.xyz);
					r2.xyzw = _LightTexture0.Sample(sampler_LightTexture0, r1.ww).xyzw;
					r0.w = r0.w * r2.x;
					r2.xyz = r0.www * _LightColor0.xyz;
					r0.x = dot(v1.xyz, r0.xyz);
					r0.x = max(r0.x, 0);
					r0.yzw = r1.xyz * r2.xyz;
					r0.xyz = r0.xxx * r0.yzw;
					r0.w = saturate(v3.z);
					o0.xyz = r0.xyz * r0.www;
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
					v2.xyz = i.TEXCOORD1;
					v3.xy = i.TEXCOORD2;
					v3.z = i.TEXCOORD4;
					v4.xyz = i.TEXCOORD3;
					o0 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0;
					r0.xyz = -v2.xyz + _WorldSpaceLightPos0.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					r1.xyz = -v2.xyz + _WorldSpaceCameraPos.xyz;
					r0.w = dot(r1.xyz, r1.xyz);
					r0.w = rsqrt(r0.w);
					r1.xyz = r0.www * r1.xyz;
					r0.w = dot(v1.xyz, v1.xyz);
					r0.w = rsqrt(r0.w);
					r2.xyz = r0.www * v1.xyz;
					r0.w = dot(r1.xyz, r2.xyz);
					r0.w = max(r0.w, 0);
					r0.w = -r0.w + 1.0;
					r0.w = log2(r0.w);
					r1.x = r0.w * _LayerMaskParameters0.x;
					r1.x = exp2(r1.x);
					r1.y = -_LayerMaskParameters0.y + _LayerMaskParameters0.z;
					r1.x = saturate(r1.x * r1.y + _LayerMaskParameters0.y);
					r1.xyz = _BaseColor.xyz * r1.xxx + _BaseColor.xyz;
					r2.xy = v3.xy * _AlphaMask_ST.xy + _AlphaMask_ST.zw;
					r2.xyzw = _AlphaMask.Sample(sampler_AlphaMask, r2.xy).xyzw;
					r1.w = r2.y * _Speaking.x;
					r2.yzw = -r1.xyz + (float3)1.0;
					r1.xyz = r1.www * r2.yzw + r1.xyz;
					r2.y = _Alpha.x * _BaseColor.w;
					r2.x = r2.x * r2.y;
					r0.w = r0.w * _BaseMaskParameters.x;
					r0.w = exp2(r0.w);
					r2.y = -_BaseMaskParameters.y + _BaseMaskParameters.z;
					r0.w = saturate(r0.w * r2.y + _BaseMaskParameters.y);
					r1.w = r1.w * 0.6;
					o0.w = saturate(r2.x * r0.w + r1.w);
					r2.xyz = v2.yyy * transpose(unity_WorldToLight)[1].xyz;
					r2.xyz = transpose(unity_WorldToLight)[0].xyz * v2.xxx + r2.xyz;
					r2.xyz = transpose(unity_WorldToLight)[2].xyz * v2.zzz + r2.xyz;
					r2.xyz = r2.xyz + transpose(unity_WorldToLight)[3].xyz;
					r0.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r0.w) != 0u)
					{
						r0.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r3.xyz = v2.yyy * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r3.xyz = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v2.xxx + r3.xyz;
						r3.xyz = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v2.zzz + r3.xyz;
						r3.xyz = r3.xyz + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r3.xyz = (asuint(r0.www) != 0u) ? r3.xyz : v2.xyz;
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
					r1.w = dot(r2.xyz, r2.xyz);
					r3.xyzw = _LightTextureB0.Sample(sampler_LightTextureB0, r1.ww).xyzw;
					r2.xyzw = _LightTexture0.Sample(sampler_LightTexture0, r2.xyz).xyzw;
					r1.w = r2.w * r3.x;
					r0.w = r0.w * r1.w;
					r2.xyz = r0.www * _LightColor0.xyz;
					r0.x = dot(v1.xyz, r0.xyz);
					r0.x = max(r0.x, 0);
					r0.yzw = r1.xyz * r2.xyz;
					r0.xyz = r0.xxx * r0.yzw;
					r0.w = saturate(v3.z);
					o0.xyz = r0.xyz * r0.www;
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
					v2.xyz = i.TEXCOORD1;
					v3.xy = i.TEXCOORD2;
					v3.z = i.TEXCOORD4;
					v4.xyzw = i.TEXCOORD3;
					o0 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0;
					r0.xyz = -v2.xyz + _WorldSpaceLightPos0.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					r1.xyz = -v2.xyz + _WorldSpaceCameraPos.xyz;
					r0.w = dot(r1.xyz, r1.xyz);
					r0.w = rsqrt(r0.w);
					r1.xyz = r0.www * r1.xyz;
					r0.w = dot(v1.xyz, v1.xyz);
					r0.w = rsqrt(r0.w);
					r2.xyz = r0.www * v1.xyz;
					r0.w = dot(r1.xyz, r2.xyz);
					r0.w = max(r0.w, 0);
					r0.w = -r0.w + 1.0;
					r0.w = log2(r0.w);
					r1.x = r0.w * _LayerMaskParameters0.x;
					r1.x = exp2(r1.x);
					r1.y = -_LayerMaskParameters0.y + _LayerMaskParameters0.z;
					r1.x = saturate(r1.x * r1.y + _LayerMaskParameters0.y);
					r1.xyz = _BaseColor.xyz * r1.xxx + _BaseColor.xyz;
					r2.xy = v3.xy * _AlphaMask_ST.xy + _AlphaMask_ST.zw;
					r2.xyzw = _AlphaMask.Sample(sampler_AlphaMask, r2.xy).xyzw;
					r1.w = r2.y * _Speaking.x;
					r2.yzw = -r1.xyz + (float3)1.0;
					r1.xyz = r1.www * r2.yzw + r1.xyz;
					r2.y = _Alpha.x * _BaseColor.w;
					r2.x = r2.x * r2.y;
					r0.w = r0.w * _BaseMaskParameters.x;
					r0.w = exp2(r0.w);
					r2.y = -_BaseMaskParameters.y + _BaseMaskParameters.z;
					r0.w = saturate(r0.w * r2.y + _BaseMaskParameters.y);
					r1.w = r1.w * 0.6;
					o0.w = saturate(r2.x * r0.w + r1.w);
					r2.xyzw = v2.yyyy * transpose(unity_WorldToLight)[1].xyzw;
					r2.xyzw = transpose(unity_WorldToLight)[0].xyzw * v2.xxxx + r2.xyzw;
					r2.xyzw = transpose(unity_WorldToLight)[2].xyzw * v2.zzzz + r2.xyzw;
					r2.xyzw = r2.xyzw + transpose(unity_WorldToLight)[3].xyzw;
					r0.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r0.w) != 0u)
					{
						r0.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r3.xyz = v2.yyy * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r3.xyz = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v2.xxx + r3.xyz;
						r3.xyz = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v2.zzz + r3.xyz;
						r3.xyz = r3.xyz + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r3.xyz = (asuint(r0.www) != 0u) ? r3.xyz : v2.xyz;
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
					r1.w = asfloat((uint)((0) < (r2.z)) * 0xffffffffu);
					r1.w = asfloat(asuint(r1.w) & 0x3f800000u);
					r3.xy = r2.xy / r2.ww;
					r3.xy = r3.xy + (float2)0.5;
					r3.xyzw = _LightTexture0.Sample(sampler_LightTexture0, r3.xy).xyzw;
					r1.w = r1.w * r3.w;
					r2.x = dot(r2.xyz, r2.xyz);
					r2.xyzw = _LightTextureB0.Sample(sampler_LightTextureB0, r2.xx).xyzw;
					r1.w = r1.w * r2.x;
					r0.w = r0.w * r1.w;
					r2.xyz = r0.www * _LightColor0.xyz;
					r0.x = dot(v1.xyz, r0.xyz);
					r0.x = max(r0.x, 0);
					r0.yzw = r1.xyz * r2.xyz;
					r0.xyz = r0.xxx * r0.yzw;
					r0.w = saturate(v3.z);
					o0.xyz = r0.xyz * r0.www;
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
					v3.xy = i.TEXCOORD2;
					o0 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0;
					r0.xyz = -v2.xyz + _WorldSpaceCameraPos.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					r0.w = dot(v1.xyz, v1.xyz);
					r0.w = rsqrt(r0.w);
					r1.xyz = r0.www * v1.xyz;
					r0.x = dot(r0.xyz, r1.xyz);
					r0.x = max(r0.x, 0);
					r0.x = -r0.x + 1.0;
					r0.x = log2(r0.x);
					r0.y = r0.x * _LayerMaskParameters0.x;
					r0.y = exp2(r0.y);
					r0.z = -_LayerMaskParameters0.y + _LayerMaskParameters0.z;
					r0.y = saturate(r0.y * r0.z + _LayerMaskParameters0.y);
					r0.yzw = _BaseColor.xyz * r0.yyy + _BaseColor.xyz;
					r1.xy = v3.xy * _AlphaMask_ST.xy + _AlphaMask_ST.zw;
					r1.xyzw = _AlphaMask.Sample(sampler_AlphaMask, r1.xy).xyzw;
					r1.y = r1.y * _Speaking.x;
					r2.xyz = -r0.yzw + (float3)1.0;
					r0.yzw = r1.yyy * r2.xyz + r0.yzw;
					r1.z = _Alpha.x * _BaseColor.w;
					r1.x = r1.x * r1.z;
					r0.x = r0.x * _BaseMaskParameters.x;
					r0.x = exp2(r0.x);
					r1.z = -_BaseMaskParameters.y + _BaseMaskParameters.z;
					r0.x = saturate(r0.x * r1.z + _BaseMaskParameters.y);
					r1.y = r1.y * 0.6;
					o0.w = saturate(r1.x * r0.x + r1.y);
					r0.x = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r0.x) != 0u)
					{
						r0.x = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r1.xyz = v2.yyy * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r1.xyz = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v2.xxx + r1.xyz;
						r1.xyz = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v2.zzz + r1.xyz;
						r1.xyz = r1.xyz + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r1.xyz = (asuint(r0.xxx) != 0u) ? r1.xyz : v2.xyz;
						r1.xyz = r1.xyz + -unity_ProbeVolumeMin.xyz;
						r1.yzw = r1.xyz * unity_ProbeVolumeSizeInv.xyz;
						r0.x = r1.y * 0.25 + 0.75;
						r1.y = unity_ProbeVolumeParams.z * 0.5 + 0.75;
						r1.x = max(r0.x, r1.y);
						r1.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r1.xzw).xyzw;
					}
					else
					{
						r1.xyzw = (float4)1.0;
					}
					r0.x = saturate(dot(r1.xyzw, unity_OcclusionMaskSelector.xyzw));
					r1.xyz = r0.xxx * _LightColor0.xyz;
					r0.x = dot(v1.xyz, _WorldSpaceLightPos0.xyz);
					r0.x = max(r0.x, 0);
					r0.yzw = r0.yzw * r1.xyz;
					o0.xyz = r0.xxx * r0.yzw;
			}
			#elif defined(DIRECTIONAL_COOKIE)
			Texture2D _LightTexture0; SamplerState sampler_LightTexture0;
			void frag(v2f i, out float4 o0 : SV_Target0)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					float4 v2 = 0;
					float4 v3 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xyz = i.TEXCOORD0;
					v2.xyz = i.TEXCOORD1;
					v3.xy = i.TEXCOORD2;
					v3.zw = i.TEXCOORD3;
					o0 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0;
					r0.xyz = -v2.xyz + _WorldSpaceCameraPos.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					r0.w = dot(v1.xyz, v1.xyz);
					r0.w = rsqrt(r0.w);
					r1.xyz = r0.www * v1.xyz;
					r0.x = dot(r0.xyz, r1.xyz);
					r0.x = max(r0.x, 0);
					r0.x = -r0.x + 1.0;
					r0.x = log2(r0.x);
					r0.y = r0.x * _LayerMaskParameters0.x;
					r0.y = exp2(r0.y);
					r0.z = -_LayerMaskParameters0.y + _LayerMaskParameters0.z;
					r0.y = saturate(r0.y * r0.z + _LayerMaskParameters0.y);
					r0.yzw = _BaseColor.xyz * r0.yyy + _BaseColor.xyz;
					r1.xy = v3.xy * _AlphaMask_ST.xy + _AlphaMask_ST.zw;
					r1.xyzw = _AlphaMask.Sample(sampler_AlphaMask, r1.xy).xyzw;
					r1.y = r1.y * _Speaking.x;
					r2.xyz = -r0.yzw + (float3)1.0;
					r0.yzw = r1.yyy * r2.xyz + r0.yzw;
					r1.z = _Alpha.x * _BaseColor.w;
					r1.x = r1.x * r1.z;
					r0.x = r0.x * _BaseMaskParameters.x;
					r0.x = exp2(r0.x);
					r1.z = -_BaseMaskParameters.y + _BaseMaskParameters.z;
					r0.x = saturate(r0.x * r1.z + _BaseMaskParameters.y);
					r1.y = r1.y * 0.6;
					o0.w = saturate(r1.x * r0.x + r1.y);
					r1.xy = v2.yy * transpose(unity_WorldToLight)[1].xy;
					r1.xy = transpose(unity_WorldToLight)[0].xy * v2.xx + r1.xy;
					r1.xy = transpose(unity_WorldToLight)[2].xy * v2.zz + r1.xy;
					r1.xy = r1.xy + transpose(unity_WorldToLight)[3].xy;
					r0.x = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r0.x) != 0u)
					{
						r0.x = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r2.xyz = v2.yyy * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r2.xyz = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v2.xxx + r2.xyz;
						r2.xyz = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v2.zzz + r2.xyz;
						r2.xyz = r2.xyz + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r2.xyz = (asuint(r0.xxx) != 0u) ? r2.xyz : v2.xyz;
						r2.xyz = r2.xyz + -unity_ProbeVolumeMin.xyz;
						r2.yzw = r2.xyz * unity_ProbeVolumeSizeInv.xyz;
						r0.x = r2.y * 0.25 + 0.75;
						r1.z = unity_ProbeVolumeParams.z * 0.5 + 0.75;
						r2.x = max(r0.x, r1.z);
						r2.xyzw = unity_ProbeVolumeSH.Sample(samplerunity_ProbeVolumeSH, r2.xzw).xyzw;
					}
					else
					{
						r2.xyzw = (float4)1.0;
					}
					r0.x = saturate(dot(r2.xyzw, unity_OcclusionMaskSelector.xyzw));
					r1.xyzw = _LightTexture0.Sample(sampler_LightTexture0, r1.xy).xyzw;
					r0.x = r0.x * r1.w;
					r1.xyz = r0.xxx * _LightColor0.xyz;
					r0.x = dot(v1.xyz, _WorldSpaceLightPos0.xyz);
					r0.x = max(r0.x, 0);
					r0.yzw = r0.yzw * r1.xyz;
					o0.xyz = r0.xxx * r0.yzw;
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
					v3.xy = i.TEXCOORD2;
					v4.xyz = i.TEXCOORD3;
					o0 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0;
					r0.xyz = -v2.xyz + _WorldSpaceLightPos0.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					r1.xyz = -v2.xyz + _WorldSpaceCameraPos.xyz;
					r0.w = dot(r1.xyz, r1.xyz);
					r0.w = rsqrt(r0.w);
					r1.xyz = r0.www * r1.xyz;
					r0.w = dot(v1.xyz, v1.xyz);
					r0.w = rsqrt(r0.w);
					r2.xyz = r0.www * v1.xyz;
					r0.w = dot(r1.xyz, r2.xyz);
					r0.w = max(r0.w, 0);
					r0.w = -r0.w + 1.0;
					r0.w = log2(r0.w);
					r1.x = r0.w * _LayerMaskParameters0.x;
					r1.x = exp2(r1.x);
					r1.y = -_LayerMaskParameters0.y + _LayerMaskParameters0.z;
					r1.x = saturate(r1.x * r1.y + _LayerMaskParameters0.y);
					r1.xyz = _BaseColor.xyz * r1.xxx + _BaseColor.xyz;
					r2.xy = v3.xy * _AlphaMask_ST.xy + _AlphaMask_ST.zw;
					r2.xyzw = _AlphaMask.Sample(sampler_AlphaMask, r2.xy).xyzw;
					r1.w = r2.y * _Speaking.x;
					r2.yzw = -r1.xyz + (float3)1.0;
					r1.xyz = r1.www * r2.yzw + r1.xyz;
					r2.y = _Alpha.x * _BaseColor.w;
					r2.x = r2.x * r2.y;
					r0.w = r0.w * _BaseMaskParameters.x;
					r0.w = exp2(r0.w);
					r2.y = -_BaseMaskParameters.y + _BaseMaskParameters.z;
					r0.w = saturate(r0.w * r2.y + _BaseMaskParameters.y);
					r1.w = r1.w * 0.6;
					o0.w = saturate(r2.x * r0.w + r1.w);
					r2.xyz = v2.yyy * transpose(unity_WorldToLight)[1].xyz;
					r2.xyz = transpose(unity_WorldToLight)[0].xyz * v2.xxx + r2.xyz;
					r2.xyz = transpose(unity_WorldToLight)[2].xyz * v2.zzz + r2.xyz;
					r2.xyz = r2.xyz + transpose(unity_WorldToLight)[3].xyz;
					r0.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r0.w) != 0u)
					{
						r0.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r3.xyz = v2.yyy * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r3.xyz = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v2.xxx + r3.xyz;
						r3.xyz = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v2.zzz + r3.xyz;
						r3.xyz = r3.xyz + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r3.xyz = (asuint(r0.www) != 0u) ? r3.xyz : v2.xyz;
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
					r1.w = dot(r2.xyz, r2.xyz);
					r2.xyzw = _LightTexture0.Sample(sampler_LightTexture0, r1.ww).xyzw;
					r0.w = r0.w * r2.x;
					r2.xyz = r0.www * _LightColor0.xyz;
					r0.x = dot(v1.xyz, r0.xyz);
					r0.x = max(r0.x, 0);
					r0.yzw = r1.xyz * r2.xyz;
					o0.xyz = r0.xxx * r0.yzw;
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
					v3.xy = i.TEXCOORD2;
					v4.xyz = i.TEXCOORD3;
					o0 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0;
					r0.xyz = -v2.xyz + _WorldSpaceLightPos0.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					r1.xyz = -v2.xyz + _WorldSpaceCameraPos.xyz;
					r0.w = dot(r1.xyz, r1.xyz);
					r0.w = rsqrt(r0.w);
					r1.xyz = r0.www * r1.xyz;
					r0.w = dot(v1.xyz, v1.xyz);
					r0.w = rsqrt(r0.w);
					r2.xyz = r0.www * v1.xyz;
					r0.w = dot(r1.xyz, r2.xyz);
					r0.w = max(r0.w, 0);
					r0.w = -r0.w + 1.0;
					r0.w = log2(r0.w);
					r1.x = r0.w * _LayerMaskParameters0.x;
					r1.x = exp2(r1.x);
					r1.y = -_LayerMaskParameters0.y + _LayerMaskParameters0.z;
					r1.x = saturate(r1.x * r1.y + _LayerMaskParameters0.y);
					r1.xyz = _BaseColor.xyz * r1.xxx + _BaseColor.xyz;
					r2.xy = v3.xy * _AlphaMask_ST.xy + _AlphaMask_ST.zw;
					r2.xyzw = _AlphaMask.Sample(sampler_AlphaMask, r2.xy).xyzw;
					r1.w = r2.y * _Speaking.x;
					r2.yzw = -r1.xyz + (float3)1.0;
					r1.xyz = r1.www * r2.yzw + r1.xyz;
					r2.y = _Alpha.x * _BaseColor.w;
					r2.x = r2.x * r2.y;
					r0.w = r0.w * _BaseMaskParameters.x;
					r0.w = exp2(r0.w);
					r2.y = -_BaseMaskParameters.y + _BaseMaskParameters.z;
					r0.w = saturate(r0.w * r2.y + _BaseMaskParameters.y);
					r1.w = r1.w * 0.6;
					o0.w = saturate(r2.x * r0.w + r1.w);
					r2.xyz = v2.yyy * transpose(unity_WorldToLight)[1].xyz;
					r2.xyz = transpose(unity_WorldToLight)[0].xyz * v2.xxx + r2.xyz;
					r2.xyz = transpose(unity_WorldToLight)[2].xyz * v2.zzz + r2.xyz;
					r2.xyz = r2.xyz + transpose(unity_WorldToLight)[3].xyz;
					r0.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r0.w) != 0u)
					{
						r0.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r3.xyz = v2.yyy * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r3.xyz = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v2.xxx + r3.xyz;
						r3.xyz = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v2.zzz + r3.xyz;
						r3.xyz = r3.xyz + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r3.xyz = (asuint(r0.www) != 0u) ? r3.xyz : v2.xyz;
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
					r1.w = dot(r2.xyz, r2.xyz);
					r3.xyzw = _LightTextureB0.Sample(sampler_LightTextureB0, r1.ww).xyzw;
					r2.xyzw = _LightTexture0.Sample(sampler_LightTexture0, r2.xyz).xyzw;
					r1.w = r2.w * r3.x;
					r0.w = r0.w * r1.w;
					r2.xyz = r0.www * _LightColor0.xyz;
					r0.x = dot(v1.xyz, r0.xyz);
					r0.x = max(r0.x, 0);
					r0.yzw = r1.xyz * r2.xyz;
					o0.xyz = r0.xxx * r0.yzw;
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
					v3.xy = i.TEXCOORD2;
					v4.xyzw = i.TEXCOORD3;
					o0 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0;
					r0.xyz = -v2.xyz + _WorldSpaceLightPos0.xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					r1.xyz = -v2.xyz + _WorldSpaceCameraPos.xyz;
					r0.w = dot(r1.xyz, r1.xyz);
					r0.w = rsqrt(r0.w);
					r1.xyz = r0.www * r1.xyz;
					r0.w = dot(v1.xyz, v1.xyz);
					r0.w = rsqrt(r0.w);
					r2.xyz = r0.www * v1.xyz;
					r0.w = dot(r1.xyz, r2.xyz);
					r0.w = max(r0.w, 0);
					r0.w = -r0.w + 1.0;
					r0.w = log2(r0.w);
					r1.x = r0.w * _LayerMaskParameters0.x;
					r1.x = exp2(r1.x);
					r1.y = -_LayerMaskParameters0.y + _LayerMaskParameters0.z;
					r1.x = saturate(r1.x * r1.y + _LayerMaskParameters0.y);
					r1.xyz = _BaseColor.xyz * r1.xxx + _BaseColor.xyz;
					r2.xy = v3.xy * _AlphaMask_ST.xy + _AlphaMask_ST.zw;
					r2.xyzw = _AlphaMask.Sample(sampler_AlphaMask, r2.xy).xyzw;
					r1.w = r2.y * _Speaking.x;
					r2.yzw = -r1.xyz + (float3)1.0;
					r1.xyz = r1.www * r2.yzw + r1.xyz;
					r2.y = _Alpha.x * _BaseColor.w;
					r2.x = r2.x * r2.y;
					r0.w = r0.w * _BaseMaskParameters.x;
					r0.w = exp2(r0.w);
					r2.y = -_BaseMaskParameters.y + _BaseMaskParameters.z;
					r0.w = saturate(r0.w * r2.y + _BaseMaskParameters.y);
					r1.w = r1.w * 0.6;
					o0.w = saturate(r2.x * r0.w + r1.w);
					r2.xyzw = v2.yyyy * transpose(unity_WorldToLight)[1].xyzw;
					r2.xyzw = transpose(unity_WorldToLight)[0].xyzw * v2.xxxx + r2.xyzw;
					r2.xyzw = transpose(unity_WorldToLight)[2].xyzw * v2.zzzz + r2.xyzw;
					r2.xyzw = r2.xyzw + transpose(unity_WorldToLight)[3].xyzw;
					r0.w = asfloat((uint)((unity_ProbeVolumeParams.x) == (1.0)) * 0xffffffffu);
					if (asuint(r0.w) != 0u)
					{
						r0.w = asfloat((uint)((unity_ProbeVolumeParams.y) == (1.0)) * 0xffffffffu);
						r3.xyz = v2.yyy * transpose(unity_ProbeVolumeWorldToObject)[1].xyz;
						r3.xyz = transpose(unity_ProbeVolumeWorldToObject)[0].xyz * v2.xxx + r3.xyz;
						r3.xyz = transpose(unity_ProbeVolumeWorldToObject)[2].xyz * v2.zzz + r3.xyz;
						r3.xyz = r3.xyz + transpose(unity_ProbeVolumeWorldToObject)[3].xyz;
						r3.xyz = (asuint(r0.www) != 0u) ? r3.xyz : v2.xyz;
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
					r1.w = asfloat((uint)((0) < (r2.z)) * 0xffffffffu);
					r1.w = asfloat(asuint(r1.w) & 0x3f800000u);
					r3.xy = r2.xy / r2.ww;
					r3.xy = r3.xy + (float2)0.5;
					r3.xyzw = _LightTexture0.Sample(sampler_LightTexture0, r3.xy).xyzw;
					r1.w = r1.w * r3.w;
					r2.x = dot(r2.xyz, r2.xyz);
					r2.xyzw = _LightTextureB0.Sample(sampler_LightTextureB0, r2.xx).xyzw;
					r1.w = r1.w * r2.x;
					r0.w = r0.w * r1.w;
					r2.xyz = r0.www * _LightColor0.xyz;
					r0.x = dot(v1.xyz, r0.xyz);
					r0.x = max(r0.x, 0);
					r0.yzw = r1.xyz * r2.xyz;
					o0.xyz = r0.xxx * r0.yzw;
			}
			#endif
			ENDCG
		}
	}
	Fallback "Diffuse"
}
