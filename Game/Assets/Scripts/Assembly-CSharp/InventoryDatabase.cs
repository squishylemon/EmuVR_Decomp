using System.Collections.Generic;
using UnityEngine;

public class InventoryDatabase : ScriptableObject
{
	private static InventoryDatabase _instance;

	public List<GameObject> Objects = new List<GameObject>();

	public List<GameObject> Screens = new List<GameObject>();

	public List<GameObject> Guns = new List<GameObject>();

	public List<GameSystem> Systems = new List<GameSystem>();

	public List<GameMedium> Media = new List<GameMedium>();

	public static InventoryDatabase Instance
	{
		get
		{
			if (!_instance)
			{
				_instance = Object.Instantiate(Resources.FindObjectsOfTypeAll<InventoryDatabase>()[0]);
			}
			return _instance;
		}
	}
}
