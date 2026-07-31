local TweenService = game:GetService("TweenService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local buyPetEvent = ReplicatedStorage:WaitForChild("BuyPetEvent")

local frame = script.Parent

-- Настройки анимации
local tweenInfo = TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

-- Функция для оживления любой кнопки
local function animateButton(button, petName)
	-- Запоминаем исходный размер кнопки
	local originalSize = button.Size
	-- Увеличенный размер при наведении
	local hoverSize = UDim2.new(originalSize.X.Scale, originalSize.X.Offset + 10, originalSize.Y.Scale, originalSize.Y.Offset + 10)

	-- Анимация наведения мыши
	button.MouseEnter:Connect(function()
		TweenService:Create(button, tweenInfo, {Size = hoverSize}):Play()
	end)

	-- Анимация убирания мыши
	button.MouseLeave:Connect(function()
		TweenService:Create(button, tweenInfo, {Size = originalSize}):Play()
	end)

	-- Отправка запроса при клике
	button.MouseButton1Click:Connect(function()
		-- Мини-анимация нажатия (сжатие)
		local clickSize = UDim2.new(originalSize.X.Scale, originalSize.X.Offset - 5, originalSize.Y.Scale, originalSize.Y.Offset - 5)
		local tweenDown = TweenService:Create(button, TweenInfo.new(0.05), {Size = clickSize})
		local tweenUp = TweenService:Create(button, TweenInfo.new(0.1), {Size = hoverSize})
		
		tweenDown:Play()
		tweenDown.Completed:Wait()
		tweenUp:Play()
		
		-- Отправляем запрос на выдачу питомца
		buyPetEvent:FireServer(petName)
	end)
end

-- Применяем магию ко всем кнопкам (имена кнопок должны совпадать с названиями в скрипте)
if frame:FindFirstChild("DogButton") then animateButton(frame.DogButton, "Dog") end
if frame:FindFirstChild("CatButton") then animateButton(frame.CatButton, "Cat") end
if frame:FindFirstChild("BunnyButton") then animateButton(frame.BunnyButton, "Bunny") end
