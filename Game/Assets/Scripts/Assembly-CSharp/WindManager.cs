using System.Collections;
using UnityEngine;

public class WindManager : MonoBehaviour
{
	public ParticleSystemForceField forceField;

	public float maxStrength = 0.3f;

	private WaitForSecondsRealtime waitReverse = new WaitForSecondsRealtime(0.5f);

	private Vector3 direction = Vector3.zero;

	private IEnumerator Start()
	{
		while (true)
		{
			direction = new Vector3(Random.Range(0f - maxStrength, maxStrength), 0f, Random.Range(0f - maxStrength, maxStrength));
			if (Mathf.Sign(forceField.directionX.constant) == Mathf.Sign(direction.x))
			{
				forceField.directionX = forceField.directionX.constant * -4f + direction.x;
			}
			else
			{
				forceField.directionX = direction.x;
			}
			if (Mathf.Sign(forceField.directionZ.constant) == Mathf.Sign(direction.z))
			{
				forceField.directionZ = forceField.directionZ.constant * -4f + direction.z;
			}
			else
			{
				forceField.directionZ = direction.z;
			}
			yield return waitReverse;
			forceField.directionX = direction.x;
			forceField.directionZ = direction.z;
			yield return new WaitForSecondsRealtime(Random.Range(5, 60));
		}
	}
}
