using System;

namespace FlexNetworkTransformsUtils
{
	[Flags]
	public enum SyncProperties : byte
	{
		None = 0,
		Position = 1,
		Rotation = 2,
		Scale = 4,
		Sequenced = 8,
		Settled = 0x10
	}
}
