using System;
using System.Collections.Generic;
using System.Runtime.InteropServices;
using Mirror;

public class SeasonManager : NetworkBehaviour
{
	public enum Season
	{
		Unset = -1,
		Summer = 1,
		Fall = 2,
		Fall_Halloween = 3,
		Winter = 4,
		Winter_Christmas = 5
	}

	public static SeasonManager Instance;

	public static int SavedSeason = -1;

	public SeasonLoader fall;

	public SeasonDecorationLoader halloween;

	public SeasonLoader winter;

	public SeasonDecorationLoader christmas;

	private Season previousSeason = Season.Unset;

	private static bool _isWinter = false;

	[SyncVar(hook = "OnSeasonChanged")]
	private Season _currentSeason = Season.Unset;

	private Dictionary<Season, List<ISeason>> seasons = new Dictionary<Season, List<ISeason>>();

	public static List<ISeason> loadedSeasons = new List<ISeason>();

	public static bool IsWinter
	{
		get
		{
			if (_isWinter)
			{
				return LevelManager.TempCustomLevel.hasBackyard;
			}
			return false;
		}
	}

	public static Season CurrentSeason
	{
		get
		{
			if (!Instance)
			{
				return Season.Summer;
			}
			return Instance._currentSeason;
		}
		set
		{
			Instance.Network_currentSeason = value;
		}
	}

	public Season Network_currentSeason
	{
		get
		{
			return _currentSeason;
		}
		[param: In]
		set
		{
			if (!SyncVarEqual(value, ref _currentSeason))
			{
				Season currentSeason = _currentSeason;
				SetSyncVar(value, ref _currentSeason, 1uL);
				if (NetworkServer.localClientActive && !getSyncVarHookGuard(1uL))
				{
					setSyncVarHookGuard(1uL, true);
					OnSeasonChanged(currentSeason, value);
					setSyncVarHookGuard(1uL, false);
				}
			}
		}
	}

	private void Awake()
	{
		Instance = this;
		loadedSeasons.Clear();
		seasons.Add(Season.Fall, new List<ISeason> { fall });
		seasons.Add(Season.Fall_Halloween, new List<ISeason> { fall, halloween });
		seasons.Add(Season.Winter, new List<ISeason> { winter });
		seasons.Add(Season.Winter_Christmas, new List<ISeason> { winter, christmas });
	}

	public override void OnStartServer()
	{
		if (!LevelSerializer.WillLoadLevel())
		{
			SetSeason(Settings.Season);
		}
	}

	private void OnDisable()
	{
		for (int num = loadedSeasons.Count - 1; num >= 0; num--)
		{
			loadedSeasons[num].Unload();
			loadedSeasons.RemoveAt(num);
		}
	}

	public static void SetSeason(int season)
	{
		if (Instance == null || !Instance.isServer)
		{
			SavedSeason = -1;
			return;
		}
		Season currentSeason = Season.Summer;
		switch (season)
		{
		case 0:
		{
			int dayOfYear = DateTime.Now.DayOfYear;
			if (dayOfYear >= 339 || dayOfYear <= 5)
			{
				currentSeason = Season.Winter_Christmas;
			}
			else if (dayOfYear >= 334 || dayOfYear <= 59)
			{
				currentSeason = Season.Winter;
			}
			else if (dayOfYear >= 274 && dayOfYear <= 309)
			{
				currentSeason = Season.Fall_Halloween;
			}
			else if (dayOfYear >= 244 && dayOfYear <= 334)
			{
				currentSeason = Season.Fall;
			}
			break;
		}
		case 1:
			currentSeason = Season.Summer;
			break;
		case 2:
			currentSeason = Season.Fall;
			break;
		case 3:
			currentSeason = Season.Fall_Halloween;
			break;
		case 4:
			currentSeason = Season.Winter;
			break;
		case 5:
			currentSeason = Season.Winter_Christmas;
			break;
		}
		CurrentSeason = currentSeason;
		SavedSeason = season;
		if (!LevelSerializer.WillLoadLevel() && Settings.Season != season)
		{
			Settings.Season = season;
		}
	}

	public static void LoadSeason()
	{
		List<ISeason> value;
		if (!Instance.seasons.TryGetValue(CurrentSeason, out value))
		{
			value = new List<ISeason>();
		}
		for (int num = loadedSeasons.Count - 1; num >= 0; num--)
		{
			if (!value.Contains(loadedSeasons[num]))
			{
				loadedSeasons[num].Unload();
				loadedSeasons.RemoveAt(num);
			}
		}
		foreach (ISeason item in value)
		{
			if (!loadedSeasons.Contains(item))
			{
				item.Load();
				loadedSeasons.Add(item);
			}
		}
		if (Instance.previousSeason != CurrentSeason)
		{
			Instance.previousSeason = CurrentSeason;
			ReflectionProbeManager.ForceReflectionUpdate();
		}
	}

	private void OnSeasonChanged(Season oldSeason, Season newSeason)
	{
		_isWinter = newSeason == Season.Winter || newSeason == Season.Winter_Christmas;
		LoadSeason();
	}

	private void MirrorProcessed()
	{
	}

	public override bool SerializeSyncVars(NetworkWriter writer, bool forceAll)
	{
		bool result = base.SerializeSyncVars(writer, forceAll);
		if (forceAll)
		{
			writer.WritePackedInt32((int)_currentSeason);
			return true;
		}
		writer.WritePackedUInt64(base.syncVarDirtyBits);
		if ((base.syncVarDirtyBits & 1L) != 0L)
		{
			writer.WritePackedInt32((int)_currentSeason);
			result = true;
		}
		return result;
	}

	public override void DeserializeSyncVars(NetworkReader reader, bool initialState)
	{
		base.DeserializeSyncVars(reader, initialState);
		if (initialState)
		{
			Season currentSeason = _currentSeason;
			Network_currentSeason = (Season)reader.ReadPackedInt32();
			if (!SyncVarEqual(currentSeason, ref _currentSeason))
			{
				OnSeasonChanged(currentSeason, _currentSeason);
			}
			return;
		}
		long num = (long)reader.ReadPackedUInt64();
		if ((num & 1L) != 0L)
		{
			Season currentSeason2 = _currentSeason;
			Network_currentSeason = (Season)reader.ReadPackedInt32();
			if (!SyncVarEqual(currentSeason2, ref _currentSeason))
			{
				OnSeasonChanged(currentSeason2, _currentSeason);
			}
		}
	}
}
