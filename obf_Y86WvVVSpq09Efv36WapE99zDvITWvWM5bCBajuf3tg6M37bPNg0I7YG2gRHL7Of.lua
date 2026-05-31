local RunService = game:GetService("RunService")
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local Workspace = game:GetService("Workspace")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")
local character = player.Character or player.CharacterAdded:Wait()
local camera = Workspace.CurrentCamera

-- â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•
--              SCREEN GUIS
-- â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•

local introGui = Instance.new("ScreenGui")
introGui.Name = "EthemIntro"
introGui.IgnoreGuiInset = true
introGui.ResetOnSpawn = false
introGui.Parent = playerGui

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "EthemHub"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent = playerGui

-- â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•
--              INTRO SCREEN
-- â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•

local blackBg = Instance.new("Frame")
blackBg.Size = UDim2.new(1, 0, 1, 0)
blackBg.Position = UDim2.new(0, 0, 0, 0)
blackBg.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
blackBg.BorderSizePixel = 0
blackBg.ZIndex = 100
blackBg.Parent = introGui

-- Subtle scanline overlay
local scanline = Instance.new("Frame")
scanline.Size = UDim2.new(1, 0, 1, 0)
scanline.BackgroundColor3 = Color3.fromRGB(10, 0, 20)
scanline.BackgroundTransparency = 0.85
scanline.BorderSizePixel = 0
scanline.ZIndex = 101
scanline.Parent = blackBg

local introContainer = Instance.new("Frame")
introContainer.Size = UDim2.new(0, 400, 0, 80)
introContainer.Position = UDim2.new(0.5, -200, 0.5, -40)
introContainer.BackgroundTransparency = 1
introContainer.ZIndex = 102
introContainer.Parent = blackBg

local introLine = Instance.new("Frame")
introLine.Size = UDim2.new(0, 0, 0, 1)
introLine.Position = UDim2.new(0.5, 0, 0, 0)
introLine.BackgroundColor3 = Color3.fromRGB(130, 0, 255)
introLine.BorderSizePixel = 0
introLine.ZIndex = 103
introLine.Parent = introContainer

local introText = Instance.new("TextLabel")
introText.Size = UDim2.new(1, 0, 1, 0)
introText.BackgroundTransparency = 1
introText.Text = "made and coded by ethem"
introText.TextColor3 = Color3.fromRGB(255, 255, 255)
introText.TextSize = 22
introText.Font = Enum.Font.GothamBold
introText.TextTransparency = 1
introText.ZIndex = 103
introText.Parent = introContainer

local introSub = Instance.new("TextLabel")
introSub.Size = UDim2.new(1, 0, 0, 20)
introSub.Position = UDim2.new(0, 0, 1, 8)
introSub.BackgroundTransparency = 1
introSub.Text = "ETHEM HUB  v1.0"
introSub.TextColor3 = Color3.fromRGB(130, 0, 255)
introSub.TextSize = 11
introSub.Font = Enum.Font.Gotham
introSub.TextTransparency = 1
introSub.ZIndex = 103
introSub.Parent = introContainer

-- â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•
--              MAIN FRAME (hidden at start)
-- â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•

local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.new(0, 400, 0, 540)
MainFrame.Position = UDim2.new(0.5, -200, 0.5, -270)
MainFrame.BackgroundColor3 = Color3.fromRGB(8, 8, 10)
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Visible = false
MainFrame.Parent = ScreenGui

local mainCorner = Instance.new("UICorner")
mainCorner.CornerRadius = UDim.new(0, 12)
mainCorner.Parent = MainFrame

-- Thin purple border
local mainStroke = Instance.new("UIStroke")
mainStroke.Color = Color3.fromRGB(100, 0, 200)
mainStroke.Thickness = 1
mainStroke.Parent = MainFrame

-- Subtle inner gradient
local mainGrad = Instance.new("UIGradient")
mainGrad.Color = ColorSequence.new({
	ColorSequenceKeypoint.new(0, Color3.fromRGB(14, 8, 24)),
	ColorSequenceKeypoint.new(1, Color3.fromRGB(6, 6, 8)),
})
mainGrad.Rotation = 135
mainGrad.Parent = MainFrame

-- Pulsing border glow
task.spawn(function()
	while MainFrame.Parent do
		TweenService:Create(mainStroke, TweenInfo.new(2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {Transparency = 0.65}):Play()
		task.wait(2)
		TweenService:Create(mainStroke, TweenInfo.new(2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {Transparency = 0}):Play()
		task.wait(2)
	end
end)

-- â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•
--              TITLE BAR
-- â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•

local TitleBar = Instance.new("Frame")
TitleBar.Name = "TitleBar"
TitleBar.Size = UDim2.new(1, 0, 0, 48)
TitleBar.BackgroundColor3 = Color3.fromRGB(10, 10, 14)
TitleBar.BorderSizePixel = 0
TitleBar.Parent = MainFrame

local titleCorner = Instance.new("UICorner")
titleCorner.CornerRadius = UDim.new(0, 12)
titleCorner.Parent = TitleBar

local titleFix = Instance.new("Frame")
titleFix.Size = UDim2.new(1, 0, 0.5, 0)
titleFix.Position = UDim2.new(0, 0, 0.5, 0)
titleFix.BackgroundColor3 = Color3.fromRGB(10, 10, 14)
titleFix.BorderSizePixel = 0
titleFix.Parent = TitleBar

-- Accent line under title bar
local accentLine = Instance.new("Frame")
accentLine.Size = UDim2.new(1, 0, 0, 1)
accentLine.Position = UDim2.new(0, 0, 1, -1)
accentLine.BackgroundColor3 = Color3.fromRGB(100, 0, 200)
accentLine.BorderSizePixel = 0
accentLine.Parent = TitleBar

local accentGrad = Instance.new("UIGradient")
accentGrad.Color = ColorSequence.new({
	ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 0, 0)),
	ColorSequenceKeypoint.new(0.3, Color3.fromRGB(130, 0, 255)),
	ColorSequenceKeypoint.new(0.7, Color3.fromRGB(130, 0, 255)),
	ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 0, 0)),
})
accentGrad.Parent = accentLine

-- Logo dot
local logoDot = Instance.new("Frame")
logoDot.Size = UDim2.new(0, 7, 0, 7)
logoDot.Position = UDim2.new(0, 16, 0.5, -3)
logoDot.BackgroundColor3 = Color3.fromRGB(130, 0, 255)
logoDot.BorderSizePixel = 0
logoDot.Parent = TitleBar
local ldCorner = Instance.new("UICorner"); ldCorner.CornerRadius = UDim.new(1,0); ldCorner.Parent = logoDot

local TitleLabel = Instance.new("TextLabel")
TitleLabel.Size = UDim2.new(0.6, 0, 1, 0)
TitleLabel.Position = UDim2.new(0, 30, 0, 0)
TitleLabel.BackgroundTransparency = 1
TitleLabel.Text = "ETHEM HUB"
TitleLabel.TextColor3 = Color3.fromRGB(240, 240, 245)
TitleLabel.TextSize = 15
TitleLabel.Font = Enum.Font.GothamBold
TitleLabel.TextXAlignment = Enum.TextXAlignment.Left
TitleLabel.Parent = TitleBar

local Watermark = Instance.new("TextLabel")
Watermark.Size = UDim2.new(0, 90, 0, 18)
Watermark.Position = UDim2.new(1, -130, 0.5, -9)
Watermark.BackgroundTransparency = 1
Watermark.Text = "by ethem"
Watermark.TextColor3 = Color3.fromRGB(80, 80, 100)
Watermark.TextSize = 11
Watermark.Font = Enum.Font.Gotham
Watermark.Parent = TitleBar

-- Minimize button (âˆ’)
local CloseBtn = Instance.new("TextButton")
CloseBtn.Size = UDim2.new(0, 28, 0, 28)
CloseBtn.Position = UDim2.new(1, -38, 0.5, -14)
CloseBtn.BackgroundColor3 = Color3.fromRGB(20, 20, 26)
CloseBtn.Text = "-"
CloseBtn.TextColor3 = Color3.fromRGB(130, 0, 255)
CloseBtn.TextSize = 20
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.BorderSizePixel = 0
CloseBtn.Parent = TitleBar
local closeCorner = Instance.new("UICorner"); closeCorner.CornerRadius = UDim.new(0, 7); closeCorner.Parent = CloseBtn
local closeStroke = Instance.new("UIStroke"); closeStroke.Color = Color3.fromRGB(60, 0, 120); closeStroke.Thickness = 1; closeStroke.Parent = CloseBtn

CloseBtn.MouseEnter:Connect(function()
	TweenService:Create(CloseBtn, TweenInfo.new(0.15), {BackgroundColor3 = Color3.fromRGB(35, 10, 55)}):Play()
end)
CloseBtn.MouseLeave:Connect(function()
	TweenService:Create(CloseBtn, TweenInfo.new(0.15), {BackgroundColor3 = Color3.fromRGB(20, 20, 26)}):Play()
end)

-- â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•
--        STAR REOPEN BUTTON (draggable)
-- â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•

local StarBtn = Instance.new("TextButton")
StarBtn.Name = "StarReopen"
StarBtn.Size = UDim2.new(0, 48, 0, 48)
StarBtn.Position = UDim2.new(0, 20, 0.5, -24)
StarBtn.BackgroundColor3 = Color3.fromRGB(10, 10, 14)
StarBtn.Text = "*"
StarBtn.TextColor3 = Color3.fromRGB(130, 0, 255)
StarBtn.TextSize = 22
StarBtn.Font = Enum.Font.GothamBold
StarBtn.BorderSizePixel = 0
StarBtn.Visible = false
StarBtn.Active = true
StarBtn.ZIndex = 10
StarBtn.Parent = ScreenGui

local starCorner = Instance.new("UICorner"); starCorner.CornerRadius = UDim.new(0, 12); starCorner.Parent = StarBtn
local starStroke = Instance.new("UIStroke"); starStroke.Color = Color3.fromRGB(100, 0, 200); starStroke.Thickness = 1; starStroke.Parent = StarBtn

local starLabel = Instance.new("TextLabel")
starLabel.Size = UDim2.new(1, 0, 0, 12)
starLabel.Position = UDim2.new(0, 0, 1, 4)
starLabel.BackgroundTransparency = 1
starLabel.Text = "ETHEM HUB"
starLabel.TextColor3 = Color3.fromRGB(60, 60, 80)
starLabel.TextSize = 8
starLabel.Font = Enum.Font.Gotham
starLabel.Parent = StarBtn

task.spawn(function()
	while StarBtn.Parent do
		if StarBtn.Visible then
			TweenService:Create(starStroke, TweenInfo.new(1.2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {Transparency = 0.7}):Play()
			task.wait(1.2)
			TweenService:Create(starStroke, TweenInfo.new(1.2, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {Transparency = 0}):Play()
			task.wait(1.2)
		else
			task.wait(0.3)
		end
	end
end)

StarBtn.MouseEnter:Connect(function()
	TweenService:Create(StarBtn, TweenInfo.new(0.15), {BackgroundColor3 = Color3.fromRGB(20, 10, 35)}):Play()
	TweenService:Create(StarBtn, TweenInfo.new(0.15), {TextColor3 = Color3.fromRGB(170, 60, 255)}):Play()
end)
StarBtn.MouseLeave:Connect(function()
	TweenService:Create(StarBtn, TweenInfo.new(0.15), {BackgroundColor3 = Color3.fromRGB(10, 10, 14)}):Play()
	TweenService:Create(StarBtn, TweenInfo.new(0.15), {TextColor3 = Color3.fromRGB(130, 0, 255)}):Play()
end)

-- Drag star button
local starDragging = false
local starDragStart, starStartPos, starDragInput2
StarBtn.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 then
		starDragging = false
		starDragStart = input.Position
		starStartPos = StarBtn.Position
	end
end)
StarBtn.InputChanged:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseMovement and starDragStart then
		starDragInput2 = input
		local delta = input.Position - starDragStart
		if delta.Magnitude > 5 then
			starDragging = true
			StarBtn.Position = UDim2.new(starStartPos.X.Scale, starStartPos.X.Offset + delta.X, starStartPos.Y.Scale, starStartPos.Y.Offset + delta.Y)
		end
	end
end)
StarBtn.InputEnded:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 then
		if not starDragging then
			StarBtn.Visible = false
			MainFrame.Size = UDim2.new(0, 0, 0, 0)
			MainFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
			MainFrame.Visible = true
			TweenService:Create(MainFrame, TweenInfo.new(0.4, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
				Size = UDim2.new(0, 400, 0, 540),
				Position = UDim2.new(0.5, -200, 0.5, -270),
			}):Play()
		end
		starDragging = false
		starDragStart = nil
	end
end)

-- Open / close functions
local function closeGUI()
	TweenService:Create(MainFrame, TweenInfo.new(0.25, Enum.EasingStyle.Quint, Enum.EasingDirection.In), {
		Size = UDim2.new(0, 400, 0, 0),
		Position = UDim2.new(0.5, -200, 0.5, -270),
	}):Play()
	task.delay(0.27, function()
		MainFrame.Visible = false
		StarBtn.Visible = true
	end)
end

local function openGUI()
	StarBtn.Visible = false
	MainFrame.Size = UDim2.new(0, 400, 0, 0)
	MainFrame.Position = UDim2.new(0.5, -200, 0.5, -270)
	MainFrame.Visible = true
	TweenService:Create(MainFrame, TweenInfo.new(0.4, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
		Size = UDim2.new(0, 400, 0, 540),
	}):Play()
end

CloseBtn.MouseButton1Click:Connect(closeGUI)

-- â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•
--              SCROLL FRAME
-- â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•

local ScrollFrame = Instance.new("ScrollingFrame")
ScrollFrame.Size = UDim2.new(1, -24, 1, -62)
ScrollFrame.Position = UDim2.new(0, 12, 0, 52)
ScrollFrame.BackgroundTransparency = 1
ScrollFrame.BorderSizePixel = 0
ScrollFrame.ScrollBarThickness = 2
ScrollFrame.ScrollBarImageColor3 = Color3.fromRGB(100, 0, 200)
ScrollFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
ScrollFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y
ScrollFrame.Parent = MainFrame

local UIListLayout = Instance.new("UIListLayout")
UIListLayout.Padding = UDim.new(0, 6)
UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
UIListLayout.Parent = ScrollFrame

local layoutOrder = 0
local function nextLayoutOrder()
	layoutOrder += 1
	return layoutOrder
end

-- â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•
--              DRAG MAIN FRAME
-- â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•

local dragging, dragInput, dragStart, startPos
TitleBar.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 then
		dragging = true; dragStart = input.Position; startPos = MainFrame.Position
		input.Changed:Connect(function()
			if input.UserInputState == Enum.UserInputState.End then dragging = false end
		end)
	end
end)
TitleBar.InputChanged:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseMovement then dragInput = input end
end)
UserInputService.InputChanged:Connect(function(input)
	if input == dragInput and dragging then
		local delta = input.Position - dragStart
		MainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
	end
end)

-- â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•
--         CURSOR SPARKLES
-- â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•

local sparkleColors = {
	Color3.fromRGB(110, 0, 220),
	Color3.fromRGB(150, 50, 255),
	Color3.fromRGB(200, 180, 255),
	Color3.fromRGB(80, 0, 160),
}
local function spawnSparkle(x, y)
	local s = Instance.new("Frame")
	s.Size = UDim2.new(0, math.random(3, 7), 0, math.random(3, 7))
	s.Position = UDim2.new(0, x + math.random(-14, 14), 0, y + math.random(-14, 14))
	s.BackgroundColor3 = sparkleColors[math.random(1, #sparkleColors)]
	s.BorderSizePixel = 0; s.ZIndex = 200
	local sc = Instance.new("UICorner"); sc.CornerRadius = UDim.new(1, 0); sc.Parent = s
	s.Parent = ScreenGui
	TweenService:Create(s, TweenInfo.new(0.45, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
		Position = UDim2.new(0, x + math.random(-30, 30), 0, y + math.random(-30, 30)),
		BackgroundTransparency = 1, Size = UDim2.new(0, 1, 0, 1)
	}):Play()
	task.delay(0.45, function() s:Destroy() end)
end
local lastSparkle = 0
MainFrame.MouseMoved:Connect(function(x, y)
	local now = tick()
	if now - lastSparkle > 0.045 then
		lastSparkle = now
		for _ = 1, 2 do spawnSparkle(x, y) end
	end
end)

-- â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•
--           BUTTON FACTORIES
-- â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•

local function makeToggleButton(label, parent)
	local btn = Instance.new("TextButton")
	btn.Size = UDim2.new(1, 0, 0, 40)
	btn.BackgroundColor3 = Color3.fromRGB(13, 13, 17)
	btn.BorderSizePixel = 0
	btn.LayoutOrder = nextLayoutOrder()
	btn.Text = ""
	btn.Parent = parent

	local btnCorner = Instance.new("UICorner"); btnCorner.CornerRadius = UDim.new(0, 8); btnCorner.Parent = btn
	local btnStroke = Instance.new("UIStroke"); btnStroke.Color = Color3.fromRGB(35, 35, 50); btnStroke.Thickness = 1; btnStroke.Parent = btn

	-- Left accent bar
	local accent = Instance.new("Frame")
	accent.Size = UDim2.new(0, 2, 0.55, 0)
	accent.Position = UDim2.new(0, 10, 0.5, 0)
	accent.AnchorPoint = Vector2.new(0, 0.5)
	accent.BackgroundColor3 = Color3.fromRGB(100, 0, 200)
	accent.BorderSizePixel = 0
	accent.Parent = btn
	local ac = Instance.new("UICorner"); ac.CornerRadius = UDim.new(1, 0); ac.Parent = accent

	local nameLabel = Instance.new("TextLabel")
	nameLabel.Size = UDim2.new(0.7, 0, 1, 0)
	nameLabel.Position = UDim2.new(0, 22, 0, 0)
	nameLabel.BackgroundTransparency = 1
	nameLabel.Text = label
	nameLabel.TextColor3 = Color3.fromRGB(190, 190, 200)
	nameLabel.TextSize = 13
	nameLabel.Font = Enum.Font.GothamBold
	nameLabel.TextXAlignment = Enum.TextXAlignment.Left
	nameLabel.Parent = btn

	local statusDot = Instance.new("Frame")
	statusDot.Size = UDim2.new(0, 7, 0, 7)
	statusDot.Position = UDim2.new(1, -18, 0.5, -3)
	statusDot.BackgroundColor3 = Color3.fromRGB(40, 40, 55)
	statusDot.BorderSizePixel = 0
	statusDot.Parent = btn
	local sdc = Instance.new("UICorner"); sdc.CornerRadius = UDim.new(1, 0); sdc.Parent = statusDot

	local enabled = false

	btn.MouseEnter:Connect(function()
		TweenService:Create(btn, TweenInfo.new(0.15), {BackgroundColor3 = Color3.fromRGB(20, 18, 28)}):Play()
		TweenService:Create(btnStroke, TweenInfo.new(0.15), {Color = Color3.fromRGB(80, 0, 160)}):Play()
	end)
	btn.MouseLeave:Connect(function()
		if not enabled then
			TweenService:Create(btn, TweenInfo.new(0.15), {BackgroundColor3 = Color3.fromRGB(13, 13, 17)}):Play()
			TweenService:Create(btnStroke, TweenInfo.new(0.15), {Color = Color3.fromRGB(35, 35, 50)}):Play()
		end
	end)

	local function setOn()
		enabled = true
		TweenService:Create(btn, TweenInfo.new(0.15), {BackgroundColor3 = Color3.fromRGB(18, 10, 32)}):Play()
		TweenService:Create(btnStroke, TweenInfo.new(0.15), {Color = Color3.fromRGB(110, 0, 220)}):Play()
		TweenService:Create(accent, TweenInfo.new(0.15), {BackgroundColor3 = Color3.fromRGB(130, 0, 255)}):Play()
		TweenService:Create(nameLabel, TweenInfo.new(0.15), {TextColor3 = Color3.fromRGB(220, 200, 255)}):Play()
		TweenService:Create(statusDot, TweenInfo.new(0.15), {BackgroundColor3 = Color3.fromRGB(120, 0, 240)}):Play()
	end
	local function setOff()
		enabled = false
		TweenService:Create(btn, TweenInfo.new(0.15), {BackgroundColor3 = Color3.fromRGB(13, 13, 17)}):Play()
		TweenService:Create(btnStroke, TweenInfo.new(0.15), {Color = Color3.fromRGB(35, 35, 50)}):Play()
		TweenService:Create(accent, TweenInfo.new(0.15), {BackgroundColor3 = Color3.fromRGB(100, 0, 200)}):Play()
		TweenService:Create(nameLabel, TweenInfo.new(0.15), {TextColor3 = Color3.fromRGB(190, 190, 200)}):Play()
		TweenService:Create(statusDot, TweenInfo.new(0.15), {BackgroundColor3 = Color3.fromRGB(40, 40, 55)}):Play()
	end

	return btn, btnStroke, function() return enabled end, function(v) if v then setOn() else setOff() end end
end

local function makeStepper(parent, labelText, default, minVal, maxVal, step)
	local frame = Instance.new("Frame")
	frame.Size = UDim2.new(1, 0, 0, 40)
	frame.BackgroundColor3 = Color3.fromRGB(13, 13, 17)
	frame.BorderSizePixel = 0
	frame.LayoutOrder = nextLayoutOrder()
	frame.Parent = parent
	local fc = Instance.new("UICorner"); fc.CornerRadius = UDim.new(0, 8); fc.Parent = frame
	local fs = Instance.new("UIStroke"); fs.Color = Color3.fromRGB(35, 35, 50); fs.Thickness = 1; fs.Parent = frame

	local accent = Instance.new("Frame")
	accent.Size = UDim2.new(0, 2, 0.55, 0); accent.Position = UDim2.new(0, 10, 0.5, 0)
	accent.AnchorPoint = Vector2.new(0, 0.5); accent.BackgroundColor3 = Color3.fromRGB(100, 0, 200)
	accent.BorderSizePixel = 0; accent.Parent = frame
	local ac = Instance.new("UICorner"); ac.CornerRadius = UDim.new(1, 0); ac.Parent = accent

	local label = Instance.new("TextLabel")
	label.Size = UDim2.new(0.48, 0, 1, 0); label.Position = UDim2.new(0, 22, 0, 0)
	label.BackgroundTransparency = 1
	label.Text = string.format("%s: %s", labelText, tostring(default))
	label.TextColor3 = Color3.fromRGB(215, 205, 230); label.TextSize = 13
	label.Font = Enum.Font.GothamBold; label.TextXAlignment = Enum.TextXAlignment.Left
	label.TextTruncate = Enum.TextTruncate.AtEnd
	label.Parent = frame

	local minus = Instance.new("TextButton")
	minus.Size = UDim2.new(0, 28, 0, 24); minus.Position = UDim2.new(1, -66, 0.5, -12)
	minus.BackgroundColor3 = Color3.fromRGB(20, 20, 26); minus.Text = "-"
	minus.TextColor3 = Color3.fromRGB(130, 0, 255); minus.TextSize = 18
	minus.Font = Enum.Font.GothamBold; minus.BorderSizePixel = 0; minus.Parent = frame
	local mc = Instance.new("UICorner"); mc.CornerRadius = UDim.new(0, 6); mc.Parent = minus
	local ms = Instance.new("UIStroke"); ms.Color = Color3.fromRGB(60, 0, 120); ms.Thickness = 1; ms.Parent = minus

	local plus = Instance.new("TextButton")
	plus.Size = UDim2.new(0, 28, 0, 24); plus.Position = UDim2.new(1, -32, 0.5, -12)
	plus.BackgroundColor3 = Color3.fromRGB(20, 20, 26); plus.Text = "+"
	plus.TextColor3 = Color3.fromRGB(130, 0, 255); plus.TextSize = 18
	plus.Font = Enum.Font.GothamBold; plus.BorderSizePixel = 0; plus.Parent = frame
	local pc = Instance.new("UICorner"); pc.CornerRadius = UDim.new(0, 6); pc.Parent = plus
	local ps = Instance.new("UIStroke"); ps.Color = Color3.fromRGB(60, 0, 120); ps.Thickness = 1; ps.Parent = plus

	local value = default
	local function refresh()
		label.Text = string.format("%s: %s", labelText, tostring(value))
	end
	minus.MouseButton1Click:Connect(function()
		value = math.max(minVal, value - step)
		refresh()
	end)
	plus.MouseButton1Click:Connect(function()
		value = math.min(maxVal, value + step)
		refresh()
	end)
	return frame, function() return value end
end

local function makeActionBtn(parent, label)
	local btn = Instance.new("TextButton")
	btn.Size = UDim2.new(1, 0, 0, 32)
	btn.BackgroundColor3 = Color3.fromRGB(60, 0, 120)
	btn.Text = label
	btn.TextColor3 = Color3.fromRGB(210, 180, 255)
	btn.TextSize = 12
	btn.Font = Enum.Font.GothamBold
	btn.BorderSizePixel = 0
	btn.LayoutOrder = nextLayoutOrder()
	btn.Parent = parent
	local bc = Instance.new("UICorner"); bc.CornerRadius = UDim.new(0, 8); bc.Parent = btn
	local bs = Instance.new("UIStroke"); bs.Color = Color3.fromRGB(100, 0, 200); bs.Thickness = 1; bs.Parent = btn
	btn.MouseEnter:Connect(function()
		TweenService:Create(btn, TweenInfo.new(0.15), {BackgroundColor3 = Color3.fromRGB(80, 0, 160)}):Play()
	end)
	btn.MouseLeave:Connect(function()
		TweenService:Create(btn, TweenInfo.new(0.15), {BackgroundColor3 = Color3.fromRGB(60, 0, 120)}):Play()
	end)
	return btn
end

-- Section label
local function makeSection(parent, text)
	local lbl = Instance.new("TextLabel")
	lbl.Size = UDim2.new(1, 0, 0, 22)
	lbl.BackgroundTransparency = 1
	lbl.LayoutOrder = nextLayoutOrder()
	lbl.Text = text
	lbl.TextColor3 = Color3.fromRGB(70, 70, 95)
	lbl.TextSize = 10
	lbl.Font = Enum.Font.Gotham
	lbl.TextXAlignment = Enum.TextXAlignment.Left
	lbl.Parent = parent
	return lbl
end

-- â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•
--           FEATURE STATES
-- â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•

local flyEnabled, noclipEnabled, espEnabled, godmodeEnabled, aimbotEnabled = false, false, false, false, false
local fullbrightEnabled, invisibleEnabled, forcefieldEnabled = false, false, false
local savedLighting = {}
local flyBodyVelocity, flyBodyGyro
local espFolder = Instance.new("Folder"); espFolder.Name = "ESPFolder"; espFolder.Parent = Workspace
local espConnections = {}

-- â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•
--           MOVEMENT
-- â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•

makeSection(ScrollFrame, "  ADMIN SANDBOX")

local fullbrightBtn, _, _, fullbrightSet = makeToggleButton("FULLBRIGHT", ScrollFrame)
fullbrightBtn.MouseButton1Click:Connect(function()
	fullbrightEnabled = not fullbrightEnabled; fullbrightSet(fullbrightEnabled)
	local lighting = game:GetService("Lighting")
	if fullbrightEnabled then
		savedLighting.Brightness = lighting.Brightness
		savedLighting.ClockTime = lighting.ClockTime
		savedLighting.FogEnd = lighting.FogEnd
		savedLighting.Ambient = lighting.Ambient
		lighting.Brightness = 3
		lighting.ClockTime = 14
		lighting.FogEnd = 100000
		lighting.Ambient = Color3.fromRGB(255, 255, 255)
	else
		lighting.Brightness = savedLighting.Brightness or 1
		lighting.ClockTime = savedLighting.ClockTime or 14
		lighting.FogEnd = savedLighting.FogEnd or 100000
		lighting.Ambient = savedLighting.Ambient or Color3.fromRGB(128, 128, 128)
	end
end)

local invisBtn, _, _, invisSet = makeToggleButton("INVISIBLE", ScrollFrame)
invisBtn.MouseButton1Click:Connect(function()
	invisibleEnabled = not invisibleEnabled; invisSet(invisibleEnabled)
	character = player.Character
	if character then
		for _, part in ipairs(character:GetDescendants()) do
			if part:IsA("BasePart") and part.Name ~= "HumanoidRootPart" then
				part.Transparency = invisibleEnabled and 1 or 0
			elseif part:IsA("Decal") then
				part.Transparency = invisibleEnabled and 1 or 0
			end
		end
	end
end)

local forceBtn, _, _, forceSet = makeToggleButton("FORCEFIELD", ScrollFrame)
forceBtn.MouseButton1Click:Connect(function()
	forcefieldEnabled = not forcefieldEnabled; forceSet(forcefieldEnabled)
	character = player.Character
	if character then
		local existing = character:FindFirstChild("AdminSandboxForceField")
		if forcefieldEnabled and not existing then
			local ff = Instance.new("ForceField")
			ff.Name = "AdminSandboxForceField"
			ff.Visible = true
			ff.Parent = character
		elseif not forcefieldEnabled and existing then
			existing:Destroy()
		end
	end
end)
makeSection(ScrollFrame, "  MOVEMENT")

local flyBtn, _, flyGet, flySet = makeToggleButton("FLY", ScrollFrame)
flyBtn.MouseButton1Click:Connect(function()
	flyEnabled = not flyEnabled; flySet(flyEnabled)
	if flyEnabled then
		character = player.Character
		local hrp = character and character:FindFirstChild("HumanoidRootPart")
		if hrp then
			flyBodyVelocity = Instance.new("BodyVelocity"); flyBodyVelocity.MaxForce = Vector3.new(100000,100000,100000); flyBodyVelocity.Parent = hrp
			flyBodyGyro = Instance.new("BodyGyro"); flyBodyGyro.MaxTorque = Vector3.new(100000,100000,100000); flyBodyGyro.P = 10000; flyBodyGyro.Parent = hrp
		end
	else
		if flyBodyVelocity then flyBodyVelocity:Destroy() end
		if flyBodyGyro then flyBodyGyro:Destroy() end
	end
end)
RunService.RenderStepped:Connect(function()
	if flyEnabled then
		character = player.Character
		local hrp = character and character:FindFirstChild("HumanoidRootPart")
		if hrp and flyBodyVelocity and flyBodyGyro then
			local cf = camera.CFrame; local dir = Vector3.new(0,0,0)
			if UserInputService:IsKeyDown(Enum.KeyCode.W) then dir += cf.LookVector end
			if UserInputService:IsKeyDown(Enum.KeyCode.S) then dir -= cf.LookVector end
			if UserInputService:IsKeyDown(Enum.KeyCode.A) then dir -= cf.RightVector end
			if UserInputService:IsKeyDown(Enum.KeyCode.D) then dir += cf.RightVector end
			if UserInputService:IsKeyDown(Enum.KeyCode.Space) then dir += Vector3.new(0,1,0) end
			if UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then dir -= Vector3.new(0,1,0) end
			flyBodyVelocity.Velocity = dir * 50
			flyBodyGyro.CFrame = cf
		end
	end
end)

local noclipBtn, _, _, noclipSet = makeToggleButton("NOCLIP", ScrollFrame)
noclipBtn.MouseButton1Click:Connect(function()
	noclipEnabled = not noclipEnabled; noclipSet(noclipEnabled)
	if not noclipEnabled then
		character = player.Character
		if character then for _, v in ipairs(character:GetDescendants()) do if v:IsA("BasePart") then v.CanCollide = true end end end
	end
end)
RunService.Stepped:Connect(function()
	if noclipEnabled then
		character = player.Character
		if character then for _, v in ipairs(character:GetDescendants()) do if v:IsA("BasePart") then v.CanCollide = false end end end
	end
end)

-- Speed
local _, speedGet = makeStepper(ScrollFrame, "SPEED", 16, 1, 300, 4)
local speedApply = makeActionBtn(ScrollFrame, "APPLY SPEED")
speedApply.MouseButton1Click:Connect(function()
	character = player.Character
	local hum = character and character:FindFirstChildOfClass("Humanoid")
	if hum then hum.WalkSpeed = speedGet() end
end)

-- Jump
local _, jumpGet = makeStepper(ScrollFrame, "JUMP POWER", 50, 0, 500, 10)
local jumpApply = makeActionBtn(ScrollFrame, "APPLY JUMP POWER")
jumpApply.MouseButton1Click:Connect(function()
	character = player.Character
	local hum = character and character:FindFirstChildOfClass("Humanoid")
	if hum then hum.JumpPower = jumpGet() end
end)

-- â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•
--           COMBAT
-- â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•

makeSection(ScrollFrame, "  COMBAT")

-- Hitbox
local _, hitboxGet = makeStepper(ScrollFrame, "HITBOX SIZE", 4, 1, 30, 1)
local hitboxApply = makeActionBtn(ScrollFrame, "APPLY HITBOX")
hitboxApply.MouseButton1Click:Connect(function()
	character = player.Character
	local hrp = character and character:FindFirstChild("HumanoidRootPart")
	if hrp then local s = hitboxGet(); hrp.Size = Vector3.new(s, s, s) end
end)

-- Godmode
local godBtn, _, _, godSet = makeToggleButton("GODMODE", ScrollFrame)
godBtn.MouseButton1Click:Connect(function()
	godmodeEnabled = not godmodeEnabled; godSet(godmodeEnabled)
	character = player.Character
	local hum = character and character:FindFirstChildOfClass("Humanoid")
	if hum then
		hum.MaxHealth = godmodeEnabled and math.huge or 100
		if godmodeEnabled then hum.Health = math.huge end
	end
end)
RunService.Heartbeat:Connect(function()
	if godmodeEnabled then
		character = player.Character
		local hum = character and character:FindFirstChildOfClass("Humanoid")
		if hum and hum.Health < hum.MaxHealth then hum.Health = hum.MaxHealth end
	end
end)

-- Aimbot
local aimbotBtn, _, _, aimbotSet = makeToggleButton("AIMBOT", ScrollFrame)

local aimbotWidget = Instance.new("Frame")
aimbotWidget.Size = UDim2.new(0, 120, 0, 56); aimbotWidget.Position = UDim2.new(0, 24, 0.5, 0)
aimbotWidget.BackgroundColor3 = Color3.fromRGB(10, 10, 14); aimbotWidget.BorderSizePixel = 0
aimbotWidget.Visible = false; aimbotWidget.Active = true; aimbotWidget.Parent = ScreenGui
local awc = Instance.new("UICorner"); awc.CornerRadius = UDim.new(0, 10); awc.Parent = aimbotWidget
local awStroke = Instance.new("UIStroke"); awStroke.Color = Color3.fromRGB(100, 0, 200); awStroke.Thickness = 1; awStroke.Parent = aimbotWidget

local awDot = Instance.new("Frame"); awDot.Size = UDim2.new(0, 6, 0, 6); awDot.Position = UDim2.new(0, 12, 0.5, -3)
awDot.BackgroundColor3 = Color3.fromRGB(120, 0, 240); awDot.BorderSizePixel = 0; awDot.Parent = aimbotWidget
local awdc = Instance.new("UICorner"); awdc.CornerRadius = UDim.new(1,0); awdc.Parent = awDot

local awLabel = Instance.new("TextLabel"); awLabel.Size = UDim2.new(1,-24,0.55,0); awLabel.Position = UDim2.new(0,26,0,0)
awLabel.BackgroundTransparency = 1; awLabel.Text = "AIMBOT"; awLabel.TextColor3 = Color3.fromRGB(200,180,255)
awLabel.TextSize = 12; awLabel.Font = Enum.Font.GothamBold; awLabel.TextXAlignment = Enum.TextXAlignment.Left

local awSub = Instance.new("TextLabel"); awSub.Size = UDim2.new(1,-24,0.45,0); awSub.Position = UDim2.new(0,26,0.55,0)
awSub.BackgroundTransparency = 1; awSub.Text = "by ethem"; awSub.TextColor3 = Color3.fromRGB(60,60,85)
awSub.TextSize = 9; awSub.Font = Enum.Font.Gotham; awSub.TextXAlignment = Enum.TextXAlignment.Left

task.spawn(function() while true do
	TweenService:Create(awStroke, TweenInfo.new(1.5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {Transparency=0.7}):Play(); task.wait(1.5)
	TweenService:Create(awStroke, TweenInfo.new(1.5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {Transparency=0}):Play(); task.wait(1.5)
end end)

local awDrag=false; local awDragInput2, awDragStart2, awStart2
aimbotWidget.InputBegan:Connect(function(i)
	if i.UserInputType==Enum.UserInputType.MouseButton1 then awDrag=true; awDragStart2=i.Position; awStart2=aimbotWidget.Position
		i.Changed:Connect(function() if i.UserInputState==Enum.UserInputState.End then awDrag=false end end) end end)
aimbotWidget.InputChanged:Connect(function(i) if i.UserInputType==Enum.UserInputType.MouseMovement then awDragInput2=i end end)
UserInputService.InputChanged:Connect(function(i)
	if i==awDragInput2 and awDrag then local d=i.Position-awDragStart2
		aimbotWidget.Position=UDim2.new(awStart2.X.Scale,awStart2.X.Offset+d.X,awStart2.Y.Scale,awStart2.Y.Offset+d.Y) end end)

local function getNearestPlayer()
	local nearest, dist = nil, math.huge
	local myHRP = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
	if not myHRP then return nil end
	for _, p in ipairs(Players:GetPlayers()) do
		if p ~= player and p.Character then
			local hrp = p.Character:FindFirstChild("HumanoidRootPart")
			if hrp then local d=(hrp.Position-myHRP.Position).Magnitude; if d<dist then dist=d; nearest=p end end
		end
	end
	return nearest
end

aimbotBtn.MouseButton1Click:Connect(function()
	aimbotEnabled = not aimbotEnabled; aimbotSet(aimbotEnabled); aimbotWidget.Visible = aimbotEnabled
end)
RunService.RenderStepped:Connect(function()
	if aimbotEnabled then
		local target = getNearestPlayer()
		if target and target.Character then
			local hrp = target.Character:FindFirstChild("HumanoidRootPart")
			if hrp then camera.CFrame = CFrame.new(camera.CFrame.Position, hrp.Position) end
		end
	end
end)

-- â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•
--           VISUAL
-- â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•

makeSection(ScrollFrame, "  VISUAL")

local espBtn, _, _, espSet = makeToggleButton("ESP", ScrollFrame)
local function clearESP() for _, v in ipairs(espFolder:GetChildren()) do v:Destroy() end end
local function createESP(target)
	local targetChar = target.Character; if not targetChar then return end
	local hrp = targetChar:FindFirstChild("HumanoidRootPart"); if not hrp then return end
	local bb = Instance.new("BillboardGui"); bb.Name=target.Name.."_ESP"; bb.Adornee=hrp
	bb.Size=UDim2.new(0,110,0,150); bb.AlwaysOnTop=true; bb.Parent=espFolder
	local box=Instance.new("Frame"); box.Size=UDim2.new(1,0,1,0); box.BackgroundTransparency=1; box.BorderSizePixel=0; box.Parent=bb
	local bs=Instance.new("UIStroke"); bs.Color=Color3.fromRGB(110,0,220); bs.Thickness=1.5; bs.Parent=box
	local nl=Instance.new("TextLabel"); nl.Size=UDim2.new(1,0,0,18); nl.Position=UDim2.new(0,0,-0.14,0)
	nl.BackgroundTransparency=1; nl.Text=target.Name; nl.TextColor3=Color3.fromRGB(180,140,255)
	nl.TextSize=11; nl.Font=Enum.Font.GothamBold; nl.Parent=bb
	local function makeLine(parent, sx,sy,px,py)
		local l=Instance.new("Frame"); l.Size=UDim2.new(sx,0,sy,0); l.Position=UDim2.new(px,0,py,0)
		l.BackgroundColor3=Color3.fromRGB(130,0,255); l.BorderSizePixel=0; l.Parent=parent end
	makeLine(bb, 0,4, 0.05,0,0.5,-2) -- head dot (approx)
	makeLine(bb, 0,2, 0.02,0, 0.5,0); makeLine(bb, 0,0.35, 0.02,0, 0.5,0)
end
espBtn.MouseButton1Click:Connect(function()
	espEnabled = not espEnabled; espSet(espEnabled)
	if espEnabled then
		for _, p in ipairs(Players:GetPlayers()) do if p~=player then createESP(p) end end
		table.insert(espConnections, Players.PlayerAdded:Connect(function(p) createESP(p) end))
		table.insert(espConnections, Players.PlayerRemoving:Connect(function(p) local e=espFolder:FindFirstChild(p.Name.."_ESP"); if e then e:Destroy() end end))
	else clearESP(); for _,c in ipairs(espConnections) do c:Disconnect() end; espConnections={} end
end)

-- â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•
--           TOOLS
-- â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•

makeSection(ScrollFrame, "  TOOLS")

local teleToolBtn, _, _, _ = makeToggleButton("TELEPORT TOOL", ScrollFrame)
teleToolBtn.MouseButton1Click:Connect(function()
	local tool=Instance.new("Tool"); tool.Name="TeleportTool"; tool.RequiresHandle=false; tool.ToolTip="Click to teleport"
	tool.Activated:Connect(function()
		local mouse = player:GetMouse()
		local hrp = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
		if hrp and mouse.Target then
			hrp.CFrame = CFrame.new(mouse.Hit.Position + Vector3.new(0, 3, 0))
		end
	end)
	tool.Parent=player.Backpack
	teleToolBtn:FindFirstChildOfClass("TextLabel").Text = "TOOL ADDED"
end)

-- Teleport to player
local tpFrame = Instance.new("Frame"); tpFrame.Size=UDim2.new(1,0,0,40); tpFrame.BackgroundColor3=Color3.fromRGB(13,13,17); tpFrame.BorderSizePixel=0; tpFrame.LayoutOrder=nextLayoutOrder(); tpFrame.Parent=ScrollFrame
local tpfc=Instance.new("UICorner"); tpfc.CornerRadius=UDim.new(0,8); tpfc.Parent=tpFrame
local tpfs=Instance.new("UIStroke"); tpfs.Color=Color3.fromRGB(35,35,50); tpfs.Thickness=1; tpfs.Parent=tpFrame
local tpAccent=Instance.new("Frame"); tpAccent.Size=UDim2.new(0,2,0.55,0); tpAccent.Position=UDim2.new(0,10,0.5,0); tpAccent.AnchorPoint=Vector2.new(0,0.5); tpAccent.BackgroundColor3=Color3.fromRGB(100,0,200); tpAccent.BorderSizePixel=0; tpAccent.Parent=tpFrame
local tpac=Instance.new("UICorner"); tpac.CornerRadius=UDim.new(1,0); tpac.Parent=tpAccent
local tpLabel=Instance.new("TextLabel"); tpLabel.Size=UDim2.new(0,70,1,0); tpLabel.Position=UDim2.new(0,22,0,0); tpLabel.BackgroundTransparency=1; tpLabel.Text="GOTO"; tpLabel.TextColor3=Color3.fromRGB(190,190,200); tpLabel.TextSize=12; tpLabel.Font=Enum.Font.GothamBold; tpLabel.TextXAlignment=Enum.TextXAlignment.Left; tpLabel.Parent=tpFrame
local tpInput=Instance.new("TextBox"); tpInput.Size=UDim2.new(0,130,0,25); tpInput.Position=UDim2.new(0,90,0.5,-12); tpInput.BackgroundColor3=Color3.fromRGB(18,18,24); tpInput.BorderSizePixel=0; tpInput.Text=""; tpInput.PlaceholderText="username..."; tpInput.PlaceholderColor3=Color3.fromRGB(55,55,75); tpInput.TextColor3=Color3.fromRGB(200,180,255); tpInput.TextSize=12; tpInput.Font=Enum.Font.Gotham; tpInput.ClearTextOnFocus=false; tpInput.Parent=tpFrame
local tpic=Instance.new("UICorner"); tpic.CornerRadius=UDim.new(0,6); tpic.Parent=tpInput
local tpis=Instance.new("UIStroke"); tpis.Color=Color3.fromRGB(55,0,110); tpis.Thickness=1; tpis.Parent=tpInput
local tpGo=Instance.new("TextButton"); tpGo.Size=UDim2.new(0,36,0,25); tpGo.Position=UDim2.new(1,-44,0.5,-12); tpGo.BackgroundColor3=Color3.fromRGB(60,0,120); tpGo.Text="GO"; tpGo.TextColor3=Color3.fromRGB(200,170,255); tpGo.TextSize=11; tpGo.Font=Enum.Font.GothamBold; tpGo.BorderSizePixel=0; tpGo.Parent=tpFrame
local tpgc=Instance.new("UICorner"); tpgc.CornerRadius=UDim.new(0,6); tpgc.Parent=tpGo
local tpgs=Instance.new("UIStroke"); tpgs.Color=Color3.fromRGB(100,0,200); tpgs.Thickness=1; tpgs.Parent=tpGo
tpGo.MouseButton1Click:Connect(function()
	local target=Players:FindFirstChild(tpInput.Text)
	if target and target.Character then
		local hrp=target.Character:FindFirstChild("HumanoidRootPart")
		local myHRP=player.Character and player.Character:FindFirstChild("HumanoidRootPart")
		if hrp and myHRP then myHRP.CFrame=hrp.CFrame+Vector3.new(3,0,0) end
	end
end)

-- Hitbox apply already there, just section dividers above

-- â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•
--         RIGHT SHIFT TOGGLE
-- â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•

UserInputService.InputBegan:Connect(function(input, gpe)
	if gpe then return end
	if input.KeyCode == Enum.KeyCode.RightShift then
		if MainFrame.Visible then closeGUI() else openGUI() end
	end
end)

-- â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•
--         INTRO -> THEN SHOW GUI
-- â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•â•

task.spawn(function()
	task.wait(0.4)
	-- Expand line
	TweenService:Create(introLine, TweenInfo.new(0.6, Enum.EasingStyle.Quint), {Size=UDim2.new(1,0,0,1), Position=UDim2.new(0,0,0,0)}):Play()
	task.wait(0.5)
	TweenService:Create(introText, TweenInfo.new(0.7, Enum.EasingStyle.Quint), {TextTransparency=0}):Play()
	TweenService:Create(introSub, TweenInfo.new(0.7, Enum.EasingStyle.Quint), {TextTransparency=0}):Play()
	task.wait(2)
	TweenService:Create(introText, TweenInfo.new(0.4), {TextTransparency=1}):Play()
	TweenService:Create(introSub, TweenInfo.new(0.4), {TextTransparency=1}):Play()
	TweenService:Create(introLine, TweenInfo.new(0.4), {Size=UDim2.new(0,0,0,1), Position=UDim2.new(0.5,0,0,0)}):Play()
	task.wait(0.5)
	TweenService:Create(blackBg, TweenInfo.new(0.9, Enum.EasingStyle.Quint, Enum.EasingDirection.In), {Position=UDim2.new(0,0,-1,0)}):Play()
	task.wait(0.95)
	introGui:Destroy()
	-- Pop GUI in
	MainFrame.Size = UDim2.new(0, 400, 0, 0)
	MainFrame.Position = UDim2.new(0.5, -200, 0.5, -270)
	MainFrame.Visible = true
	TweenService:Create(MainFrame, TweenInfo.new(0.45, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
		Size = UDim2.new(0, 400, 0, 540),
	}):Play()
end)