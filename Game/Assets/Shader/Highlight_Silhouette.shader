// Reconstructed from the original D3D11 bytecode in the Unity 2018 build of the game.
Shader "Highlight/Silhouette"
{
	Properties
	{
	}
	SubShader
	{
		Pass
		{
			ColorMask RA
			ZTest Always
			ZWrite Off
			Cull Back
			CGPROGRAM
			#pragma vertex vert
			#pragma fragment frag
			#pragma target 4.0
			#pragma only_renderers d3d11


			struct appdata
			{
				float4 POSITION0 : POSITION0;
			};
			struct v2f
			{
				float4 SV_Position : SV_Position;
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
					o.SV_Position = o0.xyzw;
					return o;
			}

			void frag(v2f i, out float4 o0 : SV_Target0)
			{
					o0 = 0;
					o0.xyzw = (float4)1.0;
			}
			ENDCG
		}
		Pass
		{
			ColorMask GA
			ZTest Always
			ZWrite Off
			Cull Back
			CGPROGRAM
			#pragma vertex vert
			#pragma fragment frag
			#pragma target 4.0
			#pragma only_renderers d3d11


			struct appdata
			{
				float4 POSITION0 : POSITION0;
			};
			struct v2f
			{
				float4 SV_Position : SV_Position;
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
					o.SV_Position = o0.xyzw;
					return o;
			}

			void frag(v2f i, out float4 o0 : SV_Target0)
			{
					o0 = 0;
					o0.xyzw = (float4)1.0;
			}
			ENDCG
		}
		Pass
		{
			ColorMask BA
			ZTest Always
			ZWrite Off
			Cull Back
			CGPROGRAM
			#pragma vertex vert
			#pragma fragment frag
			#pragma target 4.0
			#pragma only_renderers d3d11


			struct appdata
			{
				float4 POSITION0 : POSITION0;
			};
			struct v2f
			{
				float4 SV_Position : SV_Position;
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
					o.SV_Position = o0.xyzw;
					return o;
			}

			void frag(v2f i, out float4 o0 : SV_Target0)
			{
					o0 = 0;
					o0.xyzw = (float4)1.0;
			}
			ENDCG
		}
	}
}
