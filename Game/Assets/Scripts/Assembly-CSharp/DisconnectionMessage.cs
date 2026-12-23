using Mirror;

public class DisconnectionMessage : MessageBase
{
	public int playerIndex = -1;

	public override void Serialize(NetworkWriter writer)
	{
		base.Serialize(writer);
		writer.WritePackedInt32(playerIndex);
	}

	public override void Deserialize(NetworkReader reader)
	{
		base.Deserialize(reader);
		playerIndex = reader.ReadPackedInt32();
	}
}
