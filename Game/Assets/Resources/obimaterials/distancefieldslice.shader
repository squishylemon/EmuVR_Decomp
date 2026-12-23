// Reconstructed from the original D3D11 bytecode in the Unity 2018 build of the game.
Shader "Obi/DistanceFieldSlice"
{
	Properties
	{
		_MainTex ("Texture", 2D) = "white" {}
	}
	SubShader
	{
		Tags { "RenderType"="Opaque" }
		LOD 100
		Pass
		{
			ZTest LEqual
			ZWrite On
			Cull Off
			CGPROGRAM
			#pragma vertex vert
			#pragma fragment frag
			#pragma target 4.0
			#pragma only_renderers d3d11

			float4 _MainTex_ST;
			Texture2D _MainTex; SamplerState sampler_MainTex;

			struct appdata
			{
				float4 POSITION0 : POSITION0;
				float4 TEXCOORD0 : TEXCOORD0;
			};
			struct v2f
			{
				float2 TEXCOORD0 : TEXCOORD0;
				float4 SV_POSITION : SV_POSITION;
			};
			v2f vert(appdata i)
			{
					float4 v0 = i.POSITION0;
					float4 v1 = i.TEXCOORD0;
					float4 o0 = 0;
					float4 o1 = 0;
					float4 r0 = 0, r1 = 0;
					o0.xy = v1.xy * _MainTex_ST.xy + _MainTex_ST.zw;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r0.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					r1.xyzw = r0.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r1.xyzw = transpose(unity_MatrixVP)[0].xyzw * r0.xxxx + r1.xyzw;
					r1.xyzw = transpose(unity_MatrixVP)[2].xyzw * r0.zzzz + r1.xyzw;
					o1.xyzw = transpose(unity_MatrixVP)[3].xyzw * r0.wwww + r1.xyzw;
					v2f o;
					o.TEXCOORD0 = o0.xy;
					o.SV_POSITION = o1.xyzw;
					return o;
			}

			void frag(v2f i, out float4 o0 : SV_Target0)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					v0.xy = i.TEXCOORD0;
					v1.xyzw = i.SV_POSITION;
					o0 = 0;
					float4 r0 = 0, r1 = 0;
					r0.xyzw = _MainTex.Sample(sampler_MainTex, v0.xy).xyzw;
					r0.x = r0.x + -0.5;
					r0.y = ddx(r0.x);
					r0.z = ddy(r0.x);
					r0.y = abs(r0.z) + abs(r0.y);
					r0.z = r0.y + r0.x;
					r0.y = r0.y + r0.y;
					r0.y = 1.0 / r0.y;
					r0.y = saturate(r0.y * r0.z);
					r0.z = r0.y * -2.0 + 3.0;
					r0.y = r0.y * r0.y;
					r0.y = r0.y * r0.z;
					r0.z = abs(r0.x) * 4e+01;
					r0.x = -abs(r0.x) + 1.0;
					r0.z = sin(r0.z);
					r0.w = ddx(r0.z);
					r1.x = ddy(r0.z);
					r0.w = abs(r0.w) + abs(r1.x);
					r0.z = r0.w + r0.z;
					r0.w = r0.w + r0.w;
					r0.w = 1.0 / r0.w;
					r0.z = saturate(r0.w * r0.z);
					r0.w = r0.z * -2.0 + 3.0;
					r0.z = r0.z * r0.z;
					r0.z = r0.z * r0.w;
					r0.z = r0.z * 0.15 + 0.85;
					r0.x = r0.z * r0.x;
					o0.yz = r0.yy * r0.xx;
					o0.x = r0.x;
					o0.w = 1.0;
			}
			ENDCG
		}
	}
}
