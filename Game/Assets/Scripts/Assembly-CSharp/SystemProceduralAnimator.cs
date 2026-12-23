using UnityEngine;

public class SystemProceduralAnimator : MonoBehaviour
{
	private const float FRAMERATE = 90f;

	private readonly string[] curveElements = new string[4] { "x", "y", "z", "w" };

	private readonly string[] animationNames = new string[7] { "On", "Off", "Reset", "Open", "Close", "Insert", "Remove" };

	[SerializeField]
	private SystemProceduralAnimation on = new SystemProceduralAnimation();

	[SerializeField]
	private SystemProceduralAnimation off = new SystemProceduralAnimation();

	[SerializeField]
	private SystemProceduralAnimation reset = new SystemProceduralAnimation();

	[SerializeField]
	private SystemProceduralAnimation open = new SystemProceduralAnimation();

	[SerializeField]
	private SystemProceduralAnimation close = new SystemProceduralAnimation();

	[SerializeField]
	private SystemProceduralAnimation insert = new SystemProceduralAnimation();

	[SerializeField]
	private SystemProceduralAnimation remove = new SystemProceduralAnimation();

	private SystemProceduralAnimation[] proceduralAnimations;

	private AnimationClip[] animationClips;

	private bool inited;

	public void Init()
	{
		if (inited)
		{
			return;
		}
		inited = true;
		proceduralAnimations = new SystemProceduralAnimation[7] { on, off, reset, open, close, insert, remove };
		animationClips = new AnimationClip[proceduralAnimations.Length];
		for (int i = 0; i < proceduralAnimations.Length; i++)
		{
			SystemProceduralAnimation systemProceduralAnimation = proceduralAnimations[i];
			if (systemProceduralAnimation.enabled && !(systemProceduralAnimation.transform == null) && systemProceduralAnimation.Curve != null && systemProceduralAnimation.Curve.length > 0 && (!(systemProceduralAnimation.beginPosition == systemProceduralAnimation.endPosition) || !(systemProceduralAnimation.beginRotation == systemProceduralAnimation.endRotation)))
			{
				animationClips[i] = GenerateAnimation(systemProceduralAnimation);
				animationClips[i].name = animationNames[i];
			}
		}
	}

	public AnimationClip GenerateAnimation(SystemProceduralAnimation proceduralAnimation)
	{
		string relativePath = Utils.GetRelativePath(base.transform, proceduralAnimation.transform);
		AnimationClip animationClip = new AnimationClip();
		animationClip.frameRate = 90f;
		AnimationCurve curve = proceduralAnimation.Curve;
		float time = curve[curve.length - 1].time;
		if (proceduralAnimation.beginPosition != proceduralAnimation.endPosition)
		{
			AnimationCurve[] array = new AnimationCurve[3];
			for (int i = 0; i < 3; i++)
			{
				array[i] = new AnimationCurve();
				float num = 0f;
				while (true)
				{
					if (num > time)
					{
						num = time;
					}
					float value = Mathf.LerpUnclamped(proceduralAnimation.beginPosition[i], proceduralAnimation.endPosition[i], curve.Evaluate(num));
					array[i].AddKey(num, value);
					if (num == time)
					{
						break;
					}
					num += 1f / 90f;
				}
				animationClip.SetCurve(relativePath, typeof(Transform), "localPosition." + curveElements[i], array[i]);
			}
		}
		if (proceduralAnimation.beginRotation != proceduralAnimation.endRotation)
		{
			Quaternion a = Quaternion.Euler(proceduralAnimation.beginRotation);
			Quaternion b = Quaternion.Euler(proceduralAnimation.endRotation);
			AnimationCurve[] array2 = new AnimationCurve[4];
			for (int j = 0; j < 4; j++)
			{
				array2[j] = new AnimationCurve();
			}
			float num2 = 0f;
			while (true)
			{
				if (num2 > time)
				{
					num2 = time;
				}
				Quaternion quaternion = Quaternion.LerpUnclamped(a, b, curve.Evaluate(num2));
				for (int k = 0; k < 4; k++)
				{
					array2[k].AddKey(num2, quaternion[k]);
				}
				if (num2 == time)
				{
					break;
				}
				num2 += 1f / 90f;
			}
			for (int l = 0; l < 4; l++)
			{
				animationClip.SetCurve(relativePath, typeof(Transform), "localRotation." + curveElements[l], array2[l]);
			}
		}
		animationClip.EnsureQuaternionContinuity();
		return animationClip;
	}

	public AnimationClip[] GetAnimationClips()
	{
		inited = false;
		Init();
		return animationClips;
	}
}
