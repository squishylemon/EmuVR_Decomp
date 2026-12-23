// Reconstructed from the original D3D11 bytecode in the Unity 2018 build of the game.
Shader "EmuVR/SubsurfaceEmissive"
{
	Properties
	{
		_MainTex ("Texture", 2D) = "white" {}
		[HDR] _Color ("Color", Color) = (1,1,1,1)
		_Depth ("Depth", Range(0, 1)) = 0.1
	}
	SubShader
	{
		Tags { "RenderType"="Transparent" }
		LOD 100
		Pass
		{
			Blend One OneMinusSrcAlpha
			ZTest LEqual
			ZWrite On
			Cull Back
			CGPROGRAM
			#pragma vertex vert
			#pragma fragment frag
			#pragma target 4.0
			#pragma only_renderers d3d11

			float4 _MainTex_ST;
			float _Depth;
			Texture2D _MainTex; SamplerState sampler_MainTex;
			float4 _Color;

			struct appdata
			{
				float4 POSITION0 : POSITION0;
				float4 TEXCOORD0 : TEXCOORD0;
				float4 NORMAL0 : NORMAL0;
				float4 TANGENT0 : TANGENT0;
			};
			struct v2f
			{
				float2 TEXCOORD0 : TEXCOORD0;
				float TEXCOORD3 : TEXCOORD3;
				float4 SV_POSITION : SV_POSITION;
				float3 TEXCOORD2 : TEXCOORD2;
			};
			v2f vert(appdata i)
			{
					float4 v0 = i.POSITION0;
					float4 v1 = i.TEXCOORD0;
					float4 v2 = i.NORMAL0;
					float4 v3 = i.TANGENT0;
					float4 o0 = 0;
					float4 o1 = 0;
					float4 o2 = 0;
					float4 r0 = 0, r1 = 0;
					r0.xyz = -_WorldSpaceCameraPos.xyz + transpose(unity_ObjectToWorld)[3].xyz;
					r0.w = dot(r0.xyz, r0.xyz);
					r0.w = rsqrt(r0.w);
					r0.xyz = r0.www * r0.xyz;
					r0.w = dot(transpose(unity_ObjectToWorld)[2].xyz, transpose(unity_ObjectToWorld)[2].xyz);
					r0.w = rsqrt(r0.w);
					r1.xyz = r0.www * transpose(unity_ObjectToWorld)[2].xyz;
					r0.x = dot(r0.xyz, r1.xyz);
					r0.y = r0.x * r0.x;
					o0.z = saturate(r0.y * r0.x);
					r0.xy = v1.xy * _MainTex_ST.xy + _MainTex_ST.zw;
					r0.xy = r0.xy + (float2)-0.5;
					r0.z = _Depth.x + 0.1;
					r0.z = r0.z * 1e+01;
					o0.xy = r0.xy * r0.zz + (float2)0.5;
					r0.xyz = r0.zzz * v0.xyz;
					r1.xyzw = r0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r1.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * r0.xxxx + r1.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * r0.zzzz + r1.xyzw;
					r0.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					r1.xyzw = r0.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r1.xyzw = transpose(unity_MatrixVP)[0].xyzw * r0.xxxx + r1.xyzw;
					r1.xyzw = transpose(unity_MatrixVP)[2].xyzw * r0.zzzz + r1.xyzw;
					o1.xyzw = transpose(unity_MatrixVP)[3].xyzw * r0.wwww + r1.xyzw;
					r0.xyz = v2.zxy * v3.yzx;
					r0.xyz = v2.yzx * v3.zxy + -r0.xyz;
					r0.xyz = r0.xyz * v3.www;
					r1.xyz = _WorldSpaceCameraPos.yyy * transpose(unity_WorldToObject)[1].xyz;
					r1.xyz = transpose(unity_WorldToObject)[0].xyz * _WorldSpaceCameraPos.xxx + r1.xyz;
					r1.xyz = transpose(unity_WorldToObject)[2].xyz * _WorldSpaceCameraPos.zzz + r1.xyz;
					r1.xyz = r1.xyz + transpose(unity_WorldToObject)[3].xyz;
					r1.xyz = r1.xyz + -v0.xyz;
					o2.y = dot(r0.xyz, r1.xyz);
					o2.x = dot(v3.xyz, r1.xyz);
					o2.z = dot(v2.xyz, r1.xyz);
					v2f o;
					o.TEXCOORD0 = o0.xy;
					o.TEXCOORD3 = o0.z;
					o.SV_POSITION = o1.xyzw;
					o.TEXCOORD2 = o2.xyz;
					return o;
			}

			void frag(v2f i, out float4 o0 : SV_Target0)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					float4 v2 = 0;
					v0.xy = i.TEXCOORD0;
					v0.z = i.TEXCOORD3;
					v1.xyzw = i.SV_POSITION;
					v2.xyz = i.TEXCOORD2;
					o0 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0;
					r0.x = dot(v2.xyz, v2.xyz);
					r0.x = rsqrt(r0.x);
					r0.xyz = r0.xxx * v2.xyz;
					r0.xy = r0.xy / r0.zz;
					r0.xy = r0.xy * -_Depth.xx + v0.xy;
					r0.zw = asfloat((uint2)((r0.xy) < ((float2)0)) * 0xffffffffu);
					r0.z = asfloat(asuint(r0.w) | asuint(r0.z));
					r1.xy = asfloat((uint2)(((float2)1.0) < (r0.xy)) * 0xffffffffu);
					r2.xyzw = _MainTex.Sample(sampler_MainTex, r0.xy).xyzw;
					r2.xyzw = r2.wwww * _Color.xyzw;
					r2.xyzw = r2.xyzw * v0.zzzz;
					r0.x = asfloat(asuint(r1.y) | asuint(r1.x));
					r0.x = asfloat(asuint(r0.x) | asuint(r0.z));
					o0.xyzw = (asuint(r0.xxxx) != 0u) ? (float4)0 : r2.xyzw;
			}
			ENDCG
		}
	}
}
