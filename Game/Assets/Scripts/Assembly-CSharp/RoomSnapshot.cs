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
using UnityEngine;

public class RoomSnapshot
{
	public static void Save()
	{
		CoroutineManager.StartJob(SaveCoroutine(), (Exception ex) =>
		{
			UnityEngine.Debug.LogException(ex);
			CoroutineManager.Instance.Invoke(() =>
			{
				AudioSource.PlayClipAtPoint(Resources.Load<AudioClip>("error"), PlayerVRSetup.PlayerCamera.transform.position);
			}, 1.5f);
		});
	}

	private static IEnumerator SaveCoroutine()
	{
		Stopwatch timer = Stopwatch.StartNew();
		GameManager.SecretFound();
		yield return null;
		yield return null;
		yield return null;
		if (!NetworkServer.active && !NetworkManager.ServerAllowSnapshot)
		{
			yield return new WaitForSecondsRealtime(1.5f);
			AudioSource.PlayClipAtPoint(Resources.Load<AudioClip>("error"), PlayerVRSetup.PlayerCamera.transform.position);
			yield break;
		}
		LongPath.Directories.Clear();
		string fileName = (NetworkServer.active ? SessionPlayer.LocalPlayer.playerName.Replace("Player 1", "Local") : NetworkManager.ServerName.Replace("'s Room", "").Replace("'s Server", ""));
		string snapshotFolder = string.Format("Saved Data\\Snapshots\\{0} {1:yyyy-MM-dd_HH-mm-ss}\\", Utils.EscapeFileName(fileName), DateTime.Now);
		string text = "Custom\\UGC\\";
		BindingFlags bindingAttr = BindingFlags.Instance | BindingFlags.NonPublic;
		FieldInfo field = typeof(GameMedium).GetField("labelPath", bindingAttr);
		FieldInfo field2 = typeof(SystemCustomLabel).GetField("path", bindingAttr);
		FieldInfo field3 = typeof(SystemCustomLabel).GetField("filePath", bindingAttr);
		FieldInfo field4 = typeof(CustomTextureLoader).GetField("labelPath", bindingAttr);
		FieldInfo field5 = typeof(CustomTextureLoader).GetField("uv", bindingAttr);
		FieldInfo field6 = typeof(CustomMaterialLoader).GetField("uv", bindingAttr);
		FieldInfo field7 = typeof(CustomMaterialLoader).GetField("paths", bindingAttr);
		FieldInfo field8 = typeof(CustomMaterialLoader).GetField("remoteTextures", bindingAttr);
		List<string> list = (List<string>)typeof(PropManager).GetField("cdMedia", BindingFlags.Static | BindingFlags.NonPublic).GetValue(null);
		List<Game> list2 = new List<Game>();
		List<string> list3 = new List<string>();
		new List<string>();
		HashSet<Prop> hashSet = new HashSet<Prop>();
		Dictionary<string, List<Prop>> dictionary = new Dictionary<string, List<Prop>>();
		Dictionary<string, string> dictionary2 = new Dictionary<string, string>();
		Dictionary<string, string> dictionary3 = new Dictionary<string, string>();
		StringBuilder stringBuilder = new StringBuilder();
		foreach (KeyValuePair<string, List<GameObject>> spawnedHash in PropManager.spawnedHashes)
		{
			Prop prop;
			if (!PropManager.GetProp(spawnedHash.Key, out prop))
			{
				continue;
			}
			foreach (GameObject item in spawnedHash.Value)
			{
				if ((((object)item != null) ? item.GetComponent<Selectable>() : null) == null)
				{
					continue;
				}
				if (prop.is_media)
				{
					GameMedium component = item.GetComponent<GameMedium>();
					Game game = (((object)component != null) ? component.game : null);
					if (game == null || list2.Contains(game))
					{
						continue;
					}
					list2.Add(game);
					if (list.Contains(game.media) && !dictionary.ContainsKey(game.media))
					{
						dictionary.Add(game.media, PropManager.FindCompatibleSystems(game.media));
					}
					string text2 = snapshotFolder + game.folder + "/";
					if (!list3.Contains(text2))
					{
						list3.Add(text2);
						string contents = "media = \"" + game.media + "\"\ncore = \"" + game.core + "\"";
						LongPath.WriteAllText(text2 + "emuvr_core.txt", contents);
					}
					string path = snapshotFolder + game.path.Split('#')[0];
					if (!LongPath.Exists(path))
					{
						LongPath.WriteAllText(path, "");
					}
					string text3 = (string)field.GetValue(component);
					if (LongPath.Exists(text3) && !string.IsNullOrWhiteSpace(game.labelPath))
					{
						dictionary2[text3] = game.labelPath;
					}
					stringBuilder.AppendLine(game.path);
					stringBuilder.AppendLine(game.name);
					stringBuilder.AppendLine(game.crc);
				}
				SystemCustomLabel componentInChildren;
				if (prop.is_system && (object)(componentInChildren = item.GetComponentInChildren<SystemCustomLabel>()) != null)
				{
					string value = (string)field2.GetValue(componentInChildren);
					string text4 = (string)field3.GetValue(componentInChildren);
					if (LongPath.Exists(text4) && !string.IsNullOrWhiteSpace(value))
					{
						dictionary2[text4] = value;
					}
				}
				if (prop.IsUGC)
				{
					hashSet.Add(prop);
				}
			}
		}
		foreach (KeyValuePair<string, List<Prop>> item2 in dictionary)
		{
			List<Prop> list4 = item2.Value.Where((Prop prop2) => prop2.media.ContainsIgnoreCase("|media=dis")).ToList();
			if (list4.Count > 0 && !list4.Intersect(hashSet).Any())
			{
				hashSet.Add(list4[0]);
			}
		}
		foreach (Prop item3 in hashSet)
		{
			string text5 = Path.GetFileNameWithoutExtension(item3.remotePath ?? item3.path);
			if (!text5.Contains("temp_level_stopgap"))
			{
				text5 = Regex.Replace(item3.id, "^ugc_", "");
			}
			string text6 = snapshotFolder + text + text5;
			string text7 = text6;
			int num = 1;
			while (LongPath.Exists(text7 + ".ugc"))
			{
				text7 = string.Format("{0} ({1})", text6, num++);
			}
			text7 += ".ugc";
			string text8 = text + item3.path;
			string text9 = text + "Cache\\" + item3.hash + ".ugc";
			string text10 = null;
			if (NetworkServer.active)
			{
				text10 = text + item3.path;
			}
			else if (LongPath.Exists(text9))
			{
				text10 = text9;
			}
			else if (LongPath.Exists(text8))
			{
				text10 = text8;
			}
			if (text10 != null)
			{
				LongPath.Copy(text10, text7);
			}
		}
		Vector4 vector = new Vector4(1f, 1f, 0f, 0f);
		string[] array = new string[5] { "", "_glossiness", "_roughness", "_emissive", "_normal" };
		CustomTextureLoader[] array2 = UnityEngine.Object.FindObjectsOfType<CustomTextureLoader>();
		foreach (CustomTextureLoader customTextureLoader in array2)
		{
			Renderer component2 = customTextureLoader.gameObject.GetComponent<Renderer>();
			if (!customTextureLoader.gameObject.activeInHierarchy || !component2.enabled)
			{
				continue;
			}
			string text11 = (string)field4.GetValue(customTextureLoader);
			if (!LongPath.Exists(text11) || string.IsNullOrWhiteSpace(customTextureLoader.path))
			{
				continue;
			}
			dictionary2[text11] = customTextureLoader.path + ".png";
			if (!customTextureLoader.materialOverride)
			{
				Vector4 vector2 = (Vector4)field5.GetValue(customTextureLoader) / customTextureLoader.uvMultiplier;
				if (vector2 != vector)
				{
					dictionary3[customTextureLoader.path + ".txt"] = string.Format("tiling_x = \"{0}\"\ntiling_y = \"{1}\"\noffset_x = \"{2}\"\noffset_y = \"{3}\"", vector2.x, vector2.y, vector2.z, vector2.w);
				}
			}
		}
		CustomMaterialLoader[] array3 = UnityEngine.Object.FindObjectsOfType<CustomMaterialLoader>();
		foreach (CustomMaterialLoader customMaterialLoader in array3)
		{
			string[] array4 = (string[])field7.GetValue(customMaterialLoader);
			RemoteTextureManager.RemoteTexture[] array5 = (RemoteTextureManager.RemoteTexture[])field8.GetValue(customMaterialLoader);
			for (int num3 = 0; num3 < array4.Length; num3++)
			{
				string text12 = null;
				RemoteTextureManager.RemoteTexture obj = array5[num3];
				if (((obj != null) ? obj.CacheFilePath : null) != null)
				{
					text12 = array5[num3].CacheFilePath;
				}
				else if (!string.IsNullOrEmpty(array4[num3]) && !array4[num3].StartsWith("_"))
				{
					text12 = array4[num3];
				}
				if (text12 != null)
				{
					dictionary2[text12] = customMaterialLoader.path + array[num3] + ".png";
				}
			}
			Vector4 vector3 = (Vector4)field6.GetValue(customMaterialLoader);
			if (vector3 != vector)
			{
				dictionary3[customMaterialLoader.path + ".txt"] = string.Format("tiling_x = \"{0}\"\ntiling_y = \"{1}\"\noffset_x = \"{2}\"\noffset_y = \"{3}\"", vector3.x, vector3.y, vector3.z, vector3.w);
			}
		}
		foreach (KeyValuePair<string, string> item4 in dictionary2)
		{
			string text13 = snapshotFolder + item4.Value;
			if (!LongPath.Exists(text13))
			{
				LongPath.Copy(item4.Key, text13);
			}
		}
		foreach (KeyValuePair<string, string> item5 in dictionary3)
		{
			string path2 = snapshotFolder + item5.Key;
			if (!LongPath.Exists(path2))
			{
				LongPath.WriteAllText(path2, item5.Value);
			}
		}
		LongPath.WriteAllText(snapshotFolder + "Game Scanner/emuvr_playlist.txt", stringBuilder.ToString());
		if (stringBuilder.Length > 0)
		{
			LongPath.WriteAllText(snapshotFolder + "Games/All files here are empty placeholders.txt", "These are empty mock ROM files that allow you to load the saved room with all its objects.");
		}
		yield return LevelSerializer.Instance.SaveCoroutine(0);
		if (LongPath.Exists("Saved Data\\Rooms\\Slot0.json"))
		{
			LongPath.Move("Saved Data\\Rooms\\Slot0.json", snapshotFolder + "Saved Data\\Room\\SlotXX.json");
		}
		if (LongPath.Exists("Saved Data\\Rooms\\Slot0.png"))
		{
			LongPath.Move("Saved Data\\Rooms\\Slot0.png", snapshotFolder + "Saved Data\\Room\\SlotXX.png");
		}
		yield return new WaitForSecondsRealtime(Math.Max(0f, 1f - (float)timer.Elapsed.TotalSeconds));
		AudioSource.PlayClipAtPoint(Resources.Load<AudioClip>("flash"), PlayerVRSetup.PlayerCamera.transform.position);
		UnityEngine.Debug.Log("Room snapshot saved to '" + snapshotFolder.TrimEnd('\\') + "'");
	}
}
