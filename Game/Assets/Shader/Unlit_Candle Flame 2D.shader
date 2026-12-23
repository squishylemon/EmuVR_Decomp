// Reconstructed from the original D3D11 bytecode in the Unity 2018 build of the game.
Shader "Unlit/Candle Flame 2D"
{
	Properties
	{
		_MainTex ("Texture", 2D) = "white" {}
		_Noise ("Noise", 2D) = "black" {}
	}
	SubShader
	{
		Tags { "DisableBatching"="true" "IGNOREPROJECTOR"="true" "QUEUE"="Overlay" "RenderType"="Transparent" }
		LOD 100
		Pass
		{
			Blend One One
			ZTest LEqual
			ZWrite Off
			Cull Back
			CGPROGRAM
			#pragma vertex vert
			#pragma fragment frag
			#pragma target 4.0
			#pragma only_renderers d3d11

			float4 _MainTex_ST;
			Texture2D _Noise; SamplerState sampler_Noise;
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
				float3 TEXCOORD1 : TEXCOORD1;
			};
			v2f vert(appdata i)
			{
					float4 v0 = i.POSITION0;
					float4 v1 = i.TEXCOORD0;
					float4 o0 = 0;
					float4 o1 = 0;
					float4 o2 = 0;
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
					o2.xyz = transpose(unity_ObjectToWorld)[3].xyz * (float3)3.0;
					v2f o;
					o.TEXCOORD0 = o0.xy;
					o.SV_POSITION = o1.xyzw;
					o.TEXCOORD1 = o2.xyz;
					return o;
			}

			void frag(v2f i, out float4 o0 : SV_Target0)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					float4 v2 = 0;
					v0.xy = i.TEXCOORD0;
					v1.xyzw = i.SV_POSITION;
					v2.xyz = i.TEXCOORD1;
					o0 = 0;
					float4 r0 = 0;
					r0.xy = v2.xy * (float2)1e+01 + v0.xy;
					r0.z = _Time.x * 3.0;
					r0.xy = r0.xy * (float2)0.1 + -r0.zz;
					r0.xyzw = _Noise.Sample(sampler_Noise, r0.xy).xyzw;
					r0.xy = r0.xy * (float2)2.0 + (float2)-0.5;
					r0.xy = r0.xy * (float2)0.5;
					r0.xy = -r0.xy * v0.yy + v0.xy;
					r0.xyzw = _MainTex.Sample(sampler_MainTex, r0.xy).xyzw;
					o0.xyzw = r0.xyzw * (float4)2.5;
			}
			ENDCG
		}
	}
}
