// Reconstructed from the original D3D11 bytecode in the Unity 2018 build of the game.
Shader "Projector/Multiply"
{
	Properties
	{
		_ShadowTex ("Cookie", 2D) = "gray" {}
		_FalloffTex ("FallOff", 2D) = "white" {}
	}
	SubShader
	{
		Tags { "QUEUE"="Transparent" }
		Pass
		{
			Blend DstColor Zero
			ColorMask RGB
			ZTest LEqual
			ZWrite Off
			Cull Back
			Offset -1, -1
			CGPROGRAM
			#pragma vertex vert
			#pragma fragment frag
			#pragma target 4.0
			#pragma only_renderers d3d11
			#pragma multi_compile _ FOG_EXP2

			float4x4 unity_Projector;
			float4x4 unity_ProjectorClip;
			Texture2D _ShadowTex; SamplerState sampler_ShadowTex;
			Texture2D _FalloffTex; SamplerState sampler_FalloffTex;

			#if defined(FOG_EXP2)
			struct appdata
			{
				float4 POSITION0 : POSITION0;
			};
			struct v2f
			{
				float4 TEXCOORD0 : TEXCOORD0;
				float4 TEXCOORD1 : TEXCOORD1;
				float TEXCOORD2 : TEXCOORD2;
				float4 SV_POSITION : SV_POSITION;
			};
			v2f vert(appdata i)
			{
					float4 v0 = i.POSITION0;
					float4 o0 = 0;
					float4 o1 = 0;
					float4 o2 = 0;
					float4 o3 = 0;
					float4 r0 = 0, r1 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_Projector)[1].xyzw;
					r0.xyzw = transpose(unity_Projector)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_Projector)[2].xyzw * v0.zzzz + r0.xyzw;
					o0.xyzw = transpose(unity_Projector)[3].xyzw * v0.wwww + r0.xyzw;
					r0.xyzw = v0.yyyy * transpose(unity_ProjectorClip)[1].xyzw;
					r0.xyzw = transpose(unity_ProjectorClip)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ProjectorClip)[2].xyzw * v0.zzzz + r0.xyzw;
					o1.xyzw = transpose(unity_ProjectorClip)[3].xyzw * v0.wwww + r0.xyzw;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r0.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					r1.xyzw = r0.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r1.xyzw = transpose(unity_MatrixVP)[0].xyzw * r0.xxxx + r1.xyzw;
					r1.xyzw = transpose(unity_MatrixVP)[2].xyzw * r0.zzzz + r1.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[3].xyzw * r0.wwww + r1.xyzw;
					r1.x = r0.z / _ProjectionParams.y;
					o3.xyzw = r0.xyzw;
					r0.x = -r1.x + 1.0;
					r0.x = r0.x * _ProjectionParams.z;
					r0.x = max(r0.x, 0);
					r0.x = r0.x * unity_FogParams.x;
					r0.x = r0.x * -r0.x;
					o2.x = exp2(r0.x);
					v2f o;
					o.TEXCOORD0 = o0.xyzw;
					o.TEXCOORD1 = o1.xyzw;
					o.TEXCOORD2 = o2.x;
					o.SV_POSITION = o3.xyzw;
					return o;
			}
			#else // 
			struct appdata
			{
				float4 POSITION0 : POSITION0;
			};
			struct v2f
			{
				float4 TEXCOORD0 : TEXCOORD0;
				float4 TEXCOORD1 : TEXCOORD1;
				float4 SV_POSITION : SV_POSITION;
			};
			v2f vert(appdata i)
			{
					float4 v0 = i.POSITION0;
					float4 o0 = 0;
					float4 o1 = 0;
					float4 o2 = 0;
					float4 r0 = 0, r1 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_Projector)[1].xyzw;
					r0.xyzw = transpose(unity_Projector)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_Projector)[2].xyzw * v0.zzzz + r0.xyzw;
					o0.xyzw = transpose(unity_Projector)[3].xyzw * v0.wwww + r0.xyzw;
					r0.xyzw = v0.yyyy * transpose(unity_ProjectorClip)[1].xyzw;
					r0.xyzw = transpose(unity_ProjectorClip)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ProjectorClip)[2].xyzw * v0.zzzz + r0.xyzw;
					o1.xyzw = transpose(unity_ProjectorClip)[3].xyzw * v0.wwww + r0.xyzw;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r0.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					r1.xyzw = r0.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r1.xyzw = transpose(unity_MatrixVP)[0].xyzw * r0.xxxx + r1.xyzw;
					r1.xyzw = transpose(unity_MatrixVP)[2].xyzw * r0.zzzz + r1.xyzw;
					o2.xyzw = transpose(unity_MatrixVP)[3].xyzw * r0.wwww + r1.xyzw;
					v2f o;
					o.TEXCOORD0 = o0.xyzw;
					o.TEXCOORD1 = o1.xyzw;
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
					v0.xyzw = i.TEXCOORD0;
					v1.xyzw = i.TEXCOORD1;
					v2.x = i.TEXCOORD2;
					v3.xyzw = i.SV_POSITION;
					o0 = 0;
					float4 r0 = 0, r1 = 0;
					r0.xy = v0.xy / v0.ww;
					r0.xyzw = _ShadowTex.Sample(sampler_ShadowTex, r0.xy).xyzw;
					r0.xyzw = r0.xyzw * float4(1.0, 1.0, 1.0, -1.0) + float4(-1.0, -1.0, -1.0, 1.0);
					r1.xy = v1.xy / v1.ww;
					r1.xyzw = _FalloffTex.Sample(sampler_FalloffTex, r1.xy).xyzw;
					r0.xyzw = r0.xyzw * r1.wwww;
					r1.x = saturate(v2.x);
					o0.xyz = r1.xxx * r0.xyz + (float3)1.0;
					o0.w = r0.w;
			}
			#else // 
			void frag(v2f i, out float4 o0 : SV_Target0)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					float4 v2 = 0;
					v0.xyzw = i.TEXCOORD0;
					v1.xyzw = i.TEXCOORD1;
					v2.xyzw = i.SV_POSITION;
					o0 = 0;
					float4 r0 = 0, r1 = 0;
					r0.xy = v0.xy / v0.ww;
					r0.xyzw = _ShadowTex.Sample(sampler_ShadowTex, r0.xy).xyzw;
					r0.xyzw = r0.xyzw * float4(1.0, 1.0, 1.0, -1.0) + float4(-1.0, -1.0, -1.0, 1.0);
					r1.xy = v1.xy / v1.ww;
					r1.xyzw = _FalloffTex.Sample(sampler_FalloffTex, r1.xy).xyzw;
					o0.xyzw = r1.wwww * r0.xyzw + float4(1.0, 1.0, 1.0, 0);
			}
			#endif
			ENDCG
		}
	}
}
