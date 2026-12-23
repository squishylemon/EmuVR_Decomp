using System.Collections.Generic;
using TMPro;
using UnityEngine;
using UnityEngine.UI;

public class LabelTextRenderer : MonoBehaviour
{
	public enum LabelType
	{
		GenericSystem = 0,
		GenericCart = 1
	}

	public Image background;

	public List<TextMeshProUGUI> titles;
}
