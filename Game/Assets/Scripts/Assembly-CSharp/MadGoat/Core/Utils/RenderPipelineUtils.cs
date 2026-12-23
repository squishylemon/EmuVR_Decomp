using UnityEngine.Rendering;

namespace MadGoat.Core.Utils
{
	public static class RenderPipelineUtils
	{
		public enum PipelineType
		{
			Unsupported = 0,
			BuiltInPipeline = 1,
			UniversalPipeline = 2,
			HDPipeline = 3
		}

		public static PipelineType DetectPipeline()
		{
			if (GraphicsSettings.renderPipelineAsset != null)
			{
				return PipelineType.Unsupported;
			}
			return PipelineType.BuiltInPipeline;
		}
	}
}
