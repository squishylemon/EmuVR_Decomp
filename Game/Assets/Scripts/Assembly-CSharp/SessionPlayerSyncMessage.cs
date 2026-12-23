using Mirror;

public class SessionPlayerSyncMessage : MessageBase
{
	public int playerIndex = -1;

	public bool isReadyLobby;

	public float readyProgress;

	public int isLateJoiner = -1;

	public string playerName;

	public string serverName;

	public override void Serialize(NetworkWriter writer)
	{
		base.Serialize(writer);
		writer.WritePackedInt32(playerIndex);
		writer.WriteBoolean(isReadyLobby);
		writer.WriteSingle(readyProgress);
		writer.WritePackedInt32(isLateJoiner);
		writer.WriteString(playerName);
		writer.WriteString(serverName);
	}

	public override void Deserialize(NetworkReader reader)
	{
		base.Deserialize(reader);
		playerIndex = reader.ReadPackedInt32();
		isReadyLobby = reader.ReadBoolean();
		readyProgress = reader.ReadSingle();
		isLateJoiner = reader.ReadPackedInt32();
		playerName = reader.ReadString();
		serverName = reader.ReadString();
	}
}
