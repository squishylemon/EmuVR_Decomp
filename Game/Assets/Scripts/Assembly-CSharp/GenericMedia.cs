using System.Collections;
using UnityEngine;

public class GenericMedia : MonoBehaviour, ILabelRenderer
{
	private string title;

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
		GameMedium gameMedium = GetComponent<GameMedium>();
		while (true)
		{
			GenericMedia genericMedia = this;
			object obj;
			if ((object)gameMedium == null)
			{
				obj = null;
			}
			else
			{
				Game game = gameMedium.game;
				obj = ((game != null) ? game.media : null);
			}
			genericMedia.title = (string)obj;
			if (!string.IsNullOrEmpty(title))
			{
				break;
			}
			yield return null;
		}
		LabelTextRendererManager.AddLabelRenderer("medium: " + title, this);
	}

	public void ResetLabel()
	{
		string media = GetComponent<GameMedium>().game.media;
		if (!string.IsNullOrEmpty(title) && title != media)
		{
			title = media;
			LabelTextRendererManager.AddLabelRenderer("medium: " + title, this);
		}
	}

	public void LoadLabel()
	{
		LabelTextRendererManager.LoadGenericLabel(title, LabelRenderer, labelWidth, labelHeight, LabelTextRenderer.LabelType.GenericCart);
	}
}
