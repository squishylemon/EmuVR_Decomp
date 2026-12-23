using UnityEngine;

namespace FlexNetworkTransformsUtils
{
	public static class Quaternions
	{
		public static bool Matches(this Quaternion r, Quaternion target, float? distance = null)
		{
			if (!distance.HasValue)
			{
				if (r.w == target.w && r.x == target.x && r.y == target.y)
				{
					return r.z == target.z;
				}
				return false;
			}
			return Vector3.SqrMagnitude(r.eulerAngles - target.eulerAngles) <= distance * distance;
		}
	}
}
