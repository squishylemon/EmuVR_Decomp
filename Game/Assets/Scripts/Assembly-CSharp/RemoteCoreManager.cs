using System;
using System.Collections;
using System.Collections.Generic;
using System.IO;
using System.Threading;
using Mirror;
using Mirror.RemoteCalls;
using UnityEngine;
using UnityEngine.Networking;

public class RemoteCoreManager : NetworkBehaviour
{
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

	public class RemoteCore
	{
		public bool isDone;

		public bool isError;

		private string crc;

		public string corePath;

		public RemoteCore(string coreName)
		{
			Instance.remoteCoreMap.Add(coreName, this);
			Instance.StartCoroutine(Process(coreName));
		}

		private IEnumerator Process(string coreName)
		{
			if (!Instance.coreCrcMap.ContainsKey(coreName))
			{
				Instance.CmdRequestRemoteCoreCRC(coreName);
			}
			string path = coresDir + coreName + ".dll";
			if (File.Exists(path))
			{
				if (!localCoreCrcMap.TryGetValue(coreName, out crc))
				{
					CRC32 crc32 = CRC32.ComputeHashAsync(path);
					while (!crc32.isDone)
					{
						yield return null;
					}
					crc = crc32.result;
					localCoreCrcMap.Add(coreName, crc);
				}
				while (!Instance.coreCrcMap.ContainsKey(coreName))
				{
					yield return null;
				}
				string value;
				if (Instance.coreCrcMap.TryGetValue(coreName, out value) && !string.IsNullOrEmpty(value) && crc == value)
				{
					corePath = "cores\\" + coreName + ".dll";
					isDone = true;
					yield break;
				}
			}
			while (!Instance.coreCrcMap.ContainsKey(coreName))
			{
				yield return null;
			}
			crc = Instance.coreCrcMap[coreName];
			if (string.IsNullOrEmpty(crc))
			{
				string text = "Core Sync Error: Could not detect core on host. Please check the host's own log panel to know more. (" + coreName + ")";
				Debug.Log(text);
				NetworkManager.NetworkLog(text);
			}
			else
			{
				LoadCRCWhitelist();
				if (!crcWhitelist.Contains(crc) && !crcWhitelistIsLoaded)
				{
					while (!crcWhitelistIsLoaded)
					{
						yield return null;
					}
					if (!crcWhitelist.Contains(crc))
					{
						string text2 = "Core Sync Error: \"" + crc + "\" was not found in the whitelist. The host has an outdated core, ask them to update it. (" + coreName + ")";
						Debug.Log(text2);
						NetworkManager.NetworkLog(text2);
						NetworkManager.NetworkLog("Core Sync Error: \"" + crc + "\" was not found in the whitelist. Your core is outdated, try updating it. (" + coreName + ")", true, 0);
						goto IL_0814;
					}
				}
				string cachedPath = remoteCacheDir + coreName + "_" + crc + ".dll";
				if (File.Exists(cachedPath))
				{
					goto IL_07cb;
				}
				if (!Instance.coreMap.Contains(coreName))
				{
					Instance.CmdRequestRemoteCore(coreName);
				}
				while (!Instance.coreMap.Contains(coreName))
				{
					yield return null;
				}
				NetworkManager.NetworkLog("Core Sync: Getting " + coreName + " from host.");
				string url = string.Format("http://{0}:{1}/Saved Data/Cache/Local/{2}_{3}.zip", NetworkManager.Address, NetworkManager.Port, coreName, crc);
				byte[] buffer = null;
				bool success = false;
				string requestError = string.Empty;
				for (int i = 0; i < 10; i++)
				{
					UnityWebRequest webRequest = new UnityWebRequest(url, "GET");
					webRequest.downloadHandler = new DownloadHandlerBuffer();
					webRequest.SendWebRequest();
					while (!webRequest.isDone)
					{
						yield return null;
					}
					if (webRequest.isNetworkError || webRequest.isHttpError)
					{
						requestError = webRequest.error;
						continue;
					}
					buffer = webRequest.downloadHandler.data;
					success = true;
					break;
				}
				if (!success)
				{
					string text3 = "Core Sync Error: Core could not be downloaded. (" + requestError + ") (" + coreName + ")";
					Debug.Log(text3);
					NetworkManager.NetworkLog(text3);
					NetworkManager.NetworkLog(string.Format("Core Sync Error: Core could not be downloaded. Check your firewall settings and TCP port {0} forwarding. ({1}) ({2})", NetworkManager.Port, requestError, coreName), true, 0);
				}
				else
				{
					int zipResult = -10;
					new Thread(() =>
					{
						zipResult = lzip.extract_entry(null, coreName + ".dll", cachedPath, buffer);
					}).Start();
					while (zipResult == -10)
					{
						yield return null;
					}
					buffer = null;
					if (zipResult != 1)
					{
						string text4 = "Core Sync Error: Could not extract compressed core. (" + coreName + ")";
						Debug.Log(text4);
						NetworkManager.NetworkLog(text4);
					}
					else
					{
						CRC32 crc32 = CRC32.ComputeHashAsync(cachedPath);
						while (!crc32.isDone)
						{
							yield return null;
						}
						if (!string.IsNullOrEmpty(crc32.result) && !(crc != crc32.result))
						{
							goto IL_07cb;
						}
						string text5 = "Error: Mismatching core CRC from server.\n " + crc + " vs " + crc32.result + " (" + coreName + ")";
						Debug.Log(text5);
						NetworkManager.NetworkLog(text5);
						File.Delete(cachedPath);
					}
				}
			}
			goto IL_0814;
			IL_0814:
			isError = true;
			isDone = true;
			yield break;
			IL_07cb:
			corePath = "../Saved Data/Cache/Remote/" + coreName + "_" + crc + ".dll";
			isDone = true;
		}
	}

	private static RemoteCoreManager Instance;

	private static string localCacheDir;

	private static string remoteCacheDir;

	private static string coresDir;

	private static string crcWhitelistPath;

	private static string crcWhitelist;

	private static bool crcWhitelistIsLoaded;

	private static string retroarchCrc;

	private static List<string> processingCRCList;

	private static List<string> processingZipList;

	private readonly SyncDictionaryString coreCrcMap = new SyncDictionaryString();

	private static Dictionary<string, string> sessionCoreCrcMap;

	private readonly SyncListString coreMap = new SyncListString();

	private static List<string> sessionCoreMap;

	private readonly Dictionary<string, RemoteCore> remoteCoreMap = new Dictionary<string, RemoteCore>();

	private static Dictionary<string, string> localCoreCrcMap;

	private void Awake()
	{
		Instance = this;
		if (string.IsNullOrEmpty(localCacheDir))
		{
			string fullPath = Path.GetFullPath("Saved Data\\Cache");
			localCacheDir = fullPath + "\\Local\\";
			remoteCacheDir = fullPath + "\\Remote\\";
			coresDir = Path.GetFullPath("Retroarch\\cores\\");
			crcWhitelistPath = localCacheDir + "corecrc.txt";
		}
	}

	public override void OnStartServer()
	{
		foreach (KeyValuePair<string, string> item in sessionCoreCrcMap)
		{
			coreCrcMap.Add(item.Key, item.Value);
		}
		foreach (string item2 in sessionCoreMap)
		{
			coreMap.Add(item2);
		}
	}

	public override void OnStartClient()
	{
		if (base.isClientOnly)
		{
			StartCoroutine(RequestRetroarchCRC());
		}
	}

	private IEnumerator SetupCoreCRCCoroutine(string coreName)
	{
		if (!coreCrcMap.ContainsKey(coreName) && !processingCRCList.Contains(coreName))
		{
			processingCRCList.Add(coreName);
			CRC32 crc32 = CRC32.ComputeHashAsync(coresDir + coreName + ".dll");
			while (!crc32.isDone)
			{
				yield return null;
			}
			AddCoreCrcMap(coreName, crc32.result);
		}
	}

	private IEnumerator SetupCoreCoroutine(string coreName)
	{
		string value;
		while (!coreCrcMap.TryGetValue(coreName, out value))
		{
			yield return null;
		}
		string sourcePath = coresDir + coreName + ".dll";
		string destinationPath = localCacheDir + coreName + "_" + value + ".zip";
		if (processingZipList.Contains(destinationPath))
		{
			yield break;
		}
		long num = 0L;
		try
		{
			num = new FileInfo(sourcePath).Length;
		}
		catch (Exception)
		{
		}
		if (num > 60000000 && !coreName.StartsWith("fbneo") && !coreName.StartsWith("fbalpha"))
		{
			string text = "Core Sync Error: Core file is too large. (" + coreName + ")";
			Debug.Log(text);
			NetworkManager.NetworkLog(text);
		}
		else if (num > 0 && !File.Exists(destinationPath))
		{
			processingZipList.Add(destinationPath);
			int zipResult = -10;
			new Thread(() =>
			{
				zipResult = lzip.compress_File(9, destinationPath + ".tmp", sourcePath);
			}).Start();
			while (zipResult == -10)
			{
				yield return null;
			}
			if (zipResult == 1)
			{
				File.Move(destinationPath + ".tmp", destinationPath);
			}
			else
			{
				Debug.Log(string.Format("Error: Could not compress core ({0}). ({1})", zipResult, coreName));
			}
		}
		AddCoreMap(coreName);
	}

	private void AddCoreCrcMap(string coreName, string crc)
	{
		if (!coreCrcMap.ContainsKey(coreName))
		{
			coreCrcMap.Add(coreName, crc);
			sessionCoreCrcMap.Add(coreName, crc);
		}
	}

	private void AddCoreMap(string coreName)
	{
		if (!coreMap.Contains(coreName))
		{
			coreMap.Add(coreName);
			sessionCoreMap.Add(coreName);
		}
	}

	public static RemoteCore GetRemoteCore(string coreName)
	{
		RemoteCore value;
		if (Instance.remoteCoreMap.TryGetValue(coreName, out value))
		{
			return value;
		}
		return new RemoteCore(coreName);
	}

	[Command(ignoreAuthority = true)]
	private void CmdRequestRemoteCoreCRC(string coreName)
	{
		PooledNetworkWriter writer = NetworkWriterPool.GetWriter();
		writer.WriteString(coreName);
		SendCommandInternal(typeof(RemoteCoreManager), "CmdRequestRemoteCoreCRC", writer, 0, true);
		NetworkWriterPool.Recycle(writer);
	}

	[Command(ignoreAuthority = true)]
	private void CmdRequestRemoteCore(string coreName)
	{
		PooledNetworkWriter writer = NetworkWriterPool.GetWriter();
		writer.WriteString(coreName);
		SendCommandInternal(typeof(RemoteCoreManager), "CmdRequestRemoteCore", writer, 0, true);
		NetworkWriterPool.Recycle(writer);
	}

	public static void LoadCRCWhitelist()
	{
		if (crcWhitelist == null)
		{
			if (File.Exists(crcWhitelistPath))
			{
				crcWhitelist = File.ReadAllText(crcWhitelistPath);
			}
			else
			{
				crcWhitelist = string.Empty;
			}
			CoroutineManager.Start(LoadCRCWhitelistCoroutine());
		}
	}

	private static IEnumerator LoadCRCWhitelistCoroutine()
	{
		int result = ((!string.IsNullOrEmpty(crcWhitelist)) ? 1 : 0);
		for (int i = 0; i < 10; i++)
		{
			UnityWebRequest webRequest = new UnityWebRequest(Settings.CRCWhitelistURL, "GET");
			webRequest.downloadHandler = new DownloadHandlerBuffer();
			webRequest.SendWebRequest();
			while (!webRequest.isDone)
			{
				yield return null;
			}
			if (webRequest.isNetworkError || webRequest.isHttpError)
			{
				yield return new WaitForSeconds(1f);
				continue;
			}
			crcWhitelist = webRequest.downloadHandler.text;
			File.WriteAllBytes(crcWhitelistPath, webRequest.downloadHandler.data);
			result = 2;
			break;
		}
		crcWhitelistIsLoaded = true;
		if (result < 2)
		{
			string text = "Core Sync Warning: Core CRC whitelist database could not be " + ((result == 0) ? "downloaded." : "updated.");
			Debug.Log(text);
			NetworkManager.NetworkLog(text);
		}
	}

	private IEnumerator RequestRetroarchCRC()
	{
		CoroutineManager.Start(LoadRetroarchCRC());
		while (string.IsNullOrEmpty(retroarchCrc) || retroarchCrc == "Loading" || !SessionPlayer.IsReady)
		{
			yield return null;
		}
		CmdMatchRetroarchCRC(retroarchCrc, SessionPlayer.LocalPlayer.playerIndex);
	}

	private static IEnumerator LoadRetroarchCRC()
	{
		if (!string.IsNullOrEmpty(retroarchCrc))
		{
			yield break;
		}
		retroarchCrc = "Loading";
		string fullPath = Path.GetFullPath("Retroarch\\retroarch.exe");
		if (File.Exists(fullPath))
		{
			CRC32 crc32 = CRC32.ComputeHashAsync(fullPath);
			while (!crc32.isDone)
			{
				yield return null;
			}
			retroarchCrc = crc32.result.ToUpper().DefaultIfEmpty("Not found");
		}
		else
		{
			retroarchCrc = "Not found";
		}
	}

	[Command(ignoreAuthority = true)]
	private void CmdMatchRetroarchCRC(string crc, int playerIndex)
	{
		PooledNetworkWriter writer = NetworkWriterPool.GetWriter();
		writer.WriteString(crc);
		writer.WritePackedInt32(playerIndex);
		SendCommandInternal(typeof(RemoteCoreManager), "CmdMatchRetroarchCRC", writer, 0, true);
		NetworkWriterPool.Recycle(writer);
	}

	private static IEnumerator MatchRetroarchCRCCoroutine(string crc, int playerIndex)
	{
		CoroutineManager.Start(LoadRetroarchCRC());
		while (string.IsNullOrEmpty(retroarchCrc) || retroarchCrc == "Loading")
		{
			yield return null;
		}
		string text = "Client";
		SessionPlayer value;
		if (SessionPlayer.Players.TryGetValue(playerIndex, out value))
		{
			text = value.playerName;
		}
		if (retroarchCrc != crc || retroarchCrc == "Not found")
		{
			NetworkManager.NetworkLog("Mismatching RetroArch version.\n(You: \"" + retroarchCrc + "\" / " + text + ": \"" + crc + "\")");
			NetworkManager.NetworkLog("Mismatching RetroArch version.\n(Host: \"" + retroarchCrc + "\" / You: \"" + crc + "\")", true, playerIndex);
		}
	}

	public RemoteCoreManager()
	{
		InitSyncObject(coreCrcMap);
		InitSyncObject(coreMap);
	}

	static RemoteCoreManager()
	{
		processingCRCList = new List<string>();
		processingZipList = new List<string>();
		sessionCoreCrcMap = new Dictionary<string, string>();
		sessionCoreMap = new List<string>();
		localCoreCrcMap = new Dictionary<string, string>();
		RemoteCallHelper.RegisterCommandDelegate(typeof(RemoteCoreManager), "CmdRequestRemoteCoreCRC", InvokeCmdCmdRequestRemoteCoreCRC, true);
		RemoteCallHelper.RegisterCommandDelegate(typeof(RemoteCoreManager), "CmdRequestRemoteCore", InvokeCmdCmdRequestRemoteCore, true);
		RemoteCallHelper.RegisterCommandDelegate(typeof(RemoteCoreManager), "CmdMatchRetroarchCRC", InvokeCmdCmdMatchRetroarchCRC, true);
	}

	private void MirrorProcessed()
	{
	}

	private void CallCmdRequestRemoteCoreCRC(string coreName)
	{
		Instance.StartCoroutine(Instance.SetupCoreCRCCoroutine(coreName));
	}

	protected static void InvokeCmdCmdRequestRemoteCoreCRC(NetworkBehaviour obj, NetworkReader reader, NetworkConnection senderConnection)
	{
		if (!NetworkServer.active)
		{
			Debug.LogError("Command CmdRequestRemoteCoreCRC called on client.");
		}
		else
		{
			((RemoteCoreManager)obj).CallCmdRequestRemoteCoreCRC(reader.ReadString());
		}
	}

	private void CallCmdRequestRemoteCore(string coreName)
	{
		Instance.StartCoroutine(Instance.SetupCoreCoroutine(coreName));
	}

	protected static void InvokeCmdCmdRequestRemoteCore(NetworkBehaviour obj, NetworkReader reader, NetworkConnection senderConnection)
	{
		if (!NetworkServer.active)
		{
			Debug.LogError("Command CmdRequestRemoteCore called on client.");
		}
		else
		{
			((RemoteCoreManager)obj).CallCmdRequestRemoteCore(reader.ReadString());
		}
	}

	private void CallCmdMatchRetroarchCRC(string crc, int playerIndex)
	{
		StartCoroutine(MatchRetroarchCRCCoroutine(crc, playerIndex));
	}

	protected static void InvokeCmdCmdMatchRetroarchCRC(NetworkBehaviour obj, NetworkReader reader, NetworkConnection senderConnection)
	{
		if (!NetworkServer.active)
		{
			Debug.LogError("Command CmdMatchRetroarchCRC called on client.");
		}
		else
		{
			((RemoteCoreManager)obj).CallCmdMatchRetroarchCRC(reader.ReadString(), reader.ReadPackedInt32());
		}
	}
}
