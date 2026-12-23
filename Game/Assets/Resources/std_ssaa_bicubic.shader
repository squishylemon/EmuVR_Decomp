// Reconstructed from the original D3D11 bytecode in the Unity 2018 build of the game.
Shader "Hidden/SSAA_Bicubic"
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

			float4 _MainTex_ST;
			Texture2D _MainTex; SamplerState sampler_MainTex;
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
				float2 TEXCOORD1 : TEXCOORD1;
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
					o1.zw = v0.xy * _MainTex_ST.xy + _MainTex_ST.zw;
					o1.xy = v1.xy;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xy;
					o.TEXCOORD1 = o1.zw;
					return o;
			}

			void frag(v2f i, out float4 o0 : SV_Target0)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xy = i.TEXCOORD0;
					v1.zw = i.TEXCOORD1;
					o0 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0;
					r0.xy = v1.xy * _MainTex_ST.xy + _MainTex_ST.zw;
					r0.zw = r0.xy * float2(_ResizeWidth.x, _ResizeHeight.x) + (float2)0.5;
					r1.xyzw = _MainTex.Sample(sampler_MainTex, r0.xy).xyzw;
					r0.xy = frac(r0.zw);
					r0.zw = floor(r0.zw);
					r2.xy = -r0.xy + (float2)3.0;
					r2.xy = r0.xy * r2.xy + (float2)-3.0;
					r2.xy = r0.xy * r2.xy + (float2)1.0;
					r2.zw = r0.xy * r0.xy;
					r3.xyzw = r0.xxyy * float4(3.0, -3.0, 3.0, -3.0) + float4(-6.0, 3.0, -6.0, 3.0);
					r3.xz = r2.zw * r3.xz + (float2)4.0;
					r2.zw = r0.xy * r2.zw;
					r2.zw = r2.zw * (float2)0.16666667;
					r3.yw = r0.xy * r3.yw + (float2)3.0;
					r0.xy = r0.xy * r3.yw + (float2)1.0;
					r0.xy = r0.xy * (float2)0.16666667 + r2.zw;
					r2.zw = r2.zw / r0.xy;
					r4.xy = r0.zw + r2.zw;
					r2.zw = r3.xz * (float2)0.16666667;
					r2.xy = r2.xy * (float2)0.16666667 + r2.zw;
					r2.zw = r2.zw / r2.xy;
					r4.zw = r0.zw + r2.zw;
					r3.xyzw = r4.zyxy + float4(-1.5, 0.5, 0.5, 0.5);
					r4.xyzw = r4.zwxw + float4(-1.5, -1.5, 0.5, -1.5);
					r0.zw = (float2)1.0 / float2(_ResizeWidth.x, _ResizeHeight.x);
					r3.xyzw = r0.zwzw * r3.xyzw;
					r4.xyzw = r0.zwzw * r4.xyzw;
					r5.xyzw = _MainTex.Sample(sampler_MainTex, r3.zw).xyzw;
					r3.xyzw = _MainTex.Sample(sampler_MainTex, r3.xy).xyzw;
					r5.xyzw = r0.xxxx * r5.xyzw;
					r3.xyzw = r2.xxxx * r3.xyzw + r5.xyzw;
					r3.xyzw = r0.yyyy * r3.xyzw;
					r5.xyzw = _MainTex.Sample(sampler_MainTex, r4.zw).xyzw;
					r4.xyzw = _MainTex.Sample(sampler_MainTex, r4.xy).xyzw;
					r0.xyzw = r0.xxxx * r5.xyzw;
					r0.xyzw = r2.xxxx * r4.xyzw + r0.xyzw;
					r0.xyzw = r2.yyyy * r0.xyzw + r3.xyzw;
					r1.xyzw = -r0.xyzw + r1.xyzw;
					o0.xyzw = _Sharpness.xxxx * r1.xyzw + r0.xyzw;
			}
			ENDCG
		}
	}
}
