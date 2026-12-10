local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ReplicatedFirst = game:GetService("ReplicatedFirst")
local TweenService = game:GetService("TweenService")
local Players = game:GetService("Players")
local Debris = game:GetService("Debris")
local LocalPlayer = Players.LocalPlayer
local CurseHandler = require(ReplicatedFirst.ClientModules.CurseHandler)
local SpritesheetHandler = require(ReplicatedFirst.ClientModules.SpritesheetHandler)
local StatusEffectHandler = require(ReplicatedFirst.ClientModules.StatusEffectHandler)
local u44 = require(game.ReplicatedStorage.Module.EasingFunctions)

CurseHandler.IsCurseEnabled("CrayonEnemies")

local MightyGong = CurseHandler.IsCurseEnabled("MightyGong")
local BloodyBell = CurseHandler.IsCurseEnabled("BloodyBell")
local Parent = script.Parent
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

task.delay(
    5,
    function() -- Line: 56; upvalues: u100 (ref)
        if not u100 then
            warn("broken bell alert . barbeque chicken alert")
        end
    end
)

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
v4 = TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
v1 = TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut)
local u215 = TweenInfo.new(1.9, Enum.EasingStyle.Elastic, Enum.EasingDirection.Out)
local v7 = TweenInfo.new(0.85, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
local v8 = TweenInfo.new(1, Enum.EasingStyle.Elastic, Enum.EasingDirection.Out)
local u236 = TweenService:Create(
    Parent.Idle,
    v4,
    {PlaybackSpeed = 0}
)
local u242 = TweenService:Create(
    Parent.PointLight,
    v7,
    {Range = 0}
)
local u251 = TweenService:Create(
    Parent.Idle,
    v4,
    {PlaybackSpeed = v6}
)
local u258 = TweenService:Create(
    Parent.PointLight,
    v8,
    {Range = 12}
)
local u267 = TweenService:Create(
    u99.Image,
    v1,
    {ImageTransparency = 0}
)

function CantHarmPlayer() -- Line: 111; upvalues: Parent (val)
    return Parent:GetAttribute("Instrument") or Parent:GetAttribute("InstrumentGracePeriod")
end

function Harmonizer()
    -- Line: 115
    -- upvalues: Parent (val), Debris (val), TweenService (val), BloodyBell (val), ReplicatedStorage (val)
    -- upvalues: Players (val)
    local Part = Instance.new("Part")
    local v1 = Parent.Harmonizer:Clone()
    v1.Parent = Part

    v1:Play()
    Debris:AddItem(v1, 6)

    v1 = Parent.Warp.Kaboom:Clone()
    v1.Parent = Part
    v1.CHARGE1.Enabled = true
    v1.CHARGE2.Enabled = true
    v1.CHARGE3.Enabled = true
    v1.CHARGE4.Enabled = true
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
        {Transparency = -2, Color = Color3.fromRGB(115, 115, 115)}
    ):Play()

    Debris:AddItem(Part, 6)
    Debris:AddItem(v1, 6)
    task.wait(1.25)

    TweenService:Create(
        Part,
        TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut),
        {Size = Vector3.new(0, 0, 0)}
    ):Play()

    task.wait(0.25)

    if BloodyBell then
        local v2 = ReplicatedStorage.Assets.CurseAssets.BloodyBell.FleshExplode:Clone()
        v2.Parent = Part

        v2:Play()
        Debris:AddItem(v2, 6)

        v2 = ReplicatedStorage.Assets.CurseAssets.BloodyBell.ExplodeBell:Clone()
        v2.Parent = Part

        v2.Backdrop:Emit(15)
        v2.DropletLocked:Emit(15)
        v2.Smoke:Emit(15)
        v2.Sparkles:Emit(15)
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

    v1.CHARGE1:Destroy()
    v1.CHARGE2:Destroy()
    v1.CHARGE3:Destroy()
    v1.CHARGE4:Destroy()
    v1.FirstFlash:Emit(1)
    v1.Kaboom:Emit(6)
    v1.TrailInner:Emit(2)
    v1.Warp_OUTWARD:Emit(2)
    v1.Wave:Emit(1)

    local Character = Players.LocalPlayer.Character

    if Character and Character.Parent then
        local HumanoidRootPart = Character:FindFirstChild("HumanoidRootPart")

        if HumanoidRootPart == nil then
            return
        end

        if (HumanoidRootPart.Position - Part.Position).Magnitude <= 38
            and not CantHarmPlayer() then
            _G.RingBell(1)
            Parent.ClientEvent:FireServer("Debuff")

            local v3 = HumanoidRootPart.Position - Part.Position
            HumanoidRootPart.Velocity = HumanoidRootPart.Velocity
                + v3.Unit * (86 - v3.Magnitude) * 2.35
        end
    end
end

function WarpIn()
    -- Line: 175
    -- upvalues: u236 (val), u242 (val), u64 (val), u44 (val), u99 (val), TweenService (val), Parent (val)
    -- upvalues: MightyGong (val), u144 (ref), u153 (ref)
    u236:Play()
    u242:Play()

    task.spawn(function() -- Line: 180; upvalues: u64 (upval), u44 (upval), u99 (upval)
        local v1, v2
        local v3 = 0.75

        while v3 > 0 do
            v3 = v3 - task.wait()
            v1 = math.map(v3, 0, 0.75, 0, 1)
            v2 = u64 * u44.Quad.In(v1)

            u99:SetSize((UDim2.fromScale(v2, v2)))
        end

        u99:SetSize((UDim2.fromScale(0, 0)))
    end)

    TweenService:Create(
        u99.Image,
        TweenInfo.new(0.75, Enum.EasingStyle.Quad, Enum.EasingDirection.In),
        {Rotation = 90}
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
        task.delay(
            0.5,
            function() -- Line: 210; upvalues: Parent (upval)
                Parent.CanQuery = false
                Parent.CanTouch = false
            end
        )
    end

    if MightyGong and not CantHarmPlayer() then
        Harmonizer()
    end
end

function Indicator() -- Line: 224; upvalues: Parent (val)
    local Attribute

    for k, v in pairs(Parent.Indicator:GetChildren()) do
        Attribute = v:GetAttribute("EmitCount")
        v:Emit(Attribute or 1)
    end
end

function WarpOut()
    -- Line: 231
    -- upvalues: Parent (val), u44 (val), u64 (val), u99 (val), TweenService (val), u120 (ref), u144 (ref), u153 (ref)
    -- upvalues: u251 (val), u258 (val), u267 (val)
    Parent.Warp.Idle.Enabled = true
    Parent.PointLight.Range = 0
    Parent.TP.TimePosition = 0
    Parent.Idle.TimePosition = 0

    Parent.TP:Play()

    task.spawn(function() -- Line: 238; upvalues: u44 (upval), u64 (upval), u99 (upval)
        local v1, v2
        local v3 = 0.95

        while v3 > 0 do
            v3 = v3 - task.wait()
            v1 = math.map(v3, 0, 0.95, 0, 1)
            v2 = (1 - u44.Quart.In(v1)) * u64

            u99:SetSize((UDim2.fromScale(v2, v2)))
        end

        u99:SetSize((UDim2.fromScale(u64, u64)))
    end)

    TweenService:Create(
        u99.Image,
        TweenInfo.new(1, Enum.EasingStyle.Back, Enum.EasingDirection.Out),
        {Rotation = 0}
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

function BellSound(a1) -- Line: 272; upvalues: Parent (val)
    if math.random(1, 10000) ~= 1 and not (a1 >= 4) then
        if a1 == 1 then
            Parent.Ring1:Play()
            return
        end

        if a1 == 2 then
            Parent.Ring2:Play()
            return
        end

        if a1 == 3 then
            Parent.Ring3:Play()
            return
        end

        Parent.Ring1:Play()

        return
    end

    local v1 = Parent.OldRing:Clone()
    local Attachment = Instance.new("Attachment")
    Attachment.Position = Parent.Position
    Attachment.Name = "BellKillSound"
    Attachment.Parent = workspace.Terrain
    v1.Parent = Attachment

    v1:Play()
    game.Debris:AddItem(Attachment, Parent.OldRing.TimeLength + 0.05)
end

local u301 = 0

function BellHit(a1, a2, a3)
    -- Line: 304
    -- upvalues: u99 (val), u198 (val), SpritesheetHandler (val), u122 (ref), u120 (ref), Parent (val)
    -- upvalues: LocalPlayer (val), Debris (val), u109 (val), u301 (ref), BloodyBell (val), ReplicatedStorage (val)
    -- upvalues: TweenService (val), u215 (val)
    -- types: a1: number, a2: boolean, a3: userdata
    local v1
    u99.Image.Rotation = (u198:NextNumber(30, 40)) * math.sign((math.random()) - 0.5)

    u99:PlayOneshot(SpritesheetHandler.Enums.OneshotMode.Transition, u122, u120)
    Parent.Warp.Ring.FirstFlash:Emit(1)
    Parent.Warp.Ring.SecondFlash:Emit(1)
    Parent.Warp.Ring.Wave:Emit(1)
    BellSound(a1)

    if a2 then
        v1 = _G.GetMovementCore()

        if not CantHarmPlayer() then
            _G.RingBell()
        end

        local Character = LocalPlayer.Character
        local HumanoidRootPart = Character and Character:FindFirstChild("HumanoidRootPart")

        if HumanoidRootPart and v1 then
            local v2 = math.random(70, 110)
            local v3 = Vector3.new(4000, 14000, 4000)

            if v1.charging then
                v2 = math.random(140, 210)
                v3 = Vector3.new(4000, 19000, 4000)
            end

            local v4 = Instance.new("BodyVelocity")
            v4.Name = "BellVelocity"
            HumanoidRootPart.AssemblyLinearVelocity = Vector3.new(HumanoidRootPart.AssemblyLinearVelocity.X, 0, HumanoidRootPart.AssemblyLinearVelocity.Z)
            v4.Parent = HumanoidRootPart
            v4.Velocity = Vector3.new(math.random(-20, 20), v2, (math.random(-20, 20)))
            v4.MaxForce = v3

            Debris:AddItem(v4, 0.25)

            u109:FireServer(
                "Ring",
                {
                    RingCount = u301,
                    Charging = v1 and v1.charging,
                    Velocity = v4.Velocity,
                }
            )
        end
    end

    if BloodyBell then
        v1 = ReplicatedStorage.Assets.CurseAssets.BloodyBell.FleshExtra:Clone()
        v1.Parent = Parent

        v1:Play()
        Debris:AddItem(v1, 5.5)
    end

    if a1 == 4 then
        local Image_2 = u99.Image
        Image_2.Rotation = Image_2.Rotation * 2.5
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
            {Size = Vector3.new(20, 20, 20), Transparency = 1}
        ):Play()

        Debris:AddItem(Part, 0.6)
    end

    if a3 then
        Parent.BellBounce:Play()
    end

    TweenService:Create(
        u99.Image,
        u215,
        {Rotation = 0}
    ):Play()
end

local u315 = false

local Config = _G.BruiserConfig
if not Config then print("No bell config bell") end
local Hitstopdur = Config.Hitstopdur
if not Hitstopdur then print("No Hitstop dur") end

Parent.Touched:Connect(function(a1)
	if u315 then
		return
	end

	local Attribute = Parent:GetAttribute("ServerDebounce")

	if workspace:GetServerTimeNow() - (Attribute or 0) < 2 then
		return
	end

	if (Players:GetPlayerFromCharacter(a1.Parent)) == LocalPlayer then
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

		task.delay(
			14,
			function()
				u301 = u301 - 1
			end
		)

		local v1 = u301

		if CurseHandler.IsCurseEnabled("DontTouchMe") or StatusEffectHandler.HasStatus("Overtuned") then
			v1 = 4
		end

		BellHit(v1, true, LocalPlayer)
		task.wait(2)

		u315 = false
	end
end)

u109.OnClientEvent:Connect(function(a1, ...) -- Line: 408
    if a1 == "WarpIn" then
        WarpIn()
        return
    end

    if a1 == "Indicator" then
        Indicator()
        return
    end

    if a1 == "WarpOut" then
        WarpOut()
        return
    end

    if a1 == "BellHit" then
        local v1, v2 = ...
        BellHit(v1, false, v2)
    end
end)
