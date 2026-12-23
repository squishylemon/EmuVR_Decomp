namespace FlexNetworkTransformsUtils
{
	public static class EnumContains
	{
		public static bool SyncPropertiesContains(SyncProperties whole, SyncProperties part)
		{
			return (whole & part) == part;
		}

		public static bool AxesContains(Axes whole, Axes part)
		{
			return (whole & part) == part;
		}
	}
}
