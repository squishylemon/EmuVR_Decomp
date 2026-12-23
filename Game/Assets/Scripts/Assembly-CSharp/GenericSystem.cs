using System;
using System.Collections;
using UnityEngine;

public class GenericSystem : MonoBehaviour, ILabelRenderer
{
	[NonSerialized]
	public string title;

	private int labelWidth = 512;

	private int labelHeight = 256;

	private Transform _label;

	private Renderer _labelRenderer;

	public Renderer LabelRenderer
	{
		get
		{
			if (_labelRenderer == null)
			{
				if (_label == null)
				{
					_label = base.transform.Find("Generic_Label");
				}
				if (_label == null)
				{
					return null;
				}
				_labelRenderer = _label.GetComponent<Renderer>();
				if ((bool)_labelRenderer)
				{
					return _labelRenderer;
				}
				return null;
			}
			return _labelRenderer;
		}
	}

	private IEnumerator Start()
	{
		GameSystem gameSystem = GetComponent<GameSystem>();
		while (true)
		{
			if ((bool)gameSystem)
			{
				title = gameSystem.systemName;
			}
			if (!string.IsNullOrEmpty(title) && !(title == "Generic"))
			{
				break;
			}
			yield return null;
		}
		Socket[] componentsInChildren = GetComponentsInChildren<Socket>();
		foreach (Socket socket in componentsInChildren)
		{
			if (socket.socketType == Socket.SocketType.Media && socket.isFemale && socket.typeData == "Generic")
			{
				socket.typeData = title;
				base.name = title + "(Generic)";
				break;
			}
		}
		CableSocket[] componentsInChildren2 = GetComponentsInChildren<CableSocket>();
		foreach (CableSocket cableSocket in componentsInChildren2)
		{
			if (cableSocket.isSystem && (cableSocket.socketType == CableSocket.SocketType.Controller || cableSocket.socketType == CableSocket.SocketType.Peripheral))
			{
				cableSocket.systemName = title;
			}
		}
		LabelTextRendererManager.AddLabelRenderer("system: " + title, this);
	}

	public void LoadLabel()
	{
		LabelTextRendererManager.LoadGenericLabel(title, LabelRenderer, labelWidth, labelHeight, LabelTextRenderer.LabelType.GenericSystem);
	}
}
