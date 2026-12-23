// Reconstructed from the original D3D11 bytecode in the Unity 2018 build of the game.
Shader "Oculus/OVRMRCameraFrame"
{
	Properties
	{
		_Color ("Main Color", Color) = (1,1,1,1)
		_MainTex ("Main Texture", 2D) = "white" {}
		_Visible ("Visible", Range(0, 1)) = 1
		_ChromaAlphaCutoff ("ChromaAlphaCutoff", Range(0, 1)) = 0.01
		_ChromaToleranceA ("ChromaToleranceA", Range(0, 50)) = 20
		_ChromaToleranceB ("ChromaToleranceB", Range(0, 50)) = 15
		_ChromaShadows ("ChromaShadows", Range(0, 1)) = 0.02
	}
	SubShader
	{
		Tags { "IGNOREPROJECTOR"="true" "QUEUE"="Transparent" "RenderType"="Transparent" }
		LOD 100
		Pass
		{
			Blend SrcAlpha OneMinusSrcAlpha
			ZTest LEqual
			ZWrite On
			Cull Off
			CGPROGRAM
			#pragma vertex vert
			#pragma fragment frag
			#pragma target 4.0
			#pragma only_renderers d3d11

			float _Visible;
			float4 _MainTex_ST;
			Texture2D _MaskTex; SamplerState sampler_MaskTex;
			Texture2D _MainTex; SamplerState sampler_MainTex;
			float4 _FlipParams;
			float4 _ChromaKeyColor;
			float4 _TextureDimension;
			float4 _Color;
			float _ChromaKeySimilarity;
			float _ChromaKeySmoothRange;
			float _ChromaKeySpillRange;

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
					r0.xyzw = transpose(unity_MatrixVP)[3].xyzw * r0.wwww + r1.xyzw;
					o0.xyzw = r0.xyzw * _Visible.xxxx;
					r0.xy = v1.xy * float2(1.0, -1.0) + float2(0, 1.0);
					o1.xy = r0.xy * _MainTex_ST.xy + _MainTex_ST.zw;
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
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0;
					r0.xy = asfloat((uint2)(((float2)0) < (_FlipParams.xy)) * 0xffffffffu);
					r0.zw = -v1.xy + (float2)1.0;
					r0.xy = (asuint(r0.xy) != 0u) ? r0.zw : v1.xy;
					r0.z = -r0.y + 1.0;
					r1.xyzw = _MaskTex.Sample(sampler_MaskTex, r0.xz).xyzw;
					r0.z = asfloat((uint)((r1.x) == (0)) * 0xffffffffu);
					if (asuint(r0.z) != 0u) discard;
					r0.z = _ChromaKeyColor.y * 0.33609;
					r0.z = _ChromaKeyColor.x * -0.09991 + -r0.z;
					r1.x = _ChromaKeyColor.z * 0.436 + r0.z;
					r0.z = _ChromaKeyColor.y * 0.55861;
					r0.z = _ChromaKeyColor.x * 0.615 + -r0.z;
					r1.y = -_ChromaKeyColor.z * 0.05639 + r0.z;
					r0.zw = (float2)0;
					while (true)
					{
						r1.z = asfloat((uint)((asint(r0.w)) >= (3)) * 0xffffffffu);
						if (asuint(r1.z) != 0u) break;
						r1.z = (float)asint(r0.w);
						r2.x = r1.z + -1.0;
						r1.z = r0.z;
						r1.w = 0;
						while (true)
						{
							r2.z = asfloat((uint)((asint(r1.w)) >= (3)) * 0xffffffffu);
							if (asuint(r2.z) != 0u) break;
							r2.z = (float)asint(r1.w);
							r2.y = r2.z + -1.0;
							r2.yz = r2.xy * _TextureDimension.zw + r0.xy;
							r3.xyzw = _MainTex.Sample(sampler_MainTex, r2.yz).xyzw;
							r3.xyzw = r3.xyzx * _Color.xyzx;
							r2.y = dot(r3.wyz, float3(0.2126, 0.7152, 0.0722));
							r2.z = r3.y * 0.33609;
							r2.z = r3.x * -0.09991 + -r2.z;
							r4.x = r3.z * 0.436 + r2.z;
							r2.z = r3.y * 0.55861;
							r2.z = r3.w * 0.615 + -r2.z;
							r4.y = -r3.z * 0.05639 + r2.z;
							r2.zw = -r1.xy + r4.xy;
							r2.z = dot(r2.zw, r2.zw);
							r2.z = sqrt(r2.z);
							r2.y = saturate(r2.y + -0.9);
							r2.y = r2.y + r2.z;
							r1.z = r1.z + r2.y;
							r1.w = asfloat(asint(r1.w) + 1);
						}
						r0.z = r1.z;
						r0.w = asfloat(asint(r0.w) + 1);
					}
					r1.xyzw = _MainTex.Sample(sampler_MainTex, r0.xy).xyzw;
					r0.xyw = r1.xyz * _Color.xyz;
					r0.z = r0.z * 0.11111111 + -_ChromaKeySimilarity.x;
					r2.xy = (float2)1.0 / float2(_ChromaKeySmoothRange.x, _ChromaKeySpillRange.x);
					r2.xy = saturate(r0.zz * r2.xy);
					r2.zw = r2.xy * (float2)-2.0 + (float2)3.0;
					r2.xy = r2.xy * r2.xy;
					r2.xy = r2.xy * r2.zw;
					o0.w = r2.x * r2.x;
					r0.z = r2.y * r2.y;
					r0.z = r2.y * r0.z;
					r0.x = dot(r0.xyw, float3(0.2126, 0.7152, 0.0722));
					r1.xyz = r1.xyz * _Color.xyz + -r0.xxx;
					o0.xyz = r0.zzz * r1.xyz + r0.xxx;
			}
			ENDCG
		}
	}
}
