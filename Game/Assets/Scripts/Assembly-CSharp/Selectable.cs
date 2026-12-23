using System;
using System.Collections;
using System.Reflection;
using Mirror;
using UnityEngine;

[SelectionBase]
public class Selectable : MonoBehaviour
{
	public bool isGrabbable = true;

	public float grabbableDistance = 2f;

	public bool faceCameraY;

	public Vector3 grabRotation = new Vector3(0f, 180f, 0f);

	public bool customUiRotation;

	public Vector3 uiRotation = new Vector3(0f, 180f, 0f);

	[NonSerialized]
	public Prop prop;

	[NonSerialized]
	public bool zeroGravity;

	private static WaitForSeconds infiniteFallKillWait = new WaitForSeconds(10f);

	private static WaitForSeconds refreshStreamingMipsWait = new WaitForSeconds(0.1f);

	private bool _canGrab = true;

	public Vector3 UIRotation
	{
		get
		{
			if (!customUiRotation)
			{
				return grabRotation;
			}
			return uiRotation;
		}
	}

	public bool Selected
	{
		get
		{
			return base.gameObject == SelectableManager.SelectedObject;
		}
	}

	public bool CanGrab
	{
		get
		{
			if (_canGrab)
			{
				return isGrabbable;
			}
			return false;
		}
		set
		{
			_canGrab = value;
		}
	}

	private void Awake()
	{
		if (!isGrabbable)
		{
			return;
		}
		base.gameObject.AddComponent<HandGrabbable>().Selectable = this;
		base.gameObject.AddComponent<ObiCompoundCollider>();
		NetworkIdentity component;
		if (base.gameObject.GetComponent<NetworkIdentity>(out component) && !base.gameObject.GetComponent<FlexNetworkTransform>())
		{
			base.gameObject.AddComponent<FlexNetworkTransform>();
			component.CreateNetworkBehavioursCache();
		}
		if ((bool)component && PropManager.GetProp(component.assetId, out prop))
		{
			PropManager.Spawned(prop, base.gameObject);
			if (LevelManager.TempCustomLevel.unselectableHashes.Contains(prop.hash))
			{
				grabbableDistance = -1f;
			}
		}
	}

	private void Start()
	{
		StartCoroutine(InfiniteFallKill());
		StartCoroutine(RefreshStreamingMips());
	}

	private IEnumerator InfiniteFallKill()
	{
		while (true)
		{
			yield return infiniteFallKillWait;
			if (!NetworkManager.IsClientOnly && (base.transform.position.y < -20f || (LevelManager.TempCustomLevel.hasCeiling && base.transform.position.y > 6f)))
			{
				UnityEngine.Object.Destroy(base.gameObject);
			}
		}
	}

	private IEnumerator RefreshStreamingMips()
	{
		float startTime = Time.unscaledTime;
		Vector3 scale = base.transform.lossyScale;
		Renderer[] renderers = GetComponentsInChildren<Renderer>(true);
		while (!(Time.unscaledTime - startTime > 5f))
		{
			if (scale != base.transform.lossyScale)
			{
				scale = base.transform.lossyScale;
				Renderer[] array = renderers;
				for (int i = 0; i < array.Length; i++)
				{
					array[i].RefreshStreamingMips();
				}
			}
			yield return refreshStreamingMipsWait;
		}
	}

	public bool Message(string message)
	{
		Transform parent = base.transform;
		while (parent != null)
		{
			ISelectableMessage component = parent.GetComponent<ISelectableMessage>();
			if (component != null && (component as MonoBehaviour).isActiveAndEnabled)
			{
				MethodInfo method = component.GetType().GetMethod(message);
				if (method != null)
				{
					if (method.GetParameters().Length == 0)
					{
						method.Invoke(component, new object[0]);
					}
					else
					{
						method.Invoke(component, new object[1] { base.gameObject });
					}
					return true;
				}
			}
			parent = parent.parent;
		}
		return false;
	}

	private void OnDestroy()
	{
		SelectableManager.RemoveHovered(base.gameObject);
		PropManager.Despawned(prop, base.gameObject);
	}
}
