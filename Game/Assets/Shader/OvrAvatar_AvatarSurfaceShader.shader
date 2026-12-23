Shader "OvrAvatar/AvatarSurfaceShader" {
	Properties {
		_Alpha ("Alpha", Range(0, 1)) = 1
		_BaseColor ("Base Color", Vector) = (0,0,0,0)
		_BaseMaskParameters ("Base Mask Parameters", Vector) = (0,0,0,0)
		_AlphaMask ("Alpha Mask", 2D) = "white" {}
		_Speaking ("Speaking", Range(0, 1)) = 0
		_LayerSampleParameters0 ("Layer Sample Parameters 0", Vector) = (0,0,0,0)
		_LayerMaskParameters0 ("Layer Mask Parameters 0", Vector) = (0,0,0,0)
	}
	//DummyShaderTextExporter
	SubShader{
		Tags { "RenderType" = "Opaque" }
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

			float4 frag(Vertex_Stage_Output input) : SV_TARGET
			{
				return float4(1.0, 1.0, 1.0, 1.0); // RGBA
			}

			ENDHLSL
		}
	}
	Fallback "Diffuse"
}