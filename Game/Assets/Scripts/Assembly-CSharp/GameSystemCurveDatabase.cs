using System;
using System.Linq;
using UnityEngine;

public class GameSystemCurveDatabase : ScriptableObject
{
	public AnimationCurve defaultForward;

	public AnimationCurve defaultBack;

	public GameSystemCurve[] curves;

	private static GameSystemCurveDatabase _instance;

	public static GameSystemCurveDatabase Instance
	{
		get
		{
			if (!_instance)
			{
				_instance = Resources.FindObjectsOfTypeAll<GameSystemCurveDatabase>()[0];
			}
			return _instance;
		}
	}

	public static string[] GetCurveNameList()
	{
		return Instance.curves.Select((GameSystemCurve item) => item.name).ToArray();
	}

	public static int GetCurveIndex(string name)
	{
		return Array.FindIndex(Instance.curves, (GameSystemCurve item) => item.name == name);
	}

	public static AnimationCurve FindCurve(string name)
	{
		GameSystemCurve gameSystemCurve = Instance.curves.First((GameSystemCurve item) => item.name == name);
		if (gameSystemCurve != null)
		{
			return gameSystemCurve.animationCurve;
		}
		return null;
	}
}
