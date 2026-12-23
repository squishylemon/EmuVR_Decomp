using System;
using System.Collections;
using System.Collections.Generic;
using EmuVR.InputManager;
using Mirror;
using UnityEngine;

public class ObjectGrabber : MonoBehaviour
{
	private class GrabBounds
	{
		public float distance;

		public float front;

		public float height;

		public float width;
	}

	private static ObjectGrabber _instance;

	[SerializeField]
	private Transform hand;

	public static GameObject carriedObject;

	public static Rigidbody carriedRigidbody;

	private LongPressControl longPressControl;

	private Transform playerCameraTransform;

	private Quaternion rotation;

	private Quaternion rotateTo;

	private Vector3 angularVelocity;

	private Quaternion lastRotation;

	private Quaternion? rotationOverride;

	private bool faceCameraY;

	private float closestDistance;

	private float stuckTimer;

	private float lastGrabTime;

	private List<GameObject> socketHelperList = new List<GameObject>();

	private List<Renderer> childRenderers = new List<Renderer>();

	private WaitForFixedUpdate waitForFixedUpdate = new WaitForFixedUpdate();

	private static PhysicsMaterial noBounceMaterial;

	private static List<Collider> grabbedColliders = new List<Collider>();

	private static Dictionary<Collider, PhysicsMaterial> physicMaterialsBackup = new Dictionary<Collider, PhysicsMaterial>();

	private static float lastRotationOverrideTime = -1f;

	private GrabBounds grabBounds;

	private Transform debugCube1;

	private Transform debugCube2;

	private Bounds debugBounds;

	public static ObjectGrabber Instance
	{
		get
		{
			if (_instance == null)
			{
				_instance = UnityEngine.Object.FindObjectOfType<ObjectGrabber>();
			}
			return _instance;
		}
	}

	private float HandDistance
	{
		get
		{
			return hand.transform.localPosition.z * playerCameraTransform.lossyScale.z;
		}
		set
		{
			Vector3 localPosition = hand.transform.localPosition;
			localPosition.z = value / playerCameraTransform.lossyScale.z;
			hand.transform.localPosition = localPosition;
		}
	}

	private void Start()
	{
		playerCameraTransform = PlayerVRSetup.PlayerCamera.transform;
		grabBounds = new GrabBounds();
		longPressControl = new LongPressControl(this);
		noBounceMaterial = Resources.Load<PhysicsMaterial>("Physic Materials/No Bounce");
		closestDistance = (PlayerVRSetup.VREnabled ? 0.16f : 0.1f);
		StartCoroutine(UpdateBoundsCoroutine());
	}

	private void Update()
	{
		if (GameSystem.ControlledSystem == null)
		{
			if (longPressControl.GetLongPress(Button.GrabObject, LongPressMode.Begin) && ((bool)carriedObject || SelectableManager.SelectedIsGrabbable))
			{
				longPressControl.GetLongPress(Button.GrabObject, LongPressMode.StartTimer, 0.3f);
			}
			if (longPressControl.GetLongPress(Button.GrabObject, LongPressMode.Canceled))
			{
				if ((bool)carriedObject)
				{
					Release();
				}
				else if (SelectableManager.SelectedIsGrabbable)
				{
					Grab();
				}
			}
			if (longPressControl.GetLongPress(Button.GrabObject, LongPressMode.Triggered))
			{
				if ((bool)carriedObject)
				{
					ResetRotation();
				}
				else if (SelectableManager.SelectedIsGrabbable)
				{
					Grab(true);
				}
			}
			if ((bool)carriedObject && InputManager.GetButtonDown(Button.ThrowObject))
			{
				carriedRigidbody.linearVelocity += playerCameraTransform.rotation * Vector3.forward * 5f;
				Release();
			}
			if (!carriedObject)
			{
				HandGrabber obj = HandGrabber.HandGrabbers[1];
				if (!(((object)obj != null) ? obj.GrabbedObject : null))
				{
					goto IL_01b0;
				}
			}
			longPressControl.GetLongPress(Button.ChangeCable, LongPressMode.BeginAndStartTimer, 0.5f);
			if (longPressControl.GetLongPress(Button.ChangeCable, LongPressMode.Triggered))
			{
				GameObject obj2 = carriedObject;
				object obj3 = (((object)obj2 != null) ? obj2.transform : null);
				if (obj3 == null)
				{
					HandGrabber obj4 = HandGrabber.HandGrabbers[1];
					if ((object)obj4 == null)
					{
						obj3 = null;
					}
					else
					{
						HandGrabbable grabbedObject = obj4.GrabbedObject;
						obj3 = (((object)grabbedObject != null) ? grabbedObject.transform : null);
					}
				}
				FlexNetworkTransform flex;
				if (FlexNetworkTransform.FindFlex((Transform)obj3, out flex) && flex.enabled)
				{
					flex.CmdFreeze(!flex.frozen);
				}
			}
		}
		goto IL_01b0;
		IL_01b0:
		if ((bool)carriedObject)
		{
			float y = InputManager.GetAnalog(Analog.ApproximateObject).y;
			if (y != 0f && Input.mousePosition.x >= 0f && Input.mousePosition.x <= (float)Screen.width && Input.mousePosition.y >= 0f && Input.mousePosition.y <= (float)Screen.height)
			{
				HandDistance += y * 0.75f;
			}
		}
	}

	public void Grab(bool keepRotation = false, bool forceDisableColliders = false, GameObject obj = null)
	{
		if (Time.unscaledTime < lastGrabTime + 0.2f)
		{
			return;
		}
		lastGrabTime = Time.unscaledTime;
		carriedObject = obj ?? SelectableManager.SelectedObject;
		if (carriedObject == null)
		{
			return;
		}
		FlexNetworkTransform flex;
		if (FlexNetworkTransform.FindFlex(carriedObject.transform, out flex) && flex.enabled && flex.frozen)
		{
			if (!keepRotation)
			{
				carriedObject = null;
				return;
			}
			flex.CmdFreeze(false);
		}
		if ((bool)obj)
		{
			SelectableManager.SelectedObject = obj;
		}
		carriedRigidbody = carriedObject.GetComponent<Rigidbody>();
		SetupCarriedRigidbody(carriedRigidbody, true);
		faceCameraY = carriedObject.GetComponent<Selectable>().faceCameraY;
		Quaternion quaternion = Quaternion.LookRotation(playerCameraTransform.position - carriedRigidbody.worldCenterOfMass);
		if (keepRotation)
		{
			if (faceCameraY)
			{
				rotation = Quaternion.Inverse(quaternion) * carriedRigidbody.rotation;
			}
			else
			{
				rotation = Quaternion.Euler(0f, 0f - quaternion.eulerAngles.y, 0f - quaternion.eulerAngles.z) * carriedRigidbody.rotation;
			}
			HandDistance = Vector3.Distance(carriedRigidbody.worldCenterOfMass, playerCameraTransform.position);
		}
		else
		{
			ResetRotation();
			UpdateBounds(true);
			float num = 0.8f;
			float num2 = 0.5f / Mathf.Tan(Camera.main.fieldOfView * 0.5f * ((float)Math.PI / 180f)) / num;
			Vector2 vector = default(Vector2);
			vector.y = grabBounds.height * num2;
			vector.x = grabBounds.width / Camera.main.aspect * num2;
			HandDistance = Mathf.Max(vector.y, vector.x) + grabBounds.front;
			HandDistance = Mathf.Min(HandDistance, Vector3.Distance(carriedRigidbody.worldCenterOfMass, playerCameraTransform.position));
		}
		Socket.OnGrabbedMessage(carriedObject);
		Bounds colliderBounds = Utils.GetColliderBounds(carriedRigidbody);
		float magnitude = colliderBounds.extents.magnitude;
		Vector3 vector2 = hand.position - carriedRigidbody.worldCenterOfMass;
		float z = (Quaternion.Inverse(quaternion) * vector2).z;
		if (forceDisableColliders || (!keepRotation && z > 0.1f && magnitude < 0.2f))
		{
			NetworkPlayer.DisableCloseCollision(carriedObject, colliderBounds.center, magnitude * 4f);
		}
		StartCoroutine(CreateSocketHelper());
		if (NetworkManager.IsClientOnly)
		{
			NetworkPlayer.SetGrabData(0, hand.position, new Quaternion(0f, 0f, 0f, -999f), true);
			NetworkPlayer.Grab(0, carriedObject);
			NetworkPlayer.SetFlexGrabbed(carriedObject, true);
			carriedRigidbody.isKinematic = false;
		}
		else
		{
			NetworkPlayer.ForceOthersToRelease(carriedObject);
		}
	}

	public static void SetupCarriedRigidbody(Rigidbody carriedRigidbody, bool grabbing)
	{
		if (!carriedRigidbody)
		{
			return;
		}
		if (grabbing)
		{
			carriedRigidbody.useGravity = false;
			carriedRigidbody.inertiaTensor = Vector3.one * 100f;
			carriedRigidbody.inertiaTensorRotation = Quaternion.identity;
			carriedRigidbody.collisionDetectionMode = CollisionDetectionMode.ContinuousSpeculative;
		}
		else
		{
			if (!carriedRigidbody.GetComponent<Selectable>().zeroGravity)
			{
				carriedRigidbody.useGravity = true;
			}
			carriedRigidbody.constraints = RigidbodyConstraints.FreezeRotation;
			carriedRigidbody.ResetInertiaTensor();
			carriedRigidbody.constraints = RigidbodyConstraints.None;
			if (NetworkServer.active)
			{
				DelayedDiscreteCollision.Add(carriedRigidbody);
			}
		}
		SetupBounciness(carriedRigidbody, grabbing);
	}

	private static void SetupBounciness(Rigidbody carriedRigidbody, bool grabbing)
	{
		if (grabbing)
		{
			physicMaterialsBackup.Clear();
			carriedRigidbody.GetComponentsInChildren(grabbedColliders);
			{
				foreach (Collider grabbedCollider in grabbedColliders)
				{
					physicMaterialsBackup.Add(grabbedCollider, grabbedCollider.sharedMaterial);
					grabbedCollider.sharedMaterial = noBounceMaterial;
				}
				return;
			}
		}
		foreach (KeyValuePair<Collider, PhysicsMaterial> item in physicMaterialsBackup)
		{
			if (item.Key != null)
			{
				item.Key.sharedMaterial = item.Value;
			}
		}
	}

	private IEnumerator CreateSocketHelper()
	{
		yield return null;
		if (carriedObject == null)
		{
			yield break;
		}
		Bounds colliderBounds = Utils.GetColliderBounds(carriedRigidbody);
		socketHelperList.Clear();
		Socket[] componentsInChildren = carriedObject.GetComponentsInChildren<Socket>();
		foreach (Socket socket in componentsInChildren)
		{
			if (!socket.isFemale)
			{
				GameObject gameObject = new GameObject("socket_helper");
				gameObject.transform.SetParent(socket.transform);
				gameObject.transform.position = colliderBounds.center;
				gameObject.transform.localScale = Vector3.one;
				gameObject.layer = socket.gameObject.layer;
				SphereCollider sphereCollider = gameObject.gameObject.AddComponent<SphereCollider>();
				sphereCollider.isTrigger = true;
				sphereCollider.radius = colliderBounds.extents.magnitude + 0.01f;
				socketHelperList.Add(gameObject);
			}
		}
	}

	public void Release()
	{
		foreach (GameObject socketHelper in socketHelperList)
		{
			UnityEngine.Object.Destroy(socketHelper);
		}
		socketHelperList.Clear();
		if (carriedObject == TrashItemButton.TrashingObject)
		{
			TrashItemButton.Trash();
			carriedObject = null;
			return;
		}
		SetupCarriedRigidbody(carriedRigidbody, false);
		carriedRigidbody.angularVelocity = angularVelocity * 0.75f;
		NearCollisionsDisabler.Remove(carriedObject);
		Socket.OnReleasedMessage(carriedObject);
		carriedObject = null;
		if (NetworkManager.IsClientOnly)
		{
			NetworkPlayer.Release(0, carriedRigidbody.linearVelocity, carriedRigidbody.angularVelocity);
			carriedRigidbody.isKinematic = true;
			NetworkPlayer.SetFlexGrabbed(carriedRigidbody.gameObject, false);
		}
	}

	private void ResetRotation()
	{
		rotation = Quaternion.Inverse(Quaternion.Euler(carriedObject.GetComponent<Selectable>().grabRotation));
	}

	public static void SetRotationOverrideOffset(Quaternion offset)
	{
		Instance.rotationOverride = offset * carriedRigidbody.rotation;
		lastRotationOverrideTime = Time.realtimeSinceStartup;
	}

	private void FixedUpdate()
	{
		if (!carriedObject || !carriedRigidbody)
		{
			return;
		}
		Vector3 worldCenterOfMass = carriedRigidbody.worldCenterOfMass;
		Quaternion quaternion = Quaternion.LookRotation(playerCameraTransform.position - (NetworkManager.IsClientOnly ? hand.position : worldCenterOfMass));
		Quaternion quaternion2 = rotation;
		Vector2 zero = Vector2.zero;
		rotation *= quaternion;
		bool flag = InputManager.GetButton(Button.RotateObjectModifierB) && !InputManager.GetButton(Button.RotateObjectModifierA);
		if (flag)
		{
			zero.x += InputManager.GetAnalog(Analog.RotateObjectMouse).x;
		}
		else if (InputManager.GetButton(Button.RotateObjectModifierA) || PlayerVRSetup.VREnabled)
		{
			zero += InputManager.GetAnalog(Analog.RotateObjectMouse);
		}
		if (!GameSystem.ControlledSystem)
		{
			if (flag)
			{
				Vector2 vector = InputManager.GetAnalog(Analog.RotateObjectController) * Time.deltaTime * 60f;
				if (Mathf.Abs(vector.x) > Mathf.Abs(vector.y))
				{
					zero.x += vector.x;
				}
				else
				{
					HandDistance += vector.y * 0.02f;
				}
			}
			else if ((PlayerVRSetup.VREnabled && !Settings.SmoothRotation && !InputManager.GetButton(Button.UberModifier)) || (InputManager.GetButton(Button.RotateObjectModifierB) && InputManager.GetButton(Button.RotateObjectModifierA)))
			{
				zero += InputManager.GetAnalog(Analog.RotateObjectController) * Time.deltaTime * 60f;
			}
		}
		if (flag)
		{
			rotation = Quaternion.Euler(0f, 0f, zero.x * 10f) * rotation;
		}
		else
		{
			rotation = Quaternion.Euler((0f - zero.y) * 10f, (0f - zero.x) * 10f, 0f) * rotation;
		}
		rotation *= Quaternion.Inverse(quaternion);
		if (faceCameraY)
		{
			rotateTo = quaternion * rotation;
		}
		else
		{
			rotateTo = Quaternion.Euler(0f, quaternion.eulerAngles.y, 0f) * rotation;
		}
		if (rotationOverride.HasValue)
		{
			rotateTo = rotationOverride.Value;
			rotation = quaternion2;
			if (Time.realtimeSinceStartup > lastRotationOverrideTime + 0.15f)
			{
				rotationOverride = null;
			}
		}
		carriedRigidbody.angularVelocity = Utils.RotationDelta(carriedRigidbody.rotation, Quaternion.Lerp(carriedRigidbody.rotation, rotateTo, Time.fixedDeltaTime * 10f));
		angularVelocity = (carriedRigidbody.rotation * Quaternion.Inverse(lastRotation)).ToEulerAnglesLoop();
		lastRotation = carriedRigidbody.rotation;
		carriedRigidbody.MovePosition(carriedRigidbody.position + worldCenterOfMass - carriedRigidbody.worldCenterOfMass);
		LimitHandDistance();
		Vector3 vector2 = hand.position - carriedRigidbody.worldCenterOfMass;
		carriedRigidbody.linearVelocity = vector2 / Time.fixedDeltaTime * (NetworkManager.IsClientOnly ? 0.15f : 0.2f);
		if (!NetworkManager.IsClientOnly)
		{
			carriedRigidbody.linearVelocity += PlayerController.Rigidbody.linearVelocity;
		}
		if (vector2.magnitude > 1.3f)
		{
			stuckTimer += Time.fixedDeltaTime;
			if (stuckTimer > 0.3f)
			{
				stuckTimer = 0f;
				carriedRigidbody.linearVelocity = Vector3.zero;
				Release();
			}
		}
		else if (stuckTimer > 0f)
		{
			stuckTimer = 0f;
		}
		if (NetworkManager.IsClientOnly)
		{
			NetworkPlayer.SetGrabData(0, hand.position, rotateTo);
		}
	}

	private void LimitHandDistance()
	{
		float num = Vector3.Distance(playerCameraTransform.position, carriedRigidbody.worldCenterOfMass);
		if (HandDistance - num > 0.25f)
		{
			HandDistance = num + 0.1f;
		}
		if (HandDistance > 1.62f)
		{
			HandDistance = 1.62f;
		}
		if (HandDistance < closestDistance + grabBounds.front)
		{
			HandDistance = closestDistance + grabBounds.front;
		}
	}

	private IEnumerator UpdateBoundsCoroutine()
	{
		while (true)
		{
			if ((bool)carriedObject && Time.frameCount % 2 == 0)
			{
				UpdateBounds();
			}
			yield return waitForFixedUpdate;
		}
	}

	private void UpdateBounds(bool previewRotation = false, bool debugMode = false)
	{
		if (!carriedObject || !carriedRigidbody)
		{
			return;
		}
		carriedObject.GetComponentsInChildren(childRenderers);
		if (childRenderers.Count <= 0)
		{
			return;
		}
		Vector3 position = carriedObject.transform.position;
		Quaternion quaternion = carriedObject.transform.rotation;
		Vector3 worldCenterOfMass = carriedRigidbody.worldCenterOfMass;
		if (debugMode)
		{
			carriedObject.transform.position = Vector3.zero;
			carriedObject.transform.rotation = Quaternion.identity;
			debugBounds = new Bounds(carriedRigidbody.worldCenterOfMass, Vector3.zero);
			foreach (Renderer childRenderer in childRenderers)
			{
				if (childRenderer is MeshRenderer || childRenderer is SkinnedMeshRenderer)
				{
					debugBounds.Encapsulate(childRenderer.bounds);
				}
			}
			carriedObject.transform.position = position;
			carriedObject.transform.rotation = quaternion;
		}
		carriedObject.transform.rotation = Quaternion.Inverse(playerCameraTransform.rotation) * carriedObject.transform.rotation;
		if (previewRotation)
		{
			carriedObject.transform.rotation = Quaternion.Euler(0f, 180f, 0f) * rotation;
			if (!faceCameraY)
			{
				carriedObject.transform.rotation = Quaternion.Euler(0f - playerCameraTransform.rotation.ToEulerAnglesLoop().x, 0f, 0f) * carriedObject.transform.rotation;
			}
		}
		carriedObject.transform.position -= carriedRigidbody.worldCenterOfMass;
		Bounds rendererBounds = Utils.GetRendererBounds(childRenderers);
		grabBounds.front = rendererBounds.extents.z;
		grabBounds.width = rendererBounds.size.x;
		grabBounds.height = rendererBounds.size.y;
		grabBounds.distance = Vector3.Distance(worldCenterOfMass, playerCameraTransform.position) - grabBounds.front;
		if (debugMode)
		{
			if (debugCube1 == null)
			{
				debugCube1 = GameObject.CreatePrimitive(PrimitiveType.Cube).transform;
				debugCube2 = GameObject.CreatePrimitive(PrimitiveType.Cube).transform;
				debugCube1.name = "DebugCube1";
				debugCube2.name = "DebugCube2";
				debugCube1.GetComponent<Collider>().enabled = false;
				debugCube2.GetComponent<Collider>().enabled = false;
				Material material = debugCube1.GetComponent<Renderer>().material;
				Material material2 = debugCube2.GetComponent<Renderer>().material;
				material.SetOverrideTag("RenderType", "Transparent");
				material.SetInt("_SrcBlend", 1);
				material.SetInt("_DstBlend", 10);
				material.SetInt("_ZWrite", 0);
				material.DisableKeyword("_ALPHATEST_ON");
				material.DisableKeyword("_ALPHABLEND_ON");
				material.EnableKeyword("_ALPHAPREMULTIPLY_ON");
				material.renderQueue = 3000;
				material.EnableKeyword("_EMISSION");
				material.SetFloat("_Glossiness", 0f);
				material.color = new Color(0f, 1f, 0.392f, 0.098f);
				material.SetColor("_EmissionColor", new Color(0f, 0.23f, 0f));
				material2.CopyPropertiesFromMaterial(material);
				material2.color = new Color(1f, 0f, 0.392f, 0.098f);
				material2.SetColor("_EmissionColor", new Color(0.23f, 0f, 0f));
			}
			debugCube1.position = position - playerCameraTransform.rotation * (carriedObject.transform.position - rendererBounds.center);
			debugCube1.rotation = playerCameraTransform.rotation;
			debugCube1.localScale = rendererBounds.size;
			debugCube2.position = position + quaternion * debugBounds.center;
			debugCube2.rotation = quaternion;
			debugCube2.localScale = debugBounds.size;
		}
		carriedObject.transform.position = position;
		carriedObject.transform.rotation = quaternion;
	}
}
