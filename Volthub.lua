local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")

local LocalPlayer = Players.LocalPlayer
local function getCamera()
	return workspace.CurrentCamera
end


local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")


local oldGui = PlayerGui:FindFirstChild("VisionHub_UI")
if oldGui then
	oldGui:Destroy()
end


local Settings = {
	ESP_Enabled = false,
	Chams = true,
	NameTag = true,
	TeamCheck = false,
	HighlightColor = Color3.fromRGB(130, 90, 255),
	OutlineColor = Color3.fromRGB(255, 255, 255),

	Fly_Enabled = false,
	Fly_Speed = 60,

	Speed_Enabled = false,
	Walk_Speed = 36,
	Default_Speed = 16,

	Jump_Enabled = false,
	Jump_Power = 90,
	Default_Jump = 50,
}


local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "VOLTHUB_UI"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.DisplayOrder = 999
ScreenGui.Parent = PlayerGui

local FULL_SIZE = UDim2.new(0, 290, 0, 400)
local MIN_SIZE = UDim2.new(0, 290, 0, 42)

local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Size = FULL_SIZE
MainFrame.Position = UDim2.new(0.05, 0, 0.22, 0)
MainFrame.BackgroundColor3 = Color3.fromRGB(18, 20, 26)
MainFrame.BackgroundTransparency = 0.05
MainFrame.BorderSizePixel = 0
MainFrame.ClipsDescendants = true
MainFrame.Parent = ScreenGui

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 12)
MainCorner.Parent = MainFrame

local MainStroke = Instance.new("UIStroke")
MainStroke.Color = Color3.fromRGB(65, 72, 95)
MainStroke.Thickness = 1.2
MainStroke.Parent = MainFrame


local Header = Instance.new("Frame")
Header.Name = "Header"
Header.Size = UDim2.new(1, 0, 0, 42)
Header.BackgroundColor3 = Color3.fromRGB(26, 29, 38)
Header.BorderSizePixel = 0
Header.Parent = MainFrame

local HeaderCorner = Instance.new("UICorner")
HeaderCorner.CornerRadius = UDim.new(0, 12)
HeaderCorner.Parent = Header

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -55, 1, 0)
Title.Position = UDim2.new(0, 14, 0, 0)
Title.BackgroundTransparency = 1
Title.Text = "VOLT HUB  •  FIXED"
Title.TextColor3 = Color3.fromRGB(242, 245, 255)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 13
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = Header

local MinBtn = Instance.new("TextButton")
MinBtn.Size = UDim2.new(0, 28, 0, 28)
MinBtn.Position = UDim2.new(1, -36, 0.5, -14)
MinBtn.BackgroundColor3 = Color3.fromRGB(40, 44, 58)
MinBtn.Text = "−"
MinBtn.TextColor3 = Color3.fromRGB(215, 220, 235)
MinBtn.Font = Enum.Font.GothamBold
MinBtn.TextSize = 16
MinBtn.Parent = Header

local MinCorner = Instance.new("UICorner")
MinCorner.CornerRadius = UDim.new(0, 6)
MinCorner.Parent = MinBtn


do
	local dragging = false
	local dragStart
	local startPos

	Header.InputBegan:Connect(function(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
			dragging = true
			dragStart = input.Position
			startPos = MainFrame.Position

			input.Changed:Connect(function()
				if input.UserInputState == Enum.UserInputState.End then
					dragging = false
				end
			end)
		end
	end)

	UserInputService.InputChanged:Connect(function(input)
		if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
			local delta = input.Position - dragStart
			MainFrame.Position = UDim2.new(
				startPos.X.Scale,
				startPos.X.Offset + delta.X,
				startPos.Y.Scale,
				startPos.Y.Offset + delta.Y
			)
		end
	end)
end


local ScrollContainer = Instance.new("ScrollingFrame")
ScrollContainer.Size = UDim2.new(1, -16, 1, -52)
ScrollContainer.Position = UDim2.new(0, 8, 0, 47)
ScrollContainer.BackgroundTransparency = 1
ScrollContainer.BorderSizePixel = 0
ScrollContainer.ScrollBarThickness = 4
ScrollContainer.ScrollBarImageColor3 = Color3.fromRGB(115, 80, 255)
ScrollContainer.CanvasSize = UDim2.new(0, 0, 0, 0)
ScrollContainer.AutomaticCanvasSize = Enum.AutomaticSize.Y
ScrollContainer.Parent = MainFrame

local UIList = Instance.new("UIListLayout")
UIList.Padding = UDim.new(0, 8)
UIList.SortOrder = Enum.SortOrder.LayoutOrder
UIList.Parent = ScrollContainer

local Pad = Instance.new("UIPadding")
Pad.PaddingRight = UDim.new(0, 6)
Pad.PaddingBottom = UDim.new(0, 8)
Pad.Parent = ScrollContainer

local function CreateSection(titleText)
	local Sec = Instance.new("TextLabel")
	Sec.Size = UDim2.new(1, 0, 0, 22)
	Sec.BackgroundTransparency = 1
	Sec.Text = string.upper(titleText)
	Sec.TextColor3 = Color3.fromRGB(145, 120, 255)
	Sec.Font = Enum.Font.GothamBold
	Sec.TextSize = 11
	Sec.TextXAlignment = Enum.TextXAlignment.Left
	Sec.Parent = ScrollContainer
end

local function CreateToggle(text, defaultState, callback)
	local Row = Instance.new("Frame")
	Row.Size = UDim2.new(1, 0, 0, 38)
	Row.BackgroundColor3 = Color3.fromRGB(27, 30, 39)
	Row.BorderSizePixel = 0
	Row.Parent = ScrollContainer

	local RowCorner = Instance.new("UICorner")
	RowCorner.CornerRadius = UDim.new(0, 8)
	RowCorner.Parent = Row

	local Label = Instance.new("TextLabel")
	Label.Size = UDim2.new(1, -62, 1, 0)
	Label.Position = UDim2.new(0, 12, 0, 0)
	Label.BackgroundTransparency = 1
	Label.Text = text
	Label.TextColor3 = Color3.fromRGB(220, 225, 235)
	Label.Font = Enum.Font.GothamMedium
	Label.TextSize = 13
	Label.TextXAlignment = Enum.TextXAlignment.Left
	Label.Parent = Row

	local SwitchBg = Instance.new("TextButton")
	SwitchBg.Size = UDim2.new(0, 42, 0, 22)
	SwitchBg.Position = UDim2.new(1, -52, 0.5, -11)
	SwitchBg.BackgroundColor3 = defaultState and Color3.fromRGB(115, 80, 255) or Color3.fromRGB(50, 54, 68)
	SwitchBg.Text = ""
	SwitchBg.AutoButtonColor = false
	SwitchBg.Parent = Row

	local SwitchCorner = Instance.new("UICorner")
	SwitchCorner.CornerRadius = UDim.new(1, 0)
	SwitchCorner.Parent = SwitchBg

	local Knob = Instance.new("Frame")
	Knob.Size = UDim2.new(0, 16, 0, 16)
	Knob.Position = defaultState and UDim2.new(1, -19, 0.5, -8) or UDim2.new(0, 3, 0.5, -8)
	Knob.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	Knob.BorderSizePixel = 0
	Knob.Parent = SwitchBg

	local KnobCorner = Instance.new("UICorner")
	KnobCorner.CornerRadius = UDim.new(1, 0)
	KnobCorner.Parent = Knob

	local state = defaultState
	SwitchBg.MouseButton1Click:Connect(function()
		state = not state
		local targetColor = state and Color3.fromRGB(115, 80, 255) or Color3.fromRGB(50, 54, 68)
		local targetPos = state and UDim2.new(1, -19, 0.5, -8) or UDim2.new(0, 3, 0.5, -8)

		TweenService:Create(SwitchBg, TweenInfo.new(0.18, Enum.EasingStyle.Quad), {BackgroundColor3 = targetColor}):Play()
		TweenService:Create(Knob, TweenInfo.new(0.18, Enum.EasingStyle.Quad), {Position = targetPos}):Play()
		callback(state)
	end)
end

local function CreateNumberInput(labelText, defaultValue, minVal, maxVal, callback)
	local Row = Instance.new("Frame")
	Row.Size = UDim2.new(1, 0, 0, 36)
	Row.BackgroundColor3 = Color3.fromRGB(24, 27, 35)
	Row.BorderSizePixel = 0
	Row.Parent = ScrollContainer

	local RowCorner = Instance.new("UICorner")
	RowCorner.CornerRadius = UDim.new(0, 8)
	RowCorner.Parent = Row

	local Label = Instance.new("TextLabel")
	Label.Size = UDim2.new(1, -85, 1, 0)
	Label.Position = UDim2.new(0, 12, 0, 0)
	Label.BackgroundTransparency = 1
	Label.Text = labelText
	Label.TextColor3 = Color3.fromRGB(175, 182, 198)
	Label.Font = Enum.Font.Gotham
	Label.TextSize = 12
	Label.TextXAlignment = Enum.TextXAlignment.Left
	Label.Parent = Row

	local Box = Instance.new("TextBox")
	Box.Size = UDim2.new(0, 64, 0, 24)
	Box.Position = UDim2.new(1, -74, 0.5, -12)
	Box.BackgroundColor3 = Color3.fromRGB(38, 42, 55)
	Box.Text = tostring(defaultValue)
	Box.TextColor3 = Color3.fromRGB(255, 255, 255)
	Box.Font = Enum.Font.GothamBold
	Box.TextSize = 12
	Box.ClearTextOnFocus = false
	Box.Parent = Row

	local BoxCorner = Instance.new("UICorner")
	BoxCorner.CornerRadius = UDim.new(0, 6)
	BoxCorner.Parent = Box

	Box.FocusLost:Connect(function()
		local num = tonumber(Box.Text)
		if num then
			num = math.clamp(num, minVal, maxVal)
			Box.Text = tostring(num)
			callback(num)
		else
			Box.Text = tostring(defaultValue)
		end
	end)
end

local ESP_Folder = Instance.new("Folder")
ESP_Folder.Name = "ESP_Storage"
ESP_Folder.Parent = ScreenGui

local function ClearESP()
	for _, child in ipairs(ESP_Folder:GetChildren()) do
		child:Destroy()
	end
end

local function UpdateESP()
	if not Settings.ESP_Enabled then
		ClearESP()
		return
	end

	local myChar = LocalPlayer.Character
	local myHRP = myChar and myChar:FindFirstChild("HumanoidRootPart")

	for _, player in ipairs(Players:GetPlayers()) do
		if player ~= LocalPlayer then
			local espId = "ESP_" .. player.Name
			local existingGroup = ESP_Folder:FindFirstChild(espId)
			local char = player.Character
			local hrp = char and char:FindFirstChild("HumanoidRootPart")
			local head = char and char:FindFirstChild("Head")
			local humanoid = char and char:FindFirstChildOfClass("Humanoid")

			local isSameTeam = Settings.TeamCheck and (player.Team ~= nil) and (player.Team == LocalPlayer.Team)

			if not char or not hrp or isSameTeam or (humanoid and humanoid.Health <= 0) then
				if existingGroup then
					existingGroup:Destroy()
				end
			else
				if not existingGroup then
					existingGroup = Instance.new("Folder")
					existingGroup.Name = espId
					existingGroup.Parent = ESP_Folder
				end

				local highlight = existingGroup:FindFirstChild("Highlight")
				if Settings.Chams then
					if not highlight then
						highlight = Instance.new("Highlight")
						highlight.Name = "Highlight"
						highlight.FillColor = Settings.HighlightColor
						highlight.OutlineColor = Settings.OutlineColor
						highlight.FillTransparency = 0.55
						highlight.OutlineTransparency = 0.1
						highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
						highlight.Parent = existingGroup
					end
					highlight.Adornee = char
				elseif highlight then
					highlight:Destroy()
				end

				local billboard = existingGroup:FindFirstChild("NameTag")
				if Settings.NameTag and head then
					if not billboard then
						billboard = Instance.new("BillboardGui")
						billboard.Name = "NameTag"
						billboard.Size = UDim2.new(0, 150, 0, 40)
						billboard.StudsOffset = Vector3.new(0, 2.5, 0)
						billboard.AlwaysOnTop = true
						billboard.Parent = existingGroup

						local nameLabel = Instance.new("TextLabel")
						nameLabel.Name = "Info"
						nameLabel.Size = UDim2.new(1, 0, 1, 0)
						nameLabel.BackgroundTransparency = 1
						nameLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
						nameLabel.TextStrokeTransparency = 0.3
						nameLabel.Font = Enum.Font.GothamBold
						nameLabel.TextSize = 12
						nameLabel.Parent = billboard
					end
					billboard.Adornee = head

					local dist = 0
					if myHRP then
						dist = math.floor((myHRP.Position - hrp.Position).Magnitude)
					end
					billboard.Info.Text = string.format("%s\n[%d m]", player.DisplayName, dist)
				elseif billboard then
					billboard:Destroy()
				end
			end
		end
	end
end

Players.PlayerRemoving:Connect(function(player)
	local target = ESP_Folder:FindFirstChild("ESP_" .. player.Name)
	if target then
		target:Destroy()
	end
end)


local flyAttachment
local flyLinearVelocity
local flyAlignOrientation

local function StopFly()
	if flyLinearVelocity then
		flyLinearVelocity:Destroy()
		flyLinearVelocity = nil
	end
	if flyAlignOrientation then
		flyAlignOrientation:Destroy()
		flyAlignOrientation = nil
	end
	if flyAttachment then
		flyAttachment:Destroy()
		flyAttachment = nil
	end
	local char = LocalPlayer.Character
	local hum = char and char:FindFirstChildOfClass("Humanoid")
	if hum then
		hum.PlatformStand = false
	end
end

local function StartFly()
	local char = LocalPlayer.Character
	local hrp = char and char:FindFirstChild("HumanoidRootPart")
	local hum = char and char:FindFirstChildOfClass("Humanoid")
	if not hrp or not hum then
		return
	end

	StopFly()
	hum.PlatformStand = true

	flyAttachment = Instance.new("Attachment")
	flyAttachment.Name = "FlyAttachment"
	flyAttachment.Parent = hrp

	flyLinearVelocity = Instance.new("LinearVelocity")
	flyLinearVelocity.Name = "FlyVelocity"
	flyLinearVelocity.Attachment0 = flyAttachment
	flyLinearVelocity.MaxForce = math.huge
	flyLinearVelocity.VectorVelocity = Vector3.zero
	flyLinearVelocity.Parent = hrp

	flyAlignOrientation = Instance.new("AlignOrientation")
	flyAlignOrientation.Name = "FlyOrientation"
	flyAlignOrientation.Attachment0 = flyAttachment
	flyAlignOrientation.Mode = Enum.OrientationAlignmentMode.OneAttachment
	flyAlignOrientation.MaxTorque = math.huge
	flyAlignOrientation.Responsiveness = 25
	flyAlignOrientation.CFrame = hrp.CFrame
	flyAlignOrientation.Parent = hrp
end

local function UpdateMovement()
	local char = LocalPlayer.Character
	if not char then
		return
	end
	local hum = char:FindFirstChildOfClass("Humanoid")
	local hrp = char:FindFirstChild("HumanoidRootPart")
	if not hum or not hrp then
		return
	end

	
	if Settings.Speed_Enabled then
		hum.WalkSpeed = Settings.Walk_Speed
	elseif hum.WalkSpeed == Settings.Walk_Speed then
		hum.WalkSpeed = Settings.Default_Speed
	end

	
	if Settings.Jump_Enabled then
		hum.UseJumpPower = true
		hum.JumpPower = Settings.Jump_Power
	elseif hum.UseJumpPower and hum.JumpPower == Settings.Jump_Power then
		hum.JumpPower = Settings.Default_Jump
	end

	
	local cam = getCamera()
	if Settings.Fly_Enabled and cam then
		if not flyLinearVelocity or not flyAlignOrientation or flyLinearVelocity.Parent ~= hrp then
			StartFly()
		end

		local moveDir = Vector3.zero
		if UserInputService:IsKeyDown(Enum.KeyCode.W) then
			moveDir += cam.CFrame.LookVector
		end
		if UserInputService:IsKeyDown(Enum.KeyCode.S) then
			moveDir -= cam.CFrame.LookVector
		end
		if UserInputService:IsKeyDown(Enum.KeyCode.A) then
			moveDir -= cam.CFrame.RightVector
		end
		if UserInputService:IsKeyDown(Enum.KeyCode.D) then
			moveDir += cam.CFrame.RightVector
		end
		if UserInputService:IsKeyDown(Enum.KeyCode.Space) then
			moveDir += Vector3.new(0, 1, 0)
		end
		if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then
			moveDir -= Vector3.new(0, 1, 0)
		end

		if moveDir.Magnitude < 0.05 and hum.MoveDirection.Magnitude > 0 then
			moveDir = hum.MoveDirection
		end

		if moveDir.Magnitude > 0 then
			moveDir = moveDir.Unit
		end

		if flyLinearVelocity then
			flyLinearVelocity.VectorVelocity = moveDir * Settings.Fly_Speed
		end
		if flyAlignOrientation then
			flyAlignOrientation.CFrame = CFrame.lookAt(hrp.Position, hrp.Position + cam.CFrame.LookVector)
		end
	else
		if flyLinearVelocity or flyAlignOrientation or flyAttachment then
			StopFly()
		end
	end
end

LocalPlayer.CharacterAdded:Connect(function()
	StopFly()
end)


CreateSection("Player ESP")

CreateToggle("Master ESP", false, function(val)
	Settings.ESP_Enabled = val
	if not val then
		ClearESP()
	end
end)

CreateToggle("Player Chams", true, function(val)
	Settings.Chams = val
end)

CreateToggle("Name & Distance", true, function(val)
	Settings.NameTag = val
end)

CreateToggle("Team Check", false, function(val)
	Settings.TeamCheck = val
end)

CreateSection("Movement")

CreateToggle("Fly Mode", false, function(val)
	Settings.Fly_Enabled = val
	if val then
		StartFly()
	else
		StopFly()
	end
end)

CreateNumberInput("Fly Speed", Settings.Fly_Speed, 10, 300, function(num)
	Settings.Fly_Speed = num
end)

CreateToggle("Speed Hack", false, function(val)
	Settings.Speed_Enabled = val
	local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
	if hum and not val then
		hum.WalkSpeed = Settings.Default_Speed
	end
end)

CreateNumberInput("Walk Speed", Settings.Walk_Speed, 8, 250, function(num)
	Settings.Walk_Speed = num
end)

CreateToggle("High Jump", false, function(val)
	Settings.Jump_Enabled = val
	local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
	if hum and not val then
		hum.JumpPower = Settings.Default_Jump
	end
end)

CreateNumberInput("Jump Power", Settings.Jump_Power, 20, 350, function(num)
	Settings.Jump_Power = num
end)

local minimized = false
MinBtn.MouseButton1Click:Connect(function()
	minimized = not minimized
	MinBtn.Text = minimized and "+" or "−"
	local targetSize = minimized and MIN_SIZE or FULL_SIZE
	TweenService:Create(MainFrame, TweenInfo.new(0.25, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {Size = targetSize}):Play()
end)

RunService.RenderStepped:Connect(function()
	UpdateESP()
	UpdateMovement()
end)
