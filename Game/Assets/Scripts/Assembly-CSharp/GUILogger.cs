using System.Collections;
using UnityEngine;

public class GUILogger : MonoBehaviour
{
	private static GUILogger instance;

	public static int maxLines = 25;

	private static string logText = "";

	private static Queue logQueue = new Queue();

	private static bool hidden = true;

	private static bool isEnabled = false;

	private static void Init()
	{
		instance = Object.FindObjectOfType<GUILogger>();
		if (instance == null)
		{
			GameObject obj = new GameObject();
			obj.name = "GuiLogger";
			obj.AddComponent<GUILogger>();
			Object.DontDestroyOnLoad(obj.gameObject);
		}
	}

	private void OnEnable()
	{
		Application.logMessageReceived += HandleLog;
		isEnabled = true;
	}

	private void OnDisable()
	{
		Application.logMessageReceived -= HandleLog;
		isEnabled = false;
	}

	private static string ToString(object obj)
	{
		if (obj == null)
		{
			return "Null";
		}
		if (obj is Vector2)
		{
			return ((Vector2)obj).ToString("f4");
		}
		if (obj is Vector3)
		{
			return ((Vector3)obj).ToString("f4");
		}
		if (obj is Vector4)
		{
			return ((Vector4)obj).ToString("f4");
		}
		return obj.ToString();
	}

	public static void Log(params object[] obj)
	{
		string text = ToString(obj[0]);
		for (int i = 1; i < obj.Length; i++)
		{
			text = text + " | " + ToString(obj[i]);
		}
		Log(text);
	}

	public static void ForceLog(params object[] obj)
	{
		if (instance == null)
		{
			Init();
		}
		Log(obj);
	}

	public static void Log<T>(T obj, string stackTrace = "", LogType type = LogType.Log)
	{
		if (!isEnabled)
		{
			return;
		}
		string text = ((type == LogType.Log) ? "" : string.Concat("[", type, "] : "));
		text += ToString(obj);
		if (type == LogType.Exception)
		{
			text = text + "\n" + stackTrace.TrimEnd('\n');
		}
		logQueue.Enqueue(text);
		while (logQueue.Count > maxLines)
		{
			logQueue.Dequeue();
		}
		logText = "";
		foreach (string item in logQueue)
		{
			logText = item + "\n" + logText;
		}
		hidden = false;
	}

	public static void ForceLog<T>(T obj)
	{
		if (instance == null)
		{
			Init();
		}
		Log(obj, string.Empty);
	}

	private void HandleLog(string logString, string stackTrace, LogType type)
	{
		Log(logString, stackTrace, type);
	}

	private void OnGUI()
	{
		if (Event.current.keyCode == KeyCode.Tab || Event.current.character == '\t')
		{
			return;
		}
		if (!hidden)
		{
			GUI.TextArea(new Rect(0f, 0f, Screen.width / 3, Screen.height), logText);
			if (GUI.Button(new Rect(Screen.width - 100, 10f, 80f, 20f), "Hide"))
			{
				hide(true);
			}
		}
		else if (GUI.Button(new Rect(Screen.width - 100, 10f, 80f, 20f), "Show"))
		{
			hide(false);
		}
	}

	public void hide(bool shouldHide)
	{
		hidden = shouldHide;
	}
}
