using Mirror;

public class SyncPropsMessage : MessageBase
{
	public int playerIndex = -1;

	public string[] hashes;

	public float[] states;

	public string hash;

	public float state;

	public override void Serialize(NetworkWriter writer)
	{
		base.Serialize(writer);
		writer.WritePackedInt32(playerIndex);
		GeneratedNetworkCode._WriteArrayString_None(writer, hashes);
		GeneratedNetworkCode._WriteArraySingle_None(writer, states);
		writer.WriteString(hash);
		writer.WriteSingle(state);
	}

	public override void Deserialize(NetworkReader reader)
	{
		base.Deserialize(reader);
		playerIndex = reader.ReadPackedInt32();
		hashes = GeneratedNetworkCode._ReadArrayString_None(reader);
		states = GeneratedNetworkCode._ReadArraySingle_None(reader);
		hash = reader.ReadString();
		state = reader.ReadSingle();
	}
}
