using System.Collections.Generic;
using System.IO;
using UnityEngine;

public class ThumbnailCamera : MonoBehaviour
{
	private static ThumbnailCamera Instance;

	public Camera camera;

	public List<GameObject> objectsToShow = new List<GameObject>();

	public List<Renderer> renderersToHide = new List<Renderer>();

	private void Awake()
	{
		if ((bool)camera)
		{
			Instance = this;
			return;
		}
		Instance.objectsToShow.AddRange(objectsToShow);
		Instance.renderersToHide.AddRange(renderersToHide);
	}

	private void TakeScreenshot()
	{
		Vector3 position = MainMenu.Instance.container.transform.position;
		MainMenu.Instance.container.transform.position = new Vector3(0f, -1000f, 0f);
		ShadowProjection shadowProjection = QualitySettings.shadowProjection;
		float shadowDistance = QualitySettings.shadowDistance;
		int shadowCascades = QualitySettings.shadowCascades;
		QualitySettings.shadowProjection = ShadowProjection.CloseFit;
		QualitySettings.shadowDistance = 2000f;
		QualitySettings.shadowCascades = 0;
		foreach (GameObject item in objectsToShow)
		{
			if ((bool)item)
			{
				item.SetActive(true);
			}
		}
		foreach (Renderer item2 in renderersToHide)
		{
			if ((bool)item2)
			{
				item2.enabled = false;
			}
		}
		if (!NetworkManager.IsSinglePlayer)
		{
			NetworkPlayer.Instance.ShowHead(true);
		}
		List<GameObject> list = new List<GameObject>();
		List<LineRenderer> list2 = new List<LineRenderer>();
		if (PlayerVRSetup.VREnabled)
		{
			for (int i = 0; i < 2; i++)
			{
				if (NetworkManager.IsSinglePlayer)
				{
					HandGrabber obj = HandGrabber.HandGrabbers[i];
					if ((object)obj != null)
					{
						GameObject meshContainer = obj.MeshContainer;
						if ((((object)meshContainer != null) ? new bool?(meshContainer.activeSelf) : ((bool?)null)) == true)
						{
							list.Add(HandGrabber.HandGrabbers[i].MeshContainer);
							HandGrabber.HandGrabbers[i].MeshContainer.SetActive(false);
						}
					}
				}
				HandPointer obj2 = HandPointer.handPointers[i];
				if ((object)obj2 != null && obj2.lineRenderer.enabled)
				{
					list2.Add(HandPointer.handPointers[i].lineRenderer);
					HandPointer.handPointers[i].lineRenderer.enabled = false;
				}
				HandPointer obj3 = HandPointer.handPointers[i];
				if ((object)obj3 != null && obj3.lineRendererUI.enabled)
				{
					list2.Add(HandPointer.handPointers[i].lineRendererUI);
					HandPointer.handPointers[i].lineRendererUI.enabled = false;
				}
			}
		}
		camera.Render();
		MainMenu.Instance.container.transform.position = position;
		foreach (GameObject item3 in objectsToShow)
		{
			if ((bool)item3)
			{
				item3.SetActive(false);
			}
		}
		foreach (Renderer item4 in renderersToHide)
		{
			if ((bool)item4)
			{
				item4.enabled = true;
			}
		}
		if (!NetworkManager.IsSinglePlayer)
		{
			NetworkPlayer.Instance.ShowHead(false);
		}
		foreach (GameObject item5 in list)
		{
			item5.SetActive(true);
		}
		foreach (LineRenderer item6 in list2)
		{
			item6.enabled = true;
		}
		QualitySettings.shadowProjection = shadowProjection;
		QualitySettings.shadowDistance = shadowDistance;
		QualitySettings.shadowCascades = shadowCascades;
	}

	public static Texture2D SaveThumbnail(string path, bool headless = false)
	{
		if (LevelManager.TempCustomLevel.hashes.Count > 0)
		{
			return Instance.TakeScreenshotPOV(path, headless);
		}
		Instance.TakeScreenshot();
		RenderTexture active = RenderTexture.active;
		RenderTexture targetTexture = Instance.camera.targetTexture;
		RenderTexture renderTexture = (RenderTexture.active = RenderTexture.GetTemporary(targetTexture.width * (headless ? 1 : 2), targetTexture.height * (headless ? 1 : 2)));
		Graphics.Blit(targetTexture, renderTexture);
		Texture2D texture2D = new Texture2D(renderTexture.width, renderTexture.height);
		texture2D.ReadPixels(new Rect(0f, 0f, renderTexture.width, renderTexture.height), 0, 0);
		texture2D.Apply();
		texture2D.wrapMode = TextureWrapMode.Clamp;
		if (!headless)
		{
			File.WriteAllBytes(path, texture2D.EncodeToPNG());
		}
		RenderTexture.active = active;
		return texture2D;
	}

	private Texture2D TakeScreenshotPOV(string path, bool headless = false)
	{
		Vector3 position = MainMenu.Instance.container.transform.position;
		MainMenu.Instance.container.transform.position = new Vector3(0f, -1000f, 0f);
		List<GameObject> list = new List<GameObject>();
		List<LineRenderer> list2 = new List<LineRenderer>();
		if (PlayerVRSetup.VREnabled)
		{
			for (int i = 0; i < 2; i++)
			{
				HandGrabber obj = HandGrabber.HandGrabbers[i];
				if ((object)obj != null)
				{
					GameObject meshContainer = obj.MeshContainer;
					if ((((object)meshContainer != null) ? new bool?(meshContainer.activeSelf) : ((bool?)null)) == true)
					{
						list.Add(HandGrabber.HandGrabbers[i].MeshContainer);
						HandGrabber.HandGrabbers[i].MeshContainer.SetActive(false);
					}
				}
				HandPointer obj2 = HandPointer.handPointers[i];
				if ((object)obj2 != null && obj2.lineRenderer.enabled)
				{
					list2.Add(HandPointer.handPointers[i].lineRenderer);
					HandPointer.handPointers[i].lineRenderer.enabled = false;
				}
				HandPointer obj3 = HandPointer.handPointers[i];
				if ((object)obj3 != null && obj3.lineRendererUI.enabled)
				{
					list2.Add(HandPointer.handPointers[i].lineRendererUI);
					HandPointer.handPointers[i].lineRendererUI.enabled = false;
				}
			}
		}
		RenderTexture temporary = RenderTexture.GetTemporary(768, 512);
		Camera obj4 = new GameObject("thumb_camera").AddComponent<Camera>();
		obj4.fieldOfView = 100f;
		obj4.transform.position = PlayerVRSetup.PlayerCamera.transform.position;
		obj4.transform.rotation = PlayerVRSetup.PlayerCamera.transform.rotation;
		obj4.nearClipPlane = PlayerVRSetup.PlayerCamera.nearClipPlane;
		obj4.targetTexture = temporary;
		obj4.Render();
		Object.Destroy(obj4.gameObject);
		MainMenu.Instance.container.transform.position = position;
		foreach (GameObject item in list)
		{
			item.SetActive(true);
		}
		foreach (LineRenderer item2 in list2)
		{
			item2.enabled = true;
		}
		RenderTexture active = RenderTexture.active;
		RenderTexture.active = temporary;
		Texture2D texture2D = new Texture2D(temporary.width, temporary.height);
		texture2D.ReadPixels(new Rect(0f, 0f, temporary.width, temporary.height), 0, 0);
		texture2D.Apply();
		texture2D.wrapMode = TextureWrapMode.Clamp;
		RenderTexture.active = active;
		RenderTexture.ReleaseTemporary(temporary);
		if (!headless)
		{
			File.WriteAllBytes(path, texture2D.EncodeToPNG());
		}
		return texture2D;
	}
}
