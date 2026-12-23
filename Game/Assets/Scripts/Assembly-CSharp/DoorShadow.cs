using System.Collections;
using System.Collections.Generic;
using Mirror;
using Mirror.RemoteCalls;
using UnityEngine;

public class DoorShadow : NetworkBehaviour
{
	public AnimationCurve nightCurve;

	public float probability = -1f;

	public Transform[] feet;

	private Vector3[] positions = new Vector3[2];

	private bool forward = true;

	private BoxCollider boxCollider;

	private Collider[] colliders = new Collider[100];

	private List<GameObject> foundObjects = new List<GameObject>();

	private WaitForSeconds slowUpdateWait = new WaitForSeconds(10f);

	private GameObject lastGrabbed;

	private HandGrabbable[] lastHandGrabbeds = new HandGrabbable[2];

	private void Awake()
	{
		boxCollider = GetComponent<BoxCollider>();
		for (int i = 0; i < 2; i++)
		{
			positions[i] = feet[i].localPosition;
			feet[i].gameObject.SetActive(false);
		}
	}

	public override void OnStartServer()
	{
		if (probability > 0f)
		{
			StopCoroutine("SlowUpdate");
			StartCoroutine("SlowUpdate");
		}
	}

	private void OnDisable()
	{
		StopCoroutine("SlowUpdate");
	}

	private IEnumerator SlowUpdate()
	{
		yield return new WaitForSeconds(Random.Range(2f, 10f));
		while (true)
		{
			yield return slowUpdateWait;
			if (Settings.RandomEvents >= 2 && nightCurve.Evaluate(TimeManager.Time) >= 1f && Random.Range(0f, 1f) <= probability)
			{
				CmdMove();
			}
		}
	}

	private void Update()
	{
		if (Settings.RandomEvents < 2 || boxCollider == null || nightCurve.Evaluate(TimeManager.Time) < 1f)
		{
			return;
		}
		GameObject gameObject = null;
		if (lastGrabbed != ObjectGrabber.carriedObject)
		{
			if (lastGrabbed == null && ObjectGrabber.carriedObject != null)
			{
				gameObject = ObjectGrabber.carriedObject;
			}
			lastGrabbed = ObjectGrabber.carriedObject;
		}
		if (PlayerVRSetup.VREnabled)
		{
			for (int i = 0; i < 2; i++)
			{
				if (lastHandGrabbeds[i] != HandGrabber.HandGrabbers[i].GrabbedObject)
				{
					if (lastHandGrabbeds[i] == null && HandGrabber.HandGrabbers[i].GrabbedObject != null)
					{
						gameObject = HandGrabber.HandGrabbers[i].GrabbedObject.gameObject;
					}
					lastHandGrabbeds[i] = HandGrabber.HandGrabbers[i].GrabbedObject;
				}
			}
		}
		if (!gameObject)
		{
			return;
		}
		int num = Physics.OverlapBoxNonAlloc(boxCollider.bounds.center, boxCollider.bounds.extents, colliders, base.transform.rotation);
		foundObjects.Clear();
		for (int j = 0; j < num; j++)
		{
			if (!colliders[j].attachedRigidbody || foundObjects.Contains(colliders[j].attachedRigidbody.gameObject) || !colliders[j].attachedRigidbody.GetComponent<Selectable>())
			{
				continue;
			}
			if (gameObject == colliders[j].attachedRigidbody.gameObject)
			{
				if (Random.Range(0f, 1f) <= 0.1f)
				{
					CmdMove();
				}
				break;
			}
			foundObjects.Add(colliders[j].attachedRigidbody.gameObject);
		}
	}

	[Command(ignoreAuthority = true)]
	private void CmdMove()
	{
		PooledNetworkWriter writer = NetworkWriterPool.GetWriter();
		SendCommandInternal(typeof(DoorShadow), "CmdMove", writer, 0, true);
		NetworkWriterPool.Recycle(writer);
	}

	[ClientRpc]
	private void RpcMove()
	{
		PooledNetworkWriter writer = NetworkWriterPool.GetWriter();
		SendRPCInternal(typeof(DoorShadow), "RpcMove", writer, 0, false);
		NetworkWriterPool.Recycle(writer);
	}

	private IEnumerator Move()
	{
		Vector3[] target = new Vector3[2];
		for (int i = 0; i < 2; i++)
		{
			feet[i].gameObject.SetActive(true);
			target[i] = positions[i];
			target[i].x += 1.3f;
		}
		float t = 0f;
		while (true)
		{
			t += Time.deltaTime * 2f;
			for (int j = 0; j < 2; j++)
			{
				feet[j].localPosition = Vector3.Lerp(positions[j], target[j], forward ? t : (1f - t));
			}
			if (t >= 1f)
			{
				break;
			}
			yield return null;
		}
		for (int k = 0; k < 2; k++)
		{
			feet[k].gameObject.SetActive(false);
		}
		forward = !forward;
	}

	private void MirrorProcessed()
	{
	}

	private void CallCmdMove()
	{
		RpcMove();
	}

	protected static void InvokeCmdCmdMove(NetworkBehaviour obj, NetworkReader reader, NetworkConnection senderConnection)
	{
		if (!NetworkServer.active)
		{
			Debug.LogError("Command CmdMove called on client.");
		}
		else
		{
			((DoorShadow)obj).CallCmdMove();
		}
	}

	private void CallRpcMove()
	{
		StopCoroutine("Move");
		StartCoroutine("Move");
	}

	protected static void InvokeRpcRpcMove(NetworkBehaviour obj, NetworkReader reader, NetworkConnection senderConnection)
	{
		if (!NetworkClient.active)
		{
			Debug.LogError("RPC RpcMove called on server.");
		}
		else
		{
			((DoorShadow)obj).CallRpcMove();
		}
	}

	static DoorShadow()
	{
		RemoteCallHelper.RegisterCommandDelegate(typeof(DoorShadow), "CmdMove", InvokeCmdCmdMove, true);
		RemoteCallHelper.RegisterRpcDelegate(typeof(DoorShadow), "RpcMove", InvokeRpcRpcMove);
	}
}
