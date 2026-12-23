// Reconstructed from the original D3D11 bytecode in the Unity 2018 build of the game.
Shader "EmuVR/Blit Overlay"
{
	Properties
	{
		_MainTex ("Texture", 2D) = "" {}
		_Overlay ("Overlay", 2D) = "black" {}
	}
	SubShader
	{
		Pass
		{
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

			float4 _MainTex_ST;
			float4 _Overlay_ST;
			Texture2D _MainTex; SamplerState sampler_MainTex;
			Texture2D _Overlay; SamplerState sampler_Overlay;

			#if defined(FOG_EXP2)
			struct appdata
			{
				float4 POSITION0 : POSITION0;
				float4 TEXCOORD0 : TEXCOORD0;
			};
			struct v2f
			{
				float4 COLOR0 : COLOR0;
				float2 TEXCOORD0 : TEXCOORD0;
				float2 TEXCOORD1 : TEXCOORD1;
				float TEXCOORD2 : TEXCOORD2;
				float4 SV_POSITION : SV_POSITION;
			};
			v2f vert(appdata i)
			{
					float4 v0 = i.POSITION0;
					float4 v1 = i.TEXCOORD0;
					float4 o0 = 0;
					float4 o1 = 0;
					float4 o2 = 0;
					float4 o3 = 0;
					float4 r0 = 0, r1 = 0;
					o0.xyzw = float4(0, 0, 0, 1.0);
					o1.xy = v1.xy * _MainTex_ST.xy + _MainTex_ST.zw;
					o1.zw = v1.xy * _Overlay_ST.xy + _Overlay_ST.zw;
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
					o2.x = exp2(r0.x);
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r0.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					r1.xyzw = r0.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r1.xyzw = transpose(unity_MatrixVP)[0].xyzw * r0.xxxx + r1.xyzw;
					r1.xyzw = transpose(unity_MatrixVP)[2].xyzw * r0.zzzz + r1.xyzw;
					o3.xyzw = transpose(unity_MatrixVP)[3].xyzw * r0.wwww + r1.xyzw;
					v2f o;
					o.COLOR0 = o0.xyzw;
					o.TEXCOORD0 = o1.xy;
					o.TEXCOORD1 = o1.zw;
					o.TEXCOORD2 = o2.x;
					o.SV_POSITION = o3.xyzw;
					return o;
			}
			#else // 
			struct appdata
			{
				float4 POSITION0 : POSITION0;
				float4 TEXCOORD0 : TEXCOORD0;
			};
			struct v2f
			{
				float4 COLOR0 : COLOR0;
				float2 TEXCOORD0 : TEXCOORD0;
				float2 TEXCOORD1 : TEXCOORD1;
				float4 SV_POSITION : SV_POSITION;
			};
			v2f vert(appdata i)
			{
					float4 v0 = i.POSITION0;
					float4 v1 = i.TEXCOORD0;
					float4 o0 = 0;
					float4 o1 = 0;
					float4 o2 = 0;
					float4 r0 = 0, r1 = 0;
					o0.xyzw = float4(0, 0, 0, 1.0);
					o1.xy = v1.xy * _MainTex_ST.xy + _MainTex_ST.zw;
					o1.zw = v1.xy * _Overlay_ST.xy + _Overlay_ST.zw;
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
					o.TEXCOORD0 = o1.xy;
					o.TEXCOORD1 = o1.zw;
					o.SV_POSITION = o2.xyzw;
					return o;
			}
			#endif

			#if defined(FOG_EXP2)
			void frag(v2f i, out float4 o0 : SV_Target0)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					float4 v2 = 0;
					float4 v3 = 0;
					v0.xyzw = i.COLOR0;
					v1.xy = i.TEXCOORD0;
					v1.zw = i.TEXCOORD1;
					v2.x = i.TEXCOORD2;
					v3.xyzw = i.SV_POSITION;
					o0 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0;
					r0.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
					r1.xyzw = _Overlay.Sample(sampler_Overlay, v1.zw).xyzw;
					r2.xyzw = -r0.xyzw + r1.xyzw;
					r0.xyzw = r1.wwww * r2.xyzw + r0.xyzw;
					r0.xyz = r0.xyz + -unity_FogColor.xyz;
					o0.w = r0.w;
					o0.xyz = v2.xxx * r0.xyz + unity_FogColor.xyz;
			}
			#else // 
			void frag(v2f i, out float4 o0 : SV_Target0)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					float4 v2 = 0;
					v0.xyzw = i.COLOR0;
					v1.xy = i.TEXCOORD0;
					v1.zw = i.TEXCOORD1;
					v2.xyzw = i.SV_POSITION;
					o0 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0;
					r0.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
					r1.xyzw = _Overlay.Sample(sampler_Overlay, v1.zw).xyzw;
					r2.xyzw = -r0.xyzw + r1.xyzw;
					o0.xyzw = r1.wwww * r2.xyzw + r0.xyzw;
			}
			#endif
			ENDCG
		}
	}
}
