local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ReplicatedFirst = game:GetService("ReplicatedFirst")
local TweenService = game:GetService("TweenService")
local Players = game:GetService("Players")
local Debris = game:GetService("Debris")

local LocalPlayer = Players.LocalPlayer
local CurseHandler = require(ReplicatedFirst.ClientModules.CurseHandler)
local SpritesheetHandler = require(ReplicatedFirst.ClientModules.SpritesheetHandler)
local StatusEffectHandler = require(ReplicatedFirst.ClientModules.StatusEffectHandler)
local u44 = require(ReplicatedStorage.Module.EasingFunctions)

local Mobs = _G.BruiserMobs or {}
_G.BruiserMobs = Mobs

local Hooked = setmetatable({}, { __mode = "k" })

local function DisableOriginalAI(Entity, ScriptName)
	local Orig = Entity:FindFirstChild(ScriptName)
	if Orig and (Orig:IsA("LocalScript") or Orig:IsA("Script")) then
		Orig.Enabled = false
	end
end

Mobs.Bell = function(Entity)
	DisableOriginalAI(Entity, "Bell_ClientAI")

	local Config = _G.BruiserConfig or {}
	local Hitstopdur = Config.Hitstopdur or 0.06
	local Parent = Entity

	CurseHandler.IsCurseEnabled("CrayonEnemies")

	local MightyGong = CurseHandler.IsCurseEnabled("MightyGong")
	local BloodyBell = CurseHandler.IsCurseEnabled("BloodyBell")

	local v1 = ReplicatedStorage.Assets.SpritePart:Clone()
	v1.Parent = Parent
	local Head = v1.Head
	local SpriteLabel = Head.SpriteLabel
	local u64 = if not MightyGong then 14 else 20

	local v2 = SpritesheetHandler.GetSpritesheet("Bell.Base")
	local v3 = SpritesheetHandler.GetSpritesheet("Bell.Ring")
	local v4 = SpritesheetHandler.GetSpritesheet("Bell.Flesh.Base")
	local v5 = SpritesheetHandler.GetSpritesheet("Bell.Flesh.Ring")
	local u120 = v2
	local u122 = v3

	local u99 = SpritesheetHandler.New({
		GUIType = "SurfaceGui",
		ParentIsGUI = true,
		AlwaysOnTop = false,
		FacingCamera = true,
		SpeedType = "SecondsPerFrame",
		Spritesheet = u120,
		ImageLabel = SpriteLabel,
		TrackingPart = Parent,
		Size = UDim2.fromScale(u64, u64),
		Speed = if not MightyGong then 0.075 else 0.085,
		Parent = Head,
		RealParent = Parent,
	})

	local u100 = false
	task.delay(5, function()
		if not u100 then
			warn("broken bell alert . barbeque chicken alert")
		end
	end)

	local u109 = Parent:WaitForChild("ClientEvent")
	u100 = true

	local v6 = 1
	local u144 = nil
	local u153 = nil
	Parent.Warp.Idle.Enabled = true

	if BloodyBell then
		u122 = v5
		u99:SetSpritesheet(v4)

		u99.GUI.Brightness = 1.45
		u99.Image.ImageColor3 = Color3.fromRGB(255, 105, 107)

		u144 = ReplicatedStorage.Assets.CurseAssets.BloodyBell.Backdrop:Clone()
		u144.Parent = Parent
		u144.Enabled = true

		u153 = ReplicatedStorage.Assets.CurseAssets.BloodyBell.DropletAttachment:Clone()
		u153.Parent = Parent
		u153.Droplet.Enabled = true
		u153.DropletLocked.Enabled = true

		Parent.Warp.Warp_INWARD.Color = ColorSequence.new(Color3.fromRGB(255, 103, 103), Color3.fromRGB(40, 0, 0))
		Parent.Warp.Warp_OUTWARD.Color = ColorSequence.new(Color3.fromRGB(255, 103, 103), Color3.fromRGB(40, 0, 0))
	end

	if MightyGong then
		v6 = 0.89
		Parent.Warp.IdleMighty.Enabled = true
		Parent.Warp.Idle.Enabled = false
	end

	local u198 = Random.new()
	local IdleTweenInfo = TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
	local SpriteFadeInfo = TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut)
	local u215 = TweenInfo.new(1.9, Enum.EasingStyle.Elastic, Enum.EasingDirection.Out)
	local LightOffInfo = TweenInfo.new(0.85, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
	local LightOnInfo = TweenInfo.new(1, Enum.EasingStyle.Elastic, Enum.EasingDirection.Out)

	local u236 = TweenService:Create(Parent.Idle, IdleTweenInfo, { PlaybackSpeed = 0 })
	local u242 = TweenService:Create(Parent.PointLight, LightOffInfo, { Range = 0 })
	local u251 = TweenService:Create(Parent.Idle, IdleTweenInfo, { PlaybackSpeed = v6 })
	local u258 = TweenService:Create(Parent.PointLight, LightOnInfo, { Range = 12 })
	local u267 = TweenService:Create(u99.Image, SpriteFadeInfo, { ImageTransparency = 0 })

	local function CantHarmPlayer()
		return Parent:GetAttribute("Instrument") or Parent:GetAttribute("InstrumentGracePeriod")
	end

	local function Harmonizer()
		local Part = Instance.new("Part")
		local SoundClone = Parent.Harmonizer:Clone()
		SoundClone.Parent = Part
		SoundClone:Play()
		Debris:AddItem(SoundClone, 6)

		local KaboomClone = Parent.Warp.Kaboom:Clone()
		KaboomClone.Parent = Part
		KaboomClone.CHARGE1.Enabled = true
		KaboomClone.CHARGE2.Enabled = true
		KaboomClone.CHARGE3.Enabled = true
		KaboomClone.CHARGE4.Enabled = true

		Part.Anchored = true
		Part.CanCollide = false
		Part.CanQuery = false
		Part.CanTouch = false
		Part.Size = Vector3.new(85, 85, 85)
		Part.Transparency = 1
		Part.Shape = Enum.PartType.Ball
		Part.Material = Enum.Material.ForceField
		Part.Color = Color3.new(1, 1, 1)
		Part.Parent = Parent
		Part.CFrame = Parent.CFrame
		Part.CastShadow = false

		TweenService:Create(
			Part,
			TweenInfo.new(1.5, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut),
			{ Transparency = -2, Color = Color3.fromRGB(115, 115, 115) }
		):Play()

		Debris:AddItem(Part, 6)
		Debris:AddItem(KaboomClone, 6)
		task.wait(1.25)

		TweenService:Create(
			Part,
			TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut),
			{ Size = Vector3.new(0, 0, 0) }
		):Play()

		task.wait(0.25)

		if BloodyBell then
			local FleshExplode = ReplicatedStorage.Assets.CurseAssets.BloodyBell.FleshExplode:Clone()
			FleshExplode.Parent = Part
			FleshExplode:Play()
			Debris:AddItem(FleshExplode, 6)

			local ExplodeBell = ReplicatedStorage.Assets.CurseAssets.BloodyBell.ExplodeBell:Clone()
			ExplodeBell.Parent = Part
			ExplodeBell.Backdrop:Emit(15)
			ExplodeBell.DropletLocked:Emit(15)
			ExplodeBell.Smoke:Emit(15)
			ExplodeBell.Sparkles:Emit(15)
		end

		TweenService:Create(
			Part,
			TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
			{
				Size = Vector3.new(115, 115, 115),
				Transparency = 1,
				Color = Color3.fromRGB(194, 194, 194),
			}
		):Play()

		KaboomClone.CHARGE1:Destroy()
		KaboomClone.CHARGE2:Destroy()
		KaboomClone.CHARGE3:Destroy()
		KaboomClone.CHARGE4:Destroy()
		KaboomClone.FirstFlash:Emit(1)
		KaboomClone.Kaboom:Emit(6)
		KaboomClone.TrailInner:Emit(2)
		KaboomClone.Warp_OUTWARD:Emit(2)
		KaboomClone.Wave:Emit(1)

		local Character = LocalPlayer.Character
		if Character and Character.Parent then
			local HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart")
			if not HumanoidRootPart then
				return
			end

			if (HumanoidRootPart.Position - Part.Position).Magnitude <= 38 and not CantHarmPlayer() then
				_G.RingBell(1)
				Parent.ClientEvent:FireServer("Debuff")

				local Offset = HumanoidRootPart.Position - Part.Position
				HumanoidRootPart.Velocity = HumanoidRootPart.Velocity
					+ Offset.Unit * (86 - Offset.Magnitude) * 2.35
			end
		end
	end

	local function WarpIn()
		u236:Play()
		u242:Play()

		task.spawn(function()
			local Timer = 0.75
			while Timer > 0 do
				Timer = Timer - task.wait()
				local Alpha = math.map(Timer, 0, 0.75, 0, 1)
				local Scaled = u64 * u44.Quad.In(Alpha)
				u99:SetSize(UDim2.fromScale(Scaled, Scaled))
			end
			u99:SetSize(UDim2.fromScale(0, 0))
		end)

		TweenService:Create(
			u99.Image,
			TweenInfo.new(0.75, Enum.EasingStyle.Quad, Enum.EasingDirection.In),
			{ Rotation = 90 }
		):Play()

		Parent.Warp.Warp_INWARD:Emit(1)
		Parent.Warp.Boom_INWARD:Emit(5)

		if MightyGong then
			Parent.TP_IN.PlaybackSpeed = 0.95
			Parent.TP_IN.Volume = 0.7
		end

		if u144 ~= nil and u153 ~= nil then
			u144.Enabled = false
			u153.DropletLocked.Enabled = false
			u153.Droplet.Enabled = false
		end

		Parent.Warp.Idle.Enabled = false
		Parent.TP_IN.TimePosition = 0
		Parent.TP_IN:Play()
		task.wait(0.2)

		if not Parent:GetAttribute("Instrument") then
			Parent.CanQuery = false
			Parent.CanTouch = false
		else
			task.delay(0.5, function()
				Parent.CanQuery = false
				Parent.CanTouch = false
			end)
		end

		if MightyGong and not CantHarmPlayer() then
			Harmonizer()
		end
	end

	local function Indicator()
		for _, Child in pairs(Parent.Indicator:GetChildren()) do
			local EmitCount = Child:GetAttribute("EmitCount")
			Child:Emit(EmitCount or 1)
		end
	end

	local function WarpOut()
		Parent.Warp.Idle.Enabled = true
		Parent.PointLight.Range = 0
		Parent.TP.TimePosition = 0
		Parent.Idle.TimePosition = 0
		Parent.TP:Play()

		task.spawn(function()
			local Timer = 0.95
			while Timer > 0 do
				Timer = Timer - task.wait()
				local Alpha = math.map(Timer, 0, 0.95, 0, 1)
				local Scaled = (1 - u44.Quart.In(Alpha)) * u64
				u99:SetSize(UDim2.fromScale(Scaled, Scaled))
			end
			u99:SetSize(UDim2.fromScale(u64, u64))
		end)

		TweenService:Create(
			u99.Image,
			TweenInfo.new(1, Enum.EasingStyle.Back, Enum.EasingDirection.Out),
			{ Rotation = 0 }
		):Play()

		Parent.Warp.Warp_OUTWARD:Emit(1)
		Parent.Warp.Air_OUTWARD:Emit(5)
		u99:SetSpritesheet(u120)

		if u144 ~= nil and u153 ~= nil then
			u144.Enabled = true
			u153.DropletLocked.Enabled = true
			u153.Droplet.Enabled = true
		end

		Parent.Idle.PlaybackSpeed = 0
		u99.Image.ImageTransparency = 1

		u251:Play()
		u258:Play()
		u267:Play()
		task.wait(0.2)

		Parent.CanQuery = true
		Parent.CanTouch = true
	end

	local function BellSound(Tier)
		if math.random(1, 10000) ~= 1 and not (Tier >= 4) then
			if Tier == 1 then
				Parent.Ring1:Play()
				return
			end
			if Tier == 2 then
				Parent.Ring2:Play()
				return
			end
			if Tier == 3 then
				Parent.Ring3:Play()
				return
			end
			Parent.Ring1:Play()
			return
		end

		local OldRingClone = Parent.OldRing:Clone()
		local Attachment = Instance.new("Attachment")
		Attachment.Position = Parent.Position
		Attachment.Name = "BellKillSound"
		Attachment.Parent = workspace.Terrain
		OldRingClone.Parent = Attachment
		OldRingClone:Play()
		Debris:AddItem(Attachment, Parent.OldRing.TimeLength + 0.05)
	end

	local u301 = 0

	local function BellHit(Tier, ShouldDamage, SourcePlayer)
		u99.Image.Rotation = u198:NextNumber(30, 40) * math.sign(math.random() - 0.5)
		u99:PlayOneshot(SpritesheetHandler.Enums.OneshotMode.Transition, u122, u120)
		Parent.Warp.Ring.FirstFlash:Emit(1)
		Parent.Warp.Ring.SecondFlash:Emit(1)
		Parent.Warp.Ring.Wave:Emit(1)
		BellSound(Tier)

		if ShouldDamage then
			local Core = _G.GetMovementCore()

			if not CantHarmPlayer() then
				_G.RingBell()
			end

			local Character = LocalPlayer.Character
			local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")

			if HumanoidRootPart and Core then
				local LaunchY = math.random(70, 110)
				local MaxForce = Vector3.new(4000, 14000, 4000)

				if Core.charging then
					LaunchY = math.random(140, 210)
					MaxForce = Vector3.new(4000, 19000, 4000)
				end

				local BodyVel = Instance.new("BodyVelocity")
				BodyVel.Name = "BellVelocity"
				HumanoidRootPart.AssemblyLinearVelocity = Vector3.new(
					HumanoidRootPart.AssemblyLinearVelocity.X,
					0,
					HumanoidRootPart.AssemblyLinearVelocity.Z
				)
				BodyVel.Parent = HumanoidRootPart
				BodyVel.Velocity = Vector3.new(math.random(-20, 20), LaunchY, math.random(-20, 20))
				BodyVel.MaxForce = MaxForce

				Debris:AddItem(BodyVel, 0.25)

				u109:FireServer("Ring", {
					RingCount = u301,
					Charging = Core and Core.charging,
					Velocity = BodyVel.Velocity,
				})
			end
		end

		if BloodyBell then
			local FleshExtra = ReplicatedStorage.Assets.CurseAssets.BloodyBell.FleshExtra:Clone()
			FleshExtra.Parent = Parent
			FleshExtra:Play()
			Debris:AddItem(FleshExtra, 5.5)
		end

		if Tier == 4 then
			u99.Image.Rotation = u99.Image.Rotation * 2.5
			local Part = Instance.new("Part")
			Part.Anchored = true
			Part.CanCollide = false
			Part.CanQuery = false
			Part.CanTouch = false
			Part.Size = Vector3.new(1, 1, 1)
			Part.Shape = Enum.PartType.Ball
			Part.Material = Enum.Material.ForceField
			Part.Color = Color3.new(1, 1, 1)
			Part.Parent = Parent

			TweenService:Create(
				Part,
				TweenInfo.new(0.5),
				{ Size = Vector3.new(20, 20, 20), Transparency = 1 }
			):Play()

			Debris:AddItem(Part, 0.6)
		end

		if SourcePlayer then
			Parent.BellBounce:Play()
		end

		TweenService:Create(u99.Image, u215, { Rotation = 0 }):Play()
	end

	local u315 = false

	Parent.Touched:Connect(function(HitPart)
		if u315 then
			return
		end

		local ServerDebounce = Parent:GetAttribute("ServerDebounce")
		if workspace:GetServerTimeNow() - (ServerDebounce or 0) < 2 then
			return
		end

		if Players:GetPlayerFromCharacter(HitPart.Parent) == LocalPlayer then
			if LocalPlayer:GetAttribute("Parrying") then
				u315 = true

				SpritesheetHandler.SetSpriteActive(u99, false)

				if _G.BruiserClass and _G.BruiserClass.ParrySuccess then
					_G.BruiserClass.ParrySuccess()
				end

				u99.Image.Rotation = 25 * math.sign(math.random() - 0.5)
				TweenService:Create(u99.Image, u215, { Rotation = 0 }):Play()

				task.delay(Hitstopdur, function()
					if u99 then
						SpritesheetHandler.SetSpriteActive(u99, true)
					end
					u315 = false
				end)
				return
			end

			u315 = true
			u301 = u301 + 1

			task.delay(14, function()
				u301 = u301 - 1
			end)

			local Tier = u301
			if CurseHandler.IsCurseEnabled("DontTouchMe") or StatusEffectHandler.HasStatus("Overtuned") then
				Tier = 4
			end

			BellHit(Tier, true, LocalPlayer)
			task.wait(2)

			u315 = false
		end
	end)

	u109.OnClientEvent:Connect(function(EventName, ...)
		if EventName == "WarpIn" then
			WarpIn()
			return
		end
		if EventName == "Indicator" then
			Indicator()
			return
		end
		if EventName == "WarpOut" then
			WarpOut()
			return
		end
		if EventName == "BellHit" then
			local Arg1, Arg2 = ...
			BellHit(Arg1, false, Arg2)
		end
	end)
end

local function BindEnemies(EnemiesFolder)
	local function TryAttach(Obj)
		local Handler = Mobs[Obj.Name]
		if Handler and not Hooked[Obj] then
			Hooked[Obj] = true
			task.spawn(Handler, Obj)
		end
	end

	for _, Child in EnemiesFolder:GetChildren() do
		TryAttach(Child)
	end

	EnemiesFolder.ChildAdded:Connect(TryAttach)
end

local Enemies = workspace:FindFirstChild("Enemies")
if Enemies then
	BindEnemies(Enemies)
end

return Mobs
