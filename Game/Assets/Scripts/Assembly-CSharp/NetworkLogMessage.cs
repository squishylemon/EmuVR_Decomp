using Mirror;

public class NetworkLogMessage : MessageBase
{
	public int playerIndex = -999;

	public string text;

	public override void Serialize(NetworkWriter writer)
	{
		base.Serialize(writer);
		writer.WritePackedInt32(playerIndex);
		writer.WriteString(text);
	}

	public override void Deserialize(NetworkReader reader)
	{
		base.Deserialize(reader);
		playerIndex = reader.ReadPackedInt32();
		text = reader.ReadString();
	}
}
