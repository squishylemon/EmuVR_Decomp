using UnityEngine;

// Unity 2018 ran BeforeSceneLoad methods once the first scene's objects existed but before any Awake.
// Unity 6 runs them before those objects exist, and these initializers look scene objects up.
// This component sits in the first scene (Main) and runs ahead of every other Awake to keep that order.
[DefaultExecutionOrder(-32768)]
public class RuntimeInitializer : MonoBehaviour
{
	private static bool initialized;

	[RuntimeInitializeOnLoadMethod(RuntimeInitializeLoadType.SubsystemRegistration)]
	private static void ResetState()
	{
		initialized = false;
	}

	private void Awake()
	{
		if (initialized)
		{
			return;
		}
		initialized = true;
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
