using UnityEngine;

namespace FlexNetworkTransformsUtils
{
	public static class TransformSpace
	{
		public static Vector3 GetPosition(this Transform t, bool localSpace)
		{
			if (!localSpace)
			{
				return t.position;
			}
			return t.localPosition;
		}

		public static Quaternion GetRotation(this Transform t, bool localSpace)
		{
			if (!localSpace)
			{
				return t.rotation;
			}
			return t.localRotation;
		}

		public static Vector3 GetScale(this Transform t)
		{
			return t.localScale;
		}

		public static void SetPosition(this Transform t, bool localSpace, Vector3 pos)
		{
			if (localSpace)
			{
				t.localPosition = pos;
			}
			else
			{
				t.position = pos;
			}
		}

		public static void SetRotation(this Transform t, bool localSpace, Quaternion rot)
		{
			if (localSpace)
			{
				t.localRotation = rot;
			}
			else
			{
				t.rotation = rot;
			}
		}

		public static void SetScale(this Transform t, Vector3 scale)
		{
			t.localScale = scale;
		}
	}
}
