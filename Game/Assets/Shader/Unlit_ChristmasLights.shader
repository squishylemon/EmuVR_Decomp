// Reconstructed from the original D3D11 bytecode in the Unity 2018 build of the game.
Shader "Unlit/ChristmasLights"
{
	Properties
	{
		_MainTex ("Texture", 2D) = "white" {}
		_Masks ("Texture", 2D) = "white" {}
		_Cutoff ("Cutoff", Range(0, 1)) = 0.5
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

			float4 _MainTex_ST;
			Texture2D _MainTex; SamplerState sampler_MainTex;
			Texture2D _Masks; SamplerState sampler_Masks;
			float _Cutoff;

			struct appdata
			{
				float4 POSITION0 : POSITION0;
				float4 TEXCOORD0 : TEXCOORD0;
				float4 COLOR0 : COLOR0;
			};
			struct v2f
			{
				float2 TEXCOORD0 : TEXCOORD0;
				float2 TEXCOORD2 : TEXCOORD2;
				float2 TEXCOORD1 : TEXCOORD1;
				float4 SV_POSITION : SV_POSITION;
				float4 COLOR0 : COLOR0;
			};
			v2f vert(appdata i)
			{
					float4 v0 = i.POSITION0;
					float4 v1 = i.TEXCOORD0;
					float4 v2 = i.COLOR0;
					float4 o0 = 0;
					float4 o1 = 0;
					float4 o2 = 0;
					float4 o3 = 0;
					float4 r0 = 0, r1 = 0;
					r0.x = v2.y + 1.0;
					r1.xy = v1.xy * _MainTex_ST.xy + _MainTex_ST.zw;
					r0.y = r1.y * 0.25;
					r1.z = -r0.x * 0.25 + r0.y;
					o0.xyzw = r1.xyxz;
					r1.w = r1.y * 0.25 + -1.0;
					o1.xy = r1.xw;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r0.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					r1.xyzw = r0.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r1.xyzw = transpose(unity_MatrixVP)[0].xyzw * r0.xxxx + r1.xyzw;
					r1.xyzw = transpose(unity_MatrixVP)[2].xyzw * r0.zzzz + r1.xyzw;
					o2.xyzw = transpose(unity_MatrixVP)[3].xyzw * r0.wwww + r1.xyzw;
					o3.xyzw = v2.xyzw;
					v2f o;
					o.TEXCOORD0 = o0.xy;
					o.TEXCOORD2 = o0.zw;
					o.TEXCOORD1 = o1.xy;
					o.SV_POSITION = o2.xyzw;
					o.COLOR0 = o3.xyzw;
					return o;
			}

			void frag(v2f i, out float4 o0 : SV_Target0)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					float4 v2 = 0;
					float4 v3 = 0;
					v0.xy = i.TEXCOORD0;
					v0.zw = i.TEXCOORD2;
					v1.xy = i.TEXCOORD1;
					v2.xyzw = i.SV_POSITION;
					v3.xyzw = i.COLOR0;
					o0 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0;
					r0.xyzw = _MainTex.Sample(sampler_MainTex, v0.xy).xyzw;
					r1.xyzw = _Masks.Sample(sampler_Masks, v1.xy).xyzw;
					r1.y = -r1.x + 1.0;
					r1.z = _Time.w + _Time.w;
					r1.z = r1.z * v3.z;
					r1.z = sin(r1.z);
					r1.z = r1.z * 0.5 + 0.5;
					r1.x = -r1.y + r1.x;
					r1.x = r1.z * r1.x + r1.y;
					r1.x = r1.x + 0.4;
					r1.w = r0.w * r1.x;
					r0.w = asfloat((uint)((_Cutoff.x) >= (r1.w)) * 0xffffffffu);
					if (asuint(r0.w) != 0u) discard;
					r2.xyzw = _Masks.Sample(sampler_Masks, v0.zw).xyzw;
					r2.xyz = log2(r2.xyz);
					r2.xyz = r2.xyz * (float3)0.6;
					r2.xyz = exp2(r2.xyz);
					r2.xyz = r2.xyz * (float3)5.0;
					r1.xyz = r0.xyz * r2.xyz;
					o0.xyzw = r1.xyzw * (float4)2.2;
			}
			ENDCG
		}
	}
	Fallback "Diffuse"
}
