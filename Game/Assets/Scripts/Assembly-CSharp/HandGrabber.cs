using System.Collections.Generic;
using System.Linq;
using EmuVR.InputManager;
using UnityEngine;
using Valve.VR;

[RequireComponent(typeof(Rigidbody))]
public class HandGrabber : MonoBehaviour
{
	public class DistanceGrabData
	{
		public float progress = -1f;

		public Vector3 centerOffset = Vector3.zero;

		public Vector3 scaleBegin = Vector3.one;

		public Vector3 scaleEnd = Vector3.one;
	}

	public const float STUCK_DISTANCE_TOLERANCE = 0.24f;

	public const float STUCK_TIME_TOLERANCE = 0.2f;

	public const float DISTANCE_GRAB_SPEED = 4f;

	public float grabBegin = 0.55f;

	public float grabEnd = 0.35f;

	[SerializeField]
	protected Transform gripTransform;

	[SerializeField]
	protected GameObject meshContainer;

	[SerializeField]
	protected LayerMask colliderLayerMask;

	[SerializeField]
	protected Collider[] grabVolumes;

	[SerializeField]
	protected HandType handType;

	protected Transform parentTransform;

	protected OVRInput.Controller ovrController;

	protected bool grabVolumeEnabled = true;

	protected Vector3 lastPosition;

	protected Quaternion lastRotation;

	protected Quaternion anchorOffsetRotation;

	protected Vector3 anchorOffsetPosition;

	protected Vector3 oculusControllerPosition;

	protected float prevFlex;

	protected HandGrabbable grabbedObject;

	protected Vector3 grabbedObjectPosOff;

	protected Quaternion grabbedObjectRotOff;

	protected Dictionary<HandGrabbable, int> grabCandidates = new Dictionary<HandGrabbable, int>();

	protected bool operatingWithoutOVRCameraRig = true;

	protected Rigidbody handRigidbody;

	protected HandGrabbable closestGrabbable;

	protected HandGrabbable prevClosestGrabbable;

	protected Collider closestGrabbableCollider;

	protected HandController handController;

	protected HandGrabbable lastGrabbedObject;

	protected bool isOffhanding;

	protected int lastReleasedFrame;

	protected float stuckTimer;

	protected DistanceGrabData distanceGrabData = new DistanceGrabData();

	public static HandGrabber[] HandGrabbers = new HandGrabber[2];

	public HandGrabbable GrabbedObject
	{
		get
		{
			return grabbedObject;
		}
	}

	public GameObject MeshContainer
	{
		get
		{
			return meshContainer;
		}
	}

	public bool IsHoveringObject
	{
		get
		{
			return closestGrabbable != null;
		}
	}

	public bool IsOffhanding
	{
		get
		{
			return isOffhanding;
		}
	}

	public HandType HandType
	{
		get
		{
			return handType;
		}
	}

	public HandGrabber OtherHandGrabber
	{
		get
		{
			if (HandType == HandType.Left)
			{
				return HandGrabbers[1];
			}
			return HandGrabbers[0];
		}
	}

	protected virtual void Awake()
	{
		HandGrabbers[(int)handType] = this;
		anchorOffsetPosition = base.transform.localPosition;
		anchorOffsetRotation = base.transform.localRotation;
		ovrController = ((handType == HandType.Left) ? OVRInput.Controller.LTouch : OVRInput.Controller.RTouch);
		handRigidbody = GetComponent<Rigidbody>();
		handController = GetComponent<HandController>();
		if (PlayerVRSetup.VRMode == PlayerVRSetup.VRSDK.Oculus && PlayerVRSetup.PlayerRig != null)
		{
			PlayerVRSetup.PlayerRig.GetComponent<OVRCameraRig>().UpdatedAnchors += (OVRCameraRig r) =>
			{
				OnUpdatedAnchors();
			};
			operatingWithoutOVRCameraRig = false;
		}
	}

	protected virtual void Start()
	{
		lastPosition = base.transform.position;
		lastRotation = base.transform.rotation;
		parentTransform = PlayerVRSetup.PlayerRig;
	}

	private void Update()
	{
		if (base.transform.parent.localScale.y != PlayerVRSetup.Instance.transform.localScale.y)
		{
			base.transform.parent.localScale = PlayerVRSetup.Instance.transform.localScale;
		}
		bool flag = ActiveInputManager.IsHandActive && grabbedObject == null && prevFlex < grabBegin + 0.1f;
		if (grabVolumeEnabled != flag)
		{
			SetGrabVolumeEnabled(flag);
		}
		if (GameSystem.ControlledSystem == null && !IsHoveringObject && SelectableManager.SelectedObject != null && SelectableManager.SelectedIsGrabbable && ((handType == HandType.Left && HandPointer.LastPointingHand.handType == HandType.Left && InputManager.GetButtonDown(Button.DistantGrabLeft)) || (handType == HandType.Right && HandPointer.LastPointingHand.handType == HandType.Right && InputManager.GetButtonDown(Button.DistantGrabRight))))
		{
			HandGrabbable component = SelectableManager.SelectedObject.GetComponent<HandGrabbable>();
			if ((bool)component)
			{
				DistanceGrab(component);
			}
		}
		if (isOffhanding)
		{
			isOffhanding = false;
		}
		if (meshContainer.activeSelf != !ActiveInputManager.ShouldHideHand && grabbedObject == null)
		{
			meshContainer.SetActive(!ActiveInputManager.ShouldHideHand);
		}
	}

	private void FixedUpdate()
	{
		if (operatingWithoutOVRCameraRig)
		{
			OnUpdatedAnchors();
		}
	}

	private void OnUpdatedAnchors()
	{
		Vector3 vector = Vector3.zero;
		Quaternion quaternion = Quaternion.identity;
		if (PlayerVRSetup.VRMode == PlayerVRSetup.VRSDK.Oculus)
		{
			if (handType == HandType.Right && (OVRInput.GetControllerPositionTracked(ovrController) || OVRInput.GetControllerPositionTracked(OtherHandGrabber.ovrController)))
			{
				oculusControllerPosition = OVRInput.GetLocalControllerPosition(ovrController);
				OtherHandGrabber.oculusControllerPosition = OVRInput.GetLocalControllerPosition(OtherHandGrabber.ovrController);
			}
			if (oculusControllerPosition != OtherHandGrabber.oculusControllerPosition)
			{
				vector = oculusControllerPosition;
				quaternion = OVRInput.GetLocalControllerRotation(ovrController);
			}
		}
		else if (PlayerVRSetup.VRMode == PlayerVRSetup.VRSDK.OpenVR)
		{
			SteamVR instance = SteamVR.instance;
			if (instance != null)
			{
				TrackedDevicePose_t pOutputPose = default(TrackedDevicePose_t);
				TrackedDevicePose_t pOutputGamePose = default(TrackedDevicePose_t);
				if (instance.compositor.GetLastPoseForTrackedDeviceIndex(SteamVRInput.GetController(handType).index, ref pOutputPose, ref pOutputGamePose) == EVRCompositorError.None)
				{
					SteamVR_Utils.RigidTransform rigidTransform = new SteamVR_Utils.RigidTransform(pOutputGamePose.mDeviceToAbsoluteTracking);
					vector = rigidTransform.pos;
					quaternion = rigidTransform.rot;
				}
			}
		}
		if ((bool)grabbedObject && grabbedObject.GrabbedRigidbody.useGravity)
		{
			grabbedObject.GrabbedRigidbody.useGravity = false;
		}
		if (vector != Vector3.zero && quaternion != Quaternion.identity)
		{
			Vector3 vector2 = PlayerController.preTransform.TransformPoint(vector) + PlayerController.preTransform.rotation * quaternion * anchorOffsetPosition;
			Quaternion rot = PlayerController.preTransform.rotation * quaternion * anchorOffsetRotation;
			handRigidbody.MovePosition(vector2);
			handRigidbody.MoveRotation(rot);
			MoveGrabbedObject(vector2, rot);
			lastPosition = base.transform.position;
			lastRotation = base.transform.rotation;
		}
		UpdateClosestGrabbable();
		float flex = 0f;
		if (PlayerVRSetup.VRMode == PlayerVRSetup.VRSDK.Oculus)
		{
			flex = OVRInput.Get(OVRInput.Axis1D.PrimaryHandTrigger, ovrController);
		}
		else if (SteamVRInput.TouchMode)
		{
			flex = SteamVRInput.GetAxis(SteamVRInput.TouchAxis.Grip, handType);
		}
		else if (PlayerVRSetup.VRMode == PlayerVRSetup.VRSDK.OpenVR)
		{
			flex = SteamVRInput.GetTriggerValue(handType);
		}
		CheckForGrabOrRelease(flex);
	}

	public static void OffsetHands(string controller)
	{
		Vector3 zero = Vector3.zero;
		Vector3 zero2 = Vector3.zero;
		if (controller.StartsWithIgnoreCase("oculus"))
		{
			zero = new Vector3(0.006f, -0.007f, -0.042f);
			zero2 = new Vector3(35f, 0f, 90f);
		}
		else if (controller.Contains("vive") && controller != "vive_cosmos_controller")
		{
			zero = new Vector3(0.012f, -0.0034f, -0.0452f);
			zero2 = new Vector3(37.751f, -3.141f, 96.925f);
		}
		else if (controller.Contains("holographic"))
		{
			zero = new Vector3(0.0116f, -0.033f, -0.0634f);
			zero2 = new Vector3(26.797f, -0.784f, 93.846f);
		}
		else if (controller.Contains("hpmotioncontroller"))
		{
			zero = new Vector3(0.0074f, 0.0065f, -0.0634f);
			zero2 = new Vector3(27.6258f, 1.1856f, 104.8225f);
		}
		else
		{
			if (!controller.Contains("knuckles"))
			{
				return;
			}
			zero = new Vector3(0.01f, -0.0036f, -0.0628f);
			zero2 = new Vector3(35.779f, 5.661f, 93.02f);
		}
		HandGrabbers[0].anchorOffsetPosition = zero;
		zero.Scale(new Vector3(-1f, 1f, 1f));
		HandGrabbers[1].anchorOffsetPosition = zero;
		HandGrabbers[0].anchorOffsetRotation = Quaternion.Euler(zero2);
		zero2.Scale(new Vector3(1f, -1f, -1f));
		HandGrabbers[1].anchorOffsetRotation = Quaternion.Euler(zero2);
	}

	private void OnDestroy()
	{
		if (grabbedObject != null)
		{
			GrabEnd();
		}
	}

	private void OnTriggerEnter(Collider otherCollider)
	{
		HandGrabbable componentInParent = otherCollider.GetComponentInParent<HandGrabbable>();
		if (!(componentInParent == null) && colliderLayerMask.Contains(otherCollider.gameObject.layer))
		{
			int value = 0;
			grabCandidates.TryGetValue(componentInParent, out value);
			grabCandidates[componentInParent] = value + 1;
		}
	}

	private void OnTriggerExit(Collider otherCollider)
	{
		HandGrabbable componentInParent = otherCollider.GetComponentInParent<HandGrabbable>();
		if (!(componentInParent == null))
		{
			RemoveGrabCandidate(componentInParent);
		}
	}

	protected void RemoveGrabCandidate(HandGrabbable grabbable, bool forceClearAll = false)
	{
		int value = 0;
		if (grabCandidates.TryGetValue(grabbable, out value))
		{
			if (value > 1 && !forceClearAll)
			{
				grabCandidates[grabbable] = value - 1;
			}
			else
			{
				grabCandidates.Remove(grabbable);
			}
		}
	}

	protected void UpdateClosestGrabbable()
	{
		if (grabCandidates.Count <= 0)
		{
			SetClosestGrabbable(null, null);
			return;
		}
		float num = float.MaxValue;
		HandGrabbable grabbable = null;
		Collider grabbableCollider = null;
		bool button = InputManager.GetButton(Button.ChangeCable);
		if (GameSystem.ControlledSystem == null)
		{
			foreach (HandGrabbable key in grabCandidates.Keys)
			{
				if ((key.IsGrabbed && !key.AllowOffhandGrab) || !key.Selectable.CanGrab || (!button && FlexNetworkTransform.IsFrozen(key.transform)))
				{
					continue;
				}
				if (grabCandidates.Count == 1 && key.GrabPoints.Length == 1 && key == prevClosestGrabbable)
				{
					return;
				}
				Collider[] grabPoints = key.GrabPoints;
				foreach (Collider collider in grabPoints)
				{
					if (!(collider == null))
					{
						Vector3 vector = collider.ClosestPoint(gripTransform.position);
						float sqrMagnitude = (gripTransform.position - vector).sqrMagnitude;
						if (sqrMagnitude < num)
						{
							num = sqrMagnitude;
							grabbable = key;
							grabbableCollider = collider;
						}
					}
				}
			}
		}
		SetClosestGrabbable(grabbable, grabbableCollider);
	}

	protected void SetClosestGrabbable(HandGrabbable grabbable, Collider grabbableCollider)
	{
		if (prevClosestGrabbable != grabbable)
		{
			if (prevClosestGrabbable != null)
			{
				prevClosestGrabbable.HoverEnd(this);
			}
			closestGrabbable = grabbable;
			prevClosestGrabbable = grabbable;
			if (closestGrabbable != null)
			{
				closestGrabbable.HoverBegin(this);
				if (closestGrabbable == lastGrabbedObject && Time.frameCount - lastReleasedFrame <= 4)
				{
					lastGrabbedObject = null;
				}
				else
				{
					VibrationManager.Vibrate(handType, 0.3f);
				}
			}
		}
		if (closestGrabbableCollider != grabbableCollider)
		{
			closestGrabbableCollider = grabbableCollider;
		}
	}

	protected void CheckForGrabOrRelease(float flex)
	{
		if (flex >= grabBegin && prevFlex < grabBegin)
		{
			GrabBegin();
		}
		else if (flex <= grabEnd && prevFlex > grabEnd)
		{
			GrabEnd();
		}
		prevFlex = flex;
	}

	protected virtual void GrabBegin()
	{
		if (!(closestGrabbable != null))
		{
			return;
		}
		FlexNetworkTransform flex;
		if (FlexNetworkTransform.FindFlex(closestGrabbable.transform, out flex) && flex.enabled && flex.frozen)
		{
			if (!InputManager.GetButton(Button.ChangeCable))
			{
				RemoveGrabCandidate(closestGrabbable);
				return;
			}
			flex.CmdFreeze(false);
		}
		meshContainer.SetActive(false);
		if (closestGrabbable.IsGrabbed)
		{
			closestGrabbable.GrabbedBy.OffhandGrabbed(closestGrabbable.gameObject);
		}
		if (closestGrabbable.gameObject == ObjectGrabber.carriedObject)
		{
			ObjectGrabber.Instance.Release();
		}
		grabbedObject = closestGrabbable;
		grabbedObject.GrabBegin(this, closestGrabbableCollider);
		lastGrabbedObject = grabbedObject;
		VibrationManager.Vibrate(handType, 0.22f);
		lastPosition = base.transform.position;
		lastRotation = base.transform.rotation;
		UpdateGrabOffset();
		if (grabbedObject.SnapPosition || grabbedObject.SnapOrientation)
		{
			MoveGrabbedObject(lastPosition, lastRotation, true);
		}
		if (grabbedObject.GetComponent<CablePlug>() == null)
		{
			if (NetworkManager.IsClientOnly)
			{
				NetworkPlayer.Grab((int)(handType + 1), grabbedObject.gameObject);
				NetworkPlayer.SetFlexGrabbed(grabbedObject.gameObject, true);
			}
			else
			{
				NetworkPlayer.ForceOthersToRelease(grabbedObject.gameObject);
			}
		}
	}

	protected virtual void UpdateGrabOffset()
	{
		if (grabbedObject.SnapPosition)
		{
			grabbedObjectPosOff = gripTransform.localPosition;
			if ((bool)grabbedObject.SnapOffset)
			{
				Vector3 position = grabbedObject.SnapOffset.position;
				if (handType == HandType.Left)
				{
					position.x = 0f - position.x;
				}
				grabbedObjectPosOff += position;
			}
		}
		else
		{
			Vector3 vector = grabbedObject.transform.position - base.transform.position;
			vector = Quaternion.Inverse(base.transform.rotation) * vector;
			grabbedObjectPosOff = vector;
		}
		if (grabbedObject.SnapOrientation)
		{
			grabbedObjectRotOff = gripTransform.localRotation;
			if ((bool)grabbedObject.SnapOffset)
			{
				grabbedObjectRotOff = grabbedObject.SnapOffset.rotation * grabbedObjectRotOff;
			}
		}
		else
		{
			Quaternion quaternion = Quaternion.Inverse(base.transform.rotation) * grabbedObject.transform.rotation;
			grabbedObjectRotOff = quaternion;
		}
	}

	protected virtual void MoveGrabbedObject(Vector3 pos, Quaternion rot, bool forceTeleport = false)
	{
		if (grabbedObject == null)
		{
			return;
		}
		Rigidbody grabbedRigidbody = grabbedObject.GrabbedRigidbody;
		if (distanceGrabData.progress >= 0f)
		{
			distanceGrabData.progress = Mathf.Min(distanceGrabData.progress + Time.unscaledDeltaTime * 4f, 1f);
			Vector3 vector = Vector3.Lerp(Vector3.Scale(distanceGrabData.centerOffset, distanceGrabData.scaleBegin), Vector3.Scale(distanceGrabData.centerOffset, distanceGrabData.scaleEnd), distanceGrabData.progress);
			Vector3 position = Vector3.Lerp(grabbedRigidbody.transform.position, pos + vector, distanceGrabData.progress);
			Vector3 localScale = Vector3.Lerp(distanceGrabData.scaleBegin, distanceGrabData.scaleEnd, distanceGrabData.progress);
			float num = Vector3.Distance(grabbedRigidbody.transform.position, pos);
			if (distanceGrabData.progress >= 1f || num < 0.02f)
			{
				distanceGrabData.progress = -1f;
				position = pos + Vector3.Scale(distanceGrabData.centerOffset, distanceGrabData.scaleEnd);
				localScale = distanceGrabData.scaleEnd;
				UpdateGrabOffset();
				ResetSocketsScale();
			}
			grabbedRigidbody.transform.position = position;
			grabbedRigidbody.transform.localScale = localScale;
			if (NetworkManager.IsClientOnly)
			{
				NetworkPlayer.SetGrabData((int)(handType + 1), grabbedRigidbody.transform.position, grabbedRigidbody.transform.rotation);
			}
			return;
		}
		Vector3 vector2 = pos + rot * grabbedObjectPosOff;
		Quaternion quaternion = rot * grabbedObjectRotOff;
		if (NetworkManager.IsClientOnly)
		{
			NetworkPlayer.SetGrabData((int)(handType + 1), vector2, quaternion);
		}
		if (forceTeleport || NetworkManager.IsClientOnly)
		{
			grabbedRigidbody.transform.position = vector2;
			grabbedRigidbody.transform.rotation = quaternion;
			return;
		}
		if (!Settings.AltHandPhysics)
		{
			grabbedRigidbody.MovePosition(vector2);
			grabbedRigidbody.MoveRotation(quaternion);
			return;
		}
		Vector3 vector3 = vector2 - grabbedRigidbody.position;
		grabbedRigidbody.linearVelocity = vector3 / Time.deltaTime;
		grabbedRigidbody.angularVelocity = Utils.RotationDelta(grabbedRigidbody.rotation, quaternion);
		float magnitude = vector3.magnitude;
		if (magnitude > 0.08f)
		{
			VibrationManager.Vibrate(handType, magnitude / 0.24f * 0.6f);
			if (!(magnitude > 0.24f))
			{
				return;
			}
			stuckTimer += Time.fixedDeltaTime;
			if (stuckTimer > 0.2f)
			{
				stuckTimer = 0f;
				if ((bool)handController)
				{
					handController.DelayCollidersToNextFlex();
				}
				GrabbableRelease(Vector3.zero, Vector3.zero);
			}
		}
		else if (stuckTimer > 0f)
		{
			stuckTimer = 0f;
		}
	}

	protected void GrabEnd()
	{
		if (grabbedObject != null)
		{
			Vector3 vector = Vector3.zero;
			Vector3 angularVelocity = Vector3.zero;
			if (PlayerVRSetup.VRMode == PlayerVRSetup.VRSDK.Oculus)
			{
				vector = parentTransform.TransformVector(OVRInput.GetLocalControllerVelocity(ovrController));
				angularVelocity = parentTransform.TransformVector(OVRInput.GetLocalControllerRotation(ovrController) * OVRInput.GetLocalControllerAngularVelocity(ovrController));
			}
			else if (PlayerVRSetup.VRMode == PlayerVRSetup.VRSDK.OpenVR)
			{
				SteamVR_Controller.Device controller = SteamVRInput.GetController(handType);
				vector = parentTransform.TransformVector(controller.velocity);
				angularVelocity = parentTransform.TransformVector(controller.angularVelocity);
			}
			GameObject obj = grabbedObject.gameObject;
			GrabbableRelease(vector * 1.5f, angularVelocity);
			if (obj == TrashItemButton.TrashingObject)
			{
				TrashItemButton.Trash();
			}
		}
	}

	public void ForceGrabEnd(HandGrabbable grabbable)
	{
		if (grabbedObject != null && grabbedObject == grabbable)
		{
			GrabEnd();
		}
	}

	protected void ResetSocketsScale()
	{
		if (distanceGrabData.scaleBegin != distanceGrabData.scaleEnd)
		{
			CableSocket[] componentsInChildren = grabbedObject.GrabbedRigidbody.GetComponentsInChildren<CableSocket>();
			for (int i = 0; i < componentsInChildren.Length; i++)
			{
				componentsInChildren[i].RecreatePlug();
			}
		}
	}

	protected void SnapScale()
	{
		HandGrabbable handGrabbable = grabbedObject;
		if ((bool)(((object)handGrabbable != null) ? handGrabbable.GrabbedRigidbody : null))
		{
			grabbedObject.GrabbedRigidbody.transform.localScale = distanceGrabData.scaleEnd;
		}
	}

	protected void GrabbableRelease(Vector3 linearVelocity, Vector3 angularVelocity)
	{
		if (!meshContainer.activeSelf)
		{
			meshContainer.SetActive(true);
		}
		if (distanceGrabData.progress > -1f)
		{
			if (Mathf.Lerp(distanceGrabData.scaleBegin.x, distanceGrabData.scaleEnd.x, distanceGrabData.progress) / distanceGrabData.scaleEnd.x > 0.65f)
			{
				SnapScale();
			}
			ResetSocketsScale();
			distanceGrabData.progress = -1f;
		}
		if (NetworkManager.IsClientOnly && grabbedObject.GetComponent<CablePlug>() == null)
		{
			NetworkPlayer.Release((int)(handType + 1), linearVelocity, angularVelocity);
			NetworkPlayer.SetFlexGrabbed(grabbedObject.GrabbedRigidbody.gameObject, false);
		}
		grabbedObject.GrabEnd(linearVelocity, angularVelocity);
		grabbedObject = null;
		float num = Mathf.Max(linearVelocity.magnitude / 2.5f, 0.21f);
		int time = Mathf.Min((int)(num * 100f), 100);
		lastReleasedFrame = Time.frameCount;
		VibrationManager.Vibrate(handType, num, time);
	}

	protected virtual void SetGrabVolumeEnabled(bool enabled)
	{
		if (grabVolumeEnabled != enabled)
		{
			grabVolumeEnabled = enabled;
			for (int i = 0; i < grabVolumes.Length; i++)
			{
				grabVolumes[i].enabled = grabVolumeEnabled;
			}
			if (!grabVolumeEnabled)
			{
				grabCandidates.Clear();
			}
		}
	}

	public virtual void OffhandGrabbed(GameObject gameObject)
	{
		if (grabbedObject != null && grabbedObject.gameObject == gameObject)
		{
			if ((bool)handController)
			{
				handController.DelayCollidersToNextFlex();
			}
			isOffhanding = true;
			GrabbableRelease(Vector3.zero, Vector3.zero);
		}
	}

	public static void InventoryGrab(int handType, GameObject item, Vector3 fromScale, Vector3 toScale, Vector3 assetOffset)
	{
		HandGrabbable componentInChildren = item.GetComponentInChildren<HandGrabbable>();
		HandGrabbers[handType].DistanceGrab(componentInChildren, assetOffset, fromScale, toScale);
	}

	public static void OffsetInventoryItem(GameObject item)
	{
		Selectable component = item.GetComponent<Selectable>();
		if (component.customUiRotation)
		{
			Quaternion quaternion = Quaternion.Euler(component.uiRotation) * Quaternion.Inverse(Quaternion.Euler(component.grabRotation));
			item.transform.Rotate(quaternion.eulerAngles, Space.Self);
		}
	}

	public void DistanceGrab(HandGrabbable grabbable)
	{
		FlexNetworkTransform flex;
		if (FlexNetworkTransform.FindFlex(grabbable.transform, out flex) && flex.enabled && flex.frozen)
		{
			if (!InputManager.GetButton(Button.ChangeCable))
			{
				return;
			}
			flex.CmdFreeze(false);
		}
		Vector3 localScale = grabbable.transform.localScale;
		grabbable.transform.localScale = Vector3.one;
		Bounds rendererBounds = Utils.GetRendererBounds(grabbable.gameObject);
		grabbable.transform.localScale = localScale;
		Vector3 centerOffset = grabbable.transform.position - rendererBounds.center;
		Vector3 vector = (grabbable.GetComponentInParent<CompoundObject>() ? grabbable.transform.localScale : grabbable.transform.lossyScale);
		DistanceGrab(grabbable, centerOffset, vector, vector);
	}

	public void DistanceGrab(HandGrabbable grabbable, Vector3 centerOffset, Vector3 scaleBegin, Vector3 scaleEnd)
	{
		distanceGrabData = new DistanceGrabData
		{
			progress = 0f,
			centerOffset = centerOffset,
			scaleBegin = scaleBegin,
			scaleEnd = scaleEnd
		};
		Transform parent = grabbable.transform.parent;
		Transform obj = grabbable.transform;
		int num = (((object)obj != null) ? obj.GetSiblingIndex() : (-1));
		grabbable.transform.SetParent(null, true);
		grabbable.transform.localScale = scaleBegin;
		grabbable.transform.SetParent(parent, true);
		if (num >= 0)
		{
			grabbable.transform.SetSiblingIndex(num);
		}
		Rigidbody rigidbody = grabbable.GetComponent<Rigidbody>();
		Collider collider = grabbable.GetComponentsInChildren<Collider>().First((Collider item) => item.attachedRigidbody == rigidbody && !item.GetComponentInParent<FingerGesture>());
		SetClosestGrabbable(grabbable, collider);
		if (Vector3.Distance(base.transform.position, grabbable.GetComponent<Rigidbody>().worldCenterOfMass) > 0.1f)
		{
			Bounds colliderBounds = Utils.GetColliderBounds(collider.attachedRigidbody);
			NetworkPlayer.DisableCloseCollision(grabbable.gameObject, colliderBounds.center, colliderBounds.extents.magnitude * 4f);
		}
		GrabBegin();
	}

	public static bool IsGrabbed(GameObject gameObject)
	{
		if (PlayerVRSetup.VREnabled)
		{
			if (!HandGrabbers[0].grabbedObject || !(HandGrabbers[0].grabbedObject.gameObject == gameObject))
			{
				if ((bool)HandGrabbers[1].grabbedObject)
				{
					return HandGrabbers[1].grabbedObject.gameObject == gameObject;
				}
				return false;
			}
			return true;
		}
		return false;
	}

	public static void ClearGrabCandidate(HandGrabbable handGrabbable)
	{
		for (int i = 0; i < HandGrabbers.Length; i++)
		{
			if (HandGrabbers[i] != null)
			{
				HandGrabbers[i].RemoveGrabCandidate(handGrabbable, true);
			}
		}
	}

	public static void StartTeleportModeCollision()
	{
		for (int i = 0; i < 2; i++)
		{
			if (HandGrabbers[i] != null && HandGrabbers[i].GrabbedObject != null)
			{
				HandGrabbers[i].StartCoroutine(HandGrabbers[i].GrabbedObject.StartTeleportModeCollision());
			}
		}
	}

	public static void RefreshHandPhysicsMode()
	{
		for (int i = 0; i < 2; i++)
		{
			if (HandGrabbers[i] != null && HandGrabbers[i].GrabbedObject != null)
			{
				HandGrabbers[i].GrabbedObject.GrabbedRigidbody.isKinematic = !Settings.AltHandPhysics;
				HandGrabbers[i].GrabbedObject.IgnoreHandCollision(!Settings.AltHandPhysics);
			}
		}
	}
}
