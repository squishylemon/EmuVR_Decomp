// Reconstructed from the original D3D11 bytecode in the Unity 2018 build of the game.
Shader "Hidden/SSAA_Nearest"
{
	Properties
	{
		_MainTex ("Texture", 2D) = "" {}
	}
	SubShader
	{
		Tags { "QUEUE"="Transparent+0" "RenderType"="Transparent" }
		Pass
		{
			Blend [_SrcBlend] [_DstBlend]
			ZTest Always
			ZWrite Off
			Cull Off
			CGPROGRAM
			#pragma vertex vert
			#pragma fragment frag
			#pragma target 4.0
			#pragma only_renderers d3d11

			Texture2D _MainTex; SamplerState sampler_MainTex;
			float4 _MainTex_ST;
			float _ResizeWidth;
			float _ResizeHeight;
			float _Sharpness;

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
					o1.xy = v1.xy;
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
					float4 r0 = 0, r1 = 0;
					r0.xy = v1.xy * _MainTex_ST.xy + _MainTex_ST.zw;
					r0.zw = r0.xy * float2(_ResizeWidth.x, _ResizeHeight.x);
					r1.xyzw = _MainTex.Sample(sampler_MainTex, r0.xy).xyzw;
					r0.xy = floor(r0.zw);
					r0.xy = r0.xy / float2(_ResizeWidth.x, _ResizeHeight.x);
					r0.xyzw = _MainTex.Sample(sampler_MainTex, r0.xy).xyzw;
					r1.xyzw = -r0.xyzw + r1.xyzw;
					o0.xyzw = _Sharpness.xxxx * r1.xyzw + r0.xyzw;
			}
			ENDCG
		}
	}
}
