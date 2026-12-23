using System;
using System.Collections;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Threading.Tasks;
using Mirror;
using Mirror.RemoteCalls;
using SkiaSharp;
using UnityEngine;
using UnityEngine.Networking;

public class RemoteTextureManager : NetworkBehaviour
{
	public class RemoteTexture
	{
		public bool isDone;

		public bool isError;

		private string hash;

		private static HashSet<string> downloadingSources = new HashSet<string>();

		public string RemoteURL
		{
			get
			{
				if (!string.IsNullOrEmpty(hash))
				{
					return string.Format("http://{0}:{1}/Saved Data/Cache/Local/{2}.png", NetworkManager.Address, NetworkManager.Port, hash);
				}
				return null;
			}
		}

		public string CacheFilePath
		{
			get
			{
				if (!string.IsNullOrEmpty(hash))
				{
					return remoteCacheDir + hash + ".png";
				}
				return null;
			}
		}

		public RemoteTexture(string source, bool cacheOnly, bool requestTransparency)
		{
			if (!cacheOnly && !Instance.textureMap.ContainsKey(source))
			{
				Instance.CmdRequestRemoteTexture(source, requestTransparency);
			}
			Instance.StartCoroutine(Process(source, cacheOnly));
		}

		private IEnumerator Process(string source, bool cacheOnly)
		{
			if (cacheOnly)
			{
				Instance.textureMap.TryGetValue(source, out hash);
				isError = string.IsNullOrEmpty(hash);
				isDone = true;
				yield break;
			}
			while (!Instance.textureMap.ContainsKey(source))
			{
				yield return null;
			}
			hash = Instance.textureMap[source];
			isError = string.IsNullOrEmpty(hash);
			while (downloadingSources.Contains(source) || downloadingSources.Count > 40)
			{
				yield return null;
			}
			downloadingSources.Add(source);
			if (!isError && !File.Exists(CacheFilePath))
			{
				string tempPath = remoteCacheDir + Guid.NewGuid().ToString().Substring(0, 8) + ".tmp";
				bool success = false;
				for (int i = 0; i < 10; i++)
				{
					UnityWebRequest webRequest = new UnityWebRequest(RemoteURL, "GET");
					webRequest.downloadHandler = new DownloadHandlerFile(tempPath);
					webRequest.timeout = 5 + i;
					webRequest.SendWebRequest();
					while (!webRequest.isDone)
					{
						yield return null;
					}
					if (webRequest.isNetworkError || webRequest.isHttpError)
					{
						try
						{
							File.Delete(tempPath);
						}
						catch
						{
						}
						continue;
					}
					try
					{
						File.Move(tempPath, CacheFilePath);
					}
					catch
					{
					}
					success = true;
					break;
				}
				isError = !success;
			}
			downloadingSources.Remove(source);
			isDone = true;
		}
	}

	public class ImageResizer
	{
		private static Queue<ImageResizer> queue = new Queue<ImageResizer>();

		public bool isDone;

		public bool isError;

		private string path;

		private string destinationPath;

		private long foundSize;

		private bool hasTransparency;

		public ImageResizer(string path, string destinationPath, long foundSize, bool hasTransparency)
		{
			this.path = path;
			this.destinationPath = destinationPath;
			this.foundSize = foundSize;
			this.hasTransparency = hasTransparency;
			queue.Enqueue(this);
		}

		public static void Update()
		{
			if (queue.Count > 0 && Time.frameCount % ((!PlayerVRSetup.VREnabled) ? 1 : 2) == 0)
			{
				ImageResizer imageResizer = queue.Dequeue();
				Task.Factory.StartNew(() =>
				{
					imageResizer.Process();
				}).ContinueWith((Task t) =>
				{
					Debug.Log(t.Exception.Message);
				}, TaskContinuationOptions.OnlyOnFaulted);
			}
		}

		private void Process()
		{
			try
			{
				if (File.Exists(destinationPath))
				{
					isDone = true;
					return;
				}
				using (SKBitmap sKBitmap = SKBitmap.Decode(path))
				{
					bool flag = hasTransparency && sKBitmap.AlphaType == SKAlphaType.Premul;
					bool flag2 = path.EndsWithIgnoreCase("_normal");
					int num = Mathf.Min(sKBitmap.Width, (flag | flag2) ? 1024 : 2048);
					int num2 = Mathf.Min(sKBitmap.Height, (flag | flag2) ? 1024 : 2048);
					int quality = (((num * num2 < 262144) | flag2) ? 95 : ((num * num2 < 1048576) ? 85 : 65));
					SKBitmap sKBitmap2 = ((num == sKBitmap.Width && num2 == sKBitmap.Height) ? sKBitmap : sKBitmap.Resize(new SKImageInfo(num, num2, SKColorType.Rgba8888, sKBitmap.AlphaType), SKFilterQuality.Medium));
					if (sKBitmap2 == null)
					{
						throw new Exception();
					}
					SKData sKData = ((flag && !flag2) ? sKBitmap2.Encode(SKEncodedImageFormat.Png, 100) : sKBitmap2.Encode(SKEncodedImageFormat.Jpeg, quality));
					if ((float)sKData.Size / (float)foundSize <= 0.75f)
					{
						using (FileStream target = File.Open(destinationPath, FileMode.Create))
						{
							sKData.SaveTo(target);
						}
					}
					else
					{
						File.Copy(path, destinationPath, true);
					}
					sKBitmap2.Dispose();
					sKData.Dispose();
				}
				isDone = true;
			}
			catch (Exception ex)
			{
				Debug.Log("Local texture caching error: " + ex.Message);
				isError = true;
				isDone = true;
			}
		}
	}

	public class TextureLoader
	{
		public bool isDone;

		public bool isError;

		public bool isTransparent;

		public FileInfo fileInfo;

		public Texture2D texture;

		private UnityWebRequest uwr;

		private static readonly byte[] pngSignature = new byte[8] { 137, 80, 78, 71, 13, 10, 26, 10 };

		public TextureLoader(string path, bool requestTransparency)
		{
			CoroutineManager.StartJob(Process(path, requestTransparency));
		}

		private IEnumerator Process(string path, bool requestTransparency)
		{
			if (!string.IsNullOrEmpty(path) && File.Exists(path))
			{
				int attempts = 0;
				while (true)
				{
					uwr = UnityWebRequestTexture.GetTexture("file:///" + UnityWebRequest.EscapeURL(Path.GetFullPath(path)), true);
					uwr.SendWebRequest();
					while (!uwr.isDone)
					{
						yield return null;
					}
					if (uwr.responseCode == 404 && File.Exists(path))
					{
						int num = attempts + 1;
						attempts = num;
						if (num > 30)
						{
							break;
						}
						uwr.Abort();
						uwr.Dispose();
						yield return null;
						yield return null;
						yield return null;
					}
					else if (string.IsNullOrEmpty(uwr.error))
					{
						texture = DownloadHandlerTexture.GetContent(uwr);
						break;
					}
				}
			}
			if ((bool)texture)
			{
				fileInfo = new FileInfo(path);
				if (requestTransparency)
				{
					using (FileStream fileStream = fileInfo.OpenRead())
					{
						byte[] array = new byte[8];
						if (fileStream.Length > 32 && fileStream.Read(array, 0, 8) > 0 && array.SequenceEqual(pngSignature) && fileStream.Seek(25L, SeekOrigin.Begin) > 0 && fileStream.ReadByte() >= 4)
						{
							isTransparent = true;
						}
					}
				}
			}
			else
			{
				isError = true;
			}
			UnityWebRequest unityWebRequest = uwr;
			if (unityWebRequest != null)
			{
				unityWebRequest.Dispose();
			}
			isDone = true;
		}
	}

	public class SyncDictionaryString : SyncDictionary<string, string>
	{
		protected override void SerializeKey(NetworkWriter writer, string item)
		{
			writer.WriteString(item);
		}

		protected override string DeserializeKey(NetworkReader reader)
		{
			return reader.ReadString();
		}

		protected override void SerializeItem(NetworkWriter writer, string item)
		{
			writer.WriteString(item);
		}

		protected override string DeserializeItem(NetworkReader reader)
		{
			return reader.ReadString();
		}
	}

	public class SyncDictionaryStringVector4 : SyncDictionary<string, Vector4>
	{
		protected override void SerializeKey(NetworkWriter writer, string item)
		{
			writer.WriteString(item);
		}

		protected override string DeserializeKey(NetworkReader reader)
		{
			return reader.ReadString();
		}

		protected override void SerializeItem(NetworkWriter writer, Vector4 item)
		{
			writer.WriteVector4(item);
		}

		protected override Vector4 DeserializeItem(NetworkReader reader)
		{
			return reader.ReadVector4();
		}
	}

	private static RemoteTextureManager Instance;

	private static string localCacheDir;

	private static string remoteCacheDir;

	private readonly SyncDictionaryString textureMap = new SyncDictionaryString();

	private readonly SyncDictionaryStringVector4 textureSettingsMap = new SyncDictionaryStringVector4();

	private static Dictionary<string, string> sessionTextureMap;

	private static Dictionary<string, Vector4> sessionTextureSettingsMap;

	private void Awake()
	{
		Instance = this;
		if (!string.IsNullOrEmpty(localCacheDir))
		{
			return;
		}
		localCacheDir = "Saved Data\\Cache" + "\\Local\\";
		remoteCacheDir = "Saved Data\\Cache" + "\\Remote\\";
		if (Settings.ClearCache)
		{
			if (Directory.Exists(Path.GetDirectoryName(localCacheDir)))
			{
				Directory.Delete(Path.GetDirectoryName(localCacheDir), true);
			}
			if (Directory.Exists(Path.GetDirectoryName(remoteCacheDir)))
			{
				Directory.Delete(Path.GetDirectoryName(remoteCacheDir), true);
			}
		}
		Directory.CreateDirectory(Path.GetDirectoryName(localCacheDir));
		Directory.CreateDirectory(Path.GetDirectoryName(remoteCacheDir));
	}

	public override void OnStartServer()
	{
		foreach (KeyValuePair<string, string> item in sessionTextureMap)
		{
			textureMap.Add(item);
		}
		foreach (KeyValuePair<string, Vector4> item2 in sessionTextureSettingsMap)
		{
			textureSettingsMap.Add(item2);
		}
	}

	public override void OnStartClient()
	{
		StartCoroutine(LoadLevelTextures());
	}

	private IEnumerator LoadLevelTextures()
	{
		while (!LevelManager.IsLoaded)
		{
			yield return null;
		}
		CustomMaterialLoader[] array = UnityEngine.Object.FindObjectsOfType<CustomMaterialLoader>();
		foreach (CustomMaterialLoader customMaterialLoader in array)
		{
			StartCoroutine(customMaterialLoader.Load());
		}
		CustomTextureLoader[] array2 = UnityEngine.Object.FindObjectsOfType<CustomTextureLoader>();
		foreach (CustomTextureLoader customTextureLoader in array2)
		{
			StartCoroutine(customTextureLoader.Load());
		}
	}

	private void Update()
	{
		ImageResizer.Update();
	}

	private IEnumerator SetupTextureCoroutine(string source, bool requestTransparency)
	{
		if (textureMap.ContainsKey(source))
		{
			yield break;
		}
		string result;
		FileInfo fileInfo;
		try
		{
			if (!GamesManager.TryFindImagePath(source, out result))
			{
				throw new Exception();
			}
			fileInfo = new FileInfo(result);
		}
		catch
		{
			AddTextureMap(source, null);
			yield break;
		}
		string hash = HashCode.FileStamp(result).And(requestTransparency);
		string text = localCacheDir + hash + ".png";
		if (!File.Exists(text))
		{
			ImageResizer imageResizer = new ImageResizer(result, text, fileInfo.Length, requestTransparency);
			while (!imageResizer.isDone)
			{
				yield return null;
			}
			if (imageResizer.isError)
			{
				yield break;
			}
		}
		string path = Path.ChangeExtension(source, ".txt");
		if (!textureSettingsMap.ContainsKey(source) && File.Exists(path))
		{
			Vector4 value = new Vector4(1f, 1f, 0f, 0f);
			value.x = Settings.ParseFloat(GamesManager.ReadKey(path, "tiling_x"), value.x);
			value.y = Settings.ParseFloat(GamesManager.ReadKey(path, "tiling_y"), value.y);
			value.z = Settings.ParseFloat(GamesManager.ReadKey(path, "offset_x"), value.z);
			value.w = Settings.ParseFloat(GamesManager.ReadKey(path, "offset_y"), value.w);
			textureSettingsMap.Add(source, value);
			sessionTextureSettingsMap.Add(source, value);
		}
		AddTextureMap(source, hash);
	}

	private void AddTextureMap(string source, string hash)
	{
		if (!textureMap.ContainsKey(source))
		{
			textureMap.Add(source, hash);
			sessionTextureMap.Add(source, hash);
		}
	}

	public static RemoteTexture GetRemoteTexture(string source, bool cacheOnly = false, bool requestTransparency = false)
	{
		return new RemoteTexture(source, cacheOnly, requestTransparency);
	}

	public static TextureLoader GetTextureLoader(string path, bool requestTransparency = false)
	{
		return new TextureLoader(path, requestTransparency);
	}

	[Command(ignoreAuthority = true)]
	private void CmdRequestRemoteTexture(string path, bool requestTransparency)
	{
		PooledNetworkWriter writer = NetworkWriterPool.GetWriter();
		writer.WriteString(path);
		writer.WriteBoolean(requestTransparency);
		SendCommandInternal(typeof(RemoteTextureManager), "CmdRequestRemoteTexture", writer, 0, true);
		NetworkWriterPool.Recycle(writer);
	}

	public static void LoadRemoteUV(string source, ref Vector4 uv)
	{
		if (Instance.textureSettingsMap.ContainsKey(source))
		{
			uv = Instance.textureSettingsMap[source];
		}
	}

	public RemoteTextureManager()
	{
		InitSyncObject(textureMap);
		InitSyncObject(textureSettingsMap);
	}

	static RemoteTextureManager()
	{
		sessionTextureMap = new Dictionary<string, string>();
		sessionTextureSettingsMap = new Dictionary<string, Vector4>();
		RemoteCallHelper.RegisterCommandDelegate(typeof(RemoteTextureManager), "CmdRequestRemoteTexture", InvokeCmdCmdRequestRemoteTexture, true);
	}

	private void MirrorProcessed()
	{
	}

	private void CallCmdRequestRemoteTexture(string path, bool requestTransparency)
	{
		Instance.StartCoroutine(Instance.SetupTextureCoroutine(path, requestTransparency));
	}

	protected static void InvokeCmdCmdRequestRemoteTexture(NetworkBehaviour obj, NetworkReader reader, NetworkConnection senderConnection)
	{
		if (!NetworkServer.active)
		{
			Debug.LogError("Command CmdRequestRemoteTexture called on client.");
		}
		else
		{
			((RemoteTextureManager)obj).CallCmdRequestRemoteTexture(reader.ReadString(), reader.ReadBoolean());
		}
	}
}
