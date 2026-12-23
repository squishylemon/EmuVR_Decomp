// Reconstructed from the original D3D11 bytecode in the Unity 2018 build of the game.
Shader "EmuVR/BlitToSide"
{
	Properties
	{
		[NoScaleOffset] _MainTex ("Texture", 2D) = "" {}
		_SecondaryTex ("Secondary Texture", 2D) = "" {}
		_Offset ("Offset", Vector) = (1,1,1,0)
	}
	SubShader
	{
		Pass
		{
			ZTest Always
			ZWrite Off
			Cull Off
			CGPROGRAM
			#pragma vertex vert
			#pragma fragment frag
			#pragma target 4.0
			#pragma only_renderers d3d11

			float4 _Offset;
			Texture2D _MainTex; SamplerState sampler_MainTex;
			Texture2D _SecondaryTex; SamplerState sampler_SecondaryTex;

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
					r0.x = v1.y + _Offset.y;
					r0.x = r0.x + -1.0;
					r0.x = r0.x / _Offset.y;
					r0.y = _Offset.z / _Offset.y;
					o1.w = r0.y + r0.x;
					o1.z = v1.x / _Offset.x;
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
					float4 r0 = 0;
					r0.xy = asfloat((uint2)((v1.wz) >= ((float2)0)) * 0xffffffffu);
					r0.zw = asfloat((uint2)(((float2)1.0) >= (v1.zw)) * 0xffffffffu);
					r0.x = asfloat(asuint(r0.z) & asuint(r0.x));
					r0.x = asfloat(asuint(r0.w) & asuint(r0.x));
					r0.x = asfloat(asuint(r0.y) & asuint(r0.x));
					if (asuint(r0.x) != 0u)
					{
						o0.xyzw = _SecondaryTex.Sample(sampler_SecondaryTex, v1.zw).xyzw;
					}
					else
					{
						o0.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
					}
			}
			ENDCG
		}
	}
}
