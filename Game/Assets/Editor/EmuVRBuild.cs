using System.IO;
using UnityEditor;
using UnityEditor.Build.Reporting;
using UnityEngine;

/// <summary>Builds the Windows player to Game/Build.</summary>
public static class EmuVRBuild
{
	private const string OutputExe = "Build/EmuVR.exe";

	[MenuItem("EmuVR/Build Windows Player")]
	public static void Build()
	{
		BuildPlayerOptions options = new BuildPlayerOptions
		{
			scenes = EditorBuildSettingsScene.GetActiveSceneList(EditorBuildSettings.scenes),
			locationPathName = OutputExe,
			target = BuildTarget.StandaloneWindows64,
			options = BuildOptions.None
		};
		BuildReport report = BuildPipeline.BuildPlayer(options);
		if (report.summary.result != BuildResult.Succeeded)
		{
			throw new BuildFailedException("EmuVR build failed: " + report.summary.totalErrors + " error(s).");
		}
		Debug.Log("EmuVR build: " + Path.GetFullPath(OutputExe));
	}

	private sealed class BuildFailedException : System.Exception
	{
		public BuildFailedException(string message) : base(message) { }
	}
}
