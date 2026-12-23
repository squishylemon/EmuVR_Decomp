using UnityEngine;

public interface ILabelRenderer
{
	Renderer LabelRenderer { get; }

	void LoadLabel();
}
