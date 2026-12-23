using System;
using System.Collections;
using System.Collections.Generic;
using UnityEngine;

public class CableSocket : MonoBehaviour
{
	public enum SocketType
	{
		AV = 0,
		Power = 1,
		Peripheral = 2,
		Controller = 3
	}

	public static GameObject plugPrefab;

	public bool isSystem = true;

	public SocketType socketType;

	public GameObject plugObject;

	public string systemName;

	[NonSerialized]
	public GameSystem gameSystem;

	[NonSerialized]
	public ScreenController screenController;

	[NonSerialized]
	public GameObject ownerObject;

	[NonSerialized]
	public CablePlug plug;

	private List<string> systemNames;

	public GameObject ConnectedObject
	{
		get
		{
			CablePlug cablePlug = plug;
			if ((object)cablePlug == null || !cablePlug.isPlugged)
			{
				return null;
			}
			CablePlug otherPlug = plug.OtherPlug;
			if ((object)otherPlug == null)
			{
				return null;
			}
			return otherPlug.socket.ownerObject;
		}
	}

	private void Awake()
	{
		if (isSystem)
		{
			gameSystem = GetComponentInParent<GameSystem>();
			if (string.IsNullOrWhiteSpace(systemName))
			{
				systemName = gameSystem.systemName;
			}
			if ((bool)gameSystem.GetComponent<GenericSystem>() && gameSystem.systemName == "Generic")
			{
				StartCoroutine(LoadGenericName());
			}
		}
		systemNames = new List<string>(systemName.Split('|'));
		screenController = GetComponentInParent<ScreenController>();
		ownerObject = GetComponentInParent<Selectable>().gameObject;
		if (plugPrefab == null)
		{
			plugPrefab = Resources.Load<GameObject>("CablePlug");
		}
		CreateNewPlug();
	}

	private IEnumerator LoadGenericName()
	{
		while (!(gameSystem.systemName != "Generic"))
		{
			yield return null;
		}
		systemNames = new List<string>(systemName.Split('|'));
		if ((bool)plug)
		{
			plug.systemNames = systemNames;
		}
	}

	private void Update()
	{
		if (plug != null && plugObject != null && plug.HasCable != plugObject.activeInHierarchy)
		{
			plugObject.SetActive(plug.HasCable);
		}
	}

	public CablePlug CreateNewPlug()
	{
		plug = UnityEngine.Object.Instantiate(plugPrefab).GetComponent<CablePlug>();
		ResetPlug();
		return plug;
	}

	public void RecreatePlug()
	{
		UnityEngine.Object.DestroyImmediate(plug.gameObject);
		plug = UnityEngine.Object.Instantiate(plugPrefab).GetComponent<CablePlug>();
		ResetPlug();
	}

	private void ResetPlug()
	{
		plug.transform.parent = base.transform;
		plug.transform.localPosition = Vector3.zero;
		plug.transform.localRotation = Quaternion.identity;
		plug.socket = this;
		plug.socketType = socketType;
		plug.systemNames = systemNames;
	}

	public void InsertPlug(CablePlug newPlug)
	{
		UnityEngine.Object.DestroyImmediate(plug.gameObject);
		plug = newPlug;
		ResetPlug();
	}

	public void ManualConnect(CableSocket otherSocket)
	{
		if ((bool)otherSocket)
		{
			plug.ManualConnect(otherSocket.plug);
		}
	}
}
