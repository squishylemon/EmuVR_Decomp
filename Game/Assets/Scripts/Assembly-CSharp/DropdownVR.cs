using UnityEngine;
using UnityEngine.UI;

public class DropdownVR : Dropdown
{
	private VRRaycaster rootVRRaycaster;

	private int sortOrder = 30000;

	private GameObject dropdownList;

	private GameObject blocker;

	protected override GameObject CreateBlocker(Canvas rootCanvas)
	{
		if (rootVRRaycaster == null)
		{
			rootVRRaycaster = rootCanvas.GetComponent<VRRaycaster>();
		}
		blocker = base.CreateBlocker(rootCanvas);
		if ((bool)rootVRRaycaster)
		{
			GraphicRaycaster component = blocker.GetComponent<GraphicRaycaster>();
			if ((bool)component)
			{
				component.enabled = false;
			}
			VRRaycaster vRRaycaster = blocker.AddComponent<VRRaycaster>();
			vRRaycaster.ignoreReversedGraphics = rootVRRaycaster.ignoreReversedGraphics;
			vRRaycaster.blockingObjects = rootVRRaycaster.blockingObjects;
			vRRaycaster.BlockingMask = rootVRRaycaster.BlockingMask;
			vRRaycaster.sortOrder = sortOrder;
		}
		return blocker;
	}

	protected override GameObject CreateDropdownList(GameObject template)
	{
		dropdownList = base.CreateDropdownList(template);
		Canvas component = dropdownList.GetComponent<Canvas>();
		if ((bool)component)
		{
			sortOrder = component.sortingOrder;
			component.sortingOrder = 1;
		}
		return dropdownList;
	}

	public void Cancel()
	{
		DestroyBlocker(blocker);
		DestroyDropdownList(dropdownList);
	}
}
