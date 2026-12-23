Shader "EmuVR/Label Specular" {
	Properties {
		_Color ("Color", Vector) = (1,1,1,1)
		_Cutoff ("Cutoff", Range(0, 1)) = 0.5
		_Glossiness ("Smoothness", Range(0, 1)) = 0.5
		_SpecColor ("Specular Color", Vector) = (0.1999999,0.1999999,0.1999999,1)
		_SpecGlossMap ("Specular", 2D) = "white" {}
		_GlossMapScale ("Smoothness Scale", Range(0, 1)) = 1
		_BumpMap ("Normal (Normal)", 2D) = "bump" {}
		_BumpScale ("Scale", Float) = 1
		_OcclusionMap ("Occlusion", 2D) = "white" {}
		_OcclusionStrength ("Strength", Range(0, 1)) = 1
		_EmissionColor ("Emission Color", Vector) = (0,0,0,0)
		_TextureArray ("Texture Array", 2DArray) = "" {}
	}
	//DummyShaderTextExporter
	SubShader{
		Tags { "RenderType"="Opaque" }
		LOD 200

		Pass
		{
			HLSLPROGRAM
			#pragma vertex vert
			#pragma fragment frag

			float4x4 unity_ObjectToWorld;
			float4x4 unity_MatrixVP;

			struct Vertex_Stage_Input
			{
				float4 pos : POSITION;
			};

			struct Vertex_Stage_Output
			{
				float4 pos : SV_POSITION;
			};

			Vertex_Stage_Output vert(Vertex_Stage_Input input)
			{
				Vertex_Stage_Output output;
				output.pos = mul(unity_MatrixVP, mul(unity_ObjectToWorld, input.pos));
				return output;
			}

			float4 _Color;

			float4 frag(Vertex_Stage_Output input) : SV_TARGET
			{
				return _Color; // RGBA
			}

			ENDHLSL
		}
	}
	Fallback "Diffuse"
}