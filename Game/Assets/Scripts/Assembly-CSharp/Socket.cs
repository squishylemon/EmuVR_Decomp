using System.Collections;
using System.Collections.Generic;
using System.Text.RegularExpressions;
using Mirror;
using UnityEngine;

[RequireComponent(typeof(Rigidbody))]
public class Socket : MonoBehaviour
{
	public enum SocketType
	{
		Media = 0,
		Power = 1,
		AV = 2,
		Controller = 3,
		Custom = 4
	}

	public enum Direction
	{
		X = 0,
		Y = 1,
		Z = 2,
		NegativeX = 3,
		NegativeY = 4,
		NegativeZ = 5
	}

	private const float ROTATION_TOLERANCE = 18f;

	private static bool stopBroadcast;

	public SocketType socketType;

	public string typeData;

	public bool isFemale;

	public Direction direction = Direction.NegativeY;

	public Transform ghostOverride;

	public bool freeRotationX;

	public bool freeRotationY;

	public bool freeRotationZ;

	public GameSystem gameSystem;

	public GameMedium gameMedium;

	private int freeRotationMask;

	private Socket readySocket;

	private List<Collider> matchingColliders = new List<Collider>();

	private List<Collider> attachedColliders = new List<Collider>();

	private Transform attachedColliderCopy;

	private Transform ghost;

	private GameObject _ownerObject;

	private Selectable lastSelectable;

	private Collider _lastMatchingCollider;

	private Selectable attachedSelectable;

	private Socket _attachedSocket;

	private Collider readyCollider;

	public GameObject OwnerObject
	{
		get
		{
			if (!_ownerObject)
			{
				GameSystem obj = gameSystem;
				object obj2 = (((object)obj != null) ? obj.gameObject : null);
				if (obj2 == null)
				{
					GameMedium obj3 = gameMedium;
					obj2 = (((object)obj3 != null) ? obj3.gameObject : null);
				}
				_ownerObject = (GameObject)obj2;
			}
			return _ownerObject;
		}
	}

	private Collider LastMatchingCollider
	{
		get
		{
			return _lastMatchingCollider;
		}
		set
		{
			_lastMatchingCollider = value;
			if (_lastMatchingCollider != null)
			{
				lastSelectable = LastMatchingCollider.GetComponentInParent<Selectable>();
			}
			else
			{
				lastSelectable = null;
			}
		}
	}

	private Socket AttachedSocket
	{
		get
		{
			return _attachedSocket;
		}
		set
		{
			if (value != null)
			{
				if (isFemale)
				{
					value.AttachedSocket = this;
					attachedSelectable = value.OwnerObject.GetComponent<Selectable>();
					GameSystemState component;
					if (gameSystem != null && gameSystem.GetComponent<GameSystemState>(out component))
					{
						component.Insert();
					}
				}
				ReadyCollider = null;
			}
			else if (isFemale && _attachedSocket != null)
			{
				_attachedSocket.AttachedSocket = null;
				attachedSelectable = null;
			}
			_attachedSocket = value;
		}
	}

	public bool IsAvailable
	{
		get
		{
			return AttachedSocket == null;
		}
	}

	public Collider ReadyCollider
	{
		get
		{
			return readyCollider;
		}
		set
		{
			if (!(value != readyCollider))
			{
				return;
			}
			if (readySocket != null)
			{
				readySocket.readySocket = null;
			}
			if (value == null)
			{
				if (readyCollider != null)
				{
					SelectableManager.RemoveSocket(ghost.gameObject);
				}
				readySocket = null;
				ClearGhost();
			}
			else
			{
				readySocket = value.GetComponentInParent<Socket>();
				readySocket.readySocket = this;
				if (readyCollider == null || readyCollider.transform != value.transform)
				{
					SetGhost();
					SelectableManager.AddSocket(ghost.gameObject);
				}
			}
			readyCollider = value;
		}
	}

	private void Awake()
	{
		if (!isFemale)
		{
			gameMedium = GetComponentInParent<GameMedium>();
		}
	}

	private IEnumerator Start()
	{
		SetSocketLayer();
		if (freeRotationX)
		{
			freeRotationMask |= 1;
		}
		if (freeRotationY)
		{
			freeRotationMask |= 2;
		}
		if (freeRotationZ)
		{
			freeRotationMask |= 4;
		}
		if (isFemale)
		{
			ghost = new GameObject("ghost_socket_hint").transform;
			ghost.gameObject.SetActive(false);
			ghost.parent = base.transform.parent.GetComponentInParent<Rigidbody>().transform;
			ghost.localPosition = Vector3.zero;
			ghost.localRotation = Quaternion.identity;
			ghost.localScale = Vector3.one;
			if ((bool)gameSystem)
			{
				typeData = gameSystem.systemName;
			}
			yield break;
		}
		while (true)
		{
			typeData = gameMedium.game.media;
			if (string.IsNullOrEmpty(typeData) || typeData == "Generic")
			{
				yield return null;
				continue;
			}
			break;
		}
	}

	private void Update()
	{
		if (!isFemale)
		{
			return;
		}
		if (matchingColliders.Count > 0)
		{
			matchingColliders.RemoveAll((Collider item) => item == null);
			if (matchingColliders.Count > 0 && LastMatchingCollider == null)
			{
				LastMatchingCollider = matchingColliders[matchingColliders.Count - 1];
			}
		}
		bool flag = true;
		if (IsAvailable && LastMatchingCollider != null && (lastSelectable.gameObject == ObjectGrabber.carriedObject || HandGrabber.IsGrabbed(lastSelectable.gameObject)) && (gameSystem == null || gameSystem.SystemState.IsSocketAvailable))
		{
			Vector3 vector = Quaternion.Inverse(base.transform.rotation) * Utils.RotationDelta(LastMatchingCollider.transform.rotation, base.transform.rotation);
			bool flag2 = true;
			for (int num = 0; num < 3; num++)
			{
				if (lastSelectable.gameObject != ObjectGrabber.carriedObject && (freeRotationMask & (1 << num)) == 0 && Mathf.Abs(vector[num]) > 18f)
				{
					flag2 = false;
				}
			}
			if (flag2)
			{
				flag = false;
				ReadyCollider = LastMatchingCollider;
				if (lastSelectable.gameObject == ObjectGrabber.carriedObject)
				{
					ObjectGrabber.SetRotationOverrideOffset(base.transform.rotation * Quaternion.Inverse(readySocket.transform.rotation));
				}
			}
		}
		if (flag)
		{
			ReadyCollider = null;
		}
		if (attachedSelectable != null && gameSystem != null)
		{
			attachedSelectable.CanGrab = gameSystem.SystemState.IsSocketAvailable;
		}
		if ((bool)attachedColliderCopy)
		{
			if (attachedColliderCopy.localPosition != base.transform.localPosition)
			{
				attachedColliderCopy.localPosition = base.transform.localPosition;
			}
			if (attachedColliderCopy.localRotation != base.transform.localRotation)
			{
				attachedColliderCopy.localRotation = base.transform.localRotation;
			}
		}
	}

	private void OnTriggerEnter(Collider other)
	{
		if (isFemale || !IsAvailable)
		{
			Socket componentInParent = other.GetComponentInParent<Socket>();
			if (componentInParent != null && componentInParent.socketType == socketType && !matchingColliders.Contains(other) && Regex.IsMatch(typeData, "(^|\\|)" + Regex.Escape(componentInParent.typeData) + "($|\\|)"))
			{
				matchingColliders.Add(other);
				LastMatchingCollider = other;
			}
		}
	}

	private void OnTriggerExit(Collider other)
	{
		if (isFemale && matchingColliders.Contains(other))
		{
			matchingColliders.Remove(other);
			if (matchingColliders.Count > 0)
			{
				LastMatchingCollider = matchingColliders[matchingColliders.Count - 1];
			}
			else
			{
				LastMatchingCollider = null;
			}
		}
	}

	public void OnReleased_Message(HandType handType)
	{
		if (StopBroadcast())
		{
			return;
		}
		if (!isFemale && readySocket != null)
		{
			NetworkPlayer.AttachMedium(readySocket.OwnerObject, OwnerObject);
		}
		else
		{
			if (!Settings.ThrowInsert)
			{
				return;
			}
			GameMedium obj = gameMedium;
			if ((object)obj != null)
			{
				Rigidbody component = obj.GetComponent<Rigidbody>();
				if ((((object)component != null) ? new float?(component.linearVelocity.magnitude) : ((float?)null)) >= 1f)
				{
					NetworkPlayer.Instance.CmdAddThrowInserter(gameMedium.gameObject);
				}
			}
		}
	}

	public void OnGrabbed_Message(HandType handType)
	{
		if (!StopBroadcast() && !isFemale && !IsAvailable)
		{
			NetworkPlayer.AttachMedium(AttachedSocket.OwnerObject, null, false);
		}
	}

	private void Attach()
	{
		Transform transform = readySocket.GetComponentInParent<Selectable>().transform;
		Rigidbody component = transform.GetComponent<Rigidbody>();
		component.collisionDetectionMode = CollisionDetectionMode.Discrete;
		component.isKinematic = true;
		FlexNetworkTransform component2;
		if (transform.GetComponent<FlexNetworkTransform>(out component2))
		{
			component2.enabled = false;
		}
		Vector3 vector = Quaternion.Inverse(readySocket.transform.rotation) * (transform.position - readySocket.transform.position);
		Quaternion quaternion = Quaternion.Inverse(readySocket.transform.rotation) * transform.rotation;
		transform.parent = null;
		transform.position = base.transform.position + base.transform.rotation * vector;
		transform.rotation = base.transform.rotation * quaternion;
		transform.parent = base.transform;
		if (!gameSystem.SystemState.HasSpindle)
		{
			attachedColliderCopy = new GameObject("attached_colliders").transform;
			attachedColliderCopy.parent = base.transform.parent;
			attachedColliderCopy.localPosition = base.transform.localPosition;
			attachedColliderCopy.localRotation = base.transform.localRotation;
			attachedColliderCopy.localScale = base.transform.localScale;
			Transform transform2 = new GameObject("pivot").transform;
			transform2.parent = attachedColliderCopy;
			transform2.localPosition = transform.localPosition;
			transform2.localRotation = transform.localRotation;
			transform2.localScale = transform.localScale;
			Utils.CloneComponentHierarchy<Collider>(transform.transform, transform2);
			List<Transform> list = new List<Transform>();
			Transform[] componentsInChildren = transform2.GetComponentsInChildren<Transform>(true);
			foreach (Transform transform3 in componentsInChildren)
			{
				Collider componentInChildren = transform3.GetComponentInChildren<Collider>(true);
				if (componentInChildren == null || !componentInChildren.enabled || componentInChildren.isTrigger)
				{
					list.Add(transform3);
				}
				else
				{
					transform3.gameObject.layer = LayerDatabase.Instance.GhostSocketColliders;
				}
			}
			foreach (Transform item in list)
			{
				Object.Destroy(item.gameObject);
			}
		}
		attachedColliders.Clear();
		Collider[] componentsInChildren2 = transform.gameObject.GetComponentsInChildren<Collider>();
		foreach (Collider collider in componentsInChildren2)
		{
			if (collider.enabled && !collider.isTrigger)
			{
				collider.isTrigger = true;
				attachedColliders.Add(collider);
			}
		}
		gameSystem.GameMedium = readySocket.gameMedium;
		AttachedSocket = readySocket;
		HandGrabbable componentInParent = GetComponentInParent<HandGrabbable>();
		if (componentInParent != null && componentInParent.IsGrabbed)
		{
			componentInParent.IgnoreHandCollision(true);
		}
	}

	public void ManualAttach(Socket otherSocket)
	{
		readySocket = otherSocket;
		Attach();
	}

	public void Detach()
	{
		GameObject gameObject = AttachedSocket.GetComponentInParent<Selectable>().gameObject;
		if ((Settings.AltHandPhysics || !HandGrabber.IsGrabbed(gameObject)) && NetworkServer.active)
		{
			gameObject.GetComponent<Rigidbody>().isKinematic = false;
		}
		FlexNetworkTransform component;
		if (gameObject.GetComponent<FlexNetworkTransform>(out component))
		{
			component.enabled = true;
		}
		gameObject.transform.parent = null;
		if (attachedColliderCopy != null)
		{
			Object.Destroy(attachedColliderCopy.gameObject);
			attachedColliderCopy = null;
		}
		foreach (Collider attachedCollider in attachedColliders)
		{
			attachedCollider.isTrigger = false;
		}
		attachedColliders.Clear();
		DetachingCollisionDisabler.Add(gameObject, gameSystem.gameObject);
		AttachedSocket.AttachedSocket = null;
		AttachedSocket = null;
		gameSystem.SystemState.CancelSpindle();
		gameSystem.SystemState.Remove();
		gameSystem.GameMedium = null;
	}

	private void SetGhost()
	{
		Transform transform = readySocket.GetComponentInParent<Selectable>().transform;
		Transform parent = ghost.parent;
		Transform transform2 = new GameObject("anchor_child").transform;
		transform2.position = readySocket.transform.position;
		transform2.rotation = readySocket.transform.rotation;
		ghost.parent = null;
		ghost.localScale = transform.lossyScale;
		ghost.position = transform.position;
		ghost.rotation = transform.rotation;
		ghost.parent = transform2;
		if ((bool)ghostOverride)
		{
			transform2.position = ghostOverride.position;
			transform2.rotation = ghostOverride.rotation;
		}
		else
		{
			transform2.position = base.transform.position;
			transform2.rotation = base.transform.rotation;
		}
		ghost.parent = parent;
		Object.Destroy(transform2.gameObject);
		Utils.CloneComponentHierarchy<Renderer>(transform, ghost);
		Utils.CloneComponentHierarchy<MeshFilter>(transform, ghost);
	}

	private void ClearGhost()
	{
		for (int i = 0; i < ghost.childCount; i++)
		{
			Object.Destroy(ghost.GetChild(i).gameObject);
		}
		Component[] components = ghost.GetComponents<Component>();
		foreach (Component component in components)
		{
			if (!(component is Transform))
			{
				Object.Destroy(component);
			}
		}
	}

	private void SetSocketLayer()
	{
		int layer = (isFemale ? LayerDatabase.Instance.SocketFemale : LayerDatabase.Instance.SocketMale);
		if (isFemale)
		{
			base.gameObject.layer = layer;
			return;
		}
		Transform[] componentsInChildren = GetComponentsInChildren<Transform>(true);
		for (int i = 0; i < componentsInChildren.Length; i++)
		{
			componentsInChildren[i].gameObject.layer = layer;
		}
	}

	public static void OnGrabbedMessage(GameObject gameObject, HandType handType = (HandType)(-1))
	{
		stopBroadcast = false;
		gameObject.BroadcastMessage("OnGrabbed_Message", handType, SendMessageOptions.DontRequireReceiver);
	}

	public static void OnReleasedMessage(GameObject gameObject, HandType handType = (HandType)(-1))
	{
		stopBroadcast = false;
		gameObject.BroadcastMessage("OnReleased_Message", handType, SendMessageOptions.DontRequireReceiver);
	}

	public static bool StopBroadcast()
	{
		bool result = stopBroadcast;
		stopBroadcast = true;
		return result;
	}
}
