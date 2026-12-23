using System.Collections;
using System.Linq;
using UnityEngine;

public class HandController : MonoBehaviour
{
	public const string ANIM_LAYER_NAME_POINT = "Point Layer";

	public const string ANIM_LAYER_NAME_THUMB = "Thumb Layer";

	public const string ANIM_PARAM_NAME_FLEX = "Flex";

	public const string ANIM_PARAM_NAME_PINCH = "Pinch";

	public const float THRESH_COLLISION_FLEX = 0.9f;

	public const float INPUT_RATE_CHANGE = 20f;

	public const float COLLIDER_SCALE_MIN = 0.01f;

	public const float COLLIDER_SCALE_MAX = 1f;

	public const float COLLIDER_SCALE_PER_SECOND = 7f;

	public const float TRIGGER_DEBOUNCE_TIME = 0.05f;

	public const float THUMB_DEBOUNCE_TIME = 0.15f;

	[SerializeField]
	private HandType handType;

	[SerializeField]
	private Animator animator;

	private OVRInput.Controller ovrController;

	private Collider[] colliders;

	private Collider finger;

	private bool collisionEnabled = true;

	private HandGrabber handGrabber;

	private Vector3 fingerOffset;

	private int animLayerIndexThumb = -1;

	private int animLayerIndexPoint = -1;

	private int animParamIndexFlex = -1;

	private int animParamIndexPinch = -1;

	private bool isPointing;

	private bool isGivingThumbsUp;

	private float pointBlend;

	private float thumbsUpBlend;

	private float collisionScaleCurrent;

	private bool disablingColliders;

	private bool flexing;

	private bool prevFlexing;

	private bool delayColliders;

	public static HandController[] HandControllers = new HandController[2];

	public static Collider[] HandColliders
	{
		get
		{
			return HandControllers[0].colliders.Concat(HandControllers[1].colliders).ToArray();
		}
	}

	public HandType HandType
	{
		get
		{
			return handType;
		}
	}

	public bool IsColliding
	{
		get
		{
			return collisionEnabled;
		}
	}

	public Animator Animator
	{
		get
		{
			return animator;
		}
	}

	private void Awake()
	{
		HandControllers[(int)handType] = this;
		handGrabber = GetComponent<HandGrabber>();
		ovrController = ((handType == HandType.Left) ? OVRInput.Controller.LTouch : OVRInput.Controller.RTouch);
	}

	private void Start()
	{
		colliders = (from childCollider in GetComponentsInChildren<Collider>()
			where !childCollider.isTrigger
			select childCollider).ToArray();
		CollisionEnable(false);
		finger = (from collider in GetComponentsInChildren<Collider>()
			where collider.gameObject.layer == LayerDatabase.Instance.Finger
			select collider).First();
		fingerOffset = finger.transform.localPosition;
		animLayerIndexPoint = animator.GetLayerIndex("Point Layer");
		animLayerIndexThumb = animator.GetLayerIndex("Thumb Layer");
		animParamIndexFlex = Animator.StringToHash("Flex");
		animParamIndexPinch = Animator.StringToHash("Pinch");
	}

	private void Update()
	{
		UpdateCapTouchStates();
		pointBlend = InputValueRateChange(isPointing, pointBlend);
		thumbsUpBlend = InputValueRateChange(isGivingThumbsUp, thumbsUpBlend);
		if (PlayerVRSetup.VRMode == PlayerVRSetup.VRSDK.Oculus)
		{
			flexing = OVRInput.Get(OVRInput.Axis1D.PrimaryHandTrigger, ovrController) >= 0.9f;
		}
		else if (SteamVRInput.TouchMode)
		{
			flexing = SteamVRInput.GetAxis(SteamVRInput.TouchAxis.Grip, handType) >= 0.9f;
		}
		else if (PlayerVRSetup.VRMode == PlayerVRSetup.VRSDK.OpenVR)
		{
			flexing = SteamVRInput.GetTriggerValue(handType) >= 0.9f;
		}
		if (delayColliders && flexing && flexing != prevFlexing)
		{
			delayColliders = false;
		}
		bool flag = handGrabber != null && handGrabber.GrabbedObject == null && GameSystem.ControlledSystem == null && flexing && pointBlend < 1f && !delayColliders;
		CollisionEnable(flag);
		if ((flag && pointBlend < 1f) || handGrabber.GrabbedObject != null)
		{
			if (finger.enabled)
			{
				finger.enabled = false;
			}
		}
		else if (!finger.enabled)
		{
			finger.enabled = true;
		}
		prevFlexing = flexing;
		UpdateAnimStates();
		if (!ActiveInputManager.ShouldHideHand && GameSystem.ControlledSystem == null)
		{
			finger.transform.localPosition = fingerOffset + Random.onUnitSphere * 0.0005f;
		}
	}

	private void UpdateCapTouchStates()
	{
		if (PlayerVRSetup.VRMode == PlayerVRSetup.VRSDK.Oculus)
		{
			isPointing = !OVRInput.Get(OVRInput.NearTouch.PrimaryIndexTrigger, ovrController);
			isGivingThumbsUp = !OVRInput.Get(OVRInput.NearTouch.PrimaryThumbButtons, ovrController);
		}
		else if (SteamVRInput.TouchMode)
		{
			if (handType == HandType.Left)
			{
				isPointing = !SteamVRInput.GetTouch(SteamVRInput.TouchButton.LTrigger);
				isGivingThumbsUp = !SteamVRInput.GetTouch(SteamVRInput.TouchButton.LThumbstick);
			}
			else
			{
				isPointing = !SteamVRInput.GetTouch(SteamVRInput.TouchButton.RTrigger);
				isGivingThumbsUp = !SteamVRInput.GetTouch(SteamVRInput.TouchButton.RThumbstick);
			}
		}
	}

	private void LateUpdate()
	{
		if (collisionEnabled && collisionScaleCurrent + Mathf.Epsilon < 1f)
		{
			collisionScaleCurrent = Mathf.Min(1f, collisionScaleCurrent + Time.deltaTime * 7f);
			for (int i = 0; i < colliders.Length; i++)
			{
				colliders[i].transform.localScale = new Vector3(collisionScaleCurrent, collisionScaleCurrent, collisionScaleCurrent);
			}
		}
	}

	private float InputValueRateChange(bool isDown, float value)
	{
		float num = Time.deltaTime * 20f;
		float num2 = (isDown ? 1f : (-1f));
		return Mathf.Clamp01(value + num * num2);
	}

	private void UpdateAnimStates()
	{
		float value = 0f;
		if (PlayerVRSetup.VRMode == PlayerVRSetup.VRSDK.Oculus)
		{
			value = OVRInput.Get(OVRInput.Axis1D.PrimaryHandTrigger, ovrController);
		}
		else if (SteamVRInput.TouchMode)
		{
			value = SteamVRInput.GetAxis(SteamVRInput.TouchAxis.Grip, handType);
		}
		else if (PlayerVRSetup.VRMode == PlayerVRSetup.VRSDK.OpenVR)
		{
			value = SteamVRInput.GetTriggerValue(handType);
		}
		animator.SetFloat(animParamIndexFlex, value);
		if (PlayerVRSetup.VRMode == PlayerVRSetup.VRSDK.Oculus || SteamVRInput.TouchMode)
		{
			float value2 = ((PlayerVRSetup.VRMode != PlayerVRSetup.VRSDK.Oculus) ? SteamVRInput.GetAxis(SteamVRInput.TouchAxis.Trigger, handType) : OVRInput.Get(OVRInput.Axis1D.PrimaryIndexTrigger, ovrController));
			animator.SetFloat(animParamIndexPinch, value2);
			animator.SetLayerWeight(animLayerIndexPoint, pointBlend);
			animator.SetLayerWeight(animLayerIndexThumb, thumbsUpBlend);
		}
	}

	private void CollisionEnable(bool enabled)
	{
		if (collisionEnabled == enabled || disablingColliders)
		{
			return;
		}
		collisionEnabled = enabled;
		if (enabled)
		{
			collisionScaleCurrent = 0.01f;
			for (int i = 0; i < colliders.Length; i++)
			{
				colliders[i].transform.localScale = new Vector3(0.01f, 0.01f, 0.01f);
				colliders[i].enabled = true;
			}
		}
		else
		{
			collisionScaleCurrent = 1f;
			for (int j = 0; j < colliders.Length; j++)
			{
				colliders[j].transform.localScale = new Vector3(0.01f, 0.01f, 0.01f);
			}
			StartCoroutine(DisableColliders());
		}
	}

	private IEnumerator DisableColliders()
	{
		disablingColliders = true;
		for (int j = 0; j < 2; j++)
		{
			for (int i = 0; i < colliders.Length; i++)
			{
				colliders[i].isTrigger = !colliders[i].isTrigger;
			}
			yield return new WaitForFixedUpdate();
		}
		for (int k = 0; k < colliders.Length; k++)
		{
			colliders[k].enabled = false;
			colliders[k].isTrigger = false;
		}
		disablingColliders = false;
	}

	public void DelayCollidersToNextFlex(bool delay = true)
	{
		delayColliders = delay;
	}
}
