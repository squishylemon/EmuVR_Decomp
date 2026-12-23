using System;
using UnityEngine;

public class CameraPointer : MonoBehaviour
{
	[NonSerialized]
	public float distance;

	[SerializeField]
	private GameObject crosshair2D;

	[SerializeField]
	private GameObject crosshair3D;

	[SerializeField]
	private LayerMask mask;

	[SerializeField]
	private LayerMask triggerMask;

	private RaycastHit hit;

	private GameObject lastHit;

	private Selectable lastSelected;

	private Transform playerCameraTransform;

	private void Start()
	{
		playerCameraTransform = PlayerVRSetup.PlayerCamera.transform;
		crosshair3D.GetComponentInChildren<SpriteRenderer>().enabled = PlayerVRSetup.VREnabled;
		crosshair2D.GetComponentInChildren<SpriteRenderer>().enabled = !PlayerVRSetup.VREnabled;
	}

	private void Update()
	{
		bool flag = true;
		bool flag2 = true;
		bool flag3 = true;
		if ((!GameSystem.ControlledSystem && !ObjectGrabber.carriedObject && !VRInputModule.Selected && ((!ActiveInputManager.IsHandActive && Physics.Raycast(playerCameraTransform.position, playerCameraTransform.TransformDirection(Vector3.forward), out hit, 30f, mask)) || (HandPointer.PointingHand != null && Physics.Raycast(HandPointer.PointingHand.transform.position, HandPointer.PointingHand.transform.TransformDirection(Vector3.forward), out hit, 20f, mask)))) || (!ActiveInputManager.IsHandActive && Physics.Raycast(playerCameraTransform.position, playerCameraTransform.TransformDirection(Vector3.forward), out hit, 30f, triggerMask, QueryTriggerInteraction.Collide)))
		{
			if (PlayerVRSetup.VREnabled)
			{
				crosshair3D.transform.localPosition = new Vector3(0f, 0f, hit.distance / PlayerVRSetup.PlayerScale);
				crosshair3D.transform.localScale = Vector3.one * hit.distance * 0.01f / PlayerVRSetup.PlayerScale;
			}
			if (lastHit != hit.transform.gameObject)
			{
				lastHit = hit.transform.gameObject;
				lastSelected = hit.transform.gameObject.GetComponentInParent<Selectable>();
				CablePlug[] array = hit.transform.gameObject.GetComponentsInChildren<CablePlug>();
				if (array == null || array.Length < 1)
				{
					GameMedium component = hit.transform.gameObject.GetComponent<GameMedium>();
					object obj;
					if ((object)component == null)
					{
						obj = null;
					}
					else
					{
						GameSystem componentInParent = component.GetComponentInParent<GameSystem>();
						obj = (((object)componentInParent != null) ? componentInParent.GetComponentsInChildren<CablePlug>() : null);
					}
					array = (CablePlug[])obj;
				}
				CablePlug.currentPointedPlugs = ((array != null && array.Length != 0) ? array : null);
			}
			if ((bool)lastSelected && hit.distance <= lastSelected.grabbableDistance * 1.25f)
			{
				if (CablePlug.ManualSelectedPlugs == null)
				{
					flag = false;
					if (SelectableManager.SelectedObject != lastSelected.gameObject)
					{
						SelectableManager.SelectedObject = lastSelected.gameObject;
					}
				}
				if (CablePlug.currentPointedPlugs != null)
				{
					if (CablePlug.ManualSelectedPlugs != null)
					{
						if (CablePlug.ManualSelectedPlugs[0].socket.ownerObject != CablePlug.currentPointedPlugs[0].socket.ownerObject && Vector3.Distance(CablePlug.ManualSelectedPlugs[0].socket.ownerObject.transform.position, CablePlug.currentPointedPlugs[0].socket.ownerObject.transform.position) < 2.3f)
						{
							flag3 = false;
							if (CablePlug.lastPointedPlugs != CablePlug.currentPointedPlugs)
							{
								CablePlug.lastPointedPlugs = CablePlug.currentPointedPlugs;
								ValueTuple<CablePlug, CablePlug> valueTuple = CablePlug.MatchPlugs(CablePlug.ManualSelectedPlugs, CablePlug.currentPointedPlugs);
								if (valueTuple.Item2 != null && valueTuple.Item2 != CablePlug.ManualSelectedPlugs[0])
								{
									CablePlug.ManualMatchingPlug = valueTuple.Item2;
								}
							}
						}
					}
					else
					{
						flag2 = false;
						CablePlug.manualPointedPlugs = CablePlug.currentPointedPlugs;
					}
				}
			}
		}
		if (flag && SelectableManager.SelectedObject != null && HandPointer.PointerSelected == null)
		{
			SelectableManager.SelectedObject = null;
		}
		if (flag2 && CablePlug.manualPointedPlugs != null)
		{
			CablePlug.manualPointedPlugs = null;
		}
		if (flag3 && CablePlug.ManualMatchingPlug != null)
		{
			CablePlug.ManualMatchingPlug = null;
		}
		if ((bool)SelectableManager.SelectedObject || (bool)GameSystem.ControlledSystem || (bool)ObjectGrabber.carriedObject || ActiveInputManager.IsHandActive || Settings.HideHUD)
		{
			if (crosshair3D.activeSelf)
			{
				crosshair3D.SetActive(false);
			}
			if (crosshair2D.activeSelf)
			{
				crosshair2D.SetActive(false);
			}
		}
		else
		{
			if (!crosshair3D.activeSelf)
			{
				crosshair3D.SetActive(true);
			}
			if (!crosshair2D.activeSelf)
			{
				crosshair2D.SetActive(true);
			}
		}
	}
}
