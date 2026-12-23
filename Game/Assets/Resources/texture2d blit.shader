// Reconstructed from the original D3D11 bytecode in the Unity 2018 build of the game.
Shader "Oculus/Texture2D Blit"
{
	Properties
	{
		_MainTex ("Base (RGB) Trans (A)", 2D) = "white" {}
		_linearToSrgb ("Perform linear-to-gamma conversion", Float) = 0
		_premultiply ("Pre-multiply alpha", Float) = 0
	}
	SubShader
	{
		Tags { "IGNOREPROJECTOR"="true" "QUEUE"="Transparent" "RenderType"="Transparent" }
		Pass
		{
			ZTest LEqual
			ZWrite Off
			Cull Back
			CGPROGRAM
			#pragma vertex vert
			#pragma fragment frag
			#pragma target 4.0
			#pragma only_renderers d3d11

			float4 _MainTex_ST;
			Texture2D _MainTex; SamplerState sampler_MainTex;
			int _linearToSrgb;
			int _premultiply;

			struct appdata
			{
				float4 POSITION0 : POSITION0;
				float4 TEXCOORD0 : TEXCOORD0;
			};
			struct v2f
			{
				float4 SV_POSITION : SV_POSITION;
				float2 TEXCOORD0 : TEXCOORD0;
			};
			v2f vert(appdata i)
			{
					float4 v0 = i.POSITION0;
					float4 v1 = i.TEXCOORD0;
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
					o0.xyzw = transpose(unity_MatrixVP)[3].xyzw * r0.wwww + r1.xyzw;
					o1.xy = v1.xy * _MainTex_ST.xy + _MainTex_ST.zw;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xy;
					return o;
			}

			void frag(v2f i, out float4 o0 : SV_Target0)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xy = i.TEXCOORD0;
					o0 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0;
					r0.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
					r1.xyz = sqrt(r0.xyz);
					r2.xyz = sqrt(r1.xyz);
					r3.xyz = r2.xyz * (float3)0.6841221;
					r2.xyz = sqrt(r2.xyz);
					r1.xyz = r1.xyz * (float3)0.6620027 + r3.xyz;
					r1.xyz = -r2.xyz * (float3)0.3235836 + r1.xyz;
					r1.xyz = -r0.xyz * (float3)0.022541147 + r1.xyz;
					r0.xyz = (asuint(asfloat(_linearToSrgb).xxx) != 0u) ? r1.xyz : r0.xyz;
					r1.xyz = r0.www * r0.xyz;
					o0.xyz = (asuint(asfloat(_premultiply).xxx) != 0u) ? r1.xyz : r0.xyz;
					o0.w = r0.w;
			}
			ENDCG
		}
	}
}
