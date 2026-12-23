// Reconstructed from the original D3D11 bytecode in the Unity 2018 build of the game.
Shader "Graphy/Graph Standard"
{
	Properties
	{
		[PerRendererData] _MainTex ("Sprite Texture", 2D) = "white" {}
		_Color ("Tint", Color) = (1,1,1,1)
		[MaterialToggle] PixelSnap ("Pixel snap", Float) = 0
		_GoodColor ("Good Color", Color) = (1,1,1,1)
		_CautionColor ("Caution Color", Color) = (1,1,1,1)
		_CriticalColor ("Critical Color", Color) = (1,1,1,1)
		_GoodThreshold ("Good Threshold", Float) = 0.5
		_CautionThreshold ("Caution Threshold", Float) = 0.25
	}
	SubShader
	{
		Tags { "CanUseSpriteAtlas"="true" "IGNOREPROJECTOR"="true" "PreviewType"="Plane" "QUEUE"="Transparent" "RenderType"="Transparent" }
		Pass
		{
			Name "Default"
			Blend One OneMinusSrcAlpha
			ZTest Off
			ZWrite Off
			Cull Off
			CGPROGRAM
			#pragma vertex vert
			#pragma fragment frag
			#pragma target 4.0
			#pragma only_renderers d3d11
			#pragma multi_compile _ PIXELSNAP_ON

			float4 _Color;
			Texture2D _MainTex; SamplerState sampler_MainTex;
			float4 _GoodColor;
			float4 _CautionColor;
			float4 _CriticalColor;
			float GraphValues_Length;
			float _GoodThreshold;
			float _CautionThreshold;
			float GraphValues[512];
			float Average;

			#if defined(PIXELSNAP_ON)
			struct appdata
			{
				float4 POSITION0 : POSITION0;
				float4 COLOR0 : COLOR0;
				float4 TEXCOORD0 : TEXCOORD0;
			};
			struct v2f
			{
				float4 SV_POSITION : SV_POSITION;
				float4 COLOR0 : COLOR0;
				float2 TEXCOORD0 : TEXCOORD0;
			};
			v2f vert(appdata i)
			{
					float4 v0 = i.POSITION0;
					float4 v1 = i.COLOR0;
					float4 v2 = i.TEXCOORD0;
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
					r0.xyzw = transpose(unity_MatrixVP)[3].xyzw * r0.wwww + r1.xyzw;
					r0.xy = r0.xy / r0.ww;
					r1.xy = _ScreenParams.xy * (float2)0.5;
					r0.xy = r0.xy * r1.xy;
					r0.xy = round(r0.xy);
					r0.xy = r0.xy / r1.xy;
					o0.xy = r0.ww * r0.xy;
					o0.zw = r0.zw;
					o1.xyzw = v1.xyzw * _Color.xyzw;
					o2.xy = v2.xy;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.COLOR0 = o1.xyzw;
					o.TEXCOORD0 = o2.xy;
					return o;
			}
			#else // 
			struct appdata
			{
				float4 POSITION0 : POSITION0;
				float4 COLOR0 : COLOR0;
				float4 TEXCOORD0 : TEXCOORD0;
			};
			struct v2f
			{
				float4 SV_POSITION : SV_POSITION;
				float4 COLOR0 : COLOR0;
				float2 TEXCOORD0 : TEXCOORD0;
			};
			v2f vert(appdata i)
			{
					float4 v0 = i.POSITION0;
					float4 v1 = i.COLOR0;
					float4 v2 = i.TEXCOORD0;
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
					o1.xyzw = v1.xyzw * _Color.xyzw;
					o2.xy = v2.xy;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.COLOR0 = o1.xyzw;
					o.TEXCOORD0 = o2.xy;
					return o;
			}
			#endif

			void frag(v2f i, out float4 o0 : SV_Target0)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					float4 v2 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xyzw = i.COLOR0;
					v2.xy = i.TEXCOORD0;
					o0 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0;
					r0.xyzw = v1.xyzw * _GoodColor.xyzw;
					r1.xyzw = v1.xyzw * _CautionColor.xyzw;
					r2.xyzw = v1.xyzw * _CriticalColor.xyzw;
					r3.x = v2.x * GraphValues_Length.x;
					r3.x = floor(r3.x);
					r3.x = asfloat((uint)(r3.x));
					r3.yz = asfloat((uint2)((float2(_GoodThreshold.x, _CautionThreshold.x)) < (GraphValues[asint(r3.x) + 0].xx)) * 0xffffffffu);
					r1.xyzw = (asuint(r3.zzzz) != 0u) ? r1.xyzw : r2.xyzw;
					r0.xyzw = (asuint(r3.yyyy) != 0u) ? r0.xyzw : r1.xyzw;
					r1.x = v2.y * 0.3;
					r1.x = r1.x / GraphValues[asint(r3.x) + 0].x;
					r1.x = r0.w * r1.x;
					r1.y = -v2.y + GraphValues[asint(r3.x) + 0].x;
					r1.z = asfloat((uint)((GraphValues[asint(r3.x) + 0].x) < (v2.y)) * 0xffffffffu);
					r1.w = GraphValues_Length.x + -1.0;
					r1.w = 1.0 / r1.w;
					r1.w = r1.w * 4.0;
					r1.y = asfloat((uint)((r1.w) < (r1.y)) * 0xffffffffu);
					r1.x = (asuint(r1.y) != 0u) ? r1.x : r0.w;
					r0.w = (asuint(r1.z) != 0u) ? 0 : r1.x;
					r1.xyz = float3(Average.x, _CautionThreshold.x, _GoodThreshold.x) + (float3)-0.02;
					r1.xyz = asfloat((uint3)((r1.xyz) < (v2.yyy)) * 0xffffffffu);
					r2.xyz = asfloat((uint3)((v2.yyy) < (float3(Average.x, _CautionThreshold.x, _GoodThreshold.x))) * 0xffffffffu);
					r1.xyz = asfloat(asuint(r1.xyz) & asuint(r2.xyz));
					r0.xyzw = (asuint(r1.xxxx) != 0u) ? (float4)1.0 : r0.xyzw;
					r0.xyzw = (asuint(r1.yyyy) != 0u) ? _CautionColor.xyzw : r0.xyzw;
					r0.xyzw = (asuint(r1.zzzz) != 0u) ? _GoodColor.xyzw : r0.xyzw;
					r1.xy = -v2.xx + float2(0.03, 1.0);
					r1.y = r1.y * 33.333336;
					r1.x = -r1.x * 33.333336 + 1.0;
					r1.xy = r0.ww * r1.xy;
					r1.z = asfloat((uint)((0.97) < (v2.x)) * 0xffffffffu);
					r1.y = (asuint(r1.z) != 0u) ? r1.y : r0.w;
					r1.z = asfloat((uint)((v2.x) < (0.03)) * 0xffffffffu);
					r0.w = (asuint(r1.z) != 0u) ? r1.x : r1.y;
					r1.xyzw = _MainTex.Sample(sampler_MainTex, v2.xy).xyzw;
					r0.xyzw = r0.xyzw * r1.xyzw;
					o0.xyz = r0.www * r0.xyz;
					o0.w = r0.w;
			}
			ENDCG
		}
	}
}
