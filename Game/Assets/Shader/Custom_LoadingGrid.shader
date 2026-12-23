// Reconstructed from the original D3D11 bytecode in the Unity 2018 build of the game.
Shader "Custom/LoadingGrid"
{
	Properties
	{
		_MainTex ("Texture", 2D) = "white" {}
		_Grid ("Grid Color", Color) = (1,1,1,1)
		_Background ("Background Color", Color) = (0,0,0,1)
		_FadeStart ("Fade Start Distance", Float) = 5
		_FadeEnd ("Fade End Distance", Float) = 20
	}
	SubShader
	{
		Tags { "IGNOREPROJECTOR"="true" "QUEUE"="Geometry" "RenderType"="Transparent" }
		LOD 100
		Pass
		{
			Blend SrcAlpha OneMinusSrcAlpha
			ZTest LEqual
			ZWrite Off
			Cull Back
			CGPROGRAM
			#pragma vertex vert
			#pragma fragment frag
			#pragma target 4.0
			#pragma only_renderers d3d11

			float4 _MainTex_ST;
			Texture2D _CameraDepthTexture; SamplerState sampler_CameraDepthTexture;
			Texture2D _MainTex; SamplerState sampler_MainTex;
			float4 _Grid;
			float4 _Background;
			float _FadeStart;
			float _FadeEnd;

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
				float4 TEXCOORD2 : TEXCOORD2;
			};
			v2f vert(appdata i)
			{
					float4 v0 = i.POSITION0;
					float4 v1 = i.TEXCOORD0;
					float4 o0 = 0;
					float4 o1 = 0;
					float4 o2 = 0;
					float4 o3 = 0;
					float4 r0 = 0, r1 = 0;
					o0.xy = v1.xy * _MainTex_ST.xy + _MainTex_ST.zw;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r1.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					o2.xyz = transpose(unity_ObjectToWorld)[3].xyz * v0.www + r0.xyz;
					r0.xyzw = r1.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[0].xyzw * r1.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[2].xyzw * r1.zzzz + r0.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[3].xyzw * r1.wwww + r0.xyzw;
					o1.xyzw = r0.xyzw;
					r0.y = r0.y * _ProjectionParams.x;
					r1.xzw = r0.xwy * (float3)0.5;
					o3.zw = r0.zw;
					o3.xy = r1.zz + r1.xw;
					v2f o;
					o.TEXCOORD0 = o0.xy;
					o.SV_POSITION = o1.xyzw;
					o.TEXCOORD1 = o2.xyz;
					o.TEXCOORD2 = o3.xyzw;
					return o;
			}

			void frag(v2f i, out float4 o0 : SV_Target0)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					float4 v2 = 0;
					float4 v3 = 0;
					v0.xy = i.TEXCOORD0;
					v1.xyzw = i.SV_POSITION;
					v2.xyz = i.TEXCOORD1;
					v3.xyzw = i.TEXCOORD2;
					o0 = 0;
					float4 r0 = 0, r1 = 0;
					r0.xy = v3.xy / v3.ww;
					r0.xyzw = _CameraDepthTexture.Sample(sampler_CameraDepthTexture, r0.xy).xyzw;
					r0.x = _ZBufferParams.x * r0.x + _ZBufferParams.y;
					r0.x = 1.0 / r0.x;
					r0.x = asfloat((uint)((r0.x) < (0.9999)) * 0xffffffffu);
					if (asuint(r0.x) != 0u) discard;
					r0.xyzw = _MainTex.Sample(sampler_MainTex, v0.xy).xyzw;
					r1.xyzw = _Grid.xyzw + -_Background.xyzw;
					r0.xyzw = r0.xxxx * r1.xyzw + _Background.xyzw;
					r1.xy = -v2.xz + _WorldSpaceCameraPos.xz;
					r1.x = dot(r1.xy, r1.xy);
					r1.x = sqrt(r1.x);
					r1.x = r1.x + -_FadeStart.x;
					r1.y = -_FadeStart.x + _FadeEnd.x;
					r1.x = saturate(r1.x / r1.y);
					r1.x = rsqrt(r1.x);
					r1.x = 1.0 / r1.x;
					r1.x = -r1.x + 1.0;
					o0.w = r0.w * r1.x;
					o0.xyz = r0.xyz;
			}
			ENDCG
		}
	}
}
