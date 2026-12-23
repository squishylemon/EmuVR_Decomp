// Reconstructed from the original D3D11 bytecode in the Unity 2018 build of the game.
Shader "Unlit/Candle Flame"
{
	Properties
	{
		[HDR] _ColorTop ("Color", Color) = (1,1,1,1)
		[HDR] _ColorBottom ("Color", Color) = (1,1,1,1)
		_Noise ("Texture", 2D) = "black" {}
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

			Texture2D _Noise; SamplerState sampler_Noise;
			float4 _Noise_ST;
			float4 _ColorTop;
			float4 _ColorBottom;

			struct appdata
			{
				float4 POSITION0 : POSITION0;
				float4 TEXCOORD0 : TEXCOORD0;
				float4 NORMAL0 : NORMAL0;
			};
			struct v2f
			{
				float2 TEXCOORD0 : TEXCOORD0;
				float4 SV_POSITION : SV_POSITION;
				float3 NORMAL0 : NORMAL0;
				float3 POSITION1 : POSITION1;
			};
			v2f vert(appdata i)
			{
					float4 v0 = i.POSITION0;
					float4 v1 = i.TEXCOORD0;
					float4 v2 = i.NORMAL0;
					float4 o0 = 0;
					float4 o1 = 0;
					float4 o2 = 0;
					float4 o3 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0;
					o0.xy = v1.xy * _Noise_ST.xy + _Noise_ST.zw;
					r0.xy = transpose(unity_ObjectToWorld)[3].xy * (float2)3.0;
					r0.xy = _Time.yy * float2(0.1, 0.15) + r0.xy;
					r0.xy = transpose(unity_ObjectToWorld)[3].zz * (float2)3.0 + r0.xy;
					r0.xy = v1.xy * (float2)0.1 + -r0.xy;
					r0.xyzw = _Noise.SampleLevel(sampler_Noise, r0.xy, 0).xyzw;
					r0.xyz = r0.xyz * (float3)2.0 + (float3)-0.5;
					r0.xyz = r0.xyz * v0.zzz;
					r0.w = dot(transpose(unity_ObjectToWorld)[2].xyz, transpose(unity_ObjectToWorld)[2].xyz);
					r0.w = sqrt(r0.w);
					r0.w = min(r0.w, 1.0);
					r0.xyz = r0.www * r0.xyz;
					r0.xyz = r0.xyz * float3(0.45, 0.45, 0.59999996) + v0.xyz;
					r1.xyzw = r0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r1.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * r0.xxxx + r1.xyzw;
					r1.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * r0.zzzz + r1.xyzw;
					r1.xyzw = r1.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					r2.xyzw = r1.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r2.xyzw = transpose(unity_MatrixVP)[0].xyzw * r1.xxxx + r2.xyzw;
					r2.xyzw = transpose(unity_MatrixVP)[2].xyzw * r1.zzzz + r2.xyzw;
					o1.xyzw = transpose(unity_MatrixVP)[3].xyzw * r1.wwww + r2.xyzw;
					o2.xyz = v2.xyz;
					r1.xyz = _WorldSpaceCameraPos.yyy * transpose(unity_WorldToObject)[1].xyz;
					r1.xyz = transpose(unity_WorldToObject)[0].xyz * _WorldSpaceCameraPos.xxx + r1.xyz;
					r1.xyz = transpose(unity_WorldToObject)[2].xyz * _WorldSpaceCameraPos.zzz + r1.xyz;
					r1.xyz = r1.xyz + transpose(unity_WorldToObject)[3].xyz;
					o3.xyz = -r0.xyz + r1.xyz;
					v2f o;
					o.TEXCOORD0 = o0.xy;
					o.SV_POSITION = o1.xyzw;
					o.NORMAL0 = o2.xyz;
					o.POSITION1 = o3.xyz;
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
					v2.xyz = i.NORMAL0;
					v3.xyz = i.POSITION1;
					o0 = 0;
					float4 r0 = 0, r1 = 0;
					r0.x = dot(v2.xyz, v2.xyz);
					r0.x = rsqrt(r0.x);
					r0.xyz = r0.xxx * v2.xyz;
					r0.w = dot(v3.xyz, v3.xyz);
					r0.w = rsqrt(r0.w);
					r1.xyz = r0.www * v3.xyz;
					r0.x = saturate(dot(r0.xyz, r1.xyz));
					r0.y = r0.x * 0.8;
					r0.z = v0.y + -0.06;
					r0.z = r0.z * 7.0;
					r0.w = v0.y * 0.5 + -0.3;
					r0.w = saturate(-r0.w * 2.0 + 1.0);
					r0.y = r0.z * r0.w + -r0.y;
					r0.z = saturate(r0.y + -0.05);
					r0.z = -r0.z + 1.0;
					r1.xyzw = -_ColorTop.xyzw + _ColorBottom.xyzw;
					r1.xyzw = r0.zzzz * r1.xyzw + _ColorTop.xyzw;
					r1.xyzw = r0.yyyy * r1.xyzw;
					r0.xyzw = r0.xxxx * r1.xyzw;
					o0.xyzw = max(r0.xyzw, (float4)0);
			}
			ENDCG
		}
	}
}
