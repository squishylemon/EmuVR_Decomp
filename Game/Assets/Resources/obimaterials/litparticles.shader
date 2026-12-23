// Reconstructed from the original D3D11 bytecode in the Unity 2018 build of the game.
Shader "Particles/Alpha Blended Premultiply Lit"
{
	Properties
	{
		_MainTex ("Particle Texture", 2D) = "white" {}
		_InvFade ("Soft Particles Factor", Range(0.01, 3)) = 1
	}
	SubShader
	{
		Tags { "IGNOREPROJECTOR"="true" "LIGHTMODE"="FORWARDBASE" "QUEUE"="Transparent" "RenderType"="Transparent" }
		Pass
		{
			Tags { "LightMode"="ForwardBase" "SHADOWSUPPORT"="true" }
			Blend One OneMinusSrcAlpha
			ColorMask RGB
			ZTest LEqual
			ZWrite Off
			Cull Off
			CGPROGRAM
			#pragma vertex vert
			#pragma fragment frag
			#pragma target 4.0
			#pragma only_renderers d3d11
			#pragma multi_compile DIRECTIONAL
			#pragma multi_compile _ LIGHTPROBE_SH
			#pragma multi_compile _ SHADOWS_SCREEN

			Texture2D _ShadowMapTexture; SamplerState sampler_ShadowMapTexture;
			float4 _LightColor0;
			float4 _MainTex_ST;
			Texture2D _MainTex; SamplerState sampler_MainTex;

			struct appdata
			{
				float4 POSITION0 : POSITION0;
				float4 NORMAL0 : NORMAL0;
				float4 COLOR0 : COLOR0;
				float4 TEXCOORD0 : TEXCOORD0;
			};
			struct v2f
			{
				float4 SV_POSITION : SV_POSITION;
				float4 COLOR0 : COLOR0;
				float3 COLOR1 : COLOR1;
				float2 TEXCOORD0 : TEXCOORD0;
				float4 TEXCOORD1 : TEXCOORD1;
			};
			v2f vert(appdata i)
			{
					float4 v0 = i.POSITION0;
					float4 v1 = i.NORMAL0;
					float4 v2 = i.COLOR0;
					float4 v3 = i.TEXCOORD0;
					float4 o0 = 0;
					float4 o1 = 0;
					float4 o2 = 0;
					float4 o3 = 0;
					float4 o4 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r0.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					r1.xyzw = r0.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r1.xyzw = transpose(unity_MatrixVP)[0].xyzw * r0.xxxx + r1.xyzw;
					r1.xyzw = transpose(unity_MatrixVP)[2].xyzw * r0.zzzz + r1.xyzw;
					r0.xyzw = transpose(unity_MatrixVP)[3].xyzw * r0.wwww + r1.xyzw;
					o0.xyzw = r0.xyzw;
					o1.xyzw = v2.xyzw;
					r0.y = r0.y * _ProjectionParams.x;
					r1.xzw = r0.xwy * (float3)0.5;
					r0.xy = r1.zz + r1.xw;
					r1.xy = r0.xy / r0.ww;
					o4.xyzw = r0.xyzw;
					r0.xyzw = _ShadowMapTexture.SampleLevel(sampler_ShadowMapTexture, r1.xy, 0).xyzw;
					r1.x = dot(v1.xyz, transpose(unity_WorldToObject)[0].xyz);
					r1.y = dot(v1.xyz, transpose(unity_WorldToObject)[1].xyz);
					r1.z = dot(v1.xyz, transpose(unity_WorldToObject)[2].xyz);
					r0.y = dot(r1.xyz, r1.xyz);
					r0.y = rsqrt(r0.y);
					r1.xyz = r0.yyy * r1.xyz;
					r0.y = r1.y * r1.y;
					r0.y = r1.x * r1.x + -r0.y;
					r2.xyzw = r1.yzzx * r1.xyzz;
					r3.x = dot(unity_SHBr.xyzw, r2.xyzw);
					r3.y = dot(unity_SHBg.xyzw, r2.xyzw);
					r3.z = dot(unity_SHBb.xyzw, r2.xyzw);
					r0.yzw = unity_SHC.xyz * r0.yyy + r3.xyz;
					r1.w = 1.0;
					r2.x = dot(unity_SHAr.xyzw, r1.xyzw);
					r2.y = dot(unity_SHAg.xyzw, r1.xyzw);
					r2.z = dot(unity_SHAb.xyzw, r1.xyzw);
					r1.x = dot(r1.xyz, _WorldSpaceLightPos0.xyz);
					r1.x = max(r1.x, 0);
					r1.xyz = r1.xxx * _LightColor0.xyz;
					r0.yzw = r0.yzw + r2.xyz;
					o2.xyz = r1.xyz * r0.xxx + r0.yzw;
					o3.xy = v3.xy * _MainTex_ST.xy + _MainTex_ST.zw;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.COLOR0 = o1.xyzw;
					o.COLOR1 = o2.xyz;
					o.TEXCOORD0 = o3.xy;
					o.TEXCOORD1 = o4.xyzw;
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
					v1.xyzw = i.COLOR0;
					v2.xyz = i.COLOR1;
					v3.xy = i.TEXCOORD0;
					v4.xyzw = i.TEXCOORD1;
					o0 = 0;
					float4 r0 = 0, r1 = 0;
					r0.xyz = v1.xyz * v2.xyz;
					r1.xyzw = _MainTex.Sample(sampler_MainTex, v3.xy).xyzw;
					r0.w = v1.w;
					r0.xyzw = r0.xyzw * r1.xyzw;
					o0.xyzw = r0.xyzw * v1.wwww;
			}
			ENDCG
		}
		UsePass "Legacy Shaders/VertexLit/SHADOWCASTER"
	}
}
