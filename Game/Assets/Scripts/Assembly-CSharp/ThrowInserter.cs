using System.Text.RegularExpressions;
using UnityEngine;

public class ThrowInserter : MonoBehaviour
{
	private Socket socket;

	private float lifeTime;

	private int collisions;

	private void Awake()
	{
		socket = GetComponentInChildren<Socket>();
	}

	private void Update()
	{
		lifeTime += Time.deltaTime;
		if (socket == null || !socket.IsAvailable || ObjectGrabber.carriedObject == base.gameObject || HandGrabber.IsGrabbed(base.gameObject) || lifeTime >= 1f || collisions > 3 || collisions < 0)
		{
			Object.Destroy(this);
		}
	}

	private void OnCollisionEnter(Collision collision)
	{
		if (collisions >= 0)
		{
			collisions++;
			GameSystem component = collision.gameObject.GetComponent<GameSystem>();
			Socket socket = (((object)component != null) ? component.GameSocket : null);
			if ((bool)socket && socket.IsAvailable && socket.gameSystem.SystemState.IsSocketAvailable && Regex.IsMatch(socket.typeData, "(^|\\|)" + Regex.Escape(this.socket.typeData) + "($|\\|)"))
			{
				NetworkPlayer.AttachMedium(socket.OwnerObject, this.socket.OwnerObject);
				collisions = -1;
				Object.Destroy(this);
			}
		}
	}
}
