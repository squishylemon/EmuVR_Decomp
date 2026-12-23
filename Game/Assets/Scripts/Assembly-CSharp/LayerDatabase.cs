using UnityEngine;

public class LayerDatabase : ScriptableObject
{
	public LayerMask CableCollision;

	public LayerMask LightGunTarget;

	[SingleLayer]
	public int Bezel;

	public LayerMask NoRenderers;

	[Space]
	[SingleLayer]
	public int SocketMale;

	[SingleLayer]
	public int SocketFemale;

	[SingleLayer]
	public int GhostSocketColliders;

	[Space]
	[SingleLayer]
	public int Finger;

	[SingleLayer]
	public int FingerListener;

	private static LayerDatabase _instance;

	public static LayerDatabase Instance
	{
		get
		{
			if (!_instance)
			{
				_instance = Resources.FindObjectsOfTypeAll<LayerDatabase>()[0];
			}
			return _instance;
		}
	}
}
