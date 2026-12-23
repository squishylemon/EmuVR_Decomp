using System.Collections.Generic;
using Mirror;
using UnityEngine;

public class StartSpawnController : NetworkBehaviour
{
	public enum Mode
	{
		TV = 0,
		Objects = 1
	}

	public Mode mode;

	private static List<NetworkIdentity> children = new List<NetworkIdentity>();

	public override void OnStartServer()
	{
		if (!LevelSerializer.WillLoadLevel() && (mode != Mode.TV || Settings.StartSpawn >= 1) && (mode != Mode.Objects || Settings.StartSpawnObjects))
		{
			return;
		}
		GetComponentsInChildren(true, children);
		foreach (NetworkIdentity child in children)
		{
			if (child.gameObject != base.gameObject)
			{
				Object.Destroy(child.gameObject);
			}
		}
	}

	private void MirrorProcessed()
	{
	}
}
