using System;
using System.Collections.Generic;
using Mirror;
using UnityEngine;

public class ToggleObjectController : NetworkBehaviour
{
	[Serializable]
	public class ToggleObject
	{
		public string tag;

		public bool active;

		public List<GameObject> objects = new List<GameObject>();
	}

	private class TagStates : SyncDictionary<string, bool>
	{
		protected override void SerializeKey(NetworkWriter writer, string item)
		{
			writer.WriteString(item);
		}

		protected override string DeserializeKey(NetworkReader reader)
		{
			return reader.ReadString();
		}

		protected override void SerializeItem(NetworkWriter writer, bool item)
		{
			writer.WriteBoolean(item);
		}

		protected override bool DeserializeItem(NetworkReader reader)
		{
			return reader.ReadBoolean();
		}
	}

	private static ToggleObjectController Instance;

	[SerializeField]
	private List<ToggleObject> toggleObjects = new List<ToggleObject>();

	private TagStates tagStates = new TagStates();

	private void Awake()
	{
		Instance = this;
		foreach (ToggleObject toggleObject in toggleObjects)
		{
			foreach (GameObject @object in toggleObject.objects)
			{
				@object.SetActive(false);
			}
		}
	}

	public override void OnStartClient()
	{
		tagStates.Callback += OnActiveChanged;
		if (base.isServer)
		{
			foreach (ToggleObject toggleObject in toggleObjects)
			{
				tagStates.Add(toggleObject.tag, false);
			}
			SetActive("wall_clock", Settings.ShowClock);
			SetActive("baseboard", !Settings.HideBaseboard);
			SetActive("light_under_door", Settings.LightUnderDoor);
			return;
		}
		foreach (KeyValuePair<string, bool> tagState in tagStates)
		{
			OnActiveChanged(SyncIDictionary<string, bool>.Operation.OP_SET, tagState.Key, tagState.Value);
		}
	}

	public static void SetActive(string tag, bool active)
	{
		ToggleObjectController instance = Instance;
		if ((object)instance != null && instance.isServer && Instance.tagStates.ContainsKey(tag))
		{
			Instance.tagStates[tag] = active;
		}
	}

	private void OnActiveChanged(SyncIDictionary<string, bool>.Operation op, string tag, bool active)
	{
		if ((uint)op != 3u)
		{
			return;
		}
		foreach (ToggleObject toggleObject in toggleObjects)
		{
			if (!(toggleObject.tag == tag))
			{
				continue;
			}
			if (toggleObject.active == active)
			{
				break;
			}
			toggleObject.active = active;
			foreach (GameObject @object in toggleObject.objects)
			{
				@object.SetActive(active);
			}
			if (!LevelManager.JustLoadedLevel)
			{
				ReflectionProbeManager.RenderProbeDelayed(true);
			}
			break;
		}
	}

	public ToggleObjectController()
	{
		InitSyncObject(tagStates);
	}

	private void MirrorProcessed()
	{
	}

	static ToggleObjectController()
	{
	}
}
