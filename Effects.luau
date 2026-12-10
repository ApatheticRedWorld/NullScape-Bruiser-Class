local Tween = game:GetService("TweenService")

local Config = _G.BruiserConfig
if not Config then print("Help bell plz") end
local ParryStart = Config.ParryStart or "rbxassetid://136137646495303"
local UltrakillParry = Config.UltrakillParry or "rbxassetid://127238422624436"

local Effects = {
	Torso = nil,
	Ui = nil,
	FlashGui = nil,
	FlashFrame = nil,
	StartSound = nil,
	HitSound = nil,
	BarTween = nil,
	FlashbangTween = nil,
}

local function PlaySfx(SoundObj)
	SoundObj.TimePosition = 0
	SoundObj:Play()
end

function Effects.SetupThis(Plr)
	local PlayerGui = Plr:WaitForChild("PlayerGui")

	local FlashGui = Instance.new("ScreenGui")
	FlashGui.Name = "ParryFlashGui"
	FlashGui.ResetOnSpawn = false
	FlashGui.IgnoreGuiInset = true
	FlashGui.Parent = PlayerGui

	local FlashFrame = Instance.new("Frame")
	FlashFrame.Size = UDim2.fromScale(1, 1)
	FlashFrame.BackgroundColor3 = Color3.new(1, 1, 1)
	FlashFrame.BackgroundTransparency = 1
	FlashFrame.Parent = FlashGui

	Effects.FlashGui = FlashGui
	Effects.FlashFrame = FlashFrame

	local StartSound = Instance.new("Sound")
	StartSound.Name = "ParryStart"
	StartSound.SoundId = ParryStart
	StartSound.Parent = PlayerGui

	local HitSound = Instance.new("Sound")
	HitSound.Name = "UltrakillParry"
	HitSound.SoundId = UltrakillParry
	HitSound.Parent = PlayerGui

	Effects.StartSound = StartSound
	Effects.HitSound = HitSound
end

function Effects.HookTo(Plr, Char, Torso, InstancesFolder)
	if Effects.Ui then
		Effects.Ui:Destroy()
		Effects.Ui = nil
	end

	Effects.Torso = Torso

	local Ui = InstancesFolder.BarUI:Clone()
	Ui.Parent = Plr:WaitForChild("PlayerGui")
	Ui.Frame.Visible = false
	Effects.Ui = Ui

	if Torso then
		local Above = Torso:FindFirstChild("AboveAttachment")
		if not Above then
			Above = Instance.new("Attachment")
			Above.Name = "AboveAttachment"
			Above.Parent = Torso
		end

		for _, Desc in InstancesFolder.BruiserParticles:GetDescendants() do
			if Desc:IsA("ParticleEmitter") then
				local Emitter = Desc:Clone()
				Emitter.Parent = (Desc.Parent.Name == "Center" and Torso:FindFirstChild("CenterAttachment"))
					or Above
			end
		end
	end
end

function Effects.PlayStart()
	PlaySfx(Effects.StartSound)

	local Counts = { Wave = 1, Sparkle = 2, Glow = 5, Explode = 55 }
	for _, Desc in Effects.Torso:GetDescendants() do
		if Desc:IsA("ParticleEmitter") and Counts[Desc.Name] then
			Desc:Emit(Counts[Desc.Name])
		end
	end

	if Effects.FlashbangTween then
		Effects.FlashbangTween:Cancel()
		Effects.FlashbangTween:Destroy()
	end

	Effects.FlashFrame.BackgroundTransparency = 0
	Effects.FlashbangTween = Tween:Create(
		Effects.FlashFrame,
		TweenInfo.new(0.22, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
		{ BackgroundTransparency = 1 }
	)
	Effects.FlashbangTween:Play()
end

function Effects.PlayHit()
	PlaySfx(Effects.HitSound)

	if Effects.FlashbangTween then
		Effects.FlashbangTween:Cancel()
		Effects.FlashbangTween:Destroy()
	end

	Effects.FlashFrame.BackgroundTransparency = 0.15
	Effects.FlashbangTween = Tween:Create(
		Effects.FlashFrame,
		TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
		{ BackgroundTransparency = 1 }
	)
	Effects.FlashbangTween:Play()
end

function Effects.Cooldown(Duration)
	local Ui = Effects.Ui

	if Effects.BarTween then
		Effects.BarTween:Cancel()
		Effects.BarTween:Destroy()
		Effects.BarTween = nil
	end

	Ui.Frame.Visible = true
	Ui.Frame.Bar.Size = UDim2.fromScale(0, 1)
	Ui.Frame.Outline.UIStroke.Color = Ui.Frame.Bar.BackgroundColor3

	local Tween = Tween:Create(
		Ui.Frame.Bar,
		TweenInfo.new(Duration, Enum.EasingStyle.Linear),
		{ Size = UDim2.fromScale(1, 1) }
	)

	Effects.BarTween = Tween
	Tween:Play()

	Tween.Completed:Connect(function(State)
		if State == Enum.PlaybackState.Completed then
			Ui.Frame.Visible = false
			Tween:Destroy()

			if Effects.BarTween == Tween then
				Effects.BarTween = nil
			end
		end
	end)
end

function Effects.ClearCommsBro()
	if Effects.BarTween then
		Effects.BarTween:Cancel()
		Effects.BarTween:Destroy()
		Effects.BarTween = nil
	end

	if Effects.FlashbangTween then
		Effects.FlashbangTween:Cancel()
		Effects.FlashbangTween:Destroy()
		Effects.FlashbangTween = nil
	end
end

function Effects.KILLEVERYONE()
	Effects.ClearCommsBro()
	Effects.Torso = nil

	Effects.Ui:Destroy()
	Effects.Ui = nil

	Effects.FlashGui:Destroy()
	Effects.FlashGui = nil
	Effects.FlashFrame = nil

	Effects.StartSound:Destroy()
	Effects.StartSound = nil

	Effects.HitSound:Destroy()
	Effects.HitSound = nil
end

_G.BruiserEffects = Effects
return Effects
