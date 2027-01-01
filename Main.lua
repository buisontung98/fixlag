if getgenv().Key~="bố tùng đẹp trai" then return end
local p,L,W=game.Players.LocalPlayer,game.Lighting,workspace
local function fix(o)
	if o:IsA("MeshPart")then o.TextureID=""end
	if o:IsA("BasePart")then o.Material,o.Reflectance,o.CastShadow=Enum.Material.SmoothPlastic,0,false
	elseif o:IsA("Decal")or o:IsA("Texture")then o.Transparency=1
	elseif o:IsA("ParticleEmitter")or o:IsA("Trail")or o:IsA("Beam")or o:IsA("Fire")or o:IsA("Smoke")or o:IsA("Sparkles")or o:IsA("Light")then o.Enabled=false end
end
local function mo(o)
	if o:IsA("GuiObject")then o.BackgroundTransparency=math.max(o.BackgroundTransparency,.5)end
	if o:IsA("TextButton")or o:IsA("TextLabel")then o.TextTransparency=.3 end
	if o:IsA("ImageButton")or o:IsA("ImageLabel")then o.ImageTransparency=.5 end
	if o:IsA("UIStroke")then o.Transparency=.5 end
end
for _,v in pairs(W:GetDescendants())do fix(v)end W.DescendantAdded:Connect(fix)
for _,v in pairs(p.PlayerGui:GetDescendants())do mo(v)end p.PlayerGui.DescendantAdded:Connect(function(o)task.wait()mo(o)end)
settings().Rendering.QualityLevel=Enum.QualityLevel.Level01
settings().Rendering.MeshPartDetailLevel=Enum.MeshPartDetailLevel.Level04
task.spawn(function()while task.wait(2)do
	for _,v in pairs(L:GetChildren())do if v:IsA("PostEffect")or v:IsA("Sky")or v:IsA("Atmosphere")or v:IsA("Clouds")then v:Destroy()end end
	L.FogStart,L.FogEnd,L.GlobalShadows,L.Brightness,L.ExposureCompensation,L.ClockTime=1e5,1e6,false,1,-.7,12
	L.Ambient=Color3.fromRGB(120,120,120)L.OutdoorAmbient=L.Ambient L.EnvironmentDiffuseScale,L.EnvironmentSpecularScale=0,0
	local t=W:FindFirstChildOfClass("Terrain")if t then t.WaterWaveSize,t.WaterWaveSpeed,t.WaterReflectance,t.WaterTransparency,t.Decoration=0,0,0,0,false end
end end)
