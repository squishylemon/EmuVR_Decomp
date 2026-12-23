// Reconstructed from the original D3D11 bytecode in the Unity 2018 build of the game.
Shader "UI/Default Overlay"
{
	Properties
	{
		[PerRendererData] _MainTex ("Sprite Texture", 2D) = "white" {}
		_Color ("Tint", Color) = (1,1,1,1)
		_StencilComp ("Stencil Comparison", Float) = 8
		_Stencil ("Stencil ID", Float) = 0
		_StencilOp ("Stencil Operation", Float) = 0
		_StencilWriteMask ("Stencil Write Mask", Float) = 255
		_StencilReadMask ("Stencil Read Mask", Float) = 255
		_ColorMask ("Color Mask", Float) = 15
		[Toggle(UNITY_UI_ALPHACLIP)] _UseUIAlphaClip ("Use Alpha Clip", Float) = 0
	}
	SubShader
	{
		Tags { "CanUseSpriteAtlas"="true" "IGNOREPROJECTOR"="true" "PreviewType"="Plane" "QUEUE"="Transparent" "RenderType"="Transparent" }
		Pass
		{
			Blend SrcAlpha OneMinusSrcAlpha
			ColorMask [_ColorMask]
			ZTest Less
			ZWrite Off
			Cull Off
			Stencil
			{
				Ref [_Stencil]
				ReadMask [_StencilReadMask]
				WriteMask [_StencilWriteMask]
				Comp [_StencilComp]
				Pass [_StencilOp]
			}
			CGPROGRAM
			#pragma vertex vert
			#pragma fragment frag
			#pragma target 4.0
			#pragma only_renderers d3d11
			#pragma multi_compile _ UNITY_UI_ALPHACLIP
			#pragma multi_compile _ UNITY_UI_CLIP_RECT

			float4 _Color;
			float4 _MainTex_ST;
			Texture2D _MainTex; SamplerState sampler_MainTex;
			float4 _ClipRect;
			float4 _TextureSampleAdd;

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
				float4 TEXCOORD1 : TEXCOORD1;
			};
			v2f vert(appdata i)
			{
					float4 v0 = i.POSITION0;
					float4 v1 = i.COLOR0;
					float4 v2 = i.TEXCOORD0;
					float4 o0 = 0;
					float4 o1 = 0;
					float4 o2 = 0;
					float4 o3 = 0;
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
					o2.xy = v2.xy * _MainTex_ST.xy + _MainTex_ST.zw;
					o3.xyzw = v0.xyzw;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.COLOR0 = o1.xyzw;
					o.TEXCOORD0 = o2.xy;
					o.TEXCOORD1 = o3.xyzw;
					return o;
			}

			#if defined(UNITY_UI_ALPHACLIP) && defined(UNITY_UI_CLIP_RECT)
			void frag(v2f i, out float4 o0 : SV_Target0)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					float4 v2 = 0;
					float4 v3 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xyzw = i.COLOR0;
					v2.xy = i.TEXCOORD0;
					v3.xyzw = i.TEXCOORD1;
					o0 = 0;
					float4 r0 = 0, r1 = 0;
					r0.xy = asfloat((uint2)((v3.xy) >= (_ClipRect.xy)) * 0xffffffffu);
					r0.zw = asfloat((uint2)((_ClipRect.zw) >= (v3.xy)) * 0xffffffffu);
					r0.xyzw = asfloat(asuint(r0.xyzw) & 0x3f800000u);
					r0.xy = r0.zw * r0.xy;
					r0.x = r0.y * r0.x;
					r1.xyzw = _MainTex.Sample(sampler_MainTex, v2.xy).xyzw;
					r1.xyzw = r1.xyzw + _TextureSampleAdd.xyzw;
					r1.xyzw = r1.xyzw * v1.xyzw;
					r0.y = r1.w * r0.x + -0.001;
					r0.x = r0.x * r1.w;
					o0.xyz = r1.xyz;
					o0.w = r0.x * 0.3;
					r0.x = asfloat((uint)((r0.y) < (0)) * 0xffffffffu);
					if (asuint(r0.x) != 0u) discard;
			}
			#elif defined(UNITY_UI_ALPHACLIP)
			void frag(v2f i, out float4 o0 : SV_Target0)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					float4 v2 = 0;
					float4 v3 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xyzw = i.COLOR0;
					v2.xy = i.TEXCOORD0;
					v3.xyzw = i.TEXCOORD1;
					o0 = 0;
					float4 r0 = 0, r1 = 0;
					r0.xyzw = _MainTex.Sample(sampler_MainTex, v2.xy).xyzw;
					r0.xyzw = r0.xyzw + _TextureSampleAdd.xyzw;
					r1.x = r0.w * v1.w + -0.001;
					r0.xyzw = r0.xyzw * v1.xyzw;
					o0.xyzw = r0.xyzw * float4(1.0, 1.0, 1.0, 0.3);
					r0.x = asfloat((uint)((r1.x) < (0)) * 0xffffffffu);
					if (asuint(r0.x) != 0u) discard;
			}
			#elif defined(UNITY_UI_CLIP_RECT)
			void frag(v2f i, out float4 o0 : SV_Target0)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					float4 v2 = 0;
					float4 v3 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xyzw = i.COLOR0;
					v2.xy = i.TEXCOORD0;
					v3.xyzw = i.TEXCOORD1;
					o0 = 0;
					float4 r0 = 0, r1 = 0;
					r0.xy = asfloat((uint2)((v3.xy) >= (_ClipRect.xy)) * 0xffffffffu);
					r0.zw = asfloat((uint2)((_ClipRect.zw) >= (v3.xy)) * 0xffffffffu);
					r0.xyzw = asfloat(asuint(r0.xyzw) & 0x3f800000u);
					r0.xy = r0.zw * r0.xy;
					r0.x = r0.y * r0.x;
					r1.xyzw = _MainTex.Sample(sampler_MainTex, v2.xy).xyzw;
					r1.xyzw = r1.xyzw + _TextureSampleAdd.xyzw;
					r1.xyzw = r1.xyzw * v1.xyzw;
					r0.x = r0.x * r1.w;
					o0.xyz = r1.xyz;
					o0.w = r0.x * 0.3;
			}
			#else // 
			void frag(v2f i, out float4 o0 : SV_Target0)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					float4 v2 = 0;
					float4 v3 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xyzw = i.COLOR0;
					v2.xy = i.TEXCOORD0;
					v3.xyzw = i.TEXCOORD1;
					o0 = 0;
					float4 r0 = 0;
					r0.xyzw = _MainTex.Sample(sampler_MainTex, v2.xy).xyzw;
					r0.xyzw = r0.xyzw + _TextureSampleAdd.xyzw;
					r0.xyzw = r0.xyzw * v1.xyzw;
					o0.xyzw = r0.xyzw * float4(1.0, 1.0, 1.0, 0.3);
			}
			#endif
			ENDCG
		}
		Pass
		{
			Blend SrcAlpha OneMinusSrcAlpha
			ColorMask [_ColorMask]
			ZTest Greater
			ZWrite Off
			Cull Off
			Stencil
			{
				Ref [_Stencil]
				ReadMask [_StencilReadMask]
				WriteMask [_StencilWriteMask]
				Comp [_StencilComp]
				Pass [_StencilOp]
			}
			CGPROGRAM
			#pragma vertex vert
			#pragma fragment frag
			#pragma target 4.0
			#pragma only_renderers d3d11
			#pragma multi_compile _ UNITY_UI_ALPHACLIP
			#pragma multi_compile _ UNITY_UI_CLIP_RECT

			float4 _Color;
			float4 _MainTex_ST;
			Texture2D _MainTex; SamplerState sampler_MainTex;
			float4 _ClipRect;
			float4 _TextureSampleAdd;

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
				float4 TEXCOORD1 : TEXCOORD1;
			};
			v2f vert(appdata i)
			{
					float4 v0 = i.POSITION0;
					float4 v1 = i.COLOR0;
					float4 v2 = i.TEXCOORD0;
					float4 o0 = 0;
					float4 o1 = 0;
					float4 o2 = 0;
					float4 o3 = 0;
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
					o2.xy = v2.xy * _MainTex_ST.xy + _MainTex_ST.zw;
					o3.xyzw = v0.xyzw;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.COLOR0 = o1.xyzw;
					o.TEXCOORD0 = o2.xy;
					o.TEXCOORD1 = o3.xyzw;
					return o;
			}

			#if defined(UNITY_UI_ALPHACLIP) && defined(UNITY_UI_CLIP_RECT)
			void frag(v2f i, out float4 o0 : SV_Target0)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					float4 v2 = 0;
					float4 v3 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xyzw = i.COLOR0;
					v2.xy = i.TEXCOORD0;
					v3.xyzw = i.TEXCOORD1;
					o0 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0;
					r0.xy = asfloat((uint2)((v3.xy) >= (_ClipRect.xy)) * 0xffffffffu);
					r0.zw = asfloat((uint2)((_ClipRect.zw) >= (v3.xy)) * 0xffffffffu);
					r0.xyzw = asfloat(asuint(r0.xyzw) & 0x3f800000u);
					r0.xy = r0.zw * r0.xy;
					r0.x = r0.y * r0.x;
					r1.xyzw = _MainTex.Sample(sampler_MainTex, v2.xy).xyzw;
					r1.xyzw = r1.xyzw + _TextureSampleAdd.xyzw;
					r2.xyzw = r1.xyzw * v1.xyzw;
					r0.y = r2.w * r0.x + -0.001;
					r0.x = r0.x * r2.w;
					o0.w = r0.x * 0.25;
					r0.x = asfloat((uint)((r0.y) < (0)) * 0xffffffffu);
					if (asuint(r0.x) != 0u) discard;
					r0.x = dot(r2.xyz, float3(0.039681915, 0.4580218, 0.0060965396));
					r0.xyz = -r1.xyz * v1.xyz + r0.xxx;
					o0.xyz = r0.xyz * (float3)0.5 + r2.xyz;
			}
			#elif defined(UNITY_UI_ALPHACLIP)
			void frag(v2f i, out float4 o0 : SV_Target0)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					float4 v2 = 0;
					float4 v3 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xyzw = i.COLOR0;
					v2.xy = i.TEXCOORD0;
					v3.xyzw = i.TEXCOORD1;
					o0 = 0;
					float4 r0 = 0, r1 = 0;
					r0.xyzw = _MainTex.Sample(sampler_MainTex, v2.xy).xyzw;
					r0.xyzw = r0.xyzw + _TextureSampleAdd.xyzw;
					r1.x = r0.w * v1.w + -0.001;
					r1.x = asfloat((uint)((r1.x) < (0)) * 0xffffffffu);
					if (asuint(r1.x) != 0u) discard;
					r1.xyzw = r0.xyzw * v1.xyzw;
					r0.w = dot(r1.xyz, float3(0.039681915, 0.4580218, 0.0060965396));
					r0.xyz = -r0.xyz * v1.xyz + r0.www;
					o0.xyz = r0.xyz * (float3)0.5 + r1.xyz;
					o0.w = r1.w * 0.25;
			}
			#elif defined(UNITY_UI_CLIP_RECT)
			void frag(v2f i, out float4 o0 : SV_Target0)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					float4 v2 = 0;
					float4 v3 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xyzw = i.COLOR0;
					v2.xy = i.TEXCOORD0;
					v3.xyzw = i.TEXCOORD1;
					o0 = 0;
					float4 r0 = 0, r1 = 0;
					r0.xyzw = _MainTex.Sample(sampler_MainTex, v2.xy).xyzw;
					r0.xyzw = r0.xyzw + _TextureSampleAdd.xyzw;
					r1.xyzw = r0.xyzw * v1.xyzw;
					r0.w = dot(r1.xyz, float3(0.039681915, 0.4580218, 0.0060965396));
					r0.xyz = -r0.xyz * v1.xyz + r0.www;
					o0.xyz = r0.xyz * (float3)0.5 + r1.xyz;
					r0.xy = asfloat((uint2)((v3.xy) >= (_ClipRect.xy)) * 0xffffffffu);
					r0.zw = asfloat((uint2)((_ClipRect.zw) >= (v3.xy)) * 0xffffffffu);
					r0.xyzw = asfloat(asuint(r0.xyzw) & 0x3f800000u);
					r0.xy = r0.zw * r0.xy;
					r0.x = r0.y * r0.x;
					r0.x = r0.x * r1.w;
					o0.w = r0.x * 0.25;
			}
			#else // 
			void frag(v2f i, out float4 o0 : SV_Target0)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					float4 v2 = 0;
					float4 v3 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xyzw = i.COLOR0;
					v2.xy = i.TEXCOORD0;
					v3.xyzw = i.TEXCOORD1;
					o0 = 0;
					float4 r0 = 0, r1 = 0;
					r0.xyzw = _MainTex.Sample(sampler_MainTex, v2.xy).xyzw;
					r0.xyzw = r0.xyzw + _TextureSampleAdd.xyzw;
					r1.xyzw = r0.xyzw * v1.xyzw;
					r0.w = dot(r1.xyz, float3(0.039681915, 0.4580218, 0.0060965396));
					r0.xyz = -r0.xyz * v1.xyz + r0.www;
					o0.xyz = r0.xyz * (float3)0.5 + r1.xyz;
					o0.w = r1.w * 0.25;
			}
			#endif
			ENDCG
		}
	}
}
