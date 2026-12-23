using Mirror;

public class ConnectionMessage : MessageBase
{
	public int playerIndex = -1;

	public bool isLocalPlayer;

	public bool isReadyLobby;

	public float readyProgress;

	public string playerName;

	public string deviceIdentifier;

	public string[] spawnedPropHashes;

	public float[] spawnedPropStates;

	public override void Serialize(NetworkWriter writer)
	{
		base.Serialize(writer);
		writer.WritePackedInt32(playerIndex);
		writer.WriteBoolean(isLocalPlayer);
		writer.WriteBoolean(isReadyLobby);
		writer.WriteSingle(readyProgress);
		writer.WriteString(playerName);
		writer.WriteString(deviceIdentifier);
		GeneratedNetworkCode._WriteArrayString_None(writer, spawnedPropHashes);
		GeneratedNetworkCode._WriteArraySingle_None(writer, spawnedPropStates);
	}

	public override void Deserialize(NetworkReader reader)
	{
		base.Deserialize(reader);
		playerIndex = reader.ReadPackedInt32();
		isLocalPlayer = reader.ReadBoolean();
		isReadyLobby = reader.ReadBoolean();
		readyProgress = reader.ReadSingle();
		playerName = reader.ReadString();
		deviceIdentifier = reader.ReadString();
		spawnedPropHashes = GeneratedNetworkCode._ReadArrayString_None(reader);
		spawnedPropStates = GeneratedNetworkCode._ReadArraySingle_None(reader);
	}
}
