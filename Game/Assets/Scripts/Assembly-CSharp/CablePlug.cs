using System;
using System.Collections.Generic;
using System.Runtime.CompilerServices;
using EmuVR.InputManager;
using Mirror;
using UnityEngine;

public class CablePlug : MonoBehaviour
{
	private enum HintState
	{
		Disabled = 0,
		Enabled = 1,
		Matching = 2
	}

	private CablePlug originPlug;

	private CablePlug connectedPlug;

	private CablePlug matchingPlug;

	private HandGrabbable handGrabbable;

	private Cable cable;

	private Rigidbody rigidbody;

	private bool shouldDestroy;

	private int originalLayer;

	public bool isLoadingManual;

	private bool isLoadingMaterialSet;

	private static int lastPressedFrame = -1;

	private static GameObject lastPressedObject;

	private Renderer[] hintPlugs = new Renderer[2];

	private HintState[] hintStates = new HintState[2];

	private HintState[] lastHintStates = new HintState[2];

	private Color maleColor = new Color(0f, 0.5f, 1f, hintAlpha);

	private Color femaleColor = new Color(1f, 0f, 0.6f, hintAlpha);

	private Color maleMatchingColor = new Color(0f, 0.83f, 0.15f, hintAlpha);

	private static float hintAlpha = 0.04f;

	private LineRenderer lineRenderer;

	private Vector3[] hintControlPoints = new Vector3[4];

	private Vector3[] previousHintControlPoints = new Vector3[2];

	[NonSerialized]
	public bool isPlugged = true;

	[NonSerialized]
	public CableSocket socket;

	[NonSerialized]
	public CableSocket.SocketType socketType;

	[NonSerialized]
	public List<string> systemNames;

	public static CablePlug[] lastPointedPlugs;

	public static CablePlug[] currentPointedPlugs;

	public static CablePlug[] manualPointedPlugs;

	public static CablePlug[] _manualSelectedPlugs;

	public static CablePlug _manualMatchingPlug;

	public static CablePlug[] ManualSelectedPlugs
	{
		get
		{
			return _manualSelectedPlugs;
		}
		set
		{
			if (_manualSelectedPlugs != value)
			{
				CablePlug[] manualSelectedPlugs = _manualSelectedPlugs;
				object obj;
				if (manualSelectedPlugs == null)
				{
					obj = null;
				}
				else
				{
					CablePlug obj2 = manualSelectedPlugs[0];
					obj = (((object)obj2 != null) ? obj2.socket.ownerObject : null);
				}
				SelectableManager.RemoveSocket((GameObject)obj);
				object obj3;
				if (value == null)
				{
					obj3 = null;
				}
				else
				{
					CablePlug obj4 = value[0];
					obj3 = (((object)obj4 != null) ? obj4.socket.ownerObject : null);
				}
				SelectableManager.AddSocket((GameObject)obj3);
				_manualSelectedPlugs = value;
			}
		}
	}

	public static CablePlug ManualMatchingPlug
	{
		get
		{
			return _manualMatchingPlug;
		}
		set
		{
			if (_manualMatchingPlug != value)
			{
				CablePlug manualMatchingPlug = _manualMatchingPlug;
				SelectableManager.RemoveSocket(((object)manualMatchingPlug != null) ? manualMatchingPlug.socket.ownerObject : null);
				SelectableManager.AddSocket(((object)value != null) ? value.socket.ownerObject : null);
				_manualMatchingPlug = value;
			}
		}
	}

	public bool HasCable
	{
		get
		{
			return cable != null;
		}
	}

	public CablePlug OtherPlug
	{
		get
		{
			return connectedPlug ?? originPlug;
		}
	}

	private void Start()
	{
		rigidbody = GetComponent<Rigidbody>();
		handGrabbable = GetComponent<HandGrabbable>();
		handGrabbable.OnGrabbed += OnGrabbed;
		handGrabbable.OnReleased += OnReleased;
		lineRenderer = GetComponent<LineRenderer>();
		lineRenderer.enabled = false;
		originalLayer = base.gameObject.layer;
		hintPlugs[0] = UnityEngine.Object.Instantiate(Resources.Load<GameObject>("PlugHintMale")).GetComponent<Renderer>();
		hintPlugs[0].transform.parent = base.transform;
		hintPlugs[0].transform.localPosition = Vector3.zero;
		hintPlugs[0].transform.localRotation = Quaternion.identity;
		hintPlugs[0].gameObject.SetActive(false);
		hintPlugs[1] = UnityEngine.Object.Instantiate(Resources.Load<GameObject>("PlugHintFemale")).GetComponent<Renderer>();
		hintPlugs[1].transform.parent = base.transform;
		hintPlugs[1].transform.localPosition = Vector3.zero;
		hintPlugs[1].transform.localRotation = Quaternion.Euler(0f, 180f, 0f);
		hintPlugs[1].gameObject.SetActive(false);
		SetHintColor(hintPlugs[1], femaleColor);
	}

	private void Update()
	{
		if (shouldDestroy)
		{
			UnityEngine.Object.Destroy(base.gameObject);
			return;
		}
		if (!GameManager.isHeadless && PlayerController.AttachCablePressed && !InputManager.GetButton(Button.UberModifier) && (lastPressedFrame + 2 < Time.frameCount || lastPressedObject != socket.ownerObject))
		{
			lastPressedFrame = Time.frameCount;
			lastPressedObject = socket.ownerObject;
			CablePlug[] array = manualPointedPlugs;
			if (array != null && array.IndexOf(this) > -1 && ManualSelectedPlugs == null)
			{
				ManualSelectedPlugs = manualPointedPlugs;
			}
			else
			{
				CablePlug[] manualSelectedPlugs = ManualSelectedPlugs;
				if (manualSelectedPlugs != null && manualSelectedPlugs.IndexOf(this) > -1)
				{
					if ((bool)ManualMatchingPlug)
					{
						CablePlug item = MatchPlugs(ManualSelectedPlugs, new CablePlug[1] { ManualMatchingPlug }).Item1;
						if (ManualMatchingPlug != item.connectedPlug)
						{
							NetworkPlayer.ConnectPlug(item, ManualMatchingPlug);
						}
						ManualSelectedPlugs = null;
						ManualMatchingPlug = null;
					}
					else
					{
						CablePlug[] array2 = currentPointedPlugs;
						if (array2 != null && array2.IndexOf(this) > -1)
						{
							CablePlug[] manualSelectedPlugs2 = ManualSelectedPlugs;
							foreach (CablePlug cablePlug in manualSelectedPlugs2)
							{
								if ((bool)cablePlug.connectedPlug)
								{
									NetworkPlayer.ConnectPlug(cablePlug, null, false);
								}
							}
							ManualSelectedPlugs = null;
						}
						else
						{
							ManualSelectedPlugs = null;
						}
					}
				}
			}
		}
		if (ManualMatchingPlug != null)
		{
			CablePlug[] manualSelectedPlugs3 = ManualSelectedPlugs;
			if (manualSelectedPlugs3 != null && manualSelectedPlugs3.IndexOf(this) > -1 && MatchPlugs(ManualSelectedPlugs, new CablePlug[1] { this }).Item2 == this)
			{
				goto IL_01c2;
			}
		}
		if (isLoadingManual)
		{
			goto IL_01c2;
		}
		if (lineRenderer.enabled)
		{
			lineRenderer.enabled = false;
			lineRenderer.positionCount = 0;
		}
		goto IL_0413;
		IL_0413:
		if (isPlugged)
		{
			hintStates[0] = HintState.Disabled;
			hintStates[1] = (((bool)matchingPlug || handGrabbable.IsHovered) ? HintState.Enabled : HintState.Disabled);
		}
		else
		{
			hintStates[1] = HintState.Disabled;
			hintStates[0] = ((!matchingPlug) ? HintState.Enabled : HintState.Matching);
		}
		CablePlug cablePlug2 = connectedPlug ?? originPlug;
		int num = ((isPlugged && cablePlug2 != null && !cablePlug2.isPlugged) ? 1 : originalLayer);
		if (base.gameObject.layer != num)
		{
			base.gameObject.layer = num;
		}
		for (int j = 0; j < 2; j++)
		{
			if (hintStates[j] == lastHintStates[j])
			{
				continue;
			}
			if (lastHintStates[j] == HintState.Disabled)
			{
				hintPlugs[j].gameObject.SetActive(true);
			}
			else if (hintStates[j] == HintState.Disabled)
			{
				hintPlugs[j].gameObject.SetActive(false);
			}
			if (j == 0)
			{
				if (hintStates[j] == HintState.Enabled)
				{
					SetHintColor(hintPlugs[j], maleColor);
				}
				else if (hintStates[j] == HintState.Matching)
				{
					SetHintColor(hintPlugs[j], maleMatchingColor);
				}
			}
			lastHintStates[j] = hintStates[j];
		}
		return;
		IL_01c2:
		if (!lineRenderer.enabled)
		{
			lineRenderer.positionCount = 32;
			lineRenderer.enabled = true;
			previousHintControlPoints[0] = Vector3.zero;
			if (isLoadingMaterialSet)
			{
				isLoadingMaterialSet = false;
				lineRenderer.material.DisableKeyword("LOADING_MODE");
			}
		}
		if (isLoadingManual && !isLoadingMaterialSet)
		{
			isLoadingMaterialSet = true;
			lineRenderer.material.EnableKeyword("LOADING_MODE");
		}
		CablePlug cablePlug3 = (isLoadingManual ? connectedPlug : ManualMatchingPlug);
		Transform transform = base.transform;
		Transform transform2 = cablePlug3.transform;
		hintControlPoints[0] = transform.position - transform.forward * (connectedPlug ? 0f : 0.05f);
		hintControlPoints[3] = transform2.position - transform2.forward * (cablePlug3.connectedPlug ? 0f : 0.05f);
		hintControlPoints[1] = transform.position + transform.forward * 0.15f;
		hintControlPoints[2] = transform2.position + transform2.forward * 0.15f;
		if (previousHintControlPoints[0] != hintControlPoints[0] || previousHintControlPoints[1] != hintControlPoints[3])
		{
			previousHintControlPoints[0] = hintControlPoints[0];
			previousHintControlPoints[1] = hintControlPoints[3];
			for (int k = 0; k < lineRenderer.positionCount; k++)
			{
				lineRenderer.SetPosition(k, GetPathPoint((float)k / (float)lineRenderer.positionCount));
			}
		}
		goto IL_0413;
	}

	private void SetHintColor(Renderer hint, Color color)
	{
		MaterialPropertyBlock materialPropertyBlock = new MaterialPropertyBlock();
		materialPropertyBlock.SetColor("_Color", color);
		hint.SetPropertyBlock(materialPropertyBlock);
	}

	private void OnTriggerEnter(Collider other)
	{
		if (!isPlugged && other.gameObject.layer == base.gameObject.layer)
		{
			CablePlug component = other.GetComponent<CablePlug>();
			if (component.isPlugged && component.connectedPlug == null && component.socketType == socketType && (socket == component.socket || socket.ownerObject != component.socket.ownerObject) && ((connectedPlug == null && socket.isSystem != component.socket.isSystem) || (connectedPlug != null && socket.isSystem == component.socket.isSystem)) && ((socketType != CableSocket.SocketType.Controller && socketType != CableSocket.SocketType.Peripheral) || CompareNames(systemNames, component.systemNames)))
			{
				matchingPlug = component;
				component.matchingPlug = this;
				VibrationManager.Vibrate(handGrabbable.GrabbedBy.HandType, 0.3f);
			}
		}
	}

	private void OnTriggerExit(Collider other)
	{
		if (other.gameObject.layer == base.gameObject.layer)
		{
			CablePlug component = other.GetComponent<CablePlug>();
			if (matchingPlug == component)
			{
				matchingPlug = null;
				component.matchingPlug = null;
			}
		}
	}

	public void OnGrabbed(object sender, EventArgs e)
	{
		if (!shouldDestroy)
		{
			if (!isPlugged)
			{
				return;
			}
			base.transform.parent = null;
			rigidbody.isKinematic = false;
			isPlugged = false;
			originPlug = socket.CreateNewPlug();
			if (!connectedPlug)
			{
				cable = Cable.CreateCable(base.transform, originPlug.transform);
				originPlug.cable = cable;
				originPlug.originPlug = this;
			}
			else
			{
				NetworkPlayer.ConnectPlug(this, null, false, true);
			}
			NetworkCable.Create(this);
			if (socketType == CableSocket.SocketType.AV)
			{
				GameSystem gameSystem = socket.gameSystem;
				if ((bool)(((object)gameSystem != null) ? gameSystem.Screen : null))
				{
					GameObject screen = socket.gameSystem.Screen;
					ScreenController embeddedScreen = socket.gameSystem.EmbeddedScreen;
					if (screen != (((object)embeddedScreen != null) ? embeddedScreen.gameObject : null))
					{
						socket.gameSystem.Screen = null;
						goto IL_0188;
					}
				}
				CablePlug cablePlug = connectedPlug;
				object obj;
				if ((object)cablePlug == null)
				{
					obj = null;
				}
				else
				{
					GameSystem gameSystem2 = cablePlug.socket.gameSystem;
					obj = (((object)gameSystem2 != null) ? gameSystem2.Screen : null);
				}
				if ((bool)(UnityEngine.Object)obj)
				{
					GameObject screen2 = connectedPlug.socket.gameSystem.Screen;
					ScreenController embeddedScreen2 = connectedPlug.socket.gameSystem.EmbeddedScreen;
					if (screen2 != (((object)embeddedScreen2 != null) ? embeddedScreen2.gameObject : null))
					{
						connectedPlug.socket.gameSystem.Screen = null;
					}
				}
			}
		}
		goto IL_0188;
		IL_0188:
		shouldDestroy = false;
	}

	public void OnReleased(object sender, EventArgs e)
	{
		if ((bool)matchingPlug)
		{
			matchingPlug.socket.InsertPlug(this);
			rigidbody.isKinematic = true;
			isPlugged = true;
			if (!connectedPlug)
			{
				connectedPlug = originPlug;
				connectedPlug.connectedPlug = this;
				connectedPlug.cable = cable;
			}
			if ((bool)originPlug)
			{
				originPlug.originPlug = null;
				originPlug = null;
			}
			DisconnectScreen(connectedPlug);
			DisconnectScreen(this);
			UpdateConnection();
			NetworkPlayer.ConnectPlug(connectedPlug, connectedPlug.connectedPlug, true, true);
		}
		else
		{
			shouldDestroy = true;
		}
	}

	public void ManualConnect(CablePlug otherPlug)
	{
		if (socket.isSystem == otherPlug.socket.isSystem)
		{
			connectedPlug.ManualConnect(otherPlug);
			return;
		}
		otherPlug.ManualDisconnect();
		ManualDisconnect();
		isPlugged = true;
		connectedPlug = otherPlug;
		connectedPlug.isPlugged = true;
		connectedPlug.connectedPlug = this;
		cable = Cable.CreateCable(base.transform, connectedPlug.transform, true);
		connectedPlug.cable = cable;
		SyncSocket(true);
		UpdateConnection();
	}

	public void ManualDisconnect()
	{
		HandGrabbable obj = handGrabbable;
		int num;
		if ((object)obj == null || !obj.IsGrabbed)
		{
			CablePlug cablePlug = connectedPlug;
			num = (((object)cablePlug == null || !cablePlug.handGrabbable.IsGrabbed) ? 1 : 0);
		}
		else
		{
			num = 0;
		}
		bool flag = (byte)num != 0;
		SyncSocket(false);
		if ((bool)connectedPlug)
		{
			DisconnectScreen(connectedPlug);
			if (flag)
			{
				connectedPlug.cable.DeleteCable();
			}
			connectedPlug.isLoadingManual = false;
			connectedPlug.connectedPlug = null;
			connectedPlug = null;
			isLoadingManual = false;
		}
		DisconnectScreen(this);
		if ((bool)cable & flag)
		{
			cable.DeleteCable();
		}
	}

	private void DisconnectScreen(CablePlug plug)
	{
		if (plug.socketType != CableSocket.SocketType.AV)
		{
			return;
		}
		GameSystem gameSystem = plug.socket.gameSystem;
		if (!((((object)gameSystem != null) ? gameSystem.EmbeddedScreen : null) == null))
		{
			return;
		}
		if (plug.socket.isSystem)
		{
			plug.socket.gameSystem.Screen = null;
			return;
		}
		ScreenController screenController = plug.socket.screenController;
		if ((bool)(((object)screenController != null) ? screenController.connectedGameSystem : null))
		{
			plug.socket.screenController.connectedGameSystem.Screen = null;
		}
	}

	private void UpdateConnection()
	{
		if (socketType == CableSocket.SocketType.AV)
		{
			if (socket.ownerObject == connectedPlug.socket.ownerObject)
			{
				ManualDisconnect();
			}
			else if (socket.isSystem && connectedPlug.socket.screenController != null)
			{
				socket.gameSystem.Screen = connectedPlug.socket.screenController.gameObject;
			}
			else if (connectedPlug.socket.isSystem && socket.screenController != null)
			{
				connectedPlug.socket.gameSystem.Screen = socket.screenController.gameObject;
			}
		}
	}

	private void SyncSocket(bool connected)
	{
		if (!NetworkServer.active)
		{
			return;
		}
		if (socket.isSystem)
		{
			socket.gameSystem.SyncSocket(socket, connected);
		}
		if (isPlugged)
		{
			CablePlug cablePlug = connectedPlug;
			if ((object)cablePlug != null && cablePlug.socket.isSystem)
			{
				connectedPlug.socket.gameSystem.SyncSocket(connectedPlug.socket, connected);
			}
		}
	}

	private void OnDestroy()
	{
		if (cable != null)
		{
			cable.DeleteCable();
		}
	}

	[return: TupleElementNames(new string[] { "plug", "otherPlug" })]
	public static ValueTuple<CablePlug, CablePlug> MatchPlugs(CablePlug[] plugs, CablePlug[] otherPlugs)
	{
		if (plugs != null && otherPlugs != null)
		{
			foreach (CablePlug cablePlug in plugs)
			{
				foreach (CablePlug cablePlug2 in otherPlugs)
				{
					if (cablePlug.socketType == cablePlug2.socketType && cablePlug.socket.ownerObject != cablePlug2.socket.ownerObject && (cablePlug.socket.isSystem != cablePlug2.socket.isSystem || cablePlug.HasCable) && ((cablePlug.socketType != CableSocket.SocketType.Controller && cablePlug.socketType != CableSocket.SocketType.Peripheral) || CompareNames(cablePlug.systemNames, cablePlug2.systemNames)))
					{
						return new ValueTuple<CablePlug, CablePlug>(cablePlug, cablePlug2);
					}
				}
			}
		}
		return new ValueTuple<CablePlug, CablePlug>(null, null);
	}

	private static bool CompareNames(List<string> left, List<string> right)
	{
		if (left == null || right == null)
		{
			return false;
		}
		if (left.Contains("*") || right.Contains("*"))
		{
			return true;
		}
		foreach (string item in left)
		{
			if (right.Contains(item))
			{
				return true;
			}
		}
		return false;
	}

	public Vector3 GetPathPoint(float t)
	{
		float num = 1f - t;
		float num2 = num * num * num;
		float num3 = 3f * t * num * num;
		float num4 = 3f * t * t * num;
		float num5 = t * t * t;
		return hintControlPoints[0] * num2 + hintControlPoints[1] * num3 + hintControlPoints[2] * num4 + hintControlPoints[3] * num5;
	}
}
