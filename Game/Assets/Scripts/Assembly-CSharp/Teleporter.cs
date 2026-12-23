using System.Collections;
using System.Collections.Generic;
using EmuVR.InputManager;
using UnityEngine;

public class Teleporter : MonoBehaviour
{
	private enum TeleportMode
	{
		None = -1,
		LeftHand = 0,
		RightHand = 1,
		Head = 3
	}

	private static int maxIterations = 20;

	private static float resolution = 0.05f;

	private static float stepBackDistance = 0.5f;

	public GameObject targetMarker;

	public LayerMask layerMask;

	public float strength = 10f;

	public float radius = 0.5f;

	public Transform playerStart;

	private bool enableTeleport;

	private bool canTeleport;

	private Transform pointerTransform;

	private Vector3 hitPosition;

	private LineRenderer lineRenderer;

	private List<Vector3> linePoints = new List<Vector3>();

	private TeleportMode teleportState = TeleportMode.None;

	private TeleportMode teleportPrevState = TeleportMode.None;

	private bool[] teleportInputStates = new bool[3];

	private static bool debug = false;

	private GameObject debugTarget;

	private GameObject debugHit;

	private void Awake()
	{
		lineRenderer = GetComponent<LineRenderer>();
		lineRenderer.enabled = false;
		targetMarker.SetActive(false);
		targetMarker.transform.localScale = Vector3.one * radius;
		if (debug)
		{
			debugHit = GameObject.CreatePrimitive(PrimitiveType.Sphere);
			debugTarget = GameObject.CreatePrimitive(PrimitiveType.Sphere);
			Object.DestroyImmediate(debugHit.GetComponent<Collider>());
			Object.DestroyImmediate(debugTarget.GetComponent<Collider>());
			debugHit.GetComponent<Renderer>().sharedMaterial = Resources.Load<Material>("trans4");
			debugTarget.GetComponent<Renderer>().sharedMaterial = debugHit.GetComponent<Renderer>().sharedMaterial;
			debugHit.transform.localScale = Vector3.one * radius;
			debugTarget.transform.localScale = debugHit.transform.localScale;
			debugHit.SetActive(false);
			debugTarget.SetActive(false);
		}
	}

	private IEnumerator Start()
	{
		yield return new WaitForEndOfFrame();
		if (playerStart != null && PlayerVRSetup.VREnabled && LevelSerializer.playerPosition == null)
		{
			Teleport(playerStart.position);
		}
	}

	public void Teleport(Vector3? target = null)
	{
		if (target.HasValue)
		{
			hitPosition = target.Value;
		}
		if (target.HasValue || (enableTeleport && canTeleport))
		{
			HandGrabber.StartTeleportModeCollision();
			PlayerController.TeleportTarget = hitPosition;
		}
	}

	private void StepBack()
	{
		Vector3 position = PlayerVRSetup.PlayerCamera.transform.position;
		Vector3 vector = -PlayerVRSetup.PlayerCamera.transform.forward;
		vector.y = 0f;
		vector.Normalize();
		float num = stepBackDistance;
		RaycastHit hitInfo;
		if (Physics.CheckSphere(position + vector * 0.3f, radius * 0.5f, layerMask, QueryTriggerInteraction.Ignore))
		{
			num = 0f;
		}
		else if (Physics.SphereCast(position, radius * 0.5f, vector, out hitInfo, stepBackDistance, layerMask, QueryTriggerInteraction.Ignore))
		{
			num = hitInfo.distance;
		}
		if (num > 0f)
		{
			Vector3 value = position + vector * num;
			value.y = 0f;
			Teleport(value);
		}
	}

	private void Update()
	{
		SessionPlayer localPlayer = SessionPlayer.LocalPlayer;
		if (localPlayer == null || !localPlayer.isReadyLobby)
		{
			return;
		}
		if (!GameSystem.ControlledSystem && PlayerVRSetup.HasInputFocus && !InputManager.GetButton(Button.UberModifier))
		{
			if (PlayerVRSetup.VREnabled && Settings.TeleportMode)
			{
				teleportInputStates[0] = !HandPointer.LeftIsPointing && InputManager.GetButton(Button.TeleportForwardLeft);
				teleportInputStates[1] = !HandPointer.RightIsPointing && InputManager.GetButton(Button.TeleportForwardRight);
				if ((!HandPointer.LeftIsPointing && InputManager.GetButtonDown(Button.TeleportBackLeft) && !InputManager.GetButton(Button.LLeft) && !InputManager.GetButton(Button.LRight)) || (!Settings.SmoothRotation && !HandPointer.RightIsPointing && InputManager.GetButtonDown(Button.TeleportBackRight) && !InputManager.GetButton(Button.RLeft) && !InputManager.GetButton(Button.RRight)) || InputManager.GetButtonDown(Button.TeleportBack))
				{
					StepBack();
				}
			}
			teleportInputStates[2] = InputManager.GetButton(Button.TeleportKey) || (PlayerVRSetup.VREnabled && Settings.TeleportMode && InputManager.GetButton(Button.TeleportForward));
			if (teleportState == TeleportMode.None)
			{
				if (teleportInputStates[0])
				{
					teleportState = TeleportMode.LeftHand;
				}
				else if (teleportInputStates[1])
				{
					teleportState = TeleportMode.RightHand;
				}
				if (teleportInputStates[2])
				{
					teleportState = TeleportMode.Head;
				}
			}
			else if ((teleportState == TeleportMode.LeftHand && !teleportInputStates[0]) || (teleportState == TeleportMode.RightHand && !teleportInputStates[1]) || (teleportState == TeleportMode.Head && !teleportInputStates[2]))
			{
				teleportState = TeleportMode.None;
			}
		}
		else if (enableTeleport)
		{
			enableTeleport = false;
		}
		if (teleportPrevState != teleportState)
		{
			switch (teleportState)
			{
			case TeleportMode.LeftHand:
				pointerTransform = PlayerVRSetup.LeftHand;
				break;
			case TeleportMode.RightHand:
				pointerTransform = PlayerVRSetup.RightHand;
				break;
			case TeleportMode.Head:
				pointerTransform = PlayerVRSetup.PlayerCamera.transform;
				break;
			}
			if (teleportState == TeleportMode.None)
			{
				Teleport();
			}
			enableTeleport = teleportState != TeleportMode.None;
			teleportPrevState = teleportState;
		}
		if (enableTeleport)
		{
			UpdatePath();
		}
		bool flag = enableTeleport && canTeleport;
		if (targetMarker.activeSelf != flag)
		{
			targetMarker.SetActive(flag);
			lineRenderer.enabled = flag && teleportState != TeleportMode.Head;
			if (debug)
			{
				debugHit.SetActive(flag);
				debugTarget.SetActive(flag);
			}
		}
	}

	private void UpdatePath()
	{
		canTeleport = false;
		linePoints.Clear();
		Vector3 vector = pointerTransform.forward * strength;
		Vector3 vector2 = pointerTransform.position;
		linePoints.Add(vector2);
		while (!canTeleport && linePoints.Count < maxIterations)
		{
			Vector3 vector3 = vector2 + vector * resolution + 0.5f * Physics.gravity * resolution * resolution;
			vector += Physics.gravity * resolution;
			Vector3 direction = vector3 - vector2;
			float maxDistance = Vector3.Distance(vector2, vector3);
			linePoints.Add(vector3);
			RaycastHit hitInfo;
			if (Physics.SphereCast(vector2, radius / 2f, direction, out hitInfo, maxDistance, layerMask, QueryTriggerInteraction.Ignore))
			{
				hitPosition = vector2 + direction.normalized * hitInfo.distance;
				if (!Physics.CheckSphere(new Vector3(hitPosition.x, radius / 2f + 0.2f, hitPosition.z), radius / 2.2f, layerMask, QueryTriggerInteraction.Ignore))
				{
					canTeleport = true;
					if (debug)
					{
						debugHit.transform.position = hitPosition;
						debugTarget.transform.position = new Vector3(hitPosition.x, radius / 2f, hitPosition.z);
					}
					hitPosition.y = 0f;
					targetMarker.transform.position = hitPosition;
					lineRenderer.positionCount = linePoints.Count;
					lineRenderer.SetPositions(linePoints.ToArray());
					break;
				}
			}
			vector2 = vector3;
		}
	}
}
