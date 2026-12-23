using Mirror;
using UnityEngine;

public class HingeJointHelper : MonoBehaviour
{
	[SerializeField]
	private Vector3 initPosition;

	[SerializeField]
	private Vector3 initRotation;

	private HingeJoint hinge;

	private void Awake()
	{
		hinge = GetComponent<HingeJoint>();
		if (!hinge)
		{
			Object.DestroyImmediate(this);
		}
	}

	private void Start()
	{
		if (!NetworkServer.active)
		{
			GetComponent<Rigidbody>().isKinematic = true;
			hinge.connectedBody.isKinematic = true;
		}
		Rigidbody connectedBody = hinge.connectedBody;
		Transform parent = hinge.connectedBody.transform.parent;
		Vector3 localPosition = hinge.connectedBody.transform.localPosition;
		Quaternion localRotation = hinge.connectedBody.transform.localRotation;
		connectedBody.transform.parent = base.transform;
		connectedBody.transform.localPosition = initPosition;
		connectedBody.transform.localRotation = Quaternion.Euler(initRotation);
		hinge.connectedBody = null;
		hinge.connectedBody = connectedBody;
		connectedBody.transform.parent = parent;
		connectedBody.transform.localPosition = localPosition;
		connectedBody.transform.localRotation = localRotation;
	}
}
