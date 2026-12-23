// Reconstructed from the original D3D11 bytecode in the Unity 2018 build of the game.
Shader "Custom/SteamVR_SphericalProjection"
{
	Properties
	{
		_MainTex ("Base (RGB)", 2D) = "white" {}
		_N ("N (normal of plane)", Vector) = (0,0,0,0)
		_Phi0 ("Phi0", Float) = 0
		_Phi1 ("Phi1", Float) = 1
		_Theta0 ("Theta0", Float) = 0
		_Theta1 ("Theta1", Float) = 1
		_UAxis ("uAxis", Vector) = (0,0,0,0)
		_VAxis ("vAxis", Vector) = (0,0,0,0)
		_UOrigin ("uOrigin", Vector) = (0,0,0,0)
		_VOrigin ("vOrigin", Vector) = (0,0,0,0)
		_UScale ("uScale", Float) = 1
		_VScale ("vScale", Float) = 1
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

			float _Phi0;
			float _Theta0;
			float _Phi1;
			float _Theta1;
			Texture2D _MainTex; SamplerState sampler_MainTex;
			float4 _N;
			float4 _UOrigin;
			float4 _VOrigin;
			float4 _VAxis;
			float _VScale;
			float4 _UAxis;
			float _UScale;

			struct appdata
			{
				float4 POSITION0 : POSITION0;
				float4 NORMAL0 : NORMAL0;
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
					float4 v1 = i.NORMAL0;
					float4 v2 = i.TEXCOORD0;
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
					r0.xy = -float2(_Phi0.x, _Theta0.x) + float2(_Phi1.x, _Theta1.x);
					o1.xy = v2.xy * r0.xy + float2(_Phi0.x, _Theta0.x);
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
					float4 sc0 = 0; sc0.xy = sin(v1.yx);
					r1.xy = cos(v1.yx);
					r0.xy = sc0.xy;
					r2.x = r0.y * r0.x;
					r2.z = r0.x * r1.y;
					r2.y = r1.x;
					r0.x = dot(r2.xyz, _N.xyz);
					r0.xyz = r2.xyz / r0.xxx;
					r1.xyz = r0.xyz + -_UOrigin.xyz;
					r0.xyz = r0.xyz + -_VOrigin.xyz;
					r0.x = dot(r0.xyz, _VAxis.xyz);
					r0.y = r0.x * _VScale.x;
					r0.z = dot(r1.xyz, _UAxis.xyz);
					r0.x = r0.z * _UScale.x;
					o0.xyzw = _MainTex.Sample(sampler_MainTex, r0.xy).xyzw;
			}
			ENDCG
		}
	}
}
