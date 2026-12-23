using UnityEngine;

public class RuntimeInitializer
{
	[RuntimeInitializeOnLoadMethod(RuntimeInitializeLoadType.BeforeSceneLoad)]
	private static void OnBeforeSceneLoad()
	{
		Settings.StaticInit();
		HeadlessManager.StaticInit();
		Retroarch.StaticInit();
		GameMedium.StaticInit();
		LabelData.StaticInit();
		LevelSerializer.StaticInit();
		GamesManager.StaticInit();
		MainMenu.StaticInit();
		PropManager.StaticInit();
	}
}
