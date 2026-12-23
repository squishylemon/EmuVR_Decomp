// Reconstructed from the original D3D11 bytecode in the Unity 2018 build of the game.
Shader "Oculus/Unlit"
{
	Properties
	{
		_Color ("Main Color", Color) = (1,1,1,1)
	}
	SubShader
	{
		Tags { "RenderType"="Opaque" }
		LOD 100
		Pass
		{
			ZTest LEqual
			ZWrite On
			Cull Back
			CGPROGRAM
			#pragma vertex vert
			#pragma fragment frag
			#pragma target 4.0
			#pragma only_renderers d3d11
			#pragma multi_compile _ FOG_EXP2

			float4 _Color;

			#if defined(FOG_EXP2)
			struct appdata
			{
				float4 POSITION0 : POSITION0;
			};
			struct v2f
			{
				float4 SV_POSITION : SV_POSITION;
				float TEXCOORD0 : TEXCOORD0;
			};
			v2f vert(appdata i)
			{
					float4 v0 = i.POSITION0;
					float4 o0 = 0;
					float4 o1 = 0;
					float4 r0 = 0, r1 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r0.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					r1.xyzw = r0.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r1.xyzw = transpose(unity_MatrixVP)[0].xyzw * r0.xxxx + r1.xyzw;
					r1.xyzw = transpose(unity_MatrixVP)[2].xyzw * r0.zzzz + r1.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[3].xyzw * r0.wwww + r1.xyzw;
					o0.xyzw = r0.xyzw;
					r0.x = r0.z / _ProjectionParams.y;
					r0.x = -r0.x + 1.0;
					r0.x = r0.x * _ProjectionParams.z;
					r0.x = max(r0.x, 0);
					r0.x = r0.x * unity_FogParams.x;
					r0.x = r0.x * -r0.x;
					o1.x = exp2(r0.x);
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.x;
					return o;
			}
			#else // 
			struct appdata
			{
				float4 POSITION0 : POSITION0;
			};
			struct v2f
			{
				float4 SV_POSITION : SV_POSITION;
			};
			v2f vert(appdata i)
			{
					float4 v0 = i.POSITION0;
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
			#endif

			#if defined(FOG_EXP2)
			void frag(v2f i, out float4 o0 : SV_Target0)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.x = i.TEXCOORD0;
					o0 = 0;
					float4 r0 = 0;
					r0.x = saturate(v1.x);
					r0.yzw = _Color.xyz + -unity_FogColor.xyz;
					o0.xyz = r0.xxx * r0.yzw + unity_FogColor.xyz;
					o0.w = 1.0;
			}
			#else // 
			void frag(v2f i, out float4 o0 : SV_Target0)
			{
					float4 v0 = 0;
					v0.xyzw = i.SV_POSITION;
					o0 = 0;
					o0.xyz = _Color.xyz;
					o0.w = 1.0;
			}
			#endif
			ENDCG
		}
	}
}
