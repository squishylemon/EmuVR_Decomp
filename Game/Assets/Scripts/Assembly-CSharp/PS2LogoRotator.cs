using System.Collections;
using UnityEngine;

public class PS2LogoRotator : MonoBehaviour
{
	private const float THRESHOLD = 0.65f;

	public Transform logo;

	private float rotation;

	private float rotationTarget;

	private WaitForSeconds slowUpdateWait = new WaitForSeconds(1f);

	private void Start()
	{
		StartCoroutine(SlowUpdate());
	}

	private void Update()
	{
		if (rotation != rotationTarget)
		{
			rotation = Mathf.LerpAngle(rotation, rotationTarget, Time.deltaTime * 5f);
			if (Mathf.Abs(rotation - rotationTarget) < 5f)
			{
				rotation = rotationTarget;
			}
			logo.localRotation = Quaternion.Euler(0f, 0f, rotation);
		}
	}

	private IEnumerator SlowUpdate()
	{
		while (!(base.transform == null))
		{
			float num = Vector3.Dot(base.transform.up, Vector3.up);
			float num2 = Vector3.Dot(base.transform.right, Vector3.up);
			if (num > 0.65f)
			{
				rotationTarget = 0f;
			}
			else if (num2 < -0.65f)
			{
				rotationTarget = 90f;
			}
			yield return slowUpdateWait;
		}
	}
}
