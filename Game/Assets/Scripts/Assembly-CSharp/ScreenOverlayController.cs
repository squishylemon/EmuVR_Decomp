using System;
using UnityEngine;

public class ScreenOverlayController : MonoBehaviour
{
	[NonSerialized]
	public RenderTexture renderTexture;

	[NonSerialized]
	public float volume = 1f;

	private Material material;

	private float lastVolumeTime = -1f;

	public void Init(Material material)
	{
		this.material = material;
		renderTexture = RenderTexture.GetTemporary(512, 512, 0, RenderTextureFormat.ARGB32);
		material.SetTexture("_OverlayMap", renderTexture);
	}

	private void Update()
	{
		if (lastVolumeTime > -1f && Time.realtimeSinceStartup - lastVolumeTime > 2f)
		{
			lastVolumeTime = -1f;
			material.DisableKeyword("OVERLAY_MODE");
		}
	}

	public void SetVolume(float volume)
	{
		this.volume = volume;
		ScreenOverlayRenderer.Render(this);
		material.EnableKeyword("OVERLAY_MODE");
		lastVolumeTime = Time.realtimeSinceStartup;
	}
}
