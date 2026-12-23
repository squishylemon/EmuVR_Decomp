// Reconstructed from the original D3D11 bytecode in the Unity 2018 build of the game.
Shader "Hidden/SSAA/FSS"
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
			float _Intensity;

			struct appdata
			{
				float4 POSITION0 : POSITION0;
				float4 TEXCOORD0 : TEXCOORD0;
			};
			struct v2f
			{
				float4 SV_POSITION : SV_POSITION;
				float2 TEXCOORD0 : TEXCOORD0;
				float2 TEXCOORD1 : TEXCOORD1;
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
					o1.zw = v0.xy * _MainTex_ST.xy + _MainTex_ST.zw;
					o1.xy = v1.xy;
					v2f o;
					o.SV_POSITION = o0.xyzw;
					o.TEXCOORD0 = o1.xy;
					o.TEXCOORD1 = o1.zw;
					return o;
			}

			void frag(v2f i, out float4 o0 : SV_Target0)
			{
					float4 v0 = 0;
					float4 v1 = 0;
					v0.xyzw = i.SV_POSITION;
					v1.xy = i.TEXCOORD0;
					v1.zw = i.TEXCOORD1;
					o0 = 0;
					float4 r0 = 0, r1 = 0, r2 = 0, r3 = 0, r4 = 0, r5 = 0, r6 = 0, r7 = 0, r8 = 0, r9 = 0, r10 = 0;
					r0.xy = v1.xy * _MainTex_ST.xy + _MainTex_ST.zw;
					r1.xyzw = _MainTex.Sample(sampler_MainTex, r0.xy).xyzw;
					r2.xyzw = _MainTex.SampleLevel(sampler_MainTex, r0.xy, 0).xyzw;
					r3.xyzw = _MainTex_TexelSize.xyxy * float4(0, 1.0, 1.0, 0) + r0.xyxy;
					r4.xyzw = _MainTex.SampleLevel(sampler_MainTex, r3.xy, 0).xyzw;
					r3.xyzw = _MainTex.SampleLevel(sampler_MainTex, r3.zw, 0).xyzw;
					r5.xyzw = _MainTex_TexelSize.xyxy * float4(0, -1.0, -1.0, 0) + r0.xyxy;
					r6.xyzw = _MainTex.SampleLevel(sampler_MainTex, r5.xy, 0).xyzw;
					r5.xyzw = _MainTex.SampleLevel(sampler_MainTex, r5.zw, 0).xyzw;
					r0.z = max(r2.y, r4.y);
					r0.w = min(r2.y, r4.y);
					r0.z = max(r0.z, r3.y);
					r0.w = min(r0.w, r3.y);
					r3.x = max(r5.y, r6.y);
					r3.z = min(r5.y, r6.y);
					r0.z = max(r0.z, r3.x);
					r0.w = min(r0.w, r3.z);
					r3.x = r0.z * _QualitySettings.y;
					r0.z = -r0.w + r0.z;
					r0.w = max(r3.x, _QualitySettings.z);
					r0.w = asfloat((uint)((r0.z) >= (r0.w)) * 0xffffffffu);
					if (asuint(r0.w) != 0u)
					{
						r3.xz = r0.xy + -_MainTex_TexelSize.xy;
						r7.xyzw = _MainTex.SampleLevel(sampler_MainTex, r3.xz, 0).xyzw;
						r3.xz = r0.xy + _MainTex_TexelSize.xy;
						r8.xyzw = _MainTex.SampleLevel(sampler_MainTex, r3.xz, 0).xyzw;
						r9.xyzw = _MainTex_TexelSize.xyxy * float4(1.0, -1.0, -1.0, 1.0) + r0.xyxy;
						r10.xyzw = _MainTex.SampleLevel(sampler_MainTex, r9.xy, 0).xyzw;
						r9.xyzw = _MainTex.SampleLevel(sampler_MainTex, r9.zw, 0).xyzw;
						r0.w = r4.y + r6.y;
						r3.x = r3.y + r5.y;
						r0.z = 1.0 / r0.z;
						r3.z = r0.w + r3.x;
						r0.w = r2.y * -2.0 + r0.w;
						r3.x = r2.y * -2.0 + r3.x;
						r3.w = r8.y + r10.y;
						r4.x = r7.y + r10.y;
						r4.z = r3.y * -2.0 + r3.w;
						r4.x = r6.y * -2.0 + r4.x;
						r4.w = r7.y + r9.y;
						r5.x = r8.y + r9.y;
						r0.w = abs(r0.w) * 2.0 + abs(r4.z);
						r3.x = abs(r3.x) * 2.0 + abs(r4.x);
						r4.x = r5.y * -2.0 + r4.w;
						r4.z = r4.y * -2.0 + r5.x;
						r0.w = r0.w + abs(r4.x);
						r3.x = r3.x + abs(r4.z);
						r3.w = r3.w + r4.w;
						r0.w = asfloat((uint)((r0.w) >= (r3.x)) * 0xffffffffu);
						r3.x = r3.z * 2.0 + r3.w;
						r3.z = (asuint(r0.w) != 0u) ? r6.y : r5.y;
						r3.y = (asuint(r0.w) != 0u) ? r4.y : r3.y;
						r3.w = (asuint(r0.w) != 0u) ? _MainTex_TexelSize.y : _MainTex_TexelSize.x;
						r3.x = r3.x * 0.083333336 + -r2.y;
						r4.xy = -r2.yy + r3.zy;
						r3.yz = r2.yy + r3.yz;
						r4.z = asfloat((uint)((abs(r4.x)) >= (abs(r4.y))) * 0xffffffffu);
						r4.x = max(abs(r4.y), abs(r4.x));
						r3.w = (asuint(r4.z) != 0u) ? -r3.w : r3.w;
						r0.z = saturate(r0.z * abs(r3.x));
						r3.x = asfloat(asuint(r0.w) & asuint(_MainTex_TexelSize.x));
						r4.y = (asuint(r0.w) != 0u) ? 0 : _MainTex_TexelSize.y;
						r5.xy = r3.ww * (float2)0.5 + r0.xy;
						r4.w = (asuint(r0.w) != 0u) ? r0.x : r5.x;
						r5.x = (asuint(r0.w) != 0u) ? r5.y : r0.y;
						r6.x = -r3.x + r4.w;
						r6.y = -r4.y + r5.x;
						r7.x = r3.x + r4.w;
						r7.y = r4.y + r5.x;
						r4.w = r0.z * -2.0 + 3.0;
						r5.xyzw = _MainTex.SampleLevel(sampler_MainTex, r6.xy, 0).xyzw;
						r0.z = r0.z * r0.z;
						r8.xyzw = _MainTex.SampleLevel(sampler_MainTex, r7.xy, 0).xyzw;
						r3.y = (asuint(r4.z) != 0u) ? r3.z : r3.y;
						r3.z = r4.x * 0.25;
						r4.x = -r3.y * 0.5 + r2.y;
						r0.z = r0.z * r4.w;
						r4.x = asfloat((uint)((r4.x) < (0)) * 0xffffffffu);
						r5.y = -r3.y * 0.5 + r5.y;
						r5.x = -r3.y * 0.5 + r8.y;
						r4.zw = asfloat((uint2)((abs(r5.yx)) >= (r3.zz)) * 0xffffffffu);
						r6.z = -r3.x + r6.x;
						r6.x = (asuint(r4.z) != 0u) ? r6.x : r6.z;
						r6.w = -r4.y + r6.y;
						r6.z = (asuint(r4.z) != 0u) ? r6.y : r6.w;
						r6.yw = asfloat(~asuint(r4.zw));
						r6.y = asfloat(asuint(r6.w) | asuint(r6.y));
						r6.w = r3.x + r7.x;
						r7.x = (asuint(r4.w) != 0u) ? r7.x : r6.w;
						r6.w = r4.y + r7.y;
						r7.z = (asuint(r4.w) != 0u) ? r7.y : r6.w;
						if (asuint(r6.y) != 0u)
						{
							if (asuint(r4.z) == 0u)
							{
								r8.xyzw = _MainTex.SampleLevel(sampler_MainTex, r6.xz, 0).yxzw;
							}
							else
							{
								r8.x = r5.y;
							}
							if (asuint(r4.w) == 0u)
							{
								r5.xyzw = _MainTex.SampleLevel(sampler_MainTex, r7.xz, 0).yxzw;
							}
							r6.y = -r3.y * 0.5 + r8.x;
							r5.y = (asuint(r4.z) != 0u) ? r8.x : r6.y;
							r4.z = -r3.y * 0.5 + r5.x;
							r5.x = (asuint(r4.w) != 0u) ? r5.x : r4.z;
							r4.zw = asfloat((uint2)((abs(r5.yx)) >= (r3.zz)) * 0xffffffffu);
							r6.y = -r3.x + r6.x;
							r6.x = (asuint(r4.z) != 0u) ? r6.x : r6.y;
							r6.y = -r4.y + r6.z;
							r6.z = (asuint(r4.z) != 0u) ? r6.z : r6.y;
							r6.yw = asfloat(~asuint(r4.zw));
							r6.y = asfloat(asuint(r6.w) | asuint(r6.y));
							r6.w = r3.x + r7.x;
							r7.x = (asuint(r4.w) != 0u) ? r7.x : r6.w;
							r6.w = r4.y + r7.z;
							r7.z = (asuint(r4.w) != 0u) ? r7.z : r6.w;
							if (asuint(r6.y) != 0u)
							{
								if (asuint(r4.z) == 0u)
								{
									r8.xyzw = _MainTex.SampleLevel(sampler_MainTex, r6.xz, 0).yxzw;
								}
								else
								{
									r8.x = r5.y;
								}
								if (asuint(r4.w) == 0u)
								{
									r5.xyzw = _MainTex.SampleLevel(sampler_MainTex, r7.xz, 0).yxzw;
								}
								r6.y = -r3.y * 0.5 + r8.x;
								r5.y = (asuint(r4.z) != 0u) ? r8.x : r6.y;
								r4.z = -r3.y * 0.5 + r5.x;
								r5.x = (asuint(r4.w) != 0u) ? r5.x : r4.z;
								r4.zw = asfloat((uint2)((abs(r5.yx)) >= (r3.zz)) * 0xffffffffu);
								r6.y = -r3.x + r6.x;
								r6.x = (asuint(r4.z) != 0u) ? r6.x : r6.y;
								r6.y = -r4.y + r6.z;
								r6.z = (asuint(r4.z) != 0u) ? r6.z : r6.y;
								r6.yw = asfloat(~asuint(r4.zw));
								r6.y = asfloat(asuint(r6.w) | asuint(r6.y));
								r6.w = r3.x + r7.x;
								r7.x = (asuint(r4.w) != 0u) ? r7.x : r6.w;
								r6.w = r4.y + r7.z;
								r7.z = (asuint(r4.w) != 0u) ? r7.z : r6.w;
								if (asuint(r6.y) != 0u)
								{
									if (asuint(r4.z) == 0u)
									{
										r8.xyzw = _MainTex.SampleLevel(sampler_MainTex, r6.xz, 0).yxzw;
									}
									else
									{
										r8.x = r5.y;
									}
									if (asuint(r4.w) == 0u)
									{
										r5.xyzw = _MainTex.SampleLevel(sampler_MainTex, r7.xz, 0).yxzw;
									}
									r6.y = -r3.y * 0.5 + r8.x;
									r5.y = (asuint(r4.z) != 0u) ? r8.x : r6.y;
									r4.z = -r3.y * 0.5 + r5.x;
									r5.x = (asuint(r4.w) != 0u) ? r5.x : r4.z;
									r4.zw = asfloat((uint2)((abs(r5.yx)) >= (r3.zz)) * 0xffffffffu);
									r6.y = -r3.x + r6.x;
									r6.x = (asuint(r4.z) != 0u) ? r6.x : r6.y;
									r6.y = -r4.y + r6.z;
									r6.z = (asuint(r4.z) != 0u) ? r6.z : r6.y;
									r6.yw = asfloat(~asuint(r4.zw));
									r6.y = asfloat(asuint(r6.w) | asuint(r6.y));
									r6.w = r3.x + r7.x;
									r7.x = (asuint(r4.w) != 0u) ? r7.x : r6.w;
									r6.w = r4.y + r7.z;
									r7.z = (asuint(r4.w) != 0u) ? r7.z : r6.w;
									if (asuint(r6.y) != 0u)
									{
										if (asuint(r4.z) == 0u)
										{
											r8.xyzw = _MainTex.SampleLevel(sampler_MainTex, r6.xz, 0).yxzw;
										}
										else
										{
											r8.x = r5.y;
										}
										if (asuint(r4.w) == 0u)
										{
											r5.xyzw = _MainTex.SampleLevel(sampler_MainTex, r7.xz, 0).yxzw;
										}
										r6.y = -r3.y * 0.5 + r8.x;
										r5.y = (asuint(r4.z) != 0u) ? r8.x : r6.y;
										r4.z = -r3.y * 0.5 + r5.x;
										r5.x = (asuint(r4.w) != 0u) ? r5.x : r4.z;
										r4.zw = asfloat((uint2)((abs(r5.yx)) >= (r3.zz)) * 0xffffffffu);
										r6.y = -r3.x * 1.5 + r6.x;
										r6.x = (asuint(r4.z) != 0u) ? r6.x : r6.y;
										r6.y = -r4.y * 1.5 + r6.z;
										r6.z = (asuint(r4.z) != 0u) ? r6.z : r6.y;
										r6.yw = asfloat(~asuint(r4.zw));
										r6.y = asfloat(asuint(r6.w) | asuint(r6.y));
										r6.w = r3.x * 1.5 + r7.x;
										r7.x = (asuint(r4.w) != 0u) ? r7.x : r6.w;
										r6.w = r4.y * 1.5 + r7.z;
										r7.z = (asuint(r4.w) != 0u) ? r7.z : r6.w;
										if (asuint(r6.y) != 0u)
										{
											if (asuint(r4.z) == 0u)
											{
												r8.xyzw = _MainTex.SampleLevel(sampler_MainTex, r6.xz, 0).yxzw;
											}
											else
											{
												r8.x = r5.y;
											}
											if (asuint(r4.w) == 0u)
											{
												r5.xyzw = _MainTex.SampleLevel(sampler_MainTex, r7.xz, 0).yxzw;
											}
											r6.y = -r3.y * 0.5 + r8.x;
											r5.y = (asuint(r4.z) != 0u) ? r8.x : r6.y;
											r4.z = -r3.y * 0.5 + r5.x;
											r5.x = (asuint(r4.w) != 0u) ? r5.x : r4.z;
											r4.zw = asfloat((uint2)((abs(r5.yx)) >= (r3.zz)) * 0xffffffffu);
											r6.y = -r3.x * 2.0 + r6.x;
											r6.x = (asuint(r4.z) != 0u) ? r6.x : r6.y;
											r6.y = -r4.y * 2.0 + r6.z;
											r6.z = (asuint(r4.z) != 0u) ? r6.z : r6.y;
											r6.yw = asfloat(~asuint(r4.zw));
											r6.y = asfloat(asuint(r6.w) | asuint(r6.y));
											r6.w = r3.x * 2.0 + r7.x;
											r7.x = (asuint(r4.w) != 0u) ? r7.x : r6.w;
											r6.w = r4.y * 2.0 + r7.z;
											r7.z = (asuint(r4.w) != 0u) ? r7.z : r6.w;
											if (asuint(r6.y) != 0u)
											{
												if (asuint(r4.z) == 0u)
												{
													r8.xyzw = _MainTex.SampleLevel(sampler_MainTex, r6.xz, 0).yxzw;
												}
												else
												{
													r8.x = r5.y;
												}
												if (asuint(r4.w) == 0u)
												{
													r5.xyzw = _MainTex.SampleLevel(sampler_MainTex, r7.xz, 0).yxzw;
												}
												r6.y = -r3.y * 0.5 + r8.x;
												r5.y = (asuint(r4.z) != 0u) ? r8.x : r6.y;
												r4.z = -r3.y * 0.5 + r5.x;
												r5.x = (asuint(r4.w) != 0u) ? r5.x : r4.z;
												r4.zw = asfloat((uint2)((abs(r5.yx)) >= (r3.zz)) * 0xffffffffu);
												r6.y = -r3.x * 2.0 + r6.x;
												r6.x = (asuint(r4.z) != 0u) ? r6.x : r6.y;
												r6.y = -r4.y * 2.0 + r6.z;
												r6.z = (asuint(r4.z) != 0u) ? r6.z : r6.y;
												r6.yw = asfloat(~asuint(r4.zw));
												r6.y = asfloat(asuint(r6.w) | asuint(r6.y));
												r6.w = r3.x * 2.0 + r7.x;
												r7.x = (asuint(r4.w) != 0u) ? r7.x : r6.w;
												r6.w = r4.y * 2.0 + r7.z;
												r7.z = (asuint(r4.w) != 0u) ? r7.z : r6.w;
												if (asuint(r6.y) != 0u)
												{
													if (asuint(r4.z) == 0u)
													{
														r8.xyzw = _MainTex.SampleLevel(sampler_MainTex, r6.xz, 0).yxzw;
													}
													else
													{
														r8.x = r5.y;
													}
													if (asuint(r4.w) == 0u)
													{
														r5.xyzw = _MainTex.SampleLevel(sampler_MainTex, r7.xz, 0).yxzw;
													}
													r6.y = -r3.y * 0.5 + r8.x;
													r5.y = (asuint(r4.z) != 0u) ? r8.x : r6.y;
													r4.z = -r3.y * 0.5 + r5.x;
													r5.x = (asuint(r4.w) != 0u) ? r5.x : r4.z;
													r4.zw = asfloat((uint2)((abs(r5.yx)) >= (r3.zz)) * 0xffffffffu);
													r6.y = -r3.x * 2.0 + r6.x;
													r6.x = (asuint(r4.z) != 0u) ? r6.x : r6.y;
													r6.y = -r4.y * 2.0 + r6.z;
													r6.z = (asuint(r4.z) != 0u) ? r6.z : r6.y;
													r6.yw = asfloat(~asuint(r4.zw));
													r6.y = asfloat(asuint(r6.w) | asuint(r6.y));
													r6.w = r3.x * 2.0 + r7.x;
													r7.x = (asuint(r4.w) != 0u) ? r7.x : r6.w;
													r6.w = r4.y * 2.0 + r7.z;
													r7.z = (asuint(r4.w) != 0u) ? r7.z : r6.w;
													if (asuint(r6.y) != 0u)
													{
														if (asuint(r4.z) == 0u)
														{
															r8.xyzw = _MainTex.SampleLevel(sampler_MainTex, r6.xz, 0).yxzw;
														}
														else
														{
															r8.x = r5.y;
														}
														if (asuint(r4.w) == 0u)
														{
															r5.xyzw = _MainTex.SampleLevel(sampler_MainTex, r7.xz, 0).yxzw;
														}
														r6.y = -r3.y * 0.5 + r8.x;
														r5.y = (asuint(r4.z) != 0u) ? r8.x : r6.y;
														r4.z = -r3.y * 0.5 + r5.x;
														r5.x = (asuint(r4.w) != 0u) ? r5.x : r4.z;
														r4.zw = asfloat((uint2)((abs(r5.yx)) >= (r3.zz)) * 0xffffffffu);
														r6.y = -r3.x * 2.0 + r6.x;
														r6.x = (asuint(r4.z) != 0u) ? r6.x : r6.y;
														r6.y = -r4.y * 2.0 + r6.z;
														r6.z = (asuint(r4.z) != 0u) ? r6.z : r6.y;
														r6.yw = asfloat(~asuint(r4.zw));
														r6.y = asfloat(asuint(r6.w) | asuint(r6.y));
														r6.w = r3.x * 2.0 + r7.x;
														r7.x = (asuint(r4.w) != 0u) ? r7.x : r6.w;
														r6.w = r4.y * 2.0 + r7.z;
														r7.z = (asuint(r4.w) != 0u) ? r7.z : r6.w;
														if (asuint(r6.y) != 0u)
														{
															if (asuint(r4.z) == 0u)
															{
																r8.xyzw = _MainTex.SampleLevel(sampler_MainTex, r6.xz, 0).yxzw;
															}
															else
															{
																r8.x = r5.y;
															}
															if (asuint(r4.w) == 0u)
															{
																r5.xyzw = _MainTex.SampleLevel(sampler_MainTex, r7.xz, 0).yxzw;
															}
															r6.y = -r3.y * 0.5 + r8.x;
															r5.y = (asuint(r4.z) != 0u) ? r8.x : r6.y;
															r4.z = -r3.y * 0.5 + r5.x;
															r5.x = (asuint(r4.w) != 0u) ? r5.x : r4.z;
															r4.zw = asfloat((uint2)((abs(r5.yx)) >= (r3.zz)) * 0xffffffffu);
															r6.y = -r3.x * 4.0 + r6.x;
															r6.x = (asuint(r4.z) != 0u) ? r6.x : r6.y;
															r6.y = -r4.y * 4.0 + r6.z;
															r6.z = (asuint(r4.z) != 0u) ? r6.z : r6.y;
															r6.yw = asfloat(~asuint(r4.zw));
															r6.y = asfloat(asuint(r6.w) | asuint(r6.y));
															r6.w = r3.x * 4.0 + r7.x;
															r7.x = (asuint(r4.w) != 0u) ? r7.x : r6.w;
															r6.w = r4.y * 4.0 + r7.z;
															r7.z = (asuint(r4.w) != 0u) ? r7.z : r6.w;
															if (asuint(r6.y) != 0u)
															{
																if (asuint(r4.z) == 0u)
																{
																	r8.xyzw = _MainTex.SampleLevel(sampler_MainTex, r6.xz, 0).yxzw;
																}
																else
																{
																	r8.x = r5.y;
																}
																if (asuint(r4.w) == 0u)
																{
																	r5.xyzw = _MainTex.SampleLevel(sampler_MainTex, r7.xz, 0).yxzw;
																}
																r5.z = -r3.y * 0.5 + r8.x;
																r5.y = (asuint(r4.z) != 0u) ? r8.x : r5.z;
																r3.y = -r3.y * 0.5 + r5.x;
																r5.x = (asuint(r4.w) != 0u) ? r5.x : r3.y;
																r3.yz = asfloat((uint2)((abs(r5.yx)) >= (r3.zz)) * 0xffffffffu);
																r4.z = -r3.x * 8.0 + r6.x;
																r6.x = (asuint(r3.y) != 0u) ? r6.x : r4.z;
																r4.z = -r4.y * 8.0 + r6.z;
																r6.z = (asuint(r3.y) != 0u) ? r6.z : r4.z;
																r3.x = r3.x * 8.0 + r7.x;
																r7.x = (asuint(r3.z) != 0u) ? r7.x : r3.x;
																r3.x = r4.y * 8.0 + r7.z;
																r7.z = (asuint(r3.z) != 0u) ? r7.z : r3.x;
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
						r3.xz = r0.xy + -r6.xz;
						r3.x = (asuint(r0.w) != 0u) ? r3.x : r3.z;
						r3.yz = -r0.xy + r7.xz;
						r3.y = (asuint(r0.w) != 0u) ? r3.y : r3.z;
						r4.yz = asfloat((uint2)((r5.yx) < ((float2)0)) * 0xffffffffu);
						r3.z = r3.x + r3.y;
						r4.xy = asfloat((uint2)((asint(r4.xx)) != (asint(r4.yz))) * 0xffffffffu);
						r3.z = 1.0 / r3.z;
						r4.z = asfloat((uint)((r3.x) < (r3.y)) * 0xffffffffu);
						r3.x = min(r3.y, r3.x);
						r3.y = (asuint(r4.z) != 0u) ? r4.x : r4.y;
						r0.z = r0.z * r0.z;
						r3.x = r3.x * -r3.z + 0.5;
						r0.z = r0.z * _QualitySettings.x;
						r3.x = asfloat(asuint(r3.x) & asuint(r3.y));
						r0.z = max(r0.z, r3.x);
						r3.xy = r0.zz * r3.ww + r0.xy;
						r4.x = (asuint(r0.w) != 0u) ? r0.x : r3.x;
						r4.y = (asuint(r0.w) != 0u) ? r3.y : r0.y;
						r2.xyzw = _MainTex.SampleLevel(sampler_MainTex, r4.xy, 0).xyzw;
					}
					r0.xyz = -r1.xyz + r2.xyz;
					o0.xyz = _Intensity.xxx * r0.xyz + r1.xyz;
					o0.w = r1.w;
			}
			ENDCG
		}
	}
}
