// Reconstructed from the original D3D11 bytecode in the Unity 2018 build of the game.
Shader "Hidden/Amplify Occlusion/Occlusion"
{
	Properties
	{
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

			Texture2D _CameraDepthTexture; SamplerState sampler_CameraDepthTexture;
			float4 _AO_Target_TexelSize;
			float2 _AO_FadeParams;
			float4 _AO_Levels;
			float _AO_Radius;
			float _AO_ThicknessDecay;
			float4 _AO_FadeValues;
			float4 _AO_UVToView;
			float _AO_HalfProjScale;
			float _AO_TemporalDirections;
			float _AO_TemporalOffsets;
			float _AO_Bias;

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
					float4 r0 = 0;
					o0.xy = v0.xy * (float2)2.0 + (float2)-1.0;
					o0.zw = float2(0, 1.0);
					r0.xy = v0.xy * (float2)2.0 + (float2)-1.0;
					r0.y = r0.y * _ProjectionParams.x;
					r0.xz = r0.xy * (float2)0.5;
					o1.xy = r0.xz + (float2)0.5;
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
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0, r7 = 0, r8 = 0, r9 = 0, r10 = 0;
					r0.xyzw = -_AO_Target_TexelSize.xyxy * (float4)0.25 + v1.xyxy;
					r1.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r0.zw, 0).xyzw;
					r1.y = _ZBufferParams.z * r1.x + _ZBufferParams.w;
					r2.x = 1.0 / r1.y;
					r1.y = r2.x + -_AO_FadeParams.x;
					r1.y = max(r1.y, 0);
					r1.y = saturate(r1.y * _AO_FadeParams.y);
					r3.x = _AO_Levels.w;
					r3.y = _AO_Radius.x;
					r3.z = _AO_ThicknessDecay.x;
					r4.xyz = -r3.xyz + _AO_FadeValues.xyw;
					r1.yzw = r1.yyy * r4.xyz + r3.xyz;
					r1.x = asfloat((uint)((1e-06) >= (r1.x)) * 0xffffffffu);
					r1.y = asfloat((uint)((r1.y) < (0.0001)) * 0xffffffffu);
					r1.x = asfloat(asuint(r1.y) | asuint(r1.x));
					if (asuint(r1.x) == 0u)
					{
						r1.xy = r0.zw * _AO_UVToView.xy + _AO_UVToView.zw;
						r2.zw = r2.xx * r1.xy;
						r3.xyzw = _AO_Target_TexelSize.xyxy * float4(1.0, 0, -1.0, 0) + r0.zwzw;
						r4.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r3.xy, 0).xyzw;
						r1.x = _ZBufferParams.z * r4.x + _ZBufferParams.w;
						r4.x = 1.0 / r1.x;
						r5.xyzw = r3.xyzw * _AO_UVToView.xyxy + _AO_UVToView.zwzw;
						r4.yz = r4.xx * r5.xy;
						r3.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r3.zw, 0).xyzw;
						r1.x = _ZBufferParams.z * r3.x + _ZBufferParams.w;
						r3.x = 1.0 / r1.x;
						r3.yz = r3.xx * r5.zw;
						r0.xyzw = _AO_Target_TexelSize.xyxy * float4(0, 1.0, 0, -1.0) + r0.xyzw;
						r5.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r0.xy, 0).xyzw;
						r1.x = _ZBufferParams.z * r5.x + _ZBufferParams.w;
						r5.y = 1.0 / r1.x;
						r6.xyzw = r0.xyzw * _AO_UVToView.xyxy + _AO_UVToView.zwzw;
						r5.xz = r5.yy * r6.yx;
						r0.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r0.zw, 0).xyzw;
						r0.x = _ZBufferParams.z * r0.x + _ZBufferParams.w;
						r0.y = 1.0 / r0.x;
						r0.xz = r0.yy * r6.wz;
						r4.xyz = -r2.xzw + r4.xyz;
						r3.xyz = r2.xzw + -r3.xyz;
						r5.xyz = -r2.wxz + r5.xyz;
						r0.xyz = -r0.xyz + r2.wxz;
						r0.w = dot(r4.xyz, r4.xyz);
						r1.x = dot(r3.xyz, r3.xyz);
						r0.w = asfloat((uint)((r0.w) < (r1.x)) * 0xffffffffu);
						r3.xyz = (asuint(r0.www) != 0u) ? r4.xyz : r3.xyz;
						r0.w = dot(r5.xyz, r5.xyz);
						r1.x = dot(r0.xyz, r0.xyz);
						r0.w = asfloat((uint)((r0.w) < (r1.x)) * 0xffffffffu);
						r0.xyz = (asuint(r0.www) != 0u) ? r5.xyz : r0.xyz;
						r4.xyz = r0.xyz * r3.xyz;
						r0.xyz = r3.zxy * r0.yzx + -r4.xyz;
						r0.w = dot(r0.xyz, r0.xyz);
						r0.w = rsqrt(r0.w);
						r0.xyz = r0.www * r0.xyz;
						r0.w = dot(-r2.xzw, -r2.xzw);
						r0.w = rsqrt(r0.w);
						r3.xyz = r0.www * -r2.zwx;
						r0.w = dot(r3.xy, r3.xy);
						r1.x = r1.z * _AO_HalfProjScale.x;
						r1.x = r1.x / r2.x;
						r1.x = min(r1.x, 512.0);
						r1.x = max(r1.x, 2.0);
						r1.y = r1.z * r1.z;
						r1.y = 2.0 / r1.y;
						r1.x = r1.x * 0.33333334;
						r4.xy = v1.xy * _AO_Target_TexelSize.zw;
						r4.zw = asfloat((int2)(r4.xy));
						r1.z = asfloat(-asint(r4.z) + asint(r4.w));
						r1.z = asfloat(asuint(r1.z) & 0x00000003u);
						r1.z = (float)asint(r1.z);
						r4.xy = trunc(r4.xy);
						r3.w = dot(r4.xy, float2(0.06711056, 0.00583715));
						r3.w = frac(r3.w);
						r3.w = r3.w * 52.982918;
						r3.w = frac(r3.w);
						r3.w = r3.w + _AO_TemporalDirections.x;
						r1.z = r1.z * 0.25 + _AO_TemporalOffsets.x;
						r1.z = frac(r1.z);
						r3.w = r3.w * 1.5707964;
						r4.x = r1.z * r1.x;
						r4.x = max(r4.x, 1.0);
						r1.z = r1.z + 1.0;
						r1.x = r1.z * r1.x;
						r1.x = max(r1.x, 2.0);
						r5.y = 0;
						r1.z = 0;
						r4.y = 0;
						while (true)
						{
							r4.z = asfloat((uint)((asint(r4.y)) >= (2)) * 0xffffffffu);
							if (asuint(r4.z) != 0u) break;
							r4.z = (float)asint(r4.y);
							r4.z = r4.z * 1.5707964 + r3.w;
							float4 sc95 = 0; sc95.x = sin(r4.z);
							r6.x = cos(r4.z);
							r5.x = sc95.x;
							r5.z = r6.x;
							r6.xyz = r3.yzx * r5.yzx;
							r7.xyz = r3.zxy * r5.xyz;
							r7.xyz = r3.yzx * r5.yzx + -r7.xyz;
							r4.z = dot(-r0.xyz, r7.xyz);
							r4.z = r0.w * r4.z;
							r7.xy = r5.zx * _AO_Target_TexelSize.xy;
							r8.xy = r4.xx * r7.xy;
							r8.zw = -r8.xy;
							r8.xyzw = r8.xyzw + v1.xyxy;
							r9.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r8.xy, 0).xyzw;
							r4.w = _ZBufferParams.z * r9.x + _ZBufferParams.w;
							r9.z = 1.0 / r4.w;
							r10.xyzw = r8.xyzw * _AO_UVToView.xyxy + _AO_UVToView.zwzw;
							r9.xy = r9.zz * r10.xy;
							r9.xyz = -r2.zwx + r9.xyz;
							r8.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r8.zw, 0).xyzw;
							r4.w = _ZBufferParams.z * r8.x + _ZBufferParams.w;
							r8.z = 1.0 / r4.w;
							r8.xy = r8.zz * r10.zw;
							r8.xyz = -r2.zwx + r8.xyz;
							r10.x = dot(r9.xyz, r9.xyz);
							r10.y = dot(r8.xyz, r8.xyz);
							r7.zw = r10.xy + (float2)0.0001;
							r7.zw = rsqrt(r7.zw);
							r9.x = dot(r9.xyz, r3.xyz);
							r9.y = dot(r8.xyz, r3.xyz);
							r8.xy = r7.zw * r9.xy;
							r8.zw = r1.yy * r10.xy;
							r8.zw = min(r8.zw, (float2)1.0);
							r7.zw = -r9.xy * r7.zw + (float2)-1.0;
							r7.zw = r8.zw * r7.zw + r8.xy;
							r8.xy = asfloat((uint2)(((float2)-1.0) < (r7.zw)) * 0xffffffffu);
							r8.zw = -r7.zw + (float2)-1.0;
							r8.zw = r1.ww * r8.zw + r7.zw;
							r7.zw = (asuint(r8.xy) != 0u) ? r7.zw : r8.zw;
							r8.xy = r1.xx * r7.xy;
							r8.zw = -r8.xy;
							r8.xyzw = r8.xyzw + v1.xyxy;
							r9.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r8.xy, 0).xyzw;
							r4.w = _ZBufferParams.z * r9.x + _ZBufferParams.w;
							r9.z = 1.0 / r4.w;
							r10.xyzw = r8.xyzw * _AO_UVToView.xyxy + _AO_UVToView.zwzw;
							r9.xy = r9.zz * r10.xy;
							r9.xyz = -r2.zwx + r9.xyz;
							r8.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r8.zw, 0).xyzw;
							r4.w = _ZBufferParams.z * r8.x + _ZBufferParams.w;
							r8.z = 1.0 / r4.w;
							r8.xy = r8.zz * r10.zw;
							r8.xyz = -r2.zwx + r8.xyz;
							r7.x = dot(r9.xyz, r9.xyz);
							r7.y = dot(r8.xyz, r8.xyz);
							r10.xy = r7.xy + (float2)0.0001;
							r10.xy = rsqrt(r10.xy);
							r9.x = dot(r9.xyz, r3.xyz);
							r9.y = dot(r8.xyz, r3.xyz);
							r8.xy = r10.xy * r9.xy;
							r7.xy = r1.yy * r7.xy;
							r7.xy = min(r7.xy, (float2)1.0);
							r8.zw = -r9.xy * r10.xy + r7.zw;
							r7.xy = r7.xy * r8.zw + r8.xy;
							r8.xy = asfloat((uint2)((r7.zw) < (r7.xy)) * 0xffffffffu);
							r7.zw = -r7.xy + r7.zw;
							r7.zw = r1.ww * r7.zw + r7.xy;
							r7.xy = (asuint(r8.xy) != 0u) ? r7.xy : r7.zw;
							r5.xzw = r3.zxy * r5.xyz + -r6.xyz;
							r4.w = dot(r5.xzw, r5.xzw);
							r4.w = rsqrt(r4.w);
							r5.xzw = r4.www * r5.xzw;
							r6.xyz = r3.zxy * r5.zwx;
							r6.xyz = r3.yzx * r5.wxz + -r6.xyz;
							r4.w = dot(-r0.xyz, r5.xzw);
							r5.xzw = -r5.xzw * r4.www + -r0.xyz;
							r4.w = dot(r5.xzw, r5.xzw);
							r4.w = sqrt(r4.w);
							r4.w = r4.w + 0.0001;
							r6.w = dot(r5.xzw, r3.xyz);
							r6.w = r6.w / r4.w;
							r6.w = max(r6.w, -1.0);
							r6.w = min(r6.w, 1.0);
							r5.x = dot(r5.xzw, r6.xyz);
							r5.z = asfloat((uint)((0) < (r5.x)) * 0xffffffffu);
							r5.x = asfloat((uint)((r5.x) < (0)) * 0xffffffffu);
							r5.x = asfloat(asint(r5.z) + -asint(r5.x));
							r5.x = (float)asint(r5.x);
							r5.z = -abs(r6.w) + 1.0;
							r5.z = sqrt(r5.z);
							r5.w = abs(r6.w) * -0.0187293 + 0.074261;
							r5.w = r5.w * abs(r6.w) + -0.2121144;
							r5.w = r5.w * abs(r6.w) + 1.5707288;
							r6.x = r5.z * r5.w;
							r6.x = r6.x * -2.0 + 3.1415927;
							r6.y = asfloat((uint)((r6.w) < (-r6.w)) * 0xffffffffu);
							r6.x = asfloat(asuint(r6.y) & asuint(r6.x));
							r5.z = r5.w * r5.z + r6.x;
							r5.w = r5.z * r5.x;
							r6.xy = max(r7.xy, (float2)-1.0);
							r6.xy = min(r6.xy, (float2)1.0);
							r7.xy = -abs(r6.xy) + (float2)1.0;
							r7.xy = sqrt(r7.xy);
							r7.zw = abs(r6.xy) * (float2)-0.0187293 + (float2)0.074261;
							r7.zw = r7.zw * abs(r6.xy) + (float2)-0.2121144;
							r7.zw = r7.zw * abs(r6.xy) + (float2)1.5707288;
							r8.xy = r7.xy * r7.zw;
							r8.xy = r8.xy * (float2)-2.0 + (float2)3.1415927;
							r6.xy = asfloat((uint2)((r6.xy) < (-r6.xy)) * 0xffffffffu);
							r6.xy = asfloat(asuint(r6.xy) & asuint(r8.xy));
							r6.xy = r7.zw * r7.xy + r6.xy;
							r6.x = -r5.x * r5.z + -r6.x;
							r6.x = max(r6.x, -1.5707964);
							r7.x = r5.x * r5.z + r6.x;
							r6.x = -r5.x * r5.z + r6.y;
							r6.x = min(r6.x, 1.5707964);
							r7.y = r5.x * r5.z + r6.x;
							r5.w = sin(r5.w);
							r6.xy = r7.xy + r7.xy;
							r5.xz = -r5.xx * r5.zz + r6.xy;
							r5.xz = cos(r5.xz);
							r5.xz = r6.ww + -r5.xz;
							r5.xz = r6.xy * r5.ww + r5.xz;
							r4.z = r4.z * r4.z + r4.w;
							r4.z = r4.z * 0.25;
							r4.w = r5.z + r5.x;
							r4.w = r4.w + _AO_Bias.x;
							r1.z = r4.z * r4.w + r1.z;
							r4.y = asfloat(asint(r4.y) + 1);
						}
						r2.y = saturate(r1.z * 0.5);
					}
					else
					{
						r2.xy = float2(65504.0, 1.0);
					}
					o0.xy = r2.yx;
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

			Texture2D _CameraDepthTexture; SamplerState sampler_CameraDepthTexture;
			Texture2D _CameraDepthNormalsTexture; SamplerState sampler_CameraDepthNormalsTexture;
			float4 _AO_Target_TexelSize;
			float2 _AO_FadeParams;
			float4 _AO_Levels;
			float _AO_Radius;
			float _AO_ThicknessDecay;
			float4 _AO_FadeValues;
			float4 _AO_UVToView;
			float _AO_HalfProjScale;
			float _AO_TemporalDirections;
			float _AO_TemporalOffsets;
			float _AO_Bias;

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
					float4 r0 = 0;
					o0.xy = v0.xy * (float2)2.0 + (float2)-1.0;
					o0.zw = float2(0, 1.0);
					r0.xy = v0.xy * (float2)2.0 + (float2)-1.0;
					r0.y = r0.y * _ProjectionParams.x;
					r0.xz = r0.xy * (float2)0.5;
					o1.xy = r0.xz + (float2)0.5;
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
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0, r7 = 0, r8 = 0, r9 = 0, r10 = 0;
					r0.xy = -_AO_Target_TexelSize.xy * (float2)0.25 + v1.xy;
					r1.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r0.xy, 0).xyzw;
					r0.z = _ZBufferParams.z * r1.x + _ZBufferParams.w;
					r2.x = 1.0 / r0.z;
					r0.z = r2.x + -_AO_FadeParams.x;
					r0.z = max(r0.z, 0);
					r0.z = saturate(r0.z * _AO_FadeParams.y);
					r3.x = _AO_Levels.w;
					r3.y = _AO_Radius.x;
					r3.z = _AO_ThicknessDecay.x;
					r1.yzw = -r3.xyz + _AO_FadeValues.xyw;
					r1.yzw = r0.zzz * r1.yzw + r3.xyz;
					r0.z = asfloat((uint)((1e-06) >= (r1.x)) * 0xffffffffu);
					r0.w = asfloat((uint)((r1.y) < (0.0001)) * 0xffffffffu);
					r0.z = asfloat(asuint(r0.w) | asuint(r0.z));
					if (asuint(r0.z) == 0u)
					{
						r0.zw = r0.xy * _AO_UVToView.xy + _AO_UVToView.zw;
						r2.zw = r2.xx * r0.zw;
						r0.xyzw = _CameraDepthNormalsTexture.Sample(sampler_CameraDepthNormalsTexture, r0.xy).xyzw;
						r0.xyz = r0.xyz * float3(3.5554, 3.5554, 0) + float3(-1.7777, -1.7777, 1.0);
						r0.z = dot(r0.xyz, r0.xyz);
						r0.z = 2.0 / r0.z;
						r3.xy = r0.xy * r0.zz;
						r0.x = r0.z + -1.0;
						r3.z = -r0.x;
						r0.x = dot(-r2.xzw, -r2.xzw);
						r0.x = rsqrt(r0.x);
						r0.xyz = r0.xxx * -r2.zwx;
						r0.w = dot(r0.xy, r0.xy);
						r1.x = r1.z * _AO_HalfProjScale.x;
						r1.x = r1.x / r2.x;
						r1.x = min(r1.x, 512.0);
						r1.x = max(r1.x, 2.0);
						r1.y = r1.z * r1.z;
						r1.y = 2.0 / r1.y;
						r1.x = r1.x * 0.33333334;
						r4.xy = v1.xy * _AO_Target_TexelSize.zw;
						r4.zw = asfloat((int2)(r4.xy));
						r1.z = asfloat(-asint(r4.z) + asint(r4.w));
						r1.z = asfloat(asuint(r1.z) & 0x00000003u);
						r1.z = (float)asint(r1.z);
						r4.xy = trunc(r4.xy);
						r3.w = dot(r4.xy, float2(0.06711056, 0.00583715));
						r3.w = frac(r3.w);
						r3.w = r3.w * 52.982918;
						r3.w = frac(r3.w);
						r3.w = r3.w + _AO_TemporalDirections.x;
						r1.z = r1.z * 0.25 + _AO_TemporalOffsets.x;
						r1.z = frac(r1.z);
						r3.w = r3.w * 1.5707964;
						r4.x = r1.z * r1.x;
						r4.x = max(r4.x, 1.0);
						r1.z = r1.z + 1.0;
						r1.x = r1.z * r1.x;
						r1.x = max(r1.x, 2.0);
						r5.y = 0;
						r1.z = 0;
						r4.y = 0;
						while (true)
						{
							r4.z = asfloat((uint)((asint(r4.y)) >= (2)) * 0xffffffffu);
							if (asuint(r4.z) != 0u) break;
							r4.z = (float)asint(r4.y);
							r4.z = r4.z * 1.5707964 + r3.w;
							float4 sc65 = 0; sc65.x = sin(r4.z);
							r6.x = cos(r4.z);
							r5.x = sc65.x;
							r5.z = r6.x;
							r6.xyz = r0.yzx * r5.yzx;
							r7.xyz = r0.zxy * r5.xyz;
							r7.xyz = r0.yzx * r5.yzx + -r7.xyz;
							r4.z = dot(r3.xyz, r7.xyz);
							r4.z = r0.w * r4.z;
							r7.xy = r5.zx * _AO_Target_TexelSize.xy;
							r8.xy = r4.xx * r7.xy;
							r8.zw = -r8.xy;
							r8.xyzw = r8.xyzw + v1.xyxy;
							r9.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r8.xy, 0).xyzw;
							r4.w = _ZBufferParams.z * r9.x + _ZBufferParams.w;
							r9.z = 1.0 / r4.w;
							r10.xyzw = r8.xyzw * _AO_UVToView.xyxy + _AO_UVToView.zwzw;
							r9.xy = r9.zz * r10.xy;
							r9.xyz = -r2.zwx + r9.xyz;
							r8.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r8.zw, 0).xyzw;
							r4.w = _ZBufferParams.z * r8.x + _ZBufferParams.w;
							r8.z = 1.0 / r4.w;
							r8.xy = r8.zz * r10.zw;
							r8.xyz = -r2.zwx + r8.xyz;
							r10.x = dot(r9.xyz, r9.xyz);
							r10.y = dot(r8.xyz, r8.xyz);
							r7.zw = r10.xy + (float2)0.0001;
							r7.zw = rsqrt(r7.zw);
							r9.x = dot(r9.xyz, r0.xyz);
							r9.y = dot(r8.xyz, r0.xyz);
							r8.xy = r7.zw * r9.xy;
							r8.zw = r1.yy * r10.xy;
							r8.zw = min(r8.zw, (float2)1.0);
							r7.zw = -r9.xy * r7.zw + (float2)-1.0;
							r7.zw = r8.zw * r7.zw + r8.xy;
							r8.xy = asfloat((uint2)(((float2)-1.0) < (r7.zw)) * 0xffffffffu);
							r8.zw = -r7.zw + (float2)-1.0;
							r8.zw = r1.ww * r8.zw + r7.zw;
							r7.zw = (asuint(r8.xy) != 0u) ? r7.zw : r8.zw;
							r8.xy = r1.xx * r7.xy;
							r8.zw = -r8.xy;
							r8.xyzw = r8.xyzw + v1.xyxy;
							r9.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r8.xy, 0).xyzw;
							r4.w = _ZBufferParams.z * r9.x + _ZBufferParams.w;
							r9.z = 1.0 / r4.w;
							r10.xyzw = r8.xyzw * _AO_UVToView.xyxy + _AO_UVToView.zwzw;
							r9.xy = r9.zz * r10.xy;
							r9.xyz = -r2.zwx + r9.xyz;
							r8.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r8.zw, 0).xyzw;
							r4.w = _ZBufferParams.z * r8.x + _ZBufferParams.w;
							r8.z = 1.0 / r4.w;
							r8.xy = r8.zz * r10.zw;
							r8.xyz = -r2.zwx + r8.xyz;
							r7.x = dot(r9.xyz, r9.xyz);
							r7.y = dot(r8.xyz, r8.xyz);
							r10.xy = r7.xy + (float2)0.0001;
							r10.xy = rsqrt(r10.xy);
							r9.x = dot(r9.xyz, r0.xyz);
							r9.y = dot(r8.xyz, r0.xyz);
							r8.xy = r10.xy * r9.xy;
							r7.xy = r1.yy * r7.xy;
							r7.xy = min(r7.xy, (float2)1.0);
							r8.zw = -r9.xy * r10.xy + r7.zw;
							r7.xy = r7.xy * r8.zw + r8.xy;
							r8.xy = asfloat((uint2)((r7.zw) < (r7.xy)) * 0xffffffffu);
							r7.zw = -r7.xy + r7.zw;
							r7.zw = r1.ww * r7.zw + r7.xy;
							r7.xy = (asuint(r8.xy) != 0u) ? r7.xy : r7.zw;
							r5.xzw = r0.zxy * r5.xyz + -r6.xyz;
							r4.w = dot(r5.xzw, r5.xzw);
							r4.w = rsqrt(r4.w);
							r5.xzw = r4.www * r5.xzw;
							r6.xyz = r0.zxy * r5.zwx;
							r6.xyz = r0.yzx * r5.wxz + -r6.xyz;
							r4.w = dot(r3.xyz, r5.xzw);
							r5.xzw = -r5.xzw * r4.www + r3.xyz;
							r4.w = dot(r5.xzw, r5.xzw);
							r4.w = sqrt(r4.w);
							r4.w = r4.w + 0.0001;
							r6.w = dot(r5.xzw, r0.xyz);
							r6.w = r6.w / r4.w;
							r6.w = max(r6.w, -1.0);
							r6.w = min(r6.w, 1.0);
							r5.x = dot(r5.xzw, r6.xyz);
							r5.z = asfloat((uint)((0) < (r5.x)) * 0xffffffffu);
							r5.x = asfloat((uint)((r5.x) < (0)) * 0xffffffffu);
							r5.x = asfloat(asint(r5.z) + -asint(r5.x));
							r5.x = (float)asint(r5.x);
							r5.z = -abs(r6.w) + 1.0;
							r5.z = sqrt(r5.z);
							r5.w = abs(r6.w) * -0.0187293 + 0.074261;
							r5.w = r5.w * abs(r6.w) + -0.2121144;
							r5.w = r5.w * abs(r6.w) + 1.5707288;
							r6.x = r5.z * r5.w;
							r6.x = r6.x * -2.0 + 3.1415927;
							r6.y = asfloat((uint)((r6.w) < (-r6.w)) * 0xffffffffu);
							r6.x = asfloat(asuint(r6.y) & asuint(r6.x));
							r5.z = r5.w * r5.z + r6.x;
							r5.w = r5.z * r5.x;
							r6.xy = max(r7.xy, (float2)-1.0);
							r6.xy = min(r6.xy, (float2)1.0);
							r7.xy = -abs(r6.xy) + (float2)1.0;
							r7.xy = sqrt(r7.xy);
							r7.zw = abs(r6.xy) * (float2)-0.0187293 + (float2)0.074261;
							r7.zw = r7.zw * abs(r6.xy) + (float2)-0.2121144;
							r7.zw = r7.zw * abs(r6.xy) + (float2)1.5707288;
							r8.xy = r7.xy * r7.zw;
							r8.xy = r8.xy * (float2)-2.0 + (float2)3.1415927;
							r6.xy = asfloat((uint2)((r6.xy) < (-r6.xy)) * 0xffffffffu);
							r6.xy = asfloat(asuint(r6.xy) & asuint(r8.xy));
							r6.xy = r7.zw * r7.xy + r6.xy;
							r6.x = -r5.x * r5.z + -r6.x;
							r6.x = max(r6.x, -1.5707964);
							r7.x = r5.x * r5.z + r6.x;
							r6.x = -r5.x * r5.z + r6.y;
							r6.x = min(r6.x, 1.5707964);
							r7.y = r5.x * r5.z + r6.x;
							r5.w = sin(r5.w);
							r6.xy = r7.xy + r7.xy;
							r5.xz = -r5.xx * r5.zz + r6.xy;
							r5.xz = cos(r5.xz);
							r5.xz = r6.ww + -r5.xz;
							r5.xz = r6.xy * r5.ww + r5.xz;
							r4.z = r4.z * r4.z + r4.w;
							r4.z = r4.z * 0.25;
							r4.w = r5.z + r5.x;
							r4.w = r4.w + _AO_Bias.x;
							r1.z = r4.z * r4.w + r1.z;
							r4.y = asfloat(asint(r4.y) + 1);
						}
						r2.y = saturate(r1.z * 0.5);
					}
					else
					{
						r2.xy = float2(65504.0, 1.0);
					}
					o0.xy = r2.yx;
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

			Texture2D _CameraDepthTexture; SamplerState sampler_CameraDepthTexture;
			Texture2D _AO_GBufferNormals; SamplerState sampler_AO_GBufferNormals;
			float4 _AO_Target_TexelSize;
			float2 _AO_FadeParams;
			float4 _AO_Levels;
			float _AO_Radius;
			float _AO_ThicknessDecay;
			float4 _AO_FadeValues;
			float4 _AO_UVToView;
			float4x4 _AO_CameraViewLeft;
			float _AO_HalfProjScale;
			float _AO_TemporalDirections;
			float _AO_TemporalOffsets;
			float _AO_Bias;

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
					float4 r0 = 0;
					o0.xy = v0.xy * (float2)2.0 + (float2)-1.0;
					o0.zw = float2(0, 1.0);
					r0.xy = v0.xy * (float2)2.0 + (float2)-1.0;
					r0.y = r0.y * _ProjectionParams.x;
					r0.xz = r0.xy * (float2)0.5;
					o1.xy = r0.xz + (float2)0.5;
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
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0, r7 = 0, r8 = 0, r9 = 0, r10 = 0;
					r0.xy = -_AO_Target_TexelSize.xy * (float2)0.25 + v1.xy;
					r1.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r0.xy, 0).xyzw;
					r0.z = _ZBufferParams.z * r1.x + _ZBufferParams.w;
					r2.x = 1.0 / r0.z;
					r0.z = r2.x + -_AO_FadeParams.x;
					r0.z = max(r0.z, 0);
					r0.z = saturate(r0.z * _AO_FadeParams.y);
					r3.x = _AO_Levels.w;
					r3.y = _AO_Radius.x;
					r3.z = _AO_ThicknessDecay.x;
					r1.yzw = -r3.xyz + _AO_FadeValues.xyw;
					r1.yzw = r0.zzz * r1.yzw + r3.xyz;
					r0.z = asfloat((uint)((1e-06) >= (r1.x)) * 0xffffffffu);
					r0.w = asfloat((uint)((r1.y) < (0.0001)) * 0xffffffffu);
					r0.z = asfloat(asuint(r0.w) | asuint(r0.z));
					if (asuint(r0.z) == 0u)
					{
						r0.zw = r0.xy * _AO_UVToView.xy + _AO_UVToView.zw;
						r2.zw = r2.xx * r0.zw;
						r0.xyzw = _AO_GBufferNormals.Sample(sampler_AO_GBufferNormals, r0.xy).xyzw;
						r0.xyz = r0.xyz * (float3)2.0 + (float3)-1.0;
						r3.xyz = r0.yyy * transpose(_AO_CameraViewLeft)[1].xyz;
						r0.xyw = transpose(_AO_CameraViewLeft)[0].xyz * r0.xxx + r3.xyz;
						r0.xyz = transpose(_AO_CameraViewLeft)[2].xyz * r0.zzz + r0.xyw;
						r0.w = dot(r0.xyz, r0.xyz);
						r0.w = rsqrt(r0.w);
						r0.xyz = r0.www * r0.xyz;
						r1.x = dot(-r2.xzw, -r2.xzw);
						r1.x = rsqrt(r1.x);
						r3.xyz = r1.xxx * -r2.zwx;
						r1.x = dot(r3.xy, r3.xy);
						r1.y = r1.z * _AO_HalfProjScale.x;
						r1.y = r1.y / r2.x;
						r1.y = min(r1.y, 512.0);
						r1.y = max(r1.y, 2.0);
						r1.z = r1.z * r1.z;
						r1.z = 2.0 / r1.z;
						r1.y = r1.y * 0.33333334;
						r4.xy = v1.xy * _AO_Target_TexelSize.zw;
						r4.zw = asfloat((int2)(r4.xy));
						r3.w = asfloat(-asint(r4.z) + asint(r4.w));
						r3.w = asfloat(asuint(r3.w) & 0x00000003u);
						r3.w = (float)asint(r3.w);
						r4.xy = trunc(r4.xy);
						r4.x = dot(r4.xy, float2(0.06711056, 0.00583715));
						r4.x = frac(r4.x);
						r4.x = r4.x * 52.982918;
						r4.x = frac(r4.x);
						r4.x = r4.x + _AO_TemporalDirections.x;
						r3.w = r3.w * 0.25 + _AO_TemporalOffsets.x;
						r3.w = frac(r3.w);
						r4.x = r4.x * 1.5707964;
						r4.y = r1.y * r3.w;
						r4.y = max(r4.y, 1.0);
						r3.w = r3.w + 1.0;
						r1.y = r1.y * r3.w;
						r1.y = max(r1.y, 2.0);
						r5.y = 0;
						r0.w = -r0.z;
						r0.z = 0;
						r3.w = 0;
						while (true)
						{
							r4.z = asfloat((uint)((asint(r3.w)) >= (2)) * 0xffffffffu);
							if (asuint(r4.z) != 0u) break;
							r4.z = (float)asint(r3.w);
							r4.z = r4.z * 1.5707964 + r4.x;
							float4 sc67 = 0; sc67.x = sin(r4.z);
							r6.x = cos(r4.z);
							r5.x = sc67.x;
							r5.z = r6.x;
							r6.xyz = r3.yzx * r5.yzx;
							r7.xyz = r3.zxy * r5.xyz;
							r7.xyz = r3.yzx * r5.yzx + -r7.xyz;
							r4.z = dot(r0.xyw, r7.xyz);
							r4.z = r1.x * r4.z;
							r7.xy = r5.zx * _AO_Target_TexelSize.xy;
							r8.xy = r4.yy * r7.xy;
							r8.zw = -r8.xy;
							r8.xyzw = r8.xyzw + v1.xyxy;
							r9.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r8.xy, 0).xyzw;
							r4.w = _ZBufferParams.z * r9.x + _ZBufferParams.w;
							r9.z = 1.0 / r4.w;
							r10.xyzw = r8.xyzw * _AO_UVToView.xyxy + _AO_UVToView.zwzw;
							r9.xy = r9.zz * r10.xy;
							r9.xyz = -r2.zwx + r9.xyz;
							r8.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r8.zw, 0).xyzw;
							r4.w = _ZBufferParams.z * r8.x + _ZBufferParams.w;
							r8.z = 1.0 / r4.w;
							r8.xy = r8.zz * r10.zw;
							r8.xyz = -r2.zwx + r8.xyz;
							r10.x = dot(r9.xyz, r9.xyz);
							r10.y = dot(r8.xyz, r8.xyz);
							r7.zw = r10.xy + (float2)0.0001;
							r7.zw = rsqrt(r7.zw);
							r9.x = dot(r9.xyz, r3.xyz);
							r9.y = dot(r8.xyz, r3.xyz);
							r8.xy = r7.zw * r9.xy;
							r8.zw = r1.zz * r10.xy;
							r8.zw = min(r8.zw, (float2)1.0);
							r7.zw = -r9.xy * r7.zw + (float2)-1.0;
							r7.zw = r8.zw * r7.zw + r8.xy;
							r8.xy = asfloat((uint2)(((float2)-1.0) < (r7.zw)) * 0xffffffffu);
							r8.zw = -r7.zw + (float2)-1.0;
							r8.zw = r1.ww * r8.zw + r7.zw;
							r7.zw = (asuint(r8.xy) != 0u) ? r7.zw : r8.zw;
							r8.xy = r1.yy * r7.xy;
							r8.zw = -r8.xy;
							r8.xyzw = r8.xyzw + v1.xyxy;
							r9.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r8.xy, 0).xyzw;
							r4.w = _ZBufferParams.z * r9.x + _ZBufferParams.w;
							r9.z = 1.0 / r4.w;
							r10.xyzw = r8.xyzw * _AO_UVToView.xyxy + _AO_UVToView.zwzw;
							r9.xy = r9.zz * r10.xy;
							r9.xyz = -r2.zwx + r9.xyz;
							r8.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r8.zw, 0).xyzw;
							r4.w = _ZBufferParams.z * r8.x + _ZBufferParams.w;
							r8.z = 1.0 / r4.w;
							r8.xy = r8.zz * r10.zw;
							r8.xyz = -r2.zwx + r8.xyz;
							r7.x = dot(r9.xyz, r9.xyz);
							r7.y = dot(r8.xyz, r8.xyz);
							r10.xy = r7.xy + (float2)0.0001;
							r10.xy = rsqrt(r10.xy);
							r9.x = dot(r9.xyz, r3.xyz);
							r9.y = dot(r8.xyz, r3.xyz);
							r8.xy = r10.xy * r9.xy;
							r7.xy = r1.zz * r7.xy;
							r7.xy = min(r7.xy, (float2)1.0);
							r8.zw = -r9.xy * r10.xy + r7.zw;
							r7.xy = r7.xy * r8.zw + r8.xy;
							r8.xy = asfloat((uint2)((r7.zw) < (r7.xy)) * 0xffffffffu);
							r7.zw = -r7.xy + r7.zw;
							r7.zw = r1.ww * r7.zw + r7.xy;
							r7.xy = (asuint(r8.xy) != 0u) ? r7.xy : r7.zw;
							r5.xzw = r3.zxy * r5.xyz + -r6.xyz;
							r4.w = dot(r5.xzw, r5.xzw);
							r4.w = rsqrt(r4.w);
							r5.xzw = r4.www * r5.xzw;
							r6.xyz = r3.zxy * r5.zwx;
							r6.xyz = r3.yzx * r5.wxz + -r6.xyz;
							r4.w = dot(r0.xyw, r5.xzw);
							r5.xzw = -r5.xzw * r4.www + r0.xyw;
							r4.w = dot(r5.xzw, r5.xzw);
							r4.w = sqrt(r4.w);
							r4.w = r4.w + 0.0001;
							r6.w = dot(r5.xzw, r3.xyz);
							r6.w = r6.w / r4.w;
							r6.w = max(r6.w, -1.0);
							r6.w = min(r6.w, 1.0);
							r5.x = dot(r5.xzw, r6.xyz);
							r5.z = asfloat((uint)((0) < (r5.x)) * 0xffffffffu);
							r5.x = asfloat((uint)((r5.x) < (0)) * 0xffffffffu);
							r5.x = asfloat(asint(r5.z) + -asint(r5.x));
							r5.x = (float)asint(r5.x);
							r5.z = -abs(r6.w) + 1.0;
							r5.z = sqrt(r5.z);
							r5.w = abs(r6.w) * -0.0187293 + 0.074261;
							r5.w = r5.w * abs(r6.w) + -0.2121144;
							r5.w = r5.w * abs(r6.w) + 1.5707288;
							r6.x = r5.z * r5.w;
							r6.x = r6.x * -2.0 + 3.1415927;
							r6.y = asfloat((uint)((r6.w) < (-r6.w)) * 0xffffffffu);
							r6.x = asfloat(asuint(r6.y) & asuint(r6.x));
							r5.z = r5.w * r5.z + r6.x;
							r5.w = r5.z * r5.x;
							r6.xy = max(r7.xy, (float2)-1.0);
							r6.xy = min(r6.xy, (float2)1.0);
							r7.xy = -abs(r6.xy) + (float2)1.0;
							r7.xy = sqrt(r7.xy);
							r7.zw = abs(r6.xy) * (float2)-0.0187293 + (float2)0.074261;
							r7.zw = r7.zw * abs(r6.xy) + (float2)-0.2121144;
							r7.zw = r7.zw * abs(r6.xy) + (float2)1.5707288;
							r8.xy = r7.xy * r7.zw;
							r8.xy = r8.xy * (float2)-2.0 + (float2)3.1415927;
							r6.xy = asfloat((uint2)((r6.xy) < (-r6.xy)) * 0xffffffffu);
							r6.xy = asfloat(asuint(r6.xy) & asuint(r8.xy));
							r6.xy = r7.zw * r7.xy + r6.xy;
							r6.x = -r5.x * r5.z + -r6.x;
							r6.x = max(r6.x, -1.5707964);
							r7.x = r5.x * r5.z + r6.x;
							r6.x = -r5.x * r5.z + r6.y;
							r6.x = min(r6.x, 1.5707964);
							r7.y = r5.x * r5.z + r6.x;
							r5.w = sin(r5.w);
							r6.xy = r7.xy + r7.xy;
							r5.xz = -r5.xx * r5.zz + r6.xy;
							r5.xz = cos(r5.xz);
							r5.xz = r6.ww + -r5.xz;
							r5.xz = r6.xy * r5.ww + r5.xz;
							r4.z = r4.z * r4.z + r4.w;
							r4.z = r4.z * 0.25;
							r4.w = r5.z + r5.x;
							r4.w = r4.w + _AO_Bias.x;
							r0.z = r4.z * r4.w + r0.z;
							r3.w = asfloat(asint(r3.w) + 1);
						}
						r2.y = saturate(r0.z * 0.5);
					}
					else
					{
						r2.xy = float2(65504.0, 1.0);
					}
					o0.xy = r2.yx;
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

			Texture2D _CameraDepthTexture; SamplerState sampler_CameraDepthTexture;
			Texture2D _AO_GBufferNormals; SamplerState sampler_AO_GBufferNormals;
			float4 _AO_Target_TexelSize;
			float2 _AO_FadeParams;
			float4 _AO_Levels;
			float _AO_Radius;
			float _AO_ThicknessDecay;
			float4 _AO_FadeValues;
			float4 _AO_UVToView;
			float4x4 _AO_CameraViewLeft;
			float _AO_HalfProjScale;
			float _AO_TemporalDirections;
			float _AO_TemporalOffsets;
			float _AO_Bias;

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
					float4 r0 = 0;
					o0.xy = v0.xy * (float2)2.0 + (float2)-1.0;
					o0.zw = float2(0, 1.0);
					r0.xy = v0.xy * (float2)2.0 + (float2)-1.0;
					r0.y = r0.y * _ProjectionParams.x;
					r0.xz = r0.xy * (float2)0.5;
					o1.xy = r0.xz + (float2)0.5;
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
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0, r7 = 0, r8 = 0, r9 = 0, r10 = 0;
					r0.xy = -_AO_Target_TexelSize.xy * (float2)0.25 + v1.xy;
					r1.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r0.xy, 0).xyzw;
					r0.z = _ZBufferParams.z * r1.x + _ZBufferParams.w;
					r2.x = 1.0 / r0.z;
					r0.z = r2.x + -_AO_FadeParams.x;
					r0.z = max(r0.z, 0);
					r0.z = saturate(r0.z * _AO_FadeParams.y);
					r3.x = _AO_Levels.w;
					r3.y = _AO_Radius.x;
					r3.z = _AO_ThicknessDecay.x;
					r1.yzw = -r3.xyz + _AO_FadeValues.xyw;
					r1.yzw = r0.zzz * r1.yzw + r3.xyz;
					r0.z = asfloat((uint)((1e-06) >= (r1.x)) * 0xffffffffu);
					r0.w = asfloat((uint)((r1.y) < (0.0001)) * 0xffffffffu);
					r0.z = asfloat(asuint(r0.w) | asuint(r0.z));
					if (asuint(r0.z) == 0u)
					{
						r0.zw = r0.xy * _AO_UVToView.xy + _AO_UVToView.zw;
						r2.zw = r2.xx * r0.zw;
						r0.xyzw = _AO_GBufferNormals.Sample(sampler_AO_GBufferNormals, r0.xy).xyzw;
						r0.xyz = r0.xyz * (float3)2.0 + (float3)-1.0;
						r0.w = asfloat((uint)((r0.w) < (1.0)) * 0xffffffffu);
						r3.xyz = -abs(r0.xyx) + (float3)1.0;
						r4.z = -abs(r0.y) + r3.x;
						r1.x = asfloat((uint)((r4.z) >= (0)) * 0xffffffffu);
						r3.xw = asfloat((uint2)(((float2)0) < (r0.xy)) * 0xffffffffu);
						r5.xy = asfloat((uint2)((r0.xy) < ((float2)0)) * 0xffffffffu);
						r3.xw = asfloat(-asint(r3.xw) + asint(r5.xy));
						r3.xw = (float2)asint(r3.xw);
						r3.xy = r3.xw * r3.yz;
						r4.xy = (asuint(r1.xx) != 0u) ? r0.xy : r3.xy;
						r0.xyz = (asuint(r0.www) != 0u) ? r4.xyz : r0.xyz;
						r3.xyz = r0.yyy * transpose(_AO_CameraViewLeft)[1].xyz;
						r0.xyw = transpose(_AO_CameraViewLeft)[0].xyz * r0.xxx + r3.xyz;
						r0.xyz = transpose(_AO_CameraViewLeft)[2].xyz * r0.zzz + r0.xyw;
						r0.w = dot(r0.xyz, r0.xyz);
						r0.w = rsqrt(r0.w);
						r0.xyz = r0.www * r0.xyz;
						r1.x = dot(-r2.xzw, -r2.xzw);
						r1.x = rsqrt(r1.x);
						r3.xyz = r1.xxx * -r2.zwx;
						r1.x = dot(r3.xy, r3.xy);
						r1.y = r1.z * _AO_HalfProjScale.x;
						r1.y = r1.y / r2.x;
						r1.y = min(r1.y, 512.0);
						r1.y = max(r1.y, 2.0);
						r1.z = r1.z * r1.z;
						r1.z = 2.0 / r1.z;
						r1.y = r1.y * 0.33333334;
						r4.xy = v1.xy * _AO_Target_TexelSize.zw;
						r4.zw = asfloat((int2)(r4.xy));
						r3.w = asfloat(-asint(r4.z) + asint(r4.w));
						r3.w = asfloat(asuint(r3.w) & 0x00000003u);
						r3.w = (float)asint(r3.w);
						r4.xy = trunc(r4.xy);
						r4.x = dot(r4.xy, float2(0.06711056, 0.00583715));
						r4.x = frac(r4.x);
						r4.x = r4.x * 52.982918;
						r4.x = frac(r4.x);
						r4.x = r4.x + _AO_TemporalDirections.x;
						r3.w = r3.w * 0.25 + _AO_TemporalOffsets.x;
						r3.w = frac(r3.w);
						r4.x = r4.x * 1.5707964;
						r4.y = r1.y * r3.w;
						r4.y = max(r4.y, 1.0);
						r3.w = r3.w + 1.0;
						r1.y = r1.y * r3.w;
						r1.y = max(r1.y, 2.0);
						r5.y = 0;
						r0.w = -r0.z;
						r0.z = 0;
						r3.w = 0;
						while (true)
						{
							r4.z = asfloat((uint)((asint(r3.w)) >= (2)) * 0xffffffffu);
							if (asuint(r4.z) != 0u) break;
							r4.z = (float)asint(r3.w);
							r4.z = r4.z * 1.5707964 + r4.x;
							float4 sc78 = 0; sc78.x = sin(r4.z);
							r6.x = cos(r4.z);
							r5.x = sc78.x;
							r5.z = r6.x;
							r6.xyz = r3.yzx * r5.yzx;
							r7.xyz = r3.zxy * r5.xyz;
							r7.xyz = r3.yzx * r5.yzx + -r7.xyz;
							r4.z = dot(r0.xyw, r7.xyz);
							r4.z = r1.x * r4.z;
							r7.xy = r5.zx * _AO_Target_TexelSize.xy;
							r8.xy = r4.yy * r7.xy;
							r8.zw = -r8.xy;
							r8.xyzw = r8.xyzw + v1.xyxy;
							r9.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r8.xy, 0).xyzw;
							r4.w = _ZBufferParams.z * r9.x + _ZBufferParams.w;
							r9.z = 1.0 / r4.w;
							r10.xyzw = r8.xyzw * _AO_UVToView.xyxy + _AO_UVToView.zwzw;
							r9.xy = r9.zz * r10.xy;
							r9.xyz = -r2.zwx + r9.xyz;
							r8.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r8.zw, 0).xyzw;
							r4.w = _ZBufferParams.z * r8.x + _ZBufferParams.w;
							r8.z = 1.0 / r4.w;
							r8.xy = r8.zz * r10.zw;
							r8.xyz = -r2.zwx + r8.xyz;
							r10.x = dot(r9.xyz, r9.xyz);
							r10.y = dot(r8.xyz, r8.xyz);
							r7.zw = r10.xy + (float2)0.0001;
							r7.zw = rsqrt(r7.zw);
							r9.x = dot(r9.xyz, r3.xyz);
							r9.y = dot(r8.xyz, r3.xyz);
							r8.xy = r7.zw * r9.xy;
							r8.zw = r1.zz * r10.xy;
							r8.zw = min(r8.zw, (float2)1.0);
							r7.zw = -r9.xy * r7.zw + (float2)-1.0;
							r7.zw = r8.zw * r7.zw + r8.xy;
							r8.xy = asfloat((uint2)(((float2)-1.0) < (r7.zw)) * 0xffffffffu);
							r8.zw = -r7.zw + (float2)-1.0;
							r8.zw = r1.ww * r8.zw + r7.zw;
							r7.zw = (asuint(r8.xy) != 0u) ? r7.zw : r8.zw;
							r8.xy = r1.yy * r7.xy;
							r8.zw = -r8.xy;
							r8.xyzw = r8.xyzw + v1.xyxy;
							r9.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r8.xy, 0).xyzw;
							r4.w = _ZBufferParams.z * r9.x + _ZBufferParams.w;
							r9.z = 1.0 / r4.w;
							r10.xyzw = r8.xyzw * _AO_UVToView.xyxy + _AO_UVToView.zwzw;
							r9.xy = r9.zz * r10.xy;
							r9.xyz = -r2.zwx + r9.xyz;
							r8.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r8.zw, 0).xyzw;
							r4.w = _ZBufferParams.z * r8.x + _ZBufferParams.w;
							r8.z = 1.0 / r4.w;
							r8.xy = r8.zz * r10.zw;
							r8.xyz = -r2.zwx + r8.xyz;
							r7.x = dot(r9.xyz, r9.xyz);
							r7.y = dot(r8.xyz, r8.xyz);
							r10.xy = r7.xy + (float2)0.0001;
							r10.xy = rsqrt(r10.xy);
							r9.x = dot(r9.xyz, r3.xyz);
							r9.y = dot(r8.xyz, r3.xyz);
							r8.xy = r10.xy * r9.xy;
							r7.xy = r1.zz * r7.xy;
							r7.xy = min(r7.xy, (float2)1.0);
							r8.zw = -r9.xy * r10.xy + r7.zw;
							r7.xy = r7.xy * r8.zw + r8.xy;
							r8.xy = asfloat((uint2)((r7.zw) < (r7.xy)) * 0xffffffffu);
							r7.zw = -r7.xy + r7.zw;
							r7.zw = r1.ww * r7.zw + r7.xy;
							r7.xy = (asuint(r8.xy) != 0u) ? r7.xy : r7.zw;
							r5.xzw = r3.zxy * r5.xyz + -r6.xyz;
							r4.w = dot(r5.xzw, r5.xzw);
							r4.w = rsqrt(r4.w);
							r5.xzw = r4.www * r5.xzw;
							r6.xyz = r3.zxy * r5.zwx;
							r6.xyz = r3.yzx * r5.wxz + -r6.xyz;
							r4.w = dot(r0.xyw, r5.xzw);
							r5.xzw = -r5.xzw * r4.www + r0.xyw;
							r4.w = dot(r5.xzw, r5.xzw);
							r4.w = sqrt(r4.w);
							r4.w = r4.w + 0.0001;
							r6.w = dot(r5.xzw, r3.xyz);
							r6.w = r6.w / r4.w;
							r6.w = max(r6.w, -1.0);
							r6.w = min(r6.w, 1.0);
							r5.x = dot(r5.xzw, r6.xyz);
							r5.z = asfloat((uint)((0) < (r5.x)) * 0xffffffffu);
							r5.x = asfloat((uint)((r5.x) < (0)) * 0xffffffffu);
							r5.x = asfloat(asint(r5.z) + -asint(r5.x));
							r5.x = (float)asint(r5.x);
							r5.z = -abs(r6.w) + 1.0;
							r5.z = sqrt(r5.z);
							r5.w = abs(r6.w) * -0.0187293 + 0.074261;
							r5.w = r5.w * abs(r6.w) + -0.2121144;
							r5.w = r5.w * abs(r6.w) + 1.5707288;
							r6.x = r5.z * r5.w;
							r6.x = r6.x * -2.0 + 3.1415927;
							r6.y = asfloat((uint)((r6.w) < (-r6.w)) * 0xffffffffu);
							r6.x = asfloat(asuint(r6.y) & asuint(r6.x));
							r5.z = r5.w * r5.z + r6.x;
							r5.w = r5.z * r5.x;
							r6.xy = max(r7.xy, (float2)-1.0);
							r6.xy = min(r6.xy, (float2)1.0);
							r7.xy = -abs(r6.xy) + (float2)1.0;
							r7.xy = sqrt(r7.xy);
							r7.zw = abs(r6.xy) * (float2)-0.0187293 + (float2)0.074261;
							r7.zw = r7.zw * abs(r6.xy) + (float2)-0.2121144;
							r7.zw = r7.zw * abs(r6.xy) + (float2)1.5707288;
							r8.xy = r7.xy * r7.zw;
							r8.xy = r8.xy * (float2)-2.0 + (float2)3.1415927;
							r6.xy = asfloat((uint2)((r6.xy) < (-r6.xy)) * 0xffffffffu);
							r6.xy = asfloat(asuint(r6.xy) & asuint(r8.xy));
							r6.xy = r7.zw * r7.xy + r6.xy;
							r6.x = -r5.x * r5.z + -r6.x;
							r6.x = max(r6.x, -1.5707964);
							r7.x = r5.x * r5.z + r6.x;
							r6.x = -r5.x * r5.z + r6.y;
							r6.x = min(r6.x, 1.5707964);
							r7.y = r5.x * r5.z + r6.x;
							r5.w = sin(r5.w);
							r6.xy = r7.xy + r7.xy;
							r5.xz = -r5.xx * r5.zz + r6.xy;
							r5.xz = cos(r5.xz);
							r5.xz = r6.ww + -r5.xz;
							r5.xz = r6.xy * r5.ww + r5.xz;
							r4.z = r4.z * r4.z + r4.w;
							r4.z = r4.z * 0.25;
							r4.w = r5.z + r5.x;
							r4.w = r4.w + _AO_Bias.x;
							r0.z = r4.z * r4.w + r0.z;
							r3.w = asfloat(asint(r3.w) + 1);
						}
						r2.y = saturate(r0.z * 0.5);
					}
					else
					{
						r2.xy = float2(65504.0, 1.0);
					}
					o0.xy = r2.yx;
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

			Texture2D _CameraDepthTexture; SamplerState sampler_CameraDepthTexture;
			float4 _AO_Target_TexelSize;
			float2 _AO_FadeParams;
			float4 _AO_Levels;
			float _AO_Radius;
			float _AO_ThicknessDecay;
			float4 _AO_FadeValues;
			float4 _AO_UVToView;
			float _AO_HalfProjScale;
			float _AO_TemporalDirections;
			float _AO_TemporalOffsets;
			float _AO_Bias;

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
					float4 r0 = 0;
					o0.xy = v0.xy * (float2)2.0 + (float2)-1.0;
					o0.zw = float2(0, 1.0);
					r0.xy = v0.xy * (float2)2.0 + (float2)-1.0;
					r0.y = r0.y * _ProjectionParams.x;
					r0.xz = r0.xy * (float2)0.5;
					o1.xy = r0.xz + (float2)0.5;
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
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0, r7 = 0, r8 = 0, r9 = 0, r10 = 0, r11 = 0;
					r0.xyzw = -_AO_Target_TexelSize.xyxy * (float4)0.25 + v1.xyxy;
					r1.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r0.zw, 0).xyzw;
					r1.y = _ZBufferParams.z * r1.x + _ZBufferParams.w;
					r2.x = 1.0 / r1.y;
					r1.y = r2.x + -_AO_FadeParams.x;
					r1.y = max(r1.y, 0);
					r1.y = saturate(r1.y * _AO_FadeParams.y);
					r3.x = _AO_Levels.w;
					r3.y = _AO_Radius.x;
					r3.z = _AO_ThicknessDecay.x;
					r4.xyz = -r3.xyz + _AO_FadeValues.xyw;
					r1.yzw = r1.yyy * r4.xyz + r3.xyz;
					r1.x = asfloat((uint)((1e-06) >= (r1.x)) * 0xffffffffu);
					r1.y = asfloat((uint)((r1.y) < (0.0001)) * 0xffffffffu);
					r1.x = asfloat(asuint(r1.y) | asuint(r1.x));
					if (asuint(r1.x) == 0u)
					{
						r1.xy = r0.zw * _AO_UVToView.xy + _AO_UVToView.zw;
						r2.zw = r2.xx * r1.xy;
						r3.xyzw = _AO_Target_TexelSize.xyxy * float4(1.0, 0, -1.0, 0) + r0.zwzw;
						r4.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r3.xy, 0).xyzw;
						r1.x = _ZBufferParams.z * r4.x + _ZBufferParams.w;
						r4.x = 1.0 / r1.x;
						r5.xyzw = r3.xyzw * _AO_UVToView.xyxy + _AO_UVToView.zwzw;
						r4.yz = r4.xx * r5.xy;
						r3.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r3.zw, 0).xyzw;
						r1.x = _ZBufferParams.z * r3.x + _ZBufferParams.w;
						r3.x = 1.0 / r1.x;
						r3.yz = r3.xx * r5.zw;
						r0.xyzw = _AO_Target_TexelSize.xyxy * float4(0, 1.0, 0, -1.0) + r0.xyzw;
						r5.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r0.xy, 0).xyzw;
						r1.x = _ZBufferParams.z * r5.x + _ZBufferParams.w;
						r5.y = 1.0 / r1.x;
						r6.xyzw = r0.xyzw * _AO_UVToView.xyxy + _AO_UVToView.zwzw;
						r5.xz = r5.yy * r6.yx;
						r0.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r0.zw, 0).xyzw;
						r0.x = _ZBufferParams.z * r0.x + _ZBufferParams.w;
						r0.y = 1.0 / r0.x;
						r0.xz = r0.yy * r6.wz;
						r4.xyz = -r2.xzw + r4.xyz;
						r3.xyz = r2.xzw + -r3.xyz;
						r5.xyz = -r2.wxz + r5.xyz;
						r0.xyz = -r0.xyz + r2.wxz;
						r0.w = dot(r4.xyz, r4.xyz);
						r1.x = dot(r3.xyz, r3.xyz);
						r0.w = asfloat((uint)((r0.w) < (r1.x)) * 0xffffffffu);
						r3.xyz = (asuint(r0.www) != 0u) ? r4.xyz : r3.xyz;
						r0.w = dot(r5.xyz, r5.xyz);
						r1.x = dot(r0.xyz, r0.xyz);
						r0.w = asfloat((uint)((r0.w) < (r1.x)) * 0xffffffffu);
						r0.xyz = (asuint(r0.www) != 0u) ? r5.xyz : r0.xyz;
						r4.xyz = r0.xyz * r3.xyz;
						r0.xyz = r3.zxy * r0.yzx + -r4.xyz;
						r0.w = dot(r0.xyz, r0.xyz);
						r0.w = rsqrt(r0.w);
						r0.xyz = r0.www * r0.xyz;
						r0.w = dot(-r2.xzw, -r2.xzw);
						r0.w = rsqrt(r0.w);
						r3.xyz = r0.www * -r2.zwx;
						r0.w = dot(r3.xy, r3.xy);
						r1.x = r1.z * _AO_HalfProjScale.x;
						r1.x = r1.x / r2.x;
						r1.x = min(r1.x, 512.0);
						r1.x = max(r1.x, 3.0);
						r1.y = r1.z * r1.z;
						r1.y = 2.0 / r1.y;
						r1.x = r1.x * 0.25;
						r4.xy = v1.xy * _AO_Target_TexelSize.zw;
						r4.zw = asfloat((int2)(r4.xy));
						r1.z = asfloat(-asint(r4.z) + asint(r4.w));
						r1.z = asfloat(asuint(r1.z) & 0x00000003u);
						r1.z = (float)asint(r1.z);
						r4.xy = trunc(r4.xy);
						r3.w = dot(r4.xy, float2(0.06711056, 0.00583715));
						r3.w = frac(r3.w);
						r3.w = r3.w * 52.982918;
						r3.w = frac(r3.w);
						r3.w = r3.w + _AO_TemporalDirections.x;
						r1.z = r1.z * 0.25 + _AO_TemporalOffsets.x;
						r1.z = frac(r1.z);
						r3.w = r3.w * 1.5707964;
						r4.x = r1.z * r1.x;
						r4.x = max(r4.x, 1.0);
						r5.xyzw = r1.zzzz + float4(1.0, 1.0, 2.0, 2.0);
						r5.xyzw = r1.xxxx * r5.xyzw;
						r5.xyzw = max(r5.xyzw, float4(2.0, 2.0, 3.0, 3.0));
						r6.y = 0;
						r1.xz = (float2)0;
						while (true)
						{
							r4.y = asfloat((uint)((asint(r1.z)) >= (2)) * 0xffffffffu);
							if (asuint(r4.y) != 0u) break;
							r4.y = (float)asint(r1.z);
							r4.y = r4.y * 1.5707964 + r3.w;
							float4 sc94 = 0; sc94.x = sin(r4.y);
							r7.x = cos(r4.y);
							r6.x = sc94.x;
							r6.z = r7.x;
							r4.yzw = r3.yzx * r6.yzx;
							r7.xyz = r3.zxy * r6.xyz;
							r7.xyz = r3.yzx * r6.yzx + -r7.xyz;
							r6.w = dot(-r0.xyz, r7.xyz);
							r6.w = r0.w * r6.w;
							r7.xyzw = r6.zxzx * _AO_Target_TexelSize.xyxy;
							r8.xy = r4.xx * r7.zw;
							r8.zw = -r8.xy;
							r8.xyzw = r8.xyzw + v1.xyxy;
							r9.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r8.xy, 0).xyzw;
							r9.x = _ZBufferParams.z * r9.x + _ZBufferParams.w;
							r9.z = 1.0 / r9.x;
							r10.xyzw = r8.xyzw * _AO_UVToView.xyxy + _AO_UVToView.zwzw;
							r9.xy = r9.zz * r10.xy;
							r9.xyz = -r2.zwx + r9.xyz;
							r8.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r8.zw, 0).xyzw;
							r8.x = _ZBufferParams.z * r8.x + _ZBufferParams.w;
							r8.z = 1.0 / r8.x;
							r8.xy = r8.zz * r10.zw;
							r8.xyz = -r2.zwx + r8.xyz;
							r10.x = dot(r9.xyz, r9.xyz);
							r10.y = dot(r8.xyz, r8.xyz);
							r10.zw = r10.xy + (float2)0.0001;
							r10.zw = rsqrt(r10.zw);
							r9.x = dot(r9.xyz, r3.xyz);
							r9.y = dot(r8.xyz, r3.xyz);
							r8.xy = r10.zw * r9.xy;
							r8.zw = r1.yy * r10.xy;
							r8.zw = min(r8.zw, (float2)1.0);
							r9.xy = -r9.xy * r10.zw + (float2)-1.0;
							r8.xy = r8.zw * r9.xy + r8.xy;
							r8.zw = asfloat((uint2)(((float2)-1.0) < (r8.xy)) * 0xffffffffu);
							r9.xy = -r8.xy + (float2)-1.0;
							r9.xy = r1.ww * r9.xy + r8.xy;
							r8.xy = (asuint(r8.zw) != 0u) ? r8.xy : r9.xy;
							r7.xyzw = r5.xyzw * r7.xyzw;
							r9.xyzw = r7.xyxy * float4(1.0, 1.0, -1.0, -1.0) + v1.xyxy;
							r10.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r9.xy, 0).xyzw;
							r7.x = _ZBufferParams.z * r10.x + _ZBufferParams.w;
							r10.z = 1.0 / r7.x;
							r11.xyzw = r9.xyzw * _AO_UVToView.xyxy + _AO_UVToView.zwzw;
							r10.xy = r10.zz * r11.xy;
							r10.xyz = -r2.zwx + r10.xyz;
							r9.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r9.zw, 0).xyzw;
							r7.x = _ZBufferParams.z * r9.x + _ZBufferParams.w;
							r9.z = 1.0 / r7.x;
							r9.xy = r9.zz * r11.zw;
							r9.xyz = -r2.zwx + r9.xyz;
							r7.x = dot(r10.xyz, r10.xyz);
							r7.y = dot(r9.xyz, r9.xyz);
							r8.zw = r7.xy + (float2)0.0001;
							r8.zw = rsqrt(r8.zw);
							r10.x = dot(r10.xyz, r3.xyz);
							r10.y = dot(r9.xyz, r3.xyz);
							r9.xy = r8.zw * r10.xy;
							r7.xy = r1.yy * r7.xy;
							r7.xy = min(r7.xy, (float2)1.0);
							r8.zw = -r10.xy * r8.zw + r8.xy;
							r7.xy = r7.xy * r8.zw + r9.xy;
							r8.zw = asfloat((uint2)((r8.xy) < (r7.xy)) * 0xffffffffu);
							r8.xy = -r7.xy + r8.xy;
							r8.xy = r1.ww * r8.xy + r7.xy;
							r7.xy = (asuint(r8.zw) != 0u) ? r7.xy : r8.xy;
							r8.xyzw = r7.zwzw * float4(1.0, 1.0, -1.0, -1.0) + v1.xyxy;
							r9.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r8.xy, 0).xyzw;
							r7.z = _ZBufferParams.z * r9.x + _ZBufferParams.w;
							r9.z = 1.0 / r7.z;
							r10.xyzw = r8.xyzw * _AO_UVToView.xyxy + _AO_UVToView.zwzw;
							r9.xy = r9.zz * r10.xy;
							r9.xyz = -r2.zwx + r9.xyz;
							r8.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r8.zw, 0).xyzw;
							r7.z = _ZBufferParams.z * r8.x + _ZBufferParams.w;
							r8.z = 1.0 / r7.z;
							r8.xy = r8.zz * r10.zw;
							r8.xyz = -r2.zwx + r8.xyz;
							r10.x = dot(r9.xyz, r9.xyz);
							r10.y = dot(r8.xyz, r8.xyz);
							r7.zw = r10.xy + (float2)0.0001;
							r7.zw = rsqrt(r7.zw);
							r9.x = dot(r9.xyz, r3.xyz);
							r9.y = dot(r8.xyz, r3.xyz);
							r8.xy = r7.zw * r9.xy;
							r8.zw = r1.yy * r10.xy;
							r8.zw = min(r8.zw, (float2)1.0);
							r7.zw = -r9.xy * r7.zw + r7.xy;
							r7.zw = r8.zw * r7.zw + r8.xy;
							r8.xy = asfloat((uint2)((r7.xy) < (r7.zw)) * 0xffffffffu);
							r7.xy = -r7.zw + r7.xy;
							r7.xy = r1.ww * r7.xy + r7.zw;
							r7.xy = (asuint(r8.xy) != 0u) ? r7.zw : r7.xy;
							r4.yzw = r3.zxy * r6.xyz + -r4.yzw;
							r6.x = dot(r4.yzw, r4.yzw);
							r6.x = rsqrt(r6.x);
							r4.yzw = r4.yzw * r6.xxx;
							r8.xyz = r3.zxy * r4.zwy;
							r8.xyz = r3.yzx * r4.wyz + -r8.xyz;
							r6.x = dot(-r0.xyz, r4.yzw);
							r4.yzw = -r4.yzw * r6.xxx + -r0.xyz;
							r6.x = dot(r4.yzw, r4.yzw);
							r6.x = sqrt(r6.x);
							r6.x = r6.x + 0.0001;
							r6.z = dot(r4.yzw, r3.xyz);
							r6.z = r6.z / r6.x;
							r6.z = max(r6.z, -1.0);
							r6.z = min(r6.z, 1.0);
							r4.y = dot(r4.yzw, r8.xyz);
							r4.z = asfloat((uint)((0) < (r4.y)) * 0xffffffffu);
							r4.y = asfloat((uint)((r4.y) < (0)) * 0xffffffffu);
							r4.y = asfloat(asint(r4.z) + -asint(r4.y));
							r4.y = (float)asint(r4.y);
							r4.z = -abs(r6.z) + 1.0;
							r4.z = sqrt(r4.z);
							r4.w = abs(r6.z) * -0.0187293 + 0.074261;
							r4.w = r4.w * abs(r6.z) + -0.2121144;
							r4.w = r4.w * abs(r6.z) + 1.5707288;
							r7.z = r4.z * r4.w;
							r7.z = r7.z * -2.0 + 3.1415927;
							r7.w = asfloat((uint)((r6.z) < (-r6.z)) * 0xffffffffu);
							r7.z = asfloat(asuint(r7.w) & asuint(r7.z));
							r4.z = r4.w * r4.z + r7.z;
							r4.w = r4.z * r4.y;
							r7.xy = max(r7.xy, (float2)-1.0);
							r7.xy = min(r7.xy, (float2)1.0);
							r7.zw = -abs(r7.xy) + (float2)1.0;
							r7.zw = sqrt(r7.zw);
							r8.xy = abs(r7.xy) * (float2)-0.0187293 + (float2)0.074261;
							r8.xy = r8.xy * abs(r7.xy) + (float2)-0.2121144;
							r8.xy = r8.xy * abs(r7.xy) + (float2)1.5707288;
							r8.zw = r7.zw * r8.xy;
							r8.zw = r8.zw * (float2)-2.0 + (float2)3.1415927;
							r7.xy = asfloat((uint2)((r7.xy) < (-r7.xy)) * 0xffffffffu);
							r7.xy = asfloat(asuint(r7.xy) & asuint(r8.zw));
							r7.xy = r8.xy * r7.zw + r7.xy;
							r7.x = -r4.y * r4.z + -r7.x;
							r7.x = max(r7.x, -1.5707964);
							r8.x = r4.y * r4.z + r7.x;
							r7.x = -r4.y * r4.z + r7.y;
							r7.x = min(r7.x, 1.5707964);
							r8.y = r4.y * r4.z + r7.x;
							r4.w = sin(r4.w);
							r7.xy = r8.xy + r8.xy;
							r4.yz = -r4.yy * r4.zz + r7.xy;
							r4.yz = cos(r4.yz);
							r4.yz = r6.zz + -r4.yz;
							r4.yz = r7.xy * r4.ww + r4.yz;
							r4.w = r6.w * r6.w + r6.x;
							r4.w = r4.w * 0.25;
							r4.y = r4.z + r4.y;
							r4.y = r4.y + _AO_Bias.x;
							r1.x = r4.w * r4.y + r1.x;
							r1.z = asfloat(asint(r1.z) + 1);
						}
						r2.y = saturate(r1.x * 0.5);
					}
					else
					{
						r2.xy = float2(65504.0, 1.0);
					}
					o0.xy = r2.yx;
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

			Texture2D _CameraDepthTexture; SamplerState sampler_CameraDepthTexture;
			Texture2D _CameraDepthNormalsTexture; SamplerState sampler_CameraDepthNormalsTexture;
			float4 _AO_Target_TexelSize;
			float2 _AO_FadeParams;
			float4 _AO_Levels;
			float _AO_Radius;
			float _AO_ThicknessDecay;
			float4 _AO_FadeValues;
			float4 _AO_UVToView;
			float _AO_HalfProjScale;
			float _AO_TemporalDirections;
			float _AO_TemporalOffsets;
			float _AO_Bias;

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
					float4 r0 = 0;
					o0.xy = v0.xy * (float2)2.0 + (float2)-1.0;
					o0.zw = float2(0, 1.0);
					r0.xy = v0.xy * (float2)2.0 + (float2)-1.0;
					r0.y = r0.y * _ProjectionParams.x;
					r0.xz = r0.xy * (float2)0.5;
					o1.xy = r0.xz + (float2)0.5;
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
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0, r7 = 0, r8 = 0, r9 = 0, r10 = 0, r11 = 0;
					r0.xy = -_AO_Target_TexelSize.xy * (float2)0.25 + v1.xy;
					r1.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r0.xy, 0).xyzw;
					r0.z = _ZBufferParams.z * r1.x + _ZBufferParams.w;
					r2.x = 1.0 / r0.z;
					r0.z = r2.x + -_AO_FadeParams.x;
					r0.z = max(r0.z, 0);
					r0.z = saturate(r0.z * _AO_FadeParams.y);
					r3.x = _AO_Levels.w;
					r3.y = _AO_Radius.x;
					r3.z = _AO_ThicknessDecay.x;
					r1.yzw = -r3.xyz + _AO_FadeValues.xyw;
					r1.yzw = r0.zzz * r1.yzw + r3.xyz;
					r0.z = asfloat((uint)((1e-06) >= (r1.x)) * 0xffffffffu);
					r0.w = asfloat((uint)((r1.y) < (0.0001)) * 0xffffffffu);
					r0.z = asfloat(asuint(r0.w) | asuint(r0.z));
					if (asuint(r0.z) == 0u)
					{
						r0.zw = r0.xy * _AO_UVToView.xy + _AO_UVToView.zw;
						r2.zw = r2.xx * r0.zw;
						r0.xyzw = _CameraDepthNormalsTexture.Sample(sampler_CameraDepthNormalsTexture, r0.xy).xyzw;
						r0.xyz = r0.xyz * float3(3.5554, 3.5554, 0) + float3(-1.7777, -1.7777, 1.0);
						r0.z = dot(r0.xyz, r0.xyz);
						r0.z = 2.0 / r0.z;
						r3.xy = r0.xy * r0.zz;
						r0.x = r0.z + -1.0;
						r3.z = -r0.x;
						r0.x = dot(-r2.xzw, -r2.xzw);
						r0.x = rsqrt(r0.x);
						r0.xyz = r0.xxx * -r2.zwx;
						r0.w = dot(r0.xy, r0.xy);
						r1.x = r1.z * _AO_HalfProjScale.x;
						r1.x = r1.x / r2.x;
						r1.x = min(r1.x, 512.0);
						r1.x = max(r1.x, 3.0);
						r1.y = r1.z * r1.z;
						r1.y = 2.0 / r1.y;
						r1.x = r1.x * 0.25;
						r4.xy = v1.xy * _AO_Target_TexelSize.zw;
						r4.zw = asfloat((int2)(r4.xy));
						r1.z = asfloat(-asint(r4.z) + asint(r4.w));
						r1.z = asfloat(asuint(r1.z) & 0x00000003u);
						r1.z = (float)asint(r1.z);
						r4.xy = trunc(r4.xy);
						r3.w = dot(r4.xy, float2(0.06711056, 0.00583715));
						r3.w = frac(r3.w);
						r3.w = r3.w * 52.982918;
						r3.w = frac(r3.w);
						r3.w = r3.w + _AO_TemporalDirections.x;
						r1.z = r1.z * 0.25 + _AO_TemporalOffsets.x;
						r1.z = frac(r1.z);
						r3.w = r3.w * 1.5707964;
						r4.x = r1.z * r1.x;
						r4.x = max(r4.x, 1.0);
						r5.xyzw = r1.zzzz + float4(1.0, 1.0, 2.0, 2.0);
						r5.xyzw = r1.xxxx * r5.xyzw;
						r5.xyzw = max(r5.xyzw, float4(2.0, 2.0, 3.0, 3.0));
						r6.y = 0;
						r1.xz = (float2)0;
						while (true)
						{
							r4.y = asfloat((uint)((asint(r1.z)) >= (2)) * 0xffffffffu);
							if (asuint(r4.y) != 0u) break;
							r4.y = (float)asint(r1.z);
							r4.y = r4.y * 1.5707964 + r3.w;
							float4 sc64 = 0; sc64.x = sin(r4.y);
							r7.x = cos(r4.y);
							r6.x = sc64.x;
							r6.z = r7.x;
							r4.yzw = r0.yzx * r6.yzx;
							r7.xyz = r0.zxy * r6.xyz;
							r7.xyz = r0.yzx * r6.yzx + -r7.xyz;
							r6.w = dot(r3.xyz, r7.xyz);
							r6.w = r0.w * r6.w;
							r7.xyzw = r6.zxzx * _AO_Target_TexelSize.xyxy;
							r8.xy = r4.xx * r7.zw;
							r8.zw = -r8.xy;
							r8.xyzw = r8.xyzw + v1.xyxy;
							r9.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r8.xy, 0).xyzw;
							r9.x = _ZBufferParams.z * r9.x + _ZBufferParams.w;
							r9.z = 1.0 / r9.x;
							r10.xyzw = r8.xyzw * _AO_UVToView.xyxy + _AO_UVToView.zwzw;
							r9.xy = r9.zz * r10.xy;
							r9.xyz = -r2.zwx + r9.xyz;
							r8.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r8.zw, 0).xyzw;
							r8.x = _ZBufferParams.z * r8.x + _ZBufferParams.w;
							r8.z = 1.0 / r8.x;
							r8.xy = r8.zz * r10.zw;
							r8.xyz = -r2.zwx + r8.xyz;
							r10.x = dot(r9.xyz, r9.xyz);
							r10.y = dot(r8.xyz, r8.xyz);
							r10.zw = r10.xy + (float2)0.0001;
							r10.zw = rsqrt(r10.zw);
							r9.x = dot(r9.xyz, r0.xyz);
							r9.y = dot(r8.xyz, r0.xyz);
							r8.xy = r10.zw * r9.xy;
							r8.zw = r1.yy * r10.xy;
							r8.zw = min(r8.zw, (float2)1.0);
							r9.xy = -r9.xy * r10.zw + (float2)-1.0;
							r8.xy = r8.zw * r9.xy + r8.xy;
							r8.zw = asfloat((uint2)(((float2)-1.0) < (r8.xy)) * 0xffffffffu);
							r9.xy = -r8.xy + (float2)-1.0;
							r9.xy = r1.ww * r9.xy + r8.xy;
							r8.xy = (asuint(r8.zw) != 0u) ? r8.xy : r9.xy;
							r7.xyzw = r5.xyzw * r7.xyzw;
							r9.xyzw = r7.xyxy * float4(1.0, 1.0, -1.0, -1.0) + v1.xyxy;
							r10.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r9.xy, 0).xyzw;
							r7.x = _ZBufferParams.z * r10.x + _ZBufferParams.w;
							r10.z = 1.0 / r7.x;
							r11.xyzw = r9.xyzw * _AO_UVToView.xyxy + _AO_UVToView.zwzw;
							r10.xy = r10.zz * r11.xy;
							r10.xyz = -r2.zwx + r10.xyz;
							r9.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r9.zw, 0).xyzw;
							r7.x = _ZBufferParams.z * r9.x + _ZBufferParams.w;
							r9.z = 1.0 / r7.x;
							r9.xy = r9.zz * r11.zw;
							r9.xyz = -r2.zwx + r9.xyz;
							r7.x = dot(r10.xyz, r10.xyz);
							r7.y = dot(r9.xyz, r9.xyz);
							r8.zw = r7.xy + (float2)0.0001;
							r8.zw = rsqrt(r8.zw);
							r10.x = dot(r10.xyz, r0.xyz);
							r10.y = dot(r9.xyz, r0.xyz);
							r9.xy = r8.zw * r10.xy;
							r7.xy = r1.yy * r7.xy;
							r7.xy = min(r7.xy, (float2)1.0);
							r8.zw = -r10.xy * r8.zw + r8.xy;
							r7.xy = r7.xy * r8.zw + r9.xy;
							r8.zw = asfloat((uint2)((r8.xy) < (r7.xy)) * 0xffffffffu);
							r8.xy = -r7.xy + r8.xy;
							r8.xy = r1.ww * r8.xy + r7.xy;
							r7.xy = (asuint(r8.zw) != 0u) ? r7.xy : r8.xy;
							r8.xyzw = r7.zwzw * float4(1.0, 1.0, -1.0, -1.0) + v1.xyxy;
							r9.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r8.xy, 0).xyzw;
							r7.z = _ZBufferParams.z * r9.x + _ZBufferParams.w;
							r9.z = 1.0 / r7.z;
							r10.xyzw = r8.xyzw * _AO_UVToView.xyxy + _AO_UVToView.zwzw;
							r9.xy = r9.zz * r10.xy;
							r9.xyz = -r2.zwx + r9.xyz;
							r8.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r8.zw, 0).xyzw;
							r7.z = _ZBufferParams.z * r8.x + _ZBufferParams.w;
							r8.z = 1.0 / r7.z;
							r8.xy = r8.zz * r10.zw;
							r8.xyz = -r2.zwx + r8.xyz;
							r10.x = dot(r9.xyz, r9.xyz);
							r10.y = dot(r8.xyz, r8.xyz);
							r7.zw = r10.xy + (float2)0.0001;
							r7.zw = rsqrt(r7.zw);
							r9.x = dot(r9.xyz, r0.xyz);
							r9.y = dot(r8.xyz, r0.xyz);
							r8.xy = r7.zw * r9.xy;
							r8.zw = r1.yy * r10.xy;
							r8.zw = min(r8.zw, (float2)1.0);
							r7.zw = -r9.xy * r7.zw + r7.xy;
							r7.zw = r8.zw * r7.zw + r8.xy;
							r8.xy = asfloat((uint2)((r7.xy) < (r7.zw)) * 0xffffffffu);
							r7.xy = -r7.zw + r7.xy;
							r7.xy = r1.ww * r7.xy + r7.zw;
							r7.xy = (asuint(r8.xy) != 0u) ? r7.zw : r7.xy;
							r4.yzw = r0.zxy * r6.xyz + -r4.yzw;
							r6.x = dot(r4.yzw, r4.yzw);
							r6.x = rsqrt(r6.x);
							r4.yzw = r4.yzw * r6.xxx;
							r8.xyz = r0.zxy * r4.zwy;
							r8.xyz = r0.yzx * r4.wyz + -r8.xyz;
							r6.x = dot(r3.xyz, r4.yzw);
							r4.yzw = -r4.yzw * r6.xxx + r3.xyz;
							r6.x = dot(r4.yzw, r4.yzw);
							r6.x = sqrt(r6.x);
							r6.x = r6.x + 0.0001;
							r6.z = dot(r4.yzw, r0.xyz);
							r6.z = r6.z / r6.x;
							r6.z = max(r6.z, -1.0);
							r6.z = min(r6.z, 1.0);
							r4.y = dot(r4.yzw, r8.xyz);
							r4.z = asfloat((uint)((0) < (r4.y)) * 0xffffffffu);
							r4.y = asfloat((uint)((r4.y) < (0)) * 0xffffffffu);
							r4.y = asfloat(asint(r4.z) + -asint(r4.y));
							r4.y = (float)asint(r4.y);
							r4.z = -abs(r6.z) + 1.0;
							r4.z = sqrt(r4.z);
							r4.w = abs(r6.z) * -0.0187293 + 0.074261;
							r4.w = r4.w * abs(r6.z) + -0.2121144;
							r4.w = r4.w * abs(r6.z) + 1.5707288;
							r7.z = r4.z * r4.w;
							r7.z = r7.z * -2.0 + 3.1415927;
							r7.w = asfloat((uint)((r6.z) < (-r6.z)) * 0xffffffffu);
							r7.z = asfloat(asuint(r7.w) & asuint(r7.z));
							r4.z = r4.w * r4.z + r7.z;
							r4.w = r4.z * r4.y;
							r7.xy = max(r7.xy, (float2)-1.0);
							r7.xy = min(r7.xy, (float2)1.0);
							r7.zw = -abs(r7.xy) + (float2)1.0;
							r7.zw = sqrt(r7.zw);
							r8.xy = abs(r7.xy) * (float2)-0.0187293 + (float2)0.074261;
							r8.xy = r8.xy * abs(r7.xy) + (float2)-0.2121144;
							r8.xy = r8.xy * abs(r7.xy) + (float2)1.5707288;
							r8.zw = r7.zw * r8.xy;
							r8.zw = r8.zw * (float2)-2.0 + (float2)3.1415927;
							r7.xy = asfloat((uint2)((r7.xy) < (-r7.xy)) * 0xffffffffu);
							r7.xy = asfloat(asuint(r7.xy) & asuint(r8.zw));
							r7.xy = r8.xy * r7.zw + r7.xy;
							r7.x = -r4.y * r4.z + -r7.x;
							r7.x = max(r7.x, -1.5707964);
							r8.x = r4.y * r4.z + r7.x;
							r7.x = -r4.y * r4.z + r7.y;
							r7.x = min(r7.x, 1.5707964);
							r8.y = r4.y * r4.z + r7.x;
							r4.w = sin(r4.w);
							r7.xy = r8.xy + r8.xy;
							r4.yz = -r4.yy * r4.zz + r7.xy;
							r4.yz = cos(r4.yz);
							r4.yz = r6.zz + -r4.yz;
							r4.yz = r7.xy * r4.ww + r4.yz;
							r4.w = r6.w * r6.w + r6.x;
							r4.w = r4.w * 0.25;
							r4.y = r4.z + r4.y;
							r4.y = r4.y + _AO_Bias.x;
							r1.x = r4.w * r4.y + r1.x;
							r1.z = asfloat(asint(r1.z) + 1);
						}
						r2.y = saturate(r1.x * 0.5);
					}
					else
					{
						r2.xy = float2(65504.0, 1.0);
					}
					o0.xy = r2.yx;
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

			Texture2D _CameraDepthTexture; SamplerState sampler_CameraDepthTexture;
			Texture2D _AO_GBufferNormals; SamplerState sampler_AO_GBufferNormals;
			float4 _AO_Target_TexelSize;
			float2 _AO_FadeParams;
			float4 _AO_Levels;
			float _AO_Radius;
			float _AO_ThicknessDecay;
			float4 _AO_FadeValues;
			float4 _AO_UVToView;
			float4x4 _AO_CameraViewLeft;
			float _AO_HalfProjScale;
			float _AO_TemporalDirections;
			float _AO_TemporalOffsets;
			float _AO_Bias;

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
					float4 r0 = 0;
					o0.xy = v0.xy * (float2)2.0 + (float2)-1.0;
					o0.zw = float2(0, 1.0);
					r0.xy = v0.xy * (float2)2.0 + (float2)-1.0;
					r0.y = r0.y * _ProjectionParams.x;
					r0.xz = r0.xy * (float2)0.5;
					o1.xy = r0.xz + (float2)0.5;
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
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0, r7 = 0, r8 = 0, r9 = 0, r10 = 0, r11 = 0;
					r0.xy = -_AO_Target_TexelSize.xy * (float2)0.25 + v1.xy;
					r1.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r0.xy, 0).xyzw;
					r0.z = _ZBufferParams.z * r1.x + _ZBufferParams.w;
					r2.x = 1.0 / r0.z;
					r0.z = r2.x + -_AO_FadeParams.x;
					r0.z = max(r0.z, 0);
					r0.z = saturate(r0.z * _AO_FadeParams.y);
					r3.x = _AO_Levels.w;
					r3.y = _AO_Radius.x;
					r3.z = _AO_ThicknessDecay.x;
					r1.yzw = -r3.xyz + _AO_FadeValues.xyw;
					r1.yzw = r0.zzz * r1.yzw + r3.xyz;
					r0.z = asfloat((uint)((1e-06) >= (r1.x)) * 0xffffffffu);
					r0.w = asfloat((uint)((r1.y) < (0.0001)) * 0xffffffffu);
					r0.z = asfloat(asuint(r0.w) | asuint(r0.z));
					if (asuint(r0.z) == 0u)
					{
						r0.zw = r0.xy * _AO_UVToView.xy + _AO_UVToView.zw;
						r2.zw = r2.xx * r0.zw;
						r0.xyzw = _AO_GBufferNormals.Sample(sampler_AO_GBufferNormals, r0.xy).xyzw;
						r0.xyz = r0.xyz * (float3)2.0 + (float3)-1.0;
						r3.xyz = r0.yyy * transpose(_AO_CameraViewLeft)[1].xyz;
						r0.xyw = transpose(_AO_CameraViewLeft)[0].xyz * r0.xxx + r3.xyz;
						r0.xyz = transpose(_AO_CameraViewLeft)[2].xyz * r0.zzz + r0.xyw;
						r0.w = dot(r0.xyz, r0.xyz);
						r0.w = rsqrt(r0.w);
						r0.xyz = r0.www * r0.xyz;
						r1.x = dot(-r2.xzw, -r2.xzw);
						r1.x = rsqrt(r1.x);
						r3.xyz = r1.xxx * -r2.zwx;
						r1.x = dot(r3.xy, r3.xy);
						r1.y = r1.z * _AO_HalfProjScale.x;
						r1.y = r1.y / r2.x;
						r1.y = min(r1.y, 512.0);
						r1.y = max(r1.y, 3.0);
						r1.z = r1.z * r1.z;
						r1.z = 2.0 / r1.z;
						r1.y = r1.y * 0.25;
						r4.xy = v1.xy * _AO_Target_TexelSize.zw;
						r4.zw = asfloat((int2)(r4.xy));
						r3.w = asfloat(-asint(r4.z) + asint(r4.w));
						r3.w = asfloat(asuint(r3.w) & 0x00000003u);
						r3.w = (float)asint(r3.w);
						r4.xy = trunc(r4.xy);
						r4.x = dot(r4.xy, float2(0.06711056, 0.00583715));
						r4.x = frac(r4.x);
						r4.x = r4.x * 52.982918;
						r4.x = frac(r4.x);
						r4.x = r4.x + _AO_TemporalDirections.x;
						r3.w = r3.w * 0.25 + _AO_TemporalOffsets.x;
						r3.w = frac(r3.w);
						r4.x = r4.x * 1.5707964;
						r4.y = r1.y * r3.w;
						r4.y = max(r4.y, 1.0);
						r5.xyzw = r3.wwww + float4(1.0, 1.0, 2.0, 2.0);
						r5.xyzw = r1.yyyy * r5.xyzw;
						r5.xyzw = max(r5.xyzw, float4(2.0, 2.0, 3.0, 3.0));
						r6.y = 0;
						r0.w = -r0.z;
						r0.z = 0;
						r1.y = 0;
						while (true)
						{
							r3.w = asfloat((uint)((asint(r1.y)) >= (2)) * 0xffffffffu);
							if (asuint(r3.w) != 0u) break;
							r3.w = (float)asint(r1.y);
							r3.w = r3.w * 1.5707964 + r4.x;
							float4 sc67 = 0; sc67.x = sin(r3.w);
							r7.x = cos(r3.w);
							r6.x = sc67.x;
							r6.z = r7.x;
							r7.xyz = r3.yzx * r6.yzx;
							r8.xyz = r3.zxy * r6.xyz;
							r8.xyz = r3.yzx * r6.yzx + -r8.xyz;
							r3.w = dot(r0.xyw, r8.xyz);
							r3.w = r1.x * r3.w;
							r8.xyzw = r6.zxzx * _AO_Target_TexelSize.xyxy;
							r9.xy = r4.yy * r8.zw;
							r9.zw = -r9.xy;
							r9.xyzw = r9.xyzw + v1.xyxy;
							r10.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r9.xy, 0).xyzw;
							r4.z = _ZBufferParams.z * r10.x + _ZBufferParams.w;
							r10.z = 1.0 / r4.z;
							r11.xyzw = r9.xyzw * _AO_UVToView.xyxy + _AO_UVToView.zwzw;
							r10.xy = r10.zz * r11.xy;
							r10.xyz = -r2.zwx + r10.xyz;
							r9.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r9.zw, 0).xyzw;
							r4.z = _ZBufferParams.z * r9.x + _ZBufferParams.w;
							r9.z = 1.0 / r4.z;
							r9.xy = r9.zz * r11.zw;
							r9.xyz = -r2.zwx + r9.xyz;
							r11.x = dot(r10.xyz, r10.xyz);
							r11.y = dot(r9.xyz, r9.xyz);
							r4.zw = r11.xy + (float2)0.0001;
							r4.zw = rsqrt(r4.zw);
							r10.x = dot(r10.xyz, r3.xyz);
							r10.y = dot(r9.xyz, r3.xyz);
							r9.xy = r4.zw * r10.xy;
							r9.zw = r1.zz * r11.xy;
							r9.zw = min(r9.zw, (float2)1.0);
							r4.zw = -r10.xy * r4.zw + (float2)-1.0;
							r4.zw = r9.zw * r4.zw + r9.xy;
							r9.xy = asfloat((uint2)(((float2)-1.0) < (r4.zw)) * 0xffffffffu);
							r9.zw = -r4.zw + (float2)-1.0;
							r9.zw = r1.ww * r9.zw + r4.zw;
							r4.zw = (asuint(r9.xy) != 0u) ? r4.zw : r9.zw;
							r8.xyzw = r5.xyzw * r8.xyzw;
							r9.xyzw = r8.xyxy * float4(1.0, 1.0, -1.0, -1.0) + v1.xyxy;
							r10.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r9.xy, 0).xyzw;
							r6.w = _ZBufferParams.z * r10.x + _ZBufferParams.w;
							r10.z = 1.0 / r6.w;
							r11.xyzw = r9.xyzw * _AO_UVToView.xyxy + _AO_UVToView.zwzw;
							r10.xy = r10.zz * r11.xy;
							r10.xyz = -r2.zwx + r10.xyz;
							r9.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r9.zw, 0).xyzw;
							r6.w = _ZBufferParams.z * r9.x + _ZBufferParams.w;
							r9.z = 1.0 / r6.w;
							r9.xy = r9.zz * r11.zw;
							r9.xyz = -r2.zwx + r9.xyz;
							r8.x = dot(r10.xyz, r10.xyz);
							r8.y = dot(r9.xyz, r9.xyz);
							r11.xy = r8.xy + (float2)0.0001;
							r11.xy = rsqrt(r11.xy);
							r10.x = dot(r10.xyz, r3.xyz);
							r10.y = dot(r9.xyz, r3.xyz);
							r9.xy = r11.xy * r10.xy;
							r8.xy = r1.zz * r8.xy;
							r8.xy = min(r8.xy, (float2)1.0);
							r9.zw = -r10.xy * r11.xy + r4.zw;
							r8.xy = r8.xy * r9.zw + r9.xy;
							r9.xy = asfloat((uint2)((r4.zw) < (r8.xy)) * 0xffffffffu);
							r4.zw = r4.zw + -r8.xy;
							r4.zw = r1.ww * r4.zw + r8.xy;
							r4.zw = (asuint(r9.xy) != 0u) ? r8.xy : r4.zw;
							r8.xyzw = r8.zwzw * float4(1.0, 1.0, -1.0, -1.0) + v1.xyxy;
							r9.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r8.xy, 0).xyzw;
							r6.w = _ZBufferParams.z * r9.x + _ZBufferParams.w;
							r9.z = 1.0 / r6.w;
							r10.xyzw = r8.xyzw * _AO_UVToView.xyxy + _AO_UVToView.zwzw;
							r9.xy = r9.zz * r10.xy;
							r9.xyz = -r2.zwx + r9.xyz;
							r8.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r8.zw, 0).xyzw;
							r6.w = _ZBufferParams.z * r8.x + _ZBufferParams.w;
							r8.z = 1.0 / r6.w;
							r8.xy = r8.zz * r10.zw;
							r8.xyz = -r2.zwx + r8.xyz;
							r10.x = dot(r9.xyz, r9.xyz);
							r10.y = dot(r8.xyz, r8.xyz);
							r10.zw = r10.xy + (float2)0.0001;
							r10.zw = rsqrt(r10.zw);
							r9.x = dot(r9.xyz, r3.xyz);
							r9.y = dot(r8.xyz, r3.xyz);
							r8.xy = r10.zw * r9.xy;
							r8.zw = r1.zz * r10.xy;
							r8.zw = min(r8.zw, (float2)1.0);
							r9.xy = -r9.xy * r10.zw + r4.zw;
							r8.xy = r8.zw * r9.xy + r8.xy;
							r8.zw = asfloat((uint2)((r4.zw) < (r8.xy)) * 0xffffffffu);
							r4.zw = r4.zw + -r8.xy;
							r4.zw = r1.ww * r4.zw + r8.xy;
							r4.zw = (asuint(r8.zw) != 0u) ? r8.xy : r4.zw;
							r6.xzw = r3.zxy * r6.xyz + -r7.xyz;
							r7.x = dot(r6.xzw, r6.xzw);
							r7.x = rsqrt(r7.x);
							r6.xzw = r6.xzw * r7.xxx;
							r7.xyz = r3.zxy * r6.zwx;
							r7.xyz = r3.yzx * r6.wxz + -r7.xyz;
							r7.w = dot(r0.xyw, r6.xzw);
							r6.xzw = -r6.xzw * r7.www + r0.xyw;
							r7.w = dot(r6.xzw, r6.xzw);
							r7.w = sqrt(r7.w);
							r7.w = r7.w + 0.0001;
							r8.x = dot(r6.xzw, r3.xyz);
							r8.x = r8.x / r7.w;
							r8.x = max(r8.x, -1.0);
							r8.x = min(r8.x, 1.0);
							r6.x = dot(r6.xzw, r7.xyz);
							r6.z = asfloat((uint)((0) < (r6.x)) * 0xffffffffu);
							r6.x = asfloat((uint)((r6.x) < (0)) * 0xffffffffu);
							r6.x = asfloat(asint(r6.z) + -asint(r6.x));
							r6.x = (float)asint(r6.x);
							r6.z = -abs(r8.x) + 1.0;
							r6.z = sqrt(r6.z);
							r6.w = abs(r8.x) * -0.0187293 + 0.074261;
							r6.w = r6.w * abs(r8.x) + -0.2121144;
							r6.w = r6.w * abs(r8.x) + 1.5707288;
							r7.x = r6.z * r6.w;
							r7.x = r7.x * -2.0 + 3.1415927;
							r7.y = asfloat((uint)((r8.x) < (-r8.x)) * 0xffffffffu);
							r7.x = asfloat(asuint(r7.y) & asuint(r7.x));
							r6.z = r6.w * r6.z + r7.x;
							r6.w = r6.z * r6.x;
							r4.zw = max(r4.zw, (float2)-1.0);
							r4.zw = min(r4.zw, (float2)1.0);
							r7.xy = -abs(r4.zw) + (float2)1.0;
							r7.xy = sqrt(r7.xy);
							r8.yz = abs(r4.zw) * (float2)-0.0187293 + (float2)0.074261;
							r8.yz = r8.yz * abs(r4.zw) + (float2)-0.2121144;
							r8.yz = r8.yz * abs(r4.zw) + (float2)1.5707288;
							r9.xy = r7.xy * r8.yz;
							r9.xy = r9.xy * (float2)-2.0 + (float2)3.1415927;
							r4.zw = asfloat((uint2)((r4.zw) < (-r4.zw)) * 0xffffffffu);
							r4.zw = asfloat(asuint(r4.zw) & asuint(r9.xy));
							r4.zw = r8.yz * r7.xy + r4.zw;
							r4.z = -r6.x * r6.z + -r4.z;
							r4.z = max(r4.z, -1.5707964);
							r7.x = r6.x * r6.z + r4.z;
							r4.z = -r6.x * r6.z + r4.w;
							r4.z = min(r4.z, 1.5707964);
							r7.y = r6.x * r6.z + r4.z;
							r4.z = sin(r6.w);
							r7.xy = r7.xy + r7.xy;
							r6.xz = -r6.xx * r6.zz + r7.xy;
							r6.xz = cos(r6.xz);
							r6.xz = r8.xx + -r6.xz;
							r4.zw = r7.xy * r4.zz + r6.xz;
							r3.w = r3.w * r3.w + r7.w;
							r3.w = r3.w * 0.25;
							r4.z = r4.w + r4.z;
							r4.z = r4.z + _AO_Bias.x;
							r0.z = r3.w * r4.z + r0.z;
							r1.y = asfloat(asint(r1.y) + 1);
						}
						r2.y = saturate(r0.z * 0.5);
					}
					else
					{
						r2.xy = float2(65504.0, 1.0);
					}
					o0.xy = r2.yx;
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

			Texture2D _CameraDepthTexture; SamplerState sampler_CameraDepthTexture;
			Texture2D _AO_GBufferNormals; SamplerState sampler_AO_GBufferNormals;
			float4 _AO_Target_TexelSize;
			float2 _AO_FadeParams;
			float4 _AO_Levels;
			float _AO_Radius;
			float _AO_ThicknessDecay;
			float4 _AO_FadeValues;
			float4 _AO_UVToView;
			float4x4 _AO_CameraViewLeft;
			float _AO_HalfProjScale;
			float _AO_TemporalDirections;
			float _AO_TemporalOffsets;
			float _AO_Bias;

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
					float4 r0 = 0;
					o0.xy = v0.xy * (float2)2.0 + (float2)-1.0;
					o0.zw = float2(0, 1.0);
					r0.xy = v0.xy * (float2)2.0 + (float2)-1.0;
					r0.y = r0.y * _ProjectionParams.x;
					r0.xz = r0.xy * (float2)0.5;
					o1.xy = r0.xz + (float2)0.5;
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
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0, r7 = 0, r8 = 0, r9 = 0, r10 = 0, r11 = 0;
					r0.xy = -_AO_Target_TexelSize.xy * (float2)0.25 + v1.xy;
					r1.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r0.xy, 0).xyzw;
					r0.z = _ZBufferParams.z * r1.x + _ZBufferParams.w;
					r2.x = 1.0 / r0.z;
					r0.z = r2.x + -_AO_FadeParams.x;
					r0.z = max(r0.z, 0);
					r0.z = saturate(r0.z * _AO_FadeParams.y);
					r3.x = _AO_Levels.w;
					r3.y = _AO_Radius.x;
					r3.z = _AO_ThicknessDecay.x;
					r1.yzw = -r3.xyz + _AO_FadeValues.xyw;
					r1.yzw = r0.zzz * r1.yzw + r3.xyz;
					r0.z = asfloat((uint)((1e-06) >= (r1.x)) * 0xffffffffu);
					r0.w = asfloat((uint)((r1.y) < (0.0001)) * 0xffffffffu);
					r0.z = asfloat(asuint(r0.w) | asuint(r0.z));
					if (asuint(r0.z) == 0u)
					{
						r0.zw = r0.xy * _AO_UVToView.xy + _AO_UVToView.zw;
						r2.zw = r2.xx * r0.zw;
						r0.xyzw = _AO_GBufferNormals.Sample(sampler_AO_GBufferNormals, r0.xy).xyzw;
						r0.xyz = r0.xyz * (float3)2.0 + (float3)-1.0;
						r0.w = asfloat((uint)((r0.w) < (1.0)) * 0xffffffffu);
						r3.xyz = -abs(r0.xyx) + (float3)1.0;
						r4.z = -abs(r0.y) + r3.x;
						r1.x = asfloat((uint)((r4.z) >= (0)) * 0xffffffffu);
						r3.xw = asfloat((uint2)(((float2)0) < (r0.xy)) * 0xffffffffu);
						r5.xy = asfloat((uint2)((r0.xy) < ((float2)0)) * 0xffffffffu);
						r3.xw = asfloat(-asint(r3.xw) + asint(r5.xy));
						r3.xw = (float2)asint(r3.xw);
						r3.xy = r3.xw * r3.yz;
						r4.xy = (asuint(r1.xx) != 0u) ? r0.xy : r3.xy;
						r0.xyz = (asuint(r0.www) != 0u) ? r4.xyz : r0.xyz;
						r3.xyz = r0.yyy * transpose(_AO_CameraViewLeft)[1].xyz;
						r0.xyw = transpose(_AO_CameraViewLeft)[0].xyz * r0.xxx + r3.xyz;
						r0.xyz = transpose(_AO_CameraViewLeft)[2].xyz * r0.zzz + r0.xyw;
						r0.w = dot(r0.xyz, r0.xyz);
						r0.w = rsqrt(r0.w);
						r0.xyz = r0.www * r0.xyz;
						r1.x = dot(-r2.xzw, -r2.xzw);
						r1.x = rsqrt(r1.x);
						r3.xyz = r1.xxx * -r2.zwx;
						r1.x = dot(r3.xy, r3.xy);
						r1.y = r1.z * _AO_HalfProjScale.x;
						r1.y = r1.y / r2.x;
						r1.y = min(r1.y, 512.0);
						r1.y = max(r1.y, 3.0);
						r1.z = r1.z * r1.z;
						r1.z = 2.0 / r1.z;
						r1.y = r1.y * 0.25;
						r4.xy = v1.xy * _AO_Target_TexelSize.zw;
						r4.zw = asfloat((int2)(r4.xy));
						r3.w = asfloat(-asint(r4.z) + asint(r4.w));
						r3.w = asfloat(asuint(r3.w) & 0x00000003u);
						r3.w = (float)asint(r3.w);
						r4.xy = trunc(r4.xy);
						r4.x = dot(r4.xy, float2(0.06711056, 0.00583715));
						r4.x = frac(r4.x);
						r4.x = r4.x * 52.982918;
						r4.x = frac(r4.x);
						r4.x = r4.x + _AO_TemporalDirections.x;
						r3.w = r3.w * 0.25 + _AO_TemporalOffsets.x;
						r3.w = frac(r3.w);
						r4.x = r4.x * 1.5707964;
						r4.y = r1.y * r3.w;
						r4.y = max(r4.y, 1.0);
						r5.xyzw = r3.wwww + float4(1.0, 1.0, 2.0, 2.0);
						r5.xyzw = r1.yyyy * r5.xyzw;
						r5.xyzw = max(r5.xyzw, float4(2.0, 2.0, 3.0, 3.0));
						r6.y = 0;
						r0.w = -r0.z;
						r0.z = 0;
						r1.y = 0;
						while (true)
						{
							r3.w = asfloat((uint)((asint(r1.y)) >= (2)) * 0xffffffffu);
							if (asuint(r3.w) != 0u) break;
							r3.w = (float)asint(r1.y);
							r3.w = r3.w * 1.5707964 + r4.x;
							float4 sc78 = 0; sc78.x = sin(r3.w);
							r7.x = cos(r3.w);
							r6.x = sc78.x;
							r6.z = r7.x;
							r7.xyz = r3.yzx * r6.yzx;
							r8.xyz = r3.zxy * r6.xyz;
							r8.xyz = r3.yzx * r6.yzx + -r8.xyz;
							r3.w = dot(r0.xyw, r8.xyz);
							r3.w = r1.x * r3.w;
							r8.xyzw = r6.zxzx * _AO_Target_TexelSize.xyxy;
							r9.xy = r4.yy * r8.zw;
							r9.zw = -r9.xy;
							r9.xyzw = r9.xyzw + v1.xyxy;
							r10.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r9.xy, 0).xyzw;
							r4.z = _ZBufferParams.z * r10.x + _ZBufferParams.w;
							r10.z = 1.0 / r4.z;
							r11.xyzw = r9.xyzw * _AO_UVToView.xyxy + _AO_UVToView.zwzw;
							r10.xy = r10.zz * r11.xy;
							r10.xyz = -r2.zwx + r10.xyz;
							r9.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r9.zw, 0).xyzw;
							r4.z = _ZBufferParams.z * r9.x + _ZBufferParams.w;
							r9.z = 1.0 / r4.z;
							r9.xy = r9.zz * r11.zw;
							r9.xyz = -r2.zwx + r9.xyz;
							r11.x = dot(r10.xyz, r10.xyz);
							r11.y = dot(r9.xyz, r9.xyz);
							r4.zw = r11.xy + (float2)0.0001;
							r4.zw = rsqrt(r4.zw);
							r10.x = dot(r10.xyz, r3.xyz);
							r10.y = dot(r9.xyz, r3.xyz);
							r9.xy = r4.zw * r10.xy;
							r9.zw = r1.zz * r11.xy;
							r9.zw = min(r9.zw, (float2)1.0);
							r4.zw = -r10.xy * r4.zw + (float2)-1.0;
							r4.zw = r9.zw * r4.zw + r9.xy;
							r9.xy = asfloat((uint2)(((float2)-1.0) < (r4.zw)) * 0xffffffffu);
							r9.zw = -r4.zw + (float2)-1.0;
							r9.zw = r1.ww * r9.zw + r4.zw;
							r4.zw = (asuint(r9.xy) != 0u) ? r4.zw : r9.zw;
							r8.xyzw = r5.xyzw * r8.xyzw;
							r9.xyzw = r8.xyxy * float4(1.0, 1.0, -1.0, -1.0) + v1.xyxy;
							r10.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r9.xy, 0).xyzw;
							r6.w = _ZBufferParams.z * r10.x + _ZBufferParams.w;
							r10.z = 1.0 / r6.w;
							r11.xyzw = r9.xyzw * _AO_UVToView.xyxy + _AO_UVToView.zwzw;
							r10.xy = r10.zz * r11.xy;
							r10.xyz = -r2.zwx + r10.xyz;
							r9.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r9.zw, 0).xyzw;
							r6.w = _ZBufferParams.z * r9.x + _ZBufferParams.w;
							r9.z = 1.0 / r6.w;
							r9.xy = r9.zz * r11.zw;
							r9.xyz = -r2.zwx + r9.xyz;
							r8.x = dot(r10.xyz, r10.xyz);
							r8.y = dot(r9.xyz, r9.xyz);
							r11.xy = r8.xy + (float2)0.0001;
							r11.xy = rsqrt(r11.xy);
							r10.x = dot(r10.xyz, r3.xyz);
							r10.y = dot(r9.xyz, r3.xyz);
							r9.xy = r11.xy * r10.xy;
							r8.xy = r1.zz * r8.xy;
							r8.xy = min(r8.xy, (float2)1.0);
							r9.zw = -r10.xy * r11.xy + r4.zw;
							r8.xy = r8.xy * r9.zw + r9.xy;
							r9.xy = asfloat((uint2)((r4.zw) < (r8.xy)) * 0xffffffffu);
							r4.zw = r4.zw + -r8.xy;
							r4.zw = r1.ww * r4.zw + r8.xy;
							r4.zw = (asuint(r9.xy) != 0u) ? r8.xy : r4.zw;
							r8.xyzw = r8.zwzw * float4(1.0, 1.0, -1.0, -1.0) + v1.xyxy;
							r9.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r8.xy, 0).xyzw;
							r6.w = _ZBufferParams.z * r9.x + _ZBufferParams.w;
							r9.z = 1.0 / r6.w;
							r10.xyzw = r8.xyzw * _AO_UVToView.xyxy + _AO_UVToView.zwzw;
							r9.xy = r9.zz * r10.xy;
							r9.xyz = -r2.zwx + r9.xyz;
							r8.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r8.zw, 0).xyzw;
							r6.w = _ZBufferParams.z * r8.x + _ZBufferParams.w;
							r8.z = 1.0 / r6.w;
							r8.xy = r8.zz * r10.zw;
							r8.xyz = -r2.zwx + r8.xyz;
							r10.x = dot(r9.xyz, r9.xyz);
							r10.y = dot(r8.xyz, r8.xyz);
							r10.zw = r10.xy + (float2)0.0001;
							r10.zw = rsqrt(r10.zw);
							r9.x = dot(r9.xyz, r3.xyz);
							r9.y = dot(r8.xyz, r3.xyz);
							r8.xy = r10.zw * r9.xy;
							r8.zw = r1.zz * r10.xy;
							r8.zw = min(r8.zw, (float2)1.0);
							r9.xy = -r9.xy * r10.zw + r4.zw;
							r8.xy = r8.zw * r9.xy + r8.xy;
							r8.zw = asfloat((uint2)((r4.zw) < (r8.xy)) * 0xffffffffu);
							r4.zw = r4.zw + -r8.xy;
							r4.zw = r1.ww * r4.zw + r8.xy;
							r4.zw = (asuint(r8.zw) != 0u) ? r8.xy : r4.zw;
							r6.xzw = r3.zxy * r6.xyz + -r7.xyz;
							r7.x = dot(r6.xzw, r6.xzw);
							r7.x = rsqrt(r7.x);
							r6.xzw = r6.xzw * r7.xxx;
							r7.xyz = r3.zxy * r6.zwx;
							r7.xyz = r3.yzx * r6.wxz + -r7.xyz;
							r7.w = dot(r0.xyw, r6.xzw);
							r6.xzw = -r6.xzw * r7.www + r0.xyw;
							r7.w = dot(r6.xzw, r6.xzw);
							r7.w = sqrt(r7.w);
							r7.w = r7.w + 0.0001;
							r8.x = dot(r6.xzw, r3.xyz);
							r8.x = r8.x / r7.w;
							r8.x = max(r8.x, -1.0);
							r8.x = min(r8.x, 1.0);
							r6.x = dot(r6.xzw, r7.xyz);
							r6.z = asfloat((uint)((0) < (r6.x)) * 0xffffffffu);
							r6.x = asfloat((uint)((r6.x) < (0)) * 0xffffffffu);
							r6.x = asfloat(asint(r6.z) + -asint(r6.x));
							r6.x = (float)asint(r6.x);
							r6.z = -abs(r8.x) + 1.0;
							r6.z = sqrt(r6.z);
							r6.w = abs(r8.x) * -0.0187293 + 0.074261;
							r6.w = r6.w * abs(r8.x) + -0.2121144;
							r6.w = r6.w * abs(r8.x) + 1.5707288;
							r7.x = r6.z * r6.w;
							r7.x = r7.x * -2.0 + 3.1415927;
							r7.y = asfloat((uint)((r8.x) < (-r8.x)) * 0xffffffffu);
							r7.x = asfloat(asuint(r7.y) & asuint(r7.x));
							r6.z = r6.w * r6.z + r7.x;
							r6.w = r6.z * r6.x;
							r4.zw = max(r4.zw, (float2)-1.0);
							r4.zw = min(r4.zw, (float2)1.0);
							r7.xy = -abs(r4.zw) + (float2)1.0;
							r7.xy = sqrt(r7.xy);
							r8.yz = abs(r4.zw) * (float2)-0.0187293 + (float2)0.074261;
							r8.yz = r8.yz * abs(r4.zw) + (float2)-0.2121144;
							r8.yz = r8.yz * abs(r4.zw) + (float2)1.5707288;
							r9.xy = r7.xy * r8.yz;
							r9.xy = r9.xy * (float2)-2.0 + (float2)3.1415927;
							r4.zw = asfloat((uint2)((r4.zw) < (-r4.zw)) * 0xffffffffu);
							r4.zw = asfloat(asuint(r4.zw) & asuint(r9.xy));
							r4.zw = r8.yz * r7.xy + r4.zw;
							r4.z = -r6.x * r6.z + -r4.z;
							r4.z = max(r4.z, -1.5707964);
							r7.x = r6.x * r6.z + r4.z;
							r4.z = -r6.x * r6.z + r4.w;
							r4.z = min(r4.z, 1.5707964);
							r7.y = r6.x * r6.z + r4.z;
							r4.z = sin(r6.w);
							r7.xy = r7.xy + r7.xy;
							r6.xz = -r6.xx * r6.zz + r7.xy;
							r6.xz = cos(r6.xz);
							r6.xz = r8.xx + -r6.xz;
							r4.zw = r7.xy * r4.zz + r6.xz;
							r3.w = r3.w * r3.w + r7.w;
							r3.w = r3.w * 0.25;
							r4.z = r4.w + r4.z;
							r4.z = r4.z + _AO_Bias.x;
							r0.z = r3.w * r4.z + r0.z;
							r1.y = asfloat(asint(r1.y) + 1);
						}
						r2.y = saturate(r0.z * 0.5);
					}
					else
					{
						r2.xy = float2(65504.0, 1.0);
					}
					o0.xy = r2.yx;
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

			Texture2D _CameraDepthTexture; SamplerState sampler_CameraDepthTexture;
			float4 _AO_Target_TexelSize;
			float2 _AO_FadeParams;
			float4 _AO_Levels;
			float _AO_Radius;
			float _AO_ThicknessDecay;
			float4 _AO_FadeValues;
			float4 _AO_UVToView;
			float _AO_HalfProjScale;
			float _AO_TemporalDirections;
			float _AO_TemporalOffsets;
			float _AO_Bias;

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
					float4 r0 = 0;
					o0.xy = v0.xy * (float2)2.0 + (float2)-1.0;
					o0.zw = float2(0, 1.0);
					r0.xy = v0.xy * (float2)2.0 + (float2)-1.0;
					r0.y = r0.y * _ProjectionParams.x;
					r0.xz = r0.xy * (float2)0.5;
					o1.xy = r0.xz + (float2)0.5;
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
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0, r7 = 0, r8 = 0, r9 = 0, r10 = 0, r11 = 0;
					r0.xyzw = -_AO_Target_TexelSize.xyxy * (float4)0.25 + v1.xyxy;
					r1.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r0.zw, 0).xyzw;
					r1.y = _ZBufferParams.z * r1.x + _ZBufferParams.w;
					r2.x = 1.0 / r1.y;
					r1.y = r2.x + -_AO_FadeParams.x;
					r1.y = max(r1.y, 0);
					r1.y = saturate(r1.y * _AO_FadeParams.y);
					r3.x = _AO_Levels.w;
					r3.y = _AO_Radius.x;
					r3.z = _AO_ThicknessDecay.x;
					r4.xyz = -r3.xyz + _AO_FadeValues.xyw;
					r1.yzw = r1.yyy * r4.xyz + r3.xyz;
					r1.x = asfloat((uint)((1e-06) >= (r1.x)) * 0xffffffffu);
					r1.y = asfloat((uint)((r1.y) < (0.0001)) * 0xffffffffu);
					r1.x = asfloat(asuint(r1.y) | asuint(r1.x));
					if (asuint(r1.x) == 0u)
					{
						r1.xy = r0.zw * _AO_UVToView.xy + _AO_UVToView.zw;
						r2.zw = r2.xx * r1.xy;
						r3.xyzw = _AO_Target_TexelSize.xyxy * float4(1.0, 0, -1.0, 0) + r0.zwzw;
						r4.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r3.xy, 0).xyzw;
						r1.x = _ZBufferParams.z * r4.x + _ZBufferParams.w;
						r4.x = 1.0 / r1.x;
						r5.xyzw = r3.xyzw * _AO_UVToView.xyxy + _AO_UVToView.zwzw;
						r4.yz = r4.xx * r5.xy;
						r3.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r3.zw, 0).xyzw;
						r1.x = _ZBufferParams.z * r3.x + _ZBufferParams.w;
						r3.x = 1.0 / r1.x;
						r3.yz = r3.xx * r5.zw;
						r0.xyzw = _AO_Target_TexelSize.xyxy * float4(0, 1.0, 0, -1.0) + r0.xyzw;
						r5.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r0.xy, 0).xyzw;
						r1.x = _ZBufferParams.z * r5.x + _ZBufferParams.w;
						r5.y = 1.0 / r1.x;
						r6.xyzw = r0.xyzw * _AO_UVToView.xyxy + _AO_UVToView.zwzw;
						r5.xz = r5.yy * r6.yx;
						r0.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r0.zw, 0).xyzw;
						r0.x = _ZBufferParams.z * r0.x + _ZBufferParams.w;
						r0.y = 1.0 / r0.x;
						r0.xz = r0.yy * r6.wz;
						r4.xyz = -r2.xzw + r4.xyz;
						r3.xyz = r2.xzw + -r3.xyz;
						r5.xyz = -r2.wxz + r5.xyz;
						r0.xyz = -r0.xyz + r2.wxz;
						r0.w = dot(r4.xyz, r4.xyz);
						r1.x = dot(r3.xyz, r3.xyz);
						r0.w = asfloat((uint)((r0.w) < (r1.x)) * 0xffffffffu);
						r3.xyz = (asuint(r0.www) != 0u) ? r4.xyz : r3.xyz;
						r0.w = dot(r5.xyz, r5.xyz);
						r1.x = dot(r0.xyz, r0.xyz);
						r0.w = asfloat((uint)((r0.w) < (r1.x)) * 0xffffffffu);
						r0.xyz = (asuint(r0.www) != 0u) ? r5.xyz : r0.xyz;
						r4.xyz = r0.xyz * r3.xyz;
						r0.xyz = r3.zxy * r0.yzx + -r4.xyz;
						r0.w = dot(r0.xyz, r0.xyz);
						r0.w = rsqrt(r0.w);
						r0.xyz = r0.www * r0.xyz;
						r0.w = dot(-r2.xzw, -r2.xzw);
						r0.w = rsqrt(r0.w);
						r3.xyz = r0.www * -r2.zwx;
						r0.w = dot(r3.xy, r3.xy);
						r1.x = r1.z * _AO_HalfProjScale.x;
						r1.x = r1.x / r2.x;
						r1.x = min(r1.x, 512.0);
						r1.x = max(r1.x, 4.0);
						r1.y = r1.z * r1.z;
						r1.y = 2.0 / r1.y;
						r1.x = r1.x * 0.2;
						r4.xy = v1.xy * _AO_Target_TexelSize.zw;
						r4.zw = asfloat((int2)(r4.xy));
						r1.z = asfloat(-asint(r4.z) + asint(r4.w));
						r1.z = asfloat(asuint(r1.z) & 0x00000003u);
						r1.z = (float)asint(r1.z);
						r4.xy = trunc(r4.xy);
						r3.w = dot(r4.xy, float2(0.06711056, 0.00583715));
						r3.w = frac(r3.w);
						r3.w = r3.w * 52.982918;
						r3.w = frac(r3.w);
						r3.w = r3.w + _AO_TemporalDirections.x;
						r1.z = r1.z * 0.25 + _AO_TemporalOffsets.x;
						r1.z = frac(r1.z);
						r3.w = r3.w * 1.0471976;
						r4.x = r1.z * r1.x;
						r4.yzw = r1.zzz + float3(1.0, 2.0, 3.0);
						r4.yzw = r1.xxx * r4.yzw;
						r4.xyzw = max(r4.xyzw, float4(1.0, 2.0, 3.0, 4.0));
						r5.y = 0;
						r1.xz = (float2)0;
						while (true)
						{
							r5.w = asfloat((uint)((asint(r1.z)) >= (3)) * 0xffffffffu);
							if (asuint(r5.w) != 0u) break;
							r5.w = (float)asint(r1.z);
							r5.w = r5.w * 1.0471976 + r3.w;
							float4 sc93 = 0; sc93.x = sin(r5.w);
							r6.x = cos(r5.w);
							r5.x = sc93.x;
							r5.z = r6.x;
							r6.xyz = r3.yzx * r5.yzx;
							r7.xyz = r3.zxy * r5.xyz;
							r7.xyz = r3.yzx * r5.yzx + -r7.xyz;
							r5.w = dot(-r0.xyz, r7.xyz);
							r5.w = r0.w * r5.w;
							r7.xy = r5.zx * _AO_Target_TexelSize.xy;
							r8.xy = r4.xx * r7.xy;
							r8.zw = -r8.xy;
							r8.xyzw = r8.xyzw + v1.xyxy;
							r9.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r8.xy, 0).xyzw;
							r6.w = _ZBufferParams.z * r9.x + _ZBufferParams.w;
							r9.z = 1.0 / r6.w;
							r10.xyzw = r8.xyzw * _AO_UVToView.xyxy + _AO_UVToView.zwzw;
							r9.xy = r9.zz * r10.xy;
							r9.xyz = -r2.zwx + r9.xyz;
							r8.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r8.zw, 0).xyzw;
							r6.w = _ZBufferParams.z * r8.x + _ZBufferParams.w;
							r8.z = 1.0 / r6.w;
							r8.xy = r8.zz * r10.zw;
							r8.xyz = -r2.zwx + r8.xyz;
							r10.x = dot(r9.xyz, r9.xyz);
							r10.y = dot(r8.xyz, r8.xyz);
							r7.zw = r10.xy + (float2)0.0001;
							r7.zw = rsqrt(r7.zw);
							r9.x = dot(r9.xyz, r3.xyz);
							r9.y = dot(r8.xyz, r3.xyz);
							r8.xy = r7.zw * r9.xy;
							r8.zw = r1.yy * r10.xy;
							r8.zw = min(r8.zw, (float2)1.0);
							r7.zw = -r9.xy * r7.zw + (float2)-1.0;
							r7.zw = r8.zw * r7.zw + r8.xy;
							r8.xy = asfloat((uint2)(((float2)-1.0) < (r7.zw)) * 0xffffffffu);
							r8.zw = -r7.zw + (float2)-1.0;
							r8.zw = r1.ww * r8.zw + r7.zw;
							r7.zw = (asuint(r8.xy) != 0u) ? r7.zw : r8.zw;
							r8.xyzw = r4.yyzz * r7.xyxy;
							r9.xyzw = r8.xyxy * float4(1.0, 1.0, -1.0, -1.0) + v1.xyxy;
							r10.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r9.xy, 0).xyzw;
							r6.w = _ZBufferParams.z * r10.x + _ZBufferParams.w;
							r10.z = 1.0 / r6.w;
							r11.xyzw = r9.xyzw * _AO_UVToView.xyxy + _AO_UVToView.zwzw;
							r10.xy = r10.zz * r11.xy;
							r10.xyz = -r2.zwx + r10.xyz;
							r9.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r9.zw, 0).xyzw;
							r6.w = _ZBufferParams.z * r9.x + _ZBufferParams.w;
							r9.z = 1.0 / r6.w;
							r9.xy = r9.zz * r11.zw;
							r9.xyz = -r2.zwx + r9.xyz;
							r8.x = dot(r10.xyz, r10.xyz);
							r8.y = dot(r9.xyz, r9.xyz);
							r11.xy = r8.xy + (float2)0.0001;
							r11.xy = rsqrt(r11.xy);
							r10.x = dot(r10.xyz, r3.xyz);
							r10.y = dot(r9.xyz, r3.xyz);
							r9.xy = r11.xy * r10.xy;
							r8.xy = r1.yy * r8.xy;
							r8.xy = min(r8.xy, (float2)1.0);
							r9.zw = -r10.xy * r11.xy + r7.zw;
							r8.xy = r8.xy * r9.zw + r9.xy;
							r9.xy = asfloat((uint2)((r7.zw) < (r8.xy)) * 0xffffffffu);
							r7.zw = r7.zw + -r8.xy;
							r7.zw = r1.ww * r7.zw + r8.xy;
							r7.zw = (asuint(r9.xy) != 0u) ? r8.xy : r7.zw;
							r8.xyzw = r8.zwzw * float4(1.0, 1.0, -1.0, -1.0) + v1.xyxy;
							r9.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r8.xy, 0).xyzw;
							r6.w = _ZBufferParams.z * r9.x + _ZBufferParams.w;
							r9.z = 1.0 / r6.w;
							r10.xyzw = r8.xyzw * _AO_UVToView.xyxy + _AO_UVToView.zwzw;
							r9.xy = r9.zz * r10.xy;
							r9.xyz = -r2.zwx + r9.xyz;
							r8.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r8.zw, 0).xyzw;
							r6.w = _ZBufferParams.z * r8.x + _ZBufferParams.w;
							r8.z = 1.0 / r6.w;
							r8.xy = r8.zz * r10.zw;
							r8.xyz = -r2.zwx + r8.xyz;
							r10.x = dot(r9.xyz, r9.xyz);
							r10.y = dot(r8.xyz, r8.xyz);
							r10.zw = r10.xy + (float2)0.0001;
							r10.zw = rsqrt(r10.zw);
							r9.x = dot(r9.xyz, r3.xyz);
							r9.y = dot(r8.xyz, r3.xyz);
							r8.xy = r10.zw * r9.xy;
							r8.zw = r1.yy * r10.xy;
							r8.zw = min(r8.zw, (float2)1.0);
							r9.xy = -r9.xy * r10.zw + r7.zw;
							r8.xy = r8.zw * r9.xy + r8.xy;
							r8.zw = asfloat((uint2)((r7.zw) < (r8.xy)) * 0xffffffffu);
							r7.zw = r7.zw + -r8.xy;
							r7.zw = r1.ww * r7.zw + r8.xy;
							r7.zw = (asuint(r8.zw) != 0u) ? r8.xy : r7.zw;
							r8.xy = r4.ww * r7.xy;
							r8.zw = -r8.xy;
							r8.xyzw = r8.xyzw + v1.xyxy;
							r9.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r8.xy, 0).xyzw;
							r6.w = _ZBufferParams.z * r9.x + _ZBufferParams.w;
							r9.z = 1.0 / r6.w;
							r10.xyzw = r8.xyzw * _AO_UVToView.xyxy + _AO_UVToView.zwzw;
							r9.xy = r9.zz * r10.xy;
							r9.xyz = -r2.zwx + r9.xyz;
							r8.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r8.zw, 0).xyzw;
							r6.w = _ZBufferParams.z * r8.x + _ZBufferParams.w;
							r8.z = 1.0 / r6.w;
							r8.xy = r8.zz * r10.zw;
							r8.xyz = -r2.zwx + r8.xyz;
							r7.x = dot(r9.xyz, r9.xyz);
							r7.y = dot(r8.xyz, r8.xyz);
							r10.xy = r7.xy + (float2)0.0001;
							r10.xy = rsqrt(r10.xy);
							r9.x = dot(r9.xyz, r3.xyz);
							r9.y = dot(r8.xyz, r3.xyz);
							r8.xy = r10.xy * r9.xy;
							r7.xy = r1.yy * r7.xy;
							r7.xy = min(r7.xy, (float2)1.0);
							r8.zw = -r9.xy * r10.xy + r7.zw;
							r7.xy = r7.xy * r8.zw + r8.xy;
							r8.xy = asfloat((uint2)((r7.zw) < (r7.xy)) * 0xffffffffu);
							r7.zw = -r7.xy + r7.zw;
							r7.zw = r1.ww * r7.zw + r7.xy;
							r7.xy = (asuint(r8.xy) != 0u) ? r7.xy : r7.zw;
							r6.xyz = r3.zxy * r5.xyz + -r6.xyz;
							r5.x = dot(r6.xyz, r6.xyz);
							r5.x = rsqrt(r5.x);
							r6.xyz = r5.xxx * r6.xyz;
							r8.xyz = r3.zxy * r6.yzx;
							r8.xyz = r3.yzx * r6.zxy + -r8.xyz;
							r5.x = dot(-r0.xyz, r6.xyz);
							r6.xyz = -r6.xyz * r5.xxx + -r0.xyz;
							r5.x = dot(r6.xyz, r6.xyz);
							r5.x = sqrt(r5.x);
							r5.x = r5.x + 0.0001;
							r5.z = dot(r6.xyz, r3.xyz);
							r5.z = r5.z / r5.x;
							r5.z = max(r5.z, -1.0);
							r5.z = min(r5.z, 1.0);
							r6.x = dot(r6.xyz, r8.xyz);
							r6.y = asfloat((uint)((0) < (r6.x)) * 0xffffffffu);
							r6.x = asfloat((uint)((r6.x) < (0)) * 0xffffffffu);
							r6.x = asfloat(asint(r6.y) + -asint(r6.x));
							r6.x = (float)asint(r6.x);
							r6.y = -abs(r5.z) + 1.0;
							r6.y = sqrt(r6.y);
							r6.z = abs(r5.z) * -0.0187293 + 0.074261;
							r6.z = r6.z * abs(r5.z) + -0.2121144;
							r6.z = r6.z * abs(r5.z) + 1.5707288;
							r6.w = r6.y * r6.z;
							r6.w = r6.w * -2.0 + 3.1415927;
							r7.z = asfloat((uint)((r5.z) < (-r5.z)) * 0xffffffffu);
							r6.w = asfloat(asuint(r6.w) & asuint(r7.z));
							r6.y = r6.z * r6.y + r6.w;
							r6.z = r6.y * r6.x;
							r7.xy = max(r7.xy, (float2)-1.0);
							r7.xy = min(r7.xy, (float2)1.0);
							r7.zw = -abs(r7.xy) + (float2)1.0;
							r7.zw = sqrt(r7.zw);
							r8.xy = abs(r7.xy) * (float2)-0.0187293 + (float2)0.074261;
							r8.xy = r8.xy * abs(r7.xy) + (float2)-0.2121144;
							r8.xy = r8.xy * abs(r7.xy) + (float2)1.5707288;
							r8.zw = r7.zw * r8.xy;
							r8.zw = r8.zw * (float2)-2.0 + (float2)3.1415927;
							r7.xy = asfloat((uint2)((r7.xy) < (-r7.xy)) * 0xffffffffu);
							r7.xy = asfloat(asuint(r7.xy) & asuint(r8.zw));
							r7.xy = r8.xy * r7.zw + r7.xy;
							r6.w = -r6.x * r6.y + -r7.x;
							r6.w = max(r6.w, -1.5707964);
							r8.x = r6.x * r6.y + r6.w;
							r6.w = -r6.x * r6.y + r7.y;
							r6.w = min(r6.w, 1.5707964);
							r8.y = r6.x * r6.y + r6.w;
							r6.z = sin(r6.z);
							r7.xy = r8.xy + r8.xy;
							r6.xy = -r6.xx * r6.yy + r7.xy;
							r6.xy = cos(r6.xy);
							r6.xy = r5.zz + -r6.xy;
							r6.xy = r7.xy * r6.zz + r6.xy;
							r5.x = r5.w * r5.w + r5.x;
							r5.x = r5.x * 0.25;
							r5.z = r6.y + r6.x;
							r5.z = r5.z + _AO_Bias.x;
							r1.x = r5.x * r5.z + r1.x;
							r1.z = asfloat(asint(r1.z) + 1);
						}
						r2.y = saturate(r1.x * 0.33333334);
					}
					else
					{
						r2.xy = float2(65504.0, 1.0);
					}
					o0.xy = r2.yx;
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

			Texture2D _CameraDepthTexture; SamplerState sampler_CameraDepthTexture;
			Texture2D _CameraDepthNormalsTexture; SamplerState sampler_CameraDepthNormalsTexture;
			float4 _AO_Target_TexelSize;
			float2 _AO_FadeParams;
			float4 _AO_Levels;
			float _AO_Radius;
			float _AO_ThicknessDecay;
			float4 _AO_FadeValues;
			float4 _AO_UVToView;
			float _AO_HalfProjScale;
			float _AO_TemporalDirections;
			float _AO_TemporalOffsets;
			float _AO_Bias;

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
					float4 r0 = 0;
					o0.xy = v0.xy * (float2)2.0 + (float2)-1.0;
					o0.zw = float2(0, 1.0);
					r0.xy = v0.xy * (float2)2.0 + (float2)-1.0;
					r0.y = r0.y * _ProjectionParams.x;
					r0.xz = r0.xy * (float2)0.5;
					o1.xy = r0.xz + (float2)0.5;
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
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0, r7 = 0, r8 = 0, r9 = 0, r10 = 0, r11 = 0;
					r0.xy = -_AO_Target_TexelSize.xy * (float2)0.25 + v1.xy;
					r1.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r0.xy, 0).xyzw;
					r0.z = _ZBufferParams.z * r1.x + _ZBufferParams.w;
					r2.x = 1.0 / r0.z;
					r0.z = r2.x + -_AO_FadeParams.x;
					r0.z = max(r0.z, 0);
					r0.z = saturate(r0.z * _AO_FadeParams.y);
					r3.x = _AO_Levels.w;
					r3.y = _AO_Radius.x;
					r3.z = _AO_ThicknessDecay.x;
					r1.yzw = -r3.xyz + _AO_FadeValues.xyw;
					r1.yzw = r0.zzz * r1.yzw + r3.xyz;
					r0.z = asfloat((uint)((1e-06) >= (r1.x)) * 0xffffffffu);
					r0.w = asfloat((uint)((r1.y) < (0.0001)) * 0xffffffffu);
					r0.z = asfloat(asuint(r0.w) | asuint(r0.z));
					if (asuint(r0.z) == 0u)
					{
						r0.zw = r0.xy * _AO_UVToView.xy + _AO_UVToView.zw;
						r2.zw = r2.xx * r0.zw;
						r0.xyzw = _CameraDepthNormalsTexture.Sample(sampler_CameraDepthNormalsTexture, r0.xy).xyzw;
						r0.xyz = r0.xyz * float3(3.5554, 3.5554, 0) + float3(-1.7777, -1.7777, 1.0);
						r0.z = dot(r0.xyz, r0.xyz);
						r0.z = 2.0 / r0.z;
						r3.xy = r0.xy * r0.zz;
						r0.x = r0.z + -1.0;
						r3.z = -r0.x;
						r0.x = dot(-r2.xzw, -r2.xzw);
						r0.x = rsqrt(r0.x);
						r0.xyz = r0.xxx * -r2.zwx;
						r0.w = dot(r0.xy, r0.xy);
						r1.x = r1.z * _AO_HalfProjScale.x;
						r1.x = r1.x / r2.x;
						r1.x = min(r1.x, 512.0);
						r1.x = max(r1.x, 4.0);
						r1.y = r1.z * r1.z;
						r1.y = 2.0 / r1.y;
						r1.x = r1.x * 0.2;
						r4.xy = v1.xy * _AO_Target_TexelSize.zw;
						r4.zw = asfloat((int2)(r4.xy));
						r1.z = asfloat(-asint(r4.z) + asint(r4.w));
						r1.z = asfloat(asuint(r1.z) & 0x00000003u);
						r1.z = (float)asint(r1.z);
						r4.xy = trunc(r4.xy);
						r3.w = dot(r4.xy, float2(0.06711056, 0.00583715));
						r3.w = frac(r3.w);
						r3.w = r3.w * 52.982918;
						r3.w = frac(r3.w);
						r3.w = r3.w + _AO_TemporalDirections.x;
						r1.z = r1.z * 0.25 + _AO_TemporalOffsets.x;
						r1.z = frac(r1.z);
						r3.w = r3.w * 1.0471976;
						r4.x = r1.z * r1.x;
						r4.yzw = r1.zzz + float3(1.0, 2.0, 3.0);
						r4.yzw = r1.xxx * r4.yzw;
						r4.xyzw = max(r4.xyzw, float4(1.0, 2.0, 3.0, 4.0));
						r5.y = 0;
						r1.xz = (float2)0;
						while (true)
						{
							r5.w = asfloat((uint)((asint(r1.z)) >= (3)) * 0xffffffffu);
							if (asuint(r5.w) != 0u) break;
							r5.w = (float)asint(r1.z);
							r5.w = r5.w * 1.0471976 + r3.w;
							float4 sc63 = 0; sc63.x = sin(r5.w);
							r6.x = cos(r5.w);
							r5.x = sc63.x;
							r5.z = r6.x;
							r6.xyz = r0.yzx * r5.yzx;
							r7.xyz = r0.zxy * r5.xyz;
							r7.xyz = r0.yzx * r5.yzx + -r7.xyz;
							r5.w = dot(r3.xyz, r7.xyz);
							r5.w = r0.w * r5.w;
							r7.xy = r5.zx * _AO_Target_TexelSize.xy;
							r8.xy = r4.xx * r7.xy;
							r8.zw = -r8.xy;
							r8.xyzw = r8.xyzw + v1.xyxy;
							r9.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r8.xy, 0).xyzw;
							r6.w = _ZBufferParams.z * r9.x + _ZBufferParams.w;
							r9.z = 1.0 / r6.w;
							r10.xyzw = r8.xyzw * _AO_UVToView.xyxy + _AO_UVToView.zwzw;
							r9.xy = r9.zz * r10.xy;
							r9.xyz = -r2.zwx + r9.xyz;
							r8.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r8.zw, 0).xyzw;
							r6.w = _ZBufferParams.z * r8.x + _ZBufferParams.w;
							r8.z = 1.0 / r6.w;
							r8.xy = r8.zz * r10.zw;
							r8.xyz = -r2.zwx + r8.xyz;
							r10.x = dot(r9.xyz, r9.xyz);
							r10.y = dot(r8.xyz, r8.xyz);
							r7.zw = r10.xy + (float2)0.0001;
							r7.zw = rsqrt(r7.zw);
							r9.x = dot(r9.xyz, r0.xyz);
							r9.y = dot(r8.xyz, r0.xyz);
							r8.xy = r7.zw * r9.xy;
							r8.zw = r1.yy * r10.xy;
							r8.zw = min(r8.zw, (float2)1.0);
							r7.zw = -r9.xy * r7.zw + (float2)-1.0;
							r7.zw = r8.zw * r7.zw + r8.xy;
							r8.xy = asfloat((uint2)(((float2)-1.0) < (r7.zw)) * 0xffffffffu);
							r8.zw = -r7.zw + (float2)-1.0;
							r8.zw = r1.ww * r8.zw + r7.zw;
							r7.zw = (asuint(r8.xy) != 0u) ? r7.zw : r8.zw;
							r8.xyzw = r4.yyzz * r7.xyxy;
							r9.xyzw = r8.xyxy * float4(1.0, 1.0, -1.0, -1.0) + v1.xyxy;
							r10.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r9.xy, 0).xyzw;
							r6.w = _ZBufferParams.z * r10.x + _ZBufferParams.w;
							r10.z = 1.0 / r6.w;
							r11.xyzw = r9.xyzw * _AO_UVToView.xyxy + _AO_UVToView.zwzw;
							r10.xy = r10.zz * r11.xy;
							r10.xyz = -r2.zwx + r10.xyz;
							r9.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r9.zw, 0).xyzw;
							r6.w = _ZBufferParams.z * r9.x + _ZBufferParams.w;
							r9.z = 1.0 / r6.w;
							r9.xy = r9.zz * r11.zw;
							r9.xyz = -r2.zwx + r9.xyz;
							r8.x = dot(r10.xyz, r10.xyz);
							r8.y = dot(r9.xyz, r9.xyz);
							r11.xy = r8.xy + (float2)0.0001;
							r11.xy = rsqrt(r11.xy);
							r10.x = dot(r10.xyz, r0.xyz);
							r10.y = dot(r9.xyz, r0.xyz);
							r9.xy = r11.xy * r10.xy;
							r8.xy = r1.yy * r8.xy;
							r8.xy = min(r8.xy, (float2)1.0);
							r9.zw = -r10.xy * r11.xy + r7.zw;
							r8.xy = r8.xy * r9.zw + r9.xy;
							r9.xy = asfloat((uint2)((r7.zw) < (r8.xy)) * 0xffffffffu);
							r7.zw = r7.zw + -r8.xy;
							r7.zw = r1.ww * r7.zw + r8.xy;
							r7.zw = (asuint(r9.xy) != 0u) ? r8.xy : r7.zw;
							r8.xyzw = r8.zwzw * float4(1.0, 1.0, -1.0, -1.0) + v1.xyxy;
							r9.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r8.xy, 0).xyzw;
							r6.w = _ZBufferParams.z * r9.x + _ZBufferParams.w;
							r9.z = 1.0 / r6.w;
							r10.xyzw = r8.xyzw * _AO_UVToView.xyxy + _AO_UVToView.zwzw;
							r9.xy = r9.zz * r10.xy;
							r9.xyz = -r2.zwx + r9.xyz;
							r8.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r8.zw, 0).xyzw;
							r6.w = _ZBufferParams.z * r8.x + _ZBufferParams.w;
							r8.z = 1.0 / r6.w;
							r8.xy = r8.zz * r10.zw;
							r8.xyz = -r2.zwx + r8.xyz;
							r10.x = dot(r9.xyz, r9.xyz);
							r10.y = dot(r8.xyz, r8.xyz);
							r10.zw = r10.xy + (float2)0.0001;
							r10.zw = rsqrt(r10.zw);
							r9.x = dot(r9.xyz, r0.xyz);
							r9.y = dot(r8.xyz, r0.xyz);
							r8.xy = r10.zw * r9.xy;
							r8.zw = r1.yy * r10.xy;
							r8.zw = min(r8.zw, (float2)1.0);
							r9.xy = -r9.xy * r10.zw + r7.zw;
							r8.xy = r8.zw * r9.xy + r8.xy;
							r8.zw = asfloat((uint2)((r7.zw) < (r8.xy)) * 0xffffffffu);
							r7.zw = r7.zw + -r8.xy;
							r7.zw = r1.ww * r7.zw + r8.xy;
							r7.zw = (asuint(r8.zw) != 0u) ? r8.xy : r7.zw;
							r8.xy = r4.ww * r7.xy;
							r8.zw = -r8.xy;
							r8.xyzw = r8.xyzw + v1.xyxy;
							r9.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r8.xy, 0).xyzw;
							r6.w = _ZBufferParams.z * r9.x + _ZBufferParams.w;
							r9.z = 1.0 / r6.w;
							r10.xyzw = r8.xyzw * _AO_UVToView.xyxy + _AO_UVToView.zwzw;
							r9.xy = r9.zz * r10.xy;
							r9.xyz = -r2.zwx + r9.xyz;
							r8.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r8.zw, 0).xyzw;
							r6.w = _ZBufferParams.z * r8.x + _ZBufferParams.w;
							r8.z = 1.0 / r6.w;
							r8.xy = r8.zz * r10.zw;
							r8.xyz = -r2.zwx + r8.xyz;
							r7.x = dot(r9.xyz, r9.xyz);
							r7.y = dot(r8.xyz, r8.xyz);
							r10.xy = r7.xy + (float2)0.0001;
							r10.xy = rsqrt(r10.xy);
							r9.x = dot(r9.xyz, r0.xyz);
							r9.y = dot(r8.xyz, r0.xyz);
							r8.xy = r10.xy * r9.xy;
							r7.xy = r1.yy * r7.xy;
							r7.xy = min(r7.xy, (float2)1.0);
							r8.zw = -r9.xy * r10.xy + r7.zw;
							r7.xy = r7.xy * r8.zw + r8.xy;
							r8.xy = asfloat((uint2)((r7.zw) < (r7.xy)) * 0xffffffffu);
							r7.zw = -r7.xy + r7.zw;
							r7.zw = r1.ww * r7.zw + r7.xy;
							r7.xy = (asuint(r8.xy) != 0u) ? r7.xy : r7.zw;
							r6.xyz = r0.zxy * r5.xyz + -r6.xyz;
							r5.x = dot(r6.xyz, r6.xyz);
							r5.x = rsqrt(r5.x);
							r6.xyz = r5.xxx * r6.xyz;
							r8.xyz = r0.zxy * r6.yzx;
							r8.xyz = r0.yzx * r6.zxy + -r8.xyz;
							r5.x = dot(r3.xyz, r6.xyz);
							r6.xyz = -r6.xyz * r5.xxx + r3.xyz;
							r5.x = dot(r6.xyz, r6.xyz);
							r5.x = sqrt(r5.x);
							r5.x = r5.x + 0.0001;
							r5.z = dot(r6.xyz, r0.xyz);
							r5.z = r5.z / r5.x;
							r5.z = max(r5.z, -1.0);
							r5.z = min(r5.z, 1.0);
							r6.x = dot(r6.xyz, r8.xyz);
							r6.y = asfloat((uint)((0) < (r6.x)) * 0xffffffffu);
							r6.x = asfloat((uint)((r6.x) < (0)) * 0xffffffffu);
							r6.x = asfloat(asint(r6.y) + -asint(r6.x));
							r6.x = (float)asint(r6.x);
							r6.y = -abs(r5.z) + 1.0;
							r6.y = sqrt(r6.y);
							r6.z = abs(r5.z) * -0.0187293 + 0.074261;
							r6.z = r6.z * abs(r5.z) + -0.2121144;
							r6.z = r6.z * abs(r5.z) + 1.5707288;
							r6.w = r6.y * r6.z;
							r6.w = r6.w * -2.0 + 3.1415927;
							r7.z = asfloat((uint)((r5.z) < (-r5.z)) * 0xffffffffu);
							r6.w = asfloat(asuint(r6.w) & asuint(r7.z));
							r6.y = r6.z * r6.y + r6.w;
							r6.z = r6.y * r6.x;
							r7.xy = max(r7.xy, (float2)-1.0);
							r7.xy = min(r7.xy, (float2)1.0);
							r7.zw = -abs(r7.xy) + (float2)1.0;
							r7.zw = sqrt(r7.zw);
							r8.xy = abs(r7.xy) * (float2)-0.0187293 + (float2)0.074261;
							r8.xy = r8.xy * abs(r7.xy) + (float2)-0.2121144;
							r8.xy = r8.xy * abs(r7.xy) + (float2)1.5707288;
							r8.zw = r7.zw * r8.xy;
							r8.zw = r8.zw * (float2)-2.0 + (float2)3.1415927;
							r7.xy = asfloat((uint2)((r7.xy) < (-r7.xy)) * 0xffffffffu);
							r7.xy = asfloat(asuint(r7.xy) & asuint(r8.zw));
							r7.xy = r8.xy * r7.zw + r7.xy;
							r6.w = -r6.x * r6.y + -r7.x;
							r6.w = max(r6.w, -1.5707964);
							r8.x = r6.x * r6.y + r6.w;
							r6.w = -r6.x * r6.y + r7.y;
							r6.w = min(r6.w, 1.5707964);
							r8.y = r6.x * r6.y + r6.w;
							r6.z = sin(r6.z);
							r7.xy = r8.xy + r8.xy;
							r6.xy = -r6.xx * r6.yy + r7.xy;
							r6.xy = cos(r6.xy);
							r6.xy = r5.zz + -r6.xy;
							r6.xy = r7.xy * r6.zz + r6.xy;
							r5.x = r5.w * r5.w + r5.x;
							r5.x = r5.x * 0.25;
							r5.z = r6.y + r6.x;
							r5.z = r5.z + _AO_Bias.x;
							r1.x = r5.x * r5.z + r1.x;
							r1.z = asfloat(asint(r1.z) + 1);
						}
						r2.y = saturate(r1.x * 0.33333334);
					}
					else
					{
						r2.xy = float2(65504.0, 1.0);
					}
					o0.xy = r2.yx;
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

			Texture2D _CameraDepthTexture; SamplerState sampler_CameraDepthTexture;
			Texture2D _AO_GBufferNormals; SamplerState sampler_AO_GBufferNormals;
			float4 _AO_Target_TexelSize;
			float2 _AO_FadeParams;
			float4 _AO_Levels;
			float _AO_Radius;
			float _AO_ThicknessDecay;
			float4 _AO_FadeValues;
			float4 _AO_UVToView;
			float4x4 _AO_CameraViewLeft;
			float _AO_HalfProjScale;
			float _AO_TemporalDirections;
			float _AO_TemporalOffsets;
			float _AO_Bias;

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
					float4 r0 = 0;
					o0.xy = v0.xy * (float2)2.0 + (float2)-1.0;
					o0.zw = float2(0, 1.0);
					r0.xy = v0.xy * (float2)2.0 + (float2)-1.0;
					r0.y = r0.y * _ProjectionParams.x;
					r0.xz = r0.xy * (float2)0.5;
					o1.xy = r0.xz + (float2)0.5;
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
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0, r7 = 0, r8 = 0, r9 = 0, r10 = 0, r11 = 0, r12 = 0;
					r0.xy = -_AO_Target_TexelSize.xy * (float2)0.25 + v1.xy;
					r1.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r0.xy, 0).xyzw;
					r0.z = _ZBufferParams.z * r1.x + _ZBufferParams.w;
					r2.x = 1.0 / r0.z;
					r0.z = r2.x + -_AO_FadeParams.x;
					r0.z = max(r0.z, 0);
					r0.z = saturate(r0.z * _AO_FadeParams.y);
					r3.x = _AO_Levels.w;
					r3.y = _AO_Radius.x;
					r3.z = _AO_ThicknessDecay.x;
					r1.yzw = -r3.xyz + _AO_FadeValues.xyw;
					r1.yzw = r0.zzz * r1.yzw + r3.xyz;
					r0.z = asfloat((uint)((1e-06) >= (r1.x)) * 0xffffffffu);
					r0.w = asfloat((uint)((r1.y) < (0.0001)) * 0xffffffffu);
					r0.z = asfloat(asuint(r0.w) | asuint(r0.z));
					if (asuint(r0.z) == 0u)
					{
						r0.zw = r0.xy * _AO_UVToView.xy + _AO_UVToView.zw;
						r2.zw = r2.xx * r0.zw;
						r0.xyzw = _AO_GBufferNormals.Sample(sampler_AO_GBufferNormals, r0.xy).xyzw;
						r0.xyz = r0.xyz * (float3)2.0 + (float3)-1.0;
						r3.xyz = r0.yyy * transpose(_AO_CameraViewLeft)[1].xyz;
						r0.xyw = transpose(_AO_CameraViewLeft)[0].xyz * r0.xxx + r3.xyz;
						r0.xyz = transpose(_AO_CameraViewLeft)[2].xyz * r0.zzz + r0.xyw;
						r0.w = dot(r0.xyz, r0.xyz);
						r0.w = rsqrt(r0.w);
						r0.xyz = r0.www * r0.xyz;
						r1.x = dot(-r2.xzw, -r2.xzw);
						r1.x = rsqrt(r1.x);
						r3.xyz = r1.xxx * -r2.zwx;
						r1.x = dot(r3.xy, r3.xy);
						r1.y = r1.z * _AO_HalfProjScale.x;
						r1.y = r1.y / r2.x;
						r1.y = min(r1.y, 512.0);
						r1.y = max(r1.y, 4.0);
						r1.z = r1.z * r1.z;
						r1.z = 2.0 / r1.z;
						r1.y = r1.y * 0.2;
						r4.xy = v1.xy * _AO_Target_TexelSize.zw;
						r4.zw = asfloat((int2)(r4.xy));
						r3.w = asfloat(-asint(r4.z) + asint(r4.w));
						r3.w = asfloat(asuint(r3.w) & 0x00000003u);
						r3.w = (float)asint(r3.w);
						r4.xy = trunc(r4.xy);
						r4.x = dot(r4.xy, float2(0.06711056, 0.00583715));
						r4.x = frac(r4.x);
						r4.x = r4.x * 52.982918;
						r4.x = frac(r4.x);
						r4.x = r4.x + _AO_TemporalDirections.x;
						r3.w = r3.w * 0.25 + _AO_TemporalOffsets.x;
						r3.w = frac(r3.w);
						r4.x = r4.x * 1.0471976;
						r4.y = r1.y * r3.w;
						r4.y = max(r4.y, 1.0);
						r5.xyz = r3.www + float3(1.0, 2.0, 3.0);
						r5.xyz = r1.yyy * r5.xyz;
						r5.xyz = max(r5.xyz, float3(2.0, 3.0, 4.0));
						r6.y = 0;
						r0.w = -r0.z;
						r0.z = 0;
						r1.y = 0;
						while (true)
						{
							r3.w = asfloat((uint)((asint(r1.y)) >= (3)) * 0xffffffffu);
							if (asuint(r3.w) != 0u) break;
							r3.w = (float)asint(r1.y);
							r3.w = r3.w * 1.0471976 + r4.x;
							float4 sc67 = 0; sc67.x = sin(r3.w);
							r7.x = cos(r3.w);
							r6.x = sc67.x;
							r6.z = r7.x;
							r7.xyz = r3.yzx * r6.yzx;
							r8.xyz = r3.zxy * r6.xyz;
							r8.xyz = r3.yzx * r6.yzx + -r8.xyz;
							r3.w = dot(r0.xyw, r8.xyz);
							r3.w = r1.x * r3.w;
							r4.zw = r6.zx * _AO_Target_TexelSize.xy;
							r8.xy = r4.yy * r4.zw;
							r8.zw = -r8.xy;
							r8.xyzw = r8.xyzw + v1.xyxy;
							r9.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r8.xy, 0).xyzw;
							r5.w = _ZBufferParams.z * r9.x + _ZBufferParams.w;
							r9.z = 1.0 / r5.w;
							r10.xyzw = r8.xyzw * _AO_UVToView.xyxy + _AO_UVToView.zwzw;
							r9.xy = r9.zz * r10.xy;
							r9.xyz = -r2.zwx + r9.xyz;
							r8.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r8.zw, 0).xyzw;
							r5.w = _ZBufferParams.z * r8.x + _ZBufferParams.w;
							r8.z = 1.0 / r5.w;
							r8.xy = r8.zz * r10.zw;
							r8.xyz = -r2.zwx + r8.xyz;
							r10.x = dot(r9.xyz, r9.xyz);
							r10.y = dot(r8.xyz, r8.xyz);
							r10.zw = r10.xy + (float2)0.0001;
							r10.zw = rsqrt(r10.zw);
							r9.x = dot(r9.xyz, r3.xyz);
							r9.y = dot(r8.xyz, r3.xyz);
							r8.xy = r10.zw * r9.xy;
							r8.zw = r1.zz * r10.xy;
							r8.zw = min(r8.zw, (float2)1.0);
							r9.xy = -r9.xy * r10.zw + (float2)-1.0;
							r8.xy = r8.zw * r9.xy + r8.xy;
							r8.zw = asfloat((uint2)(((float2)-1.0) < (r8.xy)) * 0xffffffffu);
							r9.xy = -r8.xy + (float2)-1.0;
							r9.xy = r1.ww * r9.xy + r8.xy;
							r8.xy = (asuint(r8.zw) != 0u) ? r8.xy : r9.xy;
							r9.xyzw = r5.xxyy * r4.zwzw;
							r10.xyzw = r9.xyxy * float4(1.0, 1.0, -1.0, -1.0) + v1.xyxy;
							r11.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r10.xy, 0).xyzw;
							r5.w = _ZBufferParams.z * r11.x + _ZBufferParams.w;
							r11.z = 1.0 / r5.w;
							r12.xyzw = r10.xyzw * _AO_UVToView.xyxy + _AO_UVToView.zwzw;
							r11.xy = r11.zz * r12.xy;
							r11.xyz = -r2.zwx + r11.xyz;
							r10.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r10.zw, 0).xyzw;
							r5.w = _ZBufferParams.z * r10.x + _ZBufferParams.w;
							r10.z = 1.0 / r5.w;
							r10.xy = r10.zz * r12.zw;
							r10.xyz = -r2.zwx + r10.xyz;
							r9.x = dot(r11.xyz, r11.xyz);
							r9.y = dot(r10.xyz, r10.xyz);
							r8.zw = r9.xy + (float2)0.0001;
							r8.zw = rsqrt(r8.zw);
							r11.x = dot(r11.xyz, r3.xyz);
							r11.y = dot(r10.xyz, r3.xyz);
							r10.xy = r8.zw * r11.xy;
							r9.xy = r1.zz * r9.xy;
							r9.xy = min(r9.xy, (float2)1.0);
							r8.zw = -r11.xy * r8.zw + r8.xy;
							r8.zw = r9.xy * r8.zw + r10.xy;
							r9.xy = asfloat((uint2)((r8.xy) < (r8.zw)) * 0xffffffffu);
							r8.xy = -r8.zw + r8.xy;
							r8.xy = r1.ww * r8.xy + r8.zw;
							r8.xy = (asuint(r9.xy) != 0u) ? r8.zw : r8.xy;
							r9.xyzw = r9.zwzw * float4(1.0, 1.0, -1.0, -1.0) + v1.xyxy;
							r10.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r9.xy, 0).xyzw;
							r5.w = _ZBufferParams.z * r10.x + _ZBufferParams.w;
							r10.z = 1.0 / r5.w;
							r11.xyzw = r9.xyzw * _AO_UVToView.xyxy + _AO_UVToView.zwzw;
							r10.xy = r10.zz * r11.xy;
							r10.xyz = -r2.zwx + r10.xyz;
							r9.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r9.zw, 0).xyzw;
							r5.w = _ZBufferParams.z * r9.x + _ZBufferParams.w;
							r9.z = 1.0 / r5.w;
							r9.xy = r9.zz * r11.zw;
							r9.xyz = -r2.zwx + r9.xyz;
							r11.x = dot(r10.xyz, r10.xyz);
							r11.y = dot(r9.xyz, r9.xyz);
							r8.zw = r11.xy + (float2)0.0001;
							r8.zw = rsqrt(r8.zw);
							r10.x = dot(r10.xyz, r3.xyz);
							r10.y = dot(r9.xyz, r3.xyz);
							r9.xy = r8.zw * r10.xy;
							r9.zw = r1.zz * r11.xy;
							r9.zw = min(r9.zw, (float2)1.0);
							r8.zw = -r10.xy * r8.zw + r8.xy;
							r8.zw = r9.zw * r8.zw + r9.xy;
							r9.xy = asfloat((uint2)((r8.xy) < (r8.zw)) * 0xffffffffu);
							r8.xy = -r8.zw + r8.xy;
							r8.xy = r1.ww * r8.xy + r8.zw;
							r8.xy = (asuint(r9.xy) != 0u) ? r8.zw : r8.xy;
							r9.xy = r5.zz * r4.zw;
							r9.zw = -r9.xy;
							r9.xyzw = r9.xyzw + v1.xyxy;
							r10.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r9.xy, 0).xyzw;
							r4.z = _ZBufferParams.z * r10.x + _ZBufferParams.w;
							r10.z = 1.0 / r4.z;
							r11.xyzw = r9.xyzw * _AO_UVToView.xyxy + _AO_UVToView.zwzw;
							r10.xy = r10.zz * r11.xy;
							r10.xyz = -r2.zwx + r10.xyz;
							r9.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r9.zw, 0).xyzw;
							r4.z = _ZBufferParams.z * r9.x + _ZBufferParams.w;
							r9.z = 1.0 / r4.z;
							r9.xy = r9.zz * r11.zw;
							r9.xyz = -r2.zwx + r9.xyz;
							r11.x = dot(r10.xyz, r10.xyz);
							r11.y = dot(r9.xyz, r9.xyz);
							r4.zw = r11.xy + (float2)0.0001;
							r4.zw = rsqrt(r4.zw);
							r10.x = dot(r10.xyz, r3.xyz);
							r10.y = dot(r9.xyz, r3.xyz);
							r8.zw = r4.zw * r10.xy;
							r9.xy = r1.zz * r11.xy;
							r9.xy = min(r9.xy, (float2)1.0);
							r4.zw = -r10.xy * r4.zw + r8.xy;
							r4.zw = r9.xy * r4.zw + r8.zw;
							r8.zw = asfloat((uint2)((r8.xy) < (r4.zw)) * 0xffffffffu);
							r8.xy = -r4.zw + r8.xy;
							r8.xy = r1.ww * r8.xy + r4.zw;
							r4.zw = (asuint(r8.zw) != 0u) ? r4.zw : r8.xy;
							r6.xzw = r3.zxy * r6.xyz + -r7.xyz;
							r5.w = dot(r6.xzw, r6.xzw);
							r5.w = rsqrt(r5.w);
							r6.xzw = r5.www * r6.xzw;
							r7.xyz = r3.zxy * r6.zwx;
							r7.xyz = r3.yzx * r6.wxz + -r7.xyz;
							r5.w = dot(r0.xyw, r6.xzw);
							r6.xzw = -r6.xzw * r5.www + r0.xyw;
							r5.w = dot(r6.xzw, r6.xzw);
							r5.w = sqrt(r5.w);
							r5.w = r5.w + 0.0001;
							r7.w = dot(r6.xzw, r3.xyz);
							r7.w = r7.w / r5.w;
							r7.w = max(r7.w, -1.0);
							r7.w = min(r7.w, 1.0);
							r6.x = dot(r6.xzw, r7.xyz);
							r6.z = asfloat((uint)((0) < (r6.x)) * 0xffffffffu);
							r6.x = asfloat((uint)((r6.x) < (0)) * 0xffffffffu);
							r6.x = asfloat(asint(r6.z) + -asint(r6.x));
							r6.x = (float)asint(r6.x);
							r6.z = -abs(r7.w) + 1.0;
							r6.z = sqrt(r6.z);
							r6.w = abs(r7.w) * -0.0187293 + 0.074261;
							r6.w = r6.w * abs(r7.w) + -0.2121144;
							r6.w = r6.w * abs(r7.w) + 1.5707288;
							r7.x = r6.z * r6.w;
							r7.x = r7.x * -2.0 + 3.1415927;
							r7.y = asfloat((uint)((r7.w) < (-r7.w)) * 0xffffffffu);
							r7.x = asfloat(asuint(r7.y) & asuint(r7.x));
							r6.z = r6.w * r6.z + r7.x;
							r6.w = r6.z * r6.x;
							r4.zw = max(r4.zw, (float2)-1.0);
							r4.zw = min(r4.zw, (float2)1.0);
							r7.xy = -abs(r4.zw) + (float2)1.0;
							r7.xy = sqrt(r7.xy);
							r8.xy = abs(r4.zw) * (float2)-0.0187293 + (float2)0.074261;
							r8.xy = r8.xy * abs(r4.zw) + (float2)-0.2121144;
							r8.xy = r8.xy * abs(r4.zw) + (float2)1.5707288;
							r8.zw = r7.xy * r8.xy;
							r8.zw = r8.zw * (float2)-2.0 + (float2)3.1415927;
							r4.zw = asfloat((uint2)((r4.zw) < (-r4.zw)) * 0xffffffffu);
							r4.zw = asfloat(asuint(r4.zw) & asuint(r8.zw));
							r4.zw = r8.xy * r7.xy + r4.zw;
							r4.z = -r6.x * r6.z + -r4.z;
							r4.z = max(r4.z, -1.5707964);
							r7.x = r6.x * r6.z + r4.z;
							r4.z = -r6.x * r6.z + r4.w;
							r4.z = min(r4.z, 1.5707964);
							r7.y = r6.x * r6.z + r4.z;
							r4.z = sin(r6.w);
							r7.xy = r7.xy + r7.xy;
							r6.xz = -r6.xx * r6.zz + r7.xy;
							r6.xz = cos(r6.xz);
							r6.xz = r7.ww + -r6.xz;
							r4.zw = r7.xy * r4.zz + r6.xz;
							r3.w = r3.w * r3.w + r5.w;
							r3.w = r3.w * 0.25;
							r4.z = r4.w + r4.z;
							r4.z = r4.z + _AO_Bias.x;
							r0.z = r3.w * r4.z + r0.z;
							r1.y = asfloat(asint(r1.y) + 1);
						}
						r2.y = saturate(r0.z * 0.33333334);
					}
					else
					{
						r2.xy = float2(65504.0, 1.0);
					}
					o0.xy = r2.yx;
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

			Texture2D _CameraDepthTexture; SamplerState sampler_CameraDepthTexture;
			Texture2D _AO_GBufferNormals; SamplerState sampler_AO_GBufferNormals;
			float4 _AO_Target_TexelSize;
			float2 _AO_FadeParams;
			float4 _AO_Levels;
			float _AO_Radius;
			float _AO_ThicknessDecay;
			float4 _AO_FadeValues;
			float4 _AO_UVToView;
			float4x4 _AO_CameraViewLeft;
			float _AO_HalfProjScale;
			float _AO_TemporalDirections;
			float _AO_TemporalOffsets;
			float _AO_Bias;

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
					float4 r0 = 0;
					o0.xy = v0.xy * (float2)2.0 + (float2)-1.0;
					o0.zw = float2(0, 1.0);
					r0.xy = v0.xy * (float2)2.0 + (float2)-1.0;
					r0.y = r0.y * _ProjectionParams.x;
					r0.xz = r0.xy * (float2)0.5;
					o1.xy = r0.xz + (float2)0.5;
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
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0, r7 = 0, r8 = 0, r9 = 0, r10 = 0, r11 = 0, r12 = 0;
					r0.xy = -_AO_Target_TexelSize.xy * (float2)0.25 + v1.xy;
					r1.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r0.xy, 0).xyzw;
					r0.z = _ZBufferParams.z * r1.x + _ZBufferParams.w;
					r2.x = 1.0 / r0.z;
					r0.z = r2.x + -_AO_FadeParams.x;
					r0.z = max(r0.z, 0);
					r0.z = saturate(r0.z * _AO_FadeParams.y);
					r3.x = _AO_Levels.w;
					r3.y = _AO_Radius.x;
					r3.z = _AO_ThicknessDecay.x;
					r1.yzw = -r3.xyz + _AO_FadeValues.xyw;
					r1.yzw = r0.zzz * r1.yzw + r3.xyz;
					r0.z = asfloat((uint)((1e-06) >= (r1.x)) * 0xffffffffu);
					r0.w = asfloat((uint)((r1.y) < (0.0001)) * 0xffffffffu);
					r0.z = asfloat(asuint(r0.w) | asuint(r0.z));
					if (asuint(r0.z) == 0u)
					{
						r0.zw = r0.xy * _AO_UVToView.xy + _AO_UVToView.zw;
						r2.zw = r2.xx * r0.zw;
						r0.xyzw = _AO_GBufferNormals.Sample(sampler_AO_GBufferNormals, r0.xy).xyzw;
						r0.xyz = r0.xyz * (float3)2.0 + (float3)-1.0;
						r0.w = asfloat((uint)((r0.w) < (1.0)) * 0xffffffffu);
						r3.xyz = -abs(r0.xyx) + (float3)1.0;
						r4.z = -abs(r0.y) + r3.x;
						r1.x = asfloat((uint)((r4.z) >= (0)) * 0xffffffffu);
						r3.xw = asfloat((uint2)(((float2)0) < (r0.xy)) * 0xffffffffu);
						r5.xy = asfloat((uint2)((r0.xy) < ((float2)0)) * 0xffffffffu);
						r3.xw = asfloat(-asint(r3.xw) + asint(r5.xy));
						r3.xw = (float2)asint(r3.xw);
						r3.xy = r3.xw * r3.yz;
						r4.xy = (asuint(r1.xx) != 0u) ? r0.xy : r3.xy;
						r0.xyz = (asuint(r0.www) != 0u) ? r4.xyz : r0.xyz;
						r3.xyz = r0.yyy * transpose(_AO_CameraViewLeft)[1].xyz;
						r0.xyw = transpose(_AO_CameraViewLeft)[0].xyz * r0.xxx + r3.xyz;
						r0.xyz = transpose(_AO_CameraViewLeft)[2].xyz * r0.zzz + r0.xyw;
						r0.w = dot(r0.xyz, r0.xyz);
						r0.w = rsqrt(r0.w);
						r0.xyz = r0.www * r0.xyz;
						r1.x = dot(-r2.xzw, -r2.xzw);
						r1.x = rsqrt(r1.x);
						r3.xyz = r1.xxx * -r2.zwx;
						r1.x = dot(r3.xy, r3.xy);
						r1.y = r1.z * _AO_HalfProjScale.x;
						r1.y = r1.y / r2.x;
						r1.y = min(r1.y, 512.0);
						r1.y = max(r1.y, 4.0);
						r1.z = r1.z * r1.z;
						r1.z = 2.0 / r1.z;
						r1.y = r1.y * 0.2;
						r4.xy = v1.xy * _AO_Target_TexelSize.zw;
						r4.zw = asfloat((int2)(r4.xy));
						r3.w = asfloat(-asint(r4.z) + asint(r4.w));
						r3.w = asfloat(asuint(r3.w) & 0x00000003u);
						r3.w = (float)asint(r3.w);
						r4.xy = trunc(r4.xy);
						r4.x = dot(r4.xy, float2(0.06711056, 0.00583715));
						r4.x = frac(r4.x);
						r4.x = r4.x * 52.982918;
						r4.x = frac(r4.x);
						r4.x = r4.x + _AO_TemporalDirections.x;
						r3.w = r3.w * 0.25 + _AO_TemporalOffsets.x;
						r3.w = frac(r3.w);
						r4.x = r4.x * 1.0471976;
						r4.y = r1.y * r3.w;
						r4.y = max(r4.y, 1.0);
						r5.xyz = r3.www + float3(1.0, 2.0, 3.0);
						r5.xyz = r1.yyy * r5.xyz;
						r5.xyz = max(r5.xyz, float3(2.0, 3.0, 4.0));
						r6.y = 0;
						r0.w = -r0.z;
						r0.z = 0;
						r1.y = 0;
						while (true)
						{
							r3.w = asfloat((uint)((asint(r1.y)) >= (3)) * 0xffffffffu);
							if (asuint(r3.w) != 0u) break;
							r3.w = (float)asint(r1.y);
							r3.w = r3.w * 1.0471976 + r4.x;
							float4 sc78 = 0; sc78.x = sin(r3.w);
							r7.x = cos(r3.w);
							r6.x = sc78.x;
							r6.z = r7.x;
							r7.xyz = r3.yzx * r6.yzx;
							r8.xyz = r3.zxy * r6.xyz;
							r8.xyz = r3.yzx * r6.yzx + -r8.xyz;
							r3.w = dot(r0.xyw, r8.xyz);
							r3.w = r1.x * r3.w;
							r4.zw = r6.zx * _AO_Target_TexelSize.xy;
							r8.xy = r4.yy * r4.zw;
							r8.zw = -r8.xy;
							r8.xyzw = r8.xyzw + v1.xyxy;
							r9.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r8.xy, 0).xyzw;
							r5.w = _ZBufferParams.z * r9.x + _ZBufferParams.w;
							r9.z = 1.0 / r5.w;
							r10.xyzw = r8.xyzw * _AO_UVToView.xyxy + _AO_UVToView.zwzw;
							r9.xy = r9.zz * r10.xy;
							r9.xyz = -r2.zwx + r9.xyz;
							r8.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r8.zw, 0).xyzw;
							r5.w = _ZBufferParams.z * r8.x + _ZBufferParams.w;
							r8.z = 1.0 / r5.w;
							r8.xy = r8.zz * r10.zw;
							r8.xyz = -r2.zwx + r8.xyz;
							r10.x = dot(r9.xyz, r9.xyz);
							r10.y = dot(r8.xyz, r8.xyz);
							r10.zw = r10.xy + (float2)0.0001;
							r10.zw = rsqrt(r10.zw);
							r9.x = dot(r9.xyz, r3.xyz);
							r9.y = dot(r8.xyz, r3.xyz);
							r8.xy = r10.zw * r9.xy;
							r8.zw = r1.zz * r10.xy;
							r8.zw = min(r8.zw, (float2)1.0);
							r9.xy = -r9.xy * r10.zw + (float2)-1.0;
							r8.xy = r8.zw * r9.xy + r8.xy;
							r8.zw = asfloat((uint2)(((float2)-1.0) < (r8.xy)) * 0xffffffffu);
							r9.xy = -r8.xy + (float2)-1.0;
							r9.xy = r1.ww * r9.xy + r8.xy;
							r8.xy = (asuint(r8.zw) != 0u) ? r8.xy : r9.xy;
							r9.xyzw = r5.xxyy * r4.zwzw;
							r10.xyzw = r9.xyxy * float4(1.0, 1.0, -1.0, -1.0) + v1.xyxy;
							r11.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r10.xy, 0).xyzw;
							r5.w = _ZBufferParams.z * r11.x + _ZBufferParams.w;
							r11.z = 1.0 / r5.w;
							r12.xyzw = r10.xyzw * _AO_UVToView.xyxy + _AO_UVToView.zwzw;
							r11.xy = r11.zz * r12.xy;
							r11.xyz = -r2.zwx + r11.xyz;
							r10.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r10.zw, 0).xyzw;
							r5.w = _ZBufferParams.z * r10.x + _ZBufferParams.w;
							r10.z = 1.0 / r5.w;
							r10.xy = r10.zz * r12.zw;
							r10.xyz = -r2.zwx + r10.xyz;
							r9.x = dot(r11.xyz, r11.xyz);
							r9.y = dot(r10.xyz, r10.xyz);
							r8.zw = r9.xy + (float2)0.0001;
							r8.zw = rsqrt(r8.zw);
							r11.x = dot(r11.xyz, r3.xyz);
							r11.y = dot(r10.xyz, r3.xyz);
							r10.xy = r8.zw * r11.xy;
							r9.xy = r1.zz * r9.xy;
							r9.xy = min(r9.xy, (float2)1.0);
							r8.zw = -r11.xy * r8.zw + r8.xy;
							r8.zw = r9.xy * r8.zw + r10.xy;
							r9.xy = asfloat((uint2)((r8.xy) < (r8.zw)) * 0xffffffffu);
							r8.xy = -r8.zw + r8.xy;
							r8.xy = r1.ww * r8.xy + r8.zw;
							r8.xy = (asuint(r9.xy) != 0u) ? r8.zw : r8.xy;
							r9.xyzw = r9.zwzw * float4(1.0, 1.0, -1.0, -1.0) + v1.xyxy;
							r10.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r9.xy, 0).xyzw;
							r5.w = _ZBufferParams.z * r10.x + _ZBufferParams.w;
							r10.z = 1.0 / r5.w;
							r11.xyzw = r9.xyzw * _AO_UVToView.xyxy + _AO_UVToView.zwzw;
							r10.xy = r10.zz * r11.xy;
							r10.xyz = -r2.zwx + r10.xyz;
							r9.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r9.zw, 0).xyzw;
							r5.w = _ZBufferParams.z * r9.x + _ZBufferParams.w;
							r9.z = 1.0 / r5.w;
							r9.xy = r9.zz * r11.zw;
							r9.xyz = -r2.zwx + r9.xyz;
							r11.x = dot(r10.xyz, r10.xyz);
							r11.y = dot(r9.xyz, r9.xyz);
							r8.zw = r11.xy + (float2)0.0001;
							r8.zw = rsqrt(r8.zw);
							r10.x = dot(r10.xyz, r3.xyz);
							r10.y = dot(r9.xyz, r3.xyz);
							r9.xy = r8.zw * r10.xy;
							r9.zw = r1.zz * r11.xy;
							r9.zw = min(r9.zw, (float2)1.0);
							r8.zw = -r10.xy * r8.zw + r8.xy;
							r8.zw = r9.zw * r8.zw + r9.xy;
							r9.xy = asfloat((uint2)((r8.xy) < (r8.zw)) * 0xffffffffu);
							r8.xy = -r8.zw + r8.xy;
							r8.xy = r1.ww * r8.xy + r8.zw;
							r8.xy = (asuint(r9.xy) != 0u) ? r8.zw : r8.xy;
							r9.xy = r5.zz * r4.zw;
							r9.zw = -r9.xy;
							r9.xyzw = r9.xyzw + v1.xyxy;
							r10.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r9.xy, 0).xyzw;
							r4.z = _ZBufferParams.z * r10.x + _ZBufferParams.w;
							r10.z = 1.0 / r4.z;
							r11.xyzw = r9.xyzw * _AO_UVToView.xyxy + _AO_UVToView.zwzw;
							r10.xy = r10.zz * r11.xy;
							r10.xyz = -r2.zwx + r10.xyz;
							r9.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r9.zw, 0).xyzw;
							r4.z = _ZBufferParams.z * r9.x + _ZBufferParams.w;
							r9.z = 1.0 / r4.z;
							r9.xy = r9.zz * r11.zw;
							r9.xyz = -r2.zwx + r9.xyz;
							r11.x = dot(r10.xyz, r10.xyz);
							r11.y = dot(r9.xyz, r9.xyz);
							r4.zw = r11.xy + (float2)0.0001;
							r4.zw = rsqrt(r4.zw);
							r10.x = dot(r10.xyz, r3.xyz);
							r10.y = dot(r9.xyz, r3.xyz);
							r8.zw = r4.zw * r10.xy;
							r9.xy = r1.zz * r11.xy;
							r9.xy = min(r9.xy, (float2)1.0);
							r4.zw = -r10.xy * r4.zw + r8.xy;
							r4.zw = r9.xy * r4.zw + r8.zw;
							r8.zw = asfloat((uint2)((r8.xy) < (r4.zw)) * 0xffffffffu);
							r8.xy = -r4.zw + r8.xy;
							r8.xy = r1.ww * r8.xy + r4.zw;
							r4.zw = (asuint(r8.zw) != 0u) ? r4.zw : r8.xy;
							r6.xzw = r3.zxy * r6.xyz + -r7.xyz;
							r5.w = dot(r6.xzw, r6.xzw);
							r5.w = rsqrt(r5.w);
							r6.xzw = r5.www * r6.xzw;
							r7.xyz = r3.zxy * r6.zwx;
							r7.xyz = r3.yzx * r6.wxz + -r7.xyz;
							r5.w = dot(r0.xyw, r6.xzw);
							r6.xzw = -r6.xzw * r5.www + r0.xyw;
							r5.w = dot(r6.xzw, r6.xzw);
							r5.w = sqrt(r5.w);
							r5.w = r5.w + 0.0001;
							r7.w = dot(r6.xzw, r3.xyz);
							r7.w = r7.w / r5.w;
							r7.w = max(r7.w, -1.0);
							r7.w = min(r7.w, 1.0);
							r6.x = dot(r6.xzw, r7.xyz);
							r6.z = asfloat((uint)((0) < (r6.x)) * 0xffffffffu);
							r6.x = asfloat((uint)((r6.x) < (0)) * 0xffffffffu);
							r6.x = asfloat(asint(r6.z) + -asint(r6.x));
							r6.x = (float)asint(r6.x);
							r6.z = -abs(r7.w) + 1.0;
							r6.z = sqrt(r6.z);
							r6.w = abs(r7.w) * -0.0187293 + 0.074261;
							r6.w = r6.w * abs(r7.w) + -0.2121144;
							r6.w = r6.w * abs(r7.w) + 1.5707288;
							r7.x = r6.z * r6.w;
							r7.x = r7.x * -2.0 + 3.1415927;
							r7.y = asfloat((uint)((r7.w) < (-r7.w)) * 0xffffffffu);
							r7.x = asfloat(asuint(r7.y) & asuint(r7.x));
							r6.z = r6.w * r6.z + r7.x;
							r6.w = r6.z * r6.x;
							r4.zw = max(r4.zw, (float2)-1.0);
							r4.zw = min(r4.zw, (float2)1.0);
							r7.xy = -abs(r4.zw) + (float2)1.0;
							r7.xy = sqrt(r7.xy);
							r8.xy = abs(r4.zw) * (float2)-0.0187293 + (float2)0.074261;
							r8.xy = r8.xy * abs(r4.zw) + (float2)-0.2121144;
							r8.xy = r8.xy * abs(r4.zw) + (float2)1.5707288;
							r8.zw = r7.xy * r8.xy;
							r8.zw = r8.zw * (float2)-2.0 + (float2)3.1415927;
							r4.zw = asfloat((uint2)((r4.zw) < (-r4.zw)) * 0xffffffffu);
							r4.zw = asfloat(asuint(r4.zw) & asuint(r8.zw));
							r4.zw = r8.xy * r7.xy + r4.zw;
							r4.z = -r6.x * r6.z + -r4.z;
							r4.z = max(r4.z, -1.5707964);
							r7.x = r6.x * r6.z + r4.z;
							r4.z = -r6.x * r6.z + r4.w;
							r4.z = min(r4.z, 1.5707964);
							r7.y = r6.x * r6.z + r4.z;
							r4.z = sin(r6.w);
							r7.xy = r7.xy + r7.xy;
							r6.xz = -r6.xx * r6.zz + r7.xy;
							r6.xz = cos(r6.xz);
							r6.xz = r7.ww + -r6.xz;
							r4.zw = r7.xy * r4.zz + r6.xz;
							r3.w = r3.w * r3.w + r5.w;
							r3.w = r3.w * 0.25;
							r4.z = r4.w + r4.z;
							r4.z = r4.z + _AO_Bias.x;
							r0.z = r3.w * r4.z + r0.z;
							r1.y = asfloat(asint(r1.y) + 1);
						}
						r2.y = saturate(r0.z * 0.33333334);
					}
					else
					{
						r2.xy = float2(65504.0, 1.0);
					}
					o0.xy = r2.yx;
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

			Texture2D _CameraDepthTexture; SamplerState sampler_CameraDepthTexture;
			float4 _AO_Target_TexelSize;
			float2 _AO_FadeParams;
			float4 _AO_Levels;
			float _AO_Radius;
			float _AO_ThicknessDecay;
			float4 _AO_FadeValues;
			float4 _AO_UVToView;
			float _AO_HalfProjScale;
			float _AO_TemporalDirections;
			float _AO_TemporalOffsets;
			float _AO_Bias;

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
					float4 r0 = 0;
					o0.xy = v0.xy * (float2)2.0 + (float2)-1.0;
					o0.zw = float2(0, 1.0);
					r0.xy = v0.xy * (float2)2.0 + (float2)-1.0;
					r0.y = r0.y * _ProjectionParams.x;
					r0.xz = r0.xy * (float2)0.5;
					o1.xy = r0.xz + (float2)0.5;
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
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0, r7 = 0, r8 = 0, r9 = 0, r10 = 0, r11 = 0, r12 = 0;
					r0.xyzw = -_AO_Target_TexelSize.xyxy * (float4)0.25 + v1.xyxy;
					r1.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r0.zw, 0).xyzw;
					r1.y = _ZBufferParams.z * r1.x + _ZBufferParams.w;
					r2.x = 1.0 / r1.y;
					r1.y = r2.x + -_AO_FadeParams.x;
					r1.y = max(r1.y, 0);
					r1.y = saturate(r1.y * _AO_FadeParams.y);
					r3.x = _AO_Levels.w;
					r3.y = _AO_Radius.x;
					r3.z = _AO_ThicknessDecay.x;
					r4.xyz = -r3.xyz + _AO_FadeValues.xyw;
					r1.yzw = r1.yyy * r4.xyz + r3.xyz;
					r1.x = asfloat((uint)((1e-06) >= (r1.x)) * 0xffffffffu);
					r1.y = asfloat((uint)((r1.y) < (0.0001)) * 0xffffffffu);
					r1.x = asfloat(asuint(r1.y) | asuint(r1.x));
					if (asuint(r1.x) == 0u)
					{
						r1.xy = r0.zw * _AO_UVToView.xy + _AO_UVToView.zw;
						r2.zw = r2.xx * r1.xy;
						r3.xyzw = _AO_Target_TexelSize.xyxy * float4(1.0, 0, -1.0, 0) + r0.zwzw;
						r4.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r3.xy, 0).xyzw;
						r1.x = _ZBufferParams.z * r4.x + _ZBufferParams.w;
						r4.x = 1.0 / r1.x;
						r5.xyzw = r3.xyzw * _AO_UVToView.xyxy + _AO_UVToView.zwzw;
						r4.yz = r4.xx * r5.xy;
						r3.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r3.zw, 0).xyzw;
						r1.x = _ZBufferParams.z * r3.x + _ZBufferParams.w;
						r3.x = 1.0 / r1.x;
						r3.yz = r3.xx * r5.zw;
						r0.xyzw = _AO_Target_TexelSize.xyxy * float4(0, 1.0, 0, -1.0) + r0.xyzw;
						r5.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r0.xy, 0).xyzw;
						r1.x = _ZBufferParams.z * r5.x + _ZBufferParams.w;
						r5.y = 1.0 / r1.x;
						r6.xyzw = r0.xyzw * _AO_UVToView.xyxy + _AO_UVToView.zwzw;
						r5.xz = r5.yy * r6.yx;
						r0.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r0.zw, 0).xyzw;
						r0.x = _ZBufferParams.z * r0.x + _ZBufferParams.w;
						r0.y = 1.0 / r0.x;
						r0.xz = r0.yy * r6.wz;
						r4.xyz = -r2.xzw + r4.xyz;
						r3.xyz = r2.xzw + -r3.xyz;
						r5.xyz = -r2.wxz + r5.xyz;
						r0.xyz = -r0.xyz + r2.wxz;
						r0.w = dot(r4.xyz, r4.xyz);
						r1.x = dot(r3.xyz, r3.xyz);
						r0.w = asfloat((uint)((r0.w) < (r1.x)) * 0xffffffffu);
						r3.xyz = (asuint(r0.www) != 0u) ? r4.xyz : r3.xyz;
						r0.w = dot(r5.xyz, r5.xyz);
						r1.x = dot(r0.xyz, r0.xyz);
						r0.w = asfloat((uint)((r0.w) < (r1.x)) * 0xffffffffu);
						r0.xyz = (asuint(r0.www) != 0u) ? r5.xyz : r0.xyz;
						r4.xyz = r0.xyz * r3.xyz;
						r0.xyz = r3.zxy * r0.yzx + -r4.xyz;
						r0.w = dot(r0.xyz, r0.xyz);
						r0.w = rsqrt(r0.w);
						r0.xyz = r0.www * r0.xyz;
						r0.w = dot(-r2.xzw, -r2.xzw);
						r0.w = rsqrt(r0.w);
						r3.xyz = r0.www * -r2.zwx;
						r0.w = dot(r3.xy, r3.xy);
						r1.x = r1.z * _AO_HalfProjScale.x;
						r1.x = r1.x / r2.x;
						r1.x = min(r1.x, 512.0);
						r1.x = max(r1.x, 5.0);
						r1.y = r1.z * r1.z;
						r1.y = 2.0 / r1.y;
						r1.x = r1.x * 0.16666667;
						r4.xy = v1.xy * _AO_Target_TexelSize.zw;
						r4.zw = asfloat((int2)(r4.xy));
						r1.z = asfloat(-asint(r4.z) + asint(r4.w));
						r1.z = asfloat(asuint(r1.z) & 0x00000003u);
						r1.z = (float)asint(r1.z);
						r4.xy = trunc(r4.xy);
						r3.w = dot(r4.xy, float2(0.06711056, 0.00583715));
						r3.w = frac(r3.w);
						r3.w = r3.w * 52.982918;
						r3.w = frac(r3.w);
						r3.w = r3.w + _AO_TemporalDirections.x;
						r1.z = r1.z * 0.25 + _AO_TemporalOffsets.x;
						r1.z = frac(r1.z);
						r3.w = r3.w * 0.7853982;
						r4.x = r1.z * r1.x;
						r4.x = max(r4.x, 1.0);
						r5.xyzw = r1.zzzz + float4(1.0, 2.0, 3.0, 4.0);
						r5.xyzw = r1.xxxx * r5.xyzw;
						r5.xyzw = max(r5.xyzw, float4(2.0, 3.0, 4.0, 5.0));
						r6.y = 0;
						r1.xz = (float2)0;
						while (true)
						{
							r4.y = asfloat((uint)((asint(r1.z)) >= (4)) * 0xffffffffu);
							if (asuint(r4.y) != 0u) break;
							r4.y = (float)asint(r1.z);
							r4.y = r4.y * 0.7853982 + r3.w;
							float4 sc94 = 0; sc94.x = sin(r4.y);
							r7.x = cos(r4.y);
							r6.x = sc94.x;
							r6.z = r7.x;
							r4.yzw = r3.yzx * r6.yzx;
							r7.xyz = r3.zxy * r6.xyz;
							r7.xyz = r3.yzx * r6.yzx + -r7.xyz;
							r6.w = dot(-r0.xyz, r7.xyz);
							r6.w = r0.w * r6.w;
							r7.xyzw = r6.zxzx * _AO_Target_TexelSize.xyxy;
							r8.xy = r4.xx * r7.zw;
							r8.zw = -r8.xy;
							r8.xyzw = r8.xyzw + v1.xyxy;
							r9.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r8.xy, 0).xyzw;
							r9.x = _ZBufferParams.z * r9.x + _ZBufferParams.w;
							r9.z = 1.0 / r9.x;
							r10.xyzw = r8.xyzw * _AO_UVToView.xyxy + _AO_UVToView.zwzw;
							r9.xy = r9.zz * r10.xy;
							r9.xyz = -r2.zwx + r9.xyz;
							r8.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r8.zw, 0).xyzw;
							r8.x = _ZBufferParams.z * r8.x + _ZBufferParams.w;
							r8.z = 1.0 / r8.x;
							r8.xy = r8.zz * r10.zw;
							r8.xyz = -r2.zwx + r8.xyz;
							r10.x = dot(r9.xyz, r9.xyz);
							r10.y = dot(r8.xyz, r8.xyz);
							r10.zw = r10.xy + (float2)0.0001;
							r10.zw = rsqrt(r10.zw);
							r9.x = dot(r9.xyz, r3.xyz);
							r9.y = dot(r8.xyz, r3.xyz);
							r8.xy = r10.zw * r9.xy;
							r8.zw = r1.yy * r10.xy;
							r8.zw = min(r8.zw, (float2)1.0);
							r9.xy = -r9.xy * r10.zw + (float2)-1.0;
							r8.xy = r8.zw * r9.xy + r8.xy;
							r8.zw = asfloat((uint2)(((float2)-1.0) < (r8.xy)) * 0xffffffffu);
							r9.xy = -r8.xy + (float2)-1.0;
							r9.xy = r1.ww * r9.xy + r8.xy;
							r8.xy = (asuint(r8.zw) != 0u) ? r8.xy : r9.xy;
							r9.xyzw = r5.xxyy * r7.zwzw;
							r10.xyzw = r9.xyxy * float4(1.0, 1.0, -1.0, -1.0) + v1.xyxy;
							r11.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r10.xy, 0).xyzw;
							r8.z = _ZBufferParams.z * r11.x + _ZBufferParams.w;
							r11.z = 1.0 / r8.z;
							r12.xyzw = r10.xyzw * _AO_UVToView.xyxy + _AO_UVToView.zwzw;
							r11.xy = r11.zz * r12.xy;
							r11.xyz = -r2.zwx + r11.xyz;
							r10.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r10.zw, 0).xyzw;
							r8.z = _ZBufferParams.z * r10.x + _ZBufferParams.w;
							r10.z = 1.0 / r8.z;
							r10.xy = r10.zz * r12.zw;
							r10.xyz = -r2.zwx + r10.xyz;
							r9.x = dot(r11.xyz, r11.xyz);
							r9.y = dot(r10.xyz, r10.xyz);
							r8.zw = r9.xy + (float2)0.0001;
							r8.zw = rsqrt(r8.zw);
							r11.x = dot(r11.xyz, r3.xyz);
							r11.y = dot(r10.xyz, r3.xyz);
							r10.xy = r8.zw * r11.xy;
							r9.xy = r1.yy * r9.xy;
							r9.xy = min(r9.xy, (float2)1.0);
							r8.zw = -r11.xy * r8.zw + r8.xy;
							r8.zw = r9.xy * r8.zw + r10.xy;
							r9.xy = asfloat((uint2)((r8.xy) < (r8.zw)) * 0xffffffffu);
							r8.xy = -r8.zw + r8.xy;
							r8.xy = r1.ww * r8.xy + r8.zw;
							r8.xy = (asuint(r9.xy) != 0u) ? r8.zw : r8.xy;
							r9.xyzw = r9.zwzw * float4(1.0, 1.0, -1.0, -1.0) + v1.xyxy;
							r10.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r9.xy, 0).xyzw;
							r8.z = _ZBufferParams.z * r10.x + _ZBufferParams.w;
							r10.z = 1.0 / r8.z;
							r11.xyzw = r9.xyzw * _AO_UVToView.xyxy + _AO_UVToView.zwzw;
							r10.xy = r10.zz * r11.xy;
							r10.xyz = -r2.zwx + r10.xyz;
							r9.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r9.zw, 0).xyzw;
							r8.z = _ZBufferParams.z * r9.x + _ZBufferParams.w;
							r9.z = 1.0 / r8.z;
							r9.xy = r9.zz * r11.zw;
							r9.xyz = -r2.zwx + r9.xyz;
							r11.x = dot(r10.xyz, r10.xyz);
							r11.y = dot(r9.xyz, r9.xyz);
							r8.zw = r11.xy + (float2)0.0001;
							r8.zw = rsqrt(r8.zw);
							r10.x = dot(r10.xyz, r3.xyz);
							r10.y = dot(r9.xyz, r3.xyz);
							r9.xy = r8.zw * r10.xy;
							r9.zw = r1.yy * r11.xy;
							r9.zw = min(r9.zw, (float2)1.0);
							r8.zw = -r10.xy * r8.zw + r8.xy;
							r8.zw = r9.zw * r8.zw + r9.xy;
							r9.xy = asfloat((uint2)((r8.xy) < (r8.zw)) * 0xffffffffu);
							r8.xy = -r8.zw + r8.xy;
							r8.xy = r1.ww * r8.xy + r8.zw;
							r8.xy = (asuint(r9.xy) != 0u) ? r8.zw : r8.xy;
							r7.xyzw = r5.zzww * r7.xyzw;
							r9.xyzw = r7.xyxy * float4(1.0, 1.0, -1.0, -1.0) + v1.xyxy;
							r10.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r9.xy, 0).xyzw;
							r7.x = _ZBufferParams.z * r10.x + _ZBufferParams.w;
							r10.z = 1.0 / r7.x;
							r11.xyzw = r9.xyzw * _AO_UVToView.xyxy + _AO_UVToView.zwzw;
							r10.xy = r10.zz * r11.xy;
							r10.xyz = -r2.zwx + r10.xyz;
							r9.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r9.zw, 0).xyzw;
							r7.x = _ZBufferParams.z * r9.x + _ZBufferParams.w;
							r9.z = 1.0 / r7.x;
							r9.xy = r9.zz * r11.zw;
							r9.xyz = -r2.zwx + r9.xyz;
							r7.x = dot(r10.xyz, r10.xyz);
							r7.y = dot(r9.xyz, r9.xyz);
							r8.zw = r7.xy + (float2)0.0001;
							r8.zw = rsqrt(r8.zw);
							r10.x = dot(r10.xyz, r3.xyz);
							r10.y = dot(r9.xyz, r3.xyz);
							r9.xy = r8.zw * r10.xy;
							r7.xy = r1.yy * r7.xy;
							r7.xy = min(r7.xy, (float2)1.0);
							r8.zw = -r10.xy * r8.zw + r8.xy;
							r7.xy = r7.xy * r8.zw + r9.xy;
							r8.zw = asfloat((uint2)((r8.xy) < (r7.xy)) * 0xffffffffu);
							r8.xy = -r7.xy + r8.xy;
							r8.xy = r1.ww * r8.xy + r7.xy;
							r7.xy = (asuint(r8.zw) != 0u) ? r7.xy : r8.xy;
							r8.xyzw = r7.zwzw * float4(1.0, 1.0, -1.0, -1.0) + v1.xyxy;
							r9.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r8.xy, 0).xyzw;
							r7.z = _ZBufferParams.z * r9.x + _ZBufferParams.w;
							r9.z = 1.0 / r7.z;
							r10.xyzw = r8.xyzw * _AO_UVToView.xyxy + _AO_UVToView.zwzw;
							r9.xy = r9.zz * r10.xy;
							r9.xyz = -r2.zwx + r9.xyz;
							r8.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r8.zw, 0).xyzw;
							r7.z = _ZBufferParams.z * r8.x + _ZBufferParams.w;
							r8.z = 1.0 / r7.z;
							r8.xy = r8.zz * r10.zw;
							r8.xyz = -r2.zwx + r8.xyz;
							r10.x = dot(r9.xyz, r9.xyz);
							r10.y = dot(r8.xyz, r8.xyz);
							r7.zw = r10.xy + (float2)0.0001;
							r7.zw = rsqrt(r7.zw);
							r9.x = dot(r9.xyz, r3.xyz);
							r9.y = dot(r8.xyz, r3.xyz);
							r8.xy = r7.zw * r9.xy;
							r8.zw = r1.yy * r10.xy;
							r8.zw = min(r8.zw, (float2)1.0);
							r7.zw = -r9.xy * r7.zw + r7.xy;
							r7.zw = r8.zw * r7.zw + r8.xy;
							r8.xy = asfloat((uint2)((r7.xy) < (r7.zw)) * 0xffffffffu);
							r7.xy = -r7.zw + r7.xy;
							r7.xy = r1.ww * r7.xy + r7.zw;
							r7.xy = (asuint(r8.xy) != 0u) ? r7.zw : r7.xy;
							r4.yzw = r3.zxy * r6.xyz + -r4.yzw;
							r6.x = dot(r4.yzw, r4.yzw);
							r6.x = rsqrt(r6.x);
							r4.yzw = r4.yzw * r6.xxx;
							r8.xyz = r3.zxy * r4.zwy;
							r8.xyz = r3.yzx * r4.wyz + -r8.xyz;
							r6.x = dot(-r0.xyz, r4.yzw);
							r4.yzw = -r4.yzw * r6.xxx + -r0.xyz;
							r6.x = dot(r4.yzw, r4.yzw);
							r6.x = sqrt(r6.x);
							r6.x = r6.x + 0.0001;
							r6.z = dot(r4.yzw, r3.xyz);
							r6.z = r6.z / r6.x;
							r6.z = max(r6.z, -1.0);
							r6.z = min(r6.z, 1.0);
							r4.y = dot(r4.yzw, r8.xyz);
							r4.z = asfloat((uint)((0) < (r4.y)) * 0xffffffffu);
							r4.y = asfloat((uint)((r4.y) < (0)) * 0xffffffffu);
							r4.y = asfloat(asint(r4.z) + -asint(r4.y));
							r4.y = (float)asint(r4.y);
							r4.z = -abs(r6.z) + 1.0;
							r4.z = sqrt(r4.z);
							r4.w = abs(r6.z) * -0.0187293 + 0.074261;
							r4.w = r4.w * abs(r6.z) + -0.2121144;
							r4.w = r4.w * abs(r6.z) + 1.5707288;
							r7.z = r4.z * r4.w;
							r7.z = r7.z * -2.0 + 3.1415927;
							r7.w = asfloat((uint)((r6.z) < (-r6.z)) * 0xffffffffu);
							r7.z = asfloat(asuint(r7.w) & asuint(r7.z));
							r4.z = r4.w * r4.z + r7.z;
							r4.w = r4.z * r4.y;
							r7.xy = max(r7.xy, (float2)-1.0);
							r7.xy = min(r7.xy, (float2)1.0);
							r7.zw = -abs(r7.xy) + (float2)1.0;
							r7.zw = sqrt(r7.zw);
							r8.xy = abs(r7.xy) * (float2)-0.0187293 + (float2)0.074261;
							r8.xy = r8.xy * abs(r7.xy) + (float2)-0.2121144;
							r8.xy = r8.xy * abs(r7.xy) + (float2)1.5707288;
							r8.zw = r7.zw * r8.xy;
							r8.zw = r8.zw * (float2)-2.0 + (float2)3.1415927;
							r7.xy = asfloat((uint2)((r7.xy) < (-r7.xy)) * 0xffffffffu);
							r7.xy = asfloat(asuint(r7.xy) & asuint(r8.zw));
							r7.xy = r8.xy * r7.zw + r7.xy;
							r7.x = -r4.y * r4.z + -r7.x;
							r7.x = max(r7.x, -1.5707964);
							r8.x = r4.y * r4.z + r7.x;
							r7.x = -r4.y * r4.z + r7.y;
							r7.x = min(r7.x, 1.5707964);
							r8.y = r4.y * r4.z + r7.x;
							r4.w = sin(r4.w);
							r7.xy = r8.xy + r8.xy;
							r4.yz = -r4.yy * r4.zz + r7.xy;
							r4.yz = cos(r4.yz);
							r4.yz = r6.zz + -r4.yz;
							r4.yz = r7.xy * r4.ww + r4.yz;
							r4.w = r6.w * r6.w + r6.x;
							r4.w = r4.w * 0.25;
							r4.y = r4.z + r4.y;
							r4.y = r4.y + _AO_Bias.x;
							r1.x = r4.w * r4.y + r1.x;
							r1.z = asfloat(asint(r1.z) + 1);
						}
						r2.y = saturate(r1.x * 0.25);
					}
					else
					{
						r2.xy = float2(65504.0, 1.0);
					}
					o0.xy = r2.yx;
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

			Texture2D _CameraDepthTexture; SamplerState sampler_CameraDepthTexture;
			Texture2D _CameraDepthNormalsTexture; SamplerState sampler_CameraDepthNormalsTexture;
			float4 _AO_Target_TexelSize;
			float2 _AO_FadeParams;
			float4 _AO_Levels;
			float _AO_Radius;
			float _AO_ThicknessDecay;
			float4 _AO_FadeValues;
			float4 _AO_UVToView;
			float _AO_HalfProjScale;
			float _AO_TemporalDirections;
			float _AO_TemporalOffsets;
			float _AO_Bias;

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
					float4 r0 = 0;
					o0.xy = v0.xy * (float2)2.0 + (float2)-1.0;
					o0.zw = float2(0, 1.0);
					r0.xy = v0.xy * (float2)2.0 + (float2)-1.0;
					r0.y = r0.y * _ProjectionParams.x;
					r0.xz = r0.xy * (float2)0.5;
					o1.xy = r0.xz + (float2)0.5;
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
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0, r7 = 0, r8 = 0, r9 = 0, r10 = 0, r11 = 0, r12 = 0;
					r0.xy = -_AO_Target_TexelSize.xy * (float2)0.25 + v1.xy;
					r1.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r0.xy, 0).xyzw;
					r0.z = _ZBufferParams.z * r1.x + _ZBufferParams.w;
					r2.x = 1.0 / r0.z;
					r0.z = r2.x + -_AO_FadeParams.x;
					r0.z = max(r0.z, 0);
					r0.z = saturate(r0.z * _AO_FadeParams.y);
					r3.x = _AO_Levels.w;
					r3.y = _AO_Radius.x;
					r3.z = _AO_ThicknessDecay.x;
					r1.yzw = -r3.xyz + _AO_FadeValues.xyw;
					r1.yzw = r0.zzz * r1.yzw + r3.xyz;
					r0.z = asfloat((uint)((1e-06) >= (r1.x)) * 0xffffffffu);
					r0.w = asfloat((uint)((r1.y) < (0.0001)) * 0xffffffffu);
					r0.z = asfloat(asuint(r0.w) | asuint(r0.z));
					if (asuint(r0.z) == 0u)
					{
						r0.zw = r0.xy * _AO_UVToView.xy + _AO_UVToView.zw;
						r2.zw = r2.xx * r0.zw;
						r0.xyzw = _CameraDepthNormalsTexture.Sample(sampler_CameraDepthNormalsTexture, r0.xy).xyzw;
						r0.xyz = r0.xyz * float3(3.5554, 3.5554, 0) + float3(-1.7777, -1.7777, 1.0);
						r0.z = dot(r0.xyz, r0.xyz);
						r0.z = 2.0 / r0.z;
						r3.xy = r0.xy * r0.zz;
						r0.x = r0.z + -1.0;
						r3.z = -r0.x;
						r0.x = dot(-r2.xzw, -r2.xzw);
						r0.x = rsqrt(r0.x);
						r0.xyz = r0.xxx * -r2.zwx;
						r0.w = dot(r0.xy, r0.xy);
						r1.x = r1.z * _AO_HalfProjScale.x;
						r1.x = r1.x / r2.x;
						r1.x = min(r1.x, 512.0);
						r1.x = max(r1.x, 5.0);
						r1.y = r1.z * r1.z;
						r1.y = 2.0 / r1.y;
						r1.x = r1.x * 0.16666667;
						r4.xy = v1.xy * _AO_Target_TexelSize.zw;
						r4.zw = asfloat((int2)(r4.xy));
						r1.z = asfloat(-asint(r4.z) + asint(r4.w));
						r1.z = asfloat(asuint(r1.z) & 0x00000003u);
						r1.z = (float)asint(r1.z);
						r4.xy = trunc(r4.xy);
						r3.w = dot(r4.xy, float2(0.06711056, 0.00583715));
						r3.w = frac(r3.w);
						r3.w = r3.w * 52.982918;
						r3.w = frac(r3.w);
						r3.w = r3.w + _AO_TemporalDirections.x;
						r1.z = r1.z * 0.25 + _AO_TemporalOffsets.x;
						r1.z = frac(r1.z);
						r3.w = r3.w * 0.7853982;
						r4.x = r1.z * r1.x;
						r4.x = max(r4.x, 1.0);
						r5.xyzw = r1.zzzz + float4(1.0, 2.0, 3.0, 4.0);
						r5.xyzw = r1.xxxx * r5.xyzw;
						r5.xyzw = max(r5.xyzw, float4(2.0, 3.0, 4.0, 5.0));
						r6.y = 0;
						r1.xz = (float2)0;
						while (true)
						{
							r4.y = asfloat((uint)((asint(r1.z)) >= (4)) * 0xffffffffu);
							if (asuint(r4.y) != 0u) break;
							r4.y = (float)asint(r1.z);
							r4.y = r4.y * 0.7853982 + r3.w;
							float4 sc64 = 0; sc64.x = sin(r4.y);
							r7.x = cos(r4.y);
							r6.x = sc64.x;
							r6.z = r7.x;
							r4.yzw = r0.yzx * r6.yzx;
							r7.xyz = r0.zxy * r6.xyz;
							r7.xyz = r0.yzx * r6.yzx + -r7.xyz;
							r6.w = dot(r3.xyz, r7.xyz);
							r6.w = r0.w * r6.w;
							r7.xyzw = r6.zxzx * _AO_Target_TexelSize.xyxy;
							r8.xy = r4.xx * r7.zw;
							r8.zw = -r8.xy;
							r8.xyzw = r8.xyzw + v1.xyxy;
							r9.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r8.xy, 0).xyzw;
							r9.x = _ZBufferParams.z * r9.x + _ZBufferParams.w;
							r9.z = 1.0 / r9.x;
							r10.xyzw = r8.xyzw * _AO_UVToView.xyxy + _AO_UVToView.zwzw;
							r9.xy = r9.zz * r10.xy;
							r9.xyz = -r2.zwx + r9.xyz;
							r8.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r8.zw, 0).xyzw;
							r8.x = _ZBufferParams.z * r8.x + _ZBufferParams.w;
							r8.z = 1.0 / r8.x;
							r8.xy = r8.zz * r10.zw;
							r8.xyz = -r2.zwx + r8.xyz;
							r10.x = dot(r9.xyz, r9.xyz);
							r10.y = dot(r8.xyz, r8.xyz);
							r10.zw = r10.xy + (float2)0.0001;
							r10.zw = rsqrt(r10.zw);
							r9.x = dot(r9.xyz, r0.xyz);
							r9.y = dot(r8.xyz, r0.xyz);
							r8.xy = r10.zw * r9.xy;
							r8.zw = r1.yy * r10.xy;
							r8.zw = min(r8.zw, (float2)1.0);
							r9.xy = -r9.xy * r10.zw + (float2)-1.0;
							r8.xy = r8.zw * r9.xy + r8.xy;
							r8.zw = asfloat((uint2)(((float2)-1.0) < (r8.xy)) * 0xffffffffu);
							r9.xy = -r8.xy + (float2)-1.0;
							r9.xy = r1.ww * r9.xy + r8.xy;
							r8.xy = (asuint(r8.zw) != 0u) ? r8.xy : r9.xy;
							r9.xyzw = r5.xxyy * r7.zwzw;
							r10.xyzw = r9.xyxy * float4(1.0, 1.0, -1.0, -1.0) + v1.xyxy;
							r11.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r10.xy, 0).xyzw;
							r8.z = _ZBufferParams.z * r11.x + _ZBufferParams.w;
							r11.z = 1.0 / r8.z;
							r12.xyzw = r10.xyzw * _AO_UVToView.xyxy + _AO_UVToView.zwzw;
							r11.xy = r11.zz * r12.xy;
							r11.xyz = -r2.zwx + r11.xyz;
							r10.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r10.zw, 0).xyzw;
							r8.z = _ZBufferParams.z * r10.x + _ZBufferParams.w;
							r10.z = 1.0 / r8.z;
							r10.xy = r10.zz * r12.zw;
							r10.xyz = -r2.zwx + r10.xyz;
							r9.x = dot(r11.xyz, r11.xyz);
							r9.y = dot(r10.xyz, r10.xyz);
							r8.zw = r9.xy + (float2)0.0001;
							r8.zw = rsqrt(r8.zw);
							r11.x = dot(r11.xyz, r0.xyz);
							r11.y = dot(r10.xyz, r0.xyz);
							r10.xy = r8.zw * r11.xy;
							r9.xy = r1.yy * r9.xy;
							r9.xy = min(r9.xy, (float2)1.0);
							r8.zw = -r11.xy * r8.zw + r8.xy;
							r8.zw = r9.xy * r8.zw + r10.xy;
							r9.xy = asfloat((uint2)((r8.xy) < (r8.zw)) * 0xffffffffu);
							r8.xy = -r8.zw + r8.xy;
							r8.xy = r1.ww * r8.xy + r8.zw;
							r8.xy = (asuint(r9.xy) != 0u) ? r8.zw : r8.xy;
							r9.xyzw = r9.zwzw * float4(1.0, 1.0, -1.0, -1.0) + v1.xyxy;
							r10.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r9.xy, 0).xyzw;
							r8.z = _ZBufferParams.z * r10.x + _ZBufferParams.w;
							r10.z = 1.0 / r8.z;
							r11.xyzw = r9.xyzw * _AO_UVToView.xyxy + _AO_UVToView.zwzw;
							r10.xy = r10.zz * r11.xy;
							r10.xyz = -r2.zwx + r10.xyz;
							r9.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r9.zw, 0).xyzw;
							r8.z = _ZBufferParams.z * r9.x + _ZBufferParams.w;
							r9.z = 1.0 / r8.z;
							r9.xy = r9.zz * r11.zw;
							r9.xyz = -r2.zwx + r9.xyz;
							r11.x = dot(r10.xyz, r10.xyz);
							r11.y = dot(r9.xyz, r9.xyz);
							r8.zw = r11.xy + (float2)0.0001;
							r8.zw = rsqrt(r8.zw);
							r10.x = dot(r10.xyz, r0.xyz);
							r10.y = dot(r9.xyz, r0.xyz);
							r9.xy = r8.zw * r10.xy;
							r9.zw = r1.yy * r11.xy;
							r9.zw = min(r9.zw, (float2)1.0);
							r8.zw = -r10.xy * r8.zw + r8.xy;
							r8.zw = r9.zw * r8.zw + r9.xy;
							r9.xy = asfloat((uint2)((r8.xy) < (r8.zw)) * 0xffffffffu);
							r8.xy = -r8.zw + r8.xy;
							r8.xy = r1.ww * r8.xy + r8.zw;
							r8.xy = (asuint(r9.xy) != 0u) ? r8.zw : r8.xy;
							r7.xyzw = r5.zzww * r7.xyzw;
							r9.xyzw = r7.xyxy * float4(1.0, 1.0, -1.0, -1.0) + v1.xyxy;
							r10.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r9.xy, 0).xyzw;
							r7.x = _ZBufferParams.z * r10.x + _ZBufferParams.w;
							r10.z = 1.0 / r7.x;
							r11.xyzw = r9.xyzw * _AO_UVToView.xyxy + _AO_UVToView.zwzw;
							r10.xy = r10.zz * r11.xy;
							r10.xyz = -r2.zwx + r10.xyz;
							r9.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r9.zw, 0).xyzw;
							r7.x = _ZBufferParams.z * r9.x + _ZBufferParams.w;
							r9.z = 1.0 / r7.x;
							r9.xy = r9.zz * r11.zw;
							r9.xyz = -r2.zwx + r9.xyz;
							r7.x = dot(r10.xyz, r10.xyz);
							r7.y = dot(r9.xyz, r9.xyz);
							r8.zw = r7.xy + (float2)0.0001;
							r8.zw = rsqrt(r8.zw);
							r10.x = dot(r10.xyz, r0.xyz);
							r10.y = dot(r9.xyz, r0.xyz);
							r9.xy = r8.zw * r10.xy;
							r7.xy = r1.yy * r7.xy;
							r7.xy = min(r7.xy, (float2)1.0);
							r8.zw = -r10.xy * r8.zw + r8.xy;
							r7.xy = r7.xy * r8.zw + r9.xy;
							r8.zw = asfloat((uint2)((r8.xy) < (r7.xy)) * 0xffffffffu);
							r8.xy = -r7.xy + r8.xy;
							r8.xy = r1.ww * r8.xy + r7.xy;
							r7.xy = (asuint(r8.zw) != 0u) ? r7.xy : r8.xy;
							r8.xyzw = r7.zwzw * float4(1.0, 1.0, -1.0, -1.0) + v1.xyxy;
							r9.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r8.xy, 0).xyzw;
							r7.z = _ZBufferParams.z * r9.x + _ZBufferParams.w;
							r9.z = 1.0 / r7.z;
							r10.xyzw = r8.xyzw * _AO_UVToView.xyxy + _AO_UVToView.zwzw;
							r9.xy = r9.zz * r10.xy;
							r9.xyz = -r2.zwx + r9.xyz;
							r8.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r8.zw, 0).xyzw;
							r7.z = _ZBufferParams.z * r8.x + _ZBufferParams.w;
							r8.z = 1.0 / r7.z;
							r8.xy = r8.zz * r10.zw;
							r8.xyz = -r2.zwx + r8.xyz;
							r10.x = dot(r9.xyz, r9.xyz);
							r10.y = dot(r8.xyz, r8.xyz);
							r7.zw = r10.xy + (float2)0.0001;
							r7.zw = rsqrt(r7.zw);
							r9.x = dot(r9.xyz, r0.xyz);
							r9.y = dot(r8.xyz, r0.xyz);
							r8.xy = r7.zw * r9.xy;
							r8.zw = r1.yy * r10.xy;
							r8.zw = min(r8.zw, (float2)1.0);
							r7.zw = -r9.xy * r7.zw + r7.xy;
							r7.zw = r8.zw * r7.zw + r8.xy;
							r8.xy = asfloat((uint2)((r7.xy) < (r7.zw)) * 0xffffffffu);
							r7.xy = -r7.zw + r7.xy;
							r7.xy = r1.ww * r7.xy + r7.zw;
							r7.xy = (asuint(r8.xy) != 0u) ? r7.zw : r7.xy;
							r4.yzw = r0.zxy * r6.xyz + -r4.yzw;
							r6.x = dot(r4.yzw, r4.yzw);
							r6.x = rsqrt(r6.x);
							r4.yzw = r4.yzw * r6.xxx;
							r8.xyz = r0.zxy * r4.zwy;
							r8.xyz = r0.yzx * r4.wyz + -r8.xyz;
							r6.x = dot(r3.xyz, r4.yzw);
							r4.yzw = -r4.yzw * r6.xxx + r3.xyz;
							r6.x = dot(r4.yzw, r4.yzw);
							r6.x = sqrt(r6.x);
							r6.x = r6.x + 0.0001;
							r6.z = dot(r4.yzw, r0.xyz);
							r6.z = r6.z / r6.x;
							r6.z = max(r6.z, -1.0);
							r6.z = min(r6.z, 1.0);
							r4.y = dot(r4.yzw, r8.xyz);
							r4.z = asfloat((uint)((0) < (r4.y)) * 0xffffffffu);
							r4.y = asfloat((uint)((r4.y) < (0)) * 0xffffffffu);
							r4.y = asfloat(asint(r4.z) + -asint(r4.y));
							r4.y = (float)asint(r4.y);
							r4.z = -abs(r6.z) + 1.0;
							r4.z = sqrt(r4.z);
							r4.w = abs(r6.z) * -0.0187293 + 0.074261;
							r4.w = r4.w * abs(r6.z) + -0.2121144;
							r4.w = r4.w * abs(r6.z) + 1.5707288;
							r7.z = r4.z * r4.w;
							r7.z = r7.z * -2.0 + 3.1415927;
							r7.w = asfloat((uint)((r6.z) < (-r6.z)) * 0xffffffffu);
							r7.z = asfloat(asuint(r7.w) & asuint(r7.z));
							r4.z = r4.w * r4.z + r7.z;
							r4.w = r4.z * r4.y;
							r7.xy = max(r7.xy, (float2)-1.0);
							r7.xy = min(r7.xy, (float2)1.0);
							r7.zw = -abs(r7.xy) + (float2)1.0;
							r7.zw = sqrt(r7.zw);
							r8.xy = abs(r7.xy) * (float2)-0.0187293 + (float2)0.074261;
							r8.xy = r8.xy * abs(r7.xy) + (float2)-0.2121144;
							r8.xy = r8.xy * abs(r7.xy) + (float2)1.5707288;
							r8.zw = r7.zw * r8.xy;
							r8.zw = r8.zw * (float2)-2.0 + (float2)3.1415927;
							r7.xy = asfloat((uint2)((r7.xy) < (-r7.xy)) * 0xffffffffu);
							r7.xy = asfloat(asuint(r7.xy) & asuint(r8.zw));
							r7.xy = r8.xy * r7.zw + r7.xy;
							r7.x = -r4.y * r4.z + -r7.x;
							r7.x = max(r7.x, -1.5707964);
							r8.x = r4.y * r4.z + r7.x;
							r7.x = -r4.y * r4.z + r7.y;
							r7.x = min(r7.x, 1.5707964);
							r8.y = r4.y * r4.z + r7.x;
							r4.w = sin(r4.w);
							r7.xy = r8.xy + r8.xy;
							r4.yz = -r4.yy * r4.zz + r7.xy;
							r4.yz = cos(r4.yz);
							r4.yz = r6.zz + -r4.yz;
							r4.yz = r7.xy * r4.ww + r4.yz;
							r4.w = r6.w * r6.w + r6.x;
							r4.w = r4.w * 0.25;
							r4.y = r4.z + r4.y;
							r4.y = r4.y + _AO_Bias.x;
							r1.x = r4.w * r4.y + r1.x;
							r1.z = asfloat(asint(r1.z) + 1);
						}
						r2.y = saturate(r1.x * 0.25);
					}
					else
					{
						r2.xy = float2(65504.0, 1.0);
					}
					o0.xy = r2.yx;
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

			Texture2D _CameraDepthTexture; SamplerState sampler_CameraDepthTexture;
			Texture2D _AO_GBufferNormals; SamplerState sampler_AO_GBufferNormals;
			float4 _AO_Target_TexelSize;
			float2 _AO_FadeParams;
			float4 _AO_Levels;
			float _AO_Radius;
			float _AO_ThicknessDecay;
			float4 _AO_FadeValues;
			float4 _AO_UVToView;
			float4x4 _AO_CameraViewLeft;
			float _AO_HalfProjScale;
			float _AO_TemporalDirections;
			float _AO_TemporalOffsets;
			float _AO_Bias;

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
					float4 r0 = 0;
					o0.xy = v0.xy * (float2)2.0 + (float2)-1.0;
					o0.zw = float2(0, 1.0);
					r0.xy = v0.xy * (float2)2.0 + (float2)-1.0;
					r0.y = r0.y * _ProjectionParams.x;
					r0.xz = r0.xy * (float2)0.5;
					o1.xy = r0.xz + (float2)0.5;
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
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0, r7 = 0, r8 = 0, r9 = 0, r10 = 0, r11 = 0, r12 = 0;
					r0.xy = -_AO_Target_TexelSize.xy * (float2)0.25 + v1.xy;
					r1.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r0.xy, 0).xyzw;
					r0.z = _ZBufferParams.z * r1.x + _ZBufferParams.w;
					r2.x = 1.0 / r0.z;
					r0.z = r2.x + -_AO_FadeParams.x;
					r0.z = max(r0.z, 0);
					r0.z = saturate(r0.z * _AO_FadeParams.y);
					r3.x = _AO_Levels.w;
					r3.y = _AO_Radius.x;
					r3.z = _AO_ThicknessDecay.x;
					r1.yzw = -r3.xyz + _AO_FadeValues.xyw;
					r1.yzw = r0.zzz * r1.yzw + r3.xyz;
					r0.z = asfloat((uint)((1e-06) >= (r1.x)) * 0xffffffffu);
					r0.w = asfloat((uint)((r1.y) < (0.0001)) * 0xffffffffu);
					r0.z = asfloat(asuint(r0.w) | asuint(r0.z));
					if (asuint(r0.z) == 0u)
					{
						r0.zw = r0.xy * _AO_UVToView.xy + _AO_UVToView.zw;
						r2.zw = r2.xx * r0.zw;
						r0.xyzw = _AO_GBufferNormals.Sample(sampler_AO_GBufferNormals, r0.xy).xyzw;
						r0.xyz = r0.xyz * (float3)2.0 + (float3)-1.0;
						r3.xyz = r0.yyy * transpose(_AO_CameraViewLeft)[1].xyz;
						r0.xyw = transpose(_AO_CameraViewLeft)[0].xyz * r0.xxx + r3.xyz;
						r0.xyz = transpose(_AO_CameraViewLeft)[2].xyz * r0.zzz + r0.xyw;
						r0.w = dot(r0.xyz, r0.xyz);
						r0.w = rsqrt(r0.w);
						r0.xyz = r0.www * r0.xyz;
						r1.x = dot(-r2.xzw, -r2.xzw);
						r1.x = rsqrt(r1.x);
						r3.xyz = r1.xxx * -r2.zwx;
						r1.x = dot(r3.xy, r3.xy);
						r1.y = r1.z * _AO_HalfProjScale.x;
						r1.y = r1.y / r2.x;
						r1.y = min(r1.y, 512.0);
						r1.y = max(r1.y, 5.0);
						r1.z = r1.z * r1.z;
						r1.z = 2.0 / r1.z;
						r1.y = r1.y * 0.16666667;
						r4.xy = v1.xy * _AO_Target_TexelSize.zw;
						r4.zw = asfloat((int2)(r4.xy));
						r3.w = asfloat(-asint(r4.z) + asint(r4.w));
						r3.w = asfloat(asuint(r3.w) & 0x00000003u);
						r3.w = (float)asint(r3.w);
						r4.xy = trunc(r4.xy);
						r4.x = dot(r4.xy, float2(0.06711056, 0.00583715));
						r4.x = frac(r4.x);
						r4.x = r4.x * 52.982918;
						r4.x = frac(r4.x);
						r4.x = r4.x + _AO_TemporalDirections.x;
						r3.w = r3.w * 0.25 + _AO_TemporalOffsets.x;
						r3.w = frac(r3.w);
						r4.x = r4.x * 0.7853982;
						r4.y = r1.y * r3.w;
						r4.y = max(r4.y, 1.0);
						r5.xyzw = r3.wwww + float4(1.0, 2.0, 3.0, 4.0);
						r5.xyzw = r1.yyyy * r5.xyzw;
						r5.xyzw = max(r5.xyzw, float4(2.0, 3.0, 4.0, 5.0));
						r6.y = 0;
						r0.w = -r0.z;
						r0.z = 0;
						r1.y = 0;
						while (true)
						{
							r3.w = asfloat((uint)((asint(r1.y)) >= (4)) * 0xffffffffu);
							if (asuint(r3.w) != 0u) break;
							r3.w = (float)asint(r1.y);
							r3.w = r3.w * 0.7853982 + r4.x;
							float4 sc67 = 0; sc67.x = sin(r3.w);
							r7.x = cos(r3.w);
							r6.x = sc67.x;
							r6.z = r7.x;
							r7.xyz = r3.yzx * r6.yzx;
							r8.xyz = r3.zxy * r6.xyz;
							r8.xyz = r3.yzx * r6.yzx + -r8.xyz;
							r3.w = dot(r0.xyw, r8.xyz);
							r3.w = r1.x * r3.w;
							r8.xyzw = r6.zxzx * _AO_Target_TexelSize.xyxy;
							r9.xy = r4.yy * r8.zw;
							r9.zw = -r9.xy;
							r9.xyzw = r9.xyzw + v1.xyxy;
							r10.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r9.xy, 0).xyzw;
							r4.z = _ZBufferParams.z * r10.x + _ZBufferParams.w;
							r10.z = 1.0 / r4.z;
							r11.xyzw = r9.xyzw * _AO_UVToView.xyxy + _AO_UVToView.zwzw;
							r10.xy = r10.zz * r11.xy;
							r10.xyz = -r2.zwx + r10.xyz;
							r9.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r9.zw, 0).xyzw;
							r4.z = _ZBufferParams.z * r9.x + _ZBufferParams.w;
							r9.z = 1.0 / r4.z;
							r9.xy = r9.zz * r11.zw;
							r9.xyz = -r2.zwx + r9.xyz;
							r11.x = dot(r10.xyz, r10.xyz);
							r11.y = dot(r9.xyz, r9.xyz);
							r4.zw = r11.xy + (float2)0.0001;
							r4.zw = rsqrt(r4.zw);
							r10.x = dot(r10.xyz, r3.xyz);
							r10.y = dot(r9.xyz, r3.xyz);
							r9.xy = r4.zw * r10.xy;
							r9.zw = r1.zz * r11.xy;
							r9.zw = min(r9.zw, (float2)1.0);
							r4.zw = -r10.xy * r4.zw + (float2)-1.0;
							r4.zw = r9.zw * r4.zw + r9.xy;
							r9.xy = asfloat((uint2)(((float2)-1.0) < (r4.zw)) * 0xffffffffu);
							r9.zw = -r4.zw + (float2)-1.0;
							r9.zw = r1.ww * r9.zw + r4.zw;
							r4.zw = (asuint(r9.xy) != 0u) ? r4.zw : r9.zw;
							r9.xyzw = r5.xxyy * r8.zwzw;
							r10.xyzw = r9.xyxy * float4(1.0, 1.0, -1.0, -1.0) + v1.xyxy;
							r11.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r10.xy, 0).xyzw;
							r6.w = _ZBufferParams.z * r11.x + _ZBufferParams.w;
							r11.z = 1.0 / r6.w;
							r12.xyzw = r10.xyzw * _AO_UVToView.xyxy + _AO_UVToView.zwzw;
							r11.xy = r11.zz * r12.xy;
							r11.xyz = -r2.zwx + r11.xyz;
							r10.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r10.zw, 0).xyzw;
							r6.w = _ZBufferParams.z * r10.x + _ZBufferParams.w;
							r10.z = 1.0 / r6.w;
							r10.xy = r10.zz * r12.zw;
							r10.xyz = -r2.zwx + r10.xyz;
							r9.x = dot(r11.xyz, r11.xyz);
							r9.y = dot(r10.xyz, r10.xyz);
							r12.xy = r9.xy + (float2)0.0001;
							r12.xy = rsqrt(r12.xy);
							r11.x = dot(r11.xyz, r3.xyz);
							r11.y = dot(r10.xyz, r3.xyz);
							r10.xy = r12.xy * r11.xy;
							r9.xy = r1.zz * r9.xy;
							r9.xy = min(r9.xy, (float2)1.0);
							r10.zw = -r11.xy * r12.xy + r4.zw;
							r9.xy = r9.xy * r10.zw + r10.xy;
							r10.xy = asfloat((uint2)((r4.zw) < (r9.xy)) * 0xffffffffu);
							r4.zw = r4.zw + -r9.xy;
							r4.zw = r1.ww * r4.zw + r9.xy;
							r4.zw = (asuint(r10.xy) != 0u) ? r9.xy : r4.zw;
							r9.xyzw = r9.zwzw * float4(1.0, 1.0, -1.0, -1.0) + v1.xyxy;
							r10.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r9.xy, 0).xyzw;
							r6.w = _ZBufferParams.z * r10.x + _ZBufferParams.w;
							r10.z = 1.0 / r6.w;
							r11.xyzw = r9.xyzw * _AO_UVToView.xyxy + _AO_UVToView.zwzw;
							r10.xy = r10.zz * r11.xy;
							r10.xyz = -r2.zwx + r10.xyz;
							r9.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r9.zw, 0).xyzw;
							r6.w = _ZBufferParams.z * r9.x + _ZBufferParams.w;
							r9.z = 1.0 / r6.w;
							r9.xy = r9.zz * r11.zw;
							r9.xyz = -r2.zwx + r9.xyz;
							r11.x = dot(r10.xyz, r10.xyz);
							r11.y = dot(r9.xyz, r9.xyz);
							r11.zw = r11.xy + (float2)0.0001;
							r11.zw = rsqrt(r11.zw);
							r10.x = dot(r10.xyz, r3.xyz);
							r10.y = dot(r9.xyz, r3.xyz);
							r9.xy = r11.zw * r10.xy;
							r9.zw = r1.zz * r11.xy;
							r9.zw = min(r9.zw, (float2)1.0);
							r10.xy = -r10.xy * r11.zw + r4.zw;
							r9.xy = r9.zw * r10.xy + r9.xy;
							r9.zw = asfloat((uint2)((r4.zw) < (r9.xy)) * 0xffffffffu);
							r4.zw = r4.zw + -r9.xy;
							r4.zw = r1.ww * r4.zw + r9.xy;
							r4.zw = (asuint(r9.zw) != 0u) ? r9.xy : r4.zw;
							r8.xyzw = r5.zzww * r8.xyzw;
							r9.xyzw = r8.xyxy * float4(1.0, 1.0, -1.0, -1.0) + v1.xyxy;
							r10.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r9.xy, 0).xyzw;
							r6.w = _ZBufferParams.z * r10.x + _ZBufferParams.w;
							r10.z = 1.0 / r6.w;
							r11.xyzw = r9.xyzw * _AO_UVToView.xyxy + _AO_UVToView.zwzw;
							r10.xy = r10.zz * r11.xy;
							r10.xyz = -r2.zwx + r10.xyz;
							r9.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r9.zw, 0).xyzw;
							r6.w = _ZBufferParams.z * r9.x + _ZBufferParams.w;
							r9.z = 1.0 / r6.w;
							r9.xy = r9.zz * r11.zw;
							r9.xyz = -r2.zwx + r9.xyz;
							r8.x = dot(r10.xyz, r10.xyz);
							r8.y = dot(r9.xyz, r9.xyz);
							r11.xy = r8.xy + (float2)0.0001;
							r11.xy = rsqrt(r11.xy);
							r10.x = dot(r10.xyz, r3.xyz);
							r10.y = dot(r9.xyz, r3.xyz);
							r9.xy = r11.xy * r10.xy;
							r8.xy = r1.zz * r8.xy;
							r8.xy = min(r8.xy, (float2)1.0);
							r9.zw = -r10.xy * r11.xy + r4.zw;
							r8.xy = r8.xy * r9.zw + r9.xy;
							r9.xy = asfloat((uint2)((r4.zw) < (r8.xy)) * 0xffffffffu);
							r4.zw = r4.zw + -r8.xy;
							r4.zw = r1.ww * r4.zw + r8.xy;
							r4.zw = (asuint(r9.xy) != 0u) ? r8.xy : r4.zw;
							r8.xyzw = r8.zwzw * float4(1.0, 1.0, -1.0, -1.0) + v1.xyxy;
							r9.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r8.xy, 0).xyzw;
							r6.w = _ZBufferParams.z * r9.x + _ZBufferParams.w;
							r9.z = 1.0 / r6.w;
							r10.xyzw = r8.xyzw * _AO_UVToView.xyxy + _AO_UVToView.zwzw;
							r9.xy = r9.zz * r10.xy;
							r9.xyz = -r2.zwx + r9.xyz;
							r8.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r8.zw, 0).xyzw;
							r6.w = _ZBufferParams.z * r8.x + _ZBufferParams.w;
							r8.z = 1.0 / r6.w;
							r8.xy = r8.zz * r10.zw;
							r8.xyz = -r2.zwx + r8.xyz;
							r10.x = dot(r9.xyz, r9.xyz);
							r10.y = dot(r8.xyz, r8.xyz);
							r10.zw = r10.xy + (float2)0.0001;
							r10.zw = rsqrt(r10.zw);
							r9.x = dot(r9.xyz, r3.xyz);
							r9.y = dot(r8.xyz, r3.xyz);
							r8.xy = r10.zw * r9.xy;
							r8.zw = r1.zz * r10.xy;
							r8.zw = min(r8.zw, (float2)1.0);
							r9.xy = -r9.xy * r10.zw + r4.zw;
							r8.xy = r8.zw * r9.xy + r8.xy;
							r8.zw = asfloat((uint2)((r4.zw) < (r8.xy)) * 0xffffffffu);
							r4.zw = r4.zw + -r8.xy;
							r4.zw = r1.ww * r4.zw + r8.xy;
							r4.zw = (asuint(r8.zw) != 0u) ? r8.xy : r4.zw;
							r6.xzw = r3.zxy * r6.xyz + -r7.xyz;
							r7.x = dot(r6.xzw, r6.xzw);
							r7.x = rsqrt(r7.x);
							r6.xzw = r6.xzw * r7.xxx;
							r7.xyz = r3.zxy * r6.zwx;
							r7.xyz = r3.yzx * r6.wxz + -r7.xyz;
							r7.w = dot(r0.xyw, r6.xzw);
							r6.xzw = -r6.xzw * r7.www + r0.xyw;
							r7.w = dot(r6.xzw, r6.xzw);
							r7.w = sqrt(r7.w);
							r7.w = r7.w + 0.0001;
							r8.x = dot(r6.xzw, r3.xyz);
							r8.x = r8.x / r7.w;
							r8.x = max(r8.x, -1.0);
							r8.x = min(r8.x, 1.0);
							r6.x = dot(r6.xzw, r7.xyz);
							r6.z = asfloat((uint)((0) < (r6.x)) * 0xffffffffu);
							r6.x = asfloat((uint)((r6.x) < (0)) * 0xffffffffu);
							r6.x = asfloat(asint(r6.z) + -asint(r6.x));
							r6.x = (float)asint(r6.x);
							r6.z = -abs(r8.x) + 1.0;
							r6.z = sqrt(r6.z);
							r6.w = abs(r8.x) * -0.0187293 + 0.074261;
							r6.w = r6.w * abs(r8.x) + -0.2121144;
							r6.w = r6.w * abs(r8.x) + 1.5707288;
							r7.x = r6.z * r6.w;
							r7.x = r7.x * -2.0 + 3.1415927;
							r7.y = asfloat((uint)((r8.x) < (-r8.x)) * 0xffffffffu);
							r7.x = asfloat(asuint(r7.y) & asuint(r7.x));
							r6.z = r6.w * r6.z + r7.x;
							r6.w = r6.z * r6.x;
							r4.zw = max(r4.zw, (float2)-1.0);
							r4.zw = min(r4.zw, (float2)1.0);
							r7.xy = -abs(r4.zw) + (float2)1.0;
							r7.xy = sqrt(r7.xy);
							r8.yz = abs(r4.zw) * (float2)-0.0187293 + (float2)0.074261;
							r8.yz = r8.yz * abs(r4.zw) + (float2)-0.2121144;
							r8.yz = r8.yz * abs(r4.zw) + (float2)1.5707288;
							r9.xy = r7.xy * r8.yz;
							r9.xy = r9.xy * (float2)-2.0 + (float2)3.1415927;
							r4.zw = asfloat((uint2)((r4.zw) < (-r4.zw)) * 0xffffffffu);
							r4.zw = asfloat(asuint(r4.zw) & asuint(r9.xy));
							r4.zw = r8.yz * r7.xy + r4.zw;
							r4.z = -r6.x * r6.z + -r4.z;
							r4.z = max(r4.z, -1.5707964);
							r7.x = r6.x * r6.z + r4.z;
							r4.z = -r6.x * r6.z + r4.w;
							r4.z = min(r4.z, 1.5707964);
							r7.y = r6.x * r6.z + r4.z;
							r4.z = sin(r6.w);
							r7.xy = r7.xy + r7.xy;
							r6.xz = -r6.xx * r6.zz + r7.xy;
							r6.xz = cos(r6.xz);
							r6.xz = r8.xx + -r6.xz;
							r4.zw = r7.xy * r4.zz + r6.xz;
							r3.w = r3.w * r3.w + r7.w;
							r3.w = r3.w * 0.25;
							r4.z = r4.w + r4.z;
							r4.z = r4.z + _AO_Bias.x;
							r0.z = r3.w * r4.z + r0.z;
							r1.y = asfloat(asint(r1.y) + 1);
						}
						r2.y = saturate(r0.z * 0.25);
					}
					else
					{
						r2.xy = float2(65504.0, 1.0);
					}
					o0.xy = r2.yx;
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

			Texture2D _CameraDepthTexture; SamplerState sampler_CameraDepthTexture;
			Texture2D _AO_GBufferNormals; SamplerState sampler_AO_GBufferNormals;
			float4 _AO_Target_TexelSize;
			float2 _AO_FadeParams;
			float4 _AO_Levels;
			float _AO_Radius;
			float _AO_ThicknessDecay;
			float4 _AO_FadeValues;
			float4 _AO_UVToView;
			float4x4 _AO_CameraViewLeft;
			float _AO_HalfProjScale;
			float _AO_TemporalDirections;
			float _AO_TemporalOffsets;
			float _AO_Bias;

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
					float4 r0 = 0;
					o0.xy = v0.xy * (float2)2.0 + (float2)-1.0;
					o0.zw = float2(0, 1.0);
					r0.xy = v0.xy * (float2)2.0 + (float2)-1.0;
					r0.y = r0.y * _ProjectionParams.x;
					r0.xz = r0.xy * (float2)0.5;
					o1.xy = r0.xz + (float2)0.5;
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
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0, r7 = 0, r8 = 0, r9 = 0, r10 = 0, r11 = 0, r12 = 0;
					r0.xy = -_AO_Target_TexelSize.xy * (float2)0.25 + v1.xy;
					r1.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r0.xy, 0).xyzw;
					r0.z = _ZBufferParams.z * r1.x + _ZBufferParams.w;
					r2.x = 1.0 / r0.z;
					r0.z = r2.x + -_AO_FadeParams.x;
					r0.z = max(r0.z, 0);
					r0.z = saturate(r0.z * _AO_FadeParams.y);
					r3.x = _AO_Levels.w;
					r3.y = _AO_Radius.x;
					r3.z = _AO_ThicknessDecay.x;
					r1.yzw = -r3.xyz + _AO_FadeValues.xyw;
					r1.yzw = r0.zzz * r1.yzw + r3.xyz;
					r0.z = asfloat((uint)((1e-06) >= (r1.x)) * 0xffffffffu);
					r0.w = asfloat((uint)((r1.y) < (0.0001)) * 0xffffffffu);
					r0.z = asfloat(asuint(r0.w) | asuint(r0.z));
					if (asuint(r0.z) == 0u)
					{
						r0.zw = r0.xy * _AO_UVToView.xy + _AO_UVToView.zw;
						r2.zw = r2.xx * r0.zw;
						r0.xyzw = _AO_GBufferNormals.Sample(sampler_AO_GBufferNormals, r0.xy).xyzw;
						r0.xyz = r0.xyz * (float3)2.0 + (float3)-1.0;
						r0.w = asfloat((uint)((r0.w) < (1.0)) * 0xffffffffu);
						r3.xyz = -abs(r0.xyx) + (float3)1.0;
						r4.z = -abs(r0.y) + r3.x;
						r1.x = asfloat((uint)((r4.z) >= (0)) * 0xffffffffu);
						r3.xw = asfloat((uint2)(((float2)0) < (r0.xy)) * 0xffffffffu);
						r5.xy = asfloat((uint2)((r0.xy) < ((float2)0)) * 0xffffffffu);
						r3.xw = asfloat(-asint(r3.xw) + asint(r5.xy));
						r3.xw = (float2)asint(r3.xw);
						r3.xy = r3.xw * r3.yz;
						r4.xy = (asuint(r1.xx) != 0u) ? r0.xy : r3.xy;
						r0.xyz = (asuint(r0.www) != 0u) ? r4.xyz : r0.xyz;
						r3.xyz = r0.yyy * transpose(_AO_CameraViewLeft)[1].xyz;
						r0.xyw = transpose(_AO_CameraViewLeft)[0].xyz * r0.xxx + r3.xyz;
						r0.xyz = transpose(_AO_CameraViewLeft)[2].xyz * r0.zzz + r0.xyw;
						r0.w = dot(r0.xyz, r0.xyz);
						r0.w = rsqrt(r0.w);
						r0.xyz = r0.www * r0.xyz;
						r1.x = dot(-r2.xzw, -r2.xzw);
						r1.x = rsqrt(r1.x);
						r3.xyz = r1.xxx * -r2.zwx;
						r1.x = dot(r3.xy, r3.xy);
						r1.y = r1.z * _AO_HalfProjScale.x;
						r1.y = r1.y / r2.x;
						r1.y = min(r1.y, 512.0);
						r1.y = max(r1.y, 5.0);
						r1.z = r1.z * r1.z;
						r1.z = 2.0 / r1.z;
						r1.y = r1.y * 0.16666667;
						r4.xy = v1.xy * _AO_Target_TexelSize.zw;
						r4.zw = asfloat((int2)(r4.xy));
						r3.w = asfloat(-asint(r4.z) + asint(r4.w));
						r3.w = asfloat(asuint(r3.w) & 0x00000003u);
						r3.w = (float)asint(r3.w);
						r4.xy = trunc(r4.xy);
						r4.x = dot(r4.xy, float2(0.06711056, 0.00583715));
						r4.x = frac(r4.x);
						r4.x = r4.x * 52.982918;
						r4.x = frac(r4.x);
						r4.x = r4.x + _AO_TemporalDirections.x;
						r3.w = r3.w * 0.25 + _AO_TemporalOffsets.x;
						r3.w = frac(r3.w);
						r4.x = r4.x * 0.7853982;
						r4.y = r1.y * r3.w;
						r4.y = max(r4.y, 1.0);
						r5.xyzw = r3.wwww + float4(1.0, 2.0, 3.0, 4.0);
						r5.xyzw = r1.yyyy * r5.xyzw;
						r5.xyzw = max(r5.xyzw, float4(2.0, 3.0, 4.0, 5.0));
						r6.y = 0;
						r0.w = -r0.z;
						r0.z = 0;
						r1.y = 0;
						while (true)
						{
							r3.w = asfloat((uint)((asint(r1.y)) >= (4)) * 0xffffffffu);
							if (asuint(r3.w) != 0u) break;
							r3.w = (float)asint(r1.y);
							r3.w = r3.w * 0.7853982 + r4.x;
							float4 sc78 = 0; sc78.x = sin(r3.w);
							r7.x = cos(r3.w);
							r6.x = sc78.x;
							r6.z = r7.x;
							r7.xyz = r3.yzx * r6.yzx;
							r8.xyz = r3.zxy * r6.xyz;
							r8.xyz = r3.yzx * r6.yzx + -r8.xyz;
							r3.w = dot(r0.xyw, r8.xyz);
							r3.w = r1.x * r3.w;
							r8.xyzw = r6.zxzx * _AO_Target_TexelSize.xyxy;
							r9.xy = r4.yy * r8.zw;
							r9.zw = -r9.xy;
							r9.xyzw = r9.xyzw + v1.xyxy;
							r10.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r9.xy, 0).xyzw;
							r4.z = _ZBufferParams.z * r10.x + _ZBufferParams.w;
							r10.z = 1.0 / r4.z;
							r11.xyzw = r9.xyzw * _AO_UVToView.xyxy + _AO_UVToView.zwzw;
							r10.xy = r10.zz * r11.xy;
							r10.xyz = -r2.zwx + r10.xyz;
							r9.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r9.zw, 0).xyzw;
							r4.z = _ZBufferParams.z * r9.x + _ZBufferParams.w;
							r9.z = 1.0 / r4.z;
							r9.xy = r9.zz * r11.zw;
							r9.xyz = -r2.zwx + r9.xyz;
							r11.x = dot(r10.xyz, r10.xyz);
							r11.y = dot(r9.xyz, r9.xyz);
							r4.zw = r11.xy + (float2)0.0001;
							r4.zw = rsqrt(r4.zw);
							r10.x = dot(r10.xyz, r3.xyz);
							r10.y = dot(r9.xyz, r3.xyz);
							r9.xy = r4.zw * r10.xy;
							r9.zw = r1.zz * r11.xy;
							r9.zw = min(r9.zw, (float2)1.0);
							r4.zw = -r10.xy * r4.zw + (float2)-1.0;
							r4.zw = r9.zw * r4.zw + r9.xy;
							r9.xy = asfloat((uint2)(((float2)-1.0) < (r4.zw)) * 0xffffffffu);
							r9.zw = -r4.zw + (float2)-1.0;
							r9.zw = r1.ww * r9.zw + r4.zw;
							r4.zw = (asuint(r9.xy) != 0u) ? r4.zw : r9.zw;
							r9.xyzw = r5.xxyy * r8.zwzw;
							r10.xyzw = r9.xyxy * float4(1.0, 1.0, -1.0, -1.0) + v1.xyxy;
							r11.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r10.xy, 0).xyzw;
							r6.w = _ZBufferParams.z * r11.x + _ZBufferParams.w;
							r11.z = 1.0 / r6.w;
							r12.xyzw = r10.xyzw * _AO_UVToView.xyxy + _AO_UVToView.zwzw;
							r11.xy = r11.zz * r12.xy;
							r11.xyz = -r2.zwx + r11.xyz;
							r10.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r10.zw, 0).xyzw;
							r6.w = _ZBufferParams.z * r10.x + _ZBufferParams.w;
							r10.z = 1.0 / r6.w;
							r10.xy = r10.zz * r12.zw;
							r10.xyz = -r2.zwx + r10.xyz;
							r9.x = dot(r11.xyz, r11.xyz);
							r9.y = dot(r10.xyz, r10.xyz);
							r12.xy = r9.xy + (float2)0.0001;
							r12.xy = rsqrt(r12.xy);
							r11.x = dot(r11.xyz, r3.xyz);
							r11.y = dot(r10.xyz, r3.xyz);
							r10.xy = r12.xy * r11.xy;
							r9.xy = r1.zz * r9.xy;
							r9.xy = min(r9.xy, (float2)1.0);
							r10.zw = -r11.xy * r12.xy + r4.zw;
							r9.xy = r9.xy * r10.zw + r10.xy;
							r10.xy = asfloat((uint2)((r4.zw) < (r9.xy)) * 0xffffffffu);
							r4.zw = r4.zw + -r9.xy;
							r4.zw = r1.ww * r4.zw + r9.xy;
							r4.zw = (asuint(r10.xy) != 0u) ? r9.xy : r4.zw;
							r9.xyzw = r9.zwzw * float4(1.0, 1.0, -1.0, -1.0) + v1.xyxy;
							r10.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r9.xy, 0).xyzw;
							r6.w = _ZBufferParams.z * r10.x + _ZBufferParams.w;
							r10.z = 1.0 / r6.w;
							r11.xyzw = r9.xyzw * _AO_UVToView.xyxy + _AO_UVToView.zwzw;
							r10.xy = r10.zz * r11.xy;
							r10.xyz = -r2.zwx + r10.xyz;
							r9.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r9.zw, 0).xyzw;
							r6.w = _ZBufferParams.z * r9.x + _ZBufferParams.w;
							r9.z = 1.0 / r6.w;
							r9.xy = r9.zz * r11.zw;
							r9.xyz = -r2.zwx + r9.xyz;
							r11.x = dot(r10.xyz, r10.xyz);
							r11.y = dot(r9.xyz, r9.xyz);
							r11.zw = r11.xy + (float2)0.0001;
							r11.zw = rsqrt(r11.zw);
							r10.x = dot(r10.xyz, r3.xyz);
							r10.y = dot(r9.xyz, r3.xyz);
							r9.xy = r11.zw * r10.xy;
							r9.zw = r1.zz * r11.xy;
							r9.zw = min(r9.zw, (float2)1.0);
							r10.xy = -r10.xy * r11.zw + r4.zw;
							r9.xy = r9.zw * r10.xy + r9.xy;
							r9.zw = asfloat((uint2)((r4.zw) < (r9.xy)) * 0xffffffffu);
							r4.zw = r4.zw + -r9.xy;
							r4.zw = r1.ww * r4.zw + r9.xy;
							r4.zw = (asuint(r9.zw) != 0u) ? r9.xy : r4.zw;
							r8.xyzw = r5.zzww * r8.xyzw;
							r9.xyzw = r8.xyxy * float4(1.0, 1.0, -1.0, -1.0) + v1.xyxy;
							r10.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r9.xy, 0).xyzw;
							r6.w = _ZBufferParams.z * r10.x + _ZBufferParams.w;
							r10.z = 1.0 / r6.w;
							r11.xyzw = r9.xyzw * _AO_UVToView.xyxy + _AO_UVToView.zwzw;
							r10.xy = r10.zz * r11.xy;
							r10.xyz = -r2.zwx + r10.xyz;
							r9.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r9.zw, 0).xyzw;
							r6.w = _ZBufferParams.z * r9.x + _ZBufferParams.w;
							r9.z = 1.0 / r6.w;
							r9.xy = r9.zz * r11.zw;
							r9.xyz = -r2.zwx + r9.xyz;
							r8.x = dot(r10.xyz, r10.xyz);
							r8.y = dot(r9.xyz, r9.xyz);
							r11.xy = r8.xy + (float2)0.0001;
							r11.xy = rsqrt(r11.xy);
							r10.x = dot(r10.xyz, r3.xyz);
							r10.y = dot(r9.xyz, r3.xyz);
							r9.xy = r11.xy * r10.xy;
							r8.xy = r1.zz * r8.xy;
							r8.xy = min(r8.xy, (float2)1.0);
							r9.zw = -r10.xy * r11.xy + r4.zw;
							r8.xy = r8.xy * r9.zw + r9.xy;
							r9.xy = asfloat((uint2)((r4.zw) < (r8.xy)) * 0xffffffffu);
							r4.zw = r4.zw + -r8.xy;
							r4.zw = r1.ww * r4.zw + r8.xy;
							r4.zw = (asuint(r9.xy) != 0u) ? r8.xy : r4.zw;
							r8.xyzw = r8.zwzw * float4(1.0, 1.0, -1.0, -1.0) + v1.xyxy;
							r9.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r8.xy, 0).xyzw;
							r6.w = _ZBufferParams.z * r9.x + _ZBufferParams.w;
							r9.z = 1.0 / r6.w;
							r10.xyzw = r8.xyzw * _AO_UVToView.xyxy + _AO_UVToView.zwzw;
							r9.xy = r9.zz * r10.xy;
							r9.xyz = -r2.zwx + r9.xyz;
							r8.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r8.zw, 0).xyzw;
							r6.w = _ZBufferParams.z * r8.x + _ZBufferParams.w;
							r8.z = 1.0 / r6.w;
							r8.xy = r8.zz * r10.zw;
							r8.xyz = -r2.zwx + r8.xyz;
							r10.x = dot(r9.xyz, r9.xyz);
							r10.y = dot(r8.xyz, r8.xyz);
							r10.zw = r10.xy + (float2)0.0001;
							r10.zw = rsqrt(r10.zw);
							r9.x = dot(r9.xyz, r3.xyz);
							r9.y = dot(r8.xyz, r3.xyz);
							r8.xy = r10.zw * r9.xy;
							r8.zw = r1.zz * r10.xy;
							r8.zw = min(r8.zw, (float2)1.0);
							r9.xy = -r9.xy * r10.zw + r4.zw;
							r8.xy = r8.zw * r9.xy + r8.xy;
							r8.zw = asfloat((uint2)((r4.zw) < (r8.xy)) * 0xffffffffu);
							r4.zw = r4.zw + -r8.xy;
							r4.zw = r1.ww * r4.zw + r8.xy;
							r4.zw = (asuint(r8.zw) != 0u) ? r8.xy : r4.zw;
							r6.xzw = r3.zxy * r6.xyz + -r7.xyz;
							r7.x = dot(r6.xzw, r6.xzw);
							r7.x = rsqrt(r7.x);
							r6.xzw = r6.xzw * r7.xxx;
							r7.xyz = r3.zxy * r6.zwx;
							r7.xyz = r3.yzx * r6.wxz + -r7.xyz;
							r7.w = dot(r0.xyw, r6.xzw);
							r6.xzw = -r6.xzw * r7.www + r0.xyw;
							r7.w = dot(r6.xzw, r6.xzw);
							r7.w = sqrt(r7.w);
							r7.w = r7.w + 0.0001;
							r8.x = dot(r6.xzw, r3.xyz);
							r8.x = r8.x / r7.w;
							r8.x = max(r8.x, -1.0);
							r8.x = min(r8.x, 1.0);
							r6.x = dot(r6.xzw, r7.xyz);
							r6.z = asfloat((uint)((0) < (r6.x)) * 0xffffffffu);
							r6.x = asfloat((uint)((r6.x) < (0)) * 0xffffffffu);
							r6.x = asfloat(asint(r6.z) + -asint(r6.x));
							r6.x = (float)asint(r6.x);
							r6.z = -abs(r8.x) + 1.0;
							r6.z = sqrt(r6.z);
							r6.w = abs(r8.x) * -0.0187293 + 0.074261;
							r6.w = r6.w * abs(r8.x) + -0.2121144;
							r6.w = r6.w * abs(r8.x) + 1.5707288;
							r7.x = r6.z * r6.w;
							r7.x = r7.x * -2.0 + 3.1415927;
							r7.y = asfloat((uint)((r8.x) < (-r8.x)) * 0xffffffffu);
							r7.x = asfloat(asuint(r7.y) & asuint(r7.x));
							r6.z = r6.w * r6.z + r7.x;
							r6.w = r6.z * r6.x;
							r4.zw = max(r4.zw, (float2)-1.0);
							r4.zw = min(r4.zw, (float2)1.0);
							r7.xy = -abs(r4.zw) + (float2)1.0;
							r7.xy = sqrt(r7.xy);
							r8.yz = abs(r4.zw) * (float2)-0.0187293 + (float2)0.074261;
							r8.yz = r8.yz * abs(r4.zw) + (float2)-0.2121144;
							r8.yz = r8.yz * abs(r4.zw) + (float2)1.5707288;
							r9.xy = r7.xy * r8.yz;
							r9.xy = r9.xy * (float2)-2.0 + (float2)3.1415927;
							r4.zw = asfloat((uint2)((r4.zw) < (-r4.zw)) * 0xffffffffu);
							r4.zw = asfloat(asuint(r4.zw) & asuint(r9.xy));
							r4.zw = r8.yz * r7.xy + r4.zw;
							r4.z = -r6.x * r6.z + -r4.z;
							r4.z = max(r4.z, -1.5707964);
							r7.x = r6.x * r6.z + r4.z;
							r4.z = -r6.x * r6.z + r4.w;
							r4.z = min(r4.z, 1.5707964);
							r7.y = r6.x * r6.z + r4.z;
							r4.z = sin(r6.w);
							r7.xy = r7.xy + r7.xy;
							r6.xz = -r6.xx * r6.zz + r7.xy;
							r6.xz = cos(r6.xz);
							r6.xz = r8.xx + -r6.xz;
							r4.zw = r7.xy * r4.zz + r6.xz;
							r3.w = r3.w * r3.w + r7.w;
							r3.w = r3.w * 0.25;
							r4.z = r4.w + r4.z;
							r4.z = r4.z + _AO_Bias.x;
							r0.z = r3.w * r4.z + r0.z;
							r1.y = asfloat(asint(r1.y) + 1);
						}
						r2.y = saturate(r0.z * 0.25);
					}
					else
					{
						r2.xy = float2(65504.0, 1.0);
					}
					o0.xy = r2.yx;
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

			Texture2D _CameraDepthTexture; SamplerState sampler_CameraDepthTexture;
			Texture2D _AO_SourceDepthMipmap; SamplerState sampler_AO_SourceDepthMipmap;
			float4 _AO_Target_TexelSize;
			float2 _AO_FadeParams;
			float4 _AO_Levels;
			float _AO_Radius;
			float _AO_ThicknessDecay;
			float4 _AO_FadeValues;
			float4 _AO_UVToView;
			float _AO_HalfProjScale;
			float _AO_TemporalDirections;
			float _AO_TemporalOffsets;
			float4 _AO_Source_TexelSize;
			float _AO_Bias;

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
					float4 r0 = 0;
					o0.xy = v0.xy * (float2)2.0 + (float2)-1.0;
					o0.zw = float2(0, 1.0);
					r0.xy = v0.xy * (float2)2.0 + (float2)-1.0;
					r0.y = r0.y * _ProjectionParams.x;
					r0.xz = r0.xy * (float2)0.5;
					o1.xy = r0.xz + (float2)0.5;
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
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0, r7 = 0, r8 = 0, r9 = 0, r10 = 0;
					r0.xyzw = -_AO_Target_TexelSize.xyxy * (float4)0.25 + v1.xyxy;
					r1.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r0.zw, 0).xyzw;
					r1.y = _ZBufferParams.z * r1.x + _ZBufferParams.w;
					r2.x = 1.0 / r1.y;
					r1.y = r2.x + -_AO_FadeParams.x;
					r1.y = max(r1.y, 0);
					r1.y = saturate(r1.y * _AO_FadeParams.y);
					r3.x = _AO_Levels.w;
					r3.y = _AO_Radius.x;
					r3.z = _AO_ThicknessDecay.x;
					r4.xyz = -r3.xyz + _AO_FadeValues.xyw;
					r1.yzw = r1.yyy * r4.xyz + r3.xyz;
					r1.x = asfloat((uint)((1e-06) >= (r1.x)) * 0xffffffffu);
					r1.y = asfloat((uint)((r1.y) < (0.0001)) * 0xffffffffu);
					r1.x = asfloat(asuint(r1.y) | asuint(r1.x));
					if (asuint(r1.x) == 0u)
					{
						r1.xy = r0.zw * _AO_UVToView.xy + _AO_UVToView.zw;
						r2.zw = r2.xx * r1.xy;
						r3.xyzw = _AO_Target_TexelSize.xyxy * float4(1.0, 0, -1.0, 0) + r0.zwzw;
						r4.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r3.xy, 0).xyzw;
						r1.x = _ZBufferParams.z * r4.x + _ZBufferParams.w;
						r4.x = 1.0 / r1.x;
						r5.xyzw = r3.xyzw * _AO_UVToView.xyxy + _AO_UVToView.zwzw;
						r4.yz = r4.xx * r5.xy;
						r3.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r3.zw, 0).xyzw;
						r1.x = _ZBufferParams.z * r3.x + _ZBufferParams.w;
						r3.x = 1.0 / r1.x;
						r3.yz = r3.xx * r5.zw;
						r0.xyzw = _AO_Target_TexelSize.xyxy * float4(0, 1.0, 0, -1.0) + r0.xyzw;
						r5.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r0.xy, 0).xyzw;
						r1.x = _ZBufferParams.z * r5.x + _ZBufferParams.w;
						r5.y = 1.0 / r1.x;
						r6.xyzw = r0.xyzw * _AO_UVToView.xyxy + _AO_UVToView.zwzw;
						r5.xz = r5.yy * r6.yx;
						r0.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r0.zw, 0).xyzw;
						r0.x = _ZBufferParams.z * r0.x + _ZBufferParams.w;
						r0.y = 1.0 / r0.x;
						r0.xz = r0.yy * r6.wz;
						r4.xyz = -r2.xzw + r4.xyz;
						r3.xyz = r2.xzw + -r3.xyz;
						r5.xyz = -r2.wxz + r5.xyz;
						r0.xyz = -r0.xyz + r2.wxz;
						r0.w = dot(r4.xyz, r4.xyz);
						r1.x = dot(r3.xyz, r3.xyz);
						r0.w = asfloat((uint)((r0.w) < (r1.x)) * 0xffffffffu);
						r3.xyz = (asuint(r0.www) != 0u) ? r4.xyz : r3.xyz;
						r0.w = dot(r5.xyz, r5.xyz);
						r1.x = dot(r0.xyz, r0.xyz);
						r0.w = asfloat((uint)((r0.w) < (r1.x)) * 0xffffffffu);
						r0.xyz = (asuint(r0.www) != 0u) ? r5.xyz : r0.xyz;
						r4.xyz = r0.xyz * r3.xyz;
						r0.xyz = r3.zxy * r0.yzx + -r4.xyz;
						r0.w = dot(r0.xyz, r0.xyz);
						r0.w = rsqrt(r0.w);
						r0.xyz = r0.www * r0.xyz;
						r0.w = dot(-r2.xzw, -r2.xzw);
						r0.w = rsqrt(r0.w);
						r3.xyz = r0.www * -r2.zwx;
						r0.w = dot(r3.xy, r3.xy);
						r1.x = r1.z * _AO_HalfProjScale.x;
						r1.x = r1.x / r2.x;
						r1.x = min(r1.x, 512.0);
						r1.x = max(r1.x, 2.0);
						r1.y = r1.z * r1.z;
						r1.y = 2.0 / r1.y;
						r1.x = r1.x * 0.33333334;
						r4.xy = v1.xy * _AO_Target_TexelSize.zw;
						r4.zw = asfloat((int2)(r4.xy));
						r1.z = asfloat(-asint(r4.z) + asint(r4.w));
						r1.z = asfloat(asuint(r1.z) & 0x00000003u);
						r1.z = (float)asint(r1.z);
						r4.xy = trunc(r4.xy);
						r3.w = dot(r4.xy, float2(0.06711056, 0.00583715));
						r3.w = frac(r3.w);
						r3.w = r3.w * 52.982918;
						r3.w = frac(r3.w);
						r3.w = r3.w + _AO_TemporalDirections.x;
						r1.z = r1.z * 0.25 + _AO_TemporalOffsets.x;
						r1.z = frac(r1.z);
						r3.w = r3.w * 1.5707964;
						r4.x = r1.z * r1.x;
						r4.x = max(r4.x, 1.0);
						r1.z = r1.z + 1.0;
						r1.x = r1.z * r1.x;
						r1.x = max(r1.x, 2.0);
						r5.y = 0;
						r1.z = 0;
						r4.y = 0;
						while (true)
						{
							r4.z = asfloat((uint)((asint(r4.y)) >= (2)) * 0xffffffffu);
							if (asuint(r4.z) != 0u) break;
							r4.z = (float)asint(r4.y);
							r4.z = r4.z * 1.5707964 + r3.w;
							float4 sc95 = 0; sc95.x = sin(r4.z);
							r6.x = cos(r4.z);
							r5.x = sc95.x;
							r5.z = r6.x;
							r6.xyz = r3.yzx * r5.yzx;
							r7.xyz = r3.zxy * r5.xyz;
							r7.xyz = r3.yzx * r5.yzx + -r7.xyz;
							r4.z = dot(-r0.xyz, r7.xyz);
							r4.z = r0.w * r4.z;
							r7.xy = r5.zx * _AO_Target_TexelSize.xy;
							r8.xy = r4.xx * r7.xy;
							r8.zw = -r8.xy;
							r8.xyzw = r8.xyzw + v1.xyxy;
							r9.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r8.xy, 0).xyzw;
							r4.w = _ZBufferParams.z * r9.x + _ZBufferParams.w;
							r9.z = 1.0 / r4.w;
							r10.xyzw = r8.xyzw * _AO_UVToView.xyxy + _AO_UVToView.zwzw;
							r9.xy = r9.zz * r10.xy;
							r8.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r8.zw, 0).xyzw;
							r4.w = _ZBufferParams.z * r8.x + _ZBufferParams.w;
							r8.z = 1.0 / r4.w;
							r8.xy = r8.zz * r10.zw;
							r9.xyz = -r2.zwx + r9.xyz;
							r8.xyz = -r2.zwx + r8.xyz;
							r10.x = dot(r9.xyz, r9.xyz);
							r10.y = dot(r8.xyz, r8.xyz);
							r7.zw = r10.xy + (float2)0.0001;
							r7.zw = rsqrt(r7.zw);
							r9.x = dot(r9.xyz, r3.xyz);
							r9.y = dot(r8.xyz, r3.xyz);
							r8.xy = r7.zw * r9.xy;
							r8.zw = r1.yy * r10.xy;
							r8.zw = min(r8.zw, (float2)1.0);
							r7.zw = -r9.xy * r7.zw + (float2)-1.0;
							r7.zw = r8.zw * r7.zw + r8.xy;
							r8.xy = asfloat((uint2)(((float2)-1.0) < (r7.zw)) * 0xffffffffu);
							r8.zw = -r7.zw + (float2)-1.0;
							r8.zw = r1.ww * r8.zw + r7.zw;
							r7.zw = (asuint(r8.xy) != 0u) ? r7.zw : r8.zw;
							r8.xy = r1.xx * r7.xy;
							r8.zw = -r8.xy;
							r9.xyzw = r8.xyzw + v1.xyxy;
							r7.xy = r8.xy * _AO_Source_TexelSize.zw;
							r4.w = max(r7.y, r7.x);
							r4.w = log2(r4.w);
							r4.w = r4.w * 0.7 + -2.0;
							r4.w = max(r4.w, 0);
							r8.xyzw = _AO_SourceDepthMipmap.SampleLevel(sampler_AO_SourceDepthMipmap, r9.xy, r4.w).xyzw;
							r5.w = _ZBufferParams.z * r8.x + _ZBufferParams.w;
							r8.z = 1.0 / r5.w;
							r10.xyzw = r9.xyzw * _AO_UVToView.xyxy + _AO_UVToView.zwzw;
							r8.xy = r8.zz * r10.xy;
							r9.xyzw = _AO_SourceDepthMipmap.SampleLevel(sampler_AO_SourceDepthMipmap, r9.zw, r4.w).xyzw;
							r4.w = _ZBufferParams.z * r9.x + _ZBufferParams.w;
							r9.z = 1.0 / r4.w;
							r9.xy = r9.zz * r10.zw;
							r8.xyz = -r2.zwx + r8.xyz;
							r9.xyz = -r2.zwx + r9.xyz;
							r7.x = dot(r8.xyz, r8.xyz);
							r7.y = dot(r9.xyz, r9.xyz);
							r10.xy = r7.xy + (float2)0.0001;
							r10.xy = rsqrt(r10.xy);
							r8.x = dot(r8.xyz, r3.xyz);
							r8.y = dot(r9.xyz, r3.xyz);
							r8.zw = r10.xy * r8.xy;
							r7.xy = r1.yy * r7.xy;
							r7.xy = min(r7.xy, (float2)1.0);
							r8.xy = -r8.xy * r10.xy + r7.zw;
							r7.xy = r7.xy * r8.xy + r8.zw;
							r8.xy = asfloat((uint2)((r7.zw) < (r7.xy)) * 0xffffffffu);
							r7.zw = -r7.xy + r7.zw;
							r7.zw = r1.ww * r7.zw + r7.xy;
							r7.xy = (asuint(r8.xy) != 0u) ? r7.xy : r7.zw;
							r5.xzw = r3.zxy * r5.xyz + -r6.xyz;
							r4.w = dot(r5.xzw, r5.xzw);
							r4.w = rsqrt(r4.w);
							r5.xzw = r4.www * r5.xzw;
							r6.xyz = r3.zxy * r5.zwx;
							r6.xyz = r3.yzx * r5.wxz + -r6.xyz;
							r4.w = dot(-r0.xyz, r5.xzw);
							r5.xzw = -r5.xzw * r4.www + -r0.xyz;
							r4.w = dot(r5.xzw, r5.xzw);
							r4.w = sqrt(r4.w);
							r4.w = r4.w + 0.0001;
							r6.w = dot(r5.xzw, r3.xyz);
							r6.w = r6.w / r4.w;
							r6.w = max(r6.w, -1.0);
							r6.w = min(r6.w, 1.0);
							r5.x = dot(r5.xzw, r6.xyz);
							r5.z = asfloat((uint)((0) < (r5.x)) * 0xffffffffu);
							r5.x = asfloat((uint)((r5.x) < (0)) * 0xffffffffu);
							r5.x = asfloat(asint(r5.z) + -asint(r5.x));
							r5.x = (float)asint(r5.x);
							r5.z = -abs(r6.w) + 1.0;
							r5.z = sqrt(r5.z);
							r5.w = abs(r6.w) * -0.0187293 + 0.074261;
							r5.w = r5.w * abs(r6.w) + -0.2121144;
							r5.w = r5.w * abs(r6.w) + 1.5707288;
							r6.x = r5.z * r5.w;
							r6.x = r6.x * -2.0 + 3.1415927;
							r6.y = asfloat((uint)((r6.w) < (-r6.w)) * 0xffffffffu);
							r6.x = asfloat(asuint(r6.y) & asuint(r6.x));
							r5.z = r5.w * r5.z + r6.x;
							r5.w = r5.z * r5.x;
							r6.xy = max(r7.xy, (float2)-1.0);
							r6.xy = min(r6.xy, (float2)1.0);
							r7.xy = -abs(r6.xy) + (float2)1.0;
							r7.xy = sqrt(r7.xy);
							r7.zw = abs(r6.xy) * (float2)-0.0187293 + (float2)0.074261;
							r7.zw = r7.zw * abs(r6.xy) + (float2)-0.2121144;
							r7.zw = r7.zw * abs(r6.xy) + (float2)1.5707288;
							r8.xy = r7.xy * r7.zw;
							r8.xy = r8.xy * (float2)-2.0 + (float2)3.1415927;
							r6.xy = asfloat((uint2)((r6.xy) < (-r6.xy)) * 0xffffffffu);
							r6.xy = asfloat(asuint(r6.xy) & asuint(r8.xy));
							r6.xy = r7.zw * r7.xy + r6.xy;
							r6.x = -r5.x * r5.z + -r6.x;
							r6.x = max(r6.x, -1.5707964);
							r7.x = r5.x * r5.z + r6.x;
							r6.x = -r5.x * r5.z + r6.y;
							r6.x = min(r6.x, 1.5707964);
							r7.y = r5.x * r5.z + r6.x;
							r5.w = sin(r5.w);
							r6.xy = r7.xy + r7.xy;
							r5.xz = -r5.xx * r5.zz + r6.xy;
							r5.xz = cos(r5.xz);
							r5.xz = r6.ww + -r5.xz;
							r5.xz = r6.xy * r5.ww + r5.xz;
							r4.z = r4.z * r4.z + r4.w;
							r4.z = r4.z * 0.25;
							r4.w = r5.z + r5.x;
							r4.w = r4.w + _AO_Bias.x;
							r1.z = r4.z * r4.w + r1.z;
							r4.y = asfloat(asint(r4.y) + 1);
						}
						r2.y = saturate(r1.z * 0.5);
					}
					else
					{
						r2.xy = float2(65504.0, 1.0);
					}
					o0.xy = r2.yx;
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

			Texture2D _CameraDepthTexture; SamplerState sampler_CameraDepthTexture;
			Texture2D _CameraDepthNormalsTexture; SamplerState sampler_CameraDepthNormalsTexture;
			Texture2D _AO_SourceDepthMipmap; SamplerState sampler_AO_SourceDepthMipmap;
			float4 _AO_Target_TexelSize;
			float2 _AO_FadeParams;
			float4 _AO_Levels;
			float _AO_Radius;
			float _AO_ThicknessDecay;
			float4 _AO_FadeValues;
			float4 _AO_UVToView;
			float _AO_HalfProjScale;
			float _AO_TemporalDirections;
			float _AO_TemporalOffsets;
			float4 _AO_Source_TexelSize;
			float _AO_Bias;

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
					float4 r0 = 0;
					o0.xy = v0.xy * (float2)2.0 + (float2)-1.0;
					o0.zw = float2(0, 1.0);
					r0.xy = v0.xy * (float2)2.0 + (float2)-1.0;
					r0.y = r0.y * _ProjectionParams.x;
					r0.xz = r0.xy * (float2)0.5;
					o1.xy = r0.xz + (float2)0.5;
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
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0, r7 = 0, r8 = 0, r9 = 0, r10 = 0;
					r0.xy = -_AO_Target_TexelSize.xy * (float2)0.25 + v1.xy;
					r1.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r0.xy, 0).xyzw;
					r0.z = _ZBufferParams.z * r1.x + _ZBufferParams.w;
					r2.x = 1.0 / r0.z;
					r0.z = r2.x + -_AO_FadeParams.x;
					r0.z = max(r0.z, 0);
					r0.z = saturate(r0.z * _AO_FadeParams.y);
					r3.x = _AO_Levels.w;
					r3.y = _AO_Radius.x;
					r3.z = _AO_ThicknessDecay.x;
					r1.yzw = -r3.xyz + _AO_FadeValues.xyw;
					r1.yzw = r0.zzz * r1.yzw + r3.xyz;
					r0.z = asfloat((uint)((1e-06) >= (r1.x)) * 0xffffffffu);
					r0.w = asfloat((uint)((r1.y) < (0.0001)) * 0xffffffffu);
					r0.z = asfloat(asuint(r0.w) | asuint(r0.z));
					if (asuint(r0.z) == 0u)
					{
						r0.zw = r0.xy * _AO_UVToView.xy + _AO_UVToView.zw;
						r2.zw = r2.xx * r0.zw;
						r0.xyzw = _CameraDepthNormalsTexture.Sample(sampler_CameraDepthNormalsTexture, r0.xy).xyzw;
						r0.xyz = r0.xyz * float3(3.5554, 3.5554, 0) + float3(-1.7777, -1.7777, 1.0);
						r0.z = dot(r0.xyz, r0.xyz);
						r0.z = 2.0 / r0.z;
						r3.xy = r0.xy * r0.zz;
						r0.x = r0.z + -1.0;
						r3.z = -r0.x;
						r0.x = dot(-r2.xzw, -r2.xzw);
						r0.x = rsqrt(r0.x);
						r0.xyz = r0.xxx * -r2.zwx;
						r0.w = dot(r0.xy, r0.xy);
						r1.x = r1.z * _AO_HalfProjScale.x;
						r1.x = r1.x / r2.x;
						r1.x = min(r1.x, 512.0);
						r1.x = max(r1.x, 2.0);
						r1.y = r1.z * r1.z;
						r1.y = 2.0 / r1.y;
						r1.x = r1.x * 0.33333334;
						r4.xy = v1.xy * _AO_Target_TexelSize.zw;
						r4.zw = asfloat((int2)(r4.xy));
						r1.z = asfloat(-asint(r4.z) + asint(r4.w));
						r1.z = asfloat(asuint(r1.z) & 0x00000003u);
						r1.z = (float)asint(r1.z);
						r4.xy = trunc(r4.xy);
						r3.w = dot(r4.xy, float2(0.06711056, 0.00583715));
						r3.w = frac(r3.w);
						r3.w = r3.w * 52.982918;
						r3.w = frac(r3.w);
						r3.w = r3.w + _AO_TemporalDirections.x;
						r1.z = r1.z * 0.25 + _AO_TemporalOffsets.x;
						r1.z = frac(r1.z);
						r3.w = r3.w * 1.5707964;
						r4.x = r1.z * r1.x;
						r4.x = max(r4.x, 1.0);
						r1.z = r1.z + 1.0;
						r1.x = r1.z * r1.x;
						r1.x = max(r1.x, 2.0);
						r5.y = 0;
						r1.z = 0;
						r4.y = 0;
						while (true)
						{
							r4.z = asfloat((uint)((asint(r4.y)) >= (2)) * 0xffffffffu);
							if (asuint(r4.z) != 0u) break;
							r4.z = (float)asint(r4.y);
							r4.z = r4.z * 1.5707964 + r3.w;
							float4 sc65 = 0; sc65.x = sin(r4.z);
							r6.x = cos(r4.z);
							r5.x = sc65.x;
							r5.z = r6.x;
							r6.xyz = r0.yzx * r5.yzx;
							r7.xyz = r0.zxy * r5.xyz;
							r7.xyz = r0.yzx * r5.yzx + -r7.xyz;
							r4.z = dot(r3.xyz, r7.xyz);
							r4.z = r0.w * r4.z;
							r7.xy = r5.zx * _AO_Target_TexelSize.xy;
							r8.xy = r4.xx * r7.xy;
							r8.zw = -r8.xy;
							r8.xyzw = r8.xyzw + v1.xyxy;
							r9.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r8.xy, 0).xyzw;
							r4.w = _ZBufferParams.z * r9.x + _ZBufferParams.w;
							r9.z = 1.0 / r4.w;
							r10.xyzw = r8.xyzw * _AO_UVToView.xyxy + _AO_UVToView.zwzw;
							r9.xy = r9.zz * r10.xy;
							r8.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r8.zw, 0).xyzw;
							r4.w = _ZBufferParams.z * r8.x + _ZBufferParams.w;
							r8.z = 1.0 / r4.w;
							r8.xy = r8.zz * r10.zw;
							r9.xyz = -r2.zwx + r9.xyz;
							r8.xyz = -r2.zwx + r8.xyz;
							r10.x = dot(r9.xyz, r9.xyz);
							r10.y = dot(r8.xyz, r8.xyz);
							r7.zw = r10.xy + (float2)0.0001;
							r7.zw = rsqrt(r7.zw);
							r9.x = dot(r9.xyz, r0.xyz);
							r9.y = dot(r8.xyz, r0.xyz);
							r8.xy = r7.zw * r9.xy;
							r8.zw = r1.yy * r10.xy;
							r8.zw = min(r8.zw, (float2)1.0);
							r7.zw = -r9.xy * r7.zw + (float2)-1.0;
							r7.zw = r8.zw * r7.zw + r8.xy;
							r8.xy = asfloat((uint2)(((float2)-1.0) < (r7.zw)) * 0xffffffffu);
							r8.zw = -r7.zw + (float2)-1.0;
							r8.zw = r1.ww * r8.zw + r7.zw;
							r7.zw = (asuint(r8.xy) != 0u) ? r7.zw : r8.zw;
							r8.xy = r1.xx * r7.xy;
							r8.zw = -r8.xy;
							r9.xyzw = r8.xyzw + v1.xyxy;
							r7.xy = r8.xy * _AO_Source_TexelSize.zw;
							r4.w = max(r7.y, r7.x);
							r4.w = log2(r4.w);
							r4.w = r4.w * 0.7 + -2.0;
							r4.w = max(r4.w, 0);
							r8.xyzw = _AO_SourceDepthMipmap.SampleLevel(sampler_AO_SourceDepthMipmap, r9.xy, r4.w).xyzw;
							r5.w = _ZBufferParams.z * r8.x + _ZBufferParams.w;
							r8.z = 1.0 / r5.w;
							r10.xyzw = r9.xyzw * _AO_UVToView.xyxy + _AO_UVToView.zwzw;
							r8.xy = r8.zz * r10.xy;
							r9.xyzw = _AO_SourceDepthMipmap.SampleLevel(sampler_AO_SourceDepthMipmap, r9.zw, r4.w).xyzw;
							r4.w = _ZBufferParams.z * r9.x + _ZBufferParams.w;
							r9.z = 1.0 / r4.w;
							r9.xy = r9.zz * r10.zw;
							r8.xyz = -r2.zwx + r8.xyz;
							r9.xyz = -r2.zwx + r9.xyz;
							r7.x = dot(r8.xyz, r8.xyz);
							r7.y = dot(r9.xyz, r9.xyz);
							r10.xy = r7.xy + (float2)0.0001;
							r10.xy = rsqrt(r10.xy);
							r8.x = dot(r8.xyz, r0.xyz);
							r8.y = dot(r9.xyz, r0.xyz);
							r8.zw = r10.xy * r8.xy;
							r7.xy = r1.yy * r7.xy;
							r7.xy = min(r7.xy, (float2)1.0);
							r8.xy = -r8.xy * r10.xy + r7.zw;
							r7.xy = r7.xy * r8.xy + r8.zw;
							r8.xy = asfloat((uint2)((r7.zw) < (r7.xy)) * 0xffffffffu);
							r7.zw = -r7.xy + r7.zw;
							r7.zw = r1.ww * r7.zw + r7.xy;
							r7.xy = (asuint(r8.xy) != 0u) ? r7.xy : r7.zw;
							r5.xzw = r0.zxy * r5.xyz + -r6.xyz;
							r4.w = dot(r5.xzw, r5.xzw);
							r4.w = rsqrt(r4.w);
							r5.xzw = r4.www * r5.xzw;
							r6.xyz = r0.zxy * r5.zwx;
							r6.xyz = r0.yzx * r5.wxz + -r6.xyz;
							r4.w = dot(r3.xyz, r5.xzw);
							r5.xzw = -r5.xzw * r4.www + r3.xyz;
							r4.w = dot(r5.xzw, r5.xzw);
							r4.w = sqrt(r4.w);
							r4.w = r4.w + 0.0001;
							r6.w = dot(r5.xzw, r0.xyz);
							r6.w = r6.w / r4.w;
							r6.w = max(r6.w, -1.0);
							r6.w = min(r6.w, 1.0);
							r5.x = dot(r5.xzw, r6.xyz);
							r5.z = asfloat((uint)((0) < (r5.x)) * 0xffffffffu);
							r5.x = asfloat((uint)((r5.x) < (0)) * 0xffffffffu);
							r5.x = asfloat(asint(r5.z) + -asint(r5.x));
							r5.x = (float)asint(r5.x);
							r5.z = -abs(r6.w) + 1.0;
							r5.z = sqrt(r5.z);
							r5.w = abs(r6.w) * -0.0187293 + 0.074261;
							r5.w = r5.w * abs(r6.w) + -0.2121144;
							r5.w = r5.w * abs(r6.w) + 1.5707288;
							r6.x = r5.z * r5.w;
							r6.x = r6.x * -2.0 + 3.1415927;
							r6.y = asfloat((uint)((r6.w) < (-r6.w)) * 0xffffffffu);
							r6.x = asfloat(asuint(r6.y) & asuint(r6.x));
							r5.z = r5.w * r5.z + r6.x;
							r5.w = r5.z * r5.x;
							r6.xy = max(r7.xy, (float2)-1.0);
							r6.xy = min(r6.xy, (float2)1.0);
							r7.xy = -abs(r6.xy) + (float2)1.0;
							r7.xy = sqrt(r7.xy);
							r7.zw = abs(r6.xy) * (float2)-0.0187293 + (float2)0.074261;
							r7.zw = r7.zw * abs(r6.xy) + (float2)-0.2121144;
							r7.zw = r7.zw * abs(r6.xy) + (float2)1.5707288;
							r8.xy = r7.xy * r7.zw;
							r8.xy = r8.xy * (float2)-2.0 + (float2)3.1415927;
							r6.xy = asfloat((uint2)((r6.xy) < (-r6.xy)) * 0xffffffffu);
							r6.xy = asfloat(asuint(r6.xy) & asuint(r8.xy));
							r6.xy = r7.zw * r7.xy + r6.xy;
							r6.x = -r5.x * r5.z + -r6.x;
							r6.x = max(r6.x, -1.5707964);
							r7.x = r5.x * r5.z + r6.x;
							r6.x = -r5.x * r5.z + r6.y;
							r6.x = min(r6.x, 1.5707964);
							r7.y = r5.x * r5.z + r6.x;
							r5.w = sin(r5.w);
							r6.xy = r7.xy + r7.xy;
							r5.xz = -r5.xx * r5.zz + r6.xy;
							r5.xz = cos(r5.xz);
							r5.xz = r6.ww + -r5.xz;
							r5.xz = r6.xy * r5.ww + r5.xz;
							r4.z = r4.z * r4.z + r4.w;
							r4.z = r4.z * 0.25;
							r4.w = r5.z + r5.x;
							r4.w = r4.w + _AO_Bias.x;
							r1.z = r4.z * r4.w + r1.z;
							r4.y = asfloat(asint(r4.y) + 1);
						}
						r2.y = saturate(r1.z * 0.5);
					}
					else
					{
						r2.xy = float2(65504.0, 1.0);
					}
					o0.xy = r2.yx;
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

			Texture2D _CameraDepthTexture; SamplerState sampler_CameraDepthTexture;
			Texture2D _AO_GBufferNormals; SamplerState sampler_AO_GBufferNormals;
			Texture2D _AO_SourceDepthMipmap; SamplerState sampler_AO_SourceDepthMipmap;
			float4 _AO_Target_TexelSize;
			float2 _AO_FadeParams;
			float4 _AO_Levels;
			float _AO_Radius;
			float _AO_ThicknessDecay;
			float4 _AO_FadeValues;
			float4 _AO_UVToView;
			float4x4 _AO_CameraViewLeft;
			float _AO_HalfProjScale;
			float _AO_TemporalDirections;
			float _AO_TemporalOffsets;
			float4 _AO_Source_TexelSize;
			float _AO_Bias;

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
					float4 r0 = 0;
					o0.xy = v0.xy * (float2)2.0 + (float2)-1.0;
					o0.zw = float2(0, 1.0);
					r0.xy = v0.xy * (float2)2.0 + (float2)-1.0;
					r0.y = r0.y * _ProjectionParams.x;
					r0.xz = r0.xy * (float2)0.5;
					o1.xy = r0.xz + (float2)0.5;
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
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0, r7 = 0, r8 = 0, r9 = 0, r10 = 0;
					r0.xy = -_AO_Target_TexelSize.xy * (float2)0.25 + v1.xy;
					r1.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r0.xy, 0).xyzw;
					r0.z = _ZBufferParams.z * r1.x + _ZBufferParams.w;
					r2.x = 1.0 / r0.z;
					r0.z = r2.x + -_AO_FadeParams.x;
					r0.z = max(r0.z, 0);
					r0.z = saturate(r0.z * _AO_FadeParams.y);
					r3.x = _AO_Levels.w;
					r3.y = _AO_Radius.x;
					r3.z = _AO_ThicknessDecay.x;
					r1.yzw = -r3.xyz + _AO_FadeValues.xyw;
					r1.yzw = r0.zzz * r1.yzw + r3.xyz;
					r0.z = asfloat((uint)((1e-06) >= (r1.x)) * 0xffffffffu);
					r0.w = asfloat((uint)((r1.y) < (0.0001)) * 0xffffffffu);
					r0.z = asfloat(asuint(r0.w) | asuint(r0.z));
					if (asuint(r0.z) == 0u)
					{
						r0.zw = r0.xy * _AO_UVToView.xy + _AO_UVToView.zw;
						r2.zw = r2.xx * r0.zw;
						r0.xyzw = _AO_GBufferNormals.Sample(sampler_AO_GBufferNormals, r0.xy).xyzw;
						r0.xyz = r0.xyz * (float3)2.0 + (float3)-1.0;
						r3.xyz = r0.yyy * transpose(_AO_CameraViewLeft)[1].xyz;
						r0.xyw = transpose(_AO_CameraViewLeft)[0].xyz * r0.xxx + r3.xyz;
						r0.xyz = transpose(_AO_CameraViewLeft)[2].xyz * r0.zzz + r0.xyw;
						r0.w = dot(r0.xyz, r0.xyz);
						r0.w = rsqrt(r0.w);
						r0.xyz = r0.www * r0.xyz;
						r1.x = dot(-r2.xzw, -r2.xzw);
						r1.x = rsqrt(r1.x);
						r3.xyz = r1.xxx * -r2.zwx;
						r1.x = dot(r3.xy, r3.xy);
						r1.y = r1.z * _AO_HalfProjScale.x;
						r1.y = r1.y / r2.x;
						r1.y = min(r1.y, 512.0);
						r1.y = max(r1.y, 2.0);
						r1.z = r1.z * r1.z;
						r1.z = 2.0 / r1.z;
						r1.y = r1.y * 0.33333334;
						r4.xy = v1.xy * _AO_Target_TexelSize.zw;
						r4.zw = asfloat((int2)(r4.xy));
						r3.w = asfloat(-asint(r4.z) + asint(r4.w));
						r3.w = asfloat(asuint(r3.w) & 0x00000003u);
						r3.w = (float)asint(r3.w);
						r4.xy = trunc(r4.xy);
						r4.x = dot(r4.xy, float2(0.06711056, 0.00583715));
						r4.x = frac(r4.x);
						r4.x = r4.x * 52.982918;
						r4.x = frac(r4.x);
						r4.x = r4.x + _AO_TemporalDirections.x;
						r3.w = r3.w * 0.25 + _AO_TemporalOffsets.x;
						r3.w = frac(r3.w);
						r4.x = r4.x * 1.5707964;
						r4.y = r1.y * r3.w;
						r4.y = max(r4.y, 1.0);
						r3.w = r3.w + 1.0;
						r1.y = r1.y * r3.w;
						r1.y = max(r1.y, 2.0);
						r5.y = 0;
						r0.w = -r0.z;
						r0.z = 0;
						r3.w = 0;
						while (true)
						{
							r4.z = asfloat((uint)((asint(r3.w)) >= (2)) * 0xffffffffu);
							if (asuint(r4.z) != 0u) break;
							r4.z = (float)asint(r3.w);
							r4.z = r4.z * 1.5707964 + r4.x;
							float4 sc67 = 0; sc67.x = sin(r4.z);
							r6.x = cos(r4.z);
							r5.x = sc67.x;
							r5.z = r6.x;
							r6.xyz = r3.yzx * r5.yzx;
							r7.xyz = r3.zxy * r5.xyz;
							r7.xyz = r3.yzx * r5.yzx + -r7.xyz;
							r4.z = dot(r0.xyw, r7.xyz);
							r4.z = r1.x * r4.z;
							r7.xy = r5.zx * _AO_Target_TexelSize.xy;
							r8.xy = r4.yy * r7.xy;
							r8.zw = -r8.xy;
							r8.xyzw = r8.xyzw + v1.xyxy;
							r9.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r8.xy, 0).xyzw;
							r4.w = _ZBufferParams.z * r9.x + _ZBufferParams.w;
							r9.z = 1.0 / r4.w;
							r10.xyzw = r8.xyzw * _AO_UVToView.xyxy + _AO_UVToView.zwzw;
							r9.xy = r9.zz * r10.xy;
							r8.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r8.zw, 0).xyzw;
							r4.w = _ZBufferParams.z * r8.x + _ZBufferParams.w;
							r8.z = 1.0 / r4.w;
							r8.xy = r8.zz * r10.zw;
							r9.xyz = -r2.zwx + r9.xyz;
							r8.xyz = -r2.zwx + r8.xyz;
							r10.x = dot(r9.xyz, r9.xyz);
							r10.y = dot(r8.xyz, r8.xyz);
							r7.zw = r10.xy + (float2)0.0001;
							r7.zw = rsqrt(r7.zw);
							r9.x = dot(r9.xyz, r3.xyz);
							r9.y = dot(r8.xyz, r3.xyz);
							r8.xy = r7.zw * r9.xy;
							r8.zw = r1.zz * r10.xy;
							r8.zw = min(r8.zw, (float2)1.0);
							r7.zw = -r9.xy * r7.zw + (float2)-1.0;
							r7.zw = r8.zw * r7.zw + r8.xy;
							r8.xy = asfloat((uint2)(((float2)-1.0) < (r7.zw)) * 0xffffffffu);
							r8.zw = -r7.zw + (float2)-1.0;
							r8.zw = r1.ww * r8.zw + r7.zw;
							r7.zw = (asuint(r8.xy) != 0u) ? r7.zw : r8.zw;
							r8.xy = r1.yy * r7.xy;
							r8.zw = -r8.xy;
							r9.xyzw = r8.xyzw + v1.xyxy;
							r7.xy = r8.xy * _AO_Source_TexelSize.zw;
							r4.w = max(r7.y, r7.x);
							r4.w = log2(r4.w);
							r4.w = r4.w * 0.7 + -2.0;
							r4.w = max(r4.w, 0);
							r8.xyzw = _AO_SourceDepthMipmap.SampleLevel(sampler_AO_SourceDepthMipmap, r9.xy, r4.w).xyzw;
							r5.w = _ZBufferParams.z * r8.x + _ZBufferParams.w;
							r8.z = 1.0 / r5.w;
							r10.xyzw = r9.xyzw * _AO_UVToView.xyxy + _AO_UVToView.zwzw;
							r8.xy = r8.zz * r10.xy;
							r9.xyzw = _AO_SourceDepthMipmap.SampleLevel(sampler_AO_SourceDepthMipmap, r9.zw, r4.w).xyzw;
							r4.w = _ZBufferParams.z * r9.x + _ZBufferParams.w;
							r9.z = 1.0 / r4.w;
							r9.xy = r9.zz * r10.zw;
							r8.xyz = -r2.zwx + r8.xyz;
							r9.xyz = -r2.zwx + r9.xyz;
							r7.x = dot(r8.xyz, r8.xyz);
							r7.y = dot(r9.xyz, r9.xyz);
							r10.xy = r7.xy + (float2)0.0001;
							r10.xy = rsqrt(r10.xy);
							r8.x = dot(r8.xyz, r3.xyz);
							r8.y = dot(r9.xyz, r3.xyz);
							r8.zw = r10.xy * r8.xy;
							r7.xy = r1.zz * r7.xy;
							r7.xy = min(r7.xy, (float2)1.0);
							r8.xy = -r8.xy * r10.xy + r7.zw;
							r7.xy = r7.xy * r8.xy + r8.zw;
							r8.xy = asfloat((uint2)((r7.zw) < (r7.xy)) * 0xffffffffu);
							r7.zw = -r7.xy + r7.zw;
							r7.zw = r1.ww * r7.zw + r7.xy;
							r7.xy = (asuint(r8.xy) != 0u) ? r7.xy : r7.zw;
							r5.xzw = r3.zxy * r5.xyz + -r6.xyz;
							r4.w = dot(r5.xzw, r5.xzw);
							r4.w = rsqrt(r4.w);
							r5.xzw = r4.www * r5.xzw;
							r6.xyz = r3.zxy * r5.zwx;
							r6.xyz = r3.yzx * r5.wxz + -r6.xyz;
							r4.w = dot(r0.xyw, r5.xzw);
							r5.xzw = -r5.xzw * r4.www + r0.xyw;
							r4.w = dot(r5.xzw, r5.xzw);
							r4.w = sqrt(r4.w);
							r4.w = r4.w + 0.0001;
							r6.w = dot(r5.xzw, r3.xyz);
							r6.w = r6.w / r4.w;
							r6.w = max(r6.w, -1.0);
							r6.w = min(r6.w, 1.0);
							r5.x = dot(r5.xzw, r6.xyz);
							r5.z = asfloat((uint)((0) < (r5.x)) * 0xffffffffu);
							r5.x = asfloat((uint)((r5.x) < (0)) * 0xffffffffu);
							r5.x = asfloat(asint(r5.z) + -asint(r5.x));
							r5.x = (float)asint(r5.x);
							r5.z = -abs(r6.w) + 1.0;
							r5.z = sqrt(r5.z);
							r5.w = abs(r6.w) * -0.0187293 + 0.074261;
							r5.w = r5.w * abs(r6.w) + -0.2121144;
							r5.w = r5.w * abs(r6.w) + 1.5707288;
							r6.x = r5.z * r5.w;
							r6.x = r6.x * -2.0 + 3.1415927;
							r6.y = asfloat((uint)((r6.w) < (-r6.w)) * 0xffffffffu);
							r6.x = asfloat(asuint(r6.y) & asuint(r6.x));
							r5.z = r5.w * r5.z + r6.x;
							r5.w = r5.z * r5.x;
							r6.xy = max(r7.xy, (float2)-1.0);
							r6.xy = min(r6.xy, (float2)1.0);
							r7.xy = -abs(r6.xy) + (float2)1.0;
							r7.xy = sqrt(r7.xy);
							r7.zw = abs(r6.xy) * (float2)-0.0187293 + (float2)0.074261;
							r7.zw = r7.zw * abs(r6.xy) + (float2)-0.2121144;
							r7.zw = r7.zw * abs(r6.xy) + (float2)1.5707288;
							r8.xy = r7.xy * r7.zw;
							r8.xy = r8.xy * (float2)-2.0 + (float2)3.1415927;
							r6.xy = asfloat((uint2)((r6.xy) < (-r6.xy)) * 0xffffffffu);
							r6.xy = asfloat(asuint(r6.xy) & asuint(r8.xy));
							r6.xy = r7.zw * r7.xy + r6.xy;
							r6.x = -r5.x * r5.z + -r6.x;
							r6.x = max(r6.x, -1.5707964);
							r7.x = r5.x * r5.z + r6.x;
							r6.x = -r5.x * r5.z + r6.y;
							r6.x = min(r6.x, 1.5707964);
							r7.y = r5.x * r5.z + r6.x;
							r5.w = sin(r5.w);
							r6.xy = r7.xy + r7.xy;
							r5.xz = -r5.xx * r5.zz + r6.xy;
							r5.xz = cos(r5.xz);
							r5.xz = r6.ww + -r5.xz;
							r5.xz = r6.xy * r5.ww + r5.xz;
							r4.z = r4.z * r4.z + r4.w;
							r4.z = r4.z * 0.25;
							r4.w = r5.z + r5.x;
							r4.w = r4.w + _AO_Bias.x;
							r0.z = r4.z * r4.w + r0.z;
							r3.w = asfloat(asint(r3.w) + 1);
						}
						r2.y = saturate(r0.z * 0.5);
					}
					else
					{
						r2.xy = float2(65504.0, 1.0);
					}
					o0.xy = r2.yx;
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

			Texture2D _CameraDepthTexture; SamplerState sampler_CameraDepthTexture;
			Texture2D _AO_GBufferNormals; SamplerState sampler_AO_GBufferNormals;
			Texture2D _AO_SourceDepthMipmap; SamplerState sampler_AO_SourceDepthMipmap;
			float4 _AO_Target_TexelSize;
			float2 _AO_FadeParams;
			float4 _AO_Levels;
			float _AO_Radius;
			float _AO_ThicknessDecay;
			float4 _AO_FadeValues;
			float4 _AO_UVToView;
			float4x4 _AO_CameraViewLeft;
			float _AO_HalfProjScale;
			float _AO_TemporalDirections;
			float _AO_TemporalOffsets;
			float4 _AO_Source_TexelSize;
			float _AO_Bias;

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
					float4 r0 = 0;
					o0.xy = v0.xy * (float2)2.0 + (float2)-1.0;
					o0.zw = float2(0, 1.0);
					r0.xy = v0.xy * (float2)2.0 + (float2)-1.0;
					r0.y = r0.y * _ProjectionParams.x;
					r0.xz = r0.xy * (float2)0.5;
					o1.xy = r0.xz + (float2)0.5;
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
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0, r7 = 0, r8 = 0, r9 = 0, r10 = 0;
					r0.xy = -_AO_Target_TexelSize.xy * (float2)0.25 + v1.xy;
					r1.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r0.xy, 0).xyzw;
					r0.z = _ZBufferParams.z * r1.x + _ZBufferParams.w;
					r2.x = 1.0 / r0.z;
					r0.z = r2.x + -_AO_FadeParams.x;
					r0.z = max(r0.z, 0);
					r0.z = saturate(r0.z * _AO_FadeParams.y);
					r3.x = _AO_Levels.w;
					r3.y = _AO_Radius.x;
					r3.z = _AO_ThicknessDecay.x;
					r1.yzw = -r3.xyz + _AO_FadeValues.xyw;
					r1.yzw = r0.zzz * r1.yzw + r3.xyz;
					r0.z = asfloat((uint)((1e-06) >= (r1.x)) * 0xffffffffu);
					r0.w = asfloat((uint)((r1.y) < (0.0001)) * 0xffffffffu);
					r0.z = asfloat(asuint(r0.w) | asuint(r0.z));
					if (asuint(r0.z) == 0u)
					{
						r0.zw = r0.xy * _AO_UVToView.xy + _AO_UVToView.zw;
						r2.zw = r2.xx * r0.zw;
						r0.xyzw = _AO_GBufferNormals.Sample(sampler_AO_GBufferNormals, r0.xy).xyzw;
						r0.xyz = r0.xyz * (float3)2.0 + (float3)-1.0;
						r0.w = asfloat((uint)((r0.w) < (1.0)) * 0xffffffffu);
						r3.xyz = -abs(r0.xyx) + (float3)1.0;
						r4.z = -abs(r0.y) + r3.x;
						r1.x = asfloat((uint)((r4.z) >= (0)) * 0xffffffffu);
						r3.xw = asfloat((uint2)(((float2)0) < (r0.xy)) * 0xffffffffu);
						r5.xy = asfloat((uint2)((r0.xy) < ((float2)0)) * 0xffffffffu);
						r3.xw = asfloat(-asint(r3.xw) + asint(r5.xy));
						r3.xw = (float2)asint(r3.xw);
						r3.xy = r3.xw * r3.yz;
						r4.xy = (asuint(r1.xx) != 0u) ? r0.xy : r3.xy;
						r0.xyz = (asuint(r0.www) != 0u) ? r4.xyz : r0.xyz;
						r3.xyz = r0.yyy * transpose(_AO_CameraViewLeft)[1].xyz;
						r0.xyw = transpose(_AO_CameraViewLeft)[0].xyz * r0.xxx + r3.xyz;
						r0.xyz = transpose(_AO_CameraViewLeft)[2].xyz * r0.zzz + r0.xyw;
						r0.w = dot(r0.xyz, r0.xyz);
						r0.w = rsqrt(r0.w);
						r0.xyz = r0.www * r0.xyz;
						r1.x = dot(-r2.xzw, -r2.xzw);
						r1.x = rsqrt(r1.x);
						r3.xyz = r1.xxx * -r2.zwx;
						r1.x = dot(r3.xy, r3.xy);
						r1.y = r1.z * _AO_HalfProjScale.x;
						r1.y = r1.y / r2.x;
						r1.y = min(r1.y, 512.0);
						r1.y = max(r1.y, 2.0);
						r1.z = r1.z * r1.z;
						r1.z = 2.0 / r1.z;
						r1.y = r1.y * 0.33333334;
						r4.xy = v1.xy * _AO_Target_TexelSize.zw;
						r4.zw = asfloat((int2)(r4.xy));
						r3.w = asfloat(-asint(r4.z) + asint(r4.w));
						r3.w = asfloat(asuint(r3.w) & 0x00000003u);
						r3.w = (float)asint(r3.w);
						r4.xy = trunc(r4.xy);
						r4.x = dot(r4.xy, float2(0.06711056, 0.00583715));
						r4.x = frac(r4.x);
						r4.x = r4.x * 52.982918;
						r4.x = frac(r4.x);
						r4.x = r4.x + _AO_TemporalDirections.x;
						r3.w = r3.w * 0.25 + _AO_TemporalOffsets.x;
						r3.w = frac(r3.w);
						r4.x = r4.x * 1.5707964;
						r4.y = r1.y * r3.w;
						r4.y = max(r4.y, 1.0);
						r3.w = r3.w + 1.0;
						r1.y = r1.y * r3.w;
						r1.y = max(r1.y, 2.0);
						r5.y = 0;
						r0.w = -r0.z;
						r0.z = 0;
						r3.w = 0;
						while (true)
						{
							r4.z = asfloat((uint)((asint(r3.w)) >= (2)) * 0xffffffffu);
							if (asuint(r4.z) != 0u) break;
							r4.z = (float)asint(r3.w);
							r4.z = r4.z * 1.5707964 + r4.x;
							float4 sc78 = 0; sc78.x = sin(r4.z);
							r6.x = cos(r4.z);
							r5.x = sc78.x;
							r5.z = r6.x;
							r6.xyz = r3.yzx * r5.yzx;
							r7.xyz = r3.zxy * r5.xyz;
							r7.xyz = r3.yzx * r5.yzx + -r7.xyz;
							r4.z = dot(r0.xyw, r7.xyz);
							r4.z = r1.x * r4.z;
							r7.xy = r5.zx * _AO_Target_TexelSize.xy;
							r8.xy = r4.yy * r7.xy;
							r8.zw = -r8.xy;
							r8.xyzw = r8.xyzw + v1.xyxy;
							r9.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r8.xy, 0).xyzw;
							r4.w = _ZBufferParams.z * r9.x + _ZBufferParams.w;
							r9.z = 1.0 / r4.w;
							r10.xyzw = r8.xyzw * _AO_UVToView.xyxy + _AO_UVToView.zwzw;
							r9.xy = r9.zz * r10.xy;
							r8.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r8.zw, 0).xyzw;
							r4.w = _ZBufferParams.z * r8.x + _ZBufferParams.w;
							r8.z = 1.0 / r4.w;
							r8.xy = r8.zz * r10.zw;
							r9.xyz = -r2.zwx + r9.xyz;
							r8.xyz = -r2.zwx + r8.xyz;
							r10.x = dot(r9.xyz, r9.xyz);
							r10.y = dot(r8.xyz, r8.xyz);
							r7.zw = r10.xy + (float2)0.0001;
							r7.zw = rsqrt(r7.zw);
							r9.x = dot(r9.xyz, r3.xyz);
							r9.y = dot(r8.xyz, r3.xyz);
							r8.xy = r7.zw * r9.xy;
							r8.zw = r1.zz * r10.xy;
							r8.zw = min(r8.zw, (float2)1.0);
							r7.zw = -r9.xy * r7.zw + (float2)-1.0;
							r7.zw = r8.zw * r7.zw + r8.xy;
							r8.xy = asfloat((uint2)(((float2)-1.0) < (r7.zw)) * 0xffffffffu);
							r8.zw = -r7.zw + (float2)-1.0;
							r8.zw = r1.ww * r8.zw + r7.zw;
							r7.zw = (asuint(r8.xy) != 0u) ? r7.zw : r8.zw;
							r8.xy = r1.yy * r7.xy;
							r8.zw = -r8.xy;
							r9.xyzw = r8.xyzw + v1.xyxy;
							r7.xy = r8.xy * _AO_Source_TexelSize.zw;
							r4.w = max(r7.y, r7.x);
							r4.w = log2(r4.w);
							r4.w = r4.w * 0.7 + -2.0;
							r4.w = max(r4.w, 0);
							r8.xyzw = _AO_SourceDepthMipmap.SampleLevel(sampler_AO_SourceDepthMipmap, r9.xy, r4.w).xyzw;
							r5.w = _ZBufferParams.z * r8.x + _ZBufferParams.w;
							r8.z = 1.0 / r5.w;
							r10.xyzw = r9.xyzw * _AO_UVToView.xyxy + _AO_UVToView.zwzw;
							r8.xy = r8.zz * r10.xy;
							r9.xyzw = _AO_SourceDepthMipmap.SampleLevel(sampler_AO_SourceDepthMipmap, r9.zw, r4.w).xyzw;
							r4.w = _ZBufferParams.z * r9.x + _ZBufferParams.w;
							r9.z = 1.0 / r4.w;
							r9.xy = r9.zz * r10.zw;
							r8.xyz = -r2.zwx + r8.xyz;
							r9.xyz = -r2.zwx + r9.xyz;
							r7.x = dot(r8.xyz, r8.xyz);
							r7.y = dot(r9.xyz, r9.xyz);
							r10.xy = r7.xy + (float2)0.0001;
							r10.xy = rsqrt(r10.xy);
							r8.x = dot(r8.xyz, r3.xyz);
							r8.y = dot(r9.xyz, r3.xyz);
							r8.zw = r10.xy * r8.xy;
							r7.xy = r1.zz * r7.xy;
							r7.xy = min(r7.xy, (float2)1.0);
							r8.xy = -r8.xy * r10.xy + r7.zw;
							r7.xy = r7.xy * r8.xy + r8.zw;
							r8.xy = asfloat((uint2)((r7.zw) < (r7.xy)) * 0xffffffffu);
							r7.zw = -r7.xy + r7.zw;
							r7.zw = r1.ww * r7.zw + r7.xy;
							r7.xy = (asuint(r8.xy) != 0u) ? r7.xy : r7.zw;
							r5.xzw = r3.zxy * r5.xyz + -r6.xyz;
							r4.w = dot(r5.xzw, r5.xzw);
							r4.w = rsqrt(r4.w);
							r5.xzw = r4.www * r5.xzw;
							r6.xyz = r3.zxy * r5.zwx;
							r6.xyz = r3.yzx * r5.wxz + -r6.xyz;
							r4.w = dot(r0.xyw, r5.xzw);
							r5.xzw = -r5.xzw * r4.www + r0.xyw;
							r4.w = dot(r5.xzw, r5.xzw);
							r4.w = sqrt(r4.w);
							r4.w = r4.w + 0.0001;
							r6.w = dot(r5.xzw, r3.xyz);
							r6.w = r6.w / r4.w;
							r6.w = max(r6.w, -1.0);
							r6.w = min(r6.w, 1.0);
							r5.x = dot(r5.xzw, r6.xyz);
							r5.z = asfloat((uint)((0) < (r5.x)) * 0xffffffffu);
							r5.x = asfloat((uint)((r5.x) < (0)) * 0xffffffffu);
							r5.x = asfloat(asint(r5.z) + -asint(r5.x));
							r5.x = (float)asint(r5.x);
							r5.z = -abs(r6.w) + 1.0;
							r5.z = sqrt(r5.z);
							r5.w = abs(r6.w) * -0.0187293 + 0.074261;
							r5.w = r5.w * abs(r6.w) + -0.2121144;
							r5.w = r5.w * abs(r6.w) + 1.5707288;
							r6.x = r5.z * r5.w;
							r6.x = r6.x * -2.0 + 3.1415927;
							r6.y = asfloat((uint)((r6.w) < (-r6.w)) * 0xffffffffu);
							r6.x = asfloat(asuint(r6.y) & asuint(r6.x));
							r5.z = r5.w * r5.z + r6.x;
							r5.w = r5.z * r5.x;
							r6.xy = max(r7.xy, (float2)-1.0);
							r6.xy = min(r6.xy, (float2)1.0);
							r7.xy = -abs(r6.xy) + (float2)1.0;
							r7.xy = sqrt(r7.xy);
							r7.zw = abs(r6.xy) * (float2)-0.0187293 + (float2)0.074261;
							r7.zw = r7.zw * abs(r6.xy) + (float2)-0.2121144;
							r7.zw = r7.zw * abs(r6.xy) + (float2)1.5707288;
							r8.xy = r7.xy * r7.zw;
							r8.xy = r8.xy * (float2)-2.0 + (float2)3.1415927;
							r6.xy = asfloat((uint2)((r6.xy) < (-r6.xy)) * 0xffffffffu);
							r6.xy = asfloat(asuint(r6.xy) & asuint(r8.xy));
							r6.xy = r7.zw * r7.xy + r6.xy;
							r6.x = -r5.x * r5.z + -r6.x;
							r6.x = max(r6.x, -1.5707964);
							r7.x = r5.x * r5.z + r6.x;
							r6.x = -r5.x * r5.z + r6.y;
							r6.x = min(r6.x, 1.5707964);
							r7.y = r5.x * r5.z + r6.x;
							r5.w = sin(r5.w);
							r6.xy = r7.xy + r7.xy;
							r5.xz = -r5.xx * r5.zz + r6.xy;
							r5.xz = cos(r5.xz);
							r5.xz = r6.ww + -r5.xz;
							r5.xz = r6.xy * r5.ww + r5.xz;
							r4.z = r4.z * r4.z + r4.w;
							r4.z = r4.z * 0.25;
							r4.w = r5.z + r5.x;
							r4.w = r4.w + _AO_Bias.x;
							r0.z = r4.z * r4.w + r0.z;
							r3.w = asfloat(asint(r3.w) + 1);
						}
						r2.y = saturate(r0.z * 0.5);
					}
					else
					{
						r2.xy = float2(65504.0, 1.0);
					}
					o0.xy = r2.yx;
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

			Texture2D _CameraDepthTexture; SamplerState sampler_CameraDepthTexture;
			Texture2D _AO_SourceDepthMipmap; SamplerState sampler_AO_SourceDepthMipmap;
			float4 _AO_Target_TexelSize;
			float2 _AO_FadeParams;
			float4 _AO_Levels;
			float _AO_Radius;
			float _AO_ThicknessDecay;
			float4 _AO_FadeValues;
			float4 _AO_UVToView;
			float _AO_HalfProjScale;
			float _AO_TemporalDirections;
			float _AO_TemporalOffsets;
			float4 _AO_Source_TexelSize;
			float _AO_Bias;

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
					float4 r0 = 0;
					o0.xy = v0.xy * (float2)2.0 + (float2)-1.0;
					o0.zw = float2(0, 1.0);
					r0.xy = v0.xy * (float2)2.0 + (float2)-1.0;
					r0.y = r0.y * _ProjectionParams.x;
					r0.xz = r0.xy * (float2)0.5;
					o1.xy = r0.xz + (float2)0.5;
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
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0, r7 = 0, r8 = 0, r9 = 0, r10 = 0, r11 = 0;
					r0.xyzw = -_AO_Target_TexelSize.xyxy * (float4)0.25 + v1.xyxy;
					r1.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r0.zw, 0).xyzw;
					r1.y = _ZBufferParams.z * r1.x + _ZBufferParams.w;
					r2.x = 1.0 / r1.y;
					r1.y = r2.x + -_AO_FadeParams.x;
					r1.y = max(r1.y, 0);
					r1.y = saturate(r1.y * _AO_FadeParams.y);
					r3.x = _AO_Levels.w;
					r3.y = _AO_Radius.x;
					r3.z = _AO_ThicknessDecay.x;
					r4.xyz = -r3.xyz + _AO_FadeValues.xyw;
					r1.yzw = r1.yyy * r4.xyz + r3.xyz;
					r1.x = asfloat((uint)((1e-06) >= (r1.x)) * 0xffffffffu);
					r1.y = asfloat((uint)((r1.y) < (0.0001)) * 0xffffffffu);
					r1.x = asfloat(asuint(r1.y) | asuint(r1.x));
					if (asuint(r1.x) == 0u)
					{
						r1.xy = r0.zw * _AO_UVToView.xy + _AO_UVToView.zw;
						r2.zw = r2.xx * r1.xy;
						r3.xyzw = _AO_Target_TexelSize.xyxy * float4(1.0, 0, -1.0, 0) + r0.zwzw;
						r4.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r3.xy, 0).xyzw;
						r1.x = _ZBufferParams.z * r4.x + _ZBufferParams.w;
						r4.x = 1.0 / r1.x;
						r5.xyzw = r3.xyzw * _AO_UVToView.xyxy + _AO_UVToView.zwzw;
						r4.yz = r4.xx * r5.xy;
						r3.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r3.zw, 0).xyzw;
						r1.x = _ZBufferParams.z * r3.x + _ZBufferParams.w;
						r3.x = 1.0 / r1.x;
						r3.yz = r3.xx * r5.zw;
						r0.xyzw = _AO_Target_TexelSize.xyxy * float4(0, 1.0, 0, -1.0) + r0.xyzw;
						r5.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r0.xy, 0).xyzw;
						r1.x = _ZBufferParams.z * r5.x + _ZBufferParams.w;
						r5.y = 1.0 / r1.x;
						r6.xyzw = r0.xyzw * _AO_UVToView.xyxy + _AO_UVToView.zwzw;
						r5.xz = r5.yy * r6.yx;
						r0.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r0.zw, 0).xyzw;
						r0.x = _ZBufferParams.z * r0.x + _ZBufferParams.w;
						r0.y = 1.0 / r0.x;
						r0.xz = r0.yy * r6.wz;
						r4.xyz = -r2.xzw + r4.xyz;
						r3.xyz = r2.xzw + -r3.xyz;
						r5.xyz = -r2.wxz + r5.xyz;
						r0.xyz = -r0.xyz + r2.wxz;
						r0.w = dot(r4.xyz, r4.xyz);
						r1.x = dot(r3.xyz, r3.xyz);
						r0.w = asfloat((uint)((r0.w) < (r1.x)) * 0xffffffffu);
						r3.xyz = (asuint(r0.www) != 0u) ? r4.xyz : r3.xyz;
						r0.w = dot(r5.xyz, r5.xyz);
						r1.x = dot(r0.xyz, r0.xyz);
						r0.w = asfloat((uint)((r0.w) < (r1.x)) * 0xffffffffu);
						r0.xyz = (asuint(r0.www) != 0u) ? r5.xyz : r0.xyz;
						r4.xyz = r0.xyz * r3.xyz;
						r0.xyz = r3.zxy * r0.yzx + -r4.xyz;
						r0.w = dot(r0.xyz, r0.xyz);
						r0.w = rsqrt(r0.w);
						r0.xyz = r0.www * r0.xyz;
						r0.w = dot(-r2.xzw, -r2.xzw);
						r0.w = rsqrt(r0.w);
						r3.xyz = r0.www * -r2.zwx;
						r0.w = dot(r3.xy, r3.xy);
						r1.x = r1.z * _AO_HalfProjScale.x;
						r1.x = r1.x / r2.x;
						r1.x = min(r1.x, 512.0);
						r1.x = max(r1.x, 3.0);
						r1.y = r1.z * r1.z;
						r1.y = 2.0 / r1.y;
						r1.x = r1.x * 0.25;
						r4.xy = v1.xy * _AO_Target_TexelSize.zw;
						r4.zw = asfloat((int2)(r4.xy));
						r1.z = asfloat(-asint(r4.z) + asint(r4.w));
						r1.z = asfloat(asuint(r1.z) & 0x00000003u);
						r1.z = (float)asint(r1.z);
						r4.xy = trunc(r4.xy);
						r3.w = dot(r4.xy, float2(0.06711056, 0.00583715));
						r3.w = frac(r3.w);
						r3.w = r3.w * 52.982918;
						r3.w = frac(r3.w);
						r3.w = r3.w + _AO_TemporalDirections.x;
						r1.z = r1.z * 0.25 + _AO_TemporalOffsets.x;
						r1.z = frac(r1.z);
						r3.w = r3.w * 1.5707964;
						r4.x = r1.z * r1.x;
						r4.x = max(r4.x, 1.0);
						r5.xyzw = r1.zzzz + float4(1.0, 1.0, 2.0, 2.0);
						r5.xyzw = r1.xxxx * r5.xyzw;
						r5.xyzw = max(r5.xyzw, float4(2.0, 2.0, 3.0, 3.0));
						r6.y = 0;
						r1.xz = (float2)0;
						while (true)
						{
							r4.y = asfloat((uint)((asint(r1.z)) >= (2)) * 0xffffffffu);
							if (asuint(r4.y) != 0u) break;
							r4.y = (float)asint(r1.z);
							r4.y = r4.y * 1.5707964 + r3.w;
							float4 sc94 = 0; sc94.x = sin(r4.y);
							r7.x = cos(r4.y);
							r6.x = sc94.x;
							r6.z = r7.x;
							r4.yzw = r3.yzx * r6.yzx;
							r7.xyz = r3.zxy * r6.xyz;
							r7.xyz = r3.yzx * r6.yzx + -r7.xyz;
							r6.w = dot(-r0.xyz, r7.xyz);
							r6.w = r0.w * r6.w;
							r7.xyzw = r6.zxzx * _AO_Target_TexelSize.xyxy;
							r8.xy = r4.xx * r7.zw;
							r8.zw = -r8.xy;
							r8.xyzw = r8.xyzw + v1.xyxy;
							r9.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r8.xy, 0).xyzw;
							r9.x = _ZBufferParams.z * r9.x + _ZBufferParams.w;
							r9.z = 1.0 / r9.x;
							r10.xyzw = r8.xyzw * _AO_UVToView.xyxy + _AO_UVToView.zwzw;
							r9.xy = r9.zz * r10.xy;
							r8.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r8.zw, 0).xyzw;
							r8.x = _ZBufferParams.z * r8.x + _ZBufferParams.w;
							r8.z = 1.0 / r8.x;
							r8.xy = r8.zz * r10.zw;
							r9.xyz = -r2.zwx + r9.xyz;
							r8.xyz = -r2.zwx + r8.xyz;
							r10.x = dot(r9.xyz, r9.xyz);
							r10.y = dot(r8.xyz, r8.xyz);
							r10.zw = r10.xy + (float2)0.0001;
							r10.zw = rsqrt(r10.zw);
							r9.x = dot(r9.xyz, r3.xyz);
							r9.y = dot(r8.xyz, r3.xyz);
							r8.xy = r10.zw * r9.xy;
							r8.zw = r1.yy * r10.xy;
							r8.zw = min(r8.zw, (float2)1.0);
							r9.xy = -r9.xy * r10.zw + (float2)-1.0;
							r8.xy = r8.zw * r9.xy + r8.xy;
							r8.zw = asfloat((uint2)(((float2)-1.0) < (r8.xy)) * 0xffffffffu);
							r9.xy = -r8.xy + (float2)-1.0;
							r9.xy = r1.ww * r9.xy + r8.xy;
							r8.xy = (asuint(r8.zw) != 0u) ? r8.xy : r9.xy;
							r7.xyzw = r5.xyzw * r7.xyzw;
							r9.xyzw = r7.xyxy * float4(1.0, 1.0, -1.0, -1.0) + v1.xyxy;
							r10.xyzw = r7.xyzw * _AO_Source_TexelSize.zwzw;
							r7.xy = max(r10.yw, r10.xz);
							r7.xy = log2(r7.xy);
							r7.xy = r7.xy * (float2)0.7 + (float2)-2.0;
							r7.xy = max(r7.xy, (float2)0);
							r10.xyzw = _AO_SourceDepthMipmap.SampleLevel(sampler_AO_SourceDepthMipmap, r9.xy, r7.x).xyzw;
							r8.z = _ZBufferParams.z * r10.x + _ZBufferParams.w;
							r10.z = 1.0 / r8.z;
							r11.xyzw = r9.xyzw * _AO_UVToView.xyxy + _AO_UVToView.zwzw;
							r10.xy = r10.zz * r11.xy;
							r9.xyzw = _AO_SourceDepthMipmap.SampleLevel(sampler_AO_SourceDepthMipmap, r9.zw, r7.x).xyzw;
							r7.x = _ZBufferParams.z * r9.x + _ZBufferParams.w;
							r9.z = 1.0 / r7.x;
							r9.xy = r9.zz * r11.zw;
							r10.xyz = -r2.zwx + r10.xyz;
							r9.xyz = -r2.zwx + r9.xyz;
							r11.x = dot(r10.xyz, r10.xyz);
							r11.y = dot(r9.xyz, r9.xyz);
							r8.zw = r11.xy + (float2)0.0001;
							r8.zw = rsqrt(r8.zw);
							r10.x = dot(r10.xyz, r3.xyz);
							r10.y = dot(r9.xyz, r3.xyz);
							r9.xy = r8.zw * r10.xy;
							r9.zw = r1.yy * r11.xy;
							r9.zw = min(r9.zw, (float2)1.0);
							r8.zw = -r10.xy * r8.zw + r8.xy;
							r8.zw = r9.zw * r8.zw + r9.xy;
							r9.xy = asfloat((uint2)((r8.xy) < (r8.zw)) * 0xffffffffu);
							r8.xy = -r8.zw + r8.xy;
							r8.xy = r1.ww * r8.xy + r8.zw;
							r8.xy = (asuint(r9.xy) != 0u) ? r8.zw : r8.xy;
							r9.xyzw = r7.zwzw * float4(1.0, 1.0, -1.0, -1.0) + v1.xyxy;
							r10.xyzw = _AO_SourceDepthMipmap.SampleLevel(sampler_AO_SourceDepthMipmap, r9.xy, r7.y).xyzw;
							r7.x = _ZBufferParams.z * r10.x + _ZBufferParams.w;
							r10.z = 1.0 / r7.x;
							r11.xyzw = r9.xyzw * _AO_UVToView.xyxy + _AO_UVToView.zwzw;
							r10.xy = r10.zz * r11.xy;
							r7.xyzw = _AO_SourceDepthMipmap.SampleLevel(sampler_AO_SourceDepthMipmap, r9.zw, r7.y).xyzw;
							r7.x = _ZBufferParams.z * r7.x + _ZBufferParams.w;
							r7.z = 1.0 / r7.x;
							r7.xy = r7.zz * r11.zw;
							r9.xyz = -r2.zwx + r10.xyz;
							r7.xyz = -r2.zwx + r7.xyz;
							r10.x = dot(r9.xyz, r9.xyz);
							r10.y = dot(r7.xyz, r7.xyz);
							r8.zw = r10.xy + (float2)0.0001;
							r8.zw = rsqrt(r8.zw);
							r9.x = dot(r9.xyz, r3.xyz);
							r9.y = dot(r7.xyz, r3.xyz);
							r7.xy = r8.zw * r9.xy;
							r7.zw = r1.yy * r10.xy;
							r7.zw = min(r7.zw, (float2)1.0);
							r8.zw = -r9.xy * r8.zw + r8.xy;
							r7.xy = r7.zw * r8.zw + r7.xy;
							r7.zw = asfloat((uint2)((r8.xy) < (r7.xy)) * 0xffffffffu);
							r8.xy = -r7.xy + r8.xy;
							r8.xy = r1.ww * r8.xy + r7.xy;
							r7.xy = (asuint(r7.zw) != 0u) ? r7.xy : r8.xy;
							r4.yzw = r3.zxy * r6.xyz + -r4.yzw;
							r6.x = dot(r4.yzw, r4.yzw);
							r6.x = rsqrt(r6.x);
							r4.yzw = r4.yzw * r6.xxx;
							r8.xyz = r3.zxy * r4.zwy;
							r8.xyz = r3.yzx * r4.wyz + -r8.xyz;
							r6.x = dot(-r0.xyz, r4.yzw);
							r4.yzw = -r4.yzw * r6.xxx + -r0.xyz;
							r6.x = dot(r4.yzw, r4.yzw);
							r6.x = sqrt(r6.x);
							r6.x = r6.x + 0.0001;
							r6.z = dot(r4.yzw, r3.xyz);
							r6.z = r6.z / r6.x;
							r6.z = max(r6.z, -1.0);
							r6.z = min(r6.z, 1.0);
							r4.y = dot(r4.yzw, r8.xyz);
							r4.z = asfloat((uint)((0) < (r4.y)) * 0xffffffffu);
							r4.y = asfloat((uint)((r4.y) < (0)) * 0xffffffffu);
							r4.y = asfloat(asint(r4.z) + -asint(r4.y));
							r4.y = (float)asint(r4.y);
							r4.z = -abs(r6.z) + 1.0;
							r4.z = sqrt(r4.z);
							r4.w = abs(r6.z) * -0.0187293 + 0.074261;
							r4.w = r4.w * abs(r6.z) + -0.2121144;
							r4.w = r4.w * abs(r6.z) + 1.5707288;
							r7.z = r4.z * r4.w;
							r7.z = r7.z * -2.0 + 3.1415927;
							r7.w = asfloat((uint)((r6.z) < (-r6.z)) * 0xffffffffu);
							r7.z = asfloat(asuint(r7.w) & asuint(r7.z));
							r4.z = r4.w * r4.z + r7.z;
							r4.w = r4.z * r4.y;
							r7.xy = max(r7.xy, (float2)-1.0);
							r7.xy = min(r7.xy, (float2)1.0);
							r7.zw = -abs(r7.xy) + (float2)1.0;
							r7.zw = sqrt(r7.zw);
							r8.xy = abs(r7.xy) * (float2)-0.0187293 + (float2)0.074261;
							r8.xy = r8.xy * abs(r7.xy) + (float2)-0.2121144;
							r8.xy = r8.xy * abs(r7.xy) + (float2)1.5707288;
							r8.zw = r7.zw * r8.xy;
							r8.zw = r8.zw * (float2)-2.0 + (float2)3.1415927;
							r7.xy = asfloat((uint2)((r7.xy) < (-r7.xy)) * 0xffffffffu);
							r7.xy = asfloat(asuint(r7.xy) & asuint(r8.zw));
							r7.xy = r8.xy * r7.zw + r7.xy;
							r7.x = -r4.y * r4.z + -r7.x;
							r7.x = max(r7.x, -1.5707964);
							r8.x = r4.y * r4.z + r7.x;
							r7.x = -r4.y * r4.z + r7.y;
							r7.x = min(r7.x, 1.5707964);
							r8.y = r4.y * r4.z + r7.x;
							r4.w = sin(r4.w);
							r7.xy = r8.xy + r8.xy;
							r4.yz = -r4.yy * r4.zz + r7.xy;
							r4.yz = cos(r4.yz);
							r4.yz = r6.zz + -r4.yz;
							r4.yz = r7.xy * r4.ww + r4.yz;
							r4.w = r6.w * r6.w + r6.x;
							r4.w = r4.w * 0.25;
							r4.y = r4.z + r4.y;
							r4.y = r4.y + _AO_Bias.x;
							r1.x = r4.w * r4.y + r1.x;
							r1.z = asfloat(asint(r1.z) + 1);
						}
						r2.y = saturate(r1.x * 0.5);
					}
					else
					{
						r2.xy = float2(65504.0, 1.0);
					}
					o0.xy = r2.yx;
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

			Texture2D _CameraDepthTexture; SamplerState sampler_CameraDepthTexture;
			Texture2D _CameraDepthNormalsTexture; SamplerState sampler_CameraDepthNormalsTexture;
			Texture2D _AO_SourceDepthMipmap; SamplerState sampler_AO_SourceDepthMipmap;
			float4 _AO_Target_TexelSize;
			float2 _AO_FadeParams;
			float4 _AO_Levels;
			float _AO_Radius;
			float _AO_ThicknessDecay;
			float4 _AO_FadeValues;
			float4 _AO_UVToView;
			float _AO_HalfProjScale;
			float _AO_TemporalDirections;
			float _AO_TemporalOffsets;
			float4 _AO_Source_TexelSize;
			float _AO_Bias;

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
					float4 r0 = 0;
					o0.xy = v0.xy * (float2)2.0 + (float2)-1.0;
					o0.zw = float2(0, 1.0);
					r0.xy = v0.xy * (float2)2.0 + (float2)-1.0;
					r0.y = r0.y * _ProjectionParams.x;
					r0.xz = r0.xy * (float2)0.5;
					o1.xy = r0.xz + (float2)0.5;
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
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0, r7 = 0, r8 = 0, r9 = 0, r10 = 0, r11 = 0;
					r0.xy = -_AO_Target_TexelSize.xy * (float2)0.25 + v1.xy;
					r1.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r0.xy, 0).xyzw;
					r0.z = _ZBufferParams.z * r1.x + _ZBufferParams.w;
					r2.x = 1.0 / r0.z;
					r0.z = r2.x + -_AO_FadeParams.x;
					r0.z = max(r0.z, 0);
					r0.z = saturate(r0.z * _AO_FadeParams.y);
					r3.x = _AO_Levels.w;
					r3.y = _AO_Radius.x;
					r3.z = _AO_ThicknessDecay.x;
					r1.yzw = -r3.xyz + _AO_FadeValues.xyw;
					r1.yzw = r0.zzz * r1.yzw + r3.xyz;
					r0.z = asfloat((uint)((1e-06) >= (r1.x)) * 0xffffffffu);
					r0.w = asfloat((uint)((r1.y) < (0.0001)) * 0xffffffffu);
					r0.z = asfloat(asuint(r0.w) | asuint(r0.z));
					if (asuint(r0.z) == 0u)
					{
						r0.zw = r0.xy * _AO_UVToView.xy + _AO_UVToView.zw;
						r2.zw = r2.xx * r0.zw;
						r0.xyzw = _CameraDepthNormalsTexture.Sample(sampler_CameraDepthNormalsTexture, r0.xy).xyzw;
						r0.xyz = r0.xyz * float3(3.5554, 3.5554, 0) + float3(-1.7777, -1.7777, 1.0);
						r0.z = dot(r0.xyz, r0.xyz);
						r0.z = 2.0 / r0.z;
						r3.xy = r0.xy * r0.zz;
						r0.x = r0.z + -1.0;
						r3.z = -r0.x;
						r0.x = dot(-r2.xzw, -r2.xzw);
						r0.x = rsqrt(r0.x);
						r0.xyz = r0.xxx * -r2.zwx;
						r0.w = dot(r0.xy, r0.xy);
						r1.x = r1.z * _AO_HalfProjScale.x;
						r1.x = r1.x / r2.x;
						r1.x = min(r1.x, 512.0);
						r1.x = max(r1.x, 3.0);
						r1.y = r1.z * r1.z;
						r1.y = 2.0 / r1.y;
						r1.x = r1.x * 0.25;
						r4.xy = v1.xy * _AO_Target_TexelSize.zw;
						r4.zw = asfloat((int2)(r4.xy));
						r1.z = asfloat(-asint(r4.z) + asint(r4.w));
						r1.z = asfloat(asuint(r1.z) & 0x00000003u);
						r1.z = (float)asint(r1.z);
						r4.xy = trunc(r4.xy);
						r3.w = dot(r4.xy, float2(0.06711056, 0.00583715));
						r3.w = frac(r3.w);
						r3.w = r3.w * 52.982918;
						r3.w = frac(r3.w);
						r3.w = r3.w + _AO_TemporalDirections.x;
						r1.z = r1.z * 0.25 + _AO_TemporalOffsets.x;
						r1.z = frac(r1.z);
						r3.w = r3.w * 1.5707964;
						r4.x = r1.z * r1.x;
						r4.x = max(r4.x, 1.0);
						r5.xyzw = r1.zzzz + float4(1.0, 1.0, 2.0, 2.0);
						r5.xyzw = r1.xxxx * r5.xyzw;
						r5.xyzw = max(r5.xyzw, float4(2.0, 2.0, 3.0, 3.0));
						r6.y = 0;
						r1.xz = (float2)0;
						while (true)
						{
							r4.y = asfloat((uint)((asint(r1.z)) >= (2)) * 0xffffffffu);
							if (asuint(r4.y) != 0u) break;
							r4.y = (float)asint(r1.z);
							r4.y = r4.y * 1.5707964 + r3.w;
							float4 sc64 = 0; sc64.x = sin(r4.y);
							r7.x = cos(r4.y);
							r6.x = sc64.x;
							r6.z = r7.x;
							r4.yzw = r0.yzx * r6.yzx;
							r7.xyz = r0.zxy * r6.xyz;
							r7.xyz = r0.yzx * r6.yzx + -r7.xyz;
							r6.w = dot(r3.xyz, r7.xyz);
							r6.w = r0.w * r6.w;
							r7.xyzw = r6.zxzx * _AO_Target_TexelSize.xyxy;
							r8.xy = r4.xx * r7.zw;
							r8.zw = -r8.xy;
							r8.xyzw = r8.xyzw + v1.xyxy;
							r9.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r8.xy, 0).xyzw;
							r9.x = _ZBufferParams.z * r9.x + _ZBufferParams.w;
							r9.z = 1.0 / r9.x;
							r10.xyzw = r8.xyzw * _AO_UVToView.xyxy + _AO_UVToView.zwzw;
							r9.xy = r9.zz * r10.xy;
							r8.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r8.zw, 0).xyzw;
							r8.x = _ZBufferParams.z * r8.x + _ZBufferParams.w;
							r8.z = 1.0 / r8.x;
							r8.xy = r8.zz * r10.zw;
							r9.xyz = -r2.zwx + r9.xyz;
							r8.xyz = -r2.zwx + r8.xyz;
							r10.x = dot(r9.xyz, r9.xyz);
							r10.y = dot(r8.xyz, r8.xyz);
							r10.zw = r10.xy + (float2)0.0001;
							r10.zw = rsqrt(r10.zw);
							r9.x = dot(r9.xyz, r0.xyz);
							r9.y = dot(r8.xyz, r0.xyz);
							r8.xy = r10.zw * r9.xy;
							r8.zw = r1.yy * r10.xy;
							r8.zw = min(r8.zw, (float2)1.0);
							r9.xy = -r9.xy * r10.zw + (float2)-1.0;
							r8.xy = r8.zw * r9.xy + r8.xy;
							r8.zw = asfloat((uint2)(((float2)-1.0) < (r8.xy)) * 0xffffffffu);
							r9.xy = -r8.xy + (float2)-1.0;
							r9.xy = r1.ww * r9.xy + r8.xy;
							r8.xy = (asuint(r8.zw) != 0u) ? r8.xy : r9.xy;
							r7.xyzw = r5.xyzw * r7.xyzw;
							r9.xyzw = r7.xyxy * float4(1.0, 1.0, -1.0, -1.0) + v1.xyxy;
							r10.xyzw = r7.xyzw * _AO_Source_TexelSize.zwzw;
							r7.xy = max(r10.yw, r10.xz);
							r7.xy = log2(r7.xy);
							r7.xy = r7.xy * (float2)0.7 + (float2)-2.0;
							r7.xy = max(r7.xy, (float2)0);
							r10.xyzw = _AO_SourceDepthMipmap.SampleLevel(sampler_AO_SourceDepthMipmap, r9.xy, r7.x).xyzw;
							r8.z = _ZBufferParams.z * r10.x + _ZBufferParams.w;
							r10.z = 1.0 / r8.z;
							r11.xyzw = r9.xyzw * _AO_UVToView.xyxy + _AO_UVToView.zwzw;
							r10.xy = r10.zz * r11.xy;
							r9.xyzw = _AO_SourceDepthMipmap.SampleLevel(sampler_AO_SourceDepthMipmap, r9.zw, r7.x).xyzw;
							r7.x = _ZBufferParams.z * r9.x + _ZBufferParams.w;
							r9.z = 1.0 / r7.x;
							r9.xy = r9.zz * r11.zw;
							r10.xyz = -r2.zwx + r10.xyz;
							r9.xyz = -r2.zwx + r9.xyz;
							r11.x = dot(r10.xyz, r10.xyz);
							r11.y = dot(r9.xyz, r9.xyz);
							r8.zw = r11.xy + (float2)0.0001;
							r8.zw = rsqrt(r8.zw);
							r10.x = dot(r10.xyz, r0.xyz);
							r10.y = dot(r9.xyz, r0.xyz);
							r9.xy = r8.zw * r10.xy;
							r9.zw = r1.yy * r11.xy;
							r9.zw = min(r9.zw, (float2)1.0);
							r8.zw = -r10.xy * r8.zw + r8.xy;
							r8.zw = r9.zw * r8.zw + r9.xy;
							r9.xy = asfloat((uint2)((r8.xy) < (r8.zw)) * 0xffffffffu);
							r8.xy = -r8.zw + r8.xy;
							r8.xy = r1.ww * r8.xy + r8.zw;
							r8.xy = (asuint(r9.xy) != 0u) ? r8.zw : r8.xy;
							r9.xyzw = r7.zwzw * float4(1.0, 1.0, -1.0, -1.0) + v1.xyxy;
							r10.xyzw = _AO_SourceDepthMipmap.SampleLevel(sampler_AO_SourceDepthMipmap, r9.xy, r7.y).xyzw;
							r7.x = _ZBufferParams.z * r10.x + _ZBufferParams.w;
							r10.z = 1.0 / r7.x;
							r11.xyzw = r9.xyzw * _AO_UVToView.xyxy + _AO_UVToView.zwzw;
							r10.xy = r10.zz * r11.xy;
							r7.xyzw = _AO_SourceDepthMipmap.SampleLevel(sampler_AO_SourceDepthMipmap, r9.zw, r7.y).xyzw;
							r7.x = _ZBufferParams.z * r7.x + _ZBufferParams.w;
							r7.z = 1.0 / r7.x;
							r7.xy = r7.zz * r11.zw;
							r9.xyz = -r2.zwx + r10.xyz;
							r7.xyz = -r2.zwx + r7.xyz;
							r10.x = dot(r9.xyz, r9.xyz);
							r10.y = dot(r7.xyz, r7.xyz);
							r8.zw = r10.xy + (float2)0.0001;
							r8.zw = rsqrt(r8.zw);
							r9.x = dot(r9.xyz, r0.xyz);
							r9.y = dot(r7.xyz, r0.xyz);
							r7.xy = r8.zw * r9.xy;
							r7.zw = r1.yy * r10.xy;
							r7.zw = min(r7.zw, (float2)1.0);
							r8.zw = -r9.xy * r8.zw + r8.xy;
							r7.xy = r7.zw * r8.zw + r7.xy;
							r7.zw = asfloat((uint2)((r8.xy) < (r7.xy)) * 0xffffffffu);
							r8.xy = -r7.xy + r8.xy;
							r8.xy = r1.ww * r8.xy + r7.xy;
							r7.xy = (asuint(r7.zw) != 0u) ? r7.xy : r8.xy;
							r4.yzw = r0.zxy * r6.xyz + -r4.yzw;
							r6.x = dot(r4.yzw, r4.yzw);
							r6.x = rsqrt(r6.x);
							r4.yzw = r4.yzw * r6.xxx;
							r8.xyz = r0.zxy * r4.zwy;
							r8.xyz = r0.yzx * r4.wyz + -r8.xyz;
							r6.x = dot(r3.xyz, r4.yzw);
							r4.yzw = -r4.yzw * r6.xxx + r3.xyz;
							r6.x = dot(r4.yzw, r4.yzw);
							r6.x = sqrt(r6.x);
							r6.x = r6.x + 0.0001;
							r6.z = dot(r4.yzw, r0.xyz);
							r6.z = r6.z / r6.x;
							r6.z = max(r6.z, -1.0);
							r6.z = min(r6.z, 1.0);
							r4.y = dot(r4.yzw, r8.xyz);
							r4.z = asfloat((uint)((0) < (r4.y)) * 0xffffffffu);
							r4.y = asfloat((uint)((r4.y) < (0)) * 0xffffffffu);
							r4.y = asfloat(asint(r4.z) + -asint(r4.y));
							r4.y = (float)asint(r4.y);
							r4.z = -abs(r6.z) + 1.0;
							r4.z = sqrt(r4.z);
							r4.w = abs(r6.z) * -0.0187293 + 0.074261;
							r4.w = r4.w * abs(r6.z) + -0.2121144;
							r4.w = r4.w * abs(r6.z) + 1.5707288;
							r7.z = r4.z * r4.w;
							r7.z = r7.z * -2.0 + 3.1415927;
							r7.w = asfloat((uint)((r6.z) < (-r6.z)) * 0xffffffffu);
							r7.z = asfloat(asuint(r7.w) & asuint(r7.z));
							r4.z = r4.w * r4.z + r7.z;
							r4.w = r4.z * r4.y;
							r7.xy = max(r7.xy, (float2)-1.0);
							r7.xy = min(r7.xy, (float2)1.0);
							r7.zw = -abs(r7.xy) + (float2)1.0;
							r7.zw = sqrt(r7.zw);
							r8.xy = abs(r7.xy) * (float2)-0.0187293 + (float2)0.074261;
							r8.xy = r8.xy * abs(r7.xy) + (float2)-0.2121144;
							r8.xy = r8.xy * abs(r7.xy) + (float2)1.5707288;
							r8.zw = r7.zw * r8.xy;
							r8.zw = r8.zw * (float2)-2.0 + (float2)3.1415927;
							r7.xy = asfloat((uint2)((r7.xy) < (-r7.xy)) * 0xffffffffu);
							r7.xy = asfloat(asuint(r7.xy) & asuint(r8.zw));
							r7.xy = r8.xy * r7.zw + r7.xy;
							r7.x = -r4.y * r4.z + -r7.x;
							r7.x = max(r7.x, -1.5707964);
							r8.x = r4.y * r4.z + r7.x;
							r7.x = -r4.y * r4.z + r7.y;
							r7.x = min(r7.x, 1.5707964);
							r8.y = r4.y * r4.z + r7.x;
							r4.w = sin(r4.w);
							r7.xy = r8.xy + r8.xy;
							r4.yz = -r4.yy * r4.zz + r7.xy;
							r4.yz = cos(r4.yz);
							r4.yz = r6.zz + -r4.yz;
							r4.yz = r7.xy * r4.ww + r4.yz;
							r4.w = r6.w * r6.w + r6.x;
							r4.w = r4.w * 0.25;
							r4.y = r4.z + r4.y;
							r4.y = r4.y + _AO_Bias.x;
							r1.x = r4.w * r4.y + r1.x;
							r1.z = asfloat(asint(r1.z) + 1);
						}
						r2.y = saturate(r1.x * 0.5);
					}
					else
					{
						r2.xy = float2(65504.0, 1.0);
					}
					o0.xy = r2.yx;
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

			Texture2D _CameraDepthTexture; SamplerState sampler_CameraDepthTexture;
			Texture2D _AO_GBufferNormals; SamplerState sampler_AO_GBufferNormals;
			Texture2D _AO_SourceDepthMipmap; SamplerState sampler_AO_SourceDepthMipmap;
			float4 _AO_Target_TexelSize;
			float2 _AO_FadeParams;
			float4 _AO_Levels;
			float _AO_Radius;
			float _AO_ThicknessDecay;
			float4 _AO_FadeValues;
			float4 _AO_UVToView;
			float4x4 _AO_CameraViewLeft;
			float _AO_HalfProjScale;
			float _AO_TemporalDirections;
			float _AO_TemporalOffsets;
			float4 _AO_Source_TexelSize;
			float _AO_Bias;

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
					float4 r0 = 0;
					o0.xy = v0.xy * (float2)2.0 + (float2)-1.0;
					o0.zw = float2(0, 1.0);
					r0.xy = v0.xy * (float2)2.0 + (float2)-1.0;
					r0.y = r0.y * _ProjectionParams.x;
					r0.xz = r0.xy * (float2)0.5;
					o1.xy = r0.xz + (float2)0.5;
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
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0, r7 = 0, r8 = 0, r9 = 0, r10 = 0, r11 = 0;
					r0.xy = -_AO_Target_TexelSize.xy * (float2)0.25 + v1.xy;
					r1.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r0.xy, 0).xyzw;
					r0.z = _ZBufferParams.z * r1.x + _ZBufferParams.w;
					r2.x = 1.0 / r0.z;
					r0.z = r2.x + -_AO_FadeParams.x;
					r0.z = max(r0.z, 0);
					r0.z = saturate(r0.z * _AO_FadeParams.y);
					r3.x = _AO_Levels.w;
					r3.y = _AO_Radius.x;
					r3.z = _AO_ThicknessDecay.x;
					r1.yzw = -r3.xyz + _AO_FadeValues.xyw;
					r1.yzw = r0.zzz * r1.yzw + r3.xyz;
					r0.z = asfloat((uint)((1e-06) >= (r1.x)) * 0xffffffffu);
					r0.w = asfloat((uint)((r1.y) < (0.0001)) * 0xffffffffu);
					r0.z = asfloat(asuint(r0.w) | asuint(r0.z));
					if (asuint(r0.z) == 0u)
					{
						r0.zw = r0.xy * _AO_UVToView.xy + _AO_UVToView.zw;
						r2.zw = r2.xx * r0.zw;
						r0.xyzw = _AO_GBufferNormals.Sample(sampler_AO_GBufferNormals, r0.xy).xyzw;
						r0.xyz = r0.xyz * (float3)2.0 + (float3)-1.0;
						r3.xyz = r0.yyy * transpose(_AO_CameraViewLeft)[1].xyz;
						r0.xyw = transpose(_AO_CameraViewLeft)[0].xyz * r0.xxx + r3.xyz;
						r0.xyz = transpose(_AO_CameraViewLeft)[2].xyz * r0.zzz + r0.xyw;
						r0.w = dot(r0.xyz, r0.xyz);
						r0.w = rsqrt(r0.w);
						r0.xyz = r0.www * r0.xyz;
						r1.x = dot(-r2.xzw, -r2.xzw);
						r1.x = rsqrt(r1.x);
						r3.xyz = r1.xxx * -r2.zwx;
						r1.x = dot(r3.xy, r3.xy);
						r1.y = r1.z * _AO_HalfProjScale.x;
						r1.y = r1.y / r2.x;
						r1.y = min(r1.y, 512.0);
						r1.y = max(r1.y, 3.0);
						r1.z = r1.z * r1.z;
						r1.z = 2.0 / r1.z;
						r1.y = r1.y * 0.25;
						r4.xy = v1.xy * _AO_Target_TexelSize.zw;
						r4.zw = asfloat((int2)(r4.xy));
						r3.w = asfloat(-asint(r4.z) + asint(r4.w));
						r3.w = asfloat(asuint(r3.w) & 0x00000003u);
						r3.w = (float)asint(r3.w);
						r4.xy = trunc(r4.xy);
						r4.x = dot(r4.xy, float2(0.06711056, 0.00583715));
						r4.x = frac(r4.x);
						r4.x = r4.x * 52.982918;
						r4.x = frac(r4.x);
						r4.x = r4.x + _AO_TemporalDirections.x;
						r3.w = r3.w * 0.25 + _AO_TemporalOffsets.x;
						r3.w = frac(r3.w);
						r4.x = r4.x * 1.5707964;
						r4.y = r1.y * r3.w;
						r4.y = max(r4.y, 1.0);
						r5.xyzw = r3.wwww + float4(1.0, 1.0, 2.0, 2.0);
						r5.xyzw = r1.yyyy * r5.xyzw;
						r5.xyzw = max(r5.xyzw, float4(2.0, 2.0, 3.0, 3.0));
						r6.y = 0;
						r0.w = -r0.z;
						r0.z = 0;
						r1.y = 0;
						while (true)
						{
							r3.w = asfloat((uint)((asint(r1.y)) >= (2)) * 0xffffffffu);
							if (asuint(r3.w) != 0u) break;
							r3.w = (float)asint(r1.y);
							r3.w = r3.w * 1.5707964 + r4.x;
							float4 sc67 = 0; sc67.x = sin(r3.w);
							r7.x = cos(r3.w);
							r6.x = sc67.x;
							r6.z = r7.x;
							r7.xyz = r3.yzx * r6.yzx;
							r8.xyz = r3.zxy * r6.xyz;
							r8.xyz = r3.yzx * r6.yzx + -r8.xyz;
							r3.w = dot(r0.xyw, r8.xyz);
							r3.w = r1.x * r3.w;
							r8.xyzw = r6.zxzx * _AO_Target_TexelSize.xyxy;
							r9.xy = r4.yy * r8.zw;
							r9.zw = -r9.xy;
							r9.xyzw = r9.xyzw + v1.xyxy;
							r10.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r9.xy, 0).xyzw;
							r4.z = _ZBufferParams.z * r10.x + _ZBufferParams.w;
							r10.z = 1.0 / r4.z;
							r11.xyzw = r9.xyzw * _AO_UVToView.xyxy + _AO_UVToView.zwzw;
							r10.xy = r10.zz * r11.xy;
							r9.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r9.zw, 0).xyzw;
							r4.z = _ZBufferParams.z * r9.x + _ZBufferParams.w;
							r9.z = 1.0 / r4.z;
							r9.xy = r9.zz * r11.zw;
							r10.xyz = -r2.zwx + r10.xyz;
							r9.xyz = -r2.zwx + r9.xyz;
							r11.x = dot(r10.xyz, r10.xyz);
							r11.y = dot(r9.xyz, r9.xyz);
							r4.zw = r11.xy + (float2)0.0001;
							r4.zw = rsqrt(r4.zw);
							r10.x = dot(r10.xyz, r3.xyz);
							r10.y = dot(r9.xyz, r3.xyz);
							r9.xy = r4.zw * r10.xy;
							r9.zw = r1.zz * r11.xy;
							r9.zw = min(r9.zw, (float2)1.0);
							r4.zw = -r10.xy * r4.zw + (float2)-1.0;
							r4.zw = r9.zw * r4.zw + r9.xy;
							r9.xy = asfloat((uint2)(((float2)-1.0) < (r4.zw)) * 0xffffffffu);
							r9.zw = -r4.zw + (float2)-1.0;
							r9.zw = r1.ww * r9.zw + r4.zw;
							r4.zw = (asuint(r9.xy) != 0u) ? r4.zw : r9.zw;
							r8.xyzw = r5.xyzw * r8.xyzw;
							r9.xyzw = r8.xyxy * float4(1.0, 1.0, -1.0, -1.0) + v1.xyxy;
							r10.xyzw = r8.xyzw * _AO_Source_TexelSize.zwzw;
							r8.xy = max(r10.yw, r10.xz);
							r8.xy = log2(r8.xy);
							r8.xy = r8.xy * (float2)0.7 + (float2)-2.0;
							r8.xy = max(r8.xy, (float2)0);
							r10.xyzw = _AO_SourceDepthMipmap.SampleLevel(sampler_AO_SourceDepthMipmap, r9.xy, r8.x).xyzw;
							r6.w = _ZBufferParams.z * r10.x + _ZBufferParams.w;
							r10.z = 1.0 / r6.w;
							r11.xyzw = r9.xyzw * _AO_UVToView.xyxy + _AO_UVToView.zwzw;
							r10.xy = r10.zz * r11.xy;
							r9.xyzw = _AO_SourceDepthMipmap.SampleLevel(sampler_AO_SourceDepthMipmap, r9.zw, r8.x).xyzw;
							r6.w = _ZBufferParams.z * r9.x + _ZBufferParams.w;
							r9.z = 1.0 / r6.w;
							r9.xy = r9.zz * r11.zw;
							r10.xyz = -r2.zwx + r10.xyz;
							r9.xyz = -r2.zwx + r9.xyz;
							r11.x = dot(r10.xyz, r10.xyz);
							r11.y = dot(r9.xyz, r9.xyz);
							r11.zw = r11.xy + (float2)0.0001;
							r11.zw = rsqrt(r11.zw);
							r10.x = dot(r10.xyz, r3.xyz);
							r10.y = dot(r9.xyz, r3.xyz);
							r9.xy = r11.zw * r10.xy;
							r9.zw = r1.zz * r11.xy;
							r9.zw = min(r9.zw, (float2)1.0);
							r10.xy = -r10.xy * r11.zw + r4.zw;
							r9.xy = r9.zw * r10.xy + r9.xy;
							r9.zw = asfloat((uint2)((r4.zw) < (r9.xy)) * 0xffffffffu);
							r4.zw = r4.zw + -r9.xy;
							r4.zw = r1.ww * r4.zw + r9.xy;
							r4.zw = (asuint(r9.zw) != 0u) ? r9.xy : r4.zw;
							r9.xyzw = r8.zwzw * float4(1.0, 1.0, -1.0, -1.0) + v1.xyxy;
							r10.xyzw = _AO_SourceDepthMipmap.SampleLevel(sampler_AO_SourceDepthMipmap, r9.xy, r8.y).xyzw;
							r6.w = _ZBufferParams.z * r10.x + _ZBufferParams.w;
							r10.z = 1.0 / r6.w;
							r11.xyzw = r9.xyzw * _AO_UVToView.xyxy + _AO_UVToView.zwzw;
							r10.xy = r10.zz * r11.xy;
							r8.xyzw = _AO_SourceDepthMipmap.SampleLevel(sampler_AO_SourceDepthMipmap, r9.zw, r8.y).xyzw;
							r6.w = _ZBufferParams.z * r8.x + _ZBufferParams.w;
							r8.z = 1.0 / r6.w;
							r8.xy = r8.zz * r11.zw;
							r9.xyz = -r2.zwx + r10.xyz;
							r8.xyz = -r2.zwx + r8.xyz;
							r10.x = dot(r9.xyz, r9.xyz);
							r10.y = dot(r8.xyz, r8.xyz);
							r10.zw = r10.xy + (float2)0.0001;
							r10.zw = rsqrt(r10.zw);
							r9.x = dot(r9.xyz, r3.xyz);
							r9.y = dot(r8.xyz, r3.xyz);
							r8.xy = r10.zw * r9.xy;
							r8.zw = r1.zz * r10.xy;
							r8.zw = min(r8.zw, (float2)1.0);
							r9.xy = -r9.xy * r10.zw + r4.zw;
							r8.xy = r8.zw * r9.xy + r8.xy;
							r8.zw = asfloat((uint2)((r4.zw) < (r8.xy)) * 0xffffffffu);
							r4.zw = r4.zw + -r8.xy;
							r4.zw = r1.ww * r4.zw + r8.xy;
							r4.zw = (asuint(r8.zw) != 0u) ? r8.xy : r4.zw;
							r6.xzw = r3.zxy * r6.xyz + -r7.xyz;
							r7.x = dot(r6.xzw, r6.xzw);
							r7.x = rsqrt(r7.x);
							r6.xzw = r6.xzw * r7.xxx;
							r7.xyz = r3.zxy * r6.zwx;
							r7.xyz = r3.yzx * r6.wxz + -r7.xyz;
							r7.w = dot(r0.xyw, r6.xzw);
							r6.xzw = -r6.xzw * r7.www + r0.xyw;
							r7.w = dot(r6.xzw, r6.xzw);
							r7.w = sqrt(r7.w);
							r7.w = r7.w + 0.0001;
							r8.x = dot(r6.xzw, r3.xyz);
							r8.x = r8.x / r7.w;
							r8.x = max(r8.x, -1.0);
							r8.x = min(r8.x, 1.0);
							r6.x = dot(r6.xzw, r7.xyz);
							r6.z = asfloat((uint)((0) < (r6.x)) * 0xffffffffu);
							r6.x = asfloat((uint)((r6.x) < (0)) * 0xffffffffu);
							r6.x = asfloat(asint(r6.z) + -asint(r6.x));
							r6.x = (float)asint(r6.x);
							r6.z = -abs(r8.x) + 1.0;
							r6.z = sqrt(r6.z);
							r6.w = abs(r8.x) * -0.0187293 + 0.074261;
							r6.w = r6.w * abs(r8.x) + -0.2121144;
							r6.w = r6.w * abs(r8.x) + 1.5707288;
							r7.x = r6.z * r6.w;
							r7.x = r7.x * -2.0 + 3.1415927;
							r7.y = asfloat((uint)((r8.x) < (-r8.x)) * 0xffffffffu);
							r7.x = asfloat(asuint(r7.y) & asuint(r7.x));
							r6.z = r6.w * r6.z + r7.x;
							r6.w = r6.z * r6.x;
							r4.zw = max(r4.zw, (float2)-1.0);
							r4.zw = min(r4.zw, (float2)1.0);
							r7.xy = -abs(r4.zw) + (float2)1.0;
							r7.xy = sqrt(r7.xy);
							r8.yz = abs(r4.zw) * (float2)-0.0187293 + (float2)0.074261;
							r8.yz = r8.yz * abs(r4.zw) + (float2)-0.2121144;
							r8.yz = r8.yz * abs(r4.zw) + (float2)1.5707288;
							r9.xy = r7.xy * r8.yz;
							r9.xy = r9.xy * (float2)-2.0 + (float2)3.1415927;
							r4.zw = asfloat((uint2)((r4.zw) < (-r4.zw)) * 0xffffffffu);
							r4.zw = asfloat(asuint(r4.zw) & asuint(r9.xy));
							r4.zw = r8.yz * r7.xy + r4.zw;
							r4.z = -r6.x * r6.z + -r4.z;
							r4.z = max(r4.z, -1.5707964);
							r7.x = r6.x * r6.z + r4.z;
							r4.z = -r6.x * r6.z + r4.w;
							r4.z = min(r4.z, 1.5707964);
							r7.y = r6.x * r6.z + r4.z;
							r4.z = sin(r6.w);
							r7.xy = r7.xy + r7.xy;
							r6.xz = -r6.xx * r6.zz + r7.xy;
							r6.xz = cos(r6.xz);
							r6.xz = r8.xx + -r6.xz;
							r4.zw = r7.xy * r4.zz + r6.xz;
							r3.w = r3.w * r3.w + r7.w;
							r3.w = r3.w * 0.25;
							r4.z = r4.w + r4.z;
							r4.z = r4.z + _AO_Bias.x;
							r0.z = r3.w * r4.z + r0.z;
							r1.y = asfloat(asint(r1.y) + 1);
						}
						r2.y = saturate(r0.z * 0.5);
					}
					else
					{
						r2.xy = float2(65504.0, 1.0);
					}
					o0.xy = r2.yx;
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

			Texture2D _CameraDepthTexture; SamplerState sampler_CameraDepthTexture;
			Texture2D _AO_GBufferNormals; SamplerState sampler_AO_GBufferNormals;
			Texture2D _AO_SourceDepthMipmap; SamplerState sampler_AO_SourceDepthMipmap;
			float4 _AO_Target_TexelSize;
			float2 _AO_FadeParams;
			float4 _AO_Levels;
			float _AO_Radius;
			float _AO_ThicknessDecay;
			float4 _AO_FadeValues;
			float4 _AO_UVToView;
			float4x4 _AO_CameraViewLeft;
			float _AO_HalfProjScale;
			float _AO_TemporalDirections;
			float _AO_TemporalOffsets;
			float4 _AO_Source_TexelSize;
			float _AO_Bias;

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
					float4 r0 = 0;
					o0.xy = v0.xy * (float2)2.0 + (float2)-1.0;
					o0.zw = float2(0, 1.0);
					r0.xy = v0.xy * (float2)2.0 + (float2)-1.0;
					r0.y = r0.y * _ProjectionParams.x;
					r0.xz = r0.xy * (float2)0.5;
					o1.xy = r0.xz + (float2)0.5;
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
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0, r7 = 0, r8 = 0, r9 = 0, r10 = 0, r11 = 0;
					r0.xy = -_AO_Target_TexelSize.xy * (float2)0.25 + v1.xy;
					r1.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r0.xy, 0).xyzw;
					r0.z = _ZBufferParams.z * r1.x + _ZBufferParams.w;
					r2.x = 1.0 / r0.z;
					r0.z = r2.x + -_AO_FadeParams.x;
					r0.z = max(r0.z, 0);
					r0.z = saturate(r0.z * _AO_FadeParams.y);
					r3.x = _AO_Levels.w;
					r3.y = _AO_Radius.x;
					r3.z = _AO_ThicknessDecay.x;
					r1.yzw = -r3.xyz + _AO_FadeValues.xyw;
					r1.yzw = r0.zzz * r1.yzw + r3.xyz;
					r0.z = asfloat((uint)((1e-06) >= (r1.x)) * 0xffffffffu);
					r0.w = asfloat((uint)((r1.y) < (0.0001)) * 0xffffffffu);
					r0.z = asfloat(asuint(r0.w) | asuint(r0.z));
					if (asuint(r0.z) == 0u)
					{
						r0.zw = r0.xy * _AO_UVToView.xy + _AO_UVToView.zw;
						r2.zw = r2.xx * r0.zw;
						r0.xyzw = _AO_GBufferNormals.Sample(sampler_AO_GBufferNormals, r0.xy).xyzw;
						r0.xyz = r0.xyz * (float3)2.0 + (float3)-1.0;
						r0.w = asfloat((uint)((r0.w) < (1.0)) * 0xffffffffu);
						r3.xyz = -abs(r0.xyx) + (float3)1.0;
						r4.z = -abs(r0.y) + r3.x;
						r1.x = asfloat((uint)((r4.z) >= (0)) * 0xffffffffu);
						r3.xw = asfloat((uint2)(((float2)0) < (r0.xy)) * 0xffffffffu);
						r5.xy = asfloat((uint2)((r0.xy) < ((float2)0)) * 0xffffffffu);
						r3.xw = asfloat(-asint(r3.xw) + asint(r5.xy));
						r3.xw = (float2)asint(r3.xw);
						r3.xy = r3.xw * r3.yz;
						r4.xy = (asuint(r1.xx) != 0u) ? r0.xy : r3.xy;
						r0.xyz = (asuint(r0.www) != 0u) ? r4.xyz : r0.xyz;
						r3.xyz = r0.yyy * transpose(_AO_CameraViewLeft)[1].xyz;
						r0.xyw = transpose(_AO_CameraViewLeft)[0].xyz * r0.xxx + r3.xyz;
						r0.xyz = transpose(_AO_CameraViewLeft)[2].xyz * r0.zzz + r0.xyw;
						r0.w = dot(r0.xyz, r0.xyz);
						r0.w = rsqrt(r0.w);
						r0.xyz = r0.www * r0.xyz;
						r1.x = dot(-r2.xzw, -r2.xzw);
						r1.x = rsqrt(r1.x);
						r3.xyz = r1.xxx * -r2.zwx;
						r1.x = dot(r3.xy, r3.xy);
						r1.y = r1.z * _AO_HalfProjScale.x;
						r1.y = r1.y / r2.x;
						r1.y = min(r1.y, 512.0);
						r1.y = max(r1.y, 3.0);
						r1.z = r1.z * r1.z;
						r1.z = 2.0 / r1.z;
						r1.y = r1.y * 0.25;
						r4.xy = v1.xy * _AO_Target_TexelSize.zw;
						r4.zw = asfloat((int2)(r4.xy));
						r3.w = asfloat(-asint(r4.z) + asint(r4.w));
						r3.w = asfloat(asuint(r3.w) & 0x00000003u);
						r3.w = (float)asint(r3.w);
						r4.xy = trunc(r4.xy);
						r4.x = dot(r4.xy, float2(0.06711056, 0.00583715));
						r4.x = frac(r4.x);
						r4.x = r4.x * 52.982918;
						r4.x = frac(r4.x);
						r4.x = r4.x + _AO_TemporalDirections.x;
						r3.w = r3.w * 0.25 + _AO_TemporalOffsets.x;
						r3.w = frac(r3.w);
						r4.x = r4.x * 1.5707964;
						r4.y = r1.y * r3.w;
						r4.y = max(r4.y, 1.0);
						r5.xyzw = r3.wwww + float4(1.0, 1.0, 2.0, 2.0);
						r5.xyzw = r1.yyyy * r5.xyzw;
						r5.xyzw = max(r5.xyzw, float4(2.0, 2.0, 3.0, 3.0));
						r6.y = 0;
						r0.w = -r0.z;
						r0.z = 0;
						r1.y = 0;
						while (true)
						{
							r3.w = asfloat((uint)((asint(r1.y)) >= (2)) * 0xffffffffu);
							if (asuint(r3.w) != 0u) break;
							r3.w = (float)asint(r1.y);
							r3.w = r3.w * 1.5707964 + r4.x;
							float4 sc78 = 0; sc78.x = sin(r3.w);
							r7.x = cos(r3.w);
							r6.x = sc78.x;
							r6.z = r7.x;
							r7.xyz = r3.yzx * r6.yzx;
							r8.xyz = r3.zxy * r6.xyz;
							r8.xyz = r3.yzx * r6.yzx + -r8.xyz;
							r3.w = dot(r0.xyw, r8.xyz);
							r3.w = r1.x * r3.w;
							r8.xyzw = r6.zxzx * _AO_Target_TexelSize.xyxy;
							r9.xy = r4.yy * r8.zw;
							r9.zw = -r9.xy;
							r9.xyzw = r9.xyzw + v1.xyxy;
							r10.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r9.xy, 0).xyzw;
							r4.z = _ZBufferParams.z * r10.x + _ZBufferParams.w;
							r10.z = 1.0 / r4.z;
							r11.xyzw = r9.xyzw * _AO_UVToView.xyxy + _AO_UVToView.zwzw;
							r10.xy = r10.zz * r11.xy;
							r9.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r9.zw, 0).xyzw;
							r4.z = _ZBufferParams.z * r9.x + _ZBufferParams.w;
							r9.z = 1.0 / r4.z;
							r9.xy = r9.zz * r11.zw;
							r10.xyz = -r2.zwx + r10.xyz;
							r9.xyz = -r2.zwx + r9.xyz;
							r11.x = dot(r10.xyz, r10.xyz);
							r11.y = dot(r9.xyz, r9.xyz);
							r4.zw = r11.xy + (float2)0.0001;
							r4.zw = rsqrt(r4.zw);
							r10.x = dot(r10.xyz, r3.xyz);
							r10.y = dot(r9.xyz, r3.xyz);
							r9.xy = r4.zw * r10.xy;
							r9.zw = r1.zz * r11.xy;
							r9.zw = min(r9.zw, (float2)1.0);
							r4.zw = -r10.xy * r4.zw + (float2)-1.0;
							r4.zw = r9.zw * r4.zw + r9.xy;
							r9.xy = asfloat((uint2)(((float2)-1.0) < (r4.zw)) * 0xffffffffu);
							r9.zw = -r4.zw + (float2)-1.0;
							r9.zw = r1.ww * r9.zw + r4.zw;
							r4.zw = (asuint(r9.xy) != 0u) ? r4.zw : r9.zw;
							r8.xyzw = r5.xyzw * r8.xyzw;
							r9.xyzw = r8.xyxy * float4(1.0, 1.0, -1.0, -1.0) + v1.xyxy;
							r10.xyzw = r8.xyzw * _AO_Source_TexelSize.zwzw;
							r8.xy = max(r10.yw, r10.xz);
							r8.xy = log2(r8.xy);
							r8.xy = r8.xy * (float2)0.7 + (float2)-2.0;
							r8.xy = max(r8.xy, (float2)0);
							r10.xyzw = _AO_SourceDepthMipmap.SampleLevel(sampler_AO_SourceDepthMipmap, r9.xy, r8.x).xyzw;
							r6.w = _ZBufferParams.z * r10.x + _ZBufferParams.w;
							r10.z = 1.0 / r6.w;
							r11.xyzw = r9.xyzw * _AO_UVToView.xyxy + _AO_UVToView.zwzw;
							r10.xy = r10.zz * r11.xy;
							r9.xyzw = _AO_SourceDepthMipmap.SampleLevel(sampler_AO_SourceDepthMipmap, r9.zw, r8.x).xyzw;
							r6.w = _ZBufferParams.z * r9.x + _ZBufferParams.w;
							r9.z = 1.0 / r6.w;
							r9.xy = r9.zz * r11.zw;
							r10.xyz = -r2.zwx + r10.xyz;
							r9.xyz = -r2.zwx + r9.xyz;
							r11.x = dot(r10.xyz, r10.xyz);
							r11.y = dot(r9.xyz, r9.xyz);
							r11.zw = r11.xy + (float2)0.0001;
							r11.zw = rsqrt(r11.zw);
							r10.x = dot(r10.xyz, r3.xyz);
							r10.y = dot(r9.xyz, r3.xyz);
							r9.xy = r11.zw * r10.xy;
							r9.zw = r1.zz * r11.xy;
							r9.zw = min(r9.zw, (float2)1.0);
							r10.xy = -r10.xy * r11.zw + r4.zw;
							r9.xy = r9.zw * r10.xy + r9.xy;
							r9.zw = asfloat((uint2)((r4.zw) < (r9.xy)) * 0xffffffffu);
							r4.zw = r4.zw + -r9.xy;
							r4.zw = r1.ww * r4.zw + r9.xy;
							r4.zw = (asuint(r9.zw) != 0u) ? r9.xy : r4.zw;
							r9.xyzw = r8.zwzw * float4(1.0, 1.0, -1.0, -1.0) + v1.xyxy;
							r10.xyzw = _AO_SourceDepthMipmap.SampleLevel(sampler_AO_SourceDepthMipmap, r9.xy, r8.y).xyzw;
							r6.w = _ZBufferParams.z * r10.x + _ZBufferParams.w;
							r10.z = 1.0 / r6.w;
							r11.xyzw = r9.xyzw * _AO_UVToView.xyxy + _AO_UVToView.zwzw;
							r10.xy = r10.zz * r11.xy;
							r8.xyzw = _AO_SourceDepthMipmap.SampleLevel(sampler_AO_SourceDepthMipmap, r9.zw, r8.y).xyzw;
							r6.w = _ZBufferParams.z * r8.x + _ZBufferParams.w;
							r8.z = 1.0 / r6.w;
							r8.xy = r8.zz * r11.zw;
							r9.xyz = -r2.zwx + r10.xyz;
							r8.xyz = -r2.zwx + r8.xyz;
							r10.x = dot(r9.xyz, r9.xyz);
							r10.y = dot(r8.xyz, r8.xyz);
							r10.zw = r10.xy + (float2)0.0001;
							r10.zw = rsqrt(r10.zw);
							r9.x = dot(r9.xyz, r3.xyz);
							r9.y = dot(r8.xyz, r3.xyz);
							r8.xy = r10.zw * r9.xy;
							r8.zw = r1.zz * r10.xy;
							r8.zw = min(r8.zw, (float2)1.0);
							r9.xy = -r9.xy * r10.zw + r4.zw;
							r8.xy = r8.zw * r9.xy + r8.xy;
							r8.zw = asfloat((uint2)((r4.zw) < (r8.xy)) * 0xffffffffu);
							r4.zw = r4.zw + -r8.xy;
							r4.zw = r1.ww * r4.zw + r8.xy;
							r4.zw = (asuint(r8.zw) != 0u) ? r8.xy : r4.zw;
							r6.xzw = r3.zxy * r6.xyz + -r7.xyz;
							r7.x = dot(r6.xzw, r6.xzw);
							r7.x = rsqrt(r7.x);
							r6.xzw = r6.xzw * r7.xxx;
							r7.xyz = r3.zxy * r6.zwx;
							r7.xyz = r3.yzx * r6.wxz + -r7.xyz;
							r7.w = dot(r0.xyw, r6.xzw);
							r6.xzw = -r6.xzw * r7.www + r0.xyw;
							r7.w = dot(r6.xzw, r6.xzw);
							r7.w = sqrt(r7.w);
							r7.w = r7.w + 0.0001;
							r8.x = dot(r6.xzw, r3.xyz);
							r8.x = r8.x / r7.w;
							r8.x = max(r8.x, -1.0);
							r8.x = min(r8.x, 1.0);
							r6.x = dot(r6.xzw, r7.xyz);
							r6.z = asfloat((uint)((0) < (r6.x)) * 0xffffffffu);
							r6.x = asfloat((uint)((r6.x) < (0)) * 0xffffffffu);
							r6.x = asfloat(asint(r6.z) + -asint(r6.x));
							r6.x = (float)asint(r6.x);
							r6.z = -abs(r8.x) + 1.0;
							r6.z = sqrt(r6.z);
							r6.w = abs(r8.x) * -0.0187293 + 0.074261;
							r6.w = r6.w * abs(r8.x) + -0.2121144;
							r6.w = r6.w * abs(r8.x) + 1.5707288;
							r7.x = r6.z * r6.w;
							r7.x = r7.x * -2.0 + 3.1415927;
							r7.y = asfloat((uint)((r8.x) < (-r8.x)) * 0xffffffffu);
							r7.x = asfloat(asuint(r7.y) & asuint(r7.x));
							r6.z = r6.w * r6.z + r7.x;
							r6.w = r6.z * r6.x;
							r4.zw = max(r4.zw, (float2)-1.0);
							r4.zw = min(r4.zw, (float2)1.0);
							r7.xy = -abs(r4.zw) + (float2)1.0;
							r7.xy = sqrt(r7.xy);
							r8.yz = abs(r4.zw) * (float2)-0.0187293 + (float2)0.074261;
							r8.yz = r8.yz * abs(r4.zw) + (float2)-0.2121144;
							r8.yz = r8.yz * abs(r4.zw) + (float2)1.5707288;
							r9.xy = r7.xy * r8.yz;
							r9.xy = r9.xy * (float2)-2.0 + (float2)3.1415927;
							r4.zw = asfloat((uint2)((r4.zw) < (-r4.zw)) * 0xffffffffu);
							r4.zw = asfloat(asuint(r4.zw) & asuint(r9.xy));
							r4.zw = r8.yz * r7.xy + r4.zw;
							r4.z = -r6.x * r6.z + -r4.z;
							r4.z = max(r4.z, -1.5707964);
							r7.x = r6.x * r6.z + r4.z;
							r4.z = -r6.x * r6.z + r4.w;
							r4.z = min(r4.z, 1.5707964);
							r7.y = r6.x * r6.z + r4.z;
							r4.z = sin(r6.w);
							r7.xy = r7.xy + r7.xy;
							r6.xz = -r6.xx * r6.zz + r7.xy;
							r6.xz = cos(r6.xz);
							r6.xz = r8.xx + -r6.xz;
							r4.zw = r7.xy * r4.zz + r6.xz;
							r3.w = r3.w * r3.w + r7.w;
							r3.w = r3.w * 0.25;
							r4.z = r4.w + r4.z;
							r4.z = r4.z + _AO_Bias.x;
							r0.z = r3.w * r4.z + r0.z;
							r1.y = asfloat(asint(r1.y) + 1);
						}
						r2.y = saturate(r0.z * 0.5);
					}
					else
					{
						r2.xy = float2(65504.0, 1.0);
					}
					o0.xy = r2.yx;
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

			Texture2D _CameraDepthTexture; SamplerState sampler_CameraDepthTexture;
			Texture2D _AO_SourceDepthMipmap; SamplerState sampler_AO_SourceDepthMipmap;
			float4 _AO_Target_TexelSize;
			float2 _AO_FadeParams;
			float4 _AO_Levels;
			float _AO_Radius;
			float _AO_ThicknessDecay;
			float4 _AO_FadeValues;
			float4 _AO_UVToView;
			float _AO_HalfProjScale;
			float _AO_TemporalDirections;
			float _AO_TemporalOffsets;
			float4 _AO_Source_TexelSize;
			float _AO_Bias;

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
					float4 r0 = 0;
					o0.xy = v0.xy * (float2)2.0 + (float2)-1.0;
					o0.zw = float2(0, 1.0);
					r0.xy = v0.xy * (float2)2.0 + (float2)-1.0;
					r0.y = r0.y * _ProjectionParams.x;
					r0.xz = r0.xy * (float2)0.5;
					o1.xy = r0.xz + (float2)0.5;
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
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0, r7 = 0, r8 = 0, r9 = 0, r10 = 0, r11 = 0;
					r0.xyzw = -_AO_Target_TexelSize.xyxy * (float4)0.25 + v1.xyxy;
					r1.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r0.zw, 0).xyzw;
					r1.y = _ZBufferParams.z * r1.x + _ZBufferParams.w;
					r2.x = 1.0 / r1.y;
					r1.y = r2.x + -_AO_FadeParams.x;
					r1.y = max(r1.y, 0);
					r1.y = saturate(r1.y * _AO_FadeParams.y);
					r3.x = _AO_Levels.w;
					r3.y = _AO_Radius.x;
					r3.z = _AO_ThicknessDecay.x;
					r4.xyz = -r3.xyz + _AO_FadeValues.xyw;
					r1.yzw = r1.yyy * r4.xyz + r3.xyz;
					r1.x = asfloat((uint)((1e-06) >= (r1.x)) * 0xffffffffu);
					r1.y = asfloat((uint)((r1.y) < (0.0001)) * 0xffffffffu);
					r1.x = asfloat(asuint(r1.y) | asuint(r1.x));
					if (asuint(r1.x) == 0u)
					{
						r1.xy = r0.zw * _AO_UVToView.xy + _AO_UVToView.zw;
						r2.zw = r2.xx * r1.xy;
						r3.xyzw = _AO_Target_TexelSize.xyxy * float4(1.0, 0, -1.0, 0) + r0.zwzw;
						r4.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r3.xy, 0).xyzw;
						r1.x = _ZBufferParams.z * r4.x + _ZBufferParams.w;
						r4.x = 1.0 / r1.x;
						r5.xyzw = r3.xyzw * _AO_UVToView.xyxy + _AO_UVToView.zwzw;
						r4.yz = r4.xx * r5.xy;
						r3.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r3.zw, 0).xyzw;
						r1.x = _ZBufferParams.z * r3.x + _ZBufferParams.w;
						r3.x = 1.0 / r1.x;
						r3.yz = r3.xx * r5.zw;
						r0.xyzw = _AO_Target_TexelSize.xyxy * float4(0, 1.0, 0, -1.0) + r0.xyzw;
						r5.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r0.xy, 0).xyzw;
						r1.x = _ZBufferParams.z * r5.x + _ZBufferParams.w;
						r5.y = 1.0 / r1.x;
						r6.xyzw = r0.xyzw * _AO_UVToView.xyxy + _AO_UVToView.zwzw;
						r5.xz = r5.yy * r6.yx;
						r0.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r0.zw, 0).xyzw;
						r0.x = _ZBufferParams.z * r0.x + _ZBufferParams.w;
						r0.y = 1.0 / r0.x;
						r0.xz = r0.yy * r6.wz;
						r4.xyz = -r2.xzw + r4.xyz;
						r3.xyz = r2.xzw + -r3.xyz;
						r5.xyz = -r2.wxz + r5.xyz;
						r0.xyz = -r0.xyz + r2.wxz;
						r0.w = dot(r4.xyz, r4.xyz);
						r1.x = dot(r3.xyz, r3.xyz);
						r0.w = asfloat((uint)((r0.w) < (r1.x)) * 0xffffffffu);
						r3.xyz = (asuint(r0.www) != 0u) ? r4.xyz : r3.xyz;
						r0.w = dot(r5.xyz, r5.xyz);
						r1.x = dot(r0.xyz, r0.xyz);
						r0.w = asfloat((uint)((r0.w) < (r1.x)) * 0xffffffffu);
						r0.xyz = (asuint(r0.www) != 0u) ? r5.xyz : r0.xyz;
						r4.xyz = r0.xyz * r3.xyz;
						r0.xyz = r3.zxy * r0.yzx + -r4.xyz;
						r0.w = dot(r0.xyz, r0.xyz);
						r0.w = rsqrt(r0.w);
						r0.xyz = r0.www * r0.xyz;
						r0.w = dot(-r2.xzw, -r2.xzw);
						r0.w = rsqrt(r0.w);
						r3.xyz = r0.www * -r2.zwx;
						r0.w = dot(r3.xy, r3.xy);
						r1.x = r1.z * _AO_HalfProjScale.x;
						r1.x = r1.x / r2.x;
						r1.x = min(r1.x, 512.0);
						r1.x = max(r1.x, 4.0);
						r1.y = r1.z * r1.z;
						r1.y = 2.0 / r1.y;
						r1.x = r1.x * 0.2;
						r4.xy = v1.xy * _AO_Target_TexelSize.zw;
						r4.zw = asfloat((int2)(r4.xy));
						r1.z = asfloat(-asint(r4.z) + asint(r4.w));
						r1.z = asfloat(asuint(r1.z) & 0x00000003u);
						r1.z = (float)asint(r1.z);
						r4.xy = trunc(r4.xy);
						r3.w = dot(r4.xy, float2(0.06711056, 0.00583715));
						r3.w = frac(r3.w);
						r3.w = r3.w * 52.982918;
						r3.w = frac(r3.w);
						r3.w = r3.w + _AO_TemporalDirections.x;
						r1.z = r1.z * 0.25 + _AO_TemporalOffsets.x;
						r1.z = frac(r1.z);
						r3.w = r3.w * 1.0471976;
						r4.x = r1.z * r1.x;
						r4.yzw = r1.zzz + float3(1.0, 2.0, 3.0);
						r4.yzw = r1.xxx * r4.yzw;
						r4.xyzw = max(r4.xyzw, float4(1.0, 2.0, 3.0, 4.0));
						r5.y = 0;
						r1.xz = (float2)0;
						while (true)
						{
							r5.w = asfloat((uint)((asint(r1.z)) >= (3)) * 0xffffffffu);
							if (asuint(r5.w) != 0u) break;
							r5.w = (float)asint(r1.z);
							r5.w = r5.w * 1.0471976 + r3.w;
							float4 sc93 = 0; sc93.x = sin(r5.w);
							r6.x = cos(r5.w);
							r5.x = sc93.x;
							r5.z = r6.x;
							r6.xyz = r3.yzx * r5.yzx;
							r7.xyz = r3.zxy * r5.xyz;
							r7.xyz = r3.yzx * r5.yzx + -r7.xyz;
							r5.w = dot(-r0.xyz, r7.xyz);
							r5.w = r0.w * r5.w;
							r7.xy = r5.zx * _AO_Target_TexelSize.xy;
							r8.xy = r4.xx * r7.xy;
							r8.zw = -r8.xy;
							r8.xyzw = r8.xyzw + v1.xyxy;
							r9.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r8.xy, 0).xyzw;
							r6.w = _ZBufferParams.z * r9.x + _ZBufferParams.w;
							r9.z = 1.0 / r6.w;
							r10.xyzw = r8.xyzw * _AO_UVToView.xyxy + _AO_UVToView.zwzw;
							r9.xy = r9.zz * r10.xy;
							r8.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r8.zw, 0).xyzw;
							r6.w = _ZBufferParams.z * r8.x + _ZBufferParams.w;
							r8.z = 1.0 / r6.w;
							r8.xy = r8.zz * r10.zw;
							r9.xyz = -r2.zwx + r9.xyz;
							r8.xyz = -r2.zwx + r8.xyz;
							r10.x = dot(r9.xyz, r9.xyz);
							r10.y = dot(r8.xyz, r8.xyz);
							r7.zw = r10.xy + (float2)0.0001;
							r7.zw = rsqrt(r7.zw);
							r9.x = dot(r9.xyz, r3.xyz);
							r9.y = dot(r8.xyz, r3.xyz);
							r8.xy = r7.zw * r9.xy;
							r8.zw = r1.yy * r10.xy;
							r8.zw = min(r8.zw, (float2)1.0);
							r7.zw = -r9.xy * r7.zw + (float2)-1.0;
							r7.zw = r8.zw * r7.zw + r8.xy;
							r8.xy = asfloat((uint2)(((float2)-1.0) < (r7.zw)) * 0xffffffffu);
							r8.zw = -r7.zw + (float2)-1.0;
							r8.zw = r1.ww * r8.zw + r7.zw;
							r7.zw = (asuint(r8.xy) != 0u) ? r7.zw : r8.zw;
							r8.xyzw = r4.yyzz * r7.xyxy;
							r9.xyzw = r8.xyxy * float4(1.0, 1.0, -1.0, -1.0) + v1.xyxy;
							r10.xyzw = r8.xyzw * _AO_Source_TexelSize.zwzw;
							r8.xy = max(r10.yw, r10.xz);
							r8.xy = log2(r8.xy);
							r8.xy = r8.xy * (float2)0.7 + (float2)-2.0;
							r8.xy = max(r8.xy, (float2)0);
							r10.xyzw = _AO_SourceDepthMipmap.SampleLevel(sampler_AO_SourceDepthMipmap, r9.xy, r8.x).xyzw;
							r6.w = _ZBufferParams.z * r10.x + _ZBufferParams.w;
							r10.z = 1.0 / r6.w;
							r11.xyzw = r9.xyzw * _AO_UVToView.xyxy + _AO_UVToView.zwzw;
							r10.xy = r10.zz * r11.xy;
							r9.xyzw = _AO_SourceDepthMipmap.SampleLevel(sampler_AO_SourceDepthMipmap, r9.zw, r8.x).xyzw;
							r6.w = _ZBufferParams.z * r9.x + _ZBufferParams.w;
							r9.z = 1.0 / r6.w;
							r9.xy = r9.zz * r11.zw;
							r10.xyz = -r2.zwx + r10.xyz;
							r9.xyz = -r2.zwx + r9.xyz;
							r11.x = dot(r10.xyz, r10.xyz);
							r11.y = dot(r9.xyz, r9.xyz);
							r11.zw = r11.xy + (float2)0.0001;
							r11.zw = rsqrt(r11.zw);
							r10.x = dot(r10.xyz, r3.xyz);
							r10.y = dot(r9.xyz, r3.xyz);
							r9.xy = r11.zw * r10.xy;
							r9.zw = r1.yy * r11.xy;
							r9.zw = min(r9.zw, (float2)1.0);
							r10.xy = -r10.xy * r11.zw + r7.zw;
							r9.xy = r9.zw * r10.xy + r9.xy;
							r9.zw = asfloat((uint2)((r7.zw) < (r9.xy)) * 0xffffffffu);
							r7.zw = r7.zw + -r9.xy;
							r7.zw = r1.ww * r7.zw + r9.xy;
							r7.zw = (asuint(r9.zw) != 0u) ? r9.xy : r7.zw;
							r9.xyzw = r8.zwzw * float4(1.0, 1.0, -1.0, -1.0) + v1.xyxy;
							r10.xyzw = _AO_SourceDepthMipmap.SampleLevel(sampler_AO_SourceDepthMipmap, r9.xy, r8.y).xyzw;
							r6.w = _ZBufferParams.z * r10.x + _ZBufferParams.w;
							r10.z = 1.0 / r6.w;
							r11.xyzw = r9.xyzw * _AO_UVToView.xyxy + _AO_UVToView.zwzw;
							r10.xy = r10.zz * r11.xy;
							r8.xyzw = _AO_SourceDepthMipmap.SampleLevel(sampler_AO_SourceDepthMipmap, r9.zw, r8.y).xyzw;
							r6.w = _ZBufferParams.z * r8.x + _ZBufferParams.w;
							r8.z = 1.0 / r6.w;
							r8.xy = r8.zz * r11.zw;
							r9.xyz = -r2.zwx + r10.xyz;
							r8.xyz = -r2.zwx + r8.xyz;
							r10.x = dot(r9.xyz, r9.xyz);
							r10.y = dot(r8.xyz, r8.xyz);
							r10.zw = r10.xy + (float2)0.0001;
							r10.zw = rsqrt(r10.zw);
							r9.x = dot(r9.xyz, r3.xyz);
							r9.y = dot(r8.xyz, r3.xyz);
							r8.xy = r10.zw * r9.xy;
							r8.zw = r1.yy * r10.xy;
							r8.zw = min(r8.zw, (float2)1.0);
							r9.xy = -r9.xy * r10.zw + r7.zw;
							r8.xy = r8.zw * r9.xy + r8.xy;
							r8.zw = asfloat((uint2)((r7.zw) < (r8.xy)) * 0xffffffffu);
							r7.zw = r7.zw + -r8.xy;
							r7.zw = r1.ww * r7.zw + r8.xy;
							r7.zw = (asuint(r8.zw) != 0u) ? r8.xy : r7.zw;
							r8.xy = r4.ww * r7.xy;
							r8.zw = -r8.xy;
							r9.xyzw = r8.xyzw + v1.xyxy;
							r7.xy = r8.xy * _AO_Source_TexelSize.zw;
							r6.w = max(r7.y, r7.x);
							r6.w = log2(r6.w);
							r6.w = r6.w * 0.7 + -2.0;
							r6.w = max(r6.w, 0);
							r8.xyzw = _AO_SourceDepthMipmap.SampleLevel(sampler_AO_SourceDepthMipmap, r9.xy, r6.w).xyzw;
							r7.x = _ZBufferParams.z * r8.x + _ZBufferParams.w;
							r8.z = 1.0 / r7.x;
							r10.xyzw = r9.xyzw * _AO_UVToView.xyxy + _AO_UVToView.zwzw;
							r8.xy = r8.zz * r10.xy;
							r9.xyzw = _AO_SourceDepthMipmap.SampleLevel(sampler_AO_SourceDepthMipmap, r9.zw, r6.w).xyzw;
							r6.w = _ZBufferParams.z * r9.x + _ZBufferParams.w;
							r9.z = 1.0 / r6.w;
							r9.xy = r9.zz * r10.zw;
							r8.xyz = -r2.zwx + r8.xyz;
							r9.xyz = -r2.zwx + r9.xyz;
							r7.x = dot(r8.xyz, r8.xyz);
							r7.y = dot(r9.xyz, r9.xyz);
							r10.xy = r7.xy + (float2)0.0001;
							r10.xy = rsqrt(r10.xy);
							r8.x = dot(r8.xyz, r3.xyz);
							r8.y = dot(r9.xyz, r3.xyz);
							r8.zw = r10.xy * r8.xy;
							r7.xy = r1.yy * r7.xy;
							r7.xy = min(r7.xy, (float2)1.0);
							r8.xy = -r8.xy * r10.xy + r7.zw;
							r7.xy = r7.xy * r8.xy + r8.zw;
							r8.xy = asfloat((uint2)((r7.zw) < (r7.xy)) * 0xffffffffu);
							r7.zw = -r7.xy + r7.zw;
							r7.zw = r1.ww * r7.zw + r7.xy;
							r7.xy = (asuint(r8.xy) != 0u) ? r7.xy : r7.zw;
							r6.xyz = r3.zxy * r5.xyz + -r6.xyz;
							r5.x = dot(r6.xyz, r6.xyz);
							r5.x = rsqrt(r5.x);
							r6.xyz = r5.xxx * r6.xyz;
							r8.xyz = r3.zxy * r6.yzx;
							r8.xyz = r3.yzx * r6.zxy + -r8.xyz;
							r5.x = dot(-r0.xyz, r6.xyz);
							r6.xyz = -r6.xyz * r5.xxx + -r0.xyz;
							r5.x = dot(r6.xyz, r6.xyz);
							r5.x = sqrt(r5.x);
							r5.x = r5.x + 0.0001;
							r5.z = dot(r6.xyz, r3.xyz);
							r5.z = r5.z / r5.x;
							r5.z = max(r5.z, -1.0);
							r5.z = min(r5.z, 1.0);
							r6.x = dot(r6.xyz, r8.xyz);
							r6.y = asfloat((uint)((0) < (r6.x)) * 0xffffffffu);
							r6.x = asfloat((uint)((r6.x) < (0)) * 0xffffffffu);
							r6.x = asfloat(asint(r6.y) + -asint(r6.x));
							r6.x = (float)asint(r6.x);
							r6.y = -abs(r5.z) + 1.0;
							r6.y = sqrt(r6.y);
							r6.z = abs(r5.z) * -0.0187293 + 0.074261;
							r6.z = r6.z * abs(r5.z) + -0.2121144;
							r6.z = r6.z * abs(r5.z) + 1.5707288;
							r6.w = r6.y * r6.z;
							r6.w = r6.w * -2.0 + 3.1415927;
							r7.z = asfloat((uint)((r5.z) < (-r5.z)) * 0xffffffffu);
							r6.w = asfloat(asuint(r6.w) & asuint(r7.z));
							r6.y = r6.z * r6.y + r6.w;
							r6.z = r6.y * r6.x;
							r7.xy = max(r7.xy, (float2)-1.0);
							r7.xy = min(r7.xy, (float2)1.0);
							r7.zw = -abs(r7.xy) + (float2)1.0;
							r7.zw = sqrt(r7.zw);
							r8.xy = abs(r7.xy) * (float2)-0.0187293 + (float2)0.074261;
							r8.xy = r8.xy * abs(r7.xy) + (float2)-0.2121144;
							r8.xy = r8.xy * abs(r7.xy) + (float2)1.5707288;
							r8.zw = r7.zw * r8.xy;
							r8.zw = r8.zw * (float2)-2.0 + (float2)3.1415927;
							r7.xy = asfloat((uint2)((r7.xy) < (-r7.xy)) * 0xffffffffu);
							r7.xy = asfloat(asuint(r7.xy) & asuint(r8.zw));
							r7.xy = r8.xy * r7.zw + r7.xy;
							r6.w = -r6.x * r6.y + -r7.x;
							r6.w = max(r6.w, -1.5707964);
							r8.x = r6.x * r6.y + r6.w;
							r6.w = -r6.x * r6.y + r7.y;
							r6.w = min(r6.w, 1.5707964);
							r8.y = r6.x * r6.y + r6.w;
							r6.z = sin(r6.z);
							r7.xy = r8.xy + r8.xy;
							r6.xy = -r6.xx * r6.yy + r7.xy;
							r6.xy = cos(r6.xy);
							r6.xy = r5.zz + -r6.xy;
							r6.xy = r7.xy * r6.zz + r6.xy;
							r5.x = r5.w * r5.w + r5.x;
							r5.x = r5.x * 0.25;
							r5.z = r6.y + r6.x;
							r5.z = r5.z + _AO_Bias.x;
							r1.x = r5.x * r5.z + r1.x;
							r1.z = asfloat(asint(r1.z) + 1);
						}
						r2.y = saturate(r1.x * 0.33333334);
					}
					else
					{
						r2.xy = float2(65504.0, 1.0);
					}
					o0.xy = r2.yx;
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

			Texture2D _CameraDepthTexture; SamplerState sampler_CameraDepthTexture;
			Texture2D _CameraDepthNormalsTexture; SamplerState sampler_CameraDepthNormalsTexture;
			Texture2D _AO_SourceDepthMipmap; SamplerState sampler_AO_SourceDepthMipmap;
			float4 _AO_Target_TexelSize;
			float2 _AO_FadeParams;
			float4 _AO_Levels;
			float _AO_Radius;
			float _AO_ThicknessDecay;
			float4 _AO_FadeValues;
			float4 _AO_UVToView;
			float _AO_HalfProjScale;
			float _AO_TemporalDirections;
			float _AO_TemporalOffsets;
			float4 _AO_Source_TexelSize;
			float _AO_Bias;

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
					float4 r0 = 0;
					o0.xy = v0.xy * (float2)2.0 + (float2)-1.0;
					o0.zw = float2(0, 1.0);
					r0.xy = v0.xy * (float2)2.0 + (float2)-1.0;
					r0.y = r0.y * _ProjectionParams.x;
					r0.xz = r0.xy * (float2)0.5;
					o1.xy = r0.xz + (float2)0.5;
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
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0, r7 = 0, r8 = 0, r9 = 0, r10 = 0, r11 = 0;
					r0.xy = -_AO_Target_TexelSize.xy * (float2)0.25 + v1.xy;
					r1.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r0.xy, 0).xyzw;
					r0.z = _ZBufferParams.z * r1.x + _ZBufferParams.w;
					r2.x = 1.0 / r0.z;
					r0.z = r2.x + -_AO_FadeParams.x;
					r0.z = max(r0.z, 0);
					r0.z = saturate(r0.z * _AO_FadeParams.y);
					r3.x = _AO_Levels.w;
					r3.y = _AO_Radius.x;
					r3.z = _AO_ThicknessDecay.x;
					r1.yzw = -r3.xyz + _AO_FadeValues.xyw;
					r1.yzw = r0.zzz * r1.yzw + r3.xyz;
					r0.z = asfloat((uint)((1e-06) >= (r1.x)) * 0xffffffffu);
					r0.w = asfloat((uint)((r1.y) < (0.0001)) * 0xffffffffu);
					r0.z = asfloat(asuint(r0.w) | asuint(r0.z));
					if (asuint(r0.z) == 0u)
					{
						r0.zw = r0.xy * _AO_UVToView.xy + _AO_UVToView.zw;
						r2.zw = r2.xx * r0.zw;
						r0.xyzw = _CameraDepthNormalsTexture.Sample(sampler_CameraDepthNormalsTexture, r0.xy).xyzw;
						r0.xyz = r0.xyz * float3(3.5554, 3.5554, 0) + float3(-1.7777, -1.7777, 1.0);
						r0.z = dot(r0.xyz, r0.xyz);
						r0.z = 2.0 / r0.z;
						r3.xy = r0.xy * r0.zz;
						r0.x = r0.z + -1.0;
						r3.z = -r0.x;
						r0.x = dot(-r2.xzw, -r2.xzw);
						r0.x = rsqrt(r0.x);
						r0.xyz = r0.xxx * -r2.zwx;
						r0.w = dot(r0.xy, r0.xy);
						r1.x = r1.z * _AO_HalfProjScale.x;
						r1.x = r1.x / r2.x;
						r1.x = min(r1.x, 512.0);
						r1.x = max(r1.x, 4.0);
						r1.y = r1.z * r1.z;
						r1.y = 2.0 / r1.y;
						r1.x = r1.x * 0.2;
						r4.xy = v1.xy * _AO_Target_TexelSize.zw;
						r4.zw = asfloat((int2)(r4.xy));
						r1.z = asfloat(-asint(r4.z) + asint(r4.w));
						r1.z = asfloat(asuint(r1.z) & 0x00000003u);
						r1.z = (float)asint(r1.z);
						r4.xy = trunc(r4.xy);
						r3.w = dot(r4.xy, float2(0.06711056, 0.00583715));
						r3.w = frac(r3.w);
						r3.w = r3.w * 52.982918;
						r3.w = frac(r3.w);
						r3.w = r3.w + _AO_TemporalDirections.x;
						r1.z = r1.z * 0.25 + _AO_TemporalOffsets.x;
						r1.z = frac(r1.z);
						r3.w = r3.w * 1.0471976;
						r4.x = r1.z * r1.x;
						r4.yzw = r1.zzz + float3(1.0, 2.0, 3.0);
						r4.yzw = r1.xxx * r4.yzw;
						r4.xyzw = max(r4.xyzw, float4(1.0, 2.0, 3.0, 4.0));
						r5.y = 0;
						r1.xz = (float2)0;
						while (true)
						{
							r5.w = asfloat((uint)((asint(r1.z)) >= (3)) * 0xffffffffu);
							if (asuint(r5.w) != 0u) break;
							r5.w = (float)asint(r1.z);
							r5.w = r5.w * 1.0471976 + r3.w;
							float4 sc63 = 0; sc63.x = sin(r5.w);
							r6.x = cos(r5.w);
							r5.x = sc63.x;
							r5.z = r6.x;
							r6.xyz = r0.yzx * r5.yzx;
							r7.xyz = r0.zxy * r5.xyz;
							r7.xyz = r0.yzx * r5.yzx + -r7.xyz;
							r5.w = dot(r3.xyz, r7.xyz);
							r5.w = r0.w * r5.w;
							r7.xy = r5.zx * _AO_Target_TexelSize.xy;
							r8.xy = r4.xx * r7.xy;
							r8.zw = -r8.xy;
							r8.xyzw = r8.xyzw + v1.xyxy;
							r9.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r8.xy, 0).xyzw;
							r6.w = _ZBufferParams.z * r9.x + _ZBufferParams.w;
							r9.z = 1.0 / r6.w;
							r10.xyzw = r8.xyzw * _AO_UVToView.xyxy + _AO_UVToView.zwzw;
							r9.xy = r9.zz * r10.xy;
							r8.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r8.zw, 0).xyzw;
							r6.w = _ZBufferParams.z * r8.x + _ZBufferParams.w;
							r8.z = 1.0 / r6.w;
							r8.xy = r8.zz * r10.zw;
							r9.xyz = -r2.zwx + r9.xyz;
							r8.xyz = -r2.zwx + r8.xyz;
							r10.x = dot(r9.xyz, r9.xyz);
							r10.y = dot(r8.xyz, r8.xyz);
							r7.zw = r10.xy + (float2)0.0001;
							r7.zw = rsqrt(r7.zw);
							r9.x = dot(r9.xyz, r0.xyz);
							r9.y = dot(r8.xyz, r0.xyz);
							r8.xy = r7.zw * r9.xy;
							r8.zw = r1.yy * r10.xy;
							r8.zw = min(r8.zw, (float2)1.0);
							r7.zw = -r9.xy * r7.zw + (float2)-1.0;
							r7.zw = r8.zw * r7.zw + r8.xy;
							r8.xy = asfloat((uint2)(((float2)-1.0) < (r7.zw)) * 0xffffffffu);
							r8.zw = -r7.zw + (float2)-1.0;
							r8.zw = r1.ww * r8.zw + r7.zw;
							r7.zw = (asuint(r8.xy) != 0u) ? r7.zw : r8.zw;
							r8.xyzw = r4.yyzz * r7.xyxy;
							r9.xyzw = r8.xyxy * float4(1.0, 1.0, -1.0, -1.0) + v1.xyxy;
							r10.xyzw = r8.xyzw * _AO_Source_TexelSize.zwzw;
							r8.xy = max(r10.yw, r10.xz);
							r8.xy = log2(r8.xy);
							r8.xy = r8.xy * (float2)0.7 + (float2)-2.0;
							r8.xy = max(r8.xy, (float2)0);
							r10.xyzw = _AO_SourceDepthMipmap.SampleLevel(sampler_AO_SourceDepthMipmap, r9.xy, r8.x).xyzw;
							r6.w = _ZBufferParams.z * r10.x + _ZBufferParams.w;
							r10.z = 1.0 / r6.w;
							r11.xyzw = r9.xyzw * _AO_UVToView.xyxy + _AO_UVToView.zwzw;
							r10.xy = r10.zz * r11.xy;
							r9.xyzw = _AO_SourceDepthMipmap.SampleLevel(sampler_AO_SourceDepthMipmap, r9.zw, r8.x).xyzw;
							r6.w = _ZBufferParams.z * r9.x + _ZBufferParams.w;
							r9.z = 1.0 / r6.w;
							r9.xy = r9.zz * r11.zw;
							r10.xyz = -r2.zwx + r10.xyz;
							r9.xyz = -r2.zwx + r9.xyz;
							r11.x = dot(r10.xyz, r10.xyz);
							r11.y = dot(r9.xyz, r9.xyz);
							r11.zw = r11.xy + (float2)0.0001;
							r11.zw = rsqrt(r11.zw);
							r10.x = dot(r10.xyz, r0.xyz);
							r10.y = dot(r9.xyz, r0.xyz);
							r9.xy = r11.zw * r10.xy;
							r9.zw = r1.yy * r11.xy;
							r9.zw = min(r9.zw, (float2)1.0);
							r10.xy = -r10.xy * r11.zw + r7.zw;
							r9.xy = r9.zw * r10.xy + r9.xy;
							r9.zw = asfloat((uint2)((r7.zw) < (r9.xy)) * 0xffffffffu);
							r7.zw = r7.zw + -r9.xy;
							r7.zw = r1.ww * r7.zw + r9.xy;
							r7.zw = (asuint(r9.zw) != 0u) ? r9.xy : r7.zw;
							r9.xyzw = r8.zwzw * float4(1.0, 1.0, -1.0, -1.0) + v1.xyxy;
							r10.xyzw = _AO_SourceDepthMipmap.SampleLevel(sampler_AO_SourceDepthMipmap, r9.xy, r8.y).xyzw;
							r6.w = _ZBufferParams.z * r10.x + _ZBufferParams.w;
							r10.z = 1.0 / r6.w;
							r11.xyzw = r9.xyzw * _AO_UVToView.xyxy + _AO_UVToView.zwzw;
							r10.xy = r10.zz * r11.xy;
							r8.xyzw = _AO_SourceDepthMipmap.SampleLevel(sampler_AO_SourceDepthMipmap, r9.zw, r8.y).xyzw;
							r6.w = _ZBufferParams.z * r8.x + _ZBufferParams.w;
							r8.z = 1.0 / r6.w;
							r8.xy = r8.zz * r11.zw;
							r9.xyz = -r2.zwx + r10.xyz;
							r8.xyz = -r2.zwx + r8.xyz;
							r10.x = dot(r9.xyz, r9.xyz);
							r10.y = dot(r8.xyz, r8.xyz);
							r10.zw = r10.xy + (float2)0.0001;
							r10.zw = rsqrt(r10.zw);
							r9.x = dot(r9.xyz, r0.xyz);
							r9.y = dot(r8.xyz, r0.xyz);
							r8.xy = r10.zw * r9.xy;
							r8.zw = r1.yy * r10.xy;
							r8.zw = min(r8.zw, (float2)1.0);
							r9.xy = -r9.xy * r10.zw + r7.zw;
							r8.xy = r8.zw * r9.xy + r8.xy;
							r8.zw = asfloat((uint2)((r7.zw) < (r8.xy)) * 0xffffffffu);
							r7.zw = r7.zw + -r8.xy;
							r7.zw = r1.ww * r7.zw + r8.xy;
							r7.zw = (asuint(r8.zw) != 0u) ? r8.xy : r7.zw;
							r8.xy = r4.ww * r7.xy;
							r8.zw = -r8.xy;
							r9.xyzw = r8.xyzw + v1.xyxy;
							r7.xy = r8.xy * _AO_Source_TexelSize.zw;
							r6.w = max(r7.y, r7.x);
							r6.w = log2(r6.w);
							r6.w = r6.w * 0.7 + -2.0;
							r6.w = max(r6.w, 0);
							r8.xyzw = _AO_SourceDepthMipmap.SampleLevel(sampler_AO_SourceDepthMipmap, r9.xy, r6.w).xyzw;
							r7.x = _ZBufferParams.z * r8.x + _ZBufferParams.w;
							r8.z = 1.0 / r7.x;
							r10.xyzw = r9.xyzw * _AO_UVToView.xyxy + _AO_UVToView.zwzw;
							r8.xy = r8.zz * r10.xy;
							r9.xyzw = _AO_SourceDepthMipmap.SampleLevel(sampler_AO_SourceDepthMipmap, r9.zw, r6.w).xyzw;
							r6.w = _ZBufferParams.z * r9.x + _ZBufferParams.w;
							r9.z = 1.0 / r6.w;
							r9.xy = r9.zz * r10.zw;
							r8.xyz = -r2.zwx + r8.xyz;
							r9.xyz = -r2.zwx + r9.xyz;
							r7.x = dot(r8.xyz, r8.xyz);
							r7.y = dot(r9.xyz, r9.xyz);
							r10.xy = r7.xy + (float2)0.0001;
							r10.xy = rsqrt(r10.xy);
							r8.x = dot(r8.xyz, r0.xyz);
							r8.y = dot(r9.xyz, r0.xyz);
							r8.zw = r10.xy * r8.xy;
							r7.xy = r1.yy * r7.xy;
							r7.xy = min(r7.xy, (float2)1.0);
							r8.xy = -r8.xy * r10.xy + r7.zw;
							r7.xy = r7.xy * r8.xy + r8.zw;
							r8.xy = asfloat((uint2)((r7.zw) < (r7.xy)) * 0xffffffffu);
							r7.zw = -r7.xy + r7.zw;
							r7.zw = r1.ww * r7.zw + r7.xy;
							r7.xy = (asuint(r8.xy) != 0u) ? r7.xy : r7.zw;
							r6.xyz = r0.zxy * r5.xyz + -r6.xyz;
							r5.x = dot(r6.xyz, r6.xyz);
							r5.x = rsqrt(r5.x);
							r6.xyz = r5.xxx * r6.xyz;
							r8.xyz = r0.zxy * r6.yzx;
							r8.xyz = r0.yzx * r6.zxy + -r8.xyz;
							r5.x = dot(r3.xyz, r6.xyz);
							r6.xyz = -r6.xyz * r5.xxx + r3.xyz;
							r5.x = dot(r6.xyz, r6.xyz);
							r5.x = sqrt(r5.x);
							r5.x = r5.x + 0.0001;
							r5.z = dot(r6.xyz, r0.xyz);
							r5.z = r5.z / r5.x;
							r5.z = max(r5.z, -1.0);
							r5.z = min(r5.z, 1.0);
							r6.x = dot(r6.xyz, r8.xyz);
							r6.y = asfloat((uint)((0) < (r6.x)) * 0xffffffffu);
							r6.x = asfloat((uint)((r6.x) < (0)) * 0xffffffffu);
							r6.x = asfloat(asint(r6.y) + -asint(r6.x));
							r6.x = (float)asint(r6.x);
							r6.y = -abs(r5.z) + 1.0;
							r6.y = sqrt(r6.y);
							r6.z = abs(r5.z) * -0.0187293 + 0.074261;
							r6.z = r6.z * abs(r5.z) + -0.2121144;
							r6.z = r6.z * abs(r5.z) + 1.5707288;
							r6.w = r6.y * r6.z;
							r6.w = r6.w * -2.0 + 3.1415927;
							r7.z = asfloat((uint)((r5.z) < (-r5.z)) * 0xffffffffu);
							r6.w = asfloat(asuint(r6.w) & asuint(r7.z));
							r6.y = r6.z * r6.y + r6.w;
							r6.z = r6.y * r6.x;
							r7.xy = max(r7.xy, (float2)-1.0);
							r7.xy = min(r7.xy, (float2)1.0);
							r7.zw = -abs(r7.xy) + (float2)1.0;
							r7.zw = sqrt(r7.zw);
							r8.xy = abs(r7.xy) * (float2)-0.0187293 + (float2)0.074261;
							r8.xy = r8.xy * abs(r7.xy) + (float2)-0.2121144;
							r8.xy = r8.xy * abs(r7.xy) + (float2)1.5707288;
							r8.zw = r7.zw * r8.xy;
							r8.zw = r8.zw * (float2)-2.0 + (float2)3.1415927;
							r7.xy = asfloat((uint2)((r7.xy) < (-r7.xy)) * 0xffffffffu);
							r7.xy = asfloat(asuint(r7.xy) & asuint(r8.zw));
							r7.xy = r8.xy * r7.zw + r7.xy;
							r6.w = -r6.x * r6.y + -r7.x;
							r6.w = max(r6.w, -1.5707964);
							r8.x = r6.x * r6.y + r6.w;
							r6.w = -r6.x * r6.y + r7.y;
							r6.w = min(r6.w, 1.5707964);
							r8.y = r6.x * r6.y + r6.w;
							r6.z = sin(r6.z);
							r7.xy = r8.xy + r8.xy;
							r6.xy = -r6.xx * r6.yy + r7.xy;
							r6.xy = cos(r6.xy);
							r6.xy = r5.zz + -r6.xy;
							r6.xy = r7.xy * r6.zz + r6.xy;
							r5.x = r5.w * r5.w + r5.x;
							r5.x = r5.x * 0.25;
							r5.z = r6.y + r6.x;
							r5.z = r5.z + _AO_Bias.x;
							r1.x = r5.x * r5.z + r1.x;
							r1.z = asfloat(asint(r1.z) + 1);
						}
						r2.y = saturate(r1.x * 0.33333334);
					}
					else
					{
						r2.xy = float2(65504.0, 1.0);
					}
					o0.xy = r2.yx;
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

			Texture2D _CameraDepthTexture; SamplerState sampler_CameraDepthTexture;
			Texture2D _AO_GBufferNormals; SamplerState sampler_AO_GBufferNormals;
			Texture2D _AO_SourceDepthMipmap; SamplerState sampler_AO_SourceDepthMipmap;
			float4 _AO_Target_TexelSize;
			float2 _AO_FadeParams;
			float4 _AO_Levels;
			float _AO_Radius;
			float _AO_ThicknessDecay;
			float4 _AO_FadeValues;
			float4 _AO_UVToView;
			float4x4 _AO_CameraViewLeft;
			float _AO_HalfProjScale;
			float _AO_TemporalDirections;
			float _AO_TemporalOffsets;
			float4 _AO_Source_TexelSize;
			float _AO_Bias;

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
					float4 r0 = 0;
					o0.xy = v0.xy * (float2)2.0 + (float2)-1.0;
					o0.zw = float2(0, 1.0);
					r0.xy = v0.xy * (float2)2.0 + (float2)-1.0;
					r0.y = r0.y * _ProjectionParams.x;
					r0.xz = r0.xy * (float2)0.5;
					o1.xy = r0.xz + (float2)0.5;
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
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0, r7 = 0, r8 = 0, r9 = 0, r10 = 0, r11 = 0, r12 = 0;
					r0.xy = -_AO_Target_TexelSize.xy * (float2)0.25 + v1.xy;
					r1.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r0.xy, 0).xyzw;
					r0.z = _ZBufferParams.z * r1.x + _ZBufferParams.w;
					r2.x = 1.0 / r0.z;
					r0.z = r2.x + -_AO_FadeParams.x;
					r0.z = max(r0.z, 0);
					r0.z = saturate(r0.z * _AO_FadeParams.y);
					r3.x = _AO_Levels.w;
					r3.y = _AO_Radius.x;
					r3.z = _AO_ThicknessDecay.x;
					r1.yzw = -r3.xyz + _AO_FadeValues.xyw;
					r1.yzw = r0.zzz * r1.yzw + r3.xyz;
					r0.z = asfloat((uint)((1e-06) >= (r1.x)) * 0xffffffffu);
					r0.w = asfloat((uint)((r1.y) < (0.0001)) * 0xffffffffu);
					r0.z = asfloat(asuint(r0.w) | asuint(r0.z));
					if (asuint(r0.z) == 0u)
					{
						r0.zw = r0.xy * _AO_UVToView.xy + _AO_UVToView.zw;
						r2.zw = r2.xx * r0.zw;
						r0.xyzw = _AO_GBufferNormals.Sample(sampler_AO_GBufferNormals, r0.xy).xyzw;
						r0.xyz = r0.xyz * (float3)2.0 + (float3)-1.0;
						r3.xyz = r0.yyy * transpose(_AO_CameraViewLeft)[1].xyz;
						r0.xyw = transpose(_AO_CameraViewLeft)[0].xyz * r0.xxx + r3.xyz;
						r0.xyz = transpose(_AO_CameraViewLeft)[2].xyz * r0.zzz + r0.xyw;
						r0.w = dot(r0.xyz, r0.xyz);
						r0.w = rsqrt(r0.w);
						r0.xyz = r0.www * r0.xyz;
						r1.x = dot(-r2.xzw, -r2.xzw);
						r1.x = rsqrt(r1.x);
						r3.xyz = r1.xxx * -r2.zwx;
						r1.x = dot(r3.xy, r3.xy);
						r1.y = r1.z * _AO_HalfProjScale.x;
						r1.y = r1.y / r2.x;
						r1.y = min(r1.y, 512.0);
						r1.y = max(r1.y, 4.0);
						r1.z = r1.z * r1.z;
						r1.z = 2.0 / r1.z;
						r1.y = r1.y * 0.2;
						r4.xy = v1.xy * _AO_Target_TexelSize.zw;
						r4.zw = asfloat((int2)(r4.xy));
						r3.w = asfloat(-asint(r4.z) + asint(r4.w));
						r3.w = asfloat(asuint(r3.w) & 0x00000003u);
						r3.w = (float)asint(r3.w);
						r4.xy = trunc(r4.xy);
						r4.x = dot(r4.xy, float2(0.06711056, 0.00583715));
						r4.x = frac(r4.x);
						r4.x = r4.x * 52.982918;
						r4.x = frac(r4.x);
						r4.x = r4.x + _AO_TemporalDirections.x;
						r3.w = r3.w * 0.25 + _AO_TemporalOffsets.x;
						r3.w = frac(r3.w);
						r4.x = r4.x * 1.0471976;
						r4.y = r1.y * r3.w;
						r4.y = max(r4.y, 1.0);
						r5.xyz = r3.www + float3(1.0, 2.0, 3.0);
						r5.xyz = r1.yyy * r5.xyz;
						r5.xyz = max(r5.xyz, float3(2.0, 3.0, 4.0));
						r6.y = 0;
						r0.w = -r0.z;
						r0.z = 0;
						r1.y = 0;
						while (true)
						{
							r3.w = asfloat((uint)((asint(r1.y)) >= (3)) * 0xffffffffu);
							if (asuint(r3.w) != 0u) break;
							r3.w = (float)asint(r1.y);
							r3.w = r3.w * 1.0471976 + r4.x;
							float4 sc67 = 0; sc67.x = sin(r3.w);
							r7.x = cos(r3.w);
							r6.x = sc67.x;
							r6.z = r7.x;
							r7.xyz = r3.yzx * r6.yzx;
							r8.xyz = r3.zxy * r6.xyz;
							r8.xyz = r3.yzx * r6.yzx + -r8.xyz;
							r3.w = dot(r0.xyw, r8.xyz);
							r3.w = r1.x * r3.w;
							r4.zw = r6.zx * _AO_Target_TexelSize.xy;
							r8.xy = r4.yy * r4.zw;
							r8.zw = -r8.xy;
							r8.xyzw = r8.xyzw + v1.xyxy;
							r9.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r8.xy, 0).xyzw;
							r5.w = _ZBufferParams.z * r9.x + _ZBufferParams.w;
							r9.z = 1.0 / r5.w;
							r10.xyzw = r8.xyzw * _AO_UVToView.xyxy + _AO_UVToView.zwzw;
							r9.xy = r9.zz * r10.xy;
							r8.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r8.zw, 0).xyzw;
							r5.w = _ZBufferParams.z * r8.x + _ZBufferParams.w;
							r8.z = 1.0 / r5.w;
							r8.xy = r8.zz * r10.zw;
							r9.xyz = -r2.zwx + r9.xyz;
							r8.xyz = -r2.zwx + r8.xyz;
							r10.x = dot(r9.xyz, r9.xyz);
							r10.y = dot(r8.xyz, r8.xyz);
							r10.zw = r10.xy + (float2)0.0001;
							r10.zw = rsqrt(r10.zw);
							r9.x = dot(r9.xyz, r3.xyz);
							r9.y = dot(r8.xyz, r3.xyz);
							r8.xy = r10.zw * r9.xy;
							r8.zw = r1.zz * r10.xy;
							r8.zw = min(r8.zw, (float2)1.0);
							r9.xy = -r9.xy * r10.zw + (float2)-1.0;
							r8.xy = r8.zw * r9.xy + r8.xy;
							r8.zw = asfloat((uint2)(((float2)-1.0) < (r8.xy)) * 0xffffffffu);
							r9.xy = -r8.xy + (float2)-1.0;
							r9.xy = r1.ww * r9.xy + r8.xy;
							r8.xy = (asuint(r8.zw) != 0u) ? r8.xy : r9.xy;
							r9.xyzw = r5.xxyy * r4.zwzw;
							r10.xyzw = r9.xyxy * float4(1.0, 1.0, -1.0, -1.0) + v1.xyxy;
							r11.xyzw = r9.xyzw * _AO_Source_TexelSize.zwzw;
							r8.zw = max(r11.yw, r11.xz);
							r8.zw = log2(r8.zw);
							r8.zw = r8.zw * (float2)0.7 + (float2)-2.0;
							r8.zw = max(r8.zw, (float2)0);
							r11.xyzw = _AO_SourceDepthMipmap.SampleLevel(sampler_AO_SourceDepthMipmap, r10.xy, r8.z).xyzw;
							r5.w = _ZBufferParams.z * r11.x + _ZBufferParams.w;
							r11.z = 1.0 / r5.w;
							r12.xyzw = r10.xyzw * _AO_UVToView.xyxy + _AO_UVToView.zwzw;
							r11.xy = r11.zz * r12.xy;
							r10.xyzw = _AO_SourceDepthMipmap.SampleLevel(sampler_AO_SourceDepthMipmap, r10.zw, r8.z).xyzw;
							r5.w = _ZBufferParams.z * r10.x + _ZBufferParams.w;
							r10.z = 1.0 / r5.w;
							r10.xy = r10.zz * r12.zw;
							r11.xyz = -r2.zwx + r11.xyz;
							r10.xyz = -r2.zwx + r10.xyz;
							r9.x = dot(r11.xyz, r11.xyz);
							r9.y = dot(r10.xyz, r10.xyz);
							r12.xy = r9.xy + (float2)0.0001;
							r12.xy = rsqrt(r12.xy);
							r11.x = dot(r11.xyz, r3.xyz);
							r11.y = dot(r10.xyz, r3.xyz);
							r10.xy = r12.xy * r11.xy;
							r9.xy = r1.zz * r9.xy;
							r9.xy = min(r9.xy, (float2)1.0);
							r10.zw = -r11.xy * r12.xy + r8.xy;
							r9.xy = r9.xy * r10.zw + r10.xy;
							r10.xy = asfloat((uint2)((r8.xy) < (r9.xy)) * 0xffffffffu);
							r8.xy = r8.xy + -r9.xy;
							r8.xy = r1.ww * r8.xy + r9.xy;
							r8.xy = (asuint(r10.xy) != 0u) ? r9.xy : r8.xy;
							r9.xyzw = r9.zwzw * float4(1.0, 1.0, -1.0, -1.0) + v1.xyxy;
							r10.xyzw = _AO_SourceDepthMipmap.SampleLevel(sampler_AO_SourceDepthMipmap, r9.xy, r8.w).xyzw;
							r5.w = _ZBufferParams.z * r10.x + _ZBufferParams.w;
							r10.z = 1.0 / r5.w;
							r11.xyzw = r9.xyzw * _AO_UVToView.xyxy + _AO_UVToView.zwzw;
							r10.xy = r10.zz * r11.xy;
							r9.xyzw = _AO_SourceDepthMipmap.SampleLevel(sampler_AO_SourceDepthMipmap, r9.zw, r8.w).xyzw;
							r5.w = _ZBufferParams.z * r9.x + _ZBufferParams.w;
							r9.z = 1.0 / r5.w;
							r9.xy = r9.zz * r11.zw;
							r10.xyz = -r2.zwx + r10.xyz;
							r9.xyz = -r2.zwx + r9.xyz;
							r11.x = dot(r10.xyz, r10.xyz);
							r11.y = dot(r9.xyz, r9.xyz);
							r8.zw = r11.xy + (float2)0.0001;
							r8.zw = rsqrt(r8.zw);
							r10.x = dot(r10.xyz, r3.xyz);
							r10.y = dot(r9.xyz, r3.xyz);
							r9.xy = r8.zw * r10.xy;
							r9.zw = r1.zz * r11.xy;
							r9.zw = min(r9.zw, (float2)1.0);
							r8.zw = -r10.xy * r8.zw + r8.xy;
							r8.zw = r9.zw * r8.zw + r9.xy;
							r9.xy = asfloat((uint2)((r8.xy) < (r8.zw)) * 0xffffffffu);
							r8.xy = -r8.zw + r8.xy;
							r8.xy = r1.ww * r8.xy + r8.zw;
							r8.xy = (asuint(r9.xy) != 0u) ? r8.zw : r8.xy;
							r9.xy = r5.zz * r4.zw;
							r9.zw = -r9.xy;
							r10.xyzw = r9.xyzw + v1.xyxy;
							r4.zw = r9.xy * _AO_Source_TexelSize.zw;
							r4.z = max(r4.w, r4.z);
							r4.z = log2(r4.z);
							r4.z = r4.z * 0.7 + -2.0;
							r4.z = max(r4.z, 0);
							r9.xyzw = _AO_SourceDepthMipmap.SampleLevel(sampler_AO_SourceDepthMipmap, r10.xy, r4.z).xyzw;
							r4.w = _ZBufferParams.z * r9.x + _ZBufferParams.w;
							r9.z = 1.0 / r4.w;
							r11.xyzw = r10.xyzw * _AO_UVToView.xyxy + _AO_UVToView.zwzw;
							r9.xy = r9.zz * r11.xy;
							r10.xyzw = _AO_SourceDepthMipmap.SampleLevel(sampler_AO_SourceDepthMipmap, r10.zw, r4.z).xyzw;
							r4.z = _ZBufferParams.z * r10.x + _ZBufferParams.w;
							r10.z = 1.0 / r4.z;
							r10.xy = r10.zz * r11.zw;
							r9.xyz = -r2.zwx + r9.xyz;
							r10.xyz = -r2.zwx + r10.xyz;
							r11.x = dot(r9.xyz, r9.xyz);
							r11.y = dot(r10.xyz, r10.xyz);
							r4.zw = r11.xy + (float2)0.0001;
							r4.zw = rsqrt(r4.zw);
							r9.x = dot(r9.xyz, r3.xyz);
							r9.y = dot(r10.xyz, r3.xyz);
							r8.zw = r4.zw * r9.xy;
							r9.zw = r1.zz * r11.xy;
							r9.zw = min(r9.zw, (float2)1.0);
							r4.zw = -r9.xy * r4.zw + r8.xy;
							r4.zw = r9.zw * r4.zw + r8.zw;
							r8.zw = asfloat((uint2)((r8.xy) < (r4.zw)) * 0xffffffffu);
							r8.xy = -r4.zw + r8.xy;
							r8.xy = r1.ww * r8.xy + r4.zw;
							r4.zw = (asuint(r8.zw) != 0u) ? r4.zw : r8.xy;
							r6.xzw = r3.zxy * r6.xyz + -r7.xyz;
							r5.w = dot(r6.xzw, r6.xzw);
							r5.w = rsqrt(r5.w);
							r6.xzw = r5.www * r6.xzw;
							r7.xyz = r3.zxy * r6.zwx;
							r7.xyz = r3.yzx * r6.wxz + -r7.xyz;
							r5.w = dot(r0.xyw, r6.xzw);
							r6.xzw = -r6.xzw * r5.www + r0.xyw;
							r5.w = dot(r6.xzw, r6.xzw);
							r5.w = sqrt(r5.w);
							r5.w = r5.w + 0.0001;
							r7.w = dot(r6.xzw, r3.xyz);
							r7.w = r7.w / r5.w;
							r7.w = max(r7.w, -1.0);
							r7.w = min(r7.w, 1.0);
							r6.x = dot(r6.xzw, r7.xyz);
							r6.z = asfloat((uint)((0) < (r6.x)) * 0xffffffffu);
							r6.x = asfloat((uint)((r6.x) < (0)) * 0xffffffffu);
							r6.x = asfloat(asint(r6.z) + -asint(r6.x));
							r6.x = (float)asint(r6.x);
							r6.z = -abs(r7.w) + 1.0;
							r6.z = sqrt(r6.z);
							r6.w = abs(r7.w) * -0.0187293 + 0.074261;
							r6.w = r6.w * abs(r7.w) + -0.2121144;
							r6.w = r6.w * abs(r7.w) + 1.5707288;
							r7.x = r6.z * r6.w;
							r7.x = r7.x * -2.0 + 3.1415927;
							r7.y = asfloat((uint)((r7.w) < (-r7.w)) * 0xffffffffu);
							r7.x = asfloat(asuint(r7.y) & asuint(r7.x));
							r6.z = r6.w * r6.z + r7.x;
							r6.w = r6.z * r6.x;
							r4.zw = max(r4.zw, (float2)-1.0);
							r4.zw = min(r4.zw, (float2)1.0);
							r7.xy = -abs(r4.zw) + (float2)1.0;
							r7.xy = sqrt(r7.xy);
							r8.xy = abs(r4.zw) * (float2)-0.0187293 + (float2)0.074261;
							r8.xy = r8.xy * abs(r4.zw) + (float2)-0.2121144;
							r8.xy = r8.xy * abs(r4.zw) + (float2)1.5707288;
							r8.zw = r7.xy * r8.xy;
							r8.zw = r8.zw * (float2)-2.0 + (float2)3.1415927;
							r4.zw = asfloat((uint2)((r4.zw) < (-r4.zw)) * 0xffffffffu);
							r4.zw = asfloat(asuint(r4.zw) & asuint(r8.zw));
							r4.zw = r8.xy * r7.xy + r4.zw;
							r4.z = -r6.x * r6.z + -r4.z;
							r4.z = max(r4.z, -1.5707964);
							r7.x = r6.x * r6.z + r4.z;
							r4.z = -r6.x * r6.z + r4.w;
							r4.z = min(r4.z, 1.5707964);
							r7.y = r6.x * r6.z + r4.z;
							r4.z = sin(r6.w);
							r7.xy = r7.xy + r7.xy;
							r6.xz = -r6.xx * r6.zz + r7.xy;
							r6.xz = cos(r6.xz);
							r6.xz = r7.ww + -r6.xz;
							r4.zw = r7.xy * r4.zz + r6.xz;
							r3.w = r3.w * r3.w + r5.w;
							r3.w = r3.w * 0.25;
							r4.z = r4.w + r4.z;
							r4.z = r4.z + _AO_Bias.x;
							r0.z = r3.w * r4.z + r0.z;
							r1.y = asfloat(asint(r1.y) + 1);
						}
						r2.y = saturate(r0.z * 0.33333334);
					}
					else
					{
						r2.xy = float2(65504.0, 1.0);
					}
					o0.xy = r2.yx;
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

			Texture2D _CameraDepthTexture; SamplerState sampler_CameraDepthTexture;
			Texture2D _AO_GBufferNormals; SamplerState sampler_AO_GBufferNormals;
			Texture2D _AO_SourceDepthMipmap; SamplerState sampler_AO_SourceDepthMipmap;
			float4 _AO_Target_TexelSize;
			float2 _AO_FadeParams;
			float4 _AO_Levels;
			float _AO_Radius;
			float _AO_ThicknessDecay;
			float4 _AO_FadeValues;
			float4 _AO_UVToView;
			float4x4 _AO_CameraViewLeft;
			float _AO_HalfProjScale;
			float _AO_TemporalDirections;
			float _AO_TemporalOffsets;
			float4 _AO_Source_TexelSize;
			float _AO_Bias;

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
					float4 r0 = 0;
					o0.xy = v0.xy * (float2)2.0 + (float2)-1.0;
					o0.zw = float2(0, 1.0);
					r0.xy = v0.xy * (float2)2.0 + (float2)-1.0;
					r0.y = r0.y * _ProjectionParams.x;
					r0.xz = r0.xy * (float2)0.5;
					o1.xy = r0.xz + (float2)0.5;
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
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0, r7 = 0, r8 = 0, r9 = 0, r10 = 0, r11 = 0, r12 = 0;
					r0.xy = -_AO_Target_TexelSize.xy * (float2)0.25 + v1.xy;
					r1.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r0.xy, 0).xyzw;
					r0.z = _ZBufferParams.z * r1.x + _ZBufferParams.w;
					r2.x = 1.0 / r0.z;
					r0.z = r2.x + -_AO_FadeParams.x;
					r0.z = max(r0.z, 0);
					r0.z = saturate(r0.z * _AO_FadeParams.y);
					r3.x = _AO_Levels.w;
					r3.y = _AO_Radius.x;
					r3.z = _AO_ThicknessDecay.x;
					r1.yzw = -r3.xyz + _AO_FadeValues.xyw;
					r1.yzw = r0.zzz * r1.yzw + r3.xyz;
					r0.z = asfloat((uint)((1e-06) >= (r1.x)) * 0xffffffffu);
					r0.w = asfloat((uint)((r1.y) < (0.0001)) * 0xffffffffu);
					r0.z = asfloat(asuint(r0.w) | asuint(r0.z));
					if (asuint(r0.z) == 0u)
					{
						r0.zw = r0.xy * _AO_UVToView.xy + _AO_UVToView.zw;
						r2.zw = r2.xx * r0.zw;
						r0.xyzw = _AO_GBufferNormals.Sample(sampler_AO_GBufferNormals, r0.xy).xyzw;
						r0.xyz = r0.xyz * (float3)2.0 + (float3)-1.0;
						r0.w = asfloat((uint)((r0.w) < (1.0)) * 0xffffffffu);
						r3.xyz = -abs(r0.xyx) + (float3)1.0;
						r4.z = -abs(r0.y) + r3.x;
						r1.x = asfloat((uint)((r4.z) >= (0)) * 0xffffffffu);
						r3.xw = asfloat((uint2)(((float2)0) < (r0.xy)) * 0xffffffffu);
						r5.xy = asfloat((uint2)((r0.xy) < ((float2)0)) * 0xffffffffu);
						r3.xw = asfloat(-asint(r3.xw) + asint(r5.xy));
						r3.xw = (float2)asint(r3.xw);
						r3.xy = r3.xw * r3.yz;
						r4.xy = (asuint(r1.xx) != 0u) ? r0.xy : r3.xy;
						r0.xyz = (asuint(r0.www) != 0u) ? r4.xyz : r0.xyz;
						r3.xyz = r0.yyy * transpose(_AO_CameraViewLeft)[1].xyz;
						r0.xyw = transpose(_AO_CameraViewLeft)[0].xyz * r0.xxx + r3.xyz;
						r0.xyz = transpose(_AO_CameraViewLeft)[2].xyz * r0.zzz + r0.xyw;
						r0.w = dot(r0.xyz, r0.xyz);
						r0.w = rsqrt(r0.w);
						r0.xyz = r0.www * r0.xyz;
						r1.x = dot(-r2.xzw, -r2.xzw);
						r1.x = rsqrt(r1.x);
						r3.xyz = r1.xxx * -r2.zwx;
						r1.x = dot(r3.xy, r3.xy);
						r1.y = r1.z * _AO_HalfProjScale.x;
						r1.y = r1.y / r2.x;
						r1.y = min(r1.y, 512.0);
						r1.y = max(r1.y, 4.0);
						r1.z = r1.z * r1.z;
						r1.z = 2.0 / r1.z;
						r1.y = r1.y * 0.2;
						r4.xy = v1.xy * _AO_Target_TexelSize.zw;
						r4.zw = asfloat((int2)(r4.xy));
						r3.w = asfloat(-asint(r4.z) + asint(r4.w));
						r3.w = asfloat(asuint(r3.w) & 0x00000003u);
						r3.w = (float)asint(r3.w);
						r4.xy = trunc(r4.xy);
						r4.x = dot(r4.xy, float2(0.06711056, 0.00583715));
						r4.x = frac(r4.x);
						r4.x = r4.x * 52.982918;
						r4.x = frac(r4.x);
						r4.x = r4.x + _AO_TemporalDirections.x;
						r3.w = r3.w * 0.25 + _AO_TemporalOffsets.x;
						r3.w = frac(r3.w);
						r4.x = r4.x * 1.0471976;
						r4.y = r1.y * r3.w;
						r4.y = max(r4.y, 1.0);
						r5.xyz = r3.www + float3(1.0, 2.0, 3.0);
						r5.xyz = r1.yyy * r5.xyz;
						r5.xyz = max(r5.xyz, float3(2.0, 3.0, 4.0));
						r6.y = 0;
						r0.w = -r0.z;
						r0.z = 0;
						r1.y = 0;
						while (true)
						{
							r3.w = asfloat((uint)((asint(r1.y)) >= (3)) * 0xffffffffu);
							if (asuint(r3.w) != 0u) break;
							r3.w = (float)asint(r1.y);
							r3.w = r3.w * 1.0471976 + r4.x;
							float4 sc78 = 0; sc78.x = sin(r3.w);
							r7.x = cos(r3.w);
							r6.x = sc78.x;
							r6.z = r7.x;
							r7.xyz = r3.yzx * r6.yzx;
							r8.xyz = r3.zxy * r6.xyz;
							r8.xyz = r3.yzx * r6.yzx + -r8.xyz;
							r3.w = dot(r0.xyw, r8.xyz);
							r3.w = r1.x * r3.w;
							r4.zw = r6.zx * _AO_Target_TexelSize.xy;
							r8.xy = r4.yy * r4.zw;
							r8.zw = -r8.xy;
							r8.xyzw = r8.xyzw + v1.xyxy;
							r9.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r8.xy, 0).xyzw;
							r5.w = _ZBufferParams.z * r9.x + _ZBufferParams.w;
							r9.z = 1.0 / r5.w;
							r10.xyzw = r8.xyzw * _AO_UVToView.xyxy + _AO_UVToView.zwzw;
							r9.xy = r9.zz * r10.xy;
							r8.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r8.zw, 0).xyzw;
							r5.w = _ZBufferParams.z * r8.x + _ZBufferParams.w;
							r8.z = 1.0 / r5.w;
							r8.xy = r8.zz * r10.zw;
							r9.xyz = -r2.zwx + r9.xyz;
							r8.xyz = -r2.zwx + r8.xyz;
							r10.x = dot(r9.xyz, r9.xyz);
							r10.y = dot(r8.xyz, r8.xyz);
							r10.zw = r10.xy + (float2)0.0001;
							r10.zw = rsqrt(r10.zw);
							r9.x = dot(r9.xyz, r3.xyz);
							r9.y = dot(r8.xyz, r3.xyz);
							r8.xy = r10.zw * r9.xy;
							r8.zw = r1.zz * r10.xy;
							r8.zw = min(r8.zw, (float2)1.0);
							r9.xy = -r9.xy * r10.zw + (float2)-1.0;
							r8.xy = r8.zw * r9.xy + r8.xy;
							r8.zw = asfloat((uint2)(((float2)-1.0) < (r8.xy)) * 0xffffffffu);
							r9.xy = -r8.xy + (float2)-1.0;
							r9.xy = r1.ww * r9.xy + r8.xy;
							r8.xy = (asuint(r8.zw) != 0u) ? r8.xy : r9.xy;
							r9.xyzw = r5.xxyy * r4.zwzw;
							r10.xyzw = r9.xyxy * float4(1.0, 1.0, -1.0, -1.0) + v1.xyxy;
							r11.xyzw = r9.xyzw * _AO_Source_TexelSize.zwzw;
							r8.zw = max(r11.yw, r11.xz);
							r8.zw = log2(r8.zw);
							r8.zw = r8.zw * (float2)0.7 + (float2)-2.0;
							r8.zw = max(r8.zw, (float2)0);
							r11.xyzw = _AO_SourceDepthMipmap.SampleLevel(sampler_AO_SourceDepthMipmap, r10.xy, r8.z).xyzw;
							r5.w = _ZBufferParams.z * r11.x + _ZBufferParams.w;
							r11.z = 1.0 / r5.w;
							r12.xyzw = r10.xyzw * _AO_UVToView.xyxy + _AO_UVToView.zwzw;
							r11.xy = r11.zz * r12.xy;
							r10.xyzw = _AO_SourceDepthMipmap.SampleLevel(sampler_AO_SourceDepthMipmap, r10.zw, r8.z).xyzw;
							r5.w = _ZBufferParams.z * r10.x + _ZBufferParams.w;
							r10.z = 1.0 / r5.w;
							r10.xy = r10.zz * r12.zw;
							r11.xyz = -r2.zwx + r11.xyz;
							r10.xyz = -r2.zwx + r10.xyz;
							r9.x = dot(r11.xyz, r11.xyz);
							r9.y = dot(r10.xyz, r10.xyz);
							r12.xy = r9.xy + (float2)0.0001;
							r12.xy = rsqrt(r12.xy);
							r11.x = dot(r11.xyz, r3.xyz);
							r11.y = dot(r10.xyz, r3.xyz);
							r10.xy = r12.xy * r11.xy;
							r9.xy = r1.zz * r9.xy;
							r9.xy = min(r9.xy, (float2)1.0);
							r10.zw = -r11.xy * r12.xy + r8.xy;
							r9.xy = r9.xy * r10.zw + r10.xy;
							r10.xy = asfloat((uint2)((r8.xy) < (r9.xy)) * 0xffffffffu);
							r8.xy = r8.xy + -r9.xy;
							r8.xy = r1.ww * r8.xy + r9.xy;
							r8.xy = (asuint(r10.xy) != 0u) ? r9.xy : r8.xy;
							r9.xyzw = r9.zwzw * float4(1.0, 1.0, -1.0, -1.0) + v1.xyxy;
							r10.xyzw = _AO_SourceDepthMipmap.SampleLevel(sampler_AO_SourceDepthMipmap, r9.xy, r8.w).xyzw;
							r5.w = _ZBufferParams.z * r10.x + _ZBufferParams.w;
							r10.z = 1.0 / r5.w;
							r11.xyzw = r9.xyzw * _AO_UVToView.xyxy + _AO_UVToView.zwzw;
							r10.xy = r10.zz * r11.xy;
							r9.xyzw = _AO_SourceDepthMipmap.SampleLevel(sampler_AO_SourceDepthMipmap, r9.zw, r8.w).xyzw;
							r5.w = _ZBufferParams.z * r9.x + _ZBufferParams.w;
							r9.z = 1.0 / r5.w;
							r9.xy = r9.zz * r11.zw;
							r10.xyz = -r2.zwx + r10.xyz;
							r9.xyz = -r2.zwx + r9.xyz;
							r11.x = dot(r10.xyz, r10.xyz);
							r11.y = dot(r9.xyz, r9.xyz);
							r8.zw = r11.xy + (float2)0.0001;
							r8.zw = rsqrt(r8.zw);
							r10.x = dot(r10.xyz, r3.xyz);
							r10.y = dot(r9.xyz, r3.xyz);
							r9.xy = r8.zw * r10.xy;
							r9.zw = r1.zz * r11.xy;
							r9.zw = min(r9.zw, (float2)1.0);
							r8.zw = -r10.xy * r8.zw + r8.xy;
							r8.zw = r9.zw * r8.zw + r9.xy;
							r9.xy = asfloat((uint2)((r8.xy) < (r8.zw)) * 0xffffffffu);
							r8.xy = -r8.zw + r8.xy;
							r8.xy = r1.ww * r8.xy + r8.zw;
							r8.xy = (asuint(r9.xy) != 0u) ? r8.zw : r8.xy;
							r9.xy = r5.zz * r4.zw;
							r9.zw = -r9.xy;
							r10.xyzw = r9.xyzw + v1.xyxy;
							r4.zw = r9.xy * _AO_Source_TexelSize.zw;
							r4.z = max(r4.w, r4.z);
							r4.z = log2(r4.z);
							r4.z = r4.z * 0.7 + -2.0;
							r4.z = max(r4.z, 0);
							r9.xyzw = _AO_SourceDepthMipmap.SampleLevel(sampler_AO_SourceDepthMipmap, r10.xy, r4.z).xyzw;
							r4.w = _ZBufferParams.z * r9.x + _ZBufferParams.w;
							r9.z = 1.0 / r4.w;
							r11.xyzw = r10.xyzw * _AO_UVToView.xyxy + _AO_UVToView.zwzw;
							r9.xy = r9.zz * r11.xy;
							r10.xyzw = _AO_SourceDepthMipmap.SampleLevel(sampler_AO_SourceDepthMipmap, r10.zw, r4.z).xyzw;
							r4.z = _ZBufferParams.z * r10.x + _ZBufferParams.w;
							r10.z = 1.0 / r4.z;
							r10.xy = r10.zz * r11.zw;
							r9.xyz = -r2.zwx + r9.xyz;
							r10.xyz = -r2.zwx + r10.xyz;
							r11.x = dot(r9.xyz, r9.xyz);
							r11.y = dot(r10.xyz, r10.xyz);
							r4.zw = r11.xy + (float2)0.0001;
							r4.zw = rsqrt(r4.zw);
							r9.x = dot(r9.xyz, r3.xyz);
							r9.y = dot(r10.xyz, r3.xyz);
							r8.zw = r4.zw * r9.xy;
							r9.zw = r1.zz * r11.xy;
							r9.zw = min(r9.zw, (float2)1.0);
							r4.zw = -r9.xy * r4.zw + r8.xy;
							r4.zw = r9.zw * r4.zw + r8.zw;
							r8.zw = asfloat((uint2)((r8.xy) < (r4.zw)) * 0xffffffffu);
							r8.xy = -r4.zw + r8.xy;
							r8.xy = r1.ww * r8.xy + r4.zw;
							r4.zw = (asuint(r8.zw) != 0u) ? r4.zw : r8.xy;
							r6.xzw = r3.zxy * r6.xyz + -r7.xyz;
							r5.w = dot(r6.xzw, r6.xzw);
							r5.w = rsqrt(r5.w);
							r6.xzw = r5.www * r6.xzw;
							r7.xyz = r3.zxy * r6.zwx;
							r7.xyz = r3.yzx * r6.wxz + -r7.xyz;
							r5.w = dot(r0.xyw, r6.xzw);
							r6.xzw = -r6.xzw * r5.www + r0.xyw;
							r5.w = dot(r6.xzw, r6.xzw);
							r5.w = sqrt(r5.w);
							r5.w = r5.w + 0.0001;
							r7.w = dot(r6.xzw, r3.xyz);
							r7.w = r7.w / r5.w;
							r7.w = max(r7.w, -1.0);
							r7.w = min(r7.w, 1.0);
							r6.x = dot(r6.xzw, r7.xyz);
							r6.z = asfloat((uint)((0) < (r6.x)) * 0xffffffffu);
							r6.x = asfloat((uint)((r6.x) < (0)) * 0xffffffffu);
							r6.x = asfloat(asint(r6.z) + -asint(r6.x));
							r6.x = (float)asint(r6.x);
							r6.z = -abs(r7.w) + 1.0;
							r6.z = sqrt(r6.z);
							r6.w = abs(r7.w) * -0.0187293 + 0.074261;
							r6.w = r6.w * abs(r7.w) + -0.2121144;
							r6.w = r6.w * abs(r7.w) + 1.5707288;
							r7.x = r6.z * r6.w;
							r7.x = r7.x * -2.0 + 3.1415927;
							r7.y = asfloat((uint)((r7.w) < (-r7.w)) * 0xffffffffu);
							r7.x = asfloat(asuint(r7.y) & asuint(r7.x));
							r6.z = r6.w * r6.z + r7.x;
							r6.w = r6.z * r6.x;
							r4.zw = max(r4.zw, (float2)-1.0);
							r4.zw = min(r4.zw, (float2)1.0);
							r7.xy = -abs(r4.zw) + (float2)1.0;
							r7.xy = sqrt(r7.xy);
							r8.xy = abs(r4.zw) * (float2)-0.0187293 + (float2)0.074261;
							r8.xy = r8.xy * abs(r4.zw) + (float2)-0.2121144;
							r8.xy = r8.xy * abs(r4.zw) + (float2)1.5707288;
							r8.zw = r7.xy * r8.xy;
							r8.zw = r8.zw * (float2)-2.0 + (float2)3.1415927;
							r4.zw = asfloat((uint2)((r4.zw) < (-r4.zw)) * 0xffffffffu);
							r4.zw = asfloat(asuint(r4.zw) & asuint(r8.zw));
							r4.zw = r8.xy * r7.xy + r4.zw;
							r4.z = -r6.x * r6.z + -r4.z;
							r4.z = max(r4.z, -1.5707964);
							r7.x = r6.x * r6.z + r4.z;
							r4.z = -r6.x * r6.z + r4.w;
							r4.z = min(r4.z, 1.5707964);
							r7.y = r6.x * r6.z + r4.z;
							r4.z = sin(r6.w);
							r7.xy = r7.xy + r7.xy;
							r6.xz = -r6.xx * r6.zz + r7.xy;
							r6.xz = cos(r6.xz);
							r6.xz = r7.ww + -r6.xz;
							r4.zw = r7.xy * r4.zz + r6.xz;
							r3.w = r3.w * r3.w + r5.w;
							r3.w = r3.w * 0.25;
							r4.z = r4.w + r4.z;
							r4.z = r4.z + _AO_Bias.x;
							r0.z = r3.w * r4.z + r0.z;
							r1.y = asfloat(asint(r1.y) + 1);
						}
						r2.y = saturate(r0.z * 0.33333334);
					}
					else
					{
						r2.xy = float2(65504.0, 1.0);
					}
					o0.xy = r2.yx;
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

			Texture2D _CameraDepthTexture; SamplerState sampler_CameraDepthTexture;
			Texture2D _AO_SourceDepthMipmap; SamplerState sampler_AO_SourceDepthMipmap;
			float4 _AO_Target_TexelSize;
			float2 _AO_FadeParams;
			float4 _AO_Levels;
			float _AO_Radius;
			float _AO_ThicknessDecay;
			float4 _AO_FadeValues;
			float4 _AO_UVToView;
			float _AO_HalfProjScale;
			float _AO_TemporalDirections;
			float _AO_TemporalOffsets;
			float4 _AO_Source_TexelSize;
			float _AO_Bias;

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
					float4 r0 = 0;
					o0.xy = v0.xy * (float2)2.0 + (float2)-1.0;
					o0.zw = float2(0, 1.0);
					r0.xy = v0.xy * (float2)2.0 + (float2)-1.0;
					r0.y = r0.y * _ProjectionParams.x;
					r0.xz = r0.xy * (float2)0.5;
					o1.xy = r0.xz + (float2)0.5;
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
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0, r7 = 0, r8 = 0, r9 = 0, r10 = 0, r11 = 0, r12 = 0;
					r0.xyzw = -_AO_Target_TexelSize.xyxy * (float4)0.25 + v1.xyxy;
					r1.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r0.zw, 0).xyzw;
					r1.y = _ZBufferParams.z * r1.x + _ZBufferParams.w;
					r2.x = 1.0 / r1.y;
					r1.y = r2.x + -_AO_FadeParams.x;
					r1.y = max(r1.y, 0);
					r1.y = saturate(r1.y * _AO_FadeParams.y);
					r3.x = _AO_Levels.w;
					r3.y = _AO_Radius.x;
					r3.z = _AO_ThicknessDecay.x;
					r4.xyz = -r3.xyz + _AO_FadeValues.xyw;
					r1.yzw = r1.yyy * r4.xyz + r3.xyz;
					r1.x = asfloat((uint)((1e-06) >= (r1.x)) * 0xffffffffu);
					r1.y = asfloat((uint)((r1.y) < (0.0001)) * 0xffffffffu);
					r1.x = asfloat(asuint(r1.y) | asuint(r1.x));
					if (asuint(r1.x) == 0u)
					{
						r1.xy = r0.zw * _AO_UVToView.xy + _AO_UVToView.zw;
						r2.zw = r2.xx * r1.xy;
						r3.xyzw = _AO_Target_TexelSize.xyxy * float4(1.0, 0, -1.0, 0) + r0.zwzw;
						r4.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r3.xy, 0).xyzw;
						r1.x = _ZBufferParams.z * r4.x + _ZBufferParams.w;
						r4.x = 1.0 / r1.x;
						r5.xyzw = r3.xyzw * _AO_UVToView.xyxy + _AO_UVToView.zwzw;
						r4.yz = r4.xx * r5.xy;
						r3.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r3.zw, 0).xyzw;
						r1.x = _ZBufferParams.z * r3.x + _ZBufferParams.w;
						r3.x = 1.0 / r1.x;
						r3.yz = r3.xx * r5.zw;
						r0.xyzw = _AO_Target_TexelSize.xyxy * float4(0, 1.0, 0, -1.0) + r0.xyzw;
						r5.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r0.xy, 0).xyzw;
						r1.x = _ZBufferParams.z * r5.x + _ZBufferParams.w;
						r5.y = 1.0 / r1.x;
						r6.xyzw = r0.xyzw * _AO_UVToView.xyxy + _AO_UVToView.zwzw;
						r5.xz = r5.yy * r6.yx;
						r0.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r0.zw, 0).xyzw;
						r0.x = _ZBufferParams.z * r0.x + _ZBufferParams.w;
						r0.y = 1.0 / r0.x;
						r0.xz = r0.yy * r6.wz;
						r4.xyz = -r2.xzw + r4.xyz;
						r3.xyz = r2.xzw + -r3.xyz;
						r5.xyz = -r2.wxz + r5.xyz;
						r0.xyz = -r0.xyz + r2.wxz;
						r0.w = dot(r4.xyz, r4.xyz);
						r1.x = dot(r3.xyz, r3.xyz);
						r0.w = asfloat((uint)((r0.w) < (r1.x)) * 0xffffffffu);
						r3.xyz = (asuint(r0.www) != 0u) ? r4.xyz : r3.xyz;
						r0.w = dot(r5.xyz, r5.xyz);
						r1.x = dot(r0.xyz, r0.xyz);
						r0.w = asfloat((uint)((r0.w) < (r1.x)) * 0xffffffffu);
						r0.xyz = (asuint(r0.www) != 0u) ? r5.xyz : r0.xyz;
						r4.xyz = r0.xyz * r3.xyz;
						r0.xyz = r3.zxy * r0.yzx + -r4.xyz;
						r0.w = dot(r0.xyz, r0.xyz);
						r0.w = rsqrt(r0.w);
						r0.xyz = r0.www * r0.xyz;
						r0.w = dot(-r2.xzw, -r2.xzw);
						r0.w = rsqrt(r0.w);
						r3.xyz = r0.www * -r2.zwx;
						r0.w = dot(r3.xy, r3.xy);
						r1.x = r1.z * _AO_HalfProjScale.x;
						r1.x = r1.x / r2.x;
						r1.x = min(r1.x, 512.0);
						r1.x = max(r1.x, 5.0);
						r1.y = r1.z * r1.z;
						r1.y = 2.0 / r1.y;
						r1.x = r1.x * 0.16666667;
						r4.xy = v1.xy * _AO_Target_TexelSize.zw;
						r4.zw = asfloat((int2)(r4.xy));
						r1.z = asfloat(-asint(r4.z) + asint(r4.w));
						r1.z = asfloat(asuint(r1.z) & 0x00000003u);
						r1.z = (float)asint(r1.z);
						r4.xy = trunc(r4.xy);
						r3.w = dot(r4.xy, float2(0.06711056, 0.00583715));
						r3.w = frac(r3.w);
						r3.w = r3.w * 52.982918;
						r3.w = frac(r3.w);
						r3.w = r3.w + _AO_TemporalDirections.x;
						r1.z = r1.z * 0.25 + _AO_TemporalOffsets.x;
						r1.z = frac(r1.z);
						r3.w = r3.w * 0.7853982;
						r4.x = r1.z * r1.x;
						r4.x = max(r4.x, 1.0);
						r5.xyzw = r1.zzzz + float4(1.0, 2.0, 3.0, 4.0);
						r5.xyzw = r1.xxxx * r5.xyzw;
						r5.xyzw = max(r5.xyzw, float4(2.0, 3.0, 4.0, 5.0));
						r6.y = 0;
						r1.xz = (float2)0;
						while (true)
						{
							r4.y = asfloat((uint)((asint(r1.z)) >= (4)) * 0xffffffffu);
							if (asuint(r4.y) != 0u) break;
							r4.y = (float)asint(r1.z);
							r4.y = r4.y * 0.7853982 + r3.w;
							float4 sc94 = 0; sc94.x = sin(r4.y);
							r7.x = cos(r4.y);
							r6.x = sc94.x;
							r6.z = r7.x;
							r4.yzw = r3.yzx * r6.yzx;
							r7.xyz = r3.zxy * r6.xyz;
							r7.xyz = r3.yzx * r6.yzx + -r7.xyz;
							r6.w = dot(-r0.xyz, r7.xyz);
							r6.w = r0.w * r6.w;
							r7.xyzw = r6.zxzx * _AO_Target_TexelSize.xyxy;
							r8.xy = r4.xx * r7.zw;
							r8.zw = -r8.xy;
							r8.xyzw = r8.xyzw + v1.xyxy;
							r9.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r8.xy, 0).xyzw;
							r9.x = _ZBufferParams.z * r9.x + _ZBufferParams.w;
							r9.z = 1.0 / r9.x;
							r10.xyzw = r8.xyzw * _AO_UVToView.xyxy + _AO_UVToView.zwzw;
							r9.xy = r9.zz * r10.xy;
							r8.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r8.zw, 0).xyzw;
							r8.x = _ZBufferParams.z * r8.x + _ZBufferParams.w;
							r8.z = 1.0 / r8.x;
							r8.xy = r8.zz * r10.zw;
							r9.xyz = -r2.zwx + r9.xyz;
							r8.xyz = -r2.zwx + r8.xyz;
							r10.x = dot(r9.xyz, r9.xyz);
							r10.y = dot(r8.xyz, r8.xyz);
							r10.zw = r10.xy + (float2)0.0001;
							r10.zw = rsqrt(r10.zw);
							r9.x = dot(r9.xyz, r3.xyz);
							r9.y = dot(r8.xyz, r3.xyz);
							r8.xy = r10.zw * r9.xy;
							r8.zw = r1.yy * r10.xy;
							r8.zw = min(r8.zw, (float2)1.0);
							r9.xy = -r9.xy * r10.zw + (float2)-1.0;
							r8.xy = r8.zw * r9.xy + r8.xy;
							r8.zw = asfloat((uint2)(((float2)-1.0) < (r8.xy)) * 0xffffffffu);
							r9.xy = -r8.xy + (float2)-1.0;
							r9.xy = r1.ww * r9.xy + r8.xy;
							r8.xy = (asuint(r8.zw) != 0u) ? r8.xy : r9.xy;
							r9.xyzw = r5.xxyy * r7.zwzw;
							r10.xyzw = r9.xyxy * float4(1.0, 1.0, -1.0, -1.0) + v1.xyxy;
							r11.xyzw = r9.xyzw * _AO_Source_TexelSize.zwzw;
							r8.zw = max(r11.yw, r11.xz);
							r8.zw = log2(r8.zw);
							r8.zw = r8.zw * (float2)0.7 + (float2)-2.0;
							r8.zw = max(r8.zw, (float2)0);
							r11.xyzw = _AO_SourceDepthMipmap.SampleLevel(sampler_AO_SourceDepthMipmap, r10.xy, r8.z).xyzw;
							r9.x = _ZBufferParams.z * r11.x + _ZBufferParams.w;
							r11.z = 1.0 / r9.x;
							r12.xyzw = r10.xyzw * _AO_UVToView.xyxy + _AO_UVToView.zwzw;
							r11.xy = r11.zz * r12.xy;
							r10.xyzw = _AO_SourceDepthMipmap.SampleLevel(sampler_AO_SourceDepthMipmap, r10.zw, r8.z).xyzw;
							r8.z = _ZBufferParams.z * r10.x + _ZBufferParams.w;
							r10.z = 1.0 / r8.z;
							r10.xy = r10.zz * r12.zw;
							r11.xyz = -r2.zwx + r11.xyz;
							r10.xyz = -r2.zwx + r10.xyz;
							r9.x = dot(r11.xyz, r11.xyz);
							r9.y = dot(r10.xyz, r10.xyz);
							r12.xy = r9.xy + (float2)0.0001;
							r12.xy = rsqrt(r12.xy);
							r11.x = dot(r11.xyz, r3.xyz);
							r11.y = dot(r10.xyz, r3.xyz);
							r10.xy = r12.xy * r11.xy;
							r9.xy = r1.yy * r9.xy;
							r9.xy = min(r9.xy, (float2)1.0);
							r10.zw = -r11.xy * r12.xy + r8.xy;
							r9.xy = r9.xy * r10.zw + r10.xy;
							r10.xy = asfloat((uint2)((r8.xy) < (r9.xy)) * 0xffffffffu);
							r8.xy = r8.xy + -r9.xy;
							r8.xy = r1.ww * r8.xy + r9.xy;
							r8.xy = (asuint(r10.xy) != 0u) ? r9.xy : r8.xy;
							r9.xyzw = r9.zwzw * float4(1.0, 1.0, -1.0, -1.0) + v1.xyxy;
							r10.xyzw = _AO_SourceDepthMipmap.SampleLevel(sampler_AO_SourceDepthMipmap, r9.xy, r8.w).xyzw;
							r8.z = _ZBufferParams.z * r10.x + _ZBufferParams.w;
							r10.z = 1.0 / r8.z;
							r11.xyzw = r9.xyzw * _AO_UVToView.xyxy + _AO_UVToView.zwzw;
							r10.xy = r10.zz * r11.xy;
							r9.xyzw = _AO_SourceDepthMipmap.SampleLevel(sampler_AO_SourceDepthMipmap, r9.zw, r8.w).xyzw;
							r8.z = _ZBufferParams.z * r9.x + _ZBufferParams.w;
							r9.z = 1.0 / r8.z;
							r9.xy = r9.zz * r11.zw;
							r10.xyz = -r2.zwx + r10.xyz;
							r9.xyz = -r2.zwx + r9.xyz;
							r11.x = dot(r10.xyz, r10.xyz);
							r11.y = dot(r9.xyz, r9.xyz);
							r8.zw = r11.xy + (float2)0.0001;
							r8.zw = rsqrt(r8.zw);
							r10.x = dot(r10.xyz, r3.xyz);
							r10.y = dot(r9.xyz, r3.xyz);
							r9.xy = r8.zw * r10.xy;
							r9.zw = r1.yy * r11.xy;
							r9.zw = min(r9.zw, (float2)1.0);
							r8.zw = -r10.xy * r8.zw + r8.xy;
							r8.zw = r9.zw * r8.zw + r9.xy;
							r9.xy = asfloat((uint2)((r8.xy) < (r8.zw)) * 0xffffffffu);
							r8.xy = -r8.zw + r8.xy;
							r8.xy = r1.ww * r8.xy + r8.zw;
							r8.xy = (asuint(r9.xy) != 0u) ? r8.zw : r8.xy;
							r7.xyzw = r5.zzww * r7.xyzw;
							r9.xyzw = r7.xyxy * float4(1.0, 1.0, -1.0, -1.0) + v1.xyxy;
							r10.xyzw = r7.xyzw * _AO_Source_TexelSize.zwzw;
							r7.xy = max(r10.yw, r10.xz);
							r7.xy = log2(r7.xy);
							r7.xy = r7.xy * (float2)0.7 + (float2)-2.0;
							r7.xy = max(r7.xy, (float2)0);
							r10.xyzw = _AO_SourceDepthMipmap.SampleLevel(sampler_AO_SourceDepthMipmap, r9.xy, r7.x).xyzw;
							r8.z = _ZBufferParams.z * r10.x + _ZBufferParams.w;
							r10.z = 1.0 / r8.z;
							r11.xyzw = r9.xyzw * _AO_UVToView.xyxy + _AO_UVToView.zwzw;
							r10.xy = r10.zz * r11.xy;
							r9.xyzw = _AO_SourceDepthMipmap.SampleLevel(sampler_AO_SourceDepthMipmap, r9.zw, r7.x).xyzw;
							r7.x = _ZBufferParams.z * r9.x + _ZBufferParams.w;
							r9.z = 1.0 / r7.x;
							r9.xy = r9.zz * r11.zw;
							r10.xyz = -r2.zwx + r10.xyz;
							r9.xyz = -r2.zwx + r9.xyz;
							r11.x = dot(r10.xyz, r10.xyz);
							r11.y = dot(r9.xyz, r9.xyz);
							r8.zw = r11.xy + (float2)0.0001;
							r8.zw = rsqrt(r8.zw);
							r10.x = dot(r10.xyz, r3.xyz);
							r10.y = dot(r9.xyz, r3.xyz);
							r9.xy = r8.zw * r10.xy;
							r9.zw = r1.yy * r11.xy;
							r9.zw = min(r9.zw, (float2)1.0);
							r8.zw = -r10.xy * r8.zw + r8.xy;
							r8.zw = r9.zw * r8.zw + r9.xy;
							r9.xy = asfloat((uint2)((r8.xy) < (r8.zw)) * 0xffffffffu);
							r8.xy = -r8.zw + r8.xy;
							r8.xy = r1.ww * r8.xy + r8.zw;
							r8.xy = (asuint(r9.xy) != 0u) ? r8.zw : r8.xy;
							r9.xyzw = r7.zwzw * float4(1.0, 1.0, -1.0, -1.0) + v1.xyxy;
							r10.xyzw = _AO_SourceDepthMipmap.SampleLevel(sampler_AO_SourceDepthMipmap, r9.xy, r7.y).xyzw;
							r7.x = _ZBufferParams.z * r10.x + _ZBufferParams.w;
							r10.z = 1.0 / r7.x;
							r11.xyzw = r9.xyzw * _AO_UVToView.xyxy + _AO_UVToView.zwzw;
							r10.xy = r10.zz * r11.xy;
							r7.xyzw = _AO_SourceDepthMipmap.SampleLevel(sampler_AO_SourceDepthMipmap, r9.zw, r7.y).xyzw;
							r7.x = _ZBufferParams.z * r7.x + _ZBufferParams.w;
							r7.z = 1.0 / r7.x;
							r7.xy = r7.zz * r11.zw;
							r9.xyz = -r2.zwx + r10.xyz;
							r7.xyz = -r2.zwx + r7.xyz;
							r10.x = dot(r9.xyz, r9.xyz);
							r10.y = dot(r7.xyz, r7.xyz);
							r8.zw = r10.xy + (float2)0.0001;
							r8.zw = rsqrt(r8.zw);
							r9.x = dot(r9.xyz, r3.xyz);
							r9.y = dot(r7.xyz, r3.xyz);
							r7.xy = r8.zw * r9.xy;
							r7.zw = r1.yy * r10.xy;
							r7.zw = min(r7.zw, (float2)1.0);
							r8.zw = -r9.xy * r8.zw + r8.xy;
							r7.xy = r7.zw * r8.zw + r7.xy;
							r7.zw = asfloat((uint2)((r8.xy) < (r7.xy)) * 0xffffffffu);
							r8.xy = -r7.xy + r8.xy;
							r8.xy = r1.ww * r8.xy + r7.xy;
							r7.xy = (asuint(r7.zw) != 0u) ? r7.xy : r8.xy;
							r4.yzw = r3.zxy * r6.xyz + -r4.yzw;
							r6.x = dot(r4.yzw, r4.yzw);
							r6.x = rsqrt(r6.x);
							r4.yzw = r4.yzw * r6.xxx;
							r8.xyz = r3.zxy * r4.zwy;
							r8.xyz = r3.yzx * r4.wyz + -r8.xyz;
							r6.x = dot(-r0.xyz, r4.yzw);
							r4.yzw = -r4.yzw * r6.xxx + -r0.xyz;
							r6.x = dot(r4.yzw, r4.yzw);
							r6.x = sqrt(r6.x);
							r6.x = r6.x + 0.0001;
							r6.z = dot(r4.yzw, r3.xyz);
							r6.z = r6.z / r6.x;
							r6.z = max(r6.z, -1.0);
							r6.z = min(r6.z, 1.0);
							r4.y = dot(r4.yzw, r8.xyz);
							r4.z = asfloat((uint)((0) < (r4.y)) * 0xffffffffu);
							r4.y = asfloat((uint)((r4.y) < (0)) * 0xffffffffu);
							r4.y = asfloat(asint(r4.z) + -asint(r4.y));
							r4.y = (float)asint(r4.y);
							r4.z = -abs(r6.z) + 1.0;
							r4.z = sqrt(r4.z);
							r4.w = abs(r6.z) * -0.0187293 + 0.074261;
							r4.w = r4.w * abs(r6.z) + -0.2121144;
							r4.w = r4.w * abs(r6.z) + 1.5707288;
							r7.z = r4.z * r4.w;
							r7.z = r7.z * -2.0 + 3.1415927;
							r7.w = asfloat((uint)((r6.z) < (-r6.z)) * 0xffffffffu);
							r7.z = asfloat(asuint(r7.w) & asuint(r7.z));
							r4.z = r4.w * r4.z + r7.z;
							r4.w = r4.z * r4.y;
							r7.xy = max(r7.xy, (float2)-1.0);
							r7.xy = min(r7.xy, (float2)1.0);
							r7.zw = -abs(r7.xy) + (float2)1.0;
							r7.zw = sqrt(r7.zw);
							r8.xy = abs(r7.xy) * (float2)-0.0187293 + (float2)0.074261;
							r8.xy = r8.xy * abs(r7.xy) + (float2)-0.2121144;
							r8.xy = r8.xy * abs(r7.xy) + (float2)1.5707288;
							r8.zw = r7.zw * r8.xy;
							r8.zw = r8.zw * (float2)-2.0 + (float2)3.1415927;
							r7.xy = asfloat((uint2)((r7.xy) < (-r7.xy)) * 0xffffffffu);
							r7.xy = asfloat(asuint(r7.xy) & asuint(r8.zw));
							r7.xy = r8.xy * r7.zw + r7.xy;
							r7.x = -r4.y * r4.z + -r7.x;
							r7.x = max(r7.x, -1.5707964);
							r8.x = r4.y * r4.z + r7.x;
							r7.x = -r4.y * r4.z + r7.y;
							r7.x = min(r7.x, 1.5707964);
							r8.y = r4.y * r4.z + r7.x;
							r4.w = sin(r4.w);
							r7.xy = r8.xy + r8.xy;
							r4.yz = -r4.yy * r4.zz + r7.xy;
							r4.yz = cos(r4.yz);
							r4.yz = r6.zz + -r4.yz;
							r4.yz = r7.xy * r4.ww + r4.yz;
							r4.w = r6.w * r6.w + r6.x;
							r4.w = r4.w * 0.25;
							r4.y = r4.z + r4.y;
							r4.y = r4.y + _AO_Bias.x;
							r1.x = r4.w * r4.y + r1.x;
							r1.z = asfloat(asint(r1.z) + 1);
						}
						r2.y = saturate(r1.x * 0.25);
					}
					else
					{
						r2.xy = float2(65504.0, 1.0);
					}
					o0.xy = r2.yx;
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

			Texture2D _CameraDepthTexture; SamplerState sampler_CameraDepthTexture;
			Texture2D _CameraDepthNormalsTexture; SamplerState sampler_CameraDepthNormalsTexture;
			Texture2D _AO_SourceDepthMipmap; SamplerState sampler_AO_SourceDepthMipmap;
			float4 _AO_Target_TexelSize;
			float2 _AO_FadeParams;
			float4 _AO_Levels;
			float _AO_Radius;
			float _AO_ThicknessDecay;
			float4 _AO_FadeValues;
			float4 _AO_UVToView;
			float _AO_HalfProjScale;
			float _AO_TemporalDirections;
			float _AO_TemporalOffsets;
			float4 _AO_Source_TexelSize;
			float _AO_Bias;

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
					float4 r0 = 0;
					o0.xy = v0.xy * (float2)2.0 + (float2)-1.0;
					o0.zw = float2(0, 1.0);
					r0.xy = v0.xy * (float2)2.0 + (float2)-1.0;
					r0.y = r0.y * _ProjectionParams.x;
					r0.xz = r0.xy * (float2)0.5;
					o1.xy = r0.xz + (float2)0.5;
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
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0, r7 = 0, r8 = 0, r9 = 0, r10 = 0, r11 = 0, r12 = 0;
					r0.xy = -_AO_Target_TexelSize.xy * (float2)0.25 + v1.xy;
					r1.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r0.xy, 0).xyzw;
					r0.z = _ZBufferParams.z * r1.x + _ZBufferParams.w;
					r2.x = 1.0 / r0.z;
					r0.z = r2.x + -_AO_FadeParams.x;
					r0.z = max(r0.z, 0);
					r0.z = saturate(r0.z * _AO_FadeParams.y);
					r3.x = _AO_Levels.w;
					r3.y = _AO_Radius.x;
					r3.z = _AO_ThicknessDecay.x;
					r1.yzw = -r3.xyz + _AO_FadeValues.xyw;
					r1.yzw = r0.zzz * r1.yzw + r3.xyz;
					r0.z = asfloat((uint)((1e-06) >= (r1.x)) * 0xffffffffu);
					r0.w = asfloat((uint)((r1.y) < (0.0001)) * 0xffffffffu);
					r0.z = asfloat(asuint(r0.w) | asuint(r0.z));
					if (asuint(r0.z) == 0u)
					{
						r0.zw = r0.xy * _AO_UVToView.xy + _AO_UVToView.zw;
						r2.zw = r2.xx * r0.zw;
						r0.xyzw = _CameraDepthNormalsTexture.Sample(sampler_CameraDepthNormalsTexture, r0.xy).xyzw;
						r0.xyz = r0.xyz * float3(3.5554, 3.5554, 0) + float3(-1.7777, -1.7777, 1.0);
						r0.z = dot(r0.xyz, r0.xyz);
						r0.z = 2.0 / r0.z;
						r3.xy = r0.xy * r0.zz;
						r0.x = r0.z + -1.0;
						r3.z = -r0.x;
						r0.x = dot(-r2.xzw, -r2.xzw);
						r0.x = rsqrt(r0.x);
						r0.xyz = r0.xxx * -r2.zwx;
						r0.w = dot(r0.xy, r0.xy);
						r1.x = r1.z * _AO_HalfProjScale.x;
						r1.x = r1.x / r2.x;
						r1.x = min(r1.x, 512.0);
						r1.x = max(r1.x, 5.0);
						r1.y = r1.z * r1.z;
						r1.y = 2.0 / r1.y;
						r1.x = r1.x * 0.16666667;
						r4.xy = v1.xy * _AO_Target_TexelSize.zw;
						r4.zw = asfloat((int2)(r4.xy));
						r1.z = asfloat(-asint(r4.z) + asint(r4.w));
						r1.z = asfloat(asuint(r1.z) & 0x00000003u);
						r1.z = (float)asint(r1.z);
						r4.xy = trunc(r4.xy);
						r3.w = dot(r4.xy, float2(0.06711056, 0.00583715));
						r3.w = frac(r3.w);
						r3.w = r3.w * 52.982918;
						r3.w = frac(r3.w);
						r3.w = r3.w + _AO_TemporalDirections.x;
						r1.z = r1.z * 0.25 + _AO_TemporalOffsets.x;
						r1.z = frac(r1.z);
						r3.w = r3.w * 0.7853982;
						r4.x = r1.z * r1.x;
						r4.x = max(r4.x, 1.0);
						r5.xyzw = r1.zzzz + float4(1.0, 2.0, 3.0, 4.0);
						r5.xyzw = r1.xxxx * r5.xyzw;
						r5.xyzw = max(r5.xyzw, float4(2.0, 3.0, 4.0, 5.0));
						r6.y = 0;
						r1.xz = (float2)0;
						while (true)
						{
							r4.y = asfloat((uint)((asint(r1.z)) >= (4)) * 0xffffffffu);
							if (asuint(r4.y) != 0u) break;
							r4.y = (float)asint(r1.z);
							r4.y = r4.y * 0.7853982 + r3.w;
							float4 sc64 = 0; sc64.x = sin(r4.y);
							r7.x = cos(r4.y);
							r6.x = sc64.x;
							r6.z = r7.x;
							r4.yzw = r0.yzx * r6.yzx;
							r7.xyz = r0.zxy * r6.xyz;
							r7.xyz = r0.yzx * r6.yzx + -r7.xyz;
							r6.w = dot(r3.xyz, r7.xyz);
							r6.w = r0.w * r6.w;
							r7.xyzw = r6.zxzx * _AO_Target_TexelSize.xyxy;
							r8.xy = r4.xx * r7.zw;
							r8.zw = -r8.xy;
							r8.xyzw = r8.xyzw + v1.xyxy;
							r9.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r8.xy, 0).xyzw;
							r9.x = _ZBufferParams.z * r9.x + _ZBufferParams.w;
							r9.z = 1.0 / r9.x;
							r10.xyzw = r8.xyzw * _AO_UVToView.xyxy + _AO_UVToView.zwzw;
							r9.xy = r9.zz * r10.xy;
							r8.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r8.zw, 0).xyzw;
							r8.x = _ZBufferParams.z * r8.x + _ZBufferParams.w;
							r8.z = 1.0 / r8.x;
							r8.xy = r8.zz * r10.zw;
							r9.xyz = -r2.zwx + r9.xyz;
							r8.xyz = -r2.zwx + r8.xyz;
							r10.x = dot(r9.xyz, r9.xyz);
							r10.y = dot(r8.xyz, r8.xyz);
							r10.zw = r10.xy + (float2)0.0001;
							r10.zw = rsqrt(r10.zw);
							r9.x = dot(r9.xyz, r0.xyz);
							r9.y = dot(r8.xyz, r0.xyz);
							r8.xy = r10.zw * r9.xy;
							r8.zw = r1.yy * r10.xy;
							r8.zw = min(r8.zw, (float2)1.0);
							r9.xy = -r9.xy * r10.zw + (float2)-1.0;
							r8.xy = r8.zw * r9.xy + r8.xy;
							r8.zw = asfloat((uint2)(((float2)-1.0) < (r8.xy)) * 0xffffffffu);
							r9.xy = -r8.xy + (float2)-1.0;
							r9.xy = r1.ww * r9.xy + r8.xy;
							r8.xy = (asuint(r8.zw) != 0u) ? r8.xy : r9.xy;
							r9.xyzw = r5.xxyy * r7.zwzw;
							r10.xyzw = r9.xyxy * float4(1.0, 1.0, -1.0, -1.0) + v1.xyxy;
							r11.xyzw = r9.xyzw * _AO_Source_TexelSize.zwzw;
							r8.zw = max(r11.yw, r11.xz);
							r8.zw = log2(r8.zw);
							r8.zw = r8.zw * (float2)0.7 + (float2)-2.0;
							r8.zw = max(r8.zw, (float2)0);
							r11.xyzw = _AO_SourceDepthMipmap.SampleLevel(sampler_AO_SourceDepthMipmap, r10.xy, r8.z).xyzw;
							r9.x = _ZBufferParams.z * r11.x + _ZBufferParams.w;
							r11.z = 1.0 / r9.x;
							r12.xyzw = r10.xyzw * _AO_UVToView.xyxy + _AO_UVToView.zwzw;
							r11.xy = r11.zz * r12.xy;
							r10.xyzw = _AO_SourceDepthMipmap.SampleLevel(sampler_AO_SourceDepthMipmap, r10.zw, r8.z).xyzw;
							r8.z = _ZBufferParams.z * r10.x + _ZBufferParams.w;
							r10.z = 1.0 / r8.z;
							r10.xy = r10.zz * r12.zw;
							r11.xyz = -r2.zwx + r11.xyz;
							r10.xyz = -r2.zwx + r10.xyz;
							r9.x = dot(r11.xyz, r11.xyz);
							r9.y = dot(r10.xyz, r10.xyz);
							r12.xy = r9.xy + (float2)0.0001;
							r12.xy = rsqrt(r12.xy);
							r11.x = dot(r11.xyz, r0.xyz);
							r11.y = dot(r10.xyz, r0.xyz);
							r10.xy = r12.xy * r11.xy;
							r9.xy = r1.yy * r9.xy;
							r9.xy = min(r9.xy, (float2)1.0);
							r10.zw = -r11.xy * r12.xy + r8.xy;
							r9.xy = r9.xy * r10.zw + r10.xy;
							r10.xy = asfloat((uint2)((r8.xy) < (r9.xy)) * 0xffffffffu);
							r8.xy = r8.xy + -r9.xy;
							r8.xy = r1.ww * r8.xy + r9.xy;
							r8.xy = (asuint(r10.xy) != 0u) ? r9.xy : r8.xy;
							r9.xyzw = r9.zwzw * float4(1.0, 1.0, -1.0, -1.0) + v1.xyxy;
							r10.xyzw = _AO_SourceDepthMipmap.SampleLevel(sampler_AO_SourceDepthMipmap, r9.xy, r8.w).xyzw;
							r8.z = _ZBufferParams.z * r10.x + _ZBufferParams.w;
							r10.z = 1.0 / r8.z;
							r11.xyzw = r9.xyzw * _AO_UVToView.xyxy + _AO_UVToView.zwzw;
							r10.xy = r10.zz * r11.xy;
							r9.xyzw = _AO_SourceDepthMipmap.SampleLevel(sampler_AO_SourceDepthMipmap, r9.zw, r8.w).xyzw;
							r8.z = _ZBufferParams.z * r9.x + _ZBufferParams.w;
							r9.z = 1.0 / r8.z;
							r9.xy = r9.zz * r11.zw;
							r10.xyz = -r2.zwx + r10.xyz;
							r9.xyz = -r2.zwx + r9.xyz;
							r11.x = dot(r10.xyz, r10.xyz);
							r11.y = dot(r9.xyz, r9.xyz);
							r8.zw = r11.xy + (float2)0.0001;
							r8.zw = rsqrt(r8.zw);
							r10.x = dot(r10.xyz, r0.xyz);
							r10.y = dot(r9.xyz, r0.xyz);
							r9.xy = r8.zw * r10.xy;
							r9.zw = r1.yy * r11.xy;
							r9.zw = min(r9.zw, (float2)1.0);
							r8.zw = -r10.xy * r8.zw + r8.xy;
							r8.zw = r9.zw * r8.zw + r9.xy;
							r9.xy = asfloat((uint2)((r8.xy) < (r8.zw)) * 0xffffffffu);
							r8.xy = -r8.zw + r8.xy;
							r8.xy = r1.ww * r8.xy + r8.zw;
							r8.xy = (asuint(r9.xy) != 0u) ? r8.zw : r8.xy;
							r7.xyzw = r5.zzww * r7.xyzw;
							r9.xyzw = r7.xyxy * float4(1.0, 1.0, -1.0, -1.0) + v1.xyxy;
							r10.xyzw = r7.xyzw * _AO_Source_TexelSize.zwzw;
							r7.xy = max(r10.yw, r10.xz);
							r7.xy = log2(r7.xy);
							r7.xy = r7.xy * (float2)0.7 + (float2)-2.0;
							r7.xy = max(r7.xy, (float2)0);
							r10.xyzw = _AO_SourceDepthMipmap.SampleLevel(sampler_AO_SourceDepthMipmap, r9.xy, r7.x).xyzw;
							r8.z = _ZBufferParams.z * r10.x + _ZBufferParams.w;
							r10.z = 1.0 / r8.z;
							r11.xyzw = r9.xyzw * _AO_UVToView.xyxy + _AO_UVToView.zwzw;
							r10.xy = r10.zz * r11.xy;
							r9.xyzw = _AO_SourceDepthMipmap.SampleLevel(sampler_AO_SourceDepthMipmap, r9.zw, r7.x).xyzw;
							r7.x = _ZBufferParams.z * r9.x + _ZBufferParams.w;
							r9.z = 1.0 / r7.x;
							r9.xy = r9.zz * r11.zw;
							r10.xyz = -r2.zwx + r10.xyz;
							r9.xyz = -r2.zwx + r9.xyz;
							r11.x = dot(r10.xyz, r10.xyz);
							r11.y = dot(r9.xyz, r9.xyz);
							r8.zw = r11.xy + (float2)0.0001;
							r8.zw = rsqrt(r8.zw);
							r10.x = dot(r10.xyz, r0.xyz);
							r10.y = dot(r9.xyz, r0.xyz);
							r9.xy = r8.zw * r10.xy;
							r9.zw = r1.yy * r11.xy;
							r9.zw = min(r9.zw, (float2)1.0);
							r8.zw = -r10.xy * r8.zw + r8.xy;
							r8.zw = r9.zw * r8.zw + r9.xy;
							r9.xy = asfloat((uint2)((r8.xy) < (r8.zw)) * 0xffffffffu);
							r8.xy = -r8.zw + r8.xy;
							r8.xy = r1.ww * r8.xy + r8.zw;
							r8.xy = (asuint(r9.xy) != 0u) ? r8.zw : r8.xy;
							r9.xyzw = r7.zwzw * float4(1.0, 1.0, -1.0, -1.0) + v1.xyxy;
							r10.xyzw = _AO_SourceDepthMipmap.SampleLevel(sampler_AO_SourceDepthMipmap, r9.xy, r7.y).xyzw;
							r7.x = _ZBufferParams.z * r10.x + _ZBufferParams.w;
							r10.z = 1.0 / r7.x;
							r11.xyzw = r9.xyzw * _AO_UVToView.xyxy + _AO_UVToView.zwzw;
							r10.xy = r10.zz * r11.xy;
							r7.xyzw = _AO_SourceDepthMipmap.SampleLevel(sampler_AO_SourceDepthMipmap, r9.zw, r7.y).xyzw;
							r7.x = _ZBufferParams.z * r7.x + _ZBufferParams.w;
							r7.z = 1.0 / r7.x;
							r7.xy = r7.zz * r11.zw;
							r9.xyz = -r2.zwx + r10.xyz;
							r7.xyz = -r2.zwx + r7.xyz;
							r10.x = dot(r9.xyz, r9.xyz);
							r10.y = dot(r7.xyz, r7.xyz);
							r8.zw = r10.xy + (float2)0.0001;
							r8.zw = rsqrt(r8.zw);
							r9.x = dot(r9.xyz, r0.xyz);
							r9.y = dot(r7.xyz, r0.xyz);
							r7.xy = r8.zw * r9.xy;
							r7.zw = r1.yy * r10.xy;
							r7.zw = min(r7.zw, (float2)1.0);
							r8.zw = -r9.xy * r8.zw + r8.xy;
							r7.xy = r7.zw * r8.zw + r7.xy;
							r7.zw = asfloat((uint2)((r8.xy) < (r7.xy)) * 0xffffffffu);
							r8.xy = -r7.xy + r8.xy;
							r8.xy = r1.ww * r8.xy + r7.xy;
							r7.xy = (asuint(r7.zw) != 0u) ? r7.xy : r8.xy;
							r4.yzw = r0.zxy * r6.xyz + -r4.yzw;
							r6.x = dot(r4.yzw, r4.yzw);
							r6.x = rsqrt(r6.x);
							r4.yzw = r4.yzw * r6.xxx;
							r8.xyz = r0.zxy * r4.zwy;
							r8.xyz = r0.yzx * r4.wyz + -r8.xyz;
							r6.x = dot(r3.xyz, r4.yzw);
							r4.yzw = -r4.yzw * r6.xxx + r3.xyz;
							r6.x = dot(r4.yzw, r4.yzw);
							r6.x = sqrt(r6.x);
							r6.x = r6.x + 0.0001;
							r6.z = dot(r4.yzw, r0.xyz);
							r6.z = r6.z / r6.x;
							r6.z = max(r6.z, -1.0);
							r6.z = min(r6.z, 1.0);
							r4.y = dot(r4.yzw, r8.xyz);
							r4.z = asfloat((uint)((0) < (r4.y)) * 0xffffffffu);
							r4.y = asfloat((uint)((r4.y) < (0)) * 0xffffffffu);
							r4.y = asfloat(asint(r4.z) + -asint(r4.y));
							r4.y = (float)asint(r4.y);
							r4.z = -abs(r6.z) + 1.0;
							r4.z = sqrt(r4.z);
							r4.w = abs(r6.z) * -0.0187293 + 0.074261;
							r4.w = r4.w * abs(r6.z) + -0.2121144;
							r4.w = r4.w * abs(r6.z) + 1.5707288;
							r7.z = r4.z * r4.w;
							r7.z = r7.z * -2.0 + 3.1415927;
							r7.w = asfloat((uint)((r6.z) < (-r6.z)) * 0xffffffffu);
							r7.z = asfloat(asuint(r7.w) & asuint(r7.z));
							r4.z = r4.w * r4.z + r7.z;
							r4.w = r4.z * r4.y;
							r7.xy = max(r7.xy, (float2)-1.0);
							r7.xy = min(r7.xy, (float2)1.0);
							r7.zw = -abs(r7.xy) + (float2)1.0;
							r7.zw = sqrt(r7.zw);
							r8.xy = abs(r7.xy) * (float2)-0.0187293 + (float2)0.074261;
							r8.xy = r8.xy * abs(r7.xy) + (float2)-0.2121144;
							r8.xy = r8.xy * abs(r7.xy) + (float2)1.5707288;
							r8.zw = r7.zw * r8.xy;
							r8.zw = r8.zw * (float2)-2.0 + (float2)3.1415927;
							r7.xy = asfloat((uint2)((r7.xy) < (-r7.xy)) * 0xffffffffu);
							r7.xy = asfloat(asuint(r7.xy) & asuint(r8.zw));
							r7.xy = r8.xy * r7.zw + r7.xy;
							r7.x = -r4.y * r4.z + -r7.x;
							r7.x = max(r7.x, -1.5707964);
							r8.x = r4.y * r4.z + r7.x;
							r7.x = -r4.y * r4.z + r7.y;
							r7.x = min(r7.x, 1.5707964);
							r8.y = r4.y * r4.z + r7.x;
							r4.w = sin(r4.w);
							r7.xy = r8.xy + r8.xy;
							r4.yz = -r4.yy * r4.zz + r7.xy;
							r4.yz = cos(r4.yz);
							r4.yz = r6.zz + -r4.yz;
							r4.yz = r7.xy * r4.ww + r4.yz;
							r4.w = r6.w * r6.w + r6.x;
							r4.w = r4.w * 0.25;
							r4.y = r4.z + r4.y;
							r4.y = r4.y + _AO_Bias.x;
							r1.x = r4.w * r4.y + r1.x;
							r1.z = asfloat(asint(r1.z) + 1);
						}
						r2.y = saturate(r1.x * 0.25);
					}
					else
					{
						r2.xy = float2(65504.0, 1.0);
					}
					o0.xy = r2.yx;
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

			Texture2D _CameraDepthTexture; SamplerState sampler_CameraDepthTexture;
			Texture2D _AO_GBufferNormals; SamplerState sampler_AO_GBufferNormals;
			Texture2D _AO_SourceDepthMipmap; SamplerState sampler_AO_SourceDepthMipmap;
			float4 _AO_Target_TexelSize;
			float2 _AO_FadeParams;
			float4 _AO_Levels;
			float _AO_Radius;
			float _AO_ThicknessDecay;
			float4 _AO_FadeValues;
			float4 _AO_UVToView;
			float4x4 _AO_CameraViewLeft;
			float _AO_HalfProjScale;
			float _AO_TemporalDirections;
			float _AO_TemporalOffsets;
			float4 _AO_Source_TexelSize;
			float _AO_Bias;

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
					float4 r0 = 0;
					o0.xy = v0.xy * (float2)2.0 + (float2)-1.0;
					o0.zw = float2(0, 1.0);
					r0.xy = v0.xy * (float2)2.0 + (float2)-1.0;
					r0.y = r0.y * _ProjectionParams.x;
					r0.xz = r0.xy * (float2)0.5;
					o1.xy = r0.xz + (float2)0.5;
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
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0, r7 = 0, r8 = 0, r9 = 0, r10 = 0, r11 = 0, r12 = 0;
					r0.xy = -_AO_Target_TexelSize.xy * (float2)0.25 + v1.xy;
					r1.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r0.xy, 0).xyzw;
					r0.z = _ZBufferParams.z * r1.x + _ZBufferParams.w;
					r2.x = 1.0 / r0.z;
					r0.z = r2.x + -_AO_FadeParams.x;
					r0.z = max(r0.z, 0);
					r0.z = saturate(r0.z * _AO_FadeParams.y);
					r3.x = _AO_Levels.w;
					r3.y = _AO_Radius.x;
					r3.z = _AO_ThicknessDecay.x;
					r1.yzw = -r3.xyz + _AO_FadeValues.xyw;
					r1.yzw = r0.zzz * r1.yzw + r3.xyz;
					r0.z = asfloat((uint)((1e-06) >= (r1.x)) * 0xffffffffu);
					r0.w = asfloat((uint)((r1.y) < (0.0001)) * 0xffffffffu);
					r0.z = asfloat(asuint(r0.w) | asuint(r0.z));
					if (asuint(r0.z) == 0u)
					{
						r0.zw = r0.xy * _AO_UVToView.xy + _AO_UVToView.zw;
						r2.zw = r2.xx * r0.zw;
						r0.xyzw = _AO_GBufferNormals.Sample(sampler_AO_GBufferNormals, r0.xy).xyzw;
						r0.xyz = r0.xyz * (float3)2.0 + (float3)-1.0;
						r3.xyz = r0.yyy * transpose(_AO_CameraViewLeft)[1].xyz;
						r0.xyw = transpose(_AO_CameraViewLeft)[0].xyz * r0.xxx + r3.xyz;
						r0.xyz = transpose(_AO_CameraViewLeft)[2].xyz * r0.zzz + r0.xyw;
						r0.w = dot(r0.xyz, r0.xyz);
						r0.w = rsqrt(r0.w);
						r0.xyz = r0.www * r0.xyz;
						r1.x = dot(-r2.xzw, -r2.xzw);
						r1.x = rsqrt(r1.x);
						r3.xyz = r1.xxx * -r2.zwx;
						r1.x = dot(r3.xy, r3.xy);
						r1.y = r1.z * _AO_HalfProjScale.x;
						r1.y = r1.y / r2.x;
						r1.y = min(r1.y, 512.0);
						r1.y = max(r1.y, 5.0);
						r1.z = r1.z * r1.z;
						r1.z = 2.0 / r1.z;
						r1.y = r1.y * 0.16666667;
						r4.xy = v1.xy * _AO_Target_TexelSize.zw;
						r4.zw = asfloat((int2)(r4.xy));
						r3.w = asfloat(-asint(r4.z) + asint(r4.w));
						r3.w = asfloat(asuint(r3.w) & 0x00000003u);
						r3.w = (float)asint(r3.w);
						r4.xy = trunc(r4.xy);
						r4.x = dot(r4.xy, float2(0.06711056, 0.00583715));
						r4.x = frac(r4.x);
						r4.x = r4.x * 52.982918;
						r4.x = frac(r4.x);
						r4.x = r4.x + _AO_TemporalDirections.x;
						r3.w = r3.w * 0.25 + _AO_TemporalOffsets.x;
						r3.w = frac(r3.w);
						r4.x = r4.x * 0.7853982;
						r4.y = r1.y * r3.w;
						r4.y = max(r4.y, 1.0);
						r5.xyzw = r3.wwww + float4(1.0, 2.0, 3.0, 4.0);
						r5.xyzw = r1.yyyy * r5.xyzw;
						r5.xyzw = max(r5.xyzw, float4(2.0, 3.0, 4.0, 5.0));
						r6.y = 0;
						r0.w = -r0.z;
						r0.z = 0;
						r1.y = 0;
						while (true)
						{
							r3.w = asfloat((uint)((asint(r1.y)) >= (4)) * 0xffffffffu);
							if (asuint(r3.w) != 0u) break;
							r3.w = (float)asint(r1.y);
							r3.w = r3.w * 0.7853982 + r4.x;
							float4 sc67 = 0; sc67.x = sin(r3.w);
							r7.x = cos(r3.w);
							r6.x = sc67.x;
							r6.z = r7.x;
							r7.xyz = r3.yzx * r6.yzx;
							r8.xyz = r3.zxy * r6.xyz;
							r8.xyz = r3.yzx * r6.yzx + -r8.xyz;
							r3.w = dot(r0.xyw, r8.xyz);
							r3.w = r1.x * r3.w;
							r8.xyzw = r6.zxzx * _AO_Target_TexelSize.xyxy;
							r9.xy = r4.yy * r8.zw;
							r9.zw = -r9.xy;
							r9.xyzw = r9.xyzw + v1.xyxy;
							r10.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r9.xy, 0).xyzw;
							r4.z = _ZBufferParams.z * r10.x + _ZBufferParams.w;
							r10.z = 1.0 / r4.z;
							r11.xyzw = r9.xyzw * _AO_UVToView.xyxy + _AO_UVToView.zwzw;
							r10.xy = r10.zz * r11.xy;
							r9.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r9.zw, 0).xyzw;
							r4.z = _ZBufferParams.z * r9.x + _ZBufferParams.w;
							r9.z = 1.0 / r4.z;
							r9.xy = r9.zz * r11.zw;
							r10.xyz = -r2.zwx + r10.xyz;
							r9.xyz = -r2.zwx + r9.xyz;
							r11.x = dot(r10.xyz, r10.xyz);
							r11.y = dot(r9.xyz, r9.xyz);
							r4.zw = r11.xy + (float2)0.0001;
							r4.zw = rsqrt(r4.zw);
							r10.x = dot(r10.xyz, r3.xyz);
							r10.y = dot(r9.xyz, r3.xyz);
							r9.xy = r4.zw * r10.xy;
							r9.zw = r1.zz * r11.xy;
							r9.zw = min(r9.zw, (float2)1.0);
							r4.zw = -r10.xy * r4.zw + (float2)-1.0;
							r4.zw = r9.zw * r4.zw + r9.xy;
							r9.xy = asfloat((uint2)(((float2)-1.0) < (r4.zw)) * 0xffffffffu);
							r9.zw = -r4.zw + (float2)-1.0;
							r9.zw = r1.ww * r9.zw + r4.zw;
							r4.zw = (asuint(r9.xy) != 0u) ? r4.zw : r9.zw;
							r9.xyzw = r5.xxyy * r8.zwzw;
							r10.xyzw = r9.xyxy * float4(1.0, 1.0, -1.0, -1.0) + v1.xyxy;
							r11.xyzw = r9.xyzw * _AO_Source_TexelSize.zwzw;
							r9.xy = max(r11.yw, r11.xz);
							r9.xy = log2(r9.xy);
							r9.xy = r9.xy * (float2)0.7 + (float2)-2.0;
							r9.xy = max(r9.xy, (float2)0);
							r11.xyzw = _AO_SourceDepthMipmap.SampleLevel(sampler_AO_SourceDepthMipmap, r10.xy, r9.x).xyzw;
							r6.w = _ZBufferParams.z * r11.x + _ZBufferParams.w;
							r11.z = 1.0 / r6.w;
							r12.xyzw = r10.xyzw * _AO_UVToView.xyxy + _AO_UVToView.zwzw;
							r11.xy = r11.zz * r12.xy;
							r10.xyzw = _AO_SourceDepthMipmap.SampleLevel(sampler_AO_SourceDepthMipmap, r10.zw, r9.x).xyzw;
							r6.w = _ZBufferParams.z * r10.x + _ZBufferParams.w;
							r10.z = 1.0 / r6.w;
							r10.xy = r10.zz * r12.zw;
							r11.xyz = -r2.zwx + r11.xyz;
							r10.xyz = -r2.zwx + r10.xyz;
							r12.x = dot(r11.xyz, r11.xyz);
							r12.y = dot(r10.xyz, r10.xyz);
							r12.zw = r12.xy + (float2)0.0001;
							r12.zw = rsqrt(r12.zw);
							r11.x = dot(r11.xyz, r3.xyz);
							r11.y = dot(r10.xyz, r3.xyz);
							r10.xy = r12.zw * r11.xy;
							r10.zw = r1.zz * r12.xy;
							r10.zw = min(r10.zw, (float2)1.0);
							r11.xy = -r11.xy * r12.zw + r4.zw;
							r10.xy = r10.zw * r11.xy + r10.xy;
							r10.zw = asfloat((uint2)((r4.zw) < (r10.xy)) * 0xffffffffu);
							r4.zw = r4.zw + -r10.xy;
							r4.zw = r1.ww * r4.zw + r10.xy;
							r4.zw = (asuint(r10.zw) != 0u) ? r10.xy : r4.zw;
							r10.xyzw = r9.zwzw * float4(1.0, 1.0, -1.0, -1.0) + v1.xyxy;
							r11.xyzw = _AO_SourceDepthMipmap.SampleLevel(sampler_AO_SourceDepthMipmap, r10.xy, r9.y).xyzw;
							r6.w = _ZBufferParams.z * r11.x + _ZBufferParams.w;
							r11.z = 1.0 / r6.w;
							r12.xyzw = r10.xyzw * _AO_UVToView.xyxy + _AO_UVToView.zwzw;
							r11.xy = r11.zz * r12.xy;
							r9.xyzw = _AO_SourceDepthMipmap.SampleLevel(sampler_AO_SourceDepthMipmap, r10.zw, r9.y).xyzw;
							r6.w = _ZBufferParams.z * r9.x + _ZBufferParams.w;
							r9.z = 1.0 / r6.w;
							r9.xy = r9.zz * r12.zw;
							r10.xyz = -r2.zwx + r11.xyz;
							r9.xyz = -r2.zwx + r9.xyz;
							r11.x = dot(r10.xyz, r10.xyz);
							r11.y = dot(r9.xyz, r9.xyz);
							r11.zw = r11.xy + (float2)0.0001;
							r11.zw = rsqrt(r11.zw);
							r10.x = dot(r10.xyz, r3.xyz);
							r10.y = dot(r9.xyz, r3.xyz);
							r9.xy = r11.zw * r10.xy;
							r9.zw = r1.zz * r11.xy;
							r9.zw = min(r9.zw, (float2)1.0);
							r10.xy = -r10.xy * r11.zw + r4.zw;
							r9.xy = r9.zw * r10.xy + r9.xy;
							r9.zw = asfloat((uint2)((r4.zw) < (r9.xy)) * 0xffffffffu);
							r4.zw = r4.zw + -r9.xy;
							r4.zw = r1.ww * r4.zw + r9.xy;
							r4.zw = (asuint(r9.zw) != 0u) ? r9.xy : r4.zw;
							r8.xyzw = r5.zzww * r8.xyzw;
							r9.xyzw = r8.xyxy * float4(1.0, 1.0, -1.0, -1.0) + v1.xyxy;
							r10.xyzw = r8.xyzw * _AO_Source_TexelSize.zwzw;
							r8.xy = max(r10.yw, r10.xz);
							r8.xy = log2(r8.xy);
							r8.xy = r8.xy * (float2)0.7 + (float2)-2.0;
							r8.xy = max(r8.xy, (float2)0);
							r10.xyzw = _AO_SourceDepthMipmap.SampleLevel(sampler_AO_SourceDepthMipmap, r9.xy, r8.x).xyzw;
							r6.w = _ZBufferParams.z * r10.x + _ZBufferParams.w;
							r10.z = 1.0 / r6.w;
							r11.xyzw = r9.xyzw * _AO_UVToView.xyxy + _AO_UVToView.zwzw;
							r10.xy = r10.zz * r11.xy;
							r9.xyzw = _AO_SourceDepthMipmap.SampleLevel(sampler_AO_SourceDepthMipmap, r9.zw, r8.x).xyzw;
							r6.w = _ZBufferParams.z * r9.x + _ZBufferParams.w;
							r9.z = 1.0 / r6.w;
							r9.xy = r9.zz * r11.zw;
							r10.xyz = -r2.zwx + r10.xyz;
							r9.xyz = -r2.zwx + r9.xyz;
							r11.x = dot(r10.xyz, r10.xyz);
							r11.y = dot(r9.xyz, r9.xyz);
							r11.zw = r11.xy + (float2)0.0001;
							r11.zw = rsqrt(r11.zw);
							r10.x = dot(r10.xyz, r3.xyz);
							r10.y = dot(r9.xyz, r3.xyz);
							r9.xy = r11.zw * r10.xy;
							r9.zw = r1.zz * r11.xy;
							r9.zw = min(r9.zw, (float2)1.0);
							r10.xy = -r10.xy * r11.zw + r4.zw;
							r9.xy = r9.zw * r10.xy + r9.xy;
							r9.zw = asfloat((uint2)((r4.zw) < (r9.xy)) * 0xffffffffu);
							r4.zw = r4.zw + -r9.xy;
							r4.zw = r1.ww * r4.zw + r9.xy;
							r4.zw = (asuint(r9.zw) != 0u) ? r9.xy : r4.zw;
							r9.xyzw = r8.zwzw * float4(1.0, 1.0, -1.0, -1.0) + v1.xyxy;
							r10.xyzw = _AO_SourceDepthMipmap.SampleLevel(sampler_AO_SourceDepthMipmap, r9.xy, r8.y).xyzw;
							r6.w = _ZBufferParams.z * r10.x + _ZBufferParams.w;
							r10.z = 1.0 / r6.w;
							r11.xyzw = r9.xyzw * _AO_UVToView.xyxy + _AO_UVToView.zwzw;
							r10.xy = r10.zz * r11.xy;
							r8.xyzw = _AO_SourceDepthMipmap.SampleLevel(sampler_AO_SourceDepthMipmap, r9.zw, r8.y).xyzw;
							r6.w = _ZBufferParams.z * r8.x + _ZBufferParams.w;
							r8.z = 1.0 / r6.w;
							r8.xy = r8.zz * r11.zw;
							r9.xyz = -r2.zwx + r10.xyz;
							r8.xyz = -r2.zwx + r8.xyz;
							r10.x = dot(r9.xyz, r9.xyz);
							r10.y = dot(r8.xyz, r8.xyz);
							r10.zw = r10.xy + (float2)0.0001;
							r10.zw = rsqrt(r10.zw);
							r9.x = dot(r9.xyz, r3.xyz);
							r9.y = dot(r8.xyz, r3.xyz);
							r8.xy = r10.zw * r9.xy;
							r8.zw = r1.zz * r10.xy;
							r8.zw = min(r8.zw, (float2)1.0);
							r9.xy = -r9.xy * r10.zw + r4.zw;
							r8.xy = r8.zw * r9.xy + r8.xy;
							r8.zw = asfloat((uint2)((r4.zw) < (r8.xy)) * 0xffffffffu);
							r4.zw = r4.zw + -r8.xy;
							r4.zw = r1.ww * r4.zw + r8.xy;
							r4.zw = (asuint(r8.zw) != 0u) ? r8.xy : r4.zw;
							r6.xzw = r3.zxy * r6.xyz + -r7.xyz;
							r7.x = dot(r6.xzw, r6.xzw);
							r7.x = rsqrt(r7.x);
							r6.xzw = r6.xzw * r7.xxx;
							r7.xyz = r3.zxy * r6.zwx;
							r7.xyz = r3.yzx * r6.wxz + -r7.xyz;
							r7.w = dot(r0.xyw, r6.xzw);
							r6.xzw = -r6.xzw * r7.www + r0.xyw;
							r7.w = dot(r6.xzw, r6.xzw);
							r7.w = sqrt(r7.w);
							r7.w = r7.w + 0.0001;
							r8.x = dot(r6.xzw, r3.xyz);
							r8.x = r8.x / r7.w;
							r8.x = max(r8.x, -1.0);
							r8.x = min(r8.x, 1.0);
							r6.x = dot(r6.xzw, r7.xyz);
							r6.z = asfloat((uint)((0) < (r6.x)) * 0xffffffffu);
							r6.x = asfloat((uint)((r6.x) < (0)) * 0xffffffffu);
							r6.x = asfloat(asint(r6.z) + -asint(r6.x));
							r6.x = (float)asint(r6.x);
							r6.z = -abs(r8.x) + 1.0;
							r6.z = sqrt(r6.z);
							r6.w = abs(r8.x) * -0.0187293 + 0.074261;
							r6.w = r6.w * abs(r8.x) + -0.2121144;
							r6.w = r6.w * abs(r8.x) + 1.5707288;
							r7.x = r6.z * r6.w;
							r7.x = r7.x * -2.0 + 3.1415927;
							r7.y = asfloat((uint)((r8.x) < (-r8.x)) * 0xffffffffu);
							r7.x = asfloat(asuint(r7.y) & asuint(r7.x));
							r6.z = r6.w * r6.z + r7.x;
							r6.w = r6.z * r6.x;
							r4.zw = max(r4.zw, (float2)-1.0);
							r4.zw = min(r4.zw, (float2)1.0);
							r7.xy = -abs(r4.zw) + (float2)1.0;
							r7.xy = sqrt(r7.xy);
							r8.yz = abs(r4.zw) * (float2)-0.0187293 + (float2)0.074261;
							r8.yz = r8.yz * abs(r4.zw) + (float2)-0.2121144;
							r8.yz = r8.yz * abs(r4.zw) + (float2)1.5707288;
							r9.xy = r7.xy * r8.yz;
							r9.xy = r9.xy * (float2)-2.0 + (float2)3.1415927;
							r4.zw = asfloat((uint2)((r4.zw) < (-r4.zw)) * 0xffffffffu);
							r4.zw = asfloat(asuint(r4.zw) & asuint(r9.xy));
							r4.zw = r8.yz * r7.xy + r4.zw;
							r4.z = -r6.x * r6.z + -r4.z;
							r4.z = max(r4.z, -1.5707964);
							r7.x = r6.x * r6.z + r4.z;
							r4.z = -r6.x * r6.z + r4.w;
							r4.z = min(r4.z, 1.5707964);
							r7.y = r6.x * r6.z + r4.z;
							r4.z = sin(r6.w);
							r7.xy = r7.xy + r7.xy;
							r6.xz = -r6.xx * r6.zz + r7.xy;
							r6.xz = cos(r6.xz);
							r6.xz = r8.xx + -r6.xz;
							r4.zw = r7.xy * r4.zz + r6.xz;
							r3.w = r3.w * r3.w + r7.w;
							r3.w = r3.w * 0.25;
							r4.z = r4.w + r4.z;
							r4.z = r4.z + _AO_Bias.x;
							r0.z = r3.w * r4.z + r0.z;
							r1.y = asfloat(asint(r1.y) + 1);
						}
						r2.y = saturate(r0.z * 0.25);
					}
					else
					{
						r2.xy = float2(65504.0, 1.0);
					}
					o0.xy = r2.yx;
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

			Texture2D _CameraDepthTexture; SamplerState sampler_CameraDepthTexture;
			Texture2D _AO_GBufferNormals; SamplerState sampler_AO_GBufferNormals;
			Texture2D _AO_SourceDepthMipmap; SamplerState sampler_AO_SourceDepthMipmap;
			float4 _AO_Target_TexelSize;
			float2 _AO_FadeParams;
			float4 _AO_Levels;
			float _AO_Radius;
			float _AO_ThicknessDecay;
			float4 _AO_FadeValues;
			float4 _AO_UVToView;
			float4x4 _AO_CameraViewLeft;
			float _AO_HalfProjScale;
			float _AO_TemporalDirections;
			float _AO_TemporalOffsets;
			float4 _AO_Source_TexelSize;
			float _AO_Bias;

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
					float4 r0 = 0;
					o0.xy = v0.xy * (float2)2.0 + (float2)-1.0;
					o0.zw = float2(0, 1.0);
					r0.xy = v0.xy * (float2)2.0 + (float2)-1.0;
					r0.y = r0.y * _ProjectionParams.x;
					r0.xz = r0.xy * (float2)0.5;
					o1.xy = r0.xz + (float2)0.5;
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
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0, r7 = 0, r8 = 0, r9 = 0, r10 = 0, r11 = 0, r12 = 0;
					r0.xy = -_AO_Target_TexelSize.xy * (float2)0.25 + v1.xy;
					r1.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r0.xy, 0).xyzw;
					r0.z = _ZBufferParams.z * r1.x + _ZBufferParams.w;
					r2.x = 1.0 / r0.z;
					r0.z = r2.x + -_AO_FadeParams.x;
					r0.z = max(r0.z, 0);
					r0.z = saturate(r0.z * _AO_FadeParams.y);
					r3.x = _AO_Levels.w;
					r3.y = _AO_Radius.x;
					r3.z = _AO_ThicknessDecay.x;
					r1.yzw = -r3.xyz + _AO_FadeValues.xyw;
					r1.yzw = r0.zzz * r1.yzw + r3.xyz;
					r0.z = asfloat((uint)((1e-06) >= (r1.x)) * 0xffffffffu);
					r0.w = asfloat((uint)((r1.y) < (0.0001)) * 0xffffffffu);
					r0.z = asfloat(asuint(r0.w) | asuint(r0.z));
					if (asuint(r0.z) == 0u)
					{
						r0.zw = r0.xy * _AO_UVToView.xy + _AO_UVToView.zw;
						r2.zw = r2.xx * r0.zw;
						r0.xyzw = _AO_GBufferNormals.Sample(sampler_AO_GBufferNormals, r0.xy).xyzw;
						r0.xyz = r0.xyz * (float3)2.0 + (float3)-1.0;
						r0.w = asfloat((uint)((r0.w) < (1.0)) * 0xffffffffu);
						r3.xyz = -abs(r0.xyx) + (float3)1.0;
						r4.z = -abs(r0.y) + r3.x;
						r1.x = asfloat((uint)((r4.z) >= (0)) * 0xffffffffu);
						r3.xw = asfloat((uint2)(((float2)0) < (r0.xy)) * 0xffffffffu);
						r5.xy = asfloat((uint2)((r0.xy) < ((float2)0)) * 0xffffffffu);
						r3.xw = asfloat(-asint(r3.xw) + asint(r5.xy));
						r3.xw = (float2)asint(r3.xw);
						r3.xy = r3.xw * r3.yz;
						r4.xy = (asuint(r1.xx) != 0u) ? r0.xy : r3.xy;
						r0.xyz = (asuint(r0.www) != 0u) ? r4.xyz : r0.xyz;
						r3.xyz = r0.yyy * transpose(_AO_CameraViewLeft)[1].xyz;
						r0.xyw = transpose(_AO_CameraViewLeft)[0].xyz * r0.xxx + r3.xyz;
						r0.xyz = transpose(_AO_CameraViewLeft)[2].xyz * r0.zzz + r0.xyw;
						r0.w = dot(r0.xyz, r0.xyz);
						r0.w = rsqrt(r0.w);
						r0.xyz = r0.www * r0.xyz;
						r1.x = dot(-r2.xzw, -r2.xzw);
						r1.x = rsqrt(r1.x);
						r3.xyz = r1.xxx * -r2.zwx;
						r1.x = dot(r3.xy, r3.xy);
						r1.y = r1.z * _AO_HalfProjScale.x;
						r1.y = r1.y / r2.x;
						r1.y = min(r1.y, 512.0);
						r1.y = max(r1.y, 5.0);
						r1.z = r1.z * r1.z;
						r1.z = 2.0 / r1.z;
						r1.y = r1.y * 0.16666667;
						r4.xy = v1.xy * _AO_Target_TexelSize.zw;
						r4.zw = asfloat((int2)(r4.xy));
						r3.w = asfloat(-asint(r4.z) + asint(r4.w));
						r3.w = asfloat(asuint(r3.w) & 0x00000003u);
						r3.w = (float)asint(r3.w);
						r4.xy = trunc(r4.xy);
						r4.x = dot(r4.xy, float2(0.06711056, 0.00583715));
						r4.x = frac(r4.x);
						r4.x = r4.x * 52.982918;
						r4.x = frac(r4.x);
						r4.x = r4.x + _AO_TemporalDirections.x;
						r3.w = r3.w * 0.25 + _AO_TemporalOffsets.x;
						r3.w = frac(r3.w);
						r4.x = r4.x * 0.7853982;
						r4.y = r1.y * r3.w;
						r4.y = max(r4.y, 1.0);
						r5.xyzw = r3.wwww + float4(1.0, 2.0, 3.0, 4.0);
						r5.xyzw = r1.yyyy * r5.xyzw;
						r5.xyzw = max(r5.xyzw, float4(2.0, 3.0, 4.0, 5.0));
						r6.y = 0;
						r0.w = -r0.z;
						r0.z = 0;
						r1.y = 0;
						while (true)
						{
							r3.w = asfloat((uint)((asint(r1.y)) >= (4)) * 0xffffffffu);
							if (asuint(r3.w) != 0u) break;
							r3.w = (float)asint(r1.y);
							r3.w = r3.w * 0.7853982 + r4.x;
							float4 sc78 = 0; sc78.x = sin(r3.w);
							r7.x = cos(r3.w);
							r6.x = sc78.x;
							r6.z = r7.x;
							r7.xyz = r3.yzx * r6.yzx;
							r8.xyz = r3.zxy * r6.xyz;
							r8.xyz = r3.yzx * r6.yzx + -r8.xyz;
							r3.w = dot(r0.xyw, r8.xyz);
							r3.w = r1.x * r3.w;
							r8.xyzw = r6.zxzx * _AO_Target_TexelSize.xyxy;
							r9.xy = r4.yy * r8.zw;
							r9.zw = -r9.xy;
							r9.xyzw = r9.xyzw + v1.xyxy;
							r10.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r9.xy, 0).xyzw;
							r4.z = _ZBufferParams.z * r10.x + _ZBufferParams.w;
							r10.z = 1.0 / r4.z;
							r11.xyzw = r9.xyzw * _AO_UVToView.xyxy + _AO_UVToView.zwzw;
							r10.xy = r10.zz * r11.xy;
							r9.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r9.zw, 0).xyzw;
							r4.z = _ZBufferParams.z * r9.x + _ZBufferParams.w;
							r9.z = 1.0 / r4.z;
							r9.xy = r9.zz * r11.zw;
							r10.xyz = -r2.zwx + r10.xyz;
							r9.xyz = -r2.zwx + r9.xyz;
							r11.x = dot(r10.xyz, r10.xyz);
							r11.y = dot(r9.xyz, r9.xyz);
							r4.zw = r11.xy + (float2)0.0001;
							r4.zw = rsqrt(r4.zw);
							r10.x = dot(r10.xyz, r3.xyz);
							r10.y = dot(r9.xyz, r3.xyz);
							r9.xy = r4.zw * r10.xy;
							r9.zw = r1.zz * r11.xy;
							r9.zw = min(r9.zw, (float2)1.0);
							r4.zw = -r10.xy * r4.zw + (float2)-1.0;
							r4.zw = r9.zw * r4.zw + r9.xy;
							r9.xy = asfloat((uint2)(((float2)-1.0) < (r4.zw)) * 0xffffffffu);
							r9.zw = -r4.zw + (float2)-1.0;
							r9.zw = r1.ww * r9.zw + r4.zw;
							r4.zw = (asuint(r9.xy) != 0u) ? r4.zw : r9.zw;
							r9.xyzw = r5.xxyy * r8.zwzw;
							r10.xyzw = r9.xyxy * float4(1.0, 1.0, -1.0, -1.0) + v1.xyxy;
							r11.xyzw = r9.xyzw * _AO_Source_TexelSize.zwzw;
							r9.xy = max(r11.yw, r11.xz);
							r9.xy = log2(r9.xy);
							r9.xy = r9.xy * (float2)0.7 + (float2)-2.0;
							r9.xy = max(r9.xy, (float2)0);
							r11.xyzw = _AO_SourceDepthMipmap.SampleLevel(sampler_AO_SourceDepthMipmap, r10.xy, r9.x).xyzw;
							r6.w = _ZBufferParams.z * r11.x + _ZBufferParams.w;
							r11.z = 1.0 / r6.w;
							r12.xyzw = r10.xyzw * _AO_UVToView.xyxy + _AO_UVToView.zwzw;
							r11.xy = r11.zz * r12.xy;
							r10.xyzw = _AO_SourceDepthMipmap.SampleLevel(sampler_AO_SourceDepthMipmap, r10.zw, r9.x).xyzw;
							r6.w = _ZBufferParams.z * r10.x + _ZBufferParams.w;
							r10.z = 1.0 / r6.w;
							r10.xy = r10.zz * r12.zw;
							r11.xyz = -r2.zwx + r11.xyz;
							r10.xyz = -r2.zwx + r10.xyz;
							r12.x = dot(r11.xyz, r11.xyz);
							r12.y = dot(r10.xyz, r10.xyz);
							r12.zw = r12.xy + (float2)0.0001;
							r12.zw = rsqrt(r12.zw);
							r11.x = dot(r11.xyz, r3.xyz);
							r11.y = dot(r10.xyz, r3.xyz);
							r10.xy = r12.zw * r11.xy;
							r10.zw = r1.zz * r12.xy;
							r10.zw = min(r10.zw, (float2)1.0);
							r11.xy = -r11.xy * r12.zw + r4.zw;
							r10.xy = r10.zw * r11.xy + r10.xy;
							r10.zw = asfloat((uint2)((r4.zw) < (r10.xy)) * 0xffffffffu);
							r4.zw = r4.zw + -r10.xy;
							r4.zw = r1.ww * r4.zw + r10.xy;
							r4.zw = (asuint(r10.zw) != 0u) ? r10.xy : r4.zw;
							r10.xyzw = r9.zwzw * float4(1.0, 1.0, -1.0, -1.0) + v1.xyxy;
							r11.xyzw = _AO_SourceDepthMipmap.SampleLevel(sampler_AO_SourceDepthMipmap, r10.xy, r9.y).xyzw;
							r6.w = _ZBufferParams.z * r11.x + _ZBufferParams.w;
							r11.z = 1.0 / r6.w;
							r12.xyzw = r10.xyzw * _AO_UVToView.xyxy + _AO_UVToView.zwzw;
							r11.xy = r11.zz * r12.xy;
							r9.xyzw = _AO_SourceDepthMipmap.SampleLevel(sampler_AO_SourceDepthMipmap, r10.zw, r9.y).xyzw;
							r6.w = _ZBufferParams.z * r9.x + _ZBufferParams.w;
							r9.z = 1.0 / r6.w;
							r9.xy = r9.zz * r12.zw;
							r10.xyz = -r2.zwx + r11.xyz;
							r9.xyz = -r2.zwx + r9.xyz;
							r11.x = dot(r10.xyz, r10.xyz);
							r11.y = dot(r9.xyz, r9.xyz);
							r11.zw = r11.xy + (float2)0.0001;
							r11.zw = rsqrt(r11.zw);
							r10.x = dot(r10.xyz, r3.xyz);
							r10.y = dot(r9.xyz, r3.xyz);
							r9.xy = r11.zw * r10.xy;
							r9.zw = r1.zz * r11.xy;
							r9.zw = min(r9.zw, (float2)1.0);
							r10.xy = -r10.xy * r11.zw + r4.zw;
							r9.xy = r9.zw * r10.xy + r9.xy;
							r9.zw = asfloat((uint2)((r4.zw) < (r9.xy)) * 0xffffffffu);
							r4.zw = r4.zw + -r9.xy;
							r4.zw = r1.ww * r4.zw + r9.xy;
							r4.zw = (asuint(r9.zw) != 0u) ? r9.xy : r4.zw;
							r8.xyzw = r5.zzww * r8.xyzw;
							r9.xyzw = r8.xyxy * float4(1.0, 1.0, -1.0, -1.0) + v1.xyxy;
							r10.xyzw = r8.xyzw * _AO_Source_TexelSize.zwzw;
							r8.xy = max(r10.yw, r10.xz);
							r8.xy = log2(r8.xy);
							r8.xy = r8.xy * (float2)0.7 + (float2)-2.0;
							r8.xy = max(r8.xy, (float2)0);
							r10.xyzw = _AO_SourceDepthMipmap.SampleLevel(sampler_AO_SourceDepthMipmap, r9.xy, r8.x).xyzw;
							r6.w = _ZBufferParams.z * r10.x + _ZBufferParams.w;
							r10.z = 1.0 / r6.w;
							r11.xyzw = r9.xyzw * _AO_UVToView.xyxy + _AO_UVToView.zwzw;
							r10.xy = r10.zz * r11.xy;
							r9.xyzw = _AO_SourceDepthMipmap.SampleLevel(sampler_AO_SourceDepthMipmap, r9.zw, r8.x).xyzw;
							r6.w = _ZBufferParams.z * r9.x + _ZBufferParams.w;
							r9.z = 1.0 / r6.w;
							r9.xy = r9.zz * r11.zw;
							r10.xyz = -r2.zwx + r10.xyz;
							r9.xyz = -r2.zwx + r9.xyz;
							r11.x = dot(r10.xyz, r10.xyz);
							r11.y = dot(r9.xyz, r9.xyz);
							r11.zw = r11.xy + (float2)0.0001;
							r11.zw = rsqrt(r11.zw);
							r10.x = dot(r10.xyz, r3.xyz);
							r10.y = dot(r9.xyz, r3.xyz);
							r9.xy = r11.zw * r10.xy;
							r9.zw = r1.zz * r11.xy;
							r9.zw = min(r9.zw, (float2)1.0);
							r10.xy = -r10.xy * r11.zw + r4.zw;
							r9.xy = r9.zw * r10.xy + r9.xy;
							r9.zw = asfloat((uint2)((r4.zw) < (r9.xy)) * 0xffffffffu);
							r4.zw = r4.zw + -r9.xy;
							r4.zw = r1.ww * r4.zw + r9.xy;
							r4.zw = (asuint(r9.zw) != 0u) ? r9.xy : r4.zw;
							r9.xyzw = r8.zwzw * float4(1.0, 1.0, -1.0, -1.0) + v1.xyxy;
							r10.xyzw = _AO_SourceDepthMipmap.SampleLevel(sampler_AO_SourceDepthMipmap, r9.xy, r8.y).xyzw;
							r6.w = _ZBufferParams.z * r10.x + _ZBufferParams.w;
							r10.z = 1.0 / r6.w;
							r11.xyzw = r9.xyzw * _AO_UVToView.xyxy + _AO_UVToView.zwzw;
							r10.xy = r10.zz * r11.xy;
							r8.xyzw = _AO_SourceDepthMipmap.SampleLevel(sampler_AO_SourceDepthMipmap, r9.zw, r8.y).xyzw;
							r6.w = _ZBufferParams.z * r8.x + _ZBufferParams.w;
							r8.z = 1.0 / r6.w;
							r8.xy = r8.zz * r11.zw;
							r9.xyz = -r2.zwx + r10.xyz;
							r8.xyz = -r2.zwx + r8.xyz;
							r10.x = dot(r9.xyz, r9.xyz);
							r10.y = dot(r8.xyz, r8.xyz);
							r10.zw = r10.xy + (float2)0.0001;
							r10.zw = rsqrt(r10.zw);
							r9.x = dot(r9.xyz, r3.xyz);
							r9.y = dot(r8.xyz, r3.xyz);
							r8.xy = r10.zw * r9.xy;
							r8.zw = r1.zz * r10.xy;
							r8.zw = min(r8.zw, (float2)1.0);
							r9.xy = -r9.xy * r10.zw + r4.zw;
							r8.xy = r8.zw * r9.xy + r8.xy;
							r8.zw = asfloat((uint2)((r4.zw) < (r8.xy)) * 0xffffffffu);
							r4.zw = r4.zw + -r8.xy;
							r4.zw = r1.ww * r4.zw + r8.xy;
							r4.zw = (asuint(r8.zw) != 0u) ? r8.xy : r4.zw;
							r6.xzw = r3.zxy * r6.xyz + -r7.xyz;
							r7.x = dot(r6.xzw, r6.xzw);
							r7.x = rsqrt(r7.x);
							r6.xzw = r6.xzw * r7.xxx;
							r7.xyz = r3.zxy * r6.zwx;
							r7.xyz = r3.yzx * r6.wxz + -r7.xyz;
							r7.w = dot(r0.xyw, r6.xzw);
							r6.xzw = -r6.xzw * r7.www + r0.xyw;
							r7.w = dot(r6.xzw, r6.xzw);
							r7.w = sqrt(r7.w);
							r7.w = r7.w + 0.0001;
							r8.x = dot(r6.xzw, r3.xyz);
							r8.x = r8.x / r7.w;
							r8.x = max(r8.x, -1.0);
							r8.x = min(r8.x, 1.0);
							r6.x = dot(r6.xzw, r7.xyz);
							r6.z = asfloat((uint)((0) < (r6.x)) * 0xffffffffu);
							r6.x = asfloat((uint)((r6.x) < (0)) * 0xffffffffu);
							r6.x = asfloat(asint(r6.z) + -asint(r6.x));
							r6.x = (float)asint(r6.x);
							r6.z = -abs(r8.x) + 1.0;
							r6.z = sqrt(r6.z);
							r6.w = abs(r8.x) * -0.0187293 + 0.074261;
							r6.w = r6.w * abs(r8.x) + -0.2121144;
							r6.w = r6.w * abs(r8.x) + 1.5707288;
							r7.x = r6.z * r6.w;
							r7.x = r7.x * -2.0 + 3.1415927;
							r7.y = asfloat((uint)((r8.x) < (-r8.x)) * 0xffffffffu);
							r7.x = asfloat(asuint(r7.y) & asuint(r7.x));
							r6.z = r6.w * r6.z + r7.x;
							r6.w = r6.z * r6.x;
							r4.zw = max(r4.zw, (float2)-1.0);
							r4.zw = min(r4.zw, (float2)1.0);
							r7.xy = -abs(r4.zw) + (float2)1.0;
							r7.xy = sqrt(r7.xy);
							r8.yz = abs(r4.zw) * (float2)-0.0187293 + (float2)0.074261;
							r8.yz = r8.yz * abs(r4.zw) + (float2)-0.2121144;
							r8.yz = r8.yz * abs(r4.zw) + (float2)1.5707288;
							r9.xy = r7.xy * r8.yz;
							r9.xy = r9.xy * (float2)-2.0 + (float2)3.1415927;
							r4.zw = asfloat((uint2)((r4.zw) < (-r4.zw)) * 0xffffffffu);
							r4.zw = asfloat(asuint(r4.zw) & asuint(r9.xy));
							r4.zw = r8.yz * r7.xy + r4.zw;
							r4.z = -r6.x * r6.z + -r4.z;
							r4.z = max(r4.z, -1.5707964);
							r7.x = r6.x * r6.z + r4.z;
							r4.z = -r6.x * r6.z + r4.w;
							r4.z = min(r4.z, 1.5707964);
							r7.y = r6.x * r6.z + r4.z;
							r4.z = sin(r6.w);
							r7.xy = r7.xy + r7.xy;
							r6.xz = -r6.xx * r6.zz + r7.xy;
							r6.xz = cos(r6.xz);
							r6.xz = r8.xx + -r6.xz;
							r4.zw = r7.xy * r4.zz + r6.xz;
							r3.w = r3.w * r3.w + r7.w;
							r3.w = r3.w * 0.25;
							r4.z = r4.w + r4.z;
							r4.z = r4.z + _AO_Bias.x;
							r0.z = r3.w * r4.z + r0.z;
							r1.y = asfloat(asint(r1.y) + 1);
						}
						r2.y = saturate(r0.z * 0.25);
					}
					else
					{
						r2.xy = float2(65504.0, 1.0);
					}
					o0.xy = r2.yx;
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

			Texture2D _CameraDepthTexture; SamplerState sampler_CameraDepthTexture;
			Texture2D _AO_CurrOcclusionDepth; SamplerState sampler_AO_CurrOcclusionDepth;
			float2 _AO_FadeParams;
			float4 _AO_FadeValues;
			float4 _AO_Levels;
			float4 _AO_CurrOcclusionDepth_TexelSize;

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
					float4 r0 = 0;
					o0.xy = v0.xy * (float2)2.0 + (float2)-1.0;
					o0.zw = float2(0, 1.0);
					r0.xy = v0.xy * (float2)2.0 + (float2)-1.0;
					r0.y = r0.y * _ProjectionParams.x;
					r0.xz = r0.xy * (float2)0.5;
					o1.xy = r0.xz + (float2)0.5;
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
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0, r7 = 0;
					r0.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, v1.xy, 0).xyzw;
					r0.y = _ZBufferParams.z * r0.x + _ZBufferParams.w;
					r1.y = 1.0 / r0.y;
					r0.y = r1.y + -_AO_FadeParams.x;
					r0.y = max(r0.y, 0);
					r0.y = saturate(r0.y * _AO_FadeParams.y);
					r0.z = _AO_FadeValues.x + -_AO_Levels.w;
					r0.y = r0.y * r0.z + _AO_Levels.w;
					r0.z = asfloat((uint)((1e-06) >= (r0.x)) * 0xffffffffu);
					r0.y = asfloat((uint)((r0.y) < (0.0001)) * 0xffffffffu);
					r0.y = asfloat(asuint(r0.y) | asuint(r0.z));
					if (asuint(r0.y) == 0u)
					{
						r0.yz = v1.xy * _AO_CurrOcclusionDepth_TexelSize.zw;
						r0.yz = floor(r0.yz);
						r1.zw = v1.xy * _AO_CurrOcclusionDepth_TexelSize.zw + -r0.yz;
						r2.xy = _AO_CurrOcclusionDepth_TexelSize.xy * (float2)0.5;
						r0.yz = r0.yz * _AO_CurrOcclusionDepth_TexelSize.xy + r2.xy;
						r0.w = asfloat((uint)((r1.w) < (0.5)) * 0xffffffffu);
						r2.y = (asuint(r0.w) != 0u) ? -1.0 : 1.0;
						r3.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, r0.yz).xyzw;
						r2.zw = _AO_CurrOcclusionDepth_TexelSize.xy * float2(-1.0, 0) + r0.yz;
						r4.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, r2.zw).xyzw;
						r2.zw = _AO_CurrOcclusionDepth_TexelSize.xy * float2(1.0, 0) + r0.yz;
						r5.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, r2.zw).xyzw;
						r2.x = 0;
						r0.yz = r2.xy * _AO_CurrOcclusionDepth_TexelSize.xy + r0.yz;
						r2.xyzw = _AO_CurrOcclusionDepth.Sample(sampler_AO_CurrOcclusionDepth, r0.yz).yzwx;
						r6.x = r3.y;
						r6.y = r4.y;
						r6.z = r5.y;
						r6.w = r2.x;
						r7.xyzw = -r6.xyzw * _ZBufferParams.wwww + (float4)1.0;
						r6.xyzw = r6.xyzw * _ZBufferParams.zzzz;
						r6.xyzw = r7.xyzw / r6.xyzw;
						r0.xyzw = -r0.xxxx + r6.xyzw;
						r0.xyzw = abs(r0.xyzw) * (float4)32768.0 + (float4)0.95;
						r0.xyzw = (float4)1.0 / r0.xyzw;
						r0.xyzw = min(r0.xyzw, (float4)1.0);
						r6.x = r1.z * r1.w + 0.5;
						r0.xyzw = r0.xyzw * r0.xyzw;
						r6.yz = r1.zz * float2(-1.0, 1.0) + float2(1.0, 0);
						r6.w = 0.8;
						r0.xyzw = r0.xyzw * r6.xyzw;
						r2.x = r3.x;
						r2.y = r4.x;
						r2.z = r5.x;
						r1.z = dot(r2.xyzw, r0.xyzw);
						r0.x = dot((float4)1.0, r0.xyzw);
						r1.x = saturate(r1.z / r0.x);
					}
					else
					{
						r1.xy = float2(1.0, 65504.0);
					}
					o0.xy = r1.xy;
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

			Texture2D _CameraDepthTexture; SamplerState sampler_CameraDepthTexture;
			Texture2D _CameraMotionVectorsTexture; SamplerState sampler_CameraMotionVectorsTexture;
			float2 _AO_FadeParams;
			float4 _AO_FadeValues;
			float _AO_Radius;
			float _AO_HalfProjScale;
			float4 _CameraMotionVectorsTexture_TexelSize;
			float _AO_TemporalMotionSensibility;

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
					float4 r0 = 0;
					o0.xy = v0.xy * (float2)2.0 + (float2)-1.0;
					o0.zw = float2(0, 1.0);
					r0.xy = v0.xy * (float2)2.0 + (float2)-1.0;
					r0.y = r0.y * _ProjectionParams.x;
					r0.xz = r0.xy * (float2)0.5;
					o1.xy = r0.xz + (float2)0.5;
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
					r0.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, v1.xy, 0).xyzw;
					r0.y = asfloat((uint)((r0.x) < (65504.0)) * 0xffffffffu);
					if (asuint(r0.y) != 0u)
					{
						r0.x = _ZBufferParams.z * r0.x + _ZBufferParams.w;
						r0.x = 1.0 / r0.x;
						r0.y = r0.x + -_AO_FadeParams.x;
						r0.y = max(r0.y, 0);
						r0.y = saturate(r0.y * _AO_FadeParams.y);
						r0.z = _AO_FadeValues.y + -_AO_Radius.x;
						r0.y = r0.y * r0.z + _AO_Radius.x;
						r0.y = r0.y * _AO_HalfProjScale.x;
						r0.x = r0.y / r0.x;
						r0.x = min(r0.x, 512.0);
						r0.x = max(r0.x, 2.0);
						r1.xyzw = _CameraMotionVectorsTexture.Sample(sampler_CameraMotionVectorsTexture, v1.xy).xyzw;
						r0.yz = _CameraMotionVectorsTexture_TexelSize.zw * (float2)0.5;
						r0.yz = r0.yz * v1.xy;
						r1.zw = asfloat((int2)(r0.yz));
						r0.w = asfloat(-asint(r1.z) + asint(r1.w));
						r0.w = asfloat(asuint(r0.w) & 0x00000003u);
						r0.w = (float)asint(r0.w);
						r0.x = r0.w * r0.x;
						r0.yz = trunc(r0.yz);
						r0.y = dot(r0.yz, float2(0.06711056, 0.00583715));
						r0.y = frac(r0.y);
						r0.y = r0.y * 52.982918;
						r0.y = frac(r0.y);
						r0.y = r0.y * 3.1415927;
						float4 sc29 = 0; sc29.x = sin(r0.y);
						r3.x = cos(r0.y);
						r2.x = sc29.x;
						r0.x = r0.x * 0.25 + 8.0;
						r3.y = r2.x;
						r0.xy = r0.xx * r3.xy;
						r0.zw = -r0.xy * _CameraMotionVectorsTexture_TexelSize.xy + v1.xy;
						r2.xyzw = _CameraMotionVectorsTexture.Sample(sampler_CameraMotionVectorsTexture, r0.zw).xyzw;
						r0.xy = r0.xy * _CameraMotionVectorsTexture_TexelSize.xy + v1.xy;
						r0.xyzw = _CameraMotionVectorsTexture.Sample(sampler_CameraMotionVectorsTexture, r0.xy).xyzw;
						r0.zw = -r1.xy + r2.xy;
						r0.xy = -r1.xy + r0.xy;
						r0.z = dot(r0.zw, r0.zw);
						r0.x = dot(r0.xy, r0.xy);
						r0.x = max(r0.x, r0.z);
						r0.y = _CameraMotionVectorsTexture_TexelSize.x * _CameraMotionVectorsTexture_TexelSize.x;
						r0.y = 1.0 / r0.y;
						r0.x = saturate(r0.x * r0.y + -1.0);
						r0.x = r0.x * _AO_TemporalMotionSensibility.x;
					}
					else
					{
						r0.x = 0;
					}
					o0.xy = r0.xx;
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
					float4 r0 = 0;
					o0.xy = v0.xy * (float2)2.0 + (float2)-1.0;
					o0.zw = float2(0, 1.0);
					r0.xy = v0.xy * (float2)2.0 + (float2)-1.0;
					r0.y = r0.y * _ProjectionParams.x;
					r0.xz = r0.xy * (float2)0.5;
					o1.xy = r0.xz + (float2)0.5;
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
					o0.xyzw = float4(0.98010004, 1.0, 1.0, 0);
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

			Texture2D _AO_CurrDepthSource; SamplerState sampler_AO_CurrDepthSource;
			float4 _AO_CurrDepthSource_TexelSize;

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
					float4 r0 = 0;
					o0.xy = v0.xy * (float2)2.0 + (float2)-1.0;
					o0.zw = float2(0, 1.0);
					r0.xy = v0.xy * (float2)2.0 + (float2)-1.0;
					r0.y = r0.y * _ProjectionParams.x;
					r0.xz = r0.xy * (float2)0.5;
					o1.xy = r0.xz + (float2)0.5;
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
					float4 r0 = 0, r1 = 0, r2 = 0;
					r0.xy = v1.xy + _AO_CurrDepthSource_TexelSize.xy;
					r0.xy = r0.xy * _AO_CurrDepthSource_TexelSize.zw;
					r0.xy = floor(r0.xy);
					r0.zw = _AO_CurrDepthSource_TexelSize.xy * (float2)0.5;
					r0.xy = r0.xy * _AO_CurrDepthSource_TexelSize.xy + -r0.zw;
					r0.zw = _AO_CurrDepthSource_TexelSize.xy * float2(0, 1.0) + r0.xy;
					r1.xyzw = _AO_CurrDepthSource.Sample(sampler_AO_CurrDepthSource, r0.zw).xyzw;
					r0.zw = r0.xy + _AO_CurrDepthSource_TexelSize.xy;
					r2.xyzw = _AO_CurrDepthSource.Sample(sampler_AO_CurrDepthSource, r0.zw).xyzw;
					r0.z = max(r1.x, r2.x);
					r1.xy = _AO_CurrDepthSource_TexelSize.xy * float2(1.0, 0) + r0.xy;
					r2.xyzw = _AO_CurrDepthSource.Sample(sampler_AO_CurrDepthSource, r0.xy).xyzw;
					r1.xyzw = _AO_CurrDepthSource.Sample(sampler_AO_CurrDepthSource, r1.xy).xyzw;
					r0.x = max(r0.z, r1.x);
					o0.x = max(r0.x, r2.x);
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

			Texture2D _CameraDepthTexture; SamplerState sampler_CameraDepthTexture;
			float4 _CameraDepthTexture_TexelSize;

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
					float4 r0 = 0;
					o0.xy = v0.xy * (float2)2.0 + (float2)-1.0;
					o0.zw = float2(0, 1.0);
					r0.xy = v0.xy * (float2)2.0 + (float2)-1.0;
					r0.y = r0.y * _ProjectionParams.x;
					r0.xz = r0.xy * (float2)0.5;
					o1.xy = r0.xz + (float2)0.5;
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
					float4 r0 = 0, r1 = 0, r2 = 0;
					r0.xy = v1.xy + _CameraDepthTexture_TexelSize.xy;
					r0.xy = r0.xy * _CameraDepthTexture_TexelSize.zw;
					r0.xy = floor(r0.xy);
					r0.zw = _CameraDepthTexture_TexelSize.xy * (float2)0.5;
					r0.xy = r0.xy * _CameraDepthTexture_TexelSize.xy + -r0.zw;
					r0.zw = _CameraDepthTexture_TexelSize.xy * float2(0, 1.0) + r0.xy;
					r1.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r0.zw, 0).xyzw;
					r0.zw = r0.xy + _CameraDepthTexture_TexelSize.xy;
					r2.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r0.zw, 0).xyzw;
					r0.z = max(r1.x, r2.x);
					r1.xy = _CameraDepthTexture_TexelSize.xy * float2(1.0, 0) + r0.xy;
					r2.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r0.xy, 0).xyzw;
					r1.xyzw = _CameraDepthTexture.SampleLevel(sampler_CameraDepthTexture, r1.xy, 0).xyzw;
					r0.x = max(r0.z, r1.x);
					o0.x = max(r0.x, r2.x);
			}
			ENDCG
		}
	}
}
