using UnityEngine;

public class FPSCounter : MonoBehaviour
{
	private float updateInterval = 0.333f;

	private double lastInterval;

	private int frames;

	private int fps;

	private int width;

	private int height;

	private GUIStyle guiStyle;

	private GUIStyle guiStyleShadow;

	private Rect guiRect;

	private void Start()
	{
		lastInterval = Time.realtimeSinceStartup;
		frames = 0;
		guiRect = default(Rect);
		guiStyle = new GUIStyle();
		guiStyle.alignment = TextAnchor.LowerRight;
		guiStyle.fontSize = 16;
		guiStyle.normal.textColor = Color.white;
		guiStyleShadow = new GUIStyle(guiStyle);
		guiStyleShadow.normal.textColor = Color.black;
	}

	private void Update()
	{
		frames++;
		float realtimeSinceStartup = Time.realtimeSinceStartup;
		if ((double)realtimeSinceStartup > lastInterval + (double)updateInterval)
		{
			fps = (int)((double)frames / ((double)realtimeSinceStartup - lastInterval) + 0.5);
			frames = 0;
			lastInterval = realtimeSinceStartup;
		}
	}

	private void OnGUI()
	{
		if (width != Screen.width || height != Screen.height)
		{
			width = Screen.width;
			height = Screen.height;
			guiRect = new Rect(0f, 0f, width - 10, height - 10);
		}
		float num = 1f / ((float)fps + 0.001f) * 1000f;
		string text = string.Format("{0:0.} fps\n{1:0.0} ms", fps, num);
		guiRect.position += Vector2.one;
		GUI.Label(guiRect, text, guiStyleShadow);
		guiRect.position -= Vector2.one;
		GUI.Label(guiRect, text, guiStyle);
	}
}
