using System;
using System.Collections;
using System.Collections.Generic;
using System.ComponentModel;
using System.IO;
using System.Linq;
using System.Reflection;
using System.Text;
using Mirror;
using Newtonsoft.Json;
using Newtonsoft.Json.Linq;
using Newtonsoft.Json.Serialization;
using UnityEngine;

public class LevelSerializer : NetworkBehaviour
{
	[Serializable]
	private class JsonLevel
	{
		public float version;

		public float time;

		public bool realTime;

		public bool ceilingLight;

		[DefaultValue(1f)]
		public float dimmer = 1f;

		[DefaultValue(true)]
		public bool fan = true;

		[DefaultValue(-1)]
		public int season = -1;

		public List<JsonObject> objects = new List<JsonObject>();

		public List<JsonCompoundObject> compounds = new List<JsonCompoundObject>();

		public List<JsonSystem> systems = new List<JsonSystem>();

		public List<JsonGame> games = new List<JsonGame>();
	}

	private class JsonTransform
	{
		public Vector3 position;

		public Quaternion rotation;

		public Vector3 scale;

		public bool frozen;

		public Transform Transform
		{
			set
			{
				if (value == null)
				{
					position = default(Vector3);
					rotation = default(Quaternion);
					scale = default(Vector3);
					frozen = false;
					return;
				}
				position = value.position;
				rotation = value.rotation;
				scale = value.lossyScale;
				frozen = FlexNetworkTransform.IsFrozen(value);
				if (Mathf.Min(scale.x, Mathf.Min(scale.y, scale.z)) >= 0.95f * Mathf.Max(scale.x, Mathf.Max(scale.y, scale.z)))
				{
					float value2 = (scale[1] = scale[2]);
					scale[0] = value2;
				}
				for (int i = 0; i < 3; i++)
				{
					scale[i] = ((Mathf.Abs(scale[i]) < 0.1f) ? scale[i] : (Mathf.Round(scale[i] * 1000f) / 1000f));
				}
			}
		}

		public bool ShouldSerializescale()
		{
			return scale != Vector3.zero;
		}
	}

	[Serializable]
	private class JsonObject : JsonTransform
	{
		public string id;

		[DefaultValue(-1)]
		public int connection = -1;

		[DefaultValue(-1)]
		public int embedded_screen = -1;

		public bool switched;

		[DefaultValue(1f)]
		public float volume = 1f;
	}

	[Serializable]
	private class JsonSystem : JsonTransform
	{
		public string id;

		public string path;

		public string crc;

		public bool open;

		[DefaultValue(null)]
		public Dictionary<int, int> connections;

		[DefaultValue(-1)]
		public int embedded_screen = -1;

		[DefaultValue(-1)]
		public int connection = -1;
	}

	[Serializable]
	private class JsonGame : JsonTransform
	{
		public string path;

		public string crc;
	}

	[Serializable]
	private class JsonCompoundObject : JsonTransform
	{
		public string id;

		public List<JsonObject> children = new List<JsonObject>();
	}

	public class PlayerPositionCache
	{
		public Vector3 bodyPosition;

		public Vector3 cameraPosition;

		public Quaternion cameraRotation;

		public float height;
	}

	public class Vector3Converter : JsonConverter<Vector3>
	{
		public override bool CanRead
		{
			get
			{
				return true;
			}
		}

		public override bool CanWrite
		{
			get
			{
				return true;
			}
		}

		public override Vector3 ReadJson(JsonReader reader, Type objectType, Vector3 existingValue, bool hasExistingValue, JsonSerializer serializer)
		{
			if (reader.TokenType == JsonToken.Null)
			{
				return Vector3.zero;
			}
			JToken jToken = JToken.Load(reader);
			if (jToken.Type == JTokenType.Float || jToken.Type == JTokenType.Integer)
			{
				float num = (float)jToken;
				return new Vector3(num, num, num);
			}
			if (jToken.Type == JTokenType.Array)
			{
				JArray jArray = (JArray)jToken;
				if (jArray.Count >= 3)
				{
					float x = (float)jArray[0];
					float y = (float)jArray[1];
					float z = (float)jArray[2];
					return new Vector3(x, y, z);
				}
				return Vector3.zero;
			}
			if (jToken.Type == JTokenType.Object)
			{
				JObject jObject = (JObject)jToken;
				if (!jObject.HasValues)
				{
					return Vector3.zero;
				}
				float x2 = (float)(jObject["x"] ?? ((JToken)0));
				float y2 = (float)(jObject["y"] ?? ((JToken)0));
				float z2 = (float)(jObject["z"] ?? ((JToken)0));
				return new Vector3(x2, y2, z2);
			}
			return Vector3.zero;
		}

		public override void WriteJson(JsonWriter writer, Vector3 value, JsonSerializer serializer)
		{
			if (Mathf.Approximately(value.x, value.y) && Mathf.Approximately(value.y, value.z))
			{
				writer.WriteValue(value.x);
				return;
			}
			JObject jObject = new JObject();
			jObject.Add("x", value.x);
			jObject.Add("y", value.y);
			jObject.Add("z", value.z);
			jObject.WriteTo(writer);
		}
	}

	public class QuaternionConverter : JsonConverter<Quaternion>
	{
		public override bool CanRead
		{
			get
			{
				return true;
			}
		}

		public override bool CanWrite
		{
			get
			{
				return true;
			}
		}

		public override Quaternion ReadJson(JsonReader reader, Type objectType, Quaternion existingValue, bool hasExistingValue, JsonSerializer serializer)
		{
			JObject jObject = JObject.Load(reader);
			float x = (float)jObject["x"];
			float y = (float)jObject["y"];
			float z = (float)jObject["z"];
			float w = (float)jObject["w"];
			return new Quaternion(x, y, z, w);
		}

		public override void WriteJson(JsonWriter writer, Quaternion value, JsonSerializer serializer)
		{
			JObject jObject = new JObject();
			jObject.Add("x", value.x);
			jObject.Add("y", value.y);
			jObject.Add("z", value.z);
			jObject.Add("w", value.w);
			jObject.WriteTo(writer);
		}
	}

	public class SkipEmptyContractResolver : DefaultContractResolver
	{
		protected override JsonProperty CreateProperty(MemberInfo member, MemberSerialization memberSerialization)
		{
			JsonProperty property = base.CreateProperty(member, memberSerialization);
			if (property.PropertyType == typeof(string))
			{
				property.ShouldSerialize = (object instance) => !string.IsNullOrWhiteSpace((string)property.ValueProvider.GetValue(instance));
			}
			else if (typeof(IEnumerable).IsAssignableFrom(property.PropertyType))
			{
				property.ShouldSerialize = (object instance) =>
				{
					IEnumerable enumerable = property.ValueProvider.GetValue(instance) as IEnumerable;
					return enumerable != null && enumerable.Cast<object>().Any();
				};
			}
			return property;
		}
	}

	public const float VERSION = 6f;

	private static LevelSerializer _instance = null;

	public static Texture2D[] thumbnails;

	public static PlayerPositionCache playerPosition;

	public static PlayerPositionCache playerPositionZero;

	private static string slotsDir;

	private static JsonSerializerSettings jsonSettings = new JsonSerializerSettings();

	private static List<GameObject> selectableObjects = new List<GameObject>();

	private static List<CableSocket> cableSockets = new List<CableSocket>();

	private static List<CableSocket> otherCableSockets = new List<CableSocket>();

	private static List<ReflectionProbe> reflectionProbes = new List<ReflectionProbe>();

	private GameObject container;

	private Dictionary<string, string> systemUpdates = new Dictionary<string, string>
	{
		{ "Sega Genesis / Sega Mega Drive (Europe)", "Sega Genesis" },
		{ "SNES (PAL) / Super Famicom", "SNES (PAL)" }
	};

	private Dictionary<string, float> rotationUpdates = new Dictionary<string, float>
	{
		{ "SNES", 2.1f },
		{ "NES", 2.2f },
		{ "GameCube", 2.3f },
		{ "PlayStation 2", 2.4f },
		{ "Video (DVD)", 2.4f }
	};

	public static LevelSerializer Instance
	{
		get
		{
			if (_instance == null)
			{
				_instance = Utils.FindObjectOfType<LevelSerializer>();
			}
			return _instance;
		}
	}

	public static void StaticInit()
	{
		slotsDir = Path.GetFullPath("Saved Data/Rooms");
		Directory.CreateDirectory(slotsDir);
		SavePlayerPosition();
		playerPositionZero = new PlayerPositionCache
		{
			bodyPosition = playerPosition.bodyPosition,
			cameraPosition = playerPosition.cameraPosition,
			cameraRotation = playerPosition.cameraRotation,
			height = playerPosition.height
		};
		thumbnails = new Texture2D[Settings.MaxSaveSlots + 3];
		for (int i = 0; i < thumbnails.Length; i++)
		{
			string slotThumbPath = GetSlotThumbPath(i);
			thumbnails[i] = null;
			if (File.Exists(slotThumbPath))
			{
				byte[] data = File.ReadAllBytes(slotThumbPath);
				thumbnails[i] = new Texture2D(2, 2);
				thumbnails[i].LoadImage(data);
				thumbnails[i].wrapMode = TextureWrapMode.Clamp;
			}
		}
		jsonSettings.DefaultValueHandling = DefaultValueHandling.Ignore;
		jsonSettings.NullValueHandling = NullValueHandling.Ignore;
		jsonSettings.Formatting = Formatting.Indented;
		jsonSettings.Converters.Add(new Vector3Converter());
		jsonSettings.Converters.Add(new QuaternionConverter());
		jsonSettings.ContractResolver = new SkipEmptyContractResolver();
	}

	public void OnEnable()
	{
		if (container == null)
		{
			container = GameObject.Find("LevelSerializerContainer") ?? new GameObject("LevelSerializerContainer");
			container.transform.position = Vector3.zero;
			container.transform.rotation = Quaternion.identity;
			container.transform.localScale = Vector3.one;
		}
		if (playerPosition != null)
		{
			LoadPlayerPosition();
		}
		SelectableManager.Clear();
	}

	public override void OnStartClient()
	{
		if (!base.isClientOnly)
		{
			StartCoroutine(StartHostCoroutine());
		}
	}

	private IEnumerator StartHostCoroutine()
	{
		while (!LevelManager.IsLoaded)
		{
			yield return null;
		}
		if (WillLoadLevel())
		{
			Load(Settings.AutoLoadLevel);
		}
		else
		{
			SaveMenu.RefreshItemCounter();
		}
	}

	public static bool WillLoadLevel()
	{
		if (Settings.AutoLoadLevel > 0)
		{
			return File.Exists(GetSlotPath(Settings.AutoLoadLevel));
		}
		return false;
	}

	public static string GetSlotPath(int index)
	{
		return slotsDir + "\\Slot" + index + ".json";
	}

	public static string GetSlotThumbPath(int index)
	{
		return slotsDir + "\\Slot" + index + ".png";
	}

	public static bool SlotHasData(int index)
	{
		return File.Exists(GetSlotPath(index));
	}

	public static string GetSlotDate(int index)
	{
		string slotPath = GetSlotPath(index);
		if (!File.Exists(slotPath))
		{
			return null;
		}
		return File.GetLastWriteTime(slotPath).ToString("(MM/dd/yyyy HH:mm)");
	}

	public void Save(int index)
	{
		StartCoroutine(SaveCoroutine(index));
	}

	public void Load(int index)
	{
		StartCoroutine(LoadCoroutine(index));
	}

	public void Clear(int index)
	{
		try
		{
			File.Delete(GetSlotPath(index));
			File.Delete(GetSlotThumbPath(index));
		}
		catch (Exception)
		{
		}
	}

	public IEnumerator SaveCoroutine(int index)
	{
		if (!GameManager.isHeadless)
		{
			thumbnails[index] = ThumbnailCamera.SaveThumbnail(GetSlotThumbPath(index));
		}
		JsonLevel level = new JsonLevel
		{
			version = 6f,
			time = TimeManager.Time,
			realTime = TimeManager.RealTime
		};
		if ((bool)FanController.Instance)
		{
			level.dimmer = FanController.Instance.dimmer;
			level.ceilingLight = FanController.Instance.LightEnabled;
			level.fan = FanController.Instance.spinning;
		}
		level.season = SeasonManager.SavedSeason;
		List<GameObject> attachedGames = new List<GameObject>();
		List<GameObject> embeddedScreens = new List<GameObject>();
		List<GameObject> cableConnections = new List<GameObject>();
		GameSystem[] array = UnityEngine.Object.FindObjectsOfType<GameSystem>();
		foreach (GameSystem gameSystem in array)
		{
			if (string.IsNullOrEmpty(gameSystem.systemName))
			{
				continue;
			}
			Dictionary<int, int> dictionary = new Dictionary<int, int>();
			gameSystem.GetComponentsInChildren(cableSockets);
			for (int j = 0; j < cableSockets.Count; j++)
			{
				if (cableSockets[j].isSystem && (bool)cableSockets[j].ConnectedObject)
				{
					cableConnections.Add(cableSockets[j].ConnectedObject);
					dictionary[j] = cableConnections.Count - 1;
				}
			}
			int embedded_screen = -1;
			if ((bool)gameSystem.GetComponent<ScreenController>())
			{
				embeddedScreens.Add(gameSystem.gameObject);
				embedded_screen = embeddedScreens.Count - 1;
			}
			List<JsonSystem> systems = level.systems;
			JsonSystem jsonSystem = new JsonSystem
			{
				id = gameSystem.systemName.Split('|')[0],
				path = gameSystem.GamePath
			};
			Game game = gameSystem.Game;
			jsonSystem.crc = ((((game != null) ? game.crc : null) != null && gameSystem.Game.crc != "00000000|crc" && gameSystem.Game.crc != "DETECT|crc") ? gameSystem.Game.crc : null);
			jsonSystem.open = gameSystem.SystemState.IsOpenOrOpening;
			jsonSystem.connections = ((dictionary.Count > 0) ? dictionary : null);
			jsonSystem.embedded_screen = embedded_screen;
			jsonSystem.Transform = gameSystem.transform;
			systems.Add(jsonSystem);
			if ((bool)gameSystem.GameMedium)
			{
				attachedGames.Add(gameSystem.GameMedium.gameObject);
			}
		}
		yield return null;
		selectableObjects.Clear();
		Selectable[] array2 = UnityEngine.Object.FindObjectsOfType<Selectable>();
		foreach (Selectable selectable in array2)
		{
			if (!selectableObjects.Contains(selectable.gameObject))
			{
				selectableObjects.Add(selectable.gameObject);
				string text = selectable.gameObject.name;
				if (text.EndsWith("(Clone)"))
				{
					text = text.Replace("(Clone)", "");
				}
				int num = -1;
				if (PropManager.IsObjectType(text) || (num = embeddedScreens.IndexOf(selectable.gameObject)) > -1)
				{
					ISwitchable component = selectable.GetComponent<ISwitchable>();
					bool switched = component != null && component.Switched;
					ScreenController component2;
					float volume = (selectable.GetComponent<ScreenController>(out component2) ? component2.volume : 1f);
					level.objects.Add(new JsonObject
					{
						id = ((num > -1) ? null : text),
						connection = cableConnections.IndexOf(selectable.gameObject),
						embedded_screen = num,
						switched = switched,
						volume = volume,
						Transform = ((num > -1) ? null : selectable.transform)
					});
				}
			}
		}
		yield return null;
		CompoundObject[] array3 = UnityEngine.Object.FindObjectsOfType<CompoundObject>();
		foreach (CompoundObject compoundObject in array3)
		{
			string text2 = compoundObject.gameObject.name;
			if (text2.EndsWith("(Clone)"))
			{
				text2 = text2.Replace("(Clone)", "");
			}
			if (!PropManager.IsObjectType(text2))
			{
				continue;
			}
			List<JsonObject> list = new List<JsonObject>();
			foreach (Transform child in compoundObject.children)
			{
				list.Add(new JsonObject
				{
					id = child.gameObject.name,
					position = child.position,
					rotation = child.rotation,
					scale = child.localScale,
					frozen = FlexNetworkTransform.IsFrozen(child)
				});
			}
			level.compounds.Add(new JsonCompoundObject
			{
				id = text2,
				children = list,
				Transform = compoundObject.transform
			});
		}
		yield return null;
		GameMedium[] array4 = UnityEngine.Object.FindObjectsOfType<GameMedium>();
		foreach (GameMedium gameMedium in array4)
		{
			if (attachedGames.Contains(gameMedium.gameObject))
			{
				continue;
			}
			List<JsonGame> games = level.games;
			JsonGame obj = new JsonGame
			{
				path = gameMedium.path
			};
			object crc;
			if ((object)gameMedium != null)
			{
				Game game2 = gameMedium.game;
				if (((game2 != null) ? game2.crc : null) != null && gameMedium.game.crc != "00000000|crc" && gameMedium.game.crc != "DETECT|crc")
				{
					crc = gameMedium.game.crc;
					goto IL_062b;
				}
			}
			crc = null;
			goto IL_062b;
			IL_062b:
			obj.crc = (string)crc;
			obj.Transform = gameMedium.transform;
			games.Add(obj);
		}
		yield return null;
		try
		{
			File.WriteAllText(GetSlotPath(index), JsonConvert.SerializeObject(level, jsonSettings));
		}
		catch (Exception ex)
		{
			Debug.Log(ex.Message);
		}
	}

	private IEnumerator LoadCoroutine(int index)
	{
		yield return null;
		if (!File.Exists(GetSlotPath(index)))
		{
			yield break;
		}
		JsonLevel jsonLevel = JsonConvert.DeserializeObject<JsonLevel>(File.ReadAllText(GetSlotPath(index), Encoding.UTF8), jsonSettings);
		TimeManager.RealTime = jsonLevel.realTime;
		TimeManager.Time = jsonLevel.time;
		if ((bool)FanController.Instance)
		{
			FanController.Instance.Networkdimmer = Mathf.Clamp(Mathf.Round(jsonLevel.dimmer * 10f) / 10f, 0.2f, 1f);
			FanController.Instance.LightEnabled = jsonLevel.ceilingLight;
			FanController.Instance.Networkspinning = jsonLevel.fan;
		}
		SeasonManager.SetSeason((jsonLevel.season > -1) ? jsonLevel.season : Settings.Season);
		Dictionary<int, JsonObject> dictionary = new Dictionary<int, JsonObject>();
		Dictionary<int, GameObject> dictionary2 = new Dictionary<int, GameObject>();
		foreach (JsonObject @object in jsonLevel.objects)
		{
			if (@object.embedded_screen > -1)
			{
				dictionary.Add(@object.embedded_screen, @object);
			}
			else
			{
				if (@object.scale == Vector3.zero)
				{
					continue;
				}
				if (jsonLevel.version < 1f)
				{
					@object.id = @object.id.Replace("TV_80s", "TV_70s");
					@object.id = @object.id.Replace("Snack_Cheetos", "Cheetos");
					@object.id = @object.id.Replace("Snack_MMs", "M&M's");
					@object.id = @object.id.Replace("Snack_MilkyWay", "Milky Way");
					@object.id = @object.id.Replace("Snack_ReesesBites", "Reese's Bites");
					@object.id = @object.id.Replace("Snack_Ruffles", "Ruffles");
					@object.id = @object.id.Replace("Snack_Snickers", "Snickers");
					if (@object.id == "TV_70s" && @object.scale.z < 0.9f)
					{
						@object.id = "TV_70s (Small)";
					}
					if (@object.id == "TV_90s")
					{
						if (@object.scale.z > 1.5f)
						{
							@object.id = "TV_90s (Huge)";
						}
						else if (@object.scale.z < 0.95f)
						{
							@object.id = "TV_90s (Small)";
						}
					}
				}
				GameObject objectPrefabById = PropManager.GetObjectPrefabById(@object.id);
				if (!(objectPrefabById == null))
				{
					Transform transform = UnityEngine.Object.Instantiate(objectPrefabById, container.transform).transform;
					transform.position = @object.position;
					transform.rotation = @object.rotation;
					transform.localScale = @object.scale;
					bool flag = ProcessTempCustomLevel(@object.id, transform);
					NetworkServer.Spawn(transform.gameObject);
					FlexNetworkTransform flex;
					if ((@object.frozen | flag) && FlexNetworkTransform.FindFlex(transform, out flex))
					{
						flex.CmdFreeze(true);
					}
					ISwitchable component = transform.GetComponent<ISwitchable>();
					if (component != null)
					{
						component.Switched = @object.switched;
					}
					ScreenController component2;
					if (transform.GetComponent<ScreenController>(out component2))
					{
						component2.Networkvolume = @object.volume;
					}
					if (@object.connection > -1)
					{
						dictionary2[@object.connection] = transform.gameObject;
					}
				}
			}
		}
		foreach (JsonCompoundObject compound in jsonLevel.compounds)
		{
			if (compound.scale == Vector3.zero || compound.children.Any((JsonObject child) => child.scale == Vector3.zero))
			{
				continue;
			}
			GameObject objectPrefabById2 = PropManager.GetObjectPrefabById(compound.id);
			if (objectPrefabById2 == null)
			{
				continue;
			}
			container.SetActive(false);
			Transform transform2 = UnityEngine.Object.Instantiate(objectPrefabById2, container.transform).transform;
			transform2.position = compound.position;
			transform2.rotation = compound.rotation;
			transform2.localScale = compound.scale;
			CompoundObject component3;
			if (transform2.GetComponent<CompoundObject>(out component3))
			{
				foreach (Transform child in component3.children)
				{
					foreach (JsonObject child2 in compound.children)
					{
						if (child.name == child2.id)
						{
							child.position = child2.position;
							child.rotation = child2.rotation;
							child.localScale = child2.scale;
							if (child2.frozen)
							{
								component3.Freeze(child, true);
							}
						}
					}
				}
			}
			NetworkServer.Spawn(transform2.gameObject);
			container.gameObject.SetActive(true);
		}
		bool flag2 = false;
		List<ValueTuple<JsonSystem, GameSystem>> list = new List<ValueTuple<JsonSystem, GameSystem>>();
		foreach (JsonSystem system in jsonLevel.systems)
		{
			if (system.scale == Vector3.zero)
			{
				continue;
			}
			if (jsonLevel.version < 6f)
			{
				if (systemUpdates.ContainsKey(system.id))
				{
					system.id = systemUpdates[system.id];
				}
				else if (systemUpdates.ContainsKey(system.id.Split('|')[0]))
				{
					system.id = systemUpdates[system.id.Split('|')[0]];
				}
			}
			Prop prop = PropManager.FindSystem(system.id);
			if (prop.prefab == null || (system.id.StartsWith("ugc_") && prop.media == "Generic"))
			{
				continue;
			}
			GameSystem component4 = UnityEngine.Object.Instantiate(prop.prefab).GetComponent<GameSystem>();
			list.Add(new ValueTuple<JsonSystem, GameSystem>(system, component4));
			if ((bool)component4.GetComponent<GenericSystem>())
			{
				component4.NetworksystemName = system.id;
			}
			component4.transform.position = system.position;
			component4.transform.rotation = system.rotation;
			component4.transform.localScale = system.scale;
			float value;
			if (jsonLevel.version < 6f && rotationUpdates.TryGetValue(system.id, out value) && jsonLevel.version < value)
			{
				component4.transform.Rotate(90f, 0f, 0f);
				flag2 = true;
			}
			bool flag3 = ProcessTempCustomLevel(system.id, component4.transform);
			if (!string.IsNullOrEmpty(system.path))
			{
				Game game = GamesManager.FindGame(system.path) ?? GamesManager.FindGameByCRC(system.crc);
				if (game != null)
				{
					component4.SetStartingGame(game.path);
				}
			}
			JsonObject value2;
			ScreenController component5;
			if (dictionary.TryGetValue(system.embedded_screen, out value2) && component4.GetComponent<ScreenController>(out component5))
			{
				component5.Networkvolume = value2.volume;
				ISwitchable component6 = component4.GetComponent<ISwitchable>();
				if (component6 != null)
				{
					component6.Switched = value2.switched;
				}
				if (value2.connection > -1)
				{
					dictionary2[value2.connection] = component4.gameObject;
				}
			}
			GameObject value3;
			if (system.connection >= 0 && dictionary2.TryGetValue(system.connection, out value3))
			{
				component4.Screen = value3;
			}
			component4.SystemState.startOpen = system.open;
			NetworkServer.Spawn(component4.gameObject);
			FlexNetworkTransform flex2;
			if ((system.frozen | flag3) && FlexNetworkTransform.FindFlex(component4.transform, out flex2))
			{
				flex2.CmdFreeze(true);
			}
		}
		foreach (var item3 in list)
		{
			JsonSystem item = item3.Item1;
			GameSystem item2 = item3.Item2;
			Dictionary<int, int> connections = item.connections;
			if (connections == null || connections.Count <= 0)
			{
				continue;
			}
			item2.GetComponentsInChildren(cableSockets);
			for (int num = 0; num < cableSockets.Count; num++)
			{
				int value4;
				GameObject value5;
				if (!cableSockets[num].isSystem || !item.connections.TryGetValue(num, out value4) || !dictionary2.TryGetValue(value4, out value5))
				{
					continue;
				}
				value5.GetComponentsInChildren(otherCableSockets);
				foreach (CableSocket otherCableSocket in otherCableSockets)
				{
					if (!otherCableSocket.isSystem && cableSockets[num].socketType == otherCableSocket.socketType)
					{
						cableSockets[num].ManualConnect(otherCableSocket);
						break;
					}
				}
			}
		}
		foreach (JsonGame game3 in jsonLevel.games)
		{
			if (game3.scale == Vector3.zero)
			{
				continue;
			}
			GameMedium medium = GamesManager.GetMedium(game3.path);
			if (medium == null)
			{
				Game game2 = GamesManager.FindGameByCRC(game3.crc);
				if (game2 != null)
				{
					medium = GamesManager.GetMedium(game2.path);
				}
			}
			if ((bool)medium)
			{
				medium.transform.position = game3.position;
				medium.transform.rotation = game3.rotation;
				medium.transform.localScale = game3.scale;
				float value6;
				if (jsonLevel.version < 6f && rotationUpdates.TryGetValue(medium.game.media, out value6) && jsonLevel.version < value6)
				{
					medium.transform.Rotate(90f, 0f, 0f);
					flag2 = true;
				}
				if (jsonLevel.version < 4f && medium.game.media == "PlayStation")
				{
					medium.transform.Rotate(0f, 0f, 180f);
				}
				NetworkServer.Spawn(medium.gameObject);
				FlexNetworkTransform flex3;
				if (game3.frozen && FlexNetworkTransform.FindFlex(medium.transform, out flex3))
				{
					flex3.CmdFreeze(true);
				}
			}
		}
		SaveMenu.RefreshItemCounter();
		if (!flag2)
		{
			yield break;
		}
		List<Rigidbody> rigidbodies = new List<Rigidbody>();
		Selectable[] array = UnityEngine.Object.FindObjectsOfType<Selectable>();
		foreach (Selectable selectable in array)
		{
			rigidbodies.Add(selectable.GetComponent<Rigidbody>());
		}
		for (int i = 0; i < 80; i++)
		{
			foreach (Rigidbody item4 in rigidbodies)
			{
				if (item4 != null)
				{
					if (i == 0)
					{
						item4.constraints = RigidbodyConstraints.FreezeAll;
					}
					else if (i == 20)
					{
						item4.constraints = RigidbodyConstraints.None;
					}
					else if (i > 20)
					{
						item4.linearVelocity = Vector3.zero;
					}
				}
			}
			yield return null;
		}
	}

	private static bool ProcessTempCustomLevel(string id, Transform transform)
	{
		if (!LevelManager.TempCustomLevel.ids.Contains(id))
		{
			return false;
		}
		if (!LevelManager.TempCustomLevel.keepPositionIds.Contains(id))
		{
			transform.position = Vector3.zero;
			transform.rotation = Quaternion.identity;
			transform.localScale = Vector3.one;
		}
		transform.gameObject.GetComponentsInChildren(reflectionProbes);
		foreach (ReflectionProbe reflectionProbe in reflectionProbes)
		{
			ReflectionProbeManager.AddLevelProbe(reflectionProbe);
		}
		return true;
	}

	public static List<string> GetPreloadHashes()
	{
		if (!WillLoadLevel())
		{
			return new List<string>();
		}
		JsonLevel jsonLevel = JsonConvert.DeserializeObject<JsonLevel>(File.ReadAllText(GetSlotPath(Settings.AutoLoadLevel), Encoding.UTF8), jsonSettings);
		List<string> list = (from x in jsonLevel.objects.Select((JsonObject x) => x.id).Union(jsonLevel.compounds.Select((JsonCompoundObject x) => x.id))
			where !string.IsNullOrEmpty(x)
			select x).ToList();
		List<string> list2 = (from x in jsonLevel.systems.Select((JsonSystem x) => x.path).Union(jsonLevel.games.Select((JsonGame x) => x.path))
			where !string.IsNullOrEmpty(x)
			select x).ToList();
		List<string> list3 = (from x in jsonLevel.systems
			select x.id into x
			where !string.IsNullOrEmpty(x)
			select x).ToList();
		List<Prop> list4 = new List<Prop>();
		foreach (string item in list)
		{
			list4.Add(PropManager.GetObjectById(item));
		}
		foreach (string item2 in list3)
		{
			list4.Add(PropManager.FindSystem(item2));
		}
		foreach (string item3 in list2)
		{
			Game game = GamesManager.FindGame(item3);
			list4.Add(PropManager.FindMedium((game != null) ? game.media : null));
		}
		return (from item in list4
			where item != null && item.IsUGC
			select item.hash).Distinct().ToList();
	}

	public static void SavePlayerPosition()
	{
		if (playerPosition == null)
		{
			playerPosition = new PlayerPositionCache();
		}
		if (PlayerVRSetup.VREnabled)
		{
			playerPosition.bodyPosition = PlayerVRSetup.Instance.transform.localPosition;
			playerPosition.cameraPosition = PlayerVRSetup.PlayerRig.localPosition;
			playerPosition.cameraRotation = PlayerVRSetup.PlayerRig.localRotation;
			playerPosition.height = PlayerVRSetup.HeightContainer.localPosition.y;
		}
		else
		{
			playerPosition.bodyPosition = PlayerVRSetup.PlayerRig.localPosition;
			playerPosition.cameraPosition = PlayerVRSetup.PlayerCamera.transform.localPosition;
			playerPosition.cameraRotation = PlayerVRSetup.PlayerCamera.transform.localRotation;
		}
	}

	public static void LoadPlayerPosition(PlayerPositionCache newPosition = null)
	{
		if (newPosition != null)
		{
			playerPosition = null;
		}
		else
		{
			newPosition = playerPosition;
		}
		if (newPosition != null)
		{
			if (PlayerVRSetup.VREnabled)
			{
				PlayerVRSetup.Instance.transform.localPosition = newPosition.bodyPosition;
				PlayerVRSetup.PlayerRig.localPosition = newPosition.cameraPosition;
				PlayerVRSetup.PlayerRig.localRotation = newPosition.cameraRotation;
				Vector3 localPosition = PlayerVRSetup.HeightContainer.localPosition;
				localPosition.y = newPosition.height;
				PlayerVRSetup.HeightContainer.localPosition = localPosition;
			}
			else
			{
				PlayerVRSetup.PlayerRig.localPosition = newPosition.bodyPosition;
				PlayerVRSetup.PlayerCamera.transform.localPosition = newPosition.cameraPosition;
				PlayerVRSetup.PlayerCamera.transform.localRotation = newPosition.cameraRotation;
			}
		}
	}

	private void MirrorProcessed()
	{
	}
}
