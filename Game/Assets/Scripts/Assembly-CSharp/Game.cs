using System;

[Serializable]
public class Game
{
	public string path;

	public string name;

	public string crc;

	public string folder;

	public string labelPath;

	public string core;

	public string corePath;

	public string media;

	public string url;

	public string appendConfig;

	public string appendOptions;

	public float aspect = -1f;

	public bool mouse;

	public bool keyboard;

	public bool scanlines = true;

	public int lightgun;

	public override string ToString()
	{
		return name;
	}
}
