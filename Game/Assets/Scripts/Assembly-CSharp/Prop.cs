using System;
using Newtonsoft.Json;
using UnityEngine;

[Serializable]
public class Prop
{
	public string id;

	public string stamp;

	public string hash;

	public string name;

	public Guid guid;

	public int polycount;

	public long size;

	public string date;

	public string type;

	public string author;

	public string notes;

	public float ugc_kit;

	public string media;

	public bool is_system;

	public bool is_media;

	public bool has_screen;

	public bool has_media_socket;

	public bool has_av_plug;

	public bool has_controller_plug;

	public bool lag_warning;

	[JsonIgnore]
	public string path;

	[JsonIgnore]
	public string tab;

	[JsonIgnore]
	public GameObject prefab;

	[JsonIgnore]
	public Texture thumbnail;

	[JsonIgnore]
	public AssetBundle bundle;

	[JsonIgnore]
	public string remotePath;

	[JsonIgnore]
	public float state;

	[JsonIgnore]
	public bool IsUGC
	{
		get
		{
			return ugc_kit > 0f;
		}
	}

	public override string ToString()
	{
		return id;
	}

	public static implicit operator bool(Prop prop)
	{
		return prop != null;
	}
}
