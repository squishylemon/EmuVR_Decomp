using System;
using System.Collections;
using System.Collections.Generic;
using System.Diagnostics;
using System.IO;
using System.Linq;
using System.Reflection;
using System.Text;
using System.Text.RegularExpressions;
using Mirror;
using Newtonsoft.Json;
using Newtonsoft.Json.Serialization;
using UnityEngine;
using UnityEngine.Networking;
using UnityEngine.Rendering;

public class PropManager : MonoBehaviour
{
	[Serializable]
	private class PropsCache
	{
		public static int VERSION = 1;

		public int version;

		public string hash;

		public Dictionary<string, Prop> ugcs = new Dictionary<string, Prop>();
	}

	private class SkipEmptyStringContractResolver : DefaultContractResolver
	{
		protected override JsonProperty CreateProperty(MemberInfo member, MemberSerialization memberSerialization)
		{
			JsonProperty property = base.CreateProperty(member, memberSerialization);
			if (property.PropertyType == typeof(string))
			{
				property.ShouldSerialize = (object instance) => !string.IsNullOrWhiteSpace((string)property.ValueProvider.GetValue(instance));
			}
			return property;
		}
	}

	private class PropSyncResolver : SkipEmptyStringContractResolver
	{
		protected override JsonProperty CreateProperty(MemberInfo member, MemberSerialization memberSerialization)
		{
			JsonProperty jsonProperty = base.CreateProperty(member, memberSerialization);
			if (member.Name.EqualsIgnoreCase("tab"))
			{
				jsonProperty.Ignored = false;
			}
			else if (member.Name.EqualsIgnoreCase("notes"))
			{
				jsonProperty.Ignored = true;
			}
			return jsonProperty;
		}
	}

	private static PropManager Instance;

	private static Transform PrefabsContainer;

	public static bool IsReady;

	public static bool HasUGC;

	private const string ugcFolder = "Custom\\UGC\\";

	private const string relCacheFolder = "Cache\\";

	private const string localCacheFolder = "Saved Data\\Cache\\Local\\";

	private const string cacheFolder = "Custom\\UGC\\Cache\\";

	private const string ugcLogPath = "Custom\\UGC\\Cache\\log.txt";

	private const string propsCachePath = "Custom\\UGC\\Cache\\cache";

	private static List<Prop> props = new List<Prop>();

	private static List<Prop> defaultProps = new List<Prop>();

	private static Dictionary<Guid, Prop> guidProps = new Dictionary<Guid, Prop>();

	private static Dictionary<string, Prop> localHashProps = new Dictionary<string, Prop>();

	private static Dictionary<string, Prop> sessionHashProps = new Dictionary<string, Prop>();

	private static Dictionary<string, List<Prop>> filters = new Dictionary<string, List<Prop>>();

	private static Dictionary<string, Dictionary<string, Prop>> dictionaries = new Dictionary<string, Dictionary<string, Prop>>();

	public static Dictionary<string, List<GameObject>> spawnedHashes = new Dictionary<string, List<GameObject>>();

	private static Dictionary<string, float> prunedHashes = new Dictionary<string, float>();

	private static List<CoroutineManager.Job> loadingJobs = new List<CoroutineManager.Job>();

	private static List<CoroutineManager.Job> activeLoadingJobs = new List<CoroutineManager.Job>();

	private static string[] materialOverrideNames = new string[3] { "Standard", "Standard (Specular setup)", "Autodesk Interactive" };

	private static Dictionary<string, Material> materialOverrides = new Dictionary<string, Material>();

	private static Dictionary<Material, Material> checkedMaterials = new Dictionary<Material, Material>();

	private static List<Renderer> renderers = new List<Renderer>();

	private static List<Collider> colliders = new List<Collider>();

	private static List<BoxCollider> boxColliders = new List<BoxCollider>();

	private static List<MeshCollider> meshColliders = new List<MeshCollider>();

	private static List<AudioSource> audioSources = new List<AudioSource>();

	private static List<ReflectionProbe> reflectionProbes = new List<ReflectionProbe>();

	private static List<Light> lights = new List<Light>();

	private static Dictionary<string, Type> legacyModuleTypes;

	private static Dictionary<string, FieldInfo> legacyModuleFields;

	private static Dictionary<string, Prop> foundMedia = new Dictionary<string, Prop>();

	private static Dictionary<string, string> localMediaBackup = new Dictionary<string, string>();

	private static Dictionary<AudioClip, AudioClip> ambisonicClips = new Dictionary<AudioClip, AudioClip>();

	private static HashSet<string> loadingPaths = new HashSet<string>();

	private static HashSet<string> downloadingThumbs = new HashSet<string>();

	private static HashSet<string> encodingThumbs = new HashSet<string>();

	private static bool isLoadingDuplicate;

	private static List<string> duplicatesToCache = new List<string>();

	private static PropsCache propsCache;

	private static PropsCache localPropsCache;

	private static JsonSerializerSettings jsonSettings;

	private static JsonSerializerSettings syncJsonSettings;

	private static Prop GenericSystem;

	private static Prop GenericMedium;

	private static Prop CD;

	private static List<string> cdMedia = new List<string>();

	private static Texture2D thumbnail404;

	private static WaitForSecondsRealtime pruneWait = new WaitForSecondsRealtime(0.1f);

	private static bool logFailed = false;

	public static List<Prop> Props
	{
		get
		{
			return props;
		}
	}

	public static void StaticInit()
	{
		CoroutineManager.Start(Init());
	}

	public static IEnumerator Init()
	{
		Instance = new GameObject("PropManager").AddComponent<PropManager>();
		PrefabsContainer = new GameObject("Prefabs Container").transform;
		PrefabsContainer.parent = Instance.transform;
		PrefabsContainer.gameObject.SetActive(false);
		UnityEngine.Object.DontDestroyOnLoad(Instance.gameObject);
		Directory.CreateDirectory("Custom\\UGC\\");
		Directory.CreateDirectory("Custom\\UGC\\Cache\\");
		Directory.CreateDirectory("Saved Data\\Cache\\Local\\");
		File.Delete("Custom\\UGC\\Cache\\log.txt");
		foreach (string item in Directory.EnumerateFiles("Custom\\UGC\\Cache\\", "*.tmp"))
		{
			File.Delete(item);
		}
		if (File.Exists("Custom\\UGC\\Cache\\clear_cache.txt"))
		{
			foreach (string item2 in Directory.EnumerateFiles("Custom\\UGC\\Cache\\", "*.ugc"))
			{
				File.Delete(item2);
			}
		}
		thumbnail404 = Resources.Load<Texture2D>("Textures/Inventory/Thumbnail_404");
		Assembly assembly = Assembly.LoadFile(Path.GetFullPath(Path.Combine(Application.streamingAssetsPath, "LegacyModules.dll")));
		legacyModuleTypes = new Dictionary<string, Type>
		{
			{
				"WIGUTextureLoader",
				assembly.GetType("WIGUTextureLoader")
			},
			{
				"WIGURetroarchOptions",
				assembly.GetType("WIGURetroarchOptions")
			}
		};
		legacyModuleFields = new Dictionary<string, FieldInfo>
		{
			{
				"path",
				legacyModuleTypes["WIGUTextureLoader"].GetField("path")
			},
			{
				"renderersToEdit",
				legacyModuleTypes["WIGUTextureLoader"].GetField("renderersToEdit")
			},
			{
				"retroarchOptions",
				legacyModuleTypes["WIGURetroarchOptions"].GetField("retroarchOptions")
			},
			{
				"retroarchCoreOptions",
				legacyModuleTypes["WIGURetroarchOptions"].GetField("retroarchCoreOptions")
			}
		};
		jsonSettings = new JsonSerializerSettings();
		jsonSettings.Formatting = Formatting.Indented;
		jsonSettings.NullValueHandling = NullValueHandling.Ignore;
		jsonSettings.DefaultValueHandling = DefaultValueHandling.Ignore;
		jsonSettings.ReferenceLoopHandling = ReferenceLoopHandling.Ignore;
		jsonSettings.ContractResolver = new SkipEmptyStringContractResolver();
		syncJsonSettings = new JsonSerializerSettings(jsonSettings);
		syncJsonSettings.ContractResolver = new PropSyncResolver();
		if (File.Exists("Custom\\UGC\\Cache\\cache"))
		{
			propsCache = LoadPropsCache();
		}
		if (propsCache == null || propsCache.version != PropsCache.VERSION)
		{
			propsCache = new PropsCache
			{
				version = PropsCache.VERSION
			};
		}
		List<string> list = (from prop in propsCache.ugcs
			where !File.Exists("Custom\\UGC\\" + prop.Key)
			select prop.Key).ToList();
		foreach (string item3 in list)
		{
			propsCache.ugcs.Remove(item3);
		}
		if (list.Count > 0)
		{
			SavePropsCache();
		}
		string[] array = materialOverrideNames;
		foreach (string text in array)
		{
			materialOverrides.Add(text, new Material(Shader.Find("Instancing/" + text)));
		}
		Log(string.Format("[ {0:yyyy-MM-dd HH:mm:ss} ]\r\n", DateTime.Now));
		foreach (GameObject @object in InventoryDatabase.Instance.Objects)
		{
			defaultProps.Add(new Prop
			{
				tab = "Objects",
				prefab = @object
			});
		}
		foreach (GameObject screen in InventoryDatabase.Instance.Screens)
		{
			defaultProps.Add(new Prop
			{
				has_screen = true,
				tab = "Screens",
				prefab = screen
			});
		}
		foreach (GameSystem system in InventoryDatabase.Instance.Systems)
		{
			string text2 = system.systemName.Split('|')[0];
			defaultProps.Add(new Prop
			{
				name = text2,
				media = system.systemName,
				is_system = true,
				has_media_socket = true,
				has_av_plug = true,
				tab = "Systems",
				prefab = system.gameObject
			});
		}
		foreach (GameMedium medium in InventoryDatabase.Instance.Media)
		{
			Socket componentInChildren = medium.GetComponentInChildren<Socket>();
			string text3 = (((object)componentInChildren != null) ? componentInChildren.typeData : null);
			defaultProps.Add(new Prop
			{
				name = text3 + " (Media)",
				media = text3,
				is_media = true,
				has_media_socket = true,
				tab = "Media",
				prefab = medium.gameObject
			});
		}
		Dictionary<Mesh, int> dictionary = new Dictionary<Mesh, int>();
		foreach (Prop defaultProp in defaultProps)
		{
			defaultProp.path = (defaultProp.name = (defaultProp.hash = (defaultProp.id = defaultProp.name.DefaultIfEmpty(defaultProp.prefab.name))));
			defaultProp.type = defaultProp.tab.TrimEnd('s');
			defaultProp.guid = defaultProp.prefab.GetComponent<NetworkIdentity>().assetId;
			defaultProp.state = 2f;
			defaultProp.prefab.GetComponentsInChildren(meshColliders);
			HashSet<Mesh> hashSet = new HashSet<Mesh>(from x in meshColliders
				where (bool)x.sharedMesh && !x.isTrigger
				select x.sharedMesh);
			CableSocket[] componentsInChildren = defaultProp.prefab.GetComponentsInChildren<CableSocket>();
			defaultProp.prefab.GetComponentsInChildren(renderers);
			foreach (Renderer renderer in renderers)
			{
				MeshRenderer obj = renderer as MeshRenderer;
				object obj2;
				if ((object)obj == null)
				{
					obj2 = null;
				}
				else
				{
					MeshFilter component = obj.GetComponent<MeshFilter>();
					obj2 = (((object)component != null) ? component.sharedMesh : null);
				}
				if (obj2 == null)
				{
					SkinnedMeshRenderer obj3 = renderer as SkinnedMeshRenderer;
					obj2 = (((object)obj3 != null) ? obj3.sharedMesh : null);
				}
				Mesh mesh = (Mesh)obj2;
				if (mesh == null)
				{
					continue;
				}
				int value;
				if (dictionary.TryGetValue(mesh, out value))
				{
					defaultProp.polycount += value;
					continue;
				}
				if (!mesh.isReadable)
				{
					dictionary[mesh] = 0;
					continue;
				}
				bool flag = componentsInChildren.Any((CableSocket s) =>
				{
					Transform obj6 = renderer.transform;
					GameObject plugObject = s.plugObject;
					return obj6.IsChildOf(((object)plugObject != null) ? plugObject.transform : null);
				});
				int num2 = ((!(!renderer.enabled | flag)) ? (mesh.triangles.Length / 3) : 0);
				defaultProp.polycount += num2;
				dictionary[mesh] = num2;
				if (!Application.isEditor && !renderer.name.StartsWithIgnoreCase("screen_mesh") && !mesh.hideFlags.HasFlag(HideFlags.HideInInspector) && !hashSet.Contains(mesh))
				{
					mesh.UploadMeshData(true);
				}
			}
		}
		dictionary.Clear();
		GenericSystem = defaultProps.Find((Prop item) => item.is_system && item.media == "Generic");
		GenericMedium = defaultProps.Find((Prop item) => item.is_media && item.media == "Generic");
		CD = defaultProps.Find((Prop item) => item.media == "CD");
		GenericSystem.guid = GenericSystem.prefab.GetComponent<NetworkIdentity>().assetId;
		GenericMedium.guid = GenericMedium.prefab.GetComponent<NetworkIdentity>().assetId;
		CD.guid = CD.prefab.GetComponent<NetworkIdentity>().assetId;
		List<string> ugcFiles = (from f in Directory.EnumerateFiles("Custom\\UGC\\", "*.ugc", SearchOption.AllDirectories)
			where f.EndsWithIgnoreCase(".ugc") && !f.Contains("\\__") && !f.StartsWithIgnoreCase("Custom\\UGC\\Cache\\")
			select f.Replace("Custom\\UGC\\", "")).ToList();
		Dictionary<string, long> toCacheList = new Dictionary<string, long>();
		foreach (string item4 in ugcFiles)
		{
			try
			{
				FileInfo fileInfo = new FileInfo("Custom\\UGC\\" + item4);
				long length = fileInfo.Length;
				string arg = fileInfo.LastWriteTimeUtc.ToString("yyyyMMddHHmmss");
				string stampA = string.Format("{0}{1}", arg, length);
				Prop value2;
				if (!propsCache.ugcs.TryGetValue(item4, out value2) || !IsStampMatch(stampA, value2.stamp) || (!GameManager.isHeadless && !string.IsNullOrWhiteSpace(value2.hash) && !File.Exists("Saved Data\\Cache\\Local\\" + value2.hash + ".png")))
				{
					toCacheList.Add(item4, length);
				}
			}
			catch
			{
			}
		}
		LoadingProgressManager.SetLoadingList(toCacheList);
		Log("[ " + ((toCacheList.Count > 0) ? "Caching UGC..." : "Loading UGC Cache") + " ]\r\n");
		Stopwatch stopwatch = Stopwatch.StartNew();
		Application.logMessageReceivedThreaded += DuplicateBundleCheck;
		List<CoroutineManager.Job> jobs = new List<CoroutineManager.Job>();
		foreach (string path in ugcFiles)
		{
			CoroutineManager.Job job = CoroutineManager.StartJob(Load(path, false), (Exception ex) =>
			{
				Log("Error loading UGC at \"" + path + "\"");
				Log(ex.Message);
				Log(ex.StackTrace);
				if (Application.isEditor)
				{
					UnityEngine.Debug.LogException(ex);
				}
			});
			if (!job.isDone)
			{
				yield return null;
			}
			jobs.Add(job);
		}
		while (jobs.Any((CoroutineManager.Job job2) => !job2.isDone))
		{
			yield return null;
		}
		foreach (string path2 in duplicatesToCache)
		{
			CoroutineManager.Job job = CoroutineManager.StartJob(Load(path2, false), (Exception ex) =>
			{
				Log("Error loading UGC at \"" + path2 + "\"");
				Log(ex.Message);
				Log(ex.StackTrace);
				if (Application.isEditor)
				{
					UnityEngine.Debug.LogException(ex);
				}
			});
			while (!job.isDone)
			{
				yield return null;
			}
		}
		duplicatesToCache.Clear();
		Application.logMessageReceivedThreaded -= DuplicateBundleCheck;
		if (toCacheList.Count > 0)
		{
			Log(string.Format("\r\n[ Caching Complete ]\r\n\r\nCached files: {0}\r\nElapsed time: {1:#,0.#} seconds\r\n\r\n", toCacheList.Count, (float)stopwatch.ElapsedMilliseconds / 1000f));
		}
		props = defaultProps.ToList();
		props.AddRange(propsCache.ugcs.Values);
		props.RemoveAll((Prop item) => item.hash == null);
		List<Prop> source = (from x in props
			orderby x.date, x.stamp
			select x).Reverse().ToList();
		localHashProps = (from x in source
			group x by x.hash into x
			select x.FirstOrDefault()).ToDictionary((Prop x) => x.hash);
		sessionHashProps = localHashProps.ToDictionary((KeyValuePair<string, Prop> item) => item.Key, (KeyValuePair<string, Prop> item) => item.Value);
		List<Prop> list2 = (from x in source
			group x by x.id).SelectMany((IGrouping<string, Prop> g) => g.Skip(1)).ToList();
		HashSet<Prop> dupesSet = new HashSet<Prop>(defaultProps.Concat(list2));
		List<Prop> list3 = (from x in (from x in source
				group x by x.guid).SelectMany((IGrouping<Guid, Prop> g) => g.Skip(1))
			where !dupesSet.Contains(x)
			select x).ToList();
		foreach (Prop dupe in list2)
		{
			Log("Ignoring duplicate UGC: \"" + dupe.path + "\" has the same ID \"" + dupe.id.Substring(4) + "\" as the newer file \"" + source.First((Prop prop) => prop.id == dupe.id).path + "\"");
		}
		foreach (Prop dupe2 in list3)
		{
			Log(string.Format("Ignoring duplicate UGC: \"{0}\" has the same GUID \"{1}\" as the newer file \"{2}\"", dupe2.path, dupe2.guid, source.First((Prop prop) => prop.guid == dupe2.guid).path));
		}
		dupesSet = new HashSet<Prop>(list2.Concat(list3));
		props.RemoveAll((Prop item) => dupesSet.Contains(item));
		foreach (Prop prop in props)
		{
			if (!prop.is_media)
			{
				continue;
			}
			string[] array2 = prop.media.Split('>');
			if (array2.Length <= 1 || string.IsNullOrWhiteSpace(array2[1]))
			{
				continue;
			}
			prop.media = array2[0];
			foreach (Prop prop2 in props)
			{
				if (prop2.is_system)
				{
					string[] source2 = prop2.media.Split('|');
					if (source2.Contains(array2[1]) && !source2.Contains(array2[0]))
					{
						prop2.media = prop2.media + "|" + array2[0];
					}
				}
			}
		}
		Log("\r\n");
		foreach (Prop value3 in propsCache.ugcs.Values)
		{
			if (string.IsNullOrWhiteSpace(value3.hash))
			{
				Log("\r\nInvalid UGC File:    " + value3.path + "\r\nError:               " + value3.notes + "\r\n");
				continue;
			}
			Log("\r\nUGC:        " + value3.name + "\r\nAuthor:     " + value3.author + "\r\nType:       " + value3.type + "\r\nID:         " + value3.id.Replace("ugc_", "") + "\r\nFile:       " + value3.path + "\r\n" + string.Format("Polycount:  {0:#,0}\r\n", value3.polycount) + string.Format("Size:       {0:#,0.##} MB\r\n", (double)value3.size / 1048576.0) + "Date:       " + value3.date + "\r\n" + ((!string.IsNullOrEmpty(value3.media)) ? ("Media:      " + value3.media + "\r\n") : null) + string.Format("UGC KIT:    {0}\r\n", value3.ugc_kit) + ((!string.IsNullOrEmpty(value3.notes)) ? ("Notes:      " + value3.notes + "\r\n") : null));
		}
		Log("\r\n\r\n");
		propsCache.ugcs = props.ToDictionary((Prop item) => item.path);
		localPropsCache = propsCache;
		SetupPropsCache();
		if (ugcFiles.Count == 0)
		{
			try
			{
				File.Delete("Custom\\UGC\\Cache\\log.txt");
			}
			catch
			{
			}
		}
		stopwatch.Stop();
		IsReady = true;
		CoroutineManager.Start(PruneCoroutine());
	}

	public static IEnumerator LoadByHashes(List<string> hashes, int concurrent = int.MaxValue)
	{
		List<string> toLoadList = new List<string>();
		Dictionary<string, long> dictionary = new Dictionary<string, long>();
		foreach (string hash2 in hashes)
		{
			Prop value;
			dictionaries["_hashes_props"].TryGetValue(hash2, out value);
			if ((bool)value && value.prefab == null)
			{
				dictionary.Add(value.path, value.size);
				toLoadList.Add(value.hash);
			}
		}
		LoadingProgressManager.SetLoadingList(dictionary, 1);
		if (toLoadList.Count == 0)
		{
			yield break;
		}
		yield return null;
		List<string> list = spawnedHashes.Select((KeyValuePair<string, List<GameObject>> item) => item.Key).Concat(prunedHashes.Select((KeyValuePair<string, float> item) => item.Key)).ToList();
		Dictionary<string, Prop> dictionary2 = sessionHashProps.Where((KeyValuePair<string, Prop> item) => hashes.Contains(item.Key)).ToDictionary((KeyValuePair<string, Prop> item) => item.Value.id, (KeyValuePair<string, Prop> item) => item.Value);
		foreach (string item in list)
		{
			Prop value2;
			Prop value3;
			if (sessionHashProps.TryGetValue(item, out value2) && value2.IsUGC && dictionary2.TryGetValue(value2.id, out value3) && value2.hash != value3.hash)
			{
				spawnedHashes.Remove(value2.hash);
				prunedHashes.Remove(value2.hash);
				NetworkManager.UnregisterProp(value2);
				SessionPlayer.SetPropState(value2, 1f);
				UnityEngine.Object.Destroy(value2.prefab);
				AssetBundle bundle = value2.bundle;
				if ((object)bundle != null)
				{
					bundle.Unload(true);
				}
			}
		}
		AbortLoadingJobs();
		concurrent = Math.Max(1, concurrent);
		NetworkConnection connection = NetworkClient.connection;
		foreach (string hash in toLoadList)
		{
			while (activeLoadingJobs.Count((CoroutineManager.Job j) => !j.isDone) >= concurrent)
			{
				if (connection != NetworkClient.connection)
				{
					AbortLoadingJobs();
					yield break;
				}
				activeLoadingJobs.RemoveAll((CoroutineManager.Job j) => j.isDone);
				yield return null;
			}
			CoroutineManager.Job job = CoroutineManager.StartJob(LoadByHash(hash));
			if (!job.isDone)
			{
				yield return null;
			}
			activeLoadingJobs.Add(job);
			loadingJobs.Add(job);
		}
		while (loadingJobs.Any((CoroutineManager.Job job2) => !job2.isDone))
		{
			if (connection != NetworkClient.connection)
			{
				AbortLoadingJobs();
			}
			yield return null;
		}
	}

	private static void AbortLoadingJobs()
	{
		foreach (CoroutineManager.Job loadingJob in loadingJobs)
		{
			loadingJob.Stop();
		}
		foreach (CoroutineManager.Job activeLoadingJob in activeLoadingJobs)
		{
			activeLoadingJob.Stop();
		}
		loadingJobs.Clear();
		activeLoadingJobs.Clear();
		loadingPaths.Clear();
	}

	public static IEnumerator LoadByHash(string hash)
	{
		Prop value;
		dictionaries["_hashes_props"].TryGetValue(hash, out value);
		return Load(value);
	}

	public static IEnumerator Load(Prop prop)
	{
		if (prop == null || !propsCache.ugcs.ContainsValue(prop) || prop.prefab != null)
		{
			return CoroutineManager.Empty;
		}
		return Load(prop.path);
	}

	private static IEnumerator Load(string path, bool loadMode = true)
	{
		Prop prop = null;
		propsCache.ugcs.TryGetValue(path, out prop);
		NetworkConnection connection = NetworkClient.connection;
		GameObject gameObject = null;
		if ((bool)prop && prop.state >= 2f)
		{
			Log("Error: \"" + path + "\"was already loaded!");
			yield break;
		}
		bool flag = false;
		if (!File.Exists("Custom\\UGC\\" + path))
		{
			if (!NetworkManager.IsClientOnly || prop == null || !prop.path.StartsWithIgnoreCase("Cache\\") || string.IsNullOrWhiteSpace(prop.remotePath))
			{
				if (!prop.path.StartsWithIgnoreCase("Cache\\"))
				{
					Log("Error loading \"" + path + "\". The file could not be found. Don't change your UGC files while EmuVR is running.");
				}
				yield break;
			}
			flag = true;
		}
		string invalidFileReason;
		long fileSize;
		string stamp;
		if (!loadingPaths.Contains(path))
		{
			loadingPaths.Add(path);
			if (flag)
			{
				string url = string.Format("http://{0}:{1}/{2}{3}", NetworkManager.Address, NetworkManager.Port, "Custom\\UGC\\", prop.remotePath);
				bool success = false;
				string requestError = string.Empty;
				for (int i = 0; i < 10; i++)
				{
					SessionPlayer.SetPropState(prop, 0.01f);
					string tempPath = "Custom\\UGC\\Cache\\" + Guid.NewGuid().ToString().Substring(0, 8) + ".tmp";
					UnityWebRequest webRequest = new UnityWebRequest(url, "GET");
					webRequest.downloadHandler = new DownloadHandlerFile(tempPath);
					webRequest.SendWebRequest();
					bool timeout = false;
					float lastProgressTime = Time.realtimeSinceStartup;
					float lastProgress = webRequest.downloadProgress;
					while (!webRequest.isDone)
					{
						SessionPlayer.SetPropState(prop, webRequest.downloadProgress);
						yield return null;
						if (connection != NetworkClient.connection)
						{
							loadingPaths.Remove(path);
							webRequest.Dispose();
							File.Delete(tempPath);
							yield break;
						}
						if (lastProgress != webRequest.downloadProgress)
						{
							lastProgress = webRequest.downloadProgress;
							lastProgressTime = Time.realtimeSinceStartup;
						}
						else if (Time.realtimeSinceStartup - lastProgressTime > 10f)
						{
							timeout = true;
							break;
						}
					}
					if ((webRequest.isNetworkError || webRequest.isHttpError) | timeout)
					{
						webRequest.Abort();
						webRequest.Dispose();
						requestError = (timeout ? "Download timed out" : webRequest.error);
						SessionPlayer.SetPropState(prop, 0f);
						File.Delete(tempPath);
						continue;
					}
					SessionPlayer.SetPropState(prop, 1f);
					string text = "Custom\\UGC\\Cache\\" + prop.hash + ".ugc";
					File.Delete(text);
					try
					{
						File.Move(tempPath, text);
						success = true;
					}
					catch
					{
						requestError = "Could not write downloaded UGC file.";
					}
					webRequest.Dispose();
					break;
				}
				if (!success)
				{
					string text2 = "UGC Sync Error: File could not be downloaded. Disconecting... (" + requestError + ") (" + prop.remotePath + ")";
					Log(text2);
					NetworkManager.NetworkLog(text2);
					NetworkManager.NetworkLog(string.Format("UGC Sync Error: UGC file could not be downloaded. Check your firewall settings and TCP port {0} forwarding. ({1}) ({2})", NetworkManager.Port, requestError, prop.remotePath), true, 0);
					yield return new WaitForSecondsRealtime(0.5f);
					NetworkManager.Instance.StopClient();
					loadingPaths.Remove(path);
					yield break;
				}
				SessionPlayer.SetPropState(prop, success ? 1 : 0);
			}
			invalidFileReason = null;
			FileInfo fileInfo = new FileInfo("Custom\\UGC\\" + path);
			fileSize = fileInfo.Length;
			string arg = fileInfo.LastWriteTimeUtc.ToString("yyyyMMddHHmmss");
			stamp = string.Format("{0}{1}", arg, fileSize);
			if (!prop)
			{
				goto IL_06f5;
			}
			bool flag2 = IsStampMatch(prop.stamp, stamp, NetworkManager.IsClientOnly);
			if (loadMode)
			{
				if (flag2)
				{
					goto IL_06f5;
				}
				Log("Error loading \"" + path + "\". The file has been modified while EmuVR is running.");
			}
			else
			{
				if (!flag2)
				{
					goto IL_06f5;
				}
				prop.path = path;
				if (!string.IsNullOrWhiteSpace(prop.hash))
				{
					prop.tab = (prop.is_system ? "Systems" : (prop.is_media ? "Media" : (prop.has_screen ? "Screens" : "Objects (UGC)")));
					prop.state = Mathf.Max(prop.state, 1f);
					if (!GameManager.isHeadless)
					{
						if (!File.Exists("Saved Data\\Cache\\Local\\" + prop.hash + ".png") && !NetworkManager.IsClientOnly)
						{
							goto IL_06f5;
						}
						CoroutineManager.Start(LoadThumbnail(prop));
					}
				}
			}
			goto IL_2b74;
		}
		while (loadingPaths.Contains(path))
		{
			yield return null;
		}
		yield break;
		IL_06f5:
		if (!NetworkManager.IsClientOnly || loadMode)
		{
			using (FileStream fileStream = new FileStream("Custom\\UGC\\" + path, FileMode.Open, FileAccess.Read))
			{
				byte[] array = new byte[67];
				fileStream.Read(array, 0, array.Length);
				if (Encoding.UTF8.GetString(array).IndexOf("UnityFS\0") != 0)
				{
					invalidFileReason = "Invalid UGC file format.";
					goto IL_2b74;
				}
				if ((array[array.Length - 1] & 0x3F) == 1)
				{
					invalidFileReason = "LZMA compression is not supported.";
					goto IL_2b74;
				}
			}
			if (fileSize > 2147483648u)
			{
				invalidFileReason = "Files larger than 2 GB are not supported.";
			}
			else
			{
				isLoadingDuplicate = false;
				AssetBundle bundle = AssetBundle.LoadFromFile("Custom\\UGC\\" + path);
				if (isLoadingDuplicate)
				{
					UnityEngine.Debug.Log("Deferred loading activated: 'Custom\\UGC\\" + path + "' is being processed in the next step.");
					duplicatesToCache.Add(path);
					loadingPaths.Remove(path);
					yield break;
				}
				if (bundle == null)
				{
					invalidFileReason = "Invalid UGC file format.";
				}
				else
				{
					if (loadMode)
					{
						prop.state = 1.01f;
					}
					AssetBundleRequest bundleRequest = bundle.LoadAssetAsync<GameObject>(bundle.GetAllAssetNames()[0]);
					while (!bundleRequest.isDone)
					{
						if (loadMode)
						{
							float state = Mathf.Lerp(prop.state, 1.91f, Time.unscaledDeltaTime * 3f);
							SessionPlayer.SetPropState(prop, state);
						}
						yield return null;
					}
					if ((bool)bundleRequest.asset)
					{
						gameObject = UnityEngine.Object.Instantiate((GameObject)bundleRequest.asset, PrefabsContainer);
					}
					GameObject obj2 = gameObject;
					UGCInfo info = (((object)obj2 != null) ? obj2.GetComponent<UGCInfo>() : null);
					Guid guid;
					if (info == null)
					{
						invalidFileReason = "Invalid UGC info.";
					}
					else if (!Guid.TryParse(info.guid, out guid))
					{
						invalidFileReason = "Invalid GUID.";
					}
					else
					{
						GameSystem system = gameObject.GetComponent<GameSystem>();
						GameMedium medium = gameObject.GetComponent<GameMedium>();
						ScreenController screen = gameObject.GetComponent<ScreenController>();
						Socket socket = gameObject.GetComponentInChildren<Socket>();
						CableSocket[] componentsInChildren = gameObject.GetComponentsInChildren<CableSocket>();
						bool hasAvPlug = ((componentsInChildren != null) ? componentsInChildren.FirstOrDefault((CableSocket cableSocket) => cableSocket.socketType == CableSocket.SocketType.AV) : null);
						bool hasControllerPlug = ((componentsInChildren != null) ? componentsInChildren.FirstOrDefault((CableSocket cableSocket) => cableSocket.socketType == CableSocket.SocketType.Controller) : null);
						bool lagWarning = false;
						string ugcId = (gameObject.name = "ugc_" + info.id);
						if (info.UGC_VERSION == "1.0")
						{
							info.UGC_VERSION = "0.01";
						}
						info.ugc_kit_version = Settings.ParseFloat(info.UGC_VERSION, 0.01f, 0.01f);
						(gameObject.GetComponent<NetworkIdentity>() ?? gameObject.AddComponent<NetworkIdentity>()).assetId = guid;
						SystemCustomLabel systemCustomLabel = null;
						Component component;
						if (info.ugc_kit_version < 0.16f && (object)(component = gameObject.GetComponent(legacyModuleTypes["WIGUTextureLoader"])) != null)
						{
							systemCustomLabel = gameObject.AddComponent<SystemCustomLabel>();
							if (loadMode)
							{
								systemCustomLabel.folder = (string)legacyModuleFields["path"].GetValue(component);
								systemCustomLabel.labelParts = (List<Renderer>)legacyModuleFields["renderersToEdit"].GetValue(component);
								UnityEngine.Object.DestroyImmediate(component, true);
							}
						}
						if (systemCustomLabel == null)
						{
							systemCustomLabel = gameObject.GetComponent<SystemCustomLabel>();
						}
						bool flag3 = (bool)systemCustomLabel && !screen && (componentsInChildren == null || componentsInChildren.Length == 0);
						checkedMaterials.Clear();
						bool flag4 = false;
						bool flag5 = false;
						bool flag6 = false;
						int num = 0;
						List<int> list = new List<int>();
						List<Material> list2 = new List<Material>();
						gameObject.GetComponentsInChildren(true, renderers);
						foreach (Renderer renderer in renderers)
						{
							if (path.ContainsIgnoreCase("oldrenderer"))
							{
								continue;
							}
							SkinnedMeshRenderer skinnedMeshRenderer;
							if (((bool)medium | flag3) && (object)(skinnedMeshRenderer = renderer as SkinnedMeshRenderer) != null && (bool)skinnedMeshRenderer.sharedMesh && !skinnedMeshRenderer.sharedMesh.isReadable)
							{
								flag6 = true;
							}
							MeshRenderer meshRenderer = renderer as MeshRenderer;
							Material[] sharedMaterials = renderer.sharedMaterials;
							for (int num2 = 0; num2 < sharedMaterials.Length; num2++)
							{
								if (sharedMaterials[num2] == null)
								{
									continue;
								}
								if (checkedMaterials.ContainsKey(sharedMaterials[num2]))
								{
									if ((bool)checkedMaterials[sharedMaterials[num2]] && (bool)meshRenderer)
									{
										sharedMaterials[num2] = checkedMaterials[sharedMaterials[num2]];
									}
									continue;
								}
								if (loadMode && (bool)meshRenderer && Array.IndexOf(materialOverrideNames, sharedMaterials[num2].shader.name) > -1 && !sharedMaterials[num2].enableInstancing && !sharedMaterials[num2].IsKeywordEnabled("_ALPHABLEND_ON") && !sharedMaterials[num2].IsKeywordEnabled("_ALPHAPREMULTIPLY_ON"))
								{
									Material material = new Material(materialOverrides[sharedMaterials[num2].shader.name]);
									material.name = sharedMaterials[num2].name + " (" + material.name + ")";
									material.CopyPropertiesFromMaterial(sharedMaterials[num2]);
									checkedMaterials.Add(sharedMaterials[num2], material);
									sharedMaterials[num2] = material;
								}
								else
								{
									checkedMaterials.Add(sharedMaterials[num2], null);
								}
								if ((bool)meshRenderer)
								{
									sharedMaterials[num2].enableInstancing = true;
									flag5 |= !sharedMaterials[num2].enableInstancing;
								}
								sharedMaterials[num2].GetTexturePropertyNameIDs(list);
								foreach (int item2 in list)
								{
									Texture2D texture2D;
									if ((object)(texture2D = sharedMaterials[num2].GetTexture(item2) as Texture2D) != null)
									{
										if (texture2D.streamingMipmaps)
										{
											list2.Add(sharedMaterials[num2]);
										}
										else
										{
											num += texture2D.width * texture2D.height;
										}
									}
								}
								if (num > 8388608)
								{
									flag4 = true;
								}
							}
							if (loadMode)
							{
								renderer.sharedMaterials = sharedMaterials;
							}
						}
						if (!loadMode)
						{
							if (flag4)
							{
								info.notes = info.notes + ((!string.IsNullOrWhiteSpace(info.notes)) ? "\r\n            " : "") + "* This UGC can get additional performance optimizations if the author re-exports it with UGC Kit v0.16 or later.";
							}
							if (flag6)
							{
								lagWarning = true;
								info.notes = info.notes + ((!string.IsNullOrWhiteSpace(info.notes)) ? "\r\n            " : "") + "* Cartridges and boxes with skinned meshes will significantly impact performance in large game collections.";
							}
							if (((bool)medium | flag3) & flag5)
							{
								lagWarning = true;
								info.notes = info.notes + ((!string.IsNullOrWhiteSpace(info.notes)) ? "\r\n            " : "") + "* Cartridges and boxes with materials without GPU Instancing support will significantly impact performance in large game collections.";
							}
						}
						if (loadMode)
						{
							if (connection != NetworkClient.connection)
							{
								bundle.Unload(true);
								AbortLoadingJobs();
							}
							else
							{
								Selectable[] componentsInChildren2 = gameObject.GetComponentsInChildren<Selectable>();
								for (int num3 = 0; num3 < componentsInChildren2.Length; num3++)
								{
									Rigidbody component2;
									if (componentsInChildren2[num3].GetComponent<Rigidbody>(out component2))
									{
										component2.useGravity = true;
										component2.isKinematic = false;
										component2.collisionDetectionMode = CollisionDetectionMode.Discrete;
									}
								}
								gameObject.GetComponentsInChildren(boxColliders);
								foreach (BoxCollider boxCollider in boxColliders)
								{
									for (int num4 = 0; num4 < 3; num4++)
									{
										bool flag7 = boxCollider.transform.lossyScale[num4] < 0f;
										if (flag7 != boxCollider.size[num4] < 0f)
										{
											Vector3 size = boxCollider.size;
											size[num4] = (flag7 ? (0f - Mathf.Abs(size[num4])) : Mathf.Abs(size[num4]));
											boxCollider.size = size;
										}
									}
								}
								bool flag8 = (prop.remotePath ?? prop.path).Contains("temp_level_stopgap");
								gameObject.GetComponentsInChildren(meshColliders);
								foreach (MeshCollider meshCollider in meshColliders)
								{
									if (meshCollider.sharedMesh == null || (!flag8 && !meshCollider.convex))
									{
										UnityEngine.Object.DestroyImmediate(meshCollider, true);
									}
								}
								if (!GameManager.isHeadless)
								{
									gameObject.GetComponentsInChildren(reflectionProbes);
									foreach (ReflectionProbe reflectionProbe in reflectionProbes)
									{
										if (reflectionProbe.mode == ReflectionProbeMode.Realtime)
										{
											reflectionProbe.refreshMode = ReflectionProbeRefreshMode.OnAwake;
											reflectionProbe.timeSlicingMode = ReflectionProbeTimeSlicingMode.IndividualFaces;
											reflectionProbe.resolution = Math.Min(reflectionProbe.resolution, 128);
										}
									}
									bool? flag9 = null;
									gameObject.GetComponentsInChildren(lights);
									foreach (Light light in lights)
									{
										if (light.type == LightType.Directional)
										{
											if (!flag9.HasValue)
											{
												flag9 = Regex.IsMatch(prop.remotePath ?? prop.path, "temp_level_stopgap_[0-9a-zA-Z]*9[0-9a-zA-Z]*\\]?\\.ugc");
											}
											if (flag9 == false)
											{
												UnityEngine.Object.Destroy(light);
											}
										}
									}
									List<Renderer> list3 = new List<Renderer>();
									if ((bool)medium | flag3)
									{
										foreach (Renderer renderer2 in renderers)
										{
											SkinnedMeshRenderer skinnedMeshRenderer2 = renderer2 as SkinnedMeshRenderer;
											int num5;
											if ((object)skinnedMeshRenderer2 == null)
											{
												num5 = 1;
											}
											else
											{
												Mesh sharedMesh = skinnedMeshRenderer2.sharedMesh;
												num5 = (((((object)sharedMesh != null) ? new bool?(sharedMesh.isReadable) : ((bool?)null)) != true) ? 1 : 0);
											}
											if (num5 != 0)
											{
												continue;
											}
											Vector3 localScale = skinnedMeshRenderer2.transform.localScale;
											Vector3 vector = (skinnedMeshRenderer2.transform.parent ? skinnedMeshRenderer2.transform.parent.lossyScale : Vector3.one);
											Vector3 localScale2 = new Vector3(1f / vector.x, 1f / vector.y, 1f / vector.z);
											skinnedMeshRenderer2.transform.localScale = localScale2;
											Mesh mesh = new Mesh();
											skinnedMeshRenderer2.BakeMesh(mesh);
											Vector3[] vertices = mesh.vertices;
											Vector3[] normals = mesh.normals;
											Vector2[] uv = mesh.uv;
											Vector4[] tangents = mesh.tangents;
											Color[] colors = mesh.colors;
											BoneWeight[] boneWeights = skinnedMeshRenderer2.sharedMesh.boneWeights;
											Transform[] bones = skinnedMeshRenderer2.bones;
											Material[] sharedMaterials2 = skinnedMeshRenderer2.sharedMaterials;
											Dictionary<int, List<int>[]> dictionary = new Dictionary<int, List<int>[]>();
											for (int num6 = 0; num6 < mesh.subMeshCount; num6++)
											{
												int[] triangles = mesh.GetTriangles(num6);
												for (int num7 = 0; num7 < triangles.Length; num7 += 3)
												{
													BoneWeight boneWeight = boneWeights[triangles[num7]];
													int key = boneWeight.boneIndex0;
													float num8 = boneWeight.weight0;
													if (boneWeight.weight1 > num8)
													{
														num8 = boneWeight.weight1;
														key = boneWeight.boneIndex1;
													}
													if (boneWeight.weight2 > num8)
													{
														num8 = boneWeight.weight2;
														key = boneWeight.boneIndex2;
													}
													if (boneWeight.weight3 > num8)
													{
														float weight = boneWeight.weight3;
														key = boneWeight.boneIndex3;
													}
													if (!dictionary.ContainsKey(key))
													{
														dictionary[key] = new List<int>[mesh.subMeshCount];
													}
													if (dictionary[key][num6] == null)
													{
														dictionary[key][num6] = new List<int>();
													}
													dictionary[key][num6].Add(triangles[num7]);
													dictionary[key][num6].Add(triangles[num7 + 1]);
													dictionary[key][num6].Add(triangles[num7 + 2]);
												}
											}
											List<MeshRenderer> list4 = new List<MeshRenderer>();
											foreach (KeyValuePair<int, List<int>[]> item3 in dictionary)
											{
												int key2 = item3.Key;
												List<int>[] value = item3.Value;
												Transform transform = bones[key2];
												GameObject gameObject2 = new GameObject(transform.name + " (Mesh)");
												gameObject2.transform.SetParent(transform);
												gameObject2.transform.position = skinnedMeshRenderer2.transform.position;
												gameObject2.transform.rotation = skinnedMeshRenderer2.transform.rotation;
												Mesh mesh2 = new Mesh
												{
													name = transform.name
												};
												List<Vector3> list5 = new List<Vector3>();
												List<Vector3> list6 = new List<Vector3>();
												List<Vector2> list7 = new List<Vector2>();
												List<Vector4> list8 = new List<Vector4>();
												List<Color> list9 = new List<Color>();
												mesh2.subMeshCount = value.Length;
												Dictionary<int, int> dictionary2 = new Dictionary<int, int>();
												for (int num9 = 0; num9 < value.Length; num9++)
												{
													if (value[num9] == null)
													{
														continue;
													}
													List<int> list10 = new List<int>();
													foreach (int item4 in value[num9])
													{
														if (!dictionary2.ContainsKey(item4))
														{
															dictionary2[item4] = list5.Count;
															list5.Add(vertices[item4]);
															list6.Add((normals != null && normals.Length > item4) ? normals[item4] : Vector3.up);
															list7.Add((uv != null && uv.Length > item4) ? uv[item4] : Vector2.zero);
															list8.Add((tangents != null && tangents.Length > item4) ? tangents[item4] : Vector4.zero);
															list9.Add((colors != null && colors.Length > item4) ? colors[item4] : Color.white);
														}
														list10.Add(dictionary2[item4]);
													}
													mesh2.vertices = list5.ToArray();
													mesh2.normals = list6.ToArray();
													mesh2.uv = list7.ToArray();
													mesh2.tangents = list8.ToArray();
													mesh2.colors = list9.ToArray();
													mesh2.SetTriangles(list10.ToArray(), num9);
												}
												mesh2.RecalculateBounds();
												gameObject2.AddComponent<MeshFilter>().sharedMesh = mesh2;
												MeshRenderer meshRenderer2 = gameObject2.AddComponent<MeshRenderer>();
												meshRenderer2.sharedMaterials = sharedMaterials2;
												list4.Add(meshRenderer2);
												list3.Add(meshRenderer2);
											}
											if ((object)systemCustomLabel != null)
											{
												List<Renderer> labelParts = systemCustomLabel.labelParts;
												if (((labelParts != null) ? new bool?(labelParts.Contains(skinnedMeshRenderer2)) : ((bool?)null)) == true)
												{
													systemCustomLabel.labelParts.Remove(skinnedMeshRenderer2);
													systemCustomLabel.labelParts.AddRange(list4);
												}
											}
											skinnedMeshRenderer2.transform.localScale = localScale;
											UnityEngine.Object.Destroy(mesh);
											UnityEngine.Object.DestroyImmediate(skinnedMeshRenderer2);
										}
										renderers.AddRange(list3);
									}
									foreach (Renderer renderer3 in renderers)
									{
										if (renderer3 == null)
										{
											continue;
										}
										MeshFilter meshFilter = null;
										SkinnedMeshRenderer skinnedMeshRenderer3;
										if (renderer3 == null || (renderer3 is MeshRenderer && (!renderer3.GetComponent<MeshFilter>(out meshFilter) || meshFilter.sharedMesh == null)) || ((object)(skinnedMeshRenderer3 = renderer3 as SkinnedMeshRenderer) != null && skinnedMeshRenderer3.sharedMesh == null))
										{
											UnityEngine.Object.DestroyImmediate(renderer3, true);
											continue;
										}
										if (LayerDatabase.Instance.NoRenderers.Contains(renderer3.gameObject.layer))
										{
											int layer = renderer3.gameObject.layer;
											renderer3.gameObject.layer = 0;
											renderer3.GetComponents(colliders);
											if (colliders.Count == 0)
											{
												continue;
											}
											Transform transform2 = new GameObject(renderer3.gameObject.name + " (Colliders)").transform;
											transform2.gameObject.layer = layer;
											transform2.parent = renderer3.transform;
											transform2.localPosition = Vector3.zero;
											transform2.localRotation = Quaternion.identity;
											transform2.localScale = Vector3.one;
											foreach (Collider collider in colliders)
											{
												Utils.CopyComponent(collider, transform2.gameObject);
												UnityEngine.Object.DestroyImmediate(collider, true);
											}
										}
										if (!(renderer3 is MeshRenderer))
										{
											continue;
										}
										MeshFilter meshFilter2 = meshFilter;
										if (!(((object)meshFilter2 != null) ? meshFilter2.sharedMesh : null) || !meshFilter.sharedMesh.isReadable || meshFilter.sharedMesh.subMeshCount <= 1 || renderer3.sharedMaterials.Length != meshFilter.sharedMesh.subMeshCount)
										{
											continue;
										}
										Dictionary<int, Material> dictionary3 = new Dictionary<int, Material>();
										Dictionary<int, Material> dictionary4 = new Dictionary<int, Material>();
										for (int num10 = 0; num10 < renderer3.sharedMaterials.Length; num10++)
										{
											if (!renderer3.sharedMaterials[num10].IsKeywordEnabled("_ALPHABLEND_ON") && !renderer3.sharedMaterials[num10].IsKeywordEnabled("_ALPHAPREMULTIPLY_ON"))
											{
												dictionary3.Add(num10, renderer3.sharedMaterials[num10]);
											}
											else
											{
												dictionary4.Add(num10, renderer3.sharedMaterials[num10]);
											}
										}
										if (dictionary3.Count > 0 && dictionary4.Count > 0)
										{
											Mesh mesh3 = new Mesh
											{
												name = meshFilter.sharedMesh.name + "_Opaque",
												indexFormat = meshFilter.sharedMesh.indexFormat,
												vertices = meshFilter.sharedMesh.vertices,
												normals = meshFilter.sharedMesh.normals,
												uv = meshFilter.sharedMesh.uv,
												tangents = meshFilter.sharedMesh.tangents,
												colors = meshFilter.sharedMesh.colors
											};
											Mesh mesh4 = new Mesh
											{
												name = meshFilter.sharedMesh.name + "_Transparent",
												indexFormat = meshFilter.sharedMesh.indexFormat,
												vertices = meshFilter.sharedMesh.vertices,
												normals = meshFilter.sharedMesh.normals,
												uv = meshFilter.sharedMesh.uv,
												tangents = meshFilter.sharedMesh.tangents,
												colors = meshFilter.sharedMesh.colors
											};
											int[][] array2 = dictionary3.Keys.Select((int submesh) => meshFilter.sharedMesh.GetTriangles(submesh)).ToArray();
											int[][] array3 = dictionary4.Keys.Select((int submesh) => meshFilter.sharedMesh.GetTriangles(submesh)).ToArray();
											mesh3.subMeshCount = array2.Length;
											mesh4.subMeshCount = array3.Length;
											for (int num11 = 0; num11 < array2.Length; num11++)
											{
												mesh3.SetTriangles(array2[num11], num11);
											}
											for (int num12 = 0; num12 < array3.Length; num12++)
											{
												mesh4.SetTriangles(array3[num12], num12);
											}
											mesh3.RecalculateBounds();
											mesh4.RecalculateBounds();
											renderer3.gameObject.layer = 0;
											renderer3.shadowCastingMode = ShadowCastingMode.On;
											renderer3.sharedMaterials = dictionary3.Values.ToArray();
											meshFilter.mesh = mesh3;
											Transform obj3 = new GameObject(renderer3.gameObject.name + " (Transparent)").transform;
											obj3.parent = renderer3.transform;
											obj3.localPosition = Vector3.zero;
											obj3.localRotation = Quaternion.identity;
											obj3.localScale = Vector3.one;
											obj3.gameObject.layer = 12;
											MeshRenderer meshRenderer3 = obj3.gameObject.AddComponent<MeshRenderer>();
											meshRenderer3.sharedMaterials = dictionary4.Values.ToArray();
											meshRenderer3.shadowCastingMode = ShadowCastingMode.Off;
											obj3.gameObject.AddComponent<MeshFilter>().sharedMesh = mesh4;
											list3.Add(renderer3);
											list3.Add(meshRenderer3);
										}
									}
									foreach (Renderer item5 in list3)
									{
										if (!renderers.Contains(item5))
										{
											renderers.Add(item5);
										}
									}
									foreach (Renderer renderer4 in renderers)
									{
										if (renderer4 == null)
										{
											continue;
										}
										Mesh mesh5 = null;
										Material[] sharedMaterials3 = renderer4.sharedMaterials;
										foreach (Material item in sharedMaterials3)
										{
											if (!list2.Contains(item))
											{
												continue;
											}
											if (mesh5 == null)
											{
												MeshFilter component3;
												SkinnedMeshRenderer skinnedMeshRenderer4;
												if (renderer4.gameObject.GetComponent<MeshFilter>(out component3) && (bool)component3.sharedMesh)
												{
													mesh5 = component3.sharedMesh;
												}
												else if ((object)(skinnedMeshRenderer4 = renderer4 as SkinnedMeshRenderer) != null && (bool)skinnedMeshRenderer4.sharedMesh)
												{
													mesh5 = skinnedMeshRenderer4.sharedMesh;
												}
											}
											if (mesh5 == null || !mesh5.isReadable)
											{
												break;
											}
											MipmapStreamingController.Validate(renderer4, mesh5, list3.Contains(renderer4));
										}
									}
								}
								if (((bool)medium && (bool)medium.LabelRenderer) || ((bool)systemCustomLabel && (bool)systemCustomLabel.LabelRenderer))
								{
									object obj4;
									if ((object)medium == null)
									{
										obj4 = null;
									}
									else
									{
										Renderer labelRenderer = medium.LabelRenderer;
										obj4 = (((object)labelRenderer != null) ? labelRenderer.sharedMaterial : null);
									}
									if (obj4 == null)
									{
										if ((object)systemCustomLabel == null)
										{
											obj4 = null;
										}
										else
										{
											Renderer labelRenderer2 = systemCustomLabel.LabelRenderer;
											obj4 = (((object)labelRenderer2 != null) ? labelRenderer2.sharedMaterial : null);
										}
									}
									Material material2 = (Material)obj4;
									if ((bool)material2 && (material2.IsKeywordEnabled("_ALPHATEST_ON") || material2.IsKeywordEnabled("_ALPHABLEND_ON") || material2.IsKeywordEnabled("_ALPHAPREMULTIPLY_ON")))
									{
										if ((bool)medium)
										{
											medium.hasTransparency = true;
										}
										else
										{
											systemCustomLabel.hasTransparency = true;
										}
									}
								}
								if (!Application.isEditor)
								{
									gameObject.GetComponentsInChildren(true, renderers);
									Dictionary<GameObject, Mesh> dictionary5 = new Dictionary<GameObject, Mesh>();
									foreach (Renderer renderer5 in renderers)
									{
										SkinnedMeshRenderer obj5 = renderer5 as SkinnedMeshRenderer;
										object obj6 = (((object)obj5 != null) ? obj5.sharedMesh : null);
										if (obj6 == null)
										{
											MeshFilter component4 = renderer5.GetComponent<MeshFilter>();
											obj6 = (((object)component4 != null) ? component4.sharedMesh : null);
										}
										Mesh mesh6 = (Mesh)obj6;
										if ((bool)mesh6 && mesh6.isReadable)
										{
											dictionary5[renderer5.gameObject] = mesh6;
										}
									}
									HashSet<Mesh> hashSet = new HashSet<Mesh>(from meshCollider in meshColliders
										where meshCollider != null && (bool)meshCollider.sharedMesh && !meshCollider.isTrigger
										select meshCollider.sharedMesh);
									HashSet<Mesh> hashSet2 = new HashSet<Mesh>(from keyValuePair in dictionary5
										where keyValuePair.Key.name.StartsWithIgnoreCase("screen_mesh") || keyValuePair.Value.hideFlags.HasFlag(HideFlags.HideInInspector)
										select keyValuePair.Value);
									foreach (KeyValuePair<GameObject, Mesh> item6 in dictionary5)
									{
										if (item6.Value.isReadable && !hashSet.Contains(item6.Value) && !hashSet2.Contains(item6.Value))
										{
											item6.Value.UploadMeshData(true);
										}
									}
								}
								gameObject.GetComponentsInChildren(audioSources);
								foreach (AudioSource audioSource in audioSources)
								{
									if (audioSource.clip == null || audioSource.clip.channels < 1 || (audioSource.clip.ambisonic && GameManager.isHeadless))
									{
										UnityEngine.Object.DestroyImmediate(audioSource);
										continue;
									}
									audioSource.playOnAwake = false;
									audioSource.spatialBlend = 0.9f;
									if (!audioSource.clip.ambisonic || audioSource.clip.length > 30f)
									{
										continue;
									}
									AudioClip value2;
									if (ambisonicClips.TryGetValue(audioSource.clip, out value2))
									{
										audioSource.clip = value2;
										continue;
									}
									if (audioSource.clip.loadType == AudioClipLoadType.CompressedInMemory && audioSource.clip.loadInBackground && audioSource.clip.loadState != AudioDataLoadState.Loaded)
									{
										int i = 0;
										audioSource.clip.LoadAudioData();
										while (i++ < 20 && audioSource.clip.loadState != AudioDataLoadState.Loaded)
										{
											yield return null;
										}
										if (audioSource.clip.loadState != AudioDataLoadState.Loaded)
										{
											UnityEngine.Object.DestroyImmediate(audioSource);
											continue;
										}
									}
									float num13 = (float)audioSource.clip.frequency / 22500f;
									int num14 = Mathf.CeilToInt((float)audioSource.clip.samples / num13);
									int channels = audioSource.clip.channels;
									float[] array4 = new float[audioSource.clip.samples * channels];
									audioSource.clip.GetData(array4, 0);
									float[] array5 = new float[num14];
									for (int num15 = 0; num15 < num14; num15++)
									{
										int num16 = (int)((float)num15 * num13) * channels;
										array5[num15] = ((channels == 1) ? array4[num16] : ((array4[num16] + array4[num16 + 1]) * 0.5f));
									}
									AudioClip audioClip = AudioClip.Create(audioSource.clip.name + "_Mono", num14, 1, 22500, false);
									audioClip.SetData(array5, 0);
									ambisonicClips[audioSource.clip] = audioClip;
									audioSource.clip = audioClip;
								}
								prop = propsCache.ugcs[path];
								prop.prefab = gameObject;
								prop.bundle = bundle;
								Spawned(prop, null);
								NetworkManager.RegisterProp(prop);
								if ((bool)system)
								{
									localMediaBackup[prop.hash] = system.systemName;
									system.NetworksystemName = ugcId + "|" + prop.media;
								}
								if ((bool)medium && (bool)socket)
								{
									localMediaBackup[prop.hash] = socket.typeData;
									socket.typeData = prop.media;
								}
							}
						}
						else
						{
							if (prop == null || !IsStampMatch(prop.stamp, stamp))
							{
								if ((bool)prop)
								{
									propsCache.ugcs.Remove(path);
								}
								byte[] buffer = File.ReadAllBytes("Custom\\UGC\\" + path);
								string hash;
								if (fileSize > 5242880)
								{
									CRC32 crc = CRC32.ComputeHashAsync(buffer);
									while (!crc.isDone)
									{
										yield return null;
									}
									hash = crc.result;
								}
								else
								{
									hash = CRC32.ComputeHash(buffer);
								}
								Prop obj7 = new Prop
								{
									id = "ugc_" + info.id,
									stamp = stamp,
									hash = hash,
									name = info.name,
									guid = guid,
									polycount = info.polycount,
									size = fileSize,
									date = info.date,
									author = info.author,
									notes = info.notes,
									ugc_kit = info.ugc_kit_version
								};
								object media;
								if (!system)
								{
									media = (((object)socket != null) ? socket.typeData : null);
								}
								else
								{
									media = system.systemName;
								}
								obj7.media = (string)media;
								obj7.is_system = system;
								obj7.is_media = medium;
								obj7.has_screen = screen;
								obj7.has_media_socket = socket;
								obj7.has_av_plug = hasAvPlug;
								obj7.has_controller_plug = hasControllerPlug;
								obj7.lag_warning = lagWarning;
								obj7.path = path;
								obj7.prefab = gameObject;
								obj7.bundle = bundle;
								prop = obj7;
								if ((bool)system && info.ugc_kit_version < 0.15f && info.type.EqualsIgnoreCase("system_disc") && !prop.media.ContainsIgnoreCase("|media=dis"))
								{
									prop.media += "|media=disc";
								}
								prop.tab = (system ? "Systems" : (medium ? "Media" : (screen ? "Screens" : "Objects (UGC)")));
								prop.type = (system ? "System" : (medium ? "Media" : (screen ? "Screen" : "Object")));
								propsCache.ugcs.Add(path, prop);
								SavePropsCache();
							}
							if (!GameManager.isHeadless)
							{
								string requestError = "Saved Data\\Cache\\Local\\" + prop.hash + ".png";
								if (!File.Exists(requestError))
								{
									Texture2D source = (info.thumbnail ? ((Texture2D)info.thumbnail) : thumbnail404);
									if (source.streamingMipmaps)
									{
										int i = 0;
										source.requestedMipmapLevel = 0;
										while (!source.IsRequestedMipmapLevelLoaded() || i++ < 10)
										{
											yield return null;
										}
									}
									source.wrapMode = TextureWrapMode.Clamp;
									int num17 = ((Mathf.Max(source.width, source.height) < 450) ? 256 : 512);
									float num18 = (float)source.width / (float)source.height;
									float num19 = ((num18 > 1f) ? ((float)num17) : ((float)num17 * num18));
									float num20 = ((num18 > 1f) ? ((float)num17 / num18) : ((float)num17));
									float x = ((float)num17 - num19) * 0.5f;
									float y = ((float)num17 - num20) * 0.5f;
									RenderTexture temporary = RenderTexture.GetTemporary(num17, num17);
									RenderTexture active = RenderTexture.active;
									RenderTexture.active = temporary;
									GL.PushMatrix();
									GL.LoadPixelMatrix(0f, num17, num17, 0f);
									GL.Clear(true, true, Color.clear);
									Graphics.DrawTexture(new Rect(x, y, num19, num20), source);
									GL.PopMatrix();
									Texture2D texture2D2 = new Texture2D(temporary.width, temporary.height, TextureFormat.RGBA32, false);
									texture2D2.ReadPixels(new Rect(0f, 0f, temporary.width, temporary.height), 0, 0);
									texture2D2.Apply();
									RenderTexture.active = active;
									RenderTexture.ReleaseTemporary(temporary);
									File.WriteAllBytes(requestError, texture2D2.EncodeToPNG());
									UnityEngine.Object.Destroy(texture2D2);
								}
								CoroutineManager.Start(LoadThumbnail(prop));
							}
							prop.state = 1f;
							UnityEngine.Object.Destroy(gameObject);
							bundle.Unload(true);
						}
					}
				}
			}
		}
		goto IL_2b74;
		IL_2b74:
		if (invalidFileReason != null)
		{
			UnityEngine.Object.Destroy(gameObject);
			if (!loadMode)
			{
				propsCache.ugcs.Add(path, new Prop
				{
					path = path,
					stamp = stamp,
					type = "Invalid",
					notes = invalidFileReason
				});
				SavePropsCache();
			}
			else if ((bool)prop)
			{
				prop.state = 0f;
			}
			Log("Error loading \"" + path + "\". " + invalidFileReason);
		}
		loadingPaths.Remove(path);
		LoadingProgressManager.SetLoadedItem(path);
	}

	private static void SavePropsCache()
	{
		propsCache.hash = "xxxxxxxx";
		string text = JsonConvert.SerializeObject(propsCache, jsonSettings);
		string text2 = CRC32.ComputeHash(Encoding.UTF8.GetBytes(text));
		text = text.Replace("\"hash\": \"xxxxxxxx\",", "\"hash\": \"" + text2 + "\",");
		File.WriteAllText("Custom\\UGC\\Cache\\cache", text);
	}

	private static PropsCache LoadPropsCache()
	{
		string text = File.ReadAllText("Custom\\UGC\\Cache\\cache", Encoding.UTF8);
		PropsCache propsCache = JsonConvert.DeserializeObject<PropsCache>(text, jsonSettings);
		if (propsCache == null)
		{
			return null;
		}
		if (Application.isEditor && string.IsNullOrWhiteSpace(propsCache.hash))
		{
			return propsCache;
		}
		text = text.Replace("\"hash\": \"" + propsCache.hash + "\",", "\"hash\": \"xxxxxxxx\",");
		if (CRC32.ComputeHash(Encoding.UTF8.GetBytes(text)) != propsCache.hash)
		{
			Log("UGC cache checksum mismatch. Full cache refresh initiated.\r\n");
			return null;
		}
		return propsCache;
	}

	private static void SetupPropsCache(PropsCache newPropsCache = null)
	{
		if (newPropsCache != null)
		{
			PropsCache propsCache = new PropsCache();
			BC7Enc.AbortAllEncodes();
			foreach (KeyValuePair<string, Prop> ugc in newPropsCache.ugcs)
			{
				Prop value = ugc.Value;
				if (string.IsNullOrWhiteSpace(value.hash))
				{
					continue;
				}
				if (newPropsCache != localPropsCache)
				{
					Prop value2;
					localHashProps.TryGetValue(value.hash, out value2);
					value.path = (value2 ? value2.path : ("Cache\\" + value.hash + ".ugc"));
				}
				value.remotePath = ugc.Key;
				Prop value3;
				if (sessionHashProps.TryGetValue(value.hash, out value3))
				{
					value.prefab = value3.prefab;
					value.bundle = value3.bundle;
					value.thumbnail = value3.thumbnail;
					value.state = value3.state;
				}
				else if (value.IsUGC)
				{
					if (value.path.StartsWithIgnoreCase("Cache\\") && File.Exists("Custom\\UGC\\" + value.path))
					{
						value.state = 1f;
					}
					else
					{
						value.state = 0f;
					}
				}
				else
				{
					value.state = 2f;
				}
				if (value.IsUGC && value.thumbnail == null)
				{
					CoroutineManager.Start(LoadThumbnail(value));
				}
				sessionHashProps[value.hash] = value;
				propsCache.ugcs[value.path] = value;
			}
			PropManager.propsCache = propsCache;
			props = PropManager.propsCache.ugcs.Values.ToList();
		}
		filters.Clear();
		dictionaries.Clear();
		foundMedia.Clear();
		HasUGC = props.Any((Prop p) => p.IsUGC);
		guidProps = props.ToDictionary((Prop item) => item.guid);
		filters["_systems"] = props.Where((Prop item) => item.is_system).ToList();
		filters["_media"] = props.Where((Prop item) => item.is_media).ToList();
		filters["_objects"] = props.Where((Prop item) => !filters["_systems"].Contains(item) && !filters["_media"].Contains(item)).ToList();
		dictionaries["_ids_objects"] = filters["_objects"].ToDictionary((Prop item) => item.id);
		dictionaries["_ids_systems"] = filters["_systems"].ToDictionary((Prop item) => item.id);
		dictionaries["_hashes_props"] = props.ToDictionary((Prop item) => item.hash);
		cdMedia = (from prop in filters["_systems"]
			where prop.media.ContainsIgnoreCase("|media=dis")
			select prop.media.Split('|')[0]).Distinct().ToList();
		ResetPrefabsMedia();
		foreach (Prop item in filters["_systems"])
		{
			GameSystem component;
			if (item.prefab != null && (object)(component = item.prefab.GetComponent<GameSystem>()) != null)
			{
				localMediaBackup[item.hash] = component.systemName;
				component.NetworksystemName = (item.IsUGC ? (item.id + "|" + item.media) : item.media);
			}
		}
		foreach (Prop item2 in filters["_media"])
		{
			Socket componentInChildren;
			if (item2.prefab != null && (object)(componentInChildren = item2.prefab.GetComponentInChildren<Socket>()) != null)
			{
				localMediaBackup[item2.hash] = componentInChildren.typeData;
				componentInChildren.typeData = item2.media;
			}
		}
	}

	public static bool GetProp(Guid guid, out Prop prop)
	{
		return guidProps.TryGetValue(guid, out prop);
	}

	public static bool GetProp(string hash, out Prop prop)
	{
		return dictionaries["_hashes_props"].TryGetValue(hash, out prop);
	}

	public static List<Prop> GetProps(string filter)
	{
		if (!filters.ContainsKey(filter))
		{
			filters[filter] = props.Where((Prop item) => item.tab == filter).ToList();
		}
		return filters[filter];
	}

	public static Prop FindSystem(string system)
	{
		Prop value;
		if (!dictionaries["_ids_systems"].TryGetValue(system, out value))
		{
			return GenericSystem;
		}
		return value;
	}

	public static List<Prop> FindCompatibleSystems(string media)
	{
		if (string.IsNullOrEmpty(media))
		{
			return null;
		}
		List<Prop> list = filters["_systems"].FindAll((Prop item) => Regex.IsMatch(item.media, "(^|\\|)" + Regex.Escape(media) + "($|\\|)", RegexOptions.IgnoreCase));
		if (list.Count == 0)
		{
			list.Add(GenericSystem);
		}
		return list;
	}

	public static Prop FindMedium(string medium)
	{
		if (string.IsNullOrEmpty(medium))
		{
			return null;
		}
		Prop value;
		if (!foundMedia.TryGetValue(medium, out value))
		{
			value = filters["_media"].Find((Prop prop) => prop.media.EqualsIgnoreCase(medium)) ?? (cdMedia.Contains(medium) ? CD : GenericMedium);
			foundMedia.Add(medium, value);
		}
		return value;
	}

	public static bool IsObjectType(string id)
	{
		return dictionaries["_ids_objects"].ContainsKey(id);
	}

	public static Prop GetObjectById(string id)
	{
		Prop value;
		if (!dictionaries["_ids_objects"].TryGetValue(id, out value))
		{
			return null;
		}
		return value;
	}

	public static GameObject GetObjectPrefabById(string id)
	{
		Prop value;
		if (!dictionaries["_ids_objects"].TryGetValue(id, out value))
		{
			return null;
		}
		return value.prefab;
	}

	public static void Spawned(Prop prop, GameObject gameObject)
	{
		if (prop != null)
		{
			if (prop.IsUGC)
			{
				SessionPlayer.SetPropState(prop, 2f);
			}
			if (!spawnedHashes.ContainsKey(prop.hash))
			{
				spawnedHashes[prop.hash] = new List<GameObject>();
			}
			if (!spawnedHashes[prop.hash].Contains(gameObject))
			{
				spawnedHashes[prop.hash].Add(gameObject);
			}
			if (prunedHashes.ContainsKey(prop.hash))
			{
				prunedHashes.Remove(prop.hash);
			}
		}
	}

	public static void Despawned(Prop prop, GameObject gameObject)
	{
		if (prop != null && spawnedHashes.ContainsKey(prop.hash))
		{
			spawnedHashes[prop.hash].Remove(gameObject);
			if (spawnedHashes[prop.hash].Count == 0 && prop.IsUGC)
			{
				spawnedHashes.Remove(prop.hash);
				prunedHashes[prop.hash] = Time.unscaledTime + (float)Settings.UGCUnloadTime;
			}
		}
	}

	private static IEnumerator PruneCoroutine()
	{
		float lastForcePruneTime = 0f;
		while (true)
		{
			yield return pruneWait;
			if (LevelManager.JustLoadedLevel)
			{
				continue;
			}
			Prop value = null;
			foreach (KeyValuePair<string, float> prunedHash in prunedHashes)
			{
				if (!(prunedHash.Value < Time.unscaledTime))
				{
					continue;
				}
				sessionHashProps.TryGetValue(prunedHash.Key, out value);
				NetworkManager.UnregisterProp(value);
				SessionPlayer.SetPropState(value, 1f);
				UnityEngine.Object.Destroy((value != null) ? value.prefab : null);
				if (value != null)
				{
					AssetBundle bundle = value.bundle;
					if ((object)bundle != null)
					{
						bundle.Unload(true);
					}
				}
				break;
			}
			if ((bool)value)
			{
				prunedHashes.Remove(value.hash);
			}
			if (Time.unscaledTime - lastForcePruneTime >= 2f)
			{
				lastForcePruneTime = Time.unscaledTime;
				foreach (KeyValuePair<string, List<GameObject>> spawnedHash in spawnedHashes)
				{
					foreach (GameObject item in spawnedHash.Value)
					{
						Prop value2;
						if (item == null && sessionHashProps.TryGetValue(spawnedHash.Key, out value2))
						{
							Despawned(value2, item);
							lastForcePruneTime = 0f;
							break;
						}
					}
					if (lastForcePruneTime == 0f)
					{
						break;
					}
				}
			}
			if (ambisonicClips.Count <= 0)
			{
				continue;
			}
			foreach (KeyValuePair<AudioClip, AudioClip> ambisonicClip in ambisonicClips)
			{
				if (ambisonicClip.Key == null)
				{
					UnityEngine.Object.Destroy(ambisonicClip.Value);
					ambisonicClips.Remove(ambisonicClip.Key);
					break;
				}
			}
		}
	}

	private static IEnumerator LoadThumbnail(Prop prop)
	{
		Texture2D cachedTexture = null;
		bool isDone = false;
		BC7Enc.LoadDDS(prop.hash, (Texture2D tex) =>
		{
			isDone = true;
			cachedTexture = tex;
		});
		while (!isDone)
		{
			yield return null;
		}
		if ((bool)cachedTexture)
		{
			prop.thumbnail = cachedTexture;
			yield break;
		}
		while (downloadingThumbs.Count > 20 || downloadingThumbs.Contains(prop.hash))
		{
			yield return null;
		}
		string filePath = GamesManager.GetAbsolutePath("Saved Data\\Cache\\Local\\" + prop.hash + ".png");
		if (NetworkManager.IsClientOnly && !File.Exists(filePath))
		{
			downloadingThumbs.Add(prop.hash);
			string tempPath = Path.ChangeExtension(filePath, ".tmp");
			string url = string.Format("http://{0}:{1}/{2}{3}.png", NetworkManager.Address, NetworkManager.Port, "Saved Data\\Cache\\Local\\", prop.hash);
			for (int i = 0; i < 10; i++)
			{
				UnityWebRequest webRequest = new UnityWebRequest(url, "GET");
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
					File.Move(tempPath, filePath);
				}
				catch
				{
				}
				yield return null;
				break;
			}
			downloadingThumbs.Remove(prop.hash);
		}
		RemoteTextureManager.TextureLoader textureLoader = RemoteTextureManager.GetTextureLoader(filePath);
		while (!textureLoader.isDone)
		{
			yield return null;
		}
		if (textureLoader.texture == null || textureLoader.texture.width <= 8 || textureLoader.texture.height <= 8)
		{
			prop.thumbnail = thumbnail404;
			downloadingThumbs.Remove(prop.hash);
		}
		else if (!encodingThumbs.Contains(prop.hash))
		{
			encodingThumbs.Add(prop.hash);
			int width;
			int height;
			int resInfo;
			LabelData.CalculateResolution(textureLoader.texture, out width, out height, out resInfo);
			RenderTexture renderTexture = LabelData.Blit(textureLoader.texture, width, height);
			UnityEngine.Object.Destroy(textureLoader.texture);
			prop.thumbnail = renderTexture;
			isDone = false;
			Texture2D compressedTex = null;
			BC7Enc.Encode(renderTexture, TextureFormat.DXT5, 7, (Texture2D tex) =>
			{
				compressedTex = tex;
				isDone = true;
				RenderTexture.ReleaseTemporary(renderTexture);
			}, false);
			while (!isDone)
			{
				yield return null;
			}
			if (compressedTex == null)
			{
				prop.thumbnail = null;
				encodingThumbs.Remove(prop.hash);
				yield break;
			}
			prop.thumbnail = compressedTex;
			BC7Enc.SaveDDS(prop.hash, compressedTex, resInfo, false);
			compressedTex.Apply(false, true);
			encodingThumbs.Remove(prop.hash);
		}
	}

	public static string GetHostProps()
	{
		return JsonConvert.SerializeObject(propsCache, syncJsonSettings);
	}

	public static void SetClientProps(string jsonText)
	{
		SetupPropsCache(JsonConvert.DeserializeObject<PropsCache>(jsonText, syncJsonSettings));
	}

	public static void ReloadLocalProps()
	{
		if (propsCache != localPropsCache)
		{
			SetupPropsCache(localPropsCache);
		}
	}

	public static void ResetPrefabsMedia()
	{
		foreach (Prop item in props.Union(propsCache.ugcs.Values))
		{
			if (!(item.prefab == null) && localMediaBackup.ContainsKey(item.hash))
			{
				GameSystem component;
				if (item.is_system && item.prefab.GetComponent<GameSystem>(out component))
				{
					component.NetworksystemName = localMediaBackup[item.hash];
				}
				Socket componentInChildren;
				if (item.is_media && (object)(componentInChildren = item.prefab.GetComponentInChildren<Socket>()) != null)
				{
					componentInChildren.typeData = localMediaBackup[item.hash];
				}
			}
		}
		localMediaBackup.Clear();
	}

	private static bool IsStampMatch(string stampA, string stampB, bool ignoreDate = false)
	{
		if (string.IsNullOrWhiteSpace(stampA) || string.IsNullOrWhiteSpace(stampB) || stampA.Length < 15 || stampB.Length < 15)
		{
			return false;
		}
		try
		{
			if (!ignoreDate)
			{
				string s = stampA.Substring(0, 14);
				string s2 = stampB.Substring(0, 14);
				DateTime dateTime = DateTime.ParseExact(s, "yyyyMMddHHmmss", null);
				DateTime dateTime2 = DateTime.ParseExact(s2, "yyyyMMddHHmmss", null);
				if (Math.Abs((dateTime - dateTime2).TotalSeconds) > 60.0)
				{
					return false;
				}
			}
			string text = stampA.Substring(14);
			string text2 = stampB.Substring(14);
			return text == text2;
		}
		catch (Exception)
		{
			return false;
		}
	}

	private static void DuplicateBundleCheck(string logString, string stackTrace, LogType type)
	{
		if (type == LogType.Error && logString.Contains("because another AssetBundle with the same files is already loaded"))
		{
			isLoadingDuplicate = true;
		}
	}

	private static void Log(string text)
	{
		if (!logFailed)
		{
			try
			{
				File.AppendAllText("Custom\\UGC\\Cache\\log.txt", text + "\r\n");
			}
			catch (Exception message)
			{
				logFailed = true;
				UnityEngine.Debug.LogError(message);
				UnityEngine.Debug.Log("Failed to write UGC log file. Fallback to EmuVR log.");
			}
		}
		if (logFailed)
		{
			UnityEngine.Debug.Log(text);
		}
	}

	private void OnApplicationQuit()
	{
		if (Application.isEditor)
		{
			ResetPrefabsMedia();
			BC7Enc.AbortAllEncodes();
		}
		try
		{
			Directory.Delete("Custom\\UGC\\Cache\\");
		}
		catch
		{
		}
	}
}
