using System;
using UnityEngine;

[Serializable]
public class SystemProceduralAnimation
{
	public bool enabled;

	public Transform transform;

	public AnimationCurve customCurve;

	public string curveName;

	public bool useCustomCurve;

	public Vector3 beginPosition;

	public Vector3 endPosition;

	public Vector3 beginRotation;

	public Vector3 endRotation;

	public AnimationCurve Curve
	{
		get
		{
			if (useCustomCurve)
			{
				return customCurve;
			}
			return GameSystemCurveDatabase.FindCurve(curveName);
		}
	}
}
