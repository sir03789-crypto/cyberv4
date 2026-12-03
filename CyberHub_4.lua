-- CyberHub (LocalScript)
-- Положи в StarterPlayer > StarterPlayerScripts

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer

-- ===== Настройки =====
local ASSET_ID = "rbxassetid://134438361280973"   -- иконка в заголовке
local TEXTURE_ID = "rbxassetid://122265286007045" -- текстура фона панели
local FULL_SIZE = Vector2.new(320, 220)
local HEADER_HEIGHT = 40
local DRAG_SMOOTHNESS = 16 -- меньше = плавнее и "тягучее", больше = резче

-- ===== GUI =====
local gui = Instance.new("ScreenGui")
gui.Name = "CyberHub"
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gui.Parent = player:WaitForChild("PlayerGui")

local main = Instance.new("Frame")
main.Name = "Main"
main.Size = UDim2.fromOffset(FULL_SIZE.X, FULL_SIZE.Y)
main.BackgroundColor3 = Color3.new(1, 1, 1)
main.BorderSizePixel = 0
main.ClipsDescendants = true
main.Parent = gui

-- Текстура фона
local bg = Instance.new("ImageLabel")
bg.Name = "Texture"
bg.Size = UDim2.fromScale(1, 1)
bg.BackgroundTransparency = 1
bg.Image = TEXTURE_ID
bg.ImageTransparency = 0.55
bg.ScaleType = Enum.ScaleType.Stretch
bg.ZIndex = 1
bg.Parent = main

-- Слой для лепестков сакуры (над фоном, под заголовком и кнопками)
local petalLayer = Instance.new("Frame")
petalLayer.Name = "Petals"
petalLayer.Size = UDim2.fromScale(1, 1)
petalLayer.BackgroundTransparency = 1
petalLayer.BorderSizePixel = 0
petalLayer.ClipsDescendants = true
petalLayer.ZIndex = 1
petalLayer.Parent = main

-- Заголовок
local header = Instance.new("Frame")
header.Name = "Header"
header.Size = UDim2.new(1, 0, 0, HEADER_HEIGHT)
header.BackgroundColor3 = Color3.new(1, 1, 1)
header.BackgroundTransparency = 0.3
header.BorderSizePixel = 0
header.ZIndex = 2
header.Parent = main

local headerLine = Instance.new("Frame")
headerLine.Name = "BottomLine"
headerLine.AnchorPoint = Vector2.new(0, 1)
headerLine.Position = UDim2.fromScale(0, 1)
headerLine.Size = UDim2.new(1, 0, 0, 2)
headerLine.BackgroundColor3 = Color3.new(0, 0, 0)
headerLine.BorderSizePixel = 0
headerLine.ZIndex = 4
headerLine.Parent = header

local logo = Instance.new("ImageLabel")
logo.Name = "Logo"
logo.Size = UDim2.fromOffset(26, 26)
logo.Position = UDim2.fromOffset(10, (HEADER_HEIGHT - 26) / 2)
logo.BackgroundTransparency = 1
logo.Image = ASSET_ID
logo.ScaleType = Enum.ScaleType.Fit
logo.ZIndex = 3
logo.Parent = header

-- Название: "Cyber" и "Hub" раздельно
local titleHolder = Instance.new("Frame")
titleHolder.Name = "Title"
titleHolder.Position = UDim2.fromOffset(44, 0)
titleHolder.Size = UDim2.new(1, -130, 1, 0)
titleHolder.BackgroundTransparency = 1
titleHolder.ZIndex = 3
titleHolder.Parent = header

local list = Instance.new("UIListLayout")
list.FillDirection = Enum.FillDirection.Horizontal
list.VerticalAlignment = Enum.VerticalAlignment.Center
list.Padding = UDim.new(0, 6)
list.Parent = titleHolder

local function makeWord(text, color)
	local label = Instance.new("TextLabel")
	label.Text = text
	label.Font = Enum.Font.GothamBold
	label.TextSize = 20
	label.TextColor3 = color
	label.BackgroundTransparency = 1
	label.AutomaticSize = Enum.AutomaticSize.X
	label.Size = UDim2.new(0, 0, 1, 0)
	label.ZIndex = 3
	label.Parent = titleHolder
	return label
end

makeWord("Cyber", Color3.new(0, 0, 0))
makeWord("Hub", Color3.new(0, 0, 0))

-- Кнопки заголовка
local function makeHeaderButton(text, xOffset)
	local b = Instance.new("TextButton")
	b.Text = text
	b.Font = Enum.Font.GothamBold
	b.TextSize = 18
	b.TextColor3 = Color3.new(1, 1, 1)
	b.BackgroundColor3 = Color3.fromRGB(35, 40, 62)
	b.AutoButtonColor = true
	b.Size = UDim2.fromOffset(28, 28)
	b.AnchorPoint = Vector2.new(1, 0.5)
	b.Position = UDim2.new(1, xOffset, 0.5, 0)
	b.ZIndex = 3
	b.Parent = header
	Instance.new("UICorner", b).CornerRadius = UDim.new(0, 6)
	return b
end

local closeBtn = makeHeaderButton("X", -8)
local minBtn = makeHeaderButton("-", -42)

-- Контент (сюда потом добавляются кнопки)
local content = Instance.new("Frame")
content.Name = "Content"
content.Position = UDim2.fromOffset(0, HEADER_HEIGHT)
content.Size = UDim2.new(1, 0, 1, -HEADER_HEIGHT)
content.BackgroundTransparency = 1
content.ZIndex = 2
content.Parent = main

local button1 = Instance.new("TextButton")
button1.Name = "Sandevistan"
button1.Text = "Script 1"
button1.Font = Enum.Font.GothamBold
button1.TextSize = 16
button1.TextColor3 = Color3.new(1, 1, 1)
button1.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
button1.BackgroundTransparency = 0.5
button1.Size = UDim2.new(1, -24, 0, 40)
button1.Position = UDim2.fromOffset(12, 12)
button1.ZIndex = 3
button1.Parent = content

-- Вторая кнопка: Da hood (переключатель)
local BTN_OFF_COLOR = Color3.fromRGB(30, 30, 30)
local BTN_ON_COLOR = Color3.new(0, 0, 0)

local button2 = Instance.new("TextButton")
button2.Name = "Da hood"
button2.Text = "Script 2"
button2.Font = Enum.Font.GothamBold
button2.TextSize = 16
button2.TextColor3 = Color3.new(1, 1, 1)
button2.BackgroundColor3 = BTN_OFF_COLOR
button2.BackgroundTransparency = 0.5
button2.Size = UDim2.new(1, -24, 0, 40)
button2.Position = UDim2.fromOffset(12, 60)
button2.ZIndex = 3
button2.Parent = content

local hudEnabled = false

-- ===== Скрипт 3: Yuri Panel (встроен) =====
local function RunYuriPanel()
--[[ 🌸 Yuri Panel — ОДИН LocalScript (Roblox) ]]
local function SHOW(txt,sec,bad)
	task.spawn(function() pcall(function()
		local lp=game:GetService("Players").LocalPlayer
		while not lp do task.wait() lp=game:GetService("Players").LocalPlayer end
		local pg=lp:WaitForChild("PlayerGui",30) if not pg then return end
		local g=Instance.new("ScreenGui") g.Name="YuriToast" g.DisplayOrder=2147483647 g.ResetOnSpawn=false g.IgnoreGuiInset=true
		local l=Instance.new("TextLabel",g) l.Size=UDim2.new(1,-20,0,bad and 170 or 34) l.Position=UDim2.fromOffset(10,10)
		l.BackgroundColor3=bad and Color3.fromRGB(70,0,0) or Color3.fromRGB(60,30,90) l.TextColor3=Color3.new(1,1,1) l.TextWrapped=true l.TextSize=bad and 14 or 18
		l.TextXAlignment=Enum.TextXAlignment.Left l.TextYAlignment=Enum.TextYAlignment.Top l.Text=txt
		g.Parent=pg task.wait(sec) g:Destroy()
	end) end)
end
local G=(getgenv and getgenv()) or _G
if G.YuriPanelOn then return end
G.YuriPanelOn=true
local function BUILD(sup)
local Players,UIS,RS,TS,HS=game:GetService("Players"),game:GetService("UserInputService"),game:GetService("RunService"),game:GetService("TweenService"),game:GetService("HttpService")
-- (убрано) ожидание game.Loaded: в тяжёлых играх оно висит вечно
do local t0=os.clock() while not Players.LocalPlayer and os.clock()-t0<30 do task.wait() end end
local LP=Players.LocalPlayer
if not LP then pcall(warn,"[YuriPanel] No LocalPlayer: this must be a LocalScript!") sup.closed=true sup.dead=true G.YuriPanelOn=nil return end
local function LOG(...) pcall(warn,"[YuriPanel]",...) end
local FILE="YuriPanel.json"
local S={scale=100,trans=1,text={235,220,255},panel={44,30,68}}
pcall(function() if isfile and isfile(FILE) then for k,v in pairs(HS:JSONDecode(readfile(FILE))) do S[k]=v end end end)
if type(S.text)~="table" or #S.text<3 then S.text={235,220,255} end
if type(S.panel)~="table" or #S.panel<3 then S.panel={44,30,68} end
if type(S.saved)~="table" then S.saved={} end
local function save() pcall(function() if writefile then writefile(FILE,HS:JSONEncode(S)) end end) end
local function C3(t) return Color3.fromRGB(t[1],t[2],t[3]) end
local function RGB(r,g,b) return Color3.fromRGB(r,g,b) end
-- ===== Y: новые функции (язык, качество, принудительное надевание) =====
local Y={dirty=true,o=setmetatable({},{__mode="k"})}
if type(S.q)~="number" then S.q=2 end S.lang=S.lang=="ru" and "ru" or "en" S.q=math.clamp(math.floor(tonumber(S.q) or 2),1,3)
local D={{"Не удалось определить тип вещи","Could not determine the item type"},{"Сначала выбери игрока на первой странице.","Select a player on the first page first."},{"ID вещи","Item ID"},{"Аватар","Avatar"},{"Аксессуары","Accessories"},{"В наборе нечего надеть","Nothing to equip in this bundle"},{"Волосы","Hair"},{"Голова","Head"},{"Головной убор","Hat"},{"Готово ✓","Done ✓"},{"Готово","Done"},{"Игрок","Player"},{"Куртка","Jacket"},{"Левая нога","Left leg"},{"Левая рука","Left arm"},{"Левый ботинок","Left shoe"},{"Лица","Faces"},{"Лицо","Face"},{"На лицо","Face accessory"},{"Набор не загрузился: ","Bundle failed to load: "},{"Набор: убери его части по отдельности","Bundle: remove its parts one by one"},{"Набор","Bundle"},{"Наборы","Bundles"},{"Надето (на R6 слойная одежда криво)","Equipped (layered clothing looks off on R6)"},{"Надето ✓ (способ ","Equipped ✓ (method "},{"Надето: ","Equipped: "},{"Надето","Equipped"},{"Надеть","Equip"},{"Не применилось (игра может блокировать)","Not applied (the game may block it)"},{"Неверный ID/ссылка или тип не поддерживается","Invalid ID/link or unsupported type"},{"Неверный ID","Invalid ID"},{"Нечего сбрасывать","Nothing to reset"},{"Ник или дисплей (первые символы)","Name or display name (first letters)"},{"Обновить","Refresh"},{"Обновлено ✓","Updated ✓"},{"Обновляю…","Updating…"},{"Одежда","Clothes"},{"Ошибка сброса","Reset error"},{"Ошибка: ","Error: "},{"Палитра","Palette"},{"Панель","Panel"},{"Персонаж ещё не появился","Character hasn't spawned yet"},{"Плечи","Shoulders"},{"Подожди секунду…","Wait a second…"},{"Пока пусто: введи ID и нажми «Сохранить»","Empty: enter an ID and press \"Save\""},{"Пояс","Waist"},{"Правая нога","Right leg"},{"Правая рука","Right arm"},{"Правый ботинок","Right shoe"},{"Прозрачность","Transparency"},{"Размер скрипта","Script size"},{"Рефреш","Refresh"},{"Рубашка","Shirt"},{"Сброс","Reset"},{"Сброшено","Reset done"},{"Свитер","Sweater"},{"Слойная одежда","Layered clothing"},{"Слойная рубашка","Layered shirt"},{"Слойная футболка","Layered T-shirt"},{"Слойные штаны","Layered pants"},{"Сохранено ✓","Saved ✓"},{"Сохранить","Save"},{"Сохранённое","Saved"},{"Спереди","Front"},{"Спина","Back"},{"Текст","Text"},{"Торс","Torso"},{"У игрока нет персонажа","Player has no character"},{"Убрано ✓","Removed ✓"},{"Убрать","Remove"},{"Уже сохранено","Already saved"},{"Футболка","T-shirt"},{"Цвет","Color"},{"Части тела","Body parts"},{"Шея","Neck"},{"Шорты","Shorts"},{"Штаны","Pants"},{"Юбка/платье","Skirt/dress"},{"⚙ Настройки ⚙","⚙ Settings ⚙"},{"Язык","Language"},{"Качество: ","Quality: "},{"Низкое","Low"},{"Среднее","Medium"},{"Высокое","High"},{"Игрок не найден","Player not found"},{"Толщина частей тела","Body part thickness"},{"Размер","Size"},{"Всё","All"}}
table.sort(D,function(a,b) return #a[1]>#b[1] end)
local function esc(s) return (s:gsub("%p","%%%0")) end
Y.T=function(s) if S.lang~="en" then return s end for _,p in ipairs(D) do if s:find(p[1],1,true) then s=s:gsub(esc(p[1]),(p[2]:gsub("%%","%%%%"))) end end return s end

local function roots()
	local r={}
	pcall(function() r[#r+1]=LP:FindFirstChildOfClass("PlayerGui") or LP:WaitForChild("PlayerGui",15) end)
	pcall(function() if gethui then r[#r+1]=gethui() end end)
	pcall(function() r[#r+1]=game:GetService("CoreGui") end)
	return r
end
for _,r in ipairs(roots()) do pcall(function() for _,o in ipairs(r:GetChildren()) do if o.Name=="YuriPanel" or o:GetAttribute("YuriPanel") then o:Destroy() end end end) end
local gui=Instance.new("ScreenGui")
do local nm="" for _=1,12 do nm..=string.char(math.random(97,122)) end gui.Name=nm end gui:SetAttribute("YuriPanel",true) gui.ResetOnSpawn=false gui.ZIndexBehavior=Enum.ZIndexBehavior.Sibling
pcall(function() gui.DisplayOrder=2147483647 end)
pcall(function() gui.IgnoreGuiInset=true end)
pcall(function() gui.OnTopOfCoreBlur=true end)
pcall(function() gui.ScreenInsets=Enum.ScreenInsets.None end)
local alive=true
gui.Destroying:Connect(function() alive=false sup.dead=true sup.closed=true G.YuriPanelOn=nil end)
-- пробуем по очереди: gethui -> CoreGui -> PlayerGui (ждём его сколько нужно)
local function mount()
	if not alive then return end
	gui.Enabled=true
	if gui.Parent and gui:IsDescendantOf(game) then return end
	for _,r in ipairs(roots()) do
		if pcall(function() gui.Parent=r end) and gui.Parent==r then return end
	end
	local pg=LP:FindFirstChildOfClass("PlayerGui") or LP:WaitForChild("PlayerGui",10)
	if pg then pcall(function() gui.Parent=pg end) end
end
mount()
LOG("GUI created, parent:",gui.Parent and gui.Parent:GetFullName() or "none")











-- игры с залоченной мышью (шифт-лок / от первого лица): Modal-кнопка освобождает курсор
local modalB=Instance.new("TextButton")
modalB.Name="YuriModal" modalB.Text="" modalB.Modal=true modalB.BackgroundTransparency=1 modalB.Size=UDim2.fromOffset(0,0) modalB.Parent=gui

-- ===== помощники =====
local function new(cls,p,props) local o=Instance.new(cls) for k,v in pairs(props) do o[k]=v end o.Parent=p return o end
local function round(o,r) return new("UICorner",o,{CornerRadius=r or UDim.new(1,0)}) end
local function box(p,x,y,w,h,col,r,z)
	local f=new("Frame",p,{Position=UDim2.fromOffset(x,y),Size=UDim2.fromOffset(w,h),BackgroundColor3=col,BorderSizePixel=0,ZIndex=z or 1})
	round(f,UDim.new(r or .5,0)) return f
end
local texts,panels={},{}
local function label(p,txt,x,y,w,h,sz,al)
	local l=new("TextLabel",p,{Text=txt,Position=UDim2.fromOffset(x,y),Size=UDim2.fromOffset(w,h),BackgroundTransparency=1,Font=Enum.Font.Garamond,TextSize=sz,TextColor3=C3(S.text),TextXAlignment=al or Enum.TextXAlignment.Left,TextWrapped=true,ZIndex=5})
	texts[#texts+1]=l return l
end
local function btn(p,txt,pos,w,h)
	local b=new("TextButton",p,{Text=txt,Position=pos,Size=UDim2.fromOffset(w or 28,h or 24),BackgroundColor3=RGB(120,92,170),BackgroundTransparency=.35,Font=Enum.Font.GothamBold,TextSize=14,TextColor3=RGB(255,240,250),AutoButtonColor=false,BorderSizePixel=0,ZIndex=6})
	round(b,UDim.new(.3,0))
	b.MouseEnter:Connect(function() TS:Create(b,TweenInfo.new(.15),{BackgroundTransparency=0}):Play() end)
	b.MouseLeave:Connect(function() TS:Create(b,TweenInfo.new(.15),{BackgroundTransparency=.35}):Play() end)
	return b
end
local function input(p,y,ph)
	local t=new("TextBox",p,{Position=UDim2.fromOffset(14,y),Size=UDim2.fromOffset(330,30),BackgroundColor3=RGB(90,70,130),BackgroundTransparency=.4,BorderSizePixel=0,Font=Enum.Font.Garamond,TextSize=20,TextColor3=RGB(255,245,255),PlaceholderText=ph,PlaceholderColor3=RGB(190,170,220),Text="",ClearTextOnFocus=false,ZIndex=6})
	round(t,UDim.new(0,8)) return t
end
local function isP(i) return i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch end
local function isM(i) return i.UserInputType==Enum.UserInputType.MouseMovement or i.UserInputType==Enum.UserInputType.Touch end
local function drag(f,cb,done)
	local dr,act=false,nil   -- act = тот самый палец/кнопка, что начал перетаскивание
	f.InputBegan:Connect(function(i) if isP(i) and not dr then dr=true act=i cb(i.Position) end end)
	UIS.InputChanged:Connect(function(i)
		if dr and isM(i) and (i==act or (act.UserInputType==Enum.UserInputType.MouseButton1 and i.UserInputType==Enum.UserInputType.MouseMovement)) then cb(i.Position) end
	end)
	UIS.InputEnded:Connect(function(i) if dr and i==act then dr=false act=nil if done then done() end end end)
end
local function hit(p,x,y,w,h) return new("TextButton",p,{Text="",BackgroundTransparency=1,Position=UDim2.fromOffset(x,y),Size=UDim2.fromOffset(w,h),ZIndex=9}) end
local refresh
local function applyAll()
	for _,f in ipairs(panels) do f.BackgroundColor3=C3(S.panel) f.BackgroundTransparency=S.trans/100 end
	for _,l in ipairs(texts) do l.TextColor3=C3(S.text) end
	if refresh then refresh() end
end

-- ===== лепестки сакуры =====
local petalCol=ColorSequence.new{ColorSequenceKeypoint.new(0,RGB(255,241,246)),ColorSequenceKeypoint.new(.55,RGB(255,192,212)),ColorSequenceKeypoint.new(1,RGB(232,124,166))}
local function lobe(p,x,rot)
	local f=new("Frame",p,{Position=UDim2.fromScale(x,.18),Size=UDim2.fromScale(.62,.8),BackgroundColor3=Color3.new(1,1,1),BorderSizePixel=0,Rotation=rot})
	round(f) new("UIGradient",f,{Color=petalCol,Rotation=90})
end
local function vein(p,rot,len)
	new("Frame",p,{AnchorPoint=Vector2.new(.5,1),Position=UDim2.fromScale(.5,.94),Size=UDim2.fromScale(.045,len),BackgroundColor3=RGB(222,104,148),BackgroundTransparency=.35,BorderSizePixel=0,Rotation=rot,ZIndex=2})
end
local function newPetal(parent)
	local g=new("CanvasGroup",parent,{AnchorPoint=Vector2.new(.5,.5),BackgroundTransparency=1})
	lobe(g,0,-16) lobe(g,.38,16) vein(g,0,.58) vein(g,-24,.42) vein(g,24,.42)
	local d=new("Frame",g,{AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromScale(.5,.93),Size=UDim2.fromScale(.16,.1),BackgroundColor3=RGB(205,90,135),BorderSizePixel=0,ZIndex=3}) round(d)
	return g
end
local allP={}
local function spawn(p,first)
	p.x=math.random() p.y=first and math.random() or -.1
	p.v=.09+math.random()*.1 p.amp=8+math.random()*18 p.sp=.8+math.random()*1.4
	p.ph=math.random()*6.28 p.rot=math.random(360) p.rs=(math.random()-.5)*120
	p.s=math.random(12,20) p.g.GroupTransparency=0
end
local function petalLayer(parent,n)
	local L=new("Frame",parent,{Size=UDim2.fromScale(1,1),BackgroundTransparency=1,ClipsDescendants=true,ZIndex=1})
	for i=1,n do local p={g=newPetal(L)} spawn(p,true) allP[#allP+1]=p end
end

-- ===== панели =====
local function panel(parent,title,w,h)
	local main=new("Frame",parent,{Size=UDim2.fromOffset(w,h),BackgroundColor3=C3(S.panel),BorderSizePixel=0})
	round(main,UDim.new(0,14)) panels[#panels+1]=main
	local st=new("UIStroke",main,{Color=RGB(196,166,240),Thickness=2})
	new("UIGradient",main,{Color=ColorSequence.new(Color3.new(1,1,1),RGB(196,180,222)),Rotation=90})
	local bar=new("Frame",main,{Size=UDim2.new(1,0,0,34),BackgroundTransparency=1,ZIndex=4})
	local t=label(bar,title,0,0,10,10,24,Enum.TextXAlignment.Center) t.Size=UDim2.fromScale(1,1)
	new("Frame",main,{Position=UDim2.fromOffset(12,35),Size=UDim2.new(1,-24,0,1),BackgroundColor3=RGB(196,166,240),BackgroundTransparency=.5,BorderSizePixel=0})
	local body=new("Frame",main,{Position=UDim2.fromOffset(0,36),Size=UDim2.new(1,0,1,-36),BackgroundTransparency=1,ClipsDescendants=true})
	round(body,UDim.new(0,14))
	return main,bar,body,st
end
local W,H=560,330
local main,bar,body,stroke=panel(gui,"🌸",W,H)
main.AnchorPoint=Vector2.new(.5,0) main.Position=UDim2.new(.5,-130,.5,-H/2)
local sc=new("UIScale",main,{Scale=math.clamp(tonumber(S.scale) or 100,50,200)/100})
petalLayer(body,16)
local tp=main.Position
do
	local s0,o0
	drag(main,function(p)
		if not s0 then s0,o0=p,tp
		else local d=(p-s0)/sc.Scale tp=UDim2.new(o0.X.Scale,o0.X.Offset+d.X,o0.Y.Scale,o0.Y.Offset+d.Y) end
	end,function() s0=nil end)
end

-- ===== ЮРИ: ассет из Creator Store (ID меняются тут) =====
local YURI_MESH,YURI_TEX=16385599365,16385599365
local vp=new("ViewportFrame",body,{Position=UDim2.fromOffset(W-200,0),Size=UDim2.fromOffset(200,294),BackgroundTransparency=1,ZIndex=2,Ambient=RGB(190,180,200),LightColor=RGB(255,255,255),LightDirection=Vector3.new(-1,-1,1)})
local cam=new("Camera",vp,{}) vp.CurrentCamera=cam
local yuMesh,yuImg
task.spawn(function()
	local ok,mp=pcall(function() return game:GetService("AssetService"):CreateMeshPartAsync("rbxassetid://"..YURI_MESH) end)
	if ok and mp then
		mp.TextureID="rbxassetid://"..YURI_TEX mp.Anchored=true mp.Parent=vp
		local s=mp.Size local dist=math.max(s.Y*.8,s.X*1.1)+s.Z/2
		cam.CFrame=CFrame.lookAt(Vector3.new(0,0,-dist),Vector3.zero)
		yuMesh=mp
	else   -- запасной вариант: это обычная картинка
		yuImg=new("ImageLabel",body,{Position=UDim2.fromOffset(W-200,0),Size=UDim2.fromOffset(200,294),BackgroundTransparency=1,Image="rbxassetid://"..YURI_TEX,ScaleType=Enum.ScaleType.Fit,ZIndex=2})
	end
end)

-- ===== страницы =====
local pages,tabs={},{}
local function showPage(n)
	for i,p in ipairs(pages) do p.Visible=i==n end
	for i,b in ipairs(tabs) do b.BackgroundColor3=i==n and RGB(190,120,200) or RGB(120,92,170) end
end
local function newPage() local f=new("Frame",body,{Position=UDim2.fromOffset(0,40),Size=UDim2.fromOffset(W-200,254),BackgroundTransparency=1,ZIndex=3}) pages[#pages+1]=f return f end
local p1,p2,p3,p4=newPage(),newPage(),newPage(),newPage()
local refresh3
for i,n in ipairs({"Игрок","Аватар","3D","Размер"}) do
	local b=btn(body,n,UDim2.fromOffset(14+(i-1)*84,8),78,26) b.TextSize=15 b.MouseButton1Click:Connect(function() showPage(i) if i==3 and refresh3 then refresh3() end if i==4 and Y.r4 then Y.r4() end end) tabs[i]=b
end
local sel,thumbs=nil,{}
local function getThumb(pl,img)
	task.spawn(function()
		local id=pl.UserId
		if not thumbs[id] then
			local ok,r=pcall(Players.GetUserThumbnailAsync,Players,id,Enum.ThumbnailType.HeadShot,Enum.ThumbnailSize.Size48x48)
			if ok then thumbs[id]=r end
		end
		if thumbs[id] and img.Parent then img.Image=thumbs[id] end
	end)
end

-- страница 1: поиск игрока
local inp=input(p1,0,"Ник или дисплей (первые символы)")
local list=new("ScrollingFrame",p1,{Active=true,Position=UDim2.fromOffset(14,38),Size=UDim2.fromOffset(330,212),BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=4,AutomaticCanvasSize=Enum.AutomaticSize.Y,CanvasSize=UDim2.new(),ZIndex=6})
new("UIListLayout",list,{Padding=UDim.new(0,4)})
local rows={}
local function upd()
	for _,r in ipairs(rows) do
		local h=r.pl.Character and r.pl.Character:FindFirstChildOfClass("Humanoid")
		r.hp.Text=h and ("HP "..math.floor(h.Health).."/"..math.floor(h.MaxHealth)) or "HP —"
	end
end
local hIcon,hName,hUser,note,ctl,rebuildItems
local function pick(pl)
	sel=pl ctl.Visible=true note.Visible=false hName.Text=pl.DisplayName hUser.Text="@"..pl.Name
	getThumb(pl,hIcon) showPage(2) task.spawn(rebuildItems)
end
local function addRow(pl)
	local r=new("TextButton",list,{Text="",Size=UDim2.new(1,-6,0,50),BackgroundColor3=RGB(120,92,170),BackgroundTransparency=.6,AutoButtonColor=false,BorderSizePixel=0,ZIndex=6})
	round(r,UDim.new(0,10))
	local ic=new("ImageLabel",r,{Position=UDim2.fromOffset(6,5),Size=UDim2.fromOffset(40,40),BackgroundColor3=RGB(60,45,90),BorderSizePixel=0,ZIndex=7}) round(ic)
	getThumb(pl,ic)
	local function tl(txt,x,y,w,sz,al)
		return new("TextLabel",r,{Text=txt,Position=UDim2.fromOffset(x,y),Size=UDim2.fromOffset(w,20),BackgroundTransparency=1,Font=Enum.Font.Garamond,TextSize=sz,TextColor3=C3(S.text),TextXAlignment=al or Enum.TextXAlignment.Left,ZIndex=7})
	end
	tl(pl.DisplayName,54,4,180,22) tl("@"..pl.Name,54,26,180,18)
	rows[#rows+1]={pl=pl,row=r,hp=tl("",236,14,84,20,Enum.TextXAlignment.Right)}
	r.MouseButton1Click:Connect(function() pick(pl) end)
end
refresh=function()
	for _,c in ipairs(list:GetChildren()) do if c:IsA("TextButton") then c:Destroy() end end
	rows={}
	local q=inp.Text:lower()
	for _,pl in ipairs(Players:GetPlayers()) do
		if pl.Name:lower():sub(1,#q)==q or pl.DisplayName:lower():sub(1,#q)==q then addRow(pl) end
	end
	upd()
end
inp:GetPropertyChangedSignal("Text"):Connect(refresh)
Players.PlayerAdded:Connect(function() task.delay(.3,refresh) end)
Players.PlayerRemoving:Connect(function(pl)
	for i=#rows,1,-1 do if rows[i].pl==pl then rows[i].row:Destroy() table.remove(rows,i) end end
	if sel==pl then sel=nil ctl.Visible=false note.Visible=true showPage(1) end
end)

-- страница 3: 3D-модель выбранного игрока (крути пальцем/мышью, +/- или колесо — зум)
local vp3=new("ViewportFrame",p3,{Position=UDim2.fromOffset(14,0),Size=UDim2.fromOffset(332,222),BackgroundColor3=RGB(30,22,48),BackgroundTransparency=.3,Ambient=RGB(170,165,180),LightColor=RGB(255,255,255),LightDirection=Vector3.new(-1,-1,-1),ZIndex=4}) round(vp3,UDim.new(0,10))
local cam3=new("Camera",vp3,{}) vp3.CurrentCamera=cam3
local mdl,yaw,pit,zoom,baseD,ctr=nil,math.pi,.1,1,8,Vector3.zero
local function setCam()
	local rot=CFrame.Angles(0,yaw,0)*CFrame.Angles(-pit,0,0)
	cam3.CFrame=CFrame.lookAt(ctr+rot*Vector3.new(0,0,baseD*zoom),ctr)
end
Y.applyQ=function(c)
	local q=S.q
	vp3.Ambient=q==1 and RGB(225,225,230) or q==3 and RGB(140,135,150) or RGB(170,165,180)
	vp3.LightColor=q==3 and RGB(255,248,235) or RGB(255,255,255)
	for _,o in ipairs(c:GetDescendants()) do
		if o:IsA("MeshPart") then pcall(function() o.RenderFidelity=q==1 and Enum.RenderFidelity.Performance or q==3 and Enum.RenderFidelity.Precise or Enum.RenderFidelity.Automatic end) end
		if q==1 and (o:IsA("SurfaceAppearance") or o:IsA("ParticleEmitter") or o:IsA("Beam") or o:IsA("Trail") or o:IsA("Highlight")) then o:Destroy()
		elseif o:IsA("BasePart") then pcall(function() o.CastShadow=q==3 end) end
	end
end
refresh3=function()
	if mdl then mdl:Destroy() mdl=nil end
	local ch=sel and sel.Character if not ch then return end
	ch.Archivable=true
	local ok,c=pcall(ch.Clone,ch) if not (ok and c) then return end
	for _,o in ipairs(c:GetDescendants()) do
		if o:IsA("BaseScript") or o:IsA("Sound") then o:Destroy() elseif o:IsA("BasePart") then o.Anchored=true end
	end
	local h=c:FindFirstChildOfClass("Humanoid") if h then h.DisplayDistanceType=Enum.HumanoidDisplayDistanceType.None end
	Y.applyQ(c) c.Parent=vp3 mdl=c
	local cf,size=c:GetBoundingBox() ctr=cf.Position baseD=math.max(size.Y*1.6,4) setCam()
end
do
	local ov=new("TextButton",p3,{Text="",BackgroundTransparency=1,Position=vp3.Position,Size=vp3.Size,ZIndex=9})
	local last
	ov.InputBegan:Connect(function(i) if isP(i) then last=Vector2.new(i.Position.X,i.Position.Y) end end)
	UIS.InputChanged:Connect(function(i)
		if last and isM(i) then
			local q=Vector2.new(i.Position.X,i.Position.Y)
			yaw-=(q.X-last.X)*.012 pit=math.clamp(pit+(q.Y-last.Y)*.01,-1.2,1.2) last=q setCam()
		end
	end)
	UIS.InputEnded:Connect(function(i) if isP(i) then last=nil end end)
	ov.InputChanged:Connect(function(i)
		if i.UserInputType==Enum.UserInputType.MouseWheel then zoom=math.clamp(zoom-i.Position.Z*.1,.25,2.5) setCam() end
	end)
	btn(p3,"−",UDim2.fromOffset(14,228),40,24).MouseButton1Click:Connect(function() zoom=math.clamp(zoom*1.2,.25,2.5) setCam() end)
	btn(p3,"+",UDim2.fromOffset(58,228),40,24).MouseButton1Click:Connect(function() zoom=math.clamp(zoom/1.2,.25,2.5) setCam() end)
	btn(p3,"Обновить",UDim2.fromOffset(232,228),114,24).MouseButton1Click:Connect(function() refresh3() end)
do
	local qb=btn(p3,"",UDim2.fromOffset(104,228),122,24) qb.TextSize=12
	local QN={"Низкое","Среднее","Высокое"}
	local function qt() qb.Text="Качество: "..QN[S.q] end
	qt() qb.MouseButton1Click:Connect(function() S.q=S.q%3+1 qt() save() refresh3() Y.dirty=true Y.sweep() end)
end
end

-- страница 2: гардероб выбранного игрока
local MPS=game:GetService("MarketplaceService")
local LIST={[8]="HatAccessory",[41]="HairAccessory",[42]="FaceAccessory",[43]="NeckAccessory",[44]="ShouldersAccessory",[45]="FrontAccessory",[46]="BackAccessory",[47]="WaistAccessory"}
local ONE={[11]="Shirt",[12]="Pants",[2]="GraphicTShirt",[18]="Face",[17]="Head",[27]="Torso",[28]="RightArm",[29]="LeftArm",[30]="LeftLeg",[31]="RightLeg"}
local LAY={[64]="TShirt",[65]="Shirt",[66]="Pants",[67]="Jacket",[68]="Sweater",[69]="Shorts",[70]="LeftShoe",[71]="RightShoe",[72]="DressSkirt"}
local PN={HatAccessory="Головной убор",HairAccessory="Волосы",FaceAccessory="На лицо",NeckAccessory="Шея",ShouldersAccessory="Плечи",FrontAccessory="Спереди",BackAccessory="Спина",WaistAccessory="Пояс",Shirt="Рубашка",Pants="Штаны",GraphicTShirt="Футболка",Face="Лицо",Head="Голова",Torso="Торс",RightArm="Правая рука",LeftArm="Левая рука",LeftLeg="Левая нога",RightLeg="Правая нога",Layer="Слойная одежда"}
local ACC={[8]="Hat",[41]="Hair",[42]="Face",[43]="Neck",[44]="Shoulder",[45]="Front",[46]="Back",[47]="Waist"}
local ATN={Hat="HatAccessory",Hair="HairAccessory",Face="FaceAccessory",Neck="NeckAccessory",Shoulder="ShouldersAccessory",Front="FrontAccessory",Back="BackAccessory",Waist="WaistAccessory"}
local LAYN={TShirt="Слойная футболка",Shirt="Слойная рубашка",Pants="Слойные штаны",Jacket="Куртка",Sweater="Свитер",Shorts="Шорты",LeftShoe="Левый ботинок",RightShoe="Правый ботинок",DressSkirt="Юбка/платье"}
hIcon=new("ImageLabel",p2,{Position=UDim2.fromOffset(14,0),Size=UDim2.fromOffset(32,32),BackgroundColor3=RGB(60,45,90),BorderSizePixel=0,ZIndex=6}) round(hIcon)
hName=label(p2,"",54,0,290,18,20) hUser=label(p2,"",54,16,290,16,16)
note=label(p2,"Сначала выбери игрока на первой странице.",14,60,320,50,20)
ctl=new("Frame",p2,{Size=UDim2.fromScale(1,1),BackgroundTransparency=1,Visible=false,ZIndex=4})
local idBox=input(ctl,38,"ID вещи") idBox.Size=UDim2.fromOffset(222,30)
local saveB=btn(ctl,"Сохранить",UDim2.fromOffset(242,38),102,30)
local okB=btn(ctl,"Надеть",UDim2.fromOffset(14,72),76,28)
local delB=btn(ctl,"Убрать",UDim2.fromOffset(94,72),76,28)
local rstB=btn(ctl,"Сброс",UDim2.fromOffset(174,72),76,28)
local rfB=btn(ctl,"Рефреш",UDim2.fromOffset(254,72),90,28)
okB.TextSize=13 delB.TextSize=13 rstB.TextSize=13 rfB.TextSize=13
local status=label(ctl,"",14,104,290,20,16)
local tS=btn(ctl,"🗑",UDim2.fromOffset(310,104),34,22)
tS.TextSize=14
local function mkList()
	local s=new("ScrollingFrame",ctl,{Active=true,Position=UDim2.fromOffset(14,130),Size=UDim2.fromOffset(330,120),BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=4,AutomaticCanvasSize=Enum.AutomaticSize.Y,CanvasSize=UDim2.new(),ZIndex=6})
	new("UIListLayout",s,{Padding=UDim.new(0,4),SortOrder=Enum.SortOrder.LayoutOrder})
	return s
end
local ilist,slist=mkList(),mkList()
ilist.Size=UDim2.fromOffset(250,120)
slist.Position=UDim2.fromOffset(268,130) slist.Size=UDim2.fromOffset(76,120)
slist:FindFirstChildOfClass("UIListLayout"):Destroy()
new("UIGridLayout",slist,{CellSize=UDim2.fromOffset(32,32),CellPadding=UDim2.fromOffset(4,4),SortOrder=Enum.SortOrder.LayoutOrder})
local delMode=false
local function showMode() tS.BackgroundColor3=delMode and RGB(220,80,100) or RGB(120,92,170) end
tS.MouseButton1Click:Connect(function() delMode=not delMode showMode() end)
showMode()

local orig,names,busy,hidden,extra={}, {}, false,{},{}
local function say(t) status.Text=t end
local function hum() return sel and sel.Character and sel.Character:FindFirstChildOfClass("Humanoid") end
local function blobOf(d) local ok,b=pcall(d.GetAccessories,d,true) return (ok and type(b)=="table") and b or {} end
local function strip(id)
	return function(d,blob)
		for _,p in pairs(ONE) do if d[p]==id then d[p]=0 end end
		for i=#blob,1,-1 do if blob[i].AssetId==id then table.remove(blob,i) end end
	end
end
local function has(d,id)
	for _,p in pairs(ONE) do if d[p]==id then return true end end
	for _,a in ipairs(blobOf(d)) do if a.AssetId==id then return true end end
	return false
end
-- ApplyDescriptionReset (а не ApplyDescription!) — только он реально УБИРАЕТ вещи, которых нет в описании
local function modify(fn,id,want,onok)
	if busy then say("Подожди секунду…") return end
	task.spawn(function()
		local h=hum() if not h then say("У игрока нет персонажа") return end
		busy=true task.delay(6,function() busy=false end)
		local ok,err=pcall(function()
			local d=h:GetAppliedDescription()
			orig[sel]=orig[sel] or d:Clone()
			local blob=blobOf(d)
			fn(d,blob)
			d:SetAccessories(blob,true)
			if not pcall(h.ApplyDescriptionReset,h,d) then h:ApplyDescription(d) end
		end)
		busy=false
		if not ok then say("Ошибка: "..tostring(err):sub(1,70))
		elseif id~=nil then
			local ok2,d2=pcall(h.GetAppliedDescription,h)
			if ok2 and has(d2,id)~=want then say("Не применилось (игра может блокировать)") else say("Готово ✓") if onok then onok() end end
		else say("Готово ✓") if onok then onok() end end
		rebuildItems()
	end)
end
local function kindOf(t) if t==79 then t=17 end if LIST[t] or ONE[t] or LAY[t] then return t end end
local function fetchInfo(id)
	local ok,info=pcall(MPS.GetProductInfo,MPS,id,Enum.InfoType.Asset)
	if not (ok and info) then return nil end
	names[id]=info.Name
	return kindOf(info.AssetTypeId),info.Name
end
local function kindName(t) return LIST[t] and PN[LIST[t]] or ONE[t] and PN[ONE[t]] or LAY[t] and LAYN[LAY[t]] or t=="bundle" and "Набор" or "?" end
-- надеть: аксессуары добавляются, части тела/рубашка/штаны/лицо ЗАМЕНЯЮТСЯ (работает на R6 и R15)
local IS=game:GetService("InsertService")
local R6P={Head={"Head"},Torso={"Torso"},LeftArm={"Left Arm"},RightArm={"Right Arm"},LeftLeg={"Left Leg"},RightLeg={"Right Leg"}}
local R15P={Head={"Head"},Torso={"UpperTorso","LowerTorso"},LeftArm={"LeftUpperArm","LeftLowerArm","LeftHand"},RightArm={"RightUpperArm","RightLowerArm","RightHand"},LeftLeg={"LeftUpperLeg","LeftLowerLeg","LeftFoot"},RightLeg={"RightUpperLeg","RightLowerLeg","RightFoot"}}
local function exAdd(pl,id,t)
	extra[pl]=extra[pl] or {}
	for _,e in ipairs(extra[pl]) do if e.id==id then e.t=t return end end
	table.insert(extra[pl],{id=id,t=t})
end
local function exDel(pl,id) for i,e in ipairs(extra[pl] or {}) do if e.id==id then table.remove(extra[pl],i) return end end end
-- способ А: загрузить вещь (GetObjects, иначе LoadAsset)
local function loadKids(id)
	local roots,holder
	local ok,r=pcall(function() return game:GetObjects("rbxassetid://"..id) end)
	if ok and type(r)=="table" and #r>0 then roots=r
	else
		local ok2,m=pcall(IS.LoadAsset,IS,id)
		if ok2 and m then roots=m:GetChildren() holder=m end
	end
	if not roots then return end
	local kids,pool={}, {}
	for _,o in ipairs(roots) do
		kids[#kids+1]=o pool[#pool+1]=o
		for _,c in ipairs(o:GetDescendants()) do pool[#pool+1]=c end
		if o.ClassName=="Model" or o.ClassName=="Folder" then for _,c in ipairs(o:GetChildren()) do kids[#kids+1]=c end end
	end
	return kids,pool,roots,holder
end
-- перенести вещь на модель персонажа (только у тебя на экране)
local WT={Hat=1,Hair=1,Face=1}
Y.linked=function(ch,a)
	local hd=a:FindFirstChild("Handle") if not hd then return true end
	for _,j in ipairs(hd:GetDescendants()) do
		if j:IsA("JointInstance") or j:IsA("WeldConstraint") then
			local o=j.Part0==hd and j.Part1 or j.Part1==hd and j.Part0
			if o and o:IsDescendantOf(ch) and not o:IsDescendantOf(a) then return true end
		end
	end
	return false
end
Y.forceAcc=function(h,a,t)
	local ch=h.Parent
	pcall(h.AddAccessory,h,a)
	if a.Parent~=ch then a.Parent=ch end
	local function fix()
		if Y.linked(ch,a) then return end
		local hd=a:FindFirstChild("Handle") if not hd then return end
		local okT,tn=pcall(function() return a.AccessoryType.Name end)
		local n=ACC[t] or (okT and tn) or "Hat"
		local head=ch:FindFirstChild("Head")
		local base=WT[n] and head or ch:FindFirstChild("UpperTorso") or ch:FindFirstChild("Torso") or head
		if not base then return end
		for _,j in ipairs(hd:GetChildren()) do if j:IsA("JointInstance") or j:IsA("WeldConstraint") then j:Destroy() end end
		hd.Anchored=false hd.CanCollide=false hd.Massless=true
		local at=hd:FindFirstChildWhichIsA("Attachment")
		local ba=at and base:FindFirstChild(at.Name,true)
		local w=Instance.new("Weld") w.Name="AccessoryWeld" w.Part0=base w.Part1=hd
		if ba and ba:IsA("Attachment") then w.C0=ba.CFrame w.C1=at.CFrame
		elseif n=="Face" then w.C0=CFrame.new(0,0,-base.Size.Z/2)
		elseif WT[n] then w.C0=CFrame.new(0,base.Size.Y/2,0) w.C1=CFrame.new(0,-hd.Size.Y/2,0)
		elseif n=="Back" then w.C0=CFrame.new(0,0,base.Size.Z/2) w.C1=CFrame.new(0,0,-hd.Size.Z/2)
		elseif n=="Front" then w.C0=CFrame.new(0,0,-base.Size.Z/2) w.C1=CFrame.new(0,0,hd.Size.Z/2) end
		w.Parent=hd
	end
	pcall(fix) task.delay(.4,function() pcall(fix) end)
end
Y.showHead=function(ch)
	if ch:FindFirstChild("YuriHead") then return end
	local hd=ch:FindFirstChild("Head") if not hd then return end
	hd.Transparency=0 for _,d in ipairs(hd:GetChildren()) do if d:IsA("Decal") then d.Transparency=0 end end
end
Y.clean=function(ch) for _,a in ipairs(ch:GetChildren()) do if a:GetAttribute("YuriId") then a:Destroy() end end Y.showHead(ch) end
Y.overlayHead=function(h,pool,id)
	local ch=h.Parent local hd=ch:FindFirstChild("Head") if not hd then return false end
	local src
	for _,o in ipairs(pool) do if o:IsA("MeshPart") and o.Name=="Head" and not o:IsDescendantOf(ch) then src=o break end end
	if not src then return false end
	local old=ch:FindFirstChild("YuriHead") if old then old:Destroy() end
	local c=src:Clone() c.Name="YuriHead" c:SetAttribute("YuriId",id)
	for _,x in ipairs(c:GetDescendants()) do if x:IsA("BaseScript") then x:Destroy() end end
	c.Anchored=false c.CanCollide=false c.CanTouch=false c.Massless=true c.Transparency=0
	pcall(function() c.Size=src.Size*(hd.Size.Y/math.max(src.Size.Y,.1)) end)
	c.CFrame=hd.CFrame
	local w=Instance.new("Weld") w.Part0=hd w.Part1=c w.Parent=c
	c.Parent=ch hd.Transparency=1
	for _,d in ipairs(hd:GetChildren()) do if d:IsA("Decal") then d.Transparency=1 end end
	return true
end
Y.overlayAny=function(h,pool,id)
	local ch=h.Parent
	local base=ch:FindFirstChild("Head") or ch:FindFirstChild("UpperTorso") or ch:FindFirstChild("Torso")
	if not base then return false end
	local first,did
	for _,o in ipairs(pool) do
		if (o:IsA("MeshPart") or (o:IsA("Part") and o:FindFirstChildOfClass("SpecialMesh"))) and not o:IsDescendantOf(ch) and not (o.Parent and o.Parent:IsA("BasePart")) then
			first=first or o
			local c=o:Clone() c.Name="YuriExtra" c:SetAttribute("YuriId",id)
			for _,x in ipairs(c:GetDescendants()) do if x:IsA("BaseScript") then x:Destroy() end end
			c.Anchored=false c.CanCollide=false c.CanTouch=false c.Massless=true c.CFrame=base.CFrame
			local w=Instance.new("Weld") w.Part0=base w.Part1=c w.C0=CFrame.new(0,base.Size.Y/2,0)*first.CFrame:ToObjectSpace(o.CFrame) w.Parent=c
			c.Parent=ch did=true
		end
	end
	return did or false
end
local function graft(h,id,t,kids,pool)
	local ch=h.Parent
	local did=false
	local hd=ch:FindFirstChild("Head")
	for _,a in ipairs(ch:GetChildren()) do if a:GetAttribute("YuriId")==id then a:Destroy() end end
	for _,o in ipairs(kids) do
		if o:IsA("Accessory") then o:SetAttribute("YuriId",id) Y.forceAcc(h,o,t) did=true
		elseif o:IsA("Shirt") or o:IsA("Pants") or o:IsA("ShirtGraphic") then
			for _,c in ipairs(ch:GetChildren()) do if c.ClassName==o.ClassName then c:Destroy() end end
			o.Parent=ch did=true
		elseif o:IsA("CharacterMesh") then
			for _,c in ipairs(ch:GetChildren()) do if c:IsA("CharacterMesh") and c.BodyPart==o.BodyPart then c:Destroy() end end
			o.Parent=ch did=true
		elseif o:IsA("Decal") and t==18 and hd then
			local f=hd:FindFirstChildOfClass("Decal")
			if f then f.Texture=o.Texture else o.Parent=hd end
			did=true
		end
	end
	local nm=ONE[t]
	local pn=nm and R6P[nm] and (h.RigType==Enum.HumanoidRigType.R6 and R6P or R15P)[nm]
	local isDM=false for _,o in ipairs(pool) do if o:IsA("Humanoid") then isDM=true break end end
	if nm=="Head" or nm=="Face" or t==17 or t==18 then   -- анимированная голова/лицо: накладываем целиком
		for _,o in ipairs(pool) do
			if o:IsA("MeshPart") and o.Name=="Head" and (o:FindFirstChildWhichIsA("FaceControls",true) or o:FindFirstChildWhichIsA("Bone",true) or o:FindFirstChildWhichIsA("WrapTarget",true)) then
				if Y.overlayHead(h,pool,id) then did=true pn=nil end break
			end
		end
	end
	if pn then
		local want={} for _,n in ipairs(pn) do want[n]=true end
		for _,o in ipairs(pool) do
			if o:IsA("MeshPart") and want[o.Name] then
				local rp=ch:FindFirstChild(o.Name)
				if rp and rp:IsA("MeshPart") then
					pcall(function() rp.MeshId=o.MeshId rp.TextureID=o.TextureID end) did=true
				elseif rp and o.Name=="Head" then   -- R6: голова из MeshPart
					local sm=rp:FindFirstChildOfClass("SpecialMesh") or Instance.new("SpecialMesh",rp)
					sm.MeshType=Enum.MeshType.FileMesh sm.MeshId=o.MeshId sm.TextureId=o.TextureID
					sm.Scale=Vector3.one*(rp.Size.Y/math.max(o.Size.Y,.1)) did=true
				end
			elseif o:IsA("SpecialMesh") and nm=="Head" and hd and not hd:IsA("MeshPart") and o.Parent and o.Parent.Name=="Head" then
				local old=hd:FindFirstChildOfClass("SpecialMesh") if old then old:Destroy() end
				o:Clone().Parent=hd did=true
			end
		end
	end
	if not did and not isDM then did=Y.overlayAny(h,pool,id) end   -- последний шанс: приварить любой меш
	return did
end
local function isKid(c) return c:IsA("Accessory") or c:IsA("Shirt") or c:IsA("Pants") or c:IsA("ShirtGraphic") or c:IsA("CharacterMesh") end
-- надеть одну вещь: способ 1 — загрузка вещи, способ 2 — временная модель из описания
local function equipOne(h,id,t)
	local kids,pool,roots,holder=loadKids(id)
	if kids then
		local ok,did=pcall(graft,h,id,t,kids,pool)
		for _,o in ipairs(roots) do if not o:IsDescendantOf(h.Parent) then pcall(o.Destroy,o) end end
		if holder then holder:Destroy() end
		if ok and did then return 1 end
	end
	local d=Instance.new("HumanoidDescription")
	pcall(function()
		if ACC[t] then d:SetAccessories({{AssetId=id,AccessoryType=Enum.AccessoryType[ACC[t]],Order=1,IsLayered=false}},true)
		elseif LAY[t] then d:SetAccessories({{AssetId=id,AccessoryType=Enum.AccessoryType[LAY[t]],Order=1,IsLayered=true,Puffiness=1}},true)
		elseif ONE[t] then d[ONE[t]]=id end
	end)
	local ok,dm=pcall(Players.CreateHumanoidModelFromDescription,Players,d,LAY[t] and Enum.HumanoidRigType.R15 or h.RigType)
	if ok and dm then
		local k={} for _,c in ipairs(dm:GetChildren()) do if isKid(c) then k[#k+1]=c end end
		local f=dm:FindFirstChild("Head") and dm.Head:FindFirstChildOfClass("Decal") if f and t==18 then k[#k+1]=f end
		local ok3,did=pcall(graft,h,id,t,k,dm:GetDescendants())
		dm:Destroy()
		if ok3 and did then return 2 end
	end
end
local function addTo(d,blob,id,t)
	strip(id)(d,blob)
	if ACC[t] then table.insert(blob,{AssetId=id,AccessoryType=Enum.AccessoryType[ACC[t]],Order=#blob+1,IsLayered=false})
	elseif ONE[t] then d[ONE[t]]=id
	elseif LAY[t] then table.insert(blob,{AssetId=id,AccessoryType=Enum.AccessoryType[LAY[t]],Order=#blob+1,IsLayered=true,Puffiness=1}) end
end
local BCOL={"HeadColor","TorsoColor","LeftArmColor","RightArmColor","LeftLegColor","RightLegColor"}
local BSC={"HeightScale","WidthScale","DepthScale","HeadScale","BodyTypeScale","ProportionScale"}
-- набор (bundle): каждая вещь набора отдельно, иначе образ набора через описание
local function equipBundle(id)
	local h=hum() if not h then say("У игрока нет персонажа") return end
	local pl=sel
	task.spawn(function()
		local ok,info=pcall(MPS.GetProductInfo,MPS,id,Enum.InfoType.Bundle)
		if not (ok and type(info)=="table" and info.Items) then say("Набор не загрузился: "..tostring(info):sub(1,40)) return end
		local outfit,items=nil,{}
		for _,it in ipairs(info.Items) do
			if it.Type=="UserOutfit" then outfit=it.Id
			elseif it.Type=="Asset" then local t=fetchInfo(it.Id) if t then items[#items+1]={it.Id,t} end end
		end
		local n=0
		for _,it in ipairs(items) do if equipOne(h,it[1],it[2]) then n+=1 exAdd(pl,it[1],it[2]) end end
		if n>0 then say("Надето: "..n.."/"..#items.." ✓") rebuildItems() return end
		local d2
		if outfit then local ok2,r=pcall(Players.GetHumanoidDescriptionFromOutfitId,Players,outfit) if ok2 then d2=r end end
		if not d2 and #items==0 then say("В наборе нечего надеть") return end
		modify(function(d,blob)
			if d2 then
				for _,p in pairs(ONE) do if d2[p]~=0 then d[p]=d2[p] end end
				for _,p in ipairs(BCOL) do pcall(function() d[p]=d2[p] end) end
				for _,p in ipairs(BSC) do pcall(function() d[p]=d2[p] end) end
				for _,a in ipairs(d2:GetAccessories(true)) do strip(a.AssetId)(d,blob) table.insert(blob,a) end
			end
			for _,it in ipairs(items) do addTo(d,blob,it[1],it[2]) end
		end,nil,nil,function() exAdd(pl,id,"bundle") end)
	end)
end
local function equip(id,t)
	if hidden[sel] then hidden[sel][id]=nil end
	if t=="bundle" then equipBundle(id) return end
	local h=hum() if not h then say("У игрока нет персонажа") return end
	local pl=sel
	task.spawn(function()
		local okd,dd=pcall(h.GetAppliedDescription,h) if okd and not orig[pl] then orig[pl]=dd end
		local m=equipOne(h,id,t)
		if m then
			exAdd(pl,id,t)
			say((LAY[t] and h.RigType==Enum.HumanoidRigType.R6) and "Надето (на R6 слойная одежда криво)" or ("Надето ✓ (способ "..m..")"))
			rebuildItems() return
		end
		modify(function(d,blob) addTo(d,blob,id,t) end,id,true,function() exAdd(pl,id,t) end)   -- способ 3: описание аватара
	end)
end
-- понимает и ID вещи, и ссылку (в т.ч. на набор /bundles/)
local function resolve(txt)
	txt=tostring(txt)
	local id=tonumber(txt:match("%d+")) if not id then return end
	if not txt:find("bundles") then
		local t,name=fetchInfo(id) if t then return id,t,name end
	end
	local ok,info=pcall(MPS.GetProductInfo,MPS,id,Enum.InfoType.Bundle)
	if ok and info and info.Items then names[id]=info.Name return id,"bundle",info.Name end
end
local function mid(x) return tostring(x):match("%d+") end
local function isMesh(o) return o:IsA("SpecialMesh") or o:IsA("MeshPart") end
local KT={HatAccessory="Hat",HairAccessory="Hair",FaceAccessory="Face",NeckAccessory="Neck",ShouldersAccessory="Shoulder",FrontAccessory="Front",BackAccessory="Back",WaistAccessory="Waist"}
-- часть тела -> стандартная (как у обычного аватара), прямо на модели
local function defaultBody(h,kind)
	local ch=h.Parent
	for _,o in ipairs(ch:GetChildren()) do if o:IsA("CharacterMesh") and o.BodyPart.Name==kind then o:Destroy() end end
	local ok,dm=pcall(Players.CreateHumanoidModelFromDescription,Players,Instance.new("HumanoidDescription"),h.RigType)
	if not (ok and dm) then return false end
	for _,n in ipairs((h.RigType==Enum.HumanoidRigType.R6 and R6P or R15P)[kind]) do
		local rp,dp=ch:FindFirstChild(n),dm:FindFirstChild(n)
		if rp and dp then
			if rp:IsA("MeshPart") and dp:IsA("MeshPart") then
				pcall(function() rp.MeshId=dp.MeshId rp.TextureID=dp.TextureID end)
			else
				for _,c in ipairs(rp:GetChildren()) do if c:IsA("DataModelMesh") then c:Destroy() end end
				for _,c in ipairs(dp:GetChildren()) do if c:IsA("DataModelMesh") then c:Clone().Parent=rp end end
			end
		end
	end
	dm:Destroy() return true
end
-- снять вещь прямо с модели персонажа (только у тебя на экране)
local function removeItem(id,kind)
	local h=hum() if not h then say("У игрока нет персонажа") return end
	local ch=h.Parent
	task.spawn(function()
		local done=false
		exDel(sel,id)
		for _,a in ipairs(ch:GetChildren()) do if a:GetAttribute("YuriId")==id then a:Destroy() done=true Y.showHead(ch) end end
		local cls={Shirt="Shirt",Pants="Pants",GraphicTShirt="ShirtGraphic"}
		if cls[kind] then
			for _,o in ipairs(ch:GetChildren()) do if o:IsA(cls[kind]) then o:Destroy() done=true end end
		elseif kind=="Face" then
			local f=ch:FindFirstChild("Head") and ch.Head:FindFirstChildOfClass("Decal")
			if f then f.Texture="rbxasset://textures/face.png" done=true end
		elseif R6P[kind] then
			done=defaultBody(h,kind)
		else
			-- аксессуар: 1) по мешам из самой вещи
			local ok,m=pcall(IS.LoadAsset,IS,id)
			if ok and m then
				local set={}
				for _,o in ipairs(m:GetDescendants()) do if isMesh(o) then local x=mid(o.MeshId) if x then set[x]=true end end end
				m:Destroy()
				for _,a in ipairs(ch:GetChildren()) do
					if a:IsA("Accessory") then
						for _,o in ipairs(a:GetDescendants()) do
							local x=isMesh(o) and mid(o.MeshId)
							if x and set[x] then a:Destroy() done=true break end
						end
					end
				end
			end
			-- 2) по типу аксессуара и имени
			if not done then
				local at=KT[kind]
				if not at then
					local okd,d=pcall(h.GetAppliedDescription,h)
					if okd then for _,a in ipairs(blobOf(d)) do if a.AssetId==id then at=typeof(a.AccessoryType)=="EnumItem" and a.AccessoryType.Name or tostring(a.AccessoryType) end end end
				end
				local cand={}
				for _,a in ipairs(ch:GetChildren()) do if a:IsA("Accessory") and (not at or a.AccessoryType.Name==at) then cand[#cand+1]=a end end
				local pickd,nm={},(names[id] or ""):lower()
				if #cand==1 then pickd=cand else
					for _,a in ipairs(cand) do if nm~="" and nm~="?" and a.Name:lower():find(nm,1,true) then pickd[#pickd+1]=a end end
					if #pickd==0 then pickd=cand end
				end
				for _,a in ipairs(pickd) do a:Destroy() done=true end
			end
		end
		if done then
			hidden[sel]=hidden[sel] or {} hidden[sel][id]=kind
			say("Убрано ✓") rebuildItems()
		else
			modify(strip(id),id,false)   -- запасной путь через описание
		end
	end)
end
local wornSet,markSaved,pend={}, nil,{}
local function addItem(id,kind)
	local r=new("Frame",ilist,{Size=UDim2.new(1,-6,0,44),BackgroundColor3=RGB(120,92,170),BackgroundTransparency=.6,BorderSizePixel=0,ZIndex=6}) round(r,UDim.new(0,10))
	local ic=new("ImageButton",r,{Position=UDim2.fromOffset(4,4),Size=UDim2.fromOffset(36,36),BackgroundColor3=RGB(60,45,90),BorderSizePixel=0,Image=("rbxthumb://type=Asset&id=%d&w=150&h=150"):format(id),ZIndex=7}) round(ic,UDim.new(0,8))
	new("TextLabel",ic,{Text="X",Position=UDim2.fromOffset(22,0),Size=UDim2.fromOffset(14,14),BackgroundTransparency=1,Font=Enum.Font.GothamBold,TextSize=12,TextColor3=RGB(255,90,110),ZIndex=8})
	local function tl(txt,y,sz) return new("TextLabel",r,{Text=txt,Position=UDim2.fromOffset(48,y),Size=UDim2.fromOffset(150,20),BackgroundTransparency=1,Font=Enum.Font.Garamond,TextSize=sz,TextColor3=C3(S.text),TextXAlignment=Enum.TextXAlignment.Left,TextTruncate=Enum.TextTruncate.AtEnd,ZIndex=7}) end
	local nm=tl("…",3,20) tl((PN[kind] or kind).." · "..id,23,16)
	task.spawn(function()
		if not names[id] then local ok,i=pcall(MPS.GetProductInfo,MPS,id,Enum.InfoType.Asset) names[id]=ok and i.Name or "?" end
		if nm.Parent then nm.Text=names[id] end
	end)
	local sv=btn(r,"💾",UDim2.new(1,-44,0,8),36,28) sv.ZIndex=8 sv.TextSize=16
	sv.MouseButton1Click:Connect(function() if Y.saveItem then Y.saveItem(id) end end)   -- сохранить вещь игрока
	ic.MouseButton1Click:Connect(function() removeItem(id,kind) end)   -- один тап = снять
end
rebuildItems=function()
	for _,c in ipairs(ilist:GetChildren()) do if c:IsA("Frame") then c:Destroy() end end
	wornSet={}
	local h=hum() if not h then if markSaved then markSaved() end return end
	if sel and pend[sel] then pend[sel]=nil if Y.reapply then Y.reapply(sel,true) end end
	hUser.Text="@"..sel.Name.." · "..(h.RigType==Enum.HumanoidRigType.R6 and "R6" or "R15")
	local ok,d=pcall(h.GetAppliedDescription,h) if not ok then if markSaved then markSaved() end return end
	local seen={}
	local function add(id,p) if not seen[id] and not (hidden[sel] and hidden[sel][id]) then seen[id]=true wornSet[id]=true addItem(id,p) end end
	for _,e in ipairs(extra[sel] or {}) do if e.t~="bundle" then add(e.id,LIST[e.t] or ONE[e.t] or "Layer") end end
	for _,p in pairs(ONE) do if d[p]~=0 then add(d[p],p) end end
	for _,a in ipairs(blobOf(d)) do
		local n=typeof(a.AccessoryType)=="EnumItem" and a.AccessoryType.Name or tostring(a.AccessoryType)
		add(a.AssetId,(not a.IsLayered and ATN[n]) or "Layer")
	end
	if markSaved then markSaved() end
end

-- сохранённые вещи (хранятся в файле YuriPanel.json)
local rebuildSaved
local CATS={"Аксессуары","Одежда","Лица","Части тела","Наборы"}
local function catOf(t)
	if t=="bundle" then return 5 end
	if LIST[t] then return 1 end
	if t==18 then return 3 end
	if t==17 or t==27 or t==28 or t==29 or t==30 or t==31 then return 4 end
	return 2
end
local sIcons={}
markSaved=function()
	for id,st in pairs(sIcons) do st.Transparency=wornSet[id] and 0 or 1 end
end
rebuildSaved=function()
	for _,c in ipairs(slist:GetChildren()) do if c:IsA("GuiObject") then c:Destroy() end end
	sIcons={}
	for i,e in ipairs(S.saved) do
		local ic=new("ImageButton",slist,{LayoutOrder=i,BackgroundColor3=RGB(60,45,90),BorderSizePixel=0,Image=("rbxthumb://type=%s&id=%d&w=150&h=150"):format(e.t=="bundle" and "BundleThumbnail" or "Asset",e.id),ZIndex=7}) round(ic,UDim.new(0,8))
		sIcons[e.id]=new("UIStroke",ic,{Color=RGB(255,170,225),Thickness=2,Transparency=1})
		ic.MouseButton1Click:Connect(function()
			if delMode then
				for j,v in ipairs(S.saved) do if v.id==e.id then table.remove(S.saved,j) break end end
				save() rebuildSaved() return
			end
			if not sel then say("Сначала выбери игрока на первой странице.") return end
			if e.t~="bundle" and wornSet[e.id] then removeItem(e.id,LIST[e.t] or ONE[e.t] or "Layer") else equip(e.id,e.t) end
		end)
	end
	markSaved()
end
rebuildSaved()

okB.MouseButton1Click:Connect(function()
	local txt=idBox.Text
	task.spawn(function()
		local id,t=resolve(txt)
		if not id then say("Неверный ID/ссылка или тип не поддерживается") return end
		equip(id,t)
	end)
end)
saveB.MouseButton1Click:Connect(function()
	local txt=idBox.Text
	task.spawn(function()
		local id,t,name=resolve(txt)
		if not id then say("Неверный ID/ссылка или тип не поддерживается") return end
		for _,e in ipairs(S.saved) do if e.id==id then say("Уже сохранено") showMode("saved") return end end
		table.insert(S.saved,{id=id,t=t,name=name})
		save() rebuildSaved() showMode("saved") say("Сохранено ✓")
	end)
end)
Y.saveItem=function(id)
	task.spawn(function()
		local rid,t,name=resolve(tostring(id))
		if not rid then say("Не удалось определить тип вещи") return end
		for _,e in ipairs(S.saved) do if e.id==rid then say("Уже сохранено") return end end
		table.insert(S.saved,{id=rid,t=t,name=name})
		save() rebuildSaved() say("Сохранено ✓ "..tostring(name or rid))
	end)
end
delB.MouseButton1Click:Connect(function()
	local txt=idBox.Text
	task.spawn(function()
		local id,t=resolve(txt) if not id then say("Неверный ID") return end
		if t=="bundle" then say("Набор: убери его части по отдельности") return end
		removeItem(id,LIST[t] or ONE[t] or "Layer")
	end)
end)
local function reapply(pl,quiet)
	if not quiet then say("Обновляю…") end
	task.spawn(function()
		local h
		for _=1,60 do h=pl.Character and pl.Character:FindFirstChildOfClass("Humanoid") if h and h.Parent and h.Parent:FindFirstChild("Head") then break end task.wait(.1) end
		task.wait(.7)
		h=pl.Character and pl.Character:FindFirstChildOfClass("Humanoid") if not h or sel~=pl then return end
		for _,e in ipairs(table.clone(extra[pl] or {})) do
			if sel~=pl then return end
			if e.t=="bundle" then equipBundle(e.id) else equipOne(h,e.id,e.t) end
		end
		for id,kind in pairs(table.clone(hidden[pl] or {})) do removeItem(id,kind) end
		if not quiet then say("Обновлено ✓") end rebuildItems()
	end)
end
Y.reapply=reapply
rfB.MouseButton1Click:Connect(function()
	if not sel or not hum() then say("Персонаж ещё не появился") return end
	reapply(sel)
end)
local function watch(pl)
	pl.CharacterAdded:Connect(function()
		if not (extra[pl] or hidden[pl]) then return end
		if sel==pl then reapply(pl,true) else pend[pl]=true end
	end)
end
for _,pl in ipairs(Players:GetPlayers()) do watch(pl) end
Players.PlayerAdded:Connect(watch)
rstB.MouseButton1Click:Connect(function()
	local h=hum() if not h then say("Нечего сбрасывать") return end hidden[sel]=nil extra[sel]=nil
	Y.clean(h.Parent)
	if not orig[sel] then say("Сброшено") rebuildItems() return end
	task.spawn(function()
		local ok=pcall(h.ApplyDescriptionReset,h,orig[sel])
		say(ok and "Сброшено" or "Ошибка сброса") rebuildItems()
	end)
end)
showPage(1)

-- страница 4: толщина частей тела (меняется ширина X и глубина Z, высота остаётся; только у тебя на экране)
do
	local ROWS={{"Всё","all"},{"Голова","Head"},{"Торс","Torso"},{"Левая рука","LeftArm"},{"Правая рука","RightArm"},{"Левая нога","LeftLeg"},{"Правая нога","RightLeg"}}
	local KEYS={"Head","Torso","LeftArm","RightArm","LeftLeg","RightLeg"}
	local MIN,MAX=20,400
	Y.th={} local base=setmetatable({},{__mode="k"}) local ui={}
	local hd4=label(p4,"Толщина частей тела",14,0,330,20,18)
	local function parts(pl,key)
		local ch=pl.Character local h=ch and ch:FindFirstChildOfClass("Humanoid") local o={}
		if not h then return o end
		for _,n in ipairs((h.RigType==Enum.HumanoidRigType.R6 and R6P or R15P)[key] or {}) do
			local pt=ch:FindFirstChild(n) if pt and pt:IsA("BasePart") then o[#o+1]=pt end
		end
		return o
	end
	local function applyPl(pl)
		local t=Y.th[pl] if not t then return end
		for key,k in pairs(t) do
			for _,pt in ipairs(parts(pl,key)) do
				local b=base[pt] if not b then b=pt.Size base[pt]=b end
				local want=Vector3.new(b.X*k/100,b.Y,b.Z*k/100)
				if pt.Size~=want then pcall(function() pt.Size=want end) end
			end
		end
	end
	local function setK(key,v)
		local pl=sel if not pl then return end
		v=math.clamp(math.floor(v+.5),MIN,MAX)
		local t=Y.th[pl] or {} Y.th[pl]=t
		if key=="all" then for _,k in ipairs(KEYS) do t[k]=v ui[k](v) end else t[key]=v end
		ui[key](v) applyPl(pl)
	end
	for i,r in ipairs(ROWS) do
		local y=26+(i-1)*28 local key=r[2]
		label(p4,r[1],14,y,100,22,17)
		local track=new("Frame",p4,{Position=UDim2.fromOffset(120,y+9),Size=UDim2.fromOffset(170,6),BackgroundColor3=RGB(90,70,130),BorderSizePixel=0,ZIndex=5}) round(track)
		local fill=new("Frame",track,{Size=UDim2.fromScale(0,1),BackgroundColor3=RGB(200,170,245),BorderSizePixel=0,ZIndex=5}) round(fill)
		local knob=new("Frame",track,{AnchorPoint=Vector2.new(.5,.5),Size=UDim2.fromOffset(14,14),BackgroundColor3=RGB(255,225,240),BorderSizePixel=0,ZIndex=6}) round(knob)
		local val=label(p4,"",296,y,56,22,16,Enum.TextXAlignment.Right)
		ui[key]=function(v)
			local a=(v-MIN)/(MAX-MIN) fill.Size=UDim2.fromScale(a,1) knob.Position=UDim2.fromScale(a,.5) val.Text=v.."%"
		end
		ui[key](100)
		drag(hit(p4,112,y,186,24),function(p) setK(key,MIN+(MAX-MIN)*math.clamp((p.X-track.AbsolutePosition.X)/track.AbsoluteSize.X,0,1)) end)
	end
	local rs=btn(p4,"Сброс",UDim2.fromOffset(14,224),90,26)
	rs.MouseButton1Click:Connect(function()
		local pl=sel if not pl then return end
		if Y.th[pl] then for _,k in ipairs(KEYS) do Y.th[pl][k]=100 end applyPl(pl) Y.th[pl]=nil end
		for _,r in ipairs(ROWS) do ui[r[2]](100) end
	end)
	Y.r4=function()
		local pl=sel
		hd4.Text=pl and ("Толщина частей тела: "..pl.DisplayName) or "Сначала выбери игрока на первой странице."
		local t=pl and Y.th[pl]
		for _,k in ipairs(KEYS) do ui[k](t and t[k] or 100) end
		ui.all(100)
	end
	Y.r4()
	task.spawn(function() while alive do task.wait(.25) for pl in pairs(Y.th) do pcall(applyPl,pl) end end end)
end

-- ===== настройки =====
local set,sbar,sbody=panel(main,"⚙ Настройки ⚙",270,300)
set.AnchorPoint=Vector2.new(0,.5) set.Position=UDim2.new(1,12,.5,0) set.Visible=false
local s2=new("UIScale",set,{Scale=0})
petalLayer(sbody,8)
local function slider(y,name,min,max,key,apply)
	label(sbody,name,14,y,150,22,20)
	local val=label(sbody,"",170,y,86,22,20,Enum.TextXAlignment.Right)
	local track=new("Frame",sbody,{Position=UDim2.new(0,14,0,y+32),Size=UDim2.new(1,-28,0,8),BackgroundColor3=RGB(90,70,130),BorderSizePixel=0}) round(track)
	local fill=new("Frame",track,{Size=UDim2.fromScale(0,1),BackgroundColor3=RGB(200,170,245),BorderSizePixel=0}) round(fill)
	local knob=new("Frame",track,{AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromScale(0,.5),Size=UDim2.fromOffset(16,16),BackgroundColor3=RGB(255,225,240),BorderSizePixel=0,ZIndex=3}) round(knob)
	local function put(v)
		v=math.clamp(math.floor(v+.5),min,max) S[key]=v
		local a=(v-min)/(max-min)
		fill.Size=UDim2.fromScale(a,1) knob.Position=UDim2.fromScale(a,.5) val.Text=v.."%" apply()
	end
	put(math.clamp(tonumber(S[key]) or min,min,max))
	drag(hit(sbody,8,y+22,254,28),function(p) put(min+(max-min)*math.clamp((p.X-track.AbsolutePosition.X)/track.AbsoluteSize.X,0,1)) end,save)
end
slider(10,"Размер скрипта",30,150,"scale",function() sc.Scale=S.scale/100 end)
slider(66,"Прозрачность",1,100,"trans",applyAll)
label(sbody,"Цвет",14,120,200,22,20)
local cbtn=btn(sbody,"Палитра",UDim2.fromOffset(14,146),242,32)
label(sbody,"Язык",14,188,70,24,20)
local bRU,bEN=btn(sbody,"Русский",UDim2.fromOffset(84,186),84,28),btn(sbody,"English",UDim2.fromOffset(174,186),84,28)
local function setLang(l)
	S.lang=l bRU.BackgroundColor3=l=="ru" and RGB(190,120,200) or RGB(120,92,170) bEN.BackgroundColor3=l=="en" and RGB(190,120,200) or RGB(120,92,170)
	Y.dirty=true Y.sweep() save()
end
bRU.MouseButton1Click:Connect(function() setLang("ru") end) bEN.MouseButton1Click:Connect(function() setLang("en") end)

-- палитра: одна кнопка → окно с выбором цвета (оттенок + яркость)
local pk=new("TextButton",sbody,{Text="",AutoButtonColor=false,Size=UDim2.fromScale(1,1),BackgroundColor3=RGB(30,22,48),BackgroundTransparency=.05,BorderSizePixel=0,ZIndex=10,Visible=false}) round(pk,UDim.new(0,14))
local tgt,hh,ss,vv="text",0,0,1
local svBase=new("Frame",pk,{Position=UDim2.fromOffset(14,44),Size=UDim2.fromOffset(206,104),BorderSizePixel=0,BackgroundColor3=Color3.new(1,0,0)}) round(svBase,UDim.new(0,8))
local g1=new("Frame",svBase,{Size=UDim2.fromScale(1,1),BackgroundColor3=Color3.new(1,1,1),BorderSizePixel=0}) round(g1,UDim.new(0,8))
new("UIGradient",g1,{Transparency=NumberSequence.new{NumberSequenceKeypoint.new(0,0),NumberSequenceKeypoint.new(1,1)}})
local g2=new("Frame",svBase,{Size=UDim2.fromScale(1,1),BackgroundColor3=Color3.new(0,0,0),BorderSizePixel=0}) round(g2,UDim.new(0,8))
new("UIGradient",g2,{Rotation=90,Transparency=NumberSequence.new{NumberSequenceKeypoint.new(0,1),NumberSequenceKeypoint.new(1,0)}})
local svKnob=new("Frame",svBase,{AnchorPoint=Vector2.new(.5,.5),Size=UDim2.fromOffset(12,12),BackgroundTransparency=1,ZIndex=3}) round(svKnob) new("UIStroke",svKnob,{Color=Color3.new(1,1,1),Thickness=2})
local hueBar=new("Frame",pk,{Position=UDim2.fromOffset(230,44),Size=UDim2.fromOffset(26,104),BorderSizePixel=0,BackgroundColor3=Color3.new(1,1,1)}) round(hueBar,UDim.new(0,8))
local hk={} for i=0,6 do hk[#hk+1]=ColorSequenceKeypoint.new(i/6,Color3.fromHSV(i/6==1 and 0 or i/6,1,1)) end
new("UIGradient",hueBar,{Rotation=90,Color=ColorSequence.new(hk)})
local hueKnob=new("Frame",hueBar,{AnchorPoint=Vector2.new(.5,.5),Size=UDim2.fromOffset(30,5),BackgroundTransparency=1,ZIndex=3}) new("UIStroke",hueKnob,{Color=Color3.new(1,1,1),Thickness=2})
local prev=box(pk,14,160,40,28,Color3.new(1,1,1),.3,2)
local function pkApply()
	local c=Color3.fromHSV(hh,ss,vv)
	S[tgt]={math.floor(c.R*255+.5),math.floor(c.G*255+.5),math.floor(c.B*255+.5)}
	svBase.BackgroundColor3=Color3.fromHSV(hh,1,1) svKnob.Position=UDim2.fromScale(ss,1-vv) hueKnob.Position=UDim2.fromScale(.5,hh) prev.BackgroundColor3=c
	applyAll()
end
local tT,tP=btn(pk,"Текст",UDim2.fromOffset(14,8),116,26),btn(pk,"Панель",UDim2.fromOffset(140,8),116,26)
local function pkTarget(t)
	tgt=t tT.BackgroundColor3=t=="text" and RGB(190,120,200) or RGB(120,92,170) tP.BackgroundColor3=t=="panel" and RGB(190,120,200) or RGB(120,92,170)
	hh,ss,vv=C3(S[t]):ToHSV() pkApply()
end
tT.MouseButton1Click:Connect(function() pkTarget("text") end)
tP.MouseButton1Click:Connect(function() pkTarget("panel") end)
drag(hit(pk,14,44,206,104),function(p)
	ss=math.clamp((p.X-svBase.AbsolutePosition.X)/svBase.AbsoluteSize.X,0,1) vv=1-math.clamp((p.Y-svBase.AbsolutePosition.Y)/svBase.AbsoluteSize.Y,0,1) pkApply()
end,save)
drag(hit(pk,226,44,34,104),function(p) hh=math.clamp((p.Y-hueBar.AbsolutePosition.Y)/hueBar.AbsoluteSize.Y,0,.999) pkApply() end,save)
btn(pk,"Готово",UDim2.fromOffset(150,160),106,28).MouseButton1Click:Connect(function() pk.Visible=false save() end)
cbtn.MouseButton1Click:Connect(function() pk.Visible=true pkTarget("text") end)

-- ===== кнопки панели =====
local setBtn=btn(bar,"⚙",UDim2.fromOffset(8,5))
local minBtn=btn(bar,"—",UDim2.new(1,-66,0,5))
local clsBtn=btn(bar,"X",UDim2.new(1,-34,0,5))
local sClose=btn(sbar,"X",UDim2.new(1,-34,0,5))
local setOpen,mini=false,false
local function showSet(on)
	setOpen=on if on then set.Visible=true else pk.Visible=false end
	TS:Create(s2,TweenInfo.new(.3,Enum.EasingStyle.Back,on and Enum.EasingDirection.Out or Enum.EasingDirection.In),{Scale=on and 1 or 0}):Play()
	if not on then task.delay(.3,function() if not setOpen then set.Visible=false end end) end
end
setBtn.MouseButton1Click:Connect(function() showSet(not setOpen) end)
sClose.MouseButton1Click:Connect(function() showSet(false) end)
minBtn.MouseButton1Click:Connect(function()
	mini=not mini modalB.Modal=not mini if mini then showSet(false) end
	TS:Create(main,TweenInfo.new(.35,Enum.EasingStyle.Quint),{Size=UDim2.fromOffset(W,mini and 36 or H)}):Play()
end)
local conn
clsBtn.MouseButton1Click:Connect(function()
	TS:Create(sc,TweenInfo.new(.3,Enum.EasingStyle.Back,Enum.EasingDirection.In),{Scale=0}):Play()
	task.wait(.3) alive=false sup.closed=true sup.dead=true if conn then conn:Disconnect() end gui:Destroy()
end)

-- ===== анимация =====
Y.sweep0=function()
	if S.lang~="en" and not Y.dirty then return end
	local en=S.lang=="en"
	for _,x in ipairs(gui:GetDescendants()) do
		if x:IsA("TextLabel") or x:IsA("TextButton") or x:IsA("TextBox") then
			local r=Y.o[x] if not r then r={} Y.o[x]=r end
			if not x:IsA("TextBox") then
				if r.t~=x.Text then r.o=x.Text end
				local n=en and Y.T(r.o) or r.o
				if x.Text~=n then x.Text=n end r.t=n
			end
			if x:IsA("TextBox") then
				if r.pt~=x.PlaceholderText then r.p=x.PlaceholderText end
				local n=en and Y.T(r.p) or r.p
				if x.PlaceholderText~=n then x.PlaceholderText=n end r.pt=n
			end
		end
	end
	Y.dirty=en
end
Y.sweep=function() local ok,e=pcall(Y.sweep0) if not ok then warn("YuriPanel sweep: "..tostring(e)) end end
pcall(setLang,S.lang)
pcall(applyAll)
task.spawn(function() local ok,e=pcall(refresh) if not ok then LOG("refresh:",e) end end)
TS:Create(sc,TweenInfo.new(.6,Enum.EasingStyle.Back),{Scale=S.scale/100}):Play()
local t0,acc=os.clock(),0
conn=RS.RenderStepped:Connect(function(dt)
	if not alive then if conn then conn:Disconnect() end return end
	local okf,ef=pcall(function()
	local t=os.clock()-t0
	main.Position=main.Position:Lerp(tp,math.min(1,dt*16))
	local ap,as,scr=main.AbsolutePosition,main.AbsoluteSize,gui.AbsoluteSize   -- не даём панели уйти за экран: минимум 10% остаётся видно
	if scr.X>0 and scr.Y>0 then
		local dx,dy=0,0
		if ap.X<-as.X*.8 then dx=-as.X*.8-ap.X elseif ap.X>scr.X-as.X*.2 then dx=scr.X-as.X*.2-ap.X end
		local vy=math.max(30,as.Y*.2)
		if ap.Y<0 then dy=-ap.Y elseif ap.Y>scr.Y-vy then dy=scr.Y-vy-ap.Y end
		if dx~=0 or dy~=0 then local f=UDim2.fromOffset(dx/sc.Scale,dy/sc.Scale) main.Position+=f tp+=f end
	end
	for _,p in ipairs(allP) do                                    -- лепестки падают и тают у нижнего края
		p.y+=p.v*dt p.rot+=p.rs*dt
		p.g.Size=UDim2.fromOffset(p.s*(.55+.45*math.abs(math.cos(t*p.sp+p.ph))),p.s*1.2)
		p.g.Position=UDim2.new(p.x,math.sin(t*p.sp+p.ph)*p.amp,p.y,0)
		p.g.Rotation=p.rot
		p.g.GroupTransparency=math.clamp((p.y-.78)/.2,0,1)
		if p.y>1.02 then spawn(p,false) end
	end
	if yuMesh then yuMesh.CFrame=CFrame.Angles(0,math.sin(t*.8)*.3,0) elseif yuImg then yuImg.Rotation=math.sin(t*1.1)*2 end
	stroke.Color=RGB(196,166,240):Lerp(RGB(255,190,225),(math.sin(t*1.5)+1)/2)
	acc+=dt if acc>.3 then acc=0 upd() Y.sweep() end
	end) if not okf then LOG(ef) end
end)
LOG("loaded")
end
-- запуск один раз, без автоперезапуска
local sup={}
local ok,err=xpcall(BUILD,function(e) return tostring(e).."\n"..tostring(debug.traceback()) end,sup)
if not ok then G.YuriPanelOn=nil pcall(warn,"[YuriPanel] ERROR: "..tostring(err)) SHOW("YuriPanel error:\n"..tostring(err):sub(1,700),60,true) end

end

local button3 = Instance.new("TextButton")
button3.Name = "Script3"
button3.Text = "Script 3"
button3.Font = Enum.Font.GothamBold
button3.TextSize = 16
button3.TextColor3 = Color3.new(1, 1, 1)
button3.BackgroundColor3 = BTN_OFF_COLOR
button3.BackgroundTransparency = 0.5
button3.Size = UDim2.new(1, -24, 0, 40)
button3.Position = UDim2.fromOffset(12, 108)
button3.ZIndex = 3
button3.Parent = content
button3.MouseButton1Click:Connect(function() task.spawn(RunYuriPanel) end)

-- ===== Панель Da hood (компактная, 5 кнопок, перетаскивается) =====
local DH_BTN_W = 46    -- ширина кнопки
local DH_BTN_H = 28    -- высота кнопки
local DH_GAP = 6       -- расстояние между кнопками
local DH_PAD = 8       -- поля вокруг кнопок (за них можно тянуть панель)
local DH_CORNER = UDim.new(0, 10)
local DH_FULL = UDim2.fromOffset(DH_PAD * 2 + DH_BTN_W * 5 + DH_GAP * 4, DH_PAD * 2 + DH_BTN_H)

local dhPanel = Instance.new("Frame")
dhPanel.Name = "DaHoodPanel"
dhPanel.AnchorPoint = Vector2.new(0.5, 0.5)
dhPanel.Size = UDim2.new(0, 0, 0, 0)
dhPanel.BackgroundColor3 = Color3.new(1, 1, 1)
dhPanel.BorderSizePixel = 0
dhPanel.ClipsDescendants = true
dhPanel.Active = true
dhPanel.Visible = false
dhPanel.ZIndex = 50 -- поверх главной панели
dhPanel.Parent = gui
Instance.new("UICorner", dhPanel).CornerRadius = DH_CORNER

local dhBg = Instance.new("ImageLabel")
dhBg.Name = "Texture"
dhBg.Size = UDim2.fromScale(1, 1)
dhBg.BackgroundTransparency = 1
dhBg.Image = TEXTURE_ID
dhBg.ImageTransparency = 0.55
dhBg.ScaleType = Enum.ScaleType.Stretch
dhBg.ZIndex = 50
dhBg.Parent = dhPanel
Instance.new("UICorner", dhBg).CornerRadius = DH_CORNER

-- Отдельный контейнер для кнопок (текстура НЕ должна лежать рядом с раскладкой)
local dhHolder = Instance.new("Frame")
dhHolder.Name = "Buttons"
dhHolder.Size = UDim2.fromScale(1, 1)
dhHolder.BackgroundTransparency = 1
dhHolder.BorderSizePixel = 0
dhHolder.ZIndex = 51
dhHolder.Parent = dhPanel

local dhLayout = Instance.new("UIListLayout")
dhLayout.FillDirection = Enum.FillDirection.Horizontal
dhLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
dhLayout.VerticalAlignment = Enum.VerticalAlignment.Center
dhLayout.Padding = UDim.new(0, DH_GAP)
dhLayout.Parent = dhHolder

-- ===== Кнопка 1: телепорт вокруг таргета =====
local DH_TP_MIN = 14      -- мин. дистанция до цели (студы)
local DH_TP_MAX = 20      -- макс. дистанция до цели (студы)
local DH_TP_INTERVAL = 0.1 / 3 -- как часто менять позицию (сек), в 3 раза быстрее

local dhButtons = {}
local dhRng = Random.new()
local dhActive = false
local dhTargetName = nil   -- ник запомненного игрока
local dhOffset = Vector3.zero
local dhNextTp = 0
local dhRealCF = nil       -- настоящая позиция (на твоём экране)
local dhRealHRP = nil

local function dhSetIndicator(idx, on)
	local b = dhButtons[idx]
	if not b then return end
	local st = b:FindFirstChildOfClass("UIStroke")
	if not st then
		st = Instance.new("UIStroke")
		st.Color = Color3.new(1, 1, 1)
		st.Thickness = 1.5
		st.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		st.Parent = b
	end
	st.Enabled = on
end

-- Ближайший к центру экрана игрок
local function dhPickTarget()
	local cam = workspace.CurrentCamera
	local center = cam.ViewportSize / 2
	local bestName, bestDist = nil, math.huge
	for _, plr in ipairs(Players:GetPlayers()) do
		if plr ~= player then
			local char = plr.Character
			local hrp = char and char:FindFirstChild("HumanoidRootPart")
			if hrp then
				local v, onScreen = cam:WorldToViewportPoint(hrp.Position)
				if onScreen then
					local d = (Vector2.new(v.X, v.Y) - center).Magnitude
					if d < bestDist then
						bestDist = d
						bestName = plr.Name
					end
				end
			end
		end
	end
	return bestName
end

-- Случайное смещение: любое направление, кроме вниз; дистанция 12-18
local function dhRandomOffset()
	local dist = dhRng:NextNumber(DH_TP_MIN, DH_TP_MAX)
	local ang = dhRng:NextNumber(0, math.pi * 2)
	local elev = dhRng:NextNumber(0, math.pi / 2) -- 0 = вбок, pi/2 = строго вверх
	return Vector3.new(
		math.cos(elev) * math.cos(ang),
		math.sin(elev),
		math.cos(elev) * math.sin(ang)
	) * dist
end

-- Красный "призрак" твоего тела в месте телепорта (видишь только ты)
local dhGhost = nil
local dhGhostChar = nil
local dhGhostPairs = {}
local dhTargetHL = nil -- синяя неоновая обводка таргета (видишь только ты)

local function dhUpdateTargetHL(tChar)
	if not tChar then return end
	if not dhTargetHL then
		local hl = Instance.new("Highlight")
		hl.Name = "DaHoodTargetOutline"
		hl.FillTransparency = 1 -- внутри полностью прозрачно
		hl.OutlineColor = Color3.fromRGB(0, 140, 255) -- неоново-синий
		hl.OutlineTransparency = 0
		hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
		dhTargetHL = hl
	end
	if dhTargetHL.Adornee ~= tChar then
		dhTargetHL.Adornee = tChar
	end
	if dhTargetHL.Parent ~= workspace.CurrentCamera then
		dhTargetHL.Parent = workspace.CurrentCamera
	end
end

local function dhDestroyGhost()
	if dhTargetHL then dhTargetHL:Destroy() end
	dhTargetHL = nil
	if dhGhost then dhGhost:Destroy() end
	dhGhost = nil
	dhGhostChar = nil
	dhGhostPairs = {}
end

local function dhBuildGhost(char)
	dhDestroyGhost()
	local model = Instance.new("Model")
	model.Name = "DaHoodGhost"
	for _, d in ipairs(char:GetDescendants()) do
		if d:IsA("BasePart") and d.Name ~= "HumanoidRootPart" and d.Transparency < 1 then
			local ok, c = pcall(function() return d:Clone() end)
			if ok and c then
				for _, ch in ipairs(c:GetChildren()) do
					if not ch:IsA("DataModelMesh") then ch:Destroy() end
				end
				if c:IsA("MeshPart") then c.TextureID = "" end
				c.Anchored = true
				c.CanCollide = false
				c.CanTouch = false
				c.CanQuery = false
				c.CastShadow = false
				c.Massless = true
				c.Material = Enum.Material.SmoothPlastic
				c.Color = Color3.fromRGB(90, 0, 0)
				c.Transparency = 0.99 -- части почти невидимы, вид даёт Highlight
				c.Parent = model
				table.insert(dhGhostPairs, { d, c })
			end
		end
	end
	local hl = Instance.new("Highlight")
	hl.Adornee = model
	hl.FillColor = Color3.fromRGB(90, 0, 0) -- тёмно-красная заливка
	hl.FillTransparency = 0.8 -- прозрачность 80%
	hl.OutlineColor = Color3.fromRGB(255, 0, 0)
	hl.OutlineTransparency = 0
	hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
	hl.Parent = model
	model.Parent = workspace.CurrentCamera
	dhGhost = model
	dhGhostChar = char
end

local function dhUpdateGhost(char, real, fake)
	if dhGhostChar ~= char or not dhGhost then
		dhBuildGhost(char)
	end
	if dhGhost.Parent == nil then
		dhGhost.Parent = workspace.CurrentCamera
	end
	for _, pair in ipairs(dhGhostPairs) do
		local src, g = pair[1], pair[2]
		if src.Parent then
			g.CFrame = fake * real:ToObjectSpace(src.CFrame)
		end
	end
end

local function dhNotify(text)
	pcall(function()
		game:GetService("StarterGui"):SetCore("SendNotification", {
			Title = "Da hood",
			Text = text,
			Duration = 2,
		})
	end)
end

-- Кнопка 2: телепорт вокруг запомненного таргета (вкл/выкл)
local function dhToggleTeleport()
	if dhActive then
		dhActive = false
		dhDestroyGhost()
		dhSetIndicator(2, false)
		return
	end
	if not dhTargetName then
		dhNotify("Pick a target with button 1 first")
		return
	end
	dhOffset = dhRandomOffset()
	dhNextTp = 0
	dhActive = true
	dhSetIndicator(2, true)
end

-- Кнопка 1: выбор цели (ближайший к центру экрана), запоминает до повторного нажатия
local function dhToggleSelect()
	if dhTargetName then
		dhTargetName = nil -- забываем игрока
		if dhActive then
			dhActive = false
			dhDestroyGhost()
			dhSetIndicator(2, false)
		end
		dhSetIndicator(1, false)
		return
	end
	local name = dhPickTarget()
	if not name then
		dhNotify("No players on screen")
		return
	end
	dhTargetName = name
	dhSetIndicator(1, true)
end

-- Перед отрисовкой возвращаем настоящую позицию: камера и физика
-- работают с ней (стоишь/ходишь нормально, не падаешь)
RunService:BindToRenderStep("DaHoodRestore", Enum.RenderPriority.First.Value, function()
	if dhRealCF then
		if dhRealHRP and dhRealHRP.Parent then
			dhRealHRP.CFrame = dhRealCF
		end
		dhRealCF = nil
		dhRealHRP = nil
	end
end)

-- После физики подменяем позицию на телепортированную (её видят другие)
local dhHeartbeat = RunService.Heartbeat:Connect(function()
	if not dhActive or not dhTargetName then return end
	local char = player.Character
	local hrp = char and char:FindFirstChild("HumanoidRootPart")
	local target = Players:FindFirstChild(dhTargetName)
	local tChar = target and target.Character
	local tHrp = tChar and tChar:FindFirstChild("HumanoidRootPart")
	if not (hrp and tHrp) then
		if dhGhost then dhGhost.Parent = nil end -- цель пропала: прячем призрака
		if dhTargetHL then dhTargetHL.Parent = nil end
		return
	end
	dhUpdateTargetHL(tChar)

	local now = os.clock()
	if now >= dhNextTp then
		dhNextTp = now + DH_TP_INTERVAL
		dhOffset = dhRandomOffset()
	end

	local real = hrp.CFrame
	local fake = CFrame.new(tHrp.Position + dhOffset) * (real - real.Position)
	dhUpdateGhost(char, real, fake) -- до подмены позиции, пока части на месте
	dhRealCF = real
	dhRealHRP = hrp
	hrp.CFrame = fake
end)

gui.Destroying:Connect(function()
	dhActive = false
	dhHeartbeat:Disconnect()
	dhDestroyGhost()
	if dhRealCF and dhRealHRP and dhRealHRP.Parent then
		dhRealHRP.CFrame = dhRealCF
	end
	pcall(function() RunService:UnbindFromRenderStep("DaHoodRestore") end)
end)

-- ===== Кнопка 3: Silent aim (перенесён из Sandevistan) =====
-- Цель = ближайший к центру экрана видимый игрок. Камера НЕ двигается.
local dhToggleSilent = nil
-- Круга и ограничения по радиусу нет: цель = ближайший к центру экрана видимый игрок. Чёрная линия = куда целится. Камера НЕ двигается.
-- Все вычисления делаются раз в кадр (saUpdate), ВНЕ хуков; хуки только отдают готовые значения.
do
	local Workspace = workspace
	local UIS = UserInputService
	local BLACK = Color3.new(0, 0, 0)
	local C = {
		CamPart = "Head",   -- куда целится
		SilentHold = 0.4,   -- сек после нажатия/тапа, пока подмена прицела активна
		SilentWallCheck = true, -- не целится в игроков за стенами
	}
	local saAlive = true
	local silentOn = false
	local ringGui
	local SA_BIND = "DaHoodSilentUpdate"
	local function track(c) return c end
	-- общее состояние (хуки ставятся один раз за сессию и читают только его)
	local S
	do
		local env = (getgenv and getgenv()) or _G
		S = env.__SandSilent
		if not S then
			S = { on = false, held = {}, shotUntil = 0 }
			env.__SandSilent = S
		end
		if S.cleanup then pcall(S.cleanup) end
		S.on, S.part, S.pos, S.cf = false, nil, nil, nil
		S.held, S.shotUntil = {}, 0
	end
	local line, dot, glitchFolder
	local lastSilentTap = 0

	local function clearAimAttrs()
		pcall(function()
			player:SetAttribute("SandevistanAimPos", nil)
			player:SetAttribute("SandevistanAimTarget", nil)
		end)
	end

	local function saTarget(plr)
		local ch = plr.Character
		if not ch then return nil end
		local h = ch:FindFirstChildOfClass("Humanoid")
		if not h or h.Health <= 0 then return nil end
		local part = ch:FindFirstChild(C.CamPart) or ch:FindFirstChild("HumanoidRootPart")
		if part and part:IsA("BasePart") then return part end
		return nil
	end

	-- wallcheck: луч от камеры до цели; игроки (все персонажи) лучом игнорируются,
	-- блокируют только карта/стены/объекты (прозрачные без коллизии не мешают)
	local wallParams = RaycastParams.new()
	wallParams.FilterType = Enum.RaycastFilterType.Exclude
	wallParams.IgnoreWater = true
	pcall(function() wallParams.RespectCanCollide = true end)
	local function saVisible(origin, part)
		local delta = part.Position - origin
		local ok, hit = pcall(function()
			return Workspace:Raycast(origin, delta, wallParams)
		end)
		if not ok then return true end
		return hit == nil
	end

	-- ===== аура цели: спокойная неоновая обводка + настоящие глюк-эффекты =====
	-- База (всегда видна и не мерцает хаотично): ровная светлая обводка + слабая заливка, цель легко узнать.
	-- Поверх короткими вспышками (раз в ~0.5-1.5 с по 0.07-0.17 с): RGB-расслоение (голубой и маджента «призраки»
	-- расходятся в стороны), горизонтальные срывы полос (тиринг), срыв отдельных частей тела вбок, дёрганье и обрыв контура.
	-- Между вспышками остаётся только едва заметное дрожание RGB-призраков.
	local BASE = Color3.fromRGB(190, 255, 255)
	local CY = Color3.fromRGB(0, 255, 255)
	local MG = Color3.fromRGB(255, 0, 200)
	local WH = Color3.new(1, 1, 1)
	local SLICE_COUNT = 4
	local SLICE_COLORS = { CY, MG, WH }
	local glitch = { char = nil, root = nil, items = {}, slices = {}, hl = nil, nextTick = 0, nextScan = 0, nextBurst = 0, burstUntil = 0, count = 0 }

	local function rnd(a, b) return a + math.random() * (b - a) end

	local function glitchClear()
		for _, it in ipairs(glitch.items) do
			pcall(function() it.sel:Destroy() end)
			pcall(function() it.a1:Destroy() end)
			pcall(function() it.a2:Destroy() end)
		end
		for _, sl in ipairs(glitch.slices) do
			pcall(function() sl:Destroy() end)
		end
		glitch.items, glitch.slices = {}, {}
		if glitch.hl then pcall(function() glitch.hl:Destroy() end) end
		glitch.hl, glitch.char, glitch.root, glitch.count = nil, nil, nil, 0
	end

	local function glitchParts(char)
		local list = {}
		for _, part in ipairs(char:GetDescendants()) do
			if part:IsA("BasePart") and part.Name ~= "HumanoidRootPart" and part.Transparency < 0.95 then
				table.insert(list, part)
			end
		end
		return list
	end

	local function glitchBuild(char)
		glitchClear()
		if not glitchFolder then return end
		glitch.char = char
		glitch.root = char:FindFirstChild("HumanoidRootPart") or char.PrimaryPart
		glitch.nextBurst = os.clock() + 0.35
		glitch.burstUntil = 0
		local list = glitchParts(char)
		glitch.count = #list
		for _, part in ipairs(list) do
			-- ровный тонкий контур части тела (стабильный цвет)
			local sel = Instance.new("SelectionBox")
			sel.Adornee = part
			sel.LineThickness = 0.025
			sel.Color3 = BASE
			sel.SurfaceTransparency = 1
			sel.Parent = glitchFolder

			-- два RGB-«призрака»: голубой и маджента
			local a1 = Instance.new("BoxHandleAdornment")
			a1.Adornee = part
			a1.AlwaysOnTop = true
			a1.ZIndex = 2
			a1.Size = part.Size
			a1.Color3 = CY
			a1.Transparency = 0.85
			a1.Parent = glitchFolder

			local a2 = Instance.new("BoxHandleAdornment")
			a2.Adornee = part
			a2.AlwaysOnTop = true
			a2.ZIndex = 3
			a2.Size = part.Size
			a2.Color3 = MG
			a2.Transparency = 0.85
			a2.Parent = glitchFolder

			table.insert(glitch.items, { part = part, sel = sel, a1 = a1, a2 = a2, ph = math.random() * 6.28 })
		end
		-- горизонтальные полосы-«срывы» (видны только во время вспышки)
		if glitch.root then
			for _ = 1, SLICE_COUNT do
				local sl = Instance.new("BoxHandleAdornment")
				sl.Adornee = glitch.root
				sl.AlwaysOnTop = true
				sl.ZIndex = 4
				sl.Size = Vector3.new(4, 0.2, 2)
				sl.Transparency = 0.4
				sl.Visible = false
				sl.Parent = glitchFolder
				table.insert(glitch.slices, sl)
			end
		end
		pcall(function()
			local hl = Instance.new("Highlight")
			hl.Adornee = char
			hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
			hl.FillColor = CY
			hl.FillTransparency = 0.85
			hl.OutlineColor = BASE
			hl.OutlineTransparency = 0.1
			hl.Parent = glitchFolder
			glitch.hl = hl
		end)
	end

	local function glitchStep(now)
		if now < glitch.nextTick then return end
		-- расписание вспышек: короткая вспышка, потом пауза
		if now >= glitch.nextBurst and now >= glitch.burstUntil then
			glitch.burstUntil = now + rnd(0.07, 0.17)
			glitch.nextBurst = glitch.burstUntil + rnd(0.5, 1.5)
		end
		local burst = now < glitch.burstUntil
		glitch.nextTick = now + (burst and rnd(0.03, 0.055) or 0.06)

		local root = glitch.root
		local rv = Vector3.xAxis
		if root and root.Parent then rv = root.CFrame.RightVector end
		-- сдвиг вдоль «правой» оси персонажа, пересчитанный в локальные координаты части (расслоение идёт в одну сторону для всего тела)
		local function shift(part, d, y)
			return CFrame.new(part.CFrame:VectorToObjectSpace(rv * d) + Vector3.new(0, y or 0, 0))
		end

		if burst then
			local split = rnd(0.18, 0.4)            -- сила RGB-расслоения
			local dir = (math.random() < 0.5) and 1 or -1
			for _, it in ipairs(glitch.items) do
				local part = it.part
				local sz = part.Size
				local pad = Vector3.new(0.04, 0.04, 0.04)
				it.sel.Transparency = (math.random() < 0.12) and 1 or 0 -- редкий обрыв контура части
				if math.random() < 0.25 then
					-- часть тела «срывается»: тонкая полоса уезжает вбок
					it.a1.Size = Vector3.new(sz.X * 1.1, math.min(rnd(0.08, 0.3), sz.Y), sz.Z * 1.1)
					it.a1.CFrame = shift(part, dir * rnd(0.25, 0.6), rnd(-sz.Y / 2, sz.Y / 2))
					it.a2.Size = sz + pad
					it.a2.CFrame = shift(part, -dir * split * 0.6)
				else
					-- RGB-расслоение: голубой и маджента расходятся в разные стороны
					it.a1.Size = sz + pad
					it.a1.CFrame = shift(part, dir * split)
					it.a2.Size = sz + pad
					it.a2.CFrame = shift(part, -dir * split)
				end
				it.a1.Color3 = (math.random() < 0.06) and WH or CY
				it.a2.Color3 = MG
				it.a1.Transparency = rnd(0.3, 0.5)
				it.a2.Transparency = rnd(0.35, 0.55)
			end
			-- тиринг: несколько тонких горизонтальных полос поперёк тела, сдвинутых в стороны
			for _, sl in ipairs(glitch.slices) do
				if math.random() < 0.7 then
					sl.Visible = true
					sl.Size = Vector3.new(rnd(3.2, 5), rnd(0.12, 0.35), rnd(1.6, 2.4))
					sl.CFrame = CFrame.new(rnd(-0.9, 0.9) * dir, rnd(-3, 2.6), 0)
					sl.Color3 = SLICE_COLORS[math.random(#SLICE_COLORS)]
					sl.Transparency = rnd(0.2, 0.5)
				else
					sl.Visible = false
				end
			end
			-- общий контур: на миг дёргается цвет или пропадает
			local hl = glitch.hl
			if hl then
				local r = math.random()
				if r < 0.25 then
					hl.OutlineTransparency = 1
				else
					hl.OutlineTransparency = 0.1
					hl.OutlineColor = (r < 0.55) and ((math.random() < 0.5) and CY or MG) or BASE
				end
				hl.FillTransparency = rnd(0.6, 0.78)
			end
		else
			-- между вспышками: ровная аура, призраки чуть дрожат и почти прозрачны
			for _, it in ipairs(glitch.items) do
				local part = it.part
				local dx = math.sin(now * 5 + it.ph) * 0.05
				it.sel.Transparency = 0
				it.a1.Size = part.Size + Vector3.new(0.03, 0.03, 0.03)
				it.a2.Size = part.Size + Vector3.new(0.03, 0.03, 0.03)
				it.a1.CFrame = shift(part, dx)
				it.a2.CFrame = shift(part, -dx)
				it.a1.Color3, it.a2.Color3 = CY, MG
				it.a1.Transparency, it.a2.Transparency = 0.85, 0.85
			end
			for _, sl in ipairs(glitch.slices) do sl.Visible = false end
			local hl = glitch.hl
			if hl then
				hl.OutlineColor, hl.OutlineTransparency = BASE, 0.1
				hl.FillColor, hl.FillTransparency = CY, 0.85
			end
		end
	end

	local function glitchUpdate(char)
		local now = os.clock()
		if glitch.char ~= char then
			glitchBuild(char)
		elseif now >= glitch.nextScan then
			glitch.nextScan = now + 1
			local ok, n = pcall(function() return #glitchParts(char) end)
			if ok and n ~= glitch.count then glitchBuild(char) end
		end
		glitchStep(now)
	end

	local function saUpdate()
		local cam = Workspace.CurrentCamera
		if not cam then S.part = nil return end
		local vp = cam.ViewportSize
		local cx, cy = vp.X / 2, vp.Y / 2
		local best, bestD, bv = nil, math.huge, nil -- без ограничения по радиусу: ближайший к центру экрана из видимых
		if S.on then
			local origin = cam.CFrame.Position
			if C.SilentWallCheck then
				local ignore = {}
				for _, plr in ipairs(Players:GetPlayers()) do
					if plr.Character then table.insert(ignore, plr.Character) end
				end
				wallParams.FilterDescendantsInstances = ignore
			end
			for _, plr in ipairs(Players:GetPlayers()) do
				if plr ~= player then
					local part = saTarget(plr)
					if part then
						local v, onScreen = cam:WorldToViewportPoint(part.Position)
						if onScreen and v.Z > 0 then
							local d = math.sqrt((v.X - cx) ^ 2 + (v.Y - cy) ^ 2)
							if d <= bestD and (not C.SilentWallCheck or saVisible(origin, part)) then
								best, bestD, bv = part, d, v
							end
						end
					end
				end
			end
		end
		if best then
			local pos = best.Position
			local s = cam:WorldToScreenPoint(pos)
			S.part, S.pos, S.cf = best, pos, CFrame.new(pos)
			S.cam, S.camPos = cam, cam.CFrame.Position
			if best.Parent then pcall(glitchUpdate, best.Parent) end
			S.vx, S.vy, S.sx, S.sy = bv.X, bv.Y, s.X, s.Y
			pcall(function()
				player:SetAttribute("SandevistanAimPos", pos)
				player:SetAttribute("SandevistanAimTarget", best.Parent and best.Parent.Name or "")
			end)
		else
			S.part = nil
			clearAimAttrs()
			if glitch.char then glitchClear() end
		end
		if line and dot then
			if best then
				local dx, dy = bv.X - cx, bv.Y - cy
				line.Visible, dot.Visible = true, true
				line.Position = UDim2.fromOffset(cx, cy)
				line.Size = UDim2.fromOffset(math.sqrt(dx * dx + dy * dy), 1)
				line.Rotation = math.deg(math.atan2(dy, dx))
				dot.Position = UDim2.fromOffset(bv.X, bv.Y)
			else
				line.Visible, dot.Visible = false, false
			end
		end
	end

	-- круг (чёрный) и красная линия до цели
	local function setOverlay(on)
		glitchClear()
		if ringGui then pcall(function() ringGui:Destroy() end) end
		ringGui, line, dot, glitchFolder = nil, nil, nil, nil
		if not on then return end
		pcall(function()
			local g = Instance.new("ScreenGui")
			g.Name = "SandevistanSilentRing"
			g.ResetOnSpawn = false
			g.IgnoreGuiInset = true
			g.DisplayOrder = 50
			g.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
			local okMount = pcall(function() g.Parent = gui.Parent end)
			if not (okMount and g.Parent) then g:Destroy() return end

			line = Instance.new("Frame")
			line.AnchorPoint = Vector2.new(0, 0.5)
			line.BackgroundColor3 = BLACK
			line.BorderSizePixel = 0
			line.Visible = false
			line.Active = false
			pcall(function() line.Interactable = false end)
			line.Parent = g

			dot = Instance.new("Frame")
			dot.AnchorPoint = Vector2.new(0.5, 0.5)
			dot.Size = UDim2.fromOffset(6, 6)
			dot.BackgroundColor3 = BLACK
			dot.BorderSizePixel = 0
			dot.Visible = false
			dot.Active = false
			pcall(function() dot.Interactable = false end)
			dot.Parent = g
			Instance.new("UICorner", dot).CornerRadius = UDim.new(1, 0)

			glitchFolder = Instance.new("Folder")
			glitchFolder.Name = "Glitch"
			glitchFolder.Parent = g

			ringGui = g
		end)
	end

	-- хуки (один раз за сессию, читают только общее состояние S)
	local function installHooks()
		if S.hooked then return true end
		if not (hookmetamethod and newcclosure and checkcaller and getnamecallmethod) then return false end
		local ok = pcall(function()
			local mouse = player:GetMouse()
			local ws = Workspace
			local CoreGuiSvc = game:GetService("CoreGui")

			local function shooting()
				return next(S.held) ~= nil or os.clock() < S.shotUntil
			end
			-- вызов из CoreScripts (камера, Poppercam) не трогаем; обход через .Parent, без методов
			local function fromCore()
				local ok2, res = pcall(function()
					local node = getcallingscript and getcallingscript()
					for _ = 1, 12 do
						if not node then return false end
						if node == CoreGuiSvc or node.Name == "PlayerModule" or node.Name == "RobloxGui" then return true end
						node = node.Parent
					end
					return false
				end)
				return ok2 and res
			end
			local function restore(m)
				if setnamecallmethod then pcall(setnamecallmethod, m) end
			end

			local oldIndex
			oldIndex = hookmetamethod(game, "__index", newcclosure(function(self, key)
				if S.on and S.part and self == mouse and not checkcaller() and shooting() then
					if key == "Hit" then
						return S.cf
					elseif key == "Target" then
						return S.part
					elseif key == "UnitRay" then
						return Ray.new(S.camPos, (S.pos - S.camPos).Unit)
					elseif key == "X" then
						return S.sx
					elseif key == "Y" then
						return S.sy
					end
				end
				return oldIndex(self, key)
			end))

			local oldNC
			oldNC = hookmetamethod(game, "__namecall", newcclosure(function(self, ...)
				local method = getnamecallmethod()
				if S.on and S.part and not checkcaller() and shooting() then
					if self == ws then
						if method == "Raycast" then
							local o, d = ...
							if typeof(o) == "Vector3" and typeof(d) == "Vector3" and not fromCore() then
								local delta = S.pos - o
								if delta.Magnitude > 0.5 then
									local args = { ... }
									args[2] = delta.Unit * math.max(d.Magnitude, delta.Magnitude + 5)
									restore(method)
									return oldNC(self, table.unpack(args))
								end
							end
						elseif method == "FindPartOnRay" or method == "FindPartOnRayWithIgnoreList"
							or method == "FindPartOnRayWithWhitelist" then
							local r = ...
							if typeof(r) == "Ray" and not fromCore() then
								local delta = S.pos - r.Origin
								if delta.Magnitude > 0.5 then
									local args = { ... }
									args[1] = Ray.new(r.Origin, delta.Unit * math.max(r.Direction.Magnitude, delta.Magnitude + 5))
									restore(method)
									return oldNC(self, table.unpack(args))
								end
							end
						end
					elseif self == S.cam then
						if method == "ScreenPointToRay" and not fromCore() then
							local _, _, depth = ...
							restore(method)
							return oldNC(self, S.sx, S.sy, depth)
						elseif method == "ViewportPointToRay" and not fromCore() then
							local _, _, depth = ...
							restore(method)
							return oldNC(self, S.vx, S.vy, depth)
						end
					elseif self == UIS and method == "GetMouseLocation" and not fromCore() then
						return Vector2.new(S.vx, S.vy)
					end
				end
				return oldNC(self, ...)
			end))
		end)
		S.hooked = ok
		return ok
	end

	-- момент выстрела/броска: ЛКМ, тап, R2
	local function isFire(i)
		local t = i.UserInputType
		return t == Enum.UserInputType.MouseButton1 or t == Enum.UserInputType.Touch
			or (t == Enum.UserInputType.Gamepad1 and i.KeyCode == Enum.KeyCode.ButtonR2)
	end
	track(UIS.InputBegan:Connect(function(i)
		if isFire(i) then
			S.held[i] = true
			S.shotUntil = os.clock() + C.SilentHold
		end
	end))
	track(UIS.InputEnded:Connect(function(i)
		if S.held[i] then
			S.held[i] = nil
			S.shotUntil = os.clock() + C.SilentHold
		end
	end))

	dhToggleSilent = function()
		if not saAlive then return end
		local now = os.clock()
		if now - lastSilentTap < 0.2 then return end -- защита от двойного срабатывания
		lastSilentTap = now
		silentOn = not silentOn
		S.on = silentOn
		dhSetIndicator(3, silentOn)
		setOverlay(silentOn)
		if silentOn then
			if installHooks() then
				dhNotify("silent aim on")
			else
				dhNotify("silent aim on, but this executor has no hookmetamethod: the target is available in the player attributes SandevistanAimPos / SandevistanAimTarget (for your game's weapon script)")
			end
		else
			S.part = nil
			clearAimAttrs()
			dhNotify("silent aim off")
		end
	end

	S.cleanup = function()
		S.on, S.part = false, nil
		pcall(function() RunService:UnbindFromRenderStep(SA_BIND) end)
		if ringGui then pcall(function() ringGui:Destroy() end) end
		ringGui = nil
	end

	gui.Destroying:Connect(function()
		saAlive = false
		silentOn = false
		pcall(S.cleanup)
		clearAimAttrs()
	end)

	pcall(function() RunService:UnbindFromRenderStep(SA_BIND) end)
	RunService:BindToRenderStep(SA_BIND, Enum.RenderPriority.Camera.Value + 2, function()
		if not saAlive then
			pcall(function() RunService:UnbindFromRenderStep(SA_BIND) end)
			return
		end
		local ok, err = pcall(saUpdate)
		if not ok then warn("[Da hood] silent aim: " .. tostring(err)) end
	end)
end

-- СЮДА добавь действия 5 кнопок панели Da hood
local dhActions = {
	dhToggleSelect, -- кнопка 1: выбрать/забыть цель
	dhToggleTeleport, -- кнопка 2: телепорт вокруг таргета
	function() if dhToggleSilent then dhToggleSilent() end end, -- кнопка 3: Silent aim
	function() end, -- кнопка 4
	function() end, -- кнопка 5
}

for i = 1, 5 do
	local b = Instance.new("TextButton")
	b.Name = "DHButton" .. i
	b.Text = tostring(i)
	b.Font = Enum.Font.GothamBold
	b.TextSize = 14
	b.TextColor3 = Color3.new(1, 1, 1)
	b.BackgroundColor3 = Color3.new(0, 0, 0)
	b.BackgroundTransparency = 0.1
	b.Size = UDim2.fromOffset(DH_BTN_W, DH_BTN_H)
	b.LayoutOrder = i
	b.ZIndex = 52
	b.Parent = dhHolder
	Instance.new("UICorner", b).CornerRadius = UDim.new(0, 8)
	if i == 1 then
		b.BackgroundColor3 = Color3.fromRGB(220, 0, 0) -- кнопка 1 красная
		b.BackgroundTransparency = 0
	end
	dhButtons[i] = b
	b.MouseButton1Click:Connect(dhActions[i])
end

-- Плавное перетаскивание (так же, как у главной панели)
local dhViewport = workspace.CurrentCamera.ViewportSize
local dhTarget = Vector2.new(dhViewport.X / 2, dhViewport.Y / 2)
local dhCurrent = dhTarget
dhPanel.Position = UDim2.fromOffset(dhCurrent.X, dhCurrent.Y)

local dhDragging = false
local dhDragInput = nil
local dhDragStart = Vector2.zero
local dhStartTarget = Vector2.zero

dhPanel.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1
		or input.UserInputType == Enum.UserInputType.Touch then
		dhDragging = true
		dhDragInput = input
		dhDragStart = Vector2.new(input.Position.X, input.Position.Y)
		dhStartTarget = dhTarget

		input.Changed:Connect(function()
			if input.UserInputState == Enum.UserInputState.End then
				dhDragging = false
				dhDragInput = nil
			end
		end)
	end
end)

UserInputService.InputChanged:Connect(function(input)
	if not dhDragging then return end
	local isMove = input.UserInputType == Enum.UserInputType.MouseMovement
	local isTouch = input == dhDragInput and input.UserInputType == Enum.UserInputType.Touch
	if isMove or isTouch then
		dhTarget = dhStartTarget + (Vector2.new(input.Position.X, input.Position.Y) - dhDragStart)
	end
end)

local dhRenderConn = RunService.RenderStepped:Connect(function(dt)
	local alpha = 1 - math.exp(-dt * DRAG_SMOOTHNESS)
	dhCurrent = dhCurrent:Lerp(dhTarget, alpha)
	dhPanel.Position = UDim2.fromOffset(dhCurrent.X, dhCurrent.Y)
end)

gui.Destroying:Connect(function()
	dhRenderConn:Disconnect()
end)

local dhToken = 0
local function setDhPanel(show)
	dhToken = dhToken + 1
	local myToken = dhToken
	if show then
		dhPanel.Visible = true
		TweenService:Create(dhPanel, TweenInfo.new(0.3, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), { Size = DH_FULL }):Play()
	else
		local t = TweenService:Create(dhPanel, TweenInfo.new(0.2, Enum.EasingStyle.Quint, Enum.EasingDirection.In), { Size = UDim2.new(0, 0, 0, 0) })
		t:Play()
		t.Completed:Connect(function()
			if myToken == dhToken then
				dhPanel.Visible = false
			end
		end)
	end
end

local function onHudToggled(enabled)
	setDhPanel(enabled)
end

button2.MouseButton1Click:Connect(function()
	hudEnabled = not hudEnabled
	button2.BackgroundColor3 = hudEnabled and BTN_ON_COLOR or BTN_OFF_COLOR
	button2.BackgroundTransparency = hudEnabled and 0.1 or 0.5
	onHudToggled(hudEnabled)
end)

button1.MouseButton1Click:Connect(function()
do
-- Sandevistan v44 (LocalScript в StarterPlayerScripts или executor)
-- Вставляй ВЕСЬ текст. Последняя строка скрипта: -- END
if not game:IsLoaded() then game.Loaded:Wait() end

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local Workspace = game:GetService("Workspace")
local Lighting = game:GetService("Lighting")
local UIS = game:GetService("UserInputService")
local StarterGui = game:GetService("StarterGui")
local Debris = game:GetService("Debris")
local SoundService = game:GetService("SoundService")

local player = Players.LocalPlayer
do
	local t = os.clock()
	while not player and os.clock() - t < 10 do
		task.wait(0.1)
		player = Players.LocalPlayer
	end
end
if not player then
	warn("[Sandevistan] LocalPlayer = nil: a LocalScript is required, not a Script")
	return
end

local C = {
	Duration = 4,      -- длительность (сек)
	Cooldown = 0,      -- пауза после (сек): убрана
	Speed = 5.5,       -- скорость x5.5 (режимы 2-4)
	Speed1 = 4,        -- скорость x4 только для 1-го режима (было 5.5, -1.5)
	Speed2 = 7.15,     -- скорость 2-го режима: x7.15 (было 5.5, +30%)
	Jump = 5,          -- высота прыжка x5 (режимы 1, 3, 4)
	Jump2 = 6,         -- высота прыжка 2-го режима x6 (было 5)
	Fall = 3,          -- скорость падения/приземления x3
	AnimSpeed = 4,     -- скорость анимации ходьбы/прыжка
	StopDamp = 0.2,    -- гашение заноса после отпускания стика (сек)
	TeleportSpeed = 500,
	WallCheck = true,

	-- тряска тела (видна другим игрокам, камера её не видит)
	ShakeMin = 3,      -- минимальная дистанция рывка (studs), было 2 (+1)
	ShakeMax = 8.5,    -- максимальная дистанция рывка (studs), было 7.5 (+1)
	ShakeDist = 8.5,   -- служебное: нормировка цвета ауры (= ShakeMax)
	ShakePeriod = 0.03, -- сек на один резкий рывок (было 0.06 = в 2 раза быстрее)

	-- режим 2: подброс в воздух (камера остаётся на месте)
	GroundMin = 0.005, -- минимум стоит на земле между уходами под землю (сек), было 0.05 (в 10 раз чаще)
	GroundMax = 0.03,  -- максимум стоит на земле (сек), было 0.3 (в 10 раз чаще)
	UnderRatio = 3,    -- во сколько раз дольше персонаж проводит ПОД землёй, чем на земле (было 1:1)
	LiftMin = 15,      -- на сколько studs уходит ВНИЗ, под землю (минимум)
	LiftMax = 15,      -- на сколько studs уходит ВНИЗ, под землю (максимум)
	AppearTime = 0.05, -- сек "проявления из пустоты" после приземления

	-- камера
	FovBoost = 20,     -- на сколько растёт FOV
	FovRamp = 2,       -- за сколько сек FOV плавно растёт
	FovReturn = 0.9,   -- за сколько сек FOV плавно возвращается
	FovPunch = 8,      -- плавный "удар" FOV при старте

	-- аура / призраки
	GhostBackFP = 3,   -- от первого лица копии появляются на столько studs позади (0 = как раньше)
	GhostEvery = 0.03,
	GhostLife = 0.6,
	GhostAlpha = 0.35,
	ShellEvery = 3,    -- каждый N-й снимок делает ещё и голографическую оболочку
	MaxGhosts = 1500,
	MinSpeed = 3,

	Size = 46,         -- размер кнопки-хаба ⚡

	-- звуки
	Sound1 = 128482950258388, -- режим 1 (дрыг)
	Sound2 = 130840290979991, -- режим 2 (подброс)
	Sound3 = 107547227440474, -- режим 3 (флинг)
	SoundVolume = 2,   -- громкость обоих звуков (было 1, в 2 раза громче)
	ClickSound = 5244545340, -- звук нажатия на кнопки панели
	ClickVolume = 2,   -- громкость звука нажатия
	RageSound = 8164951181, -- звук кнопки "Бешенство"
	RageDelay = 2,     -- через сколько сек после нажатия играет звук
	RageVolume = 2,    -- громкость

	-- камлок (красная кнопка)
	CamSmooth = 20,    -- плавность: больше = быстрее наводится (без предикта, без задержки)
	CamPart = "Head",  -- куда наводится камера
	SilentHold = 0.4,   -- сек после нажатия/тапа, пока подмена прицела активна
	SilentWallCheck = true, -- silent aim не целится в игроков за стенами (луч от камеры до головы упирается в препятствие)

	-- режим 3: флинг (синяя кнопка) — без тряски, при касании игрока отправляет его за карту
	FlingForce = 1200, -- горизонтальная скорость, придаваемая жертве (studs/s)
	FlingUp = 450,     -- вертикальная добавка, чтобы жертва улетала вверх, а не в землю
	FlingCooldown = 1.5, -- сек: не флингать одну и ту же жертву чаще этого
	FlingAttachDist = 1,  -- studs: на каком расстоянии от игрока (или при касании) прикрепляемся
	FlingMaxTime = 1.5,   -- сек: максимум длительности одного флинга (было 4)
	FlingMaxMove = 25,    -- studs: если жертва сдвинулась от точки прикрепления на столько — флинг прекращается
	FlingSpin = 50000,    -- скорость вращения при флинге
	BrokenNeckTime = 4,    -- сек: сколько виден «труп» со сломанной шеей (только у меня)
	BrokenNeckMinDist = 6,   -- studs: на сколько жертва должна улететь от точки зацепа, чтобы отбрасывание считалось удачным
	CamKeepTail = 0.6,       -- сек: сколько ещё держим угол камеры после окончания зацепа
	SafeTime = 6,            -- сек: сколько страж защищает от выброса после зацепа (было 3)
	SafeMaxSpeed = 160,      -- studs/s: ГОРИЗОНТАЛЬНАЯ скорость физики выше этой после зацепа = выбросило, возвращаем
	SafeMaxUp = 160,         -- studs/s: скорость вверх выше этой = выбросило (падение вниз не считается)
	SafeMaxStep = 400,       -- studs/s: рывок позиции быстрее этого (по реальному dt) = выбросило, возвращаем
	SafeCalm = 0.8,          -- сек сразу после зацепа: скорости и вращение гасятся каждый кадр
	HideOnHook = true,       -- при зацепе скрывать МОЁ тело у меня на экране (физика и флинг не затрагиваются)
	MultiDist = 6,           -- мультипликация: расстояние от центра до каждой копии (studs)
	MultiRadius = 40,        -- радиус дуги (studs): большой = копии стоят почти ровно, меньше = сильнее загибаются
	MultiCurve = 1,          -- 1 = край дуги чуть выдвинут вперёд, -1 = назад, 0 = строго в линию
	MultiWander = 0.35,      -- радианы (~20°): насколько каждая копия «ходит» вокруг центра в стороны, дистанция остаётся MultiDist
	MultiWanderSpeed = 1.6,  -- как быстро копии ходят (рад/с); у левой и правой скорость чуть разная
	MultiSemiRadius = 8,     -- режим ×8: радиус полукруга (studs), 8 копий по дуге спереди от центра
	MultiJitter = 0.15,      -- studs: на сколько позиция меняется случайно каждый раз (эффект теневого клона)
	FlingReturnTime = 0, -- сек: возврат теперь МГНОВЕННЫЙ (не используется)
	FlingAttachSound = 72245930993978, -- звук при успешном зацеплении игрока
	FlingAttachVolume = 2, -- громкость звука зацепления
	-- режим 4: кружение вокруг выбранного игрока (зелёная кнопка)
	OrbitStart = 15,   -- studs: с какого расстояния начинаем кружиться
	OrbitEnd = 4,      -- studs: на каком расстоянии заканчиваем
	OrbitTime = 2,     -- сек: сколько кружимся
	InvisDepth = 30,   -- studs: на сколько тело уходит вниз в невидимости (оранжевая кнопка)
	InvisSpeed = 2,    -- во сколько раз быстрее ходим в невидимости
	OrbitSpins = 40,   -- полных оборотов за OrbitTime (20 об/с, было 2 об/с = в 10 раз быстрее)
	FlingRemoteName = "SandevistanFlingRemote", -- имя RemoteEvent в ReplicatedStorage (нужен серверный скрипт, см. Sandevistan_FlingServer.txt)
}
-- звук кнопки "Бешенство": играет через RageDelay сек после нажатия
local function playRageSound()
	task.delay(C.RageDelay, function()
		pcall(function()
			local sd = Instance.new("Sound")
			sd.Name = "SandevistanRageSound"
			sd.SoundId = "rbxassetid://" .. tostring(C.RageSound)
			sd.Volume = C.RageVolume
			sd.Looped = false
			sd.Parent = SoundService
			sd:Play()
			Debris:AddItem(sd, 15)
		end)
	end)
end

-- звук нажатия на кнопки панели
local function playClick()
	pcall(function()
		local sd = Instance.new("Sound")
		sd.Name = "SandevistanClick"
		sd.SoundId = "rbxassetid://" .. tostring(C.ClickSound)
		sd.Volume = C.ClickVolume
		sd.Looped = false
		sd.Parent = SoundService
		sd:Play()
		Debris:AddItem(sd, 5)
	end)
end
local CYAN = Color3.fromRGB(0, 225, 255)
local RED = Color3.fromRGB(255, 40, 70)
local MAGENTA = Color3.fromRGB(255, 0, 170)
local GRAY = Color3.fromRGB(90, 90, 90)
local WHITE = Color3.new(1, 1, 1)
local BLACK = Color3.new(0, 0, 0)
local GUI_NAME = "SandevistanUI"
local SIZE = C.Size
local IDLE2 = Color3.fromRGB(120, 40, 110)
local IDLE3 = Color3.fromRGB(90, 170, 255)
local BLUE_BG = Color3.fromRGB(25, 90, 220)
local IDLE4 = Color3.fromRGB(110, 235, 150)
local GREEN_BG = Color3.fromRGB(20, 160, 70)
local PINK_BG = Color3.fromRGB(25, 90, 220)
local PINK_ON = Color3.fromRGB(70, 140, 255)
local IDLE7 = Color3.fromRGB(90, 170, 255)
local ESP_BG = Color3.fromRGB(225, 225, 230)
local ESP_ON = Color3.fromRGB(255, 255, 255)
local IDLE9 = Color3.fromRGB(150, 150, 160)
local IDLE6 = Color3.fromRGB(255, 200, 110)
local ORANGE_BG = Color3.fromRGB(235, 120, 20)
local ORANGE_ON = Color3.fromRGB(255, 165, 70)

-- ===== жизненный цикл =====
local alive = true
local conns = {}
local function track(c)
	table.insert(conns, c)
	return c
end

local multiOn = false
local gui, button, stroke, flashFrame, button2, stroke2, button3, stroke3, button4, stroke4, button5, stroke5, button6, stroke6, button7, stroke7, button9, stroke9, button10, stroke10
local hubBtn, hubStroke, panelOpen = nil, nil, false
local panels = {} -- обе части панели (список Frame)
local camlockOn, stopCamlock = false, nil
local stopInvis, toggleInvis, toggleSilent, toggleEsp, stopEsp, toggleMulti, stopMulti
local espOn = false
local silentOn = false
local ringGui
-- общее состояние silent aim (хуки ставятся один раз за сессию и читают только его)
local SA_BIND = "SandevistanSilentUpdate"
local S
do
	local env = (getgenv and getgenv()) or _G
	S = env.__SandSilentHub -- отдельный ключ: не пересекается с silent aim из кнопки «Script 2»
	if not S then
		S = { on = false, held = {}, shotUntil = 0 }
		env.__SandSilentHub = S
	end
	if S.cleanup then pcall(S.cleanup) end
	S.on, S.part, S.pos, S.cf = false, nil, nil, nil
	S.held, S.shotUntil = {}, 0
end
local multi = { applied = Vector3.zero, char = nil, mode = 3 } -- мультипликация: смещение тела, добавленное на этот кадр
local multiRemove -- мгновенно убирает смещение мультипликации
local invis = { on = false, applied = Vector3.zero, char = nil, binds = {}, conns = {}, lastWind = 0, lastScreen = 0 }
local activeMode = 1
local GL -- состояние интерфейса глитчей
local stopActive -- функция принудительного завершения способности
local camKeep = { rot = nil, untilT = 0 } -- фиксация угла камеры на время зацепа
local safeHold = { cf = nil, untilT = 0 }  -- безопасное место: сюда вернёт, если после флинга меня куда-то выкинуло
local brokenNeckCleanup -- убирает копию со сломанной шеей и возвращает видимость настоящему игроку
local active, cooldownUntil = false, 0

local function kill()
	if not alive then return end
	alive = false
	if stopActive then pcall(stopActive) end
	if brokenNeckCleanup then pcall(brokenNeckCleanup) end
	camKeep.rot, safeHold.cf = nil, nil
	pcall(function() RunService:UnbindFromRenderStep("SandevistanCamKeep") end)
	if stopCamlock then pcall(stopCamlock) end
	if stopInvis then pcall(stopInvis, true) end
	if stopEsp then pcall(stopEsp, true) end
	if stopMulti then pcall(stopMulti, true) end
	silentOn = false
	S.on, S.part = false, nil
	pcall(function() RunService:UnbindFromRenderStep(SA_BIND) end)
	pcall(function()
		player:SetAttribute("SandevistanAimPos", nil)
		player:SetAttribute("SandevistanAimTarget", nil)
	end)
	for _, c in ipairs(conns) do
		pcall(function() c:Disconnect() end)
	end
	if gui then pcall(function() gui:Destroy() end) end
end

local function notify(text)
	print("[Sandevistan] " .. text)
	task.spawn(function()
		for _ = 1, 10 do
			local ok = pcall(function()
				StarterGui:SetCore("SendNotification", { Title = "Sandevistan", Text = text, Duration = 6 })
			end)
			if ok then return end
			task.wait(0.5)
		end
	end)
end

-- ===== куда монтировать интерфейс =====
local function candidates(preferHidden)
	local hidden, normal = {}, {}
	local pg = player:FindFirstChildOfClass("PlayerGui")
	if pg then table.insert(normal, pg) end
	pcall(function()
		if gethui then
			local h = gethui()
			if h then table.insert(hidden, h) end
		end
	end)
	pcall(function() table.insert(hidden, game:GetService("CoreGui")) end)
	local list = {}
	local first, second = normal, hidden
	if preferHidden then first, second = hidden, normal end
	for _, v in ipairs(first) do table.insert(list, v) end
	for _, v in ipairs(second) do table.insert(list, v) end
	return list
end

-- убрать интерфейс старой копии скрипта (она сама остановится по метке)
local function killOld()
	for _, parent in ipairs(candidates(false)) do
		pcall(function()
			for _, ch in ipairs(parent:GetChildren()) do
				if ch.Name == GUI_NAME and ch:IsA("ScreenGui") then
					ch:SetAttribute("SandevistanDead", true)
					ch:Destroy()
				end
			end
		end)
	end
end

-- ===== единый серый стиль кнопок =====
local ROW_OFF = Color3.fromRGB(30, 30, 30)
local ROW_ON = Color3.fromRGB(0, 0, 0)
local TXT_OFF = Color3.new(1, 1, 1)
local TXT_ON = Color3.new(1, 1, 1)
local ST_OFF = Color3.fromRGB(95, 95, 100)
local ST_ON = Color3.fromRGB(240, 240, 245)
local ROW_ST_OFF = Color3.fromRGB(30, 30, 30) -- обводка кнопок панели (хаб ⚡ использует ST_*)
local ROW_ST_ON = Color3.new(0, 0, 0)

-- ⚡ подсвечивается, если что-то включено
local function refreshHub()
	if not hubBtn then return end
	local any = active or camlockOn or invis.on or silentOn or espOn
	hubBtn.TextColor3 = any and ST_ON or TXT_OFF
	if hubStroke then hubStroke.Color = any and ST_ON or ST_OFF end
end

local function paintRow(b, st, on)
	if b then
		b.BackgroundColor3 = on and ROW_ON or ROW_OFF
		b.TextColor3 = on and TXT_ON or TXT_OFF
		b.BackgroundTransparency = on and 0.2 or BTN_TRANSPARENCY -- включённая кнопка чуть плотнее
	end
	if st then st.Color = on and ROW_ST_ON or ROW_ST_OFF end
	refreshHub()
end

local function setActive(on)
	local m1 = on and activeMode == 1
	local m2 = on and activeMode == 2
	local m3 = on and activeMode == 3
	local m4 = on and activeMode == 4
	paintRow(button, stroke, m1)
	paintRow(button2, stroke2, m2)
	paintRow(button4, stroke4, m3)
	paintRow(button5, stroke5, m4)
end

local activate
local lastTap = 0
local function tryActivate(mode)
	if not alive then return end
	if gui and gui:GetAttribute("SandevistanDead") then
		kill()
		return
	end
	local now = os.clock()
	if now - lastTap < 0.05 then return end -- только защита от двойного срабатывания (кнопка + Activated)
	lastTap = now
	if multiRemove then pcall(multiRemove) end
	safeHold.untilT = 0 -- новая активация: страж не должен мешать движению
	if not activate then
		notify("script not fully loaded")
		return
	end
	local ok, err = pcall(activate, mode or 1)
	if not ok then
		warn("[Sandevistan] " .. tostring(err))
		notify("error: " .. tostring(err))
	end
end

local function screenSize()
	local s = gui and gui.AbsoluteSize or Vector2.zero
	if s.X < 50 or s.Y < 50 then
		local cam = Workspace.CurrentCamera
		s = cam and cam.ViewportSize or Vector2.new(800, 400)
	end
	return s
end

-- панель хаба: 2 колонки коротких широких серых кнопок, полупрозрачная чёрная подложка
local PANEL_H = 40 -- высота панели (ширина считается от экрана)
local PANEL_MARGIN = 12 -- отступ панели от краёв экрана по бокам
local GRIP_H = 10 -- полоска сверху, за неё можно таскать панель
local BTN_TRANSPARENCY = 0.5 -- прозрачность кнопок (0 = плотные, 1 = невидимые)

-- цвет панели как у первого окна CyberHub: мягкий полупрозрачный, без картинки
local PANEL_TRANSPARENCY = 0.2 -- мягкая полупрозрачность панели
local panelTint, panelAccent = Color3.fromRGB(172, 174, 216), Color3.new(1, 1, 1) -- сиренево-голубой, как тело первого окна

local function applyPanelTint()
	for _, f in ipairs(panels) do
		if f.Parent then
			f.BackgroundColor3 = panelTint
			local st = f:FindFirstChildOfClass("UIStroke")
			if st then st.Color = panelAccent end
		end
	end
end

-- обе части панели НЕ привязаны к ⚡ и друг к другу: у каждой своя позиция,
-- таскаются за верхнюю полоску или за фон между кнопками
local panelPos = {} -- [номер части] = Vector2 (пиксели); при первом открытии ставятся рядом с хабом
local function panelW()
	return math.max(210, math.floor(screenSize().X - PANEL_MARGIN * 2)) -- 11 кнопок в ряд, все одного размера
end
local function clampPanel(p)
	local sc = screenSize()
	return Vector2.new(
		math.clamp(p.X, 0, math.max(0, sc.X - panelW())),
		math.clamp(p.Y, 0, math.max(0, sc.Y - PANEL_H))
	)
end

local function layoutPanel()
	for i, f in ipairs(panels) do
		if f.Parent then
			f.Size = UDim2.fromOffset(panelW(), PANEL_H)
			if not panelPos[i] then
				panelPos[i] = Vector2.new(PANEL_MARGIN, 48) -- сверху, под системными кнопками Roblox; дальше таскается
			end
			panelPos[i] = clampPanel(panelPos[i])
			f.Position = UDim2.fromOffset(panelPos[i].X, panelPos[i].Y)
		end
	end
end

local function setPanel(open)
	panelOpen = open
	for _, f in ipairs(panels) do
		if f.Parent then f.Visible = open end
	end
	if open then layoutPanel() end
end

-- вспышка на весь экран (старт, финиш)
local flashTween
local function screenFlash(color, alpha, dur)
	local f = flashFrame
	if not f or not f.Parent then return end
	if flashTween then pcall(function() flashTween:Cancel() end) end
	f.BackgroundColor3 = color
	f.BackgroundTransparency = 1 - math.clamp(alpha, 0, 1)
	flashTween = TweenService:Create(
		f,
		TweenInfo.new(dur, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
		{ BackgroundTransparency = 1 }
	)
	flashTween:Play()
end

-- ===== интерфейс глитчей (киберпсихоз) =====
local function mkFrame(parent, color, transparency)
	local f = Instance.new("Frame")
	f.BorderSizePixel = 0
	f.BackgroundColor3 = color or WHITE
	f.BackgroundTransparency = transparency or 0.5
	f.Active = false
	f.Visible = false
	f.Parent = parent
	return f
end

local function addGradient(f, rot, a0, a1)
	local g = Instance.new("UIGradient")
	g.Rotation = rot
	g.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, a0), NumberSequenceKeypoint.new(1, a1) })
	g.Parent = f
	return g
end

local function mkLabel(parent, color, z)
	local t = Instance.new("TextLabel")
	t.BackgroundTransparency = 1
	t.Active = false
	t.Size = UDim2.new(1, 0, 0, 56)
	t.Position = UDim2.new(0, 0, 0.12, 0)
	t.Font = Enum.Font.Code
	t.TextSize = 14
	t.TextColor3 = color
	t.TextXAlignment = Enum.TextXAlignment.Center
	t.TextYAlignment = Enum.TextYAlignment.Top
	t.Text = ""
	t.ZIndex = z
	t.Parent = parent
	return t
end

local function buildGlitchUI(parent)
	local G = {
		vig = {}, tears = {}, blocks = {}, specks = {},
		nextBurst = 0, burstEnd = 0, speckAt = 0, reshuffle = 0, textAt = 0,
		burst = false, pick = 1, shown = false,
	}

	local root = Instance.new("Frame")
	root.Name = "Glitch"
	root.Size = UDim2.fromScale(1, 1)
	root.BackgroundTransparency = 1
	root.BorderSizePixel = 0
	root.Active = false
	root.Visible = false
	root.ZIndex = 1
	root.Parent = parent
	G.root = root

	-- тёмная виньетка по краям (не красная)
	for _, e in ipairs({
		{ UDim2.fromScale(1, 0.22), UDim2.fromScale(0, 0), 90 },
		{ UDim2.fromScale(1, 0.22), UDim2.fromScale(0, 0.78), 270 },
		{ UDim2.fromScale(0.2, 1), UDim2.fromScale(0, 0), 0 },
		{ UDim2.fromScale(0.2, 1), UDim2.fromScale(0.8, 0), 180 },
	}) do
		local f = mkFrame(root, BLACK, 1)
		f.Visible = true
		f.Size = e[1]
		f.Position = e[2]
		addGradient(f, e[3], 0.2, 1)
		table.insert(G.vig, f)
	end

	-- хроматические полосы по бокам (красная слева, голубая справа)
	G.fl = mkFrame(root, RED, 1)
	G.fl.Visible = true
	G.fl.Size = UDim2.fromScale(0.04, 1)
	G.fl.Position = UDim2.fromScale(0, 0)
	addGradient(G.fl, 0, 0.3, 1)

	G.fr = mkFrame(root, CYAN, 1)
	G.fr.Visible = true
	G.fr.Size = UDim2.fromScale(0.04, 1)
	G.fr.Position = UDim2.fromScale(0.96, 0)
	addGradient(G.fr, 180, 0.3, 1)

	-- бегущая полоса развёртки
	G.band = mkFrame(root, WHITE, 1)
	G.band.Visible = true
	G.band.Size = UDim2.fromScale(1, 0.16)
	G.band.Position = UDim2.fromScale(0, -0.2)
	local bg = Instance.new("UIGradient")
	bg.Rotation = 90
	bg.Transparency = NumberSequence.new({
		NumberSequenceKeypoint.new(0, 1),
		NumberSequenceKeypoint.new(0.5, 0.78),
		NumberSequenceKeypoint.new(1, 1),
	})
	bg.Parent = G.band

	-- разрывы строк: пара (красная + голубая) со сдвигом = RGB-split
	for i = 1, 10 do
		G.tears[i] = { a = mkFrame(root, MAGENTA, 0.5), b = mkFrame(root, CYAN, 0.5) }
	end
	-- цифровые блоки
	for i = 1, 16 do
		G.blocks[i] = mkFrame(root, WHITE, 0.5)
	end
	-- шум
	for i = 1, 34 do
		G.specks[i] = mkFrame(root, WHITE, 0.6)
	end

	-- HUD-текст с RGB-расслоением
	G.tr = mkLabel(root, RED, 6)
	G.tc = mkLabel(root, CYAN, 6)
	G.tw = mkLabel(root, WHITE, 7)

	return G
end

local PALETTE = { CYAN, MAGENTA, RED, WHITE, Color3.fromRGB(255, 235, 0), BLACK }
local NOISE_CHARS = { "#", "%", "/", "\\", "|", "_", "0", "1", "?", "=", "+", "$", "@" }

local function corrupt(s, p)
	local out = {}
	for i = 1, #s do
		local ch = s:sub(i, i)
		if ch ~= " " and ch ~= "\n" and math.random() < p then
			ch = NOISE_CHARS[math.random(#NOISE_CHARS)]
		end
		out[i] = ch
	end
	return table.concat(out)
end

local function hideGlitchItems(G)
	if not G then return end
	for _, t in ipairs(G.tears) do
		t.a.Visible = false
		t.b.Visible = false
	end
	for _, f in ipairs(G.blocks) do f.Visible = false end
	for _, f in ipairs(G.specks) do f.Visible = false end
	for _, v in ipairs(G.vig) do v.BackgroundTransparency = 1 end
	G.fl.BackgroundTransparency = 1
	G.fr.BackgroundTransparency = 1
	G.band.BackgroundTransparency = 1
	G.burst, G.shown = false, false
end

-- el = сколько секунд идёт способность, k = плавность вкл/выкл (0..1)
local function glitchStep(now, el, k)
	local G = GL
	if not G or not G.root or not G.root.Parent then return end
	local prog = math.clamp(el / C.Duration, 0, 1) -- безумие нарастает к концу
	local I = (0.35 + 0.65 * prog) * k

	-- график всплесков: чем дальше, тем чаще
	if now >= G.nextBurst and k > 0.3 then
		G.burstEnd = now + 0.07 + math.random() * 0.14
		G.nextBurst = G.burstEnd + (0.55 - 0.4 * prog) * (0.4 + math.random() * 1.2)
		G.reshuffle = 0
	end
	local burst = now < G.burstEnd
	G.burst = burst

	if burst then
		if now >= G.reshuffle then
			G.reshuffle = now + 0.04
			G.pick = math.random(1, 4)

			local nt = math.min(#G.tears, math.random(3, 5 + math.floor(prog * 5)))
			for i, t in ipairs(G.tears) do
				if i <= nt then
					local y = math.random()
					local h = 0.004 + (math.random() ^ 2) * 0.06
					local dx = (math.random() - 0.5) * 0.14
					local sp = 0.008 + math.random() * 0.03
					local sz = UDim2.fromScale(1.3, h)
					t.a.Size = sz
					t.b.Size = sz
					t.a.Position = UDim2.fromScale(-0.15 + dx - sp, y)
					t.b.Position = UDim2.fromScale(-0.15 + dx + sp, y)
					t.a.BackgroundColor3 = (math.random() < 0.5) and MAGENTA or RED
					t.b.BackgroundColor3 = CYAN
					t.a.BackgroundTransparency = 0.45 + math.random() * 0.3
					t.b.BackgroundTransparency = 0.45 + math.random() * 0.3
					t.a.Visible = true
					t.b.Visible = true
					if math.random() < 0.2 then
						-- "выпавшая" строка: белая или чёрная полоса
						t.a.BackgroundColor3 = (math.random() < 0.5) and WHITE or BLACK
						t.a.BackgroundTransparency = 0.2
						t.b.Visible = false
					end
				else
					t.a.Visible = false
					t.b.Visible = false
				end
			end

			local nb = math.min(#G.blocks, math.random(4, 8 + math.floor(prog * 8)))
			for i, f in ipairs(G.blocks) do
				if i <= nb then
					local w = 0.012 + math.random() * 0.1
					local h = 0.008 + math.random() * 0.035
					f.Size = UDim2.fromScale(w, h)
					f.Position = UDim2.fromScale(math.random() * (1 - w), math.random() * (1 - h))
					f.BackgroundColor3 = PALETTE[math.random(#PALETTE)]
					f.BackgroundTransparency = 0.25 + math.random() * 0.5
					f.Visible = true
				else
					f.Visible = false
				end
			end
		end
		G.shown = true
	elseif G.shown then
		G.shown = false
		for _, t in ipairs(G.tears) do
			t.a.Visible = false
			t.b.Visible = false
		end
		for _, f in ipairs(G.blocks) do f.Visible = false end
	end

	-- виньетка и хроматические края
	local pulse = (math.sin(now * 12) + 1) / 2
	for _, v in ipairs(G.vig) do
		v.BackgroundTransparency = 1 - 0.75 * I
	end
	local fw = 0.035 + (burst and (0.02 + 0.05 * math.random()) or 0.012 * pulse)
	local fa = 1 - math.min(1, 1.2 * I)
	G.fl.Size = UDim2.fromScale(fw, 1)
	G.fr.Size = UDim2.fromScale(fw, 1)
	G.fr.Position = UDim2.fromScale(1 - fw, 0)
	G.fl.BackgroundTransparency = fa
	G.fr.BackgroundTransparency = fa

	-- бегущая полоса
	G.band.Position = UDim2.fromScale(0, ((now * 0.6) % 1.4) - 0.22)
	G.band.BackgroundTransparency = 1 - k

	-- цифровой шум
	if now >= G.speckAt then
		G.speckAt = now + 0.05
		local n = math.floor(#G.specks * (0.2 + 0.8 * I))
		for i, f in ipairs(G.specks) do
			if i <= n then
				local s = math.random(1, 3)
				f.Size = UDim2.fromOffset(s * math.random(1, 4), s)
				f.Position = UDim2.fromScale(math.random(), math.random())
				local r = math.random()
				f.BackgroundColor3 = (r < 0.5) and WHITE or ((r < 0.75) and CYAN or MAGENTA)
				f.BackgroundTransparency = 0.35 + math.random() * 0.55
				f.Visible = true
			else
				f.Visible = false
			end
		end
	end

	-- HUD: "битый" текст, растёт нагрузка нейросистемы
	if now >= G.textAt then
		G.textAt = now + 0.08
		local pct = math.floor(math.clamp(prog * 100 + (burst and math.random(-6, 10) or 0), 0, 100))
		local n = math.clamp(math.floor(pct / 10), 0, 10)
		local status
		if pct < 35 then
			status = "SYNC STABLE"
		elseif pct < 70 then
			status = "WARNING: PSYCHOSIS RISK"
		else
			status = "!! CYBERPSYCHOSIS !!"
		end
		local txt = "// SANDEVISTAN OVERCLOCK //\nNEURAL LOAD [" .. string.rep("#", n) .. string.rep("-", 10 - n)
			.. "] " .. pct .. "%\n" .. status
		txt = corrupt(txt, burst and (0.1 + 0.2 * prog) or (0.01 + 0.04 * prog))
		local off = burst and (3 + math.random() * 4) or 1.5
		local jy = burst and math.random(-3, 3) or 0
		G.tw.Text, G.tc.Text, G.tr.Text = txt, txt, txt
		G.tw.Position = UDim2.new(0, 0, 0.12, jy)
		G.tc.Position = UDim2.new(0, off, 0.12, jy)
		G.tr.Position = UDim2.new(0, -off, 0.12, jy)
	end
end

-- ===== камлок (красная кнопка) =====
-- Плавно наводит камеру на игрока, который был ближе всех к центру экрана в момент нажатия.
-- Без предикта (целится в текущее положение) и без задержки (плавность считается по времени кадра).
local camTarget, camRot = nil, nil
local camBind = "SandevistanCamlock"
local lastCamTap = 0
local CAM_ON = Color3.fromRGB(255, 90, 110)
local CAM_OFF = Color3.fromRGB(190, 20, 40)

local function updateCamBtn()
	paintRow(button3, stroke3, camlockOn)
end

local function updateInvisBtn()
	paintRow(button6, stroke6, invis.on)
end

local function updateEspBtn()
	paintRow(button9, stroke9, espOn)
end

local function updateSilentBtn()
	paintRow(button7, stroke7, silentOn)
end

local function updateMultiBtn()
	paintRow(button10, stroke10, multiOn and multi.mode == 3)
	paintRow(multi.b5, multi.s5, multiOn and multi.mode == 5)
	paintRow(multi.b8, multi.s8, multiOn and multi.mode == 8)
end

local function targetPart(plr)
	local ch = plr.Character
	if not ch then return nil end
	local h = ch:FindFirstChildOfClass("Humanoid")
	if not h or h.Health <= 0 then return nil end
	local part = ch:FindFirstChild(C.CamPart) or ch:FindFirstChild("HumanoidRootPart")
	if part and part:IsA("BasePart") then return part end
	return nil
end

local function pickTarget(cam)
	local vp = cam.ViewportSize
	local center = Vector2.new(vp.X / 2, vp.Y / 2)
	local best, bestD = nil, nil
	for _, plr in ipairs(Players:GetPlayers()) do
		if plr ~= player then
			local part = targetPart(plr)
			if part then
				local v, on = cam:WorldToViewportPoint(part.Position)
				if on then
					local dd = (Vector2.new(v.X, v.Y) - center).Magnitude
					if not bestD or dd < bestD then best, bestD = plr, dd end
				end
			end
		end
	end
	return best
end

stopCamlock = function()
	camlockOn = false
	camTarget = nil
	pcall(function() RunService:UnbindFromRenderStep(camBind) end)
	updateCamBtn()
end

local function startCamlock()
	local cam = Workspace.CurrentCamera
	if not cam then return end
	local t = pickTarget(cam)
	if not t then
		notify("cam lock: no players on screen")
		return
	end
	camTarget = t
	camlockOn = true
	local cf0 = cam.CFrame
	camRot = cf0 - cf0.Position
	pcall(function() RunService:UnbindFromRenderStep(camBind) end)
	RunService:BindToRenderStep(camBind, Enum.RenderPriority.Camera.Value + 1, function(dt)
		if not alive then
			stopCamlock()
			return
		end
		local c = Workspace.CurrentCamera
		if not c then return end
		local part = camTarget and targetPart(camTarget)
		if not part then
			-- цель умерла или вышла: берём ближайшего к центру экрана
			camTarget = pickTarget(c)
			part = camTarget and targetPart(camTarget)
			if not part then return end
		end
		local pos = c.CFrame.Position
		if (part.Position - pos).Magnitude < 0.1 then return end
		local desired = CFrame.lookAt(pos, part.Position)
		local a = 1 - math.exp(-math.clamp(dt, 0, 0.1) * C.CamSmooth)
		local nxt = (CFrame.new(pos) * camRot):Lerp(desired, a)
		camRot = nxt - nxt.Position
		c.CFrame = nxt
	end)
	updateCamBtn()
end

local function toggleCamlock()
	if not alive then return end
	local now = os.clock()
	if now - lastCamTap < 0.2 then return end -- защита от двойного срабатывания (кнопка + Activated)
	lastCamTap = now
	if camlockOn then stopCamlock() else startCamlock() end
end

-- ===== фиксация угла камеры на время зацепа =====
-- Угол берётся в момент зацепа и держится, пока я зацеплен (и CamKeepTail сек после). Скрипт камеры Roblox
-- берёт направление взгляда из текущего CFrame камеры, поэтому после снятия фиксации рывка не будет.
RunService:BindToRenderStep("SandevistanCamKeep", Enum.RenderPriority.Camera.Value + 4, function()
	if not alive then
		pcall(function() RunService:UnbindFromRenderStep("SandevistanCamKeep") end)
		return
	end
	local rot = camKeep.rot
	if not rot then return end
	if os.clock() > camKeep.untilT then
		camKeep.rot = nil
		return
	end
	local cam = Workspace.CurrentCamera
	if cam then cam.CFrame = CFrame.new(cam.CFrame.Position) * rot end
end)

-- ===== страж после флинга: следит, чтобы меня не выбросило. Двигаться не мешает: только аномальные рывки =====
track(RunService.Heartbeat:Connect(function(dt)
	if not safeHold.cf or os.clock() > safeHold.untilT then
		safeHold.lastGood = nil
		return
	end
	local ch = player.Character
	local r = ch and ch:FindFirstChild("HumanoidRootPart")
	local h = ch and ch:FindFirstChildWhichIsA("Humanoid")
	if not r or not h or h.Health <= 0 then return end
	local now = os.clock()
	local p = r.Position - multi.applied
	local v = r.AssemblyLinearVelocity
	local home = safeHold.cf.Position
	local last = safeHold.lastGood or home
	dt = math.max(dt or 1 / 60, 1 / 240)
	local bad = p.X ~= p.X or p.Y ~= p.Y or p.Z ~= p.Z -- NaN
		or v.X ~= v.X or v.Y ~= v.Y or v.Z ~= v.Z
		or (p - last).Magnitude / dt > C.SafeMaxStep
		or Vector3.new(v.X, 0, v.Z).Magnitude > C.SafeMaxSpeed
		or v.Y > C.SafeMaxUp
		or p.Y < home.Y - 40
	if bad then
		pcall(function()
			r.AssemblyLinearVelocity = Vector3.zero
			r.AssemblyAngularVelocity = Vector3.zero
			r.CFrame = CFrame.new(last) * safeHold.cf.Rotation
			safeHold.lastGood = last
		end)
	else
		safeHold.lastGood = p
	end
	-- после зацепа персонаж никогда не должен оставаться «замороженным»
	pcall(function()
		if h.PlatformStand and not h.Sit then h.PlatformStand = false end
	end)
	if now < (safeHold.calmUntil or 0) then
		pcall(function()
			r.AssemblyAngularVelocity = Vector3.zero
		end)
	elseif r.AssemblyAngularVelocity.Magnitude > 30 then
		pcall(function() r.AssemblyAngularVelocity = Vector3.zero end)
	end
end))

-- ===== кнопка и сборка интерфейса =====
-- перетаскивание: сдвиг больше 12 px = тащим, иначе это нажатие
local dragInput, dragged = nil, false
local dragBtn, dragMode = nil, 1
local dragFrom, dragStart = Vector2.zero, Vector2.zero
local dragIdx = 1
local dragStarts = {}

local function buildUI(preferHidden)
	if gui then pcall(function() gui:Destroy() end) end

	local g = Instance.new("ScreenGui")
	g.Name = GUI_NAME
	g.ResetOnSpawn = false
	g.IgnoreGuiInset = true
	g.DisplayOrder = 999
	g.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

	local mounted = nil
	for _, parent in ipairs(candidates(preferHidden)) do
		local ok = pcall(function() g.Parent = parent end)
		if ok and g.Parent == parent then
			mounted = parent
			break
		end
	end
	gui = g
	if not mounted then return nil end

	-- ===== хаб: маленькая кнопка ⚡, по тапу раскрывается панель =====
	local hub = Instance.new("TextButton")
	hub.Name = "SandevistanHub"
	hub.Position = hubBtn and hubBtn.Position or UDim2.new(1, -(SIZE + 14), 0.4, 0)
	hub.Size = UDim2.fromOffset(SIZE, SIZE)
	hub.BackgroundColor3 = Color3.fromRGB(18, 18, 20)
	hub.BackgroundTransparency = 0.25
	hub.BorderSizePixel = 0
	hub.AutoButtonColor = false
	hub.Font = Enum.Font.GothamBold
	hub.TextSize = 22
	hub.TextColor3 = TXT_OFF
	hub.Text = "⚡"
	hub.ZIndex = 10
	hub.Parent = g
	Instance.new("UICorner", hub).CornerRadius = UDim.new(1, 0)
	local hst = Instance.new("UIStroke")
	hst.Thickness, hst.Color = 1.5, ST_OFF
	hst.Parent = hub
	hubBtn, hubStroke = hub, hst

	-- тап по хабу = открыть/закрыть, сдвиг > 12 px = перетащить (панель едет вместе с хабом)
	hub.InputBegan:Connect(function(i)
		local t = i.UserInputType
		if t == Enum.UserInputType.Touch or t == Enum.UserInputType.MouseButton1 then
			dragInput, dragged = i, false
			dragBtn, dragMode = hub, "hub"
			dragFrom = Vector2.new(i.Position.X, i.Position.Y)
			dragStart = hub.AbsolutePosition
			dragStarts = { [hub] = hub.AbsolutePosition }
		end
	end)

	panels = {}
	g:GetPropertyChangedSignal("AbsoluteSize"):Connect(function() layoutPanel() end)

	-- одна часть панели: фон-картинка, полоска для перетаскивания, колонка кнопок. Возвращает контейнер для кнопок
	local function mkPanel(idx, title)
		local panel = Instance.new("Frame")
		panel.Name = title
		panel.Size = UDim2.fromOffset(panelW(), PANEL_H)
		panel.BackgroundColor3 = panelTint
		panel.BackgroundTransparency = PANEL_TRANSPARENCY
		panel.BorderSizePixel = 0
		panel.Active = true -- нажатия по панели не уходят в игру
		panel.Visible = panelOpen
		panel.ZIndex = 10
		panel.Parent = g
		Instance.new("UICorner", panel).CornerRadius = UDim.new(0, 10)
		local pst = Instance.new("UIStroke")
		pst.Thickness, pst.Color, pst.Transparency = 1.5, panelAccent, 0.5
		pst.Parent = panel

		-- контейнер для кнопок (сетка живёт здесь, а не в панели)
		local content = Instance.new("Frame")
		content.Name = "Content"
		content.Position = UDim2.fromOffset(0, GRIP_H)
		content.Size = UDim2.new(1, 0, 1, -GRIP_H)
		content.BackgroundTransparency = 1
		content.BorderSizePixel = 0
		content.ZIndex = 11
		content.Parent = panel
		local pad = Instance.new("UIPadding")
		pad.PaddingTop, pad.PaddingBottom = UDim.new(0, 1), UDim.new(0, 5)
		pad.PaddingLeft, pad.PaddingRight = UDim.new(0, 5), UDim.new(0, 5)
		pad.Parent = content
		local grid = Instance.new("UIGridLayout")
		grid.CellSize = UDim2.new(1 / 11, -4, 1, 0) -- 11 кнопок в один ряд на всю ширину панели
		grid.CellPadding = UDim2.fromOffset(4, 0)
		grid.FillDirection = Enum.FillDirection.Horizontal
		grid.SortOrder = Enum.SortOrder.LayoutOrder
		grid.Parent = content

		-- верхняя полоска: тянешь за неё, и эта часть двигается отдельно от ⚡ и от второй части
		local grip = Instance.new("Frame")
		grip.Name = "Grip"
		grip.AnchorPoint = Vector2.new(0.5, 0)
		grip.Position = UDim2.fromScale(0.5, 0)
		grip.Size = UDim2.fromOffset(64, GRIP_H)
		grip.BackgroundColor3 = Color3.new(0, 0, 0)
		grip.BackgroundTransparency = 0
		grip.BorderSizePixel = 0
		grip.Active = true
		grip.ZIndex = 12
		grip.Parent = panel
		Instance.new("UICorner", grip).CornerRadius = UDim.new(0, 5)
		local function startPanelDrag(i)
			local t = i.UserInputType
			if t == Enum.UserInputType.Touch or t == Enum.UserInputType.MouseButton1 then
				dragInput, dragged = i, false
				dragBtn, dragMode, dragIdx = panel, "panel", idx
				dragFrom = Vector2.new(i.Position.X, i.Position.Y)
				dragStart = panel.AbsolutePosition
				dragStarts = {}
			end
		end
		grip.InputBegan:Connect(startPanelDrag)

		panels[idx] = panel
		return content
	end

	-- серая «длинная штучка»: тап = включить/выключить
	local function mkRow(parent, name, label, order, onTap)
		local b = Instance.new("TextButton")
		b.Name = name
		b.LayoutOrder = order
		b.BackgroundColor3 = ROW_OFF
		b.BackgroundTransparency = BTN_TRANSPARENCY
		b.BorderSizePixel = 0
		b.AutoButtonColor = false
		b.Font = Enum.Font.GothamBold
		b.TextSize = 11
		b.TextScaled = true
		local tc = Instance.new("UITextSizeConstraint")
		tc.MaxTextSize, tc.MinTextSize = 12, 6
		tc.Parent = b
		local tp = Instance.new("UIPadding")
		tp.PaddingLeft, tp.PaddingRight = UDim.new(0, 3), UDim.new(0, 3)
		tp.Parent = b
		b.TextColor3 = TXT_OFF
		b.TextWrapped = false
		b.Text = label
		b.ZIndex = 12
		b.Parent = parent
		Instance.new("UICorner", b).CornerRadius = UDim.new(0, 6)
		local st = Instance.new("UIStroke")
		st.Thickness, st.Color = 1, ROW_ST_OFF
		st.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		st.Transparency = 0.5
		st.Parent = b
		b.TextStrokeTransparency = 1
		b.Activated:Connect(function()
			playClick()
			onTap()
		end)
		return b, st
	end

	-- одна цельная панель: все 8 кнопок в один ряд
	local row = mkPanel(1, "Panel")
	button, stroke = mkRow(row, "SandevistanButton", "Shake", 1, function() tryActivate(1) end)
	button2, stroke2 = mkRow(row, "SandevistanButton2", "Underground", 2, function() tryActivate(2) end)
	button4, stroke4 = mkRow(row, "SandevistanFling", "Rage", 3, function() tryActivate(3) end)
	button5, stroke5 = mkRow(row, "SandevistanOrbit", "Orbit", 4, function() tryActivate(4) end)
	button3, stroke3 = mkRow(row, "SandevistanCamlock", "Cam Lock", 5, function() toggleCamlock() end)
	button6, stroke6 = mkRow(row, "SandevistanInvis", "Invisible", 6, function() if toggleInvis then toggleInvis() end end)
	button7, stroke7 = mkRow(row, "SandevistanSilentAim", "Silent aim", 7, function() if toggleSilent then toggleSilent() end end)
	button9, stroke9 = mkRow(row, "SandevistanESP", "ESP", 8, function() if toggleEsp then toggleEsp() end end)
	button10, stroke10 = mkRow(row, "SandevistanMulti", "Multiply", 9, function() if toggleMulti then toggleMulti(3) end end)
	multi.b5, multi.s5 = mkRow(row, "SandevistanMulti5", "Multiply ×5", 10, function() if toggleMulti then toggleMulti(5) end end)
	multi.b8, multi.s8 = mkRow(row, "SandevistanMulti8", "Semicircle ×8", 11, function() if toggleMulti then toggleMulti(8) end end)
	applyPanelTint()
	setActive(active)
	updateCamBtn()
	updateInvisBtn()
	updateSilentBtn()
	updateEspBtn()
	updateMultiBtn()
	refreshHub()
	if panelOpen then layoutPanel() end

	-- вспышка экрана (не перехватывает нажатия)
	pcall(function()
		local ff = Instance.new("Frame")
		ff.Name = "Flash"
		ff.Size = UDim2.fromScale(1, 1)
		ff.BackgroundColor3 = WHITE
		ff.BackgroundTransparency = 1
		ff.BorderSizePixel = 0
		ff.Active = false
		ff.ZIndex = 2
		ff.Parent = g
		flashFrame = ff
	end)

	-- глитчи (если не создались — кнопка всё равно работает)
	pcall(function()
		GL = buildGlitchUI(g)
		GL.root.Visible = active
	end)

	return mounted
end

-- глобальные обработчики ввода (создаются один раз, не зависят от кнопки)
track(UIS.InputChanged:Connect(function(i)
	if not dragInput or not dragBtn then return end
	local mouse = dragInput.UserInputType == Enum.UserInputType.MouseButton1
		and i.UserInputType == Enum.UserInputType.MouseMovement
	if i ~= dragInput and not mouse then return end
	local d = Vector2.new(i.Position.X, i.Position.Y) - dragFrom
	if not dragged and d.Magnitude > 12 then dragged = true end
	if dragged and dragMode == "panel" then
		local np = clampPanel(dragStart + d)
		panelPos[dragIdx] = np
		local f = panels[dragIdx]
		if f and f.Parent then f.Position = UDim2.fromOffset(np.X, np.Y) end
		return
	end
	if dragged then
		local sc = screenSize()
		-- все кнопки двигаются вместе, смещение ограничено так, чтобы все остались на экране
		local loX, loY, hiX, hiY = -math.huge, -math.huge, math.huge, math.huge
		for bb, st in pairs(dragStarts) do
			if bb.Parent then
				loX = math.max(loX, -st.X)
				loY = math.max(loY, -st.Y)
				hiX = math.min(hiX, sc.X - SIZE - st.X)
				hiY = math.min(hiY, sc.Y - SIZE - st.Y)
			end
		end
		local dx = math.clamp(d.X, loX, math.max(loX, hiX))
		local dy = math.clamp(d.Y, loY, math.max(loY, hiY))
		for bb, st in pairs(dragStarts) do
			if bb.Parent then
				bb.Position = UDim2.fromOffset(st.X + dx, st.Y + dy)
			end
		end
	end
end))

track(UIS.InputEnded:Connect(function(i)
	if not dragInput then return end
	local isMouse = dragInput.UserInputType == Enum.UserInputType.MouseButton1
		and i.UserInputType == Enum.UserInputType.MouseButton1
	if i == dragInput or isMouse then
		local tap = not dragged
		dragInput = nil
		if tap and dragMode == "hub" then
			setPanel(not panelOpen) -- тап по ⚡ открывает/закрывает панель
		end
	end
end))

-- клавиши F и N (gameProcessed намеренно не проверяем: игра могла «съесть» клавишу)
track(UIS.InputBegan:Connect(function(i)
	if i.UserInputType ~= Enum.UserInputType.Keyboard then return end
	if i.KeyCode == Enum.KeyCode.F or i.KeyCode == Enum.KeyCode.N then
		if not UIS:GetFocusedTextBox() then tryActivate(1) end
	elseif i.KeyCode == Enum.KeyCode.G or i.KeyCode == Enum.KeyCode.M then
		if not UIS:GetFocusedTextBox() then tryActivate(2) end
	elseif i.KeyCode == Enum.KeyCode.H or i.KeyCode == Enum.KeyCode.B then
		if not UIS:GetFocusedTextBox() then tryActivate(3) end
	elseif i.KeyCode == Enum.KeyCode.J or i.KeyCode == Enum.KeyCode.V then
		if not UIS:GetFocusedTextBox() then tryActivate(4) end
	elseif i.KeyCode == Enum.KeyCode.K or i.KeyCode == Enum.KeyCode.X then
		if not UIS:GetFocusedTextBox() and toggleInvis then toggleInvis() end
	elseif i.KeyCode == Enum.KeyCode.L or i.KeyCode == Enum.KeyCode.Z then
		if not UIS:GetFocusedTextBox() and toggleSilent then toggleSilent() end
	elseif i.KeyCode == Enum.KeyCode.T or i.KeyCode == Enum.KeyCode.O then
		if not UIS:GetFocusedTextBox() and toggleEsp then toggleEsp() end
	elseif i.KeyCode == Enum.KeyCode.Y or i.KeyCode == Enum.KeyCode.P then
		if not UIS:GetFocusedTextBox() and toggleMulti then toggleMulti() end
	end
end))

-- первая сборка интерфейса
do
	local t0 = os.clock()
	while not player:FindFirstChildOfClass("PlayerGui") and os.clock() - t0 < 10 do
		task.wait(0.25)
	end
	killOld()
	local ok, res = pcall(buildUI, false)
	if not ok then
		warn("[Sandevistan] interface error: " .. tostring(res))
	end
	print("[Sandevistan] UI parent: " .. tostring(ok and res or nil))
end

-- сторож: пересоздаёт кнопку, если игра удалила интерфейс; выключает старую копию скрипта
task.spawn(function()
	local fails = 0
	while alive do
		task.wait(1)
		if not alive then break end
		if gui and gui:GetAttribute("SandevistanDead") then
			kill()
			break
		end
		local healthy = gui and hubBtn and gui:IsDescendantOf(game) and hubBtn:IsDescendantOf(gui)
		if healthy then
			gui.Enabled = true
		else
			fails += 1
			local ok, err = pcall(buildUI, fails >= 2)
			if not ok then warn("[Sandevistan] rebuilding UI: " .. tostring(err)) end
		end
	end
end)

-- ===== персонаж =====
local function getChar()
	local c = player.Character
	if c and c.Parent then return c end
	local m = Workspace:FindFirstChild(player.Name)
	if m and m:IsA("Model") then return m end
	return nil
end

local function getRoot(char, hum)
	if hum and hum.RootPart then return hum.RootPart end
	if char.PrimaryPart then return char.PrimaryPart end
	local hrp = char:FindFirstChild("HumanoidRootPart", true)
	if hrp and hrp:IsA("BasePart") then return hrp end
	for _, d in ipairs(char:GetDescendants()) do
		if d:IsA("BasePart") then return d end
	end
	return nil
end

-- ===== призраки (послеобразы) =====
local folder = Instance.new("Folder")
folder.Name = "SandevistanGhosts"
local ghostCount, flip = 0, false

local function ensureFolder()
	local target = Workspace.CurrentCamera or Workspace
	if folder.Parent ~= target then
		local ok = pcall(function() folder.Parent = target end)
		if not ok or folder.Parent ~= target then
			pcall(function() folder.Parent = Workspace end)
		end
	end
end
pcall(ensureFolder)

-- shell = false: неоновый послеобраз (белый -> цвет -> прозрачный)
-- shell = true: голографическая оболочка (ForceField) чуть больше тела
local function makeGhost(part, color, shell, back)
	local arch = part.Archivable
	pcall(function() part.Archivable = true end)
	local ok, ghost = pcall(function() return part:Clone() end)
	pcall(function() part.Archivable = arch end)

	if ok and ghost then
		for _, d in ipairs(ghost:GetDescendants()) do
			if not (d:IsA("DataModelMesh") or d:IsA("Bone")) then
				pcall(d.Destroy, d)
			end
		end
	else
		ghost = Instance.new("Part")
		ghost.Size = part.Size
	end

	ghost.Anchored = true
	ghost.CanCollide = false
	ghost.CanTouch = false
	ghost.CanQuery = false
	ghost.Massless = true
	ghost.CastShadow = false
	pcall(function() ghost.TextureID = "" end)
	local sm = ghost:FindFirstChildOfClass("SpecialMesh")
	if sm then sm.TextureId = "" end

	local life, goal
	if shell then
		ghost.Material = Enum.Material.ForceField
		ghost.Color = color
		ghost.Transparency = 0.5
		if sm then
			sm.Scale = sm.Scale * 1.12
		else
			pcall(function() ghost.Size = part.Size * 1.12 end)
		end
		life = C.GhostLife * 1.25
		goal = { Transparency = 1 }
	else
		ghost.Material = Enum.Material.Neon
		ghost.Color = color:Lerp(WHITE, 0.6)
		ghost.Transparency = C.GhostAlpha
		life = C.GhostLife
		goal = { Transparency = 1, Color = color }
	end
	ghost.CFrame = back and (part.CFrame + back) or part.CFrame
	ghost.Parent = folder

	ghostCount += 1
	Debris:AddItem(ghost, life + 0.5)
	local tw = TweenService:Create(ghost, TweenInfo.new(life, Enum.EasingStyle.Linear), goal)
	tw.Completed:Connect(function()
		ghostCount = math.max(ghostCount - 1, 0)
		ghost:Destroy()
	end)
	tw:Play()
end

local function collect(char, root, ext)
	local list = {}
	for _, d in ipairs(char:GetDescendants()) do
		if d:IsA("BasePart") and d.Transparency < 0.99 and math.max(d.Size.X, d.Size.Y, d.Size.Z) >= 0.05 then
			table.insert(list, d)
		end
	end
	if #list == 0 then
		-- у персонажа нет видимых частей: берём видимые части рядом
		local p = OverlapParams.new()
		p.FilterType = Enum.RaycastFilterType.Exclude
		p.FilterDescendantsInstances = { char, folder }
		for _, d in ipairs(Workspace:GetPartBoundsInBox(root.CFrame, ext * 1.6, p)) do
			if not d.Anchored and d.Transparency < 0.99 then
				local m = d:FindFirstAncestorWhichIsA("Model")
				if not (m and m:FindFirstChildWhichIsA("Humanoid")) then
					table.insert(list, d)
				end
			end
		end
	end
	return list
end

-- от первого лица: камера внутри головы, копии вокруг неё слепят
local function isFirstPerson(char)
	if player.CameraMode == Enum.CameraMode.LockFirstPerson then return true end
	local cam = Workspace.CurrentCamera
	local head = char and char:FindFirstChild("Head")
	if not (cam and head and head:IsA("BasePart")) then return false end
	return (cam.CFrame.Position - head.Position).Magnitude < 2.5
end

local function snapshot(char, root, ext, color, shell, cache, now)
	ensureFolder()
	-- смещение копий назад (против движения, а стоя — против взгляда), только от первого лица
	local back
	if C.GhostBackFP > 0 and isFirstPerson(char) then
		local v = root.AssemblyLinearVelocity
		local flat = Vector3.new(v.X, 0, v.Z)
		local dir
		if flat.Magnitude > 2 then
			dir = -flat.Unit
		else
			local lv = root.CFrame.LookVector
			local lf = Vector3.new(lv.X, 0, lv.Z)
			dir = (lf.Magnitude > 0.01) and -lf.Unit or Vector3.new(0, 0, 1)
		end
		back = dir * C.GhostBackFP
	end
	if not cache.list or now - cache.at > 0.4 then
		cache.list = collect(char, root, ext)
		cache.at = now
	end
	local n = #cache.list
	if n == 0 or ghostCount + n > C.MaxGhosts then return end
	for _, p in ipairs(cache.list) do
		if p.Parent then
			pcall(makeGhost, p, color, shell, back) -- одна неудачная деталь не ломает остальные
		end
	end
end

-- ===== стены (для ускорения) =====
local function clampMove(root, v, ext, params)
	local dist = v.Magnitude
	if dist < 1e-4 then return Vector3.zero end
	if not C.WallCheck then return v end
	local dir = v.Unit
	local margin, offs
	if math.abs(dir.Y) > 0.9 then
		margin = ext.Y / 2
		offs = { Vector3.zero }
	else
		margin = math.clamp(math.max(ext.X, ext.Z) / 2, 1, 3)
		offs = { Vector3.zero, Vector3.new(0, ext.Y * 0.35, 0), Vector3.new(0, -ext.Y * 0.2, 0) }
	end
	local allowed = dist
	for _, o in ipairs(offs) do
		local hit = Workspace:Raycast(root.Position + o, dir * (dist + margin), params)
		if hit then allowed = math.min(allowed, math.max(0, hit.Distance - margin)) end
	end
	return dir * allowed
end

-- ===== плавный FOV =====
local baseFov, fovTween = nil, nil

local function beginFov(cam)
	if fovTween then
		fovTween:Cancel()
		fovTween = nil
	end
	if baseFov == nil then baseFov = cam.FieldOfView end
end

local function returnFov()
	local cam = Workspace.CurrentCamera
	if not cam or baseFov == nil then return end
	local tw = TweenService:Create(
		cam,
		TweenInfo.new(C.FovReturn, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut),
		{ FieldOfView = baseFov }
	)
	fovTween = tw
	tw.Completed:Connect(function()
		if fovTween == tw then
			fovTween = nil
			baseFov = nil
		end
	end)
	tw:Play()
end

-- эффект в Lighting; если игра не даёт его создать, возвращаем заглушку, чтобы ничего не падало
local function makeFx(class, props)
	local ok, inst = pcall(function()
		local i = Instance.new(class)
		for k, v in pairs(props) do i[k] = v end
		i.Parent = Lighting
		return i
	end)
	if ok and inst then return inst end
	return { Destroy = function() end }
end

-- ===== мировые эффекты: ударная волна и аура =====
local function groundPos(root, params, toFeet)
	local hit = Workspace:Raycast(root.Position, Vector3.new(0, -(toFeet + 6), 0), params)
	if hit then return hit.Position + Vector3.new(0, 0.12, 0) end
	return root.Position - Vector3.new(0, toFeet, 0)
end

-- купол ForceField + светящийся диск по земле
local function shockwave(pos, ground, color, size)
	pcall(function()
		local dome = Instance.new("Part")
		dome.Shape = Enum.PartType.Ball
		dome.Size = Vector3.new(3, 3, 3)
		dome.Anchored = true
		dome.CanCollide = false
		dome.CanQuery = false
		dome.CanTouch = false
		dome.CastShadow = false
		dome.Material = Enum.Material.ForceField
		dome.Color = color
		dome.Transparency = 0.3
		dome.CFrame = CFrame.new(pos)
		dome.Parent = folder
		TweenService:Create(
			dome,
			TweenInfo.new(0.6, Enum.EasingStyle.Quint, Enum.EasingDirection.Out),
			{ Size = Vector3.new(size, size, size), Transparency = 1 }
		):Play()
		Debris:AddItem(dome, 0.8)
	end)
	pcall(function()
		local disc = Instance.new("Part")
		disc.Shape = Enum.PartType.Cylinder
		disc.Size = Vector3.new(0.3, 2, 2)
		disc.Anchored = true
		disc.CanCollide = false
		disc.CanQuery = false
		disc.CanTouch = false
		disc.CastShadow = false
		disc.Material = Enum.Material.SmoothPlastic
		disc.Color = color
		disc.Transparency = 0.15
		disc.CFrame = CFrame.new(ground) * CFrame.Angles(0, 0, math.rad(90))
		disc.Parent = folder
		TweenService:Create(
			disc,
			TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
			{ Size = Vector3.new(0.3, size * 1.1, size * 1.1), Transparency = 1 }
		):Play()
		Debris:AddItem(disc, 0.7)
	end)
end

-- постоянная аура вокруг персонажа: контур, свет, искры, дымка, ленты на конечностях
local function buildAura(char, root)
	local A = { emitters = {}, trails = {}, attach = {} }

	pcall(function()
		local hl = Instance.new("Highlight")
		hl.Adornee = char
		hl.FillColor = CYAN
		hl.FillTransparency = 0.8
		hl.OutlineColor = WHITE
		hl.OutlineTransparency = 0.1
		hl.DepthMode = Enum.HighlightDepthMode.Occluded
		hl.Parent = folder
		A.hl = hl
	end)

	pcall(function()
		local pl = Instance.new("PointLight")
		pl.Range = 18
		pl.Brightness = 3
		pl.Color = CYAN
		pl.Shadows = false
		pl.Parent = root
		A.light = pl
	end)

	local function emitter(props)
		local ok, e = pcall(function()
			local em = Instance.new("ParticleEmitter")
			for k, v in pairs(props) do
				pcall(function() em[k] = v end)
			end
			em.Parent = root
			return em
		end)
		if ok and e then
			table.insert(A.emitters, e)
			return e
		end
		return nil
	end

	-- быстрые искры-росчерки
	A.sparks = emitter({
		Rate = 90,
		Lifetime = NumberRange.new(0.25, 0.6),
		Speed = NumberRange.new(8, 22),
		SpreadAngle = Vector2.new(180, 180),
		Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.55), NumberSequenceKeypoint.new(1, 0) }),
		Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 0),
			NumberSequenceKeypoint.new(0.7, 0.2),
			NumberSequenceKeypoint.new(1, 1),
		}),
		Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, WHITE),
			ColorSequenceKeypoint.new(0.35, CYAN),
			ColorSequenceKeypoint.new(1, RED),
		}),
		LightEmission = 1,
		LightInfluence = 0,
		LockedToPart = false,
		Drag = 2,
		Rotation = NumberRange.new(0, 360),
		RotSpeed = NumberRange.new(-180, 180),
	})

	-- мягкое свечение-дымка, остаётся в мире позади
	A.glow = emitter({
		Rate = 22,
		Lifetime = NumberRange.new(0.5, 0.9),
		Speed = NumberRange.new(0, 3),
		SpreadAngle = Vector2.new(180, 180),
		Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 3.5), NumberSequenceKeypoint.new(1, 0.5) }),
		Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.75), NumberSequenceKeypoint.new(1, 1) }),
		Color = ColorSequence.new(CYAN, RED),
		LightEmission = 1,
		LightInfluence = 0,
		LockedToPart = false,
		Rotation = NumberRange.new(0, 360),
		RotSpeed = NumberRange.new(-90, 90),
	})

	-- ленты света на конечностях и за спиной
	local function trail(part, width, life)
		pcall(function()
			local a0 = Instance.new("Attachment")
			a0.Position = Vector3.new(0, width / 2, 0)
			a0.Parent = part
			local a1 = Instance.new("Attachment")
			a1.Position = Vector3.new(0, -width / 2, 0)
			a1.Parent = part
			table.insert(A.attach, a0)
			table.insert(A.attach, a1)

			local tr = Instance.new("Trail")
			tr.Attachment0 = a0
			tr.Attachment1 = a1
			tr.Lifetime = life
			tr.MinLength = 0.02
			tr.LightEmission = 1
			tr.LightInfluence = 0
			tr.FaceCamera = true
			tr.Color = ColorSequence.new({
				ColorSequenceKeypoint.new(0, WHITE),
				ColorSequenceKeypoint.new(0.3, CYAN),
				ColorSequenceKeypoint.new(1, RED),
			})
			tr.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.1), NumberSequenceKeypoint.new(1, 1) })
			tr.WidthScale = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 0) })
			tr.Parent = part
			table.insert(A.trails, tr)
		end)
	end
	for _, n in ipairs({ "Head", "LeftHand", "RightHand", "LeftFoot", "RightFoot", "Left Arm", "Right Arm", "Left Leg", "Right Leg" }) do
		local p = char:FindFirstChild(n, true)
		if p and p:IsA("BasePart") then trail(p, 1.1, 0.4) end
	end
	trail(root, 3.2, 0.5)

	-- cur = текущее боковое смещение тела: влево = голубой, вправо = красный
	function A.update(k, pulse, speed01, cur)
		local s = math.clamp(cur / math.max(C.ShakeDist, 0.01), -1, 1)
		local side = (s >= 0) and RED or CYAN
		local col = WHITE:Lerp(side, math.abs(s) * 0.85 + 0.15)
		if A.hl then
			A.hl.FillColor = col
			A.hl.OutlineColor = WHITE:Lerp(col, 0.5)
			A.hl.FillTransparency = 0.85 - 0.25 * pulse * k
			A.hl.OutlineTransparency = 0.2 - 0.15 * pulse
		end
		if A.light then
			A.light.Color = col
			A.light.Brightness = (1.5 + 2.5 * pulse + 2 * math.abs(s)) * k
		end
		if A.sparks then A.sparks.Rate = (30 + 150 * speed01) * k end
		if A.glow then A.glow.Rate = (12 + 24 * speed01) * k end
	end

	function A.destroy()
		for _, e in ipairs(A.emitters) do
			pcall(function() e.Enabled = false end)
			Debris:AddItem(e, 1.5)
		end
		for _, t in ipairs(A.trails) do
			pcall(function() t.Enabled = false end)
			Debris:AddItem(t, 1)
		end
		for _, a in ipairs(A.attach) do
			Debris:AddItem(a, 1.2)
		end
		if A.hl then pcall(function() A.hl:Destroy() end) end
		if A.light then pcall(function() A.light:Destroy() end) end
	end

	return A
end

-- ===== активация =====
local TINT_COLD = Color3.fromRGB(150, 215, 255)

activate = function(mode)
	mode = mode or 1
	if active then return end
	if os.clock() < cooldownUntil then return end
	local char = getChar()
	if not char then
		notify("character not found")
		return
	end
	local hum = char:FindFirstChildWhichIsA("Humanoid", true)
	if hum and hum.Health <= 0 then return end
	local root = getRoot(char, hum)
	local cam = Workspace.CurrentCamera
	if not root or not cam then
		notify("no character root part or camera")
		return
	end

	-- режим 4: цель = цель камлока, иначе игрок ближе всего к центру экрана
	local orbitTarget
	if mode == 4 then
		if camlockOn and camTarget and targetPart(camTarget) then
			orbitTarget = camTarget
		else
			orbitTarget = pickTarget(cam)
		end
		if not orbitTarget then
			notify("orbit: no player on screen")
			return
		end
	end

	ensureFolder()
	ghostCount = #folder:GetChildren()

	local okBox, boxCF, ext = pcall(function() return char:GetBoundingBox() end)
	if not okBox or typeof(ext) ~= "Vector3" then
		boxCF, ext = root.CFrame, Vector3.new(2, 5, 1)
	end
	local toFeet = math.clamp(root.Position.Y - (boxCF.Position.Y - ext.Y / 2), 2, 8)

	local params = RaycastParams.new()
	params.FilterType = Enum.RaycastFilterType.Exclude
	params.FilterDescendantsInstances = { char, folder }
	params.RespectCanCollide = true
	params.IgnoreWater = true

	-- стоит ли персонаж на земле
	local function grounded()
		if hum and hum.FloorMaterial ~= Enum.Material.Air then return true end
		return Workspace:Raycast(root.Position, Vector3.new(0, -(toFeet + 0.6), 0), params) ~= nil
	end

	beginFov(cam)
	local cc = makeFx("ColorCorrectionEffect", {})
	local blur = makeFx("BlurEffect", { Size = 0 })
	local bloom = makeFx("BloomEffect", { Intensity = 0, Size = 24, Threshold = 0.85 })

	local startTime = os.clock()
	local lastGhost, lastInput, ghostTick = 0, 0, 0
	local lastPos = root.Position
	local lastSpeed = 0
	local ended = false
	local diedConn, stepConn, hbConn
	local binds = {}
	local warned = {}
	local ghostCache = { list = nil, at = 0 }
	local aura

	-- звук режима
	local snd
	pcall(function()
		snd = Instance.new("Sound")
		snd.Name = "SandevistanSound"
		snd.SoundId = "rbxassetid://" .. tostring((mode == 2 and C.Sound2) or (mode == 3 and C.Sound3) or C.Sound1)
		snd.Volume = C.SoundVolume
		snd.Looped = false
		local ok = pcall(function() snd.Parent = SoundService end)
		if not ok or snd.Parent ~= SoundService then snd.Parent = Workspace end
		snd:Play()
	end)

	local function guard(name, fn, ...)
		local ok, err = pcall(fn, ...)
		if not ok and not warned[name] then
			warned[name] = true
			warn("[Sandevistan] " .. name .. ": " .. tostring(err))
		end
		return ok
	end

	-- экранный эффект бешенства: красный оттенок и крупные кровавые брызги
	local flingScreenGui, flingScreenTint, flingBloodItems
	local FLING_BLOOD_IMAGE = "rbxassetid://82535836412758"

	local function startFlingScreenFx()
		if mode ~= 3 then return end
		pcall(function()
			local pg = player:FindFirstChildOfClass("PlayerGui") or player:WaitForChild("PlayerGui")
			flingScreenGui = Instance.new("ScreenGui")
			flingScreenGui.Name = "SandevistanFlingScreenFX"
			flingScreenGui.IgnoreGuiInset = true
			flingScreenGui.ResetOnSpawn = false
			flingScreenGui.DisplayOrder = 10000
			flingScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
			flingScreenGui.Parent = pg

			flingScreenTint = Instance.new("Frame")
			flingScreenTint.Name = "RedTint"
			flingScreenTint.Size = UDim2.fromScale(1, 1)
			flingScreenTint.BackgroundColor3 = Color3.fromRGB(125, 0, 8)
			flingScreenTint.BackgroundTransparency = 1
			flingScreenTint.BorderSizePixel = 0
			flingScreenTint.Active = false
			flingScreenTint.ZIndex = 1
			flingScreenTint.Parent = flingScreenGui

			flingBloodItems = {}

			local function makeBloodSplat(x, y, size, rotation, transparency, delayTime, z)
				local splat = Instance.new("ImageLabel")
				splat.Name = "BloodCapillaryBurst"
				splat.AnchorPoint = Vector2.new(0.5, 0.5)
				splat.Position = UDim2.fromScale(x, y)
				splat.Size = UDim2.fromScale(size, size)
				splat.Rotation = rotation
				splat.BackgroundTransparency = 1
				splat.BorderSizePixel = 0
				splat.Image = FLING_BLOOD_IMAGE
				splat.ImageColor3 = Color3.fromRGB(125 + math.random(0, 35), 0, 5 + math.random(0, 12))
				splat.ImageTransparency = 1
				splat.ScaleType = Enum.ScaleType.Fit
				splat.Active = false
				splat.ZIndex = z or 3
				splat.Parent = flingScreenGui
				table.insert(flingBloodItems, {
					object = splat,
				target = transparency or 0.08,
				delay = delayTime or 0
				})
				return splat
			end

			-- 8 крупных всплесков распределены по всему экрану, включая центр.
			-- Каждый окружён дополнительными разлетающимися каплями/мелкими всплесками.
			local bursts = {
				{0.16, 0.19}, {0.50, 0.16}, {0.83, 0.22}, {0.28, 0.46},
				{0.70, 0.48}, {0.15, 0.79}, {0.51, 0.82}, {0.86, 0.78},
			}
			for i, p in ipairs(bursts) do
				local x = math.clamp(p[1] + (math.random() - 0.5) * 0.08, 0.04, 0.96)
				local y = math.clamp(p[2] + (math.random() - 0.5) * 0.08, 0.04, 0.96)
				local mainSize = 0.24 + math.random() * 0.13
				local delayTime = i * 0.035
				makeBloodSplat(x, y, mainSize, math.random(0, 359), 0.06, delayTime, 3)

				-- Неровные ответвления вокруг основного пятна создают вид лопнувших капилляров.
				for j = 1, math.random(3, 5) do
					local angle = math.random() * math.pi * 2
					local distance = 0.07 + math.random() * 0.13
					local ox = math.cos(angle) * distance
					local oy = math.sin(angle) * distance
					local satelliteSize = 0.065 + math.random() * 0.105
					makeBloodSplat(
						math.clamp(x + ox, 0.015, 0.985),
						math.clamp(y + oy, 0.015, 0.985),
						satelliteSize,
						math.random(0, 359),
						0.10 + math.random() * 0.08,
						delayTime + j * 0.025,
						4
					)
				end

				-- Мелкие капли разлетаются дальше от центра каждого всплеска.
				for j = 1, math.random(5, 8) do
					local angle = math.random() * math.pi * 2
					local distance = 0.12 + math.random() * 0.22
					local dropletSize = 0.018 + math.random() * 0.045
					makeBloodSplat(
						math.clamp(x + math.cos(angle) * distance, 0.005, 0.995),
						math.clamp(y + math.sin(angle) * distance, 0.005, 0.995),
						dropletSize,
						math.random(0, 359),
						0.12,
						delayTime + 0.06 + j * 0.018,
						5
					)
				end
			end

			TweenService:Create(flingScreenTint, TweenInfo.new(0.7, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
				BackgroundTransparency = 0.78
			}):Play()

			for _, item in ipairs(flingBloodItems) do
				task.delay(item.delay, function()
					if item.object and item.object.Parent then
						TweenService:Create(item.object, TweenInfo.new(0.48, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
							ImageTransparency = item.target
						}):Play()
					end
				end)
			end
		end)
	end

	local function stopFlingScreenFx()
		if not flingScreenGui or not flingScreenGui.Parent then return end
		pcall(function()
			if flingScreenTint then
				TweenService:Create(flingScreenTint, TweenInfo.new(0.65, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
					BackgroundTransparency = 1
				}):Play()
			end
			for _, item in ipairs(flingBloodItems or {}) do
				if item.object and item.object.Parent then
					TweenService:Create(item.object, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
						ImageTransparency = 1
					}):Play()
				end
			end
			task.delay(0.72, function()
				if flingScreenGui then
					pcall(function() flingScreenGui:Destroy() end)
					flingScreenGui = nil
					flingScreenTint = nil
					flingBloodItems = nil
				end
			end)
		end)
	end

	if mode == 3 then startFlingScreenFx() end

	-- ===== тряска тела =====
	-- applied = смещение, которое СЕЙЧАС добавлено к персонажу.
	-- Физика его не видит (убираем перед симуляцией), камера его не видит (убираем перед камерой),
	-- а в сеть оно уходит (добавляем после физики) => другие игроки видят тряску.
	local applied = Vector3.zero
	local wave = { t0 = startTime, ang = math.random() * math.pi * 2, amp = C.ShakeMin, cur = 0 }
	local shakeMargin = math.clamp(ext.X / 2, 1, 2.2)
	local shakeHeights = { Vector3.zero, Vector3.new(0, ext.Y * 0.35, 0), Vector3.new(0, -ext.Y * 0.3, 0) }

	local appliedFace = nil -- режим 4: сохранённый настоящий поворот тела (пока тело повёрнуто лицом к цели)

	local function removeShake()
		if applied.Magnitude > 0 or appliedFace then
			local off = applied
			local face = appliedFace
			applied = Vector3.zero
			appliedFace = nil
			pcall(function()
				local cf = char:GetPivot() - off
				if face then cf = CFrame.new(cf.Position) * face end
				char:PivotTo(cf)
			end)
		end
	end

	-- off = смещение, faceRot (необязательно) = поворот, который тело получает на время кадра
	local function addShake(off, faceRot)
		removeShake()
		if off.Magnitude < 0.01 and not faceRot then return end
		local origRot
		local ok = pcall(function()
			local cf = char:GetPivot() + off
			if faceRot then
				origRot = cf.Rotation
				cf = CFrame.new(cf.Position) * faceRot
			end
			char:PivotTo(cf)
		end)
		if ok then
			applied = off
			appliedFace = origRot
		end
	end

	-- смещение на этот момент: РЕЗКИЙ скачок в новую точку каждые ShakePeriod секунд.
	-- Направление случайное (любое по кругу), дистанция случайная от ShakeMin до ShakeMax.
	local function computeShake(now)
		wave.cur = 0
		if ended then return Vector3.zero end
		if hum and hum.Sit then return Vector3.zero end
		local el = now - startTime
		local k = math.clamp(math.min(el / 0.15, (C.Duration - el) / 0.35), 0, 1)
		if k <= 0.02 then return Vector3.zero end

		local period = math.max(C.ShakePeriod, 0.03)
		local ph = (now - wave.t0) / period
		if ph >= 1 then
			ph = ph % 1
			wave.t0 = now - ph * period
			wave.ang = math.random() * math.pi * 2
			wave.amp = C.ShakeMin + math.random() * (C.ShakeMax - C.ShakeMin)
		end

		local dist = wave.amp * k
		if dist < 0.02 then return Vector3.zero end
		local dir = Vector3.new(math.cos(wave.ang), 0, math.sin(wave.ang))

		-- не заходим в стены: режем смещение по лучам от настоящего положения тела
		local allowed = dist
		if C.WallCheck then
			local basePos = root.Position - applied - invis.applied
			for _, o in ipairs(shakeHeights) do
				local hit = Workspace:Raycast(basePos + o, dir * (dist + shakeMargin), params)
				if hit then allowed = math.min(allowed, math.max(0, hit.Distance - shakeMargin)) end
			end
		end
		if allowed < 0.02 then return Vector3.zero end

		-- знак для цвета ауры/призраков: вправо от персонажа = +, влево = -
		local rv = root.CFrame.RightVector
		local sgn = (dir:Dot(Vector3.new(rv.X, 0, rv.Z)) >= 0) and 1 or -1
		wave.cur = allowed * sgn
		return dir * allowed
	end

	-- ===== режим 2: подброс в воздух =====
	-- Тело поднимается тем же способом, что и тряска: смещение добавляется ПОСЛЕ камеры и физики,
	-- поэтому камера остаётся на месте, а физика и стены персонажу не мешают (смещение невидимо для них).
	local groundWait0 = C.GroundMin + math.random() * (C.GroundMax - C.GroundMin)
	local lift = {
		state = "ground", t0 = startTime, h = 0, sign = 1, lastWave = -1e9,
		nextAt = startTime + groundWait0,
		groundWait = groundWait0, -- сколько времени длилась последняя пауза на земле
		holdTime = groundWait0 * C.UnderRatio, -- столько будет длиться следующее нахождение под землёй
	}
	local appear = { t0 = -1e9, lastA = 0, list = nil }
	local airTime = C.LiftMax -- оценка сверху, для проверки "успеет ли закончиться до конца способности"

	-- "появление из пустоты": тело на миг невидимо и проявляется заново
	local function startAppear(now)
		appear.t0 = now
		appear.list = nil
	end
	if mode == 2 then startAppear(startTime) end

	local function computeLift(now)
		wave.cur = 0
		if ended then return Vector3.zero end
		if hum and hum.Sit then
			lift.state = "ground"
			lift.nextAt = now + C.GroundMin
			return Vector3.zero
		end
		local el = now - startTime

		if lift.state == "ground" then
			-- новый подброс не начинаем, если не успеет закончиться до конца способности
			if now >= lift.nextAt and (C.Duration - el) > lift.holdTime + 0.05 then
				lift.state, lift.t0 = "air", now
				lift.h = C.LiftMin + math.random() * (C.LiftMax - C.LiftMin)
				lift.sign = -lift.sign
			else
				return Vector3.zero
			end
		end

		local t = now - lift.t0
		local y
		if t < lift.holdTime then
			y = lift.h -- мгновенно на высоте, без плавности
		else
			lift.state = "ground"
			lift.groundWait = C.GroundMin + math.random() * (C.GroundMax - C.GroundMin)
			lift.nextAt = now + lift.groundWait
			lift.holdTime = lift.groundWait * C.UnderRatio -- под землёй в UnderRatio раз дольше, чем на земле
			startAppear(now)
			if now - lift.lastWave > 0.3 then
				lift.lastWave = now
				pcall(function()
					local pos = root.Position - applied - invis.applied
					shockwave(pos, pos - Vector3.new(0, toFeet - 0.1, 0), CYAN, 14)
				end)
			end
			return Vector3.zero
		end

		wave.cur = lift.sign * (y / math.max(C.LiftMax, 0.01)) * C.ShakeDist -- для цвета ауры и призраков
		return Vector3.new(0, -y, 0) -- вниз, под землю
	end

	-- ===== режим 4: кружение вокруг игрока =====
	-- Тело кружится смещением (как тряска: камера остаётся на месте, другие видят кружение),
	-- в конце тело по-настоящему появляется там, где закончило кружиться.
	local orbit = { done = false, a0 = nil, dir = (math.random() < 0.5) and 1 or -1 }
	local orbitParams = RaycastParams.new()
	orbitParams.FilterType = Enum.RaycastFilterType.Exclude
	orbitParams.FilterDescendantsInstances = { char, folder, orbitTarget and orbitTarget.Character }
	orbitParams.IgnoreWater = true

	-- блокировка управления на время кружения
	local lockSaved
	local function orbitLock()
		if lockSaved or not hum then return end
		lockSaved = { ws = hum.WalkSpeed, jp = hum.JumpPower, jh = hum.JumpHeight, ar = hum.AutoRotate }
		pcall(function()
			hum.WalkSpeed = 0
			hum.JumpPower = 0
			hum.JumpHeight = 0
			hum.AutoRotate = false
		end)
	end
	local function orbitUnlock()
		if not lockSaved then return end
		local sv = lockSaved
		lockSaved = nil
		pcall(function()
			hum.WalkSpeed = sv.ws
			hum.JumpPower = sv.jp
			hum.JumpHeight = sv.jh
			hum.AutoRotate = sv.ar
		end)
	end
	if mode == 4 then orbitLock() end

	local function faceFrom(fromPos, toPos)
		local d = Vector3.new(toPos.X - fromPos.X, 0, toPos.Z - fromPos.Z)
		if d.Magnitude < 0.01 then return nil end
		return CFrame.lookAt(Vector3.zero, d)
	end

	-- ===== удар (режим 3, флинг): процедурная анимация суставов R6/R15, пока мы прикреплены к игроку =====
	local punch = { active = false, t0 = 0, origs = nil, joints = nil }
	local punchConn

	local function findPunchJoints()
		local j = {}
		if hum and hum.RigType == Enum.HumanoidRigType.R15 then
			j.twist = char:FindFirstChild("Waist", true)
		else
			local torso = char:FindFirstChild("Torso")
			local _ = torso
			j.twist = char:FindFirstChild("RootJoint", true)
		end
		return j
	end

	local function punchCleanup()
		local o = punch.origs
		punch.origs = nil
		punch.active = false
		if o then
			for joint, c0 in pairs(o) do
				pcall(function() if joint.Parent then joint.C0 = c0 end end)
			end
		end
	end

	local function ease(a)
		a = math.clamp(a, 0, 1)
		return a * a * (3 - 2 * a)
	end
	local function lerpN(a, b, t) return a + (b - a) * t end

	-- поза удара в момент t (сек): плечо вперёд (град), поворот корпуса (град)
	local function punchPose(t)
		if t < 0.12 then
			local a = ease(t / 0.12)
			return lerpN(0, -70, a), lerpN(0, -40, a) -- замах
		elseif t < 0.20 then
			local a = ease((t - 0.12) / 0.08)
			return lerpN(-70, 90, a), lerpN(-40, 45, a) -- удар
		elseif t < 0.30 then
			return 90, 45
		else
			local a = ease((t - 0.30) / 0.20)
			return lerpN(90, 0, a), lerpN(45, 0, a) -- возврат
		end
	end

	local function punchStart()
		if punch.active then return end
		punch.active, punch.t0 = true, os.clock()
		punch.joints = findPunchJoints()
		punch.origs = {}
		for _, joint in pairs(punch.joints) do
			punch.origs[joint] = joint.C0
		end
	end

	local function punchStep()
		if not punch.active then return end
		local t = os.clock() - punch.t0
		if t >= 0.5 or (hum and hum.Health <= 0) then
			punchCleanup()
			return
		end
		local sh, tw = punchPose(t)
		local j = punch.joints
		if j and j.shoulder and punch.origs and punch.origs[j.shoulder] then
			local o = punch.origs[j.shoulder]
			pcall(function() j.shoulder.C0 = CFrame.new(o.Position) * CFrame.Angles(math.rad(sh), 0, 0) * o.Rotation end)
		end
		if j and j.twist and punch.origs and punch.origs[j.twist] then
			local o = punch.origs[j.twist]
			pcall(function() j.twist.C0 = CFrame.new(o.Position) * CFrame.Angles(0, math.rad(tw), 0) * o.Rotation end)
		end
	end

	if mode == 3 then
		punchConn = RunService.Heartbeat:Connect(function()
			if ended then return end
			guard("punch", punchStep)
		end)
	end

	local function computeOrbit(now)
		wave.cur = 0
		if ended or orbit.done or not orbitTarget then return Vector3.zero end
		local tch = orbitTarget.Character
		local tvr = tch and tch:FindFirstChild("HumanoidRootPart", true)
		if not tvr or (hum and hum.Sit) then
			orbit.done = true
			orbitUnlock()
			return Vector3.zero
		end
		local p = math.clamp((now - startTime) / C.OrbitTime, 0, 1)
		local tpos = tvr.Position
		local base = root.Position - applied - invis.applied -- настоящее положение тела
		if not orbit.a0 then
			local d = base - tpos
			orbit.a0 = (d.Magnitude > 0.1) and math.atan2(d.Z, d.X) or 0
		end
		local r = C.OrbitStart + (C.OrbitEnd - C.OrbitStart) * p
		local ang = orbit.a0 + orbit.dir * p * C.OrbitSpins * math.pi * 2
		local want = Vector3.new(tpos.X + math.cos(ang) * r, tpos.Y, tpos.Z + math.sin(ang) * r)
		if C.WallCheck then
			local v = want - tpos
			local hit = Workspace:Raycast(tpos, v, orbitParams)
			if hit then want = tpos + v.Unit * math.max(hit.Distance - 1, 0) end
		end
		local face = faceFrom(want, tpos) -- смотрим именно на цель

		if p >= 1 then
			-- конец кружения: тело появляется на месте, где закончили, лицом к цели
			orbit.done = true
			removeShake()
			pcall(function()
				local np = char:GetPivot().Position + (want - root.Position)
				char:PivotTo(CFrame.new(np) * (face or char:GetPivot().Rotation))
				root.AssemblyLinearVelocity = Vector3.zero
				root.AssemblyAngularVelocity = Vector3.zero
			end)
			orbitUnlock()
			lastPos = root.Position
			pcall(function()
				shockwave(root.Position, groundPos(root, params, toFeet), CYAN, 24)
			end)
			return Vector3.zero
		end

		wave.cur = ((math.floor(now / 0.06) % 2 == 0) and 1 or -1) * C.ShakeDist -- цвет ауры/призраков
		return want - base, face
	end

	local function computeOffset(now)
		if mode == 4 then return computeOrbit(now) end
		if mode == 2 then return computeLift(now) end
		if mode == 3 then return Vector3.zero end -- режим 3: без тряски
		-- режим 1: пока бежим, персонаж повёрнут только в сторону бега (поворот виден другим, камера его не видит)
		local off = computeShake(now)
		local face
		if hum and not hum.Sit then
			local md = hum.MoveDirection
			if md.Magnitude > 0.05 then
				face = CFrame.lookAt(Vector3.zero, Vector3.new(md.X, 0, md.Z))
			end
		end
		return off, face
	end

	-- ===== режим 3: флинг (прикрепляемся к игроку при касании / в 1 stud) =====
	local flingConns, flingCooldown = {}, {}
	local fl = { target = nil }

	-- открепление: мгновенно возвращает на место, где скрипт прикрепил, и завершает режим
	-- (один флинг на одно нажатие кнопки)
	local function flingRelease()
		local t = fl.target
		if not t then return end
		fl.target = nil
		flingCooldown[t.victim] = os.clock()
		pcall(function()
			for part, was in pairs(t.collide or {}) do
				if part.Parent then part.CanCollide = was end
			end
		end)
		pcall(function()
			root.CFrame = CFrame.new(t.myStart) * t.myRot
			root.AssemblyAngularVelocity = Vector3.zero
			root.AssemblyLinearVelocity = Vector3.zero
			if hum and not t.wasPlatform then hum.PlatformStand = false end
		end)
		fl.done = true
		pcall(function()
			safeHold.cf = CFrame.new(t.myStart) * t.myRot
			safeHold.lastGood = t.myStart
			safeHold.untilT = os.clock() + C.SafeTime
			safeHold.calmUntil = os.clock() + C.SafeCalm
			camKeep.untilT = os.clock() + C.CamKeepTail
		end)
		if stopActive then pcall(stopActive) end
	end

	local function flingReturnDone()
		local r = fl.ret
		if not r then return end
		fl.ret = nil
		pcall(function()
			root.CFrame = CFrame.new(r.to) * r.rot
			root.AssemblyAngularVelocity = Vector3.zero
			root.AssemblyLinearVelocity = Vector3.zero
			if hum and not r.wasPlatform then hum.PlatformStand = false end
		end)
	end

	-- ===== визуал (только у меня): копия жертвы со сломанной шеей и кровью =====
	local function makeCorpse(victimChar)
		pcall(function() victimChar.Archivable = true end)
		local ok, c = pcall(function() return victimChar:Clone() end)
		if not ok or not c then return nil end
		for _, d in ipairs(c:GetDescendants()) do
			if d:IsA("BaseScript") or d:IsA("Sound") or d:IsA("BillboardGui") or d:IsA("ForceField") or d:IsA("Highlight") then
				pcall(function() d:Destroy() end)
			end
		end
		-- Humanoid ОСТАВЛЯЕМ: без него Roblox не рисует одежду (Shirt/Pants) и часть внешности.
		-- Просто глушим его: без имени/полоски здоровья, без управления и падения состояний.
		local h = c:FindFirstChildWhichIsA("Humanoid", true)
		if h then
			pcall(function()
				h.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
				h.HealthDisplayType = Enum.HumanoidHealthDisplayType.AlwaysOff
				h.RequiresNeck = false
				h.BreakJointsOnDeath = false
				h.AutoRotate = false
				h.WalkSpeed, h.JumpPower = 0, 0
				h.PlatformStand = true
			end)
		end
		local r = c:FindFirstChild("HumanoidRootPart")
		for _, d in ipairs(c:GetDescendants()) do
			if d:IsA("BasePart") then
				d.Anchored = (r == nil)
				d.CanCollide, d.CanTouch, d.CanQuery = false, false, false
			end
		end
		if r then r.Anchored = true end
		c.Name = "SandevistanBrokenNeck"
		return c
	end

	-- поза сломанной шеи: голова завалена набок и немного вперёд (расчёт в системе торса, подходит R6 и R15)
	local function brokenNeckPose(c)
		local neck = c:FindFirstChild("Neck", true)
		if not (neck and neck:IsA("Motor6D")) then return nil end
		local c0, c1 = neck.C0, neck.C1
		local hang = c0 * c1:Inverse()
		local pivot = c0.Position
		local v = hang.Position - pivot
		local R = CFrame.Angles(0, 0, math.rad(72)) * CFrame.Angles(math.rad(-18), 0, 0)
		local rel = CFrame.new(pivot + R * v) * R * hang.Rotation
		return neck, c0:Inverse() * rel * c1
	end

	-- рагдолл: суставы Motor6D заменяются шаровыми сочленениями, тело отпускается и падает под действием физики.
	-- Шея остаётся вывернутой (у неё нет ограничений, голова болтается).
	local function ragdollCorpse(c, neckMotor, neckT, dir)
		local motors = {}
		for _, m in ipairs(c:GetDescendants()) do
			if m:IsA("Motor6D") and m.Name ~= "RootJoint" and m.Part0 and m.Part1 then
				table.insert(motors, m)
			end
		end
		for _, m in ipairs(motors) do
			pcall(function()
				local p0, p1 = m.Part0, m.Part1
				local a0 = Instance.new("Attachment")
				a0.CFrame = m.C0
				a0.Parent = p0
				local a1 = Instance.new("Attachment")
				-- у шеи учитываем текущий изгиб, чтобы голова не выпрямилась
				a1.CFrame = (m == neckMotor and neckT) and (m.C1 * neckT:Inverse()) or m.C1
				a1.Parent = p1
				local bs = Instance.new("BallSocketConstraint")
				bs.Attachment0, bs.Attachment1 = a0, a1
				if m == neckMotor then
					bs.LimitsEnabled = false
				else
					bs.LimitsEnabled = true
					bs.UpperAngle = 70
					bs.TwistLimitsEnabled = true
					bs.TwistLowerAngle, bs.TwistUpperAngle = -40, 40
				end
				bs.Parent = p0
				local nc = Instance.new("NoCollisionConstraint")
				nc.Part0, nc.Part1 = p0, p1
				nc.Parent = p0
				m:Destroy()
			end)
		end
		local rootPart = c:FindFirstChild("HumanoidRootPart")
		for _, d in ipairs(c:GetChildren()) do
			if d:IsA("BasePart") and d ~= rootPart then d.CanCollide = true end -- части тела бьются о землю
		end
		local h = c:FindFirstChildWhichIsA("Humanoid", true)
		if h then pcall(function() h:ChangeState(Enum.HumanoidStateType.Physics) end) end
		for _, d in ipairs(c:GetDescendants()) do
			if d:IsA("BasePart") then d.Anchored = false end
		end
		if rootPart then
			pcall(function()
				rootPart.AssemblyLinearVelocity = (dir or Vector3.zero) * 6 + Vector3.new(0, 5, 0) -- небольшой толчок
				rootPart.AssemblyAngularVelocity = Vector3.new(math.random() * 4 - 2, 0, math.random() * 4 - 2)
			end)
		end
	end

	local function showBrokenNeck(t)
		local c = t.corpse
		if not c or t.corpseShown then return end
		t.corpseShown = true
		if brokenNeckCleanup then pcall(brokenNeckCleanup) end

		-- настоящего игрока больше НЕ прячем: видна и копия, и настоящий человек
		local vchar = t.vchar
		local hidden = {}

		local extras, conn = {}, nil
		c.Parent = Workspace

		-- сломанная шея
		local neck, T = brokenNeckPose(c)
		if neck then
			conn = RunService.Heartbeat:Connect(function()
				if neck.Parent then neck.Transform = T end
			end)
			neck.Transform = T
		end

		-- кровь из шеи: фонтан капель
		pcall(function()
			local torso = c:FindFirstChild("UpperTorso") or c:FindFirstChild("Torso")
			if not torso then return end
			local att = Instance.new("Attachment")
			att.Position = Vector3.new(0, torso.Size.Y / 2, 0)
			att.Parent = torso
			local em = Instance.new("ParticleEmitter")
			em.Texture = "rbxasset://textures/particles/smoke_main.dds"
			em.Color = ColorSequence.new(Color3.fromRGB(150, 0, 10))
			em.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.1), NumberSequenceKeypoint.new(1, 0.6) })
			em.Size = NumberSequence.new(0.45, 0.2)
			em.Lifetime = NumberRange.new(0.5, 0.9)
			em.Rate = 90
			em.Speed = NumberRange.new(5, 11)
			em.SpreadAngle = Vector2.new(25, 25)
			em.Acceleration = Vector3.new(0, -55, 0)
			em.EmissionDirection = Enum.NormalId.Top
			em.LightEmission = 0
			em.Parent = att
		end)

		-- круглая лужа крови под ногами, растёт
		pcall(function()
			local rootPart = c:FindFirstChild("HumanoidRootPart") or c.PrimaryPart
			if not rootPart then return end
			local rp = RaycastParams.new()
			rp.FilterType = Enum.RaycastFilterType.Exclude
			rp.FilterDescendantsInstances = { c, vchar, char }
			local hit = Workspace:Raycast(rootPart.Position, Vector3.new(0, -15, 0), rp)
			local gpos = hit and hit.Position or (rootPart.Position - Vector3.new(0, 3, 0))
			local pool = Instance.new("Part")
			pool.Name = "SandevistanBlood"
			pool.Shape = Enum.PartType.Cylinder
			pool.Anchored, pool.CanCollide, pool.CanTouch, pool.CanQuery = true, false, false, false
			pool.Material = Enum.Material.SmoothPlastic
			pool.Color = Color3.fromRGB(120, 0, 10)
			pool.Size = Vector3.new(0.08, 0.5, 0.5)
			pool.CFrame = CFrame.new(gpos + Vector3.new(0, 0.06, 0)) * CFrame.Angles(0, 0, math.rad(90))
			pool.Parent = Workspace
			table.insert(extras, pool)
			TweenService:Create(pool, TweenInfo.new(3.0, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
				{ Size = Vector3.new(0.08, 5.5, 5.5) }):Play()
		end)

		local done = false
		local function cleanup()
			if done then return end
			done = true
			if conn then conn:Disconnect() end
			for _, d in ipairs(hidden) do
				pcall(function() d.LocalTransparencyModifier = 0 end)
			end
			pcall(function() c:Destroy() end)
			for _, e in ipairs(extras) do pcall(function() e:Destroy() end) end
			if brokenNeckCleanup == cleanup then brokenNeckCleanup = nil end
		end
		brokenNeckCleanup = cleanup
		-- сначала доли секунды видна поза со сломанной шеей, потом тело падает рагдолом
		task.delay(0.08, function()
			if done then return end
			pcall(ragdollCorpse, c, neck, T, t.dir)
		end)
		task.delay(C.BrokenNeckTime, cleanup) -- ровно BrokenNeckTime сек, потом снова виден настоящий игрок
	end

	local function flingAttach(victim, victimChar)
		local now = os.clock()
		if flingCooldown[victim] and now - flingCooldown[victim] < C.FlingCooldown then return end
		local vroot = victimChar:FindFirstChild("HumanoidRootPart", true)
		if not vroot then return end
		local flat = vroot.Position - root.Position
		flat = Vector3.new(flat.X, 0, flat.Z)
		local dir = (flat.Magnitude > 0.1) and flat.Unit or Vector3.new(1, 0, 0)
		fl.target = {
			victim = victim, vchar = victimChar, vroot = vroot, dir = dir,
			startPos = vroot.Position, -- точка, где скрипт меня прикрепил к жертве
			myStart = root.Position,   -- моё место до прикрепления (сюда вернёмся)
			myRot = root.CFrame.Rotation,
			t0 = now,
			wasPlatform = hum and hum.PlatformStand or false,
		}
		if hum then pcall(function() hum.PlatformStand = true end) end
		-- пока зацеплен: моё тело не сталкивается с жертвой (иначе физика может вышвырнуть меня)
		pcall(function()
			fl.target.collide = {}
			for _, d in ipairs(char:GetDescendants()) do
				if d:IsA("BasePart") then
					fl.target.collide[d] = d.CanCollide
					d.CanCollide = false
				end
			end
		end)
		pcall(function()
			safeHold.cf = CFrame.new(fl.target.myStart) * fl.target.myRot -- сюда вернусь после флинга
			safeHold.untilT = 0 -- пока зацеплен, страж молчит
			local cam = Workspace.CurrentCamera
			if cam then
				camKeep.rot = cam.CFrame.Rotation -- угол камеры в момент зацепа
				camKeep.untilT = math.huge
			end
		end)
		pcall(function() fl.target.corpse = makeCorpse(victimChar) end) -- заготовка копии, покажем при удачном отбрасывании

		-- звук проигрывается один раз при успешном зацеплении цели
		pcall(function()
			local sd = Instance.new("Sound")
			sd.Name = "SandevistanFlingAttach"
			sd.SoundId = "rbxassetid://" .. tostring(C.FlingAttachSound)
			sd.Volume = C.FlingAttachVolume
			sd.Looped = false
			sd.Parent = SoundService
			sd:Play()
			Debris:AddItem(sd, 15)
		end)

		-- серверный флинг (если в игре есть серверный скрипт, см. Sandevistan_FlingServer.txt)
		guard("flingRemote", function()
			local rs = game:GetService("ReplicatedStorage")
			local re = rs:FindFirstChild(C.FlingRemoteName)
			if re and re:IsA("RemoteEvent") then
				re:FireServer(victim, dir)
			end
		end)
	end

	local overlap = OverlapParams.new()
	overlap.FilterType = Enum.RaycastFilterType.Include

	local function flingStep()
		local now = os.clock()
		if fl.done then
			if stopActive then pcall(stopActive) end
			return
		end
		local r = fl.ret
		if r then
			local a = math.clamp((now - r.t0) / C.FlingReturnTime, 0, 1)
			if a >= 1 then
				flingReturnDone()
				return
			end
			local e = a * a * (3 - 2 * a) -- плавное начало и конец
			root.CFrame = CFrame.new(r.from:Lerp(r.to, e)) * r.rot
			root.AssemblyAngularVelocity = Vector3.zero
			root.AssemblyLinearVelocity = Vector3.zero
			return
		end
		local t = fl.target
		if t then
			-- удачное отбрасывание: жертва улетела от точки зацепа -> копия со сломанной шеей на месте зацепа
			if not t.corpseShown and t.vroot.Parent and (t.vroot.Position - t.startPos).Magnitude >= C.BrokenNeckMinDist then
				pcall(showBrokenNeck, t)
			end
			-- условия остановки: жертва ушла на 25+ studs от точки прикрепления или прошло 4 сек
			if not t.vchar.Parent or not t.vroot.Parent
				or (t.vroot.Position - t.startPos).Magnitude >= C.FlingMaxMove
				or t.vroot.Position.Y < t.startPos.Y - 60 -- жертва проваливается под карту
				or now - t.t0 >= C.FlingMaxTime then
				flingRelease()
				return
			end
			-- анимации удара больше нет: при зацепе руки переходят в позу удушья (см. startRageArms)
			-- держимся на жертве и вращаемся
			-- следуем за жертвой только пока она рядом с точкой зацепа; улетела/проваливается — остаёмся на месте
			local vp = t.vroot.Position
			local follow = ((vp - t.startPos).Magnitude <= 12 and vp.Y > t.startPos.Y - 30) and vp or t.startPos
			root.CFrame = CFrame.new(follow)
			for part in pairs(t.collide or {}) do
				if part.Parent and part.CanCollide then part.CanCollide = false end
			end
			root.AssemblyAngularVelocity = Vector3.new(0, C.FlingSpin, 0)
			root.AssemblyLinearVelocity = Vector3.zero
			local vr = t.vroot
			pcall(function() vr.AssemblyLinearVelocity = t.dir * C.FlingForce + Vector3.new(0, C.FlingUp, 0) end)
			return
		end

		-- ищем игрока рядом (касание или в пределах FlingAttachDist studs)
		local chars = {}
		for _, p in ipairs(Players:GetPlayers()) do
			if p ~= player and p.Character then table.insert(chars, p.Character) end
		end
		if #chars == 0 then return end
		overlap.FilterDescendantsInstances = chars
		local pad = C.FlingAttachDist * 2
		local parts = Workspace:GetPartBoundsInBox(char:GetPivot(), ext + Vector3.new(pad, pad, pad), overlap)
		for _, part in ipairs(parts) do
			local m = part:FindFirstAncestorWhichIsA("Model")
			local victim = m and Players:GetPlayerFromCharacter(m)
			if victim and victim ~= player then
				flingAttach(victim, m)
				return
			end
		end
	end

	if mode == 3 then
		table.insert(flingConns, RunService.Heartbeat:Connect(function()
			if ended then return end
			guard("flingStep", flingStep)
		end))
	end

	-- ускорение анимаций персонажа (ходьба, прыжок, приземление)
	local animBase = setmetatable({}, { __mode = "k" })
	local function setAnimBoost(boost)
		local animator = hum and hum:FindFirstChildWhichIsA("Animator", true)
		if not animator then return end
		local ok, tracks = pcall(function() return animator:GetPlayingAnimationTracks() end)
		if not ok then return end
		for _, tr in ipairs(tracks) do
			local rec = animBase[tr]
			if not rec then
				rec = { base = tr.Speed, set = tr.Speed }
				animBase[tr] = rec
			elseif math.abs(tr.Speed - rec.set) > 1e-3 then
				rec.base = tr.Speed -- родной скрипт анимации сменил скорость
			end
			local want = rec.base * boost
			if math.abs(tr.Speed - want) > 1e-3 then
				pcall(function() tr:AdjustSpeed(want) end)
			end
			rec.set = want
		end
	end

	-- Резкая, рваная тряска суставов режима 3: работает во время режима и ещё 3 секунды после.
	local rageShakeStopAt = math.huge
	local rageShakeConn
	local function startRageLimbShake()
		if mode ~= 3 or rageShakeConn then return end
		local amplitudes = {
			Root = 24, RootJoint = 24, Waist = 32,
			Neck = 80, -- голова трясётся заметнее остальных частей
			["Right Hip"] = 48, ["Left Hip"] = 48,
			RightHip = 48, LeftHip = 48,
			RightKnee = 42, LeftKnee = 42,
			RightAnkle = 32, LeftAnkle = 32,
		}
		local joints = {}
		for _, obj in ipairs(char:GetDescendants()) do
			if obj:IsA("Motor6D") and amplitudes[obj.Name] then
				table.insert(joints, {
					joint = obj, amplitude = amplitudes[obj.Name],
					offset = CFrame.new(), fromOffset = CFrame.new(),
					targetOffset = CFrame.new(), blendStart = 0,
					blendDuration = 0.24, applied = CFrame.new()
				})
			end
		end
		if #joints == 0 then return end

		local nextSnap = 0
		local function randomizePose(now)
			for _, data in ipairs(joints) do
				local a = math.rad(data.amplitude)
				local boost = (ended and data.joint.Name == "Neck") and 1.5 or 1 -- после режима голова трясётся сильнее
				local function pick(scale) return (math.random() * 2 - 1) * a * scale * boost end
				data.fromOffset = data.offset
				data.targetOffset = CFrame.Angles(pick(1), pick(0.8), pick(1))
				data.blendStart = now
				data.blendDuration = 0.015 + math.random() * 0.015 -- мгновенный рывок (1–2 кадра)
			end
		end

		rageShakeConn = RunService.PreSimulation:Connect(function()
			local now = os.clock()
			if not char.Parent or not root.Parent or (hum and hum.Health <= 0) or now >= rageShakeStopAt then
				if rageShakeConn then rageShakeConn:Disconnect(); rageShakeConn = nil end
				for _, data in ipairs(joints) do
					if data.joint.Parent then
						data.joint.Transform = data.joint.Transform * data.applied:Inverse()
					end
				end
				return
			end
			if now >= nextSnap then
				randomizePose(now)
				nextSnap = now + (0.045 + math.random() * 0.025)
			end
			for _, data in ipairs(joints) do
				if data.joint.Parent then
					local alpha = math.clamp((now - data.blendStart) / data.blendDuration, 0, 1)
					alpha = alpha * alpha * (3 - 2 * alpha)
					data.offset = data.fromOffset:Lerp(data.targetOffset, alpha)
					data.joint.Transform = data.joint.Transform * data.applied:Inverse() * data.offset
					data.applied = data.offset
				end
			end
		end)
	end

	-- Руки вперёд: на время режима бешенства обе руки вытянуты горизонтально вперёд,
	-- когда режим заканчивается — плавно опускаются. Работает для R6 и R15.
	local armsConn
	local function startRageArms()
		if mode ~= 3 or armsConn then return end
		local shoulders, straight = {}, {}
		local shoulderNames = { ["Right Shoulder"] = true, ["Left Shoulder"] = true, RightShoulder = true, LeftShoulder = true }
		local straightNames = { RightElbow = true, LeftElbow = true, RightWrist = true, LeftWrist = true }
		for _, obj in ipairs(char:GetDescendants()) do
			if obj:IsA("Motor6D") then
				if shoulderNames[obj.Name] then
					table.insert(shoulders, obj)
				elseif straightNames[obj.Name] then
					table.insert(straight, obj)
				end
			end
		end
		if #shoulders == 0 then return end

		-- данные тряски рук: плечи, локти, кисти
		local armData = {}
		local function addArm(j, amp, isShoulder)
			table.insert(armData, { joint = j, amp = math.rad(amp), isShoulder = isShoulder,
				from = Vector3.zero, to = Vector3.zero, cur = Vector3.zero, start = 0, dur = 0.1 })
		end
		for _, j in ipairs(shoulders) do addArm(j, 40, true) end
		for _, j in ipairs(straight) do
			addArm(j, string.find(j.Name, "Wrist") and 42 or 45, false)
		end
		local nextArmSnap = 0

		local RAISE_TIME, LOWER_TIME = 0.25, 0.3
		local t0 = os.clock()
		local lowerAt, lowerFrom

		-- a = 0: рука опущена, a = 1: рука строго горизонтально вперёд (вращение вокруг оси «вправо» торса)
		-- c = 0..1: степень удушья. Руки чуть выше горизонтали и сведены к центру (хватка за шею),
		-- с быстрым сжимающим пульсом.
		local function shoulderTransform(j, a, c, now)
			local c0, c1 = j.C0, j.C1
			local hang = c0 * c1:Inverse()            -- положение руки при Transform = identity (опущена)
			local pivot = c0.Position                  -- точка плеча в системе Part0
			local v = hang.Position - pivot
			local th = a * (math.pi / 2 + c * math.rad(12)) -- вперёд, при удушье чуть вверх (на уровень шеи)
			local side = (pivot.X >= 0) and 1 or -1
			local yaw = side * c * (math.rad(30) + math.rad(10) * math.sin(now * 28)) -- сведение рук + сжатие
			local rot = CFrame.Angles(0, yaw, 0) * CFrame.Angles(th, 0, 0)
			local center = pivot + rot * v
			local rel = CFrame.new(center) * rot * hang.Rotation
			return c0:Inverse() * rel * c1
		end
		local chokeC, lastT = 0, os.clock()

		armsConn = RunService.PreSimulation:Connect(function()
			local now = os.clock()
			if not char.Parent or (hum and hum.Health <= 0) then
				armsConn:Disconnect(); armsConn = nil
				return
			end
			local dtc = math.clamp(now - lastT, 0, 0.1)
			lastT = now
			local want = (fl.target and not ended) and 1 or 0
			chokeC = chokeC + (want - chokeC) * math.min(1, dtc * 18)
			local a
			if not lowerAt then
				a = ease((now - t0) / RAISE_TIME)
				if ended then lowerAt, lowerFrom = now, a end
			end
			if lowerAt then
				local k = math.clamp((now - lowerAt) / LOWER_TIME, 0, 1)
				if k >= 1 then
					armsConn:Disconnect(); armsConn = nil -- дальше руками снова рулит анимация
					return
				end
				a = lowerFrom * (1 - ease(k))
			end
			if now >= nextArmSnap then
				for _, d in ipairs(armData) do
					d.from = d.cur
					d.to = Vector3.new(
						(math.random() * 2 - 1) * d.amp,
						(math.random() * 2 - 1) * d.amp * 0.8,
						(math.random() * 2 - 1) * d.amp)
					d.start = now
					d.dur = 0.015 + math.random() * 0.015
				end
				nextArmSnap = now + (0.045 + math.random() * 0.025)
			end
			for _, d in ipairs(armData) do
				local j = d.joint
				if j.Parent then
					local k = ease((now - d.start) / d.dur)
					d.cur = d.from:Lerp(d.to, k)
					local s = d.cur * a * (1 - 0.6 * chokeC) -- тряска плавно появляется и затухает вместе с подъёмом рук
					pcall(function()
						local base = d.isShoulder and shoulderTransform(j, a, chokeC, now) or CFrame.new()
						j.Transform = base * CFrame.Angles(s.X, s.Y, s.Z)
					end)
				end
			end
		end)
	end

	-- Пока я зацеплен за игрока, моё тело скрыто (только на моём экране): не видно, что я «застрял» внутри жертвы.
	-- Меняется только LocalTransparencyModifier: коллизии, позиция и флинг остаются как были.
	local hideApplied = false
	local hideBind = "SandevistanSelfHide"
	local function setSelfHidden(on)
		for _, d in ipairs(char:GetDescendants()) do
			if d:IsA("BasePart") then
				pcall(function() d.LocalTransparencyModifier = on and 1 or 0 end)
			end
		end
		hideApplied = on
	end
	if mode == 3 and C.HideOnHook then
		pcall(function() RunService:UnbindFromRenderStep(hideBind) end)
		-- после камеры (её скрипт сам меняет прозрачность моего персонажа), поэтому приоритет выше камеры
		RunService:BindToRenderStep(hideBind, Enum.RenderPriority.Camera.Value + 3, function()
			if ended then return end
			if fl.target ~= nil then
				setSelfHidden(true)
			elseif hideApplied then
				setSelfHidden(false)
			end
		end)
	end

	local function finish()
		if ended then return end
		ended = true
		if camKeep.untilT == math.huge then camKeep.untilT = os.clock() + C.CamKeepTail end
		pcall(stopFlingScreenFx)
		stopActive = nil
		for _, n in ipairs(binds) do
			pcall(function() RunService:UnbindFromRenderStep(n) end)
		end
		if stepConn then stepConn:Disconnect() end
		if hbConn then hbConn:Disconnect() end
		if diedConn then diedConn:Disconnect() end
		pcall(removeShake)
		for _, c in ipairs(flingConns) do
			pcall(function() c:Disconnect() end)
		end
		if punchConn then punchConn:Disconnect() end
		pcall(punchCleanup)
		pcall(orbitUnlock)
		pcall(function()
			local back = fl.target and fl.target.myStart
			if fl.target then flingRelease() end
			if fl.ret then
				fl.ret.to = back or fl.ret.to
				flingReturnDone()
			end
		end)
		if snd then
			pcall(function() snd:Stop() end)
			pcall(function() snd:Destroy() end)
		end
		if mode == 2 then
			pcall(function()
				for _, d in ipairs(char:GetDescendants()) do
					if d:IsA("BasePart") then d.LocalTransparencyModifier = 0 end
				end
			end)
		end
		pcall(setAnimBoost, 1)
		pcall(function() RunService:UnbindFromRenderStep(hideBind) end)
		if hideApplied then pcall(setSelfHidden, false) end -- снова вижу своего персонажа
		pcall(returnFov)
		pcall(function() cc:Destroy() end)
		pcall(function() blur:Destroy() end)
		pcall(function() bloom:Destroy() end)
		if aura then pcall(aura.destroy) end
		pcall(function()
			if GL then
				hideGlitchItems(GL)
				GL.root.Visible = false
			end
		end)
		pcall(function()
			shockwave(root.Position, groundPos(root, params, toFeet), RED, 24)
			screenFlash(MAGENTA, 0.4, 0.45)
		end)
		active = false
		cooldownUntil = os.clock() + C.Cooldown
		setActive(false)

		if mode == 3 then
			rageShakeStopAt = os.clock() + 3
		end
	end
	if mode == 3 then startRageLimbShake() end
	if mode == 3 then startRageArms() end
	stopActive = finish
	if hum then diedConn = hum.Died:Connect(finish) end

	-- ===== шаг 1 (до камеры): движение и ускорение =====
	local function stepMove(rawDt)
		local now = os.clock()
		local el = now - startTime
		if not alive or el >= C.Duration or not char.Parent or not root.Parent or getChar() ~= char then
			finish()
			return
		end

		local dt = math.clamp(rawDt, 1e-3, 0.1)
		if mode == 4 and not orbit.done then
			lastPos = root.Position - applied
			lastSpeed = 0
			if hum and hum.WalkSpeed ~= 0 then pcall(function() hum.WalkSpeed = 0 end) end
			local v = root.AssemblyLinearVelocity
			root.AssemblyLinearVelocity = Vector3.new(0, v.Y, 0)
			return
		end
		if mode == 3 and (fl.target or fl.ret) then
			lastPos = root.Position - applied
			lastSpeed = 0
			return
		end

		-- natural = на сколько персонаж сам сдвинулся с прошлого кадра (без тряски)
		local natural = (root.Position - applied) - lastPos
		local mult = ((mode == 1 and C.Speed1) or (mode == 2 and C.Speed2) or C.Speed) - 1
		local onGround = grounded()
		local seated = hum and hum.Sit
		if hum then
			local moving = hum.MoveDirection.Magnitude > 0.05
			setAnimBoost((not seated and (moving or not onGround)) and C.AnimSpeed or 1)
		end
		local move = Vector3.zero
		local h = Vector3.zero

		-- горизонталь: усиливаем только движение ВПЕРЁД по стику; отпустил стик = прибавка исчезла
		if not seated then
			if hum then
				local dir = hum.MoveDirection
				local flat = Vector3.new(dir.X, 0, dir.Z)
				if flat.Magnitude > 0.05 then
					lastInput = now
					local d = flat.Unit
					local along = natural:Dot(d)
					if along > 0 and along / dt < C.TeleportSpeed then h = d * along * mult end
				elseif onGround and now - lastInput < C.StopDamp then
					local v = root.AssemblyLinearVelocity
					root.AssemblyLinearVelocity = Vector3.new(0, v.Y, 0)
				end
			else
				local flat = Vector3.new(natural.X, 0, natural.Z)
				if flat.Magnitude / dt < C.TeleportSpeed then h = flat * mult end
			end
		end
		if h.Magnitude > 0 then move += clampMove(root, h, ext, params) end

		-- прыжок: усиливается РЕАЛЬНЫЙ подъём в воздухе
		if not seated and not onGround and natural.Y > 0.001 and natural.Y / dt < C.TeleportSpeed then
			move += clampMove(root, Vector3.new(0, natural.Y * ((mode == 2 and C.Jump2 or C.Jump) - 1), 0), ext, params)
		end

		-- падение: ускоряем реальное падение, чтобы быстро приземляться
		if not seated and not onGround and natural.Y < -0.001 and -natural.Y / dt < C.TeleportSpeed then
			move += clampMove(root, Vector3.new(0, natural.Y * (C.Fall - 1), 0), ext, params)
		end

		if move.Magnitude > 0 then char:PivotTo(char:GetPivot() + move) end
		lastPos = root.Position - applied
		lastSpeed = (natural + move).Magnitude / dt
	end

	-- ===== шаг 2 (после камеры): тряска на экране, призраки, эффекты =====
	local function stepFx(rawDt)
		local now = os.clock()
		local el = now - startTime
		local k = math.clamp(math.min(el / 0.15, (C.Duration - el) / 0.35), 0, 1)
		local pulse = (math.sin(el * 14) + 1) / 2
		local slow = rawDt > 0.03 -- кадры тяжёлые: облегчаем эффекты

		-- 1) тело смещается ПОСЛЕ того, как камера отработала => камера остаётся плавной
		guard("shake", function() addShake(computeOffset(now)) end)

		-- 1.5) режим 2: проявление тела из пустоты (только локально)
		if mode == 2 then
			guard("appear", function()
				local a = 1 - math.clamp((now - appear.t0) / C.AppearTime, 0, 1)
				if a > 0 or appear.lastA > 0 then
					if not appear.list then
						appear.list = {}
						for _, d in ipairs(char:GetDescendants()) do
							if d:IsA("BasePart") then table.insert(appear.list, d) end
						end
					end
					for _, part in ipairs(appear.list) do
						if part.Parent then pcall(function() part.LocalTransparencyModifier = a end) end
					end
				end
				appear.lastA = a
			end)
		end

		-- 2) послеобразы: при движении или в моменты сильного смещения тела
		guard("ghost", function()
			local shaking = mode ~= 2 and math.abs(wave.cur) > 0.6
			local every = C.GhostEvery * (slow and 2 or 1)
			if (lastSpeed >= C.MinSpeed or shaking) and now - lastGhost >= every then
				lastGhost = now
				ghostTick += 1
				local color
				if shaking then
					color = (wave.cur > 0) and RED or CYAN
				else
					flip = not flip
					color = flip and CYAN or RED
				end
				local shell = (ghostTick % C.ShellEvery == 0) and not slow
				snapshot(char, root, ext, color, shell, ghostCache, now)
			end
		end)

		-- 3) FOV: плавный рост + мягкий "удар" в начале
		guard("fov", function()
			local c2 = Workspace.CurrentCamera
			if c2 and baseFov then
				local t = math.clamp(el / C.FovRamp, 0, 1)
				local x = el / 0.12
				local punch = C.FovPunch * x * math.exp(1 - x)
				c2.FieldOfView = baseFov + C.FovBoost * t * t * (3 - 2 * t) + punch
			end
		end)

		-- 4) глитчи на экране
		guard("glitch", glitchStep, now, el, k)

		-- 5) цветокоррекция, размытие, свечение: холодная "замедленная" картинка + сбои
		guard("color", function()
			local burst = GL and GL.burst or false
			local pick = GL and GL.pick or 1
			local prog = math.clamp(el / C.Duration, 0, 1)

			local sat, con = -0.18 * k, 0.22 * k
			local bri = 0.22 * math.max(0, 1 - el / 0.35) -- яркая вспышка на старте
			local tint = WHITE:Lerp(TINT_COLD, 0.4 * k)
			local blurSize = 2.5 * k
			local bloomI, bloomS = 0.7 * k, 24

			if burst and k > 0.1 then
				if pick == 1 then
					tint = Color3.fromRGB(255, 70, 190)
					sat, con = 0.9 * k, 0.45 * k
				elseif pick == 2 then
					tint = Color3.fromRGB(60, 255, 255)
					sat, con = 0.7 * k, 0.4 * k
				elseif pick == 3 then
					tint = WHITE
					sat, con = -1, 0.7 * k
				else
					tint = WHITE
					bri = bri + 0.18 * k
				end
				blurSize = blurSize + (6 + 10 * math.random()) * k * (0.4 + 0.6 * prog)
				bloomI = bloomI + 1.0 * k
				bloomS = 40
			end

			cc.TintColor = tint
			cc.Saturation = sat
			cc.Contrast = con
			cc.Brightness = bri
			blur.Size = blurSize
			bloom.Intensity = bloomI
			bloom.Size = bloomS
		end)

		-- 6) аура на персонаже
		guard("aura", function()
			if aura then
				aura.update(k, pulse, math.clamp(lastSpeed / (16 * ((mode == 1 and C.Speed1) or (mode == 2 and C.Speed2) or C.Speed)), 0, 1), wave.cur)
			end
		end)
	end

	-- хуки вокруг физики: перед симуляцией тряску убираем, после — возвращаем (уходит в сеть)
	stepConn = RunService.Stepped:Connect(function()
		if not ended then pcall(removeShake) end
	end)
	hbConn = RunService.Heartbeat:Connect(function()
		if ended then return end
		guard("shake-hb", function() addShake(computeOffset(os.clock())) end)
	end)

	local base = "SandevistanRender" .. tostring(os.clock())
	binds = { base .. "A", base .. "B", base .. "C" }

	active = true
	activeMode = mode
	setActive(true)

	-- старт эффектов
	pcall(function() aura = buildAura(char, root) end)
	pcall(function()
		if GL then
			hideGlitchItems(GL)
			GL.nextBurst = os.clock() + 0.18
			GL.burstEnd, GL.speckAt, GL.textAt, GL.reshuffle = 0, 0, 0, 0
			GL.pick = 1
			GL.root.Visible = true
		end
	end)
	pcall(function()
		shockwave(root.Position, groundPos(root, params, toFeet), CYAN, 34)
		screenFlash(CYAN, 0.5, 0.4)
	end)

	local okBind, bindErr = pcall(function()
		-- в самом начале кадра: убрать тряску (камера и движение видят настоящее положение)
		RunService:BindToRenderStep(binds[1], Enum.RenderPriority.First.Value, function()
			if not ended then pcall(removeShake) end
		end)
		-- перед камерой: ускорение движения, чтобы камера не отставала
		RunService:BindToRenderStep(binds[2], Enum.RenderPriority.Camera.Value - 1, function(dt)
			if ended then return end
			if not guard("move", stepMove, dt) then finish() end
		end)
		-- после камеры: тряска тела на экране, призраки, эффекты
		RunService:BindToRenderStep(binds[3], Enum.RenderPriority.Last.Value, function(dt)
			if ended then return end
			guard("fx", stepFx, dt)
		end)
	end)
	if not okBind then
		finish()
		error(bindErr)
	end
end

-- ===== невидимость (оранжевая кнопка) =====
-- Тело смещается на C.InvisDepth studs вниз тем же способом, что и тряска (после камеры и физики):
-- камера и управление остаются на настоящем месте, а другие видят тело под землёй.
local windFolder
local function getWindFolder()
	if not windFolder or not windFolder.Parent then
		windFolder = Instance.new("Folder")
		windFolder.Name = "SandevistanWind"
		windFolder.Parent = Workspace
	end
	return windFolder
end

-- еле заметные белые линии ветра в мире (на месте персонажа)
local function windWorld(center, n)
	local fold = getWindFolder()
	for _ = 1, n do
		local a = math.random() * math.pi * 2
		local r = 1 + math.random() * 2.5
		local p = center + Vector3.new(math.cos(a) * r, -2 + math.random() * 6, math.sin(a) * r)
		local tang = Vector3.new(-math.sin(a), 0.25 + math.random() * 0.4, math.cos(a)).Unit
		local len = 2 + math.random() * 2.5
		local part = Instance.new("Part")
		part.Anchored = true
		part.CanCollide = false
		part.CanQuery = false
		part.CanTouch = false
		part.CastShadow = false
		part.Material = Enum.Material.Neon
		part.Color = WHITE
		part.Transparency = 1
		part.Size = Vector3.new(0.05, 0.05, len)
		part.CFrame = CFrame.lookAt(p, p + tang)
		part.Parent = fold
		TweenService:Create(part, TweenInfo.new(0.1), { Transparency = 0.75 }):Play()
		task.delay(0.1, function()
			if not part.Parent then return end
			TweenService:Create(part, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
				CFrame = part.CFrame + tang * 4,
				Transparency = 1,
				Size = Vector3.new(0.02, 0.02, len * 0.3),
			}):Play()
		end)
		Debris:AddItem(part, 0.7)
	end
end

-- еле заметные белые линии ветра на экране: быстро появляются, пролетают и пропадают
local function windScreen(n)
	if not gui or not gui.Parent then return end
	local dirx = (math.random() < 0.5) and -1 or 1
	for _ = 1, n or 16 do
		task.delay(math.random() * 0.18, function()
			if not gui or not gui.Parent then return end
			local w = math.random(90, 300)
			local sx, sy = math.random(), 0.04 + math.random() * 0.92
			local ln = Instance.new("Frame")
			ln.Name = "Wind"
			ln.BorderSizePixel = 0
			ln.BackgroundColor3 = WHITE
			ln.BackgroundTransparency = 1
			ln.AnchorPoint = Vector2.new(0.5, 0.5)
			ln.Size = UDim2.fromOffset(w, math.random(2, 3))
			ln.Position = UDim2.new(sx, 0, sy, 0)
			ln.Rotation = math.random(-10, 10)
			ln.Active = false
			ln.ZIndex = 3
			ln.Parent = gui
			TweenService:Create(ln, TweenInfo.new(0.08), { BackgroundTransparency = 0.35 }):Play()
			task.delay(0.08, function()
				if not ln.Parent then return end
				TweenService:Create(ln, TweenInfo.new(0.45, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
					Position = UDim2.new(sx, dirx * math.random(120, 320), sy, 0),
					Size = UDim2.fromOffset(w * 0.3, 2),
					BackgroundTransparency = 1,
				}):Play()
			end)
			Debris:AddItem(ln, 0.8)
		end)
	end
end

local invisHum
local function invisRemove()
	if invis.applied.Magnitude > 0 and invis.char then
		local off = invis.applied
		invis.applied = Vector3.zero
		pcall(function() invis.char:PivotTo(invis.char:GetPivot() - off) end)
	end
end

local function invisAdd()
	invisRemove()
	local ch = invis.char
	if not ch or not ch.Parent then return end
	if invisHum and invisHum.Sit then return end -- в транспорте не смещаем, чтобы не утащить его
	local off = Vector3.new(0, -C.InvisDepth, 0)
	local ok = pcall(function() ch:PivotTo(ch:GetPivot() + off) end)
	if ok then invis.applied = off end
end

stopInvis = function(silent)
	if not invis.on then return end
	invis.on = false
	for _, n in ipairs(invis.binds) do
		pcall(function() RunService:UnbindFromRenderStep(n) end)
	end
	for _, c in ipairs(invis.conns) do
		pcall(function() c:Disconnect() end)
	end
	invis.binds, invis.conns = {}, {}
	invisRemove() -- тело появляется там, где мы сейчас стоим
	pcall(function()
		if invisHum and invis.baseWS and invis.setWS and math.abs(invisHum.WalkSpeed - invis.setWS) < 1e-3 then
			invisHum.WalkSpeed = invis.baseWS
		end
	end)
	invis.baseWS, invis.setWS = nil, nil
	if invis.plat then pcall(function() invis.plat:Destroy() end) end
	invis.plat = nil
	local ch = invis.char
	invis.char = nil
	updateInvisBtn()
	if not silent then
		pcall(windScreen, 7)
		pcall(function()
			local r = ch and ch:FindFirstChild("HumanoidRootPart", true)
			if r then windWorld(r.Position, 14) end
		end)
	end
end

-- в начале кадра: убрать смещение и не давать скользить по полу после прыжка/остановки
-- Невидимый ЛОКАЛЬНЫЙ пол под смещённым телом (виден только тебе, на карту и других не влияет).
-- Если humanoid проверяет пол в момент, когда тело сдвинуто вниз, он находит этот пол
-- и не считает, что персонаж падает (из-за этого он скользил).
local function invisPlatform()
	local ch = invis.char
	if not ch or not ch.Parent then return end
	local root = ch:FindFirstChild("HumanoidRootPart", true)
	if not root then return end
	local real = root.Position - invis.applied
	local hit = Workspace:Raycast(real, Vector3.new(0, -300, 0), invis.rp)
	if not hit then return end
	local plat = invis.plat
	if not plat or not plat.Parent then
		plat = Instance.new("Part")
		plat.Name = "SandevistanInvisFloor"
		plat.Anchored = true
		plat.CanCollide = true
		plat.CanQuery = true
		plat.CanTouch = false
		plat.CastShadow = false
		plat.Transparency = 1
		plat.Size = Vector3.new(10, 1, 10)
		plat.Parent = getWindFolder()
		invis.plat = plat
		invis.rp.FilterDescendantsInstances = { ch, plat }
	end
	local top = hit.Position.Y - C.InvisDepth
	plat.CFrame = CFrame.new(real.X, top - plat.Size.Y / 2, real.Z)
end

local function invisLast()
	invisAdd()
	invisPlatform()
end

-- в начале кадра: убрать смещение, вернуть «бег», если humanoid ошибочно считает, что мы падаем,
-- и не давать скользить по полу после прыжка/остановки
local function invisFirst()
	invisRemove()
	local hum, ch = invisHum, invis.char
	if not hum or not ch or not ch.Parent or hum.Sit then return end
	local root = ch:FindFirstChild("HumanoidRootPart", true)
	if not root then return end

	local hit
	pcall(function() hit = Workspace:Raycast(root.Position, Vector3.new(0, -6, 0), invis.rp) end)
	local nearFloor = hit ~= nil and hit.Distance <= 4.2
	local v = root.AssemblyLinearVelocity

	if nearFloor and math.abs(v.Y) < 4 and not hum.Jump then
		pcall(function()
			if hum:GetState() == Enum.HumanoidStateType.Freefall then
				hum:ChangeState(Enum.HumanoidStateType.Running)
			end
		end)
	end

	if (nearFloor or hum.FloorMaterial ~= Enum.Material.Air) and hum.MoveDirection.Magnitude < 0.05 then
		-- скорость пола (движущаяся платформа), чтобы не отрывать от неё
		local fv = Vector3.zero
		if hit and hit.Instance then
			pcall(function() fv = hit.Instance.AssemblyLinearVelocity end)
		end
		local flat = Vector3.new(v.X - fv.X, 0, v.Z - fv.Z)
		if flat.Magnitude > 0.3 then
			root.AssemblyLinearVelocity = Vector3.new(fv.X, v.Y, fv.Z)
		end
	end
end

-- ускорение ходьбы в невидимости (учитываем, что игра/другие части скрипта могут менять WalkSpeed)
local function invisSpeed()
	local hum = invisHum
	if not hum then return end
	local ws = hum.WalkSpeed
	if ws == invis.setWS then return end
	if ws == 0 then
		invis.wasZero, invis.setWS = true, 0 -- кто-то заблокировал движение
	elseif invis.wasZero then
		invis.wasZero = false
		if invis.baseWS and math.abs(ws - invis.baseWS) < 1e-3 then
			invis.setWS = ws * C.InvisSpeed
			hum.WalkSpeed = invis.setWS
		else
			invis.setWS = ws -- вернули значение, которое уже было с бонусом
		end
	else
		invis.baseWS = ws
		invis.setWS = ws * C.InvisSpeed
		hum.WalkSpeed = invis.setWS
	end
end

local lastInvisTap = 0
toggleInvis = function()
	if not alive then return end
	local now = os.clock()
	if now - lastInvisTap < 0.2 then return end -- защита от двойного срабатывания
	lastInvisTap = now
	if invis.on then
		stopInvis(false)
		return
	end
	local char = getChar()
	local hum = char and char:FindFirstChildWhichIsA("Humanoid", true)
	local root = char and getRoot(char, hum)
	if not char or not root or (hum and hum.Health <= 0) then
		notify("invisible: character not found")
		return
	end
	invis.on, invis.char, invisHum = true, char, hum
	invis.baseWS, invis.setWS, invis.wasZero = nil, nil, false
	if invis.plat then pcall(function() invis.plat:Destroy() end) end
	invis.plat = nil
	invis.rp = RaycastParams.new()
	invis.rp.FilterType = Enum.RaycastFilterType.Exclude
	invis.rp.FilterDescendantsInstances = { char }
	invis.rp.IgnoreWater = true
	local base = "SandevistanInvis" .. tostring(os.clock())
	invis.binds = { base .. "A", base .. "B" }
	local ok = pcall(function()
		-- в начале кадра убираем смещение (камера и движение видят настоящее положение)
		RunService:BindToRenderStep(invis.binds[1], Enum.RenderPriority.First.Value, invisFirst)
		-- после камеры возвращаем (тело под землёй и на экране, и в сети)
		RunService:BindToRenderStep(invis.binds[2], Enum.RenderPriority.Last.Value, invisLast)
	end)
	if not ok then
		stopInvis(true)
		notify("invisible: failed to start")
		return
	end
	table.insert(invis.conns, RunService.Stepped:Connect(invisRemove))
	table.insert(invis.conns, RunService.Heartbeat:Connect(function()
		if not invis.on then return end
		local ch = invis.char
		if not ch or not ch.Parent or getChar() ~= ch or (invisHum and invisHum.Health <= 0) then
			stopInvis(true) -- персонаж умер или переродился
			return
		end
		invisAdd()
		pcall(invisPlatform)
		pcall(invisSpeed)
		local t = os.clock()
		if t - invis.lastScreen > 0.28 then
			invis.lastScreen = t
			pcall(windScreen, 1) -- пара заметных линий ветра на экране, появляются и пропадают
		end
		if t - invis.lastWind > 0.12 then
			invis.lastWind = t
			local r = ch:FindFirstChild("HumanoidRootPart", true)
			if r then pcall(windWorld, r.Position - invis.applied, 2) end
		end
	end))
	updateInvisBtn()
	pcall(windScreen, 7)
	pcall(windWorld, root.Position, 14)
end

-- ===== подсветка игроков (клавиши T / O) =====
-- У каждого игрока (кроме тебя) белый неоновый контур, виден сквозь стены и любые объекты.
-- Примечание: Roblox рисует не больше 31 Highlight одновременно на клиенте.
do
	local esp = { gui = nil, folder = nil, hl = {}, conns = {}, pulse = nil, lastTap = 0 }

	local function attach(plr)
		if plr == player or not esp.folder then return end
		local h = esp.hl[plr]
		if not h then
			h = Instance.new("Highlight")
			h.Name = "SandevistanESP"
			h.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop -- сквозь стены и объекты
			h.FillColor = WHITE
			h.OutlineColor = WHITE
			h.FillTransparency = 0.85
			h.OutlineTransparency = 0
			h.Parent = esp.folder
			esp.hl[plr] = h
			table.insert(esp.conns, plr.CharacterAdded:Connect(function(ch)
				if esp.hl[plr] then esp.hl[plr].Adornee = ch end
			end))
			table.insert(esp.conns, plr.CharacterRemoving:Connect(function()
				if esp.hl[plr] then esp.hl[plr].Adornee = nil end
			end))
		end
		h.Adornee = plr.Character
	end

	stopEsp = function(quiet)
		local was = espOn
		espOn = false
		for _, c in ipairs(esp.conns) do pcall(function() c:Disconnect() end) end
		esp.conns = {}
		if esp.pulse then pcall(function() esp.pulse:Disconnect() end) end
		esp.pulse = nil
		if esp.gui then pcall(function() esp.gui:Destroy() end) end
		esp.gui, esp.folder, esp.hl = nil, nil, {}
		updateEspBtn()
		if was and not quiet then notify("ESP off") end
	end

	local function startEsp()
		local g = Instance.new("ScreenGui")
		g.Name = "SandevistanESP"
		g.ResetOnSpawn = false
		g.DisplayOrder = 5
		local mounted = false
		for _, p in ipairs(candidates(true)) do
			local ok = pcall(function() g.Parent = p end)
			if ok and g.Parent then mounted = true break end
		end
		if not mounted then
			g:Destroy()
			notify("ESP: failed to create interface")
			return
		end
		esp.gui = g
		esp.folder = Instance.new("Folder")
		esp.folder.Name = "Outlines"
		esp.folder.Parent = g
		espOn = true

		for _, plr in ipairs(Players:GetPlayers()) do attach(plr) end
		table.insert(esp.conns, Players.PlayerAdded:Connect(attach))
		table.insert(esp.conns, Players.PlayerRemoving:Connect(function(plr)
			local h = esp.hl[plr]
			if h then pcall(function() h:Destroy() end) end
			esp.hl[plr] = nil
		end))
		-- лёгкая пульсация заливки: «неоновое» свечение
		esp.pulse = RunService.Heartbeat:Connect(function()
			if not alive then stopEsp(true) return end
			local ft = 0.82 + 0.07 * math.sin(os.clock() * 4)
			for _, h in pairs(esp.hl) do
				if h.Parent then h.FillTransparency = ft end
			end
		end)
		updateEspBtn()
		notify("ESP on")
	end

	toggleEsp = function()
		if not alive then return end
		local now = os.clock()
		if now - esp.lastTap < 0.2 then return end -- защита от двойного срабатывания
		esp.lastTap = now
		if espOn then stopEsp(false) else startEsp() end
	end
end

-- ===== мультипликация (кнопка 9) =====
-- Тело каждый кадр резко (без твинов) перескакивает между 3 точками: центр, слева и справа почти ровной линией.
-- Дистанция от центра до каждой копии MultiDist (6 studs). Каждый раз позиция чуть меняется (MultiJitter), а левая и
-- правая копии медленно «ходят» вокруг центра в разные стороны (MultiWander), не меняя дистанцию.
-- Так же, как тряска: смещение убирается перед камерой и перед физикой, поэтому камера остаётся в центре,
-- а ходьбе ничего не мешает; смещение добавляется после камеры (на моём экране) и после физики (уходит в сеть,
-- другие видят 3 тела). Пока работает способность (⚡), мультипликация ставится на паузу, чтобы не ломать её.
do
	local mu = { lastTap = 0, phR = 0, phH = 0, conns = {}, wph = { math.random() * 6.28, math.random() * 6.28 } }
	-- слоты: -1 слева, 0 центр, 1 справа. Порядок: левая, правая, центр (каждый прыжок максимально далёкий)
	local PATTERNS = {
		[3] = { -1, 1, 0 },
		[5] = { -2, 2, -1, 1, 0 },
		[8] = { 1, 8, 2, 7, 3, 6, 4, 5, 0 }, -- номера точек полукруга 1..8 (прыгаем через одну), 0 = центр
	}

	multiRemove = function()
		local off = multi.applied
		if off.Magnitude <= 0 then return end
		multi.applied = Vector3.zero
		local ch = multi.char
		multi.char = nil
		if ch and ch.Parent then
			pcall(function() ch:PivotTo(ch:GetPivot() - off) end)
		end
	end

	-- phKey: свой счётчик фаз для экрана (phR) и для сети (phH), чтобы оба цикла шли независимо
	local function apply(phKey)
		multiRemove()
		if not multiOn or not alive or active then return end
		local ch = player.Character
		local rt = ch and ch:FindFirstChild("HumanoidRootPart")
		local hm = ch and ch:FindFirstChildWhichIsA("Humanoid")
		if not rt or not hm or hm.Health <= 0 or hm.Sit then return end
		local pat = PATTERNS[multi.mode] or PATTERNS[3]
		mu[phKey] = mu[phKey] % #pat + 1
		local side = pat[mu[phKey]]
		if side == 0 then return end
		local cf = rt.CFrame
		local rv, lv = cf.RightVector, cf.LookVector
		local right = Vector3.new(rv.X, 0, rv.Z)
		local look = Vector3.new(lv.X, 0, lv.Z)
		if right.Magnitude < 0.01 or look.Magnitude < 0.01 then return end
		-- точка на дуге радиуса R: длина дуги от центра = side * MultiDist (при большом R почти прямая линия)
		local off
		if multi.mode == 8 then
			-- 8 копий на полукруге спереди: углы от -90° до +90° с равным шагом
			local Rs = math.max(C.MultiSemiRadius, 0.5)
			local a = math.rad(-90 + (side - 1) * 180 / 7)
			off = right.Unit * (Rs * math.sin(a)) + look.Unit * (Rs * math.cos(a))
		else
			local R = math.max(C.MultiRadius, 0.5)
			local th = side * C.MultiDist / R
			off = right.Unit * (R * math.sin(th)) + look.Unit * (C.MultiCurve * R * (1 - math.cos(th)))
		end
		-- копия ходит вокруг центра в стороны (поворот смещения: дистанция не меняется), левая и правая по-разному
		local t = os.clock()
		local idx
		if multi.mode == 8 then idx = (side <= 4) and 1 or 2 else idx = (side < 0) and 1 or 2 end
		local ang = C.MultiWander * math.sin(t * C.MultiWanderSpeed * (idx == 1 and 1 or 1.37) + mu.wph[idx])
			+ (math.random() - 0.5) * 0.06 -- крошечная случайная добавка к углу
		off = CFrame.Angles(0, ang, 0):VectorToWorldSpace(off)
		-- и совсем чуть-чуть меняем позицию каждый раз: копии не идентичны
		off += Vector3.new(math.random() - 0.5, 0, math.random() - 0.5) * (2 * C.MultiJitter)
		local ok = pcall(function() ch:PivotTo(ch:GetPivot() + off) end)
		if ok then
			multi.applied = off
			multi.char = ch
		end
	end

	stopMulti = function(quiet)
		local was = multiOn
		multiOn = false
		for _, c in ipairs(mu.conns) do pcall(function() c:Disconnect() end) end
		mu.conns = {}
		pcall(function() RunService:UnbindFromRenderStep("SandevistanMultiA") end)
		pcall(function() RunService:UnbindFromRenderStep("SandevistanMultiB") end)
		pcall(multiRemove)
		updateMultiBtn()
		if was and not quiet then notify("multiply off") end
	end

	local function startMulti(mode)
		multi.mode = mode or 3
		multiOn = true
		mu.phR, mu.phH = 0, 0
		-- перед физикой: убрать смещение (физика и стены его не видят)
		table.insert(mu.conns, RunService.Stepped:Connect(function() pcall(multiRemove) end))
		-- после физики: добавить смещение (уходит в сеть)
		table.insert(mu.conns, RunService.Heartbeat:Connect(function()
			local ok, err = pcall(apply, "phH")
			if not ok then warn("[Sandevistan] multiply: " .. tostring(err)) end
		end))
		-- начало кадра: камера и движение видят настоящее положение
		pcall(function()
			RunService:BindToRenderStep("SandevistanMultiA", Enum.RenderPriority.First.Value, function() pcall(multiRemove) end)
		end)
		-- после камеры: смещение на моём экране
		pcall(function()
			RunService:BindToRenderStep("SandevistanMultiB", Enum.RenderPriority.Last.Value, function() pcall(apply, "phR") end)
		end)
		updateMultiBtn()
		if multi.mode == 8 then
			notify("multiply on: 8 copies in a semicircle, radius " .. tostring(C.MultiSemiRadius) .. " studs")
		else
			notify("multiply on: " .. tostring(multi.mode) .. " bodies, distance " .. tostring(C.MultiDist) .. " studs")
		end
	end

	toggleMulti = function(mode)
		mode = mode or 3
		if not alive then return end
		local now = os.clock()
		if now - mu.lastTap < 0.2 then return end -- защита от двойного срабатывания
		mu.lastTap = now
		if multiOn and multi.mode == mode then
			stopMulti(false)
		elseif multiOn then
			-- переключение между режимами 3 / 5 / 8 без выключения
			multi.mode = mode
			mu.phR, mu.phH = 0, 0
			updateMultiBtn()
			notify(mode == 8 and "multiply: 8 copies in a semicircle" or ("multiply: " .. tostring(mode) .. " bodies"))
		else
			startMulti(mode)
		end
	end
end

-- ===== silent aim (кнопка 7) =====
-- Круга и ограничения по радиусу нет: цель = ближайший к центру экрана видимый игрок. Чёрная линия = куда целится. Камера НЕ двигается.
-- Все вычисления делаются раз в кадр (saUpdate), ВНЕ хуков; хуки только отдают готовые значения.
do
	local line, dot, glitchFolder
	local lastSilentTap = 0

	local function clearAimAttrs()
		pcall(function()
			player:SetAttribute("SandevistanAimPos", nil)
			player:SetAttribute("SandevistanAimTarget", nil)
		end)
	end

	local function saTarget(plr)
		local ch = plr.Character
		if not ch then return nil end
		local h = ch:FindFirstChildOfClass("Humanoid")
		if not h or h.Health <= 0 then return nil end
		local part = ch:FindFirstChild(C.CamPart) or ch:FindFirstChild("HumanoidRootPart")
		if part and part:IsA("BasePart") then return part end
		return nil
	end

	-- wallcheck: луч от камеры до цели; игроки (все персонажи) лучом игнорируются,
	-- блокируют только карта/стены/объекты (прозрачные без коллизии не мешают)
	local wallParams = RaycastParams.new()
	wallParams.FilterType = Enum.RaycastFilterType.Exclude
	wallParams.IgnoreWater = true
	pcall(function() wallParams.RespectCanCollide = true end)
	local function saVisible(origin, part)
		local delta = part.Position - origin
		local ok, hit = pcall(function()
			return Workspace:Raycast(origin, delta, wallParams)
		end)
		if not ok then return true end
		return hit == nil
	end

	-- ===== аура цели: спокойная неоновая обводка + настоящие глюк-эффекты =====
	-- База (всегда видна и не мерцает хаотично): ровная светлая обводка + слабая заливка, цель легко узнать.
	-- Поверх короткими вспышками (раз в ~0.5-1.5 с по 0.07-0.17 с): RGB-расслоение (голубой и маджента «призраки»
	-- расходятся в стороны), горизонтальные срывы полос (тиринг), срыв отдельных частей тела вбок, дёрганье и обрыв контура.
	-- Между вспышками остаётся только едва заметное дрожание RGB-призраков.
	local BASE = Color3.fromRGB(190, 255, 255)
	local CY = Color3.fromRGB(0, 255, 255)
	local MG = Color3.fromRGB(255, 0, 200)
	local WH = Color3.new(1, 1, 1)
	local SLICE_COUNT = 4
	local SLICE_COLORS = { CY, MG, WH }
	local glitch = { char = nil, root = nil, items = {}, slices = {}, hl = nil, nextTick = 0, nextScan = 0, nextBurst = 0, burstUntil = 0, count = 0 }

	local function rnd(a, b) return a + math.random() * (b - a) end

	local function glitchClear()
		for _, it in ipairs(glitch.items) do
			pcall(function() it.sel:Destroy() end)
			pcall(function() it.a1:Destroy() end)
			pcall(function() it.a2:Destroy() end)
		end
		for _, sl in ipairs(glitch.slices) do
			pcall(function() sl:Destroy() end)
		end
		glitch.items, glitch.slices = {}, {}
		if glitch.hl then pcall(function() glitch.hl:Destroy() end) end
		glitch.hl, glitch.char, glitch.root, glitch.count = nil, nil, nil, 0
	end

	local function glitchParts(char)
		local list = {}
		for _, part in ipairs(char:GetDescendants()) do
			if part:IsA("BasePart") and part.Name ~= "HumanoidRootPart" and part.Transparency < 0.95 then
				table.insert(list, part)
			end
		end
		return list
	end

	local function glitchBuild(char)
		glitchClear()
		if not glitchFolder then return end
		glitch.char = char
		glitch.root = char:FindFirstChild("HumanoidRootPart") or char.PrimaryPart
		glitch.nextBurst = os.clock() + 0.35
		glitch.burstUntil = 0
		local list = glitchParts(char)
		glitch.count = #list
		for _, part in ipairs(list) do
			-- ровный тонкий контур части тела (стабильный цвет)
			local sel = Instance.new("SelectionBox")
			sel.Adornee = part
			sel.LineThickness = 0.025
			sel.Color3 = BASE
			sel.SurfaceTransparency = 1
			sel.Parent = glitchFolder

			-- два RGB-«призрака»: голубой и маджента
			local a1 = Instance.new("BoxHandleAdornment")
			a1.Adornee = part
			a1.AlwaysOnTop = true
			a1.ZIndex = 2
			a1.Size = part.Size
			a1.Color3 = CY
			a1.Transparency = 0.85
			a1.Parent = glitchFolder

			local a2 = Instance.new("BoxHandleAdornment")
			a2.Adornee = part
			a2.AlwaysOnTop = true
			a2.ZIndex = 3
			a2.Size = part.Size
			a2.Color3 = MG
			a2.Transparency = 0.85
			a2.Parent = glitchFolder

			table.insert(glitch.items, { part = part, sel = sel, a1 = a1, a2 = a2, ph = math.random() * 6.28 })
		end
		-- горизонтальные полосы-«срывы» (видны только во время вспышки)
		if glitch.root then
			for _ = 1, SLICE_COUNT do
				local sl = Instance.new("BoxHandleAdornment")
				sl.Adornee = glitch.root
				sl.AlwaysOnTop = true
				sl.ZIndex = 4
				sl.Size = Vector3.new(4, 0.2, 2)
				sl.Transparency = 0.4
				sl.Visible = false
				sl.Parent = glitchFolder
				table.insert(glitch.slices, sl)
			end
		end
		pcall(function()
			local hl = Instance.new("Highlight")
			hl.Adornee = char
			hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
			hl.FillColor = CY
			hl.FillTransparency = 0.85
			hl.OutlineColor = BASE
			hl.OutlineTransparency = 0.1
			hl.Parent = glitchFolder
			glitch.hl = hl
		end)
	end

	local function glitchStep(now)
		if now < glitch.nextTick then return end
		-- расписание вспышек: короткая вспышка, потом пауза
		if now >= glitch.nextBurst and now >= glitch.burstUntil then
			glitch.burstUntil = now + rnd(0.07, 0.17)
			glitch.nextBurst = glitch.burstUntil + rnd(0.5, 1.5)
		end
		local burst = now < glitch.burstUntil
		glitch.nextTick = now + (burst and rnd(0.03, 0.055) or 0.06)

		local root = glitch.root
		local rv = Vector3.xAxis
		if root and root.Parent then rv = root.CFrame.RightVector end
		-- сдвиг вдоль «правой» оси персонажа, пересчитанный в локальные координаты части (расслоение идёт в одну сторону для всего тела)
		local function shift(part, d, y)
			return CFrame.new(part.CFrame:VectorToObjectSpace(rv * d) + Vector3.new(0, y or 0, 0))
		end

		if burst then
			local split = rnd(0.18, 0.4)            -- сила RGB-расслоения
			local dir = (math.random() < 0.5) and 1 or -1
			for _, it in ipairs(glitch.items) do
				local part = it.part
				local sz = part.Size
				local pad = Vector3.new(0.04, 0.04, 0.04)
				it.sel.Transparency = (math.random() < 0.12) and 1 or 0 -- редкий обрыв контура части
				if math.random() < 0.25 then
					-- часть тела «срывается»: тонкая полоса уезжает вбок
					it.a1.Size = Vector3.new(sz.X * 1.1, math.min(rnd(0.08, 0.3), sz.Y), sz.Z * 1.1)
					it.a1.CFrame = shift(part, dir * rnd(0.25, 0.6), rnd(-sz.Y / 2, sz.Y / 2))
					it.a2.Size = sz + pad
					it.a2.CFrame = shift(part, -dir * split * 0.6)
				else
					-- RGB-расслоение: голубой и маджента расходятся в разные стороны
					it.a1.Size = sz + pad
					it.a1.CFrame = shift(part, dir * split)
					it.a2.Size = sz + pad
					it.a2.CFrame = shift(part, -dir * split)
				end
				it.a1.Color3 = (math.random() < 0.06) and WH or CY
				it.a2.Color3 = MG
				it.a1.Transparency = rnd(0.3, 0.5)
				it.a2.Transparency = rnd(0.35, 0.55)
			end
			-- тиринг: несколько тонких горизонтальных полос поперёк тела, сдвинутых в стороны
			for _, sl in ipairs(glitch.slices) do
				if math.random() < 0.7 then
					sl.Visible = true
					sl.Size = Vector3.new(rnd(3.2, 5), rnd(0.12, 0.35), rnd(1.6, 2.4))
					sl.CFrame = CFrame.new(rnd(-0.9, 0.9) * dir, rnd(-3, 2.6), 0)
					sl.Color3 = SLICE_COLORS[math.random(#SLICE_COLORS)]
					sl.Transparency = rnd(0.2, 0.5)
				else
					sl.Visible = false
				end
			end
			-- общий контур: на миг дёргается цвет или пропадает
			local hl = glitch.hl
			if hl then
				local r = math.random()
				if r < 0.25 then
					hl.OutlineTransparency = 1
				else
					hl.OutlineTransparency = 0.1
					hl.OutlineColor = (r < 0.55) and ((math.random() < 0.5) and CY or MG) or BASE
				end
				hl.FillTransparency = rnd(0.6, 0.78)
			end
		else
			-- между вспышками: ровная аура, призраки чуть дрожат и почти прозрачны
			for _, it in ipairs(glitch.items) do
				local part = it.part
				local dx = math.sin(now * 5 + it.ph) * 0.05
				it.sel.Transparency = 0
				it.a1.Size = part.Size + Vector3.new(0.03, 0.03, 0.03)
				it.a2.Size = part.Size + Vector3.new(0.03, 0.03, 0.03)
				it.a1.CFrame = shift(part, dx)
				it.a2.CFrame = shift(part, -dx)
				it.a1.Color3, it.a2.Color3 = CY, MG
				it.a1.Transparency, it.a2.Transparency = 0.85, 0.85
			end
			for _, sl in ipairs(glitch.slices) do sl.Visible = false end
			local hl = glitch.hl
			if hl then
				hl.OutlineColor, hl.OutlineTransparency = BASE, 0.1
				hl.FillColor, hl.FillTransparency = CY, 0.85
			end
		end
	end

	local function glitchUpdate(char)
		local now = os.clock()
		if glitch.char ~= char then
			glitchBuild(char)
		elseif now >= glitch.nextScan then
			glitch.nextScan = now + 1
			local ok, n = pcall(function() return #glitchParts(char) end)
			if ok and n ~= glitch.count then glitchBuild(char) end
		end
		glitchStep(now)
	end

	local function saUpdate()
		local cam = Workspace.CurrentCamera
		if not cam then S.part = nil return end
		local vp = cam.ViewportSize
		local cx, cy = vp.X / 2, vp.Y / 2
		local best, bestD, bv = nil, math.huge, nil -- без ограничения по радиусу: ближайший к центру экрана из видимых
		if S.on then
			local origin = cam.CFrame.Position
			if C.SilentWallCheck then
				local ignore = {}
				for _, plr in ipairs(Players:GetPlayers()) do
					if plr.Character then table.insert(ignore, plr.Character) end
				end
				wallParams.FilterDescendantsInstances = ignore
			end
			for _, plr in ipairs(Players:GetPlayers()) do
				if plr ~= player then
					local part = saTarget(plr)
					if part then
						local v, onScreen = cam:WorldToViewportPoint(part.Position)
						if onScreen and v.Z > 0 then
							local d = math.sqrt((v.X - cx) ^ 2 + (v.Y - cy) ^ 2)
							if d <= bestD and (not C.SilentWallCheck or saVisible(origin, part)) then
								best, bestD, bv = part, d, v
							end
						end
					end
				end
			end
		end
		if best then
			local pos = best.Position
			local s = cam:WorldToScreenPoint(pos)
			S.part, S.pos, S.cf = best, pos, CFrame.new(pos)
			S.cam, S.camPos = cam, cam.CFrame.Position
			if best.Parent then pcall(glitchUpdate, best.Parent) end
			S.vx, S.vy, S.sx, S.sy = bv.X, bv.Y, s.X, s.Y
			pcall(function()
				player:SetAttribute("SandevistanAimPos", pos)
				player:SetAttribute("SandevistanAimTarget", best.Parent and best.Parent.Name or "")
			end)
		else
			S.part = nil
			clearAimAttrs()
			if glitch.char then glitchClear() end
		end
		if line and dot then
			if best then
				local dx, dy = bv.X - cx, bv.Y - cy
				line.Visible, dot.Visible = true, true
				line.Position = UDim2.fromOffset(cx, cy)
				line.Size = UDim2.fromOffset(math.sqrt(dx * dx + dy * dy), 1)
				line.Rotation = math.deg(math.atan2(dy, dx))
				dot.Position = UDim2.fromOffset(bv.X, bv.Y)
			else
				line.Visible, dot.Visible = false, false
			end
		end
	end

	-- круг (чёрный) и красная линия до цели
	local function setOverlay(on)
		glitchClear()
		if ringGui then pcall(function() ringGui:Destroy() end) end
		ringGui, line, dot, glitchFolder = nil, nil, nil, nil
		if not on then return end
		pcall(function()
			local g = Instance.new("ScreenGui")
			g.Name = "SandevistanSilentRing"
			g.ResetOnSpawn = false
			g.IgnoreGuiInset = true
			g.DisplayOrder = 50
			g.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
			local mounted = false
			for _, p in ipairs(candidates(true)) do
				local ok = pcall(function() g.Parent = p end)
				if ok and g.Parent then mounted = true break end
			end
			if not mounted then g:Destroy() return end

			line = Instance.new("Frame")
			line.AnchorPoint = Vector2.new(0, 0.5)
			line.BackgroundColor3 = BLACK
			line.BorderSizePixel = 0
			line.Visible = false
			line.Active = false
			pcall(function() line.Interactable = false end)
			line.Parent = g

			dot = Instance.new("Frame")
			dot.AnchorPoint = Vector2.new(0.5, 0.5)
			dot.Size = UDim2.fromOffset(6, 6)
			dot.BackgroundColor3 = BLACK
			dot.BorderSizePixel = 0
			dot.Visible = false
			dot.Active = false
			pcall(function() dot.Interactable = false end)
			dot.Parent = g
			Instance.new("UICorner", dot).CornerRadius = UDim.new(1, 0)

			glitchFolder = Instance.new("Folder")
			glitchFolder.Name = "Glitch"
			glitchFolder.Parent = g

			ringGui = g
		end)
	end

	-- хуки (один раз за сессию, читают только общее состояние S)
	local function installHooks()
		if S.hooked then return true end
		if not (hookmetamethod and newcclosure and checkcaller and getnamecallmethod) then return false end
		local ok = pcall(function()
			local mouse = player:GetMouse()
			local ws = Workspace
			local CoreGuiSvc = game:GetService("CoreGui")

			local function shooting()
				return next(S.held) ~= nil or os.clock() < S.shotUntil
			end
			-- вызов из CoreScripts (камера, Poppercam) не трогаем; обход через .Parent, без методов
			local function fromCore()
				local ok2, res = pcall(function()
					local node = getcallingscript and getcallingscript()
					for _ = 1, 12 do
						if not node then return false end
						if node == CoreGuiSvc or node.Name == "PlayerModule" or node.Name == "RobloxGui" then return true end
						node = node.Parent
					end
					return false
				end)
				return ok2 and res
			end
			local function restore(m)
				if setnamecallmethod then pcall(setnamecallmethod, m) end
			end

			local oldIndex
			oldIndex = hookmetamethod(game, "__index", newcclosure(function(self, key)
				if S.on and S.part and self == mouse and not checkcaller() and shooting() then
					if key == "Hit" then
						return S.cf
					elseif key == "Target" then
						return S.part
					elseif key == "UnitRay" then
						return Ray.new(S.camPos, (S.pos - S.camPos).Unit)
					elseif key == "X" then
						return S.sx
					elseif key == "Y" then
						return S.sy
					end
				end
				return oldIndex(self, key)
			end))

			local oldNC
			oldNC = hookmetamethod(game, "__namecall", newcclosure(function(self, ...)
				local method = getnamecallmethod()
				if S.on and S.part and not checkcaller() and shooting() then
					if self == ws then
						if method == "Raycast" then
							local o, d = ...
							if typeof(o) == "Vector3" and typeof(d) == "Vector3" and not fromCore() then
								local delta = S.pos - o
								if delta.Magnitude > 0.5 then
									local args = { ... }
									args[2] = delta.Unit * math.max(d.Magnitude, delta.Magnitude + 5)
									restore(method)
									return oldNC(self, table.unpack(args))
								end
							end
						elseif method == "FindPartOnRay" or method == "FindPartOnRayWithIgnoreList"
							or method == "FindPartOnRayWithWhitelist" then
							local r = ...
							if typeof(r) == "Ray" and not fromCore() then
								local delta = S.pos - r.Origin
								if delta.Magnitude > 0.5 then
									local args = { ... }
									args[1] = Ray.new(r.Origin, delta.Unit * math.max(r.Direction.Magnitude, delta.Magnitude + 5))
									restore(method)
									return oldNC(self, table.unpack(args))
								end
							end
						end
					elseif self == S.cam then
						if method == "ScreenPointToRay" and not fromCore() then
							local _, _, depth = ...
							restore(method)
							return oldNC(self, S.sx, S.sy, depth)
						elseif method == "ViewportPointToRay" and not fromCore() then
							local _, _, depth = ...
							restore(method)
							return oldNC(self, S.vx, S.vy, depth)
						end
					elseif self == UIS and method == "GetMouseLocation" and not fromCore() then
						return Vector2.new(S.vx, S.vy)
					end
				end
				return oldNC(self, ...)
			end))
		end)
		S.hooked = ok
		return ok
	end

	-- момент выстрела/броска: ЛКМ, тап, R2
	local function isFire(i)
		local t = i.UserInputType
		return t == Enum.UserInputType.MouseButton1 or t == Enum.UserInputType.Touch
			or (t == Enum.UserInputType.Gamepad1 and i.KeyCode == Enum.KeyCode.ButtonR2)
	end
	track(UIS.InputBegan:Connect(function(i)
		if isFire(i) then
			S.held[i] = true
			S.shotUntil = os.clock() + C.SilentHold
		end
	end))
	track(UIS.InputEnded:Connect(function(i)
		if S.held[i] then
			S.held[i] = nil
			S.shotUntil = os.clock() + C.SilentHold
		end
	end))

	toggleSilent = function()
		if not alive then return end
		local now = os.clock()
		if now - lastSilentTap < 0.2 then return end -- защита от двойного срабатывания
		lastSilentTap = now
		silentOn = not silentOn
		S.on = silentOn
		updateSilentBtn()
		setOverlay(silentOn)
		if silentOn then
			if installHooks() then
				notify("silent aim on")
			else
				notify("silent aim on, but this executor has no hookmetamethod: the target is available in the player attributes SandevistanAimPos / SandevistanAimTarget (for your game's weapon script)")
			end
		else
			S.part = nil
			clearAimAttrs()
			notify("silent aim off")
		end
	end

	S.cleanup = function()
		S.on, S.part = false, nil
		pcall(function() RunService:UnbindFromRenderStep(SA_BIND) end)
		if ringGui then pcall(function() ringGui:Destroy() end) end
		ringGui = nil
	end

	pcall(function() RunService:UnbindFromRenderStep(SA_BIND) end)
	RunService:BindToRenderStep(SA_BIND, Enum.RenderPriority.Camera.Value + 2, function()
		if not alive then
			pcall(function() RunService:UnbindFromRenderStep(SA_BIND) end)
			return
		end
		local ok, err = pcall(saUpdate)
		if not ok then warn("[Sandevistan] silent aim: " .. tostring(err)) end
	end)
end

task.spawn(function()
	pcall(function()
		local list = {}
		for _, id in ipairs({ C.Sound1, C.Sound2, C.Sound3, C.ClickSound, C.RageSound }) do
			local sd = Instance.new("Sound")
			sd.SoundId = "rbxassetid://" .. tostring(id)
			table.insert(list, sd)
		end
		game:GetService("ContentProvider"):PreloadAsync(list)
		for _, sd in ipairs(list) do sd:Destroy() end
	end)
end)

notify("v44 loaded. Tap ⚡ to open the panel: Shake (F/N), Underground (G/M), Rage (H/B), Orbit (J/V), Cam Lock, Invisible (K/X), Silent aim (L/Z), ESP (T/O), Multiply (Y/P), Multiply ×5, Semicircle ×8. The hub can be dragged. For reliable fling in your own game, also add Sandevistan_FlingServer.txt to ServerScriptService.")
-- END

end
end)

-- ===== Плавное перетаскивание (без ограничения экраном) =====
local viewport = workspace.CurrentCamera.ViewportSize
local target = Vector2.new(
	(viewport.X - FULL_SIZE.X) / 2,
	(viewport.Y - FULL_SIZE.Y) / 2
)
local current = target
main.Position = UDim2.fromOffset(current.X, current.Y)

local dragging = false
local dragInput = nil
local dragStart = Vector2.zero
local startTarget = Vector2.zero

header.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1
		or input.UserInputType == Enum.UserInputType.Touch then
		dragging = true
		dragInput = input
		dragStart = Vector2.new(input.Position.X, input.Position.Y)
		startTarget = target

		input.Changed:Connect(function()
			if input.UserInputState == Enum.UserInputState.End then
				dragging = false
				dragInput = nil
			end
		end)
	end
end)

UserInputService.InputChanged:Connect(function(input)
	if not dragging then return end
	local isMove = input.UserInputType == Enum.UserInputType.MouseMovement
	local isTouch = input == dragInput and input.UserInputType == Enum.UserInputType.Touch
	if isMove or isTouch then
		local delta = Vector2.new(input.Position.X, input.Position.Y) - dragStart
		target = startTarget + delta -- никаких clamp: можно уводить за экран
	end
end)

local renderConn = RunService.RenderStepped:Connect(function(dt)
	local alpha = 1 - math.exp(-dt * DRAG_SMOOTHNESS)
	current = current:Lerp(target, alpha)
	main.Position = UDim2.fromOffset(current.X, current.Y)
end)

gui.Destroying:Connect(function()
	renderConn:Disconnect()
end)

-- ===== Лепестки сакуры =====
local PETAL_COUNT = 26
local PETAL_MAX_VISIBILITY = 0.7 -- максимум видимости лепестка (70%)
local PETAL_FADE_ZONE = 85       -- высота зоны у низа, где лепесток плавно исчезает

local rng = Random.new()
local petals = {}

local function resetPetal(p, anywhere)
	p.x = rng:NextNumber(-10, FULL_SIZE.X + 10)
	p.y = anywhere and rng:NextNumber(-20, FULL_SIZE.Y) or rng:NextNumber(-40, -12)
	p.vy = rng:NextNumber(26, 55)             -- скорость падения
	p.vx = rng:NextNumber(4, 16)              -- лёгкий снос ветром
	p.amp = rng:NextNumber(8, 24)             -- размах покачивания
	p.freq = rng:NextNumber(0.6, 1.5)
	p.phase = rng:NextNumber(0, math.pi * 2)
	p.rot = rng:NextNumber(0, 360)
	p.spin = rng:NextNumber(-70, 70)
	p.flip = rng:NextNumber(0.8, 2.2)         -- "переворот" лепестка в воздухе
	p.flipPhase = rng:NextNumber(0, math.pi * 2)
	p.w = rng:NextNumber(8, 15)
	-- у каждого своя видимость, не больше 70%
	p.baseT = rng:NextNumber(1 - PETAL_MAX_VISIBILITY, 0.85)
	p.glowT = 0.45 + (p.baseT - 0.3) * 0.5    -- обводка-свечение (ярче, чем раньше)
	p.haloT = 0.78 + (p.baseT - 0.3) * 0.15   -- мягкий ореол вокруг лепестка
	p.label.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
	p.grad.Rotation = rng:NextNumber(60, 120)
end

for i = 1, PETAL_COUNT do
	-- ореол (создаётся первым, значит лежит под лепестком)
	local halo = Instance.new("Frame")
	halo.Name = "Halo"
	halo.AnchorPoint = Vector2.new(0.5, 0.5)
	halo.BorderSizePixel = 0
	halo.BackgroundColor3 = Color3.fromRGB(255, 165, 212)
	halo.ZIndex = 1
	halo.Parent = petalLayer
	Instance.new("UICorner", halo).CornerRadius = UDim.new(1, 0)

	local label = Instance.new("Frame")
	label.Name = "Petal"
	label.AnchorPoint = Vector2.new(0.5, 0.5)
	label.BorderSizePixel = 0
	label.BackgroundColor3 = Color3.new(1, 1, 1)
	label.ZIndex = 1
	label.Parent = petalLayer
	Instance.new("UICorner", label).CornerRadius = UDim.new(1, 0)

	-- розово-белый градиент
	local grad = Instance.new("UIGradient")
	grad.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
		ColorSequenceKeypoint.new(0.45, Color3.fromRGB(255, 214, 230)),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 150, 190)),
	})
	grad.Parent = label

	-- мягкое свечение вокруг лепестка
	local glow = Instance.new("UIStroke")
	glow.Thickness = 6
	glow.Color = Color3.fromRGB(255, 150, 200)
	glow.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	glow.Parent = label

	local p = { label = label, grad = grad, glow = glow, halo = halo }
	resetPetal(p, true)
	petals[i] = p
end

local petalClock = 0
local petalConn = RunService.RenderStepped:Connect(function(dt)
	if main.AbsoluteSize.Y <= HEADER_HEIGHT + 2 then return end -- окно свёрнуто: не считаем
	dt = math.min(dt, 0.1)
	petalClock += dt

	for _, p in ipairs(petals) do
		p.y += p.vy * dt
		p.x += p.vx * dt
		p.rot += p.spin * dt

		if p.y > FULL_SIZE.Y or p.x > FULL_SIZE.X + 30 then
			resetPetal(p, false)
		end

		-- плавное исчезновение внизу: чем ниже, тем менее виден
		local fade = math.clamp((p.y - (FULL_SIZE.Y - PETAL_FADE_ZONE)) / PETAL_FADE_ZONE, 0, 1)
		fade = fade * fade * (3 - 2 * fade) -- smoothstep

		local sway = math.sin(petalClock * p.freq + p.phase) * p.amp
		local flipScale = 0.4 + 0.6 * math.abs(math.cos(petalClock * p.flip + p.flipPhase))

		local l = p.label
		l.Position = UDim2.fromOffset(p.x + sway, p.y)
		l.Size = UDim2.fromOffset(p.w * flipScale, p.w * 1.35)
		l.Rotation = p.rot
		l.BackgroundTransparency = p.baseT + (1 - p.baseT) * fade
		p.glow.Transparency = p.glowT + (1 - p.glowT) * fade
		local h = p.halo
		h.Position = l.Position
		h.Size = UDim2.fromOffset(p.w * flipScale + 14, p.w * 1.35 + 14)
		h.Rotation = p.rot
		h.BackgroundTransparency = p.haloT + (1 - p.haloT) * fade
	end
end)

gui.Destroying:Connect(function()
	petalConn:Disconnect()
end)

-- ===== Свернуть / закрыть =====
local tweenInfo = TweenInfo.new(0.3, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
local minimized = false

minBtn.MouseButton1Click:Connect(function()
	minimized = not minimized
	minBtn.Text = minimized and "+" or "-"
	local size = minimized
		and UDim2.fromOffset(FULL_SIZE.X, HEADER_HEIGHT)
		or UDim2.fromOffset(FULL_SIZE.X, FULL_SIZE.Y)
	TweenService:Create(main, tweenInfo, { Size = size }):Play()
end)

closeBtn.MouseButton1Click:Connect(function()
	local t = TweenService:Create(
		main,
		TweenInfo.new(0.25, Enum.EasingStyle.Back, Enum.EasingDirection.In),
		{ Size = UDim2.fromOffset(0, 0) }
	)
	t:Play()
	t.Completed:Wait()
	gui:Destroy()
end)
