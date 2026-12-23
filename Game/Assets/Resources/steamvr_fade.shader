// Reconstructed from the original D3D11 bytecode in the Unity 2018 build of the game.
Shader "Custom/SteamVR_Fade"
{
	Properties
	{
	}
	SubShader
	{
		Pass
		{
			Blend SrcAlpha OneMinusSrcAlpha
			ZTest Always
			ZWrite Off
			Cull Off
			CGPROGRAM
			#pragma vertex vert
			#pragma fragment frag
			#pragma target 4.0
			#pragma only_renderers d3d11

			float4 fadeColor;

			struct appdata
			{
				float4 POSITION0 : POSITION0;
			};
			struct v2f
			{
				float4 SV_POSITION : SV_POSITION;
			};
			v2f vert(appdata i)
			{
					float4 v0 = i.POSITION0;
					float4 o0 = 0;
					o0.xyzw = v0.xyzw;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					return o;
			}

			void frag(v2f i, out float4 o0 : SV_Target0)
			{
					o0 = 0;
					o0.xyzw = fadeColor.xyzw;
			}
			ENDCG
		}
	}
}
