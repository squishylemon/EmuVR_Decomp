// Reconstructed from the original D3D11 bytecode in the Unity 2018 build of the game.
Shader "Oculus/Cubemap Blit"
{
	Properties
	{
		_MainTex ("Base (RGB) Trans (A)", Cube) = "white" {}
		_face ("Face", Float) = 0
		_linearToSrgb ("Perform linear-to-gamma conversion", Float) = 0
		_premultiply ("Cubemap Blit", Float) = 0
	}
	SubShader
	{
		Tags { "IGNOREPROJECTOR"="true" "QUEUE"="Transparent" "RenderType"="Transparent" }
		Pass
		{
			ZTest LEqual
			ZWrite Off
			Cull Back
			CGPROGRAM
			#pragma vertex vert
			#pragma fragment frag
			#pragma target 4.0
			#pragma only_renderers d3d11

			int _face;
			TextureCube _MainTex; SamplerState sampler_MainTex;
			int _linearToSrgb;
			int _premultiply;

			struct appdata
			{
				float4 POSITION0 : POSITION0;
				float4 TEXCOORD0 : TEXCOORD0;
			};
			struct v2f
			{
				float4 SV_POSITION : SV_POSITION;
				float3 TEXCOORD0 : TEXCOORD0;
			};
			v2f vert(appdata i)
			{
					float4 v0 = i.POSITION0;
					float4 v1 = i.TEXCOORD0;
					float4 o0 = 0;
					float4 o1 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0;
					float4 x0[6];
					float4 x1[6];
					float4 x2[6];
					x0[0].xyz = float3(1.0, -1.0, 1.0);
					x0[1].xyz = (float3)-1.0;
					x0[2].xyz = float3(-1.0, 1.0, 1.0);
					x0[3].xyz = (float3)-1.0;
					x0[4].xyz = float3(-1.0, -1.0, 1.0);
					x0[5].xyz = float3(1.0, -1.0, -1.0);
					x1[0].xz = float2(0, -1.0);
					x1[1].xz = float2(0, 1.0);
					x1[2].xz = float2(1.0, 0);
					x1[3].xz = float2(1.0, 0);
					x1[4].xz = float2(1.0, 0);
					x1[5].xz = float2(-1.0, 0);
					x2[0].yz = float2(1.0, 0);
					x2[1].yz = float2(1.0, 0);
					x2[2].yz = float2(0, -1.0);
					x2[3].yz = float2(0, 1.0);
					x2[4].yz = float2(1.0, 0);
					x2[5].yz = float2(1.0, 0);
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r0.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					r1.xyzw = r0.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r1.xyzw = transpose(unity_MatrixVP)[0].xyzw * r0.xxxx + r1.xyzw;
					r1.xyzw = transpose(unity_MatrixVP)[2].xyzw * r0.zzzz + r1.xyzw;
					o0.xyzw = transpose(unity_MatrixVP)[3].xyzw * r0.wwww + r1.xyzw;
					r0.x = asfloat(_face).x;
					r0.yz = x1[asint(r0.x) + 0].xz;
					r0.w = v1.x * 2.0;
					r1.xz = r0.yz * r0.ww;
					r0.yzw = x0[asint(r0.x) + 0].xyz;
					r2.xy = x2[asint(r0.x) + 0].yz;
					r1.y = 0;
					r0.xyz = r1.xyz + r0.yzw;
					r1.xyz = v1.yyy * float3(-1.0, -2.0, -2.0) + float3(1.0, 2.0, 2.0);
					r2.z = 0;
					o1.xyz = r1.xyz * r2.zxy + r0.xyz;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xyz;
					return o;
			}

			void frag(v2f i, out float4 o0 : SV_Target0)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xyz = i.TEXCOORD0;
					o0 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0;
					r0.xyzw = _MainTex.Sample(sampler_MainTex, v1.xyz).xyzw;
					r1.xyz = sqrt(r0.xyz);
					r2.xyz = sqrt(r1.xyz);
					r3.xyz = r2.xyz * (float3)0.6841221;
					r2.xyz = sqrt(r2.xyz);
					r1.xyz = r1.xyz * (float3)0.6620027 + r3.xyz;
					r1.xyz = -r2.xyz * (float3)0.3235836 + r1.xyz;
					r1.xyz = -r0.xyz * (float3)0.022541147 + r1.xyz;
					r0.xyz = (asuint(asfloat(_linearToSrgb).xxx) != 0u) ? r1.xyz : r0.xyz;
					r1.xyz = r0.www * r0.xyz;
					o0.xyz = (asuint(asfloat(_premultiply).xxx) != 0u) ? r1.xyz : r0.xyz;
					o0.w = r0.w;
			}
			ENDCG
		}
	}
}
