local Debris = game:GetService("Debris")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")

local Config = _G.BruiserConfig
local Effects = _G.BruiserEffects

local AnimId = Config.AnimId
local ParryWindow = Config.ParryWindow
local CooldownDuration = Config.CooldownDuration
local ParryStartSpeed = Config.ParryStartSpeed
local ParryEndSpeed = Config.ParryEndSpeed

local InstancesFolder = ReplicatedStorage.Movement.Instances

local Plr = Players.LocalPlayer
local Char, Hum, Animtr, Torso, ParryTrack
local BaseWalkSpeed = 16
local ClassSpeedMulti = 0

local Debounce = false
local DebounceIdx = 0
local Parrying = false
local Disabled = false

local CharConns, GlobalConns = {}, {}

local function Track(List, Conn)
	table.insert(List, Conn)
	return Conn
end

local function ClearList(List)
	for _, Conn in List do
		if Conn.Connected then
			Conn:Disconnect()
		end
	end
	table.clear(List)
end

local function SetParrying(State)
	Parrying = State
	Plr:SetAttribute("Parrying", State)
	if Char then
		Char:SetAttribute("Parrying", State)
	end
end

local function SetSpeedMulti(Multi)
	if Disabled then
		return
	end
	ClassSpeedMulti = Multi
	Hum.WalkSpeed = BaseWalkSpeed + ClassSpeedMulti
end

local function LaunchUp()
	local Root = Char:FindFirstChild("HumanoidRootPart")
	local BodyVel = Instance.new("BodyVelocity")
	BodyVel.Name = "BellVelocity"
	Root.AssemblyLinearVelocity = Vector3.new(Root.AssemblyLinearVelocity.X, 0, Root.AssemblyLinearVelocity.Z)
	BodyVel.Velocity = Vector3.new(math.random(-20, 20), math.random(70, 110), math.random(-20, 20))
	BodyVel.MaxForce = Vector3.new(4000, 14000, 4000)
	BodyVel.Parent = Root
	Debris:AddItem(BodyVel, 0.25)
end

local function ParrySuccess()
	if Disabled or not Parrying then
		return
	end

	Plr:SetAttribute("ParrySuccess", true)
	SetParrying(false)
	Debounce = false
	Effects.PlayHit()
	LaunchUp()
end

local function EndParry()
	local Succeeded = Plr:GetAttribute("ParrySuccess") == true
	SetParrying(false)

	if Succeeded then
		Plr:SetAttribute("ParrySuccess", false)
		Debounce = false
		return
	end

	Debounce = true
	DebounceIdx += 1
	local Idx = DebounceIdx

	Effects.Cooldown(CooldownDuration)
	task.wait(CooldownDuration)

	if not Disabled and Idx == DebounceIdx then
		Debounce = false
	end
end

local function StartParry()
	if Disabled or Debounce or Parrying then
		return
	end

	Plr:SetAttribute("ParrySuccess", false)
	SetSpeedMulti(ParryStartSpeed)
	Hum:SetAttribute("UsingAbility", true)
	ParryTrack:Play()
	SetParrying(true)
	Effects.PlayStart()

	task.wait(ParryWindow)
	if Disabled or not Parrying then
		return
	end

	SetSpeedMulti(ParryEndSpeed)
	EndParry()
end

local function NewChar(CharacterModel)
	ClearList(CharConns)

	SetParrying(false)
	Plr:SetAttribute("ParrySuccess", false)
	Debounce = false
	ClassSpeedMulti = 0
	Effects.ClearCommsBro()

	Char = CharacterModel
	Hum = Char:WaitForChild("Humanoid")
	Animtr = Hum:WaitForChild("Animator")
	Torso = Char:FindFirstChild("Torso") or Char:FindFirstChild("UpperTorso")
	BaseWalkSpeed = Hum.WalkSpeed
	Char:SetAttribute("Parrying", false)

	local Anim = Instance.new("Animation")
	Anim.AnimationId = AnimId
	ParryTrack = Animtr:LoadAnimation(Anim)

	Effects.HookTo(Plr, Char, Torso, InstancesFolder)

	Track(CharConns, Hum.Died:Connect(function()
		SetParrying(false)
		Plr:SetAttribute("ParrySuccess", false)
		SetSpeedMulti(0)
		ParryTrack:Stop()
	end))
end

local function KILLEVERYONE()
	if Disabled then
		return
	end

	Disabled = true
	SetParrying(false)
	Plr:SetAttribute("ParrySuccess", nil)
	Plr:SetAttribute("Parrying", nil)
	Debounce = true

	ClearList(CharConns)
	ClearList(GlobalConns)
	ParryTrack:Stop()
	Effects.KILLEVERYONE()

	_G.BruiserClass = nil
	_G.BruiserEffects = nil
	_G.BruiserConfig = nil
end

Effects.SetupThis(Plr)

if Plr.Character then
	NewChar(Plr.Character)
end

Track(GlobalConns, Plr.CharacterAdded:Connect(function(CharacterModel)
	if not Disabled then
		NewChar(CharacterModel)
	end
end))

Track(GlobalConns, UserInputService.InputBegan:Connect(function(Input, GameProcessed)
	if Input.KeyCode == Enum.KeyCode.KeypadFive then
		KILLEVERYONE()
		return
	end

	if Disabled or GameProcessed then
		return
	end

	if Input.UserInputType == Enum.UserInputType.MouseButton1 then
		StartParry()
	end
end))

_G.BruiserClass = {
	ParrySuccess = ParrySuccess,
	KILLEVERYONE = KILLEVERYONE,
}
