// Reconstructed from the original D3D11 bytecode in the Unity 2018 build of the game.
Shader "Hidden/Subpixel Morphological Anti-aliasing"
{
	Properties
	{
		_MainTex ("Base (RGB)", 2D) = "white" {}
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
					o0.xyzw = (float4)0;
			}
			ENDCG
		}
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
			#pragma multi_compile _ USE_PREDICATION

			float4 _MainTex_TexelSize;
			float4 _MainTex_ST;
			float4 _Metrics;
			Texture2D _CameraDepthTexture; SamplerState sampler_CameraDepthTexture;
			Texture2D _MainTex; SamplerState sampler_MainTex;
			float3 _Params3;
			float4 _Params1;
			float2 _Params2;

			struct appdata
			{
				float4 POSITION0 : POSITION0;
				float4 TEXCOORD0 : TEXCOORD0;
			};
			struct v2f
			{
				float4 SV_POSITION : SV_POSITION;
				float2 TEXCOORD0 : TEXCOORD0;
				float4 TEXCOORD1 : TEXCOORD1;
				float4 TEXCOORD2 : TEXCOORD2;
				float4 TEXCOORD3 : TEXCOORD3;
			};
			v2f vert(appdata i)
			{
					float4 v0 = i.POSITION0;
					float4 v1 = i.TEXCOORD0;
					float4 o0 = 0;
					float4 o1 = 0;
					float4 o2 = 0;
					float4 o3 = 0;
					float4 o4 = 0;
					float4 r0 = 0, r1 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r0.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					r1.xyzw = r0.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r1.xyzw = transpose(unity_MatrixVP)[0].xyzw * r0.xxxx + r1.xyzw;
					r1.xyzw = transpose(unity_MatrixVP)[2].xyzw * r0.zzzz + r1.xyzw;
					o0.xyzw = transpose(unity_MatrixVP)[3].xyzw * r0.wwww + r1.xyzw;
					r0.x = asfloat((uint)((_MainTex_TexelSize.y) < (0)) * 0xffffffffu);
					r0.y = -v1.y + 1.0;
					r1.xy = v1.xy * _MainTex_ST.xy + _MainTex_ST.zw;
					r1.z = (asuint(r0.x) != 0u) ? r0.y : r1.y;
					o1.xy = r1.xz;
					o2.xyzw = _Metrics.xyxy * float4(-1.0, 0, 0, -1.0) + r1.xzxz;
					o3.xyzw = _Metrics.xyxy * float4(1.0, 0, 0, 1.0) + r1.xzxz;
					o4.xyzw = _Metrics.xyxy * float4(-2.0, 0, 0, -2.0) + r1.xzxz;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xy;
					o.TEXCOORD1 = o2.xyzw;
					o.TEXCOORD2 = o3.xyzw;
					o.TEXCOORD3 = o4.xyzw;
					return o;
			}

			#if defined(USE_PREDICATION)
			void frag(v2f i, out float4 o0 : SV_Target0)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					float4 v2 = 0;
					float4 v3 = 0;
					float4 v4 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xy = i.TEXCOORD0;
					v2.xyzw = i.TEXCOORD1;
					v3.xyzw = i.TEXCOORD2;
					v4.xyzw = i.TEXCOORD3;
					o0 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0;
					r0.xyzw = _CameraDepthTexture.Sample(sampler_CameraDepthTexture, v1.xy).xyzw;
					r1.xyzw = _CameraDepthTexture.Sample(sampler_CameraDepthTexture, v2.xy).xyzw;
					r2.xyzw = _CameraDepthTexture.Sample(sampler_CameraDepthTexture, v2.zw).yxzw;
					r2.x = r1.x;
					r0.xy = r0.xx + -r2.xy;
					r0.xy = asfloat((uint2)((abs(r0.xy)) >= (_Params3.xx)) * 0xffffffffu);
					r0.xy = asfloat(asuint(r0.xy) & 0x3f800000u);
					r0.z = _Params1.x * _Params3.y;
					r0.xy = -_Params3.zz * r0.xy + (float2)1.0;
					r0.xy = r0.xy * r0.zz;
					r1.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
					r0.z = dot(r1.xyz, float3(0.2126, 0.7152, 0.0722));
					r1.xyzw = _MainTex.Sample(sampler_MainTex, v2.xy).xyzw;
					r1.x = dot(r1.xyz, float3(0.2126, 0.7152, 0.0722));
					r2.xyzw = _MainTex.Sample(sampler_MainTex, v2.zw).xyzw;
					r1.y = dot(r2.xyz, float3(0.2126, 0.7152, 0.0722));
					r1.zw = r0.zz + -r1.xy;
					r0.xy = asfloat((uint2)((abs(r1.zw)) >= (r0.xy)) * 0xffffffffu);
					r0.xy = asfloat(asuint(r0.xy) & 0x3f800000u);
					r0.w = dot(r0.xy, (float2)1.0);
					r0.w = asfloat((uint)((r0.w) == (0)) * 0xffffffffu);
					if (asuint(r0.w) != 0u) discard;
					r2.xyzw = _MainTex.Sample(sampler_MainTex, v3.xy).xyzw;
					r2.x = dot(r2.xyz, float3(0.2126, 0.7152, 0.0722));
					r3.xyzw = _MainTex.Sample(sampler_MainTex, v3.zw).xyzw;
					r2.y = dot(r3.xyz, float3(0.2126, 0.7152, 0.0722));
					r0.zw = r0.zz + -r2.xy;
					r0.zw = max(abs(r0.zw), abs(r1.zw));
					r2.xyzw = _MainTex.Sample(sampler_MainTex, v4.xy).xyzw;
					r2.x = dot(r2.xyz, float3(0.2126, 0.7152, 0.0722));
					r3.xyzw = _MainTex.Sample(sampler_MainTex, v4.zw).xyzw;
					r2.y = dot(r3.xyz, float3(0.2126, 0.7152, 0.0722));
					r1.xy = r1.xy + -r2.xy;
					r0.zw = max(r0.zw, abs(r1.xy));
					r0.z = max(r0.w, r0.z);
					r1.xy = abs(r1.zw) * _Params2.yy;
					r0.zw = asfloat((uint2)((r1.xy) >= (r0.zz)) * 0xffffffffu);
					r0.zw = asfloat(asuint(r0.zw) & 0x3f800000u);
					r0.xy = r0.zw * r0.xy;
					o0.xy = r0.xy;
					o0.zw = (float2)0;
			}
			#else // 
			void frag(v2f i, out float4 o0 : SV_Target0)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					float4 v2 = 0;
					float4 v3 = 0;
					float4 v4 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xy = i.TEXCOORD0;
					v2.xyzw = i.TEXCOORD1;
					v3.xyzw = i.TEXCOORD2;
					v4.xyzw = i.TEXCOORD3;
					o0 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0;
					r0.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
					r0.x = dot(r0.xyz, float3(0.2126, 0.7152, 0.0722));
					r1.xyzw = _MainTex.Sample(sampler_MainTex, v2.xy).xyzw;
					r1.x = dot(r1.xyz, float3(0.2126, 0.7152, 0.0722));
					r2.xyzw = _MainTex.Sample(sampler_MainTex, v2.zw).xyzw;
					r1.y = dot(r2.xyz, float3(0.2126, 0.7152, 0.0722));
					r0.yz = r0.xx + -r1.xy;
					r1.zw = asfloat((uint2)((abs(r0.yz)) >= (_Params1.xx)) * 0xffffffffu);
					r1.zw = asfloat(asuint(r1.zw) & 0x3f800000u);
					r0.w = dot(r1.zw, (float2)1.0);
					r0.w = asfloat((uint)((r0.w) == (0)) * 0xffffffffu);
					if (asuint(r0.w) != 0u) discard;
					r2.xyzw = _MainTex.Sample(sampler_MainTex, v3.xy).xyzw;
					r2.x = dot(r2.xyz, float3(0.2126, 0.7152, 0.0722));
					r3.xyzw = _MainTex.Sample(sampler_MainTex, v3.zw).xyzw;
					r2.y = dot(r3.xyz, float3(0.2126, 0.7152, 0.0722));
					r0.xw = r0.xx + -r2.xy;
					r0.xw = max(abs(r0.xw), abs(r0.yz));
					r2.xyzw = _MainTex.Sample(sampler_MainTex, v4.xy).xyzw;
					r2.x = dot(r2.xyz, float3(0.2126, 0.7152, 0.0722));
					r3.xyzw = _MainTex.Sample(sampler_MainTex, v4.zw).xyzw;
					r2.y = dot(r3.xyz, float3(0.2126, 0.7152, 0.0722));
					r1.xy = r1.xy + -r2.xy;
					r0.xw = max(r0.xw, abs(r1.xy));
					r0.x = max(r0.w, r0.x);
					r0.yz = abs(r0.yz) * _Params2.yy;
					r0.xy = asfloat((uint2)((r0.yz) >= (r0.xx)) * 0xffffffffu);
					r0.xy = asfloat(asuint(r0.xy) & 0x3f800000u);
					r0.xy = r0.xy * r1.zw;
					o0.xy = r0.xy;
					o0.zw = (float2)0;
			}
			#endif
			ENDCG
		}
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
			#pragma multi_compile _ USE_PREDICATION

			float4 _MainTex_TexelSize;
			float4 _MainTex_ST;
			float4 _Metrics;
			Texture2D _CameraDepthTexture; SamplerState sampler_CameraDepthTexture;
			Texture2D _MainTex; SamplerState sampler_MainTex;
			float3 _Params3;
			float4 _Params1;
			float2 _Params2;

			struct appdata
			{
				float4 POSITION0 : POSITION0;
				float4 TEXCOORD0 : TEXCOORD0;
			};
			struct v2f
			{
				float4 SV_POSITION : SV_POSITION;
				float2 TEXCOORD0 : TEXCOORD0;
				float4 TEXCOORD1 : TEXCOORD1;
				float4 TEXCOORD2 : TEXCOORD2;
				float4 TEXCOORD3 : TEXCOORD3;
			};
			v2f vert(appdata i)
			{
					float4 v0 = i.POSITION0;
					float4 v1 = i.TEXCOORD0;
					float4 o0 = 0;
					float4 o1 = 0;
					float4 o2 = 0;
					float4 o3 = 0;
					float4 o4 = 0;
					float4 r0 = 0, r1 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r0.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					r1.xyzw = r0.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r1.xyzw = transpose(unity_MatrixVP)[0].xyzw * r0.xxxx + r1.xyzw;
					r1.xyzw = transpose(unity_MatrixVP)[2].xyzw * r0.zzzz + r1.xyzw;
					o0.xyzw = transpose(unity_MatrixVP)[3].xyzw * r0.wwww + r1.xyzw;
					r0.x = asfloat((uint)((_MainTex_TexelSize.y) < (0)) * 0xffffffffu);
					r0.y = -v1.y + 1.0;
					r1.xy = v1.xy * _MainTex_ST.xy + _MainTex_ST.zw;
					r1.z = (asuint(r0.x) != 0u) ? r0.y : r1.y;
					o1.xy = r1.xz;
					o2.xyzw = _Metrics.xyxy * float4(-1.0, 0, 0, -1.0) + r1.xzxz;
					o3.xyzw = _Metrics.xyxy * float4(1.0, 0, 0, 1.0) + r1.xzxz;
					o4.xyzw = _Metrics.xyxy * float4(-2.0, 0, 0, -2.0) + r1.xzxz;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xy;
					o.TEXCOORD1 = o2.xyzw;
					o.TEXCOORD2 = o3.xyzw;
					o.TEXCOORD3 = o4.xyzw;
					return o;
			}

			#if defined(USE_PREDICATION)
			void frag(v2f i, out float4 o0 : SV_Target0)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					float4 v2 = 0;
					float4 v3 = 0;
					float4 v4 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xy = i.TEXCOORD0;
					v2.xyzw = i.TEXCOORD1;
					v3.xyzw = i.TEXCOORD2;
					v4.xyzw = i.TEXCOORD3;
					o0 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0;
					r0.xyzw = _CameraDepthTexture.Sample(sampler_CameraDepthTexture, v1.xy).xyzw;
					r1.xyzw = _CameraDepthTexture.Sample(sampler_CameraDepthTexture, v2.xy).xyzw;
					r2.xyzw = _CameraDepthTexture.Sample(sampler_CameraDepthTexture, v2.zw).yxzw;
					r2.x = r1.x;
					r0.xy = r0.xx + -r2.xy;
					r0.xy = asfloat((uint2)((abs(r0.xy)) >= (_Params3.xx)) * 0xffffffffu);
					r0.xy = asfloat(asuint(r0.xy) & 0x3f800000u);
					r0.z = _Params1.x * _Params3.y;
					r0.xy = -_Params3.zz * r0.xy + (float2)1.0;
					r0.xy = r0.xy * r0.zz;
					r1.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
					r2.xyzw = _MainTex.Sample(sampler_MainTex, v2.xy).xyzw;
					r2.xyz = r1.xyz + -r2.xyz;
					r0.z = max(abs(r2.y), abs(r2.x));
					r2.x = max(abs(r2.z), r0.z);
					r3.xyzw = _MainTex.Sample(sampler_MainTex, v2.zw).xyzw;
					r3.xyz = r1.xyz + -r3.xyz;
					r0.z = max(abs(r3.y), abs(r3.x));
					r2.y = max(abs(r3.z), r0.z);
					r0.xy = asfloat((uint2)((r2.xy) >= (r0.xy)) * 0xffffffffu);
					r0.xy = asfloat(asuint(r0.xy) & 0x3f800000u);
					r0.z = dot(r0.xy, (float2)1.0);
					r0.z = asfloat((uint)((r0.z) == (0)) * 0xffffffffu);
					if (asuint(r0.z) != 0u) discard;
					r3.xyzw = _MainTex.Sample(sampler_MainTex, v3.xy).xyzw;
					r3.xyz = r1.xyz + -r3.xyz;
					r0.z = max(abs(r3.y), abs(r3.x));
					r3.x = max(abs(r3.z), r0.z);
					r4.xyzw = _MainTex.Sample(sampler_MainTex, v3.zw).xyzw;
					r4.xyz = r1.xyz + -r4.xyz;
					r0.z = max(abs(r4.y), abs(r4.x));
					r3.y = max(abs(r4.z), r0.z);
					r0.zw = max(r2.xy, r3.xy);
					r3.xyzw = _MainTex.Sample(sampler_MainTex, v4.xy).xyzw;
					r3.xyz = r1.xyz + -r3.xyz;
					r1.w = max(abs(r3.y), abs(r3.x));
					r3.x = max(abs(r3.z), r1.w);
					r4.xyzw = _MainTex.Sample(sampler_MainTex, v4.zw).xyzw;
					r1.xyz = r1.xyz + -r4.xyz;
					r1.x = max(abs(r1.y), abs(r1.x));
					r3.y = max(abs(r1.z), r1.x);
					r0.zw = max(r0.zw, r3.xy);
					r0.z = max(r0.w, r0.z);
					r1.xy = r2.xy * _Params2.yy;
					r0.zw = asfloat((uint2)((r1.xy) >= (r0.zz)) * 0xffffffffu);
					r0.zw = asfloat(asuint(r0.zw) & 0x3f800000u);
					r0.xy = r0.zw * r0.xy;
					o0.xy = r0.xy;
					o0.zw = (float2)0;
			}
			#else // 
			void frag(v2f i, out float4 o0 : SV_Target0)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					float4 v2 = 0;
					float4 v3 = 0;
					float4 v4 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xy = i.TEXCOORD0;
					v2.xyzw = i.TEXCOORD1;
					v3.xyzw = i.TEXCOORD2;
					v4.xyzw = i.TEXCOORD3;
					o0 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0;
					r0.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
					r1.xyzw = _MainTex.Sample(sampler_MainTex, v2.xy).xyzw;
					r1.xyz = r0.xyz + -r1.xyz;
					r0.w = max(abs(r1.y), abs(r1.x));
					r1.x = max(abs(r1.z), r0.w);
					r2.xyzw = _MainTex.Sample(sampler_MainTex, v2.zw).xyzw;
					r2.xyz = r0.xyz + -r2.xyz;
					r0.w = max(abs(r2.y), abs(r2.x));
					r1.y = max(abs(r2.z), r0.w);
					r1.zw = asfloat((uint2)((r1.xy) >= (_Params1.xx)) * 0xffffffffu);
					r1.zw = asfloat(asuint(r1.zw) & 0x3f800000u);
					r0.w = dot(r1.zw, (float2)1.0);
					r0.w = asfloat((uint)((r0.w) == (0)) * 0xffffffffu);
					if (asuint(r0.w) != 0u) discard;
					r2.xyzw = _MainTex.Sample(sampler_MainTex, v3.xy).xyzw;
					r2.xyz = r0.xyz + -r2.xyz;
					r0.w = max(abs(r2.y), abs(r2.x));
					r2.x = max(abs(r2.z), r0.w);
					r3.xyzw = _MainTex.Sample(sampler_MainTex, v3.zw).xyzw;
					r3.xyz = r0.xyz + -r3.xyz;
					r0.w = max(abs(r3.y), abs(r3.x));
					r2.y = max(abs(r3.z), r0.w);
					r2.xy = max(r1.xy, r2.xy);
					r3.xyzw = _MainTex.Sample(sampler_MainTex, v4.xy).xyzw;
					r3.xyz = r0.xyz + -r3.xyz;
					r0.w = max(abs(r3.y), abs(r3.x));
					r3.x = max(abs(r3.z), r0.w);
					r4.xyzw = _MainTex.Sample(sampler_MainTex, v4.zw).xyzw;
					r0.xyz = r0.xyz + -r4.xyz;
					r0.x = max(abs(r0.y), abs(r0.x));
					r3.y = max(abs(r0.z), r0.x);
					r0.xy = max(r2.xy, r3.xy);
					r0.x = max(r0.y, r0.x);
					r0.yz = r1.xy * _Params2.yy;
					r0.xy = asfloat((uint2)((r0.yz) >= (r0.xx)) * 0xffffffffu);
					r0.xy = asfloat(asuint(r0.xy) & 0x3f800000u);
					r0.xy = r0.xy * r1.zw;
					o0.xy = r0.xy;
					o0.zw = (float2)0;
			}
			#endif
			ENDCG
		}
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

			float4 _MainTex_TexelSize;
			float4 _MainTex_ST;
			float4 _Metrics;
			Texture2D _CameraDepthTexture; SamplerState sampler_CameraDepthTexture;
			float4 _Params1;

			struct appdata
			{
				float4 POSITION0 : POSITION0;
				float4 TEXCOORD0 : TEXCOORD0;
			};
			struct v2f
			{
				float4 SV_POSITION : SV_POSITION;
				float2 TEXCOORD0 : TEXCOORD0;
				float4 TEXCOORD1 : TEXCOORD1;
				float4 TEXCOORD2 : TEXCOORD2;
				float4 TEXCOORD3 : TEXCOORD3;
			};
			v2f vert(appdata i)
			{
					float4 v0 = i.POSITION0;
					float4 v1 = i.TEXCOORD0;
					float4 o0 = 0;
					float4 o1 = 0;
					float4 o2 = 0;
					float4 o3 = 0;
					float4 o4 = 0;
					float4 r0 = 0, r1 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r0.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					r1.xyzw = r0.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r1.xyzw = transpose(unity_MatrixVP)[0].xyzw * r0.xxxx + r1.xyzw;
					r1.xyzw = transpose(unity_MatrixVP)[2].xyzw * r0.zzzz + r1.xyzw;
					o0.xyzw = transpose(unity_MatrixVP)[3].xyzw * r0.wwww + r1.xyzw;
					r0.x = asfloat((uint)((_MainTex_TexelSize.y) < (0)) * 0xffffffffu);
					r0.y = -v1.y + 1.0;
					r1.xy = v1.xy * _MainTex_ST.xy + _MainTex_ST.zw;
					r1.z = (asuint(r0.x) != 0u) ? r0.y : r1.y;
					o1.xy = r1.xz;
					o2.xyzw = _Metrics.xyxy * float4(-1.0, 0, 0, -1.0) + r1.xzxz;
					o3.xyzw = _Metrics.xyxy * float4(1.0, 0, 0, 1.0) + r1.xzxz;
					o4.xyzw = _Metrics.xyxy * float4(-2.0, 0, 0, -2.0) + r1.xzxz;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xy;
					o.TEXCOORD1 = o2.xyzw;
					o.TEXCOORD2 = o3.xyzw;
					o.TEXCOORD3 = o4.xyzw;
					return o;
			}

			void frag(v2f i, out float4 o0 : SV_Target0)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					float4 v2 = 0;
					float4 v3 = 0;
					float4 v4 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xy = i.TEXCOORD0;
					v2.xyzw = i.TEXCOORD1;
					v3.xyzw = i.TEXCOORD2;
					v4.xyzw = i.TEXCOORD3;
					o0 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0;
					r0.xyzw = _CameraDepthTexture.Sample(sampler_CameraDepthTexture, v1.xy).xyzw;
					r1.xyzw = _CameraDepthTexture.Sample(sampler_CameraDepthTexture, v2.xy).xyzw;
					r2.xyzw = _CameraDepthTexture.Sample(sampler_CameraDepthTexture, v2.zw).yxzw;
					r2.x = r1.x;
					r0.xy = r0.xx + -r2.xy;
					r0.xy = asfloat((uint2)((abs(r0.xy)) >= (_Params1.yy)) * 0xffffffffu);
					r0.xy = asfloat(asuint(r0.xy) & 0x3f800000u);
					r0.z = dot(r0.xy, (float2)1.0);
					r0.z = asfloat((uint)((r0.z) == (0)) * 0xffffffffu);
					if (asuint(r0.z) != 0u) discard;
					o0.xy = r0.xy;
					o0.zw = (float2)0;
			}
			ENDCG
		}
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
			#pragma multi_compile _ USE_CORNER_DETECTION
			#pragma multi_compile _ USE_DIAG_SEARCH

			float4 _MainTex_ST;
			float4 _Metrics;
			float4 _Params1;
			Texture2D _MainTex; SamplerState sampler_MainTex;
			Texture2D _AreaTex; SamplerState sampler_AreaTex;
			Texture2D _SearchTex; SamplerState sampler_SearchTex;
			float4 _SubsampleIndices;
			float2 _Params2;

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
				float4 TEXCOORD2 : TEXCOORD2;
				float4 TEXCOORD3 : TEXCOORD3;
				float4 TEXCOORD4 : TEXCOORD4;
			};
			v2f vert(appdata i)
			{
					float4 v0 = i.POSITION0;
					float4 v1 = i.TEXCOORD0;
					float4 o0 = 0;
					float4 o1 = 0;
					float4 o2 = 0;
					float4 o3 = 0;
					float4 o4 = 0;
					float4 r0 = 0, r1 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r0.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					r1.xyzw = r0.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r1.xyzw = transpose(unity_MatrixVP)[0].xyzw * r0.xxxx + r1.xyzw;
					r1.xyzw = transpose(unity_MatrixVP)[2].xyzw * r0.zzzz + r1.xyzw;
					o0.xyzw = transpose(unity_MatrixVP)[3].xyzw * r0.wwww + r1.xyzw;
					r0.xy = v1.xy * _MainTex_ST.xy + _MainTex_ST.zw;
					o1.zw = r0.xy * _Metrics.zw;
					o1.xy = r0.xy;
					r1.xyzw = _Metrics.xxyy * float4(-0.25, 1.25, -0.125, -0.125) + r0.xxyy;
					r0.xyzw = _Metrics.xyxy * float4(-0.125, -0.25, -0.125, 1.25) + r0.xyxy;
					o2.xyzw = r1.xzyw;
					o3.xyzw = r0.xyzw;
					r1.zw = r0.yw;
					r0.xyzw = _Metrics.xxyy * _Params1.zzzz;
					o4.xyzw = r0.xyzw * float4(-2.0, 2.0, -2.0, 2.0) + r1.xyzw;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xy;
					o.TEXCOORD1 = o1.zw;
					o.TEXCOORD2 = o2.xyzw;
					o.TEXCOORD3 = o3.xyzw;
					o.TEXCOORD4 = o4.xyzw;
					return o;
			}

			#if defined(USE_CORNER_DETECTION) && defined(USE_DIAG_SEARCH)
			void frag(v2f i, out float4 o0 : SV_Target0)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					float4 v2 = 0;
					float4 v3 = 0;
					float4 v4 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xy = i.TEXCOORD0;
					v1.zw = i.TEXCOORD1;
					v2.xyzw = i.TEXCOORD2;
					v3.xyzw = i.TEXCOORD3;
					v4.xyzw = i.TEXCOORD4;
					o0 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0;
					r0.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
					r0.y = asfloat((uint)((0) < (r0.y)) * 0xffffffffu);
					if (asuint(r0.y) != 0u)
					{
						r0.y = asfloat((uint)((0) < (r0.x)) * 0xffffffffu);
						if (asuint(r0.y) != 0u)
						{
							r0.y = _Params1.w + -1.0;
							r1.xy = _Metrics.xy * float2(-1.0, 1.0);
							r1.z = 1.0;
							r2.xy = v1.xy;
							r3.x = 0;
							r2.z = -1.0;
							r4.x = 1.0;
							while (true)
							{
								r0.z = asfloat((uint)((r2.z) < (r0.y)) * 0xffffffffu);
								r0.w = asfloat((uint)((0.9) < (r4.x)) * 0xffffffffu);
								r0.z = asfloat(asuint(r0.w) & asuint(r0.z));
								if (asuint(r0.z) == 0u) break;
								r2.xyz = r1.xyz + r2.xyz;
								r3.xyzw = _MainTex.SampleLevel(sampler_MainTex, r2.xy, 0).yxzw;
								r4.x = dot(r3.yx, (float2)0.5);
							}
							r0.y = asfloat((uint)((0.9) < (r3.x)) * 0xffffffffu);
							r0.y = asfloat(asuint(r0.y) & 0x3f800000u);
							r1.x = r0.y + r2.z;
						}
						else
						{
							r1.x = 0;
							r4.x = 0;
						}
						r0.y = _Params1.w + -1.0;
						r2.yz = _Metrics.xy * float2(1.0, -1.0);
						r2.w = 1.0;
						r3.yz = v1.xy;
						r3.xw = float2(-1.0, 1.0);
						while (true)
						{
							r0.z = asfloat((uint)((r3.x) < (r0.y)) * 0xffffffffu);
							r0.w = asfloat((uint)((0.9) < (r3.w)) * 0xffffffffu);
							r0.z = asfloat(asuint(r0.w) & asuint(r0.z));
							if (asuint(r0.z) == 0u) break;
							r3.xyz = r2.wyz + r3.xyz;
							r5.xyzw = _MainTex.SampleLevel(sampler_MainTex, r3.yz, 0).xyzw;
							r3.w = dot(r5.xy, (float2)0.5);
						}
						r4.y = r3.w;
						r0.z = r1.x + r3.x;
						r0.z = asfloat((uint)((2.0) < (r0.z)) * 0xffffffffu);
						if (asuint(r0.z) != 0u)
						{
							r1.y = -r1.x + 0.25;
							r1.zw = r3.xx * float2(1.0, -1.0) + float2(0, -0.25);
							r2.xyzw = r1.yxzw * _Metrics.xyxy + v1.xyxy;
							r2.xyzw = _Metrics.xyxy * float4(-1.0, 0, 1.0, 0) + r2.xyzw;
							r3.xyzw = _MainTex.SampleLevel(sampler_MainTex, r2.xy, 0).xyzw;
							r2.xyzw = _MainTex.SampleLevel(sampler_MainTex, r2.zw, 0).xyzw;
							r3.z = r2.x;
							r0.zw = r3.zx * (float2)5.0 + (float2)-3.75;
							r0.zw = abs(r0.zw) * r3.zx;
							r0.zw = round(r0.zw);
							r1.y = round(r3.y);
							r1.w = round(r2.y);
							r0.zw = r1.wy * (float2)2.0 + r0.zw;
							r1.yw = asfloat((uint2)((r4.yx) >= ((float2)0.9)) * 0xffffffffu);
							r0.zw = (asuint(r1.yw) != 0u) ? (float2)0 : r0.zw;
							r0.zw = r0.zw * (float2)2e+01 + r1.zx;
							r1.xy = r0.zw * float2(0.0017857143, 0.00625) + float2(0.00089285715, 0.503125);
							r1.z = _SubsampleIndices.z * 0.14285715 + r1.x;
							r1.xyzw = _AreaTex.SampleLevel(sampler_AreaTex, r1.yz, 0).xyzw;
						}
						else
						{
							r1.xy = (float2)0;
						}
						r0.z = _Metrics.x * 0.25 + v1.x;
						r2.xy = -_Metrics.xy;
						r2.z = 1.0;
						r3.y = r0.z;
						r3.z = v1.y;
						r3.xw = float2(1.0, -1.0);
						while (true)
						{
							r0.w = asfloat((uint)((r3.w) < (r0.y)) * 0xffffffffu);
							r1.z = asfloat((uint)((0.9) < (r3.x)) * 0xffffffffu);
							r0.w = asfloat(asuint(r0.w) & asuint(r1.z));
							if (asuint(r0.w) == 0u) break;
							r3.yzw = r2.xyz + r3.yzw;
							r4.xyzw = _MainTex.SampleLevel(sampler_MainTex, r3.yz, 0).xyzw;
							r0.w = r4.x * 5.0 + -3.75;
							r0.w = abs(r0.w) * r4.x;
							r5.x = round(r0.w);
							r5.y = round(r4.y);
							r3.x = dot(r5.xy, (float2)0.5);
						}
						r2.x = r3.w;
						r1.zw = _Metrics.xy * float2(1.0, 0) + v1.xy;
						r4.xyzw = _MainTex.SampleLevel(sampler_MainTex, r1.zw, 0).xyzw;
						r0.w = asfloat((uint)((0) < (r4.x)) * 0xffffffffu);
						if (asuint(r0.w) != 0u)
						{
							r4.xy = _Metrics.xy;
							r4.z = 1.0;
							r5.x = r0.z;
							r5.y = v1.y;
							r1.z = 0;
							r5.z = -1.0;
							r3.y = 1.0;
							while (true)
							{
								r0.w = asfloat((uint)((r5.z) < (r0.y)) * 0xffffffffu);
								r2.w = asfloat((uint)((0.9) < (r3.y)) * 0xffffffffu);
								r0.w = asfloat(asuint(r0.w) & asuint(r2.w));
								if (asuint(r0.w) == 0u) break;
								r5.xyz = r4.xyz + r5.xyz;
								r6.xyzw = _MainTex.SampleLevel(sampler_MainTex, r5.xy, 0).xyzw;
								r0.w = r6.x * 5.0 + -3.75;
								r0.w = abs(r0.w) * r6.x;
								r1.w = round(r0.w);
								r1.z = round(r6.y);
								r3.y = dot(r1.wz, (float2)0.5);
							}
							r0.y = asfloat((uint)((0.9) < (r1.z)) * 0xffffffffu);
							r0.y = asfloat(asuint(r0.y) & 0x3f800000u);
							r2.z = r0.y + r5.z;
						}
						else
						{
							r2.z = 0;
							r3.y = 0;
						}
						r0.y = r2.z + r2.x;
						r0.y = asfloat((uint)((2.0) < (r0.y)) * 0xffffffffu);
						if (asuint(r0.y) != 0u)
						{
							r2.y = -r2.x;
							r4.xyzw = r2.yyzz * _Metrics.xyxy + v1.xyxy;
							r5.xyzw = _Metrics.xyxy * float4(-1.0, 0, 0, -1.0) + r4.xyxy;
							r6.xyzw = _MainTex.SampleLevel(sampler_MainTex, r5.xy, 0).xyzw;
							r5.xyzw = _MainTex.SampleLevel(sampler_MainTex, r5.zw, 0).yzwx;
							r0.yz = _Metrics.xy * float2(1.0, 0) + r4.zw;
							r4.xyzw = _MainTex.SampleLevel(sampler_MainTex, r0.yz, 0).xyzw;
							r5.y = r6.y;
							r5.xz = r4.yx;
							r0.yz = r5.xy * (float2)2.0 + r5.zw;
							r1.zw = asfloat((uint2)((r3.yx) >= ((float2)0.9)) * 0xffffffffu);
							r0.yz = (asuint(r1.zw) != 0u) ? (float2)0 : r0.yz;
							r0.yz = r0.yz * (float2)2e+01 + r2.zx;
							r2.xy = r0.yz * float2(0.0017857143, 0.00625) + float2(0.00089285715, 0.503125);
							r2.z = _SubsampleIndices.w * 0.14285715 + r2.x;
							r2.xyzw = _AreaTex.SampleLevel(sampler_AreaTex, r2.yz, 0).xyzw;
							r1.xy = r1.xy + r2.yx;
						}
						r0.y = asfloat((uint)((-r1.y) == (r1.x)) * 0xffffffffu);
						if (asuint(r0.y) != 0u)
						{
							r2.xy = v2.xy;
							r2.z = 1.0;
							r3.x = 0;
							while (true)
							{
								r0.y = asfloat((uint)((v4.x) < (r2.x)) * 0xffffffffu);
								r0.z = asfloat((uint)((0.8281) < (r2.z)) * 0xffffffffu);
								r0.y = asfloat(asuint(r0.z) & asuint(r0.y));
								r0.z = asfloat((uint)((r3.x) == (0)) * 0xffffffffu);
								r0.y = asfloat(asuint(r0.z) & asuint(r0.y));
								if (asuint(r0.y) == 0u) break;
								r3.xyzw = _MainTex.SampleLevel(sampler_MainTex, r2.xy, 0).xyzw;
								r2.xy = _Metrics.xy * float2(-2.0, asfloat(0x80000000u)) + r2.xy;
								r2.z = r3.y;
							}
							r3.yz = r2.xz;
							r0.yz = r3.xz * float2(0.5, -2.0) + float2(0.0078125, 2.03125);
							r2.xyzw = _SearchTex.SampleLevel(sampler_SearchTex, r0.yz, 0).xyzw;
							r0.y = r2.w * -2.007874 + 3.25;
							r2.x = _Metrics.x * r0.y + r3.y;
							r2.y = v3.y;
							r3.xyzw = _MainTex.SampleLevel(sampler_MainTex, r2.xy, 0).xyzw;
							r4.xy = v2.zw;
							r4.z = 1.0;
							r5.x = 0;
							while (true)
							{
								r0.y = asfloat((uint)((r4.x) < (v4.y)) * 0xffffffffu);
								r0.z = asfloat((uint)((0.8281) < (r4.z)) * 0xffffffffu);
								r0.y = asfloat(asuint(r0.z) & asuint(r0.y));
								r0.z = asfloat((uint)((r5.x) == (0)) * 0xffffffffu);
								r0.y = asfloat(asuint(r0.z) & asuint(r0.y));
								if (asuint(r0.y) == 0u) break;
								r5.xyzw = _MainTex.SampleLevel(sampler_MainTex, r4.xy, 0).xyzw;
								r4.xy = _Metrics.xy * float2(2.0, 0) + r4.xy;
								r4.z = r5.y;
							}
							r5.yz = r4.xz;
							r0.yz = r5.xz * float2(0.5, -2.0) + float2(0.5234375, 2.03125);
							r4.xyzw = _SearchTex.SampleLevel(sampler_SearchTex, r0.yz, 0).xyzw;
							r0.y = r4.w * -2.007874 + 3.25;
							r2.z = -_Metrics.x * r0.y + r5.y;
							r0.yz = _Metrics.zz * r2.zx + -v1.zz;
							r0.yz = round(r0.yz);
							r1.zw = sqrt(abs(r0.zy));
							r3.yz = _Metrics.xy * float2(1.0, 0) + r2.zy;
							r4.xyzw = _MainTex.SampleLevel(sampler_MainTex, r3.yz, 0).yxzw;
							r4.x = r3.x;
							r3.xy = r4.xy * (float2)4.0;
							r3.xy = round(r3.xy);
							r1.zw = r3.xy * (float2)16.0 + r1.zw;
							r3.xy = r1.zw * float2(0.00625, 0.0017857143) + float2(0.003125, 0.00089285715);
							r3.z = _SubsampleIndices.y * 0.14285715 + r3.y;
							r3.xyzw = _AreaTex.SampleLevel(sampler_AreaTex, r3.xz, 0).xyzw;
							r0.yz = asfloat((uint2)((abs(r0.yz)) >= (abs(r0.zy))) * 0xffffffffu);
							r0.yz = asfloat(asuint(r0.yz) & 0x3f800000u);
							r0.w = -_Params2.x * 0.01 + 1.0;
							r1.zw = r0.yz * r0.ww;
							r0.y = r0.z + r0.y;
							r0.yz = r1.zw / r0.yy;
							r2.w = v1.y;
							r1.zw = _Metrics.xy * float2(0, 1.0) + r2.xw;
							r4.xyzw = _MainTex.SampleLevel(sampler_MainTex, r1.zw, 0).xyzw;
							r0.w = -r0.y * r4.x + 1.0;
							r1.zw = r2.zw + _Metrics.xy;
							r4.xyzw = _MainTex.SampleLevel(sampler_MainTex, r1.zw, 0).xyzw;
							r4.x = saturate(-r0.z * r4.x + r0.w);
							r2.xyzw = _Metrics.xyxy * float4(0, -2.0, 1.0, -2.0) + r2.xwzw;
							r5.xyzw = _MainTex.SampleLevel(sampler_MainTex, r2.xy, 0).xyzw;
							r0.y = -r0.y * r5.x + 1.0;
							r2.xyzw = _MainTex.SampleLevel(sampler_MainTex, r2.zw, 0).xyzw;
							r4.y = saturate(-r0.z * r2.x + r0.y);
							o0.xy = r3.xy * r4.xy;
						}
						else
						{
							o0.xy = r1.xy;
							r0.x = 0;
						}
					}
					else
					{
						o0.xy = (float2)0;
					}
					r0.x = asfloat((uint)((0) < (r0.x)) * 0xffffffffu);
					if (asuint(r0.x) != 0u)
					{
						r0.xy = v3.xy;
						r0.z = 1.0;
						r1.x = 0;
						while (true)
						{
							r0.w = asfloat((uint)((v4.z) < (r0.y)) * 0xffffffffu);
							r2.x = asfloat((uint)((0.8281) < (r0.z)) * 0xffffffffu);
							r0.w = asfloat(asuint(r0.w) & asuint(r2.x));
							r2.x = asfloat((uint)((r1.x) == (0)) * 0xffffffffu);
							r0.w = asfloat(asuint(r0.w) & asuint(r2.x));
							if (asuint(r0.w) == 0u) break;
							r1.xyzw = _MainTex.SampleLevel(sampler_MainTex, r0.xy, 0).yxzw;
							r0.xy = _Metrics.xy * float2(asfloat(0x80000000u), -2.0) + r0.xy;
							r0.z = r1.y;
						}
						r1.yz = r0.yz;
						r0.xy = r1.xz * float2(0.5, -2.0) + float2(0.0078125, 2.03125);
						r0.xyzw = _SearchTex.SampleLevel(sampler_SearchTex, r0.xy, 0).xyzw;
						r0.x = r0.w * -2.007874 + 3.25;
						r0.x = _Metrics.y * r0.x + r1.y;
						r0.y = v2.x;
						r1.xyzw = _MainTex.SampleLevel(sampler_MainTex, r0.yx, 0).xyzw;
						r2.xy = v3.zw;
						r2.z = 1.0;
						r3.x = 0;
						while (true)
						{
							r1.x = asfloat((uint)((r2.y) < (v4.w)) * 0xffffffffu);
							r1.z = asfloat((uint)((0.8281) < (r2.z)) * 0xffffffffu);
							r1.x = asfloat(asuint(r1.z) & asuint(r1.x));
							r1.z = asfloat((uint)((r3.x) == (0)) * 0xffffffffu);
							r1.x = asfloat(asuint(r1.z) & asuint(r1.x));
							if (asuint(r1.x) == 0u) break;
							r3.xyzw = _MainTex.SampleLevel(sampler_MainTex, r2.xy, 0).yxzw;
							r2.xy = _Metrics.xy * float2(0, 2.0) + r2.xy;
							r2.z = r3.y;
						}
						r3.yz = r2.yz;
						r1.xz = r3.xz * float2(0.5, -2.0) + float2(0.5234375, 2.03125);
						r2.xyzw = _SearchTex.SampleLevel(sampler_SearchTex, r1.xz, 0).xyzw;
						r1.x = r2.w * -2.007874 + 3.25;
						r0.z = -_Metrics.y * r1.x + r3.y;
						r1.xz = _Metrics.ww * r0.zx + -v1.ww;
						r1.xz = round(r1.xz);
						r2.xy = sqrt(abs(r1.zx));
						r2.zw = _Metrics.xy * float2(0, 1.0) + r0.yz;
						r3.xyzw = _MainTex.SampleLevel(sampler_MainTex, r2.zw, 0).xyzw;
						r3.x = r1.y;
						r1.yw = r3.xy * (float2)4.0;
						r1.yw = round(r1.yw);
						r1.yw = r1.yw * (float2)16.0 + r2.xy;
						r2.xy = r1.yw * float2(0.00625, 0.0017857143) + float2(0.003125, 0.00089285715);
						r2.z = _SubsampleIndices.x * 0.14285715 + r2.y;
						r2.xyzw = _AreaTex.SampleLevel(sampler_AreaTex, r2.xz, 0).xyzw;
						r1.xy = asfloat((uint2)((abs(r1.xz)) >= (abs(r1.zx))) * 0xffffffffu);
						r1.xy = asfloat(asuint(r1.xy) & 0x3f800000u);
						r0.y = -_Params2.x * 0.01 + 1.0;
						r1.zw = r1.xy * r0.yy;
						r0.y = r1.y + r1.x;
						r1.xy = r1.zw / r0.yy;
						r0.w = v1.x;
						r1.zw = _Metrics.xy * float2(1.0, 0) + r0.wx;
						r3.xyzw = _MainTex.SampleLevel(sampler_MainTex, r1.zw, 0).xyzw;
						r0.y = -r1.x * r3.y + 1.0;
						r1.zw = r0.wz + _Metrics.xy;
						r3.xyzw = _MainTex.SampleLevel(sampler_MainTex, r1.zw, 0).xyzw;
						r1.z = saturate(-r1.y * r3.y + r0.y);
						r0.xyzw = _Metrics.xyxy * float4(-2.0, 0, -2.0, 1.0) + r0.wxwz;
						r3.xyzw = _MainTex.SampleLevel(sampler_MainTex, r0.xy, 0).xyzw;
						r0.x = -r1.x * r3.y + 1.0;
						r3.xyzw = _MainTex.SampleLevel(sampler_MainTex, r0.zw, 0).xyzw;
						r1.w = saturate(-r1.y * r3.y + r0.x);
						o0.zw = r1.zw * r2.xy;
					}
					else
					{
						o0.zw = (float2)0;
					}
			}
			#elif defined(USE_CORNER_DETECTION)
			void frag(v2f i, out float4 o0 : SV_Target0)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					float4 v2 = 0;
					float4 v3 = 0;
					float4 v4 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xy = i.TEXCOORD0;
					v1.zw = i.TEXCOORD1;
					v2.xyzw = i.TEXCOORD2;
					v3.xyzw = i.TEXCOORD3;
					v4.xyzw = i.TEXCOORD4;
					o0 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0;
					r0.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
					r0.xy = asfloat((uint2)(((float2)0) < (r0.yx)) * 0xffffffffu);
					if (asuint(r0.x) != 0u)
					{
						r1.xy = v2.xy;
						r1.z = 1.0;
						r2.x = 0;
						while (true)
						{
							r0.x = asfloat((uint)((v4.x) < (r1.x)) * 0xffffffffu);
							r0.z = asfloat((uint)((0.8281) < (r1.z)) * 0xffffffffu);
							r0.x = asfloat(asuint(r0.z) & asuint(r0.x));
							r0.z = asfloat((uint)((r2.x) == (0)) * 0xffffffffu);
							r0.x = asfloat(asuint(r0.z) & asuint(r0.x));
							if (asuint(r0.x) == 0u) break;
							r2.xyzw = _MainTex.SampleLevel(sampler_MainTex, r1.xy, 0).xyzw;
							r1.xy = _Metrics.xy * float2(-2.0, asfloat(0x80000000u)) + r1.xy;
							r1.z = r2.y;
						}
						r2.yz = r1.xz;
						r0.xz = r2.xz * float2(0.5, -2.0) + float2(0.0078125, 2.03125);
						r1.xyzw = _SearchTex.SampleLevel(sampler_SearchTex, r0.xz, 0).xyzw;
						r0.x = r1.w * -2.007874 + 3.25;
						r1.x = _Metrics.x * r0.x + r2.y;
						r1.y = v3.y;
						r2.xyzw = _MainTex.SampleLevel(sampler_MainTex, r1.xy, 0).xyzw;
						r3.xy = v2.zw;
						r3.z = 1.0;
						r4.x = 0;
						while (true)
						{
							r0.x = asfloat((uint)((r3.x) < (v4.y)) * 0xffffffffu);
							r0.z = asfloat((uint)((0.8281) < (r3.z)) * 0xffffffffu);
							r0.x = asfloat(asuint(r0.z) & asuint(r0.x));
							r0.z = asfloat((uint)((r4.x) == (0)) * 0xffffffffu);
							r0.x = asfloat(asuint(r0.z) & asuint(r0.x));
							if (asuint(r0.x) == 0u) break;
							r4.xyzw = _MainTex.SampleLevel(sampler_MainTex, r3.xy, 0).xyzw;
							r3.xy = _Metrics.xy * float2(2.0, 0) + r3.xy;
							r3.z = r4.y;
						}
						r4.yz = r3.xz;
						r0.xz = r4.xz * float2(0.5, -2.0) + float2(0.5234375, 2.03125);
						r3.xyzw = _SearchTex.SampleLevel(sampler_SearchTex, r0.xz, 0).xyzw;
						r0.x = r3.w * -2.007874 + 3.25;
						r1.z = -_Metrics.x * r0.x + r4.y;
						r0.xz = _Metrics.zz * r1.zx + -v1.zz;
						r0.xz = round(r0.xz);
						r2.yz = sqrt(abs(r0.zx));
						r3.xy = _Metrics.xy * float2(1.0, 0) + r1.zy;
						r3.xyzw = _MainTex.SampleLevel(sampler_MainTex, r3.xy, 0).yxzw;
						r3.x = r2.x;
						r2.xw = r3.xy * (float2)4.0;
						r2.xw = round(r2.xw);
						r2.xy = r2.xw * (float2)16.0 + r2.yz;
						r2.xy = r2.xy * float2(0.00625, 0.0017857143) + float2(0.003125, 0.00089285715);
						r2.z = _SubsampleIndices.y * 0.14285715 + r2.y;
						r2.xyzw = _AreaTex.SampleLevel(sampler_AreaTex, r2.xz, 0).xyzw;
						r0.xz = asfloat((uint2)((abs(r0.xz)) >= (abs(r0.zx))) * 0xffffffffu);
						r0.xz = asfloat(asuint(r0.xz) & 0x3f800000u);
						r0.w = -_Params2.x * 0.01 + 1.0;
						r2.zw = r0.xz * r0.ww;
						r0.x = r0.z + r0.x;
						r0.xz = r2.zw / r0.xx;
						r1.w = v1.y;
						r2.zw = _Metrics.xy * float2(0, 1.0) + r1.xw;
						r3.xyzw = _MainTex.SampleLevel(sampler_MainTex, r2.zw, 0).xyzw;
						r0.w = -r0.x * r3.x + 1.0;
						r2.zw = r1.zw + _Metrics.xy;
						r3.xyzw = _MainTex.SampleLevel(sampler_MainTex, r2.zw, 0).xyzw;
						r3.x = saturate(-r0.z * r3.x + r0.w);
						r1.xyzw = _Metrics.xyxy * float4(0, -2.0, 1.0, -2.0) + r1.xwzw;
						r4.xyzw = _MainTex.SampleLevel(sampler_MainTex, r1.xy, 0).xyzw;
						r0.x = -r0.x * r4.x + 1.0;
						r1.xyzw = _MainTex.SampleLevel(sampler_MainTex, r1.zw, 0).xyzw;
						r3.y = saturate(-r0.z * r1.x + r0.x);
						o0.xy = r2.xy * r3.xy;
					}
					else
					{
						o0.xy = (float2)0;
					}
					if (asuint(r0.y) != 0u)
					{
						r0.xy = v3.xy;
						r0.z = 1.0;
						r1.x = 0;
						while (true)
						{
							r0.w = asfloat((uint)((v4.z) < (r0.y)) * 0xffffffffu);
							r2.x = asfloat((uint)((0.8281) < (r0.z)) * 0xffffffffu);
							r0.w = asfloat(asuint(r0.w) & asuint(r2.x));
							r2.x = asfloat((uint)((r1.x) == (0)) * 0xffffffffu);
							r0.w = asfloat(asuint(r0.w) & asuint(r2.x));
							if (asuint(r0.w) == 0u) break;
							r1.xyzw = _MainTex.SampleLevel(sampler_MainTex, r0.xy, 0).yxzw;
							r0.xy = _Metrics.xy * float2(asfloat(0x80000000u), -2.0) + r0.xy;
							r0.z = r1.y;
						}
						r1.yz = r0.yz;
						r0.xy = r1.xz * float2(0.5, -2.0) + float2(0.0078125, 2.03125);
						r0.xyzw = _SearchTex.SampleLevel(sampler_SearchTex, r0.xy, 0).xyzw;
						r0.x = r0.w * -2.007874 + 3.25;
						r0.x = _Metrics.y * r0.x + r1.y;
						r0.y = v2.x;
						r1.xyzw = _MainTex.SampleLevel(sampler_MainTex, r0.yx, 0).xyzw;
						r2.xy = v3.zw;
						r2.z = 1.0;
						r3.x = 0;
						while (true)
						{
							r1.x = asfloat((uint)((r2.y) < (v4.w)) * 0xffffffffu);
							r1.z = asfloat((uint)((0.8281) < (r2.z)) * 0xffffffffu);
							r1.x = asfloat(asuint(r1.z) & asuint(r1.x));
							r1.z = asfloat((uint)((r3.x) == (0)) * 0xffffffffu);
							r1.x = asfloat(asuint(r1.z) & asuint(r1.x));
							if (asuint(r1.x) == 0u) break;
							r3.xyzw = _MainTex.SampleLevel(sampler_MainTex, r2.xy, 0).yxzw;
							r2.xy = _Metrics.xy * float2(0, 2.0) + r2.xy;
							r2.z = r3.y;
						}
						r3.yz = r2.yz;
						r1.xz = r3.xz * float2(0.5, -2.0) + float2(0.5234375, 2.03125);
						r2.xyzw = _SearchTex.SampleLevel(sampler_SearchTex, r1.xz, 0).xyzw;
						r1.x = r2.w * -2.007874 + 3.25;
						r0.z = -_Metrics.y * r1.x + r3.y;
						r1.xz = _Metrics.ww * r0.zx + -v1.ww;
						r1.xz = round(r1.xz);
						r2.xy = sqrt(abs(r1.zx));
						r2.zw = _Metrics.xy * float2(0, 1.0) + r0.yz;
						r3.xyzw = _MainTex.SampleLevel(sampler_MainTex, r2.zw, 0).xyzw;
						r3.x = r1.y;
						r1.yw = r3.xy * (float2)4.0;
						r1.yw = round(r1.yw);
						r1.yw = r1.yw * (float2)16.0 + r2.xy;
						r2.xy = r1.yw * float2(0.00625, 0.0017857143) + float2(0.003125, 0.00089285715);
						r2.z = _SubsampleIndices.x * 0.14285715 + r2.y;
						r2.xyzw = _AreaTex.SampleLevel(sampler_AreaTex, r2.xz, 0).xyzw;
						r1.xy = asfloat((uint2)((abs(r1.xz)) >= (abs(r1.zx))) * 0xffffffffu);
						r1.xy = asfloat(asuint(r1.xy) & 0x3f800000u);
						r0.y = -_Params2.x * 0.01 + 1.0;
						r1.zw = r1.xy * r0.yy;
						r0.y = r1.y + r1.x;
						r1.xy = r1.zw / r0.yy;
						r0.w = v1.x;
						r1.zw = _Metrics.xy * float2(1.0, 0) + r0.wx;
						r3.xyzw = _MainTex.SampleLevel(sampler_MainTex, r1.zw, 0).xyzw;
						r0.y = -r1.x * r3.y + 1.0;
						r1.zw = r0.wz + _Metrics.xy;
						r3.xyzw = _MainTex.SampleLevel(sampler_MainTex, r1.zw, 0).xyzw;
						r1.z = saturate(-r1.y * r3.y + r0.y);
						r0.xyzw = _Metrics.xyxy * float4(-2.0, 0, -2.0, 1.0) + r0.wxwz;
						r3.xyzw = _MainTex.SampleLevel(sampler_MainTex, r0.xy, 0).xyzw;
						r0.x = -r1.x * r3.y + 1.0;
						r3.xyzw = _MainTex.SampleLevel(sampler_MainTex, r0.zw, 0).xyzw;
						r1.w = saturate(-r1.y * r3.y + r0.x);
						o0.zw = r1.zw * r2.xy;
					}
					else
					{
						o0.zw = (float2)0;
					}
			}
			#elif defined(USE_DIAG_SEARCH)
			void frag(v2f i, out float4 o0 : SV_Target0)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					float4 v2 = 0;
					float4 v3 = 0;
					float4 v4 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xy = i.TEXCOORD0;
					v1.zw = i.TEXCOORD1;
					v2.xyzw = i.TEXCOORD2;
					v3.xyzw = i.TEXCOORD3;
					v4.xyzw = i.TEXCOORD4;
					o0 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0;
					r0.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
					r0.y = asfloat((uint)((0) < (r0.y)) * 0xffffffffu);
					if (asuint(r0.y) != 0u)
					{
						r0.y = asfloat((uint)((0) < (r0.x)) * 0xffffffffu);
						if (asuint(r0.y) != 0u)
						{
							r0.y = _Params1.w + -1.0;
							r1.xy = _Metrics.xy * float2(-1.0, 1.0);
							r1.z = 1.0;
							r2.xy = v1.xy;
							r3.x = 0;
							r2.z = -1.0;
							r4.x = 1.0;
							while (true)
							{
								r0.z = asfloat((uint)((r2.z) < (r0.y)) * 0xffffffffu);
								r0.w = asfloat((uint)((0.9) < (r4.x)) * 0xffffffffu);
								r0.z = asfloat(asuint(r0.w) & asuint(r0.z));
								if (asuint(r0.z) == 0u) break;
								r2.xyz = r1.xyz + r2.xyz;
								r3.xyzw = _MainTex.SampleLevel(sampler_MainTex, r2.xy, 0).yxzw;
								r4.x = dot(r3.yx, (float2)0.5);
							}
							r0.y = asfloat((uint)((0.9) < (r3.x)) * 0xffffffffu);
							r0.y = asfloat(asuint(r0.y) & 0x3f800000u);
							r1.x = r0.y + r2.z;
						}
						else
						{
							r1.x = 0;
							r4.x = 0;
						}
						r0.y = _Params1.w + -1.0;
						r2.yz = _Metrics.xy * float2(1.0, -1.0);
						r2.w = 1.0;
						r3.yz = v1.xy;
						r3.xw = float2(-1.0, 1.0);
						while (true)
						{
							r0.z = asfloat((uint)((r3.x) < (r0.y)) * 0xffffffffu);
							r0.w = asfloat((uint)((0.9) < (r3.w)) * 0xffffffffu);
							r0.z = asfloat(asuint(r0.w) & asuint(r0.z));
							if (asuint(r0.z) == 0u) break;
							r3.xyz = r2.wyz + r3.xyz;
							r5.xyzw = _MainTex.SampleLevel(sampler_MainTex, r3.yz, 0).xyzw;
							r3.w = dot(r5.xy, (float2)0.5);
						}
						r4.y = r3.w;
						r0.z = r1.x + r3.x;
						r0.z = asfloat((uint)((2.0) < (r0.z)) * 0xffffffffu);
						if (asuint(r0.z) != 0u)
						{
							r1.y = -r1.x + 0.25;
							r1.zw = r3.xx * float2(1.0, -1.0) + float2(0, -0.25);
							r2.xyzw = r1.yxzw * _Metrics.xyxy + v1.xyxy;
							r2.xyzw = _Metrics.xyxy * float4(-1.0, 0, 1.0, 0) + r2.xyzw;
							r3.xyzw = _MainTex.SampleLevel(sampler_MainTex, r2.xy, 0).xyzw;
							r2.xyzw = _MainTex.SampleLevel(sampler_MainTex, r2.zw, 0).xyzw;
							r3.z = r2.x;
							r0.zw = r3.zx * (float2)5.0 + (float2)-3.75;
							r0.zw = abs(r0.zw) * r3.zx;
							r0.zw = round(r0.zw);
							r1.y = round(r3.y);
							r1.w = round(r2.y);
							r0.zw = r1.wy * (float2)2.0 + r0.zw;
							r1.yw = asfloat((uint2)((r4.yx) >= ((float2)0.9)) * 0xffffffffu);
							r0.zw = (asuint(r1.yw) != 0u) ? (float2)0 : r0.zw;
							r0.zw = r0.zw * (float2)2e+01 + r1.zx;
							r1.xy = r0.zw * float2(0.0017857143, 0.00625) + float2(0.00089285715, 0.503125);
							r1.z = _SubsampleIndices.z * 0.14285715 + r1.x;
							r1.xyzw = _AreaTex.SampleLevel(sampler_AreaTex, r1.yz, 0).xyzw;
						}
						else
						{
							r1.xy = (float2)0;
						}
						r0.z = _Metrics.x * 0.25 + v1.x;
						r2.xy = -_Metrics.xy;
						r2.z = 1.0;
						r3.y = r0.z;
						r3.z = v1.y;
						r3.xw = float2(1.0, -1.0);
						while (true)
						{
							r0.w = asfloat((uint)((r3.w) < (r0.y)) * 0xffffffffu);
							r1.z = asfloat((uint)((0.9) < (r3.x)) * 0xffffffffu);
							r0.w = asfloat(asuint(r0.w) & asuint(r1.z));
							if (asuint(r0.w) == 0u) break;
							r3.yzw = r2.xyz + r3.yzw;
							r4.xyzw = _MainTex.SampleLevel(sampler_MainTex, r3.yz, 0).xyzw;
							r0.w = r4.x * 5.0 + -3.75;
							r0.w = abs(r0.w) * r4.x;
							r5.x = round(r0.w);
							r5.y = round(r4.y);
							r3.x = dot(r5.xy, (float2)0.5);
						}
						r2.x = r3.w;
						r1.zw = _Metrics.xy * float2(1.0, 0) + v1.xy;
						r4.xyzw = _MainTex.SampleLevel(sampler_MainTex, r1.zw, 0).xyzw;
						r0.w = asfloat((uint)((0) < (r4.x)) * 0xffffffffu);
						if (asuint(r0.w) != 0u)
						{
							r4.xy = _Metrics.xy;
							r4.z = 1.0;
							r5.x = r0.z;
							r5.y = v1.y;
							r1.z = 0;
							r5.z = -1.0;
							r3.y = 1.0;
							while (true)
							{
								r0.w = asfloat((uint)((r5.z) < (r0.y)) * 0xffffffffu);
								r2.w = asfloat((uint)((0.9) < (r3.y)) * 0xffffffffu);
								r0.w = asfloat(asuint(r0.w) & asuint(r2.w));
								if (asuint(r0.w) == 0u) break;
								r5.xyz = r4.xyz + r5.xyz;
								r6.xyzw = _MainTex.SampleLevel(sampler_MainTex, r5.xy, 0).xyzw;
								r0.w = r6.x * 5.0 + -3.75;
								r0.w = abs(r0.w) * r6.x;
								r1.w = round(r0.w);
								r1.z = round(r6.y);
								r3.y = dot(r1.wz, (float2)0.5);
							}
							r0.y = asfloat((uint)((0.9) < (r1.z)) * 0xffffffffu);
							r0.y = asfloat(asuint(r0.y) & 0x3f800000u);
							r2.z = r0.y + r5.z;
						}
						else
						{
							r2.z = 0;
							r3.y = 0;
						}
						r0.y = r2.z + r2.x;
						r0.y = asfloat((uint)((2.0) < (r0.y)) * 0xffffffffu);
						if (asuint(r0.y) != 0u)
						{
							r2.y = -r2.x;
							r4.xyzw = r2.yyzz * _Metrics.xyxy + v1.xyxy;
							r5.xyzw = _Metrics.xyxy * float4(-1.0, 0, 0, -1.0) + r4.xyxy;
							r6.xyzw = _MainTex.SampleLevel(sampler_MainTex, r5.xy, 0).xyzw;
							r5.xyzw = _MainTex.SampleLevel(sampler_MainTex, r5.zw, 0).yzwx;
							r0.yz = _Metrics.xy * float2(1.0, 0) + r4.zw;
							r4.xyzw = _MainTex.SampleLevel(sampler_MainTex, r0.yz, 0).xyzw;
							r5.y = r6.y;
							r5.xz = r4.yx;
							r0.yz = r5.xy * (float2)2.0 + r5.zw;
							r1.zw = asfloat((uint2)((r3.yx) >= ((float2)0.9)) * 0xffffffffu);
							r0.yz = (asuint(r1.zw) != 0u) ? (float2)0 : r0.yz;
							r0.yz = r0.yz * (float2)2e+01 + r2.zx;
							r2.xy = r0.yz * float2(0.0017857143, 0.00625) + float2(0.00089285715, 0.503125);
							r2.z = _SubsampleIndices.w * 0.14285715 + r2.x;
							r2.xyzw = _AreaTex.SampleLevel(sampler_AreaTex, r2.yz, 0).xyzw;
							r1.xy = r1.xy + r2.yx;
						}
						r0.y = asfloat((uint)((-r1.y) == (r1.x)) * 0xffffffffu);
						if (asuint(r0.y) != 0u)
						{
							r2.xy = v2.xy;
							r2.z = 1.0;
							r3.x = 0;
							while (true)
							{
								r0.y = asfloat((uint)((v4.x) < (r2.x)) * 0xffffffffu);
								r0.z = asfloat((uint)((0.8281) < (r2.z)) * 0xffffffffu);
								r0.y = asfloat(asuint(r0.z) & asuint(r0.y));
								r0.z = asfloat((uint)((r3.x) == (0)) * 0xffffffffu);
								r0.y = asfloat(asuint(r0.z) & asuint(r0.y));
								if (asuint(r0.y) == 0u) break;
								r3.xyzw = _MainTex.SampleLevel(sampler_MainTex, r2.xy, 0).xyzw;
								r2.xy = _Metrics.xy * float2(-2.0, asfloat(0x80000000u)) + r2.xy;
								r2.z = r3.y;
							}
							r3.yz = r2.xz;
							r0.yz = r3.xz * float2(0.5, -2.0) + float2(0.0078125, 2.03125);
							r2.xyzw = _SearchTex.SampleLevel(sampler_SearchTex, r0.yz, 0).xyzw;
							r0.y = r2.w * -2.007874 + 3.25;
							r2.x = _Metrics.x * r0.y + r3.y;
							r2.y = v3.y;
							r3.xyzw = _MainTex.SampleLevel(sampler_MainTex, r2.xy, 0).xyzw;
							r4.xy = v2.zw;
							r4.z = 1.0;
							r5.x = 0;
							while (true)
							{
								r0.y = asfloat((uint)((r4.x) < (v4.y)) * 0xffffffffu);
								r0.z = asfloat((uint)((0.8281) < (r4.z)) * 0xffffffffu);
								r0.y = asfloat(asuint(r0.z) & asuint(r0.y));
								r0.z = asfloat((uint)((r5.x) == (0)) * 0xffffffffu);
								r0.y = asfloat(asuint(r0.z) & asuint(r0.y));
								if (asuint(r0.y) == 0u) break;
								r5.xyzw = _MainTex.SampleLevel(sampler_MainTex, r4.xy, 0).xyzw;
								r4.xy = _Metrics.xy * float2(2.0, 0) + r4.xy;
								r4.z = r5.y;
							}
							r5.yz = r4.xz;
							r0.yz = r5.xz * float2(0.5, -2.0) + float2(0.5234375, 2.03125);
							r4.xyzw = _SearchTex.SampleLevel(sampler_SearchTex, r0.yz, 0).xyzw;
							r0.y = r4.w * -2.007874 + 3.25;
							r2.z = -_Metrics.x * r0.y + r5.y;
							r0.yz = _Metrics.zz * r2.xz + -v1.zz;
							r0.yz = round(r0.yz);
							r0.yz = sqrt(abs(r0.yz));
							r1.zw = _Metrics.xy * float2(1.0, 0) + r2.zy;
							r2.xyzw = _MainTex.SampleLevel(sampler_MainTex, r1.zw, 0).yxzw;
							r2.x = r3.x;
							r1.zw = r2.xy * (float2)4.0;
							r1.zw = round(r1.zw);
							r0.yz = r1.zw * (float2)16.0 + r0.yz;
							r2.xy = r0.yz * float2(0.00625, 0.0017857143) + float2(0.003125, 0.00089285715);
							r2.z = _SubsampleIndices.y * 0.14285715 + r2.y;
							r2.xyzw = _AreaTex.SampleLevel(sampler_AreaTex, r2.xz, 0).xyzw;
							o0.xy = r2.xy;
						}
						else
						{
							o0.xy = r1.xy;
							r0.x = 0;
						}
					}
					else
					{
						o0.xy = (float2)0;
					}
					r0.x = asfloat((uint)((0) < (r0.x)) * 0xffffffffu);
					if (asuint(r0.x) != 0u)
					{
						r0.xy = v3.xy;
						r0.z = 1.0;
						r1.x = 0;
						while (true)
						{
							r0.w = asfloat((uint)((v4.z) < (r0.y)) * 0xffffffffu);
							r2.x = asfloat((uint)((0.8281) < (r0.z)) * 0xffffffffu);
							r0.w = asfloat(asuint(r0.w) & asuint(r2.x));
							r2.x = asfloat((uint)((r1.x) == (0)) * 0xffffffffu);
							r0.w = asfloat(asuint(r0.w) & asuint(r2.x));
							if (asuint(r0.w) == 0u) break;
							r1.xyzw = _MainTex.SampleLevel(sampler_MainTex, r0.xy, 0).yxzw;
							r0.xy = _Metrics.xy * float2(asfloat(0x80000000u), -2.0) + r0.xy;
							r0.z = r1.y;
						}
						r1.yz = r0.yz;
						r0.xy = r1.xz * float2(0.5, -2.0) + float2(0.0078125, 2.03125);
						r0.xyzw = _SearchTex.SampleLevel(sampler_SearchTex, r0.xy, 0).xyzw;
						r0.x = r0.w * -2.007874 + 3.25;
						r0.x = _Metrics.y * r0.x + r1.y;
						r0.y = v2.x;
						r1.xyzw = _MainTex.SampleLevel(sampler_MainTex, r0.yx, 0).xyzw;
						r2.xy = v3.zw;
						r2.z = 1.0;
						r3.x = 0;
						while (true)
						{
							r0.w = asfloat((uint)((r2.y) < (v4.w)) * 0xffffffffu);
							r1.x = asfloat((uint)((0.8281) < (r2.z)) * 0xffffffffu);
							r0.w = asfloat(asuint(r0.w) & asuint(r1.x));
							r1.x = asfloat((uint)((r3.x) == (0)) * 0xffffffffu);
							r0.w = asfloat(asuint(r0.w) & asuint(r1.x));
							if (asuint(r0.w) == 0u) break;
							r3.xyzw = _MainTex.SampleLevel(sampler_MainTex, r2.xy, 0).yxzw;
							r2.xy = _Metrics.xy * float2(0, 2.0) + r2.xy;
							r2.z = r3.y;
						}
						r3.yz = r2.yz;
						r1.xz = r3.xz * float2(0.5, -2.0) + float2(0.5234375, 2.03125);
						r2.xyzw = _SearchTex.SampleLevel(sampler_SearchTex, r1.xz, 0).xyzw;
						r0.w = r2.w * -2.007874 + 3.25;
						r0.z = -_Metrics.y * r0.w + r3.y;
						r0.xw = _Metrics.ww * r0.xz + -v1.ww;
						r0.xw = round(r0.xw);
						r0.xw = sqrt(abs(r0.xw));
						r0.yz = _Metrics.xy * float2(0, 1.0) + r0.yz;
						r2.xyzw = _MainTex.SampleLevel(sampler_MainTex, r0.yz, 0).xyzw;
						r2.x = r1.y;
						r0.yz = r2.xy * (float2)4.0;
						r0.yz = round(r0.yz);
						r0.xy = r0.yz * (float2)16.0 + r0.xw;
						r0.xy = r0.xy * float2(0.00625, 0.0017857143) + float2(0.003125, 0.00089285715);
						r0.z = _SubsampleIndices.x * 0.14285715 + r0.y;
						r0.xyzw = _AreaTex.SampleLevel(sampler_AreaTex, r0.xz, 0).xyzw;
						o0.zw = r0.xy;
					}
					else
					{
						o0.zw = (float2)0;
					}
			}
			#else // 
			void frag(v2f i, out float4 o0 : SV_Target0)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					float4 v2 = 0;
					float4 v3 = 0;
					float4 v4 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xy = i.TEXCOORD0;
					v1.zw = i.TEXCOORD1;
					v2.xyzw = i.TEXCOORD2;
					v3.xyzw = i.TEXCOORD3;
					v4.xyzw = i.TEXCOORD4;
					o0 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0;
					r0.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
					r0.xy = asfloat((uint2)(((float2)0) < (r0.yx)) * 0xffffffffu);
					if (asuint(r0.x) != 0u)
					{
						r1.xy = v2.xy;
						r1.z = 1.0;
						r2.x = 0;
						while (true)
						{
							r0.x = asfloat((uint)((v4.x) < (r1.x)) * 0xffffffffu);
							r0.z = asfloat((uint)((0.8281) < (r1.z)) * 0xffffffffu);
							r0.x = asfloat(asuint(r0.z) & asuint(r0.x));
							r0.z = asfloat((uint)((r2.x) == (0)) * 0xffffffffu);
							r0.x = asfloat(asuint(r0.z) & asuint(r0.x));
							if (asuint(r0.x) == 0u) break;
							r2.xyzw = _MainTex.SampleLevel(sampler_MainTex, r1.xy, 0).xyzw;
							r1.xy = _Metrics.xy * float2(-2.0, asfloat(0x80000000u)) + r1.xy;
							r1.z = r2.y;
						}
						r2.yz = r1.xz;
						r0.xz = r2.xz * float2(0.5, -2.0) + float2(0.0078125, 2.03125);
						r1.xyzw = _SearchTex.SampleLevel(sampler_SearchTex, r0.xz, 0).xyzw;
						r0.x = r1.w * -2.007874 + 3.25;
						r1.x = _Metrics.x * r0.x + r2.y;
						r1.y = v3.y;
						r2.xyzw = _MainTex.SampleLevel(sampler_MainTex, r1.xy, 0).xyzw;
						r3.xy = v2.zw;
						r3.z = 1.0;
						r4.x = 0;
						while (true)
						{
							r0.x = asfloat((uint)((r3.x) < (v4.y)) * 0xffffffffu);
							r0.z = asfloat((uint)((0.8281) < (r3.z)) * 0xffffffffu);
							r0.x = asfloat(asuint(r0.z) & asuint(r0.x));
							r0.z = asfloat((uint)((r4.x) == (0)) * 0xffffffffu);
							r0.x = asfloat(asuint(r0.z) & asuint(r0.x));
							if (asuint(r0.x) == 0u) break;
							r4.xyzw = _MainTex.SampleLevel(sampler_MainTex, r3.xy, 0).xyzw;
							r3.xy = _Metrics.xy * float2(2.0, 0) + r3.xy;
							r3.z = r4.y;
						}
						r4.yz = r3.xz;
						r0.xz = r4.xz * float2(0.5, -2.0) + float2(0.5234375, 2.03125);
						r3.xyzw = _SearchTex.SampleLevel(sampler_SearchTex, r0.xz, 0).xyzw;
						r0.x = r3.w * -2.007874 + 3.25;
						r1.z = -_Metrics.x * r0.x + r4.y;
						r0.xz = _Metrics.zz * r1.xz + -v1.zz;
						r0.xz = round(r0.xz);
						r0.xz = sqrt(abs(r0.xz));
						r1.xy = _Metrics.xy * float2(1.0, 0) + r1.zy;
						r1.xyzw = _MainTex.SampleLevel(sampler_MainTex, r1.xy, 0).yxzw;
						r1.x = r2.x;
						r1.xy = r1.xy * (float2)4.0;
						r1.xy = round(r1.xy);
						r0.xz = r1.xy * (float2)16.0 + r0.xz;
						r1.xy = r0.xz * float2(0.00625, 0.0017857143) + float2(0.003125, 0.00089285715);
						r1.z = _SubsampleIndices.y * 0.14285715 + r1.y;
						r1.xyzw = _AreaTex.SampleLevel(sampler_AreaTex, r1.xz, 0).xyzw;
						o0.xy = r1.xy;
					}
					else
					{
						o0.xy = (float2)0;
					}
					if (asuint(r0.y) != 0u)
					{
						r0.xy = v3.xy;
						r0.z = 1.0;
						r1.x = 0;
						while (true)
						{
							r0.w = asfloat((uint)((v4.z) < (r0.y)) * 0xffffffffu);
							r2.x = asfloat((uint)((0.8281) < (r0.z)) * 0xffffffffu);
							r0.w = asfloat(asuint(r0.w) & asuint(r2.x));
							r2.x = asfloat((uint)((r1.x) == (0)) * 0xffffffffu);
							r0.w = asfloat(asuint(r0.w) & asuint(r2.x));
							if (asuint(r0.w) == 0u) break;
							r1.xyzw = _MainTex.SampleLevel(sampler_MainTex, r0.xy, 0).yxzw;
							r0.xy = _Metrics.xy * float2(asfloat(0x80000000u), -2.0) + r0.xy;
							r0.z = r1.y;
						}
						r1.yz = r0.yz;
						r0.xy = r1.xz * float2(0.5, -2.0) + float2(0.0078125, 2.03125);
						r0.xyzw = _SearchTex.SampleLevel(sampler_SearchTex, r0.xy, 0).xyzw;
						r0.x = r0.w * -2.007874 + 3.25;
						r0.x = _Metrics.y * r0.x + r1.y;
						r0.y = v2.x;
						r1.xyzw = _MainTex.SampleLevel(sampler_MainTex, r0.yx, 0).xyzw;
						r2.xy = v3.zw;
						r2.z = 1.0;
						r3.x = 0;
						while (true)
						{
							r0.w = asfloat((uint)((r2.y) < (v4.w)) * 0xffffffffu);
							r1.x = asfloat((uint)((0.8281) < (r2.z)) * 0xffffffffu);
							r0.w = asfloat(asuint(r0.w) & asuint(r1.x));
							r1.x = asfloat((uint)((r3.x) == (0)) * 0xffffffffu);
							r0.w = asfloat(asuint(r0.w) & asuint(r1.x));
							if (asuint(r0.w) == 0u) break;
							r3.xyzw = _MainTex.SampleLevel(sampler_MainTex, r2.xy, 0).yxzw;
							r2.xy = _Metrics.xy * float2(0, 2.0) + r2.xy;
							r2.z = r3.y;
						}
						r3.yz = r2.yz;
						r1.xz = r3.xz * float2(0.5, -2.0) + float2(0.5234375, 2.03125);
						r2.xyzw = _SearchTex.SampleLevel(sampler_SearchTex, r1.xz, 0).xyzw;
						r0.w = r2.w * -2.007874 + 3.25;
						r0.z = -_Metrics.y * r0.w + r3.y;
						r0.xw = _Metrics.ww * r0.xz + -v1.ww;
						r0.xw = round(r0.xw);
						r0.xw = sqrt(abs(r0.xw));
						r0.yz = _Metrics.xy * float2(0, 1.0) + r0.yz;
						r2.xyzw = _MainTex.SampleLevel(sampler_MainTex, r0.yz, 0).xyzw;
						r2.x = r1.y;
						r0.yz = r2.xy * (float2)4.0;
						r0.yz = round(r0.yz);
						r0.xy = r0.yz * (float2)16.0 + r0.xw;
						r0.xy = r0.xy * float2(0.00625, 0.0017857143) + float2(0.003125, 0.00089285715);
						r0.z = _SubsampleIndices.x * 0.14285715 + r0.y;
						r0.xyzw = _AreaTex.SampleLevel(sampler_AreaTex, r0.xz, 0).xyzw;
						o0.zw = r0.xy;
					}
					else
					{
						o0.zw = (float2)0;
					}
			}
			#endif
			ENDCG
		}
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
			#pragma multi_compile _ USE_UV_BASED_REPROJECTION

			float4 _MainTex_ST;
			float4 _Metrics;
			Texture2D _BlendTex; SamplerState sampler_BlendTex;
			Texture2D _MainTex; SamplerState sampler_MainTex;
			Texture2D _CameraDepthTexture; SamplerState sampler_CameraDepthTexture;
			float4x4 _ReprojectionMatrix;

			struct appdata
			{
				float4 POSITION0 : POSITION0;
				float4 TEXCOORD0 : TEXCOORD0;
			};
			struct v2f
			{
				float4 SV_POSITION : SV_POSITION;
				float2 TEXCOORD0 : TEXCOORD0;
				float4 TEXCOORD1 : TEXCOORD1;
			};
			v2f vert(appdata i)
			{
					float4 v0 = i.POSITION0;
					float4 v1 = i.TEXCOORD0;
					float4 o0 = 0;
					float4 o1 = 0;
					float4 o2 = 0;
					float4 r0 = 0, r1 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r0.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					r1.xyzw = r0.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r1.xyzw = transpose(unity_MatrixVP)[0].xyzw * r0.xxxx + r1.xyzw;
					r1.xyzw = transpose(unity_MatrixVP)[2].xyzw * r0.zzzz + r1.xyzw;
					o0.xyzw = transpose(unity_MatrixVP)[3].xyzw * r0.wwww + r1.xyzw;
					r0.xy = v1.xy * _MainTex_ST.xy + _MainTex_ST.zw;
					o1.xy = r0.xy;
					o2.xyzw = _Metrics.xyxy * float4(1.0, 0, 0, 1.0) + r0.xyxy;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xy;
					o.TEXCOORD1 = o2.xyzw;
					return o;
			}

			#if defined(USE_UV_BASED_REPROJECTION)
			void frag(v2f i, out float4 o0 : SV_Target0)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					float4 v2 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xy = i.TEXCOORD0;
					v2.xyzw = i.TEXCOORD1;
					o0 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0;
					r0.xyzw = _BlendTex.Sample(sampler_BlendTex, v2.xy).xyzw;
					r1.xyzw = _BlendTex.Sample(sampler_BlendTex, v2.zw).xyzw;
					r2.xyzw = _BlendTex.Sample(sampler_BlendTex, v1.xy).ywzx;
					r2.x = r0.w;
					r2.y = r1.y;
					r0.x = dot(r2.xyzw, (float4)1.0);
					r0.x = asfloat((uint)((r0.x) < (1e-05)) * 0xffffffffu);
					if (asuint(r0.x) != 0u)
					{
						r1.xyzw = _MainTex.SampleLevel(sampler_MainTex, v1.xy, 0).xyzw;
						r3.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, v1.xy, 0).xyzw;
						r0.xy = v1.xy * (float2)2.0 + (float2)-1.0;
						r3.yzw = r0.yyy * transpose(_ReprojectionMatrix)[1].xyw;
						r0.xyz = transpose(_ReprojectionMatrix)[0].xyw * r0.xxx + r3.yzw;
						r0.xyz = transpose(_ReprojectionMatrix)[2].xyw * r3.xxx + r0.xyz;
						r0.xyz = r0.xyz + transpose(_ReprojectionMatrix)[3].xyw;
						r0.xy = r0.xy / r0.zz;
						r0.xy = r0.xy * (float2)0.5 + (float2)0.5;
						r0.xy = -r0.xy + v1.xy;
						r0.x = dot(r0.xy, r0.xy);
						r0.x = sqrt(r0.x);
						r0.x = r0.x * 5.0;
						o0.w = sqrt(r0.x);
						o0.xyz = r1.xyz;
					}
					else
					{
						r0.x = max(r0.w, r2.z);
						r0.y = max(r2.w, r2.y);
						r0.x = asfloat((uint)((r0.y) < (r0.x)) * 0xffffffffu);
						r1.x = asfloat(asuint(r0.w) & asuint(r0.x));
						r1.z = asfloat(asuint(r2.z) & asuint(r0.x));
						r1.yw = (asuint(r0.xx) != 0u) ? (float2)0 : r2.yw;
						r2.x = (asuint(r0.x) != 0u) ? r0.w : r2.y;
						r2.y = (asuint(r0.x) != 0u) ? r2.z : r2.w;
						r0.x = dot(r2.xy, (float2)1.0);
						r0.xy = r2.xy / r0.xx;
						r2.xyzw = _Metrics.xyxy * float4(1.0, 1.0, -1.0, -1.0);
						r1.xyzw = r1.xyzw * r2.xyzw + v1.xyxy;
						r2.xyzw = _MainTex.SampleLevel(sampler_MainTex, r1.xy, 0).xyzw;
						r3.xyzw = _MainTex.SampleLevel(sampler_MainTex, r1.zw, 0).xyzw;
						r3.xyz = r0.yyy * r3.xyz;
						o0.xyz = r0.xxx * r2.xyz + r3.xyz;
						r2.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r1.xy, 0).xyzw;
						r3.xyzw = r1.xyzw * (float4)2.0 + (float4)-1.0;
						r2.yzw = r3.yyy * transpose(_ReprojectionMatrix)[1].xyw;
						r2.yzw = transpose(_ReprojectionMatrix)[0].xyw * r3.xxx + r2.yzw;
						r2.xyz = transpose(_ReprojectionMatrix)[2].xyw * r2.xxx + r2.yzw;
						r2.xyz = r2.xyz + transpose(_ReprojectionMatrix)[3].xyw;
						r0.zw = r2.xy / r2.zz;
						r0.zw = r0.zw * (float2)0.5 + (float2)0.5;
						r0.zw = -r0.zw + r1.xy;
						r2.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r1.zw, 0).xyzw;
						r2.yzw = r3.www * transpose(_ReprojectionMatrix)[1].xyw;
						r2.yzw = transpose(_ReprojectionMatrix)[0].xyw * r3.zzz + r2.yzw;
						r2.xyz = transpose(_ReprojectionMatrix)[2].xyw * r2.xxx + r2.yzw;
						r2.xyz = r2.xyz + transpose(_ReprojectionMatrix)[3].xyw;
						r1.xy = r2.xy / r2.zz;
						r1.xy = r1.xy * (float2)0.5 + (float2)0.5;
						r1.xy = -r1.xy + r1.zw;
						r1.xy = r0.yy * r1.xy;
						r0.xy = r0.xx * r0.zw + r1.xy;
						r0.x = dot(r0.xy, r0.xy);
						r0.x = sqrt(r0.x);
						r0.x = r0.x * 5.0;
						o0.w = sqrt(r0.x);
					}
			}
			#else // 
			void frag(v2f i, out float4 o0 : SV_Target0)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					float4 v2 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xy = i.TEXCOORD0;
					v2.xyzw = i.TEXCOORD1;
					o0 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0;
					r0.xyzw = _BlendTex.Sample(sampler_BlendTex, v2.xy).xyzw;
					r1.xyzw = _BlendTex.Sample(sampler_BlendTex, v2.zw).xyzw;
					r2.xyzw = _BlendTex.Sample(sampler_BlendTex, v1.xy).ywzx;
					r2.x = r0.w;
					r2.y = r1.y;
					r0.x = dot(r2.xyzw, (float4)1.0);
					r0.x = asfloat((uint)((r0.x) < (1e-05)) * 0xffffffffu);
					if (asuint(r0.x) != 0u)
					{
						o0.xyzw = _MainTex.SampleLevel(sampler_MainTex, v1.xy, 0).xyzw;
					}
					else
					{
						r0.x = max(r0.w, r2.z);
						r0.y = max(r2.w, r2.y);
						r0.x = asfloat((uint)((r0.y) < (r0.x)) * 0xffffffffu);
						r1.x = asfloat(asuint(r0.w) & asuint(r0.x));
						r1.z = asfloat(asuint(r2.z) & asuint(r0.x));
						r1.yw = (asuint(r0.xx) != 0u) ? (float2)0 : r2.yw;
						r2.x = (asuint(r0.x) != 0u) ? r0.w : r2.y;
						r2.y = (asuint(r0.x) != 0u) ? r2.z : r2.w;
						r0.x = dot(r2.xy, (float2)1.0);
						r0.xy = r2.xy / r0.xx;
						r2.xyzw = _Metrics.xyxy * float4(1.0, 1.0, -1.0, -1.0);
						r1.xyzw = r1.xyzw * r2.xyzw + v1.xyxy;
						r2.xyzw = _MainTex.SampleLevel(sampler_MainTex, r1.xy, 0).xyzw;
						r1.xyzw = _MainTex.SampleLevel(sampler_MainTex, r1.zw, 0).xyzw;
						r1.xyzw = r0.yyyy * r1.xyzw;
						o0.xyzw = r0.xxxx * r2.xyzw + r1.xyzw;
					}
			}
			#endif
			ENDCG
		}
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
			#pragma multi_compile _ USE_UV_BASED_REPROJECTION

			float4 _MainTex_ST;
			Texture2D _CameraDepthTexture; SamplerState sampler_CameraDepthTexture;
			Texture2D _MainTex; SamplerState sampler_MainTex;
			Texture2D _AccumulationTex; SamplerState sampler_AccumulationTex;
			float4x4 _ReprojectionMatrix;
			float4 _Metrics;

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

			#if defined(USE_UV_BASED_REPROJECTION)
			void frag(v2f i, out float4 o0 : SV_Target0)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xy = i.TEXCOORD0;
					o0 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0;
					r0.xy = v1.xy * (float2)2.0 + (float2)-1.0;
					r0.yzw = r0.yyy * transpose(_ReprojectionMatrix)[1].xyw;
					r0.xyz = transpose(_ReprojectionMatrix)[0].xyw * r0.xxx + r0.yzw;
					r1.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, v1.xy, 0).xyzw;
					r0.xyz = transpose(_ReprojectionMatrix)[2].xyw * r1.xxx + r0.xyz;
					r0.xyz = r0.xyz + transpose(_ReprojectionMatrix)[3].xyw;
					r0.xy = r0.xy / r0.zz;
					r0.xy = r0.xy * (float2)0.5 + (float2)0.5;
					r0.xyzw = _AccumulationTex.Sample(sampler_AccumulationTex, r0.xy).xyzw;
					r1.xy = v1.xy + _Metrics.xy;
					r1.xyzw = _MainTex.Sample(sampler_MainTex, r1.xy).xyzw;
					r2.xyzw = _Metrics.xyxy * float4(1.0, -1.0, -1.0, 1.0) + v1.xyxy;
					r3.xyzw = _MainTex.Sample(sampler_MainTex, r2.zw).xyzw;
					r2.xyzw = _MainTex.Sample(sampler_MainTex, r2.xy).xyzw;
					r4.xyzw = min(r1.xyzw, r3.xyzw);
					r1.xyzw = max(r1.xyzw, r3.xyzw);
					r1.xyzw = max(r1.xyzw, r2.xyzw);
					r2.xyzw = min(r2.xyzw, r4.xyzw);
					r3.xy = v1.xy + -_Metrics.xy;
					r3.xyzw = _MainTex.Sample(sampler_MainTex, r3.xy).xyzw;
					r2.xyzw = min(r2.xyzw, r3.xyzw);
					r1.xyzw = max(r1.xyzw, r3.xyzw);
					r2.xyzw = max(r0.xyzw, r2.xyzw);
					r0.x = r0.w * r0.w;
					r1.xyzw = min(r1.xyzw, r2.xyzw);
					r2.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
					r3.xyzw = r1.xyzw + -r2.xyzw;
					r0.x = r2.w * r2.w + -r0.x;
					r0.x = abs(r0.x) * 0.2;
					r0.x = sqrt(r0.x);
					r0.x = -r0.x * 3e+01 + 1.0;
					r0.x = max(r0.x, 0);
					r0.xy = r0.xx * float2(0.5, 0.25);
					r2.xyzw = r0.yyyy * r3.xyzw + r2.xyzw;
					r1.xyzw = r1.xyzw + -r2.xyzw;
					o0.xyzw = r0.xxxx * r1.xyzw + r2.xyzw;
			}
			#else // 
			void frag(v2f i, out float4 o0 : SV_Target0)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xy = i.TEXCOORD0;
					o0 = 0;
					float4 r0 = 0, r1 = 0;
					r0.xyzw = _AccumulationTex.Sample(sampler_AccumulationTex, v1.xy).xyzw;
					r1.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
					r0.xyzw = r0.xyzw + -r1.xyzw;
					o0.xyzw = r0.xyzw * (float4)0.5 + r1.xyzw;
			}
			#endif
			ENDCG
		}
	}
}
