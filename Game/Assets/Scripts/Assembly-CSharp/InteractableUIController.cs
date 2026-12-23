using System.Collections.Generic;
using UnityEngine;
using UnityEngine.UI;

public class InteractableUIController : MonoBehaviour
{
	public List<UnityEngine.UI.Selectable> selectables = new List<UnityEngine.UI.Selectable>();

	public List<Text> texts = new List<Text>();

	public List<Image> images = new List<Image>();

	public void SetInteractable(bool interactable)
	{
		foreach (UnityEngine.UI.Selectable selectable in selectables)
		{
			selectable.interactable = interactable;
		}
		foreach (Text text in texts)
		{
			text.color = text.color.ChangeAlpha(interactable ? 1f : 0.35f);
		}
		foreach (Image image in images)
		{
			image.color = image.color.ChangeAlpha(interactable ? 1f : 0.35f);
		}
	}
}
