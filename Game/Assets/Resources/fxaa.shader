// Reconstructed from the original D3D11 bytecode in the Unity 2018 build of the game.
Shader "Hidden/Fast Approximate Anti-aliasing"
{
	Properties
	{
		_MainTex ("Texture", 2D) = "white" {}
	}
	SubShader
	{
		Pass
		{
			ZTest Always
			ZWrite Off
			Cull Off
			CGPROGRAM
			#pragma vertex vert
			#pragma fragment frag
			#pragma target 4.0
			#pragma only_renderers d3d11

			float4 _MainTex_ST;
			Texture2D _MainTex; SamplerState sampler_MainTex;
			float4 _MainTex_TexelSize;
			float3 _QualitySettings;

			struct appdata
			{
				float4 POSITION0 : POSITION0;
				float4 TEXCOORD0 : TEXCOORD0;
			};
			struct v2f
			{
				float4 SV_POSITION : SV_POSITION;
				float2 TEXCOORD0 : TEXCOORD0;
			};
			v2f vert(appdata i)
			{
					float4 v0 = i.POSITION0;
					float4 v1 = i.TEXCOORD0;
					float4 o0 = 0;
					float4 o1 = 0;
					float4 r0 = 0, r1 = 0;
					r0.xyzw = v0.yyyy * transpose(unity_ObjectToWorld)[1].xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[0].xyzw * v0.xxxx + r0.xyzw;
					r0.xyzw = transpose(unity_ObjectToWorld)[2].xyzw * v0.zzzz + r0.xyzw;
					r0.xyzw = r0.xyzw + transpose(unity_ObjectToWorld)[3].xyzw;
					r1.xyzw = r0.yyyy * transpose(unity_MatrixVP)[1].xyzw;
					r1.xyzw = transpose(unity_MatrixVP)[0].xyzw * r0.xxxx + r1.xyzw;
					r1.xyzw = transpose(unity_MatrixVP)[2].xyzw * r0.zzzz + r1.xyzw;
					o0.xyzw = transpose(unity_MatrixVP)[3].xyzw * r0.wwww + r1.xyzw;
					o1.xy = v1.xy * _MainTex_ST.xy + _MainTex_ST.zw;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xy;
					return o;
			}

			void frag(v2f i, out float4 o0 : SV_Target0)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xy = i.TEXCOORD0;
					o0 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0, r7 = 0, r8 = 0;
					r0.xyzw = _MainTex.Sample(sampler_MainTex, v1.xy).xyzw;
					r1.xyzw = _MainTex_TexelSize.xyxy * float4(0, 1.0, 1.0, 0) + v1.xyxy;
					r2.xyzw = _MainTex.Sample(sampler_MainTex, r1.xy).xyzw;
					r1.xyzw = _MainTex.Sample(sampler_MainTex, r1.zw).xyzw;
					r3.xyzw = _MainTex_TexelSize.xyxy * float4(0, -1.0, -1.0, 0) + v1.xyxy;
					r4.xyzw = _MainTex.Sample(sampler_MainTex, r3.xy).xyzw;
					r3.xyzw = _MainTex.Sample(sampler_MainTex, r3.zw).xyzw;
					r1.x = max(r0.y, r2.y);
					r1.z = min(r0.y, r2.y);
					r1.x = max(r1.x, r1.y);
					r1.z = min(r1.z, r1.y);
					r1.w = max(r3.y, r4.y);
					r2.x = min(r3.y, r4.y);
					r1.x = max(r1.x, r1.w);
					r1.z = min(r1.z, r2.x);
					r1.w = r1.x * _QualitySettings.y;
					r1.x = -r1.z + r1.x;
					r1.z = max(r1.w, _QualitySettings.z);
					r1.z = asfloat((uint)((r1.x) >= (r1.z)) * 0xffffffffu);
					if (asuint(r1.z) != 0u)
					{
						r1.zw = v1.xy + -_MainTex_TexelSize.xy;
						r5.xyzw = _MainTex.Sample(sampler_MainTex, r1.zw).xyzw;
						r1.zw = v1.xy + _MainTex_TexelSize.xy;
						r6.xyzw = _MainTex.Sample(sampler_MainTex, r1.zw).xyzw;
						r7.xyzw = _MainTex_TexelSize.xyxy * float4(1.0, -1.0, -1.0, 1.0) + v1.xyxy;
						r8.xyzw = _MainTex.Sample(sampler_MainTex, r7.xy).xyzw;
						r7.xyzw = _MainTex.Sample(sampler_MainTex, r7.zw).xyzw;
						r1.z = r2.y + r4.y;
						r1.w = r1.y + r3.y;
						r1.x = 1.0 / r1.x;
						r2.x = r1.w + r1.z;
						r1.z = r0.y * -2.0 + r1.z;
						r1.w = r0.y * -2.0 + r1.w;
						r2.z = r6.y + r8.y;
						r2.w = r5.y + r8.y;
						r3.x = r1.y * -2.0 + r2.z;
						r2.w = r4.y * -2.0 + r2.w;
						r3.z = r5.y + r7.y;
						r3.w = r6.y + r7.y;
						r1.z = abs(r1.z) * 2.0 + abs(r3.x);
						r1.w = abs(r1.w) * 2.0 + abs(r2.w);
						r2.w = r3.y * -2.0 + r3.z;
						r3.x = r2.y * -2.0 + r3.w;
						r1.z = r1.z + abs(r2.w);
						r1.w = r1.w + abs(r3.x);
						r2.z = r2.z + r3.z;
						r1.z = asfloat((uint)((r1.z) >= (r1.w)) * 0xffffffffu);
						r1.w = r2.x * 2.0 + r2.z;
						r2.x = (asuint(r1.z) != 0u) ? r4.y : r3.y;
						r1.y = (asuint(r1.z) != 0u) ? r2.y : r1.y;
						r2.y = (asuint(r1.z) != 0u) ? _MainTex_TexelSize.y : _MainTex_TexelSize.x;
						r1.w = r1.w * 0.083333336 + -r0.y;
						r2.z = -r0.y + r2.x;
						r2.w = -r0.y + r1.y;
						r2.x = r0.y + r2.x;
						r1.y = r0.y + r1.y;
						r3.x = asfloat((uint)((abs(r2.z)) >= (abs(r2.w))) * 0xffffffffu);
						r2.z = max(abs(r2.w), abs(r2.z));
						r2.y = (asuint(r3.x) != 0u) ? -r2.y : r2.y;
						r1.x = saturate(r1.x * abs(r1.w));
						r1.w = asfloat(asuint(r1.z) & asuint(_MainTex_TexelSize.x));
						r2.w = (asuint(r1.z) != 0u) ? 0 : _MainTex_TexelSize.y;
						r3.yz = r2.yy * (float2)0.5 + v1.xy;
						r3.y = (asuint(r1.z) != 0u) ? v1.x : r3.y;
						r3.z = (asuint(r1.z) != 0u) ? r3.z : v1.y;
						r4.x = -r1.w + r3.y;
						r4.y = -r2.w + r3.z;
						r5.x = r1.w + r3.y;
						r5.y = r2.w + r3.z;
						r3.y = r1.x * -2.0 + 3.0;
						r6.xyzw = _MainTex.Sample(sampler_MainTex, r4.xy).xyzw;
						r1.x = r1.x * r1.x;
						r7.xyzw = _MainTex.Sample(sampler_MainTex, r5.xy).xyzw;
						r1.y = (asuint(r3.x) != 0u) ? r2.x : r1.y;
						r2.x = r2.z * 0.25;
						r2.z = -r1.y * 0.5 + r0.y;
						r1.x = r1.x * r3.y;
						r2.z = asfloat((uint)((r2.z) < (0)) * 0xffffffffu);
						r3.y = -r1.y * 0.5 + r6.y;
						r3.x = -r1.y * 0.5 + r7.y;
						r4.zw = asfloat((uint2)((abs(r3.yx)) >= (r2.xx)) * 0xffffffffu);
						r5.z = -r1.w + r4.x;
						r5.z = (asuint(r4.z) != 0u) ? r4.x : r5.z;
						r4.x = -r2.w + r4.y;
						r5.w = (asuint(r4.z) != 0u) ? r4.y : r4.x;
						r4.xy = asfloat(~asuint(r4.zw));
						r4.x = asfloat(asuint(r4.y) | asuint(r4.x));
						r4.y = r1.w + r5.x;
						r6.x = (asuint(r4.w) != 0u) ? r5.x : r4.y;
						r4.y = r2.w + r5.y;
						r6.y = (asuint(r4.w) != 0u) ? r5.y : r4.y;
						if (asuint(r4.x) != 0u)
						{
							if (asuint(r4.z) == 0u)
							{
								r7.xyzw = _MainTex.Sample(sampler_MainTex, r5.zw).yxzw;
							}
							else
							{
								r7.x = r3.y;
							}
							if (asuint(r4.w) == 0u)
							{
								r3.xyzw = _MainTex.Sample(sampler_MainTex, r6.xy).yxzw;
							}
							r4.x = -r1.y * 0.5 + r7.x;
							r3.y = (asuint(r4.z) != 0u) ? r7.x : r4.x;
							r4.x = -r1.y * 0.5 + r3.x;
							r3.x = (asuint(r4.w) != 0u) ? r3.x : r4.x;
							r4.xy = asfloat((uint2)((abs(r3.yx)) >= (r2.xx)) * 0xffffffffu);
							r4.z = -r1.w + r5.z;
							r5.z = (asuint(r4.x) != 0u) ? r5.z : r4.z;
							r4.z = -r2.w + r5.w;
							r5.w = (asuint(r4.x) != 0u) ? r5.w : r4.z;
							r4.zw = asfloat(~asuint(r4.xy));
							r4.z = asfloat(asuint(r4.w) | asuint(r4.z));
							r4.w = r1.w + r6.x;
							r6.x = (asuint(r4.y) != 0u) ? r6.x : r4.w;
							r4.w = r2.w + r6.y;
							r6.y = (asuint(r4.y) != 0u) ? r6.y : r4.w;
							if (asuint(r4.z) != 0u)
							{
								if (asuint(r4.x) == 0u)
								{
									r7.xyzw = _MainTex.Sample(sampler_MainTex, r5.zw).yxzw;
								}
								else
								{
									r7.x = r3.y;
								}
								if (asuint(r4.y) == 0u)
								{
									r3.xyzw = _MainTex.Sample(sampler_MainTex, r6.xy).yxzw;
								}
								r4.z = -r1.y * 0.5 + r7.x;
								r3.y = (asuint(r4.x) != 0u) ? r7.x : r4.z;
								r4.x = -r1.y * 0.5 + r3.x;
								r3.x = (asuint(r4.y) != 0u) ? r3.x : r4.x;
								r4.xy = asfloat((uint2)((abs(r3.yx)) >= (r2.xx)) * 0xffffffffu);
								r4.z = -r1.w + r5.z;
								r5.z = (asuint(r4.x) != 0u) ? r5.z : r4.z;
								r4.z = -r2.w + r5.w;
								r5.w = (asuint(r4.x) != 0u) ? r5.w : r4.z;
								r4.zw = asfloat(~asuint(r4.xy));
								r4.z = asfloat(asuint(r4.w) | asuint(r4.z));
								r4.w = r1.w + r6.x;
								r6.x = (asuint(r4.y) != 0u) ? r6.x : r4.w;
								r4.w = r2.w + r6.y;
								r6.y = (asuint(r4.y) != 0u) ? r6.y : r4.w;
								if (asuint(r4.z) != 0u)
								{
									if (asuint(r4.x) == 0u)
									{
										r7.xyzw = _MainTex.Sample(sampler_MainTex, r5.zw).yxzw;
									}
									else
									{
										r7.x = r3.y;
									}
									if (asuint(r4.y) == 0u)
									{
										r3.xyzw = _MainTex.Sample(sampler_MainTex, r6.xy).yxzw;
									}
									r4.z = -r1.y * 0.5 + r7.x;
									r3.y = (asuint(r4.x) != 0u) ? r7.x : r4.z;
									r4.x = -r1.y * 0.5 + r3.x;
									r3.x = (asuint(r4.y) != 0u) ? r3.x : r4.x;
									r4.xy = asfloat((uint2)((abs(r3.yx)) >= (r2.xx)) * 0xffffffffu);
									r4.z = -r1.w + r5.z;
									r5.z = (asuint(r4.x) != 0u) ? r5.z : r4.z;
									r4.z = -r2.w + r5.w;
									r5.w = (asuint(r4.x) != 0u) ? r5.w : r4.z;
									r4.zw = asfloat(~asuint(r4.xy));
									r4.z = asfloat(asuint(r4.w) | asuint(r4.z));
									r4.w = r1.w + r6.x;
									r6.x = (asuint(r4.y) != 0u) ? r6.x : r4.w;
									r4.w = r2.w + r6.y;
									r6.y = (asuint(r4.y) != 0u) ? r6.y : r4.w;
									if (asuint(r4.z) != 0u)
									{
										if (asuint(r4.x) == 0u)
										{
											r7.xyzw = _MainTex.Sample(sampler_MainTex, r5.zw).yxzw;
										}
										else
										{
											r7.x = r3.y;
										}
										if (asuint(r4.y) == 0u)
										{
											r3.xyzw = _MainTex.Sample(sampler_MainTex, r6.xy).yxzw;
										}
										r4.z = -r1.y * 0.5 + r7.x;
										r3.y = (asuint(r4.x) != 0u) ? r7.x : r4.z;
										r4.x = -r1.y * 0.5 + r3.x;
										r3.x = (asuint(r4.y) != 0u) ? r3.x : r4.x;
										r4.xy = asfloat((uint2)((abs(r3.yx)) >= (r2.xx)) * 0xffffffffu);
										r4.z = -r1.w * 1.5 + r5.z;
										r5.z = (asuint(r4.x) != 0u) ? r5.z : r4.z;
										r4.z = -r2.w * 1.5 + r5.w;
										r5.w = (asuint(r4.x) != 0u) ? r5.w : r4.z;
										r4.zw = asfloat(~asuint(r4.xy));
										r4.z = asfloat(asuint(r4.w) | asuint(r4.z));
										r4.w = r1.w * 1.5 + r6.x;
										r6.x = (asuint(r4.y) != 0u) ? r6.x : r4.w;
										r4.w = r2.w * 1.5 + r6.y;
										r6.y = (asuint(r4.y) != 0u) ? r6.y : r4.w;
										if (asuint(r4.z) != 0u)
										{
											if (asuint(r4.x) == 0u)
											{
												r7.xyzw = _MainTex.Sample(sampler_MainTex, r5.zw).yxzw;
											}
											else
											{
												r7.x = r3.y;
											}
											if (asuint(r4.y) == 0u)
											{
												r3.xyzw = _MainTex.Sample(sampler_MainTex, r6.xy).yxzw;
											}
											r4.z = -r1.y * 0.5 + r7.x;
											r3.y = (asuint(r4.x) != 0u) ? r7.x : r4.z;
											r4.x = -r1.y * 0.5 + r3.x;
											r3.x = (asuint(r4.y) != 0u) ? r3.x : r4.x;
											r4.xy = asfloat((uint2)((abs(r3.yx)) >= (r2.xx)) * 0xffffffffu);
											r4.z = -r1.w * 2.0 + r5.z;
											r5.z = (asuint(r4.x) != 0u) ? r5.z : r4.z;
											r4.z = -r2.w * 2.0 + r5.w;
											r5.w = (asuint(r4.x) != 0u) ? r5.w : r4.z;
											r4.zw = asfloat(~asuint(r4.xy));
											r4.z = asfloat(asuint(r4.w) | asuint(r4.z));
											r4.w = r1.w * 2.0 + r6.x;
											r6.x = (asuint(r4.y) != 0u) ? r6.x : r4.w;
											r4.w = r2.w * 2.0 + r6.y;
											r6.y = (asuint(r4.y) != 0u) ? r6.y : r4.w;
											if (asuint(r4.z) != 0u)
											{
												if (asuint(r4.x) == 0u)
												{
													r7.xyzw = _MainTex.Sample(sampler_MainTex, r5.zw).yxzw;
												}
												else
												{
													r7.x = r3.y;
												}
												if (asuint(r4.y) == 0u)
												{
													r3.xyzw = _MainTex.Sample(sampler_MainTex, r6.xy).yxzw;
												}
												r4.z = -r1.y * 0.5 + r7.x;
												r3.y = (asuint(r4.x) != 0u) ? r7.x : r4.z;
												r4.x = -r1.y * 0.5 + r3.x;
												r3.x = (asuint(r4.y) != 0u) ? r3.x : r4.x;
												r4.xy = asfloat((uint2)((abs(r3.yx)) >= (r2.xx)) * 0xffffffffu);
												r4.z = -r1.w * 2.0 + r5.z;
												r5.z = (asuint(r4.x) != 0u) ? r5.z : r4.z;
												r4.z = -r2.w * 2.0 + r5.w;
												r5.w = (asuint(r4.x) != 0u) ? r5.w : r4.z;
												r4.zw = asfloat(~asuint(r4.xy));
												r4.z = asfloat(asuint(r4.w) | asuint(r4.z));
												r4.w = r1.w * 2.0 + r6.x;
												r6.x = (asuint(r4.y) != 0u) ? r6.x : r4.w;
												r4.w = r2.w * 2.0 + r6.y;
												r6.y = (asuint(r4.y) != 0u) ? r6.y : r4.w;
												if (asuint(r4.z) != 0u)
												{
													if (asuint(r4.x) == 0u)
													{
														r7.xyzw = _MainTex.Sample(sampler_MainTex, r5.zw).yxzw;
													}
													else
													{
														r7.x = r3.y;
													}
													if (asuint(r4.y) == 0u)
													{
														r3.xyzw = _MainTex.Sample(sampler_MainTex, r6.xy).yxzw;
													}
													r4.z = -r1.y * 0.5 + r7.x;
													r3.y = (asuint(r4.x) != 0u) ? r7.x : r4.z;
													r4.x = -r1.y * 0.5 + r3.x;
													r3.x = (asuint(r4.y) != 0u) ? r3.x : r4.x;
													r4.xy = asfloat((uint2)((abs(r3.yx)) >= (r2.xx)) * 0xffffffffu);
													r4.z = -r1.w * 2.0 + r5.z;
													r5.z = (asuint(r4.x) != 0u) ? r5.z : r4.z;
													r4.z = -r2.w * 2.0 + r5.w;
													r5.w = (asuint(r4.x) != 0u) ? r5.w : r4.z;
													r4.zw = asfloat(~asuint(r4.xy));
													r4.z = asfloat(asuint(r4.w) | asuint(r4.z));
													r4.w = r1.w * 2.0 + r6.x;
													r6.x = (asuint(r4.y) != 0u) ? r6.x : r4.w;
													r4.w = r2.w * 2.0 + r6.y;
													r6.y = (asuint(r4.y) != 0u) ? r6.y : r4.w;
													if (asuint(r4.z) != 0u)
													{
														if (asuint(r4.x) == 0u)
														{
															r7.xyzw = _MainTex.Sample(sampler_MainTex, r5.zw).yxzw;
														}
														else
														{
															r7.x = r3.y;
														}
														if (asuint(r4.y) == 0u)
														{
															r3.xyzw = _MainTex.Sample(sampler_MainTex, r6.xy).yxzw;
														}
														r4.z = -r1.y * 0.5 + r7.x;
														r3.y = (asuint(r4.x) != 0u) ? r7.x : r4.z;
														r4.x = -r1.y * 0.5 + r3.x;
														r3.x = (asuint(r4.y) != 0u) ? r3.x : r4.x;
														r4.xy = asfloat((uint2)((abs(r3.yx)) >= (r2.xx)) * 0xffffffffu);
														r4.z = -r1.w * 2.0 + r5.z;
														r5.z = (asuint(r4.x) != 0u) ? r5.z : r4.z;
														r4.z = -r2.w * 2.0 + r5.w;
														r5.w = (asuint(r4.x) != 0u) ? r5.w : r4.z;
														r4.zw = asfloat(~asuint(r4.xy));
														r4.z = asfloat(asuint(r4.w) | asuint(r4.z));
														r4.w = r1.w * 2.0 + r6.x;
														r6.x = (asuint(r4.y) != 0u) ? r6.x : r4.w;
														r4.w = r2.w * 2.0 + r6.y;
														r6.y = (asuint(r4.y) != 0u) ? r6.y : r4.w;
														if (asuint(r4.z) != 0u)
														{
															if (asuint(r4.x) == 0u)
															{
																r7.xyzw = _MainTex.Sample(sampler_MainTex, r5.zw).yxzw;
															}
															else
															{
																r7.x = r3.y;
															}
															if (asuint(r4.y) == 0u)
															{
																r3.xyzw = _MainTex.Sample(sampler_MainTex, r6.xy).yxzw;
															}
															r4.z = -r1.y * 0.5 + r7.x;
															r3.y = (asuint(r4.x) != 0u) ? r7.x : r4.z;
															r4.x = -r1.y * 0.5 + r3.x;
															r3.x = (asuint(r4.y) != 0u) ? r3.x : r4.x;
															r4.xy = asfloat((uint2)((abs(r3.yx)) >= (r2.xx)) * 0xffffffffu);
															r4.z = -r1.w * 4.0 + r5.z;
															r5.z = (asuint(r4.x) != 0u) ? r5.z : r4.z;
															r4.z = -r2.w * 4.0 + r5.w;
															r5.w = (asuint(r4.x) != 0u) ? r5.w : r4.z;
															r4.zw = asfloat(~asuint(r4.xy));
															r4.z = asfloat(asuint(r4.w) | asuint(r4.z));
															r4.w = r1.w * 4.0 + r6.x;
															r6.x = (asuint(r4.y) != 0u) ? r6.x : r4.w;
															r4.w = r2.w * 4.0 + r6.y;
															r6.y = (asuint(r4.y) != 0u) ? r6.y : r4.w;
															if (asuint(r4.z) != 0u)
															{
																if (asuint(r4.x) == 0u)
																{
																	r7.xyzw = _MainTex.Sample(sampler_MainTex, r5.zw).yxzw;
																}
																else
																{
																	r7.x = r3.y;
																}
																if (asuint(r4.y) == 0u)
																{
																	r3.xyzw = _MainTex.Sample(sampler_MainTex, r6.xy).yxzw;
																}
																r3.z = -r1.y * 0.5 + r7.x;
																r3.y = (asuint(r4.x) != 0u) ? r7.x : r3.z;
																r1.y = -r1.y * 0.5 + r3.x;
																r3.x = (asuint(r4.y) != 0u) ? r3.x : r1.y;
																r3.zw = asfloat((uint2)((abs(r3.yx)) >= (r2.xx)) * 0xffffffffu);
																r1.y = -r1.w * 8.0 + r5.z;
																r5.z = (asuint(r3.z) != 0u) ? r5.z : r1.y;
																r1.y = -r2.w * 8.0 + r5.w;
																r5.w = (asuint(r3.z) != 0u) ? r5.w : r1.y;
																r1.y = r1.w * 8.0 + r6.x;
																r6.x = (asuint(r3.w) != 0u) ? r6.x : r1.y;
																r1.y = r2.w * 8.0 + r6.y;
																r6.y = (asuint(r3.w) != 0u) ? r6.y : r1.y;
															}
														}
													}
												}
											}
										}
									}
								}
							}
						}
						r1.y = -r5.z + v1.x;
						r1.w = r6.x + -v1.x;
						r2.x = -r5.w + v1.y;
						r1.y = (asuint(r1.z) != 0u) ? r1.y : r2.x;
						r2.x = r6.y + -v1.y;
						r1.w = (asuint(r1.z) != 0u) ? r1.w : r2.x;
						r2.xw = asfloat((uint2)((r3.yx) < ((float2)0)) * 0xffffffffu);
						r3.x = r1.y + r1.w;
						r2.xz = asfloat((uint2)((asint(r2.zz)) != (asint(r2.xw))) * 0xffffffffu);
						r2.w = 1.0 / r3.x;
						r3.x = asfloat((uint)((r1.y) < (r1.w)) * 0xffffffffu);
						r1.y = min(r1.w, r1.y);
						r1.w = (asuint(r3.x) != 0u) ? r2.x : r2.z;
						r1.x = r1.x * r1.x;
						r1.y = r1.y * -r2.w + 0.5;
						r1.x = r1.x * _QualitySettings.x;
						r1.y = asfloat(asuint(r1.y) & asuint(r1.w));
						r1.x = max(r1.x, r1.y);
						r1.xy = r1.xx * r2.yy + v1.xy;
						r2.x = (asuint(r1.z) != 0u) ? v1.x : r1.x;
						r2.y = (asuint(r1.z) != 0u) ? r1.y : v1.y;
						r1.xyzw = _MainTex.Sample(sampler_MainTex, r2.xy).xyzw;
						o0.xyz = r1.xyz;
						o0.w = r0.y;
					}
					else
					{
						o0.xyzw = r0.xyzw;
					}
			}
			ENDCG
		}
	}
}
