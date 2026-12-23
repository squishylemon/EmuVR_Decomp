// Upgrade NOTE: replaced 'glstate_matrix_projection' with 'UNITY_MATRIX_P'

// Reconstructed from the original D3D11 bytecode in the Unity 2018 build of the game.
Shader "Obi/Simple Particles"
{
	Properties
	{
		_Color ("Particle color", Color) = (1,1,1,1)
	}
	SubShader
	{
		Pass
		{
			Name "ParticleFwdBase"
			Tags { "IgnoreProjector"="true" "LightMode"="ForwardBase" "Queue"="Geometry" "RenderType"="Opaque" "SHADOWSUPPORT"="true" }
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
			#pragma multi_compile _ LIGHTPROBE_SH
			#pragma multi_compile _ SHADOWS_SCREEN
			#pragma multi_compile _ VERTEXLIGHT_ON

			float _RadiusScale;
			float4 _Color;
			float4 _LightColor0;

			#if defined(DIRECTIONAL) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN) && defined(VERTEXLIGHT_ON)
			struct appdata
			{
				float4 POSITION0 : POSITION0;
				float4 NORMAL0 : NORMAL0;
				float4 COLOR0 : COLOR0;
				float4 TEXCOORD0 : TEXCOORD0;
			};
			struct v2f
			{
				float4 SV_Position : SV_Position;
				float4 COLOR0 : COLOR0;
				float2 TEXCOORD0 : TEXCOORD0;
				float3 TEXCOORD1 : TEXCOORD1;
				float4 TEXCOORD4 : TEXCOORD4;
			};
			v2f vert(appdata i)
			{
					float4 v0 = i.POSITION0;
					float4 v1 = i.NORMAL0;
					float4 v2 = i.COLOR0;
					float4 v3 = i.TEXCOORD0;
					float4 o0 = 0;
					float4 o1 = 0;
					float4 o2 = 0;
					float4 o3 = 0;
					float4 o4 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_MatrixV)[1].xyzw;
					r0.xyzw = transpose(unity_MatrixV)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixV)[2].xyzw * v0.zzzz + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixV)[3].xyzw * v0.wwww + r0.xyzw;
					r1.x = v3.w * _RadiusScale.x;
					r2.xy = v1.xy;
					r2.zw = (float2)0;
					r0.xyzw = r2.xyzw * r1.xxxx + r0.xyzw;
					r1.xyzw = r0.yyyy * transpose(UNITY_MATRIX_P)[1].xyzw;
					r1.xyzw = transpose(UNITY_MATRIX_P)[0].xyzw * r0.xxxx + r1.xyzw;
					r1.xyzw = transpose(UNITY_MATRIX_P)[2].xyzw * r0.zzzz + r1.xyzw;
					r0.xyzw = transpose(UNITY_MATRIX_P)[3].xyzw * r0.wwww + r1.xyzw;
					o0.xyzw = r0.xyzw;
					o1.xyzw = v2.xyzw * _Color.xyzw;
					o2.xy = v1.xy * (float2)0.5 + (float2)0.5;
					r1.xyz = transpose(unity_ObjectToWorld)[0].yyy * transpose(unity_MatrixV)[1].xyz;
					r1.xyz = transpose(unity_MatrixV)[0].xyz * transpose(unity_ObjectToWorld)[0].xxx + r1.xyz;
					r1.xyz = transpose(unity_MatrixV)[2].xyz * transpose(unity_ObjectToWorld)[0].zzz + r1.xyz;
					r1.xyz = transpose(unity_MatrixV)[3].xyz * transpose(unity_ObjectToWorld)[0].www + r1.xyz;
					r2.xyz = transpose(unity_ObjectToWorld)[1].yyy * transpose(unity_MatrixV)[1].xyz;
					r2.xyz = transpose(unity_MatrixV)[0].xyz * transpose(unity_ObjectToWorld)[1].xxx + r2.xyz;
					r2.xyz = transpose(unity_MatrixV)[2].xyz * transpose(unity_ObjectToWorld)[1].zzz + r2.xyz;
					r2.xyz = transpose(unity_MatrixV)[3].xyz * transpose(unity_ObjectToWorld)[1].www + r2.xyz;
					r3.xyz = _WorldSpaceLightPos0.yyy * transpose(unity_WorldToObject)[1].xyz;
					r3.xyz = transpose(unity_WorldToObject)[0].xyz * _WorldSpaceLightPos0.xxx + r3.xyz;
					r3.xyz = transpose(unity_WorldToObject)[2].xyz * _WorldSpaceLightPos0.zzz + r3.xyz;
					r3.xyz = transpose(unity_WorldToObject)[3].xyz * _WorldSpaceLightPos0.www + r3.xyz;
					r2.xyz = r2.xyz * r3.yyy;
					r1.xyz = r1.xyz * r3.xxx + r2.xyz;
					r2.xyz = transpose(unity_ObjectToWorld)[2].yyy * transpose(unity_MatrixV)[1].xyz;
					r2.xyz = transpose(unity_MatrixV)[0].xyz * transpose(unity_ObjectToWorld)[2].xxx + r2.xyz;
					r2.xyz = transpose(unity_MatrixV)[2].xyz * transpose(unity_ObjectToWorld)[2].zzz + r2.xyz;
					r2.xyz = transpose(unity_MatrixV)[3].xyz * transpose(unity_ObjectToWorld)[2].www + r2.xyz;
					o3.xyz = r2.xyz * r3.zzz + r1.xyz;
					r0.y = r0.y * _ProjectionParams.x;
					r1.xzw = r0.xwy * (float3)0.5;
					o4.zw = r0.zw;
					o4.xy = r1.zz + r1.xw;
					v2f o;
					o.SV_Position = o0.xyzw;
					o.COLOR0 = o1.xyzw;
					o.TEXCOORD0 = o2.xy;
					o.TEXCOORD1 = o3.xyz;
					o.TEXCOORD4 = o4.xyzw;
					return o;
			}
			#elif defined(DIRECTIONAL) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN)
			struct appdata
			{
				float4 POSITION0 : POSITION0;
				float4 NORMAL0 : NORMAL0;
				float4 COLOR0 : COLOR0;
				float4 TEXCOORD0 : TEXCOORD0;
			};
			struct v2f
			{
				float4 SV_Position : SV_Position;
				float4 COLOR0 : COLOR0;
				float2 TEXCOORD0 : TEXCOORD0;
				float3 TEXCOORD1 : TEXCOORD1;
				float4 TEXCOORD4 : TEXCOORD4;
			};
			v2f vert(appdata i)
			{
					float4 v0 = i.POSITION0;
					float4 v1 = i.NORMAL0;
					float4 v2 = i.COLOR0;
					float4 v3 = i.TEXCOORD0;
					float4 o0 = 0;
					float4 o1 = 0;
					float4 o2 = 0;
					float4 o3 = 0;
					float4 o4 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_MatrixV)[1].xyzw;
					r0.xyzw = transpose(unity_MatrixV)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixV)[2].xyzw * v0.zzzz + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixV)[3].xyzw * v0.wwww + r0.xyzw;
					r1.x = v3.w * _RadiusScale.x;
					r2.xy = v1.xy;
					r2.zw = (float2)0;
					r0.xyzw = r2.xyzw * r1.xxxx + r0.xyzw;
					r1.xyzw = r0.yyyy * transpose(UNITY_MATRIX_P)[1].xyzw;
					r1.xyzw = transpose(UNITY_MATRIX_P)[0].xyzw * r0.xxxx + r1.xyzw;
					r1.xyzw = transpose(UNITY_MATRIX_P)[2].xyzw * r0.zzzz + r1.xyzw;
					r0.xyzw = transpose(UNITY_MATRIX_P)[3].xyzw * r0.wwww + r1.xyzw;
					o0.xyzw = r0.xyzw;
					o1.xyzw = v2.xyzw * _Color.xyzw;
					o2.xy = v1.xy * (float2)0.5 + (float2)0.5;
					r1.xyz = transpose(unity_ObjectToWorld)[0].yyy * transpose(unity_MatrixV)[1].xyz;
					r1.xyz = transpose(unity_MatrixV)[0].xyz * transpose(unity_ObjectToWorld)[0].xxx + r1.xyz;
					r1.xyz = transpose(unity_MatrixV)[2].xyz * transpose(unity_ObjectToWorld)[0].zzz + r1.xyz;
					r1.xyz = transpose(unity_MatrixV)[3].xyz * transpose(unity_ObjectToWorld)[0].www + r1.xyz;
					r2.xyz = transpose(unity_ObjectToWorld)[1].yyy * transpose(unity_MatrixV)[1].xyz;
					r2.xyz = transpose(unity_MatrixV)[0].xyz * transpose(unity_ObjectToWorld)[1].xxx + r2.xyz;
					r2.xyz = transpose(unity_MatrixV)[2].xyz * transpose(unity_ObjectToWorld)[1].zzz + r2.xyz;
					r2.xyz = transpose(unity_MatrixV)[3].xyz * transpose(unity_ObjectToWorld)[1].www + r2.xyz;
					r3.xyz = _WorldSpaceLightPos0.yyy * transpose(unity_WorldToObject)[1].xyz;
					r3.xyz = transpose(unity_WorldToObject)[0].xyz * _WorldSpaceLightPos0.xxx + r3.xyz;
					r3.xyz = transpose(unity_WorldToObject)[2].xyz * _WorldSpaceLightPos0.zzz + r3.xyz;
					r3.xyz = transpose(unity_WorldToObject)[3].xyz * _WorldSpaceLightPos0.www + r3.xyz;
					r2.xyz = r2.xyz * r3.yyy;
					r1.xyz = r1.xyz * r3.xxx + r2.xyz;
					r2.xyz = transpose(unity_ObjectToWorld)[2].yyy * transpose(unity_MatrixV)[1].xyz;
					r2.xyz = transpose(unity_MatrixV)[0].xyz * transpose(unity_ObjectToWorld)[2].xxx + r2.xyz;
					r2.xyz = transpose(unity_MatrixV)[2].xyz * transpose(unity_ObjectToWorld)[2].zzz + r2.xyz;
					r2.xyz = transpose(unity_MatrixV)[3].xyz * transpose(unity_ObjectToWorld)[2].www + r2.xyz;
					o3.xyz = r2.xyz * r3.zzz + r1.xyz;
					r0.y = r0.y * _ProjectionParams.x;
					r1.xzw = r0.xwy * (float3)0.5;
					o4.zw = r0.zw;
					o4.xy = r1.zz + r1.xw;
					v2f o;
					o.SV_Position = o0.xyzw;
					o.COLOR0 = o1.xyzw;
					o.TEXCOORD0 = o2.xy;
					o.TEXCOORD1 = o3.xyz;
					o.TEXCOORD4 = o4.xyzw;
					return o;
			}
			#elif defined(DIRECTIONAL) && defined(LIGHTPROBE_SH) && defined(VERTEXLIGHT_ON)
			struct appdata
			{
				float4 POSITION0 : POSITION0;
				float4 NORMAL0 : NORMAL0;
				float4 COLOR0 : COLOR0;
				float4 TEXCOORD0 : TEXCOORD0;
			};
			struct v2f
			{
				float4 SV_Position : SV_Position;
				float4 COLOR0 : COLOR0;
				float2 TEXCOORD0 : TEXCOORD0;
				float3 TEXCOORD1 : TEXCOORD1;
			};
			v2f vert(appdata i)
			{
					float4 v0 = i.POSITION0;
					float4 v1 = i.NORMAL0;
					float4 v2 = i.COLOR0;
					float4 v3 = i.TEXCOORD0;
					float4 o0 = 0;
					float4 o1 = 0;
					float4 o2 = 0;
					float4 o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_MatrixV)[1].xyzw;
					r0.xyzw = transpose(unity_MatrixV)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixV)[2].xyzw * v0.zzzz + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixV)[3].xyzw * v0.wwww + r0.xyzw;
					r1.x = v3.w * _RadiusScale.x;
					r2.xy = v1.xy;
					r2.zw = (float2)0;
					r0.xyzw = r2.xyzw * r1.xxxx + r0.xyzw;
					r1.xyzw = r0.yyyy * transpose(UNITY_MATRIX_P)[1].xyzw;
					r1.xyzw = transpose(UNITY_MATRIX_P)[0].xyzw * r0.xxxx + r1.xyzw;
					r1.xyzw = transpose(UNITY_MATRIX_P)[2].xyzw * r0.zzzz + r1.xyzw;
					o0.xyzw = transpose(UNITY_MATRIX_P)[3].xyzw * r0.wwww + r1.xyzw;
					o1.xyzw = v2.xyzw * _Color.xyzw;
					o2.xy = v1.xy * (float2)0.5 + (float2)0.5;
					r0.xyz = transpose(unity_ObjectToWorld)[0].yyy * transpose(unity_MatrixV)[1].xyz;
					r0.xyz = transpose(unity_MatrixV)[0].xyz * transpose(unity_ObjectToWorld)[0].xxx + r0.xyz;
					r0.xyz = transpose(unity_MatrixV)[2].xyz * transpose(unity_ObjectToWorld)[0].zzz + r0.xyz;
					r0.xyz = transpose(unity_MatrixV)[3].xyz * transpose(unity_ObjectToWorld)[0].www + r0.xyz;
					r1.xyz = transpose(unity_ObjectToWorld)[1].yyy * transpose(unity_MatrixV)[1].xyz;
					r1.xyz = transpose(unity_MatrixV)[0].xyz * transpose(unity_ObjectToWorld)[1].xxx + r1.xyz;
					r1.xyz = transpose(unity_MatrixV)[2].xyz * transpose(unity_ObjectToWorld)[1].zzz + r1.xyz;
					r1.xyz = transpose(unity_MatrixV)[3].xyz * transpose(unity_ObjectToWorld)[1].www + r1.xyz;
					r2.xyz = _WorldSpaceLightPos0.yyy * transpose(unity_WorldToObject)[1].xyz;
					r2.xyz = transpose(unity_WorldToObject)[0].xyz * _WorldSpaceLightPos0.xxx + r2.xyz;
					r2.xyz = transpose(unity_WorldToObject)[2].xyz * _WorldSpaceLightPos0.zzz + r2.xyz;
					r2.xyz = transpose(unity_WorldToObject)[3].xyz * _WorldSpaceLightPos0.www + r2.xyz;
					r1.xyz = r1.xyz * r2.yyy;
					r0.xyz = r0.xyz * r2.xxx + r1.xyz;
					r1.xyz = transpose(unity_ObjectToWorld)[2].yyy * transpose(unity_MatrixV)[1].xyz;
					r1.xyz = transpose(unity_MatrixV)[0].xyz * transpose(unity_ObjectToWorld)[2].xxx + r1.xyz;
					r1.xyz = transpose(unity_MatrixV)[2].xyz * transpose(unity_ObjectToWorld)[2].zzz + r1.xyz;
					r1.xyz = transpose(unity_MatrixV)[3].xyz * transpose(unity_ObjectToWorld)[2].www + r1.xyz;
					o3.xyz = r1.xyz * r2.zzz + r0.xyz;
					v2f o;
					o.SV_Position = o0.xyzw;
					o.COLOR0 = o1.xyzw;
					o.TEXCOORD0 = o2.xy;
					o.TEXCOORD1 = o3.xyz;
					return o;
			}
			#elif defined(DIRECTIONAL) && defined(SHADOWS_SCREEN) && defined(VERTEXLIGHT_ON)
			struct appdata
			{
				float4 POSITION0 : POSITION0;
				float4 NORMAL0 : NORMAL0;
				float4 COLOR0 : COLOR0;
				float4 TEXCOORD0 : TEXCOORD0;
			};
			struct v2f
			{
				float4 SV_Position : SV_Position;
				float4 COLOR0 : COLOR0;
				float2 TEXCOORD0 : TEXCOORD0;
				float3 TEXCOORD1 : TEXCOORD1;
				float4 TEXCOORD4 : TEXCOORD4;
			};
			v2f vert(appdata i)
			{
					float4 v0 = i.POSITION0;
					float4 v1 = i.NORMAL0;
					float4 v2 = i.COLOR0;
					float4 v3 = i.TEXCOORD0;
					float4 o0 = 0;
					float4 o1 = 0;
					float4 o2 = 0;
					float4 o3 = 0;
					float4 o4 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_MatrixV)[1].xyzw;
					r0.xyzw = transpose(unity_MatrixV)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixV)[2].xyzw * v0.zzzz + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixV)[3].xyzw * v0.wwww + r0.xyzw;
					r1.x = v3.w * _RadiusScale.x;
					r2.xy = v1.xy;
					r2.zw = (float2)0;
					r0.xyzw = r2.xyzw * r1.xxxx + r0.xyzw;
					r1.xyzw = r0.yyyy * transpose(UNITY_MATRIX_P)[1].xyzw;
					r1.xyzw = transpose(UNITY_MATRIX_P)[0].xyzw * r0.xxxx + r1.xyzw;
					r1.xyzw = transpose(UNITY_MATRIX_P)[2].xyzw * r0.zzzz + r1.xyzw;
					r0.xyzw = transpose(UNITY_MATRIX_P)[3].xyzw * r0.wwww + r1.xyzw;
					o0.xyzw = r0.xyzw;
					o1.xyzw = v2.xyzw * _Color.xyzw;
					o2.xy = v1.xy * (float2)0.5 + (float2)0.5;
					r1.xyz = transpose(unity_ObjectToWorld)[0].yyy * transpose(unity_MatrixV)[1].xyz;
					r1.xyz = transpose(unity_MatrixV)[0].xyz * transpose(unity_ObjectToWorld)[0].xxx + r1.xyz;
					r1.xyz = transpose(unity_MatrixV)[2].xyz * transpose(unity_ObjectToWorld)[0].zzz + r1.xyz;
					r1.xyz = transpose(unity_MatrixV)[3].xyz * transpose(unity_ObjectToWorld)[0].www + r1.xyz;
					r2.xyz = transpose(unity_ObjectToWorld)[1].yyy * transpose(unity_MatrixV)[1].xyz;
					r2.xyz = transpose(unity_MatrixV)[0].xyz * transpose(unity_ObjectToWorld)[1].xxx + r2.xyz;
					r2.xyz = transpose(unity_MatrixV)[2].xyz * transpose(unity_ObjectToWorld)[1].zzz + r2.xyz;
					r2.xyz = transpose(unity_MatrixV)[3].xyz * transpose(unity_ObjectToWorld)[1].www + r2.xyz;
					r3.xyz = _WorldSpaceLightPos0.yyy * transpose(unity_WorldToObject)[1].xyz;
					r3.xyz = transpose(unity_WorldToObject)[0].xyz * _WorldSpaceLightPos0.xxx + r3.xyz;
					r3.xyz = transpose(unity_WorldToObject)[2].xyz * _WorldSpaceLightPos0.zzz + r3.xyz;
					r3.xyz = transpose(unity_WorldToObject)[3].xyz * _WorldSpaceLightPos0.www + r3.xyz;
					r2.xyz = r2.xyz * r3.yyy;
					r1.xyz = r1.xyz * r3.xxx + r2.xyz;
					r2.xyz = transpose(unity_ObjectToWorld)[2].yyy * transpose(unity_MatrixV)[1].xyz;
					r2.xyz = transpose(unity_MatrixV)[0].xyz * transpose(unity_ObjectToWorld)[2].xxx + r2.xyz;
					r2.xyz = transpose(unity_MatrixV)[2].xyz * transpose(unity_ObjectToWorld)[2].zzz + r2.xyz;
					r2.xyz = transpose(unity_MatrixV)[3].xyz * transpose(unity_ObjectToWorld)[2].www + r2.xyz;
					o3.xyz = r2.xyz * r3.zzz + r1.xyz;
					r0.y = r0.y * _ProjectionParams.x;
					r1.xzw = r0.xwy * (float3)0.5;
					o4.zw = r0.zw;
					o4.xy = r1.zz + r1.xw;
					v2f o;
					o.SV_Position = o0.xyzw;
					o.COLOR0 = o1.xyzw;
					o.TEXCOORD0 = o2.xy;
					o.TEXCOORD1 = o3.xyz;
					o.TEXCOORD4 = o4.xyzw;
					return o;
			}
			#elif defined(DIRECTIONAL) && defined(LIGHTPROBE_SH)
			struct appdata
			{
				float4 POSITION0 : POSITION0;
				float4 NORMAL0 : NORMAL0;
				float4 COLOR0 : COLOR0;
				float4 TEXCOORD0 : TEXCOORD0;
			};
			struct v2f
			{
				float4 SV_Position : SV_Position;
				float4 COLOR0 : COLOR0;
				float2 TEXCOORD0 : TEXCOORD0;
				float3 TEXCOORD1 : TEXCOORD1;
			};
			v2f vert(appdata i)
			{
					float4 v0 = i.POSITION0;
					float4 v1 = i.NORMAL0;
					float4 v2 = i.COLOR0;
					float4 v3 = i.TEXCOORD0;
					float4 o0 = 0;
					float4 o1 = 0;
					float4 o2 = 0;
					float4 o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_MatrixV)[1].xyzw;
					r0.xyzw = transpose(unity_MatrixV)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixV)[2].xyzw * v0.zzzz + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixV)[3].xyzw * v0.wwww + r0.xyzw;
					r1.x = v3.w * _RadiusScale.x;
					r2.xy = v1.xy;
					r2.zw = (float2)0;
					r0.xyzw = r2.xyzw * r1.xxxx + r0.xyzw;
					r1.xyzw = r0.yyyy * transpose(UNITY_MATRIX_P)[1].xyzw;
					r1.xyzw = transpose(UNITY_MATRIX_P)[0].xyzw * r0.xxxx + r1.xyzw;
					r1.xyzw = transpose(UNITY_MATRIX_P)[2].xyzw * r0.zzzz + r1.xyzw;
					o0.xyzw = transpose(UNITY_MATRIX_P)[3].xyzw * r0.wwww + r1.xyzw;
					o1.xyzw = v2.xyzw * _Color.xyzw;
					o2.xy = v1.xy * (float2)0.5 + (float2)0.5;
					r0.xyz = transpose(unity_ObjectToWorld)[0].yyy * transpose(unity_MatrixV)[1].xyz;
					r0.xyz = transpose(unity_MatrixV)[0].xyz * transpose(unity_ObjectToWorld)[0].xxx + r0.xyz;
					r0.xyz = transpose(unity_MatrixV)[2].xyz * transpose(unity_ObjectToWorld)[0].zzz + r0.xyz;
					r0.xyz = transpose(unity_MatrixV)[3].xyz * transpose(unity_ObjectToWorld)[0].www + r0.xyz;
					r1.xyz = transpose(unity_ObjectToWorld)[1].yyy * transpose(unity_MatrixV)[1].xyz;
					r1.xyz = transpose(unity_MatrixV)[0].xyz * transpose(unity_ObjectToWorld)[1].xxx + r1.xyz;
					r1.xyz = transpose(unity_MatrixV)[2].xyz * transpose(unity_ObjectToWorld)[1].zzz + r1.xyz;
					r1.xyz = transpose(unity_MatrixV)[3].xyz * transpose(unity_ObjectToWorld)[1].www + r1.xyz;
					r2.xyz = _WorldSpaceLightPos0.yyy * transpose(unity_WorldToObject)[1].xyz;
					r2.xyz = transpose(unity_WorldToObject)[0].xyz * _WorldSpaceLightPos0.xxx + r2.xyz;
					r2.xyz = transpose(unity_WorldToObject)[2].xyz * _WorldSpaceLightPos0.zzz + r2.xyz;
					r2.xyz = transpose(unity_WorldToObject)[3].xyz * _WorldSpaceLightPos0.www + r2.xyz;
					r1.xyz = r1.xyz * r2.yyy;
					r0.xyz = r0.xyz * r2.xxx + r1.xyz;
					r1.xyz = transpose(unity_ObjectToWorld)[2].yyy * transpose(unity_MatrixV)[1].xyz;
					r1.xyz = transpose(unity_MatrixV)[0].xyz * transpose(unity_ObjectToWorld)[2].xxx + r1.xyz;
					r1.xyz = transpose(unity_MatrixV)[2].xyz * transpose(unity_ObjectToWorld)[2].zzz + r1.xyz;
					r1.xyz = transpose(unity_MatrixV)[3].xyz * transpose(unity_ObjectToWorld)[2].www + r1.xyz;
					o3.xyz = r1.xyz * r2.zzz + r0.xyz;
					v2f o;
					o.SV_Position = o0.xyzw;
					o.COLOR0 = o1.xyzw;
					o.TEXCOORD0 = o2.xy;
					o.TEXCOORD1 = o3.xyz;
					return o;
			}
			#elif defined(DIRECTIONAL) && defined(SHADOWS_SCREEN)
			struct appdata
			{
				float4 POSITION0 : POSITION0;
				float4 NORMAL0 : NORMAL0;
				float4 COLOR0 : COLOR0;
				float4 TEXCOORD0 : TEXCOORD0;
			};
			struct v2f
			{
				float4 SV_Position : SV_Position;
				float4 COLOR0 : COLOR0;
				float2 TEXCOORD0 : TEXCOORD0;
				float3 TEXCOORD1 : TEXCOORD1;
				float4 TEXCOORD4 : TEXCOORD4;
			};
			v2f vert(appdata i)
			{
					float4 v0 = i.POSITION0;
					float4 v1 = i.NORMAL0;
					float4 v2 = i.COLOR0;
					float4 v3 = i.TEXCOORD0;
					float4 o0 = 0;
					float4 o1 = 0;
					float4 o2 = 0;
					float4 o3 = 0;
					float4 o4 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_MatrixV)[1].xyzw;
					r0.xyzw = transpose(unity_MatrixV)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixV)[2].xyzw * v0.zzzz + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixV)[3].xyzw * v0.wwww + r0.xyzw;
					r1.x = v3.w * _RadiusScale.x;
					r2.xy = v1.xy;
					r2.zw = (float2)0;
					r0.xyzw = r2.xyzw * r1.xxxx + r0.xyzw;
					r1.xyzw = r0.yyyy * transpose(UNITY_MATRIX_P)[1].xyzw;
					r1.xyzw = transpose(UNITY_MATRIX_P)[0].xyzw * r0.xxxx + r1.xyzw;
					r1.xyzw = transpose(UNITY_MATRIX_P)[2].xyzw * r0.zzzz + r1.xyzw;
					r0.xyzw = transpose(UNITY_MATRIX_P)[3].xyzw * r0.wwww + r1.xyzw;
					o0.xyzw = r0.xyzw;
					o1.xyzw = v2.xyzw * _Color.xyzw;
					o2.xy = v1.xy * (float2)0.5 + (float2)0.5;
					r1.xyz = transpose(unity_ObjectToWorld)[0].yyy * transpose(unity_MatrixV)[1].xyz;
					r1.xyz = transpose(unity_MatrixV)[0].xyz * transpose(unity_ObjectToWorld)[0].xxx + r1.xyz;
					r1.xyz = transpose(unity_MatrixV)[2].xyz * transpose(unity_ObjectToWorld)[0].zzz + r1.xyz;
					r1.xyz = transpose(unity_MatrixV)[3].xyz * transpose(unity_ObjectToWorld)[0].www + r1.xyz;
					r2.xyz = transpose(unity_ObjectToWorld)[1].yyy * transpose(unity_MatrixV)[1].xyz;
					r2.xyz = transpose(unity_MatrixV)[0].xyz * transpose(unity_ObjectToWorld)[1].xxx + r2.xyz;
					r2.xyz = transpose(unity_MatrixV)[2].xyz * transpose(unity_ObjectToWorld)[1].zzz + r2.xyz;
					r2.xyz = transpose(unity_MatrixV)[3].xyz * transpose(unity_ObjectToWorld)[1].www + r2.xyz;
					r3.xyz = _WorldSpaceLightPos0.yyy * transpose(unity_WorldToObject)[1].xyz;
					r3.xyz = transpose(unity_WorldToObject)[0].xyz * _WorldSpaceLightPos0.xxx + r3.xyz;
					r3.xyz = transpose(unity_WorldToObject)[2].xyz * _WorldSpaceLightPos0.zzz + r3.xyz;
					r3.xyz = transpose(unity_WorldToObject)[3].xyz * _WorldSpaceLightPos0.www + r3.xyz;
					r2.xyz = r2.xyz * r3.yyy;
					r1.xyz = r1.xyz * r3.xxx + r2.xyz;
					r2.xyz = transpose(unity_ObjectToWorld)[2].yyy * transpose(unity_MatrixV)[1].xyz;
					r2.xyz = transpose(unity_MatrixV)[0].xyz * transpose(unity_ObjectToWorld)[2].xxx + r2.xyz;
					r2.xyz = transpose(unity_MatrixV)[2].xyz * transpose(unity_ObjectToWorld)[2].zzz + r2.xyz;
					r2.xyz = transpose(unity_MatrixV)[3].xyz * transpose(unity_ObjectToWorld)[2].www + r2.xyz;
					o3.xyz = r2.xyz * r3.zzz + r1.xyz;
					r0.y = r0.y * _ProjectionParams.x;
					r1.xzw = r0.xwy * (float3)0.5;
					o4.zw = r0.zw;
					o4.xy = r1.zz + r1.xw;
					v2f o;
					o.SV_Position = o0.xyzw;
					o.COLOR0 = o1.xyzw;
					o.TEXCOORD0 = o2.xy;
					o.TEXCOORD1 = o3.xyz;
					o.TEXCOORD4 = o4.xyzw;
					return o;
			}
			#elif defined(DIRECTIONAL) && defined(VERTEXLIGHT_ON)
			struct appdata
			{
				float4 POSITION0 : POSITION0;
				float4 NORMAL0 : NORMAL0;
				float4 COLOR0 : COLOR0;
				float4 TEXCOORD0 : TEXCOORD0;
			};
			struct v2f
			{
				float4 SV_Position : SV_Position;
				float4 COLOR0 : COLOR0;
				float2 TEXCOORD0 : TEXCOORD0;
				float3 TEXCOORD1 : TEXCOORD1;
			};
			v2f vert(appdata i)
			{
					float4 v0 = i.POSITION0;
					float4 v1 = i.NORMAL0;
					float4 v2 = i.COLOR0;
					float4 v3 = i.TEXCOORD0;
					float4 o0 = 0;
					float4 o1 = 0;
					float4 o2 = 0;
					float4 o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_MatrixV)[1].xyzw;
					r0.xyzw = transpose(unity_MatrixV)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixV)[2].xyzw * v0.zzzz + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixV)[3].xyzw * v0.wwww + r0.xyzw;
					r1.x = v3.w * _RadiusScale.x;
					r2.xy = v1.xy;
					r2.zw = (float2)0;
					r0.xyzw = r2.xyzw * r1.xxxx + r0.xyzw;
					r1.xyzw = r0.yyyy * transpose(UNITY_MATRIX_P)[1].xyzw;
					r1.xyzw = transpose(UNITY_MATRIX_P)[0].xyzw * r0.xxxx + r1.xyzw;
					r1.xyzw = transpose(UNITY_MATRIX_P)[2].xyzw * r0.zzzz + r1.xyzw;
					o0.xyzw = transpose(UNITY_MATRIX_P)[3].xyzw * r0.wwww + r1.xyzw;
					o1.xyzw = v2.xyzw * _Color.xyzw;
					o2.xy = v1.xy * (float2)0.5 + (float2)0.5;
					r0.xyz = transpose(unity_ObjectToWorld)[0].yyy * transpose(unity_MatrixV)[1].xyz;
					r0.xyz = transpose(unity_MatrixV)[0].xyz * transpose(unity_ObjectToWorld)[0].xxx + r0.xyz;
					r0.xyz = transpose(unity_MatrixV)[2].xyz * transpose(unity_ObjectToWorld)[0].zzz + r0.xyz;
					r0.xyz = transpose(unity_MatrixV)[3].xyz * transpose(unity_ObjectToWorld)[0].www + r0.xyz;
					r1.xyz = transpose(unity_ObjectToWorld)[1].yyy * transpose(unity_MatrixV)[1].xyz;
					r1.xyz = transpose(unity_MatrixV)[0].xyz * transpose(unity_ObjectToWorld)[1].xxx + r1.xyz;
					r1.xyz = transpose(unity_MatrixV)[2].xyz * transpose(unity_ObjectToWorld)[1].zzz + r1.xyz;
					r1.xyz = transpose(unity_MatrixV)[3].xyz * transpose(unity_ObjectToWorld)[1].www + r1.xyz;
					r2.xyz = _WorldSpaceLightPos0.yyy * transpose(unity_WorldToObject)[1].xyz;
					r2.xyz = transpose(unity_WorldToObject)[0].xyz * _WorldSpaceLightPos0.xxx + r2.xyz;
					r2.xyz = transpose(unity_WorldToObject)[2].xyz * _WorldSpaceLightPos0.zzz + r2.xyz;
					r2.xyz = transpose(unity_WorldToObject)[3].xyz * _WorldSpaceLightPos0.www + r2.xyz;
					r1.xyz = r1.xyz * r2.yyy;
					r0.xyz = r0.xyz * r2.xxx + r1.xyz;
					r1.xyz = transpose(unity_ObjectToWorld)[2].yyy * transpose(unity_MatrixV)[1].xyz;
					r1.xyz = transpose(unity_MatrixV)[0].xyz * transpose(unity_ObjectToWorld)[2].xxx + r1.xyz;
					r1.xyz = transpose(unity_MatrixV)[2].xyz * transpose(unity_ObjectToWorld)[2].zzz + r1.xyz;
					r1.xyz = transpose(unity_MatrixV)[3].xyz * transpose(unity_ObjectToWorld)[2].www + r1.xyz;
					o3.xyz = r1.xyz * r2.zzz + r0.xyz;
					v2f o;
					o.SV_Position = o0.xyzw;
					o.COLOR0 = o1.xyzw;
					o.TEXCOORD0 = o2.xy;
					o.TEXCOORD1 = o3.xyz;
					return o;
			}
			#else // DIRECTIONAL
			struct appdata
			{
				float4 POSITION0 : POSITION0;
				float4 NORMAL0 : NORMAL0;
				float4 COLOR0 : COLOR0;
				float4 TEXCOORD0 : TEXCOORD0;
			};
			struct v2f
			{
				float4 SV_Position : SV_Position;
				float4 COLOR0 : COLOR0;
				float2 TEXCOORD0 : TEXCOORD0;
				float3 TEXCOORD1 : TEXCOORD1;
			};
			v2f vert(appdata i)
			{
					float4 v0 = i.POSITION0;
					float4 v1 = i.NORMAL0;
					float4 v2 = i.COLOR0;
					float4 v3 = i.TEXCOORD0;
					float4 o0 = 0;
					float4 o1 = 0;
					float4 o2 = 0;
					float4 o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_MatrixV)[1].xyzw;
					r0.xyzw = transpose(unity_MatrixV)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixV)[2].xyzw * v0.zzzz + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixV)[3].xyzw * v0.wwww + r0.xyzw;
					r1.x = v3.w * _RadiusScale.x;
					r2.xy = v1.xy;
					r2.zw = (float2)0;
					r0.xyzw = r2.xyzw * r1.xxxx + r0.xyzw;
					r1.xyzw = r0.yyyy * transpose(UNITY_MATRIX_P)[1].xyzw;
					r1.xyzw = transpose(UNITY_MATRIX_P)[0].xyzw * r0.xxxx + r1.xyzw;
					r1.xyzw = transpose(UNITY_MATRIX_P)[2].xyzw * r0.zzzz + r1.xyzw;
					o0.xyzw = transpose(UNITY_MATRIX_P)[3].xyzw * r0.wwww + r1.xyzw;
					o1.xyzw = v2.xyzw * _Color.xyzw;
					o2.xy = v1.xy * (float2)0.5 + (float2)0.5;
					r0.xyz = transpose(unity_ObjectToWorld)[0].yyy * transpose(unity_MatrixV)[1].xyz;
					r0.xyz = transpose(unity_MatrixV)[0].xyz * transpose(unity_ObjectToWorld)[0].xxx + r0.xyz;
					r0.xyz = transpose(unity_MatrixV)[2].xyz * transpose(unity_ObjectToWorld)[0].zzz + r0.xyz;
					r0.xyz = transpose(unity_MatrixV)[3].xyz * transpose(unity_ObjectToWorld)[0].www + r0.xyz;
					r1.xyz = transpose(unity_ObjectToWorld)[1].yyy * transpose(unity_MatrixV)[1].xyz;
					r1.xyz = transpose(unity_MatrixV)[0].xyz * transpose(unity_ObjectToWorld)[1].xxx + r1.xyz;
					r1.xyz = transpose(unity_MatrixV)[2].xyz * transpose(unity_ObjectToWorld)[1].zzz + r1.xyz;
					r1.xyz = transpose(unity_MatrixV)[3].xyz * transpose(unity_ObjectToWorld)[1].www + r1.xyz;
					r2.xyz = _WorldSpaceLightPos0.yyy * transpose(unity_WorldToObject)[1].xyz;
					r2.xyz = transpose(unity_WorldToObject)[0].xyz * _WorldSpaceLightPos0.xxx + r2.xyz;
					r2.xyz = transpose(unity_WorldToObject)[2].xyz * _WorldSpaceLightPos0.zzz + r2.xyz;
					r2.xyz = transpose(unity_WorldToObject)[3].xyz * _WorldSpaceLightPos0.www + r2.xyz;
					r1.xyz = r1.xyz * r2.yyy;
					r0.xyz = r0.xyz * r2.xxx + r1.xyz;
					r1.xyz = transpose(unity_ObjectToWorld)[2].yyy * transpose(unity_MatrixV)[1].xyz;
					r1.xyz = transpose(unity_MatrixV)[0].xyz * transpose(unity_ObjectToWorld)[2].xxx + r1.xyz;
					r1.xyz = transpose(unity_MatrixV)[2].xyz * transpose(unity_ObjectToWorld)[2].zzz + r1.xyz;
					r1.xyz = transpose(unity_MatrixV)[3].xyz * transpose(unity_ObjectToWorld)[2].www + r1.xyz;
					o3.xyz = r1.xyz * r2.zzz + r0.xyz;
					v2f o;
					o.SV_Position = o0.xyzw;
					o.COLOR0 = o1.xyzw;
					o.TEXCOORD0 = o2.xy;
					o.TEXCOORD1 = o3.xyz;
					return o;
			}
			#endif

			#if defined(DIRECTIONAL) && defined(LIGHTPROBE_SH) && defined(SHADOWS_SCREEN)
			void frag(v2f i, out float4 o0 : SV_Target0)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					float4 v2 = 0;
					float4 v3 = 0;
					float4 v4 = 0;
					v0.xyzw = i.SV_Position;
					v1.xyzw = i.COLOR0;
					v2.xy = i.TEXCOORD0;
					v3.xyz = i.TEXCOORD1;
					v4.xyzw = i.TEXCOORD4;
					o0 = 0;
					float4 r0 = 0, r1 = 0;
					r0.xy = v2.xy * (float2)2.0 + (float2)-1.0;
					r0.x = dot(r0.xy, r0.xy);
					r0.x = -r0.x + 1.0;
					r0.y = asfloat((uint)((r0.x) < (0)) * 0xffffffffu);
					r1.z = sqrt(r0.x);
					if (asuint(r0.y) != 0u) discard;
					r0.x = dot(v3.xyz, v3.xyz);
					r0.x = rsqrt(r0.x);
					r0.xyz = r0.xxx * v3.xyz;
					r1.xy = v2.xy * (float2)2.0 + (float2)-1.0;
					r0.x = saturate(dot(r1.xyz, r0.xyz));
					r0.yzw = glstate_lightmodel_ambient.xyz + glstate_lightmodel_ambient.xyz;
					r0.xyz = _LightColor0.xyz * r0.xxx + r0.yzw;
					o0.xyz = r0.xyz * v1.xyz;
					o0.w = v1.w;
			}
			#elif defined(DIRECTIONAL) && defined(LIGHTPROBE_SH)
			void frag(v2f i, out float4 o0 : SV_Target0)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					float4 v2 = 0;
					float4 v3 = 0;
					v0.xyzw = i.SV_Position;
					v1.xyzw = i.COLOR0;
					v2.xy = i.TEXCOORD0;
					v3.xyz = i.TEXCOORD1;
					o0 = 0;
					float4 r0 = 0, r1 = 0;
					r0.xy = v2.xy * (float2)2.0 + (float2)-1.0;
					r0.x = dot(r0.xy, r0.xy);
					r0.x = -r0.x + 1.0;
					r0.y = asfloat((uint)((r0.x) < (0)) * 0xffffffffu);
					r1.z = sqrt(r0.x);
					if (asuint(r0.y) != 0u) discard;
					r0.x = dot(v3.xyz, v3.xyz);
					r0.x = rsqrt(r0.x);
					r0.xyz = r0.xxx * v3.xyz;
					r1.xy = v2.xy * (float2)2.0 + (float2)-1.0;
					r0.x = saturate(dot(r1.xyz, r0.xyz));
					r0.yzw = glstate_lightmodel_ambient.xyz + glstate_lightmodel_ambient.xyz;
					r0.xyz = _LightColor0.xyz * r0.xxx + r0.yzw;
					o0.xyz = r0.xyz * v1.xyz;
					o0.w = v1.w;
			}
			#elif defined(DIRECTIONAL) && defined(SHADOWS_SCREEN)
			void frag(v2f i, out float4 o0 : SV_Target0)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					float4 v2 = 0;
					float4 v3 = 0;
					float4 v4 = 0;
					v0.xyzw = i.SV_Position;
					v1.xyzw = i.COLOR0;
					v2.xy = i.TEXCOORD0;
					v3.xyz = i.TEXCOORD1;
					v4.xyzw = i.TEXCOORD4;
					o0 = 0;
					float4 r0 = 0, r1 = 0;
					r0.xy = v2.xy * (float2)2.0 + (float2)-1.0;
					r0.x = dot(r0.xy, r0.xy);
					r0.x = -r0.x + 1.0;
					r0.y = asfloat((uint)((r0.x) < (0)) * 0xffffffffu);
					r1.z = sqrt(r0.x);
					if (asuint(r0.y) != 0u) discard;
					r0.x = dot(v3.xyz, v3.xyz);
					r0.x = rsqrt(r0.x);
					r0.xyz = r0.xxx * v3.xyz;
					r1.xy = v2.xy * (float2)2.0 + (float2)-1.0;
					r0.x = saturate(dot(r1.xyz, r0.xyz));
					r0.yzw = glstate_lightmodel_ambient.xyz + glstate_lightmodel_ambient.xyz;
					r0.xyz = _LightColor0.xyz * r0.xxx + r0.yzw;
					o0.xyz = r0.xyz * v1.xyz;
					o0.w = v1.w;
			}
			#else // DIRECTIONAL
			void frag(v2f i, out float4 o0 : SV_Target0)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					float4 v2 = 0;
					float4 v3 = 0;
					v0.xyzw = i.SV_Position;
					v1.xyzw = i.COLOR0;
					v2.xy = i.TEXCOORD0;
					v3.xyz = i.TEXCOORD1;
					o0 = 0;
					float4 r0 = 0, r1 = 0;
					r0.xy = v2.xy * (float2)2.0 + (float2)-1.0;
					r0.x = dot(r0.xy, r0.xy);
					r0.x = -r0.x + 1.0;
					r0.y = asfloat((uint)((r0.x) < (0)) * 0xffffffffu);
					r1.z = sqrt(r0.x);
					if (asuint(r0.y) != 0u) discard;
					r0.x = dot(v3.xyz, v3.xyz);
					r0.x = rsqrt(r0.x);
					r0.xyz = r0.xxx * v3.xyz;
					r1.xy = v2.xy * (float2)2.0 + (float2)-1.0;
					r0.x = saturate(dot(r1.xyz, r0.xyz));
					r0.yzw = glstate_lightmodel_ambient.xyz + glstate_lightmodel_ambient.xyz;
					r0.xyz = _LightColor0.xyz * r0.xxx + r0.yzw;
					o0.xyz = r0.xyz * v1.xyz;
					o0.w = v1.w;
			}
			#endif
			ENDCG
		}
		Pass
		{
			Name "ShadowCaster"
			Tags { "LightMode"="ShadowCaster" "SHADOWSUPPORT"="true" }
			ZTest LEqual
			ZWrite On
			Cull Back
			Offset 1, 1
			CGPROGRAM
			#pragma vertex vert
			#pragma fragment frag
			#pragma target 4.0
			#pragma only_renderers d3d11
			#pragma multi_compile SHADOWS_CUBE SHADOWS_DEPTH

			float _RadiusScale;

			struct appdata
			{
				float4 POSITION0 : POSITION0;
				float4 NORMAL0 : NORMAL0;
				float4 TEXCOORD0 : TEXCOORD0;
			};
			struct v2f
			{
				float4 SV_Position : SV_Position;
				float3 TEXCOORD0 : TEXCOORD0;
			};
			v2f vert(appdata i)
			{
					float4 v0 = i.POSITION0;
					float4 v1 = i.NORMAL0;
					float4 v2 = i.TEXCOORD0;
					float4 o0 = 0;
					float4 o1 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_MatrixV)[1].xyzw;
					r0.xyzw = transpose(unity_MatrixV)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixV)[2].xyzw * v0.zzzz + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixV)[3].xyzw * v0.wwww + r0.xyzw;
					r1.xy = v1.xy;
					r1.zw = (float2)0;
					r2.x = v2.w * _RadiusScale.x;
					r0.xyzw = r1.xyzw * r2.xxxx + r0.xyzw;
					o1.z = r2.x;
					r1.xyzw = r0.yyyy * transpose(UNITY_MATRIX_P)[1].xyzw;
					r1.xyzw = transpose(UNITY_MATRIX_P)[0].xyzw * r0.xxxx + r1.xyzw;
					r1.xyzw = transpose(UNITY_MATRIX_P)[2].xyzw * r0.zzzz + r1.xyzw;
					o0.xyzw = transpose(UNITY_MATRIX_P)[3].xyzw * r0.wwww + r1.xyzw;
					o1.xy = v1.xy * (float2)0.5 + (float2)0.5;
					v2f o;
					o.SV_Position = o0.xyzw;
					o.TEXCOORD0 = o1.xyz;
					return o;
			}

			void frag(v2f i, out float4 o0 : SV_Target0)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					v0.xyzw = i.SV_Position;
					v1.xyz = i.TEXCOORD0;
					o0 = 0;
					float4 r0 = 0;
					r0.xy = v1.xy * (float2)2.0 + (float2)-1.0;
					r0.x = dot(r0.xy, r0.xy);
					r0.x = -r0.x + 1.0;
					r0.x = asfloat((uint)((r0.x) < (0)) * 0xffffffffu);
					if (asuint(r0.x) != 0u) discard;
					o0.xyzw = (float4)0;
			}
			ENDCG
		}
	}
	Fallback "Diffuse"
}
