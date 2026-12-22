local UserInputService = game:GetService("UserInputService")

local TweenService = game:GetService("TweenService")

local HttpService = game:GetService("HttpService")

local RunService = game:GetService("RunService")

local CoreGui = game:GetService("CoreGui")

local Players = game:GetService("Players")

local Player = Players.LocalPlayer

local redzlib = {

    Themes = {

        Cyberpunk = {

            ["Color Hub 1"] = ColorSequence.new({

                ColorSequenceKeypoint.new(0.00, Color3.fromRGB(10, 0, 20)),

                ColorSequenceKeypoint.new(0.50, Color3.fromRGB(25, 0, 40)),

                ColorSequenceKeypoint.new(1.00, Color3.fromRGB(10, 0, 20))

            }),

            ["Color Hub 2"] = Color3.fromRGB(8, 0, 15),

            ["Color Stroke"] = Color3.fromRGB(120, 0, 200),

            ["Color Theme"] = Color3.fromRGB(160, 0, 255),

            ["Color Text"] = Color3.fromRGB(220, 180, 255),

            ["Color Dark Text"] = Color3.fromRGB(150, 100, 200),

            ["Color Element"] = Color3.fromRGB(5, 0, 10),

            ["Color Element Stroke"] = Color3.fromRGB(100, 0, 180)

        },

        Gothic = {

            ["Color Hub 1"] = ColorSequence.new({

                ColorSequenceKeypoint.new(0.00, Color3.fromRGB(15, 0, 25)),

                ColorSequenceKeypoint.new(0.50, Color3.fromRGB(30, 0, 50)),

                ColorSequenceKeypoint.new(1.00, Color3.fromRGB(15, 0, 25))

            }),

            ["Color Hub 2"] = Color3.fromRGB(10, 0, 18),

            ["Color Stroke"] = Color3.fromRGB(100, 0, 180),

            ["Color Theme"] = Color3.fromRGB(140, 0, 230),

            ["Color Text"] = Color3.fromRGB(210, 170, 250),

            ["Color Dark Text"] = Color3.fromRGB(130, 80, 190),

            ["Color Element"] = Color3.fromRGB(8, 0, 15),

            ["Color Element Stroke"] = Color3.fromRGB(90, 0, 160)

        },

        DarkPurple = {

            ["Color Hub 1"] = ColorSequence.new({

                ColorSequenceKeypoint.new(0.00, Color3.fromRGB(20, 0, 30)),

                ColorSequenceKeypoint.new(0.50, Color3.fromRGB(35, 0, 55)),

                ColorSequenceKeypoint.new(1.00, Color3.fromRGB(20, 0, 30))

            }),

            ["Color Hub 2"] = Color3.fromRGB(15, 0, 25),

            ["Color Stroke"] = Color3.fromRGB(130, 0, 210),

            ["Color Theme"] = Color3.fromRGB(180, 0, 255),

            ["Color Text"] = Color3.fromRGB(230, 200, 255),

            ["Color Dark Text"] = Color3.fromRGB(160, 110, 210),

            ["Color Element"] = Color3.fromRGB(12, 0, 20),

            ["Color Element Stroke"] = Color3.fromRGB(110, 0, 190)

        },

        PurpleCrystal = {
            ["Color Hub 1"] = ColorSequence.new({
                ColorSequenceKeypoint.new(0.00, Color3.fromRGB(28, 12, 48)),
                ColorSequenceKeypoint.new(0.50, Color3.fromRGB(65, 35, 100)),
                ColorSequenceKeypoint.new(1.00, Color3.fromRGB(28, 12, 48))
            }),
            ["Color Hub 2"] = Color3.fromRGB(28, 17, 43),
            ["Color Stroke"] = Color3.fromRGB(155, 105, 220),
            ["Color Theme"] = Color3.fromRGB(190, 135, 255),
            ["Color Text"] = Color3.fromRGB(245, 235, 255),
            ["Color Dark Text"] = Color3.fromRGB(185, 160, 210),
            ["Color Element"] = Color3.fromRGB(35, 22, 52),
            ["Color Element Stroke"] = Color3.fromRGB(135, 85, 195)
        },
        CyberViolet = {
            ["Color Hub 1"] = ColorSequence.new({
                ColorSequenceKeypoint.new(0.00, Color3.fromRGB(8, 15, 38)),
                ColorSequenceKeypoint.new(0.50, Color3.fromRGB(30, 25, 85)),
                ColorSequenceKeypoint.new(1.00, Color3.fromRGB(8, 15, 38))
            }),
            ["Color Hub 2"] = Color3.fromRGB(12, 13, 35),
            ["Color Stroke"] = Color3.fromRGB(85, 105, 245),
            ["Color Theme"] = Color3.fromRGB(120, 105, 255),
            ["Color Text"] = Color3.fromRGB(230, 232, 255),
            ["Color Dark Text"] = Color3.fromRGB(155, 165, 220),
            ["Color Element"] = Color3.fromRGB(18, 19, 48),
            ["Color Element Stroke"] = Color3.fromRGB(75, 85, 205)
        },
        OceanBlue = {
            ["Color Hub 1"] = ColorSequence.new(Color3.fromRGB(5, 22, 48), Color3.fromRGB(15, 65, 105)),
            ["Color Hub 2"] = Color3.fromRGB(8, 25, 43), ["Color Stroke"] = Color3.fromRGB(35, 145, 220),
            ["Color Theme"] = Color3.fromRGB(45, 170, 245), ["Color Text"] = Color3.fromRGB(225, 245, 255),
            ["Color Dark Text"] = Color3.fromRGB(140, 190, 220), ["Color Element"] = Color3.fromRGB(12, 39, 62),
            ["Color Element Stroke"] = Color3.fromRGB(30, 120, 190)
        },
        Emerald = {
            ["Color Hub 1"] = ColorSequence.new(Color3.fromRGB(5, 32, 25), Color3.fromRGB(15, 80, 55)),
            ["Color Hub 2"] = Color3.fromRGB(8, 30, 23), ["Color Stroke"] = Color3.fromRGB(35, 155, 105),
            ["Color Theme"] = Color3.fromRGB(45, 205, 135), ["Color Text"] = Color3.fromRGB(225, 255, 240),
            ["Color Dark Text"] = Color3.fromRGB(145, 205, 175), ["Color Element"] = Color3.fromRGB(12, 43, 32),
            ["Color Element Stroke"] = Color3.fromRGB(30, 125, 85)
        },
        RubyRed = {
            ["Color Hub 1"] = ColorSequence.new(Color3.fromRGB(38, 7, 18), Color3.fromRGB(95, 15, 38)),
            ["Color Hub 2"] = Color3.fromRGB(35, 8, 18), ["Color Stroke"] = Color3.fromRGB(190, 45, 80),
            ["Color Theme"] = Color3.fromRGB(235, 55, 95), ["Color Text"] = Color3.fromRGB(255, 232, 238),
            ["Color Dark Text"] = Color3.fromRGB(220, 150, 165), ["Color Element"] = Color3.fromRGB(48, 12, 25),
            ["Color Element Stroke"] = Color3.fromRGB(150, 35, 65)
        },
        SunsetOrange = {
            ["Color Hub 1"] = ColorSequence.new(Color3.fromRGB(45, 17, 5), Color3.fromRGB(105, 45, 12)),
            ["Color Hub 2"] = Color3.fromRGB(38, 17, 8), ["Color Stroke"] = Color3.fromRGB(205, 105, 35),
            ["Color Theme"] = Color3.fromRGB(255, 145, 55), ["Color Text"] = Color3.fromRGB(255, 242, 225),
            ["Color Dark Text"] = Color3.fromRGB(220, 175, 135), ["Color Element"] = Color3.fromRGB(50, 25, 12),
            ["Color Element Stroke"] = Color3.fromRGB(165, 85, 28)
        },
        GoldenAmber = {
            ["Color Hub 1"] = ColorSequence.new(Color3.fromRGB(38, 29, 5), Color3.fromRGB(95, 70, 12)),
            ["Color Hub 2"] = Color3.fromRGB(35, 27, 8), ["Color Stroke"] = Color3.fromRGB(190, 150, 45),
            ["Color Theme"] = Color3.fromRGB(235, 190, 65), ["Color Text"] = Color3.fromRGB(255, 250, 225),
            ["Color Dark Text"] = Color3.fromRGB(215, 195, 140), ["Color Element"] = Color3.fromRGB(48, 38, 12),
            ["Color Element Stroke"] = Color3.fromRGB(155, 120, 35)
        },
        RosePink = {
            ["Color Hub 1"] = ColorSequence.new(Color3.fromRGB(42, 8, 32), Color3.fromRGB(100, 20, 75)),
            ["Color Hub 2"] = Color3.fromRGB(38, 10, 30), ["Color Stroke"] = Color3.fromRGB(205, 75, 160),
            ["Color Theme"] = Color3.fromRGB(245, 105, 190), ["Color Text"] = Color3.fromRGB(255, 235, 250),
            ["Color Dark Text"] = Color3.fromRGB(220, 155, 195), ["Color Element"] = Color3.fromRGB(50, 14, 40),
            ["Color Element Stroke"] = Color3.fromRGB(165, 55, 130)
        },
        IceWhite = {
            ["Color Hub 1"] = ColorSequence.new(Color3.fromRGB(28, 38, 52), Color3.fromRGB(65, 80, 100)),
            ["Color Hub 2"] = Color3.fromRGB(24, 31, 42), ["Color Stroke"] = Color3.fromRGB(150, 185, 220),
            ["Color Theme"] = Color3.fromRGB(205, 230, 255), ["Color Text"] = Color3.fromRGB(245, 250, 255),
            ["Color Dark Text"] = Color3.fromRGB(175, 195, 215), ["Color Element"] = Color3.fromRGB(35, 45, 60),
            ["Color Element Stroke"] = Color3.fromRGB(125, 160, 195)
        },
        MatrixGreen = {
            ["Color Hub 1"] = ColorSequence.new(Color3.fromRGB(2, 22, 12), Color3.fromRGB(5, 65, 30)),
            ["Color Hub 2"] = Color3.fromRGB(3, 25, 12), ["Color Stroke"] = Color3.fromRGB(30, 175, 65),
            ["Color Theme"] = Color3.fromRGB(55, 230, 90), ["Color Text"] = Color3.fromRGB(225, 255, 230),
            ["Color Dark Text"] = Color3.fromRGB(145, 210, 155), ["Color Element"] = Color3.fromRGB(7, 38, 18),
            ["Color Element Stroke"] = Color3.fromRGB(25, 135, 50)
        },
        MidnightBlue = {
            ["Color Hub 1"] = ColorSequence.new(Color3.fromRGB(4, 10, 28), Color3.fromRGB(15, 30, 75)),
            ["Color Hub 2"] = Color3.fromRGB(7, 12, 30), ["Color Stroke"] = Color3.fromRGB(65, 95, 190),
            ["Color Theme"] = Color3.fromRGB(95, 135, 245), ["Color Text"] = Color3.fromRGB(230, 238, 255),
            ["Color Dark Text"] = Color3.fromRGB(155, 175, 220), ["Color Element"] = Color3.fromRGB(12, 20, 45),
            ["Color Element Stroke"] = Color3.fromRGB(55, 80, 155)
        },

    },

    Info = {Version = "3.0.0"},

    Save = {UISize = {500, 370}, TabSize = 140, Theme = "Natal"},

    Settings = {}, Connection = {}, Instances = {}, Elements = {}, Options = {}, Flags = {}, Tabs = {}, ToggleVisuals = {},

    Icons = {

        ["settings"] = "rbxassetid://10734950309", ["user"] = "rbxassetid://10747373176", ["home"] = "rbxassetid://10723407389",

        ["search"] = "rbxassetid://10734943674", ["plus"] = "rbxassetid://10734924532", ["minus"] = "rbxassetid://10734896206",

        ["x"] = "rbxassetid://10747384394", ["check"] = "rbxassetid://10709790644", ["chevronright"] = "rbxassetid://10709791437",

        ["chevronleft"] = "rbxassetid://10709791281", ["chevronup"] = "rbxassetid://10709791523", ["chevrondown"] = "rbxassetid://10709790948",

        ["copy"] = "rbxassetid://10709812159", ["trash"] = "rbxassetid://10747362393", ["edit"] = "rbxassetid://10734883598",

        ["lock"] = "rbxassetid://10723434711", ["unlock"] = "rbxassetid://10747366027", ["eye"] = "rbxassetid://10723346959",

        ["eyeoff"] = "rbxassetid://10723346871", ["download"] = "rbxassetid://10723344270", ["upload"] = "rbxassetid://10747366434",

        ["folder"] = "rbxassetid://10723387563", ["file"] = "rbxassetid://10723374641", ["image"] = "rbxassetid://10723415040",

        ["video"] = "rbxassetid://10747374938", ["music"] = "rbxassetid://10734905958", ["heart"] = "rbxassetid://10723406885",

        ["star"] = "rbxassetid://10734966248", ["flag"] = "rbxassetid://10723375890", ["bell"] = "rbxassetid://10709775704",

        ["cog"] = "rbxassetid://10709810948", ["dashboard"] = "rbxassetid://10734950309", ["menu"] = "rbxassetid://10734887784",

        ["more"] = "rbxassetid://10734897250", ["link"] = "rbxassetid://10723426722", ["external"] = "rbxassetid://10723346684",

        ["info"] = "rbxassetid://10723415903", ["warning"] = "rbxassetid://10709753149", ["error"] = "rbxassetid://10747383819",

        ["success"] = "rbxassetid://10709790387", ["question"] = "rbxassetid://10723406988", ["refresh"] = "rbxassetid://10734933056",

        ["power"] = "rbxassetid://10734930466", ["logout"] = "rbxassetid://10723434906", ["discord"] = "rbxassetid://10709789960",

        ["twitter"] = "rbxassetid://10709789960", ["github"] = "rbxassetid://10709797725", ["youtube"] = "rbxassetid://10723398002",

        ["hand"] = "rbxassetid://10723405649", ["grab"] = "rbxassetid://10723404472",
        ["shield"] = "rbxassetid://10734951847", ["message"] = "rbxassetid://10734888000", ["bomb"] = "rbxassetid://10709781460", ["repeat"] = "rbxassetid://10734933966",
        ["bike"] = "rbxassetid://10709775894", ["radio"] = "rbxassetid://10734931596", ["megaphone"] = "rbxassetid://10734887454", ["car"] = "rbxassetid://10709789810",
        ["sailboat"] = "rbxassetid://10734941354", ["sofa"] = "rbxassetid://10734964852", ["baby"] = "rbxassetid://10709769732", ["person"] = "rbxassetid://10734920149",
        ["flame"] = "rbxassetid://10723376114", ["chevronsup"] = "rbxassetid://10709797622", ["gauge"] = "rbxassetid://10723395708", ["ghost"] = "rbxassetid://10723396107",
        ["plane"] = "rbxassetid://10734922971", ["moon"] = "rbxassetid://10734897102", ["snowflake"] = "rbxassetid://10734964600", ["sun"] = "rbxassetid://10734974297",
        ["tag"] = "rbxassetid://10734976528", ["mappin"] = "rbxassetid://10734886004", ["globe"] = "rbxassetid://10723404337", ["palette"] = "rbxassetid://10734910430",
        ["wrench"] = "rbxassetid://10747383470", ["wind"] = "rbxassetid://10747382750", ["sparkle"] = "rbxassetid://10747376565", ["chevronsleft"] = "rbxassetid://10709797151",
        ["chevronsright"] = "rbxassetid://10709797382", ["grid"] = "rbxassetid://10723424838", ["list"] = "rbxassetid://10723433811", ["crown"] = "rbxassetid://10709818626",
        ["droplets"] = "rbxassetid://10734883356", ["egg"] = "rbxassetid://10723345518", ["swords"] = "rbxassetid://10734975692", ["gem"] = "rbxassetid://10723396000",
        ["axe"] = "rbxassetid://10709769508", ["mountainsnow"] = "rbxassetid://10734897665", ["banknote"] = "rbxassetid://10709770178", ["magnet"] = "rbxassetid://10723435069",

        ["twitch"] = "rbxassetid://10734964441", ["telegram"] = "rbxassetid://10709789960", ["instagram"] = "rbxassetid://10709789960"

    }

}

local ViewportSize = workspace.CurrentCamera.ViewportSize

local UIScale = ViewportSize.Y / 450

local Settings = redzlib.Settings

local Flags = redzlib.Flags

local SetProps, SetChildren, InsertTheme, Create

function InsertTheme(Instance, Type)

    table.insert(redzlib.Instances, {Instance = Instance, Type = Type})

    return Instance

end

function SetChildren(Instance, Children)

    if Children then

        for _, Child in pairs(Children) do

            Child.Parent = Instance

        end

    end

    return Instance

end

function SetProps(Instance, Props)

    if Props then

        for prop, value in pairs(Props) do

            Instance[prop] = value

        end

    end

    return Instance

end

Create = function(...)

    local args = {...}

    local new = Instance.new(args[1])

    if type(args[2]) == "table" then

        SetProps(new, args[2])

        SetChildren(new, args[3])

    elseif typeof(args[2]) == "Instance" then

        new.Parent = args[2]

        SetProps(new, args[3])

        SetChildren(new, args[4])

    end

    return new

end

local function SaveJson(FileName, save)

    if writefile then

        pcall(function() writefile(FileName, HttpService:JSONEncode(save)) end)

    end

end

-- [Lyra Plus] Agora o arquivo salvo também é carregado (antes só era escrito).
local function LoadJson(FileName)
    if type(readfile) ~= "function" then return nil end
    if type(isfile) == "function" then
        local okExists, exists = pcall(isfile, FileName)
        if not okExists or not exists then return nil end
    end
    local okRead, content = pcall(readfile, FileName)
    if not okRead or type(content) ~= "string" or content == "" then return nil end
    local okDecode, data = pcall(function() return HttpService:JSONDecode(content) end)
    return okDecode and type(data) == "table" and data or nil
end

do
    local saved = LoadJson("Lyra library V1.json")
    if saved then
        local S = redzlib.Save
        if type(saved.UISize) == "table" and tonumber(saved.UISize[1]) and tonumber(saved.UISize[2]) then
            S.UISize = {math.clamp(tonumber(saved.UISize[1]), 430, 1000), math.clamp(tonumber(saved.UISize[2]), 200, 500)}
        end
        if tonumber(saved.TabSize) then S.TabSize = math.clamp(tonumber(saved.TabSize), 135, 250) end
        if type(saved.Theme) == "string" then S.Theme = saved.Theme end -- validado mais abaixo, depois que todos os temas existem
        if saved.ChristmasV1 == true then S.ChristmasV1 = true end
        if type(saved.ChristmasGreet) == "string" then S.ChristmasGreet = saved.ChristmasGreet end
        if type(saved.UIPosition) == "table" then S.UIPosition = saved.UIPosition end
        if type(saved.Favorites) == "table" then S.Favorites = saved.Favorites end
        if type(saved.Language) == "string" then S.Language = saved.Language end
        if type(saved.AutoLoad) == "table" then S.AutoLoad = saved.AutoLoad end
        if type(saved.SeasonMode) == "string" then S.SeasonMode = saved.SeasonMode end
        if type(saved.TabOrder) == "table" then S.TabOrder = saved.TabOrder end
        if type(saved.ToggleLook) == "string" then S.ToggleLook = saved.ToggleLook end
        if type(saved.SliderLook) == "string" then S.SliderLook = saved.SliderLook end
        if type(saved.TabAnim) == "string" then S.TabAnim = saved.TabAnim end
        if type(saved.BorderLight) == "string" then S.BorderLight = saved.BorderLight end
        if saved.EdgePull == "left" or saved.EdgePull == "off" then S.EdgePull = saved.EdgePull end
        if saved.EdgeUsed == true then S.EdgeUsed = true end
        if saved.TabPeek == false then S.TabPeek = false end
        if saved.GlassDrag == false then S.GlassDrag = false end
        if type(saved.FavTabs) == "table" then S.FavTabs = saved.FavTabs end
        if saved.CompactTabs == true then S.CompactTabs = true end
        if saved.TwoColumns == false then S.TwoColumns = false end
        if type(saved.CardView) == "table" then S.CardView = saved.CardView end
        if type(saved.MyNames) == "table" then S.MyNames = saved.MyNames end
        if saved.GuideDone == true then S.GuideDone = true end
        if saved.WheelTap == true then S.WheelTap = true end
        if saved.AutoTranslate == false then S.AutoTranslate = false end
        if saved.TranslatePrefetch == true then S.TranslatePrefetch = true end
    end
end

local function GetStr(val)

    return type(val) == "function" and val() or val

end

-- [Lyra Plus] Descobre se um texto de lista e o nome de alguem que esta no jogo.
-- Aceita os jeitos que os hubs costumam escrever: "fulano", "@fulano",
-- "Apelido (@fulano)" e "Apelido (fulano)".
local function FindPlayerByLabel(text)

    if type(text) ~= "string" or text == "" then return nil end

    local tries = {}

    local inside = text:match("%(@?([%w_]+)%)")

    if inside then table.insert(tries, inside) end

    local stripped = text:gsub("^@", ""):gsub("%s*%b()%s*$", "")

    table.insert(tries, stripped)

    table.insert(tries, text)

    local players = Players:GetPlayers()

    for _, try in ipairs(tries) do

        local name = try:match("^%s*(.-)%s*$")

        if name ~= "" then

            for _, plr in ipairs(players) do

                if plr.Name == name or plr.DisplayName == name then return plr end

            end

        end

    end

    return nil

end

-- A foto redonda do rosto. O rbxthumb carrega na hora e nao trava o jogo,
-- diferente do GetUserThumbnailAsync que precisa esperar resposta.
local function HeadshotOf(plr)

    return plr and ("rbxthumb://type=AvatarHeadShot&id=" .. plr.UserId .. "&w=48&h=48") or ""

end

local function CreateTween(Configs)

    local Instance = Configs[1] or Configs.Instance

    local Prop = Configs[2] or Configs.Prop

    local NewVal = Configs[3] or Configs.NewVal

    local Time = Configs[4] or Configs.Time or 0.5

    local TweenWait = Configs[5] or Configs.wait or false

    local Tween = TweenService:Create(Instance, TweenInfo.new(Time, Enum.EasingStyle.Quint), {[Prop] = NewVal})

    Tween:Play()

    if TweenWait then Tween.Completed:Wait() end

    return Tween

end

local function AddSoftStroke(target, color, thickness, transparency, name)
    local stroke = Instance.new("UIStroke")
    stroke.Name = name or "LyraSoftStroke"
    stroke.Color = color or Color3.fromRGB(155, 65, 245)
    stroke.Thickness = thickness or 1
    stroke.Transparency = transparency or 0.7
    stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    stroke.Parent = target
    return stroke
end

local function AddPressScale(target, pressedScale)
    local scale = target:FindFirstChild("LyraPressScale")
    if not scale then
        scale = Instance.new("UIScale")
        scale.Name = "LyraPressScale"
        scale.Scale = 1
        scale.Parent = target
    end
    local down = pressedScale or 0.975
    target.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            TweenService:Create(scale, TweenInfo.new(0.11, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Scale = down}):Play()
        end
    end)
    target.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            TweenService:Create(scale, TweenInfo.new(0.22, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Scale = 1}):Play()
        end
    end)
    return scale
end

local function MakeDrag(Instance)
    -- [Lyra Plus] arrasto fluido em qualquer taxa de quadros (60/120/144/240 Hz):
    -- o alvo segue o dedo/mouse e a posição corre atrás dele a cada quadro
    -- com suavização exponencial (independe do FPS). Antes criava um tween
    -- novo por quadro, o que dava tranco em tela de alta taxa.
    task.spawn(function()
        SetProps(Instance, {Active = true, AutoButtonColor = false})
        local dragInput, dragStart, startPos, target, armed, conn, lastX, lastY
        local SHARP = 26
        local function follow(dt)
            if not Instance.Parent then if conn then conn:Disconnect(); conn = nil end return end
            local cur = Instance.Position
            local a = 1 - math.exp(-SHARP * math.min(dt, 0.1))
            local nx = cur.X.Offset + (target.X.Offset - cur.X.Offset) * a
            local ny = cur.Y.Offset + (target.Y.Offset - cur.Y.Offset) * a
            if not dragInput then
                local done = math.abs(target.X.Offset - nx) < 0.15 and math.abs(target.Y.Offset - ny) < 0.15
                local stuck = lastX and math.abs(cur.X.Offset - lastX) < 0.02 and math.abs(cur.Y.Offset - lastY) < 0.02
                if done or stuck then
                    if done then Instance.Position = target end
                    conn:Disconnect(); conn = nil; lastX = nil
                    return
                end
            end
            Instance.Position = UDim2.new(target.X.Scale, nx, target.Y.Scale, ny)
            local after = Instance.Position
            lastX, lastY = after.X.Offset, after.Y.Offset
        end
        if Instance:IsA("GuiButton") then
            Instance.MouseButton1Down:Connect(function() armed = true end)
        else
            armed = true
        end
        Instance.InputBegan:Connect(function(Input)
            if Input.UserInputType ~= Enum.UserInputType.MouseButton1 and Input.UserInputType ~= Enum.UserInputType.Touch then return end
            if Instance:GetAttribute("LyraNoDrag") then return end
            dragInput, dragStart, startPos = Input, Input.Position, Instance.Position
            target = startPos
            lastX = nil
        end)
        UserInputService.InputChanged:Connect(function(Input)
            if not dragInput or not armed then return end
            if Input ~= dragInput and Input.UserInputType ~= Enum.UserInputType.MouseMovement then return end
            if Instance:GetAttribute("LyraNoDrag") then return end
            local delta = Input.Position - dragStart
            target = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X / UIScale, startPos.Y.Scale, startPos.Y.Offset + delta.Y / UIScale)
            if not conn then conn = RunService.RenderStepped:Connect(follow) end
        end)
        UserInputService.InputEnded:Connect(function(Input)
            if not dragInput then return end
            if Input == dragInput or Input.UserInputType == Enum.UserInputType.MouseButton1 or Input.UserInputType == Enum.UserInputType.Touch then
                dragInput = nil
                if Instance:IsA("GuiButton") then armed = false end
            end
        end)
    end)
    return Instance
end

local function ConnectSave(Instance, func)

    Instance.InputBegan:Connect(function(Input)

        -- [Lyra Plus] antes salvava o arquivo a cada movimento do mouse; agora só ao soltar
        if Input.UserInputType ~= Enum.UserInputType.MouseButton1 and Input.UserInputType ~= Enum.UserInputType.Touch then return end

        while UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) do task.wait(0.05) end

        func()

    end)

end

    redzlib.Themes.CrimsonRed = {
        ["Color Hub 1"] = ColorSequence.new(Color3.fromRGB(12, 3, 3), Color3.fromRGB(24, 5, 7)),
        ["Color Hub 2"] = Color3.fromRGB(9, 5, 5),
        ["Color Stroke"] = Color3.fromRGB(143, 29, 42),
        ["Color Theme"] = Color3.fromRGB(220, 45, 65),
        ["Color Text"] = Color3.fromRGB(240, 240, 250),
        ["Color Dark Text"] = Color3.fromRGB(245, 113, 128),
        ["Color Element"] = Color3.fromRGB(17, 5, 5),
        ["Color Element Stroke"] = Color3.fromRGB(99, 20, 29)
    }
    redzlib.Themes.BloodRed = {
        ["Color Hub 1"] = ColorSequence.new(Color3.fromRGB(8, 3, 3), Color3.fromRGB(17, 5, 5)),
        ["Color Hub 2"] = Color3.fromRGB(6, 5, 5),
        ["Color Stroke"] = Color3.fromRGB(100, 13, 22),
        ["Color Theme"] = Color3.fromRGB(155, 20, 35),
        ["Color Text"] = Color3.fromRGB(240, 240, 250),
        ["Color Dark Text"] = Color3.fromRGB(196, 95, 106),
        ["Color Element"] = Color3.fromRGB(12, 5, 5),
        ["Color Element Stroke"] = Color3.fromRGB(69, 9, 15)
    }
    redzlib.Themes.Scarlet = {
        ["Color Hub 1"] = ColorSequence.new(Color3.fromRGB(14, 3, 3), Color3.fromRGB(28, 6, 7)),
        ["Color Hub 2"] = Color3.fromRGB(11, 5, 5),
        ["Color Stroke"] = Color3.fromRGB(165, 35, 45),
        ["Color Theme"] = Color3.fromRGB(255, 55, 70),
        ["Color Text"] = Color3.fromRGB(240, 240, 250),
        ["Color Dark Text"] = Color3.fromRGB(255, 121, 132),
        ["Color Element"] = Color3.fromRGB(20, 5, 5),
        ["Color Element Stroke"] = Color3.fromRGB(114, 24, 31)
    }
    redzlib.Themes.CherryRed = {
        ["Color Hub 1"] = ColorSequence.new(Color3.fromRGB(11, 3, 5), Color3.fromRGB(23, 5, 10)),
        ["Color Hub 2"] = Color3.fromRGB(9, 5, 5),
        ["Color Stroke"] = Color3.fromRGB(136, 19, 61),
        ["Color Theme"] = Color3.fromRGB(210, 30, 95),
        ["Color Text"] = Color3.fromRGB(240, 240, 250),
        ["Color Dark Text"] = Color3.fromRGB(237, 102, 151),
        ["Color Element"] = Color3.fromRGB(16, 5, 7),
        ["Color Element Stroke"] = Color3.fromRGB(94, 13, 42)
    }
    redzlib.Themes.Inferno = {
        ["Color Hub 1"] = ColorSequence.new(Color3.fromRGB(14, 4, 3), Color3.fromRGB(28, 9, 5)),
        ["Color Hub 2"] = Color3.fromRGB(11, 5, 5),
        ["Color Stroke"] = Color3.fromRGB(165, 55, 22),
        ["Color Theme"] = Color3.fromRGB(255, 85, 35),
        ["Color Text"] = Color3.fromRGB(240, 240, 250),
        ["Color Dark Text"] = Color3.fromRGB(255, 143, 106),
        ["Color Element"] = Color3.fromRGB(20, 6, 5),
        ["Color Element Stroke"] = Color3.fromRGB(114, 38, 15)
    }
    redzlib.Themes.RoseRed = {
        ["Color Hub 1"] = ColorSequence.new(Color3.fromRGB(12, 3, 6), Color3.fromRGB(24, 6, 12)),
        ["Color Hub 2"] = Color3.fromRGB(9, 5, 5),
        ["Color Stroke"] = Color3.fromRGB(143, 39, 74),
        ["Color Theme"] = Color3.fromRGB(220, 60, 115),
        ["Color Text"] = Color3.fromRGB(240, 240, 250),
        ["Color Dark Text"] = Color3.fromRGB(245, 125, 166),
        ["Color Element"] = Color3.fromRGB(17, 5, 9),
        ["Color Element Stroke"] = Color3.fromRGB(99, 27, 51)
    }
    redzlib.Themes.HotPink = {
        ["Color Hub 1"] = ColorSequence.new(Color3.fromRGB(14, 3, 9), Color3.fromRGB(28, 6, 18)),
        ["Color Hub 2"] = Color3.fromRGB(11, 5, 7),
        ["Color Stroke"] = Color3.fromRGB(165, 35, 110),
        ["Color Theme"] = Color3.fromRGB(255, 55, 170),
        ["Color Text"] = Color3.fromRGB(240, 240, 250),
        ["Color Dark Text"] = Color3.fromRGB(255, 121, 207),
        ["Color Element"] = Color3.fromRGB(20, 5, 13),
        ["Color Element Stroke"] = Color3.fromRGB(114, 24, 76)
    }
    redzlib.Themes.Bubblegum = {
        ["Color Hub 1"] = ColorSequence.new(Color3.fromRGB(14, 6, 11), Color3.fromRGB(28, 13, 22)),
        ["Color Hub 2"] = Color3.fromRGB(11, 5, 9),
        ["Color Stroke"] = Color3.fromRGB(165, 81, 133),
        ["Color Theme"] = Color3.fromRGB(255, 125, 205),
        ["Color Text"] = Color3.fromRGB(240, 240, 250),
        ["Color Dark Text"] = Color3.fromRGB(255, 173, 233),
        ["Color Element"] = Color3.fromRGB(20, 10, 16),
        ["Color Element Stroke"] = Color3.fromRGB(114, 56, 92)
    }
    redzlib.Themes.Sakura = {
        ["Color Hub 1"] = ColorSequence.new(Color3.fromRGB(13, 8, 11), Color3.fromRGB(26, 17, 22)),
        ["Color Hub 2"] = Color3.fromRGB(11, 6, 9),
        ["Color Stroke"] = Color3.fromRGB(159, 100, 133),
        ["Color Theme"] = Color3.fromRGB(245, 155, 205),
        ["Color Text"] = Color3.fromRGB(240, 240, 250),
        ["Color Dark Text"] = Color3.fromRGB(255, 196, 233),
        ["Color Element"] = Color3.fromRGB(19, 12, 16),
        ["Color Element Stroke"] = Color3.fromRGB(110, 69, 92)
    }
    redzlib.Themes.CottonCandy = {
        ["Color Hub 1"] = ColorSequence.new(Color3.fromRGB(12, 7, 14), Color3.fromRGB(24, 15, 28)),
        ["Color Hub 2"] = Color3.fromRGB(10, 6, 11),
        ["Color Stroke"] = Color3.fromRGB(146, 94, 165),
        ["Color Theme"] = Color3.fromRGB(225, 145, 255),
        ["Color Text"] = Color3.fromRGB(240, 240, 250),
        ["Color Dark Text"] = Color3.fromRGB(248, 188, 255),
        ["Color Element"] = Color3.fromRGB(18, 11, 20),
        ["Color Element Stroke"] = Color3.fromRGB(101, 65, 114)
    }
    redzlib.Themes.Blush = {
        ["Color Hub 1"] = ColorSequence.new(Color3.fromRGB(12, 6, 8), Color3.fromRGB(25, 13, 17)),
        ["Color Hub 2"] = Color3.fromRGB(10, 5, 7),
        ["Color Stroke"] = Color3.fromRGB(152, 78, 104),
        ["Color Theme"] = Color3.fromRGB(235, 120, 160),
        ["Color Text"] = Color3.fromRGB(240, 240, 250),
        ["Color Dark Text"] = Color3.fromRGB(255, 170, 200),
        ["Color Element"] = Color3.fromRGB(18, 9, 12),
        ["Color Element Stroke"] = Color3.fromRGB(105, 54, 72)
    }
    redzlib.Themes.OceanBlue = {
        ["Color Hub 1"] = ColorSequence.new(Color3.fromRGB(3, 6, 12), Color3.fromRGB(5, 13, 25)),
        ["Color Hub 2"] = Color3.fromRGB(5, 5, 10),
        ["Color Stroke"] = Color3.fromRGB(22, 81, 152),
        ["Color Theme"] = Color3.fromRGB(35, 125, 235),
        ["Color Text"] = Color3.fromRGB(240, 240, 250),
        ["Color Dark Text"] = Color3.fromRGB(106, 173, 255),
        ["Color Element"] = Color3.fromRGB(5, 10, 18),
        ["Color Element Stroke"] = Color3.fromRGB(15, 56, 105)
    }
    redzlib.Themes.ArcticBlue = {
        ["Color Hub 1"] = ColorSequence.new(Color3.fromRGB(5, 11, 14), Color3.fromRGB(11, 22, 28)),
        ["Color Hub 2"] = Color3.fromRGB(5, 9, 11),
        ["Color Stroke"] = Color3.fromRGB(65, 133, 165),
        ["Color Theme"] = Color3.fromRGB(100, 205, 255),
        ["Color Text"] = Color3.fromRGB(240, 240, 250),
        ["Color Dark Text"] = Color3.fromRGB(155, 233, 255),
        ["Color Element"] = Color3.fromRGB(8, 16, 20),
        ["Color Element Stroke"] = Color3.fromRGB(45, 92, 114)
    }
    redzlib.Themes.Sapphire = {
        ["Color Hub 1"] = ColorSequence.new(Color3.fromRGB(3, 4, 11), Color3.fromRGB(5, 8, 23)),
        ["Color Hub 2"] = Color3.fromRGB(5, 5, 9),
        ["Color Stroke"] = Color3.fromRGB(26, 48, 136),
        ["Color Theme"] = Color3.fromRGB(40, 75, 210),
        ["Color Text"] = Color3.fromRGB(240, 240, 250),
        ["Color Dark Text"] = Color3.fromRGB(110, 136, 237),
        ["Color Element"] = Color3.fromRGB(5, 6, 16),
        ["Color Element Stroke"] = Color3.fromRGB(18, 33, 94)
    }
    redzlib.Themes.SkyBlue = {
        ["Color Hub 1"] = ColorSequence.new(Color3.fromRGB(4, 9, 14), Color3.fromRGB(8, 18, 28)),
        ["Color Hub 2"] = Color3.fromRGB(5, 7, 11),
        ["Color Stroke"] = Color3.fromRGB(52, 110, 165),
        ["Color Theme"] = Color3.fromRGB(80, 170, 255),
        ["Color Text"] = Color3.fromRGB(240, 240, 250),
        ["Color Dark Text"] = Color3.fromRGB(140, 207, 255),
        ["Color Element"] = Color3.fromRGB(6, 13, 20),
        ["Color Element Stroke"] = Color3.fromRGB(36, 76, 114)
    }
    redzlib.Themes.NeonBlue = {
        ["Color Hub 1"] = ColorSequence.new(Color3.fromRGB(3, 6, 14), Color3.fromRGB(5, 12, 28)),
        ["Color Hub 2"] = Color3.fromRGB(5, 5, 11),
        ["Color Stroke"] = Color3.fromRGB(22, 71, 165),
        ["Color Theme"] = Color3.fromRGB(35, 110, 255),
        ["Color Text"] = Color3.fromRGB(240, 240, 250),
        ["Color Dark Text"] = Color3.fromRGB(106, 162, 255),
        ["Color Element"] = Color3.fromRGB(5, 8, 20),
        ["Color Element Stroke"] = Color3.fromRGB(15, 49, 114)
    }
    redzlib.Themes.Emerald = {
        ["Color Hub 1"] = ColorSequence.new(Color3.fromRGB(3, 11, 6), Color3.fromRGB(5, 22, 13)),
        ["Color Hub 2"] = Color3.fromRGB(5, 9, 5),
        ["Color Stroke"] = Color3.fromRGB(22, 130, 78),
        ["Color Theme"] = Color3.fromRGB(35, 200, 120),
        ["Color Text"] = Color3.fromRGB(240, 240, 250),
        ["Color Dark Text"] = Color3.fromRGB(106, 230, 170),
        ["Color Element"] = Color3.fromRGB(5, 16, 9),
        ["Color Element Stroke"] = Color3.fromRGB(15, 90, 54)
    }
    redzlib.Themes.ToxicGreen = {
        ["Color Hub 1"] = ColorSequence.new(Color3.fromRGB(4, 14, 3), Color3.fromRGB(9, 28, 5)),
        ["Color Hub 2"] = Color3.fromRGB(5, 11, 5),
        ["Color Stroke"] = Color3.fromRGB(58, 165, 29),
        ["Color Theme"] = Color3.fromRGB(90, 255, 45),
        ["Color Text"] = Color3.fromRGB(240, 240, 250),
        ["Color Dark Text"] = Color3.fromRGB(147, 255, 113),
        ["Color Element"] = Color3.fromRGB(7, 20, 5),
        ["Color Element Stroke"] = Color3.fromRGB(40, 114, 20)
    }
    redzlib.Themes.ForestGreen = {
        ["Color Hub 1"] = ColorSequence.new(Color3.fromRGB(3, 7, 4), Color3.fromRGB(5, 14, 8)),
        ["Color Hub 2"] = Color3.fromRGB(5, 5, 5),
        ["Color Stroke"] = Color3.fromRGB(22, 84, 48),
        ["Color Theme"] = Color3.fromRGB(35, 130, 75),
        ["Color Text"] = Color3.fromRGB(240, 240, 250),
        ["Color Dark Text"] = Color3.fromRGB(106, 177, 136),
        ["Color Element"] = Color3.fromRGB(5, 10, 6),
        ["Color Element Stroke"] = Color3.fromRGB(15, 58, 33)
    }
    redzlib.Themes.Mint = {
        ["Color Hub 1"] = ColorSequence.new(Color3.fromRGB(4, 12, 9), Color3.fromRGB(8, 24, 19)),
        ["Color Hub 2"] = Color3.fromRGB(5, 10, 7),
        ["Color Stroke"] = Color3.fromRGB(52, 146, 113),
        ["Color Theme"] = Color3.fromRGB(80, 225, 175),
        ["Color Text"] = Color3.fromRGB(240, 240, 250),
        ["Color Dark Text"] = Color3.fromRGB(140, 248, 211),
        ["Color Element"] = Color3.fromRGB(6, 18, 14),
        ["Color Element Stroke"] = Color3.fromRGB(36, 101, 78)
    }
    redzlib.Themes.MatrixGreen = {
        ["Color Hub 1"] = ColorSequence.new(Color3.fromRGB(3, 14, 4), Color3.fromRGB(5, 28, 9)),
        ["Color Hub 2"] = Color3.fromRGB(5, 11, 5),
        ["Color Stroke"] = Color3.fromRGB(19, 165, 58),
        ["Color Theme"] = Color3.fromRGB(30, 255, 90),
        ["Color Text"] = Color3.fromRGB(240, 240, 250),
        ["Color Dark Text"] = Color3.fromRGB(102, 255, 147),
        ["Color Element"] = Color3.fromRGB(5, 20, 7),
        ["Color Element Stroke"] = Color3.fromRGB(13, 114, 40)
    }
    redzlib.Themes.Gold = {
        ["Color Hub 1"] = ColorSequence.new(Color3.fromRGB(12, 9, 3), Color3.fromRGB(25, 19, 6)),
        ["Color Hub 2"] = Color3.fromRGB(10, 8, 5),
        ["Color Stroke"] = Color3.fromRGB(152, 117, 35),
        ["Color Theme"] = Color3.fromRGB(235, 180, 55),
        ["Color Text"] = Color3.fromRGB(240, 240, 250),
        ["Color Dark Text"] = Color3.fromRGB(255, 215, 121),
        ["Color Element"] = Color3.fromRGB(18, 14, 5),
        ["Color Element Stroke"] = Color3.fromRGB(105, 81, 24)
    }
    redzlib.Themes.Amber = {
        ["Color Hub 1"] = ColorSequence.new(Color3.fromRGB(14, 9, 3), Color3.fromRGB(28, 18, 5)),
        ["Color Hub 2"] = Color3.fromRGB(11, 7, 5),
        ["Color Stroke"] = Color3.fromRGB(165, 107, 26),
        ["Color Theme"] = Color3.fromRGB(255, 165, 40),
        ["Color Text"] = Color3.fromRGB(240, 240, 250),
        ["Color Dark Text"] = Color3.fromRGB(255, 203, 110),
        ["Color Element"] = Color3.fromRGB(20, 13, 5),
        ["Color Element Stroke"] = Color3.fromRGB(114, 74, 18)
    }
    redzlib.Themes.LuxuryGold = {
        ["Color Hub 1"] = ColorSequence.new(Color3.fromRGB(11, 8, 3), Color3.fromRGB(22, 17, 7)),
        ["Color Hub 2"] = Color3.fromRGB(9, 7, 5),
        ["Color Stroke"] = Color3.fromRGB(133, 104, 42),
        ["Color Theme"] = Color3.fromRGB(205, 160, 65),
        ["Color Text"] = Color3.fromRGB(240, 240, 250),
        ["Color Dark Text"] = Color3.fromRGB(233, 200, 128),
        ["Color Element"] = Color3.fromRGB(16, 12, 5),
        ["Color Element Stroke"] = Color3.fromRGB(92, 72, 29)
    }
    redzlib.Themes.Solar = {
        ["Color Hub 1"] = ColorSequence.new(Color3.fromRGB(14, 11, 3), Color3.fromRGB(28, 23, 7)),
        ["Color Hub 2"] = Color3.fromRGB(11, 9, 5),
        ["Color Stroke"] = Color3.fromRGB(165, 139, 42),
        ["Color Theme"] = Color3.fromRGB(255, 215, 65),
        ["Color Text"] = Color3.fromRGB(240, 240, 250),
        ["Color Dark Text"] = Color3.fromRGB(255, 241, 128),
        ["Color Element"] = Color3.fromRGB(20, 17, 5),
        ["Color Element Stroke"] = Color3.fromRGB(114, 96, 29)
    }
    redzlib.Themes.Champagne = {
        ["Color Hub 1"] = ColorSequence.new(Color3.fromRGB(12, 10, 7), Color3.fromRGB(24, 20, 15)),
        ["Color Hub 2"] = Color3.fromRGB(9, 8, 6),
        ["Color Stroke"] = Color3.fromRGB(143, 123, 94),
        ["Color Theme"] = Color3.fromRGB(220, 190, 145),
        ["Color Text"] = Color3.fromRGB(240, 240, 250),
        ["Color Dark Text"] = Color3.fromRGB(245, 222, 188),
        ["Color Element"] = Color3.fromRGB(17, 15, 11),
        ["Color Element Stroke"] = Color3.fromRGB(99, 85, 65)
    }
    redzlib.Themes.SunsetOrange = {
        ["Color Hub 1"] = ColorSequence.new(Color3.fromRGB(14, 6, 3), Color3.fromRGB(28, 13, 5)),
        ["Color Hub 2"] = Color3.fromRGB(11, 5, 5),
        ["Color Stroke"] = Color3.fromRGB(165, 81, 26),
        ["Color Theme"] = Color3.fromRGB(255, 125, 40),
        ["Color Text"] = Color3.fromRGB(240, 240, 250),
        ["Color Dark Text"] = Color3.fromRGB(255, 173, 110),
        ["Color Element"] = Color3.fromRGB(20, 10, 5),
        ["Color Element Stroke"] = Color3.fromRGB(114, 56, 18)
    }
    redzlib.Themes.Tangerine = {
        ["Color Hub 1"] = ColorSequence.new(Color3.fromRGB(14, 8, 3), Color3.fromRGB(28, 17, 5)),
        ["Color Hub 2"] = Color3.fromRGB(11, 6, 5),
        ["Color Stroke"] = Color3.fromRGB(165, 100, 22),
        ["Color Theme"] = Color3.fromRGB(255, 155, 35),
        ["Color Text"] = Color3.fromRGB(240, 240, 250),
        ["Color Dark Text"] = Color3.fromRGB(255, 196, 106),
        ["Color Element"] = Color3.fromRGB(20, 12, 5),
        ["Color Element Stroke"] = Color3.fromRGB(114, 69, 15)
    }
    redzlib.Themes.Flame = {
        ["Color Hub 1"] = ColorSequence.new(Color3.fromRGB(14, 4, 3), Color3.fromRGB(28, 8, 5)),
        ["Color Hub 2"] = Color3.fromRGB(11, 5, 5),
        ["Color Stroke"] = Color3.fromRGB(165, 48, 16),
        ["Color Theme"] = Color3.fromRGB(255, 75, 25),
        ["Color Text"] = Color3.fromRGB(240, 240, 250),
        ["Color Dark Text"] = Color3.fromRGB(255, 136, 98),
        ["Color Element"] = Color3.fromRGB(20, 6, 5),
        ["Color Element Stroke"] = Color3.fromRGB(114, 33, 11)
    }
    redzlib.Themes.Coral = {
        ["Color Hub 1"] = ColorSequence.new(Color3.fromRGB(14, 6, 5), Color3.fromRGB(28, 12, 11)),
        ["Color Hub 2"] = Color3.fromRGB(11, 5, 5),
        ["Color Stroke"] = Color3.fromRGB(165, 71, 65),
        ["Color Theme"] = Color3.fromRGB(255, 110, 100),
        ["Color Text"] = Color3.fromRGB(240, 240, 250),
        ["Color Dark Text"] = Color3.fromRGB(255, 162, 155),
        ["Color Element"] = Color3.fromRGB(20, 8, 8),
        ["Color Element Stroke"] = Color3.fromRGB(114, 49, 45)
    }
    redzlib.Themes.Copper = {
        ["Color Hub 1"] = ColorSequence.new(Color3.fromRGB(10, 5, 3), Color3.fromRGB(20, 11, 7)),
        ["Color Hub 2"] = Color3.fromRGB(8, 5, 5),
        ["Color Stroke"] = Color3.fromRGB(123, 65, 42),
        ["Color Theme"] = Color3.fromRGB(190, 100, 65),
        ["Color Text"] = Color3.fromRGB(240, 240, 250),
        ["Color Dark Text"] = Color3.fromRGB(222, 155, 128),
        ["Color Element"] = Color3.fromRGB(15, 8, 5),
        ["Color Element Stroke"] = Color3.fromRGB(85, 45, 29)
    }
    redzlib.Themes.IceWhite = {
        ["Color Hub 1"] = ColorSequence.new(Color3.fromRGB(9, 11, 14), Color3.fromRGB(19, 23, 28)),
        ["Color Hub 2"] = Color3.fromRGB(7, 9, 11),
        ["Color Stroke"] = Color3.fromRGB(113, 139, 165),
        ["Color Theme"] = Color3.fromRGB(175, 215, 255),
        ["Color Text"] = Color3.fromRGB(240, 240, 250),
        ["Color Dark Text"] = Color3.fromRGB(211, 241, 255),
        ["Color Element"] = Color3.fromRGB(14, 17, 20),
        ["Color Element Stroke"] = Color3.fromRGB(78, 96, 114)
    }
    redzlib.Themes.Monochrome = {
        ["Color Hub 1"] = ColorSequence.new(Color3.fromRGB(10, 10, 11), Color3.fromRGB(20, 20, 22)),
        ["Color Hub 2"] = Color3.fromRGB(8, 8, 9),
        ["Color Stroke"] = Color3.fromRGB(120, 123, 130),
        ["Color Theme"] = Color3.fromRGB(185, 190, 200),
        ["Color Text"] = Color3.fromRGB(240, 240, 250),
        ["Color Dark Text"] = Color3.fromRGB(218, 222, 230),
        ["Color Element"] = Color3.fromRGB(14, 15, 16),
        ["Color Element Stroke"] = Color3.fromRGB(83, 85, 90)
    }
    redzlib.Themes.Carbon = {
        ["Color Hub 1"] = ColorSequence.new(Color3.fromRGB(6, 6, 7), Color3.fromRGB(12, 13, 15)),
        ["Color Hub 2"] = Color3.fromRGB(5, 5, 6),
        ["Color Stroke"] = Color3.fromRGB(71, 81, 94),
        ["Color Theme"] = Color3.fromRGB(110, 125, 145),
        ["Color Text"] = Color3.fromRGB(240, 240, 250),
        ["Color Dark Text"] = Color3.fromRGB(162, 173, 188),
        ["Color Element"] = Color3.fromRGB(8, 10, 11),
        ["Color Element Stroke"] = Color3.fromRGB(49, 56, 65)
    }
    redzlib.Themes.Cyber = {
        ["Color Hub 1"] = ColorSequence.new(Color3.fromRGB(3, 12, 14), Color3.fromRGB(5, 24, 28)),
        ["Color Hub 2"] = Color3.fromRGB(5, 9, 11),
        ["Color Stroke"] = Color3.fromRGB(5, 143, 165),
        ["Color Theme"] = Color3.fromRGB(0, 220, 255),
        ["Color Text"] = Color3.fromRGB(240, 240, 250),
        ["Color Dark Text"] = Color3.fromRGB(80, 245, 255),
        ["Color Element"] = Color3.fromRGB(5, 17, 20),
        ["Color Element Stroke"] = Color3.fromRGB(5, 99, 114)
    }
    redzlib.Themes.Void = {
        ["Color Hub 1"] = ColorSequence.new(Color3.fromRGB(7, 5, 11), Color3.fromRGB(15, 10, 23)),
        ["Color Hub 2"] = Color3.fromRGB(6, 5, 9),
        ["Color Stroke"] = Color3.fromRGB(94, 61, 136),
        ["Color Theme"] = Color3.fromRGB(145, 95, 210),
        ["Color Text"] = Color3.fromRGB(240, 240, 250),
        ["Color Dark Text"] = Color3.fromRGB(188, 151, 237),
        ["Color Element"] = Color3.fromRGB(11, 7, 16),
        ["Color Element Stroke"] = Color3.fromRGB(65, 42, 94)
    }
    redzlib.Themes.Galaxy = {
        ["Color Hub 1"] = ColorSequence.new(Color3.fromRGB(5, 4, 13), Color3.fromRGB(11, 8, 26)),
        ["Color Hub 2"] = Color3.fromRGB(5, 5, 10),
        ["Color Stroke"] = Color3.fromRGB(65, 52, 156),
        ["Color Theme"] = Color3.fromRGB(100, 80, 240),
        ["Color Text"] = Color3.fromRGB(240, 240, 250),
        ["Color Dark Text"] = Color3.fromRGB(155, 140, 255),
        ["Color Element"] = Color3.fromRGB(8, 6, 19),
        ["Color Element Stroke"] = Color3.fromRGB(45, 36, 108)
    }
    redzlib.Themes.Lavender = {
        ["Color Hub 1"] = ColorSequence.new(Color3.fromRGB(9, 7, 12), Color3.fromRGB(18, 15, 25)),
        ["Color Hub 2"] = Color3.fromRGB(7, 6, 10),
        ["Color Stroke"] = Color3.fromRGB(110, 94, 149),
        ["Color Theme"] = Color3.fromRGB(170, 145, 230),
        ["Color Text"] = Color3.fromRGB(240, 240, 250),
        ["Color Dark Text"] = Color3.fromRGB(207, 188, 252),
        ["Color Element"] = Color3.fromRGB(13, 11, 18),
        ["Color Element Stroke"] = Color3.fromRGB(76, 65, 103)
    }
    redzlib.Themes.Turquoise = {
        ["Color Hub 1"] = ColorSequence.new(Color3.fromRGB(3, 11, 11), Color3.fromRGB(5, 23, 22)),
        ["Color Hub 2"] = Color3.fromRGB(5, 9, 9),
        ["Color Stroke"] = Color3.fromRGB(26, 136, 133),
        ["Color Theme"] = Color3.fromRGB(40, 210, 205),
        ["Color Text"] = Color3.fromRGB(240, 240, 250),
        ["Color Dark Text"] = Color3.fromRGB(110, 237, 233),
        ["Color Element"] = Color3.fromRGB(5, 16, 16),
        ["Color Element Stroke"] = Color3.fromRGB(18, 94, 92)
    }
    redzlib.Themes.Coffee = {
        ["Color Hub 1"] = ColorSequence.new(Color3.fromRGB(9, 6, 4), Color3.fromRGB(18, 13, 8)),
        ["Color Hub 2"] = Color3.fromRGB(7, 5, 5),
        ["Color Stroke"] = Color3.fromRGB(110, 78, 52),
        ["Color Theme"] = Color3.fromRGB(170, 120, 80),
        ["Color Text"] = Color3.fromRGB(240, 240, 250),
        ["Color Dark Text"] = Color3.fromRGB(207, 170, 140),
        ["Color Element"] = Color3.fromRGB(13, 9, 6),
        ["Color Element Stroke"] = Color3.fromRGB(76, 54, 36)
    }
    redzlib.Themes.Cherry = {
        ["Color Hub 1"] = ColorSequence.new(Color3.fromRGB(12, 3, 7), Color3.fromRGB(25, 7, 14)),
        ["Color Hub 2"] = Color3.fromRGB(10, 5, 5),
        ["Color Stroke"] = Color3.fromRGB(152, 42, 84),
        ["Color Theme"] = Color3.fromRGB(235, 65, 130),
        ["Color Text"] = Color3.fromRGB(240, 240, 250),
        ["Color Dark Text"] = Color3.fromRGB(255, 128, 177),
        ["Color Element"] = Color3.fromRGB(18, 5, 10),
        ["Color Element Stroke"] = Color3.fromRGB(105, 29, 58)
    }
    redzlib.Themes.Light = {
        ["Color Hub 1"] = ColorSequence.new(Color3.fromRGB(4, 7, 12), Color3.fromRGB(9, 14, 24)),
        ["Color Hub 2"] = Color3.fromRGB(5, 5, 9),
        ["Color Stroke"] = Color3.fromRGB(58, 84, 143),
        ["Color Theme"] = Color3.fromRGB(90, 130, 220),
        ["Color Text"] = Color3.fromRGB(240, 240, 250),
        ["Color Dark Text"] = Color3.fromRGB(147, 177, 245),
        ["Color Element"] = Color3.fromRGB(7, 10, 17),
        ["Color Element Stroke"] = Color3.fromRGB(40, 58, 99)
    }
    redzlib.Themes.Rainbow = {
        ["Color Hub 1"] = ColorSequence.new(Color3.fromRGB(11, 4, 14), Color3.fromRGB(22, 8, 28)),
        ["Color Hub 2"] = Color3.fromRGB(9, 5, 11),
        ["Color Stroke"] = Color3.fromRGB(130, 52, 165),
        ["Color Theme"] = Color3.fromRGB(200, 80, 255),
        ["Color Text"] = Color3.fromRGB(240, 240, 250),
        ["Color Dark Text"] = Color3.fromRGB(230, 140, 255),
        ["Color Element"] = Color3.fromRGB(16, 6, 20),
        ["Color Element Stroke"] = Color3.fromRGB(90, 36, 114)
    }

    redzlib.Themes.NeonPurple = {
        ["Color Hub 1"] = ColorSequence.new(Color3.fromRGB(13, 5, 22), Color3.fromRGB(8, 3, 14)),
        ["Color Hub 2"] = Color3.fromRGB(13, 5, 22),
        ["Color Stroke"] = Color3.fromRGB(129, 45, 178),
        ["Color Theme"] = Color3.fromRGB(207, 72, 255),
        ["Color Text"] = Color3.fromRGB(240, 240, 250),
        ["Color Dark Text"] = Color3.fromRGB(208, 121, 255),
        ["Color Element"] = Color3.fromRGB(19, 9, 30),
        ["Color Element Stroke"] = Color3.fromRGB(101, 35, 140)
    }
    redzlib.Themes.Violet = {
        ["Color Hub 1"] = ColorSequence.new(Color3.fromRGB(12, 6, 20), Color3.fromRGB(7, 3, 13)),
        ["Color Hub 2"] = Color3.fromRGB(12, 6, 20),
        ["Color Stroke"] = Color3.fromRGB(94, 45, 154),
        ["Color Theme"] = Color3.fromRGB(151, 72, 246),
        ["Color Text"] = Color3.fromRGB(240, 240, 250),
        ["Color Dark Text"] = Color3.fromRGB(172, 121, 233),
        ["Color Element"] = Color3.fromRGB(18, 10, 28),
        ["Color Element Stroke"] = Color3.fromRGB(74, 35, 121)
    }
    redzlib.Themes.Amethyst = {
        ["Color Hub 1"] = ColorSequence.new(Color3.fromRGB(17, 9, 24), Color3.fromRGB(11, 5, 15)),
        ["Color Hub 2"] = Color3.fromRGB(17, 9, 24),
        ["Color Stroke"] = Color3.fromRGB(108, 66, 143),
        ["Color Theme"] = Color3.fromRGB(173, 106, 229),
        ["Color Text"] = Color3.fromRGB(240, 240, 250),
        ["Color Dark Text"] = Color3.fromRGB(186, 143, 222),
        ["Color Element"] = Color3.fromRGB(24, 14, 33),
        ["Color Element Stroke"] = Color3.fromRGB(85, 52, 112)
    }
    redzlib.Themes.ElectricPink = {
        ["Color Hub 1"] = ColorSequence.new(Color3.fromRGB(20, 5, 14), Color3.fromRGB(13, 3, 9)),
        ["Color Hub 2"] = Color3.fromRGB(20, 5, 14),
        ["Color Stroke"] = Color3.fromRGB(178, 24, 125),
        ["Color Theme"] = Color3.fromRGB(255, 39, 201),
        ["Color Text"] = Color3.fromRGB(240, 240, 250),
        ["Color Dark Text"] = Color3.fromRGB(255, 100, 204),
        ["Color Element"] = Color3.fromRGB(28, 9, 20),
        ["Color Element Stroke"] = Color3.fromRGB(140, 19, 99)
    }
    redzlib.Themes.Magenta = {
        ["Color Hub 1"] = ColorSequence.new(Color3.fromRGB(18, 5, 15), Color3.fromRGB(11, 3, 9)),
        ["Color Hub 2"] = Color3.fromRGB(18, 5, 15),
        ["Color Stroke"] = Color3.fromRGB(154, 21, 133),
        ["Color Theme"] = Color3.fromRGB(246, 33, 212),
        ["Color Text"] = Color3.fromRGB(240, 240, 250),
        ["Color Dark Text"] = Color3.fromRGB(233, 96, 211),
        ["Color Element"] = Color3.fromRGB(25, 9, 21),
        ["Color Element Stroke"] = Color3.fromRGB(121, 16, 104)
    }
    redzlib.Themes.Fuchsia = {
        ["Color Hub 1"] = ColorSequence.new(Color3.fromRGB(20, 5, 17), Color3.fromRGB(13, 3, 11)),
        ["Color Hub 2"] = Color3.fromRGB(20, 5, 17),
        ["Color Stroke"] = Color3.fromRGB(171, 31, 147),
        ["Color Theme"] = Color3.fromRGB(255, 50, 235),
        ["Color Text"] = Color3.fromRGB(240, 240, 250),
        ["Color Dark Text"] = Color3.fromRGB(251, 107, 226),
        ["Color Element"] = Color3.fromRGB(28, 9, 24),
        ["Color Element Stroke"] = Color3.fromRGB(134, 24, 115)
    }
    redzlib.Themes.RoseGold = {
        ["Color Hub 1"] = ColorSequence.new(Color3.fromRGB(18, 10, 12), Color3.fromRGB(11, 6, 7)),
        ["Color Hub 2"] = Color3.fromRGB(18, 10, 12),
        ["Color Stroke"] = Color3.fromRGB(143, 87, 94),
        ["Color Theme"] = Color3.fromRGB(229, 140, 151),
        ["Color Text"] = Color3.fromRGB(240, 240, 250),
        ["Color Dark Text"] = Color3.fromRGB(222, 165, 172),
        ["Color Element"] = Color3.fromRGB(25, 15, 18),
        ["Color Element Stroke"] = Color3.fromRGB(112, 68, 74)
    }
    redzlib.Themes.Peach = {
        ["Color Hub 1"] = ColorSequence.new(Color3.fromRGB(20, 10, 8), Color3.fromRGB(13, 6, 5)),
        ["Color Hub 2"] = Color3.fromRGB(20, 10, 8),
        ["Color Stroke"] = Color3.fromRGB(178, 108, 87),
        ["Color Theme"] = Color3.fromRGB(255, 173, 140),
        ["Color Text"] = Color3.fromRGB(240, 240, 250),
        ["Color Dark Text"] = Color3.fromRGB(255, 186, 165),
        ["Color Element"] = Color3.fromRGB(28, 15, 13),
        ["Color Element Stroke"] = Color3.fromRGB(140, 85, 68)
    }
    redzlib.Themes.Salmon = {
        ["Color Hub 1"] = ColorSequence.new(Color3.fromRGB(19, 7, 7), Color3.fromRGB(12, 4, 4)),
        ["Color Hub 2"] = Color3.fromRGB(19, 7, 7),
        ["Color Stroke"] = Color3.fromRGB(171, 73, 70),
        ["Color Theme"] = Color3.fromRGB(255, 117, 112),
        ["Color Text"] = Color3.fromRGB(240, 240, 250),
        ["Color Dark Text"] = Color3.fromRGB(251, 150, 147),
        ["Color Element"] = Color3.fromRGB(26, 11, 11),
        ["Color Element Stroke"] = Color3.fromRGB(134, 57, 55)
    }
    redzlib.Themes.Burgundy = {
        ["Color Hub 1"] = ColorSequence.new(Color3.fromRGB(14, 4, 8), Color3.fromRGB(9, 2, 5)),
        ["Color Hub 2"] = Color3.fromRGB(14, 4, 8),
        ["Color Stroke"] = Color3.fromRGB(101, 17, 42),
        ["Color Theme"] = Color3.fromRGB(162, 28, 67),
        ["Color Text"] = Color3.fromRGB(240, 240, 250),
        ["Color Dark Text"] = Color3.fromRGB(179, 93, 118),
        ["Color Element"] = Color3.fromRGB(20, 8, 13),
        ["Color Element Stroke"] = Color3.fromRGB(79, 13, 33)
    }
    redzlib.Themes.Wine = {
        ["Color Hub 1"] = ColorSequence.new(Color3.fromRGB(12, 4, 8), Color3.fromRGB(7, 2, 5)),
        ["Color Hub 2"] = Color3.fromRGB(12, 4, 8),
        ["Color Stroke"] = Color3.fromRGB(84, 17, 38),
        ["Color Theme"] = Color3.fromRGB(134, 28, 61),
        ["Color Text"] = Color3.fromRGB(240, 240, 250),
        ["Color Dark Text"] = Color3.fromRGB(161, 93, 114),
        ["Color Element"] = Color3.fromRGB(18, 8, 13),
        ["Color Element Stroke"] = Color3.fromRGB(66, 13, 30)
    }
    redzlib.Themes.Crimson = {
        ["Color Hub 1"] = ColorSequence.new(Color3.fromRGB(16, 4, 6), Color3.fromRGB(10, 2, 3)),
        ["Color Hub 2"] = Color3.fromRGB(16, 4, 6),
        ["Color Stroke"] = Color3.fromRGB(147, 21, 35),
        ["Color Theme"] = Color3.fromRGB(235, 33, 56),
        ["Color Text"] = Color3.fromRGB(240, 240, 250),
        ["Color Dark Text"] = Color3.fromRGB(226, 96, 111),
        ["Color Element"] = Color3.fromRGB(23, 8, 10),
        ["Color Element Stroke"] = Color3.fromRGB(115, 16, 27)
    }
    redzlib.Themes.AmberGlow = {
        ["Color Hub 1"] = ColorSequence.new(Color3.fromRGB(18, 11, 4), Color3.fromRGB(11, 7, 2)),
        ["Color Hub 2"] = Color3.fromRGB(18, 11, 4),
        ["Color Stroke"] = Color3.fromRGB(168, 115, 24),
        ["Color Theme"] = Color3.fromRGB(255, 184, 39),
        ["Color Text"] = Color3.fromRGB(240, 240, 250),
        ["Color Dark Text"] = Color3.fromRGB(247, 193, 100),
        ["Color Element"] = Color3.fromRGB(25, 16, 8),
        ["Color Element Stroke"] = Color3.fromRGB(132, 90, 19)
    }
    redzlib.Themes.Lemon = {
        ["Color Hub 1"] = ColorSequence.new(Color3.fromRGB(18, 16, 4), Color3.fromRGB(11, 10, 2)),
        ["Color Hub 2"] = Color3.fromRGB(18, 16, 4),
        ["Color Stroke"] = Color3.fromRGB(161, 154, 31),
        ["Color Theme"] = Color3.fromRGB(255, 246, 50),
        ["Color Text"] = Color3.fromRGB(240, 240, 250),
        ["Color Dark Text"] = Color3.fromRGB(240, 233, 107),
        ["Color Element"] = Color3.fromRGB(25, 23, 8),
        ["Color Element Stroke"] = Color3.fromRGB(126, 121, 24)
    }
    redzlib.Themes.Lime = {
        ["Color Hub 1"] = ColorSequence.new(Color3.fromRGB(10, 16, 4), Color3.fromRGB(6, 10, 2)),
        ["Color Hub 2"] = Color3.fromRGB(10, 16, 4),
        ["Color Stroke"] = Color3.fromRGB(105, 161, 24),
        ["Color Theme"] = Color3.fromRGB(168, 255, 39),
        ["Color Text"] = Color3.fromRGB(240, 240, 250),
        ["Color Dark Text"] = Color3.fromRGB(183, 240, 100),
        ["Color Element"] = Color3.fromRGB(15, 23, 8),
        ["Color Element Stroke"] = Color3.fromRGB(82, 126, 19)
    }
    redzlib.Themes.NeonLime = {
        ["Color Hub 1"] = ColorSequence.new(Color3.fromRGB(7, 18, 4), Color3.fromRGB(4, 11, 2)),
        ["Color Hub 2"] = Color3.fromRGB(7, 18, 4),
        ["Color Stroke"] = Color3.fromRGB(70, 178, 24),
        ["Color Theme"] = Color3.fromRGB(112, 255, 39),
        ["Color Text"] = Color3.fromRGB(240, 240, 250),
        ["Color Dark Text"] = Color3.fromRGB(147, 255, 100),
        ["Color Element"] = Color3.fromRGB(11, 25, 8),
        ["Color Element Stroke"] = Color3.fromRGB(55, 140, 19)
    }
    redzlib.Themes.Jade = {
        ["Color Hub 1"] = ColorSequence.new(Color3.fromRGB(5, 15, 10), Color3.fromRGB(3, 9, 6)),
        ["Color Hub 2"] = Color3.fromRGB(5, 15, 10),
        ["Color Stroke"] = Color3.fromRGB(21, 125, 80),
        ["Color Theme"] = Color3.fromRGB(33, 201, 128),
        ["Color Text"] = Color3.fromRGB(240, 240, 250),
        ["Color Dark Text"] = Color3.fromRGB(96, 204, 157),
        ["Color Element"] = Color3.fromRGB(9, 21, 15),
        ["Color Element Stroke"] = Color3.fromRGB(16, 99, 63)
    }
    redzlib.Themes.Olive = {
        ["Color Hub 1"] = ColorSequence.new(Color3.fromRGB(12, 13, 5), Color3.fromRGB(7, 8, 3)),
        ["Color Hub 2"] = Color3.fromRGB(12, 13, 5),
        ["Color Stroke"] = Color3.fromRGB(101, 112, 35),
        ["Color Theme"] = Color3.fromRGB(162, 179, 56),
        ["Color Text"] = Color3.fromRGB(240, 240, 250),
        ["Color Dark Text"] = Color3.fromRGB(179, 190, 111),
        ["Color Element"] = Color3.fromRGB(18, 19, 9),
        ["Color Element Stroke"] = Color3.fromRGB(79, 88, 27)
    }
    redzlib.Themes.Teal = {
        ["Color Hub 1"] = ColorSequence.new(Color3.fromRGB(5, 14, 14), Color3.fromRGB(3, 9, 9)),
        ["Color Hub 2"] = Color3.fromRGB(5, 14, 14),
        ["Color Stroke"] = Color3.fromRGB(17, 129, 122),
        ["Color Theme"] = Color3.fromRGB(28, 207, 196),
        ["Color Text"] = Color3.fromRGB(240, 240, 250),
        ["Color Dark Text"] = Color3.fromRGB(93, 208, 201),
        ["Color Element"] = Color3.fromRGB(9, 20, 20),
        ["Color Element Stroke"] = Color3.fromRGB(13, 101, 96)
    }
    redzlib.Themes.Aqua = {
        ["Color Hub 1"] = ColorSequence.new(Color3.fromRGB(4, 16, 17), Color3.fromRGB(2, 10, 11)),
        ["Color Hub 2"] = Color3.fromRGB(4, 16, 17),
        ["Color Stroke"] = Color3.fromRGB(21, 154, 154),
        ["Color Theme"] = Color3.fromRGB(33, 246, 246),
        ["Color Text"] = Color3.fromRGB(240, 240, 250),
        ["Color Dark Text"] = Color3.fromRGB(96, 233, 233),
        ["Color Element"] = Color3.fromRGB(8, 23, 24),
        ["Color Element Stroke"] = Color3.fromRGB(16, 121, 121)
    }
    redzlib.Themes.Cyan = {
        ["Color Hub 1"] = ColorSequence.new(Color3.fromRGB(4, 14, 20), Color3.fromRGB(2, 9, 13)),
        ["Color Hub 2"] = Color3.fromRGB(4, 14, 20),
        ["Color Stroke"] = Color3.fromRGB(14, 147, 178),
        ["Color Theme"] = Color3.fromRGB(22, 235, 255),
        ["Color Text"] = Color3.fromRGB(240, 240, 250),
        ["Color Dark Text"] = Color3.fromRGB(89, 226, 255),
        ["Color Element"] = Color3.fromRGB(8, 20, 28),
        ["Color Element Stroke"] = Color3.fromRGB(11, 115, 140)
    }
    redzlib.Themes.IceCyan = {
        ["Color Hub 1"] = ColorSequence.new(Color3.fromRGB(8, 16, 20), Color3.fromRGB(5, 10, 13)),
        ["Color Hub 2"] = Color3.fromRGB(8, 16, 20),
        ["Color Stroke"] = Color3.fromRGB(84, 164, 178),
        ["Color Theme"] = Color3.fromRGB(134, 255, 255),
        ["Color Text"] = Color3.fromRGB(240, 240, 250),
        ["Color Dark Text"] = Color3.fromRGB(161, 244, 255),
        ["Color Element"] = Color3.fromRGB(13, 23, 28),
        ["Color Element Stroke"] = Color3.fromRGB(66, 129, 140)
    }
    redzlib.Themes.RoyalBlue = {
        ["Color Hub 1"] = ColorSequence.new(Color3.fromRGB(5, 7, 17), Color3.fromRGB(3, 4, 11)),
        ["Color Hub 2"] = Color3.fromRGB(5, 7, 17),
        ["Color Stroke"] = Color3.fromRGB(38, 56, 161),
        ["Color Theme"] = Color3.fromRGB(61, 89, 255),
        ["Color Text"] = Color3.fromRGB(240, 240, 250),
        ["Color Dark Text"] = Color3.fromRGB(114, 132, 240),
        ["Color Element"] = Color3.fromRGB(9, 11, 24),
        ["Color Element Stroke"] = Color3.fromRGB(30, 44, 126)
    }
    redzlib.Themes.Denim = {
        ["Color Hub 1"] = ColorSequence.new(Color3.fromRGB(5, 11, 18), Color3.fromRGB(3, 7, 11)),
        ["Color Hub 2"] = Color3.fromRGB(5, 11, 18),
        ["Color Stroke"] = Color3.fromRGB(31, 73, 122),
        ["Color Theme"] = Color3.fromRGB(50, 117, 196),
        ["Color Text"] = Color3.fromRGB(240, 240, 250),
        ["Color Dark Text"] = Color3.fromRGB(107, 150, 201),
        ["Color Element"] = Color3.fromRGB(9, 16, 25),
        ["Color Element Stroke"] = Color3.fromRGB(24, 57, 96)
    }
    redzlib.Themes.Indigo = {
        ["Color Hub 1"] = ColorSequence.new(Color3.fromRGB(8, 6, 18), Color3.fromRGB(5, 3, 11)),
        ["Color Hub 2"] = Color3.fromRGB(8, 6, 18),
        ["Color Stroke"] = Color3.fromRGB(56, 42, 125),
        ["Color Theme"] = Color3.fromRGB(89, 67, 201),
        ["Color Text"] = Color3.fromRGB(240, 240, 250),
        ["Color Dark Text"] = Color3.fromRGB(132, 118, 204),
        ["Color Element"] = Color3.fromRGB(13, 10, 25),
        ["Color Element Stroke"] = Color3.fromRGB(44, 33, 99)
    }
    redzlib.Themes.Periwinkle = {
        ["Color Hub 1"] = ColorSequence.new(Color3.fromRGB(10, 12, 22), Color3.fromRGB(6, 7, 14)),
        ["Color Hub 2"] = Color3.fromRGB(10, 12, 22),
        ["Color Stroke"] = Color3.fromRGB(94, 105, 178),
        ["Color Theme"] = Color3.fromRGB(151, 168, 255),
        ["Color Text"] = Color3.fromRGB(240, 240, 250),
        ["Color Dark Text"] = Color3.fromRGB(172, 183, 255),
        ["Color Element"] = Color3.fromRGB(15, 18, 30),
        ["Color Element Stroke"] = Color3.fromRGB(74, 82, 140)
    }
    redzlib.Themes.Silver = {
        ["Color Hub 1"] = ColorSequence.new(Color3.fromRGB(11, 12, 15), Color3.fromRGB(7, 7, 9)),
        ["Color Hub 2"] = Color3.fromRGB(11, 12, 15),
        ["Color Stroke"] = Color3.fromRGB(118, 125, 136),
        ["Color Theme"] = Color3.fromRGB(190, 201, 218),
        ["Color Text"] = Color3.fromRGB(240, 240, 250),
        ["Color Dark Text"] = Color3.fromRGB(197, 204, 215),
        ["Color Element"] = Color3.fromRGB(16, 18, 21),
        ["Color Element Stroke"] = Color3.fromRGB(93, 99, 107)
    }
    redzlib.Themes.Slate = {
        ["Color Hub 1"] = ColorSequence.new(Color3.fromRGB(8, 10, 14), Color3.fromRGB(5, 6, 9)),
        ["Color Hub 2"] = Color3.fromRGB(8, 10, 14),
        ["Color Stroke"] = Color3.fromRGB(70, 84, 101),
        ["Color Theme"] = Color3.fromRGB(112, 134, 162),
        ["Color Text"] = Color3.fromRGB(240, 240, 250),
        ["Color Dark Text"] = Color3.fromRGB(147, 161, 179),
        ["Color Element"] = Color3.fromRGB(13, 15, 20),
        ["Color Element Stroke"] = Color3.fromRGB(55, 66, 79)
    }

    redzlib.Themes.NeonGold = {
        ["Color Hub 1"] = ColorSequence.new(Color3.fromRGB(22, 16, 3), Color3.fromRGB(14, 10, 2)),
        ["Color Hub 2"] = Color3.fromRGB(22, 16, 3),
        ["Color Stroke"] = Color3.fromRGB(170, 125, 25),
        ["Color Theme"] = Color3.fromRGB(255, 210, 45),
        ["Color Text"] = Color3.fromRGB(240, 240, 250),
        ["Color Dark Text"] = Color3.fromRGB(255, 225, 120),
        ["Color Element"] = Color3.fromRGB(27, 20, 4),
        ["Color Element Stroke"] = Color3.fromRGB(95, 70, 14)
    }
    redzlib.Themes.ArcticMint = {
        ["Color Hub 1"] = ColorSequence.new(Color3.fromRGB(5, 17, 15), Color3.fromRGB(10, 28, 25)),
        ["Color Hub 2"] = Color3.fromRGB(5, 17, 15),
        ["Color Stroke"] = Color3.fromRGB(65, 170, 145),
        ["Color Theme"] = Color3.fromRGB(105, 255, 210),
        ["Color Text"] = Color3.fromRGB(240, 240, 250),
        ["Color Dark Text"] = Color3.fromRGB(165, 255, 225),
        ["Color Element"] = Color3.fromRGB(8, 22, 20),
        ["Color Element Stroke"] = Color3.fromRGB(35, 95, 80)
    }

local function VerifyTheme(Theme)

    for name in pairs(redzlib.Themes) do

        if name == Theme then return true end

    end

    return false

end

local function GetColor(Instance)
    if not Instance then return "" end
    if Instance:IsA("Frame") or Instance:IsA("TextButton") or Instance:IsA("ImageButton") then
        return "BackgroundColor3"
    elseif Instance:IsA("ImageLabel") then
        return "ImageColor3"
    elseif Instance:IsA("TextLabel") or Instance:IsA("TextBox") then
        return "TextColor3"
    elseif Instance:IsA("UIStroke") then
        return "Color"
    end
    return ""
end

-- [Lyra Plus] TEMA NATAL 🎄
redzlib.Themes.Natal = {
    ["Color Hub 1"] = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(8, 22, 14)),
        ColorSequenceKeypoint.new(0.5, Color3.fromRGB(30, 10, 14)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(8, 22, 14))
    }),
    ["Color Hub 2"] = Color3.fromRGB(10, 18, 13),
    ["Color Stroke"] = Color3.fromRGB(170, 35, 45),
    ["Color Theme"] = Color3.fromRGB(225, 45, 60),
    ["Color Text"] = Color3.fromRGB(250, 248, 245),
    ["Color Dark Text"] = Color3.fromRGB(255, 214, 120),
    ["Color Element"] = Color3.fromRGB(14, 26, 18),
    ["Color Element Stroke"] = Color3.fromRGB(35, 105, 60)
}
-- [Lyra Plus] ÉPOCAS: o visual troca sozinho pela data do aparelho.
--   1 a 25 de dezembro  -> Natal (vermelho e verde)
--   1 a 15 de janeiro   -> Ano Novo (azul e dourado, fogos, "Feliz Ano Novo!")
--   resto do ano        -> Roxo, as cores originais do hub
-- Só mudam as cores e a decoração; as funções ficam iguais.
redzlib.Themes.Roxo = {}
for key, value in pairs(redzlib.Themes.Cyberpunk) do redzlib.Themes.Roxo[key] = value end
redzlib.Themes["Ano Novo"] = {
    ["Color Hub 1"] = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(7, 10, 32)),
        ColorSequenceKeypoint.new(0.5, Color3.fromRGB(12, 15, 52)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(7, 10, 32))
    }),
    ["Color Hub 2"] = Color3.fromRGB(10, 14, 34),
    ["Color Stroke"] = Color3.fromRGB(48, 90, 200),
    ["Color Theme"] = Color3.fromRGB(60, 110, 235),
    ["Color Text"] = Color3.fromRGB(248, 249, 255),
    ["Color Dark Text"] = Color3.fromRGB(255, 214, 120),
    ["Color Element"] = Color3.fromRGB(12, 17, 42),
    ["Color Element Stroke"] = Color3.fromRGB(214, 160, 55)
}
local SeasonPalettes = {} -- cópia limpa: a cor personalizada altera a tabela do tema
for _, name in ipairs({"Natal", "Roxo", "Ano Novo"}) do
    SeasonPalettes[name] = {}
    for key, value in pairs(redzlib.Themes[name]) do SeasonPalettes[name][key] = value end
end
function redzlib:GetSeason(date)
    local mode = self.Save.SeasonMode
    if date == nil and SeasonPalettes[mode] then return mode end -- escolhido na mão no Lyra Studio
    date = date or os.date("*t")
    if date.month == 12 and date.day <= 25 then return "Natal" end
    if date.month == 1 and date.day <= 15 then return "Ano Novo" end
    return "Roxo"
end
redzlib._Season = redzlib:GetSeason()
redzlib.Save.Theme = redzlib._Season

local Theme = redzlib.Themes[redzlib.Save.Theme]

Settings.ToggleLook = redzlib.Save.ToggleLook or "Gota" -- desenho das toggles até a pessoa escolher outro
Settings.SliderLook = redzlib.Save.SliderLook or "Vidro" -- desenho dos sliders
-- como a página entra ao trocar de aba
redzlib.TabAnims = {"Deslizar", "Zoom", "Virar", "Cair", "Sanfona", "Dissolver"}
Settings.TabAnim = redzlib.Save.TabAnim or "Zoom"
Settings.TabPeek = redzlib.Save.TabPeek ~= false -- segurar a aba para espiar
Settings.GlassDrag = redzlib.Save.GlassDrag ~= false -- o vidro da aba segue o dedo
function redzlib:SetTabAnimation(name)
    if not table.find(redzlib.TabAnims, name) then return false end
    Settings.TabAnim = name
    redzlib.Save.TabAnim = name
    SaveJson("Lyra library V1.json", redzlib.Save)
    if redzlib._OnTabAnim then redzlib._OnTabAnim(name) end
    return true
end
function redzlib:GetTabAnimation() return Settings.TabAnim end

-- [Lyra Plus] cores do toggle estilo iOS. redzlib:SetToggleStyle("ios") = verde da Apple,
-- "theme" = cor do tema atual.
local function ToggleOnColor()
    if Settings.ToggleStyle == "theme" then return Theme["Color Theme"] end
    if redzlib._Season == "Ano Novo" and Theme == redzlib.Themes["Ano Novo"] then return Color3.fromRGB(64, 120, 245) end
    return Color3.fromRGB(52, 199, 89)
end
local function ToggleOffColor()
    return Color3.fromRGB(34, 36, 42)
end

-- [Lyra Plus] contorno de duas cores: esquerda na cor do tema (vermelho no Natal),
-- direita na cor dos elementos (verde no Natal). Fixo, sem animação.
function redzlib._TwoToneBorder()
    local left, right = Theme["Color Theme"], Theme["Color Element Stroke"]
    return ColorSequence.new({
        ColorSequenceKeypoint.new(0, left), ColorSequenceKeypoint.new(0.42, left),
        ColorSequenceKeypoint.new(0.58, right), ColorSequenceKeypoint.new(1, right)
    })
end
-- cria o contorno e registra: trocar de tema ou de cor repinta sozinho
function redzlib._TwoTone(parent, thickness)
    local stroke = Instance.new("UIStroke")
    stroke.Name = "LyraTwoTone"
    stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    stroke.Color = Color3.new(1, 1, 1)
    stroke.Thickness = thickness or 1.5
    stroke.Transparency = 0.3 -- parado fica calmo; ligado/tocado fica forte
    local gradient = Instance.new("UIGradient")
    gradient.Name = "LyraTwoToneGradient"
    gradient.Color = redzlib._TwoToneBorder()
    gradient.Parent = stroke
    InsertTheme(gradient, "TwoTone")
    stroke.Parent = parent
    return stroke
end
-- [Lyra Plus] borda de vidro líquido: a luz pega em cima e embaixo e some no meio
function redzlib._GlassRim(parent, thickness)
    local rim = Instance.new("UIStroke")
    rim.Name = "LyraGlassRim"
    rim.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    rim.Color = Color3.new(1, 1, 1)
    rim.Thickness = thickness or 1
    local light = Instance.new("UIGradient")
    light.Name = "Light"
    light.Rotation = 20
    light.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.2), NumberSequenceKeypoint.new(0.24, 0.62), NumberSequenceKeypoint.new(0.5, 0.86),
        NumberSequenceKeypoint.new(0.76, 0.66), NumberSequenceKeypoint.new(1, 0.28)
    })
    light.Parent = rim
    rim.Parent = parent
    return rim
end


local Connections, Connection = {}, redzlib.Connection

local function NewConnectionList(List)

    for _, CoName in ipairs(List) do

        local ConnectedFuncs, Connect = {}, {}

        Connection[CoName] = Connect

        Connections[CoName] = ConnectedFuncs

        Connect.Name = CoName

        function Connect:Connect(func)

            if type(func) == "function" then

                table.insert(ConnectedFuncs, func)

                local Connected = {Function = func, Connected = true}

                function Connected:Disconnect()

                    if self.Connected then

                        table.remove(ConnectedFuncs, table.find(ConnectedFuncs, self.Function))

                        self.Connected = false

                    end

                end

                return Connected

            end

        end

    end

end

function Connection:FireConnection(CoName, ...)

    local ConnectionTable = type(CoName) == "string" and Connections[CoName] or Connections[CoName.Name]

    for _, Func in pairs(ConnectionTable or {}) do

        task.spawn(Func, ...)

    end

end

NewConnectionList({"FlagsChanged", "ThemeChanged", "FileSaved", "ThemeChanging", "OptionAdded", "KeybindStateChanged", "ConfigLoaded", "LanguageChanged", "SeasonChanged"})

local GetFlag, SetFlag, CheckFlag

CheckFlag = function(Name) return type(Name) == "string" and Flags[Name] ~= nil end

GetFlag = function(Name) return type(Name) == "string" and Flags[Name] end

SetFlag = function(Flag, Value)

    if Flag and (Value ~= Flags[Flag] or type(Value) == "table") then

        Flags[Flag] = Value

        Connection:FireConnection("FlagsChanged", Flag, Value)

    end

end

local ScreenGui = Create("ScreenGui", CoreGui, {

    Name = "Lyra Library V16 Quantum Core", IgnoreGuiInset = true, ResetOnSpawn = false, ZIndexBehavior = Enum.ZIndexBehavior.Global

}, {Create("UIScale", {Scale = UIScale, Name = "Scale"})})

local ScreenFind = CoreGui:FindFirstChild(ScreenGui.Name)

if ScreenFind and ScreenFind ~= ScreenGui then ScreenFind:Destroy() end

local Funcs = {}

function Funcs:InsertCallback(tab, func)

    if type(func) == "function" then table.insert(tab, func) end

    return func

end

function Funcs:FireCallback(tab, ...)

    for _, v in ipairs(tab) do

        if type(v) == "function" then task.spawn(v, ...) end

    end

end

function Funcs:ToggleVisible(Obj, Bool)
    -- [Lyra Plus] antes, Visible(false) não escondia nada
    if Bool == nil then Obj.Visible = not Obj.Visible else Obj.Visible = Bool and true or false end
end

function Funcs:ToggleParent(Obj, Parent, Bool)

    if Bool ~= nil then Obj.Parent = Bool and Parent or nil

    else Obj.Parent = (not Obj.Parent) and Parent or nil end

end

function Funcs:GetCallback(Configs, index)

    local func = Configs[index] or Configs.Callback or function() end

    if type(func) == "table" then return ({function(Value) func[1][func[2]] = Value end}) end

    return {func}

end

local function AddEle(Name, Func) redzlib.Elements[Name] = Func end

local function Make(Ele, Instance, props, ...) 


return redzlib.Elements[Ele](Instance, props, ...) end

AddEle("Corner", function(parent, CornerRadius)

    return SetProps(Create("UICorner", parent, {CornerRadius = CornerRadius or UDim.new(0, 12)}))

end)

AddEle("Stroke", function(parent, props, ...)

    local args = {...}

    return InsertTheme(SetProps(Create("UIStroke", parent, {

        Color = args[1] or Theme["Color Stroke"], Thickness = args[2] or 1.5, ApplyStrokeMode = "Border"

    }), props), "Stroke")

end)

AddEle("Button", function(parent, props, ...)
    local args = {...}

    local New = InsertTheme(SetProps(Create("TextButton", parent, {
        Text = "",
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = Theme["Color Element"],
        AutoButtonColor = false,
        BackgroundTransparency = 0.25
    }), props), "Element")

    redzlib._TwoTone(New)
    Make("Corner", New)

    -- o realce ao passar o mouse entra suave, nao de uma vez
    New.MouseEnter:Connect(function()
        CreateTween({New, "BackgroundTransparency", 0.1, 0.16})
    end)

    New.MouseLeave:Connect(function()
        CreateTween({New, "BackgroundTransparency", 0.25, 0.16})
    end)

    local ButtonScale = Instance.new("UIScale")
    ButtonScale.Name = "LyraReusableButtonScale"
    ButtonScale.Scale = 1
    ButtonScale.Parent = New

    local ButtonPressTween
    local ButtonReleaseTween
    local ButtonHover = false
    local function PlayButtonScale(target, duration, style, direction)
        if ButtonPressTween then ButtonPressTween:Cancel() end
        if ButtonReleaseTween then ButtonReleaseTween:Cancel() end
        local tween = TweenService:Create(
            ButtonScale,
            TweenInfo.new(duration, style or Enum.EasingStyle.Quad, direction or Enum.EasingDirection.Out),
            {Scale = target}
        )
        if target < 1 then ButtonPressTween = tween else ButtonReleaseTween = tween end
        tween:Play()
        return tween
    end

    New.MouseEnter:Connect(function()
        ButtonHover = true
        TweenService:Create(New, TweenInfo.new(0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            BackgroundTransparency = 0.10
        }):Play()
        PlayButtonScale(1.025, 0.18, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
    end)
    New.MouseLeave:Connect(function()
        ButtonHover = false
        TweenService:Create(New, TweenInfo.new(0.20, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            BackgroundTransparency = 0.25
        }):Play()
        PlayButtonScale(1, 0.24, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
    end)

    local function PressButton()
        PlayButtonScale(0.965, 0.09, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
    end
    local function ReleaseButton()
        local release = PlayButtonScale(1.035, 0.20, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
        release.Completed:Connect(function()
            if New and New.Parent then
                PlayButtonScale(1, 0.13, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
            end
        end)
    end

    New.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            PressButton()
        end
    end)
    New.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            ReleaseButton()
        end
    end)

    if args[1] then
        New.Activated:Connect(args[1])
    end

    return New
end)

AddEle("Gradient", function(parent, props)

    return InsertTheme(SetProps(Create("UIGradient", parent, {Color = Theme["Color Hub 1"]}), props), "Gradient")

end)

-- ============================ ESTILOS DE TOGGLE ============================
-- Vidro, Gota, Ícone, Neon, Natal e Arcade. A pessoa escolhe no Lyra Studio, ou o script com
-- redzlib:SetToggleStyle("Gota"). Trocar o estilo repinta as toggles que já existem.
redzlib.ToggleLooks = {"Vidro", "Gota", "Ícone", "Neon", "Natal", "Arcade"}
local BuildToggle
do
    local WHITE, BLACK = Color3.new(1, 1, 1), Color3.new(0, 0, 0)
    local rgb = Color3.fromRGB
    local GREEN, BLUE, PURPLE, CYAN = rgb(52, 199, 89), rgb(50, 150, 255), rgb(165, 110, 255), rgb(40, 190, 215)
    local PINK, ORANGE, INDIGO, RED = rgb(255, 80, 150), rgb(255, 160, 40), rgb(112, 102, 240), rgb(255, 90, 60)
    -- palavra no nome da função -> desenho da bolinha e cor (a primeira que bater vale)
    local Words = {
        {"anti", "shield", GREEN}, {"prote", "shield", GREEN}, {"%f[%w]esp%f[%W]", "eye", CYAN}, {"visuali", "eye", CYAN}, {"%f[%w]view%f[%W]", "eye", CYAN},
        {"stalk", "eye", INDIGO}, {"spam", "message", PINK}, {"convite", "message", PINK}, {"bomba", "bomb", ORANGE}, {"seguir", "user", BLUE},
        {"orbit", "repeat", PURPLE}, {"gir", "refresh", PURPLE}, {"casa", "home", ORANGE}, {"bicicleta", "bike", BLUE}, {"r[^%w]*dio", "radio", PINK},
        {"megafone", "megaphone", ORANGE}, {"carro", "car", RED}, {"%f[%w]car%f[%W]", "car", RED}, {"canoa", "sailboat", CYAN}, {"boat", "sailboat", CYAN},
        {"barco", "sailboat", CYAN}, {"couch", "sofa", ORANGE}, {"sofa", "sofa", ORANGE}, {"sof[^%w]", "sofa", ORANGE}, {"nome", "user", PINK}, {"%f[%w]bio%f[%W]", "message", CYAN},
        {"small", "baby", PINK}, {"giant", "person", PURPLE}, {"fogo", "flame", RED}, {"fire", "flame", RED}, {"jump", "chevronsup", BLUE}, {"pulo", "chevronsup", BLUE},
        {"veloc", "gauge", BLUE}, {"speed", "gauge", BLUE}, {"noclip", "ghost", PURPLE}, {"atravess", "ghost", PURPLE}, {"fantasma", "ghost", PURPLE},
        {"invis", "ghost", PURPLE}, {"voar", "plane", CYAN}, {"%f[%w]fly", "plane", CYAN}, {"noite", "moon", INDIGO}, {"night", "moon", INDIGO},
        {"neve", "snowflake", BLUE}, {"snow", "snowflake", BLUE}, {"trav", "lock", ORANGE}, {"tranc", "lock", ORANGE}, {"m[^%w]+sica", "music", PINK},
        {"%f[%w]so[mn]", "music", PINK}, {"shader", "sun", ORANGE}, {"%f[%w]tag", "tag", BLUE}, {"%f[%w]tp%f[%W]", "mappin", RED}, {"teleport", "mappin", RED},
        {"ball", "globe", ORANGE}, {"bola", "globe", ORANGE}, {"rgb", "palette", PINK}, {"%f[%w]cor", "palette", PINK}, {"tool", "wrench", ORANGE},
        {"ferramenta", "wrench", ORANGE}, {"fling", "wind", CYAN}, {"giro", "refresh", PURPLE}, {"anima", "sparkle", PURPLE}
    }
    local Fallback = {GREEN, BLUE, PURPLE, CYAN, PINK, ORANGE}
    local function identify(name, tabIcon)
        local low = string.lower(tostring(name or ""))
        for _, w in ipairs(Words) do
            if low:find(w[1]) then return redzlib.Icons[w[2]] or w[2], w[3] end
        end
        local n = 0
        for i = 1, #low do n = n + low:byte(i) end
        return (type(tabIcon) == "string" and tabIcon) or redzlib.Icons.star, Fallback[n % #Fallback + 1]
    end

    local SPRING = TweenInfo.new(0.42, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
    local SOFT = TweenInfo.new(0.22, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
    local FADE = TweenInfo.new(0.26, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
    local Running = setmetatable({}, {__mode = "k"})
    local function halt(inst) -- animação antiga não pode continuar por cima do valor novo
        if Running[inst] then Running[inst]:Cancel(); Running[inst] = nil end
    end
    local function set(inst, props, info)
        halt(inst)
        if info then
            Running[inst] = TweenService:Create(inst, info, props)
            Running[inst]:Play()
        else
            for k, value in pairs(props) do inst[k] = value end
        end
    end
    local function steps(list) -- degradê com degraus certinhos: {{até, cor}, ...}
        local keys, last = {}, 0
        for i, item in ipairs(list) do
            table.insert(keys, ColorSequenceKeypoint.new(i == 1 and 0 or math.min(last + 0.003, 1), item[2]))
            table.insert(keys, ColorSequenceKeypoint.new(i == #list and 1 or item[1], item[2]))
            last = item[1]
        end
        return ColorSequence.new(keys)
    end
    local function extra(v, class, parent, props)
        local inst = Create(class, parent, props)
        inst:SetAttribute("LyraNoXmas", true)
        table.insert(v.Extra, inst)
        return inst
    end
    local PEARL = ColorSequence.new(WHITE, rgb(196, 202, 216))
    local PLAIN = ColorSequence.new(WHITE)
    local SHEEN = ColorSequence.new(WHITE, rgb(225, 225, 232))

    local Looks = {}
    -- ---------------- Vidro ----------------
    local GlassOn = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.05), NumberSequenceKeypoint.new(0.45, 0.55),
        NumberSequenceKeypoint.new(0.8, 0.45), NumberSequenceKeypoint.new(1, 0.1)
    })
    local GlassOff, ShadeOn = NumberSequence.new(0), ColorSequence.new(WHITE, rgb(225, 232, 245))
    Looks.Vidro = {W = 38, H = 20, Place = function(v, animated)
        local on, pressed, GW, GH = v.Active, v.Pressed, 23, 16
        local x = on and 38 - 2 - GW / 2 or 2 + GW / 2
        if pressed then x = x + (on and -2 or 2); GW, GH = GW + 5, GH + 3 end
        v.Shade.Transparency = on and GlassOn or GlassOff
        v.Shade.Color = on and ShadeOn or PEARL
        local fill, rim, lens
        if on then
            fill, rim, lens = pressed and 0.45 or 0.3, pressed and 0.05 or 0.2, pressed and 0.4 or 0.55
        else
            fill, rim, lens = pressed and 0.3 or 0.04, pressed and 0.1 or 0.6, 1
        end
        local info = animated and (pressed and SOFT or SPRING) or nil
        set(v.Knob, {Position = UDim2.new(0, x, 0.5, 0), Size = UDim2.fromOffset(GW, GH), BackgroundTransparency = fill}, info)
        set(v.Shadow, {Position = UDim2.new(0, x, 0.5, 1.5), Size = UDim2.fromOffset(GW + 1, GH + 1), BackgroundTransparency = on and 0.8 or 0.62}, info)
        set(v.Rim, {Transparency = rim}, animated and SOFT)
        set(v.Lens, {BackgroundTransparency = lens}, animated and SOFT)
        v.Edge.Transparency = on and 1 or 0.78
    end}

    -- ---------------- Gota: a bolinha estica igual água ----------------
    local D = 17
    local function drop(n) return n < 0.5 and 4 * n * n * n or 1 - (-2 * n + 2) ^ 3 / 2 end
    local function dropColor(on) return on and ToggleOnColor():Lerp(WHITE, 0.58) or WHITE end
    Looks.Gota = {W = 42, H = 22, Setup = function(v)
        for _, name in ipairs({"Tail", "Neck"}) do
            v[name] = extra(v, "Frame", v.Track, {
                Name = "Lyra" .. name, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0, 11, 0.5, 0), Size = UDim2.fromOffset(4, 4),
                BackgroundColor3 = WHITE, BorderSizePixel = 0, ZIndex = 3, Visible = false
            })
            Make("Corner", v[name], UDim.new(1, 0))
        end
        v.Lens.Size, v.Lens.Position = UDim2.new(0.5, 0, 0.2, 0), UDim2.new(0.42, 0, 0.13, 0)
    end, Rest = function(v, info)
        local on = v.Active
        local size = v.Pressed and D + 2.5 or D
        local x = on and 31 or 11
        v.X = x
        v.Tail.Visible, v.Neck.Visible = false, false
        v.Shade.Color, v.Shade.Transparency = on and PLAIN or PEARL, GlassOff
        set(v.Knob, {Position = UDim2.new(0, x, 0.5, 0), Size = UDim2.fromOffset(size, size), BackgroundColor3 = dropColor(on), BackgroundTransparency = 0}, info)
        set(v.Shadow, {Position = UDim2.new(0, x, 0.5, 1.5), Size = UDim2.fromOffset(size, size), BackgroundTransparency = on and 0.86 or 0.62}, info)
        set(v.Rim, {Transparency = on and 0.1 or 0.55}, info)
        set(v.Lens, {BackgroundTransparency = on and 0.1 or 0.25}, info)
    end, Place = function(v, animated)
        v.Edge.Transparency = v.Active and 1 or 0.78
        local target = v.Active and 31 or 11
        if v.Flow and v.FlowTo == target then return end -- já está indo
        if v.Flow then v.Flow:Disconnect(); v.Flow = nil end
        local from = v.X or target
        if not animated or math.abs(from - target) < 1 then Looks.Gota.Rest(v, animated and SOFT) return end
        local color0, color1, t = v.Knob.BackgroundColor3, dropColor(v.Active), 0
        v.FlowTo = target
        for _, inst in ipairs({v.Knob, v.Shadow, v.Rim}) do halt(inst) end
        v.Shade.Color, v.Rim.Transparency = PLAIN, 1
        v.Flow = RunService.RenderStepped:Connect(function(dt)
            if not v.Track.Parent then v.Flow:Disconnect(); v.Flow = nil return end
            t = math.min(t + dt / 0.46, 1)
            if t >= 1 then
                v.Flow:Disconnect(); v.Flow = nil
                Looks.Gota.Rest(v, TweenInfo.new(0.12))
                return
            end
            -- a cabeça vai na frente e passa um tiquinho; o rabinho solta depois e alcança
            local a = math.min(t / 0.78, 1) - 1
            local head = from + (target - from) * (1 + 2.5 * a ^ 3 + 1.5 * a ^ 2)
            local tail = from + (target - from) * drop(math.clamp((t - 0.16) / 0.66, 0, 1))
            local far = math.clamp(math.abs(head - tail) / 20, 0, 1)
            local color = color0:Lerp(color1, math.min(t * 1.5, 1))
            local wide = math.sin(math.min(t * 1.2, 1) * math.pi)
            v.X = head
            v.Knob.Position, v.Knob.Size, v.Knob.BackgroundColor3 = UDim2.new(0, head, 0.5, 0), UDim2.fromOffset(D + 2.5 * wide, D - 1.5 * wide), color
            v.Shadow.Position, v.Shadow.Size = UDim2.new(0, head, 0.5, 1.5), UDim2.fromOffset(D, D)
            local small = D * (0.92 - 0.42 * far)
            v.Tail.Visible, v.Neck.Visible = far > 0.06, far > 0.06
            v.Tail.Position, v.Tail.Size, v.Tail.BackgroundColor3 = UDim2.new(0, tail, 0.5, 0), UDim2.fromOffset(small, small), color
            v.Neck.Position = UDim2.new(0, (head + tail) / 2, 0.5, 0)
            v.Neck.Size, v.Neck.BackgroundColor3 = UDim2.fromOffset(math.abs(head - tail) + 4, D * (0.86 - 0.56 * far)), color
        end)
    end, Off = function(v)
        if v.Flow then v.Flow:Disconnect(); v.Flow = nil end
        v.X, v.FlowTo = nil, nil
    end}

    -- bolinha redonda que só anda (Ícone, Neon, Natal)
    local function roll(v, animated, size, color, shadow)
        local W, H = v.Look.W, v.Look.H
        local big = v.Pressed and size + 2 or size
        local x = v.Active and W - H / 2 or H / 2
        local info = animated and (v.Pressed and SOFT or SPRING) or nil
        set(v.Knob, {Position = UDim2.new(0, x, 0.5, 0), Size = UDim2.fromOffset(big, big), BackgroundColor3 = color, BackgroundTransparency = 0}, info)
        set(v.Shadow, {Position = UDim2.new(0, x, 0.5, 1.5), Size = UDim2.fromOffset(big, big), BackgroundTransparency = shadow}, info)
    end
    local function picture(v, image, size)
        return extra(v, "ImageLabel", v.Knob, {
            Name = "LyraKnobIcon", Size = UDim2.fromOffset(size, size), Position = UDim2.fromScale(0.5, 0.5), AnchorPoint = Vector2.new(0.5, 0.5),
            BackgroundTransparency = 1, Image = image, ScaleType = Enum.ScaleType.Fit, ZIndex = 5
        })
    end
    -- ---------------- Ícone: a bolinha mostra o que a função faz ----------------
    Looks["Ícone"] = {W = 42, H = 20, On = function(v) return v.Color end, OffColor = rgb(38, 40, 48), Setup = function(v)
        v.Picture = picture(v, v.Icon, 11)
        v.Sheen.Rotation, v.Shade.Color, v.Rim.Transparency, v.Lens.BackgroundTransparency = 0, PLAIN, 1, 1
    end, Place = function(v, animated)
        v.Sheen.Color = v.Active and ColorSequence.new(rgb(178, 178, 178), WHITE) or PLAIN
        v.Edge.Transparency = v.Active and 0.55 or 0.8
        roll(v, animated, 16.4, v.Active and WHITE or rgb(205, 210, 222), 0.75)
        set(v.Picture, {ImageColor3 = v.Active and v.Color or rgb(110, 114, 126)}, animated and FADE)
    end}
    -- ---------------- Neon ----------------
    local NEON = rgb(255, 60, 190)
    Looks.Neon = {W = 40, H = 20, On = function() return rgb(16, 6, 14) end, OffColor = rgb(10, 9, 13), Setup = function(v)
        local pos, anchor = v.Track.Position, v.Track.AnchorPoint
        v.Glow = extra(v, "Frame", v.Track.Parent, {
            Name = "LyraNeonGlow", Size = UDim2.fromOffset(47, 27), AnchorPoint = Vector2.new(0.5, 0.5), BorderSizePixel = 0, BackgroundColor3 = NEON, BackgroundTransparency = 1,
            Position = UDim2.new(pos.X.Scale, pos.X.Offset + 40 * (0.5 - anchor.X), pos.Y.Scale, pos.Y.Offset + 20 * (0.5 - anchor.Y)), ZIndex = v.Track.ZIndex
        })
        Make("Corner", v.Glow, UDim.new(1, 0))
        v.Track.ZIndex = v.Track.ZIndex + 1
        v.Halo = extra(v, "Frame", v.Track, {
            Name = "LyraNeonHalo", Size = UDim2.fromOffset(18, 18), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0, 30, 0.5, 0), BorderSizePixel = 0,
            BackgroundColor3 = NEON, BackgroundTransparency = 1, ZIndex = 2
        })
        Make("Corner", v.Halo, UDim.new(1, 0))
        v.Sheen.Color, v.Shade.Color, v.Rim.Transparency, v.Lens.BackgroundTransparency, v.Edge.Thickness = PLAIN, PLAIN, 1, 1, 1.6
    end, Place = function(v, animated)
        local on, info = v.Active, animated and FADE or nil
        roll(v, animated, 11.5, on and NEON:Lerp(WHITE, 0.72) or rgb(120, 120, 134), 1)
        set(v.Edge, {Color = on and NEON:Lerp(WHITE, 0.3) or rgb(92, 92, 106), Transparency = 0}, info)
        set(v.Glow, {BackgroundTransparency = on and 0.76 or 1}, info)
        set(v.Halo, {BackgroundTransparency = on and 0.45 or 1, Position = UDim2.new(0, on and 30 or 10, 0.5, 0)}, info)
    end}
    -- ---------------- Natal: bengala doce e bola de neve ----------------
    local function candy(a, b)
        local list = {}
        for i = 1, 8 do list[i] = {i / 8, i % 2 == 1 and a or b} end
        return steps(list)
    end
    local CandyOn, CandyOff = candy(rgb(222, 40, 54), WHITE), candy(rgb(66, 68, 76), rgb(112, 114, 122))
    Looks.Natal = {W = 42, H = 20, On = function() return WHITE end, OffColor = WHITE, Setup = function(v)
        v.Picture = picture(v, redzlib.Icons.snowflake, 13)
        v.Sheen.Rotation, v.Shade.Color, v.Rim.Transparency, v.Lens.BackgroundTransparency = 32, PLAIN, 1, 1
    end, Place = function(v, animated)
        v.Sheen.Color = v.Active and CandyOn or CandyOff
        v.Edge.Transparency = v.Active and 0.25 or 0.6
        roll(v, animated, 20, v.Active and rgb(244, 248, 255) or rgb(208, 212, 222), 0.6)
        set(v.Picture, {ImageColor3 = v.Active and rgb(60, 150, 232) or rgb(140, 146, 160)}, animated and FADE)
    end}
    -- ---------------- Arcade: quadradinha, igual jogo antigo ----------------
    Looks.Arcade = {W = 40, H = 20, On = function() return rgb(96, 240, 146) end, OffColor = rgb(98, 102, 116), Setup = function(v)
        v.TrackCorner.CornerRadius, v.KnobCorner.CornerRadius = UDim.new(0, 0), UDim.new(0, 0)
        v.Sheen.Color = steps({{0.14, WHITE}, {0.84, rgb(168, 168, 168)}, {1, rgb(104, 104, 104)}})
        v.Shade.Color = steps({{0.72, WHITE}, {1, rgb(180, 186, 202)}})
        v.Rim.Color, v.Rim.Transparency, v.Rim.Thickness = rgb(8, 8, 12), 0, 2
        v.Edge.Color, v.Edge.Transparency, v.Edge.Thickness = rgb(8, 8, 12), 0, 2
        v.Lens.BackgroundTransparency, v.Shadow.BackgroundTransparency = 1, 1
        extra(v, "Frame", v.Knob, {
            Name = "LyraMark", Size = UDim2.fromOffset(6, 2), Position = UDim2.fromScale(0.5, 0.42), AnchorPoint = Vector2.new(0.5, 0.5),
            BackgroundColor3 = rgb(120, 126, 142), BorderSizePixel = 0, ZIndex = 5
        })
    end, Place = function(v, animated)
        local x = v.Active and 31 or 9
        set(v.Knob, {Position = UDim2.new(0, x, 0.5, v.Pressed and 1 or 0), Size = UDim2.fromOffset(16, 18), BackgroundColor3 = WHITE, BackgroundTransparency = 0},
            animated and TweenInfo.new(0.09, Enum.EasingStyle.Linear) or nil)
    end}

    -- monta uma toggle: v:Set(ligada, animar) e v:Press(apertando)
    BuildToggle = function(parent, opts)
        local v = {Active = opts.On == true, Extra = {}, Fixed = opts.Look}
        v.Icon, v.Color = identify(opts.Name, opts.TabIcon)
        if opts.Icon then v.Icon = redzlib:GetIcon(opts.Icon) end
        if typeof(opts.Color) == "Color3" then v.Color = opts.Color end
        v.Track = Create("Frame", parent, {
            Name = "ToggleTrack", Size = UDim2.fromOffset(38, 20), Position = opts.Position or UDim2.new(1, -10, 0.5, 0),
            AnchorPoint = opts.AnchorPoint or Vector2.new(1, 0.5), BackgroundColor3 = ToggleOffColor(), BorderSizePixel = 0, ClipsDescendants = false
        })
        v.Track:SetAttribute("LyraNoXmas", true)
        v.TrackCorner = Make("Corner", v.Track, UDim.new(1, 0))
        v.Edge = Create("UIStroke", v.Track, {Name = "LyraToggleTrackEdge", Color = WHITE, Transparency = 0.78, Thickness = 1, ApplyStrokeMode = "Border"})
        v.Edge:SetAttribute("LyraNoXmas", true)
        v.Sheen = Create("UIGradient", v.Track, {Name = "LyraToggleTrackShade", Rotation = 90, Color = SHEEN})
        v.Shadow = Create("Frame", v.Track, {
            Name = "LyraToggleKnobShadow", Size = UDim2.fromOffset(18, 18), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0, 14, 0.5, 1.5),
            BackgroundColor3 = BLACK, BackgroundTransparency = 0.72, BorderSizePixel = 0, ZIndex = 2
        })
        v.ShadowCorner = Make("Corner", v.Shadow, UDim.new(1, 0))
        v.Knob = Create("Frame", v.Track, {
            Name = "ToggleDot", Size = UDim2.fromOffset(16, 16), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0, 14, 0.5, 0),
            BackgroundColor3 = WHITE, BackgroundTransparency = 0, BorderSizePixel = 0, ZIndex = 3
        })
        v.Knob:SetAttribute("LyraNoXmas", true)
        v.KnobCorner = Make("Corner", v.Knob, UDim.new(1, 0))
        v.Shade = Create("UIGradient", v.Knob, {Name = "LyraToggleDotShade", Rotation = 90, Color = PEARL, Transparency = GlassOff})
        v.Rim = Create("UIStroke", v.Knob, {Name = "LyraToggleDotEdge", Color = WHITE, Thickness = 1, Transparency = 1, ApplyStrokeMode = "Border"})
        v.Lens = Create("Frame", v.Knob, {
            Name = "LyraToggleLens", Size = UDim2.new(0.62, 0, 0.32, 0), AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0.12, 0),
            BackgroundColor3 = WHITE, BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 4
        })
        Make("Corner", v.Lens, UDim.new(1, 0))
        v.Slider = v.Track -- nome antigo, usado na troca de tema
        v.BaseZ = v.Track.ZIndex

        function v.OnColor() return v.Look.On and v.Look.On(v) or ToggleOnColor() end
        function v.Render(animated)
            v.OffColor = v.Look.OffColor or ToggleOffColor()
            set(v.Track, {BackgroundColor3 = v.Active and v.OnColor() or v.OffColor}, animated and FADE or nil)
            v.Look.Place(v, animated)
        end
        -- troca o estilo: tira o que era do antigo e volta tudo ao ponto de partida
        function v.Restyle()
            local look = Looks[v.Fixed or Settings.ToggleLook] or Looks.Vidro
            if v.Look and v.Look.Off then v.Look.Off(v) end
            for _, inst in ipairs(v.Extra) do inst:Destroy() end
            table.clear(v.Extra)
            for _, inst in ipairs({v.Track, v.Knob, v.Shadow, v.Rim, v.Lens, v.Edge}) do halt(inst) end
            v.Look = look
            v.Track.Size, v.Track.ZIndex = UDim2.fromOffset(look.W, look.H), v.BaseZ
            v.TrackCorner.CornerRadius, v.KnobCorner.CornerRadius = UDim.new(1, 0), UDim.new(1, 0)
            v.Edge.Color, v.Edge.Thickness, v.Edge.Transparency = WHITE, 1, 0.78
            v.Rim.Color, v.Rim.Thickness, v.Rim.Transparency = WHITE, 1, 1
            v.Sheen.Rotation, v.Sheen.Color = 90, SHEEN
            v.Shade.Color, v.Shade.Transparency = PEARL, GlassOff
            v.Knob.BackgroundColor3, v.Shadow.BackgroundTransparency = WHITE, 0.72
            v.Lens.Size, v.Lens.Position, v.Lens.BackgroundTransparency = UDim2.new(0.62, 0, 0.32, 0), UDim2.new(0.5, 0, 0.12, 0), 1
            if look.Setup then look.Setup(v) end
            v.Render(false)
        end
        function v:Set(on, animated)
            v.Active, v.Pressed = on == true, false
            v.Render(animated)
        end
        function v:Press(down)
            if (v.Pressed or false) == down then return end
            v.Pressed = down
            v.Look.Place(v, true)
        end
        v.Restyle()
        return v
    end
end
redzlib._BuildToggle = BuildToggle

-- ============================== ESTILOS DE SLIDER ==============================
-- Cada estilo só desenha: quem manda é a posição da bolinha (v.Knob) e o valor de 0 a 1.
-- redzlib:SetSliderStyle("Vidro" | "Líquido" | "Neon" | "Pontinhos" | "Estrada" | "Arcade")
redzlib.SliderLooks = {"Vidro", "Líquido", "Neon", "Pontinhos", "Estrada", "Arcade"}
redzlib.SliderVisuals = {}
local BuildSlider
do
    local rgb, WHITE, BLACK = Color3.fromRGB, Color3.new(1, 1, 1), Color3.new(0, 0, 0)
    local FADE = TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
    local POP = TweenInfo.new(0.24, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
    local function play(inst, info, props) TweenService:Create(inst, info, props):Play() end
    local function fade(...) -- fade(0, 0.5, 1, 0.2) = {tempo, transparência}, ...
        local list, keys = {...}, {}
        for i = 1, #list, 2 do keys[#keys + 1] = NumberSequenceKeypoint.new(list[i], list[i + 1]) end
        return NumberSequence.new(keys)
    end
    -- peça do estilo: some sozinha quando a pessoa troca para outro
    local function part(v, parent, props, corner)
        props.BorderSizePixel = 0
        if props.Position and not props.AnchorPoint then props.AnchorPoint = Vector2.new(0, 0.5) end
        local inst = Create("Frame", parent, props)
        inst:SetAttribute("LyraNoXmas", true)
        if corner then Make("Corner", inst, corner == true and UDim.new(1, 0) or UDim.new(0, corner)) end
        table.insert(v.Parts, inst)
        return inst
    end
    local function line(inst, color, thickness, transparency)
        local s = Create("UIStroke", inst, {Name = "Edge", Color = color, Thickness = thickness, Transparency = transparency or 0, ApplyStrokeMode = "Border"})
        s:SetAttribute("LyraNoXmas", true)
        return s
    end
    local function tint(inst, rotation, a, b)
        local g = Create("UIGradient", inst, {Name = "LyraWheelFill", Rotation = rotation, Color = typeof(a) == "Color3" and ColorSequence.new(a, b or a) or a})
        g:SetAttribute("LyraNoXmas", true)
        return g
    end
    local MID = Vector2.new(0.5, 0.5)

    local Looks = {}
    -- ---------------- Vidro (padrão): cápsula de vidro em cima da barra ----------------
    local REST = {fade(0, 0.36, 0.45, 0.74, 1, 0.52), fade(0, 0.5, 0.45, 0.88, 1, 0.66)} -- solto, apertado
    Looks.Vidro = {H = 6, Theme = true, Setup = function(v)
        part(v, v.Bar, {Name = "Track", Size = UDim2.fromScale(1, 1), Position = UDim2.fromScale(0, 0.5), BackgroundColor3 = rgb(74, 70, 80), BackgroundTransparency = 0.25, ZIndex = 2}, true)
        local shadow = part(v, v.Knob, {Name = "Shadow", Size = UDim2.fromOffset(27, 17), Position = UDim2.new(0.5, 0, 0.5, 1.5), AnchorPoint = MID, BackgroundColor3 = BLACK, BackgroundTransparency = 0.72, ZIndex = 3}, true)
        local glass = part(v, v.Knob, {Name = "Glass", Size = UDim2.fromOffset(27, 17), Position = UDim2.fromScale(0.5, 0.5), AnchorPoint = MID, BackgroundColor3 = WHITE, ZIndex = 4}, true)
        v.GlassFill = tint(glass, 90, WHITE, rgb(226, 230, 242))
        v.GlassFill.Transparency = REST[1]
        v.GlassRim = line(glass, WHITE, 1, 0.1)
        Create("UIGradient", v.GlassRim, {Name = "LyraWheelFill", Rotation = 60, Transparency = fade(0, 0, 0.35, 0.45, 0.62, 0.6, 1, 0.1)})
        local light = part(v, glass, {Name = "Light", Size = UDim2.new(1, -8, 0, 6), Position = UDim2.new(0.5, 0, 0, 1), AnchorPoint = Vector2.new(0.5, 0), BackgroundColor3 = WHITE, ZIndex = 5}, true)
        tint(light, 90, WHITE).Transparency = fade(0, 0.35, 1, 1)
        v.Glass, v.GlassShadow = glass, shadow
    end, Press = function(v, down) -- apertou: o vidro cresce e fica mais transparente
        v.GlassFill.Transparency = REST[down and 2 or 1]
        local size = down and UDim2.fromOffset(31, 19) or UDim2.fromOffset(27, 17)
        play(v.Glass, POP, {Size = size})
        play(v.GlassShadow, POP, {Size = size, BackgroundTransparency = down and 0.82 or 0.72})
    end}

    -- ---------------- Líquido: tubo de água que balança ----------------
    local WATER, DEEP, BEHIND, TUBE = rgb(66, 172, 255), rgb(22, 92, 214), rgb(28, 116, 196), rgb(9, 13, 22)
    Looks["Líquido"] = {H = 16, Setup = function(v)
        local H = 16
        part(v, v.Bar, {Name = "Tube", Size = UDim2.new(1, 0, 0, H), Position = UDim2.fromScale(0, 0.5), BackgroundColor3 = TUBE, ZIndex = 2}, true)
        local function water(name, color, z)
            local w = {Body = part(v, v.Bar, {Name = name, Size = UDim2.new(0, 0, 0, H), Position = UDim2.fromScale(0, 0.5), BackgroundColor3 = color, ZIndex = z}, true)}
            -- ponta em "S": reta + uma meia-lua para fora + uma meia-lua para dentro
            w.Flat = part(v, v.Bar, {Name = name .. "Flat", Size = UDim2.fromOffset(9, H), Position = UDim2.fromScale(0, 0.5), AnchorPoint = Vector2.new(1, 0.5), BackgroundColor3 = color, ZIndex = z})
            w.Out = part(v, v.Bar, {Name = name .. "Out", Size = UDim2.fromOffset(H / 2, H / 2), AnchorPoint = MID, Position = UDim2.fromScale(0, 0.5), BackgroundColor3 = color, ZIndex = z}, true)
            w.In = part(v, v.Bar, {Name = name .. "In", Size = UDim2.fromOffset(H / 2, H / 2), AnchorPoint = MID, Position = UDim2.fromScale(0, 0.5), BackgroundColor3 = color, ZIndex = z}, true)
            return w
        end
        v.Back, v.Front = water("Back", BEHIND, 3), water("Front", WATER, 4)
        v.Back.In.BackgroundColor3, v.Front.In.BackgroundColor3 = TUBE, BEHIND
        v.Front.Body.BackgroundColor3 = WHITE
        tint(v.Front.Body, 0, ColorSequence.new({ColorSequenceKeypoint.new(0, DEEP), ColorSequenceKeypoint.new(0.8, WATER), ColorSequenceKeypoint.new(1, WATER)}))
        v.Bubbles = {}
        for i, b in ipairs({{0.14, 3, 0.1}, {0.3, 2, 0.6}, {0.44, 3, 0.35}, {0.6, 2, 0.85}, {0.76, 2, 0.2}}) do
            v.Bubbles[i] = {X = b[1], Phase = b[3], Gui = part(v, v.Bar, {Name = "Bubble", Size = UDim2.fromOffset(b[2], b[2]), AnchorPoint = MID, Position = UDim2.fromScale(0, 0.5), BackgroundColor3 = WHITE, BackgroundTransparency = 0.5, ZIndex = 5}, true)}
        end
        local rim = part(v, v.Bar, {Name = "Rim", Size = UDim2.new(1, 0, 0, H), Position = UDim2.fromScale(0, 0.5), BackgroundColor3 = WHITE, ZIndex = 6}, true)
        tint(rim, 90, WHITE).Transparency = fade(0, 0.72, 0.4, 0.95, 1, 1)
        line(rim, WHITE, 1, 0.45)
        v.Phase, v.Energy = 0, 0
    end, Draw = function(v)
        local H, p = 16, v.Value
        local wave = 1 - 0.75 * v.Energy * (0.5 - 0.5 * math.cos(v.Phase))
        local lag = 7 + 4 * v.Energy * math.sin(v.Phase * 0.8)
        local function put(w, x, up, on) -- x = quanto a ponta passa do valor
            w.Body.Size = UDim2.new(p, on and x - 3 or 0, 0, H)
            w.Body.Visible = p > 0.015
            w.Flat.Visible, w.Out.Visible, w.In.Visible = on, on, on
            if not on then return end
            w.Flat.Position = UDim2.new(p, x, 0.5, 0)
            w.Out.Position = UDim2.new(p, x + (wave - 1) * H / 4, 0.5, up * H / 4)
            w.In.Position = UDim2.new(p, x + (1 - wave) * H / 4, 0.5, -up * H / 4)
        end
        local curved = p > 0.13 and p < 0.93 -- encostou na ponta do tubo: fica redondinho
        put(v.Back, curved and lag or 0, 1, curved)
        put(v.Front, 0, -1, curved)
        for _, b in ipairs(v.Bubbles) do
            local a = (b.Phase + v.Phase * 0.09) % 1
            b.Gui.Position = UDim2.new(p * b.X, 3, 0.5, H * (0.34 - 0.68 * a))
            b.Gui.Visible = p > 0.12
        end
    end, Set = function(v, delta)
        v.Look.Draw(v)
        if v.Still or Settings.LiteMode == true or math.abs(delta) < 0.0005 then return end
        v.Energy = math.min(v.Energy + math.abs(delta) * 7, 1)
        if v.Flow then return end
        v.Flow = RunService.RenderStepped:Connect(function(dt) -- balança e para sozinho
            if not v.Bar.Parent or v.Energy < 0.03 then
                v.Flow:Disconnect()
                v.Flow, v.Energy = nil, 0
                if v.Bar.Parent then v.Look.Draw(v) end
                return
            end
            dt = math.min(dt, 0.1)
            v.Phase = v.Phase + dt * 12
            v.Energy = v.Energy * math.exp(-2.6 * dt)
            v.Look.Draw(v)
        end)
    end, Off = function(v)
        if v.Flow then v.Flow:Disconnect(); v.Flow = nil end
        v.Energy = 0
    end}

    -- ---------------- Neon ----------------
    local PINK, VIOLET = rgb(255, 60, 200), rgb(150, 90, 255)
    Looks.Neon = {H = 6, Setup = function(v)
        local tube = part(v, v.Bar, {Name = "Tube", Size = UDim2.new(1, 0, 0, 6), Position = UDim2.fromScale(0, 0.5), BackgroundColor3 = rgb(13, 5, 18), ZIndex = 2}, true)
        tint(line(tube, WHITE, 1.2, 0), 0, PINK, VIOLET)
        v.Glow = part(v, v.Bar, {Name = "Glow", Size = UDim2.new(0, 8, 0, 14), Position = UDim2.new(0, -4, 0.5, 0), BackgroundColor3 = PINK, BackgroundTransparency = 0.8, ZIndex = 1}, true)
        v.Beam = part(v, v.Bar, {Name = "Beam", Size = UDim2.new(0, 0, 0, 3), Position = UDim2.fromScale(0, 0.5), BackgroundColor3 = PINK:Lerp(WHITE, 0.3), ZIndex = 3}, true)
        v.Halo = part(v, v.Knob, {Name = "Halo", Size = UDim2.fromOffset(26, 26), Position = UDim2.fromScale(0.5, 0.5), AnchorPoint = MID, BackgroundColor3 = PINK, BackgroundTransparency = 0.78, ZIndex = 3}, true)
        part(v, v.Knob, {Name = "Halo2", Size = UDim2.fromOffset(18, 18), Position = UDim2.fromScale(0.5, 0.5), AnchorPoint = MID, BackgroundColor3 = PINK, BackgroundTransparency = 0.5, ZIndex = 4}, true)
        part(v, v.Knob, {Name = "Dot", Size = UDim2.fromOffset(12, 12), Position = UDim2.fromScale(0.5, 0.5), AnchorPoint = MID, BackgroundColor3 = rgb(255, 238, 250), ZIndex = 5}, true)
    end, Set = function(v)
        v.Glow.Size, v.Beam.Size = UDim2.new(v.Value, 8, 0, 14), UDim2.new(v.Value, 0, 0, 3)
    end, Press = function(v, down)
        play(v.Halo, POP, {Size = down and UDim2.fromOffset(34, 34) or UDim2.fromOffset(26, 26), BackgroundTransparency = down and 0.68 or 0.78})
    end}

    -- ---------------- Pontinhos ----------------
    local COUNT = 12
    Looks.Pontinhos = {H = 6, Setup = function(v)
        v.Dots, v.Last = {}, nil
        for i = 1, COUNT do
            v.Dots[i] = part(v, v.Bar, {
                Name = "Dot", Size = UDim2.fromOffset(4, 4), Position = UDim2.fromScale((i - 1) / (COUNT - 1), 0.5), AnchorPoint = MID,
                BackgroundColor3 = rgb(98, 96, 106), ZIndex = 2
            }, true)
        end
    end, Set = function(v)
        local now = math.floor(v.Value * (COUNT - 1) + 0.5) + 1
        if v.Last == now then return end
        local first = v.Last == nil
        v.Last = now
        for i, dot in ipairs(v.Dots) do
            local on = i <= now
            local size = i == now and 12 or on and 8 or 4
            dot.BackgroundColor3 = on and rgb(255, 138, 40):Lerp(rgb(255, 200, 76), (i - 1) / (COUNT - 1)) or rgb(98, 96, 106)
            if first or dot.Size.X.Offset == size then dot.Size = UDim2.fromOffset(size, size) else play(dot, POP, {Size = UDim2.fromOffset(size, size)}) end
        end
    end}

    -- ---------------- Estrada: um carrinho anda na pista ----------------
    Looks.Estrada = {H = 13, Setup = function(v)
        part(v, v.Bar, {Name = "Road", Size = UDim2.new(1, 11, 0, 13), Position = UDim2.new(0, -4, 0.5, 0), BackgroundColor3 = rgb(50, 54, 65), ZIndex = 2}, 4)
        v.Done = part(v, v.Bar, {Name = "Done", Size = UDim2.new(0, 4, 0, 13), Position = UDim2.new(0, -4, 0.5, 0), BackgroundColor3 = rgb(255, 176, 52), BackgroundTransparency = 0.62, ZIndex = 2}, 4)
        for i = 1, 6 do
            part(v, v.Bar, {Name = "Dash", Size = UDim2.new(0.085, 0, 0, 2), Position = UDim2.fromScale((i - 0.5) / 6, 0.5), AnchorPoint = MID, BackgroundColor3 = WHITE, BackgroundTransparency = 0.25, ZIndex = 3}, true)
        end
        local car = part(v, v.Knob, {Name = "Car", Size = UDim2.fromOffset(30, 15), Position = UDim2.new(0.5, 0, 0.5, -3), AnchorPoint = MID, BackgroundTransparency = 1, ZIndex = 4})
        v.Car, v.Wheels, v.Wind = car, {}, {}
        local RED = rgb(232, 48, 62)
        local TOP = Vector2.new(0, 0)
        part(v, car, {Name = "Shadow", Size = UDim2.fromOffset(28, 3), Position = UDim2.fromOffset(1, 13), AnchorPoint = TOP, BackgroundColor3 = BLACK, BackgroundTransparency = 0.5, ZIndex = 4}, true)
        local roof = part(v, car, {Name = "Roof", Size = UDim2.fromOffset(16, 9), Position = UDim2.fromOffset(6, 0), AnchorPoint = TOP, BackgroundColor3 = RED, ZIndex = 5}, 5)
        part(v, roof, {Name = "Glass", Size = UDim2.fromOffset(5, 4), Position = UDim2.fromOffset(2, 2), AnchorPoint = TOP, BackgroundColor3 = rgb(196, 230, 255), ZIndex = 6}, 1)
        part(v, roof, {Name = "Glass", Size = UDim2.fromOffset(5, 4), Position = UDim2.fromOffset(9, 2), AnchorPoint = TOP, BackgroundColor3 = rgb(196, 230, 255), ZIndex = 6}, 1)
        local body = part(v, car, {Name = "Body", Size = UDim2.fromOffset(30, 7), Position = UDim2.fromOffset(0, 5), AnchorPoint = TOP, BackgroundColor3 = WHITE, ZIndex = 5}, 3)
        tint(body, 90, RED:Lerp(WHITE, 0.16), rgb(184, 26, 42))
        part(v, body, {Name = "Lamp", Size = UDim2.fromOffset(3, 2), Position = UDim2.new(1, -4, 0, 2), AnchorPoint = TOP, BackgroundColor3 = rgb(255, 236, 150), ZIndex = 6}, 1)
        for i, x in ipairs({7, 23}) do
            local wheel = part(v, car, {Name = "Wheel", Size = UDim2.fromOffset(7, 7), Position = UDim2.fromOffset(x, 12), AnchorPoint = MID, BackgroundColor3 = rgb(18, 18, 22), ZIndex = 6}, true)
            v.Wheels[i] = part(v, wheel, {Name = "Hub", Size = UDim2.fromOffset(5, 2), Position = UDim2.fromScale(0.5, 0.5), AnchorPoint = MID, BackgroundColor3 = rgb(205, 208, 218), ZIndex = 7}, true)
        end
        for i = 1, 3 do -- vento atrás do carro enquanto a pessoa puxa
            v.Wind[i] = part(v, car, {Name = "Wind", Size = UDim2.fromOffset(9 - i, 1), Position = UDim2.fromOffset(-13 + i * 2, 1 + i * 3), AnchorPoint = TOP, BackgroundColor3 = WHITE, BackgroundTransparency = 1, ZIndex = 5}, true)
        end
    end, Set = function(v)
        v.Done.Size = UDim2.new(v.Value, 4, 0, 13)
        for _, hub in ipairs(v.Wheels) do hub.Rotation = v.Value * 1500 end
    end, Press = function(v, down)
        play(v.Car, POP, {Position = UDim2.new(0.5, 0, 0.5, down and -4.5 or -3)})
        for _, w in ipairs(v.Wind) do play(w, FADE, {BackgroundTransparency = down and 0.35 or 1}) end
    end}

    -- ---------------- Arcade: quadradinho, igual jogo antigo ----------------
    Looks.Arcade = {H = 9, Setup = function(v)
        local INK = rgb(8, 8, 12)
        local track = part(v, v.Bar, {Name = "Track", Size = UDim2.new(1, 0, 0, 9), Position = UDim2.fromScale(0, 0.5), BackgroundColor3 = WHITE, ZIndex = 2})
        local function step(at, a, b)
            return ColorSequence.new({ColorSequenceKeypoint.new(0, a), ColorSequenceKeypoint.new(at, a), ColorSequenceKeypoint.new(at + 0.004, b), ColorSequenceKeypoint.new(1, b)})
        end
        tint(track, 90, step(0.3, rgb(44, 47, 66), rgb(66, 70, 96)))
        line(track, INK, 2)
        v.Gold = part(v, v.Bar, {Name = "Gold", Size = UDim2.new(0, 0, 0, 9), Position = UDim2.fromScale(0, 0.5), BackgroundColor3 = WHITE, ZIndex = 3})
        tint(v.Gold, 90, step(0.34, rgb(255, 230, 122), rgb(250, 184, 32)))
        local knob = part(v, v.Knob, {Name = "Block", Size = UDim2.fromOffset(10, 18), Position = UDim2.fromScale(0.5, 0.5), AnchorPoint = MID, BackgroundColor3 = WHITE, ZIndex = 4})
        tint(knob, 90, step(0.74, WHITE, rgb(178, 184, 202)))
        line(knob, INK, 2)
        v.Block = knob
    end, Set = function(v)
        v.Gold.Size = UDim2.new(v.Value, 0, 0, 9)
    end, Press = function(v, down)
        v.Block.Size = down and UDim2.fromOffset(12, 20) or UDim2.fromOffset(10, 18)
    end}

    -- v = BuildSlider(pai, {Value = 0.5}); opts.Look trava num estilo (amostras do Lyra Studio)
    BuildSlider = function(parent, opts)
        opts = opts or {}
        local v = {Parts = {}, Value = math.clamp(tonumber(opts.Value) or 0, 0, 1), Fixed = opts.Look, Still = opts.Look ~= nil}
        v.Bar = Create("Frame", parent, {
            Name = "LyraSliderBar", BackgroundTransparency = 1, Size = opts.Size or UDim2.new(1, -20, 0, 6), Position = opts.Position or UDim2.fromScale(0.5, 0.5),
            AnchorPoint = MID, BorderSizePixel = 0, ZIndex = 2
        })
        v.Fill = InsertTheme(Create("Frame", v.Bar, {Name = "Fill", BackgroundColor3 = Theme["Color Theme"], Size = UDim2.fromScale(v.Value, 1), BorderSizePixel = 0, ZIndex = 3}), "Theme")
        Make("Corner", v.Fill)
        v.Knob = Create("Frame", v.Bar, {
            Name = "Knob", Size = UDim2.fromOffset(17, 12), BackgroundTransparency = 1, Position = UDim2.fromScale(v.Value, 0.5), AnchorPoint = MID, BorderSizePixel = 0, ZIndex = 4
        })
        function v.Restyle()
            if v.Look and v.Look.Off then v.Look.Off(v) end
            for _, inst in ipairs(v.Parts) do inst:Destroy() end
            table.clear(v.Parts)
            local look = Looks[v.Fixed or Settings.SliderLook] or Looks.Vidro
            v.Look, v.Pressed = look, false
            v.Bar.Size = UDim2.new(v.Bar.Size.X.Scale, v.Bar.Size.X.Offset, 0, look.H)
            v.Fill.Visible = look.Theme == true -- só o Vidro usa a cor do tema
            look.Setup(v)
            if look.Set then look.Set(v, 0) end
        end
        function v:Set(value)
            local before = v.Value
            v.Value = math.clamp(value, 0, 1)
            if v.Look.Set then v.Look.Set(v, v.Value - before) end
        end
        function v:Press(down)
            if v.Pressed == down then return end
            v.Pressed = down
            if v.Look.Press then v.Look.Press(v, down) end
        end
        v.Restyle()
        return v
    end
end
redzlib._BuildSlider = BuildSlider

function redzlib:SetSliderStyle(style)
    local look
    for _, name in ipairs(redzlib.SliderLooks) do
        if name == style or (name == "Líquido" and style == "Liquido") then look = name end
    end
    if not look then return false end
    Settings.SliderLook = look
    redzlib.Save.SliderLook = look
    SaveJson("Lyra library V1.json", redzlib.Save)
    for i = #redzlib.SliderVisuals, 1, -1 do
        local v = redzlib.SliderVisuals[i]
        if v.Bar.Parent and v.Bar.Parent.Parent then v.Restyle() else table.remove(redzlib.SliderVisuals, i) end
    end
    if redzlib._OnSliderLook then redzlib._OnSliderLook(look) end
    return true
end
function redzlib:GetSliderStyle() return Settings.SliderLook end

local function ButtonFrame(Instance, Title, Description, HolderSize)

    local TitleL = InsertTheme(Create("TextLabel", {

        Font = Enum.Font.Gotham, TextColor3 = Theme["Color Text"], Size = UDim2.new(1, -20), AutomaticSize = "Y",

        Position = UDim2.new(0, 0, 0.5), AnchorPoint = Vector2.new(0, 0.5), BackgroundTransparency = 1,

        TextTruncate = "AtEnd", TextSize = 10, TextXAlignment = "Left", Text = Title, RichText = true

    }), "Text")

    local DescL = InsertTheme(Create("TextLabel", {

        Font = Enum.Font.Gotham, TextColor3 = Theme["Color Dark Text"], Size = UDim2.new(1, -20), AutomaticSize = "Y",

        Position = UDim2.new(0, 12, 0, 15), BackgroundTransparency = 1, TextWrapped = true,

        TextSize = 8, TextXAlignment = "Left", Text = Description, RichText = true

    }), "DarkText")

    local Frame = Make("Button", Instance, {Size = UDim2.new(1, 0, 0, 25), AutomaticSize = "Y", Name = "Option"})

    local LabelHolder = Create("Frame", Frame, {

        AutomaticSize = "Y", BackgroundTransparency = 1, Size = HolderSize,

        Position = UDim2.new(0, 10, 0), AnchorPoint = Vector2.new(0, 0)

    }, {

        Create("UIListLayout", {SortOrder = "LayoutOrder", VerticalAlignment = "Center", Padding = UDim.new(0, 2)}),

        Create("UIPadding", {PaddingBottom = UDim.new(0, 5), PaddingTop = UDim.new(0, 5)}), TitleL, DescL

    })

    local Label = {}

    function Label:SetTitle(NewTitle)

        if type(NewTitle) == "string" and NewTitle:gsub(" ", ""):len() > 0 then TitleL.Text = NewTitle end

    end

    function Label:SetDesc(NewDesc)

        if type(NewDesc) == "string" and NewDesc:gsub(" ", ""):len() > 0 then

            DescL.Visible = true

            DescL.Text = NewDesc

            LabelHolder.Position = UDim2.new(0, 10, 0)

            LabelHolder.AnchorPoint = Vector2.new(0, 0)

        else

            DescL.Visible = false

            DescL.Text = ""

            LabelHolder.Position = UDim2.new(0, 10, 0.5)

            LabelHolder.AnchorPoint = Vector2.new(0, 0.5)

        end

    end

    Label:SetTitle(Title)

    Label:SetDesc(Description)

    return Frame, Label

end

-- [Lyra Plus] Notificações v2: cartão de vidro, ícone próprio, entrada com mola, saída suave,
-- arrastar para o lado fecha, pausa no toque/hover, agrupa repetidas (x2, x3...), máximo na tela.
local NOTIFY_ICON = "rbxassetid://88716597559546"
local NOTIFY_WIDTH = 290
local NOTIFY_MAX = 4

local NotificationContainer = Create("Frame", ScreenGui, {
    Name = "NotificationContainer", Size = UDim2.new(0, NOTIFY_WIDTH, 1, -20), Position = UDim2.new(1, -(NOTIFY_WIDTH + 14), 1, -14),
    AnchorPoint = Vector2.new(0, 1), BackgroundTransparency = 1, ZIndex = 999
}, {Create("UIListLayout", {SortOrder = "LayoutOrder", Padding = UDim.new(0, 0), VerticalAlignment = "Bottom", HorizontalAlignment = "Right"})})

local ActiveNotifications = {}
local NotifyOrder = 0

local function NotifyTypeColor(kind)
    if kind == "Success" then return Color3.fromRGB(70, 220, 130) end
    if kind == "Warning" then return Color3.fromRGB(255, 188, 66) end
    if kind == "Error" then return Color3.fromRGB(255, 82, 82) end
    return Theme["Color Theme"]
end

local function TI(t, style, dir) return TweenInfo.new(t, style or Enum.EasingStyle.Quint, dir or Enum.EasingDirection.Out) end
local function Play(obj, info, props) local tw = TweenService:Create(obj, info, props); tw:Play(); return tw end

local function BuildNotification(Configs)
    Configs = Configs or {}
    local Title = tostring(Configs[1] or Configs.Title or "Lyra")
    local Description = tostring(Configs[2] or Configs.Description or Configs.Text or Configs.Content or "")
    local Duration = tonumber(Configs[3] or Configs.Duration) or 5
    local Type = Configs.Type or "Info"
    local Image = Configs.Image or Configs.Icon or NOTIFY_ICON
    if type(Image) == "string" and redzlib.GetIcon then Image = redzlib:GetIcon(Image) end
    if type(Image) == "number" then Image = "rbxassetid://" .. Image end
    local TypeColor = NotifyTypeColor(Type)
    local compact = Configs.Compact == true

    -- Agrupa notificação igual que ainda está na tela
    if Configs.Group ~= false then
        for _, n in ipairs(ActiveNotifications) do
            if n.Alive and n.Key == Title .. "\0" .. Description then
                n:Bump(Duration)
                return n
            end
        end
    end

    NotifyOrder = NotifyOrder - 1
    -- Holder ocupa espaço na lista (altura animada); o cartão desliza dentro dele
    local Holder = Create("Frame", NotificationContainer, {
        Name = "LyraNotify", Size = UDim2.new(1, 0, 0, 0), BackgroundTransparency = 1, LayoutOrder = -NotifyOrder, ClipsDescendants = false
    })
    -- Frame comum (CanvasGroup redesenhava a cada quadro da animação e pesava no celular)
    local Card = Create("Frame", Holder, {
        Name = "Card", Size = UDim2.new(1, 0, 0, 56), Position = UDim2.new(0, NOTIFY_WIDTH + 40, 0, 0),
        BackgroundColor3 = Color3.fromRGB(16, 14, 20), BackgroundTransparency = 0.06, BorderSizePixel = 0
    })
    Make("Corner", Card, UDim.new(0, 12))
    local Scale = Create("UIScale", Card, {Scale = 0.9})
    Create("UIGradient", Card, {
        Rotation = 90,
        Color = ColorSequence.new(Color3.fromRGB(255, 255, 255), Color3.fromRGB(200, 196, 210))
    })
    -- contorno com brilho na cor do tipo
    local EdgeFrame = Create("Frame", Holder, {Name = "Edge", Size = UDim2.new(1, 0, 0, 56), Position = Card.Position, BackgroundTransparency = 1})
    Make("Corner", EdgeFrame, UDim.new(0, 12))
    local Stroke = Create("UIStroke", EdgeFrame, {Color = TypeColor, Thickness = 1.2, Transparency = 1, ApplyStrokeMode = "Border"})
    local StrokeGrad = Create("UIGradient", Stroke, {
        Rotation = 0,
        Color = ColorSequence.new(TypeColor, Color3.fromRGB(255, 255, 255)),
        Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.55, 0.55), NumberSequenceKeypoint.new(1, 0.85)})
    })

    -- faixa de destaque à esquerda
    local Accent = Create("Frame", Card, {
        Name = "Accent", Size = UDim2.new(0, 3, 1, -18), Position = UDim2.new(0, 7, 0, 9),
        BackgroundColor3 = TypeColor, BorderSizePixel = 0
    })
    Make("Corner", Accent, UDim.new(1, 0))
    -- brilho suave atrás do ícone
    local Glow = Create("Frame", Card, {
        Name = "Glow", Size = UDim2.new(0, 70, 0, 70), Position = UDim2.new(0, 34, 0.5, 0), AnchorPoint = Vector2.new(0.5, 0.5),
        BackgroundColor3 = TypeColor, BackgroundTransparency = 0.86, BorderSizePixel = 0
    })
    Make("Corner", Glow, UDim.new(1, 0))
    Create("UIGradient", Glow, {Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(1, 1)}), Rotation = 0})

    -- selo redondo com o ícone
    local Badge = Create("Frame", Card, {
        Name = "Badge", Size = UDim2.new(0, 32, 0, 32), Position = UDim2.new(0, 18, 0, 12),
        BackgroundColor3 = Color3.fromRGB(26, 23, 32), BorderSizePixel = 0
    })
    Make("Corner", Badge, UDim.new(1, 0))
    Create("UIStroke", Badge, {Color = TypeColor, Thickness = 1.4, Transparency = 0.25, ApplyStrokeMode = "Border"})
    local Icon = Create("ImageLabel", Badge, {
        Name = "NotificationIcon", Size = UDim2.new(1, -6, 1, -6), Position = UDim2.new(0.5, 0, 0.5, 0), AnchorPoint = Vector2.new(0.5, 0.5),
        BackgroundTransparency = 1, Image = Image, ScaleType = Enum.ScaleType.Fit
    })
    Make("Corner", Icon, UDim.new(1, 0))
    -- bolinha de status no canto do selo
    local Dot = Create("Frame", Badge, {
        Name = "TypeDot", Size = UDim2.new(0, 9, 0, 9), Position = UDim2.new(1, -7, 1, -7),
        BackgroundColor3 = TypeColor, BorderSizePixel = 0, ZIndex = 3
    })
    Make("Corner", Dot, UDim.new(1, 0))
    Create("UIStroke", Dot, {Color = Color3.fromRGB(16, 14, 20), Thickness = 2})

    local TitleLabel = Create("TextLabel", Card, {
        Name = "Title", Size = UDim2.new(1, -96, 0, 16), Position = UDim2.new(0, 60, 0, 10), BackgroundTransparency = 1,
        Text = Title, TextColor3 = Color3.fromRGB(250, 248, 255), TextSize = 13, Font = Enum.Font.GothamBold,
        TextXAlignment = "Left", TextTruncate = "AtEnd"
    })
    local CountLabel = Create("TextLabel", Card, {
        Name = "Count", Size = UDim2.new(0, 0, 0, 14), AutomaticSize = "X", Position = UDim2.new(0, 60, 0, 11),
        BackgroundColor3 = TypeColor, BackgroundTransparency = 0.25, Text = "", TextColor3 = Color3.fromRGB(16, 14, 20),
        TextSize = 9, Font = Enum.Font.GothamBlack, Visible = false
    })
    Make("Corner", CountLabel, UDim.new(1, 0))
    Create("UIPadding", CountLabel, {PaddingLeft = UDim.new(0, 5), PaddingRight = UDim.new(0, 5)})
    local DescLabel = Create("TextLabel", Card, {
        Name = "Desc", Size = UDim2.new(1, -96, 0, 14), Position = UDim2.new(0, 60, 0, 28), BackgroundTransparency = 1,
        Text = Description, TextColor3 = Color3.fromRGB(190, 184, 204), TextSize = 11, Font = Enum.Font.Gotham,
        TextXAlignment = "Left", TextYAlignment = "Top", TextWrapped = true
    })

    local CloseBtn = Create("ImageButton", Card, {
        Name = "Close", Size = UDim2.new(0, 22, 0, 22), Position = UDim2.new(1, -30, 0, 9),
        BackgroundColor3 = Color3.fromRGB(255, 255, 255), BackgroundTransparency = 0.94, AutoButtonColor = false,
        Image = redzlib.Icons and redzlib.Icons["x"] or "", ImageColor3 = Color3.fromRGB(200, 194, 214), ImageTransparency = 0.2
    })
    Make("Corner", CloseBtn, UDim.new(1, 0))
    Create("UIPadding", CloseBtn, {PaddingTop = UDim.new(0, 6), PaddingBottom = UDim.new(0, 6), PaddingLeft = UDim.new(0, 6), PaddingRight = UDim.new(0, 6)})
    CloseBtn.MouseEnter:Connect(function() Play(CloseBtn, TI(0.15), {BackgroundTransparency = 0.82, ImageColor3 = Color3.fromRGB(255, 255, 255)}) end)
    CloseBtn.MouseLeave:Connect(function() Play(CloseBtn, TI(0.15), {BackgroundTransparency = 0.94, ImageColor3 = Color3.fromRGB(200, 194, 214)}) end)

    -- barra de tempo
    local BarBack = Create("Frame", Card, {
        Name = "TimeBack", Size = UDim2.new(1, -24, 0, 2), Position = UDim2.new(0, 12, 1, -5),
        BackgroundColor3 = Color3.fromRGB(255, 255, 255), BackgroundTransparency = 0.93, BorderSizePixel = 0
    })
    Make("Corner", BarBack, UDim.new(1, 0))
    local TimeBar = Create("Frame", BarBack, {
        Name = "LyraTimeBar", Size = UDim2.new(1, 0, 1, 0), BackgroundColor3 = TypeColor, BorderSizePixel = 0
    })
    Make("Corner", TimeBar, UDim.new(1, 0))
    Create("UIGradient", TimeBar, {Color = ColorSequence.new(TypeColor, Color3.fromRGB(255, 255, 255)), Transparency = NumberSequence.new(0, 0.2)})

    -- botões opcionais: Buttons = {{"Sim", function() end}, {"Não"}}
    local NotifyButtons = Configs.Buttons or Configs.Options
    local Row
    if type(NotifyButtons) == "table" and #NotifyButtons > 0 then
        Row = Create("Frame", Card, {
            Name = "Buttons", Size = UDim2.new(1, -72, 0, 22), BackgroundTransparency = 1
        }, {Create("UIListLayout", {FillDirection = "Horizontal", Padding = UDim.new(0, 6), HorizontalAlignment = "Left"})})
    end

    local self = {Frame = Holder, Card = Card, Key = Title .. "\0" .. Description, Alive = true, Count = 1}
    local timeLeft, total, paused = Duration, Duration, false
    local height = 56

    local function layout(animated)
        local descH = 0
        if DescLabel.Text ~= "" then
            local ok, bounds = pcall(function()
                return game:GetService("TextService"):GetTextSize(DescLabel.Text, DescLabel.TextSize, DescLabel.Font, Vector2.new(NOTIFY_WIDTH - 96, 1000))
            end)
            descH = math.clamp(ok and bounds.Y or 14, 12, 56)
        end
        DescLabel.Visible = descH > 0
        DescLabel.Size = UDim2.new(1, -96, 0, descH)
        local h = (descH > 0) and (30 + descH + 14) or 42
        if compact then h = math.max(h - 4, 40) end
        if Row then Row.Position = UDim2.new(0, 60, 0, h - 8); h = h + 26 end
        h = math.max(h, 56)
        height = h
        Card.Size = UDim2.new(1, 0, 0, h)
        EdgeFrame.Size = UDim2.new(1, 0, 0, h)
        if self.Alive then
            local target = UDim2.new(1, 0, 0, h + 8)
            if animated then Play(Holder, TI(0.32), {Size = target}) else Holder.Size = target end
        end
        -- empurra o título pra direita quando tem contador
        local cw = CountLabel.Visible and (CountLabel.AbsoluteSize.X + 6) or 0
        TitleLabel.Position = UDim2.new(0, 60 + cw, 0, 10)
        TitleLabel.Size = UDim2.new(1, -96 - cw, 0, 16)
    end

    local removing = false
    local function Remove(direction)
        if removing or not self.Alive then return end
        removing = true
        self.Alive = false
        for _, c in ipairs(self._conns or {}) do pcall(function() c:Disconnect() end) end
        for i, n in ipairs(ActiveNotifications) do if n == self then table.remove(ActiveNotifications, i) break end end
        local outX = (direction == -1) and -(NOTIFY_WIDTH + 40) or (NOTIFY_WIDTH + 40)
        local info = TI(0.28, Enum.EasingStyle.Quart, Enum.EasingDirection.In)
        Play(Card, info, {Position = UDim2.new(0, outX, 0, 0)})
        Play(EdgeFrame, info, {Position = UDim2.new(0, outX, 0, 0)})
        Play(Stroke, info, {Transparency = 1})
        Play(Scale, info, {Scale = 0.92})
        task.delay(0.2, function()
            if Holder.Parent then Play(Holder, TI(0.26), {Size = UDim2.new(1, 0, 0, 0)}) end
        end)
        task.delay(0.5, function() if Holder.Parent then Holder:Destroy() end end)
    end
    self.Remove = Remove

    if Row then
        for _, info in ipairs(NotifyButtons) do
            local bName = type(info) == "table" and (info[1] or info.Name or info.Title) or tostring(info)
            local bCallback = type(info) == "table" and (info[2] or info.Callback) or nil
            local B = Create("TextButton", Row, {
                Size = UDim2.new(0, 0, 1, 0), AutomaticSize = "X", BackgroundColor3 = TypeColor, BackgroundTransparency = 0.78,
                Text = tostring(bName), TextColor3 = Color3.fromRGB(250, 248, 255), TextSize = 10, Font = Enum.Font.GothamBold,
                AutoButtonColor = false, BorderSizePixel = 0
            })
            Make("Corner", B, UDim.new(0, 7))
            Create("UIPadding", B, {PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 10)})
            Create("UIStroke", B, {Color = TypeColor, Thickness = 1, Transparency = 0.5, ApplyStrokeMode = "Border"})
            B.MouseEnter:Connect(function() Play(B, TI(0.15), {BackgroundTransparency = 0.5}) end)
            B.MouseLeave:Connect(function() Play(B, TI(0.15), {BackgroundTransparency = 0.78}) end)
            B.Activated:Connect(function()
                if type(bCallback) == "function" then task.spawn(bCallback) end
                Remove(1)
            end)
        end
    end

    CloseBtn.Activated:Connect(function() Remove(1) end)

    -- pausa no hover (PC)
    Card.MouseEnter:Connect(function() paused = true; Play(Scale, TI(0.2), {Scale = 1.015}) end)
    Card.MouseLeave:Connect(function() paused = false; Play(Scale, TI(0.25), {Scale = 1}) end)

    -- arrastar para o lado fecha (celular e PC); segurar pausa o tempo
    local dragging, startX, dragInput = false, 0, nil
    Card.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging, startX, dragInput, paused = true, input.Position.X, input, true
        end
    end)
    local conns = {}
    conns[1] = UserInputService.InputChanged:Connect(function(input)
        if not dragging or not self.Alive then return end
        if input == dragInput or input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
            local dx = input.Position.X - startX
            local damp = dx < 0 and dx * 0.35 or dx
            Card.Position = UDim2.new(0, damp, 0, 0)
            EdgeFrame.Position = Card.Position
        end
    end)
    conns[2] = UserInputService.InputEnded:Connect(function(input)
        if not dragging then return end
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging, paused = false, false
            if not self.Alive then return end
            local dx = Card.Position.X.Offset
            if dx > 70 then
                Remove(1)
            else
                local back = TI(0.35, Enum.EasingStyle.Back)
                Play(Card, back, {Position = UDim2.new(0, 0, 0, 0)})
                Play(EdgeFrame, back, {Position = UDim2.new(0, 0, 0, 0)})
            end
        end
    end)

    self._conns = conns
    -- ZIndex é global: sem isto o cartão ficava atrás da janela quando os dois se encontravam
    for _, d in ipairs(Holder:GetDescendants()) do
        if d:IsA("GuiObject") then d.ZIndex = d.ZIndex + 1000 end
    end
    -- entrada: abre espaço, desliza com mola, aparece e o selo dá um "pop"
    layout(false)
    Holder.Size = UDim2.new(1, 0, 0, 0)
    Play(Holder, TI(0.34), {Size = UDim2.new(1, 0, 0, height + 8)})
    task.delay(0.05, function()
        if not self.Alive then return end
        local spring = TI(0.55, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
        Play(Card, spring, {Position = UDim2.new(0, 0, 0, 0)})
        Play(EdgeFrame, spring, {Position = UDim2.new(0, 0, 0, 0)})
        Play(Stroke, TI(0.45), {Transparency = 0.15})
        Play(Scale, TI(0.5, Enum.EasingStyle.Back), {Scale = 1})
        Badge.Size = UDim2.new(0, 18, 0, 18); Badge.Position = UDim2.new(0, 25, 0, 19)
        task.delay(0.12, function()
            if Badge.Parent then Play(Badge, TI(0.45, Enum.EasingStyle.Back), {Size = UDim2.new(0, 32, 0, 32), Position = UDim2.new(0, 18, 0, 12)}) end
        end)
    end)
    -- brilho do contorno passeando uma vez
    if not Settings.LiteMode then
        StrokeGrad.Rotation = -40
        Play(StrokeGrad, TI(1.2, Enum.EasingStyle.Sine), {Rotation = 40})
    end

    function self:Close() Remove(1) end
    function self:Update(NewTitle, NewText)
        if not self.Alive then return end
        if NewTitle ~= nil then TitleLabel.Text = tostring(NewTitle) end
        if NewText ~= nil then DescLabel.Text = tostring(NewText) end
        self.Key = TitleLabel.Text .. "\0" .. DescLabel.Text
        layout(true)
    end
    function self:SetType(NewType)
        TypeColor = NotifyTypeColor(NewType)
        for _, o in ipairs({Accent, Glow, Dot, TimeBar, CountLabel}) do Play(o, TI(0.25), {BackgroundColor3 = TypeColor}) end
        Play(Stroke, TI(0.25), {Color = TypeColor})
        local bs = Badge:FindFirstChildOfClass("UIStroke"); if bs then Play(bs, TI(0.25), {Color = TypeColor}) end
        StrokeGrad.Color = ColorSequence.new(TypeColor, Color3.fromRGB(255, 255, 255))
        local tg = TimeBar:FindFirstChildOfClass("UIGradient"); if tg then tg.Color = ColorSequence.new(TypeColor, Color3.fromRGB(255, 255, 255)) end
    end
    function self:SetIcon(img)
        if type(img) == "number" then img = "rbxassetid://" .. img end
        Icon.Image = img or NOTIFY_ICON
    end
    function self:Bump(newDuration)
        if not self.Alive then return end
        self.Count = self.Count + 1
        CountLabel.Text = "x" .. self.Count
        CountLabel.Visible = true
        task.defer(function() if self.Alive then layout(false) end end)
        timeLeft = math.max(timeLeft, tonumber(newDuration) or total)
        total = math.max(total, timeLeft)
        Scale.Scale = 1.04
        Play(Scale, TI(0.35, Enum.EasingStyle.Back), {Scale = 1})
    end

    table.insert(ActiveNotifications, self)
    -- limite na tela: tira a mais antiga
    while #ActiveNotifications > NOTIFY_MAX do
        ActiveNotifications[1]:Remove(1)
    end

    if Duration > 0 then
        task.spawn(function()
            local last = os.clock()
            while self.Alive and Holder.Parent do
                local now = os.clock()
                local dt = now - last
                last = now
                if not paused then timeLeft = timeLeft - dt end
                TimeBar.Size = UDim2.new(math.clamp(timeLeft / total, 0, 1), 0, 1, 0)
                if timeLeft <= 0 then Remove(1) break end
                RunService.RenderStepped:Wait()
            end
        end)
    else
        BarBack.Visible = false
    end

    return self
end

function redzlib:Notify(Configs)
    return BuildNotification(Configs)
end

function redzlib:SetNotifyIcon(img)
    if type(img) == "number" then img = "rbxassetid://" .. img end
    NOTIFY_ICON = img or NOTIFY_ICON
end

-- "ios" (verde) ou "theme" (cor do tema) mudam a cor; "Vidro", "Gota", "Ícone", "Neon", "Natal" e "Arcade" mudam o desenho
function redzlib:SetToggleStyle(style)
    local look
    for _, name in ipairs(redzlib.ToggleLooks) do
        if name == style or (name == "Ícone" and (style == "Icone" or style == "Icon")) then look = name end
    end
    if look then
        Settings.ToggleLook = look
        redzlib.Save.ToggleLook = look
        SaveJson("Lyra library V1.json", redzlib.Save)
    else
        Settings.ToggleStyle = (style == "theme") and "theme" or "ios"
    end
    for _, visual in ipairs(redzlib.ToggleVisuals) do
        if visual.Track and visual.Track.Parent then
            if look then visual.Restyle() else visual.Render(true) end
        end
    end
    if look and redzlib._OnToggleLook then redzlib._OnToggleLook(look) end
end
function redzlib:GetToggleStyle() return Settings.ToggleLook end

function redzlib:SetNotifyLimit(n) NOTIFY_MAX = math.max(1, tonumber(n) or NOTIFY_MAX) end

function redzlib:ClearNotifications()
    for i = #ActiveNotifications, 1, -1 do ActiveNotifications[i]:Remove(1) end
end

function redzlib:ActionNotice(actionName, enabled)
    -- [Lyra Plus] Pode desligar com redzlib.Settings.ActionNotices = false; fica mudo ao carregar configs.
    if Settings.ActionNotices == false or redzlib._SilentNotices then return end
    local tr = function(s) return (redzlib.Translate and redzlib.Translate(s)) or s end
    local title, kind
    if enabled == nil then
        title, kind = tr("Executado"), "Info"
    elseif enabled then
        title, kind = tr("Ativado"), "Success"
    else
        title, kind = tr("Desativado"), "Error"
    end
    return BuildNotification({Title = title, Text = tostring(actionName), Duration = 2.4, Type = kind, Compact = true})
end


function redzlib:GetIcon(index)

    if type(index) ~= "string" or index:find("rbxassetid://") or #index == 0 then return index end

    index = string.lower(index):gsub("lucide", ""):gsub("-", "")

    if self.Icons[index] then return self.Icons[index] end

    for Name, Icon in pairs(self.Icons) do

        if Name == index then return Icon end

    end

    return index

end

function redzlib:SetTheme(NewTheme)
    if not VerifyTheme(NewTheme) then return false end

    redzlib.Save.Theme = NewTheme
    SaveJson("Lyra library V1.json", redzlib.Save)
    Theme = redzlib.Themes[NewTheme]
    Connection:FireConnection("ThemeChanging", NewTheme)

    for _, visual in ipairs(redzlib.ToggleVisuals) do
        if visual.Slider and visual.Slider.Parent then
            visual.Render(false)
        end
        if visual.Glow and visual.Glow.Parent then
            visual.Glow.Color = Theme["Color Theme"]
            visual.Glow.Transparency = visual.Active and 0.28 or 0.88
        end
        if visual.Stroke and visual.Stroke.Parent then
            visual.Stroke.Color = Theme["Color Theme"]
        end
    end

    local alive = {}
    local twoTone = redzlib._TwoToneBorder()
    for _, entry in ipairs(redzlib.Instances) do
        local obj = entry and entry.Instance
        if obj and obj.Parent then
            table.insert(alive, entry)
            local role = entry.Type
            pcall(function()
                if role == "Gradient" then
                    obj.Color = Theme["Color Hub 1"]
                elseif role == "TwoTone" then
                    obj.Color = twoTone
                elseif role == "Element" then
                    obj.BackgroundColor3 = Theme["Color Element"] or Theme["Color Hub 2"]
                elseif role == "Frame" then
                    obj.BackgroundColor3 = Theme["Color Hub 2"]
                elseif role == "Stroke" then
                    local prop = GetColor(obj)
                    if prop ~= "" then obj[prop] = Theme["Color Stroke"] end
                elseif role == "Theme" or role == "ScrollBar" then
                    local prop = GetColor(obj)
                    if prop ~= "" then obj[prop] = Theme["Color Theme"] end
                elseif role == "Text" then
                    local prop = GetColor(obj)
                    if prop ~= "" then obj[prop] = Theme["Color Text"] end
                    if obj:IsA("TextBox") then obj.PlaceholderColor3 = Theme["Color Dark Text"] end
                elseif role == "DarkText" then
                    local prop = GetColor(obj)
                    if prop ~= "" then obj[prop] = Theme["Color Dark Text"] end
                end
            end)
        end
    end
    redzlib.Instances = alive
    Connection:FireConnection("ThemeChanged", NewTheme)
    return true
end

function redzlib:SetAccentColor(NewColor)
    if typeof(NewColor) ~= "Color3" then return false end
    Theme["Color Theme"] = NewColor
    Theme["Color Stroke"] = NewColor:Lerp(Color3.fromRGB(30, 26, 30), 0.28)
    Theme["Color Element Stroke"] = NewColor:Lerp(Color3.fromRGB(18, 16, 18), 0.42)
    Theme["Color Hub 1"] = ColorSequence.new({
        ColorSequenceKeypoint.new(0, NewColor:Lerp(Color3.fromRGB(10, 9, 11), 0.72)),
        ColorSequenceKeypoint.new(0.5, NewColor:Lerp(Color3.fromRGB(16, 14, 17), 0.42)),
        ColorSequenceKeypoint.new(1, NewColor:Lerp(Color3.fromRGB(10, 9, 11), 0.72))
    })

    local twoTone = redzlib._TwoToneBorder()
    for _, entry in ipairs(redzlib.Instances) do
        local obj = entry.Instance
        if obj and obj.Parent then
            if entry.Type == "Gradient" then
                obj.Color = Theme["Color Hub 1"]
            elseif entry.Type == "TwoTone" then
                obj.Color = twoTone
            elseif entry.Type == "Element" then
                obj.BackgroundColor3 = Theme["Color Element"] or Theme["Color Hub 2"]
            elseif entry.Type == "Frame" then
                obj.BackgroundColor3 = Theme["Color Hub 2"]
            elseif entry.Type == "Stroke" then
                local prop = GetColor(obj)
                if prop ~= "" then obj[prop] = Theme["Color Stroke"] end
            elseif entry.Type == "Theme" then
                local prop = GetColor(obj)
                if prop ~= "" then obj[prop] = Theme["Color Theme"] end
            elseif entry.Type == "Text" then
                local prop = GetColor(obj)
                if prop ~= "" then obj[prop] = Theme["Color Text"] end
            elseif entry.Type == "DarkText" then
                local prop = GetColor(obj)
                if prop ~= "" then obj[prop] = Theme["Color Dark Text"] end
            elseif entry.Type == "ScrollBar" then
                local prop = GetColor(obj)
                if prop ~= "" then obj[prop] = Theme["Color Theme"] end
            end
        end
    end
    
    for _, visual in ipairs(redzlib.ToggleVisuals) do
        if visual.Slider and visual.Slider.Parent then
            visual.Render(false)
        end
        if visual.Glow and visual.Glow.Parent then
            visual.Glow.Color = NewColor
            visual.Glow.Transparency = visual.Active and 0.28 or 0.88
        end
        if visual.Stroke and visual.Stroke.Parent then visual.Stroke.Color = NewColor end
    end
    
    if LyraThemeStudio then
        LyraThemeStudio.Accent = NewColor
        LyraThemeStudio:SyncAccent(NewColor, 0.18)
    end
    
    for _, inst in ipairs(ScreenGui:GetDescendants()) do -- [Lyra Plus] antes usava MainFrame (nil aqui) e dava erro
        if inst:IsA("UIStroke") then
            if inst.Name == "LyraLiquidGlassNeonGlow" or inst.Name == "LyraTabNeonGlow" or inst:GetAttribute("LyraAccentSync") == true then
                inst.Color = NewColor
            end
        elseif (inst:IsA("ImageLabel") or inst:IsA("ImageButton")) and inst:GetAttribute("LyraAccentSync") == true then
            inst.ImageColor3 = NewColor
        end
    end
    if MainNeonGlow and MainNeonGlow.Parent then MainNeonGlow.Color = NewColor end
    Connection:FireConnection("ThemeChanged", "Custom")
    return true
end

function redzlib:AddTheme(Name, Palette)
    if type(Name) ~= "string" or Name == "" or type(Palette) ~= "table" then return false end
    local required = {"Color Hub 1", "Color Hub 2", "Color Stroke", "Color Theme", "Color Text", "Color Dark Text", "Color Element", "Color Element Stroke"}
    for _, key in ipairs(required) do
        if Palette[key] == nil then return false end
    end
    redzlib.Themes[Name] = Palette
    return true
end

function redzlib:SetScale(NewScale)

    NewScale = ViewportSize.Y / math.clamp(NewScale, 300, 2000)

    UIScale, ScreenGui.Scale.Scale = NewScale, NewScale

end

redzlib.VisualSettings = redzlib.VisualSettings or {
    Profile = "Glass", Motion = "Smooth", Performance = "Balanced",
    Layout = "Responsive", CornerRadius = 12, Transparency = 0.08,
    GlowIntensity = 0.55, MotionDuration = 0.24, ReducedMotion = false
}
redzlib.MotionPresets = redzlib.MotionPresets or {
    Smooth = {Duration = 0.24, Style = Enum.EasingStyle.Quad, Direction = Enum.EasingDirection.Out},
    Snappy = {Duration = 0.14, Style = Enum.EasingStyle.Quart, Direction = Enum.EasingDirection.Out},
    Spring = {Duration = 0.34, Style = Enum.EasingStyle.Back, Direction = Enum.EasingDirection.Out},
    Soft = {Duration = 0.40, Style = Enum.EasingStyle.Sine, Direction = Enum.EasingDirection.Out},
    Linear = {Duration = 0.20, Style = Enum.EasingStyle.Linear, Direction = Enum.EasingDirection.Out}
}
redzlib.LayoutPresets = {"Responsive", "Compact", "Spacious", "Centered", "Sidebar", "Floating", "Grid", "Horizontal", "Vertical"}
redzlib.VisualProfiles = {
    Glass = {Transparency = 0.08, GlowIntensity = 0.55, CornerRadius = 12},
    Minimal = {Transparency = 0.02, GlowIntensity = 0, CornerRadius = 8},
    Neon = {Transparency = 0.10, GlowIntensity = 0.90, CornerRadius = 12},
    Soft = {Transparency = 0.14, GlowIntensity = 0.25, CornerRadius = 16},
    Premium = {Transparency = 0.06, GlowIntensity = 0.70, CornerRadius = 14},
    Flat = {Transparency = 0, GlowIntensity = 0, CornerRadius = 6}
}

function redzlib:SetMotionPreset(name)
    local preset = self.MotionPresets[name]
    if not preset then return false end
    self.VisualSettings.Motion = name
    self.VisualSettings.MotionDuration = preset.Duration
    self.VisualSettings.MotionStyle = preset.Style
    self.VisualSettings.MotionDirection = preset.Direction
    return true
end

function redzlib:SetVisualProfile(name)
    local profile = self.VisualProfiles[name]
    if not profile then return false end
    for key, value in pairs(profile) do self.VisualSettings[key] = value end
    self.VisualSettings.Profile = name
    return true
end

function redzlib:SetLayoutPreset(name)
    for _, preset in ipairs(self.LayoutPresets) do
        if preset == name then self.VisualSettings.Layout = name; return true end
    end
    return false
end

function redzlib:SetPerformanceMode(mode)
    if mode ~= "Performance" and mode ~= "Balanced" and mode ~= "Visual" then return false end
    self.VisualSettings.Performance = mode
    self.VisualSettings.ReducedMotion = mode == "Performance"
    if mode == "Performance" then
        self.VisualSettings.GlowIntensity = 0
    elseif mode == "Balanced" then
        self.VisualSettings.GlowIntensity = 0.45
    else
        self.VisualSettings.GlowIntensity = 0.85
    end
    return true
end

function redzlib:GetThemeNames()
    local names = {}
    for name in pairs(self.Themes) do table.insert(names, name) end
    table.sort(names)
    return names
end

function redzlib:CreateSnapshot()
    local themeName = self.Save and self.Save.Theme or nil
    local accent = Theme and Theme["Color Theme"] or Color3.fromRGB(160, 55, 245)
    return {
        Version = 16, Theme = themeName,
        Accent = {R = math.floor(accent.R * 255 + 0.5), G = math.floor(accent.G * 255 + 0.5), B = math.floor(accent.B * 255 + 0.5)},
        VisualSettings = table.clone(self.VisualSettings)
    }
end

function redzlib:RestoreSnapshot(snapshot)
    if type(snapshot) ~= "table" then return false end
    if type(snapshot.Theme) == "string" and self.Themes[snapshot.Theme] then self:SetTheme(snapshot.Theme) end
    local accent = snapshot.Accent
    if type(accent) == "table" and tonumber(accent.R) and tonumber(accent.G) and tonumber(accent.B) then
        self:SetAccentColor(Color3.fromRGB(math.clamp(tonumber(accent.R), 0, 255), math.clamp(tonumber(accent.G), 0, 255), math.clamp(tonumber(accent.B), 0, 255)))
    end
    if type(snapshot.VisualSettings) == "table" then
        for key, value in pairs(snapshot.VisualSettings) do
            if self.VisualSettings[key] ~= nil and type(value) == type(self.VisualSettings[key]) then self.VisualSettings[key] = value end
        end
    end
    return true
end

function redzlib:ResetVisualSettings()
    self.VisualSettings = {
        Profile = "Glass", Motion = "Smooth", Performance = "Balanced", Layout = "Responsive",
        CornerRadius = 12, Transparency = 0.08, GlowIntensity = 0.55, MotionDuration = 0.24, ReducedMotion = false
    }
    return true
end

function redzlib:MakeWindow(Configs)

    local WTitle = Configs[1] or Configs.Name or Configs.Title or "Lyra Library V7"

    local WMiniText = Configs[2] or Configs.SubTitle or "by: Lyra"

    Settings.ScriptFile = Configs[3] or Configs.SaveFolder or false

    local IsMobile = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled

    local BaseSizeX = IsMobile and 580 or redzlib.Save.UISize[1]

    local BaseSizeY = IsMobile and 420 or redzlib.Save.UISize[2]

    local BaseTabSize = IsMobile and 150 or redzlib.Save.TabSize

    local MainFrame = InsertTheme(Create("ImageButton", ScreenGui, {

        Size = UDim2.fromOffset(BaseSizeX, BaseSizeY), Position = UDim2.new(0.5, -BaseSizeX/2, 0.5, -BaseSizeY/2),

        BackgroundTransparency = 0.18, BackgroundColor3 = Color3.fromRGB(24, 10, 38), Name = "Hub", ClipsDescendants = true

    }), "Main")

    Make("Stroke", MainFrame, {Color = Color3.fromRGB(150, 35, 245), Thickness = 1.6})

    local MainNeonGlow = Instance.new("UIStroke")
    MainNeonGlow.Name = "LyraLiquidGlassNeonGlow"
    MainNeonGlow.Color = Color3.fromRGB(135, 35, 235)
    MainNeonGlow.Thickness = 6.5
    MainNeonGlow.Transparency = 0.56
    MainNeonGlow.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    MainNeonGlow.Parent = MainFrame

    Make("Corner", MainFrame, UDim.new(0, 16))

    local WindowIntroScale = Instance.new("UIScale")
    WindowIntroScale.Name = "LyraWindowIntroScale"
    WindowIntroScale.Scale = 0.965
    WindowIntroScale.Parent = MainFrame
    MainFrame.BackgroundTransparency = 0.32
    task.defer(function()
        if MainFrame and MainFrame.Parent then
            TweenService:Create(WindowIntroScale, TweenInfo.new(0.42, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Scale = 1}):Play()
            TweenService:Create(MainFrame, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {BackgroundTransparency = 0.3}):Play()
        end
    end)

    local AuroraLayer = Instance.new("Frame")
    AuroraLayer.Name = "LyraAuroraLayer"
    AuroraLayer.BackgroundColor3 = Color3.fromRGB(105, 25, 185)
    AuroraLayer.BackgroundTransparency = 0.74
    AuroraLayer.BorderSizePixel = 0
    AuroraLayer.Size = UDim2.new(1, 0, 1, 0) -- [Lyra Plus] cobre a UI inteira
    AuroraLayer.Position = UDim2.new(0, 0, 0, 0)
    AuroraLayer.ZIndex = 1
    AuroraLayer.Active = false
    AuroraLayer.Parent = MainFrame
    local AuroraGradient = Instance.new("UIGradient")
    AuroraGradient.Rotation = 0
    AuroraGradient.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(45, 5, 90)),
        ColorSequenceKeypoint.new(0.5, Color3.fromRGB(155, 55, 245)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(35, 5, 75))
    })
    AuroraGradient.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0.95), NumberSequenceKeypoint.new(0.5, 0.48), NumberSequenceKeypoint.new(1, 0.95)})
    AuroraGradient.Parent = AuroraLayer
    -- [Lyra Plus] tween infinito: o motor do Roblox anima sozinho, sem thread em Lua
    TweenService:Create(AuroraGradient, TweenInfo.new(16, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1), {Rotation = 360}):Play()

    local ParticleRandom = Random.new()
    local LyraParticles = {}
    local LyraShineInterval = 3
    local LyraParticlesEnabled = true
    for particleIndex = 1, 6 do
        local particle = Instance.new("Frame")
        particle.Name = "LyraAmbientParticle"
        local diameter = ParticleRandom:NextNumber(2, 4)
        particle.Size = UDim2.fromOffset(diameter, diameter)
        particle.Position = UDim2.new(ParticleRandom:NextNumber(0.04, 0.96), 0, ParticleRandom:NextNumber(0.12, 0.9), 0)
        particle.BackgroundColor3 = Color3.fromRGB(218, 175, 255)
        particle.BackgroundTransparency = ParticleRandom:NextNumber(0.18, 0.48)
        particle.BorderSizePixel = 0
        particle.ZIndex = 1
        particle.Active = false
        particle.Parent = MainFrame
        table.insert(LyraParticles, particle)
        local particleCorner = Instance.new("UICorner")
        particleCorner.CornerRadius = UDim.new(1, 0)
        particleCorner.Parent = particle
        task.spawn(function()
            while particle and particle.Parent do
                local destination = UDim2.new(
                    math.clamp(particle.Position.X.Scale + ParticleRandom:NextNumber(-0.035, 0.035), 0.02, 0.98), 0,
                    math.clamp(particle.Position.Y.Scale - ParticleRandom:NextNumber(0.025, 0.09), 0.08, 0.94), 0
                )
                local tween = TweenService:Create(particle, TweenInfo.new(ParticleRandom:NextNumber(2.8, 4.8), Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
                    Position = destination,
                    BackgroundTransparency = ParticleRandom:NextNumber(0.18, 0.75)
                })
                tween:Play(); tween.Completed:Wait()
                if particle and particle.Parent then
                    particle.Position = UDim2.new(ParticleRandom:NextNumber(0.04, 0.96), 0, ParticleRandom:NextNumber(0.15, 0.92), 0)
                end
            end
        end)
    end

local BackgroundImage = Instance.new("ImageLabel")
BackgroundImage.Name = "LyraBackground"
BackgroundImage.Parent = MainFrame
BackgroundImage.Size = UDim2.new(1, 0, 1, 0)
BackgroundImage.Position = UDim2.new(0, 0, 0, 0)
BackgroundImage.BackgroundTransparency = 1
BackgroundImage.Image = "rbxassetid://104416738694306"
BackgroundImage.ScaleType = Enum.ScaleType.Crop
BackgroundImage.ImageTransparency = 0.07
BackgroundImage.ImageColor3 = Color3.fromRGB(255, 242, 255)
BackgroundImage.ZIndex = 0
BackgroundImage.Active = false

local BackgroundCorner = Instance.new("UICorner")
BackgroundCorner.CornerRadius = UDim.new(0, 16)
BackgroundCorner.Parent = BackgroundImage

local BackgroundLift = Instance.new("Frame")
BackgroundLift.Name = "LyraBackgroundLift"
BackgroundLift.Size = UDim2.fromScale(1, 1)
BackgroundLift.Position = UDim2.fromScale(0, 0)
BackgroundLift.BackgroundColor3 = Color3.fromRGB(174, 125, 255)
BackgroundLift.BackgroundTransparency = 0.91
BackgroundLift.BorderSizePixel = 0
BackgroundLift.ZIndex = 0
BackgroundLift.Active = false
BackgroundLift.Parent = MainFrame
local BackgroundLiftCorner = Instance.new("UICorner")
BackgroundLiftCorner.CornerRadius = UDim.new(0, 16)
BackgroundLiftCorner.Parent = BackgroundLift

MainFrame.BackgroundTransparency = 1

    Make("Gradient", MainFrame, {Rotation = 45})

    MakeDrag(MainFrame)

    local ImageID = "rbxassetid://88716597559546"

    local LeftImage = Create("ImageLabel", MainFrame, {

        Name = "LeftCharacterImage",

        Size = UDim2.new(0, 00, 0, 00),

        Position = UDim2.new(0, 5, 0, 5),

        BackgroundTransparency = 1,

        Image = ImageID,

        ScaleType = Enum.ScaleType.Fit,

        ZIndex = 10

    })

    Make("Corner", LeftImage, UDim.new(0, 12))

    -- fica dentro de uma camada própria que some quando a janela vira só a barra
    local CornerLayer = Create("Frame", MainFrame, {
        Name = "LyraCornerLayer", Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ZIndex = 1, Active = false
    })
    MainFrame:GetPropertyChangedSignal("Size"):Connect(function()
        CornerLayer.Visible = MainFrame.Size.Y.Offset > 120
    end)

    local RightImage = Create("ImageLabel", CornerLayer, {

        Name = "RightCharacterImage",

        Size = UDim2.new(0, 55, 0, 55),

        Position = UDim2.new(1, -66, 1, -64), -- embaixo: em cima ele tampava os botões de minimizar e fechar

        BackgroundTransparency = 1,

        Image = ImageID,

        ScaleType = Enum.ScaleType.Fit,

        ZIndex = 1

    })

    Make("Corner", RightImage, UDim.new(0, 12))

    -- [Lyra Plus] pulsar com tween infinito (antes: 60 mudanças por ciclo num loop em Lua)
    LeftImage.ImageTransparency, RightImage.ImageTransparency = 1, 1
    for _, img in ipairs({LeftImage, RightImage}) do
        TweenService:Create(img, TweenInfo.new(3.1, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {ImageTransparency = 0.4}):Play()
    end

    local function SetupHoverEffect(Image)

        local originalSize = Image.Size

        Image.MouseEnter:Connect(function()

            CreateTween({Image, "Size", UDim2.new(0, 60, 0, 60), 0.2})

        end)

        Image.MouseLeave:Connect(function()

            CreateTween({Image, "Size", originalSize, 0.2})

        end)

    end

    SetupHoverEffect(LeftImage)

    SetupHoverEffect(RightImage)

    local Components = Create("Folder", MainFrame, {Name = "Components"})

    local DropdownHolder = Create("Folder", ScreenGui, {Name = "Dropdown"})

    local TopBar = Create("Frame", Components, {Size = UDim2.new(1, 0, 0, 28), BackgroundTransparency = 1, Name = "Top Bar"})

    local LyraTitleIcon = Instance.new("ImageLabel")
    LyraTitleIcon.Name = "LyraTitleIcon"
    LyraTitleIcon.Parent = TopBar
    LyraTitleIcon.BackgroundTransparency = 1
    LyraTitleIcon.Image = "rbxassetid://88716597559546"
    LyraTitleIcon.Size = UDim2.fromOffset(23, 23)
    LyraTitleIcon.Position = UDim2.new(0, 12, 0.5, 0)
    LyraTitleIcon.AnchorPoint = Vector2.new(0, 0.5)
    LyraTitleIcon.ScaleType = Enum.ScaleType.Fit
    LyraTitleIcon.Active = false
    local LyraTitleIconCorner = Instance.new("UICorner")
    LyraTitleIconCorner.CornerRadius = UDim.new(1, 0)
    LyraTitleIconCorner.Parent = LyraTitleIcon

    local Title = InsertTheme(Create("TextLabel", TopBar, {

        Position = UDim2.new(0, 42, 0.5), AnchorPoint = Vector2.new(0, 0.5), AutomaticSize = "XY",

        Text = WTitle, TextXAlignment = "Left", TextSize = 17, TextColor3 = Theme["Color Text"],

        BackgroundTransparency = 1, Font = Enum.Font.Arcade, RichText = true, Name = "Title"

    }, {

        InsertTheme(Create("TextLabel", {

            Size = UDim2.fromScale(0, 1), AutomaticSize = "X", AnchorPoint = Vector2.new(0, 1),

            Position = UDim2.new(1, 5, 0.9), Text = WMiniText, TextColor3 = Theme["Color Dark Text"],

            BackgroundTransparency = 1, TextXAlignment = "Left", TextYAlignment = "Bottom",

            TextSize = 8, Font = Enum.Font.Gotham, RichText = true, Name = "SubTitle"

        }), "DarkText")

    }), "Text")

    Title.TextColor3 = Color3.fromRGB(155, 25, 255)
    -- [Lyra Plus] removido o "brilho" do título: era um gradiente todo branco (invisível) rodando em loop

    local HeaderDivider = Instance.new("Frame")
    HeaderDivider.Name = "LyraHeaderDivider"
    HeaderDivider.BorderSizePixel = 0
    HeaderDivider.BackgroundColor3 = Color3.fromRGB(150, 55, 235)
    HeaderDivider.BackgroundTransparency = 0.28
    HeaderDivider.Size = UDim2.new(1, -24, 0, 1)
    HeaderDivider.Position = UDim2.new(0, 12, 0, 28)
    HeaderDivider.ZIndex = 5
    HeaderDivider.Parent = Components
    local HeaderDividerGradient = Instance.new("UIGradient")
    HeaderDividerGradient.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.2, 0.15), NumberSequenceKeypoint.new(0.8, 0.15), NumberSequenceKeypoint.new(1, 1)})
    HeaderDividerGradient.Parent = HeaderDivider

    local MainScroll = InsertTheme(Create("ScrollingFrame", Components, {

        Size = UDim2.new(0, BaseTabSize, 1, -TopBar.Size.Y.Offset), Position = UDim2.new(0, 0, 0, TopBar.Size.Y.Offset),

        ScrollBarImageColor3 = Theme["Color Theme"], ScrollBarThickness = 3, BackgroundTransparency = 1,

        ScrollBarImageTransparency = 0.2, CanvasSize = UDim2.new(), AutomaticCanvasSize = "Y",

        ScrollingDirection = "Y", BorderSizePixel = 0, ClipsDescendants = true, Name = "Tab Scroll"

    }, {

        Create("UIPadding", {PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 10), PaddingTop = UDim.new(0, 10), PaddingBottom = UDim.new(0, 10)}),

        Create("UIListLayout", {Padding = UDim.new(0, 5), SortOrder = "LayoutOrder"})

    }), "ScrollBar")

    local Containers = Create("Frame", Components, {

        Size = UDim2.new(1, -MainScroll.Size.X.Offset, 1, -TopBar.Size.Y.Offset),

        Position = UDim2.new(0, MainScroll.Size.X.Offset, 0, TopBar.Size.Y.Offset),

        BackgroundTransparency = 1, ClipsDescendants = true, Name = "Containers"

    })

    local ControlSize1 = MakeDrag(Create("ImageButton", MainFrame, {

        Size = UDim2.new(0, 25, 0, 25), Position = MainFrame.Size, Active = true,

        AnchorPoint = Vector2.new(0.8, 0.8), BackgroundTransparency = 1, Name = "Control Hub Size"

    }))

    local ControlSize2 = MakeDrag(Create("ImageButton", MainFrame, {

        Size = UDim2.new(0, 15, 1, -30), Position = UDim2.new(0, MainScroll.Size.X.Offset, 1, 0),

        AnchorPoint = Vector2.new(0.5, 1), Active = true, BackgroundTransparency = 1, Name = "Control Tab Size"

    }))

    local TabsCompact = false
    local function ControlSize()

        local Pos1, Pos2 = ControlSize1.Position, ControlSize2.Position

        ControlSize1.Position = UDim2.fromOffset(math.clamp(Pos1.X.Offset, 430, 1000), math.clamp(Pos1.Y.Offset, 200, 500))

        ControlSize2.Position = UDim2.new(0, math.clamp(Pos2.X.Offset, 135, 250), 1, 0)

        -- [Lyra Plus] abas só com ícone: a coluna fica fininha e a alça de largura descansa
        MainScroll.Size = UDim2.new(0, TabsCompact and 54 or ControlSize2.Position.X.Offset, 1, -TopBar.Size.Y.Offset)

        Containers.Size = UDim2.new(1, -MainScroll.Size.X.Offset, 1, -TopBar.Size.Y.Offset)

        Containers.Position = UDim2.new(0, MainScroll.Size.X.Offset, 0, TopBar.Size.Y.Offset)

        MainFrame.Size = ControlSize1.Position

    end

    ControlSize1:GetPropertyChangedSignal("Position"):Connect(ControlSize)

    ControlSize2:GetPropertyChangedSignal("Position"):Connect(ControlSize)

    local minimized = false

    ConnectSave(ControlSize1, function()

        if not minimized then

            redzlib.Save.UISize = {MainFrame.Size.X.Offset, MainFrame.Size.Y.Offset}

            SaveJson("Lyra library V1.json", redzlib.Save)

        end

    end)

    ConnectSave(ControlSize2, function()

        redzlib.Save.TabSize = ControlSize2.Position.X.Offset

        SaveJson("Lyra library V1.json", redzlib.Save)

    end)

    local ButtonsFolder = Create("Folder", TopBar, {Name = "Buttons"})

    local CloseButton = Create("ImageButton", {

        Size = UDim2.new(0, 14, 0, 14), Position = UDim2.new(1, -10, 0.5), AnchorPoint = Vector2.new(1, 0.5),

        BackgroundTransparency = 1, Image = "rbxassetid://10747384394", ImageColor3 = Theme["Color Text"],

        AutoButtonColor = false, Name = "Close"

    })

    local MinimizeButton = SetProps(CloseButton:Clone(), {Position = UDim2.new(1, -32, 0.5), Image = "rbxassetid://10734896206", Name = "Minimize"})

    SetChildren(ButtonsFolder, {CloseButton, MinimizeButton})

    local SaveSize, WaitClick

    local Window, FirstTab = {}, false

    -- [Lyra Plus] Window._Locked: enquanto o guia está na tela o hub não fecha nem minimiza
    function Window:CloseBtn()

        if Window._Locked then return end

        Window:Dialog({Title = "Lyra Hub", Text = "Are you sure you want to leave the hub?", Options = {{"Yes", function() ScreenGui:Destroy() end}, {"No"}}})

    end

    function Window:MinimizeBtn()

        if WaitClick or Window._Locked then return end

        WaitClick = true

        if minimized then

            MinimizeButton.Image = "rbxassetid://10734896206"

            ControlSize1.Visible = true

            ControlSize2.Visible = true

            -- [Lyra Plus] marca ANTES de animar: o tween abaixo espera terminar,
            -- entao quem escuta o tamanho precisa ja saber que voltou ao normal
            minimized = false

            CreateTween({MainFrame, "Size", SaveSize, 0.25, true})

        else

            MinimizeButton.Image = "rbxassetid://10734924532"

            SaveSize = MainFrame.Size

            ControlSize1.Visible = false

            ControlSize2.Visible = false

            minimized = true

            CreateTween({MainFrame, "Size", UDim2.fromOffset(MainFrame.Size.X.Offset, 28), 0.25, true})

        end

        WaitClick = false

    end

    -- [Lyra Plus] abrir/fechar com animação (redzlib.Settings.WindowAnimations = false desliga)
    local WindowAnimToken = 0
    function Window:Minimize(State)
        local show = State
        if show == nil then show = not MainFrame.Visible end
        show = show and true or false
        if Window._Locked and not show then
            if type(Window._Locked) == "function" then Window._Locked() end
            return
        end
        WindowAnimToken += 1
        local my = WindowAnimToken
        if Settings.WindowAnimations == false then
            WindowIntroScale.Scale = 1
            MainFrame.Visible = show
            return
        end
        if show then
            if not MainFrame.Visible then WindowIntroScale.Scale = 0.9 end
            MainFrame.Visible = true
            TweenService:Create(WindowIntroScale, TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Scale = 1}):Play()
        elseif MainFrame.Visible then
            TweenService:Create(WindowIntroScale, TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {Scale = 0.9}):Play()
            task.delay(0.15, function()
                if my == WindowAnimToken then MainFrame.Visible = false; WindowIntroScale.Scale = 1 end
            end)
        end
    end

    function Window:AddMinimizeButton(Configs)

        local Button = MakeDrag(Create("ImageButton", ScreenGui, {
            Size = UDim2.fromOffset(35, 35), Position = UDim2.fromScale(0.15, 0.15),
            BackgroundTransparency = 1, BackgroundColor3 = Theme["Color Hub 2"], AutoButtonColor = false
        }))

        local Stroke, Corner
        if Configs.Corner then Corner = Make("Corner", Button); SetProps(Corner, Configs.Corner) end
        if Configs.Stroke then Stroke = Make("Stroke", Button); SetProps(Stroke, Configs.Stroke) end
        SetProps(Button, Configs.Button)

        -- [Lyra Plus] removido o anel colorido piscando em volta do ícone

        local ClickSound = Instance.new("Sound")
        ClickSound.Name = "LyraBubbleClickSound"
        ClickSound.SoundId = "rbxassetid://124993589864467"
        ClickSound.Volume = 0.7
        ClickSound.Parent = Button

        local ButtonScale = Instance.new("UIScale")
        ButtonScale.Name = "LyraBubbleClickScale"
        ButtonScale.Scale = 1
        ButtonScale.Parent = Button
        local Animating = false

        Button.Activated:Connect(function()
            if Window._LogoTap and Window._LogoTap(Button) then return end -- a roda rápida tratou o toque
            pcall(function() ClickSound:Play() end)
            if not Animating then
                Animating = true
                local press = TweenService:Create(ButtonScale, TweenInfo.new(0.09, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {Scale = 0.84})
                press:Play()
                press.Completed:Wait()
                if Button.Parent then
                    local release = TweenService:Create(ButtonScale, TweenInfo.new(0.22, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Scale = 1})
                    release:Play()
                    release.Completed:Wait()
                end
                Animating = false
            end
            Window:Minimize()
        end)

        return {Stroke = Stroke, Corner = Corner, Button = Button}

    end

    function Window:Set(Val1, Val2)

        if type(Val1) == "string" and type(Val2) == "string" then

            Title.Text = Val1

            Title.SubTitle.Text = Val2

        elseif type(Val1) == "string" then Title.Text = Val1 end

    end

    function Window:Dialog(Configs)

        if MainFrame:FindFirstChild("Dialog") then return end

        if minimized then Window:MinimizeBtn() end

        local DTitle = Configs[1] or Configs.Title or "Dialog"

        local DText = Configs[2] or Configs.Text or "This is a Dialog"

        local DOptions = Configs[3] or Configs.Options or {}

        local Frame = Create("Frame", {

            Active = true, Size = UDim2.fromOffset(250 * 1.08, 150 * 1.08),

            Position = UDim2.fromScale(0.5, 0.5), AnchorPoint = Vector2.new(0.5, 0.5)

        }, {

            InsertTheme(Create("TextLabel", {

                Font = Enum.Font.Gotham, Size = UDim2.new(1, 0, 0, 20), Text = DTitle,

                TextXAlignment = "Left", TextColor3 = Theme["Color Text"], TextSize = 15,

                Position = UDim2.fromOffset(15, 5), BackgroundTransparency = 1, RichText = true

            }), "Text"),

            InsertTheme(Create("TextLabel", {

                Font = Enum.Font.Gotham, Size = UDim2.new(1, -25), AutomaticSize = "Y", Text = DText,

                TextXAlignment = "Left", TextColor3 = Theme["Color Dark Text"], TextSize = 12,

                Position = UDim2.fromOffset(15, 25), BackgroundTransparency = 1, TextWrapped = true, RichText = true

            }), "DarkText")

        })

        Make("Stroke", Frame)

        Make("Corner", Frame, UDim.new(0, 12))

        Make("Gradient", Frame, {Rotation = 270})

        local ButtonsHolder = Create("Frame", Frame, {

            Size = UDim2.fromScale(1, 0.35), Position = UDim2.fromScale(0, 1), AnchorPoint = Vector2.new(0, 1),

            BackgroundColor3 = Theme["Color Hub 2"], BackgroundTransparency = 1

        }, {

            Create("UIListLayout", {Padding = UDim.new(0, 10), VerticalAlignment = "Center", FillDirection = "Horizontal", HorizontalAlignment = "Center"})

        })

        local Screen = InsertTheme(Create("Frame", MainFrame, {

            BackgroundTransparency = 0.45, Active = true, BackgroundColor3 = Theme["Color Hub 2"],

            Size = UDim2.new(1, 0, 1, 0), Name = "Dialog"

        }), "Stroke")

        Make("Stroke", Screen)

        Make("Corner", Screen, UDim.new(0, 16))

        Frame.Parent = Screen

        CreateTween({Frame, "Size", UDim2.fromOffset(250, 150), 0.2})

        CreateTween({Frame, "Transparency", 0, 0.15})

        CreateTween({Screen, "Transparency", 0.45, 0.15})

        local ButtonCount, Dialog = 1, {}

        function Dialog:Button(Configs)

            local Name = Configs[1] or Configs.Name or Configs.Title or ""

            local Callback = Configs[2] or Configs.Callback or function() end

            ButtonCount = ButtonCount + 1

            local Button = Make("Button", ButtonsHolder)

            SetProps(Button, {Text = Name, Font = Enum.Font.Gotham, TextColor3 = Theme["Color Text"], TextSize = 12, RichText = true})

            for _, Btn in pairs(ButtonsHolder:GetChildren()) do

                if Btn:IsA("TextButton") then

                    Btn.Size = UDim2.new(1 / ButtonCount, -(((ButtonCount - 1) * 20) / ButtonCount), 0, 32)

                end

            end

            Button.Activated:Connect(Dialog.Close)

            Button.Activated:Connect(Callback)

        end

        function Dialog:Close()

            CreateTween({Frame, "Size", UDim2.fromOffset(250 * 1.08, 150 * 1.08), 0.2})

            CreateTween({Screen, "Transparency", 1, 0.15})

            CreateTween({Frame, "Transparency", 1, 0.15, true})

            Screen:Destroy()

        end

        for _, Button in pairs(DOptions) do Dialog:Button(Button) end

        return Dialog

    end

    function Window:SelectTab(TabSelect)

        if type(TabSelect) == "number" then

            redzlib.Tabs[TabSelect].func:Enable()

        else

            for _, Tab in pairs(redzlib.Tabs) do

                if Tab.Cont == TabSelect.Cont then Tab.func:Enable() end

            end

        end

    end

    local ContainerList = {}
    local BuildThemeStudio
    local ThemeStudioCreated = false

    -- ============ VIDRO LÍQUIDO NAS ABAS ============
    -- Uma cápsula de vidro só para a janela toda. Parada, ela mora dentro da aba aberta
    -- (rola e some junto com ela, sem gastar nada). Ao trocar de aba, passa para uma
    -- camada por cima da lista, estica e desliza até a aba nova.
    local GlassLayer = Create("Frame", Components, {
        Name = "LyraGlassLayer", Size = MainScroll.Size, Position = MainScroll.Position,
        BackgroundTransparency = 1, BorderSizePixel = 0, ClipsDescendants = true, Active = false, ZIndex = 2, Visible = false
    })
    local Glass, GlassTab
    local GlassToken = 0
    -- vidro de verdade: quase transparente no meio, cor só nas pontas, uma borda fina
    -- que pega luz nos cantos. Nada de faixa de brilho nem contorno dobrado.
    local function PaintGlass()
        if not Glass then return end
        local white = Color3.new(1, 1, 1)
        local left = Theme["Color Theme"]
        local h, sat, v = Theme["Color Element Stroke"]:ToHSV()
        local right = Color3.fromHSV(h, math.min(1, sat * 1.16), math.min(1, v * 1.62))
        local fill = Glass:FindFirstChild("LyraGlassFill")
        local rim = Glass:FindFirstChild("LyraGlassRim")
        if fill then
            fill.Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, left), ColorSequenceKeypoint.new(0.52, left),
                ColorSequenceKeypoint.new(0.6, right), ColorSequenceKeypoint.new(1, right)
            })
        end
        if rim and rim:FindFirstChild("Light") then
            rim.Light.Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, left:Lerp(white, 0.75)), ColorSequenceKeypoint.new(0.5, white), ColorSequenceKeypoint.new(1, right:Lerp(white, 0.75))
            })
        end
    end
    local function BuildGlass()
        Glass = Create("Frame", {
            Name = "LyraLiquidGlass", BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 0,
            BorderSizePixel = 0, Active = false, ZIndex = 2
        })
        Make("Corner", Glass, UDim.new(0, 11))
        Create("UIGradient", Glass, {Name = "LyraGlassFill", Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.08), NumberSequenceKeypoint.new(0.28, 0.5), NumberSequenceKeypoint.new(0.52, 0.94),
            NumberSequenceKeypoint.new(0.6, 0.94), NumberSequenceKeypoint.new(0.78, 0.6), NumberSequenceKeypoint.new(1, 0.15)
        })})
        redzlib._GlassRim(Glass).Light.Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.05), NumberSequenceKeypoint.new(0.18, 0.5), NumberSequenceKeypoint.new(0.5, 0.9),
            NumberSequenceKeypoint.new(0.82, 0.6), NumberSequenceKeypoint.new(1, 0.1)
        })
        -- claridade suave de cima para baixo, na cápsula inteira (sem emenda)
        local light = Create("Frame", Glass, {
            Name = "Light", Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(1, 1, 1),
            BorderSizePixel = 0, Active = false, ZIndex = 3
        })
        Make("Corner", light, UDim.new(0, 11))
        Create("UIGradient", light, {Rotation = 90, Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0, 0.87), NumberSequenceKeypoint.new(0.35, 0.97),
            NumberSequenceKeypoint.new(0.7, 1), NumberSequenceKeypoint.new(1, 0.9)
        })})
        PaintGlass()
    end
    local function PutGlass(parent)
        if not Glass then BuildGlass() end
        -- se a aba onde ele estava foi apagada, o vidro foi junto: monta outro
        if not pcall(function() Glass.Parent = parent end) then
            BuildGlass()
            Glass.Parent = parent
        end
    end
    -- [Lyra Plus] o contorno da aba só some EMBAIXO do vidro: ele chega, a borda apaga;
    -- ele sai, a borda volta. Assim nenhuma aba fica sem contorno no meio do caminho.
    local TabBorders, BorderLoop = {}, nil
    local Reached = 1 -- borda da aba de destino: depois que o vidro chega não volta nem na molinha do fim
    local function SetBorder(stroke, amount) -- 1 = contorno inteiro, 0 = quem desenha é o vidro
        stroke.Enabled = amount > 0.02
        stroke.Transparency = 1 - 0.7 * amount
    end
    local function SettleBorders()
        if BorderLoop then BorderLoop:Disconnect(); BorderLoop = nil end
        for b, stroke in pairs(TabBorders) do SetBorder(stroke, b == GlassTab and 0 or 1) end
    end
    local function FollowBorders()
        if BorderLoop then return end
        BorderLoop = RunService.RenderStepped:Connect(function()
            local k = MainScroll.AbsoluteSize.X / math.max(MainScroll.Size.X.Offset, 1)
            if not GlassLayer.Visible or not Glass or k <= 0 then SettleBorders() return end
            local center = Glass.AbsolutePosition.Y + Glass.AbsoluteSize.Y / 2
            for b, stroke in pairs(TabBorders) do
                if b.Visible then
                    local away = math.abs(b.AbsolutePosition.Y + b.AbsoluteSize.Y / 2 - center) / k
                    local amount = math.clamp((away - 3) / 13, 0, 1)
                    if b == GlassTab then
                        Reached = math.min(Reached, amount)
                        amount = Reached
                    end
                    SetBorder(stroke, amount)
                end
            end
        end)
    end
    local function RestGlass(button)
        PutGlass(button)
        Glass.Position = UDim2.fromOffset(1, 1)
        Glass.Size = UDim2.new(1, -2, 1, -2)
        GlassLayer.Visible = false
        SettleBorders()
    end
    local function MoveGlass(button)
        if GlassTab == button and Glass then return end
        local from = GlassTab
        GlassTab = button
        GlassToken = GlassToken + 1
        local my = GlassToken
        local width = MainScroll.Size.X.Offset
        local k = MainScroll.AbsoluteSize.X / math.max(width, 1)
        local sliding = Glass ~= nil and GlassLayer.Visible
        local smooth = LyraSmoothMotionEnabled ~= false and not Settings.LiteMode and MainFrame.Visible and k > 0
        if not (smooth and from and from.Parent and from.Visible and button.Visible and from.AbsoluteSize.Y > 4 and button.AbsoluteSize.Y > 4) then
            RestGlass(button)
            return
        end
        -- altura pelo centro da aba: não erra mesmo com a aba encolhida pelo toque
        local x, w = 11, width - 22
        local function place(b)
            local h = b.Size.Y.Offset - 2
            local center = (b.AbsolutePosition.Y + b.AbsoluteSize.Y / 2 - MainScroll.AbsolutePosition.Y) / k
            return center - h / 2, h
        end
        local y1, h1 = place(from)
        local y2, h2 = place(button)
        GlassLayer.Position, GlassLayer.Size = MainScroll.Position, MainScroll.Size
        if sliding then
            y1 = Glass.Position.Y.Offset -- trocou no meio do caminho: continua de onde está
        else
            PutGlass(GlassLayer)
            Glass.Position, Glass.Size = UDim2.fromOffset(x, y1), UDim2.fromOffset(w, h1)
            GlassLayer.Visible = true
        end
        Reached = 1
        FollowBorders()
        local stretch = math.min(math.abs(y2 - y1) * 0.5, 24)
        local go = TweenService:Create(Glass, TweenInfo.new(0.12, Enum.EasingStyle.Sine, Enum.EasingDirection.In), {
            Position = UDim2.fromOffset(x + 3, y1 + (y2 - y1) * 0.55 - stretch / 2), Size = UDim2.fromOffset(w - 6, h2 + stretch)
        })
        go:Play()
        task.delay(0.12, function()
            if my ~= GlassToken or not button.Parent then return end
            y2, h2 = place(button) -- mede de novo: a lista pode ter mudado (busca limpa, aba nova)
            TweenService:Create(Glass, TweenInfo.new(0.38, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
                Position = UDim2.fromOffset(x, y2), Size = UDim2.fromOffset(w, h2)
            }):Play()
            task.delay(0.4, function()
                if my == GlassToken and button.Parent then RestGlass(button) end
            end)
        end)
    end
    local function DropGlass(button)
        if GlassTab ~= button then return end
        GlassToken = GlassToken + 1
        GlassTab = nil
        GlassLayer.Visible = false
        if Glass then pcall(function() Glass.Parent = nil end) end
        SettleBorders()
    end
    -- rolou a lista no meio do deslize: encaixa direto na aba
    MainScroll:GetPropertyChangedSignal("CanvasPosition"):Connect(function()
        if GlassLayer.Visible and GlassTab and GlassTab.Parent then
            GlassToken = GlassToken + 1
            RestGlass(GlassTab)
        end
    end)

    -- ==================== ANIMAÇÃO AO TROCAR DE ABA ====================
    -- redzlib:SetTabAnimation("Deslizar" | "Zoom" | "Virar" | "Cair" | "Sanfona" | "Dissolver")
    local Page = {Tiles = {}}
    local function PageSheet() -- folha por cima da página, só existe para quem usa Virar, Sanfona ou Dissolver
        if not Page.Fx then
            Page.Fx = Create("Frame", Components, {
                Name = "LyraPageFx", BackgroundTransparency = 1, BorderSizePixel = 0, ClipsDescendants = true, Active = false, ZIndex = 30, Visible = false
            })
        end
        -- um pouco menor que a página, para não cobrir o canto redondo do hub
        Page.Fx.Position = Containers.Position + UDim2.fromOffset(5, 4)
        Page.Fx.Size = Containers.Size - UDim2.fromOffset(13, 12)
        Page.Fx.Visible = true
        return Page.Fx
    end
    local function PageTile(i, z)
        local tile = Page.Tiles[i]
        if not tile then
            tile = Create("Frame", Page.Fx, {Name = "Tile", BorderSizePixel = 0, Active = false, ZIndex = z or 31})
            tile:SetAttribute("LyraNoXmas", true)
            Page.Tiles[i] = tile
        end
        tile.AnchorPoint, tile.BackgroundTransparency, tile.Visible = Vector2.new(0, 0), 0, true
        return tile
    end
    local PageAnims = {}
    function PageAnims.Deslizar(cont)
        cont.Position = UDim2.new(0.055, 0, 0, 0)
        CreateTween({cont, "Position", UDim2.new(0, 0, 0, 0), 0.3})
    end
    function PageAnims.Zoom(cont)
        local scale = Create("UIScale", cont, {Name = "LyraPageZoom", Scale = 0.88})
        cont.AnchorPoint, cont.Position = Vector2.new(0.5, 0.5), UDim2.fromScale(0.5, 0.5)
        redzlib._PageZoom = scale
        TweenService:Create(scale, TweenInfo.new(0.26, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Scale = 1}):Play()
        return 0.27, function()
            if redzlib._PageZoom == scale then redzlib._PageZoom = nil end
            scale:Destroy()
            if cont.Parent and Window._OnPage then task.defer(Window._OnPage) end -- colunas e cartões conferem a largura no fim
            cont.AnchorPoint, cont.Position = Vector2.new(0, 0), UDim2.new(0, 0, 0, 0)
        end
    end
    function PageAnims.Cair(cont)
        cont.Position = UDim2.new(0, 0, -0.6, 0)
        local fall = TweenService:Create(cont, TweenInfo.new(0.55, Enum.EasingStyle.Bounce, Enum.EasingDirection.Out), {Position = UDim2.new(0, 0, 0, 0)})
        fall:Play()
        return 0.56, function() fall:Cancel(); cont.Position = UDim2.new(0, 0, 0, 0) end
    end
    -- a página antiga vira igual folha de livro: tiras fininhas que encolhem formando a perspectiva
    function PageAnims.Virar(_, dark, accent)
        PageSheet()
        local COUNT, t = 18, 0
        local tiles = {}
        for i = 1, COUNT do tiles[i] = PageTile(i) end
        local function draw()
            local turn = math.sin(math.min(t, 1) * math.pi / 2) ^ 1.4 -- 0 deitada, 1 em pé
            local wide = 1 - turn
            for i, tile in ipairs(tiles) do
                local tall = 1 - 0.2 * math.sin(turn * math.pi / 2) * (1 - i / COUNT) -- a ponta solta vem para perto da pessoa
                tile.Position = UDim2.fromScale((i - 1) / COUNT * wide, (1 - tall) / 2)
                tile.Size = UDim2.new(wide / COUNT, 1, tall, 0)
                tile.BackgroundColor3 = dark:Lerp(accent, (0.12 + 0.6 * i / COUNT) * (0.35 + 0.65 * turn))
            end
        end
        draw()
        return 0.4, nil, function(dt) t = t + dt / 0.4; draw() end
    end
    -- abre igual sanfona: as dobras fecham uma depois da outra, de cima para baixo
    function PageAnims.Sanfona(_, dark, accent)
        PageSheet()
        local COUNT, t = 8, 0
        local tiles = {}
        for i = 1, COUNT do
            tiles[i] = PageTile(i)
            tiles[i].BackgroundColor3 = dark:Lerp(accent, i % 2 == 0 and 0.34 or 0.14)
        end
        local function draw()
            for i, tile in ipairs(tiles) do
                local p = math.clamp((t - (i - 1) * 0.055) / 0.45, 0, 1)
                local left = (1 - p) ^ 2
                tile.Visible = left > 0.02
                tile.Position = UDim2.fromScale(0, (i - 1) / COUNT)
                tile.Size = UDim2.new(1, 0, left / COUNT, left == 1 and 1 or 0)
            end
        end
        draw()
        return 0.5, nil, function(dt) t = t + dt / 0.5; draw() end
    end
    -- quadradinhos que somem fora de ordem
    function PageAnims.Dissolver(_, dark, accent)
        PageSheet()
        local COLS, ROWS, t = 12, 8, 0
        local order = Page.Order
        if not order then
            order = {}
            for i = 1, COLS * ROWS do order[i] = i end
            local rng = Random.new(11)
            for i = #order, 2, -1 do local j = rng:NextInteger(1, i); order[i], order[j] = order[j], order[i] end
            Page.Order = order
        end
        for i = 1, COLS * ROWS do
            local tile = PageTile(i)
            tile.Position = UDim2.fromScale(((i - 1) % COLS) / COLS, math.floor((i - 1) / COLS) / ROWS)
            tile.Size = UDim2.new(1 / COLS, 1, 1 / ROWS, 1)
            tile.BackgroundColor3 = dark:Lerp(accent, 0.06 + 0.1 * ((i * 7) % 5))
        end
        local gone = 0
        return 0.42, nil, function(dt)
            t = t + dt / 0.42
            local want = math.min(math.floor(#order * t), #order)
            while gone < want do gone = gone + 1; Page.Tiles[order[gone]].Visible = false end
        end
    end
    function Window._PlayPage(cont, name)
        if Page.Stop then Page.Stop() end -- trocou no meio: a anterior termina na hora
        cont.Size, cont.AnchorPoint, cont.Position = UDim2.new(1, 0, 1, 0), Vector2.new(0, 0), UDim2.new(0, 0, 0, 0)
        name = name or Settings.TabAnim
        if Settings.LiteMode == true or LyraSmoothMotionEnabled == false or not PageAnims[name] or not MainFrame.Visible then name = "Deslizar" end
        local black = Color3.new(0, 0, 0)
        local time, done, step = PageAnims[name](cont, Theme["Color Theme"]:Lerp(black, 0.86), Theme["Color Theme"]:Lerp(black, 0.3))
        if not time then return end
        local loop
        local token = {}
        Page.Token = token
        local function stop()
            if Page.Token ~= token then return end
            Page.Token, Page.Stop = nil, nil
            if loop then loop:Disconnect() end
            if Page.Fx then
                Page.Fx.Visible = false
                for _, tile in ipairs(Page.Tiles) do tile.Visible = false end
            end
            if done then done() end
        end
        Page.Stop = stop
        if step then
            local left = time
            loop = RunService.RenderStepped:Connect(function(dt)
                left = left - dt
                if left <= 0 or not MainFrame.Parent then stop() return end
                step(math.min(dt, 0.1))
            end)
        else
            task.delay(time, stop)
        end
    end

    -- ==================== O VIDRO SEGUE O DEDO ====================
    -- Encosta na aba aberta e arrasta: o vidro vira uma lupa que escorrega pelas abas.
    -- Soltou, abre a que estiver embaixo. As outras abas continuam rolando a lista normal.
    local Lens = {}
    local function LensTabs()
        local list = {}
        for _, info in ipairs(redzlib.Tabs) do
            local parts = info.func and info.func._Internal
            local b = info.TabButton
            if parts and b and b.Parent == MainScroll and b.Visible then table.insert(list, {Button = b, Parts = parts}) end
        end
        return list
    end
    local function BuildLens()
        local black, white = Color3.new(0, 0, 0), Color3.new(1, 1, 1)
        local f = Create("Frame", Components, {Name = "LyraLens", BackgroundColor3 = white, BorderSizePixel = 0, Active = false, ZIndex = 45, Visible = false})
        f:SetAttribute("LyraNoTranslate", true)
        Make("Corner", f, UDim.new(1, 0))
        Lens.Fill = Create("UIGradient", f, {Name = "LyraWheelFill"})
        Lens.Shadow = Create("Frame", f, {
            Name = "Shadow", Size = UDim2.new(1, 10, 1, 10), Position = UDim2.fromOffset(-5, -2), BackgroundColor3 = black, BackgroundTransparency = 0.62, BorderSizePixel = 0, ZIndex = 44
        })
        Make("Corner", Lens.Shadow, UDim.new(1, 0))
        redzlib._GlassRim(f, 1.4)
        local shine = Create("Frame", f, {
            Name = "Shine", Size = UDim2.new(1, -30, 0, 7), Position = UDim2.new(0.5, 0, 0, 3), AnchorPoint = Vector2.new(0.5, 0), BackgroundColor3 = white, BorderSizePixel = 0, ZIndex = 46
        })
        Make("Corner", shine, UDim.new(1, 0))
        Create("UIGradient", shine, {Rotation = 90, Transparency = NumberSequence.new(0.72, 1)})
        local clip = Create("Frame", f, {Name = "Clip", Size = UDim2.new(1, -16, 1, -2), Position = UDim2.fromOffset(8, 1), BackgroundTransparency = 1, ClipsDescendants = true, ZIndex = 46})
        Lens.Rows = {}
        for i = 1, 2 do -- a aba de baixo do vidro e a próxima: por isso o nome desliza em vez de piscar
            local row = Create("Frame", clip, {Name = "Row", Size = UDim2.new(1, 0, 0, 34), AnchorPoint = Vector2.new(0, 0.5), Position = UDim2.fromScale(0, 0.5), BackgroundTransparency = 1, ZIndex = 47})
            Create("ImageLabel", row, {
                Name = "Icon", Size = UDim2.fromOffset(19, 19), Position = UDim2.new(0, 5, 0.5, 0), AnchorPoint = Vector2.new(0, 0.5), BackgroundTransparency = 1, ImageColor3 = white, ScaleType = Enum.ScaleType.Fit, ZIndex = 47
            })
            Create("TextLabel", row, {
                Name = "Title", Size = UDim2.new(1, -34, 1, 0), Position = UDim2.fromOffset(32, 0), BackgroundTransparency = 1, Font = Enum.Font.GothamBold, TextSize = 15, TextColor3 = white,
                TextXAlignment = "Left", TextTruncate = "AtEnd", RichText = true, Text = "", ZIndex = 47
            })
            Lens.Rows[i] = row
        end
        Lens.Frame = f
    end
    local function PaintLens()
        local black = Color3.new(0, 0, 0)
        local left, right = Theme["Color Theme"], Theme["Color Element Stroke"]
        Lens.Fill.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, left:Lerp(black, 0.06)), ColorSequenceKeypoint.new(0.34, left:Lerp(black, 0.5)),
            ColorSequenceKeypoint.new(0.6, right:Lerp(black, 0.82)), ColorSequenceKeypoint.new(1, right:Lerp(black, 0.05))
        })
    end
    function Window._LensGrab(button, input)
        if Settings.GlassDrag == false or Lens.On or GlassTab ~= button or not Glass or not button.Parent then return end
        local kind = input.UserInputType
        local touch = kind == Enum.UserInputType.Touch
        if not touch and kind ~= Enum.UserInputType.MouseButton1 then return end
        local first = Vector2.new(input.Position.X, input.Position.Y)
        local grip = button:FindFirstChild("LyraGrip")
        if grip and grip.Visible and first.X >= grip.AbsolutePosition.X then return end -- na mãozinha é para mudar a ordem
        Lens.On = true
        MainScroll.ScrollingEnabled = false
        local finger, began, shown = first, os.clock(), false
        local y, speed, target = 0, 0, nil
        local conns = {}
        local k = MainScroll.AbsoluteSize.X / math.max(MainScroll.Size.X.Offset, 1)
        local tabWidth = MainScroll.Size.X.Offset - 22
        local width = TabsCompact and 138 or tabWidth + 16
        local x = MainScroll.Position.X.Offset + (TabsCompact and 6 or 3)
        local top0 = function() return (MainScroll.AbsolutePosition.Y - MainFrame.AbsolutePosition.Y) / k end
        local function center(b) return (b.AbsolutePosition.Y + b.AbsoluteSize.Y / 2 - MainFrame.AbsolutePosition.Y) / k end

        local function show()
            shown = true
            if not Lens.Frame then BuildLens() end
            PaintLens()
            GlassToken = GlassToken + 1
            GlassLayer.Visible = false
            Glass.Visible = false
            for _, stroke in pairs(TabBorders) do SetBorder(stroke, 1) end
            target, y = button, center(button)
            local f = Lens.Frame
            f.Position, f.Size = UDim2.fromOffset(x + 8, y - 13), UDim2.fromOffset(TabsCompact and 32 or tabWidth, 26)
            f.Visible = true
            Lens.Grow = 0
        end
        local function step(dt)
            local f = Lens.Frame
            local top = top0()
            local height = MainScroll.AbsoluteSize.Y / k
            local want = (finger.Y - MainFrame.AbsolutePosition.Y) / k
            -- chegou na ponta da lista: ela rola sozinha
            local push = want < top + 14 and -1 or want > top + height - 14 and 1 or 0
            if push ~= 0 then MainScroll.CanvasPosition = MainScroll.CanvasPosition + Vector2.new(0, push * 240 * k * dt) end
            local near, second, low, high = nil, nil, nil, nil
            local list = LensTabs()
            for _, item in ipairs(list) do
                item.Y = center(item.Button)
                low, high = math.min(low or item.Y, item.Y), math.max(high or item.Y, item.Y)
            end
            if not low then return end
            want = math.clamp(want, math.max(low, top + 12), math.max(math.min(high, top + height - 12), top + 12))
            local before = y
            y = y + (want - y) * (1 - math.exp(-26 * dt))
            speed = speed + ((y - before) / math.max(dt, 1 / 240) - speed) * (1 - math.exp(-14 * dt))
            for _, item in ipairs(list) do
                item.Away = math.abs(item.Y - y)
                if not near or item.Away < near.Away then near, second = item, near
                elseif not second or item.Away < second.Away then second = item end
            end
            target = near.Button
            Lens.Grow = Lens.Grow + (1 - Lens.Grow) * (1 - math.exp(-18 * dt))
            local g = Lens.Grow
            local stretch = math.min(math.abs(speed) * 0.022, 11) -- estica igual gota quando vai rápido
            local w = ((TabsCompact and 32 or tabWidth) * (1 - g) + width * g) - stretch * 0.9
            local h = 26 + 10 * g + stretch
            f.Size = UDim2.fromOffset(w, h)
            f.Position = UDim2.fromOffset(x + 8 * (1 - g) + stretch * 0.45, y - h / 2)
            for i, item in ipairs({near, second or false}) do
                local row = Lens.Rows[i]
                row.Visible = item ~= false
                if item then
                    row.Position = UDim2.new(0, 0, 0.5, (item.Y - y) * 1.34)
                    if row.Title.Text ~= item.Parts.Label.Text then row.Title.Text = item.Parts.Label.Text end
                    if row.Icon.Image ~= item.Parts.Icon.Image then row.Icon.Image = item.Parts.Icon.Image end
                end
            end
        end
        local over = false
        local function finish(open)
            if over then return end
            over = true
            for _, c in ipairs(conns) do c:Disconnect() end
            MainScroll.ScrollingEnabled = true
            if not shown then Lens.On = nil return end
            local goal = open and target and target.Parent and target or button
            if goal == button and GlassTab and GlassTab ~= button then goal = GlassTab end -- o script trocou de aba nesse meio tempo
            GlassTab, GlassToken = goal, GlassToken + 1
            local my = GlassToken
            local f = Lens.Frame
            if MainFrame.Visible and goal.Parent then
                TweenService:Create(f, TweenInfo.new(0.2, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {
                    Position = UDim2.fromOffset(x + 8, center(goal) - 12), Size = UDim2.fromOffset(TabsCompact and 32 or tabWidth, 24)
                }):Play()
            end
            if goal ~= button then
                for _, item in ipairs(LensTabs()) do
                    if item.Button == goal then
                        local sound = goal:FindFirstChild("LyraTabClickSound")
                        if sound then pcall(function() sound:Play() end) end
                        item.Parts.Select()
                    end
                end
            end
            task.delay(0.17, function()
                Lens.On = nil
                f.Visible = false
                if Glass then Glass.Visible = true end
                if my == GlassToken and goal.Parent then RestGlass(goal) end
            end)
        end
        table.insert(conns, UserInputService.InputEnded:Connect(function(other)
            if other == input or not touch and other.UserInputType == kind then finish(true) end
        end))
        if not touch then
            table.insert(conns, UserInputService.InputChanged:Connect(function(other)
                if other.UserInputType == Enum.UserInputType.MouseMovement then finger = Vector2.new(other.Position.X, other.Position.Y) end
            end))
        end
        table.insert(conns, RunService.RenderStepped:Connect(function(dt)
            if not MainFrame.Visible or not MainScroll.Parent or not button.Parent or Window._Locked then finish(false) return end
            local state = input.UserInputState
            if state == Enum.UserInputState.End then finish(true) return end
            if state == Enum.UserInputState.Cancel then finish(false) return end
            if touch then finger = Vector2.new(input.Position.X, input.Position.Y) end
            if not shown then
                if math.abs(finger.Y - first.Y) < 5 and os.clock() - began < 0.22 then return end -- toque rápido não mostra a lupa
                show()
            end
            step(math.min(dt, 0.1))
        end))
    end

    -- trocou o tema ou a cor: repinta o vidro e a aba aberta volta a ficar destacada
    Connection.ThemeChanged:Connect(function()
        PaintGlass()
        for _, info in pairs(redzlib.Tabs) do
            if info.Cont and info.Cont.Parent and info.TabButton and info.TabButton.Parent and info.SetSelected then info.SetSelected(true) end
        end
    end)

    -- [Lyra Plus] título "Studio" separando Lyra Studio e Favoritos do resto das abas
    local StudioHeader
    local StudioMembers = {}
    local function RefreshStudioHeader()
        local any = false
        for _, b in ipairs(StudioMembers) do if b.Parent and b.Visible then any = true end end
        if StudioHeader then StudioHeader.Visible = any end
    end
    function Window._StudioGroup(button, order)
        if not button then return end
        button.LayoutOrder = order
        button:SetAttribute("LyraFixedTab", true) -- não arrasta: fica sempre no fim
        if Window._OnFixedTab then Window._OnFixedTab(button) end
        if not StudioHeader then
            StudioHeader = Create("Frame", MainScroll, {
                Name = "LyraStudioHeader", Size = UDim2.new(1, 0, 0, 22), BackgroundTransparency = 1,
                BorderSizePixel = 0, LayoutOrder = 998, Active = false
            })
            StudioHeader:SetAttribute("LyraNoTranslate", true)
            InsertTheme(Create("TextLabel", StudioHeader, {
                Name = "Title", Size = UDim2.new(0, 0, 0, 14), AutomaticSize = "X", Position = UDim2.new(0, 4, 0, 4),
                BackgroundTransparency = 1, Font = Enum.Font.GothamBold, Text = "Studio", TextSize = 11,
                TextColor3 = Theme["Color Text"], TextXAlignment = "Left"
            }), "Text")
            local line = Create("Frame", StudioHeader, {
                Name = "Line", Size = UDim2.new(1, -56, 0, 2), Position = UDim2.new(0, 52, 0, 10),
                BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0
            })
            Make("Corner", line, UDim.new(1, 0))
            local lineColor = Create("UIGradient", line, {Color = redzlib._TwoToneBorder()})
            InsertTheme(lineColor, "TwoTone")
        end
        if TabsCompact then
            StudioHeader.Title.Visible = false
            StudioHeader.Line.Size, StudioHeader.Line.Position = UDim2.new(1, -8, 0, 2), UDim2.new(0, 4, 0, 10)
        end
        table.insert(StudioMembers, button)
        button:GetPropertyChangedSignal("Visible"):Connect(RefreshStudioHeader)
        button.AncestryChanged:Connect(function() task.defer(RefreshStudioHeader) end)
        RefreshStudioHeader()
    end

    function Window:MakeTab(paste, Configs)

        if type(paste) == "table" then Configs = paste end

        local TName = Configs[1] or Configs.Title or "Tab!"

        local TIcon = redzlib:GetIcon(Configs[2] or Configs.Icon or "")

        if not TIcon:find("rbxassetid://") or TIcon:gsub("rbxassetid://", ""):len() < 6 then TIcon = false end

        local TabSelect = Make("Button", MainScroll, {Size = UDim2.new(1, 0, 0, 24)})

        TabSelect.ClipsDescendants = true
        local TabBorder = TabSelect:FindFirstChild("LyraTwoTone") -- contorno de duas cores do botão

        TabBorders[TabSelect] = TabBorder
        local function SetTabSelected(isSelected)
            -- a borda da aba aberta quem apaga é o vidro, quando chega nela
            if isSelected then MoveGlass(TabSelect) end
        end

        local LabelTitle = InsertTheme(Create("TextLabel", TabSelect, {

            Size = UDim2.new(1, TIcon and -25 or -15, 1), Position = UDim2.fromOffset(TIcon and 25 or 15),

            BackgroundTransparency = 1, Font = Enum.Font.Gotham, Text = TName, TextColor3 = Theme["Color Text"],

            TextSize = 10, TextXAlignment = Enum.TextXAlignment.Left, TextTransparency = (FirstTab and 0.3) or 0,

            TextTruncate = "AtEnd", RichText = true, ZIndex = TabSelect.ZIndex + 3

        }), "Text")

        local LabelIcon = InsertTheme(Create("ImageLabel", TabSelect, {

            Position = UDim2.new(0, 8, 0.5), Size = UDim2.new(0, 13, 0, 13), AnchorPoint = Vector2.new(0, 0.5),

            Image = TIcon or "", BackgroundTransparency = 1, ImageColor3 = Theme["Color Text"],

            ImageTransparency = (FirstTab and 0.3) or 0, ZIndex = TabSelect.ZIndex + 3

        }), "Text")

        local Selected = InsertTheme(Create("Frame", TabSelect, {

            Size = FirstTab and UDim2.new(0, 4, 0, 4) or UDim2.new(0, 4, 0, 13),

            Position = UDim2.new(0, 1, 0.5), AnchorPoint = Vector2.new(0, 0.5),

            BackgroundColor3 = Theme["Color Theme"], BackgroundTransparency = FirstTab and 1 or 0,
            ZIndex = TabSelect.ZIndex + 4

        }), "Theme")

        Make("Corner", Selected, UDim.new(0.5, 0))
        Selected.Visible = false -- o vidro já mostra qual aba está aberta

        local Container = InsertTheme(Create("ScrollingFrame", {

            Size = UDim2.new(1, 0, 1, 0), Position = UDim2.new(0, 0, 0, 0), ScrollBarThickness = 3,

            BackgroundTransparency = 1, ScrollBarImageTransparency = 0.2, ScrollBarImageColor3 = Theme["Color Theme"],

            AutomaticCanvasSize = "Y", ScrollingDirection = "Y", BorderSizePixel = 0, CanvasSize = UDim2.new(),

            ClipsDescendants = true, Name = ("Container %i [ %s ]"):format(#ContainerList + 1, TName)

        }, {

            Create("UIPadding", {PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 10), PaddingTop = UDim.new(0, 10), PaddingBottom = UDim.new(0, 10)}),

            Create("UIListLayout", {Padding = UDim.new(0, 5), SortOrder = "LayoutOrder"})

        }), "ScrollBar")

        table.insert(ContainerList, Container)

        if not FirstTab then Container.Parent = Containers end

        local function Tabs()

            for _, TabInfo in pairs(redzlib.Tabs) do
                if TabInfo.TabButton and TabInfo.SetSelected then
                    TabInfo.SetSelected(TabInfo.Cont == Container)
                end
            end
            SetTabSelected(true)
            CreateTween({LabelTitle, "TextTransparency", 0, 0.22})
            if LabelIcon then CreateTween({LabelIcon, "ImageTransparency", 0, 0.22}) end
            if Container.Parent then return end

            for _, Frame in pairs(ContainerList) do

                if Frame:IsA("ScrollingFrame") and Frame ~= Container then Frame.Parent = nil end

            end

            Container.Parent = Containers
            if Window._OnPage then task.defer(Window._OnPage) end

            Window._PlayPage(Container) -- como a página entra: a pessoa escolhe no Lyra Studio

            for _, Tab in pairs(redzlib.Tabs) do

                if Tab.Cont ~= Container then Tab.func:Disable() end

            end

            CreateTween({LabelTitle, "TextTransparency", 0, 0.35})

            CreateTween({LabelIcon, "ImageTransparency", 0, 0.35})

            CreateTween({Selected, "Size", UDim2.new(0, 4, 0, 13), 0.28})

            CreateTween({Selected, "BackgroundTransparency", 0, 0.28})
            CreateTween({LabelTitle, "TextTransparency", 0, 0.22})
            if LabelIcon then CreateTween({LabelIcon, "ImageTransparency", 0, 0.22}) end

        end

        local TabClickSound = Instance.new("Sound")
        TabClickSound.Name = "LyraTabClickSound"
        TabClickSound.SoundId = "rbxassetid://91801136390869"
        TabClickSound.Volume = 0.5
        TabClickSound.Parent = TabSelect

        TabSelect.Activated:Connect(function()
            if Window._TabHeld then return end -- segurou para espiar: soltar não abre
            TabClickSound:Play()
            Tabs()
        end)
        TabSelect.InputBegan:Connect(function(input) Window._LensGrab(TabSelect, input) end)

        local IsFirst = not FirstTab
        FirstTab = true

        local Tab = {}

        table.insert(redzlib.Tabs, {TabInfo = {Name = TName, Icon = TIcon}, func = Tab, Cont = Container, TabButton = TabSelect, SetSelected = SetTabSelected})
        if IsFirst then SetTabSelected(true) end -- a primeira aba já nasce destacada

        Tab.Cont = Container
        Tab.Name = TName
        Tab._Internal = {Button = TabSelect, Label = LabelTitle, Icon = LabelIcon, Container = Container, Name = TName, Select = Tabs}

        function Tab:Disable()

            Container.Parent = nil

            CreateTween({LabelTitle, "TextTransparency", 0.3, 0.35})

            CreateTween({LabelIcon, "ImageTransparency", 0.3, 0.35})

            CreateTween({Selected, "Size", UDim2.new(0, 4, 0, 4), 0.35})

            CreateTween({Selected, "BackgroundTransparency", 1, 0.35})

        end

        function Tab:Enable() Tabs() end

        function Tab:Visible(Bool)
            Funcs:ToggleVisible(TabSelect, Bool)
            if not TabSelect.Visible then Container.Parent = nil end
        end

        function Tab:Destroy()
            -- [Lyra Plus] remove a aba das listas internas (antes dava erro ao trocar de aba depois)
            local wasOpen = Container.Parent ~= nil
            for i, info in ipairs(redzlib.Tabs) do if info.func == Tab then table.remove(redzlib.Tabs, i); break end end
            local idx = table.find(ContainerList, Container)
            if idx then table.remove(ContainerList, idx) end
            TabBorders[TabSelect] = nil
            DropGlass(TabSelect)
            TabSelect:Destroy(); Container:Destroy()
            if wasOpen and redzlib.Tabs[1] and redzlib.Tabs[1].func then pcall(function() redzlib.Tabs[1].func:Enable() end) end
        end

        function Tab:AddSection(Configs)

            local SectionName = type(Configs) == "string" and Configs or Configs[1] or Configs.Name or Configs.Title

            local SectionFrame = Create("Frame", Container, {Size = UDim2.new(1, 0, 0, 20), BackgroundTransparency = 1, Name = "Option"})

            local SectionLabel = InsertTheme(Create("TextLabel", SectionFrame, {

                Font = Enum.Font.Gotham, Text = SectionName, TextColor3 = Theme["Color Text"],

                Size = UDim2.new(1, -25, 1, 0), Position = UDim2.new(0, 5), BackgroundTransparency = 1,

                TextTruncate = "AtEnd", TextSize = 14, TextXAlignment = "Left", RichText = true

            }), "Text")
            local SectionAccent = Instance.new("Frame")
            SectionAccent.Name = "LyraSectionAccent"
            SectionAccent.BorderSizePixel = 0
            SectionAccent.BackgroundColor3 = Color3.fromRGB(165, 75, 255)
            SectionAccent.Size = UDim2.new(0, 24, 0, 2)
            SectionAccent.Position = UDim2.new(0, 5, 1, -1)
            SectionAccent.Parent = SectionFrame
            local SectionAccentCorner = Instance.new("UICorner")
            SectionAccentCorner.CornerRadius = UDim.new(1, 0)
            SectionAccentCorner.Parent = SectionAccent

            local Section = {}

            table.insert(redzlib.Options, {type = "Section", Name = SectionName, func = Section})

            function Section:Visible(Bool) Funcs:ToggleVisible(SectionFrame, Bool) end

            function Section:Destroy() SectionFrame:Destroy() end

            function Section:Set(New) if New then SectionLabel.Text = GetStr(New) end end

            return Section

        end

        function Tab:AddParagraph(Configs)

            local PName = Configs[1] or Configs.Title or "Paragraph"

            local PDesc = Configs[2] or Configs.Text or ""

            local Frame, LabelFunc = ButtonFrame(Container, PName, PDesc, UDim2.new(1, -20))

            local Paragraph = {}

            function Paragraph:Visible(...) Funcs:ToggleVisible(Frame, ...) end

            function Paragraph:Destroy() Frame:Destroy() end

            function Paragraph:SetTitle(Val) LabelFunc:SetTitle(GetStr(Val)) end

            function Paragraph:SetDesc(Val) LabelFunc:SetDesc(GetStr(Val)) end

            function Paragraph:Set(Val1, Val2)

                if Val1 and Val2 then LabelFunc:SetTitle(GetStr(Val1)); LabelFunc:SetDesc(GetStr(Val2))

                elseif Val1 then LabelFunc:SetDesc(GetStr(Val1)) end

            end

            return Paragraph

        end

        function Tab:AddButton(Configs)

            local BName = Configs[1] or Configs.Name or Configs.Title or "Button!"

            local BDescription = Configs.Desc or Configs.Description or ""

            local Callback = Funcs:GetCallback(Configs, 2)

            local FButton, LabelFunc = ButtonFrame(Container, BName, BDescription, UDim2.new(1, -20))

            local ButtonScale = Instance.new("UIScale")
            ButtonScale.Name = "LyraButtonScale"
            ButtonScale.Scale = 1
            ButtonScale.Parent = FButton

            local ButtonGlow = FButton:FindFirstChild("LyraTwoTone")

            local ButtonHover = false
            local ButtonScaleTween
            local ButtonGlowTween
            local function AnimateButton(pressed)
                if ButtonScaleTween then ButtonScaleTween:Cancel() end
                if ButtonGlowTween then ButtonGlowTween:Cancel() end

                ButtonGlowTween = TweenService:Create(
                    ButtonGlow,
                    TweenInfo.new(pressed and 0.09 or 0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
                    {Thickness = pressed and 2.4 or (ButtonHover and 1.8 or 1.5), Transparency = (pressed or ButtonHover) and 0 or 0.3}
                )
                ButtonGlowTween:Play()

                if pressed then
                    ButtonScaleTween = TweenService:Create(
                        ButtonScale,
                        TweenInfo.new(0.085, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
                        {Scale = 0.965}
                    )
                    ButtonScaleTween:Play()
                else
                    
                    ButtonScaleTween = TweenService:Create(
                        ButtonScale,
                        TweenInfo.new(0.20, Enum.EasingStyle.Back, Enum.EasingDirection.Out),
                        {Scale = ButtonHover and 1.035 or 1}
                    )
                    ButtonScaleTween:Play()
                    ButtonScaleTween.Completed:Connect(function(state)
                        if state == Enum.PlaybackState.Completed and FButton and FButton.Parent then
                            ButtonScaleTween = TweenService:Create(
                                ButtonScale,
                                TweenInfo.new(0.16, Enum.EasingStyle.Elastic, Enum.EasingDirection.Out),
                                {Scale = 1}
                            )
                            ButtonScaleTween:Play()
                        end
                    end)
                end
            end
            FButton.MouseEnter:Connect(function() ButtonHover = true; AnimateButton(false) end)
            FButton.MouseLeave:Connect(function() ButtonHover = false; AnimateButton(false) end)
            FButton.InputBegan:Connect(function(input)
                if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                    AnimateButton(true)
                end
            end)
            FButton.InputEnded:Connect(function(input)
                if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                    AnimateButton(false)
                end
            end)

            local ButtonIcon = Create("ImageLabel", FButton, {

                Size = UDim2.new(0, 14, 0, 14), Position = UDim2.new(1, -10, 0.5), AnchorPoint = Vector2.new(1, 0.5),

                BackgroundTransparency = 1, Image = "rbxassetid://10709791437", ImageColor3 = Theme["Color Text"]

            })

            FButton.Activated:Connect(function()
                ButtonIcon.Position = UDim2.new(1, -4, 0.5, 0)
                TweenService:Create(ButtonIcon, TweenInfo.new(0.35, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Position = UDim2.new(1, -10, 0.5, 0)}):Play()
                -- [Lyra Plus] animação de onda (ripple) removida
                Funcs:FireCallback(Callback)
                if not Tab.SilentNotices then redzlib:ActionNotice(BName, nil) end
            end)

            local Button = {}
            function Button:Press() Funcs:FireCallback(Callback) end

            function Button:Visible(...) Funcs:ToggleVisible(FButton, ...) end

            function Button:Destroy() FButton:Destroy() end

            function Button:Callback(...) Funcs:InsertCallback(Callback, ...) end

            function Button:Set(Val1, Val2)

                if type(Val1) == "string" and type(Val2) == "string" then LabelFunc:SetTitle(Val1); LabelFunc:SetDesc(Val2)

                elseif type(Val1) == "string" then LabelFunc:SetTitle(Val1)

                elseif type(Val1) == "function" then Callback = Val1 end

            end

            return Button

        end

        function Tab:AddToggle(Configs)

            local TName = Configs[1] or Configs.Name or Configs.Title or "Toggle"

            local TDesc = Configs.Desc or Configs.Description or ""

            local Callback = Funcs:GetCallback(Configs, 3)

            local Flag = Configs[4] or Configs.Flag or false

            local Default = Configs[2] or Configs.Default or false

            if CheckFlag(Flag) then Default = GetFlag(Flag) end

            local Button, LabelFunc = ButtonFrame(Container, TName, TDesc, UDim2.new(1, -56))

            -- [Lyra Plus] o desenho da toggle (vidro, gota, ícone, neon...) vem de BuildToggle
            local ToggleVisual = BuildToggle(Button, {Name = TName, Icon = Configs.Icon, Color = Configs.Color, TabIcon = TIcon, On = not not Default})
            table.insert(redzlib.ToggleVisuals, ToggleVisual)
            local function paintBorder()
                local border = Button:FindFirstChild("LyraTwoTone")
                if border then border.Thickness, border.Transparency = Default and 1.8 or 1.5, Default and 0 or 0.3 end
            end

            Button.InputBegan:Connect(function(input)
                if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                    ToggleVisual:Press(true)
                end
            end)
            Button.InputEnded:Connect(function(input)
                if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                    task.defer(function() ToggleVisual:Press(false) end)
                end
            end)
            Button.MouseLeave:Connect(function() ToggleVisual:Press(false) end)

            local WaitClick
            local function SetToggle(Val, Silent, Instant)
                if WaitClick then return end
                WaitClick, Default = true, Val
                SetFlag(Flag, Default)
                Funcs:FireCallback(Callback, Default)
                if not Silent and not Tab.SilentNotices then redzlib:ActionNotice(TName, Default) end
                ToggleVisual:Set(not not Default, not Instant)
                paintBorder()
                WaitClick = false
            end
            task.spawn(SetToggle, Default, true, true)
            Button.Activated:Connect(function() SetToggle(not Default) end)

            local ToggleObj = {}

            function ToggleObj:Get() return Default end

            function ToggleObj:Toggle() task.spawn(SetToggle, not Default) end

            function ToggleObj:Visible(...) Funcs:ToggleVisible(Button, ...) end

            function ToggleObj:Destroy()
                Button:Destroy()
                for i, visual in ipairs(redzlib.ToggleVisuals) do
                    if visual == ToggleVisual then table.remove(redzlib.ToggleVisuals, i); break end
                end
            end

            function ToggleObj:Callback(...) Funcs:InsertCallback(Callback, ...)() end

            function ToggleObj:Set(Val1, Val2)

                if type(Val1) == "string" and type(Val2) == "string" then LabelFunc:SetTitle(Val1); LabelFunc:SetDesc(Val2)

                elseif type(Val1) == "string" then LabelFunc:SetTitle(Val1)

                elseif type(Val1) == "boolean" then task.spawn(SetToggle, Val1)

                elseif type(Val1) == "function" then Callback = Val1 end

            end

            return ToggleObj

        end

        function Tab:AddDropdown(Configs)

            local DName = Configs[1] or Configs.Name or Configs.Title or "Dropdown"

            local DDesc = Configs.Desc or Configs.Description or ""

            local DOptions = Configs[2] or Configs.Options or {}

            local OpDefault = Configs[3] or Configs.Default or {}

            local Flag = Configs[5] or Configs.Flag or false

            local DMultiSelect = Configs.MultiSelect or false

            local Callback = Funcs:GetCallback(Configs, 4)

            local Button, LabelFunc = ButtonFrame(Container, DName, DDesc, UDim2.new(1, -180))

            local SelectedFrame = InsertTheme(Create("Frame", Button, {

                Size = UDim2.new(0, 150, 0, 18), Position = UDim2.new(1, -10, 0.5), AnchorPoint = Vector2.new(1, 0.5),

                BackgroundColor3 = Theme["Color Element"], BackgroundTransparency = 0.25

            }), "Frame")

            Make("Stroke", SelectedFrame, {Color = Theme["Color Element Stroke"]})

            Make("Corner", SelectedFrame, UDim.new(0, 8))

            local ActiveLabel = InsertTheme(Create("TextLabel", SelectedFrame, {

                Size = UDim2.new(0.85, 0, 0.85, 0), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0.5, 0),

                BackgroundTransparency = 1, Font = Enum.Font.Gotham, TextScaled = true, TextColor3 = Theme["Color Text"], Text = "...", RichText = true

            }), "Text")
            ActiveLabel:SetAttribute("LyraNoTranslate", true)

            local Arrow = Create("ImageLabel", SelectedFrame, {

                Size = UDim2.new(0, 15, 0, 15), Position = UDim2.new(0, -5, 0.5), AnchorPoint = Vector2.new(1, 0.5),

                Image = "rbxassetid://10709791523", ImageColor3 = Theme["Color Text"], BackgroundTransparency = 1

            })

            local NoClickFrame = Create("TextButton", DropdownHolder, {
                Name = "AntiClick", Size = UDim2.new(1, 0, 1, 0),
                BackgroundTransparency = 1, Visible = false, Text = "", Active = true,
                AutoButtonColor = false, Modal = true, ZIndex = 9000
            })

            local DropFrame = Create("Frame", NoClickFrame, {
                Size = UDim2.new(SelectedFrame.Size.X, 0, 0),
                BackgroundTransparency = 0.12, BackgroundColor3 = Theme["Color Hub 2"] or Color3.fromRGB(8, 7, 14),
                AnchorPoint = Vector2.new(0, 1), Name = "DropdownFrame",
                ClipsDescendants = true, Active = true, ZIndex = 9001
            })

            Make("Stroke", DropFrame, {Color = Theme["Color Stroke"]})

            Make("Corner", DropFrame, UDim.new(0, 12))

            Make("Gradient", DropFrame, {Rotation = 60})

            -- [Lyra Plus] a lista usa a mesma imagem de fundo da janela
            local DropBg = Create("ImageLabel", DropFrame, {
                Name = "LyraDropBackground", Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1,
                ScaleType = Enum.ScaleType.Crop, ZIndex = 9001, Active = false
            })
            Make("Corner", DropBg, UDim.new(0, 12))
            local function SyncDropBackground()
                local src = MainFrame:FindFirstChild("LyraBackground")
                if src and src.Visible and src.Image ~= "" then
                    DropBg.Visible = true
                    DropBg.Image = src.Image
                    DropBg.ScaleType = src.ScaleType
                    DropBg.ImageColor3 = src.ImageColor3
                    DropBg.ImageTransparency = math.max(src.ImageTransparency, 0.15)
                else
                    DropBg.Visible = false
                end
            end
            SyncDropBackground()

            local ScrollFrame = InsertTheme(Create("ScrollingFrame", DropFrame, {

                ScrollBarImageColor3 = Theme["Color Theme"], Size = UDim2.new(1, 0, 1, 0), ScrollBarThickness = 4,

                BackgroundTransparency = 1, BorderSizePixel = 0, CanvasSize = UDim2.new(), ScrollingDirection = "Y",

                AutomaticCanvasSize = "Y", Active = true, ZIndex = 9002,
                ClipsDescendants = true, ElasticBehavior = Enum.ElasticBehavior.WhenScrollable

            }, {

                Create("UIPadding", {PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 8), PaddingTop = UDim.new(0, 5), PaddingBottom = UDim.new(0, 5)}),

                Create("UIListLayout", {Padding = UDim.new(0, 4)})

            }), "ScrollBar")

            local ScrollSize, WaitClick = 5, false

            local function Disable()

                WaitClick = true

                CreateTween({Arrow, "Rotation", 0, 0.2})

                CreateTween({DropFrame, "Size", UDim2.new(0, 152, 0, 0), 0.2, true})

                CreateTween({Arrow, "ImageColor3", Theme["Color Text"], 0.2})

                Arrow.Image = "rbxassetid://10709791523"

                NoClickFrame.Visible = false

                WaitClick = false

            end

            local function GetFrameSize() return UDim2.fromOffset(152, ScrollSize) end

            local function CalculateSize()

                local Count = 0

                for _, Frame in pairs(ScrollFrame:GetChildren()) do

                    if Frame:IsA("Frame") or Frame.Name == "Option" then Count = Count + 1 end

                end

                ScrollSize = (math.clamp(Count, 0, 8) * 25) + 10

                if NoClickFrame.Visible then

                    NoClickFrame.Visible = true

                    CreateTween({DropFrame, "Size", GetFrameSize(), 0.2, true})

                end

            end

            local function Minimize()

                if WaitClick then return end

                WaitClick = true

                if NoClickFrame.Visible then

                    Arrow.Image = "rbxassetid://10709791523"

                    CreateTween({Arrow, "ImageColor3", Theme["Color Text"], 0.2})

                    CreateTween({DropFrame, "Size", UDim2.new(0, 152, 0, 0), 0.2, true})

                    NoClickFrame.Visible = false

                else

                    SyncDropBackground()

                    NoClickFrame.Visible = true

                    Arrow.Image = "rbxassetid://10709790948"

                    CreateTween({Arrow, "ImageColor3", Theme["Color Theme"], 0.2})

                    CreateTween({DropFrame, "Size", GetFrameSize(), 0.2, true})

                end

                WaitClick = false

            end

            local function CalculatePos()

                local FramePos = SelectedFrame.AbsolutePosition

                local ScreenSize = ScreenGui.AbsoluteSize

                local ClampX = math.clamp((FramePos.X / UIScale), 0, math.max(0, ScreenSize.X / UIScale - DropFrame.Size.X.Offset))

                -- [Lyra Plus] a lista sempre abre para baixo; se não couber, sobe só o necessário
                local height = GetFrameSize().Y.Offset
                local below = (FramePos.Y + SelectedFrame.AbsoluteSize.Y) / UIScale + 4
                local maxY = ScreenSize.Y / UIScale - height - 6
                local NewPos = UDim2.fromOffset(ClampX, math.clamp(below, 6, math.max(6, maxY)))
                DropFrame.AnchorPoint = Vector2.new(0, 0)

                CreateTween({DropFrame, "Position", NewPos, 0.1})

            end

            local AddNewOptions, GetOptions, AddOption, RemoveOption, Selected, SelectOption, RefreshAvatars, SetAvatarPref do

                local Default = type(OpDefault) ~= "table" and {OpDefault} or OpDefault

                local MultiSelect = DMultiSelect

                local Options = {}

                Selected = MultiSelect and {} or (CheckFlag(Flag) and GetFlag(Flag) or Default[1])

                if MultiSelect and CheckFlag(Flag) then

                    local saved = GetFlag(Flag)

                    for k, v in pairs(saved) do if type(k) == "string" then Selected[k] = v end end

                elseif MultiSelect then

                    for _, v in pairs(Default) do Selected[v] = true end

                end

                -- ============ [Lyra Plus] AVATAR NAS LISTAS DE JOGADOR ============
                -- A foto so aparece quando a lista e mesmo de escolher gente.
                -- Numa lista de temas ou de fontes nada muda.
                -- Para mandar na mao: Avatars = true liga, Avatars = false desliga.
                local AvatarPref = Configs.Avatars
                if AvatarPref == nil then AvatarPref = Configs.Avatar end
                if AvatarPref == nil then AvatarPref = Configs.Players end
                local AvatarMode = false

                -- Se o proprio nome do elemento ja diz que e para escolher gente
                -- ("Jogador", "Selecionar player", "Alvo"...), basta um nome bater.
                -- Senao um dropdown de jogador num servidor vazio ficaria sem foto.
                local AvatarHint = false
                do
                    local hay = (tostring(DName) .. " " .. tostring(DDesc)):lower()
                    local words = {"jogador", "player", "usuario", "usuário", "pessoa", "alvo",
                        "target", "vitima", "vítima", "victim", "amigo", "friend", "membro", "nick"}
                    for _, w in ipairs(words) do
                        if hay:find(w, 1, true) then AvatarHint = true; break end
                    end
                end

                local FieldAvatar = Create("ImageLabel", SelectedFrame, {
                    Name = "LyraOptionAvatar", Size = UDim2.fromOffset(16, 16),
                    Position = UDim2.new(0, 4, 0.5, 0), AnchorPoint = Vector2.new(0, 0.5),
                    BackgroundColor3 = Color3.fromRGB(16, 14, 20), BackgroundTransparency = 0.05,
                    BorderSizePixel = 0, Visible = false, ZIndex = 5, Active = false
                })
                Make("Corner", FieldAvatar, UDim.new(1, 0))
                Make("Stroke", FieldAvatar, {Color = Theme["Color Theme"], Thickness = 1.3, Transparency = 0.1})
                FieldAvatar:SetAttribute("LyraNoXmas", true)

                local function ComputeAvatarMode()
                    if AvatarPref ~= nil then return AvatarPref == true end
                    local total, hits = 0, 0
                    for _, opt in pairs(Options) do
                        total = total + 1
                        if FindPlayerByLabel(opt.Name) then hits = hits + 1 end
                    end
                    if total == 0 or hits == 0 then return false end
                    -- com a dica no nome, um nome que bate ja serve.
                    -- sem ela, precisa da maioria da lista ser gente de verdade,
                    -- senao um tema chamado igual a um jogador ganharia foto a toa.
                    if AvatarHint then return true end
                    return hits * 2 >= total
                end

                local function ApplyAvatar(opt)
                    local nodes = opt and opt.nodes
                    if not nodes or not nodes[4] then return end
                    local img, label = nodes[4], nodes[3]
                    if not AvatarMode then
                        img.Visible = false
                        label.Position = UDim2.new(0, 10, 0, 0)
                        label.Size = UDim2.new(1, -16, 1, 0)
                        return
                    end
                    -- com o modo ligado todo mundo recua igual, senao linhas
                    -- como "Todos" e "Nenhum" ficariam tortas no meio da lista
                    local plr = FindPlayerByLabel(opt.Name)
                    img.Image = HeadshotOf(plr)
                    img.Visible = true
                    img.BackgroundTransparency = plr and 0.05 or 0.45
                    label.Position = UDim2.new(0, 34, 0, 0)
                    label.Size = UDim2.new(1, -40, 1, 0)
                end

                -- a foto de quem esta escolhido tambem aparece no campo fechado
                local function UpdateFieldAvatar()
                    local plr = nil
                    if AvatarMode and not MultiSelect then plr = FindPlayerByLabel(tostring(Selected or "")) end
                    if plr then
                        FieldAvatar.Image = HeadshotOf(plr)
                        FieldAvatar.Visible = true
                        ActiveLabel.Position = UDim2.new(0.5, 9, 0.5, 0)
                        ActiveLabel.Size = UDim2.new(0.85, -18, 0.85, 0)
                    else
                        FieldAvatar.Visible = false
                        ActiveLabel.Position = UDim2.new(0.5, 0, 0.5, 0)
                        ActiveLabel.Size = UDim2.new(0.85, 0, 0.85, 0)
                    end
                end

                RefreshAvatars = function()
                    AvatarMode = ComputeAvatarMode()
                    for _, opt in pairs(Options) do ApplyAvatar(opt) end
                    UpdateFieldAvatar()
                end

                SetAvatarPref = function(v)
                    AvatarPref = v
                    RefreshAvatars()
                end

                local function CallbackSelected()

                    SetFlag(Flag, MultiSelect and Selected or tostring(Selected))

                    Funcs:FireCallback(Callback, Selected)

                end

                local function UpdateLabel()

                    if MultiSelect then

                        local list = {}

                        for k, v in pairs(Selected) do if v then table.insert(list, k) end end

                        ActiveLabel.Text = (#list > 0 and table.concat(list, ", ") or "...")

                    else

                        ActiveLabel.Text = tostring(Selected or "...")

                    end

                    UpdateFieldAvatar()

                end

                local function UpdateSelected()

                    for _, v in pairs(Options) do

                        local Slt = MultiSelect and v.Stats or (v.Value == Selected)

                        CreateTween({v.nodes[2], "BackgroundTransparency", Slt and 0 or (MultiSelect and 0.8 or 1), 0.35})

                        CreateTween({v.nodes[2], "Size", Slt and UDim2.fromOffset(4, MultiSelect and 12 or 14) or UDim2.fromOffset(4, 4), 0.35})

                        CreateTween({v.nodes[3], "TextTransparency", Slt and 0 or 0.4, 0.35})

                    end

                    UpdateLabel()

                end

                local function Select(Option)

                    if MultiSelect then

                        Option.Stats = not Option.Stats

                        Selected[Option.Name] = Option.Stats

                    else

                        Selected = Option.Value

                    end

                    CallbackSelected()

                    UpdateSelected()

                end

                SelectOption = Select -- [Lyra Plus] corrige Dropdown:Select (antes chamava uma função inexistente)
                AddOption = function(index, Value)

                    local Name = tostring(type(index) == "string" and index or Value)

                    if Options[Name] then return end

                    Options[Name] = {index = index, Value = Value, Name = Name, Stats = false}

                    if MultiSelect then Options[Name].Stats = Selected[Name] or false end

                    local Btn = Make("Button", ScrollFrame, {
                        Name = "Option", Size = UDim2.new(1, 0, 0, 23),
                        Position = UDim2.new(0, 0, 0.5), AnchorPoint = Vector2.new(0, 0.5),
                        ZIndex = 9003, Active = true, AutoButtonColor = false
                    })
                    Btn.BackgroundTransparency = 0.78
                    Btn.BackgroundColor3 = Theme["Color Element"] or Color3.fromRGB(18, 12, 26)

                    local IsSelected = InsertTheme(Create("Frame", Btn, {
                        Position = UDim2.new(0, 1, 0.5), Size = UDim2.new(0, 4, 0, 4),
                        BackgroundColor3 = Theme["Color Theme"], BackgroundTransparency = 1,
                        AnchorPoint = Vector2.new(0, 0.5), ZIndex = 9004
                    }), "Theme")

                    Make("Corner", IsSelected, UDim.new(0.5, 0))

                    local OptionName = InsertTheme(Create("TextLabel", Btn, {
                        Size = UDim2.new(1, -16, 1, 0), Position = UDim2.new(0, 10),
                        Text = Name, TextColor3 = Theme["Color Text"], Font = Enum.Font.Gotham,
                        TextXAlignment = "Left", BackgroundTransparency = 1,
                        TextTransparency = 0.12, RichText = true, ZIndex = 9005,
                        Active = false
                    }), "Text")

                    -- [Lyra Plus] espaco da foto; so fica visivel em lista de jogador.
                    -- O circulo escuro atras e o anel sao o que faz a foto aparecer:
                    -- o rosto vem com fundo transparente e sumia no fundo da lista.
                    local OptionAvatar = Create("ImageLabel", Btn, {
                        Name = "LyraOptionAvatar", Size = UDim2.fromOffset(20, 20),
                        Position = UDim2.new(0, 8, 0.5, 0), AnchorPoint = Vector2.new(0, 0.5),
                        BackgroundColor3 = Color3.fromRGB(16, 14, 20), BackgroundTransparency = 0.05,
                        BorderSizePixel = 0, Visible = false, ZIndex = 9005, Active = false
                    })
                    Make("Corner", OptionAvatar, UDim.new(1, 0))
                    Make("Stroke", OptionAvatar, {Color = Theme["Color Theme"], Thickness = 1.5, Transparency = 0.05})
                    OptionAvatar:SetAttribute("LyraNoXmas", true)

                    Btn.Activated:Connect(function()
                        Select(Options[Name])
                        if not MultiSelect then Disable() end
                    end)

                    Options[Name].nodes = {Btn, IsSelected, OptionName, OptionAvatar}

                    if AvatarMode then ApplyAvatar(Options[Name]) end

                end

                RemoveOption = function(index, Value)

                    local Name = tostring(type(index) == "string" and index or Value)

                    if Options[Name] then

                        if MultiSelect then Selected[Name] = nil else Selected = nil end

                        Options[Name].nodes[1]:Destroy()

                        Options[Name] = nil

                    end

                end

                GetOptions = function() return Options end

                AddNewOptions = function(List, Clear)

                    if Clear then for _, Opt in pairs(Options) do RemoveOption(Opt.index, Opt.Value) end end

                    for idx, val in pairs(List) do AddOption(idx, val) end

                    RefreshAvatars()

                    CallbackSelected()

                    UpdateSelected()

                end

                for idx, val in pairs(DOptions) do AddOption(idx, val) end

                RefreshAvatars()

                CallbackSelected()

                UpdateSelected()

            end

            Button.Activated:Connect(Minimize)

            NoClickFrame.MouseButton1Down:Connect(Disable)

            NoClickFrame.MouseButton1Click:Connect(Disable)

            MainFrame:GetPropertyChangedSignal("Visible"):Connect(Disable)

            SelectedFrame:GetPropertyChangedSignal("AbsolutePosition"):Connect(CalculatePos)

            Button.Activated:Connect(CalculateSize)

            ScrollFrame.ChildAdded:Connect(CalculateSize)

            ScrollFrame.ChildRemoved:Connect(CalculateSize)

            CalculatePos()

            CalculateSize()

            local Dropdown = {}

            function Dropdown:Visible(...) Funcs:ToggleVisible(Button, ...) end

            function Dropdown:Destroy() Button:Destroy() end

            function Dropdown:Callback(...) Funcs:InsertCallback(Callback, ...)(Selected) end

            function Dropdown:Add(...)

                local NewOptions = {...}

                if type(NewOptions[1]) == "table" then for _, Name in pairs(NewOptions[1]) do AddOption(Name, Name) end

                else for _, Name in pairs(NewOptions) do AddOption(Name, Name) end end

                RefreshAvatars()

            end

            function Dropdown:Remove(Option)

                for idx, Val in pairs(GetOptions()) do

                    if (type(Option) == "number" and idx == Option) or Val.Name == Option then RemoveOption(idx, Val.Value) end

                end

            end

            function Dropdown:Select(Option)

                for _, Val in pairs(GetOptions()) do if Val.Name == Option or Val.Value == Option then SelectOption(Val) end end

            end

            -- [Lyra Plus] novas funções do Dropdown
            function Dropdown:Get() return Selected end

            function Dropdown:GetOptions()
                local list = {}
                for _, Val in pairs(GetOptions()) do table.insert(list, Val.Value) end
                return list
            end

            function Dropdown:SetValue(Value)
                if DMultiSelect then
                    local wanted = {}
                    if type(Value) == "table" then
                        for k, v in pairs(Value) do
                            if type(k) == "number" then wanted[tostring(v)] = true elseif v then wanted[tostring(k)] = true end
                        end
                    end
                    for _, Val in pairs(GetOptions()) do
                        if (wanted[Val.Name] or false) ~= (Val.Stats or false) then SelectOption(Val) end
                    end
                else
                    Dropdown:Select(Value)
                end
            end

            function Dropdown:Refresh(NewList, KeepSelection)
                local previous = Selected
                if DMultiSelect and type(previous) == "table" then
                    local copy = {}
                    for k, v in pairs(previous) do copy[k] = v end
                    previous = copy
                end
                AddNewOptions(type(NewList) == "table" and NewList or {}, true)
                if KeepSelection and previous ~= nil then Dropdown:SetValue(previous) end
            end

            function Dropdown:Clear() AddNewOptions({}, true) end

            -- [Lyra Plus] foto redonda do jogador nas opcoes.
            -- Sem chamar nada, a lista se vira sozinha: liga quando percebe
            -- que as opcoes sao gente do servidor. true/false manda na marra,
            -- nil volta a decidir sozinha.
            function Dropdown:SetAvatars(enabled) SetAvatarPref(enabled) end
            function Dropdown:RefreshAvatars() RefreshAvatars() end

            function Dropdown:Set(Val1, Clear)

                if type(Val1) == "table" then AddNewOptions(Val1, not Clear)

                elseif type(Val1) == "function" then Callback = Val1 end

            end

            return Dropdown

        end

        function Tab:AddSlider(Configs)

            local SName = Configs[1] or Configs.Name or Configs.Title or "Slider!"

            local SDesc = Configs.Desc or Configs.Description or ""

            local Min = Configs[2] or Configs.MinValue or Configs.Min or 10

            local Max = Configs[3] or Configs.MaxValue or Configs.Max or 100

            local Increase = Configs[4] or Configs.Increase or 1

            local Callback = Funcs:GetCallback(Configs, 6)

            local Flag = Configs[7] or Configs.Flag or false

            local Default = Configs[5] or Configs.Default or 25

            if CheckFlag(Flag) then Default = GetFlag(Flag) end

            Min, Max = Min / Increase, Max / Increase

            local Button, LabelFunc = ButtonFrame(Container, SName, SDesc, UDim2.new(1, -180))

            local SliderHolder = Create("TextButton", Button, {Size = UDim2.new(0.45, 0, 1), Position = UDim2.new(1), AnchorPoint = Vector2.new(1, 0), AutoButtonColor = false, Text = "", BackgroundTransparency = 1})

            -- [Lyra Plus] o desenho (vidro, líquido, neon, estrada...) vem de BuildSlider
            local SliderVisual = BuildSlider(SliderHolder)
            table.insert(redzlib.SliderVisuals, SliderVisual)
            local SliderBar, Indicator, SliderIcon = SliderVisual.Bar, SliderVisual.Fill, SliderVisual.Knob

            local SliderLastPointerX = nil
            local SliderFlexTween = nil
            local SliderFlexScale = Instance.new("UIScale")
            SliderFlexScale.Name = "LyraSliderFlexScale"
            SliderFlexScale.Scale = 1
            SliderFlexScale.Parent = SliderBar

            local SliderThumbScale = Instance.new("UIScale")
            SliderThumbScale.Name = "LyraSliderThumbScale"
            SliderThumbScale.Parent = SliderIcon
            SliderHolder.MouseEnter:Connect(function()
                TweenService:Create(SliderThumbScale, TweenInfo.new(0.16, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Scale = 1.12}):Play()
            end)
            SliderHolder.MouseLeave:Connect(function()
                TweenService:Create(SliderThumbScale, TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Scale = 1}):Play()
            end)

            local LabelVal = InsertTheme(Create("TextLabel", SliderHolder, {Size = UDim2.new(0, 14, 0, 14), AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(0, 0, 0.5), BackgroundTransparency = 1, TextColor3 = Theme["Color Text"], Font = Enum.Font.Gotham, TextSize = 12}), "Text")

            local UIScaleObj = Create("UIScale", LabelVal)

            local BaseMousePos = Create("Frame", SliderBar, {Position = UDim2.new(0, 0, 0.5, 0), Visible = false})

            local function UpdateLabel(NewValue)

                local Number = tonumber(NewValue * Increase)

                Number = math.floor(Number * 100) / 100

                Default, LabelVal.Text = Number, tostring(Number)

                Funcs:FireCallback(Callback, Default)

            end

            local function SetSliderFlex(direction)
                if LyraSliderFlexEnabled == false or not direction or direction == 0 then return end
                local maxAngle = math.clamp(tonumber(LyraSliderFlexAngle) or 4.5, 1, 10)
                local targetRotation = direction < 0 and -maxAngle or maxAngle
                if SliderFlexTween then pcall(function() SliderFlexTween:Cancel() end) end
                SliderFlexTween = TweenService:Create(SliderBar, TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Rotation = targetRotation})
                SliderFlexTween:Play()
                TweenService:Create(SliderFlexScale, TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Scale = math.clamp(tonumber(LyraSliderFlexScale) or 1.025, 1, 1.08)}):Play()
                TweenService:Create(SliderThumbScale, TweenInfo.new(0.12, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Scale = 1.15}):Play()
            end
            local function ResetSliderFlex()
                if SliderFlexTween then pcall(function() SliderFlexTween:Cancel() end) end
                SliderFlexTween = TweenService:Create(SliderBar, TweenInfo.new(0.24, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Rotation = 0})
                SliderFlexTween:Play()
                TweenService:Create(SliderFlexScale, TweenInfo.new(0.22, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Scale = 1}):Play()
                TweenService:Create(SliderThumbScale, TweenInfo.new(0.22, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Scale = 1}):Play()
                SliderLastPointerX = nil
            end
            local function ControlPos()

                local MousePos = Player:GetMouse()
                if SliderLastPointerX then SetSliderFlex(MousePos.X - SliderLastPointerX) end
                SliderLastPointerX = MousePos.X

                local APos = MousePos.X - BaseMousePos.AbsolutePosition.X

                local ConfigureDpiPos = APos / SliderBar.AbsoluteSize.X

                SliderIcon.Position = UDim2.new(math.clamp(ConfigureDpiPos, 0, 1), 0, 0.5, 0)

            end

            local function UpdateValues()

                Indicator.Size = UDim2.new(SliderIcon.Position.X.Scale, 0, 1, 0)

                local SliderPos = SliderIcon.Position.X.Scale
                SliderVisual:Set(SliderPos)

                local NewValue = math.floor(SliderPos * (Max - Min) + Min + 0.001)

                UpdateLabel(NewValue)

            end

            SliderHolder.MouseButton1Down:Connect(function()

                SliderVisual:Press(true)

                Container.ScrollingEnabled = false

                while UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) do

                    RunService.RenderStepped:Wait()

                    ControlPos()

                end

                SliderVisual:Press(false)
                ResetSliderFlex()

                Container.ScrollingEnabled = true

                SetFlag(Flag, Default)

            end)

            LabelVal:GetPropertyChangedSignal("Text"):Connect(function()

                UIScaleObj.Scale = 0.3

                CreateTween({UIScaleObj, "Scale", 1.2, 0.1})

                CreateTween({LabelVal, "Rotation", math.random(-1, 1) * 5, 0.15, true})

                CreateTween({UIScaleObj, "Scale", 1, 0.2})

                CreateTween({LabelVal, "Rotation", 0, 0.1})

            end)

            local function SetSlider(NewValue)

                if type(NewValue) ~= "number" then return end

                local MinVal, MaxVal = Min * Increase, Max * Increase

                local SliderPos = (NewValue - MinVal) / (MaxVal - MinVal)

                SetFlag(Flag, NewValue)

                CreateTween({SliderIcon, "Position", UDim2.fromScale(math.clamp(SliderPos, 0, 1), 0.5), 0.3, true})

            end

            -- [Lyra Plus] nasce direto no valor (antes cada slider segurava o script 0,3s)
            if type(Default) ~= "number" then Default = tonumber(Default) or Min * Increase end
            SetFlag(Flag, Default)
            SliderIcon.Position = UDim2.fromScale(math.clamp((Default - Min * Increase) / math.max((Max - Min) * Increase, 1e-6), 0, 1), 0.5)
            task.wait()

            SliderIcon:GetPropertyChangedSignal("Position"):Connect(UpdateValues)

            UpdateValues()

            local Slider = {}

            function Slider:Set(NewVal1, NewVal2)

                if NewVal1 and NewVal2 then LabelFunc:SetTitle(NewVal1); LabelFunc:SetDesc(NewVal2)

                elseif type(NewVal1) == "string" then LabelFunc:SetTitle(NewVal1)

                elseif type(NewVal1) == "function" then Callback = NewVal1

                elseif type(NewVal1) == "number" then SetSlider(NewVal1) end

            end

            -- [Lyra Plus] novas funções do Slider
            function Slider:Get() return tonumber(Default) end

            function Slider:SetMin(NewMin)
                if type(NewMin) ~= "number" then return end
                Min = NewMin / Increase
                SetSlider(math.clamp(tonumber(Default) or NewMin, NewMin, Max * Increase)); task.delay(0.35, UpdateValues)
            end

            function Slider:SetMax(NewMax)
                if type(NewMax) ~= "number" then return end
                Max = NewMax / Increase
                SetSlider(math.clamp(tonumber(Default) or NewMax, Min * Increase, NewMax)); task.delay(0.35, UpdateValues)
            end

            function Slider:SetIncrement(NewIncrease)
                if type(NewIncrease) ~= "number" or NewIncrease <= 0 then return end
                local RealMin, RealMax = Min * Increase, Max * Increase
                Increase = NewIncrease
                Min, Max = RealMin / Increase, RealMax / Increase
                SetSlider(tonumber(Default) or RealMin); task.delay(0.35, UpdateValues)
            end

            function Slider:Callback(...) Funcs:InsertCallback(Callback, ...)(tonumber(Default)) end

            function Slider:Visible(...) Funcs:ToggleVisible(Button, ...) end

            function Slider:Destroy() Button:Destroy() end

            return Slider

        end

        function Tab:AddTextBox(Configs)

            local TName = Configs[1] or Configs.Name or Configs.Title or "Text Box"

            local TDesc = Configs.Desc or Configs.Description or ""

            local TDefault = Configs[2] or Configs.Default or ""

            local TPlaceholderText = Configs[5] or Configs.PlaceholderText or "Input"

            local TClearText = Configs[3] or Configs.ClearText or false

            local Callback = Funcs:GetCallback(Configs, 4)

            local Flag = Configs[6] or Configs.Flag or false

            if CheckFlag(Flag) and type(GetFlag(Flag)) == "string" then TDefault = GetFlag(Flag) end

            if type(TDefault) ~= "string" or TDefault:gsub(" ", ""):len() < 1 then TDefault = "" end

            local Button, LabelFunc = ButtonFrame(Container, TName, TDesc, UDim2.new(1, -38))

            local SelectedFrame = InsertTheme(Create("Frame", Button, {Size = UDim2.new(0, 150, 0, 18), Position = UDim2.new(1, -10, 0.5), AnchorPoint = Vector2.new(1, 0.5), BackgroundColor3 = Theme["Color Element"], BackgroundTransparency = 0.25}), "Frame")

            Make("Stroke", SelectedFrame, {Color = Theme["Color Element Stroke"]})

            Make("Corner", SelectedFrame, UDim.new(0, 8))

            local TextBoxInput = InsertTheme(Create("TextBox", SelectedFrame, {Size = UDim2.new(0.85, 0, 0.85, 0), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0.5, 0, 0.5, 0), BackgroundTransparency = 1, Font = Enum.Font.Gotham, TextScaled = true, TextColor3 = Theme["Color Text"], ClearTextOnFocus = TClearText, PlaceholderText = TPlaceholderText, PlaceholderColor3 = Theme["Color Dark Text"], Text = TDefault}), "Text")

            local Pencil = Create("ImageLabel", SelectedFrame, {Size = UDim2.new(0, 12, 0, 12), Position = UDim2.new(0, -5, 0.5), AnchorPoint = Vector2.new(1, 0.5), Image = "rbxassetid://15637081879", ImageColor3 = Theme["Color Text"], BackgroundTransparency = 1})

            local TextBox = {}

            local function Input()

                local Text = TextBoxInput.Text

                if Text:gsub(" ", ""):len() > 0 then

                    if TextBox.OnChanging then Text = TextBox.OnChanging(Text) or Text end

                    Funcs:FireCallback(Callback, Text)

                    TextBoxInput.Text = Text

                    SetFlag(Flag, Text)

                end

            end

            TextBoxInput.FocusLost:Connect(Input)

            Input()

            TextBoxInput.FocusLost:Connect(function() CreateTween({Pencil, "ImageColor3", Theme["Color Text"], 0.2}) end)

            TextBoxInput.Focused:Connect(function() CreateTween({Pencil, "ImageColor3", Theme["Color Theme"], 0.2}) end)

            TextBox.OnChanging = false

            function TextBox:Visible(...) Funcs:ToggleVisible(Button, ...) end

            function TextBox:Destroy() Button:Destroy() end

            -- [Lyra Plus] novas funções do TextBox
            function TextBox:Get() return TextBoxInput.Text end

            function TextBox:Set(Value, Desc)
                if type(Value) == "string" and type(Desc) == "string" then LabelFunc:SetTitle(Value); LabelFunc:SetDesc(Desc); return end
                if type(Value) == "function" then Callback = {Value}; return end
                TextBoxInput.Text = tostring(Value or ""); Input()
            end

            function TextBox:SetValue(Value) TextBoxInput.Text = tostring(Value or ""); Input() end

            function TextBox:SetPlaceholder(Text) TextBoxInput.PlaceholderText = tostring(Text or "") end

            function TextBox:SetTitle(Text) LabelFunc:SetTitle(GetStr(Text)) end

            function TextBox:SetDesc(Text) LabelFunc:SetDesc(GetStr(Text)) end

            function TextBox:Focus() TextBoxInput:CaptureFocus() end

            return TextBox

        end

        function Tab:AddDiscordInvite(Configs)

            local Title = Configs[1] or Configs.Name or Configs.Title or "Discord Server"

            local Description = Configs[2] or Configs.Desc or Configs.Description or ""

            local Logo = Configs[3] or Configs.Icon or Configs.Logo or ""

            local Invite = Configs[4] or Configs.Invite or Configs.Link or ""

            local MembersOnline = Configs.Online or Configs.MembersOnline or 0

            local TotalMembers = Configs.Members or Configs.TotalMembers or 0

            local BannerImage = Configs.Banner or Configs.BannerImage or ""

            local InviteHolder = Create("Frame", Container, {Size = UDim2.new(1, 0, 0, 148), Name = "Option", BackgroundTransparency = 1})

            local InviteLabel = InsertTheme(Create("TextLabel", InviteHolder, {

                Size = UDim2.new(1, 0, 0, 15), Position = UDim2.new(0, 5), TextColor3 = Theme["Color Theme"],

                Font = Enum.Font.GothamBold, TextXAlignment = "Left", BackgroundTransparency = 1, TextSize = 9, Text = Invite

            }), "Text")

            local DiscordMainFrame = InsertTheme(Create("Frame", InviteHolder, {

                Size = UDim2.new(0, 178, 1, -15), Position = UDim2.new(0, 5, 1, 0), AnchorPoint = Vector2.new(0, 1),

                BackgroundColor3 = Theme["Color Hub 2"], ClipsDescendants = true

            }), "Frame")

            Make("Corner", DiscordMainFrame, UDim.new(0, 12))

            Make("Stroke", DiscordMainFrame)

            local BannerArea = Create("ImageLabel", DiscordMainFrame, {

                Size = UDim2.new(1, 0, 0.28, 0), Image = BannerImage, BackgroundColor3 = Theme["Color Theme"],

                BackgroundTransparency = BannerImage ~= "" and 1 or 0, ScaleType = Enum.ScaleType.Crop

            })

            Make("Corner", BannerArea, UDim.new(0, 12))

            if BannerImage == "" then

                Create("UIGradient", BannerArea, {Rotation = -15, Color = ColorSequence.new({ColorSequenceKeypoint.new(0, Theme["Color Theme"]), ColorSequenceKeypoint.new(1, Theme["Color Stroke"])})})

            end

            local ServerIcon = Create("ImageLabel", DiscordMainFrame, {

                Size = UDim2.new(0, 33, 0, 33), Position = UDim2.new(0, 10, 0.28, 0), AnchorPoint = Vector2.new(0, 0.5),

                Image = Logo, BackgroundTransparency = Logo == "" and 1 or 0, BackgroundColor3 = Theme["Color Hub 2"]

            })

            Make("Corner", ServerIcon, UDim.new(0, 8))

            if Logo ~= "" then Make("Stroke", ServerIcon, nil, Theme["Color Stroke"], 2.2) end

            local ServerTitle = InsertTheme(Create("TextLabel", DiscordMainFrame, {

                Size = UDim2.new(1, -20, 0, 10), Position = UDim2.new(0, 10, 0.44, 0), TextXAlignment = "Left",

                BackgroundTransparency = 1, TextSize = 11, Text = Title, Font = Enum.Font.GothamBold, TextColor3 = Theme["Color Text"]

            }), "Text")

            local MembersFrame = nil

            if MembersOnline > 0 or TotalMembers > 0 then

                MembersFrame = Create("Frame", DiscordMainFrame, {

                    Size = UDim2.new(1, -20, 0, 9), Position = UDim2.new(0, 7, 0.52, 0), BackgroundTransparency = 1

                }, {

                    Create("UIListLayout", {HorizontalAlignment = "Left", VerticalAlignment = "Center", FillDirection = "Horizontal", Padding = UDim.new(0, 4)}),

                    Create("UIPadding", {PaddingLeft = UDim.new(0, 3), PaddingRight = UDim.new(0, 10)})

                })

                local function CreateStatusIndicator(color, text)

                    local StatusFrame = Create("Frame", MembersFrame, {Size = UDim2.new(0, 0, 1, 0), AutomaticSize = "X", BackgroundTransparency = 1})

                    local StatusDot = Create("Frame", StatusFrame, {Size = UDim2.new(0, 3, 0, 3), Position = UDim2.new(0, 5, 0.5, 0), AnchorPoint = Vector2.new(0, 0.5), BackgroundColor3 = color})

                    Make("Corner", StatusDot, UDim.new(1, 0))

                    local StatusText = InsertTheme(Create("TextLabel", StatusFrame, {

                        Size = UDim2.new(0, 0, 1, 0), Position = UDim2.new(0, 12, 0.5, 0), AnchorPoint = Vector2.new(0, 0.5),

                        AutomaticSize = "X", BackgroundTransparency = 1, TextSize = 7, Text = text, Font = Enum.Font.Gotham, TextColor3 = Theme["Color Dark Text"]

                    }), "DarkText")

                end

                if MembersOnline > 0 then CreateStatusIndicator(Color3.fromRGB(67, 181, 129), MembersOnline .. " Online") end

                if TotalMembers > 0 then CreateStatusIndicator(Color3.fromRGB(86, 101, 105), TotalMembers .. " Members") end

            end

            local DescriptionLabel = InsertTheme(Create("TextLabel", DiscordMainFrame, {

                Size = UDim2.new(1, -60, 0, 8), Position = UDim2.new(0, 10, MembersFrame and 0.6 or 0.56, 0), TextXAlignment = "Left",

                AutomaticSize = "Y", BackgroundTransparency = 1, TextSize = 8, Text = Description, TextWrapped = true, Font = Enum.Font.Gotham, TextColor3 = Theme["Color Dark Text"]

            }), "DarkText")

            local BottomSection = InsertTheme(Create("Frame", DiscordMainFrame, {

                Size = UDim2.new(1, 0, Description == "" and 0.28 or 0.42, 0), Position = UDim2.new(0, 0, 1, 0),

                AnchorPoint = Vector2.new(0, 1), BackgroundColor3 = Theme["Color Hub 2"], BorderSizePixel = 0

            }), "Frame")

            if Description ~= "" then

                Create("UIGradient", BottomSection, {Rotation = -90, Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0.00, 0.00), NumberSequenceKeypoint.new(0.60, 0.00), NumberSequenceKeypoint.new(1.00, 1.00)})})

            end

            local JoinButtonVisual = Create("Frame", BottomSection, {
                Name = "JoinServerVisualBackground",
                Position = UDim2.new(0.5, 0, 1, -9),
                Size = UDim2.new(1, -18, 0, 18),
                AnchorPoint = Vector2.new(0.5, 1),
                BackgroundColor3 = Theme["Color Theme"],
                BackgroundTransparency = 0,
                BorderSizePixel = 0,
                Active = false,
                ZIndex = BottomSection.ZIndex + 1
            })
            Make("Corner", JoinButtonVisual, UDim.new(0.5, 0))

            local JoinGradient = Instance.new("UIGradient")
            JoinGradient.Name = "LyraJoinServerGradient"
            JoinGradient.Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0.00, Color3.fromRGB(125, 0, 210)),
                ColorSequenceKeypoint.new(0.28, Color3.fromRGB(175, 35, 245)),
                ColorSequenceKeypoint.new(0.50, Color3.fromRGB(80, 105, 255)),
                ColorSequenceKeypoint.new(0.72, Color3.fromRGB(175, 35, 245)),
                ColorSequenceKeypoint.new(1.00, Color3.fromRGB(125, 0, 210))
            })
            JoinGradient.Rotation = 0
            JoinGradient.Offset = Vector2.new(-1, 0)
            JoinGradient.Parent = JoinButtonVisual

            local JoinButton = InsertTheme(Create("TextButton", BottomSection, {
                Position = UDim2.new(0.5, 0, 1, -9),
                Size = UDim2.new(1, -18, 0, 18),
                AnchorPoint = Vector2.new(0.5, 1),
                Text = "Join Server",
                Font = Enum.Font.GothamBold,
                TextSize = 10,
                BackgroundColor3 = Theme["Color Theme"],
                BackgroundTransparency = 1,
                TextColor3 = Color3.fromRGB(255, 255, 255),
                ZIndex = JoinButtonVisual.ZIndex + 1
            }), "Text")
            JoinButton.BackgroundTransparency = 1
            JoinButton.TextColor3 = Color3.fromRGB(255, 255, 255)
            Make("Corner", JoinButton, UDim.new(0.5, 0))

            task.spawn(function()
                while JoinButton and JoinButton.Parent and JoinGradient and JoinGradient.Parent do
                    JoinGradient.Offset = Vector2.new(-1, 0)
                    local joinSweep = TweenService:Create(
                        JoinGradient,
                        TweenInfo.new(4.5, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut),
                        {Offset = Vector2.new(1, 0)}
                    )
                    joinSweep:Play()
                    joinSweep.Completed:Wait()
                    task.wait(0.12)
                end
            end)

            local clickCooldown = 0

            local JoinButtonOriginalSize = JoinButton.Size
            local JoinButtonVisualOriginalSize = JoinButtonVisual.Size
            local JoinButtonAnimating = false

            JoinButton.Activated:Connect(function()
                if not JoinButtonAnimating and JoinButton and JoinButton.Parent then
                    JoinButtonAnimating = true
                    local pressTween = TweenService:Create(
                        JoinButton,
                        TweenInfo.new(0.10, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
                        {Size = UDim2.new(
                            JoinButtonOriginalSize.X.Scale,
                            JoinButtonOriginalSize.X.Offset - 8,
                            JoinButtonOriginalSize.Y.Scale,
                            JoinButtonOriginalSize.Y.Offset - 2
                        )}
                    )
                    local pressVisualTween = TweenService:Create(
                        JoinButtonVisual,
                        TweenInfo.new(0.10, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
                        {Size = UDim2.new(
                            JoinButtonVisualOriginalSize.X.Scale,
                            JoinButtonVisualOriginalSize.X.Offset - 8,
                            JoinButtonVisualOriginalSize.Y.Scale,
                            JoinButtonVisualOriginalSize.Y.Offset - 2
                        )}
                    )
                    pressTween:Play()
                    pressVisualTween:Play()
                    pressTween.Completed:Wait()

                    if JoinButton and JoinButton.Parent and JoinButtonVisual and JoinButtonVisual.Parent then
                        local releaseTween = TweenService:Create(
                            JoinButton,
                            TweenInfo.new(0.16, Enum.EasingStyle.Back, Enum.EasingDirection.Out),
                            {Size = JoinButtonOriginalSize}
                        )
                        local releaseVisualTween = TweenService:Create(
                            JoinButtonVisual,
                            TweenInfo.new(0.16, Enum.EasingStyle.Back, Enum.EasingDirection.Out),
                            {Size = JoinButtonVisualOriginalSize}
                        )
                        releaseTween:Play()
                        releaseVisualTween:Play()
                        releaseTween.Completed:Wait()
                    end
                    JoinButtonAnimating = false
                end

                if tick() - clickCooldown < 5 then return end

                clickCooldown = tick()

                local originalText = JoinButton.Text

                JoinButton.Text = "Copied to Clipboard!"

                if setclipboard then setclipboard(Invite) end

                task.wait(4)

                if JoinButton and JoinButton.Parent then JoinButton.Text = originalText end

            end)

            local DiscordInvite = {}

            function DiscordInvite:Destroy() InviteHolder:Destroy() end

            function DiscordInvite:Visible(...) Funcs:ToggleVisible(InviteHolder, ...) end

            function DiscordInvite:Set(newTitle, newDesc, newInvite)

                if newTitle then ServerTitle.Text = newTitle end

                if newDesc then DescriptionLabel.Text = newDesc end

                if newInvite then InviteLabel.Text = newInvite end

            end

            return DiscordInvite

        end

        function Tab:AddDivider(Configs)
            Configs = Configs or {}
            local holder = Create("Frame", Container, {
                Name = "LyraDividerHolder", Size = UDim2.new(1, 0, 0, 12),
                BackgroundTransparency = 1, BorderSizePixel = 0
            })
            local line = Create("Frame", holder, {
                Name = "LyraDivider", Position = UDim2.new(0, 5, 0.5, 0),
                Size = UDim2.new(1, -10, 0, 1), BackgroundColor3 = Theme["Color Stroke"],
                BackgroundTransparency = 0.28, BorderSizePixel = 0
            })
            Make("Corner", line, UDim.new(1, 0))
            local glow = Instance.new("UIStroke")
            glow.Color = Theme["Color Theme"]; glow.Thickness = 1.5; glow.Transparency = 0.82; glow.Parent = line
            local object = {}
            function object:Destroy() holder:Destroy() end
            function object:Visible(v) holder.Visible = v ~= false end
            return object
        end

        function Tab:AddBadge(Configs)
            Configs = Configs or {}
            local title = Configs.Name or Configs.Title or Configs[1] or "STATUS"
            local tint = typeof(Configs.Color) == "Color3" and Configs.Color or Theme["Color Theme"]
            local holder = Create("Frame", Container, {
                Name = "LyraBadgeHolder", Size = UDim2.new(1, 0, 0, 30),
                BackgroundTransparency = 1, BorderSizePixel = 0
            })
            local badge = Create("TextLabel", holder, {
                Name = "LyraBadge", AutomaticSize = Enum.AutomaticSize.X,
                Size = UDim2.fromOffset(0, 21), Position = UDim2.new(0, 8, 0.5, 0),
                AnchorPoint = Vector2.new(0, 0.5), BackgroundColor3 = tint,
                BackgroundTransparency = 0.78, Text = "  " .. tostring(title) .. "  ",
                TextColor3 = Color3.fromRGB(245, 230, 255), Font = Enum.Font.GothamBold,
                TextSize = 10, BorderSizePixel = 0
            })
            Make("Corner", badge, UDim.new(1, 0))
            local stroke = Instance.new("UIStroke")
            stroke.Color = tint; stroke.Transparency = 0.35; stroke.Thickness = 1; stroke.Parent = badge
            local object = {}
            function object:Set(text, color)
                badge.Text = "  " .. tostring(text) .. "  "
                if typeof(color) == "Color3" then badge.BackgroundColor3 = color; stroke.Color = color end
            end
            function object:Destroy() holder:Destroy() end
            function object:Visible(v) holder.Visible = v ~= false end
            return object
        end

        function Tab:AddProgressBar(Configs)
            Configs = Configs or {}
            local title = Configs.Name or Configs.Title or Configs[1] or "Progress"
            local minimum = tonumber(Configs.Min) or 0
            local maximum = tonumber(Configs.Max) or 100
            local value = math.clamp(tonumber(Configs.Default) or minimum, minimum, maximum)
            local callback = Configs.Callback or function() end
            local holder, labels = ButtonFrame(Container, title, Configs.Desc or "", UDim2.new(1, -20))
            local track = Create("Frame", holder, {
                Name = "LyraProgressTrack", Size = UDim2.new(0, 118, 0, 7),
                Position = UDim2.new(1, -12, 0.5, 0), AnchorPoint = Vector2.new(1, 0.5),
                BackgroundColor3 = Color3.fromRGB(35, 20, 48), BorderSizePixel = 0
            })
            Make("Corner", track, UDim.new(1, 0))
            local fill = Create("Frame", track, {
                Name = "LyraProgressFill", Size = UDim2.fromScale((value-minimum)/math.max(1,maximum-minimum),1),
                BackgroundColor3 = Theme["Color Theme"], BorderSizePixel = 0
            })
            Make("Corner", fill, UDim.new(1, 0))
            local gradient = Instance.new("UIGradient")
            gradient.Color = ColorSequence.new(Theme["Color Theme"], Color3.fromRGB(205, 145, 255))
            gradient.Parent = fill
            local function setValue(v)
                value = math.clamp(tonumber(v) or minimum, minimum, maximum)
                TweenService:Create(fill, TweenInfo.new(0.24, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    Size = UDim2.fromScale((value-minimum)/math.max(1,maximum-minimum),1)
                }):Play()
                task.spawn(callback, value)
            end
            local object = {}
            function object:Set(v) setValue(v) end
            function object:Get() return value end
            function object:Destroy() holder:Destroy() end
            function object:Visible(v) holder.Visible = v ~= false end
            return object
        end

        function Tab:AddImage(Configs)
            Configs = Configs or {}
            local image = Configs.Image or Configs[1] or ""
            local height = math.clamp(tonumber(Configs.Height) or 110, 40, 300)
            local holder = Create("Frame", Container, {
                Name = "LyraImageHolder", Size = UDim2.new(1, 0, 0, height + 8),
                BackgroundTransparency = 1, BorderSizePixel = 0
            })
            local view = Create("ImageLabel", holder, {
                Name = "LyraCustomImage", Size = UDim2.new(1, -12, 1, -8),
                Position = UDim2.new(0, 6, 0, 4), BackgroundColor3 = Theme["Color Hub 2"],
                BackgroundTransparency = 0.15, Image = tostring(image), ScaleType = Enum.ScaleType.Crop,
                BorderSizePixel = 0
            })
            Make("Corner", view, UDim.new(0, 10))
            local stroke = Instance.new("UIStroke")
            stroke.Color = Theme["Color Stroke"]; stroke.Transparency = 0.35; stroke.Parent = view
            local object = {}
            function object:Set(newImage) view.Image = tostring(newImage or "") end
            function object:Destroy() holder:Destroy() end
            function object:Visible(v) holder.Visible = v ~= false end
            return object
        end

        function Tab:AddKeybind(Configs)
            -- [Lyra Plus] Keybind com modos: "Press" (padrão), "Toggle", "Hold" e "Always"
            Configs = Configs or {}
            local title = Configs.Name or Configs.Title or Configs[1] or "Keybind"
            local desc = Configs.Desc or Configs.Description or ""
            local mode = tostring(Configs.Mode or "Press")
            local Flag = Configs.Flag or false
            local callback = Configs.Callback or function() end
            local onChanged = Configs.ChangedCallback or Configs.OnKeyChanged
            local listening, state = false, mode == "Always"
            local MouseNames = {MB1 = Enum.UserInputType.MouseButton1, MB2 = Enum.UserInputType.MouseButton2, MB3 = Enum.UserInputType.MouseButton3}
            local function Resolve(value)
                if typeof(value) == "EnumItem" then return value end
                if type(value) == "string" then
                    if value == "None" or value == "" then return nil end
                    if MouseNames[value] then return MouseNames[value] end
                    local ok, item = pcall(function() return Enum.KeyCode[value] end)
                    if ok and item then return item end
                end
                return nil
            end
            local function KeyName(k)
                if not k then return "None" end
                for name, item in pairs(MouseNames) do if item == k then return name end end
                return k.Name
            end
            local defaultKey = Configs.Default or Configs.Key or Enum.KeyCode.RightShift
            if CheckFlag(Flag) then defaultKey = GetFlag(Flag) end
            local key = Resolve(defaultKey)

            local holder, LabelFunc = ButtonFrame(Container, title, desc, UDim2.new(1, -120))
            holder.Name = "LyraKeybindHolder"
            local keyButton = Create("TextButton", holder, {
                Size = UDim2.fromOffset(0, 22), AutomaticSize = "X", Position = UDim2.new(1, -10, 0.5, 0),
                AnchorPoint = Vector2.new(1, 0.5), BackgroundColor3 = Theme["Color Element"],
                BackgroundTransparency = 0.12, Text = KeyName(key), TextColor3 = Theme["Color Text"],
                Font = Enum.Font.GothamBold, TextSize = 9, AutoButtonColor = false, BorderSizePixel = 0
            }, {Create("UIPadding", {PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 10)})})
            Make("Corner", keyButton, UDim.new(0, 8))
            local stroke = Instance.new("UIStroke")
            stroke.Color = Theme["Color Stroke"]; stroke.Transparency = 0.25; stroke.Parent = keyButton
            local modeLabel = Create("TextLabel", holder, {
                Size = UDim2.fromOffset(40, 22), Position = UDim2.new(1, -12, 0.5, 0), AnchorPoint = Vector2.new(1, 0.5),
                BackgroundTransparency = 1, Text = mode ~= "Press" and mode:upper() or "", TextColor3 = Theme["Color Dark Text"],
                Font = Enum.Font.GothamBold, TextSize = 7, TextXAlignment = "Right"
            })
            local function PlaceModeLabel()
                modeLabel.Position = UDim2.new(1, -16 - keyButton.AbsoluteSize.X / math.max(UIScale, 0.01), 0.5, 0)
            end
            keyButton:GetPropertyChangedSignal("AbsoluteSize"):Connect(PlaceModeLabel)
            task.defer(PlaceModeLabel)

            local object = {Mode = mode, Name = title}
            local function SetState(newState)
                if state == newState then return end
                state = newState
                CreateTween({stroke, "Color", state and Theme["Color Theme"] or Theme["Color Stroke"], 0.15})
                Connection:FireConnection("KeybindStateChanged", object, state)
            end
            local function MatchInput(input)
                if not key then return false end
                if key.EnumType == Enum.KeyCode then return input.KeyCode == key end
                return input.UserInputType == key
            end
            keyButton.Activated:Connect(function()
                listening = true; keyButton.Text = "..."
                TweenService:Create(stroke, TweenInfo.new(0.12), {Transparency = 0, Color = Theme["Color Theme"]}):Play()
            end)
            local inputBegan = UserInputService.InputBegan:Connect(function(input, processed)
                if listening then
                    local newKey
                    if input.UserInputType == Enum.UserInputType.Keyboard then
                        if input.KeyCode == Enum.KeyCode.Escape or input.KeyCode == Enum.KeyCode.Backspace then newKey = false else newKey = input.KeyCode end
                    elseif input.UserInputType == Enum.UserInputType.MouseButton2 or input.UserInputType == Enum.UserInputType.MouseButton3 then
                        newKey = input.UserInputType
                    end
                    if newKey ~= nil then
                        listening = false
                        key = newKey or nil
                        keyButton.Text = KeyName(key)
                        TweenService:Create(stroke, TweenInfo.new(0.12), {Transparency = 0.25, Color = Theme["Color Stroke"]}):Play()
                        SetFlag(Flag, KeyName(key))
                        if type(onChanged) == "function" then task.spawn(onChanged, key) end
                    end
                    return
                end
                if processed or not MatchInput(input) then return end
                if mode == "Toggle" then SetState(not state); task.spawn(callback, state)
                elseif mode == "Hold" then SetState(true); task.spawn(callback, true)
                elseif mode == "Always" then task.spawn(callback, true)
                else
                    SetState(true); task.spawn(callback, key)
                    task.delay(0.15, function() SetState(false) end)
                end
            end)
            local inputEnded = UserInputService.InputEnded:Connect(function(input)
                if mode == "Hold" and state and MatchInput(input) then SetState(false); task.spawn(callback, false) end
            end)
            if mode == "Always" then task.defer(function() Connection:FireConnection("KeybindStateChanged", object, true) end) end

            function object:Set(newKey, newDesc)
                if type(newKey) == "string" and type(newDesc) == "string" then LabelFunc:SetTitle(newKey); LabelFunc:SetDesc(newDesc); return end
                if type(newKey) == "function" then callback = newKey; return end
                key = Resolve(newKey)
                keyButton.Text = KeyName(key)
                SetFlag(Flag, KeyName(key))
            end
            function object:Get() return key end
            function object:SetValue(v) object:Set(v) end
            function object:GetKeyName() return KeyName(key) end
            function object:GetState() return state end
            function object:SetMode(newMode)
                mode = tostring(newMode or "Press"); object.Mode = mode
                modeLabel.Text = mode ~= "Press" and mode:upper() or ""
                SetState(mode == "Always")
            end
            function object:SetTitle(t) LabelFunc:SetTitle(GetStr(t)) end
            function object:SetDesc(t) LabelFunc:SetDesc(GetStr(t)) end
            function object:Destroy()
                inputBegan:Disconnect(); inputEnded:Disconnect()
                if state then Connection:FireConnection("KeybindStateChanged", object, false) end
                holder:Destroy()
            end
            function object:Visible(v) holder.Visible = v ~= false end
            if Flag then SetFlag(Flag, KeyName(key)) end
            return object
        end

        function Tab:AddColorPicker(Configs)
            Configs = Configs or {}
            local title = Configs.Name or Configs.Title or Configs[1] or "Color"
            local current = typeof(Configs.Default) == "Color3" and Configs.Default or Color3.fromRGB(160, 55, 245)
            local Flag = Configs.Flag or false -- [Lyra Plus] cor salva em config
            if CheckFlag(Flag) and typeof(GetFlag(Flag)) == "Color3" then current = GetFlag(Flag) end
            local callback = Configs.Callback or function() end
            local holder = Create("Frame", Container, {
                Name = "LyraColorPickerHolder", Size = UDim2.new(1, 0, 0, 38),
                BackgroundTransparency = 1, BorderSizePixel = 0
            })
            local label = Create("TextLabel", holder, {
                Size = UDim2.new(1, -142, 1, 0), Position = UDim2.new(0, 10, 0, 0),
                BackgroundTransparency = 1, Text = tostring(title), TextColor3 = Theme["Color Text"],
                Font = Enum.Font.Gotham, TextSize = 10, TextXAlignment = Enum.TextXAlignment.Left
            })
            local preview = Create("Frame", holder, {
                Size = UDim2.fromOffset(28, 22), Position = UDim2.new(1, -112, 0.5, 0),
                AnchorPoint = Vector2.new(0, 0.5), BackgroundColor3 = current, BorderSizePixel = 0
            })
            Make("Corner", preview, UDim.new(0, 6))
            local previewStroke = Instance.new("UIStroke")
            previewStroke.Color = Color3.fromRGB(255,255,255); previewStroke.Transparency = 0.55; previewStroke.Parent = preview
            local input = Create("TextBox", holder, {
                Size = UDim2.fromOffset(72, 24), Position = UDim2.new(1, -8, 0.5, 0),
                AnchorPoint = Vector2.new(1, 0.5), BackgroundColor3 = Theme["Color Element"],
                BackgroundTransparency = 0.1, Text = string.format("#%02X%02X%02X",
                    math.floor(current.R*255), math.floor(current.G*255), math.floor(current.B*255)),
                TextColor3 = Theme["Color Text"], PlaceholderText = "#RRGGBB",
                Font = Enum.Font.GothamBold, TextSize = 9, ClearTextOnFocus = false, BorderSizePixel = 0
            })
            Make("Corner", input, UDim.new(0, 6))
            local function parseColor()
                local hex = input.Text:gsub("#","")
                if #hex == 6 and hex:match("^%x%x%x%x%x%x$") then
                    local nr = tonumber(hex:sub(1,2),16)
                    local ng = tonumber(hex:sub(3,4),16)
                    local nb = tonumber(hex:sub(5,6),16)
                    current = Color3.fromRGB(nr,ng,nb)
                    preview.BackgroundColor3 = current
                    SetFlag(Flag, current)
                    task.spawn(callback, current)
                    input.Text = string.format("#%02X%02X%02X",nr,ng,nb)
                else
                    input.Text = string.format("#%02X%02X%02X",
                        math.floor(current.R*255),math.floor(current.G*255),math.floor(current.B*255))
                end
            end
            input.FocusLost:Connect(parseColor)
            local object = {}
            function object:Set(color)
                if typeof(color) ~= "Color3" then return end
                current = color; preview.BackgroundColor3 = color
                input.Text = string.format("#%02X%02X%02X",math.floor(color.R*255),math.floor(color.G*255),math.floor(color.B*255))
                SetFlag(Flag, color)
                task.spawn(callback,color)
            end
            function object:SetValue(color) object:Set(color) end
            if Flag then SetFlag(Flag, current) end
            function object:Get() return current end
            function object:Destroy() holder:Destroy() end
            function object:Visible(v) holder.Visible = v ~= false end
            return object
        end

        function Tab:AddStatus(Configs)
            Configs = Configs or {}
            local name = Configs.Name or Configs.Title or Configs[1] or "Status"
            local statusText = Configs.Status or Configs.Text or "Pronto"
            local tint = typeof(Configs.Color) == "Color3" and Configs.Color or Color3.fromRGB(70, 205, 135)
            local holder = Create("Frame", Container, {Name = "LyraStatus", Size = UDim2.new(1, 0, 0, 34), BackgroundTransparency = 1, BorderSizePixel = 0})
            local title = Create("TextLabel", holder, {Size = UDim2.new(0.58, 0, 1, 0), Position = UDim2.fromOffset(8, 0), BackgroundTransparency = 1, Text = tostring(name), TextColor3 = Theme["Color Text"], Font = Enum.Font.Gotham, TextSize = 10, TextXAlignment = Enum.TextXAlignment.Left})
            local pill = Create("TextLabel", holder, {Size = UDim2.new(0, 110, 0, 22), Position = UDim2.new(1, -8, 0.5, 0), AnchorPoint = Vector2.new(1, 0.5), BackgroundColor3 = tint, BackgroundTransparency = 0.78, Text = "  " .. tostring(statusText) .. "  ", TextColor3 = Theme["Color Text"], Font = Enum.Font.GothamBold, TextSize = 9, BorderSizePixel = 0})
            Make("Corner", pill, UDim.new(1, 0))
            local stroke = Instance.new("UIStroke"); stroke.Color = tint; stroke.Transparency = 0.35; stroke.Parent = pill
            local object = {}
            function object:Set(text, color)
                pill.Text = "  " .. tostring(text) .. "  "
                if typeof(color) == "Color3" then tint = color; pill.BackgroundColor3 = color; stroke.Color = color end
            end
            function object:Destroy() holder:Destroy() end
            function object:Visible(v) holder.Visible = v ~= false end
            return object
        end

        function Tab:AddChecklist(Configs)
            Configs = Configs or {}
            local title = Configs.Name or Configs.Title or Configs[1] or "Checklist"
            local items = Configs.Items or Configs[2] or {}
            local callback = Configs.Callback or function() end
            local holder = Create("Frame", Container, {Name = "LyraChecklist", Size = UDim2.new(1, -8, 0, 32 + #items * 27), BackgroundColor3 = Theme["Color Hub 2"], BackgroundTransparency = 0.18, BorderSizePixel = 0})
            Make("Corner", holder, UDim.new(0, 9))
            local stroke = Instance.new("UIStroke"); stroke.Color = Theme["Color Stroke"]; stroke.Transparency = 0.48; stroke.Parent = holder
            Create("TextLabel", holder, {Size = UDim2.new(1, -16, 0, 27), Position = UDim2.fromOffset(9, 0), BackgroundTransparency = 1, Text = tostring(title), TextColor3 = Theme["Color Text"], Font = Enum.Font.GothamBold, TextSize = 10, TextXAlignment = Enum.TextXAlignment.Left})
            local checks = {}
            for index, item in ipairs(items) do
                local row = Create("TextButton", holder, {Size = UDim2.new(1, -16, 0, 23), Position = UDim2.fromOffset(8, 27 + (index-1)*27), BackgroundColor3 = Theme["Color Element"], BackgroundTransparency = 0.35, Text = "", AutoButtonColor = false, BorderSizePixel = 0})
                Make("Corner", row, UDim.new(0, 6))
                local checked = false
                local mark = Create("TextLabel", row, {Size = UDim2.fromOffset(20, 23), Position = UDim2.fromOffset(5, 0), BackgroundTransparency = 1, Text = "○", TextColor3 = Theme["Color Dark Text"], Font = Enum.Font.GothamBold, TextSize = 13})
                Create("TextLabel", row, {Size = UDim2.new(1, -34, 1, 0), Position = UDim2.fromOffset(30, 0), BackgroundTransparency = 1, Text = tostring(item), TextColor3 = Theme["Color Text"], Font = Enum.Font.Gotham, TextSize = 9, TextXAlignment = Enum.TextXAlignment.Left})
                row.Activated:Connect(function()
                    checked = not checked; mark.Text = checked and "✓" or "○"
                    mark.TextColor3 = checked and Theme["Color Theme"] or Theme["Color Dark Text"]
                    task.spawn(callback, index, checked, item)
                end)
                checks[index] = function() return checked end
            end
            local object = {}
            function object:GetValues()
                local values = {}; for i, getter in ipairs(checks) do values[i] = getter() end; return values
            end
            function object:Destroy() holder:Destroy() end
            function object:Visible(v) holder.Visible = v ~= false end
            return object
        end

        function Tab:AddGraph(Configs)
            Configs = Configs or {}
            local title = Configs.Name or Configs.Title or Configs[1] or "Graph"
            local values = Configs.Values or Configs[2] or {25, 45, 35, 70, 55, 90}
            local maxValue = math.max(1, tonumber(Configs.Max) or (#values > 0 and math.max(table.unpack(values)) or 1))
            local holder = Create("Frame", Container, {Name = "LyraGraph", Size = UDim2.new(1, -8, 0, 116), BackgroundColor3 = Theme["Color Hub 2"], BackgroundTransparency = 0.18, BorderSizePixel = 0})
            Make("Corner", holder, UDim.new(0, 9))
            local stroke = Instance.new("UIStroke"); stroke.Color = Theme["Color Stroke"]; stroke.Transparency = 0.48; stroke.Parent = holder
            Create("TextLabel", holder, {Size = UDim2.new(1, -16, 0, 25), Position = UDim2.fromOffset(9, 0), BackgroundTransparency = 1, Text = tostring(title), TextColor3 = Theme["Color Text"], Font = Enum.Font.GothamBold, TextSize = 10, TextXAlignment = Enum.TextXAlignment.Left})
            local plot = Create("Frame", holder, {Size = UDim2.new(1, -18, 0, 72), Position = UDim2.fromOffset(9, 34), BackgroundTransparency = 1})
            local layout = Instance.new("UIListLayout"); layout.FillDirection = Enum.FillDirection.Horizontal; layout.HorizontalAlignment = Enum.HorizontalAlignment.Center; layout.VerticalAlignment = Enum.VerticalAlignment.Bottom; layout.Padding = UDim.new(0, 5); layout.Parent = plot
            local bars = {}
            for i, value in ipairs(values) do
                local bar = Create("Frame", plot, {Size = UDim2.new(1/math.max(#values,1), -6, math.clamp((tonumber(value) or 0)/maxValue, 0.04, 1), 0), BackgroundColor3 = Theme["Color Theme"], BorderSizePixel = 0})
                Make("Corner", bar, UDim.new(0, 4))
                local grad = Instance.new("UIGradient"); grad.Color = ColorSequence.new(Theme["Color Theme"], Color3.fromRGB(220, 180, 255)); grad.Rotation = 90; grad.Parent = bar
                bars[i] = bar
            end
            local object = {}
            function object:Set(newValues)
                for _, bar in ipairs(bars) do bar:Destroy() end
                bars = {}
                for i, value in ipairs(newValues or {}) do
                    local bar = Create("Frame", plot, {Size = UDim2.new(1/math.max(#newValues,1), -6, math.clamp((tonumber(value) or 0)/maxValue, 0.04, 1), 0), BackgroundColor3 = Theme["Color Theme"], BorderSizePixel = 0})
                    Make("Corner", bar, UDim.new(0, 4)); bars[i] = bar
                end
            end
            function object:Destroy() holder:Destroy() end
            function object:Visible(v) holder.Visible = v ~= false end
            return object
        end

        function Tab:AddImageButton(Configs)
            Configs = Configs or {}
            local title = Configs.Name or Configs.Title or "Image Button"
            local imageId = Configs.Image or Configs[1] or ""
            local callback = Configs.Callback or function() end
            local button = Create("ImageButton", Container, {Name = "LyraImageButton", Size = UDim2.new(1, -8, 0, tonumber(Configs.Height) or 68), BackgroundColor3 = Theme["Color Element"], BackgroundTransparency = 0.12, Image = tostring(imageId), ScaleType = Enum.ScaleType.Crop, AutoButtonColor = false, BorderSizePixel = 0})
            Make("Corner", button, UDim.new(0, 10))
            local stroke = Instance.new("UIStroke"); stroke.Color = Theme["Color Theme"]; stroke.Transparency = 0.4; stroke.Parent = button
            local overlay = Create("Frame", button, {Size = UDim2.new(1, 0, 0, 25), Position = UDim2.new(0, 0, 1, 0), AnchorPoint = Vector2.new(0,1), BackgroundColor3 = Color3.fromRGB(8,4,14), BackgroundTransparency = 0.25, BorderSizePixel = 0})
            Make("Corner", overlay, UDim.new(0, 8))
            Create("TextLabel", overlay, {Size = UDim2.new(1,-14,1,0), Position = UDim2.fromOffset(7,0), BackgroundTransparency = 1, Text = tostring(title), TextColor3 = Color3.fromRGB(255,255,255), Font = Enum.Font.GothamBold, TextSize = 10, TextXAlignment = Enum.TextXAlignment.Left})
            local scale = Instance.new("UIScale"); scale.Parent = button
            button.Activated:Connect(function()
                TweenService:Create(scale, TweenInfo.new(0.12, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Scale = 0.97}):Play()
                task.delay(0.12, function() if scale.Parent then TweenService:Create(scale, TweenInfo.new(0.2, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Scale = 1}):Play() end end)
                task.spawn(callback)
            end)
            local object = {}
            function object:Destroy() button:Destroy() end
            function object:Visible(v) button.Visible = v ~= false end
            return object
        end

        function Tab:AddNotificationCenter(Configs)
            Configs = Configs or {}
            local title = Configs.Name or Configs.Title or Configs[1] or "Central de notificações"
            local entries = Configs.Items or {}
            local holder = Create("Frame", Container, {Name = "LyraNotificationCenter", Size = UDim2.new(1, -8, 0, 38 + #entries*24), BackgroundColor3 = Theme["Color Hub 2"], BackgroundTransparency = 0.16, BorderSizePixel = 0})
            Make("Corner", holder, UDim.new(0, 9))
            local stroke = Instance.new("UIStroke"); stroke.Color = Theme["Color Stroke"]; stroke.Transparency = 0.45; stroke.Parent = holder
            Create("TextLabel", holder, {Size = UDim2.new(1,-16,0,28), Position = UDim2.fromOffset(9,0), BackgroundTransparency = 1, Text = tostring(title), TextColor3 = Theme["Color Text"], Font = Enum.Font.GothamBold, TextSize = 10, TextXAlignment = Enum.TextXAlignment.Left})
            local list = Create("Frame", holder, {Size = UDim2.new(1,-16,1,-34), Position = UDim2.fromOffset(8,30), BackgroundTransparency = 1})
            local layout = Instance.new("UIListLayout"); layout.Padding = UDim.new(0,4); layout.Parent = list
            local object = {}
            function object:Push(message)
                local row = Create("TextLabel", list, {Size = UDim2.new(1,0,0,20), BackgroundColor3 = Theme["Color Element"], BackgroundTransparency = 0.25, Text = "  "..tostring(message), TextColor3 = Theme["Color Text"], Font = Enum.Font.Gotham, TextSize = 9, TextXAlignment = Enum.TextXAlignment.Left})
                Make("Corner", row, UDim.new(0,5))
                holder.Size = UDim2.new(1,-8,0,holder.Size.Y.Offset+24)
            end
            for _, entry in ipairs(entries) do object:Push(entry) end
            function object:Destroy() holder:Destroy() end
            function object:Visible(v) holder.Visible = v ~= false end
            return object
        end

        function Tab:AddProfile(Configs)
            Configs = Configs or {}
            local displayName = Configs.DisplayName or Configs.Name or "Lyra User"
            local username = Configs.Username or Configs.Subtitle or "@user"
            local image = Configs.Image or Configs.Avatar or ""
            local holder = Create("Frame", Container, {Name = "LyraProfileCard", Size = UDim2.new(1,-8,0,66), BackgroundColor3 = Theme["Color Hub 2"], BackgroundTransparency = 0.14, BorderSizePixel = 0})
            Make("Corner", holder, UDim.new(0,10))
            local stroke = Instance.new("UIStroke"); stroke.Color = Theme["Color Stroke"]; stroke.Transparency = 0.42; stroke.Parent = holder
            local avatar = Create("ImageLabel", holder, {Size = UDim2.fromOffset(46,46), Position = UDim2.fromOffset(10,10), BackgroundColor3 = Theme["Color Element"], Image = tostring(image), BorderSizePixel = 0})
            Make("Corner", avatar, UDim.new(1,0))
            local avatarStroke = Instance.new("UIStroke"); avatarStroke.Color = Theme["Color Theme"]; avatarStroke.Thickness = 1.5; avatarStroke.Transparency = 0.2; avatarStroke.Parent = avatar
            local nameLabel = Create("TextLabel", holder, {Size = UDim2.new(1,-76,0,23), Position = UDim2.fromOffset(66,10), BackgroundTransparency = 1, Text = tostring(displayName), TextColor3 = Theme["Color Text"], Font = Enum.Font.GothamBold, TextSize = 11, TextXAlignment = Enum.TextXAlignment.Left})
            local userLabel = Create("TextLabel", holder, {Size = UDim2.new(1,-76,0,19), Position = UDim2.fromOffset(66,33), BackgroundTransparency = 1, Text = tostring(username), TextColor3 = Theme["Color Dark Text"], Font = Enum.Font.Gotham, TextSize = 9, TextXAlignment = Enum.TextXAlignment.Left})
            local object = {}
            function object:Set(name, sub, avatarImage)
                if name then nameLabel.Text = tostring(name) end
                if sub then userLabel.Text = tostring(sub) end
                if avatarImage then avatar.Image = tostring(avatarImage) end
            end
            function object:Destroy() holder:Destroy() end
            function object:Visible(v) holder.Visible = v ~= false end
            return object
        end

        function Tab:AddConsole(Configs)
            Configs = Configs or {}
            local title = Configs.Name or Configs.Title or "Console"
            local maxLines = math.clamp(tonumber(Configs.MaxLines) or 7, 2, 20)
            local holder = Create("Frame", Container, {Name = "LyraConsole", Size = UDim2.new(1,-8,0,132), BackgroundColor3 = Color3.fromRGB(8,7,13), BackgroundTransparency = 0.04, BorderSizePixel = 0})
            Make("Corner", holder, UDim.new(0,9))
            local stroke = Instance.new("UIStroke"); stroke.Color = Theme["Color Stroke"]; stroke.Transparency = 0.35; stroke.Parent = holder
            Create("TextLabel", holder, {Size = UDim2.new(1,-16,0,24), Position = UDim2.fromOffset(8,0), BackgroundTransparency = 1, Text = tostring(title), TextColor3 = Theme["Color Theme"], Font = Enum.Font.GothamBold, TextSize = 10, TextXAlignment = Enum.TextXAlignment.Left})
            local output = Create("TextLabel", holder, {Size = UDim2.new(1,-16,1,-31), Position = UDim2.fromOffset(8,25), BackgroundTransparency = 1, Text = "", TextColor3 = Color3.fromRGB(210,205,225), Font = Enum.Font.Code, TextSize = 9, TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top, TextWrapped = true})
            local lines = {}
            local object = {}
            function object:Print(message, kind)
                local prefix = kind and ("["..tostring(kind).."] ") or "> "
                table.insert(lines, prefix..tostring(message))
                while #lines > maxLines do table.remove(lines,1) end
                output.Text = table.concat(lines,"\n")
            end
            function object:Clear() lines = {}; output.Text = "" end
            function object:Destroy() holder:Destroy() end
            function object:Visible(v) holder.Visible = v ~= false end
            return object
        end

        function Tab:AddColorTheme(Configs)
            Configs = Configs or {}
            local title = Configs.Name or Configs.Title or "Color Theme"
            local names = {}
            for name in pairs(redzlib.Themes) do table.insert(names,name) end
            table.sort(names)
            return Tab:AddDropdown({
                Name = title,
                Options = names,
                Default = Configs.Default or redzlib.Save.Theme or "DarkPurple",
                Callback = function(value)
                    if redzlib.Themes[value] then redzlib:SetTheme(value) end
                    if Configs.Callback then task.spawn(Configs.Callback,value) end
                end
            })
        end

        function Tab:AddKeySystem(Configs)
            Configs = Configs or {}
            local title = Configs.Name or Configs.Title or "Access Key"
            local callback = Configs.Callback or function() end
            local holder = Create("Frame", Container, {Name = "LyraKeySystem", Size = UDim2.new(1,-8,0,42), BackgroundTransparency = 1, BorderSizePixel = 0})
            local input = Create("TextBox", holder, {Size = UDim2.new(1,-94,0,28), Position = UDim2.new(0,0,0.5,0), AnchorPoint = Vector2.new(0,0.5), BackgroundColor3 = Theme["Color Element"], BackgroundTransparency = 0.12, Text = "", PlaceholderText = Configs.Placeholder or "Digite a chave", ClearTextOnFocus = false, TextColor3 = Theme["Color Text"], PlaceholderColor3 = Theme["Color Dark Text"], Font = Enum.Font.Gotham, TextSize = 9, BorderSizePixel = 0})
            Make("Corner", input, UDim.new(0,7))
            local submit = Create("TextButton", holder, {Size = UDim2.fromOffset(86,28), Position = UDim2.new(1,0,0.5,0), AnchorPoint = Vector2.new(1,0.5), BackgroundColor3 = Theme["Color Theme"], Text = "Confirmar", TextColor3 = Color3.fromRGB(255,255,255), Font = Enum.Font.GothamBold, TextSize = 9, AutoButtonColor = false, BorderSizePixel = 0})
            Make("Corner", submit, UDim.new(0,7))
            local status = Create("TextLabel", holder, {Size = UDim2.new(1,0,0,12), Position = UDim2.new(0,0,1,-1), BackgroundTransparency = 1, Text = tostring(title), TextColor3 = Theme["Color Dark Text"], Font = Enum.Font.Gotham, TextSize = 8, TextXAlignment = Enum.TextXAlignment.Left})
            submit.Activated:Connect(function()
                local value = input.Text
                status.Text = "Verificando..."
                task.spawn(function()
                    local ok, result = pcall(callback,value)
                    if not holder.Parent then return end
                    status.Text = (ok and result ~= false) and "Enviado" or "Não foi possível validar"
                    status.TextColor3 = (ok and result ~= false) and Color3.fromRGB(90,220,145) or Color3.fromRGB(255,115,130)
                end)
            end)
            local object = {}
            function object:Get() return input.Text end
            function object:Destroy() holder:Destroy() end
            function object:Visible(v) holder.Visible = v ~= false end
            return object
        end

        function Tab:AddTabGroup(Configs)
            Configs = Configs or {}
            local names = Configs.Tabs or Configs.Options or {"Geral","Avançado"}
            local callback = Configs.Callback or function() end
            local holder = Create("Frame", Container, {Name = "LyraTabGroup", Size = UDim2.new(1,-8,0,36), BackgroundTransparency = 1, BorderSizePixel = 0})
            local layout = Instance.new("UIListLayout"); layout.FillDirection = Enum.FillDirection.Horizontal; layout.Padding = UDim.new(0,5); layout.Parent = holder
            local buttons = {}
            local selected = nil
            local function selectTab(name)
                selected = name
                for key,button in pairs(buttons) do
                    local active = key == name
                    TweenService:Create(button,TweenInfo.new(0.18,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{
                        BackgroundColor3 = active and Theme["Color Theme"] or Theme["Color Element"],
                        BackgroundTransparency = active and 0.08 or 0.35
                    }):Play()
                end
                task.spawn(callback,name)
            end
            for _,name in ipairs(names) do
                local button = Create("TextButton", holder, {Size = UDim2.new(1/math.max(#names,1),-5,0,28), BackgroundColor3 = Theme["Color Element"], BackgroundTransparency = 0.35, Text = tostring(name), TextColor3 = Theme["Color Text"], Font = Enum.Font.GothamBold, TextSize = 9, AutoButtonColor = false, BorderSizePixel = 0})
                Make("Corner",button,UDim.new(0,7))
                buttons[name] = button
                button.Activated:Connect(function() selectTab(name) end)
            end
            if names[1] then selectTab(names[1]) end
            local object = {}
            function object:GetSelected() return selected end
            function object:Destroy() holder:Destroy() end
            function object:Visible(v) holder.Visible = v ~= false end
            return object
        end

        function Tab:AddInput(Configs)
            return Tab:AddTextBox(Configs)
        end

        function Tab:AddMultiDropdown(Configs)
            Configs = Configs or {}
            Configs.MultiSelect = true
            return Tab:AddDropdown(Configs)
        end

        function Tab:AddSearch(Configs)
            Configs = Configs or {}
            local placeholder = Configs.Placeholder or "Pesquisar nesta aba..."
            local holder = Create("Frame", Container, {
                Name = "LyraSearchHolder", Size = UDim2.new(1, 0, 0, 34),
                BackgroundTransparency = 1, BorderSizePixel = 0
            })
            local input = Create("TextBox", holder, {
                Name = "LyraSearchInput", Size = UDim2.new(1, -12, 0, 27),
                Position = UDim2.new(0, 6, 0.5, 0), AnchorPoint = Vector2.new(0, 0.5),
                BackgroundColor3 = Theme["Color Element"], BackgroundTransparency = 0.12,
                Text = "", PlaceholderText = placeholder, ClearTextOnFocus = false,
                TextColor3 = Theme["Color Text"], PlaceholderColor3 = Theme["Color Dark Text"],
                Font = Enum.Font.Gotham, TextSize = 10, BorderSizePixel = 0
            })
            Make("Corner", input, UDim.new(0, 8))
            local stroke = Instance.new("UIStroke")
            stroke.Color = Theme["Color Stroke"]; stroke.Transparency = 0.35; stroke.Parent = input
            local function filter()
                local query = string.lower(input.Text or "")
                for _, child in ipairs(Container:GetChildren()) do
                    if child.Name == "Option" and child ~= holder then
                        local textObject = child:FindFirstChildWhichIsA("TextLabel", true)
                        local text = textObject and string.lower(textObject.Text) or ""
                        child.Visible = query == "" or string.find(text, query, 1, true) ~= nil
                    end
                end
            end
            input:GetPropertyChangedSignal("Text"):Connect(filter)
            local object = {}
            function object:Clear() input.Text = "" end
            function object:Destroy() holder:Destroy() end
            function object:Visible(v) holder.Visible = v ~= false end
            return object
        end

        function Tab:AddCodeBlock(Configs)
            Configs = Configs or {}
            local content = Configs.Code or Configs.Text or Configs[1] or ""
            local height = math.clamp(tonumber(Configs.Height) or 90, 45, 260)
            local holder = Create("Frame", Container, {
                Name = "LyraCodeBlock", Size = UDim2.new(1, -8, 0, height),
                BackgroundColor3 = Color3.fromRGB(17, 10, 27), BackgroundTransparency = 0.08,
                BorderSizePixel = 0
            })
            Make("Corner", holder, UDim.new(0, 9))
            local stroke = Instance.new("UIStroke")
            stroke.Color = Theme["Color Stroke"]; stroke.Transparency = 0.4; stroke.Parent = holder
            local text = Create("TextBox", holder, {
                Size = UDim2.new(1, -16, 1, -14), Position = UDim2.fromOffset(8, 7),
                BackgroundTransparency = 1, Text = tostring(content), TextColor3 = Color3.fromRGB(224, 205, 245),
                Font = Enum.Font.Code, TextSize = 10, TextXAlignment = Enum.TextXAlignment.Left,
                TextYAlignment = Enum.TextYAlignment.Top, TextWrapped = true, ClearTextOnFocus = false,
                MultiLine = true, TextEditable = false
            })
            local object = {}
            function object:Set(v) text.Text = tostring(v or "") end
            function object:Destroy() holder:Destroy() end
            function object:Visible(v) holder.Visible = v ~= false end
            return object
        end

        function Tab:AddCircularProgress(Configs)
            Configs = Configs or {}
            local value = math.clamp(tonumber(Configs.Value or Configs.Default) or 0, 0, 100)
            local holder = Create("Frame", Container, {Name="LyraCircularProgress", Size=UDim2.new(1,-8,0,104), BackgroundColor3=Theme["Color Hub 2"], BackgroundTransparency=0.16, BorderSizePixel=0})
            Make("Corner", holder, UDim.new(0,11))
            local stroke = Instance.new("UIStroke"); stroke.Color=Theme["Color Stroke"]; stroke.Transparency=0.42; stroke.Parent=holder
            Create("TextLabel", holder, {Size=UDim2.new(1,-16,0,22), Position=UDim2.fromOffset(9,3), BackgroundTransparency=1, Text=tostring(Configs.Name or "Progresso"), TextColor3=Theme["Color Text"], Font=Enum.Font.GothamBold, TextSize=10, TextXAlignment=Enum.TextXAlignment.Left})
            local ring = Create("Frame", holder, {Size=UDim2.fromOffset(62,62), Position=UDim2.new(0.5,-31,0,31), BackgroundColor3=Theme["Color Element"], BorderSizePixel=0})
            Make("Corner", ring, UDim.new(1,0))
            local ringStroke=Instance.new("UIStroke"); ringStroke.Thickness=5; ringStroke.Color=Theme["Color Theme"]; ringStroke.Parent=ring
            local label=Create("TextLabel", ring, {Size=UDim2.fromScale(1,1), BackgroundTransparency=1, Text=tostring(math.floor(value)).."%", TextColor3=Theme["Color Text"], Font=Enum.Font.GothamBold, TextSize=13})
            local obj={}
            function obj:Set(v)
                value=math.clamp(tonumber(v) or 0,0,100); label.Text=tostring(math.floor(value)).."%"
                ringStroke.Transparency=1-(value/100)
            end
            function obj:Get() return value end
            function obj:Destroy() holder:Destroy() end
            function obj:Visible(v) holder.Visible=v~=false end
            return obj
        end

        function Tab:AddColorGradient(Configs)
            Configs=Configs or {}
            local holder=Create("Frame",Container,{Name="LyraGradient",Size=UDim2.new(1,-8,0,52),BackgroundColor3=Theme["Color Hub 2"],BackgroundTransparency=0.15,BorderSizePixel=0})
            Make("Corner",holder,UDim.new(0,9))
            Create("TextLabel",holder,{Size=UDim2.new(1,-16,0,20),Position=UDim2.fromOffset(8,2),BackgroundTransparency=1,Text=tostring(Configs.Name or "Gradiente"),TextColor3=Theme["Color Text"],Font=Enum.Font.GothamBold,TextSize=10,TextXAlignment=Enum.TextXAlignment.Left})
            local bar=Create("Frame",holder,{Size=UDim2.new(1,-16,0,18),Position=UDim2.fromOffset(8,27),BackgroundColor3=Theme["Color Theme"],BorderSizePixel=0})
            Make("Corner",bar,UDim.new(1,0))
            local grad=Instance.new("UIGradient"); grad.Color=ColorSequence.new(Configs.Color1 or Theme["Color Theme"],Configs.Color2 or Color3.fromRGB(235,190,255)); grad.Parent=bar
            if Configs.Animated~=false then
                task.spawn(function()
                    while bar.Parent do
                        local tw=TweenService:Create(grad,TweenInfo.new(tonumber(Configs.Speed) or 2,Enum.EasingStyle.Linear),{Rotation=360})
                        grad.Rotation=0; tw:Play(); tw.Completed:Wait()
                    end
                end)
            end
            local obj={}
            function obj:SetColors(a,b) if typeof(a)=="Color3" and typeof(b)=="Color3" then grad.Color=ColorSequence.new(a,b) end end
            function obj:Destroy() holder:Destroy() end
            function obj:Visible(v) holder.Visible=v~=false end
            return obj
        end

        function Tab:AddAccordion(Configs)
            Configs=Configs or {}
            local title=tostring(Configs.Name or Configs.Title or "Detalhes")
            local bodyText=tostring(Configs.Content or Configs.Text or "")
            local holder=Create("Frame",Container,{Name="LyraAccordion",Size=UDim2.new(1,-8,0,34),BackgroundColor3=Theme["Color Hub 2"],BackgroundTransparency=0.12,BorderSizePixel=0,ClipsDescendants=true})
            Make("Corner",holder,UDim.new(0,9))
            local toggle=Create("TextButton",holder,{Size=UDim2.new(1,0,0,34),BackgroundTransparency=1,Text="  ▸  "..title,TextColor3=Theme["Color Text"],Font=Enum.Font.GothamBold,TextSize=10,TextXAlignment=Enum.TextXAlignment.Left,AutoButtonColor=false})
            local body=Create("TextLabel",holder,{Size=UDim2.new(1,-18,0,Configs.Height or 58),Position=UDim2.fromOffset(9,38),BackgroundTransparency=1,Text=bodyText,TextColor3=Theme["Color Dark Text"],Font=Enum.Font.Gotham,TextSize=9,TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Left,TextYAlignment=Enum.TextYAlignment.Top})
            local opened=false
            local function setOpen(v)
                opened=v; toggle.Text=(opened and "  ▾  " or "  ▸  ")..title
                TweenService:Create(holder,TweenInfo.new(0.22,Enum.EasingStyle.Quint,Enum.EasingDirection.Out),{Size=UDim2.new(1,-8,0,opened and ((Configs.Height or 58)+44) or 34)}):Play()
            end
            toggle.Activated:Connect(function() setOpen(not opened) end)
            local obj={}
            function obj:SetText(v) body.Text=tostring(v or "") end
            function obj:Open(v) setOpen(v~=false) end
            function obj:Destroy() holder:Destroy() end
            function obj:Visible(v) holder.Visible=v~=false end
            return obj
        end

        function Tab:AddCarousel(Configs)
            Configs=Configs or {}
            local items=Configs.Items or {"Primeiro item","Segundo item","Terceiro item"}
            local index=1
            local holder=Create("Frame",Container,{Name="LyraCarousel",Size=UDim2.new(1,-8,0,88),BackgroundColor3=Theme["Color Hub 2"],BackgroundTransparency=0.12,BorderSizePixel=0})
            Make("Corner",holder,UDim.new(0,10))
            local title=Create("TextLabel",holder,{Size=UDim2.new(1,-70,0,22),Position=UDim2.fromOffset(10,5),BackgroundTransparency=1,Text=tostring(Configs.Name or "Destaques"),TextColor3=Theme["Color Text"],Font=Enum.Font.GothamBold,TextSize=10,TextXAlignment=Enum.TextXAlignment.Left})
            local content=Create("TextLabel",holder,{Size=UDim2.new(1,-70,0,34),Position=UDim2.fromOffset(10,31),BackgroundTransparency=1,Text=tostring(items[1] or ""),TextColor3=Theme["Color Dark Text"],Font=Enum.Font.Gotham,TextSize=10,TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Left})
            local count=Create("TextLabel",holder,{Size=UDim2.fromOffset(48,18),Position=UDim2.new(1,-58,1,-23),BackgroundTransparency=1,Text="1/"..#items,TextColor3=Theme["Color Dark Text"],Font=Enum.Font.Gotham,TextSize=9})
            local function change(delta)
                if #items==0 then return end
                index=((index-1+delta)%#items)+1
                content.Text=tostring(items[index]); count.Text=index.."/"..#items
                if Configs.Callback then task.spawn(Configs.Callback,index,items[index]) end
            end
            local prev=Create("TextButton",holder,{Size=UDim2.fromOffset(24,28),Position=UDim2.new(1,-58,0,25),BackgroundColor3=Theme["Color Element"],Text="‹",TextColor3=Theme["Color Text"],Font=Enum.Font.GothamBold,TextSize=18,BorderSizePixel=0})
            local nextb=Create("TextButton",holder,{Size=UDim2.fromOffset(24,28),Position=UDim2.new(1,-30,0,25),BackgroundColor3=Theme["Color Element"],Text="›",TextColor3=Theme["Color Text"],Font=Enum.Font.GothamBold,TextSize=18,BorderSizePixel=0})
            Make("Corner",prev,UDim.new(0,7)); Make("Corner",nextb,UDim.new(0,7))
            prev.Activated:Connect(function() change(-1) end); nextb.Activated:Connect(function() change(1) end)
            local obj={}
            function obj:SetItems(v) items=v or {}; index=1; content.Text=tostring(items[1] or ""); count.Text=(#items>0 and "1/"..#items or "0/0") end
            function obj:GetIndex() return index end
            function obj:Destroy() holder:Destroy() end
            function obj:Visible(v) holder.Visible=v~=false end
            return obj
        end

        function Tab:AddDataTable(Configs)
            Configs=Configs or {}
            local columns=Configs.Columns or {"Nome","Valor"}
            local rows=Configs.Rows or {}
            local height=math.clamp(30+(#rows+1)*25,75,260)
            local holder=Create("Frame",Container,{Name="LyraDataTable",Size=UDim2.new(1,-8,0,height),BackgroundColor3=Theme["Color Hub 2"],BackgroundTransparency=0.12,BorderSizePixel=0,ClipsDescendants=true})
            Make("Corner",holder,UDim.new(0,9))
            local layout=Instance.new("UIListLayout"); layout.Padding=UDim.new(0,3); layout.Parent=holder
            local function render()
                for _,child in ipairs(holder:GetChildren()) do if child:IsA("Frame") then child:Destroy() end end
                local all={columns}; for _,r in ipairs(rows) do table.insert(all,r) end
                for ri,row in ipairs(all) do
                    local line=Create("Frame",holder,{Size=UDim2.new(1,-10,0,22),BackgroundColor3=ri==1 and Theme["Color Theme"] or Theme["Color Element"],BackgroundTransparency=ri==1 and 0.55 or 0.65,BorderSizePixel=0})
                    Make("Corner",line,UDim.new(0,5))
                    for ci=1,#columns do
                        local cell=Create("TextLabel",line,{Size=UDim2.new(1/#columns,-4,1,0),Position=UDim2.new((ci-1)/#columns,4,0,0),BackgroundTransparency=1,Text=tostring(row[ci] or ""),TextColor3=Theme["Color Text"],Font=ri==1 and Enum.Font.GothamBold or Enum.Font.Gotham,TextSize=9,TextXAlignment=Enum.TextXAlignment.Left,TextTruncate=Enum.TextTruncate.AtEnd})
                    end
                end
            end
            render()
            local obj={}
            function obj:SetRows(v) rows=v or {}; render() end
            function obj:Destroy() holder:Destroy() end
            function obj:Visible(v) holder.Visible=v~=false end
            return obj
        end

        function Tab:AddTimeline(Configs)
            Configs=Configs or {}
            local items=Configs.Items or {}
            local holder=Create("Frame",Container,{Name="LyraTimeline",Size=UDim2.new(1,-8,0,math.max(45,#items*34+12)),BackgroundColor3=Theme["Color Hub 2"],BackgroundTransparency=0.16,BorderSizePixel=0})
            Make("Corner",holder,UDim.new(0,9))
            local list=Create("Frame",holder,{Size=UDim2.new(1,-14,1,-10),Position=UDim2.fromOffset(7,5),BackgroundTransparency=1})
            local layout=Instance.new("UIListLayout"); layout.Padding=UDim.new(0,3); layout.Parent=list
            for i,item in ipairs(items) do
                local row=Create("Frame",list,{Size=UDim2.new(1,0,0,30),BackgroundTransparency=1})
                Create("Frame",row,{Size=UDim2.fromOffset(7,7),Position=UDim2.fromOffset(3,7),BackgroundColor3=Theme["Color Theme"],BorderSizePixel=0})
                Create("TextLabel",row,{Size=UDim2.new(1,-23,0,14),Position=UDim2.fromOffset(18,0),BackgroundTransparency=1,Text=tostring(item.Title or item[1] or ("Etapa "..i)),TextColor3=Theme["Color Text"],Font=Enum.Font.GothamBold,TextSize=9,TextXAlignment=Enum.TextXAlignment.Left})
                Create("TextLabel",row,{Size=UDim2.new(1,-23,0,13),Position=UDim2.fromOffset(18,14),BackgroundTransparency=1,Text=tostring(item.Description or item[2] or ""),TextColor3=Theme["Color Dark Text"],Font=Enum.Font.Gotham,TextSize=8,TextXAlignment=Enum.TextXAlignment.Left})
            end
            local obj={}
            function obj:Destroy() holder:Destroy() end
            function obj:Visible(v) holder.Visible=v~=false end
            return obj
        end

        function Tab:AddCommandPalette(Configs)
            Configs=Configs or {}
            local commands=Configs.Commands or {}
            local holder=Create("Frame",Container,{Name="LyraCommandPalette",Size=UDim2.new(1,-8,0,78),BackgroundColor3=Theme["Color Hub 2"],BackgroundTransparency=0.12,BorderSizePixel=0})
            Make("Corner",holder,UDim.new(0,9))
            local box=Create("TextBox",holder,{Size=UDim2.new(1,-16,0,28),Position=UDim2.fromOffset(8,7),BackgroundColor3=Theme["Color Element"],BackgroundTransparency=0.2,Text="",PlaceholderText=Configs.Placeholder or "Pesquisar comando...",TextColor3=Theme["Color Text"],PlaceholderColor3=Theme["Color Dark Text"],Font=Enum.Font.Gotham,TextSize=9,ClearTextOnFocus=false,BorderSizePixel=0})
            Make("Corner",box,UDim.new(0,7))
            local run=Create("TextButton",holder,{Size=UDim2.new(1,-16,0,26),Position=UDim2.fromOffset(8,42),BackgroundColor3=Theme["Color Theme"],Text="Executar comando selecionado",TextColor3=Color3.new(1,1,1),Font=Enum.Font.GothamBold,TextSize=9,BorderSizePixel=0})
            Make("Corner",run,UDim.new(0,7))
            local selected
            box:GetPropertyChangedSignal("Text"):Connect(function()
                local q=string.lower(box.Text)
                selected=nil
                for _,entry in ipairs(commands) do
                    local name=tostring(entry.Name or entry[1] or "")
                    if q=="" or string.find(string.lower(name),q,1,true) then selected=entry; break end
                end
                run.Text=selected and ("Executar: "..tostring(selected.Name or selected[1])) or "Nenhum comando encontrado"
            end)
            run.Activated:Connect(function()
                if selected and type(selected.Callback)=="function" then task.spawn(selected.Callback) end
            end)
            local obj={}
            function obj:SetCommands(v) commands=v or {}; box.Text="" end
            function obj:Destroy() holder:Destroy() end
            function obj:Visible(v) holder.Visible=v~=false end
            return obj
        end

        function Tab:AddHotkeyList(Configs)
            Configs=Configs or {}
            local items=Configs.Items or {}
            local holder=Create("Frame",Container,{Name="LyraHotkeyList",Size=UDim2.new(1,-8,0,28+#items*22),BackgroundColor3=Theme["Color Hub 2"],BackgroundTransparency=0.15,BorderSizePixel=0})
            Make("Corner",holder,UDim.new(0,9))
            Create("TextLabel",holder,{Size=UDim2.new(1,-16,0,24),Position=UDim2.fromOffset(8,0),BackgroundTransparency=1,Text=tostring(Configs.Name or "Atalhos"),TextColor3=Theme["Color Text"],Font=Enum.Font.GothamBold,TextSize=10,TextXAlignment=Enum.TextXAlignment.Left})
            for i,item in ipairs(items) do
                local y=22+(i-1)*22
                Create("TextLabel",holder,{Size=UDim2.new(1,-72,0,20),Position=UDim2.fromOffset(9,y),BackgroundTransparency=1,Text=tostring(item.Name or item[1] or ""),TextColor3=Theme["Color Dark Text"],Font=Enum.Font.Gotham,TextSize=9,TextXAlignment=Enum.TextXAlignment.Left})
                local key=Create("TextLabel",holder,{Size=UDim2.fromOffset(58,18),Position=UDim2.new(1,-66,0,y),BackgroundColor3=Theme["Color Element"],Text=tostring(item.Key or item[2] or ""),TextColor3=Theme["Color Text"],Font=Enum.Font.GothamBold,TextSize=8,BorderSizePixel=0})
                Make("Corner",key,UDim.new(0,5))
            end
            local obj={}
            function obj:Destroy() holder:Destroy() end
            function obj:Visible(v) holder.Visible=v~=false end
            return obj
        end

        function Tab:AddSegmentedControl(Configs)
            Configs=Configs or {}
            local options=Configs.Options or {"Geral","Avançado"}
            local current=Configs.Default or options[1]
            local holder=Create("Frame",Container,{Name="LyraSegmentedControl",Size=UDim2.new(1,-8,0,42),BackgroundColor3=Theme["Color Hub 2"],BackgroundTransparency=0.16,BorderSizePixel=0})
            Make("Corner",holder,UDim.new(0,9))
            local buttons={}
            for i,opt in ipairs(options) do
                local b=Create("TextButton",holder,{Size=UDim2.new(1/#options,-6,0,28),Position=UDim2.new((i-1)/#options,3,0,7),BackgroundColor3=(opt==current and Theme["Color Theme"] or Theme["Color Element"]),BackgroundTransparency=opt==current and 0.08 or 0.35,Text=tostring(opt),TextColor3=Theme["Color Text"],Font=Enum.Font.GothamBold,TextSize=9,BorderSizePixel=0})
                Make("Corner",b,UDim.new(0,7)); buttons[i]=b
                b.Activated:Connect(function()
                    current=opt
                    for j,other in ipairs(buttons) do other.BackgroundColor3=(options[j]==current and Theme["Color Theme"] or Theme["Color Element"]); other.BackgroundTransparency=options[j]==current and 0.08 or 0.35 end
                    if Configs.Callback then task.spawn(Configs.Callback,current) end
                end)
            end
            local obj={}
            function obj:Get() return current end
            function obj:Set(v) for _,opt in ipairs(options) do if opt==v then current=v; for j,b in ipairs(buttons) do b.BackgroundColor3=(options[j]==current and Theme["Color Theme"] or Theme["Color Element"]) end; break end end end
            function obj:Destroy() holder:Destroy() end
            function obj:Visible(v) holder.Visible=v~=false end
            return obj
        end

        function Tab:AddAvatarGroup(Configs)
            Configs=Configs or {}
            local users=Configs.Users or {}
            local holder=Create("Frame",Container,{Name="LyraAvatarGroup",Size=UDim2.new(1,-8,0,64),BackgroundColor3=Theme["Color Hub 2"],BackgroundTransparency=0.16,BorderSizePixel=0})
            Make("Corner",holder,UDim.new(0,9))
            Create("TextLabel",holder,{Size=UDim2.new(1,-14,0,20),Position=UDim2.fromOffset(8,1),BackgroundTransparency=1,Text=tostring(Configs.Name or "Equipe"),TextColor3=Theme["Color Text"],Font=Enum.Font.GothamBold,TextSize=10,TextXAlignment=Enum.TextXAlignment.Left})
            for i,user in ipairs(users) do
                if i>7 then break end
                local img=Create("ImageLabel",holder,{Size=UDim2.fromOffset(32,32),Position=UDim2.fromOffset(8+(i-1)*38,25),BackgroundColor3=Theme["Color Element"],Image=tostring(user.Image or user[2] or ""),ScaleType=Enum.ScaleType.Crop,BorderSizePixel=0})
                Make("Corner",img,UDim.new(1,0))
                local st=Instance.new("UIStroke"); st.Color=Theme["Color Theme"]; st.Thickness=1.5; st.Parent=img
            end
            local obj={}
            function obj:Destroy() holder:Destroy() end
            function obj:Visible(v) holder.Visible=v~=false end
            return obj
        end

        function Tab:AddStatCard(Configs)
            Configs=Configs or {}
            local holder=Create("Frame",Container,{Name="LyraStatCard",Size=UDim2.new(1,-8,0,68),BackgroundColor3=Theme["Color Hub 2"],BackgroundTransparency=0.10,BorderSizePixel=0})
            Make("Corner",holder,UDim.new(0,11))
            local stroke=Instance.new("UIStroke"); stroke.Color=Theme["Color Theme"]; stroke.Transparency=0.58; stroke.Parent=holder
            Create("TextLabel",holder,{Size=UDim2.new(1,-18,0,18),Position=UDim2.fromOffset(10,7),BackgroundTransparency=1,Text=tostring(Configs.Title or Configs.Name or "Estatística"),TextColor3=Theme["Color Dark Text"],Font=Enum.Font.GothamMedium,TextSize=9,TextXAlignment=Enum.TextXAlignment.Left})
            local value=Create("TextLabel",holder,{Size=UDim2.new(1,-18,0,30),Position=UDim2.fromOffset(10,28),BackgroundTransparency=1,Text=tostring(Configs.Value or "0"),TextColor3=Theme["Color Text"],Font=Enum.Font.GothamBold,TextSize=19,TextXAlignment=Enum.TextXAlignment.Left})
            local sub=Create("TextLabel",holder,{Size=UDim2.new(0,100,0,18),Position=UDim2.new(1,-108,0,7),BackgroundTransparency=1,Text=tostring(Configs.Trend or ""),TextColor3=Configs.TrendColor or Color3.fromRGB(90,220,150),Font=Enum.Font.GothamBold,TextSize=9,TextXAlignment=Enum.TextXAlignment.Right})
            local obj={}
            function obj:Set(v) value.Text=tostring(v) end
            function obj:SetTrend(v) sub.Text=tostring(v) end
            function obj:Destroy() holder:Destroy() end
            function obj:Visible(v) holder.Visible=v~=false end
            return obj
        end

        function Tab:AddMetric(Configs)
            Configs=Configs or {}
            local holder=Create("Frame",Container,{Name="LyraMetric",Size=UDim2.new(1,-8,0,54),BackgroundColor3=Theme["Color Hub 2"],BackgroundTransparency=0.14,BorderSizePixel=0})
            Make("Corner",holder,UDim.new(0,9))
            local name=Create("TextLabel",holder,{Size=UDim2.new(0.58,0,1,0),Position=UDim2.fromOffset(10,0),BackgroundTransparency=1,Text=tostring(Configs.Name or "Métrica"),TextColor3=Theme["Color Dark Text"],Font=Enum.Font.Gotham,TextSize=9,TextXAlignment=Enum.TextXAlignment.Left})
            local val=Create("TextLabel",holder,{Size=UDim2.new(0.38,-8,1,0),Position=UDim2.new(0.62,0,0,0),BackgroundTransparency=1,Text=tostring(Configs.Value or "—"),TextColor3=Theme["Color Text"],Font=Enum.Font.GothamBold,TextSize=13,TextXAlignment=Enum.TextXAlignment.Right})
            local obj={}
            function obj:Set(v) val.Text=tostring(v) end
            function obj:Destroy() holder:Destroy() end
            function obj:Visible(v) holder.Visible=v~=false end
            return obj
        end

        function Tab:AddMiniProfile(Configs)
            Configs=Configs or {}
            local holder=Create("Frame",Container,{Name="LyraMiniProfile",Size=UDim2.new(1,-8,0,62),BackgroundColor3=Theme["Color Hub 2"],BackgroundTransparency=0.12,BorderSizePixel=0})
            Make("Corner",holder,UDim.new(0,10))
            local avatar=Create("ImageLabel",holder,{Size=UDim2.fromOffset(42,42),Position=UDim2.fromOffset(9,10),BackgroundColor3=Theme["Color Element"],Image=tostring(Configs.Image or ""),ScaleType=Enum.ScaleType.Crop,BorderSizePixel=0})
            Make("Corner",avatar,UDim.new(1,0))
            Create("TextLabel",holder,{Size=UDim2.new(1,-68,0,22),Position=UDim2.fromOffset(60,9),BackgroundTransparency=1,Text=tostring(Configs.Name or "Perfil"),TextColor3=Theme["Color Text"],Font=Enum.Font.GothamBold,TextSize=10,TextXAlignment=Enum.TextXAlignment.Left})
            Create("TextLabel",holder,{Size=UDim2.new(1,-68,0,18),Position=UDim2.fromOffset(60,31),BackgroundTransparency=1,Text=tostring(Configs.Description or Configs.Status or ""),TextColor3=Theme["Color Dark Text"],Font=Enum.Font.Gotham,TextSize=8,TextXAlignment=Enum.TextXAlignment.Left})
            local obj={}
            function obj:SetName(v) holder:FindFirstChildWhichIsA("TextLabel").Text=tostring(v) end
            function obj:Destroy() holder:Destroy() end
            function obj:Visible(v) holder.Visible=v~=false end
            return obj
        end

        function Tab:AddEmptyState(Configs)
            Configs=Configs or {}
            local holder=Create("Frame",Container,{Name="LyraEmptyState",Size=UDim2.new(1,-8,0,92),BackgroundColor3=Theme["Color Hub 2"],BackgroundTransparency=0.2,BorderSizePixel=0})
            Make("Corner",holder,UDim.new(0,10))
            Create("TextLabel",holder,{Size=UDim2.new(1,-18,0,28),Position=UDim2.fromOffset(9,10),BackgroundTransparency=1,Text=tostring(Configs.Icon or "◇"),TextColor3=Theme["Color Theme"],Font=Enum.Font.GothamBold,TextSize=21})
            Create("TextLabel",holder,{Size=UDim2.new(1,-18,0,20),Position=UDim2.fromOffset(9,42),BackgroundTransparency=1,Text=tostring(Configs.Title or "Nada por aqui"),TextColor3=Theme["Color Text"],Font=Enum.Font.GothamBold,TextSize=10})
            Create("TextLabel",holder,{Size=UDim2.new(1,-18,0,18),Position=UDim2.fromOffset(9,63),BackgroundTransparency=1,Text=tostring(Configs.Description or "Quando houver conteúdo, ele aparecerá aqui."),TextColor3=Theme["Color Dark Text"],Font=Enum.Font.Gotham,TextSize=8})
            local obj={}
            function obj:Destroy() holder:Destroy() end
            function obj:Visible(v) holder.Visible=v~=false end
            return obj
        end

        function Tab:AddNotificationToast(Configs)
            Configs=Configs or {}
            local holder=Create("Frame",Container,{Name="LyraToast",Size=UDim2.new(1,-8,0,62),BackgroundColor3=Theme["Color Hub 2"],BackgroundTransparency=0.06,BorderSizePixel=0})
            Make("Corner",holder,UDim.new(0,10))
            local line=Create("Frame",holder,{Size=UDim2.fromOffset(3,42),Position=UDim2.fromOffset(7,10),BackgroundColor3=Configs.Color or Theme["Color Theme"],BorderSizePixel=0})
            Make("Corner",line,UDim.new(1,0))
            Create("TextLabel",holder,{Size=UDim2.new(1,-28,0,20),Position=UDim2.fromOffset(17,8),BackgroundTransparency=1,Text=tostring(Configs.Title or "Notificação"),TextColor3=Theme["Color Text"],Font=Enum.Font.GothamBold,TextSize=10,TextXAlignment=Enum.TextXAlignment.Left})
            Create("TextLabel",holder,{Size=UDim2.new(1,-28,0,25),Position=UDim2.fromOffset(17,29),BackgroundTransparency=1,Text=tostring(Configs.Description or Configs.Text or ""),TextColor3=Theme["Color Dark Text"],Font=Enum.Font.Gotham,TextSize=8,TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Left})
            local obj={}
            function obj:SetText(v) holder:FindFirstChildWhichIsA("TextLabel",true).Text=tostring(v) end
            function obj:Destroy() holder:Destroy() end
            function obj:Visible(v) holder.Visible=v~=false end
            return obj
        end

        function Tab:AddLoadingScreen(Configs)
            Configs=Configs or {}
            local holder=Create("Frame",Container,{Name="LyraLoading",Size=UDim2.new(1,-8,0,58),BackgroundColor3=Theme["Color Hub 2"],BackgroundTransparency=0.12,BorderSizePixel=0})
            Make("Corner",holder,UDim.new(0,10))
            local title=Create("TextLabel",holder,{Size=UDim2.new(1,-18,0,19),Position=UDim2.fromOffset(9,5),BackgroundTransparency=1,Text=tostring(Configs.Text or "Carregando..."),TextColor3=Theme["Color Text"],Font=Enum.Font.GothamBold,TextSize=9,TextXAlignment=Enum.TextXAlignment.Left})
            local track=Create("Frame",holder,{Size=UDim2.new(1,-18,0,6),Position=UDim2.fromOffset(9,36),BackgroundColor3=Theme["Color Element"],BorderSizePixel=0})
            Make("Corner",track,UDim.new(1,0))
            local fill=Create("Frame",track,{Size=UDim2.new(0,0,1,0),BackgroundColor3=Theme["Color Theme"],BorderSizePixel=0})
            Make("Corner",fill,UDim.new(1,0))
            local obj={}
            function obj:SetProgress(v) TweenService:Create(fill,TweenInfo.new(0.2),{Size=UDim2.new(math.clamp(tonumber(v) or 0,0,100)/100,0,1,0)}):Play() end
            function obj:SetText(v) title.Text=tostring(v) end
            function obj:Destroy() holder:Destroy() end
            function obj:Visible(v) holder.Visible=v~=false end
            return obj
        end

        function Tab:AddColorPresets(Configs)
            Configs=Configs or {}
            local colors=Configs.Colors or {Color3.fromRGB(160,55,245),Color3.fromRGB(55,150,255),Color3.fromRGB(55,220,150),Color3.fromRGB(255,80,120),Color3.fromRGB(255,170,60)}
            local holder=Create("Frame",Container,{Name="LyraColorPresets",Size=UDim2.new(1,-8,0,48),BackgroundColor3=Theme["Color Hub 2"],BackgroundTransparency=0.14,BorderSizePixel=0})
            Make("Corner",holder,UDim.new(0,9))
            Create("TextLabel",holder,{Size=UDim2.new(1,-12,0,16),Position=UDim2.fromOffset(7,1),BackgroundTransparency=1,Text=tostring(Configs.Name or "Paleta de cores"),TextColor3=Theme["Color Text"],Font=Enum.Font.GothamBold,TextSize=9,TextXAlignment=Enum.TextXAlignment.Left})
            for i,color in ipairs(colors) do
                local b=Create("TextButton",holder,{Size=UDim2.fromOffset(24,22),Position=UDim2.fromOffset(8+(i-1)*31,21),BackgroundColor3=color,Text="",BorderSizePixel=0,AutoButtonColor=true})
                Make("Corner",b,UDim.new(0,7))
                b.Activated:Connect(function() if Configs.Callback then task.spawn(Configs.Callback,color,i) end end)
            end
            local obj={}
            function obj:Destroy() holder:Destroy() end
            function obj:Visible(v) holder.Visible=v~=false end
            return obj
        end

        function Tab:AddStepWizard(Configs)
            Configs=Configs or {}
            local steps=Configs.Steps or {"Etapa 1","Etapa 2","Etapa 3"}
            local index=1
            local holder=Create("Frame",Container,{Name="LyraStepWizard",Size=UDim2.new(1,-8,0,76),BackgroundColor3=Theme["Color Hub 2"],BackgroundTransparency=0.12,BorderSizePixel=0})
            Make("Corner",holder,UDim.new(0,10))
            local label=Create("TextLabel",holder,{Size=UDim2.new(1,-18,0,22),Position=UDim2.fromOffset(9,5),BackgroundTransparency=1,Text=tostring(steps[1] or ""),TextColor3=Theme["Color Text"],Font=Enum.Font.GothamBold,TextSize=10,TextXAlignment=Enum.TextXAlignment.Left})
            local count=Create("TextLabel",holder,{Size=UDim2.new(1,-18,0,15),Position=UDim2.fromOffset(9,28),BackgroundTransparency=1,Text="1/"..#steps,TextColor3=Theme["Color Dark Text"],Font=Enum.Font.Gotham,TextSize=8,TextXAlignment=Enum.TextXAlignment.Left})
            local back=Create("TextButton",holder,{Size=UDim2.fromOffset(66,22),Position=UDim2.new(1,-148,1,-28),BackgroundColor3=Theme["Color Element"],Text="Voltar",TextColor3=Theme["Color Text"],Font=Enum.Font.GothamBold,TextSize=8,BorderSizePixel=0})
            local nextb=Create("TextButton",holder,{Size=UDim2.fromOffset(72,22),Position=UDim2.new(1,-76,1,-28),BackgroundColor3=Theme["Color Theme"],Text="Continuar",TextColor3=Color3.new(1,1,1),Font=Enum.Font.GothamBold,TextSize=8,BorderSizePixel=0})
            Make("Corner",back,UDim.new(0,6)); Make("Corner",nextb,UDim.new(0,6))
            local function update()
                label.Text=tostring(steps[index] or "")
                count.Text=index.."/"..#steps
                back.Visible=index>1; nextb.Text=index>=#steps and "Concluir" or "Continuar"
            end
            back.Activated:Connect(function() index=math.max(1,index-1); update(); if Configs.Callback then task.spawn(Configs.Callback,index,steps[index]) end end)
            nextb.Activated:Connect(function() index=math.min(#steps,index+1); update(); if Configs.Callback then task.spawn(Configs.Callback,index,steps[index]) end end)
            local obj={}
            function obj:GetStep() return index end
            function obj:Destroy() holder:Destroy() end
            function obj:Visible(v) holder.Visible=v~=false end
            return obj
        end

        function Tab:AddMarkdownViewer(Configs)
            Configs=Configs or {}
            local content=tostring(Configs.Content or Configs.Text or "")
            local holder=Create("Frame",Container,{Name="LyraMarkdownViewer",Size=UDim2.new(1,-8,0,math.clamp(tonumber(Configs.Height) or 110,55,260)),BackgroundColor3=Theme["Color Hub 2"],BackgroundTransparency=0.12,BorderSizePixel=0})
            Make("Corner",holder,UDim.new(0,9))
            local text=Create("TextLabel",holder,{Size=UDim2.new(1,-16,1,-14),Position=UDim2.fromOffset(8,7),BackgroundTransparency=1,Text=content,TextColor3=Theme["Color Text"],Font=Enum.Font.Code,TextSize=9,TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Left,TextYAlignment=Enum.TextYAlignment.Top})
            local obj={}
            function obj:Set(v) text.Text=tostring(v or "") end
            function obj:Destroy() holder:Destroy() end
            function obj:Visible(v) holder.Visible=v~=false end
            return obj
        end

        function Tab:AddRichText(Configs)
            Configs=Configs or {}
            local holder=Create("Frame",Container,{Name="LyraRichText",Size=UDim2.new(1,-8,0,math.clamp(tonumber(Configs.Height) or 48,28,180)),BackgroundTransparency=1})
            local label=Create("TextLabel",holder,{Size=UDim2.fromScale(1,1),BackgroundTransparency=1,Text=tostring(Configs.Text or ""),TextColor3=Configs.Color or Theme["Color Text"],Font=Configs.Bold and Enum.Font.GothamBold or Enum.Font.Gotham,TextSize=tonumber(Configs.TextSize) or 10,TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Left,TextYAlignment=Enum.TextYAlignment.Top,RichText=true})
            local obj={}
            function obj:Set(v) label.Text=tostring(v or "") end
            function obj:Destroy() holder:Destroy() end
            function obj:Visible(v) holder.Visible=v~=false end
            return obj
        end

        function Tab:AddFileExplorer(Configs)
            Configs=Configs or {}
            local items=Configs.Items or {}
            local holder=Create("Frame",Container,{Name="LyraFileExplorer",Size=UDim2.new(1,-8,0,math.clamp(#items*28+8,62,190)),BackgroundColor3=Theme["Color Hub 2"],BackgroundTransparency=0.12,BorderSizePixel=0,ClipsDescendants=true})
            Make("Corner",holder,UDim.new(0,9))
            local layout=Instance.new("UIListLayout"); layout.Padding=UDim.new(0,2); layout.Parent=holder
            for i,item in ipairs(items) do
                local b=Create("TextButton",holder,{Size=UDim2.new(1,-8,0,25),BackgroundColor3=Theme["Color Element"],BackgroundTransparency=0.55,Text="  "..tostring(item.Name or item),TextColor3=Theme["Color Text"],Font=Enum.Font.Gotham,TextSize=9,TextXAlignment=Enum.TextXAlignment.Left,BorderSizePixel=0,AutoButtonColor=true})
                Make("Corner",b,UDim.new(0,5))
                b.Activated:Connect(function() if Configs.Callback then task.spawn(Configs.Callback,item,i) end end)
            end
            local obj={}
            function obj:Destroy() holder:Destroy() end
            function obj:Visible(v) holder.Visible=v~=false end
            return obj
        end

        function Tab:AddDonutChart(Configs)
            Configs=Configs or {}
            local value=math.clamp(tonumber(Configs.Value) or 65,0,100)
            local holder=Create("Frame",Container,{Name="LyraDonutChart",Size=UDim2.new(1,-8,0,100),BackgroundColor3=Theme["Color Hub 2"],BackgroundTransparency=0.14,BorderSizePixel=0})
            Make("Corner",holder,UDim.new(0,10))
            local ring=Create("Frame",holder,{Size=UDim2.fromOffset(68,68),Position=UDim2.new(0,12,0.5,-34),BackgroundColor3=Theme["Color Element"],BorderSizePixel=0})
            Make("Corner",ring,UDim.new(1,0))
            local st=Instance.new("UIStroke"); st.Thickness=7; st.Color=Theme["Color Theme"]; st.Transparency=1-value/100; st.Parent=ring
            Create("TextLabel",ring,{Size=UDim2.fromScale(1,1),BackgroundTransparency=1,Text=tostring(math.floor(value)).."%",TextColor3=Theme["Color Text"],Font=Enum.Font.GothamBold,TextSize=12})
            Create("TextLabel",holder,{Size=UDim2.new(1,-98,0,24),Position=UDim2.fromOffset(92,25),BackgroundTransparency=1,Text=tostring(Configs.Name or "Distribuição"),TextColor3=Theme["Color Text"],Font=Enum.Font.GothamBold,TextSize=10,TextXAlignment=Enum.TextXAlignment.Left})
            Create("TextLabel",holder,{Size=UDim2.new(1,-98,0,20),Position=UDim2.fromOffset(92,49),BackgroundTransparency=1,Text=tostring(Configs.Description or "Indicador percentual"),TextColor3=Theme["Color Dark Text"],Font=Enum.Font.Gotham,TextSize=8,TextXAlignment=Enum.TextXAlignment.Left})
            local obj={}
            function obj:Set(v) value=math.clamp(tonumber(v) or 0,0,100); st.Transparency=1-value/100; ring:FindFirstChildWhichIsA("TextLabel").Text=math.floor(value).."%" end
            function obj:Destroy() holder:Destroy() end
            function obj:Visible(v) holder.Visible=v~=false end
            return obj
        end

        function Tab:AddBarChart(Configs)
            Configs=Configs or {}
            local data=Configs.Data or {{"A",30},{"B",60},{"C",45},{"D",80}}
            local maxValue=1
            for _,v in ipairs(data) do maxValue=math.max(maxValue,tonumber(v.Value or v[2]) or 0) end
            local holder=Create("Frame",Container,{Name="LyraBarChart",Size=UDim2.new(1,-8,0,math.clamp(tonumber(Configs.Height) or 100,70,220)),BackgroundColor3=Theme["Color Hub 2"],BackgroundTransparency=0.14,BorderSizePixel=0})
            Make("Corner",holder,UDim.new(0,9))
            local gap=5; local width=math.max(8,(holder.AbsoluteSize.X-16-(#data-1)*gap)/math.max(1,#data))
            for i,v in ipairs(data) do
                local n=math.clamp((tonumber(v.Value or v[2]) or 0)/maxValue,0,1)
                local x=8+(i-1)*(width+gap)
                local bar=Create("Frame",holder,{Size=UDim2.new(0,width,0.68*n,0),Position=UDim2.new(0,x,0.76-0.68*n,0),BackgroundColor3=Theme["Color Theme"],BorderSizePixel=0})
                Make("Corner",bar,UDim.new(0,4))
                Create("TextLabel",holder,{Size=UDim2.new(0,width+gap,0,15),Position=UDim2.new(0,x-2,0.78,0),BackgroundTransparency=1,Text=tostring(v.Name or v[1] or i),TextColor3=Theme["Color Dark Text"],Font=Enum.Font.Gotham,TextSize=7,TextTruncate=Enum.TextTruncate.AtEnd})
            end
            local obj={}
            function obj:Destroy() holder:Destroy() end
            function obj:Visible(v) holder.Visible=v~=false end
            return obj
        end

        function Tab:AddLineChart(Configs)
            Configs=Configs or {}
            local data=Configs.Data or {20,45,30,70,55,90}
            local holder=Create("Frame",Container,{Name="LyraLineChart",Size=UDim2.new(1,-8,0,90),BackgroundColor3=Theme["Color Hub 2"],BackgroundTransparency=0.14,BorderSizePixel=0,ClipsDescendants=true})
            Make("Corner",holder,UDim.new(0,9))
            local maxValue=1
            for _,v in ipairs(data) do maxValue=math.max(maxValue,tonumber(v) or 0) end
            local last
            for i,v in ipairs(data) do
                local x=(i-1)/math.max(1,#data-1)
                local y=1-math.clamp((tonumber(v) or 0)/maxValue,0,1)
                local dot=Create("Frame",holder,{Size=UDim2.fromOffset(6,6),Position=UDim2.new(x, -3, y, -3),BackgroundColor3=Theme["Color Theme"],BorderSizePixel=0})
                Make("Corner",dot,UDim.new(1,0))
                if last then
                    local dx=(x-(i-2)/math.max(1,#data-1))*holder.AbsoluteSize.X
                    local dy=(y-(1-math.clamp((tonumber(data[i-1]) or 0)/maxValue,0,1)))*holder.AbsoluteSize.Y
                    local len=math.sqrt(dx*dx+dy*dy)
                    local line=Create("Frame",holder,{Size=UDim2.fromOffset(len,2),Position=UDim2.new((x+(i-2)/math.max(1,#data-1))/2,-len/2,(y+(1-math.clamp((tonumber(data[i-1]) or 0)/maxValue,0,1)))/2,0),Rotation=math.deg(math.atan2(dy,dx)),BackgroundColor3=Theme["Color Theme"],BorderSizePixel=0})
                end
                last=dot
            end
            local obj={}
            function obj:Destroy() holder:Destroy() end
            function obj:Visible(v) holder.Visible=v~=false end
            return obj
        end

        function Tab:AddRadar(Configs)
            Configs=Configs or {}
            local holder=Create("Frame",Container,{Name="LyraRadar",Size=UDim2.new(1,-8,0,118),BackgroundColor3=Theme["Color Hub 2"],BackgroundTransparency=0.14,BorderSizePixel=0})
            Make("Corner",holder,UDim.new(0,10))
            local center=Create("Frame",holder,{Size=UDim2.fromOffset(88,88),Position=UDim2.new(0.5,-44,0.5,-44),BackgroundTransparency=1})
            for i=1,3 do
                local ring=Create("Frame",center,{Size=UDim2.new(1-(i-1)*0.28,0,1-(i-1)*0.28,0),Position=UDim2.new((i-1)*0.14,0,(i-1)*0.14,0),BackgroundTransparency=1})
                Make("Corner",ring,UDim.new(1,0))
                local st=Instance.new("UIStroke"); st.Color=Theme["Color Theme"]; st.Transparency=0.55; st.Parent=ring
            end
            local sweep=Create("Frame",center,{Size=UDim2.new(0.48,0,0,2),Position=UDim2.new(0.5,0,0.5,0),AnchorPoint=Vector2.new(0,0.5),BackgroundColor3=Theme["Color Theme"],BorderSizePixel=0})
            task.spawn(function() while center.Parent do sweep.Rotation=(sweep.Rotation+2)%360; task.wait(0.10) end end)
            local obj={}
            function obj:Destroy() holder:Destroy() end
            function obj:Visible(v) holder.Visible=v~=false end
            return obj
        end

        function Tab:AddFlipCard(C)
            C=C or {}; local flip=false
            local f=Create("Frame",Container,{Name="LyraFlipCard",Size=UDim2.new(1,-8,0,72),BackgroundColor3=Theme["Color Hub 2"],BackgroundTransparency=0.12,BorderSizePixel=0}); Make("Corner",f,UDim.new(0,10))
            local front=Create("TextButton",f,{Size=UDim2.fromScale(1,1),BackgroundTransparency=1,Text=tostring(C.Front or C.Title or "Toque para virar"),TextColor3=Theme["Color Text"],Font=Enum.Font.GothamBold,TextSize=10,AutoButtonColor=false})
            local back=Create("TextLabel",f,{Size=UDim2.fromScale(1,1),BackgroundTransparency=1,Text=tostring(C.Back or C.Description or ""),TextColor3=Theme["Color Dark Text"],Font=Enum.Font.Gotham,TextSize=9,TextWrapped=true,Visible=false})
            front.Activated:Connect(function() flip=not flip; front.Visible=not flip; back.Visible=flip; if C.Callback then task.spawn(C.Callback,flip) end end)
            local o={}; function o:Flip(v) flip=v~=false; front.Visible=not flip; back.Visible=flip end; function o:Destroy() f:Destroy() end; function o:Visible(v) f.Visible=v~=false end; return o
        end

        function Tab:AddCircularTimer(C)
            C=C or {}; local seconds=math.max(0,tonumber(C.Seconds or C.Duration) or 60); local running=false
            local f=Create("Frame",Container,{Name="LyraCircularTimer",Size=UDim2.new(1,-8,0,58),BackgroundColor3=Theme["Color Hub 2"],BackgroundTransparency=0.12,BorderSizePixel=0}); Make("Corner",f,UDim.new(0,9))
            local label=Create("TextLabel",f,{Size=UDim2.new(1,-16,0,18),Position=UDim2.fromOffset(8,4),BackgroundTransparency=1,Text=tostring(C.Name or "Temporizador"),TextColor3=Theme["Color Dark Text"],Font=Enum.Font.Gotham,TextSize=8,TextXAlignment=Enum.TextXAlignment.Left})
            local clock=Create("TextLabel",f,{Size=UDim2.new(1,-16,0,30),Position=UDim2.fromOffset(8,23),BackgroundTransparency=1,Text="",TextColor3=Theme["Color Theme"],Font=Enum.Font.GothamBold,TextSize=16,TextXAlignment=Enum.TextXAlignment.Left})
            local function draw() clock.Text=string.format("%02d:%02d",math.floor(seconds/60),seconds%60) end; draw()
            local o={}; function o:Start() if running then return end; running=true; task.spawn(function() while running and f.Parent and seconds>0 do task.wait(1); seconds=math.max(0,seconds-1); draw() end; if running and seconds==0 and C.Callback then task.spawn(C.Callback) end; running=false end) end
            function o:Stop() running=false end; function o:Reset(n) running=false; seconds=math.max(0,tonumber(n) or tonumber(C.Seconds or C.Duration) or 60); draw() end; function o:Destroy() running=false; f:Destroy() end; function o:Visible(v) f.Visible=v~=false end; return o
        end

        function Tab:AddAnimatedCounter(C)
            C=C or {}; local val=tonumber(C.Value) or 0
            local f=Create("Frame",Container,{Name="LyraAnimatedCounter",Size=UDim2.new(1,-8,0,44),BackgroundColor3=Theme["Color Hub 2"],BackgroundTransparency=0.14,BorderSizePixel=0}); Make("Corner",f,UDim.new(0,9))
            local label=Create("TextLabel",f,{Size=UDim2.new(1,-16,1,0),Position=UDim2.fromOffset(8,0),BackgroundTransparency=1,Text=tostring(C.Name or "Contador").."  "..val,TextColor3=Theme["Color Text"],Font=Enum.Font.GothamBold,TextSize=12,TextXAlignment=Enum.TextXAlignment.Left})
            local o={}; function o:Set(n) local target=tonumber(n) or 0; local start=val; val=target; task.spawn(function() for i=1,12 do if not f.Parent then return end; label.Text=tostring(C.Name or "Contador").."  "..math.floor(start+(target-start)*i/12); task.wait(.012) end end) end; function o:Get() return val end; function o:Destroy() f:Destroy() end; function o:Visible(v) f.Visible=v~=false end; return o
        end

        function Tab:AddNotificationStack(C)
            C=C or {}; local max=math.clamp(tonumber(C.Max) or 3,1,6)
            local f=Create("Frame",Container,{Name="LyraNotificationStack",Size=UDim2.new(1,-8,0,math.min(max*38,150)),BackgroundTransparency=1}); local layout=Instance.new("UIListLayout"); layout.Padding=UDim.new(0,4); layout.Parent=f
            local o={}; function o:Push(title,msg) local card=Create("Frame",f,{Size=UDim2.new(1,0,0,34),BackgroundColor3=Theme["Color Hub 2"],BackgroundTransparency=.08,BorderSizePixel=0}); Make("Corner",card,UDim.new(0,8)); local st=Instance.new("UIStroke"); st.Color=Theme["Color Theme"]; st.Transparency=.65; st.Parent=card; Create("TextLabel",card,{Size=UDim2.new(1,-12,0,14),Position=UDim2.fromOffset(6,2),BackgroundTransparency=1,Text=tostring(title),TextColor3=Theme["Color Text"],Font=Enum.Font.GothamBold,TextSize=8,TextXAlignment=Enum.TextXAlignment.Left}); Create("TextLabel",card,{Size=UDim2.new(1,-12,0,14),Position=UDim2.fromOffset(6,17),BackgroundTransparency=1,Text=tostring(msg),TextColor3=Theme["Color Dark Text"],Font=Enum.Font.Gotham,TextSize=8,TextXAlignment=Enum.TextXAlignment.Left}); local list={}; for _,x in ipairs(f:GetChildren()) do if x:IsA("Frame") and x~=f then table.insert(list,x) end end; while #list>max do list[1]:Destroy(); table.remove(list,1) end; return card end
            function o:Clear() for _,x in ipairs(f:GetChildren()) do if x:IsA("Frame") then x:Destroy() end end end; function o:Destroy() f:Destroy() end; function o:Visible(v) f.Visible=v~=false end; return o
        end

        function Tab:AddProgressSteps(C)
            C=C or {}; local steps=C.Steps or {"Start","Middle","Finish"}; local current=math.clamp(tonumber(C.Current) or 1,1,math.max(1,#steps))
            local f=Create("Frame",Container,{Name="LyraProgressSteps",Size=UDim2.new(1,-8,0,40),BackgroundColor3=Theme["Color Hub 2"],BackgroundTransparency=.12,BorderSizePixel=0}); Make("Corner",f,UDim.new(0,9)); local dots={}
            for i=1,#steps do local d=Create("Frame",f,{Size=UDim2.fromOffset(16,16),Position=UDim2.new((i-1)/math.max(#steps,1),8,.5,-8),BackgroundColor3=i<=current and Theme["Color Theme"] or Theme["Color Element"],BorderSizePixel=0}); Make("Corner",d,UDim.new(1,0)); dots[i]=d end
            local o={}; function o:Set(n) current=math.clamp(tonumber(n) or 1,1,#steps); for i,d in ipairs(dots) do d.BackgroundColor3=i<=current and Theme["Color Theme"] or Theme["Color Element"] end end; function o:Get() return current end; function o:Destroy() f:Destroy() end; function o:Visible(v) f.Visible=v~=false end; return o
        end

        function Tab:AddInfoTooltip(C)
            C=C or {}; local f=Create("Frame",Container,{Name="LyraInfoTooltip",Size=UDim2.new(1,-8,0,38),BackgroundTransparency=1})
            local b=Create("TextButton",f,{Size=UDim2.fromOffset(30,30),Position=UDim2.fromOffset(2,4),BackgroundColor3=Theme["Color Element"],Text="i",TextColor3=Theme["Color Text"],Font=Enum.Font.GothamBold,TextSize=12,BorderSizePixel=0}); Make("Corner",b,UDim.new(1,0))
            local t=Create("TextLabel",f,{Size=UDim2.new(1,-40,0,34),Position=UDim2.fromOffset(38,2),BackgroundColor3=Theme["Color Hub 2"],Text=tostring(C.Text or C.Description or "Informação"),TextColor3=Theme["Color Dark Text"],Font=Enum.Font.Gotham,TextSize=8,TextWrapped=true,Visible=false}); Make("Corner",t,UDim.new(0,7)); b.Activated:Connect(function() t.Visible=not t.Visible end)
            local o={}; function o:SetText(v) t.Text=tostring(v) end; function o:Destroy() f:Destroy() end; function o:Visible(v) f.Visible=v~=false end; return o
        end

        function Tab:AddComparisonCard(C)
            C=C or {}; local f=Create("Frame",Container,{Name="LyraComparisonCard",Size=UDim2.new(1,-8,0,66),BackgroundColor3=Theme["Color Hub 2"],BackgroundTransparency=.12,BorderSizePixel=0}); Make("Corner",f,UDim.new(0,9))
            local l=Create("TextLabel",f,{Size=UDim2.new(.45,0,0,22),Position=UDim2.fromOffset(8,5),BackgroundTransparency=1,Text=tostring(C.LeftName or "Antes").."  "..tostring(C.LeftValue or "—"),TextColor3=Theme["Color Text"],Font=Enum.Font.GothamBold,TextSize=10,TextXAlignment=Enum.TextXAlignment.Left})
            local r=Create("TextLabel",f,{Size=UDim2.new(.45,0,0,22),Position=UDim2.new(.55,0,0,5),BackgroundTransparency=1,Text=tostring(C.RightName or "Depois").."  "..tostring(C.RightValue or "—"),TextColor3=Theme["Color Theme"],Font=Enum.Font.GothamBold,TextSize=10,TextXAlignment=Enum.TextXAlignment.Right})
            local o={}; function o:SetLeft(v) l.Text=tostring(C.LeftName or "Antes").."  "..tostring(v) end; function o:SetRight(v) r.Text=tostring(C.RightName or "Depois").."  "..tostring(v) end; function o:Destroy() f:Destroy() end; function o:Visible(v) f.Visible=v~=false end; return o
        end

        function Tab:AddMediaCard(C)
            C=C or {}; local f=Create("Frame",Container,{Name="LyraMediaCard",Size=UDim2.new(1,-8,0,86),BackgroundColor3=Theme["Color Hub 2"],BackgroundTransparency=.12,BorderSizePixel=0}); Make("Corner",f,UDim.new(0,9))
            local img=Create("ImageLabel",f,{Size=UDim2.fromOffset(66,66),Position=UDim2.fromOffset(8,10),BackgroundColor3=Theme["Color Element"],Image=tostring(C.Image or ""),ScaleType=Enum.ScaleType.Crop,BorderSizePixel=0}); Make("Corner",img,UDim.new(0,7))
            Create("TextLabel",f,{Size=UDim2.new(1,-88,0,20),Position=UDim2.fromOffset(82,9),BackgroundTransparency=1,Text=tostring(C.Title or "Media"),TextColor3=Theme["Color Text"],Font=Enum.Font.GothamBold,TextSize=10,TextXAlignment=Enum.TextXAlignment.Left})
            Create("TextLabel",f,{Size=UDim2.new(1,-88,0,45),Position=UDim2.fromOffset(82,31),BackgroundTransparency=1,Text=tostring(C.Description or ""),TextColor3=Theme["Color Dark Text"],Font=Enum.Font.Gotham,TextSize=8,TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Left,TextYAlignment=Enum.TextYAlignment.Top})
            local o={}; function o:SetImage(v) img.Image=tostring(v or "") end; function o:Destroy() f:Destroy() end; function o:Visible(v) f.Visible=v~=false end; return o
        end

        function Tab:AddDualSlider(C)
            C=C or {}; local min=tonumber(C.Min) or 0; local max=tonumber(C.Max) or 100; local low=math.clamp(tonumber(C.Low) or min,min,max); local high=math.clamp(tonumber(C.High) or max,min,max)
            local f=Create("Frame",Container,{Name="LyraDualSlider",Size=UDim2.new(1,-8,0,44),BackgroundColor3=Theme["Color Hub 2"],BackgroundTransparency=.12,BorderSizePixel=0}); Make("Corner",f,UDim.new(0,9))
            local label=Create("TextLabel",f,{Size=UDim2.new(1,-16,1,0),Position=UDim2.fromOffset(8,0),BackgroundTransparency=1,Text=tostring(C.Name or "Intervalo").."  "..low.." – "..high,TextColor3=Theme["Color Text"],Font=Enum.Font.GothamBold,TextSize=9,TextXAlignment=Enum.TextXAlignment.Left})
            local o={}; function o:Get() return low,high end; function o:Set(a,b) low=math.clamp(tonumber(a) or low,min,max); high=math.clamp(tonumber(b) or high,min,max); if low>high then low,high=high,low end; label.Text=tostring(C.Name or "Intervalo").."  "..low.." – "..high; if C.Callback then task.spawn(C.Callback,low,high) end end; function o:Destroy() f:Destroy() end; function o:Visible(v) f.Visible=v~=false end; return o
        end

        function Tab:AddBadgeCollection(C)
            C=C or {}; local badges=C.Badges or {}; local f=Create("Frame",Container,{Name="LyraBadgeCollection",Size=UDim2.new(1,-8,0,math.clamp(math.ceil(#badges/3)*34+8,42,150)),BackgroundColor3=Theme["Color Hub 2"],BackgroundTransparency=.14,BorderSizePixel=0}); Make("Corner",f,UDim.new(0,9))
            for i,b in ipairs(badges) do local unlocked=b.Unlocked==true; local chip=Create("TextLabel",f,{Size=UDim.new(.31,0,0,26),Position=UDim.new(((i-1)%3)*.33,4,math.floor((i-1)/3)*32,5),BackgroundColor3=unlocked and Theme["Color Theme"] or Theme["Color Element"],BackgroundTransparency=unlocked and .2 or .55,Text=tostring(b.Name or b[1] or "Badge"),TextColor3=Theme["Color Text"],Font=Enum.Font.GothamBold,TextSize=8,TextWrapped=true,BorderSizePixel=0}); Make("Corner",chip,UDim.new(0,6)) end
            local o={}; function o:Destroy() f:Destroy() end; function o:Visible(v) f.Visible=v~=false end; return o
        end

        function Tab:AddWorldClock(C)
            C=C or {}; local f=Create("Frame",Container,{Name="LyraWorldClock",Size=UDim2.new(1,-8,0,50),BackgroundColor3=Theme["Color Hub 2"],BackgroundTransparency=.12,BorderSizePixel=0}); Make("Corner",f,UDim.new(0,9))
            Create("TextLabel",f,{Size=UDim2.new(1,-16,0,16),Position=UDim2.fromOffset(8,3),BackgroundTransparency=1,Text=tostring(C.Name or "Relógio local"),TextColor3=Theme["Color Dark Text"],Font=Enum.Font.Gotham,TextSize=8,TextXAlignment=Enum.TextXAlignment.Left})
            local clock=Create("TextLabel",f,{Size=UDim2.new(1,-16,0,26),Position=UDim2.fromOffset(8,20),BackgroundTransparency=1,Text=os.date("%H:%M:%S"),TextColor3=Theme["Color Theme"],Font=Enum.Font.GothamBold,TextSize=15,TextXAlignment=Enum.TextXAlignment.Left})
            local active=true; task.spawn(function() while active and f.Parent do clock.Text=os.date("%H:%M:%S"); task.wait(1) end end)
            local o={}; function o:Destroy() active=false; f:Destroy() end; function o:Visible(v) f.Visible=v~=false end; return o
        end

        function Tab:AddColorPalette(C)
            C=C or {}; local colors=C.Colors or {Color3.fromRGB(160,55,245),Color3.fromRGB(50,140,255),Color3.fromRGB(55,220,150),Color3.fromRGB(255,80,120),Color3.fromRGB(255,170,60)}
            local f=Create("Frame",Container,{Name="LyraColorPalette",Size=UDim2.new(1,-8,0,48),BackgroundColor3=Theme["Color Hub 2"],BackgroundTransparency=.14,BorderSizePixel=0}); Make("Corner",f,UDim.new(0,9))
            Create("TextLabel",f,{Size=UDim2.new(1,-12,0,16),Position=UDim2.fromOffset(6,1),BackgroundTransparency=1,Text=tostring(C.Name or "Paleta"),TextColor3=Theme["Color Text"],Font=Enum.Font.GothamBold,TextSize=9,TextXAlignment=Enum.TextXAlignment.Left})
            for i,color in ipairs(colors) do local b=Create("TextButton",f,{Size=UDim2.fromOffset(24,22),Position=UDim2.fromOffset(8+(i-1)*30,21),BackgroundColor3=color,Text="",BorderSizePixel=0}); Make("Corner",b,UDim.new(0,6)); b.Activated:Connect(function() if C.Callback then task.spawn(C.Callback,color,i) end end) end
            local o={}; function o:Destroy() f:Destroy() end; function o:Visible(v) f.Visible=v~=false end; return o
        end

        function Tab:AddCommandButton(C)
            C=C or {}; local b=Create("TextButton",Container,{Name="LyraCommandButton",Size=UDim2.new(1,-8,0,42),BackgroundColor3=Theme["Color Hub 2"],BackgroundTransparency=.1,Text="",BorderSizePixel=0,AutoButtonColor=false}); Make("Corner",b,UDim.new(0,9)); local st=Instance.new("UIStroke"); st.Color=Theme["Color Theme"]; st.Transparency=.7; st.Parent=b
            Create("TextLabel",b,{Size=UDim2.new(1,-16,1,0),Position=UDim2.fromOffset(8,0),BackgroundTransparency=1,Text=tostring(C.Name or "Comando")..(C.Key and "  ["..C.Key.."]" or ""),TextColor3=Theme["Color Text"],Font=Enum.Font.GothamBold,TextSize=9,TextXAlignment=Enum.TextXAlignment.Left})
            local scale=Instance.new("UIScale"); scale.Parent=b; b.MouseEnter:Connect(function() TweenService:Create(scale,TweenInfo.new(.16,Enum.EasingStyle.Back,Enum.EasingDirection.Out),{Scale=1.03}):Play(); st.Transparency=.35 end); b.MouseLeave:Connect(function() TweenService:Create(scale,TweenInfo.new(.18),{Scale=1}):Play(); st.Transparency=.7 end); b.Activated:Connect(function() if C.Callback then task.spawn(C.Callback) end end)
            local o={}; function o:Destroy() b:Destroy() end; function o:Visible(v) b.Visible=v~=false end; return o
        end

        function Tab:AddQRPanel(C)
            C=C or {}; local f=Create("Frame",Container,{Name="LyraQRPanel",Size=UDim2.new(1,-8,0,100),BackgroundColor3=Theme["Color Hub 2"],BackgroundTransparency=.12,BorderSizePixel=0}); Make("Corner",f,UDim.new(0,9))
            local img=Create("ImageLabel",f,{Size=UDim2.fromOffset(80,80),Position=UDim2.fromOffset(10,10),BackgroundColor3=Theme["Color Element"],Image=tostring(C.Image or ""),ScaleType=Enum.ScaleType.Fit,BorderSizePixel=0}); Make("Corner",img,UDim.new(0,6))
            Create("TextLabel",f,{Size=UDim2.new(1,-108,1,-16),Position=UDim2.fromOffset(98,8),BackgroundTransparency=1,Text=tostring(C.Name or "QR Code"),TextColor3=Theme["Color Text"],Font=Enum.Font.GothamBold,TextSize=10,TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Left})
            local o={}; function o:SetImage(v) img.Image=tostring(v or "") end; function o:Destroy() f:Destroy() end; function o:Visible(v) f.Visible=v~=false end; return o
        end

        local function LyraHoverScale(control, scaleObject, stroke)
            if not control or not control:IsA("GuiObject") then return end
            control.MouseEnter:Connect(function()
                if scaleObject and scaleObject.Parent then
                    TweenService:Create(scaleObject,TweenInfo.new(0.18,Enum.EasingStyle.Back,Enum.EasingDirection.Out),{Scale=1.035}):Play()
                end
                if stroke then TweenService:Create(stroke,TweenInfo.new(0.16),{Transparency=0.32}):Play() end
            end)
            control.MouseLeave:Connect(function()
                if scaleObject and scaleObject.Parent then
                    TweenService:Create(scaleObject,TweenInfo.new(0.2,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{Scale=1}):Play()
                end
                if stroke then TweenService:Create(stroke,TweenInfo.new(0.18),{Transparency=0.72}):Play() end
            end)
            control.InputBegan:Connect(function(input)
                if input.UserInputType==Enum.UserInputType.MouseButton1 or input.UserInputType==Enum.UserInputType.Touch then
                    if scaleObject and scaleObject.Parent then TweenService:Create(scaleObject,TweenInfo.new(0.08,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{Scale=0.965}):Play() end
                end
            end)
            control.InputEnded:Connect(function(input)
                if input.UserInputType==Enum.UserInputType.MouseButton1 or input.UserInputType==Enum.UserInputType.Touch then
                    if scaleObject and scaleObject.Parent then TweenService:Create(scaleObject,TweenInfo.new(0.2,Enum.EasingStyle.Back,Enum.EasingDirection.Out),{Scale=1.025}):Play() end
                end
            end)
        end

        function Tab:AddRichButton(C)
            C=C or {}
            local f=Create("TextButton",Container,{Name="LyraRichButton",Size=UDim2.new(1,-8,0,58),BackgroundColor3=Theme["Color Hub 2"],BackgroundTransparency=0.08,Text="",AutoButtonColor=false,BorderSizePixel=0})
            Make("Corner",f,UDim.new(0,11))
            local st=Instance.new("UIStroke"); st.Color=Theme["Color Theme"]; st.Transparency=.72; st.Thickness=1; st.Parent=f
            local scale=Instance.new("UIScale"); scale.Scale=1; scale.Parent=f; LyraHoverScale(f,scale,st)
            local icon=Create("TextLabel",f,{Size=UDim2.fromOffset(32,32),Position=UDim2.fromOffset(9,13),BackgroundColor3=Theme["Color Element"],Text=tostring(C.Icon or "✦"),TextColor3=Theme["Color Theme"],Font=Enum.Font.GothamBold,TextSize=12,BorderSizePixel=0})
            Make("Corner",icon,UDim.new(0,8))
            Create("TextLabel",f,{Size=UDim2.new(1,-52,0,20),Position=UDim2.fromOffset(48,8),BackgroundTransparency=1,Text=tostring(C.Title or C.Name or "Botão"),TextColor3=Theme["Color Text"],Font=Enum.Font.GothamBold,TextSize=10,TextXAlignment=Enum.TextXAlignment.Left})
            Create("TextLabel",f,{Size=UDim2.new(1,-52,0,24),Position=UDim2.fromOffset(48,29),BackgroundTransparency=1,Text=tostring(C.Description or ""),TextColor3=Theme["Color Dark Text"],Font=Enum.Font.Gotham,TextSize=8,TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Left})
            f.Activated:Connect(function() if C.Callback then task.spawn(C.Callback) end end)
            local o={}; function o:SetTitle(v) f:FindFirstChildWhichIsA("TextLabel").Text=tostring(v) end; function o:Destroy() f:Destroy() end; function o:Visible(v) f.Visible=v~=false end; return o
        end

        function Tab:AddAccordion(C)
            C=C or {}; local open=C.Open==true
            local f=Create("Frame",Container,{Name="LyraAccordion",Size=UDim2.new(1,-8,0,42),BackgroundColor3=Theme["Color Hub 2"],BackgroundTransparency=.1,BorderSizePixel=0,ClipsDescendants=true}); Make("Corner",f,UDim.new(0,9))
            local head=Create("TextButton",f,{Size=UDim2.new(1,0,0,38),BackgroundTransparency=1,Text=tostring(C.Title or "Painel").."   "..(open and "⌄" or "›"),TextColor3=Theme["Color Text"],Font=Enum.Font.GothamBold,TextSize=10,AutoButtonColor=false})
            local body=Create("TextLabel",f,{Size=UDim2.new(1,-16,0,48),Position=UDim2.fromOffset(8,40),BackgroundTransparency=1,Text=tostring(C.Content or C.Description or ""),TextColor3=Theme["Color Dark Text"],Font=Enum.Font.Gotham,TextSize=9,TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Left,TextYAlignment=Enum.TextYAlignment.Top})
            local function set(v) open=v; head.Text=tostring(C.Title or "Painel").."   "..(open and "⌄" or "›"); TweenService:Create(f,TweenInfo.new(.22,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{Size=UDim2.new(1,-8,0,open and 94 or 42)}):Play(); body.Visible=open end
            set(open); head.Activated:Connect(function() set(not open) end)
            local o={}; function o:SetContent(v) body.Text=tostring(v) end; function o:Open() set(true) end; function o:Close() set(false) end; function o:Destroy() f:Destroy() end; function o:Visible(v) f.Visible=v~=false end; return o
        end

        function Tab:AddExpandableCard(C)
            C=C or {}; local expanded=false
            local f=Create("Frame",Container,{Name="LyraExpandableCard",Size=UDim2.new(1,-8,0,48),BackgroundColor3=Theme["Color Hub 2"],BackgroundTransparency=.1,BorderSizePixel=0,ClipsDescendants=true}); Make("Corner",f,UDim.new(0,10))
            local b=Create("TextButton",f,{Size=UDim2.new(1,0,0,44),BackgroundTransparency=1,Text=tostring(C.Title or "Card").."  +" ,TextColor3=Theme["Color Text"],Font=Enum.Font.GothamBold,TextSize=10,AutoButtonColor=false})
            local detail=Create("TextLabel",f,{Size=UDim2.new(1,-16,0,58),Position=UDim2.fromOffset(8,46),BackgroundTransparency=1,Text=tostring(C.Content or C.Description or ""),TextColor3=Theme["Color Dark Text"],Font=Enum.Font.Gotham,TextSize=9,TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Left,TextYAlignment=Enum.TextYAlignment.Top})
            b.Activated:Connect(function() expanded=not expanded; b.Text=tostring(C.Title or "Card")..(expanded and "  −" or "  +"); TweenService:Create(f,TweenInfo.new(.22,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{Size=UDim2.new(1,-8,0,expanded and 108 or 48)}):Play(); detail.Visible=expanded end)
            local o={}; function o:SetContent(v) detail.Text=tostring(v) end; function o:Destroy() f:Destroy() end; function o:Visible(v) f.Visible=v~=false end; return o
        end

        function Tab:AddSegmentedTabs(C)
            C=C or {}; local options=C.Options or {"A","B"}; local selected=C.Default or options[1]
            local f=Create("Frame",Container,{Name="LyraSegmentedTabs",Size=UDim2.new(1,-8,0,38),BackgroundColor3=Theme["Color Hub 2"],BackgroundTransparency=.1,BorderSizePixel=0}); Make("Corner",f,UDim.new(0,9))
            local buttons={}
            for i,v in ipairs(options) do
                local b=Create("TextButton",f,{Size=UDim.new(1/#options,-4,1,-6),Position=UDim.new((i-1)/#options,2,0,3),BackgroundColor3=v==selected and Theme["Color Theme"] or Theme["Color Element"],BackgroundTransparency=v==selected and .08 or .6,Text=tostring(v),TextColor3=Theme["Color Text"],Font=Enum.Font.GothamBold,TextSize=9,BorderSizePixel=0,AutoButtonColor=false}); Make("Corner",b,UDim.new(0,7)); buttons[i]=b
                b.Activated:Connect(function() selected=v; for j,x in ipairs(buttons) do x.BackgroundColor3=options[j]==selected and Theme["Color Theme"] or Theme["Color Element"]; x.BackgroundTransparency=options[j]==selected and .08 or .6 end; if C.Callback then task.spawn(C.Callback,v,i) end end)
            end
            local o={}; function o:Get() return selected end; function o:Set(v) for i,x in ipairs(options) do if x==v then buttons[i]:Activate(); return end end end; function o:Destroy() f:Destroy() end; function o:Visible(v) f.Visible=v~=false end; return o
        end

        function Tab:AddNotificationBanner(C)
            C=C or {}; local f=Create("Frame",Container,{Name="LyraNotificationBanner",Size=UDim2.new(1,-8,0,48),BackgroundColor3=Theme["Color Hub 2"],BackgroundTransparency=.08,BorderSizePixel=0}); Make("Corner",f,UDim.new(0,10))
            local st=Instance.new("UIStroke"); st.Color=Theme["Color Theme"]; st.Transparency=.6; st.Parent=f
            Create("TextLabel",f,{Size=UDim2.new(1,-16,0,18),Position=UDim2.fromOffset(8,5),BackgroundTransparency=1,Text=tostring(C.Title or "Aviso"),TextColor3=Theme["Color Text"],Font=Enum.Font.GothamBold,TextSize=9,TextXAlignment=Enum.TextXAlignment.Left})
            local msg=Create("TextLabel",f,{Size=UDim2.new(1,-16,0,20),Position=UDim2.fromOffset(8,24),BackgroundTransparency=1,Text=tostring(C.Message or C.Description or ""),TextColor3=Theme["Color Dark Text"],Font=Enum.Font.Gotham,TextSize=8,TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Left})
            local o={}; function o:SetMessage(v) msg.Text=tostring(v) end; function o:SetTitle(v) f:FindFirstChildWhichIsA("TextLabel").Text=tostring(v) end; function o:Destroy() f:Destroy() end; function o:Visible(v) f.Visible=v~=false end; return o
        end

        function Tab:AddDock(C)
            C=C or {}; local items=C.Items or {}; local f=Create("Frame",Container,{Name="LyraDock",Size=UDim2.new(1,-8,0,46),BackgroundColor3=Theme["Color Hub 2"],BackgroundTransparency=.12,BorderSizePixel=0}); Make("Corner",f,UDim.new(0,12))
            local layout=Instance.new("UIListLayout"); layout.FillDirection=Enum.FillDirection.Horizontal; layout.HorizontalAlignment=Enum.HorizontalAlignment.Center; layout.VerticalAlignment=Enum.VerticalAlignment.Center; layout.Padding=UDim.new(0,5); layout.Parent=f
            local buttons={}
            for i,item in ipairs(items) do local b=Create("TextButton",f,{Size=UDim2.fromOffset(36,34),BackgroundColor3=Theme["Color Element"],BackgroundTransparency=.15,Text=tostring(item.Icon or item.Name or i),TextColor3=Theme["Color Text"],Font=Enum.Font.GothamBold,TextSize=11,BorderSizePixel=0,AutoButtonColor=false}); Make("Corner",b,UDim.new(0,8)); local sc=Instance.new("UIScale"); sc.Parent=b; LyraHoverScale(b,sc); buttons[i]=b; b.Activated:Connect(function() if C.Callback then task.spawn(C.Callback,item,i) elseif item.Callback then task.spawn(item.Callback) end end) end
            local o={}; function o:Destroy() f:Destroy() end; function o:Visible(v) f.Visible=v~=false end; return o
        end

        function Tab:AddGradientCard(C)
            C=C or {}; local f=Create("Frame",Container,{Name="LyraGradientCard",Size=UDim2.new(1,-8,0,50),BackgroundColor3=Theme["Color Theme"],BackgroundTransparency=.05,BorderSizePixel=0}); Make("Corner",f,UDim.new(0,10))
            local g=Instance.new("UIGradient"); g.Color=C.Color or ColorSequence.new(Theme["Color Theme"],Theme["Color Hub 2"]); g.Rotation=tonumber(C.Rotation) or 0; g.Parent=f
            Create("TextLabel",f,{Size=UDim2.new(1,-16,1,0),Position=UDim2.fromOffset(8,0),BackgroundTransparency=1,Text=tostring(C.Title or "Gradient"),TextColor3=Theme["Color Text"],Font=Enum.Font.GothamBold,TextSize=10,TextXAlignment=Enum.TextXAlignment.Left})
            local o={}; function o:SetColors(a,b) g.Color=ColorSequence.new(a,b) end; function o:Destroy() f:Destroy() end; function o:Visible(v) f.Visible=v~=false end; return o
        end

        function Tab:AddHotkeyList(C)
            C=C or {}; local keys=C.Keys or {}; local f=Create("Frame",Container,{Name="LyraHotkeyList",Size=UDim2.new(1,-8,0,math.clamp(#keys*26+8,30,160)),BackgroundColor3=Theme["Color Hub 2"],BackgroundTransparency=.12,BorderSizePixel=0}); Make("Corner",f,UDim.new(0,9))
            for i,item in ipairs(keys) do Create("TextLabel",f,{Size=UDim2.new(1,-14,0,22),Position=UDim2.fromOffset(7,(i-1)*24+4),BackgroundTransparency=1,Text=tostring(item.Name or item[1] or "Ação").."     "..tostring(item.Key or item[2] or "—"),TextColor3=Theme["Color Text"],Font=Enum.Font.Gotham,TextSize=8,TextXAlignment=Enum.TextXAlignment.Left}) end
            local o={}; function o:Destroy() f:Destroy() end; function o:Visible(v) f.Visible=v~=false end; return o
        end

        function Tab:AddAvatarGroup(C)
            C=C or {}; local avatars=C.Avatars or {}; local f=Create("Frame",Container,{Name="LyraAvatarGroup",Size=UDim2.new(1,-8,0,48),BackgroundTransparency=1})
            for i,item in ipairs(avatars) do local img=Create("ImageLabel",f,{Size=UDim2.fromOffset(36,36),Position=UDim2.fromOffset((i-1)*26,6),BackgroundColor3=Theme["Color Element"],Image=tostring(item.Image or item[1] or ""),ScaleType=Enum.ScaleType.Crop,BorderSizePixel=0}); Make("Corner",img,UDim.new(1,0)); local stroke=Instance.new("UIStroke"); stroke.Color=Theme["Color Theme"]; stroke.Thickness=1.2; stroke.Parent=img end
            local o={}; function o:Destroy() f:Destroy() end; function o:Visible(v) f.Visible=v~=false end; return o
        end

        function Tab:AddTreeView(C)
            C=C or {}; local nodes=C.Nodes or {}; local f=Create("Frame",Container,{Name="LyraTreeView",Size=UDim2.new(1,-8,0,math.clamp(#nodes*28+8,36,180)),BackgroundColor3=Theme["Color Hub 2"],BackgroundTransparency=.12,BorderSizePixel=0}); Make("Corner",f,UDim.new(0,9))
            for i,node in ipairs(nodes) do local b=Create("TextButton",f,{Size=UDim2.new(1,-12,0,24),Position=UDim2.fromOffset(6,(i-1)*26+4),BackgroundColor3=Theme["Color Element"],BackgroundTransparency=.4,Text=tostring(node.Name or node[1] or "Item"),TextColor3=Theme["Color Text"],Font=Enum.Font.Gotham,TextSize=8,TextXAlignment=Enum.TextXAlignment.Left,BorderSizePixel=0,AutoButtonColor=false}); Make("Corner",b,UDim.new(0,5)); b.Activated:Connect(function() if C.Callback then task.spawn(C.Callback,node,i) end end) end
            local o={}; function o:Destroy() f:Destroy() end; function o:Visible(v) f.Visible=v~=false end; return o
        end

        if not ThemeStudioCreated and Configs.ThemeStudio ~= false and TName ~= "Lyra Studio" and BuildThemeStudio then
            ThemeStudioCreated = true
            task.defer(BuildThemeStudio)
        end

        return Tab

    end

    CloseButton.Activated:Connect(Window.CloseBtn)

    MinimizeButton.Activated:Connect(Window.MinimizeBtn)

    LyraSliderFlexEnabled = true
    LyraSliderFlexAngle = 4.5
    LyraSliderFlexScale = 1.025
    LyraTouchFeedbackEnabled = true
    LyraSmoothMotionEnabled = true
    BuildThemeStudio = function()
        local studio = Window:MakeTab({"Lyra Studio", "rbxassetid://6031075938"})
        if studio._Internal then Window._StudioGroup(studio._Internal.Button, 999) end -- grupo "Studio", no fim da lista
        studio.SilentNotices = true -- [Lyra Plus] sem avisos ao mexer nas configurações

        local fontItems = {}
        for _, item in ipairs(Enum.Font:GetEnumItems()) do
            if item.Name ~= "Arcade" then
                table.insert(fontItems, item.Name)
            end
        end
        table.sort(fontItems)
        local arcadeIndex = math.clamp(math.floor((math.min(#fontItems + 1, 50) + 1) / 2), 1, 50)
        while #fontItems > 49 do table.remove(fontItems) end
        table.insert(fontItems, arcadeIndex, "Arcade")
        while #fontItems < 50 do
            table.insert(fontItems, "Gotham")
        end

        local selectedFont = Enum.Font.Gotham
        local pendingFontName = "Gotham"
        local fontConnection
        local function applyFont(fontName)
            local ok, fontValue = pcall(function() return Enum.Font[fontName] end)
            if not ok or not fontValue then return false end
            selectedFont = fontValue
            pendingFontName = fontName
            local function applyToObject(obj)
                if obj:IsA("TextLabel") or obj:IsA("TextButton") or obj:IsA("TextBox") then
                    pcall(function() obj.Font = selectedFont end)
                end
            end
            if MainFrame and MainFrame.Parent then
                for _, obj in ipairs(MainFrame:GetDescendants()) do
                    applyToObject(obj)
                end
                if fontConnection then fontConnection:Disconnect() end
                fontConnection = MainFrame.DescendantAdded:Connect(function(obj)
                    task.defer(applyToObject, obj)
                end)
            end
            return true
        end

        studio:AddSection({"APARÊNCIA • TEMAS"})
        studio:AddDropdown({
            Name = "Tema predefinido",
            Options = (function()
                local names = {}
                for name in pairs(redzlib.Themes) do table.insert(names, name) end
                table.sort(names)
                return names
            end)(),
            Default = redzlib.Save.Theme or "Cyberpunk",
            Callback = function(value)
                if redzlib.Themes[value] then redzlib:SetTheme(value) end
            end
        })

        studio:AddSection({"THEME CREATOR • COR PERSONALIZADA"})
        -- [Lyra Plus] começa na cor do tema atual e não aplica nada enquanto a aba é montada
        -- (antes os sliders começavam em roxo e repintavam a UI toda ao abrir)
        local accentReady = false
        local startAccent = Theme["Color Theme"]
        studio:AddColorPicker({
            Name = "Cor principal",
            Default = startAccent,
            Callback = function(color) if accentReady then redzlib:SetAccentColor(color) end end
        })
        local r, g, b = math.floor(startAccent.R * 255 + 0.5), math.floor(startAccent.G * 255 + 0.5), math.floor(startAccent.B * 255 + 0.5)
        local function applyAccent()
            if accentReady then redzlib:SetAccentColor(Color3.fromRGB(r, g, b)) end
        end
        studio:AddSlider({Name = "Vermelho (R)", Min = 0, Max = 255, Increase = 1, Default = r, Callback = function(v) r = math.floor(v); applyAccent() end})
        studio:AddSlider({Name = "Verde (G)", Min = 0, Max = 255, Increase = 1, Default = g, Callback = function(v) g = math.floor(v); applyAccent() end})
        studio:AddSlider({Name = "Azul (B)", Min = 0, Max = 255, Increase = 1, Default = b, Callback = function(v) b = math.floor(v); applyAccent() end})
        studio:AddToggle({Name = "Sincronizar bordas neon com a cor principal", Default = true, Callback = function(enabled)
            if redzlib.ThemeStudio then redzlib.ThemeStudio.NeonSyncEnabled = enabled end
            if enabled and accentReady then redzlib:SetAccentColor(Theme["Color Theme"]) end
        end})
        accentReady = true

        studio:AddSection({"FONT STUDIO • 50 FONTES"})
        studio:AddDropdown({
            Name = "Selecionar fonte",
            Options = fontItems,
            Default = "Gotham",
            Callback = function(value)
                pendingFontName = tostring(value)
            end
        })
        studio:AddButton({Name = "Aplicar fonte selecionada", Callback = function()
            if not applyFont(pendingFontName) then
            end
        end})
        studio:AddButton({Name = "Restaurar fonte original", Callback = function()
            pendingFontName = "Gotham"
            applyFont("Gotham")
        end})

        studio:AddSection({"UI DESIGNER • INTERFACE"})
        studio:AddSlider({Name = "Transparência da janela", Min = 0, Max = 0.7, Increase = 0.01, Default = 0.3, Callback = function(v)
            if MainFrame and MainFrame.Parent then MainFrame.BackgroundTransparency = math.clamp(v, 0, 0.7) end
        end})
        studio:AddSlider({Name = "Transparência do fundo", Min = 0, Max = 0.35, Increase = 0.01, Default = 0.07, Callback = function(v)
            if BackgroundImage and BackgroundImage.Parent then BackgroundImage.ImageTransparency = math.clamp(v, 0, 0.35) end
        end})
        studio:AddSlider({Name = "Espessura da borda principal", Min = 1, Max = 8, Increase = 0.5, Default = 6.5, Callback = function(v)
            if MainNeonGlow and MainNeonGlow.Parent then MainNeonGlow.Thickness = v end
        end})
        studio:AddSlider({Name = "Transparência da borda", Min = 0, Max = 1, Increase = 0.05, Default = 0.56, Callback = function(v)
            if MainNeonGlow and MainNeonGlow.Parent then MainNeonGlow.Transparency = v end
        end})
        studio:AddToggle({Name = "Borda neon", Default = true, Callback = function(enabled)
            if MainNeonGlow and MainNeonGlow.Parent then MainNeonGlow.Enabled = enabled end
        end})
        studio:AddSlider({Name = "Escala da interface", Min = 300, Max = 900, Increase = 10, Default = 450, Callback = function(v)
            pcall(function() redzlib:SetScale(v) end)
        end})

        studio:AddSection({"NOTIFICATION STUDIO • FEEDBACK"})
        studio:AddToggle({Name = "Feedback visual de toque", Default = true, Callback = function(enabled)
            LyraTouchFeedbackEnabled = enabled
        end})
        studio:AddToggle({Name = "Transições suaves", Default = true, Callback = function(enabled)
            LyraSmoothMotionEnabled = enabled
        end})
        studio:AddToggle({Name = "Reduzir movimento", Default = false, Callback = function(enabled)
            LyraParticlesEnabled = not enabled
            for _, particle in ipairs(LyraParticles) do
                if particle and particle.Parent then particle.Visible = not enabled end
            end
            LyraShineInterval = enabled and 8 or 3
        end})

        studio:AddSection({"ANIMATION STUDIO • MOVIMENTO"})
        studio:AddToggle({Name = "Animações da interface", Default = true, Callback = function(enabled)
            LyraSmoothMotionEnabled = enabled
        end})
        studio:AddSlider({Name = "Velocidade dos efeitos (segundos)", Min = 1, Max = 8, Increase = 0.5, Default = 3, Callback = function(v)
            LyraShineInterval = math.clamp(v, 1, 8)
        end})
        studio:AddSlider({Name = "Intensidade do neon", Min = 0, Max = 100, Increase = 1, Default = 44, Callback = function(v)
            if MainNeonGlow and MainNeonGlow.Parent then MainNeonGlow.Transparency = 1 - math.clamp(v / 100, 0, 1) end
        end})

        studio:AddSection({"BACKGROUND STUDIO • PLANOS DE FUNDO"})
        studio:AddToggle({Name = "Modo Glass", Default = true, Callback = function(enabled)
            if MainFrame and MainFrame.Parent then MainFrame.BackgroundTransparency = enabled and 0.3 or 0 end
            if BackgroundImage and BackgroundImage.Parent then BackgroundImage.ImageTransparency = enabled and 0.07 or 0.28 end
        end})
        studio:AddToggle({Name = "Partículas cósmicas", Default = true, Callback = function(enabled)
            LyraParticlesEnabled = enabled
            for _, particle in ipairs(LyraParticles) do
                if particle and particle.Parent then particle.Visible = enabled end
            end
        end})

        studio:AddSection({"EFFECTS STUDIO • EFEITOS"})
        studio:AddToggle({Name = "Brilho da borda", Default = true, Callback = function(enabled)
            if MainNeonGlow and MainNeonGlow.Parent then MainNeonGlow.Enabled = enabled end
        end})
        studio:AddSlider({Name = "Intensidade de partículas", Min = 0, Max = 100, Increase = 1, Default = 65, Callback = function(v)
            if LyraThemeStudio then
                LyraThemeStudio:SetNeonIntensity(v / 100)
            end
        end})

        studio:AddSection({"WIDGET CREATOR • INDICADORES"})
        studio:AddParagraph({"Widgets disponíveis", "Use os indicadores nativos da library. Esta área fica reservada para widgets adicionais sem criar objetos duplicados na tela."})
        studio:AddToggle({Name = "Indicadores visuais da interface", Default = true, Callback = function(enabled)
            if MainNeonGlow and MainNeonGlow.Parent then MainNeonGlow.Enabled = enabled end
        end})

        studio:AddSection({"ICON STUDIO • ÍCONES"})
        studio:AddSlider({Name = "Tamanho dos ícones", Min = 0.75, Max = 1.5, Increase = 0.05, Default = 1, Callback = function(v)
            if MainFrame and MainFrame.Parent then
                for _, obj in ipairs(MainFrame:GetDescendants()) do
                    if obj:IsA("ImageLabel") or obj:IsA("ImageButton") then
                        if not obj:GetAttribute("LyraOriginalIconSize") then
                            obj:SetAttribute("LyraOriginalIconSize", obj.Size.X.Offset)
                        end
                        local original = obj:GetAttribute("LyraOriginalIconSize")
                        if original and original > 0 then
                            obj.Size = UDim2.new(obj.Size.X.Scale, original * v, obj.Size.Y.Scale, obj.Size.Y.Offset)
                        end
                    end
                end
            end
        end})

        studio:AddSection({"LAYOUT STUDIO • ORGANIZAÇÃO"})
        studio:AddToggle({Name = "Flex direcional dos sliders", Default = true, Callback = function(enabled)
            LyraSliderFlexEnabled = enabled
        end})
        studio:AddSlider({Name = "Curvatura do slider", Min = 1, Max = 10, Increase = 0.5, Default = 4.5, Callback = function(v)
            LyraSliderFlexAngle = math.clamp(v, 1, 10)
        end})
        studio:AddSlider({Name = "Escala ao arrastar", Min = 1, Max = 1.08, Increase = 0.01, Default = 1.025, Callback = function(v)
            LyraSliderFlexScale = math.clamp(v, 1, 1.08)
        end})

        studio:AddSection({"SOUND STUDIO • ÁUDIO"})
        local SoundService = game:GetService("SoundService")
        local LyraUISound = SoundService:FindFirstChild("LyraStudioUISound")
        if not LyraUISound then
            LyraUISound = Instance.new("Sound")
            LyraUISound.Name = "LyraStudioUISound"
            LyraUISound.Volume = 0.35
            LyraUISound.Parent = SoundService
        end
        local uiSoundEnabled = false
        local uiSoundId = ""
        local function playLyraUISound()
            if not uiSoundEnabled or uiSoundId == "" then return end
            pcall(function()
                LyraUISound:Stop()
                LyraUISound.SoundId = uiSoundId
                LyraUISound:Play()
            end)
        end
        studio:AddParagraph({"Sons dos botões", "Ative os efeitos sonoros para ouvir um clique ao pressionar botões da interface. Insira um ID de áudio do Roblox para usar o som escolhido."})
        studio:AddTextBox({
            Name = "ID do som (Roblox)",
            Default = "",
            PlaceholderText = "Exemplo: 1234567890",
            ClearText = false,
            Callback = function(value)
                local digits = tostring(value):match("%d+")
                if digits then
                    uiSoundId = "rbxassetid://" .. digits
                    LyraUISound.SoundId = uiSoundId
                else
                    uiSoundId = ""
                end
            end
        })
        -- [Lyra Plus] sons prontos
        local SoundPresets = {
            {"Bolha (Lyra)", "124993589864467"},
            {"Aba (Lyra)", "91801136390869"},
            {"Clique clássico", "12221967"},
            {"Clique UI", "6895079853"},
            {"Clique suave", "6042053626"},
            {"Clique seco", "153713342"},
            {"Whoosh", "5153954203"}
        }
        local soundNames, soundById = {}, {}
        for _, item in ipairs(SoundPresets) do table.insert(soundNames, item[1]); soundById[item[1]] = item[2] end
        studio:AddDropdown({Name = "Som pronto", Desc = "Toca uma prévia ao escolher", Options = soundNames, Flag = "LyraStudio_SoundPreset", Callback = function(v)
            local id = type(v) == "string" and soundById[v]
            if not id then return end
            uiSoundId = "rbxassetid://" .. id
            pcall(function()
                LyraUISound:Stop()
                LyraUISound.SoundId = uiSoundId
                LyraUISound:Play()
            end)
        end})
        studio:AddToggle({Name = "Ativar sons da interface", Default = false, Callback = function(enabled)
            uiSoundEnabled = enabled
            if not enabled then pcall(function() LyraUISound:Stop() end) end
        end})
        studio:AddSlider({Name = "Volume dos sons", Min = 0, Max = 1, Increase = 0.05, Default = 0.35, Callback = function(value)
            LyraUISound.Volume = math.clamp(value, 0, 1)
        end})
        studio:AddButton({Name = "Testar som", Callback = function()
            if uiSoundId == "" then
                return
            end
            local wasEnabled = uiSoundEnabled
            uiSoundEnabled = true
            playLyraUISound()
            uiSoundEnabled = wasEnabled
        end})
        local function bindUISound(button)
            if not button:IsA("TextButton") and not button:IsA("ImageButton") then return end
            if button:GetAttribute("LyraSoundBound") then return end
            button:SetAttribute("LyraSoundBound", true)
            button.Activated:Connect(playLyraUISound)
        end
        if MainFrame and MainFrame.Parent then
            for _, obj in ipairs(MainFrame:GetDescendants()) do bindUISound(obj) end
            MainFrame.DescendantAdded:Connect(function(obj)
                task.defer(bindUISound, obj)
            end)
        end

        studio:AddSection({"CURSOR STUDIO • CURSOR"})
        studio:AddParagraph({"Personalização do cursor", "As opções de cursor dependem do suporte do dispositivo e do executor. A library mantém o cursor padrão para não interferir nos controles de toque."})

        studio:AddSection({"PRESET MANAGER • CONFIGURAÇÕES"})
        studio:AddButton({Name = "Salvar configurações visuais", Callback = function()
            local config = {
                Theme = redzlib.Save.Theme or "Cyberpunk",
                Accent = {r, g, b},
                Font = selectedFont.Name,
                ShineInterval = LyraShineInterval,
                Particles = LyraParticlesEnabled,
                SmoothMotion = LyraSmoothMotionEnabled
            }
            SaveJson("LyraStudioConfig.json", config)
        end})
        studio:AddButton({Name = "Copiar HEX da cor atual", Callback = function()
            local c = Theme["Color Theme"]
            local hex = string.format("#%02X%02X%02X", math.round(c.R * 255), math.round(c.G * 255), math.round(c.B * 255))
            if setclipboard then pcall(setclipboard, hex) end
        end})
        studio:AddButton({Name = "Tema aleatório", Callback = function()
            r, g, b = math.random(45, 255), math.random(45, 255), math.random(45, 255)
            applyAccent()
        end})

        studio:AddSection({"DESEMPENHO • OTIMIZAÇÃO"})
        studio:AddToggle({Name = "Modo desempenho", Default = false, Callback = function(enabled)
            LyraParticlesEnabled = not enabled
            for _, particle in ipairs(LyraParticles) do
                if particle and particle.Parent then particle.Visible = not enabled end
            end
            if MainNeonGlow and MainNeonGlow.Parent then
                MainNeonGlow.Transparency = enabled and 0.82 or 0.56
            end
        end})
        -- [Lyra Plus] mais personalização no Lyra Studio
        if type(Window._LyraStudioExtras) == "function" then
            local ok, err = pcall(Window._LyraStudioExtras, studio)
            if not ok then warn("[Lyra Plus] Lyra Studio extras: " .. tostring(err)) end
        end
    end

    -- [Lyra Plus] Referências internas usadas pelas funções novas (Window:SetTitle, Search, etc.)
    Window._Internal = {
        MainFrame = MainFrame, Title = Title, TitleIcon = LyraTitleIcon, TopBar = TopBar,
        MainScroll = MainScroll, Containers = Containers, ButtonsFolder = ButtonsFolder,
        ResizeHandle = ControlSize1, TabResizeHandle = ControlSize2, CloseButton = CloseButton,
        MinimizeButton = MinimizeButton, IsMobile = IsMobile, DropdownHolder = DropdownHolder,
        IsMinimized = function() return minimized end, IntroScale = WindowIntroScale,
        SetTabsCompact = function(value)
            TabsCompact = value
            ControlSize2.Visible = not value
            local width = value and 54 or ControlSize2.Position.X.Offset
            MainScroll.Size = UDim2.new(0, width, MainScroll.Size.Y.Scale, MainScroll.Size.Y.Offset)
            Containers.Size = UDim2.new(1, -width, 1, -TopBar.Size.Y.Offset)
            Containers.Position = UDim2.new(0, width, 0, TopBar.Size.Y.Offset)
            if GlassTab and GlassTab.Parent and Glass then GlassToken = GlassToken + 1; RestGlass(GlassTab) end
        end
    }
    Window.Main = MainFrame

    return Window

end

redzlib.V18 = {
    Version = "18.0.0-Evolution",
    Modules = {}, Services = {}, Tasks = {}, Diagnostics = {},
    Components = {}, ComponentStates = {}, Variants = {}, Slots = {},
    MotionQueue = {}, ActiveMotions = {}, Blueprints = {}, Snapshots = {},
    Settings = {Performance = "Balanced", ReducedMotion = false, MotionScale = 1, VisualEffects = true},
    Counters = {Tasks = 0, Components = 0, Motions = 0, Errors = 0}
}
local V18 = redzlib.V18

function redzlib:RegisterV18Module(name, module)
    if type(name) ~= "string" or name == "" or type(module) ~= "table" then return false end
    if V18.Modules[name] then return false, "Module already registered" end
    V18.Modules[name] = {API = module, State = "Registered", RegisteredAt = os.clock()}
    return true
end
function redzlib:GetV18Module(name) return V18.Modules[name] and V18.Modules[name].API end
function redzlib:SetV18ModuleState(name, state)
    local item = V18.Modules[name]
    if not item or not ({Registered=true, Ready=true, Paused=true, Failed=true, Destroyed=true})[state] then return false end
    item.State, item.UpdatedAt = state, os.clock(); return true
end
function redzlib:GetV18Modules()
    local out = {}; for name, item in pairs(V18.Modules) do out[name] = {State=item.State, RegisteredAt=item.RegisteredAt, UpdatedAt=item.UpdatedAt} end; return out
end
function redzlib:V18Capabilities()
    return {Scheduler=true, ComponentStates=true, Variants=true, Slots=true, Motion=true, Snapshots=true, Blueprints=true, Diagnostics=true, LayoutAudit=true, ThemeCrossfade=true, ConfigMigration=true}
end
function redzlib:V18Log(level, message, details)
    local entry = {Time=os.clock(), Level=tostring(level or "Info"), Message=tostring(message), Details=details}
    table.insert(V18.Diagnostics, entry); if #V18.Diagnostics > 150 then table.remove(V18.Diagnostics, 1) end
    if level == "Error" then V18.Counters.Errors += 1 end
    return entry
end
function redzlib:GetV18Diagnostics() return table.clone(V18.Diagnostics) end
function redzlib:ClearV18Diagnostics() table.clear(V18.Diagnostics); return true end
function redzlib:GetV18Health()
    local failed, active = 0, 0
    for _, m in pairs(V18.Modules) do if m.State == "Failed" then failed += 1 elseif m.State == "Ready" then active += 1 end end
    return {Status = failed > 0 and "Warning" or "Healthy", Modules = #V18.Modules, ActiveModules = active, FailedModules = failed, Errors = V18.Counters.Errors}
end

function redzlib:V18Schedule(name, callback, ...)
    if type(callback) ~= "function" then return nil end
    local args = {...}; local taskInfo = {Name=name or "Task", Cancelled=false, State="Queued", CreatedAt=os.clock()}
    V18.Counters.Tasks += 1; taskInfo.Id = V18.Counters.Tasks; V18.Tasks[taskInfo.Id] = taskInfo
    taskInfo.Thread = task.spawn(function()
        if taskInfo.Cancelled then taskInfo.State="Cancelled"; return end
        taskInfo.State="Running"
        local ok, result = pcall(callback, table.unpack(args))
        taskInfo.State = ok and "Completed" or "Failed"; taskInfo.Result = ok and result or nil; taskInfo.Error = not ok and tostring(result) or nil; taskInfo.FinishedAt=os.clock()
        if not ok then redzlib:V18Log("Error", "Scheduled task failed", {Name=taskInfo.Name, Error=taskInfo.Error}) end
    end)
    return taskInfo
end
function redzlib:V18CancelTask(taskInfo)
    if type(taskInfo) ~= "table" then return false end
    taskInfo.Cancelled = true
    if taskInfo.Thread then pcall(task.cancel, taskInfo.Thread) end
    taskInfo.State="Cancelled"; return true
end
function redzlib:GetV18Tasks()
    local list={}; for id, t in pairs(V18.Tasks) do list[id]={Name=t.Name,State=t.State,CreatedAt=t.CreatedAt,FinishedAt=t.FinishedAt,Error=t.Error} end; return list
end

function redzlib:V18RegisterComponent(id, object, config)
    if id == nil or object == nil then return false end
    V18.Components[id] = {Object=object, Config=config or {}, RegisteredAt=os.clock(), State="Idle", Slots={}, Variant="Default"}
    V18.Counters.Components += 1; return true
end
function redzlib:V18UnregisterComponent(id)
    if not V18.Components[id] then return false end; V18.Components[id]=nil; V18.ComponentStates[id]=nil; return true
end
function redzlib:V18GetComponent(id) return V18.Components[id] end
function redzlib:V18SetComponentState(id, state, allowed)
    local c=V18.Components[id]; if not c then return false, "Unknown component" end
    if type(allowed)=="table" then local valid=false; for _,s in ipairs(allowed) do if s==state then valid=true; break end end; if not valid then return false,"State rejected" end end
    c.State=state; c.StateUpdatedAt=os.clock(); V18.ComponentStates[id]=state; return true
end
function redzlib:V18DefineVariants(id, variants)
    if id==nil or type(variants)~="table" then return false end; V18.Variants[id]=variants; return true
end
function redzlib:V18ApplyVariant(id, variantName)
    local c, variants=V18.Components[id], V18.Variants[id]; if not c or not variants or not variants[variantName] then return false end
    local props=variants[variantName]; local obj=c.Object
    if obj and obj.Parent then for property,value in pairs(props) do pcall(function() obj[property]=value end) end end
    c.Variant=variantName; return true
end
function redzlib:V18SetSlot(id, slotName, value)
    local c=V18.Components[id]; if not c or type(slotName)~="string" then return false end
    c.Slots[slotName]=value; V18.Slots[id]=c.Slots; return true
end
function redzlib:V18GetSlot(id, slotName)
    local c=V18.Components[id]; return c and c.Slots[slotName]
end
function redzlib:V18Compose(parentId, childIds)
    local parent=V18.Components[parentId]; if not parent or type(childIds)~="table" then return false end
    parent.Children=table.clone(childIds); return true
end
function redzlib:V18SetConstraints(id, constraints)
    local c=V18.Components[id]; if not c or type(constraints)~="table" then return false end
    c.Constraints=table.clone(constraints); return true
end
function redzlib:V18ComponentReport()
    local report={Total=0,Alive=0,Destroyed=0,States={},Variants={}}
    for id,c in pairs(V18.Components) do report.Total+=1; if c.Object and c.Object.Parent then report.Alive+=1 else report.Destroyed+=1 end; report.States[id]=c.State; report.Variants[id]=c.Variant end
    return report
end

V18.MotionPresets = {
    Smooth={Duration=0.24, Style=Enum.EasingStyle.Quad, Direction=Enum.EasingDirection.Out},
    Snappy={Duration=0.14, Style=Enum.EasingStyle.Quart, Direction=Enum.EasingDirection.Out},
    Soft={Duration=0.38, Style=Enum.EasingStyle.Sine, Direction=Enum.EasingDirection.Out},
    Spring={Duration=0.34, Style=Enum.EasingStyle.Back, Direction=Enum.EasingDirection.Out},
    Linear={Duration=0.2, Style=Enum.EasingStyle.Linear, Direction=Enum.EasingDirection.Out}
}
function redzlib:V18SetMotionPreset(name)
    if not V18.MotionPresets[name] then return false end; V18.Settings.MotionPreset=name; return true
end
function redzlib:V18Tween(object, properties, config)
    if not object or type(properties)~="table" or V18.Settings.ReducedMotion then return nil end
    config=config or {}; local preset=V18.MotionPresets[config.Preset or V18.Settings.MotionPreset or "Smooth"] or V18.MotionPresets.Smooth
    local duration=math.max(0, tonumber(config.Duration) or preset.Duration) * (tonumber(V18.Settings.MotionScale) or 1)
    local info=TweenInfo.new(duration, config.Style or preset.Style, config.Direction or preset.Direction, config.RepeatCount or 0, config.Reverses or false, config.DelayTime or 0)
    local tween=TweenService:Create(object, info, properties); V18.Counters.Motions += 1; V18.ActiveMotions[V18.Counters.Motions]=tween
    tween:Play(); return tween
end
function redzlib:V18CancelMotion(tween)
    if tween then pcall(function() tween:Cancel() end); return true end; return false
end
function redzlib:V18Sequence(steps, config)
    if type(steps)~="table" then return nil end; config=config or {}
    return self:V18Schedule("MotionSequence", function()
        for _,step in ipairs(steps) do
            if type(step)=="function" then pcall(step)
            elseif type(step)=="table" and step.Object and step.Properties then
                local tw=redzlib:V18Tween(step.Object,step.Properties,step.Config); if tw then tw.Completed:Wait() end
            end
            if config.Delay and config.Delay>0 then task.wait(config.Delay) end
        end
    end)
end
function redzlib:V18QueueMotion(step)
    if type(step)~="table" then return false end; table.insert(V18.MotionQueue,step); return true
end
function redzlib:V18RunMotionQueue()
    local queue=table.clone(V18.MotionQueue); table.clear(V18.MotionQueue)
    return self:V18Sequence(queue)
end

function redzlib:V18SetEffectStack(object, stack)
    if not object or type(stack)~="table" then return false end
    local record={Object=object,Effects=table.clone(stack),AppliedAt=os.clock()}; V18.Services.EffectStack=V18.Services.EffectStack or {}; table.insert(V18.Services.EffectStack,record); return true
end
function redzlib:V18SetQuality(mode)
    if mode~="Performance" and mode~="Balanced" and mode~="Visual" then return false end
    V18.Settings.Performance=mode; V18.Settings.VisualEffects=mode~="Performance"; V18.Settings.ReducedMotion=mode=="Performance"; return true
end
function redzlib:V18SetMotionScale(scale)
    scale=tonumber(scale); if not scale then return false end; V18.Settings.MotionScale=math.clamp(scale,0,3); return true
end
function redzlib:V18SetReducedMotion(enabled) V18.Settings.ReducedMotion=enabled==true; return true end
function redzlib:V18GetSettings() return table.clone(V18.Settings) end

function redzlib:V18AuditGui(root)
    if not root then return {} end; local findings={Overlaps={},OutOfBounds={},MissingSize={},Objects=0}
    local viewport=workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize
    for _,obj in ipairs(root:GetDescendants()) do
        if obj:IsA("GuiObject") then
            findings.Objects+=1
            if obj.AbsoluteSize.X<=0 or obj.AbsoluteSize.Y<=0 then table.insert(findings.MissingSize,obj:GetFullName()) end
            if viewport and obj.AbsolutePosition.X+obj.AbsoluteSize.X>viewport.X+1 or viewport and obj.AbsolutePosition.Y+obj.AbsoluteSize.Y>viewport.Y+1 or obj.AbsolutePosition.X< -1 or obj.AbsolutePosition.Y< -1 then table.insert(findings.OutOfBounds,obj:GetFullName()) end
        end
    end
    return findings
end
function redzlib:V18AuditTheme()
    local results={Missing={},Theme=self.Save and self.Save.Theme or nil}
    local required={"Color Hub 1","Color Hub 2","Color Stroke","Color Theme","Color Text","Color Dark Text","Color Element","Color Element Stroke"}
    local current=Theme
    for _,key in ipairs(required) do if not current or current[key]==nil then table.insert(results.Missing,key) end end
    results.Valid=#results.Missing==0; return results
end

function redzlib:V18CreateSnapshot(name)
    local snapshot={Name=name or "Snapshot",CreatedAt=os.time(),V18Settings=table.clone(V18.Settings),VisualSettings=table.clone(self.VisualSettings or {}),Theme=self.Save and self.Save.Theme or nil}
    V18.Snapshots[snapshot.Name]=snapshot; return snapshot
end
function redzlib:V18RestoreSnapshot(snapshotOrName)
    local s=type(snapshotOrName)=="string" and V18.Snapshots[snapshotOrName] or snapshotOrName
    if type(s)~="table" then return false end
    if s.Theme and self.Themes[s.Theme] then self:SetTheme(s.Theme) end
    if type(s.V18Settings)=="table" then for k,v in pairs(s.V18Settings) do if V18.Settings[k]~=nil and type(V18.Settings[k])==type(v) then V18.Settings[k]=v end end end
    if type(s.VisualSettings)=="table" and self.VisualSettings then for k,v in pairs(s.VisualSettings) do if self.VisualSettings[k]~=nil and type(self.VisualSettings[k])==type(v) then self.VisualSettings[k]=v end end end
    return true
end
function redzlib:V18CreateBlueprint(name, data)
    if type(name)~="string" or type(data)~="table" then return false end
    V18.Blueprints[name]={Name=name,CreatedAt=os.time(),Data=table.clone(data),Version=V18.Version}; return true
end
function redzlib:V18GetBlueprint(name) return V18.Blueprints[name] end
function redzlib:V18ExportBlueprint(name)
    local blueprint=V18.Blueprints[name]; if not blueprint then return nil end
    local ok,result=pcall(function() return HttpService:JSONEncode(blueprint) end); return ok and result or nil
end
function redzlib:V18ImportBlueprint(json)
    local ok,data=pcall(function() return HttpService:JSONDecode(json) end); if not ok or type(data)~="table" or type(data.Name)~="string" then return false end
    V18.Blueprints[data.Name]=data; return true,data.Name
end
function redzlib:V18MigrateConfig(config, fromVersion)
    if type(config)~="table" then return nil,"Invalid config" end
    local migrated=table.clone(config); migrated.Version=V18.Version; migrated.MigratedFrom=fromVersion or config.Version or "Unknown"; migrated.MigratedAt=os.time(); return migrated
end
function redzlib:V18GetInfo()
    return {Version=V18.Version,ModuleCount=(function() local n=0; for _ in pairs(V18.Modules) do n+=1 end; return n end)(),ComponentCount=(function() local n=0; for _ in pairs(V18.Components) do n+=1 end; return n end)(),Health=self:GetV18Health(),Capabilities=self:V18Capabilities()}
end

redzlib.Evolution = V18

local V18Advanced = { Version="V18.1 Advanced Systems", Catalog={}, Data={}, History={}, Modules={}, Groups={}, Bindings={}, Hooks={}, Templates={}, Presets={}, Policies={}, Experiments={}, Sessions={}, Vault={}, Flags={}, Timeline={}, Warnings={}, Marketplace={}, Profiles={}, Blueprints={}, Motions={}, Owners={}, Health={}, Dependencies={}, maxHistory=250 }
redzlib.V18Advanced = V18Advanced
local function v18advClone(value) if type(value)~="table" then return value end; local ok,c=pcall(function() return table.clone(value) end); if ok then return c end; local out={}; for k,v in pairs(value) do out[k]=v end; return out end
local function v18advLog(kind,name,data) table.insert(V18Advanced.History,{Time=os.time(),Kind=kind,Name=name,Data=v18advClone(data)}); while #V18Advanced.History>V18Advanced.maxHistory do table.remove(V18Advanced.History,1) end end
for _,entry in ipairs({
{Id=51,Name='Runtime Dependency Resolver',Description='Resolve module dependencies and order initialization.',Category='Core'},
{Id=52,Name='Module Sandbox',Description='Isolate module configuration and state.',Category='Core'},
{Id=53,Name='Hot Configuration Engine',Description='Apply configuration changes without recreating components.',Category='Core'},
{Id=54,Name='Runtime Feature Flags',Description='Enable or disable features independently.',Category='Core'},
{Id=55,Name='Module Dependency Watcher',Description='Report missing or unhealthy dependencies.',Category='Core'},
{Id=56,Name='Service Bridge',Description='Standardized communication between internal services.',Category='Core'},
{Id=57,Name='Initialization Pipeline',Description='Run initialization in ordered phases.',Category='Core'},
{Id=58,Name='Shutdown Manager',Description='Perform ordered cleanup.',Category='Core'},
{Id=59,Name='Runtime State Inspector',Description='Inspect runtime state.',Category='Core'},
{Id=60,Name='API Version Resolver',Description='Resolve compatibility between API versions.',Category='Core'},
{Id=61,Name='Gradient Mesh Engine',Description='Manage multi-point gradient definitions.',Category='Visual'},
{Id=62,Name='Surface Lighting',Description='Configure simulated surface lighting.',Category='Visual'},
{Id=63,Name='Visual Layer Mask',Description='Scope effects to selected visual layers.',Category='Visual'},
{Id=64,Name='Border Flow',Description='Configure border flow effects.',Category='Visual'},
{Id=65,Name='Ambient Color Sampling',Description='Extract colors from supplied palettes.',Category='Visual'},
{Id=66,Name='Shadow Preset Manager',Description='Manage named shadow presets.',Category='Visual'},
{Id=67,Name='Visual Density Controller',Description='Control interface visual density.',Category='Visual'},
{Id=68,Name='Accent Propagation',Description='Propagate accent values through linked components.',Category='Visual'},
{Id=69,Name='Material Transition',Description='Transition between material definitions.',Category='Visual'},
{Id=70,Name='Visual State Renderer',Description='Resolve visual properties from component state.',Category='Visual'},
{Id=71,Name='Component Factory',Description='Create components from registered templates.',Category='Component'},
{Id=72,Name='Component Template Engine',Description='Manage reusable component templates.',Category='Component'},
{Id=73,Name='Component Property Binding',Description='Bind component properties to state paths.',Category='Component'},
{Id=74,Name='Component State Persistence',Description='Store component state.',Category='Component'},
{Id=75,Name='Component Ownership',Description='Track ownership of components.',Category='Component'},
{Id=76,Name='Component Lifecycle Hooks',Description='Register lifecycle callbacks.',Category='Component'},
{Id=77,Name='Component Cloning',Description='Clone component configuration.',Category='Component'},
{Id=78,Name='Component Diff Engine',Description='Compare component configurations.',Category='Component'},
{Id=79,Name='Component Group Manager',Description='Manage component groups.',Category='Component'},
{Id=80,Name='Component Style Resolver',Description='Resolve styles with precedence.',Category='Component'},
{Id=81,Name='Motion Preset Resolver',Description='Resolve motion preset definitions.',Category='Motion'},
{Id=82,Name='Animation Event Markers',Description='Store events at animation timeline points.',Category='Motion'},
{Id=83,Name='Motion Priority',Description='Prioritize conflicting motions.',Category='Motion'},
{Id=84,Name='Motion Group',Description='Coordinate motion across components.',Category='Motion'},
{Id=85,Name='Transition Memory',Description='Remember named transitions.',Category='Motion'},
{Id=86,Name='Motion Direction Resolver',Description='Resolve entry and exit directions.',Category='Motion'},
{Id=87,Name='Animation Lifecycle',Description='Track animation lifecycle states.',Category='Motion'},
{Id=88,Name='Motion Curve Library',Description='Store motion curve presets.',Category='Motion'},
{Id=89,Name='Motion Reversal',Description='Reverse supported motion descriptors.',Category='Motion'},
{Id=90,Name='Animation Time Controller',Description='Control animation time.',Category='Motion'},
{Id=91,Name='Screen Classifier',Description='Classify viewport dimensions.',Category='Adaptive'},
{Id=92,Name='Layout Preset Resolver',Description='Choose layout presets by viewport class.',Category='Adaptive'},
{Id=93,Name='Overflow Recovery',Description='Audit and report overflow candidates.',Category='Adaptive'},
{Id=94,Name='Component Visibility Rules',Description='Resolve conditional component visibility.',Category='Adaptive'},
{Id=95,Name='Adaptive Padding',Description='Calculate padding from viewport class.',Category='Adaptive'},
{Id=96,Name='Adaptive Spacing',Description='Calculate spacing from viewport class.',Category='Adaptive'},
{Id=97,Name='Window Collision Resolver',Description='Detect intersecting window rectangles.',Category='Adaptive'},
{Id=98,Name='UI Safe Bounds',Description='Clamp positions to safe bounds.',Category='Adaptive'},
{Id=99,Name='Layout Reflow',Description='Resolve layout arrangement rules.',Category='Adaptive'},
{Id=100,Name='Responsive Constraint Engine',Description='Resolve responsive min/max constraints.',Category='Adaptive'},
{Id=101,Name='Component Health Tracker',Description='Track component health states.',Category='Intelligence'},
{Id=102,Name='Error Classification Engine',Description='Classify diagnostic errors.',Category='Intelligence'},
{Id=103,Name='Diagnostic Timeline',Description='Record timestamped diagnostic entries.',Category='Intelligence'},
{Id=104,Name='Performance Anomaly Detector',Description='Record performance anomaly observations.',Category='Intelligence'},
{Id=105,Name='UI Warning Center',Description='Manage warning entries.',Category='Intelligence'},
{Id=106,Name='Dependency Health Monitor',Description='Check dependency statuses.',Category='Intelligence'},
{Id=107,Name='Visual Regression Tracker',Description='Compare visual configuration snapshots.',Category='Intelligence'},
{Id=108,Name='Configuration Validator',Description='Validate configuration shapes.',Category='Intelligence'},
{Id=109,Name='Diagnostic Report Generator',Description='Generate consolidated diagnostics.',Category='Intelligence'},
{Id=110,Name='Recovery Suggestion Engine',Description='Attach recovery suggestions to diagnostics.',Category='Intelligence'},
{Id=111,Name='UI Memory Vault',Description='Store named UI state collections.',Category='Experimental'},
{Id=112,Name='UI Control Center',Description='Expose aggregate system state.',Category='Experimental'},
{Id=113,Name='UI Blueprint Viewer',Description='Return blueprint structure for inspection.',Category='Experimental'},
{Id=114,Name='UI State Recorder',Description='Record state changes.',Category='Experimental'},
{Id=115,Name='UI Playback',Description='Replay recorded state snapshots through callbacks.',Category='Experimental'},
{Id=116,Name='Visual Experiment Manager',Description='Manage named visual experiments.',Category='Experimental'},
{Id=117,Name='Preset Marketplace Architecture',Description='Manage preset metadata.',Category='Experimental'},
{Id=118,Name='UI Component Catalog',Description='Catalog registered components.',Category='Experimental'},
{Id=119,Name='UI Schema Generator',Description='Export schema descriptions.',Category='Experimental'},
{Id=120,Name='UI Environment Profiles',Description='Manage environment-specific profiles.',Category='Experimental'},
{Id=121,Name='UI Session Manager',Description='Manage session records.',Category='Experimental'},
{Id=122,Name='UI Change Journal',Description='Record configuration change history.',Category='Experimental'},
{Id=123,Name='UI Control Policies',Description='Manage configuration policies.',Category='Experimental'},
}) do V18Advanced.Catalog[entry.Id]=entry; V18Advanced.Data[entry.Id]={Enabled=true,Config={},State="Ready",Revision=1} end
function redzlib:V18AdvancedList() local out={}; for i=51,123 do out[#out+1]=v18advClone(V18Advanced.Catalog[i]) end; return out end
function redzlib:V18AdvancedGet(id) id=tonumber(id); if not id or not V18Advanced.Catalog[id] then return nil end; return v18advClone(V18Advanced.Catalog[id]),v18advClone(V18Advanced.Data[id]) end
function redzlib:V18AdvancedSet(id,key,value) id=tonumber(id); if not id or not V18Advanced.Data[id] or type(key)~="string" then return false,"Unknown system or key" end; V18Advanced.Data[id].Config[key]=value; V18Advanced.Data[id].Revision+=1; v18advLog("Config",id,{Key=key,Value=value}); return true end
function redzlib:V18AdvancedConfigure(id,config) id=tonumber(id); if not id or not V18Advanced.Data[id] or type(config)~="table" then return false,"Invalid system/config" end; V18Advanced.Data[id].Config=v18advClone(config); V18Advanced.Data[id].Revision+=1; v18advLog("Configure",id,config); return true end
function redzlib:V18AdvancedEnable(id,enabled) id=tonumber(id); if not id or not V18Advanced.Data[id] then return false end; V18Advanced.Data[id].Enabled=enabled~=false; V18Advanced.Data[id].Revision+=1; v18advLog("Enable",id,enabled~=false); return true end
function redzlib:V18AdvancedSetState(id,state) id=tonumber(id); if not id or not V18Advanced.Data[id] then return false end; V18Advanced.Data[id].State=tostring(state); V18Advanced.Data[id].Revision+=1; v18advLog("State",id,state); return true end
function redzlib:V18AdvancedHistory(limit) local out={}; local start=math.max(1,#V18Advanced.History-(tonumber(limit) or #V18Advanced.History)+1); for i=start,#V18Advanced.History do out[#out+1]=v18advClone(V18Advanced.History[i]) end; return out end
function redzlib:V18AdvancedClearHistory() table.clear(V18Advanced.History); return true end
function redzlib:V18AdvancedExport() local payload={Version=V18Advanced.Version,Data=V18Advanced.Data,Flags=V18Advanced.Flags,Profiles=V18Advanced.Profiles,Templates=V18Advanced.Templates,Presets=V18Advanced.Presets,Policies=V18Advanced.Policies}; local ok,json=pcall(function() return HttpService:JSONEncode(payload) end); return ok and json or nil end
function redzlib:V18AdvancedImport(json) local ok,payload=pcall(function() return HttpService:JSONDecode(json) end); if not ok or type(payload)~="table" or type(payload.Data)~="table" then return false,"Invalid export" end; for id,record in pairs(payload.Data) do id=tonumber(id); if V18Advanced.Data[id] and type(record)=="table" then V18Advanced.Data[id]=record end end; for _,k in ipairs({"Flags","Profiles","Templates","Presets","Policies"}) do if type(payload[k])=="table" then V18Advanced[k]=payload[k] end end; v18advLog("Import", "All", payload.Version); return true end
function redzlib:V18AdvancedControlCenter() local report={Version=V18Advanced.Version,Systems=0,Enabled=0,Disabled=0,ByCategory={},HistoryCount=#V18Advanced.History}; for id,entry in pairs(V18Advanced.Catalog) do report.Systems+=1; report.ByCategory[entry.Category]=(report.ByCategory[entry.Category] or 0)+1; if V18Advanced.Data[id].Enabled then report.Enabled+=1 else report.Disabled+=1 end end; return report end
function redzlib:V18AdvancedPut(collection,key,value) if type(collection)~="string" or type(key)~="string" then return false end; local bucket=V18Advanced[collection]; if type(bucket)~="table" then return false,"Unknown collection" end; bucket[key]=v18advClone(value); v18advLog("Put",collection,{Key=key}); return true end
function redzlib:V18AdvancedGetFrom(collection,key) local bucket=V18Advanced[collection]; if type(bucket)~="table" then return nil end; return v18advClone(bucket[key]) end
function redzlib:V18AdvancedRemove(collection,key) local bucket=V18Advanced[collection]; if type(bucket)~="table" or bucket[key]==nil then return false end; bucket[key]=nil; v18advLog("Remove",collection,key); return true end

local V18UIRevolution = {Version="18.2", Catalog={}, Data={}, Categories={}}
local v18uiDefs = {
    {Id=124,Name='UI Layout Designer',Category='Layout',Description='Customize component positioning.'},
    {Id=125,Name='Drag & Drop Organizer',Category='Layout',Description='Reorder UI elements by dragging.'},
    {Id=126,Name='Custom Dashboard',Category='Layout',Description='Build a custom dashboard.'},
    {Id=127,Name='Dashboard Grid',Category='Layout',Description='Configure dashboard grid.'},
    {Id=128,Name='Widget Resizing',Category='Layout',Description='Resize widgets.'},
    {Id=129,Name='Widget Snap',Category='Layout',Description='Snap widgets to alignment.'},
    {Id=130,Name='Widget Pinning',Category='Layout',Description='Pin widgets in place.'},
    {Id=131,Name='Floating Widgets',Category='Layout',Description='Use floating widgets.'},
    {Id=132,Name='Widget Collapse',Category='Layout',Description='Collapse widgets individually.'},
    {Id=133,Name='Widget Focus',Category='Layout',Description='Focus and enlarge a widget.'},
    {Id=134,Name='Widget Groups',Category='Layout',Description='Group related widgets.'},
    {Id=135,Name='Widget Presets',Category='Layout',Description='Apply dashboard widget presets.'},
    {Id=136,Name='Layout Undo',Category='Layout',Description='Undo layout changes.'},
    {Id=137,Name='Layout Redo',Category='Layout',Description='Redo layout changes.'},
    {Id=138,Name='Layout Lock',Category='Layout',Description='Lock layout positions.'},
    {Id=139,Name='Color Harmony Generator',Category='Theme',Description='Generate coordinated color palettes.'},
    {Id=140,Name='Color Contrast Analyzer',Category='Theme',Description='Analyze contrast between colors.'},
    {Id=141,Name='Automatic Accent Generator',Category='Theme',Description='Generate accent colors.'},
    {Id=142,Name='Gradient Preset Library',Category='Theme',Description='Store gradient presets.'},
    {Id=143,Name='Gradient Animation Editor',Category='Theme',Description='Edit gradient animation settings.'},
    {Id=144,Name='Gradient Angle Control',Category='Theme',Description='Set gradient direction angle.'},
    {Id=145,Name='Background Texture Library',Category='Theme',Description='Choose background textures.'},
    {Id=146,Name='Background Pattern Editor',Category='Theme',Description='Configure background patterns.'},
    {Id=147,Name='Glass Material Editor',Category='Theme',Description='Configure glass material.'},
    {Id=148,Name='Frost Intensity',Category='Theme',Description='Adjust frost amount.'},
    {Id=149,Name='Surface Depth Controller',Category='Theme',Description='Adjust surface depth.'},
    {Id=150,Name='Border Radius Studio',Category='Theme',Description='Adjust component corner radius.'},
    {Id=151,Name='Border Thickness Editor',Category='Theme',Description='Adjust border thickness.'},
    {Id=152,Name='Shadow Direction Editor',Category='Theme',Description='Configure shadow direction.'},
    {Id=153,Name='Glow Color Editor',Category='Theme',Description='Set glow color.'},
    {Id=154,Name='Interaction Preview',Category='Interaction',Description='Preview interaction without committing.'},
    {Id=155,Name='Button Feedback Studio',Category='Interaction',Description='Configure button feedback.'},
    {Id=156,Name='Ripple Editor',Category='Interaction',Description='Configure ripple effect.'},
    {Id=157,Name='Hover State Designer',Category='Interaction',Description='Edit hover state.'},
    {Id=158,Name='Press State Designer',Category='Interaction',Description='Edit pressed state.'},
    {Id=159,Name='Toggle Morph',Category='Interaction',Description='Configure toggle morphing.'},
    {Id=160,Name='Slider Live Preview',Category='Interaction',Description='Preview slider styling.'},
    {Id=161,Name='Interaction History',Category='Interaction',Description='Review interaction history.'},
    {Id=162,Name='Interaction Profiles',Category='Interaction',Description='Store interaction profiles.'},
    {Id=163,Name='Click Effect Library',Category='Interaction',Description='Manage click effects.'},
    {Id=164,Name='Touch Feedback',Category='Interaction',Description='Configure touch feedback.'},
    {Id=165,Name='Double Click Actions',Category='Interaction',Description='Define double-click actions.'},
    {Id=166,Name='Long Press Actions',Category='Interaction',Description='Define long-press actions.'},
    {Id=167,Name='Interaction Lock',Category='Interaction',Description='Prevent accidental interaction.'},
    {Id=168,Name='Interaction Reset',Category='Interaction',Description='Reset interaction settings.'},
    {Id=169,Name='Motion Preview Window',Category='Motion Lab',Description='Preview motion settings.'},
    {Id=170,Name='Animation Preset Browser',Category='Motion Lab',Description='Browse animation presets.'},
    {Id=171,Name='Motion Intensity',Category='Motion Lab',Description='Set motion intensity.'},
    {Id=172,Name='Motion Speed Curve',Category='Motion Lab',Description='Configure motion speed curve.'},
    {Id=173,Name='Animation Delay Editor',Category='Motion Lab',Description='Configure animation delays.'},
    {Id=174,Name='Stagger Controller',Category='Motion Lab',Description='Configure staggered timing.'},
    {Id=175,Name='Animation Direction',Category='Motion Lab',Description='Set animation direction.'},
    {Id=176,Name='Animation Origin',Category='Motion Lab',Description='Set animation origin.'},
    {Id=177,Name='Animation Loop Settings',Category='Motion Lab',Description='Configure looping.'},
    {Id=178,Name='Animation Pause',Category='Motion Lab',Description='Pause animation preview.'},
    {Id=179,Name='Animation Resume',Category='Motion Lab',Description='Resume animation preview.'},
    {Id=180,Name='Animation Playback',Category='Motion Lab',Description='Play animation preview.'},
    {Id=181,Name='Motion Comparison',Category='Motion Lab',Description='Compare motion presets.'},
    {Id=182,Name='Motion Preset Save',Category='Motion Lab',Description='Save motion presets.'},
    {Id=183,Name='Motion Preset Import',Category='Motion Lab',Description='Import motion presets.'},
    {Id=184,Name='Smart UI Scale',Category='Adaptive UI',Description='Adapt UI scaling.'},
    {Id=185,Name='Device Layout',Category='Adaptive UI',Description='Resolve layout for device class.'},
    {Id=186,Name='Screen Adaptation',Category='Adaptive UI',Description='Adapt to viewport dimensions.'},
    {Id=187,Name='Safe Area Preview',Category='Adaptive UI',Description='Preview safe bounds.'},
    {Id=188,Name='Compact Layout',Category='Adaptive UI',Description='Use compact layout.'},
    {Id=189,Name='Expanded Layout',Category='Adaptive UI',Description='Use expanded layout.'},
    {Id=190,Name='Adaptive Cards',Category='Adaptive UI',Description='Configure adaptive cards.'},
    {Id=191,Name='Auto Spacing',Category='Adaptive UI',Description='Automatically resolve spacing.'},
    {Id=192,Name='Auto Alignment',Category='Adaptive UI',Description='Automatically align components.'},
    {Id=193,Name='Text Scaling',Category='Adaptive UI',Description='Configure text scaling.'},
    {Id=194,Name='UI Density Presets',Category='Adaptive UI',Description='Apply UI density presets.'},
    {Id=195,Name='Overflow Inspector',Category='Adaptive UI',Description='Inspect possible overflow.'},
    {Id=196,Name='Layout Preview',Category='Adaptive UI',Description='Preview layout changes.'},
    {Id=197,Name='Resolution Profiles',Category='Adaptive UI',Description='Store resolution profiles.'},
    {Id=198,Name='Adaptive Transition',Category='Adaptive UI',Description='Transition between adaptive layouts.'},
    {Id=199,Name='Command Palette',Category='Command Center',Description='Open command palette.'},
    {Id=200,Name='Quick Command Search',Category='Command Center',Description='Search quick commands.'},
    {Id=201,Name='Command Categories',Category='Command Center',Description='Organize command categories.'},
    {Id=202,Name='Recent Commands',Category='Command Center',Description='List recent commands.'},
    {Id=203,Name='Favorite Commands',Category='Command Center',Description='List favorite commands.'},
    {Id=204,Name='Command History',Category='Command Center',Description='Store command history.'},
    {Id=205,Name='Command Suggestions',Category='Command Center',Description='Suggest matching commands.'},
    {Id=206,Name='Command Preview',Category='Command Center',Description='Preview command metadata.'},
    {Id=207,Name='Command Confirmation',Category='Command Center',Description='Configure confirmation prompts.'},
    {Id=208,Name='Command Shortcuts',Category='Command Center',Description='Configure shortcuts.'},
    {Id=209,Name='Command Groups',Category='Command Center',Description='Group commands.'},
    {Id=210,Name='Custom Quick Actions',Category='Command Center',Description='Manage quick actions.'},
    {Id=211,Name='Quick Action Editor',Category='Command Center',Description='Edit quick actions.'},
    {Id=212,Name='Command Pinning',Category='Command Center',Description='Pin commands.'},
    {Id=213,Name='Command Center Customization',Category='Command Center',Description='Customize command center.'},
    {Id=214,Name='Button Designer',Category='Component Designer',Description='Configure button appearance.'},
    {Id=215,Name='Toggle Designer',Category='Component Designer',Description='Configure toggle appearance.'},
    {Id=216,Name='Slider Designer',Category='Component Designer',Description='Configure slider appearance.'},
    {Id=217,Name='Dropdown Designer',Category='Component Designer',Description='Configure dropdown appearance.'},
    {Id=218,Name='Input Designer',Category='Component Designer',Description='Configure input appearance.'},
    {Id=219,Name='Checkbox Designer',Category='Component Designer',Description='Configure checkbox appearance.'},
    {Id=220,Name='Card Designer',Category='Component Designer',Description='Configure card appearance.'},
    {Id=221,Name='Notification Designer',Category='Component Designer',Description='Configure notification appearance.'},
    {Id=222,Name='Tab Designer',Category='Component Designer',Description='Configure tab appearance.'},
    {Id=223,Name='Section Designer',Category='Component Designer',Description='Configure section appearance.'},
    {Id=224,Name='Tooltip Designer',Category='Component Designer',Description='Configure tooltip appearance.'},
    {Id=225,Name='Badge Designer',Category='Component Designer',Description='Configure badge appearance.'},
    {Id=226,Name='Icon Designer',Category='Component Designer',Description='Configure icon presentation.'},
    {Id=227,Name='Component Preset Gallery',Category='Component Designer',Description='Browse component presets.'},
    {Id=228,Name='Component Style Copy',Category='Component Designer',Description='Copy component style configuration.'},
    {Id=229,Name='Profile Customizer',Category='Profile',Description='Customize UI profile.'},
    {Id=230,Name='Profile Accent',Category='Profile',Description='Set profile accent.'},
    {Id=231,Name='Profile Icon',Category='Profile',Description='Set profile icon metadata.'},
    {Id=232,Name='Profile Banner',Category='Profile',Description='Set profile banner metadata.'},
    {Id=233,Name='Profile Card',Category='Profile',Description='Preview profile card.'},
    {Id=234,Name='Profile Badge Display',Category='Profile',Description='Configure badge display.'},
    {Id=235,Name='Profile Theme',Category='Profile',Description='Choose profile theme.'},
    {Id=236,Name='Profile Animation',Category='Profile',Description='Choose profile animation.'},
    {Id=237,Name='Profile Layout',Category='Profile',Description='Choose profile layout.'},
    {Id=238,Name='Profile Presets',Category='Profile',Description='Store profile presets.'},
    {Id=239,Name='Profile Preview',Category='Profile',Description='Preview profile.'},
    {Id=240,Name='Profile Reset',Category='Profile',Description='Reset profile configuration.'},
    {Id=241,Name='Profile Export',Category='Profile',Description='Export profile configuration.'},
    {Id=242,Name='Profile Import',Category='Profile',Description='Import profile configuration.'},
    {Id=243,Name='Profile Gallery',Category='Profile',Description='Browse local profile presets.'},
    {Id=244,Name='Workspace Switcher',Category='Workspace',Description='Switch workspace profiles.'},
    {Id=245,Name='Workspace Creator',Category='Workspace',Description='Create workspace profiles.'},
    {Id=246,Name='Workspace Rename',Category='Workspace',Description='Rename workspace.'},
    {Id=247,Name='Workspace Color',Category='Workspace',Description='Set workspace color.'},
    {Id=248,Name='Workspace Icon',Category='Workspace',Description='Set workspace icon metadata.'},
    {Id=249,Name='Workspace Layout',Category='Workspace',Description='Configure workspace layout.'},
    {Id=250,Name='Workspace Save',Category='Workspace',Description='Save workspace configuration.'},
    {Id=251,Name='Workspace Restore',Category='Workspace',Description='Restore workspace configuration.'},
    {Id=252,Name='Workspace Duplicate',Category='Workspace',Description='Duplicate workspace configuration.'},
    {Id=253,Name='Workspace Delete',Category='Workspace',Description='Delete workspace configuration.'},
    {Id=254,Name='Workspace Favorites',Category='Workspace',Description='Favorite workspaces.'},
    {Id=255,Name='Workspace Recent',Category='Workspace',Description='List recent workspaces.'},
    {Id=256,Name='Workspace Search',Category='Workspace',Description='Search workspace profiles.'},
    {Id=257,Name='Workspace Lock',Category='Workspace',Description='Lock workspace configuration.'},
    {Id=258,Name='Workspace Reset',Category='Workspace',Description='Reset workspace configuration.'},
    {Id=259,Name='Context Menu System',Category='UX',Description='Manage context menu metadata.'},
    {Id=260,Name='Smart Tooltip',Category='UX',Description='Configure contextual tooltips.'},
    {Id=261,Name='UI Breadcrumbs',Category='UX',Description='Show navigation breadcrumbs.'},
    {Id=262,Name='Page Transition',Category='UX',Description='Configure page transitions.'},
    {Id=263,Name='Tab Transition',Category='UX',Description='Configure tab transitions.'},
    {Id=264,Name='Loading Skeleton',Category='UX',Description='Configure loading placeholders.'},
    {Id=265,Name='Empty State Designer',Category='UX',Description='Configure empty states.'},
    {Id=266,Name='Success State',Category='UX',Description='Configure success states.'},
    {Id=267,Name='Error State Designer',Category='UX',Description='Configure error states.'},
    {Id=268,Name='Confirmation Center',Category='UX',Description='Manage confirmation prompts.'},
    {Id=269,Name='Undo Center',Category='UX',Description='Manage reversible UI changes.'},
    {Id=270,Name='Action Queue',Category='UX',Description='Queue UI actions.'},
    {Id=271,Name='Recent Activity',Category='UX',Description='Review recent activity.'},
    {Id=272,Name='UI Bookmarks',Category='UX',Description='Store UI bookmarks.'},
    {Id=273,Name='UI History Navigator',Category='UX',Description='Navigate UI history.'},
    {Id=274,Name='Liquid Panel',Category='Experimental UI',Description='Configure liquid-style panel visuals.'},
    {Id=275,Name='Aurora Background',Category='Experimental UI',Description='Configure aurora background.'},
    {Id=276,Name='Dynamic Lighting',Category='Experimental UI',Description='Configure dynamic lighting visuals.'},
    {Id=277,Name='Reactive Background',Category='Experimental UI',Description='Configure reactive background behavior.'},
    {Id=278,Name='Ambient Particles',Category='Experimental UI',Description='Configure ambient particle visuals.'},
    {Id=279,Name='Floating Elements',Category='Experimental UI',Description='Configure floating visual elements.'},
    {Id=280,Name='Depth Layers',Category='Experimental UI',Description='Configure visual depth layers.'},
    {Id=281,Name='Perspective Cards',Category='Experimental UI',Description='Configure perspective card visuals.'},
    {Id=282,Name='Magnetic Buttons',Category='Experimental UI',Description='Configure magnetic-style button feedback.'},
    {Id=283,Name='Elastic Windows',Category='Experimental UI',Description='Configure elastic window transitions.'},
    {Id=284,Name='Morphing Shapes',Category='Experimental UI',Description='Configure morphing shape presets.'},
    {Id=285,Name='Dynamic Borders',Category='Experimental UI',Description='Configure dynamic border visuals.'},
    {Id=286,Name='Pulse Surfaces',Category='Experimental UI',Description='Configure pulsing surfaces.'},
    {Id=287,Name='Ambient Glow',Category='Experimental UI',Description='Configure ambient glow.'},
    {Id=288,Name='Color Atmosphere',Category='Experimental UI',Description='Configure atmosphere colors.'},
    {Id=289,Name='Adaptive Shadows',Category='Experimental UI',Description='Configure adaptive shadows.'},
    {Id=290,Name='Focus Spotlight',Category='Experimental UI',Description='Configure focused visual highlight.'},
    {Id=291,Name='UI Spotlight Mode',Category='Experimental UI',Description='Highlight a selected UI region.'},
    {Id=292,Name='Depth Blur',Category='Experimental UI',Description='Configure depth blur visuals.'},
    {Id=293,Name='Glass Refraction Effect',Category='Experimental UI',Description='Configure glass-style refraction.'},
    {Id=294,Name='Chromatic Accent',Category='Experimental UI',Description='Configure chromatic accents.'},
    {Id=295,Name='Motion Trails',Category='Experimental UI',Description='Configure motion trail visuals.'},
    {Id=296,Name='Reveal Animations',Category='Experimental UI',Description='Configure reveal animations.'},
    {Id=297,Name='Scroll Reveal',Category='Experimental UI',Description='Configure scroll reveal behavior.'},
    {Id=298,Name='Visual Feedback Engine',Category='Experimental UI',Description='Configure centralized visual feedback.'},
    {Id=299,Name='Atmosphere Presets',Category='Experimental UI',Description='Store visual atmosphere presets.'},
    {Id=300,Name='UI Cinematic Mode',Category='Experimental UI',Description='Configure cinematic presentation.'},
    {Id=301,Name='Dynamic Surface',Category='Experimental UI',Description='Configure dynamic surface visuals.'},
    {Id=302,Name='Visual State Transitions',Category='Experimental UI',Description='Configure visual state transitions.'},
    {Id=303,Name='Live Effects Preview',Category='Experimental UI',Description='Preview visual effects.'},
}
for _,entry in ipairs(v18uiDefs) do
    V18UIRevolution.Catalog[entry.Id]=entry
    V18UIRevolution.Data[entry.Id]={Enabled=false,Config={},State="Idle",Revision=0}
    V18UIRevolution.Categories[entry.Category]=V18UIRevolution.Categories[entry.Category] or {}
    table.insert(V18UIRevolution.Categories[entry.Category],entry.Id)
end
function redzlib:V18UIRevolutionList(category)
    local out={}
    for id=124,303 do local e=V18UIRevolution.Catalog[id]; if e and (not category or e.Category==category) then out[#out+1]={Id=e.Id,Name=e.Name,Category=e.Category,Description=e.Description,Enabled=V18UIRevolution.Data[id].Enabled,Config=V18UIDataClone and V18UIDataClone(V18UIRevolution.Data[id].Config) or V18UIRevolution.Data[id].Config} end end
    return out
end
function redzlib:V18UIRevolutionSet(id,enabled)
    id=tonumber(id); local d=V18UIRevolution.Data[id]; if not d then return false,"Unknown UI system" end; d.Enabled=enabled==true; d.Revision+=1; d.State=d.Enabled and "Enabled" or "Disabled"; return true,d
end
function redzlib:V18UIRevolutionConfigure(id,key,value)
    id=tonumber(id); local d=V18UIRevolution.Data[id]; if not d or type(key)~="string" then return false,"Invalid system or setting" end; d.Config[key]=value; d.Revision+=1; return true,d
end
function redzlib:V18UIRevolutionGet(id) id=tonumber(id); if not V18UIRevolution.Catalog[id] then return nil end; return V18UIRevolution.Catalog[id],V18UIRevolution.Data[id] end
function redzlib:V18UIRevolutionCategories() local out={}; for k,v in pairs(V18UIRevolution.Categories) do out[k]=#v end; return out end
function redzlib:CreateV18UIRevolutionPanel(parent,opts)
    opts=opts or {}; if not parent then return nil,"Parent GuiObject required" end
    local Players=game:GetService("Players"); local player=Players.LocalPlayer
    local guiParent=parent
    local root=Instance.new("Frame"); root.Name="LyraV18UIRevolution"; root.Size=opts.Size or UDim2.new(1,0,1,0); root.BackgroundColor3=opts.Background or Color3.fromRGB(23,18,35); root.BorderSizePixel=0; root.Parent=guiParent
    local corner=Instance.new("UICorner"); corner.CornerRadius=UDim.new(0,12); corner.Parent=root
    local title=Instance.new("TextLabel"); title.Name="Title"; title.Size=UDim2.new(1,-20,0,38); title.Position=UDim2.new(0,10,0,4); title.BackgroundTransparency=1; title.Text="LYRA • UI REVOLUTION (124–303)"; title.TextColor3=opts.TextColor or Color3.fromRGB(235,225,255); title.Font=Enum.Font.GothamBold; title.TextSize=14; title.TextXAlignment=Enum.TextXAlignment.Left; title.Parent=root
    local search=Instance.new("TextBox"); search.Name="Search"; search.Size=UDim2.new(1,-20,0,32); search.Position=UDim2.new(0,10,0,44); search.PlaceholderText="Search UI systems..."; search.Text=""; search.ClearTextOnFocus=false; search.BackgroundColor3=Color3.fromRGB(38,30,54); search.TextColor3=title.TextColor3; search.PlaceholderColor3=Color3.fromRGB(160,145,180); search.Font=Enum.Font.Gotham; search.TextSize=12; search.Parent=root; local sc=Instance.new("UICorner"); sc.CornerRadius=UDim.new(0,8); sc.Parent=search
    local scroll=Instance.new("ScrollingFrame"); scroll.Name="SystemList"; scroll.Size=UDim2.new(1,-20,1,-88); scroll.Position=UDim2.new(0,10,0,82); scroll.BackgroundTransparency=1; scroll.BorderSizePixel=0; scroll.ScrollBarThickness=4; scroll.CanvasSize=UDim2.new(); scroll.Parent=root
    local layout=Instance.new("UIListLayout"); layout.Padding=UDim.new(0,6); layout.SortOrder=Enum.SortOrder.LayoutOrder; layout.Parent=scroll
    local rows={}
    local function render(filter)
        for _,child in ipairs(scroll:GetChildren()) do if child:IsA("Frame") then child:Destroy() end end; rows={}
        filter=(filter or ""):lower(); local count=0
        for id=124,303 do local entry=V18UIRevolution.Catalog[id]; local match=filter=="" or entry.Name:lower():find(filter,1,true) or entry.Category:lower():find(filter,1,true) or entry.Description:lower():find(filter,1,true)
            if match then count+=1; local row=Instance.new("Frame"); row.Name="System_"..id; row.Size=UDim2.new(1,-4,0,52); row.BackgroundColor3=Color3.fromRGB(36,28,51); row.BorderSizePixel=0; row.LayoutOrder=id; row.Parent=scroll; local rc=Instance.new("UICorner"); rc.CornerRadius=UDim.new(0,8); rc.Parent=row
            local label=Instance.new("TextLabel"); label.Size=UDim2.new(1,-62,0,23); label.Position=UDim2.new(0,8,0,4); label.BackgroundTransparency=1; label.Text=string.format("%03d • %s",id,entry.Name); label.TextColor3=title.TextColor3; label.Font=Enum.Font.GothamMedium; label.TextSize=11; label.TextXAlignment=Enum.TextXAlignment.Left; label.TextTruncate=Enum.TextTruncate.AtEnd; label.Parent=row
            local sub=Instance.new("TextLabel"); sub.Size=UDim2.new(1,-62,0,18); sub.Position=UDim2.new(0,8,0,27); sub.BackgroundTransparency=1; sub.Text=entry.Category; sub.TextColor3=Color3.fromRGB(170,150,200); sub.Font=Enum.Font.Gotham; sub.TextSize=10; sub.TextXAlignment=Enum.TextXAlignment.Left; sub.Parent=row
            local btn=Instance.new("TextButton"); btn.Size=UDim2.new(0,46,0,26); btn.Position=UDim2.new(1,-54,0,13); btn.Text=V18UIRevolution.Data[id].Enabled and "ON" or "OFF"; btn.BackgroundColor3=V18UIRevolution.Data[id].Enabled and Color3.fromRGB(125,70,190) or Color3.fromRGB(65,55,75); btn.TextColor3=Color3.new(1,1,1); btn.Font=Enum.Font.GothamBold; btn.TextSize=10; btn.Parent=row; local bc=Instance.new("UICorner"); bc.CornerRadius=UDim.new(0,7); bc.Parent=btn
            btn.Activated:Connect(function() redzlib:V18UIRevolutionSet(id,not V18UIRevolution.Data[id].Enabled); btn.Text=V18UIRevolution.Data[id].Enabled and "ON" or "OFF"; btn.BackgroundColor3=V18UIRevolution.Data[id].Enabled and Color3.fromRGB(125,70,190) or Color3.fromRGB(65,55,75); if opts.OnToggle then pcall(opts.OnToggle,id,entry,V18UIRevolution.Data[id].Enabled) end end)
            rows[id]=row
        end end
        scroll.CanvasSize=UDim2.new(0,0,0,layout.AbsoluteContentSize.Y+8)
    end
    search:GetPropertyChangedSignal("Text"):Connect(function() render(search.Text) end); layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function() scroll.CanvasSize=UDim2.new(0,0,0,layout.AbsoluteContentSize.Y+8) end); render("")
    return {Frame=root,Search=search,Scroll=scroll,Refresh=function() render(search.Text) end,Destroy=function() root:Destroy() end,GetEnabled=function() local out={}; for id=124,303 do if V18UIRevolution.Data[id].Enabled then out[#out+1]=id end end; return out end}
end
redzlib.V18UIRevolution=V18UIRevolution

local LyraUIEffects = {Version="18.3", Attached={}, Defaults={}}
redzlib.LyraUIEffects = LyraUIEffects
local function lyraEffectTween(obj, duration, props)
    if not obj or not obj.Parent then return nil end
    local ok, tween = pcall(function()
        return TweenService:Create(obj, TweenInfo.new(math.max(0.05, duration or 0.15), Enum.EasingStyle.Quad, Enum.EasingDirection.Out), props)
    end)
    if ok and tween then tween:Play(); return tween end
end
local function lyraEnsureCorner(obj, radius)
    local c=obj:FindFirstChild("LyraV18Corner")
    if not c then c=Instance.new("UICorner"); c.Name="LyraV18Corner"; c.Parent=obj end
    c.CornerRadius=radius or UDim.new(0,10); return c
end
local function lyraEnsureStroke(obj, cfg)
    local s=obj:FindFirstChild("LyraV18Stroke")
    if not s then s=Instance.new("UIStroke"); s.Name="LyraV18Stroke"; s.Parent=obj end
    s.Color=cfg.Color or Color3.fromRGB(170,105,255)
    s.Thickness=cfg.Thickness or 1
    s.Transparency=cfg.Transparency or 0
    s.ApplyStrokeMode=Enum.ApplyStrokeMode.Border
    return s
end
local function lyraEnsureGradient(obj, cfg)
    local g=obj:FindFirstChild("LyraV18Gradient")
    if not g then g=Instance.new("UIGradient"); g.Name="LyraV18Gradient"; g.Parent=obj end
    local c1=cfg.Color1 or Color3.fromRGB(105,65,190)
    local c2=cfg.Color2 or Color3.fromRGB(210,125,255)
    g.Color=ColorSequence.new(c1,c2)
    g.Rotation=cfg.Rotation or 0
    g.Enabled=cfg.Enabled~=false
    return g
end
local function lyraEnsureShadow(obj, cfg)
    local shadow=obj:FindFirstChild("LyraV18Shadow")
    if not shadow then shadow=Instance.new("ImageLabel"); shadow.Name="LyraV18Shadow"; shadow.BackgroundTransparency=1; shadow.Image="rbxassetid://6014261993"; shadow.ScaleType=Enum.ScaleType.Slice; shadow.SliceCenter=Rect.new(49,49,450,450); shadow.ZIndex=math.max(0,obj.ZIndex-1); shadow.Parent=obj end
    shadow.ImageColor3=cfg.Color or Color3.fromRGB(95,45,160)
    shadow.ImageTransparency=cfg.Transparency or 0.55
    shadow.Size=UDim2.new(1,cfg.Expand or 18,1,cfg.Expand or 18)
    shadow.Position=UDim2.new(0,-(cfg.Expand or 18)/2,0,-(cfg.Expand or 18)/2)
    return shadow
end
function redzlib:AttachV18UIEffects(target, config)
    config=config or {}
    if typeof(target)~="Instance" or not target:IsA("GuiObject") then return nil,"GuiObject required" end
    local old=LyraUIEffects.Attached[target]
    if old and old.Destroy then pcall(old.Destroy) end
    local state={Target=target,Enabled=true,Connections={},Objects={},Tweens={},Config=config}
    local baseSize=target.Size
    local baseColor=target.BackgroundColor3
    local baseTransparency=target.BackgroundTransparency
    local basePos=target.Position
    local function connect(signal, fn)
        local ok,connection=pcall(function() return signal:Connect(fn) end)
        if ok and connection then table.insert(state.Connections,connection) end
    end
    local function keep(obj) if obj then table.insert(state.Objects,obj) end; return obj end
    local corner= config.CornerRadius and keep(lyraEnsureCorner(target,config.CornerRadius)) or nil
    local stroke=config.Border and keep(lyraEnsureStroke(target,config.Border)) or nil
    local gradient=config.Gradient and keep(lyraEnsureGradient(target,config.Gradient)) or nil
    local shadow=config.Shadow and keep(lyraEnsureShadow(target,config.Shadow)) or nil
    local scaleObj
    if config.HoverScale or config.PressScale then scaleObj=target:FindFirstChild("LyraV18Scale"); if not scaleObj then scaleObj=Instance.new("UIScale"); scaleObj.Name="LyraV18Scale"; scaleObj.Scale=1; scaleObj.Parent=target end; keep(scaleObj) end
    local function tweenScale(value)
        if scaleObj and state.Enabled then lyraEffectTween(scaleObj,config.TweenDuration or 0.14,{Scale=value}) end
    end
    local hoverColor=config.HoverColor
    if target:IsA("GuiButton") then
        connect(target.MouseEnter,function() if not state.Enabled then return end; if config.HoverScale then tweenScale(config.HoverScale) end; if hoverColor then lyraEffectTween(target,config.TweenDuration or 0.14,{BackgroundColor3=hoverColor}) end; if config.OnHover then pcall(config.OnHover,target,true) end end)
        connect(target.MouseLeave,function() if not state.Enabled then return end; tweenScale(1); lyraEffectTween(target,config.TweenDuration or 0.14,{BackgroundColor3=baseColor}); if config.OnHover then pcall(config.OnHover,target,false) end end)
        connect(target.MouseButton1Down,function() if not state.Enabled then return end; if config.PressScale then tweenScale(config.PressScale) end; if config.PressColor then lyraEffectTween(target,0.08,{BackgroundColor3=config.PressColor}) end; if config.Ripple then local ripple=Instance.new("Frame"); ripple.Name="LyraV18Ripple"; ripple.AnchorPoint=Vector2.new(0.5,0.5); ripple.Position=UDim2.new(0.5,0,0.5,0); ripple.Size=UDim2.new(0,4,0,4); ripple.BackgroundColor3=config.RippleColor or Color3.new(1,1,1); ripple.BackgroundTransparency=0.45; ripple.BorderSizePixel=0; ripple.ZIndex=target.ZIndex+2; ripple.Parent=target; local rc=Instance.new("UICorner"); rc.CornerRadius=UDim.new(1,0); rc.Parent=ripple; keep(ripple); lyraEffectTween(ripple,config.RippleDuration or 0.35,{Size=UDim2.new(1,0,1,0),BackgroundTransparency=1}) end end)
        connect(target.MouseButton1Up,function() if not state.Enabled then return end; tweenScale(config.HoverScale or 1); if hoverColor then lyraEffectTween(target,0.1,{BackgroundColor3=hoverColor}) else lyraEffectTween(target,0.1,{BackgroundColor3=baseColor}) end end)
    end
    function state:SetEnabled(enabled)
        self.Enabled=enabled==true
        if not self.Enabled then tweenScale(1); if target.Parent then target.BackgroundColor3=baseColor; target.BackgroundTransparency=baseTransparency end end
        if stroke then stroke.Enabled=self.Enabled end; if gradient then gradient.Enabled=self.Enabled end; if shadow then shadow.Visible=self.Enabled end
        return self.Enabled
    end
    function state:Update(newConfig)
        if type(newConfig)~="table" then return false,"config table required" end
        self.Config=newConfig
        if newConfig.Border then lyraEnsureStroke(target,newConfig.Border) end
        if newConfig.Gradient then lyraEnsureGradient(target,newConfig.Gradient) end
        if newConfig.CornerRadius then lyraEnsureCorner(target,newConfig.CornerRadius) end
        if newConfig.Shadow then lyraEnsureShadow(target,newConfig.Shadow) end
        return true
    end
    function state:Reset()
        if target and target.Parent then target.Size=baseSize; target.Position=basePos; target.BackgroundColor3=baseColor; target.BackgroundTransparency=baseTransparency end
        if scaleObj then scaleObj.Scale=1 end
    end
    function state:Destroy()
        for _,c in ipairs(self.Connections) do pcall(function() c:Disconnect() end) end
        for _,obj in ipairs(self.Objects) do if obj and obj.Parent and obj.Name:find("LyraV18") then pcall(function() obj:Destroy() end) end end
        LyraUIEffects.Attached[target]=nil
    end
    LyraUIEffects.Attached[target]=state
    return state
end
function redzlib:ApplyV18UIEffectPreset(target,preset)
    local presets={
        Soft={CornerRadius=UDim.new(0,10),HoverScale=1.025,PressScale=0.985,HoverColor=Color3.fromRGB(52,40,72),TweenDuration=0.14},
        Neon={CornerRadius=UDim.new(0,10),Border={Color=Color3.fromRGB(190,105,255),Thickness=1.5,Transparency=0.05},Shadow={Color=Color3.fromRGB(135,60,230),Transparency=0.45,Expand=16},HoverScale=1.03,PressScale=0.97,TweenDuration=0.14},
        Glass={CornerRadius=UDim.new(0,12),Border={Color=Color3.fromRGB(190,170,225),Thickness=1,Transparency=0.35},Gradient={Color1=Color3.fromRGB(45,32,65),Color2=Color3.fromRGB(95,55,135),Rotation=90},HoverScale=1.02,PressScale=0.98,TweenDuration=0.16},
        Gradient={CornerRadius=UDim.new(0,10),Gradient={Color1=Color3.fromRGB(105,65,190),Color2=Color3.fromRGB(210,125,255),Rotation=0},Border={Color=Color3.fromRGB(225,185,255),Thickness=1,Transparency=0.2},HoverScale=1.025,PressScale=0.98,Ripple=true,TweenDuration=0.15},
        Minimal={CornerRadius=UDim.new(0,7),HoverScale=1.015,PressScale=0.99,TweenDuration=0.1},
    }
    local cfg=presets[preset]
    if not cfg then return nil,"Unknown preset" end
    return self:AttachV18UIEffects(target,cfg)
end
function redzlib:DetachV18UIEffects(target)
    local state=LyraUIEffects.Attached[target]
    if not state then return false end
    state:Destroy(); return true
end
function redzlib:V18UIEffectsList()
    return {"HoverScale","PressScale","HoverColor","PressColor","Ripple","Border","Gradient","Shadow","CornerRadius","TweenDuration"}
end

local LyraThemeStudio = {
    Accent = Color3.fromRGB(174, 105, 255),
    NeonEnabled = true,
    NeonIntensity = 0.65,
    NeonThickness = 1.6,
    TweenDuration = 0.22,
    Registered = {},
    Connections = {},
    Palette = {
        Purple = Color3.fromRGB(174,105,255), Pink = Color3.fromRGB(255,90,205),
        Blue = Color3.fromRGB(70,145,255), Cyan = Color3.fromRGB(45,220,245),
        Green = Color3.fromRGB(70,220,150), Orange = Color3.fromRGB(255,155,65),
        Red = Color3.fromRGB(255,80,105), White = Color3.fromRGB(235,235,245),
    }
}
redzlib.ThemeStudio = LyraThemeStudio
local function lyraTSColor(c, intensity)
    intensity = math.clamp(tonumber(intensity) or 0.65, 0, 1)
    return Color3.new(c.R*intensity, c.G*intensity, c.B*intensity)
end
local function lyraTSGetStroke(obj)
    local stroke = obj:FindFirstChild("LyraV18_NeonStroke")
    if not stroke then
        stroke = Instance.new("UIStroke")
        stroke.Name = "LyraV18_NeonStroke"
        stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        stroke.Parent = obj
    end
    return stroke
end
function LyraThemeStudio:Register(target, options)
    if typeof(target) ~= "Instance" or not target:IsA("GuiObject") then return false, "GuiObject expected" end
    options = options or {}
    self.Registered[target] = {Neon=options.Neon ~= false, Stroke=options.Stroke, Glow=options.Glow}
    if options.Neon ~= false then
        local stroke=lyraTSGetStroke(target)
        stroke.Color=self.Accent; stroke.Thickness=options.Stroke or self.NeonThickness
        stroke.Transparency=1-self.NeonIntensity; stroke.Enabled=self.NeonEnabled
    end
    return true
end
function LyraThemeStudio:Unregister(target)
    self.Registered[target]=nil
    local stroke=target and target:FindFirstChild("LyraV18_NeonStroke")
    if stroke then stroke:Destroy() end
    return true
end
function LyraThemeStudio:SyncAccent(color, duration)
    if typeof(color)~="Color3" then return false,"Color3 expected" end
    self.Accent=color
    duration=tonumber(duration) or self.TweenDuration
    for target,meta in pairs(self.Registered) do
        if target and target.Parent then
            if meta.Neon then
                local stroke=lyraTSGetStroke(target)
                stroke.Color=color; stroke.Thickness=meta.Stroke or self.NeonThickness
                stroke.Transparency=1-self.NeonIntensity; stroke.Enabled=self.NeonEnabled
            end
            for _,obj in ipairs(target:GetDescendants()) do
                if obj:IsA("UIStroke") and obj.Name~="LyraV18_NeonStroke" and obj:GetAttribute("LyraAccentSync") then
                    pcall(function() TweenService:Create(obj,TweenInfo.new(duration),{Color=color}):Play() end)
                elseif obj:IsA("ImageLabel") or obj:IsA("ImageButton") then
                    if obj:GetAttribute("LyraAccentSync") then pcall(function() TweenService:Create(obj,TweenInfo.new(duration),{ImageColor3=color}):Play() end) end
                end
            end
        else self.Registered[target]=nil end
    end
    return true
end
function LyraThemeStudio:SetAccent(color, duration)
    return self:SyncAccent(color,duration)
end
function LyraThemeStudio:SetNeonEnabled(enabled)
    self.NeonEnabled=enabled==true
    for target,meta in pairs(self.Registered) do
        if target and target.Parent and meta.Neon then
            local stroke=lyraTSGetStroke(target); stroke.Enabled=self.NeonEnabled
        end
    end
    return self.NeonEnabled
end
function LyraThemeStudio:SetNeonIntensity(value)
    self.NeonIntensity=math.clamp(tonumber(value) or self.NeonIntensity,0,1)
    for target,meta in pairs(self.Registered) do
        if target and target.Parent and meta.Neon then
            local stroke=lyraTSGetStroke(target); stroke.Transparency=1-self.NeonIntensity
        end
    end
    return self.NeonIntensity
end
function LyraThemeStudio:SetNeonThickness(value)
    self.NeonThickness=math.clamp(tonumber(value) or self.NeonThickness,0.5,6)
    for target,meta in pairs(self.Registered) do
        if target and target.Parent and meta.Neon then lyraTSGetStroke(target).Thickness=meta.Stroke or self.NeonThickness end
    end
    return self.NeonThickness
end
function LyraThemeStudio:ApplyPalette(name)
    local color=self.Palette[name]
    if not color then return false,"Unknown palette" end
    return self:SetAccent(color)
end
function LyraThemeStudio:ApplyToTree(root, options)
    if typeof(root)~="Instance" then return 0 end
    local count=0
    options=options or {}
    if root:IsA("GuiObject") then self:Register(root,options); count+=1 end
    for _,obj in ipairs(root:GetDescendants()) do
        if obj:IsA("GuiObject") then self:Register(obj,options); count+=1 end
    end
    return count
end
function LyraThemeStudio:MarkAccentObject(obj, marked)
    if typeof(obj)~="Instance" then return false end
    obj:SetAttribute("LyraAccentSync",marked~=false)
    if marked~=false then
        if obj:IsA("UIStroke") then obj.Color=self.Accent
        elseif obj:IsA("ImageLabel") or obj:IsA("ImageButton") then obj.ImageColor3=self.Accent end
    end
    return true
end
function LyraThemeStudio:Export()
    local data={Accent={self.Accent.R,self.Accent.G,self.Accent.B},NeonEnabled=self.NeonEnabled,NeonIntensity=self.NeonIntensity,NeonThickness=self.NeonThickness}
    local ok,json=pcall(function() return HttpService:JSONEncode(data) end)
    return ok and json or nil
end
function LyraThemeStudio:Import(json)
    local ok,data=pcall(function() return HttpService:JSONDecode(json) end)
    if not ok or type(data)~="table" or type(data.Accent)~="table" then return false,"Invalid Theme Studio data" end
    local rgb=data.Accent
    if #rgb<3 then return false,"RGB values missing" end
    self:SetAccent(Color3.new(math.clamp(rgb[1],0,1),math.clamp(rgb[2],0,1),math.clamp(rgb[3],0,1)))
    self:SetNeonEnabled(data.NeonEnabled~=false); self:SetNeonIntensity(data.NeonIntensity); self:SetNeonThickness(data.NeonThickness)
    return true
end
function redzlib:ThemeStudioSetAccent(color,duration) return LyraThemeStudio:SetAccent(color,duration) end
function redzlib:ThemeStudioApplyPalette(name) return LyraThemeStudio:ApplyPalette(name) end
function redzlib:ThemeStudioRegister(target,options) return LyraThemeStudio:Register(target,options) end
function redzlib:ThemeStudioApplyToTree(root,options) return LyraThemeStudio:ApplyToTree(root,options) end
function redzlib:ThemeStudioSetNeon(enabled) return LyraThemeStudio:SetNeonEnabled(enabled) end
function redzlib:ThemeStudioSetNeonIntensity(value) return LyraThemeStudio:SetNeonIntensity(value) end
function redzlib:ThemeStudioSetNeonThickness(value) return LyraThemeStudio:SetNeonThickness(value) end
function redzlib:ThemeStudioMarkAccent(obj,marked) return LyraThemeStudio:MarkAccentObject(obj,marked) end
function redzlib:ThemeStudioExport() return LyraThemeStudio:Export() end
function redzlib:ThemeStudioImport(json) return LyraThemeStudio:Import(json) end
function redzlib:ThemeStudioPalette() return LyraThemeStudio.Palette end

function redzlib:CreateThemeStudioPanel(parent)
    if typeof(parent)~="Instance" then return nil,"Parent Instance expected" end
    local panel=Instance.new("Frame"); panel.Name="LyraV18_4ThemeStudio"; panel.Size=UDim2.new(0,300,0,330); panel.Position=UDim2.new(0,20,0,80); panel.BackgroundColor3=Color3.fromRGB(24,18,36); panel.BackgroundTransparency=0.08; panel.BorderSizePixel=0; panel.Parent=parent
    Instance.new("UICorner",panel).CornerRadius=UDim.new(0,12)
    local outline=Instance.new("UIStroke",panel); outline.Name="LyraV18_NeonStroke"; outline.Color=LyraThemeStudio.Accent; outline.Thickness=2
    local title=Instance.new("TextLabel"); title.Name="Title"; title.Size=UDim2.new(1,-16,0,32); title.Position=UDim2.new(0,8,0,8); title.BackgroundTransparency=1; title.Text="LYRA • STUDIO"; title.TextColor3=Color3.new(1,1,1); title.Font=Enum.Font.GothamBold; title.TextSize=15; title.Parent=panel
    local swatchFrame=Instance.new("Frame"); swatchFrame.Name="Palette"; swatchFrame.Size=UDim2.new(1,-16,0,104); swatchFrame.Position=UDim2.new(0,8,0,46); swatchFrame.BackgroundTransparency=1; swatchFrame.Parent=panel
    local grid=Instance.new("UIGridLayout",swatchFrame); grid.CellSize=UDim2.new(0,64,0,38); grid.CellPadding=UDim2.new(0,6,0,6)
    for name,color in pairs(LyraThemeStudio.Palette) do
        local b=Instance.new("TextButton"); b.Name="Accent_"..name; b.Text=name; b.TextColor3=Color3.new(1,1,1); b.Font=Enum.Font.GothamMedium; b.TextSize=11; b.BackgroundColor3=color; b.BorderSizePixel=0; b.Parent=swatchFrame; Instance.new("UICorner",b).CornerRadius=UDim.new(0,7)
        b.MouseButton1Click:Connect(function() LyraThemeStudio:SetAccent(color); outline.Color=color; title.TextColor3=color end)
    end
    local neonToggle=Instance.new("TextButton"); neonToggle.Name="NeonToggle"; neonToggle.Size=UDim2.new(1,-16,0,32); neonToggle.Position=UDim2.new(0,8,0,160); neonToggle.BackgroundColor3=Color3.fromRGB(42,32,58); neonToggle.Text="NEON BORDER: ON"; neonToggle.TextColor3=Color3.new(1,1,1); neonToggle.Font=Enum.Font.GothamBold; neonToggle.TextSize=12; neonToggle.Parent=panel; Instance.new("UICorner",neonToggle).CornerRadius=UDim.new(0,8)
    neonToggle.MouseButton1Click:Connect(function() local enabled=LyraThemeStudio:SetNeonEnabled(not LyraThemeStudio.NeonEnabled); neonToggle.Text="NEON BORDER: "..(enabled and "ON" or "OFF") end)
    local intensityLabel=Instance.new("TextLabel"); intensityLabel.Size=UDim2.new(1,-16,0,22); intensityLabel.Position=UDim2.new(0,8,0,202); intensityLabel.BackgroundTransparency=1; intensityLabel.Text="NEON INTENSITY"; intensityLabel.TextColor3=Color3.fromRGB(220,210,235); intensityLabel.Font=Enum.Font.Gotham; intensityLabel.TextSize=11; intensityLabel.Parent=panel
    local intensity=Instance.new("TextBox"); intensity.Name="NeonIntensity"; intensity.Size=UDim2.new(1,-16,0,30); intensity.Position=UDim2.new(0,8,0,226); intensity.BackgroundColor3=Color3.fromRGB(42,32,58); intensity.Text=tostring(LyraThemeStudio.NeonIntensity); intensity.TextColor3=Color3.new(1,1,1); intensity.Font=Enum.Font.Gotham; intensity.TextSize=12; intensity.ClearTextOnFocus=false; intensity.Parent=panel; Instance.new("UICorner",intensity).CornerRadius=UDim.new(0,7)
    intensity.FocusLost:Connect(function() local v=tonumber(intensity.Text); if v then LyraThemeStudio:SetNeonIntensity(v); intensity.Text=tostring(LyraThemeStudio.NeonIntensity) else intensity.Text=tostring(LyraThemeStudio.NeonIntensity) end end)
    local thicknessLabel=Instance.new("TextLabel"); thicknessLabel.Size=UDim2.new(1,-16,0,22); thicknessLabel.Position=UDim2.new(0,8,0,262); thicknessLabel.BackgroundTransparency=1; thicknessLabel.Text="NEON THICKNESS"; thicknessLabel.TextColor3=Color3.fromRGB(220,210,235); thicknessLabel.Font=Enum.Font.Gotham; thicknessLabel.TextSize=11; thicknessLabel.Parent=panel
    local thickness=Instance.new("TextBox"); thickness.Name="NeonThickness"; thickness.Size=UDim2.new(1,-16,0,28); thickness.Position=UDim2.new(0,8,0,286); thickness.BackgroundColor3=Color3.fromRGB(42,32,58); thickness.Text=tostring(LyraThemeStudio.NeonThickness); thickness.TextColor3=Color3.new(1,1,1); thickness.Font=Enum.Font.Gotham; thickness.TextSize=12; thickness.ClearTextOnFocus=false; thickness.Parent=panel; Instance.new("UICorner",thickness).CornerRadius=UDim.new(0,7)
    thickness.FocusLost:Connect(function() local v=tonumber(thickness.Text); if v then LyraThemeStudio:SetNeonThickness(v); thickness.Text=tostring(LyraThemeStudio.NeonThickness) else thickness.Text=tostring(LyraThemeStudio.NeonThickness) end end)
    LyraThemeStudio:Register(panel,{Neon=true,Stroke=2})
    return panel
end

LyraThemeStudio.History = LyraThemeStudio.History or {}
LyraThemeStudio.SavedThemes = LyraThemeStudio.SavedThemes or {}
LyraThemeStudio.Background = LyraThemeStudio.Background or Color3.fromRGB(24,18,36)
LyraThemeStudio.BackgroundTransparency = LyraThemeStudio.BackgroundTransparency or 0.08
LyraThemeStudio.BorderTransparency = LyraThemeStudio.BorderTransparency or 0
LyraThemeStudio.Palette = LyraThemeStudio.Palette or {}
LyraThemeStudio.Palette.Purple = LyraThemeStudio.Palette.Purple or Color3.fromRGB(174,105,255)
LyraThemeStudio.Palette.Pink = LyraThemeStudio.Palette.Pink or Color3.fromRGB(255,90,205)
LyraThemeStudio.Palette.Blue = LyraThemeStudio.Palette.Blue or Color3.fromRGB(70,145,255)
LyraThemeStudio.Palette.Cyan = LyraThemeStudio.Palette.Cyan or Color3.fromRGB(45,220,245)
LyraThemeStudio.Palette.Green = LyraThemeStudio.Palette.Green or Color3.fromRGB(70,220,150)
LyraThemeStudio.Palette.Orange = LyraThemeStudio.Palette.Orange or Color3.fromRGB(255,155,65)
LyraThemeStudio.Palette.Red = LyraThemeStudio.Palette.Red or Color3.fromRGB(255,80,105)
LyraThemeStudio.Palette.White = LyraThemeStudio.Palette.White or Color3.fromRGB(235,235,245)

local function lyraTSHex(color)
    return string.format("#%02X%02X%02X", math.round(color.R*255), math.round(color.G*255), math.round(color.B*255))
end
local function lyraTSFromHex(text)
    if type(text)~="string" then return nil end
    text=text:gsub("#",""):gsub("%s","")
    if #text~=6 or not text:match("^%x+$") then return nil end
    local r=tonumber(text:sub(1,2),16)/255
    local g=tonumber(text:sub(3,4),16)/255
    local b=tonumber(text:sub(5,6),16)/255
    return Color3.new(r,g,b)
end
function LyraThemeStudio:PushHistory()
    table.insert(self.History,1,{Accent=self.Accent,Hex=lyraTSHex(self.Accent),Time=os.time()})
    while #self.History>30 do table.remove(self.History) end
end
function LyraThemeStudio:SetAccentHex(hex,duration)
    local color=lyraTSFromHex(hex)
    if not color then return false,"HEX inválido. Use #RRGGBB." end
    self:PushHistory()
    return self:SetAccent(color,duration)
end
function LyraThemeStudio:SaveTheme(name)
    name=tostring(name or "Theme"):sub(1,32)
    if name=="" then return false,"Nome inválido" end
    self.SavedThemes[name]={Accent={self.Accent.R,self.Accent.G,self.Accent.B},NeonEnabled=self.NeonEnabled,NeonIntensity=self.NeonIntensity,NeonThickness=self.NeonThickness,BackgroundTransparency=self.BackgroundTransparency}
    return true
end
function LyraThemeStudio:LoadTheme(name)
    local data=self.SavedThemes[name]
    if not data then return false,"Tema não encontrado" end
    if type(data.Accent)=="table" then self:SetAccent(Color3.new(data.Accent[1],data.Accent[2],data.Accent[3])) end
    self:SetNeonEnabled(data.NeonEnabled~=false); self:SetNeonIntensity(data.NeonIntensity); self:SetNeonThickness(data.NeonThickness)
    if data.BackgroundTransparency then self.BackgroundTransparency=math.clamp(data.BackgroundTransparency,0,1) end
    return true
end
function LyraThemeStudio:ListSavedThemes()
    local names={}; for name in pairs(self.SavedThemes) do table.insert(names,name) end; table.sort(names); return names
end
function redzlib:ThemeStudioSetAccentHex(hex,duration) return LyraThemeStudio:SetAccentHex(hex,duration) end
function redzlib:ThemeStudioSaveTheme(name) return LyraThemeStudio:SaveTheme(name) end
function redzlib:ThemeStudioLoadTheme(name) return LyraThemeStudio:LoadTheme(name) end
function redzlib:ThemeStudioListSavedThemes() return LyraThemeStudio:ListSavedThemes() end
function redzlib:ThemeStudioGetHistory() return LyraThemeStudio.History end

function redzlib:CreateThemeStudioPanel(parent)
    if typeof(parent)~="Instance" then return nil,"Parent Instance expected" end
    local panel=Instance.new("Frame")
    panel.Name="LyraV18_5ThemeStudio"; panel.Size=UDim2.new(0,340,0,420); panel.Position=UDim2.new(0,20,0,80)
    panel.BackgroundColor3=Color3.fromRGB(24,18,36); panel.BackgroundTransparency=LyraThemeStudio.BackgroundTransparency; panel.BorderSizePixel=0; panel.Parent=parent
    Instance.new("UICorner",panel).CornerRadius=UDim.new(0,14)
    local outline=Instance.new("UIStroke",panel); outline.Name="LyraV18_NeonStroke"; outline.Color=LyraThemeStudio.Accent; outline.Thickness=LyraThemeStudio.NeonThickness; outline.Transparency=1-LyraThemeStudio.NeonIntensity
    local title=Instance.new("TextLabel"); title.Name="Title"; title.Size=UDim2.new(1,-16,0,34); title.Position=UDim2.new(0,8,0,6); title.BackgroundTransparency=1; title.Text="LYRA • STUDIO REVOLUTION"; title.TextColor3=LyraThemeStudio.Accent; title.Font=Enum.Font.GothamBold; title.TextSize=14; title.Parent=panel
    local scroll=Instance.new("ScrollingFrame"); scroll.Name="StudioContent"; scroll.Size=UDim2.new(1,-12,1,-48); scroll.Position=UDim2.new(0,6,0,40); scroll.BackgroundTransparency=1; scroll.BorderSizePixel=0; scroll.ScrollBarThickness=4; scroll.CanvasSize=UDim2.new(0,0,0,0); scroll.AutomaticCanvasSize=Enum.AutomaticSize.Y; scroll.Parent=panel
    local list=Instance.new("UIListLayout",scroll); list.Padding=UDim.new(0,7); list.SortOrder=Enum.SortOrder.LayoutOrder
    local function section(text)
        local label=Instance.new("TextLabel"); label.Size=UDim2.new(1,-8,0,22); label.BackgroundTransparency=1; label.Text=text; label.TextColor3=LyraThemeStudio.Accent; label.Font=Enum.Font.GothamBold; label.TextSize=12; label.TextXAlignment=Enum.TextXAlignment.Left; label.Parent=scroll; return label
    end
    local function field(name,placeholder,default)
        local box=Instance.new("TextBox"); box.Name=name; box.Size=UDim2.new(1,-8,0,32); box.BackgroundColor3=Color3.fromRGB(42,32,58); box.Text=default or ""; box.PlaceholderText=placeholder or ""; box.TextColor3=Color3.new(1,1,1); box.PlaceholderColor3=Color3.fromRGB(180,170,195); box.Font=Enum.Font.Gotham; box.TextSize=12; box.ClearTextOnFocus=false; box.Parent=scroll; Instance.new("UICorner",box).CornerRadius=UDim.new(0,7); return box
    end
    local function action(name,text,callback)
        local b=Instance.new("TextButton"); b.Name=name; b.Size=UDim2.new(1,-8,0,32); b.BackgroundColor3=Color3.fromRGB(42,32,58); b.Text=text; b.TextColor3=Color3.new(1,1,1); b.Font=Enum.Font.GothamMedium; b.TextSize=12; b.Parent=scroll; Instance.new("UICorner",b).CornerRadius=UDim.new(0,8); b.MouseButton1Click:Connect(callback); return b
    end
    local hexBox -- [Lyra Plus] declarado antes da paleta usar
    section("COLOR PALETTE")
    local palette=Instance.new("Frame"); palette.Name="PaletteGrid"; palette.Size=UDim2.new(1,-8,0,96); palette.BackgroundTransparency=1; palette.Parent=scroll
    local grid=Instance.new("UIGridLayout",palette); grid.CellSize=UDim2.new(0,76,0,38); grid.CellPadding=UDim2.new(0,5,0,5)
    for name,color in pairs(LyraThemeStudio.Palette) do
        local b=Instance.new("TextButton"); b.Name="Palette_"..name; b.Text=name; b.TextColor3=Color3.new(1,1,1); b.Font=Enum.Font.GothamMedium; b.TextSize=11; b.BackgroundColor3=color; b.BorderSizePixel=0; b.Parent=palette; Instance.new("UICorner",b).CornerRadius=UDim.new(0,7)
        b.MouseButton1Click:Connect(function() LyraThemeStudio:SetAccent(color); outline.Color=color; title.TextColor3=color; hexBox.Text=lyraTSHex(color) end)
    end
    section("CUSTOM COLOR • HEX")
    hexBox=field("AccentHEX","#RRGGBB",lyraTSHex(LyraThemeStudio.Accent))
    action("ApplyHEX","APPLY HEX",function() local ok=LyraThemeStudio:SetAccentHex(hexBox.Text); if ok then outline.Color=LyraThemeStudio.Accent; title.TextColor3=LyraThemeStudio.Accent; hexBox.Text=lyraTSHex(LyraThemeStudio.Accent) end end)
    section("NEON BORDER")
    action("NeonToggle","NEON BORDER: "..(LyraThemeStudio.NeonEnabled and "ON" or "OFF"),function() LyraThemeStudio:SetNeonEnabled(not LyraThemeStudio.NeonEnabled); outline.Enabled=LyraThemeStudio.NeonEnabled end)
    local intensityBox=field("NeonIntensity","Intensity 0–1",tostring(LyraThemeStudio.NeonIntensity))
    intensityBox.FocusLost:Connect(function() local n=tonumber(intensityBox.Text); if n then LyraThemeStudio:SetNeonIntensity(n); outline.Transparency=1-LyraThemeStudio.NeonIntensity end; intensityBox.Text=tostring(LyraThemeStudio.NeonIntensity) end)
    local thicknessBox=field("NeonThickness","Thickness 0.5–6",tostring(LyraThemeStudio.NeonThickness))
    thicknessBox.FocusLost:Connect(function() local n=tonumber(thicknessBox.Text); if n then LyraThemeStudio:SetNeonThickness(n); outline.Thickness=LyraThemeStudio.NeonThickness end; thicknessBox.Text=tostring(LyraThemeStudio.NeonThickness) end)
    section("THEME SAVE SLOT")
    local themeName=field("ThemeName","Theme name","My Theme")
    action("SaveTheme","SAVE THEME",function() LyraThemeStudio:SaveTheme(themeName.Text) end)
    local loadName=field("LoadThemeName","Name to load","")
    action("LoadTheme","LOAD THEME",function() if LyraThemeStudio:LoadTheme(loadName.Text) then outline.Color=LyraThemeStudio.Accent; title.TextColor3=LyraThemeStudio.Accent; hexBox.Text=lyraTSHex(LyraThemeStudio.Accent) end end)
    section("EXPORT / IMPORT")
    local exportBox=field("ThemeJSON","Export JSON or paste JSON here","") -- [Lyra Plus] declarado antes de ser usado
    action("ExportTheme","EXPORT THEME JSON",function() local result=LyraThemeStudio:Export(); if result then exportBox.Text=result; if setclipboard then pcall(setclipboard, result) end end end)
    action("ImportTheme","IMPORT THEME JSON",function() local ok=LyraThemeStudio:Import(exportBox.Text); if ok then outline.Color=LyraThemeStudio.Accent; title.TextColor3=LyraThemeStudio.Accent; hexBox.Text=lyraTSHex(LyraThemeStudio.Accent) end end)
    section("QUICK TOOLS")
    action("RandomColor","RANDOM ACCENT",function() local c=Color3.fromRGB(math.random(25,255),math.random(25,255),math.random(25,255)); LyraThemeStudio:SetAccent(c); outline.Color=c; title.TextColor3=c; hexBox.Text=lyraTSHex(c) end)
    action("ResetTheme","RESET THEME",function() LyraThemeStudio:SetAccent(Color3.fromRGB(174,105,255)); LyraThemeStudio:SetNeonEnabled(true); LyraThemeStudio:SetNeonIntensity(0.65); LyraThemeStudio:SetNeonThickness(1.6); outline.Color=LyraThemeStudio.Accent; title.TextColor3=LyraThemeStudio.Accent; hexBox.Text=lyraTSHex(LyraThemeStudio.Accent) end)
    LyraThemeStudio:Register(panel,{Neon=true,Stroke=2})
    return panel
end

function redzlib:LyraStudioSyncAccent(color)
    if typeof(color) ~= "Color3" then return false end
    return self:SetAccentColor(color)
end
function redzlib:LyraStudioGetAccent() return Theme["Color Theme"] end

-- =====================================================================================
--  LYRA PLUS 4.0  •  Configs, Flags API, busca global, favoritos, tooltips, bloqueio,
--  dependências, desfazer/refazer, HUD (watermark), lista de keybinds, idiomas e mais.
-- =====================================================================================
local LyraPlusLoaded = (function()
    local Plus = {Version = "4.0.0", Registry = {}, Windows = {}, Binds = {}, NoDecorate = 0, Applying = 0}
    redzlib.Plus = Plus
    redzlib.Info.Version = "4.0.0"

    local Save = redzlib.Save
    Save.Favorites = type(Save.Favorites) == "table" and Save.Favorites or {}
    Save.AutoLoad = type(Save.AutoLoad) == "table" and Save.AutoLoad or {}

    local TextService = game:GetService("TextService")
    local StatsService = game:GetService("Stats")

    local Registry = Plus.Registry
    local ByFlag = {}
    local ByObject = setmetatable({}, {__mode = "k"})

    local function Persist() SaveJson("Lyra library V1.json", Save) end
    local function GuiScale()
        local s = ScreenGui:FindFirstChild("Scale")
        return (s and s:IsA("UIScale") and s.Scale > 0) and s.Scale or 1
    end
    local function IsPointer(input)
        return input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch
    end
    local function Copy(v)
        if type(v) ~= "table" then return v end
        local out = {}
        for k, x in pairs(v) do out[k] = Copy(x) end
        return out
    end

    -- =============================== JANITOR ===============================
    -- Junta conexões/instâncias/funções e limpa tudo de uma vez.
    local JanitorMT = {}
    JanitorMT.__index = JanitorMT
    function JanitorMT:Add(item) table.insert(self._items, item); return item end
    function JanitorMT:Cleanup()
        local items = self._items
        for i = #items, 1, -1 do
            local it = items[i]
            items[i] = nil
            local kind = typeof(it)
            if kind == "RBXScriptConnection" then
                it:Disconnect()
            elseif kind == "Instance" then
                pcall(it.Destroy, it)
            elseif kind == "thread" then
                pcall(task.cancel, it)
            elseif type(it) == "function" then
                pcall(it)
            elseif type(it) == "table" then
                if type(it.Disconnect) == "function" then pcall(it.Disconnect, it)
                elseif type(it.Cleanup) == "function" then pcall(it.Cleanup, it)
                elseif type(it.Destroy) == "function" then pcall(it.Destroy, it) end
            end
        end
    end
    JanitorMT.Destroy = JanitorMT.Cleanup
    function redzlib:NewJanitor() return setmetatable({_items = {}}, JanitorMT) end
    local Global = redzlib:NewJanitor()
    Plus.Janitor = Global

    -- =============================== IDIOMAS ===============================
    -- pt e a base: as chaves em portugues sao o proprio texto da interface.
    -- Os outros idiomas traduzem tanto as chaves curtas (T"Search") quanto
    -- o texto em portugues que aparece na tela (Translate"Tema aleatorio").
    local Lang = {
        Current = type(Save.Language) == "string" and Save.Language or "pt",
        Dict = {}, Labels = setmetatable({}, {__mode = "k"}), Order = {"pt", "en", "es", "id", "ru"}
    }
    Lang.Names = {
        pt = {Flag = "\u{1F1E7}\u{1F1F7}", Native = "Portugues", Short = "PT"},
        en = {Flag = "\u{1F1FA}\u{1F1F8}", Native = "English", Short = "EN"},
        es = {Flag = "\u{1F1EA}\u{1F1F8}", Native = "Espanol", Short = "ES"},
        id = {Flag = "\u{1F1EE}\u{1F1E9}", Native = "Indonesia", Short = "ID"},
        ru = {Flag = "\u{1F1F7}\u{1F1FA}", Native = "Russkiy", Short = "RU"}
    }
    Lang.Names.pt.Native = "Português"
    Lang.Names.es.Native = "Español"
    Lang.Names.ru.Native = "Русский"

    Lang.Dict.pt = {
        Search = "Buscar elementos...", NoResults = "Nenhum resultado", Locked = "Bloqueado",
        Favorite = "Favoritar", Unfavorite = "Remover dos favoritos", Reset = "Resetar ao padrão",
        CopyFlag = "Copiar flag", Favorites = "Favoritos", Keybinds = "Keybinds",
        NoFavorites = "Clique com o botão direito (ou segure) em um elemento para favoritar.",
        ConfigSaved = "Config salva", ConfigLoaded = "Config carregada", ConfigDeleted = "Config apagada",
        ConfigMissing = "Config não encontrada", ConfigNameEmpty = "Digite um nome para a config",
        Undo = "Desfeito", Redo = "Refeito", NothingToUndo = "Nada para desfazer", Copied = "Copiado!",
        Configs = "Configs", ConfigName = "Nome da config", ConfigList = "Configs salvas", Save = "Salvar",
        Load = "Carregar", Delete = "Apagar", Refresh = "Atualizar lista", AutoLoad = "Carregar automaticamente",
        Export = "Exportar (copiar)", Import = "Importar JSON", ImportPaste = "Cole o JSON aqui",
        Imported = "Config importada", InvalidJson = "JSON inválido", ConfirmDelete = "Apagar a config \"%s\"?",
        Yes = "Sim", No = "Não", Player = "Jogador", NoFileSystem = "Seu executor não suporta arquivos",
        AutoLoadSet = "Autoload: %s", AutoLoadOff = "Autoload desligado", Tab = "Aba",
        GuideSkip = "Pular", GuideNext = "Próximo", GuideDone = "Pronto", WheelAdd = "Adicionar",
        OpenTab = "Abrir aba", TabFavOff = "Favoritar", TabFavOn = "Favorita", PeekEmpty = "Sem funções aqui", PeekOne = "1 função", PeekCount = "%s funções", PeekOnOne = "1 ligada", PeekOn = "%s ligadas",
        ViewList = "Lista", ViewCards = "Cartões", CreateMine = "Criar o meu", YourName = "Escreve o nome", Cancel = "Cancelar", Sure = "Apagar?", TabsMini = "Abas só com ícone",
        GuideSearch = "Busca", GuideSearchText = "Escreve o nome e acha qualquer aba na hora.",
        GuideTabs = "Suas abas", GuideTabsText = "Pega na mãozinha da aba e arrasta para colocar na ordem que quiser.",
        GuideFav = "Favoritos", GuideFavText = "Segura uma função e toca em Favoritar. Ela vai para a roda rápida.",
        GuideWheel = "Roda rápida", GuideWheelText = "Segura o logo e suas favoritas abrem em volta dele.", GuideWheelTap = "Toca no logo e suas favoritas abrem em volta dele.",
        GuideLang = "Idioma", GuideLangText = "Toca aqui para trocar o idioma do hub.",
        SearchTabs = "Buscar aba...", NoTabs = "Nenhuma aba",
        Language = "Idioma", LanguageSet = "Idioma: %s", ChooseLanguage = "Escolher idioma",
        ChristmasEve = "Véspera de Natal", MerryChristmas = "Feliz Natal", HappyNewYear = "Feliz Ano Novo!",
        ChristmasInDay = "Natal em %d dia", ChristmasInDays = "Natal em %d dias",
        NewYearInDay = "Ano Novo em %d dia", NewYearInDays = "Ano Novo em %d dias"
    }

    Lang.Dict.en = {
        Search = "Search elements...", NoResults = "No results", Locked = "Locked",
        Favorite = "Add to favorites", Unfavorite = "Remove from favorites", Reset = "Reset to default",
        CopyFlag = "Copy flag", Favorites = "Favorites", Keybinds = "Keybinds",
        NoFavorites = "Right-click (or hold) an element to add it to favorites.",
        ConfigSaved = "Config saved", ConfigLoaded = "Config loaded", ConfigDeleted = "Config deleted",
        ConfigMissing = "Config not found", ConfigNameEmpty = "Type a config name",
        Undo = "Undone", Redo = "Redone", NothingToUndo = "Nothing to undo", Copied = "Copied!",
        Configs = "Configs", ConfigName = "Config name", ConfigList = "Saved configs", Save = "Save",
        Load = "Load", Delete = "Delete", Refresh = "Refresh list", AutoLoad = "Auto load",
        Export = "Export (copy)", Import = "Import JSON", ImportPaste = "Paste JSON here",
        Imported = "Config imported", InvalidJson = "Invalid JSON", ConfirmDelete = "Delete config \"%s\"?",
        Yes = "Yes", No = "No", Player = "Player", NoFileSystem = "Your executor does not support files",
        AutoLoadSet = "Autoload: %s", AutoLoadOff = "Autoload off", Tab = "Tab",
        GuideSkip = "Skip", GuideNext = "Next", GuideDone = "Done", WheelAdd = "Add",
        OpenTab = "Open tab", TabFavOff = "Favorite", TabFavOn = "Favorited", PeekEmpty = "Nothing here", PeekOne = "1 function", PeekCount = "%s functions", PeekOnOne = "1 on", PeekOn = "%s on",
        ViewList = "List", ViewCards = "Cards", CreateMine = "Create mine", YourName = "Type the name", Cancel = "Cancel", Sure = "Delete?", TabsMini = "Icon-only tabs",
        GuideSearch = "Search", GuideSearchText = "Type a name and find any tab right away.",
        GuideTabs = "Your tabs", GuideTabsText = "Grab the little hand on a tab and drag it to any order you like.",
        GuideFav = "Favorites", GuideFavText = "Hold a function and tap Favorite. It goes to the quick wheel.",
        GuideWheel = "Quick wheel", GuideWheelText = "Hold the logo and your favorites open around it.", GuideWheelTap = "Tap the logo and your favorites open around it.",
        GuideLang = "Language", GuideLangText = "Tap here to change the hub language.",
        SearchTabs = "Search tab...", NoTabs = "No tabs",
        Language = "Language", LanguageSet = "Language: %s", ChooseLanguage = "Choose language",
        ChristmasEve = "Christmas Eve", MerryChristmas = "Merry Christmas", HappyNewYear = "Happy New Year!",
        ChristmasInDay = "Christmas in %d day", ChristmasInDays = "Christmas in %d days",
        NewYearInDay = "New Year in %d day", NewYearInDays = "New Year in %d days",
        -- seções
        ["APARÊNCIA • TEMAS"] = "APPEARANCE • THEMES",
        ["THEME CREATOR • COR PERSONALIZADA"] = "THEME CREATOR • CUSTOM COLOR",
        ["FONT STUDIO • 50 FONTES"] = "FONT STUDIO • 50 FONTS",
        ["UI DESIGNER • INTERFACE"] = "UI DESIGNER • INTERFACE",
        ["NOTIFICATION STUDIO • FEEDBACK"] = "NOTIFICATION STUDIO • FEEDBACK",
        ["ANIMATION STUDIO • MOVIMENTO"] = "ANIMATION STUDIO • MOTION",
        ["BACKGROUND STUDIO • PLANOS DE FUNDO"] = "BACKGROUND STUDIO • BACKGROUNDS",
        ["EFFECTS STUDIO • EFEITOS"] = "EFFECTS STUDIO • EFFECTS",
        ["WIDGET CREATOR • INDICADORES"] = "WIDGET CREATOR • INDICATORS",
        ["ICON STUDIO • ÍCONES"] = "ICON STUDIO • ICONS",
        ["LAYOUT STUDIO • ORGANIZAÇÃO"] = "LAYOUT STUDIO • LAYOUT",
        ["SOUND STUDIO • ÁUDIO"] = "SOUND STUDIO • AUDIO",
        ["CURSOR STUDIO • CURSOR"] = "CURSOR STUDIO • CURSOR",
        ["PRESET MANAGER • CONFIGURAÇÕES"] = "PRESET MANAGER • SETTINGS",
        ["DESEMPENHO • OTIMIZAÇÃO"] = "PERFORMANCE • OPTIMIZATION",
        ["JANELA • TAMANHO E POSIÇÃO"] = "WINDOW • SIZE AND POSITION",
        ["FORMAS • CANTOS E TEXTO"] = "SHAPES • CORNERS AND TEXT",
        ["VISUAL • ANIMAÇÕES E EFEITOS"] = "VISUAL • ANIMATIONS AND EFFECTS",
        ["NATAL • DECORAÇÃO 🎄"] = "CHRISTMAS • DECORATION 🎄",
        ["FUNDO • IMAGEM E COR"] = "BACKGROUND • IMAGE AND COLOR",
        ["AURORA • BRILHO DO TOPO"] = "AURORA • TOP GLOW",
        ["PERSONAGEM • IMAGEM DECORATIVA"] = "CHARACTER • DECORATIVE IMAGE",
        ["RGB • MODO ARCO-ÍRIS"] = "RGB • RAINBOW MODE",
        ["TELA • DESFOQUE E ESCURECER"] = "SCREEN • BLUR AND DIM",
        ["HUD • EXTRAS"] = "HUD • EXTRAS",
        ["RESTAURAR • EXTRAS"] = "RESTORE • EXTRAS",
        ["IDIOMA • LANGUAGE"] = "LANGUAGE • IDIOMA",
        -- elementos
        ["Tema predefinido"] = "Preset theme", ["Tema aleatório"] = "Random theme",
        ["Cor principal"] = "Accent color", ["Vermelho (R)"] = "Red (R)", ["Verde (G)"] = "Green (G)", ["Azul (B)"] = "Blue (B)",
        ["Copiar HEX da cor atual"] = "Copy current color HEX", ["Selecionar fonte"] = "Select font",
        ["Aplicar fonte selecionada"] = "Apply selected font", ["Restaurar fonte original"] = "Restore original font",
        ["Escala da interface"] = "Interface scale", ["Tamanho dos ícones"] = "Icon size",
        ["Transparência da janela"] = "Window transparency", ["Transparência do fundo"] = "Background transparency",
        ["Espessura da borda principal"] = "Main border thickness", ["Transparência da borda"] = "Border transparency",
        ["Borda neon"] = "Neon border", ["Brilho da borda"] = "Border glow", ["Intensidade do neon"] = "Neon intensity",
        ["Sincronizar bordas neon com a cor principal"] = "Sync neon borders with accent color",
        ["Modo Glass"] = "Glass mode", ["Curvatura do slider"] = "Slider roundness",
        ["Flex direcional dos sliders"] = "Slider directional flex", ["Animações da interface"] = "Interface animations",
        ["Transições suaves"] = "Smooth transitions", ["Reduzir movimento"] = "Reduce motion",
        ["Escala ao arrastar"] = "Scale while dragging", ["Feedback visual de toque"] = "Touch feedback",
        ["Partículas cósmicas"] = "Cosmic particles", ["Intensidade de partículas"] = "Particle intensity",
        ["Velocidade dos efeitos (segundos)"] = "Effect speed (seconds)",
        ["Indicadores visuais da interface"] = "Interface indicators", ["Ativar sons da interface"] = "Enable interface sounds",
        ["Volume dos sons"] = "Sound volume", ["ID do som (Roblox)"] = "Sound ID (Roblox)", ["Som pronto"] = "Preset sound",
        ["Testar som"] = "Test sound", ["Toca uma prévia ao escolher"] = "Plays a preview when picked",
        ["Salvar configurações visuais"] = "Save visual settings", ["Modo desempenho"] = "Performance mode",
        ["Avisos de Ativado/Desativado"] = "On/Off notices", ["Barra colorida nos toggles ligados"] = "Colored bar on active toggles",
        ["Tamanho da janela"] = "Window size", ["Largura das abas"] = "Tab width", ["Centralizar janela"] = "Center window",
        ["Travar posição da janela"] = "Lock window position", ["Testar animação da janela"] = "Test window animation",
        ["Animação ao abrir/fechar"] = "Open/close animation", ["Arredondamento dos cantos"] = "Corner roundness",
        ["Tamanho do texto (%)"] = "Text size (%)", ["Neve caindo"] = "Falling snow",
        ["Pisca-pisca de Natal"] = "Christmas lights", ["Brilhos dourados"] = "Golden sparkles",
        ["Contagem para o Natal"] = "Christmas countdown", ["Aplicar tema Natal"] = "Apply Christmas theme",
        ["Vermelho, verde e dourado"] = "Red, green and gold", ["Mostrar imagem de fundo"] = "Show background image",
        ["Imagem de fundo"] = "Background image", ["Imagens prontas"] = "Preset images",
        ["ID da imagem de fundo"] = "Background image ID", ["Ajuste da imagem"] = "Image fit",
        ["Restaurar fundo original"] = "Restore original background", ["Tom do fundo"] = "Background tint",
        ["Intensidade do tom (%)"] = "Tint strength (%)", ["Cor da aurora"] = "Aurora color",
        ["Mostrar personagem"] = "Show character", ["ID da imagem do personagem"] = "Character image ID",
        ["Restaurar personagem original"] = "Restore original character",
        ["Modo arco-íris (cor animada)"] = "Rainbow mode (animated color)", ["Velocidade do arco-íris"] = "Rainbow speed",
        ["Desfoque do jogo atrás"] = "Blur the game behind", ["Escurecer o jogo (%)"] = "Dim the game (%)",
        ["Watermark (FPS • ping • hora)"] = "Watermark (FPS • ping • time)",
        ["Lista de keybinds na tela"] = "On-screen keybind list", ["Botão de busca na barra"] = "Search button in the bar",
        ["Idioma da biblioteca"] = "Library language", ["Resetar personalizações extras"] = "Reset extra customizations",
        ["Volta tudo desta parte ao padrão"] = "Returns this section to default",
        ["Barra de busca das abas"] = "Tab search bar",
        ["Linha de vidro no topo"] = "Glass line on top",
        ["Botão de idioma na barra"] = "Language button in the bar", ["Fica ao lado da contagem do Natal"] = "Sits next to the Christmas countdown",
        -- ---- termos comuns de hub (o que o seu script escreve) ----
        ["Protecoes"] = "Protections",
        ["Proteções"] = "Protections",
        ["Configuração"] = "Settings",
        ["Cores"] = "Colors",
        ["Animações"] = "Animations",
        ["Sugestão"] = "Suggestion",
        ["Quantidade de Bombas"] = "Bomb amount",
        ["Pegar Bombas"] = "Get bombs",
        ["Explodir Bombas"] = "Explode bombs",
        ["Parar/Começar Spam(Sniper)"] = "Stop/Start spam (Sniper)",
        ["Atualizar Lista"] = "Refresh list",
        ["Novos Métodos"] = "New methods",
        ["Chat Rápido"] = "Quick chat",
        ["Digite sua mensagem..."] = "Type your message...",
        ["Enviar"] = "Send",
        ["Jogador"] = "Player",
        ["Jogadores"] = "Players",
        ["Ferramentas"] = "Tools",
        ["Veículo"] = "Vehicle",
        ["Casa"] = "House",
        ["Personagem"] = "Character",
        ["Velocidade"] = "Speed",
        ["Velocidade do personagem"] = "Walk speed",
        ["Velocidade do carro"] = "Car speed",
        ["Pular mais alto"] = "Higher jump",
        ["Pular"] = "Jump",
        ["Correr"] = "Run",
        ["Gravidade"] = "Gravity",
        ["Voar"] = "Fly",
        ["Atravessar paredes"] = "Noclip",
        ["Teleportar"] = "Teleport",
        ["Teleporte"] = "Teleport",
        ["Seguir"] = "Follow",
        ["Trazer"] = "Bring",
        ["Matar"] = "Kill",
        ["Congelar"] = "Freeze",
        ["Infinito"] = "Infinite",
        ["Automático"] = "Auto",
        ["Ativar"] = "Enable",
        ["Desativar"] = "Disable",
        ["Mensagem"] = "Message",
        ["Nome"] = "Name",
        ["Lista"] = "List",
        ["Todos"] = "Everyone",
        ["Nenhum"] = "None",
        ["Aleatório"] = "Random",
        ["Salvar"] = "Save",
        ["Carregar"] = "Load",
        ["Apagar"] = "Delete",
        ["Resetar"] = "Reset",
        ["Voltar"] = "Back",
        ["Fechar"] = "Close",
        ["Abrir"] = "Open",
        ["Mostrar"] = "Show",
        ["Esconder"] = "Hide",
        ["Tamanho"] = "Size",
        ["Cor"] = "Color",
        ["Fundo"] = "Background",
        ["Som"] = "Sound",
        ["Música"] = "Music",
        ["Tempo"] = "Time",
        ["Atraso"] = "Delay",
        ["Distância"] = "Distance",
        ["Quantidade"] = "Amount",
        ["Dinheiro"] = "Money",
        ["Loja"] = "Shop",
        ["Inventário"] = "Inventory",
        ["Arma"] = "Weapon",
        ["Amigos"] = "Friends",
        ["Servidor"] = "Server",
        ["Novo servidor"] = "New server",
        ["Entrar"] = "Join",
        ["Sair"] = "Leave",
        ["Reconectar"] = "Rejoin",
        ["Copiar"] = "Copy",
        ["Executar"] = "Execute",
        ["Créditos"] = "Credits",
        ["Informações"] = "Info",
        ["Ajuda"] = "Help",
        ["Ativado"] = "Enabled", ["Desativado"] = "Disabled", ["Executado"] = "Done",
        ["Toggle verde (estilo iOS)"] = "Green toggle (iOS style)", ["Limite de FPS"] = "FPS limit", ["Sem limite"] = "Unlimited", ["Para telas de 120/144 Hz"] = "For 120/144 Hz screens",
        ["Tradução automática (internet)"] = "Auto translate (internet)", ["Traduz tudo do hub, até o que não está no dicionário"] = "Translates everything in the hub, even what is not in the dictionary",
        ["Modo leve (mais FPS)"] = "Lite mode (more FPS)", ["Tira desfoque, neve, luzes e partículas"] = "Removes blur, snow, lights and particles",
        ["Tecla para abrir/fechar"] = "Open/close key", ["Esc ou Backspace para limpar"] = "Esc or Backspace to clear"
    }

    Lang.Dict.es = {
        Search = "Buscar elementos...", NoResults = "Sin resultados", Locked = "Bloqueado",
        Favorite = "Añadir a favoritos", Unfavorite = "Quitar de favoritos", Reset = "Restablecer",
        CopyFlag = "Copiar flag", Favorites = "Favoritos", Keybinds = "Atajos",
        NoFavorites = "Clic derecho (o mantén pulsado) en un elemento para añadirlo.",
        ConfigSaved = "Config guardada", ConfigLoaded = "Config cargada", ConfigDeleted = "Config borrada",
        ConfigMissing = "Config no encontrada", ConfigNameEmpty = "Escribe un nombre",
        Undo = "Deshecho", Redo = "Rehecho", NothingToUndo = "Nada que deshacer", Copied = "¡Copiado!",
        Configs = "Configs", ConfigName = "Nombre", ConfigList = "Configs guardadas", Save = "Guardar",
        Load = "Cargar", Delete = "Borrar", Refresh = "Actualizar", AutoLoad = "Carga automática",
        Export = "Exportar (copiar)", Import = "Importar JSON", ImportPaste = "Pega el JSON aquí",
        Imported = "Config importada", InvalidJson = "JSON inválido", ConfirmDelete = "¿Borrar \"%s\"?",
        Yes = "Sí", No = "No", Player = "Jugador", NoFileSystem = "Tu executor no soporta archivos",
        AutoLoadSet = "Autoload: %s", AutoLoadOff = "Autoload apagado", Tab = "Pestaña",
        GuideSkip = "Saltar", GuideNext = "Siguiente", GuideDone = "Listo", WheelAdd = "Añadir",
        OpenTab = "Abrir", TabFavOff = "Favorita", TabFavOn = "Es favorita", PeekEmpty = "Sin funciones", PeekOne = "1 función", PeekCount = "%s funciones", PeekOnOne = "1 activa", PeekOn = "%s activas",
        ViewList = "Lista", ViewCards = "Tarjetas", CreateMine = "Crear el mío", YourName = "Escribe el nombre", Cancel = "Cancelar", Sure = "¿Borrar?", TabsMini = "Pestañas solo con icono",
        GuideSearch = "Buscar", GuideSearchText = "Escribe el nombre y encuentra cualquier pestaña al instante.",
        GuideTabs = "Tus pestañas", GuideTabsText = "Agarra la manita de la pestaña y arrástrala para ordenarla.",
        GuideFav = "Favoritos", GuideFavText = "Mantén pulsada una función y toca Favorito. Irá a la rueda rápida.",
        GuideWheel = "Rueda rápida", GuideWheelText = "Mantén pulsado el logo y tus favoritos se abren alrededor.", GuideWheelTap = "Toca el logo y tus favoritos se abren alrededor.",
        GuideLang = "Idioma", GuideLangText = "Toca aquí para cambiar el idioma del hub.",
        SearchTabs = "Buscar pestaña...", NoTabs = "Sin pestañas",
        Language = "Idioma", LanguageSet = "Idioma: %s", ChooseLanguage = "Elegir idioma",
        ChristmasEve = "Nochebuena", MerryChristmas = "Feliz Navidad", HappyNewYear = "¡Feliz Año Nuevo!",
        ChristmasInDay = "Navidad en %d día", ChristmasInDays = "Navidad en %d días",
        NewYearInDay = "Año Nuevo en %d día", NewYearInDays = "Año Nuevo en %d días",
        ["APARÊNCIA • TEMAS"] = "APARIENCIA • TEMAS",
        ["THEME CREATOR • COR PERSONALIZADA"] = "THEME CREATOR • COLOR PERSONALIZADO",
        ["FONT STUDIO • 50 FONTES"] = "FONT STUDIO • 50 FUENTES",
        ["UI DESIGNER • INTERFACE"] = "UI DESIGNER • INTERFAZ",
        ["NOTIFICATION STUDIO • FEEDBACK"] = "NOTIFICATION STUDIO • AVISOS",
        ["ANIMATION STUDIO • MOVIMENTO"] = "ANIMATION STUDIO • MOVIMIENTO",
        ["BACKGROUND STUDIO • PLANOS DE FUNDO"] = "BACKGROUND STUDIO • FONDOS",
        ["EFFECTS STUDIO • EFEITOS"] = "EFFECTS STUDIO • EFECTOS",
        ["WIDGET CREATOR • INDICADORES"] = "WIDGET CREATOR • INDICADORES",
        ["ICON STUDIO • ÍCONES"] = "ICON STUDIO • ICONOS",
        ["LAYOUT STUDIO • ORGANIZAÇÃO"] = "LAYOUT STUDIO • ORGANIZACIÓN",
        ["SOUND STUDIO • ÁUDIO"] = "SOUND STUDIO • AUDIO",
        ["CURSOR STUDIO • CURSOR"] = "CURSOR STUDIO • CURSOR",
        ["PRESET MANAGER • CONFIGURAÇÕES"] = "PRESET MANAGER • AJUSTES",
        ["DESEMPENHO • OTIMIZAÇÃO"] = "RENDIMIENTO • OPTIMIZACIÓN",
        ["JANELA • TAMANHO E POSIÇÃO"] = "VENTANA • TAMAÑO Y POSICIÓN",
        ["FORMAS • CANTOS E TEXTO"] = "FORMAS • ESQUINAS Y TEXTO",
        ["VISUAL • ANIMAÇÕES E EFEITOS"] = "VISUAL • ANIMACIONES Y EFECTOS",
        ["NATAL • DECORAÇÃO 🎄"] = "NAVIDAD • DECORACIÓN 🎄",
        ["FUNDO • IMAGEM E COR"] = "FONDO • IMAGEN Y COLOR",
        ["AURORA • BRILHO DO TOPO"] = "AURORA • BRILLO SUPERIOR",
        ["PERSONAGEM • IMAGEM DECORATIVA"] = "PERSONAJE • IMAGEN DECORATIVA",
        ["RGB • MODO ARCO-ÍRIS"] = "RGB • MODO ARCOÍRIS",
        ["TELA • DESFOQUE E ESCURECER"] = "PANTALLA • DESENFOQUE Y OSCURECER",
        ["HUD • EXTRAS"] = "HUD • EXTRAS",
        ["RESTAURAR • EXTRAS"] = "RESTAURAR • EXTRAS",
        ["IDIOMA • LANGUAGE"] = "IDIOMA • LANGUAGE",
        ["Tema predefinido"] = "Tema predefinido", ["Tema aleatório"] = "Tema aleatorio",
        ["Cor principal"] = "Color principal", ["Vermelho (R)"] = "Rojo (R)", ["Verde (G)"] = "Verde (G)", ["Azul (B)"] = "Azul (B)",
        ["Copiar HEX da cor atual"] = "Copiar HEX del color actual", ["Selecionar fonte"] = "Elegir fuente",
        ["Aplicar fonte selecionada"] = "Aplicar fuente elegida", ["Restaurar fonte original"] = "Restaurar fuente original",
        ["Escala da interface"] = "Escala de la interfaz", ["Tamanho dos ícones"] = "Tamaño de los iconos",
        ["Transparência da janela"] = "Transparencia de la ventana", ["Transparência do fundo"] = "Transparencia del fondo",
        ["Espessura da borda principal"] = "Grosor del borde principal", ["Transparência da borda"] = "Transparencia del borde",
        ["Borda neon"] = "Borde neón", ["Brilho da borda"] = "Brillo del borde", ["Intensidade do neon"] = "Intensidad del neón",
        ["Sincronizar bordas neon com a cor principal"] = "Sincronizar bordes neón con el color principal",
        ["Modo Glass"] = "Modo Glass", ["Curvatura do slider"] = "Curvatura del slider",
        ["Flex direcional dos sliders"] = "Flex direccional de los sliders", ["Animações da interface"] = "Animaciones de la interfaz",
        ["Transições suaves"] = "Transiciones suaves", ["Reduzir movimento"] = "Reducir movimiento",
        ["Escala ao arrastar"] = "Escala al arrastrar", ["Feedback visual de toque"] = "Respuesta visual al tocar",
        ["Partículas cósmicas"] = "Partículas cósmicas", ["Intensidade de partículas"] = "Intensidad de partículas",
        ["Velocidade dos efeitos (segundos)"] = "Velocidad de los efectos (segundos)",
        ["Indicadores visuais da interface"] = "Indicadores de la interfaz", ["Ativar sons da interface"] = "Activar sonidos de la interfaz",
        ["Volume dos sons"] = "Volumen", ["ID do som (Roblox)"] = "ID del sonido (Roblox)", ["Som pronto"] = "Sonido predefinido",
        ["Testar som"] = "Probar sonido", ["Toca uma prévia ao escolher"] = "Reproduce una muestra al elegir",
        ["Salvar configurações visuais"] = "Guardar ajustes visuales", ["Modo desempenho"] = "Modo rendimiento",
        ["Avisos de Ativado/Desativado"] = "Avisos de Activado/Desactivado", ["Barra colorida nos toggles ligados"] = "Barra de color en los toggles activos",
        ["Tamanho da janela"] = "Tamaño de la ventana", ["Largura das abas"] = "Ancho de las pestañas", ["Centralizar janela"] = "Centrar ventana",
        ["Travar posição da janela"] = "Fijar posición de la ventana", ["Testar animação da janela"] = "Probar animación de la ventana",
        ["Animação ao abrir/fechar"] = "Animación al abrir/cerrar", ["Arredondamento dos cantos"] = "Redondeo de las esquinas",
        ["Tamanho do texto (%)"] = "Tamaño del texto (%)", ["Neve caindo"] = "Nieve cayendo",
        ["Pisca-pisca de Natal"] = "Luces de Navidad", ["Brilhos dourados"] = "Destellos dorados",
        ["Contagem para o Natal"] = "Cuenta atrás para Navidad", ["Aplicar tema Natal"] = "Aplicar tema de Navidad",
        ["Vermelho, verde e dourado"] = "Rojo, verde y dorado", ["Mostrar imagem de fundo"] = "Mostrar imagen de fondo",
        ["Imagem de fundo"] = "Imagen de fondo", ["Imagens prontas"] = "Imágenes predefinidas",
        ["ID da imagem de fundo"] = "ID de la imagen de fondo", ["Ajuste da imagem"] = "Ajuste de la imagen",
        ["Restaurar fundo original"] = "Restaurar fondo original", ["Tom do fundo"] = "Tono del fondo",
        ["Intensidade do tom (%)"] = "Intensidad del tono (%)", ["Cor da aurora"] = "Color de la aurora",
        ["Mostrar personagem"] = "Mostrar personaje", ["ID da imagem do personagem"] = "ID de la imagen del personaje",
        ["Restaurar personagem original"] = "Restaurar personaje original",
        ["Modo arco-íris (cor animada)"] = "Modo arcoíris (color animado)", ["Velocidade do arco-íris"] = "Velocidad del arcoíris",
        ["Desfoque do jogo atrás"] = "Desenfoque del juego detrás", ["Escurecer o jogo (%)"] = "Oscurecer el juego (%)",
        ["Watermark (FPS • ping • hora)"] = "Watermark (FPS • ping • hora)",
        ["Lista de keybinds na tela"] = "Lista de atajos en pantalla", ["Botão de busca na barra"] = "Botón de búsqueda en la barra",
        ["Idioma da biblioteca"] = "Idioma de la biblioteca", ["Resetar personalizações extras"] = "Restablecer ajustes extra",
        ["Volta tudo desta parte ao padrão"] = "Devuelve esta sección a los valores por defecto",
        ["Barra de busca das abas"] = "Barra de búsqueda de pestañas",
        ["Linha de vidro no topo"] = "Línea de vidrio arriba",
        ["Botão de idioma na barra"] = "Botón de idioma en la barra", ["Fica ao lado da contagem do Natal"] = "Está al lado de la cuenta atrás de Navidad",
        -- ---- termos comuns de hub (o que o seu script escreve) ----
        ["Protecoes"] = "Protecciones",
        ["Proteções"] = "Protecciones",
        ["Configuração"] = "Ajustes",
        ["Cores"] = "Colores",
        ["Animações"] = "Animaciones",
        ["Sugestão"] = "Sugerencia",
        ["Quantidade de Bombas"] = "Cantidad de bombas",
        ["Pegar Bombas"] = "Coger bombas",
        ["Explodir Bombas"] = "Explotar bombas",
        ["Parar/Começar Spam(Sniper)"] = "Parar/Iniciar spam (Sniper)",
        ["Atualizar Lista"] = "Actualizar lista",
        ["Novos Métodos"] = "Nuevos métodos",
        ["Chat Rápido"] = "Chat rápido",
        ["Digite sua mensagem..."] = "Escribe tu mensaje...",
        ["Enviar"] = "Enviar",
        ["Jogador"] = "Jugador",
        ["Jogadores"] = "Jugadores",
        ["Ferramentas"] = "Herramientas",
        ["Veículo"] = "Vehículo",
        ["Casa"] = "Casa",
        ["Personagem"] = "Personaje",
        ["Velocidade"] = "Velocidad",
        ["Velocidade do personagem"] = "Velocidad del personaje",
        ["Velocidade do carro"] = "Velocidad del coche",
        ["Pular mais alto"] = "Saltar más alto",
        ["Pular"] = "Saltar",
        ["Correr"] = "Correr",
        ["Gravidade"] = "Gravedad",
        ["Voar"] = "Volar",
        ["Atravessar paredes"] = "Atravesar paredes",
        ["Teleportar"] = "Teletransportar",
        ["Teleporte"] = "Teletransporte",
        ["Seguir"] = "Seguir",
        ["Trazer"] = "Traer",
        ["Matar"] = "Matar",
        ["Congelar"] = "Congelar",
        ["Infinito"] = "Infinito",
        ["Automático"] = "Automático",
        ["Ativar"] = "Activar",
        ["Desativar"] = "Desactivar",
        ["Mensagem"] = "Mensaje",
        ["Nome"] = "Nombre",
        ["Lista"] = "Lista",
        ["Todos"] = "Todos",
        ["Nenhum"] = "Ninguno",
        ["Aleatório"] = "Aleatorio",
        ["Salvar"] = "Guardar",
        ["Carregar"] = "Cargar",
        ["Apagar"] = "Borrar",
        ["Resetar"] = "Restablecer",
        ["Voltar"] = "Volver",
        ["Fechar"] = "Cerrar",
        ["Abrir"] = "Abrir",
        ["Mostrar"] = "Mostrar",
        ["Esconder"] = "Ocultar",
        ["Tamanho"] = "Tamaño",
        ["Cor"] = "Color",
        ["Fundo"] = "Fondo",
        ["Som"] = "Sonido",
        ["Música"] = "Música",
        ["Tempo"] = "Tiempo",
        ["Atraso"] = "Retraso",
        ["Distância"] = "Distancia",
        ["Quantidade"] = "Cantidad",
        ["Dinheiro"] = "Dinero",
        ["Loja"] = "Tienda",
        ["Inventário"] = "Inventario",
        ["Arma"] = "Arma",
        ["Amigos"] = "Amigos",
        ["Servidor"] = "Servidor",
        ["Novo servidor"] = "Nuevo servidor",
        ["Entrar"] = "Entrar",
        ["Sair"] = "Salir",
        ["Reconectar"] = "Reconectar",
        ["Copiar"] = "Copiar",
        ["Executar"] = "Ejecutar",
        ["Créditos"] = "Créditos",
        ["Informações"] = "Información",
        ["Ajuda"] = "Ayuda",
        ["Ativado"] = "Activado", ["Desativado"] = "Desactivado", ["Executado"] = "Ejecutado",
        ["Toggle verde (estilo iOS)"] = "Interruptor verde (estilo iOS)", ["Limite de FPS"] = "Límite de FPS", ["Sem limite"] = "Sin límite", ["Para telas de 120/144 Hz"] = "Para pantallas de 120/144 Hz",
        ["Tradução automática (internet)"] = "Traducción automática (internet)", ["Traduz tudo do hub, até o que não está no dicionário"] = "Traduce todo el hub, incluso lo que no está en el diccionario",
        ["Modo leve (mais FPS)"] = "Modo ligero (más FPS)", ["Tira desfoque, neve, luzes e partículas"] = "Quita desenfoque, nieve, luces y partículas",
        ["Tecla para abrir/fechar"] = "Tecla para abrir/cerrar", ["Esc ou Backspace para limpar"] = "Esc o Retroceso para borrar"
    }

    Lang.Dict.id = {
        Search = "Cari elemen...", NoResults = "Tidak ada hasil", Locked = "Terkunci",
        Favorite = "Tambah ke favorit", Unfavorite = "Hapus dari favorit", Reset = "Kembalikan ke awal",
        CopyFlag = "Salin flag", Favorites = "Favorit", Keybinds = "Pintasan",
        NoFavorites = "Klik kanan (atau tahan) sebuah elemen untuk menambahkannya ke favorit.",
        ConfigSaved = "Config disimpan", ConfigLoaded = "Config dimuat", ConfigDeleted = "Config dihapus",
        ConfigMissing = "Config tidak ditemukan", ConfigNameEmpty = "Tulis nama config",
        Undo = "Dibatalkan", Redo = "Diulangi", NothingToUndo = "Tidak ada yang dibatalkan", Copied = "Disalin!",
        Configs = "Config", ConfigName = "Nama config", ConfigList = "Config tersimpan", Save = "Simpan",
        Load = "Muat", Delete = "Hapus", Refresh = "Segarkan daftar", AutoLoad = "Muat otomatis",
        Export = "Ekspor (salin)", Import = "Impor JSON", ImportPaste = "Tempel JSON di sini",
        Imported = "Config diimpor", InvalidJson = "JSON tidak valid", ConfirmDelete = "Hapus config \"%s\"?",
        Yes = "Ya", No = "Tidak", Player = "Pemain", NoFileSystem = "Executor kamu tidak mendukung file",
        AutoLoadSet = "Autoload: %s", AutoLoadOff = "Autoload mati", Tab = "Tab",
        GuideSkip = "Lewati", GuideNext = "Lanjut", GuideDone = "Selesai", WheelAdd = "Tambah",
        OpenTab = "Buka tab", TabFavOff = "Favorit", TabFavOn = "Difavoritkan", PeekEmpty = "Tidak ada fungsi", PeekOne = "1 fungsi", PeekCount = "%s fungsi", PeekOnOne = "1 nyala", PeekOn = "%s nyala",
        ViewList = "Daftar", ViewCards = "Kartu", CreateMine = "Buat punyaku", YourName = "Tulis namanya", Cancel = "Batal", Sure = "Hapus?", TabsMini = "Tab hanya ikon",
        GuideSearch = "Cari", GuideSearchText = "Ketik nama dan temukan tab apa pun dengan cepat.",
        GuideTabs = "Tab kamu", GuideTabsText = "Pegang ikon tangan di tab lalu geser untuk mengatur urutannya.",
        GuideFav = "Favorit", GuideFavText = "Tahan fungsi lalu ketuk Favorit. Nanti masuk ke roda cepat.",
        GuideWheel = "Roda cepat", GuideWheelText = "Tahan logo dan favoritmu terbuka di sekelilingnya.", GuideWheelTap = "Ketuk logo dan favoritmu terbuka di sekelilingnya.",
        GuideLang = "Bahasa", GuideLangText = "Ketuk di sini untuk mengganti bahasa hub.",
        SearchTabs = "Cari tab...", NoTabs = "Tidak ada tab",
        Language = "Bahasa", LanguageSet = "Bahasa: %s", ChooseLanguage = "Pilih bahasa",
        ChristmasEve = "Malam Natal", MerryChristmas = "Selamat Natal", HappyNewYear = "Selamat Tahun Baru!",
        ChristmasInDay = "Natal dalam %d hari", ChristmasInDays = "Natal dalam %d hari",
        NewYearInDay = "Tahun Baru dalam %d hari", NewYearInDays = "Tahun Baru dalam %d hari",
        ["APARÊNCIA • TEMAS"] = "TAMPILAN • TEMA",
        ["THEME CREATOR • COR PERSONALIZADA"] = "THEME CREATOR • WARNA KUSTOM",
        ["FONT STUDIO • 50 FONTES"] = "FONT STUDIO • 50 FONT",
        ["UI DESIGNER • INTERFACE"] = "UI DESIGNER • ANTARMUKA",
        ["NOTIFICATION STUDIO • FEEDBACK"] = "NOTIFICATION STUDIO • NOTIFIKASI",
        ["ANIMATION STUDIO • MOVIMENTO"] = "ANIMATION STUDIO • GERAKAN",
        ["BACKGROUND STUDIO • PLANOS DE FUNDO"] = "BACKGROUND STUDIO • LATAR",
        ["EFFECTS STUDIO • EFEITOS"] = "EFFECTS STUDIO • EFEK",
        ["WIDGET CREATOR • INDICADORES"] = "WIDGET CREATOR • INDIKATOR",
        ["ICON STUDIO • ÍCONES"] = "ICON STUDIO • IKON",
        ["LAYOUT STUDIO • ORGANIZAÇÃO"] = "LAYOUT STUDIO • TATA LETAK",
        ["SOUND STUDIO • ÁUDIO"] = "SOUND STUDIO • SUARA",
        ["CURSOR STUDIO • CURSOR"] = "CURSOR STUDIO • KURSOR",
        ["PRESET MANAGER • CONFIGURAÇÕES"] = "PRESET MANAGER • PENGATURAN",
        ["DESEMPENHO • OTIMIZAÇÃO"] = "PERFORMA • OPTIMASI",
        ["JANELA • TAMANHO E POSIÇÃO"] = "JENDELA • UKURAN DAN POSISI",
        ["FORMAS • CANTOS E TEXTO"] = "BENTUK • SUDUT DAN TEKS",
        ["VISUAL • ANIMAÇÕES E EFEITOS"] = "VISUAL • ANIMASI DAN EFEK",
        ["NATAL • DECORAÇÃO 🎄"] = "NATAL • DEKORASI 🎄",
        ["FUNDO • IMAGEM E COR"] = "LATAR • GAMBAR DAN WARNA",
        ["AURORA • BRILHO DO TOPO"] = "AURORA • CAHAYA ATAS",
        ["PERSONAGEM • IMAGEM DECORATIVA"] = "KARAKTER • GAMBAR HIASAN",
        ["RGB • MODO ARCO-ÍRIS"] = "RGB • MODE PELANGI",
        ["TELA • DESFOQUE E ESCURECER"] = "LAYAR • BLUR DAN GELAP",
        ["HUD • EXTRAS"] = "HUD • TAMBAHAN",
        ["RESTAURAR • EXTRAS"] = "PULIHKAN • TAMBAHAN",
        ["IDIOMA • LANGUAGE"] = "BAHASA • LANGUAGE",
        ["Tema predefinido"] = "Tema bawaan", ["Tema aleatório"] = "Tema acak",
        ["Cor principal"] = "Warna utama", ["Vermelho (R)"] = "Merah (R)", ["Verde (G)"] = "Hijau (G)", ["Azul (B)"] = "Biru (B)",
        ["Copiar HEX da cor atual"] = "Salin HEX warna sekarang", ["Selecionar fonte"] = "Pilih font",
        ["Aplicar fonte selecionada"] = "Terapkan font terpilih", ["Restaurar fonte original"] = "Pulihkan font asli",
        ["Escala da interface"] = "Skala antarmuka", ["Tamanho dos ícones"] = "Ukuran ikon",
        ["Transparência da janela"] = "Transparansi jendela", ["Transparência do fundo"] = "Transparansi latar",
        ["Espessura da borda principal"] = "Ketebalan garis tepi", ["Transparência da borda"] = "Transparansi garis tepi",
        ["Borda neon"] = "Garis tepi neon", ["Brilho da borda"] = "Cahaya garis tepi", ["Intensidade do neon"] = "Kekuatan neon",
        ["Sincronizar bordas neon com a cor principal"] = "Samakan garis neon dengan warna utama",
        ["Modo Glass"] = "Mode Glass", ["Curvatura do slider"] = "Lengkungan slider",
        ["Flex direcional dos sliders"] = "Flex arah slider", ["Animações da interface"] = "Animasi antarmuka",
        ["Transições suaves"] = "Transisi halus", ["Reduzir movimento"] = "Kurangi gerakan",
        ["Escala ao arrastar"] = "Skala saat digeser", ["Feedback visual de toque"] = "Respons sentuhan",
        ["Partículas cósmicas"] = "Partikel kosmik", ["Intensidade de partículas"] = "Kepadatan partikel",
        ["Velocidade dos efeitos (segundos)"] = "Kecepatan efek (detik)",
        ["Indicadores visuais da interface"] = "Indikator antarmuka", ["Ativar sons da interface"] = "Aktifkan suara antarmuka",
        ["Volume dos sons"] = "Volume suara", ["ID do som (Roblox)"] = "ID suara (Roblox)", ["Som pronto"] = "Suara bawaan",
        ["Testar som"] = "Coba suara", ["Toca uma prévia ao escolher"] = "Memutar contoh saat dipilih",
        ["Salvar configurações visuais"] = "Simpan pengaturan tampilan", ["Modo desempenho"] = "Mode performa",
        ["Avisos de Ativado/Desativado"] = "Notifikasi Aktif/Mati", ["Barra colorida nos toggles ligados"] = "Garis warna pada toggle aktif",
        ["Tamanho da janela"] = "Ukuran jendela", ["Largura das abas"] = "Lebar tab", ["Centralizar janela"] = "Tengahkan jendela",
        ["Travar posição da janela"] = "Kunci posisi jendela", ["Testar animação da janela"] = "Coba animasi jendela",
        ["Animação ao abrir/fechar"] = "Animasi buka/tutup", ["Arredondamento dos cantos"] = "Kelengkungan sudut",
        ["Tamanho do texto (%)"] = "Ukuran teks (%)", ["Neve caindo"] = "Salju turun",
        ["Pisca-pisca de Natal"] = "Lampu Natal", ["Brilhos dourados"] = "Kilau emas",
        ["Contagem para o Natal"] = "Hitung mundur Natal", ["Aplicar tema Natal"] = "Terapkan tema Natal",
        ["Vermelho, verde e dourado"] = "Merah, hijau dan emas", ["Mostrar imagem de fundo"] = "Tampilkan gambar latar",
        ["Imagem de fundo"] = "Gambar latar", ["Imagens prontas"] = "Gambar bawaan",
        ["ID da imagem de fundo"] = "ID gambar latar", ["Ajuste da imagem"] = "Penyesuaian gambar",
        ["Restaurar fundo original"] = "Pulihkan latar asli", ["Tom do fundo"] = "Rona latar",
        ["Intensidade do tom (%)"] = "Kekuatan rona (%)", ["Cor da aurora"] = "Warna aurora",
        ["Mostrar personagem"] = "Tampilkan karakter", ["ID da imagem do personagem"] = "ID gambar karakter",
        ["Restaurar personagem original"] = "Pulihkan karakter asli",
        ["Modo arco-íris (cor animada)"] = "Mode pelangi (warna bergerak)", ["Velocidade do arco-íris"] = "Kecepatan pelangi",
        ["Desfoque do jogo atrás"] = "Blur game di belakang", ["Escurecer o jogo (%)"] = "Gelapkan game (%)",
        ["Watermark (FPS • ping • hora)"] = "Watermark (FPS • ping • jam)",
        ["Lista de keybinds na tela"] = "Daftar pintasan di layar", ["Botão de busca na barra"] = "Tombol cari di bilah",
        ["Idioma da biblioteca"] = "Bahasa library", ["Resetar personalizações extras"] = "Reset pengaturan tambahan",
        ["Volta tudo desta parte ao padrão"] = "Mengembalikan bagian ini ke awal",
        ["Barra de busca das abas"] = "Bilah cari tab",
        ["Linha de vidro no topo"] = "Garis kaca di atas",
        ["Botão de idioma na barra"] = "Tombol bahasa di bilah", ["Fica ao lado da contagem do Natal"] = "Ada di samping hitung mundur Natal",
        -- ---- termos comuns de hub (o que o seu script escreve) ----
        ["Protecoes"] = "Proteksi",
        ["Proteções"] = "Proteksi",
        ["Configuração"] = "Pengaturan",
        ["Cores"] = "Warna",
        ["Animações"] = "Animasi",
        ["Sugestão"] = "Saran",
        ["Quantidade de Bombas"] = "Jumlah bom",
        ["Pegar Bombas"] = "Ambil bom",
        ["Explodir Bombas"] = "Ledakkan bom",
        ["Parar/Começar Spam(Sniper)"] = "Hentikan/Mulai spam (Sniper)",
        ["Atualizar Lista"] = "Segarkan daftar",
        ["Novos Métodos"] = "Metode baru",
        ["Chat Rápido"] = "Obrolan cepat",
        ["Digite sua mensagem..."] = "Ketik pesanmu...",
        ["Enviar"] = "Kirim",
        ["Jogador"] = "Pemain",
        ["Jogadores"] = "Pemain",
        ["Ferramentas"] = "Alat",
        ["Veículo"] = "Kendaraan",
        ["Casa"] = "Rumah",
        ["Personagem"] = "Karakter",
        ["Velocidade"] = "Kecepatan",
        ["Velocidade do personagem"] = "Kecepatan jalan",
        ["Velocidade do carro"] = "Kecepatan mobil",
        ["Pular mais alto"] = "Lompat lebih tinggi",
        ["Pular"] = "Lompat",
        ["Correr"] = "Lari",
        ["Gravidade"] = "Gravitasi",
        ["Voar"] = "Terbang",
        ["Atravessar paredes"] = "Tembus dinding",
        ["Teleportar"] = "Teleport",
        ["Teleporte"] = "Teleport",
        ["Seguir"] = "Ikuti",
        ["Trazer"] = "Bawa",
        ["Matar"] = "Bunuh",
        ["Congelar"] = "Bekukan",
        ["Infinito"] = "Tak terbatas",
        ["Automático"] = "Otomatis",
        ["Ativar"] = "Aktifkan",
        ["Desativar"] = "Nonaktifkan",
        ["Mensagem"] = "Pesan",
        ["Nome"] = "Nama",
        ["Lista"] = "Daftar",
        ["Todos"] = "Semua",
        ["Nenhum"] = "Tidak ada",
        ["Aleatório"] = "Acak",
        ["Salvar"] = "Simpan",
        ["Carregar"] = "Muat",
        ["Apagar"] = "Hapus",
        ["Resetar"] = "Reset",
        ["Voltar"] = "Kembali",
        ["Fechar"] = "Tutup",
        ["Abrir"] = "Buka",
        ["Mostrar"] = "Tampilkan",
        ["Esconder"] = "Sembunyikan",
        ["Tamanho"] = "Ukuran",
        ["Cor"] = "Warna",
        ["Fundo"] = "Latar",
        ["Som"] = "Suara",
        ["Música"] = "Musik",
        ["Tempo"] = "Waktu",
        ["Atraso"] = "Jeda",
        ["Distância"] = "Jarak",
        ["Quantidade"] = "Jumlah",
        ["Dinheiro"] = "Uang",
        ["Loja"] = "Toko",
        ["Inventário"] = "Inventaris",
        ["Arma"] = "Senjata",
        ["Amigos"] = "Teman",
        ["Servidor"] = "Server",
        ["Novo servidor"] = "Server baru",
        ["Entrar"] = "Gabung",
        ["Sair"] = "Keluar",
        ["Reconectar"] = "Sambung ulang",
        ["Copiar"] = "Salin",
        ["Executar"] = "Jalankan",
        ["Créditos"] = "Kredit",
        ["Informações"] = "Informasi",
        ["Ajuda"] = "Bantuan",
        ["Ativado"] = "Aktif", ["Desativado"] = "Nonaktif", ["Executado"] = "Dijalankan",
        ["Toggle verde (estilo iOS)"] = "Toggle hijau (gaya iOS)", ["Limite de FPS"] = "Batas FPS", ["Sem limite"] = "Tanpa batas", ["Para telas de 120/144 Hz"] = "Untuk layar 120/144 Hz",
        ["Tradução automática (internet)"] = "Terjemahan otomatis (internet)", ["Traduz tudo do hub, até o que não está no dicionário"] = "Menerjemahkan semua isi hub, bahkan yang tidak ada di kamus",
        ["Modo leve (mais FPS)"] = "Mode ringan (FPS lebih)", ["Tira desfoque, neve, luzes e partículas"] = "Hapus blur, salju, lampu dan partikel",
        ["Tecla para abrir/fechar"] = "Tombol buka/tutup", ["Esc ou Backspace para limpar"] = "Esc atau Backspace untuk menghapus"
    }

    Lang.Dict.ru = {
        Search = "Поиск элементов...", NoResults = "Ничего не найдено", Locked = "Заблокировано",
        Favorite = "В избранное", Unfavorite = "Убрать из избранного", Reset = "Сбросить",
        CopyFlag = "Копировать flag", Favorites = "Избранное", Keybinds = "Клавиши",
        NoFavorites = "Нажмите правой кнопкой (или удерживайте) на элемент, чтобы добавить его в избранное.",
        ConfigSaved = "Конфиг сохранён", ConfigLoaded = "Конфиг загружен", ConfigDeleted = "Конфиг удалён",
        ConfigMissing = "Конфиг не найден", ConfigNameEmpty = "Введите имя конфига",
        Undo = "Отменено", Redo = "Возвращено", NothingToUndo = "Нечего отменять", Copied = "Скопировано!",
        Configs = "Конфиги", ConfigName = "Имя конфига", ConfigList = "Сохранённые конфиги", Save = "Сохранить",
        Load = "Загрузить", Delete = "Удалить", Refresh = "Обновить список", AutoLoad = "Автозагрузка",
        Export = "Экспорт (копировать)", Import = "Импорт JSON", ImportPaste = "Вставьте JSON сюда",
        Imported = "Конфиг импортирован", InvalidJson = "Неверный JSON", ConfirmDelete = "Удалить конфиг \"%s\"?",
        Yes = "Да", No = "Нет", Player = "Игрок", NoFileSystem = "Ваш executor не поддерживает файлы",
        AutoLoadSet = "Автозагрузка: %s", AutoLoadOff = "Автозагрузка выключена", Tab = "Вкладка",
        GuideSkip = "Пропустить", GuideNext = "Далее", GuideDone = "Готово", WheelAdd = "Добавить",
        OpenTab = "Открыть", TabFavOff = "В избранное", TabFavOn = "В избранном", PeekEmpty = "Функций нет", PeekOne = "1 функция", PeekCount = "Функций: %s", PeekOnOne = "включена 1", PeekOn = "включено: %s",
        ViewList = "Список", ViewCards = "Карточки", CreateMine = "Создать своё", YourName = "Введите имя", Cancel = "Отмена", Sure = "Удалить?", TabsMini = "Вкладки только с иконками",
        GuideSearch = "Поиск", GuideSearchText = "Введите название и сразу найдите любую вкладку.",
        GuideTabs = "Ваши вкладки", GuideTabsText = "Возьмите вкладку за значок руки и перетащите в нужное место.",
        GuideFav = "Избранное", GuideFavText = "Удерживайте функцию и нажмите «В избранное». Она появится в быстром колесе.",
        GuideWheel = "Быстрое колесо", GuideWheelText = "Удерживайте логотип, и избранное откроется вокруг него.", GuideWheelTap = "Нажмите на логотип, и избранное откроется вокруг него.",
        GuideLang = "Язык", GuideLangText = "Нажмите здесь, чтобы сменить язык хаба.",
        SearchTabs = "Поиск вкладки...", NoTabs = "Вкладок нет",
        Language = "Язык", LanguageSet = "Язык: %s", ChooseLanguage = "Выбрать язык",
        ChristmasEve = "Сочельник", MerryChristmas = "С Рождеством", HappyNewYear = "С Новым годом!",
        ChristmasInDay = "До Рождества %d день", ChristmasInDays = "До Рождества %d дней",
        NewYearInDay = "До Нового года %d день", NewYearInDays = "До Нового года %d дней",
        ["APARÊNCIA • TEMAS"] = "ВНЕШНИЙ ВИД • ТЕМЫ",
        ["THEME CREATOR • COR PERSONALIZADA"] = "THEME CREATOR • СВОЙ ЦВЕТ",
        ["FONT STUDIO • 50 FONTES"] = "FONT STUDIO • 50 ШРИФТОВ",
        ["UI DESIGNER • INTERFACE"] = "UI DESIGNER • ИНТЕРФЕЙС",
        ["NOTIFICATION STUDIO • FEEDBACK"] = "NOTIFICATION STUDIO • УВЕДОМЛЕНИЯ",
        ["ANIMATION STUDIO • MOVIMENTO"] = "ANIMATION STUDIO • ДВИЖЕНИЕ",
        ["BACKGROUND STUDIO • PLANOS DE FUNDO"] = "BACKGROUND STUDIO • ФОН",
        ["EFFECTS STUDIO • EFEITOS"] = "EFFECTS STUDIO • ЭФФЕКТЫ",
        ["WIDGET CREATOR • INDICADORES"] = "WIDGET CREATOR • ИНДИКАТОРЫ",
        ["ICON STUDIO • ÍCONES"] = "ICON STUDIO • ИКОНКИ",
        ["LAYOUT STUDIO • ORGANIZAÇÃO"] = "LAYOUT STUDIO • РАСПОЛОЖЕНИЕ",
        ["SOUND STUDIO • ÁUDIO"] = "SOUND STUDIO • ЗВУК",
        ["CURSOR STUDIO • CURSOR"] = "CURSOR STUDIO • КУРСОР",
        ["PRESET MANAGER • CONFIGURAÇÕES"] = "PRESET MANAGER • НАСТРОЙКИ",
        ["DESEMPENHO • OTIMIZAÇÃO"] = "ПРОИЗВОДИТЕЛЬНОСТЬ • ОПТИМИЗАЦИЯ",
        ["JANELA • TAMANHO E POSIÇÃO"] = "ОКНО • РАЗМЕР И ПОЛОЖЕНИЕ",
        ["FORMAS • CANTOS E TEXTO"] = "ФОРМЫ • УГЛЫ И ТЕКСТ",
        ["VISUAL • ANIMAÇÕES E EFEITOS"] = "ВИД • АНИМАЦИИ И ЭФФЕКТЫ",
        ["NATAL • DECORAÇÃO 🎄"] = "РОЖДЕСТВО • УКРАШЕНИЯ 🎄",
        ["FUNDO • IMAGEM E COR"] = "ФОН • КАРТИНКА И ЦВЕТ",
        ["AURORA • BRILHO DO TOPO"] = "AURORA • СВЕЧЕНИЕ СВЕРХУ",
        ["PERSONAGEM • IMAGEM DECORATIVA"] = "ПЕРСОНАЖ • УКРАШЕНИЕ",
        ["RGB • MODO ARCO-ÍRIS"] = "RGB • РЕЖИМ РАДУГИ",
        ["TELA • DESFOQUE E ESCURECER"] = "ЭКРАН • РАЗМЫТИЕ И ЗАТЕМНЕНИЕ",
        ["HUD • EXTRAS"] = "HUD • ДОПОЛНИТЕЛЬНО",
        ["RESTAURAR • EXTRAS"] = "СБРОС • ДОПОЛНИТЕЛЬНО",
        ["IDIOMA • LANGUAGE"] = "ЯЗЫК • LANGUAGE",
        ["Tema predefinido"] = "Готовая тема", ["Tema aleatório"] = "Случайная тема",
        ["Cor principal"] = "Основной цвет", ["Vermelho (R)"] = "Красный (R)", ["Verde (G)"] = "Зелёный (G)", ["Azul (B)"] = "Синий (B)",
        ["Copiar HEX da cor atual"] = "Копировать HEX текущего цвета", ["Selecionar fonte"] = "Выбрать шрифт",
        ["Aplicar fonte selecionada"] = "Применить выбранный шрифт", ["Restaurar fonte original"] = "Вернуть исходный шрифт",
        ["Escala da interface"] = "Масштаб интерфейса", ["Tamanho dos ícones"] = "Размер иконок",
        ["Transparência da janela"] = "Прозрачность окна", ["Transparência do fundo"] = "Прозрачность фона",
        ["Espessura da borda principal"] = "Толщина основной рамки", ["Transparência da borda"] = "Прозрачность рамки",
        ["Borda neon"] = "Неоновая рамка", ["Brilho da borda"] = "Свечение рамки", ["Intensidade do neon"] = "Сила неона",
        ["Sincronizar bordas neon com a cor principal"] = "Связать неон с основным цветом",
        ["Modo Glass"] = "Режим Glass", ["Curvatura do slider"] = "Скругление слайдера",
        ["Flex direcional dos sliders"] = "Наклон слайдеров", ["Animações da interface"] = "Анимации интерфейса",
        ["Transições suaves"] = "Плавные переходы", ["Reduzir movimento"] = "Меньше движения",
        ["Escala ao arrastar"] = "Масштаб при перетаскивании", ["Feedback visual de toque"] = "Отклик на нажатие",
        ["Partículas cósmicas"] = "Космические частицы", ["Intensidade de partículas"] = "Плотность частиц",
        ["Velocidade dos efeitos (segundos)"] = "Скорость эффектов (секунды)",
        ["Indicadores visuais da interface"] = "Индикаторы интерфейса", ["Ativar sons da interface"] = "Включить звуки интерфейса",
        ["Volume dos sons"] = "Громкость", ["ID do som (Roblox)"] = "ID звука (Roblox)", ["Som pronto"] = "Готовый звук",
        ["Testar som"] = "Проверить звук", ["Toca uma prévia ao escolher"] = "Проигрывает пример при выборе",
        ["Salvar configurações visuais"] = "Сохранить настройки вида", ["Modo desempenho"] = "Режим производительности",
        ["Avisos de Ativado/Desativado"] = "Уведомления Вкл/Выкл", ["Barra colorida nos toggles ligados"] = "Цветная полоса у включённых",
        ["Tamanho da janela"] = "Размер окна", ["Largura das abas"] = "Ширина вкладок", ["Centralizar janela"] = "По центру экрана",
        ["Travar posição da janela"] = "Закрепить окно", ["Testar animação da janela"] = "Проверить анимацию окна",
        ["Animação ao abrir/fechar"] = "Анимация открытия", ["Arredondamento dos cantos"] = "Скругление углов",
        ["Tamanho do texto (%)"] = "Размер текста (%)", ["Neve caindo"] = "Падающий снег",
        ["Pisca-pisca de Natal"] = "Гирлянда", ["Brilhos dourados"] = "Золотые блёстки",
        ["Contagem para o Natal"] = "Отсчёт до Рождества", ["Aplicar tema Natal"] = "Применить тему Рождества",
        ["Vermelho, verde e dourado"] = "Красный, зелёный и золотой", ["Mostrar imagem de fundo"] = "Показывать фон",
        ["Imagem de fundo"] = "Картинка фона", ["Imagens prontas"] = "Готовые картинки",
        ["ID da imagem de fundo"] = "ID картинки фона", ["Ajuste da imagem"] = "Подгонка картинки",
        ["Restaurar fundo original"] = "Вернуть исходный фон", ["Tom do fundo"] = "Оттенок фона",
        ["Intensidade do tom (%)"] = "Сила оттенка (%)", ["Cor da aurora"] = "Цвет свечения",
        ["Mostrar personagem"] = "Показывать персонажа", ["ID da imagem do personagem"] = "ID картинки персонажа",
        ["Restaurar personagem original"] = "Вернуть исходного персонажа",
        ["Modo arco-íris (cor animada)"] = "Режим радуги (цвет меняется)", ["Velocidade do arco-íris"] = "Скорость радуги",
        ["Desfoque do jogo atrás"] = "Размытие игры позади", ["Escurecer o jogo (%)"] = "Затемнить игру (%)",
        ["Watermark (FPS • ping • hora)"] = "Watermark (FPS • пинг • время)",
        ["Lista de keybinds na tela"] = "Список клавиш на экране", ["Botão de busca na barra"] = "Кнопка поиска в баре",
        ["Idioma da biblioteca"] = "Язык библиотеки", ["Resetar personalizações extras"] = "Сбросить доп. настройки",
        ["Volta tudo desta parte ao padrão"] = "Вернуть этот раздел к начальным значениям",
        ["Barra de busca das abas"] = "Строка поиска вкладок",
        ["Linha de vidro no topo"] = "Стеклянная полоса сверху",
        ["Botão de idioma na barra"] = "Кнопка языка в баре", ["Fica ao lado da contagem do Natal"] = "Находится рядом с отсчётом до Рождества",
        -- ---- termos comuns de hub (o que o seu script escreve) ----
        ["Protecoes"] = "Защита",
        ["Proteções"] = "Защита",
        ["Configuração"] = "Настройки",
        ["Cores"] = "Цвета",
        ["Animações"] = "Анимации",
        ["Sugestão"] = "Предложение",
        ["Quantidade de Bombas"] = "Количество бомб",
        ["Pegar Bombas"] = "Взять бомбы",
        ["Explodir Bombas"] = "Взорвать бомбы",
        ["Parar/Começar Spam(Sniper)"] = "Стоп/Старт спам (Sniper)",
        ["Atualizar Lista"] = "Обновить список",
        ["Novos Métodos"] = "Новые методы",
        ["Chat Rápido"] = "Быстрый чат",
        ["Digite sua mensagem..."] = "Введите сообщение...",
        ["Enviar"] = "Отправить",
        ["Jogador"] = "Игрок",
        ["Jogadores"] = "Игроки",
        ["Ferramentas"] = "Инструменты",
        ["Veículo"] = "Транспорт",
        ["Casa"] = "Дом",
        ["Personagem"] = "Персонаж",
        ["Velocidade"] = "Скорость",
        ["Velocidade do personagem"] = "Скорость ходьбы",
        ["Velocidade do carro"] = "Скорость машины",
        ["Pular mais alto"] = "Прыжок выше",
        ["Pular"] = "Прыжок",
        ["Correr"] = "Бег",
        ["Gravidade"] = "Гравитация",
        ["Voar"] = "Полёт",
        ["Atravessar paredes"] = "Сквозь стены",
        ["Teleportar"] = "Телепорт",
        ["Teleporte"] = "Телепорт",
        ["Seguir"] = "Следовать",
        ["Trazer"] = "Притянуть",
        ["Matar"] = "Убить",
        ["Congelar"] = "Заморозить",
        ["Infinito"] = "Бесконечно",
        ["Automático"] = "Авто",
        ["Ativar"] = "Включить",
        ["Desativar"] = "Выключить",
        ["Mensagem"] = "Сообщение",
        ["Nome"] = "Имя",
        ["Lista"] = "Список",
        ["Todos"] = "Все",
        ["Nenhum"] = "Нет",
        ["Aleatório"] = "Случайно",
        ["Salvar"] = "Сохранить",
        ["Carregar"] = "Загрузить",
        ["Apagar"] = "Удалить",
        ["Resetar"] = "Сбросить",
        ["Voltar"] = "Назад",
        ["Fechar"] = "Закрыть",
        ["Abrir"] = "Открыть",
        ["Mostrar"] = "Показать",
        ["Esconder"] = "Скрыть",
        ["Tamanho"] = "Размер",
        ["Cor"] = "Цвет",
        ["Fundo"] = "Фон",
        ["Som"] = "Звук",
        ["Música"] = "Музыка",
        ["Tempo"] = "Время",
        ["Atraso"] = "Задержка",
        ["Distância"] = "Расстояние",
        ["Quantidade"] = "Количество",
        ["Dinheiro"] = "Деньги",
        ["Loja"] = "Магазин",
        ["Inventário"] = "Инвентарь",
        ["Arma"] = "Оружие",
        ["Amigos"] = "Друзья",
        ["Servidor"] = "Сервер",
        ["Novo servidor"] = "Новый сервер",
        ["Entrar"] = "Войти",
        ["Sair"] = "Выйти",
        ["Reconectar"] = "Перезайти",
        ["Copiar"] = "Копировать",
        ["Executar"] = "Выполнить",
        ["Créditos"] = "Авторы",
        ["Informações"] = "Информация",
        ["Ajuda"] = "Помощь",
        ["Ativado"] = "Включено", ["Desativado"] = "Выключено", ["Executado"] = "Выполнено",
        ["Toggle verde (estilo iOS)"] = "Зелёный переключатель (iOS)", ["Limite de FPS"] = "Лимит FPS", ["Sem limite"] = "Без лимита", ["Para telas de 120/144 Hz"] = "Для экранов 120/144 Гц",
        ["Tradução automática (internet)"] = "Автоперевод (интернет)", ["Traduz tudo do hub, até o que não está no dicionário"] = "Переводит всё в хабе, даже то, чего нет в словаре",
        ["Modo leve (mais FPS)"] = "Лёгкий режим (больше FPS)", ["Tira desfoque, neve, luzes e partículas"] = "Убирает размытие, снег, огни и частицы",
        ["Tecla para abrir/fechar"] = "Клавиша открытия", ["Esc ou Backspace para limpar"] = "Esc или Backspace чтобы очистить"
    }

    -- Indice reverso: de qualquer texto ja traduzido de volta para a chave.
    -- Sem isso so daria para sair do portugues; com ele da para pular de
    -- ingles para espanhol, de russo para indonesio, etc.
    Lang.KeyOf = {}
    do
        -- O portugues e a base: as chaves em portugues valem por si mesmas,
        -- senao nao da para voltar de outro idioma para o portugues.
        for code, dict in pairs(Lang.Dict) do
            if code ~= "pt" then
                for key in pairs(dict) do
                    if Lang.Dict.pt[key] == nil then Lang.Dict.pt[key] = key end
                end
            end
        end
        local function index(dict)
            for key, value in pairs(dict) do
                if type(value) == "string" and value ~= "" and not value:find("%%") and Lang.KeyOf[value] == nil then
                    Lang.KeyOf[value] = key
                end
            end
        end
        index(Lang.Dict.pt)
        for code, dict in pairs(Lang.Dict) do
            if code ~= "pt" then index(dict) end
        end
    end
    Plus.Lang = Lang

    function redzlib:T(key, ...)
        local d = Lang.Dict[Lang.Current] or {}
        local v = d[key] or (Lang.Dict.en and Lang.Dict.en[key]) or tostring(key)
        if select("#", ...) > 0 then
            local ok, formatted = pcall(string.format, v, ...)
            if ok then v = formatted end
        end
        return v
    end
    local T = function(key, ...) return redzlib:T(key, ...) end

    -- [Lyra Plus] Tradução de TUDO: dicionário primeiro; o que não estiver nele é
    -- traduzido automaticamente pela internet (Google), uma vez só, e fica salvo
    -- em "Lyra translations.json". Na próxima vez já abre traduzido, sem internet.
    local AUTO_FILE = "Lyra translations.json"
    local Auto = {Cache = {}, Pending = {}, Queued = {}, Busy = false, Enabled = Save.AutoTranslate ~= false}
    do
        local saved = LoadJson(AUTO_FILE)
        if type(saved) == "table" then
            for code, map in pairs(saved) do
                if type(map) == "table" then Auto.Cache[code] = map end
            end
        end
    end
    Lang.Auto = Auto
    Lang.Written = setmetatable({}, {__mode = "k"})
    Lang.SkipRoots = setmetatable({}, {__mode = "k"})

    local function worthTranslating(text)
        if type(text) ~= "string" or #text < 2 or #text > 300 then return false end
        if not text:find("%a") then return false end -- só número/símbolo
        if text:find("^rbxasset") or text:find("^https?://") then return false end
        if text:match("^[%d%s%p]*[%a]?[%d%s%p]*$") then return false end -- "x3", "1.5s"
        return true
    end

    -- [Lyra Plus] game:HttpGet espera sem congelar o jogo. O request() de alguns
    -- executores TRAVA o jogo inteiro até a resposta chegar, então só é usado
    -- se o HttpGet falhar. E no máximo 2 pedidos ao mesmo tempo.
    local httpSlots = 2
    local function httpGet(url)
        while httpSlots <= 0 do task.wait(0.05) end
        httpSlots = httpSlots - 1
        local ok, body = pcall(function() return game:HttpGet(url) end)
        if not (ok and type(body) == "string" and body ~= "") then
            local req = (type(syn) == "table" and syn.request) or (type(http) == "table" and http.request)
                or (type(http_request) == "function" and http_request) or (type(request) == "function" and request)
                or (type(fluxus) == "table" and fluxus.request)
            body = nil
            if req then
                local okR, res = pcall(req, {Url = url, Method = "GET"})
                if okR and type(res) == "table" and (res.StatusCode == nil or res.StatusCode == 200) then body = res.Body end
            end
        end
        httpSlots = httpSlots + 1
        task.wait() -- respira um quadro entre pedidos
        return body
    end

    local function googleTranslate(text, target)
        local url = "https://translate.googleapis.com/translate_a/single?client=gtx&sl=auto&dt=t&tl="
            .. HttpService:UrlEncode(target) .. "&q=" .. HttpService:UrlEncode(text)
        local body = httpGet(url)
        local ok, data = false, nil
        if type(body) == "string" then ok, data = pcall(function() return HttpService:JSONDecode(body) end) end
        if ok and type(data) == "table" and type(data[1]) == "table" then
            local out = {}
            for _, seg in ipairs(data[1]) do
                if type(seg) == "table" and type(seg[1]) == "string" then table.insert(out, seg[1]) end
            end
            local result = table.concat(out)
            if result ~= "" then return result end
        end
        -- segundo caminho (outro servidor do Google), se o primeiro falhar
        local url2 = "https://clients5.google.com/translate_a/t?client=dict-chrome-ex&sl=auto&tl="
            .. HttpService:UrlEncode(target) .. "&q=" .. HttpService:UrlEncode(text)
        body = httpGet(url2)
        if type(body) ~= "string" then return nil end
        ok, data = pcall(function() return HttpService:JSONDecode(body) end)
        if not ok or type(data) ~= "table" then return nil end
        local first = data[1]
        if type(first) == "table" then first = first[1] end
        return type(first) == "string" and first ~= "" and first or nil
    end

    local saveQueued = false
    local function saveCache()
        if saveQueued then return end
        saveQueued = true
        task.delay(1.5, function() saveQueued = false; SaveJson(AUTO_FILE, Auto.Cache) end)
    end

    local refreshAll -- definido abaixo
    -- traduz uma lista de textos para um idioma: tudo em paralelo (vários pacotes
    -- ao mesmo tempo) e só volta quando acabou. Assim a tela troca de uma vez.
    local function translateMany(list, target)
        local cache = Auto.Cache[target] or {}
        Auto.Cache[target] = cache
        local todo, seen = {}, {}
        for _, t in ipairs(list) do
            if cache[t] == nil and not seen[t] then seen[t] = true; table.insert(todo, t) end
        end
        if #todo == 0 then return true end
        local batches, cur, size = {}, {}, 0
        for _, t in ipairs(todo) do
            if #cur >= 40 or (size + #t > 1800 and #cur > 0) then table.insert(batches, cur); cur, size = {}, 0 end
            table.insert(cur, t); size = size + #t + 1
        end
        if #cur > 0 then table.insert(batches, cur) end
        local left, failed = #batches, false
        local done = Instance.new("BindableEvent")
        local function finish() left = left - 1; if left <= 0 then done:Fire() end end
        for _, batch in ipairs(batches) do
            task.spawn(function()
                local ok = pcall(function()
                    local res = googleTranslate(table.concat(batch, "\n"), target)
                    if res == nil then failed = true; return end
                    local parts = {}
                    for line in (res .. "\n"):gmatch("(.-)\n") do table.insert(parts, line) end
                    if #parts == #batch then
                        for i, original in ipairs(batch) do cache[original] = parts[i] end
                    else
                        -- linhas não bateram: um por um, também em paralelo
                        local n = #batch
                        local inner = Instance.new("BindableEvent")
                        for _, original in ipairs(batch) do
                            task.spawn(function()
                                local one = googleTranslate(original, target)
                                if one then cache[original] = one end
                                n = n - 1; if n <= 0 then inner:Fire() end
                            end)
                        end
                        if n > 0 then inner.Event:Wait() end
                        inner:Destroy()
                    end
                end)
                if not ok then failed = true end
                finish()
            end)
        end
        if left > 0 then done.Event:Wait() end
        done:Destroy()
        saveCache()
        return not failed
    end
    Auto.TranslateMany = translateMany

    local function pump()
        if Auto.Busy then return end
        Auto.Busy = true
        task.defer(function() -- espera juntar todos os textos da varredura antes de pedir
            while #Auto.Pending > 0 do
                local target = Lang.Current
                if target == "pt" or not Auto.Enabled then break end
                local list = {}
                for _, item in ipairs(Auto.Pending) do
                    if item.lang == target then table.insert(list, item.text) end
                end
                Auto.Pending = {}
                translateMany(list, target)
                for _, t in ipairs(list) do Auto.Queued[target .. "\0" .. t] = nil end
                if refreshAll and Lang.Current == target then refreshAll() end
            end
            for k in pairs(Auto.Queued) do Auto.Queued[k] = nil end
            Auto.Pending = {}
            Auto.Busy = false
        end)
    end

    -- deixa os outros idiomas prontos em segundo plano: na hora de trocar, é instantâneo
    function Auto.Prefetch()
        -- desligado por padrão (pesava no começo do jogo). Liga com redzlib:SetTranslatePrefetch(true)
        if not Auto.Enabled or Auto.Prefetching or Save.TranslatePrefetch ~= true then return end
        Auto.Prefetching = true
        task.delay(4, function()
            local originals, seen = {}, {}
            for _, original in pairs(Lang.Labels) do
                if not seen[original] and worthTranslating(original) then seen[original] = true; table.insert(originals, original) end
            end
            for _, original in pairs(Lang.PlaceholderOf) do
                if not seen[original] then seen[original] = true; table.insert(originals, original) end
            end
            for _, code in ipairs(Lang.Order) do
                if code ~= "pt" and Auto.Enabled then
                    local d = Lang.Dict[code] or {}
                    local need = {}
                    for _, o in ipairs(originals) do
                        local key = Lang.KeyOf[o]
                        if d[o] == nil and not (key and d[key]) then table.insert(need, o) end
                    end
                    translateMany(need, code)
                    task.wait(0.5)
                end
            end
            Auto.Prefetching = false
        end)
    end

    local function Translate(original)
        local code = Lang.Current
        local d = Lang.Dict[code]
        if type(original) ~= "string" then return original end
        if d then
            if type(d[original]) == "string" then return d[original] end
            -- o rotulo pode ter nascido em outro idioma: descobre a chave e tenta de novo
            local key = Lang.KeyOf[original]
            if key and type(d[key]) == "string" then return d[key] end
        end
        if code == "pt" then return original end
        local cache = Auto.Cache[code]
        if cache and type(cache[original]) == "string" then return cache[original] end
        if Auto.Enabled and worthTranslating(original) then
            local qk = code .. "\0" .. original
            if not Auto.Queued[qk] then
                Auto.Queued[qk] = true
                table.insert(Auto.Pending, {text = original, lang = code})
                pump()
            end
        end
        return original
    end
    redzlib.Translate = Translate
    function Plus.TrackLabel(label, original)
        if typeof(label) ~= "Instance" or type(original) ~= "string" then return end
        Lang.Labels[label] = original
        local translated = Translate(original)
        if translated ~= original then label.Text = translated end
        Lang.Written[label] = label.Text
    end
    Lang.Refreshers = {}
    -- para partes que montam o texto na hora (busca, favoritos, contagem...)
    function Plus.OnLanguage(fn)
        if type(fn) == "function" then table.insert(Lang.Refreshers, fn) end
        return fn
    end

    -- Varre a interface e pega todo texto que ainda não está sendo traduzido
    -- (seções, parágrafos, botões, abas...). Pula: barra do topo, valores de
    -- dropdown, caixas de texto, nomes de jogadores e números.
    local playerNames, playerNamesAt = {}, 0
    local function isPlayerName(text)
        if os.clock() - playerNamesAt > 5 then
            playerNames, playerNamesAt = {}, os.clock()
            for _, p in ipairs(Players:GetPlayers()) do
                playerNames[p.Name] = true; playerNames[p.DisplayName] = true
            end
        end
        return playerNames[text] == true
    end
    local function skipped(obj)
        if obj:GetAttribute("LyraNoTranslate") then return true end
        local p = obj
        while p do
            if Lang.SkipRoots[p] then return true end
            local n = p.Name
            if n == "DropdownFrame" or n == "NotificationContainer" or n == "LyraNoTranslate" or n == "LyraTopRight" then return true end
            if p:GetAttribute("LyraNoTranslate") then return true end
            p = p.Parent
        end
        return false
    end
    local labelProps = {
        TextLabel = "Text", TextButton = "Text"
    }
    Lang.PlaceholderOf = setmetatable({}, {__mode = "k"})
    local function scanOne(obj)
        do
            local cls = obj.ClassName
            if labelProps[cls] then
                local cur = obj.Text
                local known = Lang.Labels[obj]
                if known == nil then
                    if worthTranslating(cur) and not cur:find("<%a") and not skipped(obj) and not isPlayerName(cur) then
                        Lang.Labels[obj] = cur
                        Lang.Written[obj] = cur
                    end
                elseif Lang.Written[obj] ~= nil and cur ~= Lang.Written[obj] then
                    -- o próprio script mudou o texto: esse vira o novo original
                    Lang.Labels[obj] = cur
                    Lang.Written[obj] = cur
                end
            elseif cls == "TextBox" then
                if Lang.PlaceholderOf[obj] == nil and worthTranslating(obj.PlaceholderText) and not skipped(obj) then
                    Lang.PlaceholderOf[obj] = obj.PlaceholderText
                end
            end
        end
    end
    local function scan(root)
        if not root then return end
        local list = root:GetDescendants()
        for i = 1, #list do
            scanOne(list[i])
            if i % 400 == 0 then task.wait() end -- divide em pedaços, sem travar
        end
    end
    Plus.ScanTranslatable = scan

    refreshAll = function()
        for label, original in pairs(Lang.Labels) do
            if label.Parent then
                local w = Lang.Written[label]
                if w ~= nil and label.Text ~= w then
                    -- texto mudou por fora: atualiza o original em vez de sobrescrever
                    if Lang.Current == "pt" or worthTranslating(label.Text) then
                        original = label.Text; Lang.Labels[label] = original
                    end
                end
                local t = Translate(original)
                if label.Text ~= t then label.Text = t end
                Lang.Written[label] = t
            else
                Lang.Labels[label] = nil
            end
        end
        for box, original in pairs(Lang.PlaceholderOf) do
            if box.Parent then box.PlaceholderText = Translate(original) end
        end
    end

    function redzlib:RefreshLanguage()
        scan(ScreenGui)
        refreshAll()
        Auto.Prefetch()
        for _, fn in ipairs(Lang.Refreshers) do pcall(fn, Lang.Current) end
    end
    function redzlib:SetAutoTranslate(on)
        Auto.Enabled = on ~= false
        Save.AutoTranslate = Auto.Enabled
        Persist()
        self:RefreshLanguage()
    end
    function redzlib:SetTranslatePrefetch(on)
        Save.TranslatePrefetch = on == true
        Persist()
        if on then Auto.Prefetch() end
    end
    function redzlib:ClearTranslationCache()
        Auto.Cache = {}
        SaveJson(AUTO_FILE, Auto.Cache)
        self:RefreshLanguage()
    end
    -- quando uma aba nova abre / elemento novo aparece, traduz também
    do
        -- [Lyra Plus] só olha os textos NOVOS (antes varria a interface inteira a
        -- cada notificação/aba nova, o que dava travadinhas). Em português não faz nada.
        local fresh, queued = {}, false
        ScreenGui.DescendantAdded:Connect(function(obj)
            if Lang.Current == "pt" then return end
            if not (obj:IsA("TextLabel") or obj:IsA("TextButton") or obj:IsA("TextBox")) then return end
            fresh[#fresh + 1] = obj
            if queued then return end
            queued = true
            task.delay(0.3, function()
                queued = false
                local list = fresh
                fresh = {}
                if Lang.Current == "pt" then return end
                for i = 1, #list do
                    local o = list[i]
                    if o.Parent then
                        scanOne(o)
                        local original = Lang.Labels[o]
                        if original then
                            local t = Translate(original)
                            if o.Text ~= t then o.Text = t end
                            Lang.Written[o] = t
                        end
                        local ph = Lang.PlaceholderOf[o]
                        if ph then o.PlaceholderText = Translate(ph) end
                    end
                end
            end)
        end)
    end
    function redzlib:AddTranslations(lang, dict)
        if type(lang) ~= "string" or type(dict) ~= "table" then return false end
        Lang.Dict[lang] = Lang.Dict[lang] or {}
        for k, v in pairs(dict) do Lang.Dict[lang][k] = v end
        if lang == Lang.Current then self:RefreshLanguage() end
        return true
    end
    function redzlib:SetLanguage(lang)
        local code = tostring(lang or "pt")
        Lang.Current = code
        Save.Language = code
        Persist()
        Lang.Switch = (Lang.Switch or 0) + 1
        local my = Lang.Switch
        local function apply()
            if my ~= Lang.Switch then return end
            self:RefreshLanguage()
            Connection:FireConnection("LanguageChanged", Lang.Current)
        end
        if code == "pt" or not Auto.Enabled then apply(); return true end
        -- [Lyra Plus] primeiro traduz tudo que falta (em paralelo), depois troca a tela
        -- inteira de uma vez. Se a internet demorar mais de 4s, troca assim mesmo.
        task.spawn(function()
            scan(ScreenGui)
            local d = Lang.Dict[code] or {}
            local cache = Auto.Cache[code] or {}
            local need, seen = {}, {}
            local function want(o)
                if seen[o] or not worthTranslating(o) then return end
                seen[o] = true
                local key = Lang.KeyOf[o]
                if d[o] == nil and not (key and d[key]) and cache[o] == nil then table.insert(need, o) end
            end
            for _, o in pairs(Lang.Labels) do want(o) end
            for _, o in pairs(Lang.PlaceholderOf) do want(o) end
            if #need > 0 then
                local finished = false
                task.spawn(function() translateMany(need, code); finished = true end)
                local t0 = os.clock()
                while not finished and os.clock() - t0 < 4 do task.wait(0.05) end
            end
            apply()
        end)
        return true
    end
    function redzlib:GetLanguage() return Lang.Current end
    function redzlib:GetLanguages()
        local list, seen = {}, {}
        for _, k in ipairs(Lang.Order) do
            if Lang.Dict[k] then table.insert(list, k); seen[k] = true end
        end
        local extra = {}
        for k in pairs(Lang.Dict) do if not seen[k] then table.insert(extra, k) end end
        table.sort(extra)
        for _, k in ipairs(extra) do table.insert(list, k) end
        return list
    end
    -- "BR Portugues" para mostrar na tela
    function redzlib:GetLanguageName(code, withFlag)
        code = tostring(code or Lang.Current)
        local n = Lang.Names[code]
        if not n then return code:upper() end
        if withFlag == false then return n.Native end
        return n.Flag .. " " .. n.Native
    end
    function redzlib:GetLanguageShort(code)
        local n = Lang.Names[tostring(code or Lang.Current)]
        return n and n.Short or tostring(code or Lang.Current):upper()
    end
    -- muda para o proximo idioma da lista (usado pelo botao da barra)
    function redzlib:NextLanguage(step)
        local list = self:GetLanguages()
        if #list < 2 then return Lang.Current end
        local at = table.find(list, Lang.Current) or 1
        local nxt = list[((at - 1 + (tonumber(step) or 1)) % #list) + 1]
        self:SetLanguage(nxt)
        return nxt
    end

    -- ============================ NOTIFICAÇÃO CURTA ============================
    local function Toast(text, kind)
        return redzlib:Notify({Title = "Lyra", Text = tostring(text), Duration = 2.5, Type = kind or "Info"})
    end
    Plus.Toast = Toast

    -- ================================ TOOLTIP ================================
    local TipFrame = Create("Frame", ScreenGui, {
        Name = "LyraTooltip", Visible = false, BackgroundColor3 = Theme["Color Hub 2"],
        BackgroundTransparency = 0.04, BorderSizePixel = 0, ZIndex = 10000
    })
    Make("Corner", TipFrame, UDim.new(0, 6))
    Make("Stroke", TipFrame)
    local TipLabel = InsertTheme(Create("TextLabel", TipFrame, {
        BackgroundTransparency = 1, Font = Enum.Font.Gotham, TextSize = 10, TextColor3 = Theme["Color Text"],
        TextWrapped = true, TextXAlignment = "Left", TextYAlignment = "Top", ZIndex = 10001, Position = UDim2.fromOffset(8, 5)
    }), "Text")
    local TipOwner, TipConn
    local function HideTip(owner)
        if owner ~= nil and owner ~= TipOwner then return end
        TipOwner = nil
        TipFrame.Visible = false
        if TipConn then TipConn:Disconnect(); TipConn = nil end
    end
    local function ShowTip(text, owner)
        if type(text) ~= "string" or text == "" then return end
        TipOwner = owner
        local okSize, size = pcall(TextService.GetTextSize, TextService, text, 10, Enum.Font.Gotham, Vector2.new(210, 1000))
        if not okSize then size = Vector2.new(160, 14) end
        TipLabel.Text = text
        TipLabel.Size = UDim2.fromOffset(size.X + 2, size.Y + 2)
        TipFrame.Size = UDim2.fromOffset(size.X + 18, size.Y + 12)
        local function follow()
            local m = UserInputService:GetMouseLocation()
            local k = GuiScale()
            TipFrame.Position = UDim2.fromOffset(m.X / k + 14, m.Y / k + 16)
        end
        follow()
        TipFrame.Visible = true
        if TipConn then TipConn:Disconnect() end
        TipConn = RunService.RenderStepped:Connect(follow)
    end
    Plus.ShowTooltip, Plus.HideTooltip = ShowTip, HideTip

    -- ============================ POPUP / MENU ============================
    local CurrentPopup
    local function ClosePopup()
        if CurrentPopup then
            local p = CurrentPopup
            CurrentPopup = nil
            pcall(p.Destroy, p)
        end
    end
    local function PointInside(gui, pos)
        local a, s = gui.AbsolutePosition, gui.AbsoluteSize
        return pos.X >= a.X and pos.X <= a.X + s.X and pos.Y >= a.Y and pos.Y <= a.Y + s.Y
    end
    Global:Add(UserInputService.InputBegan:Connect(function(input)
        if CurrentPopup and IsPointer(input) then
            local p = Vector2.new(input.Position.X, input.Position.Y)
            if not PointInside(CurrentPopup, p) then task.defer(ClosePopup) end
        end
    end))
    local function PopIn(frame)
        local sc = Instance.new("UIScale")
        sc.Scale = 0.88
        sc.Parent = frame
        TweenService:Create(sc, TweenInfo.new(0.16, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Scale = 1}):Play()
    end
    local function ClampToScreen(x, y, w, h)
        local view = workspace.CurrentCamera.ViewportSize / GuiScale()
        return math.clamp(x, 4, math.max(4, view.X - w - 4)), math.clamp(y, 4, math.max(4, view.Y - h - 4))
    end

    -- items = {{Text = "...", Icon = "star", Callback = function() end}}
    function redzlib:OpenContextMenu(items, screenPos)
        ClosePopup()
        if type(items) ~= "table" or #items == 0 then return end
        local k = GuiScale()
        local pos = screenPos or UserInputService:GetMouseLocation()
        local w, h = 170, #items * 26 + 8
        local x, y = ClampToScreen(pos.X / k, pos.Y / k, w, h)
        local menu = Create("Frame", ScreenGui, {
            Name = "LyraContextMenu", Position = UDim2.fromOffset(x, y), Size = UDim2.fromOffset(w, h),
            BackgroundColor3 = Theme["Color Hub 2"], BackgroundTransparency = 0.02, BorderSizePixel = 0, ZIndex = 10002, Active = true
        }, {
            Create("UIPadding", {PaddingTop = UDim.new(0, 4), PaddingBottom = UDim.new(0, 4), PaddingLeft = UDim.new(0, 4), PaddingRight = UDim.new(0, 4)}),
            Create("UIListLayout", {Padding = UDim.new(0, 2), SortOrder = "LayoutOrder"})
        })
        Make("Corner", menu, UDim.new(0, 8))
        Make("Stroke", menu)
        for i, item in ipairs(items) do
            local row = Create("TextButton", menu, {
                Size = UDim2.new(1, 0, 0, 24), BackgroundColor3 = Theme["Color Theme"], BackgroundTransparency = 1,
                Text = "", AutoButtonColor = false, LayoutOrder = i, ZIndex = 10003
            })
            Make("Corner", row, UDim.new(0, 6))
            if item.Icon then
                Create("ImageLabel", row, {
                    Size = UDim2.fromOffset(13, 13), Position = UDim2.new(0, 7, 0.5, 0), AnchorPoint = Vector2.new(0, 0.5),
                    BackgroundTransparency = 1, Image = redzlib:GetIcon(item.Icon), ImageColor3 = Theme["Color Text"], ZIndex = 10004
                })
            end
            Create("TextLabel", row, {
                Size = UDim2.new(1, -30, 1, 0), Position = UDim2.fromOffset(26, 0), BackgroundTransparency = 1,
                Text = tostring(item.Text or item[1] or ""), TextColor3 = Theme["Color Text"], Font = Enum.Font.Gotham,
                TextSize = 10, TextXAlignment = "Left", TextTruncate = "AtEnd", ZIndex = 10004
            })
            row.MouseEnter:Connect(function() CreateTween({row, "BackgroundTransparency", 0.7, 0.12}) end)
            row.MouseLeave:Connect(function() CreateTween({row, "BackgroundTransparency", 1, 0.12}) end)
            row.Activated:Connect(function()
                ClosePopup()
                local cb = item.Callback or item[2]
                if type(cb) == "function" then task.spawn(cb) end
            end)
        end
        PopIn(menu)
        CurrentPopup = menu
        return menu
    end

    -- Paleta de cores compacta (usada no Toggle:AddColorPicker)
    local Presets = {
        Color3.fromRGB(255, 70, 85), Color3.fromRGB(255, 140, 50), Color3.fromRGB(255, 210, 60), Color3.fromRGB(90, 220, 110),
        Color3.fromRGB(50, 210, 200), Color3.fromRGB(70, 150, 255), Color3.fromRGB(120, 90, 255), Color3.fromRGB(170, 60, 255),
        Color3.fromRGB(255, 80, 200), Color3.fromRGB(255, 255, 255), Color3.fromRGB(150, 150, 160), Color3.fromRGB(25, 25, 30)
    }
    local function ToHex(c) return string.format("#%02X%02X%02X", math.floor(c.R * 255 + 0.5), math.floor(c.G * 255 + 0.5), math.floor(c.B * 255 + 0.5)) end
    local function FromHex(hex)
        hex = tostring(hex or ""):gsub("#", "")
        if #hex ~= 6 or not hex:match("^%x+$") then return nil end
        return Color3.fromRGB(tonumber(hex:sub(1, 2), 16), tonumber(hex:sub(3, 4), 16), tonumber(hex:sub(5, 6), 16))
    end
    Plus.ToHex, Plus.FromHex = ToHex, FromHex

    function Plus.OpenColorPopup(anchor, current, onPick)
        ClosePopup()
        local k = GuiScale()
        local w, h = 168, 112
        local ap = anchor.AbsolutePosition
        local x, y = ClampToScreen(ap.X / k - w + anchor.AbsoluteSize.X / k, (ap.Y + anchor.AbsoluteSize.Y) / k + 6, w, h)
        local pop = Create("Frame", ScreenGui, {
            Name = "LyraColorPopup", Position = UDim2.fromOffset(x, y), Size = UDim2.fromOffset(w, h),
            BackgroundColor3 = Theme["Color Hub 2"], BorderSizePixel = 0, ZIndex = 10002, Active = true
        })
        Make("Corner", pop, UDim.new(0, 8))
        Make("Stroke", pop)
        local grid = Create("Frame", pop, {Size = UDim2.new(1, -16, 0, 52), Position = UDim2.fromOffset(8, 8), BackgroundTransparency = 1, ZIndex = 10003}, {
            Create("UIGridLayout", {CellSize = UDim2.fromOffset(22, 22), CellPadding = UDim2.fromOffset(4, 4), SortOrder = "LayoutOrder"})
        })
        local hexBox = Create("TextBox", pop, {
            Size = UDim2.new(1, -46, 0, 24), Position = UDim2.new(0, 8, 1, -32), BackgroundColor3 = Theme["Color Element"],
            Text = ToHex(current), PlaceholderText = "#RRGGBB", TextColor3 = Theme["Color Text"], Font = Enum.Font.GothamBold,
            TextSize = 10, ClearTextOnFocus = false, BorderSizePixel = 0, ZIndex = 10003
        })
        Make("Corner", hexBox, UDim.new(0, 6))
        local preview = Create("Frame", pop, {
            Size = UDim2.fromOffset(24, 24), Position = UDim2.new(1, -32, 1, -32), BackgroundColor3 = current, BorderSizePixel = 0, ZIndex = 10003
        })
        Make("Corner", preview, UDim.new(0, 6))
        local function pick(c)
            preview.BackgroundColor3 = c
            hexBox.Text = ToHex(c)
            if type(onPick) == "function" then task.spawn(onPick, c) end
        end
        for i, c in ipairs(Presets) do
            local sw = Create("TextButton", grid, {BackgroundColor3 = c, Text = "", AutoButtonColor = false, LayoutOrder = i, ZIndex = 10004, BorderSizePixel = 0})
            Make("Corner", sw, UDim.new(0, 5))
            sw.Activated:Connect(function() pick(c) end)
        end
        hexBox.FocusLost:Connect(function()
            local c = FromHex(hexBox.Text)
            if c then pick(c) else hexBox.Text = ToHex(preview.BackgroundColor3) end
        end)
        PopIn(pop)
        CurrentPopup = pop
        return pop
    end

    -- =============================== TECLAS ===============================
    local MouseKeys = {MB1 = Enum.UserInputType.MouseButton1, MB2 = Enum.UserInputType.MouseButton2, MB3 = Enum.UserInputType.MouseButton3}
    function Plus.ResolveKey(value)
        if typeof(value) == "EnumItem" then return value end
        if type(value) == "string" and value ~= "" and value ~= "None" then
            if MouseKeys[value] then return MouseKeys[value] end
            local ok, item = pcall(function() return Enum.KeyCode[value] end)
            if ok then return item end
        end
        return nil
    end
    function Plus.KeyName(key)
        if not key then return "None" end
        for name, item in pairs(MouseKeys) do if item == key then return name end end
        return key.Name
    end
    function Plus.MatchKey(key, input)
        if not key then return false end
        if key.EnumType == Enum.KeyCode then return input.KeyCode == key end
        return input.UserInputType == key
    end

    -- =========================== VALORES / FLAGS ===========================
    local function Encode(v)
        local t = typeof(v)
        if t == "Color3" then return {__type = "Color3", R = v.R, G = v.G, B = v.B}
        elseif t == "EnumItem" then return {__type = "EnumItem", Enum = tostring(v.EnumType), Name = v.Name}
        elseif t == "number" or t == "string" or t == "boolean" then return v
        elseif t == "table" then
            local out = {}
            for k, x in pairs(v) do
                local e = Encode(x)
                if e ~= nil then out[k] = e end
            end
            return out
        end
        return nil
    end
    local function Decode(v)
        if type(v) ~= "table" then return v end
        if v.__type == "Color3" then return Color3.new(tonumber(v.R) or 0, tonumber(v.G) or 0, tonumber(v.B) or 0) end
        if v.__type == "EnumItem" then
            local ok, item = pcall(function() return Enum[v.Enum][v.Name] end)
            return ok and item or nil
        end
        local out = {}
        for k, x in pairs(v) do out[k] = Decode(x) end
        return out
    end
    Plus.Encode, Plus.Decode = Encode, Decode

    local function Same(a, b)
        if a == b then return true end
        if type(a) == "table" and type(b) == "table" then
            local ok1, x = pcall(HttpService.JSONEncode, HttpService, Encode(a))
            local ok2, y = pcall(HttpService.JSONEncode, HttpService, Encode(b))
            return ok1 and ok2 and x == y
        end
        return false
    end

    function Plus.Apply(entry, value)
        local obj, kind = entry.Object, entry.Kind
        Plus.Applying += 1
        local ok, err = pcall(function()
            if kind == "Toggle" then obj:Set(value and true or false)
            elseif kind == "Slider" then if tonumber(value) then obj:Set(tonumber(value)) end
            elseif type(obj.SetValue) == "function" then obj:SetValue(value)
            elseif type(obj.Set) == "function" then obj:Set(value) end
        end)
        if entry.Flag then SetFlag(entry.Flag, value) end
        Plus.Applying -= 1
        return ok, err
    end

    function redzlib:GetFlag(flag) return Flags[flag] end
    function redzlib:GetFlags()
        local out = {}
        for k, v in pairs(Flags) do out[k] = Copy(v) end
        return out
    end
    function redzlib:SetFlag(flag, value)
        if type(flag) ~= "string" then return false end
        local entry = ByFlag[flag]
        if entry and entry.Object then return (Plus.Apply(entry, value)) end
        SetFlag(flag, value)
        return true
    end
    function redzlib:OnFlagChanged(flag, callback)
        if type(callback) ~= "function" then return nil end
        if flag == nil or flag == "*" then
            return Connection.FlagsChanged:Connect(function(f, v) callback(v, f) end)
        end
        return Plus.OnFlag(flag, function(v) callback(v, flag) end)
    end
    function redzlib:GetElement(flagOrTitle)
        if ByFlag[flagOrTitle] then return ByFlag[flagOrTitle].Object end
        for _, e in ipairs(Registry) do
            if e.Title == flagOrTitle then return e.Object end
        end
        return nil
    end
    function redzlib:GetElements(filter)
        local out = {}
        for _, e in ipairs(Registry) do
            if filter == nil or e.Kind == filter or (e.Tab and e.Tab.Name == filter) then table.insert(out, e.Object) end
        end
        return out
    end

    -- ========================== DESFAZER / REFAZER ==========================
    local Shadow, UndoStack, RedoStack = {}, {}, {}
    for k, v in pairs(Flags) do Shadow[k] = Copy(v) end
    Global:Add(Connection.FlagsChanged:Connect(function(flag, value)
        local old = Shadow[flag]
        Shadow[flag] = Copy(value)
        if Plus.Applying > 0 or old == nil or Same(old, value) then return end
        table.insert(UndoStack, {Flag = flag, Old = old, New = Copy(value)})
        if #UndoStack > 100 then table.remove(UndoStack, 1) end
        table.clear(RedoStack)
    end))
    local function ApplyHistory(item, value)
        Plus.Applying += 1
        pcall(function() redzlib:SetFlag(item.Flag, Copy(value)) end)
        Plus.Applying -= 1
        Shadow[item.Flag] = Copy(value)
    end
    function redzlib:Undo()
        local item = table.remove(UndoStack)
        if not item then return false end
        ApplyHistory(item, item.Old)
        table.insert(RedoStack, item)
        return true, item.Flag
    end
    function redzlib:Redo()
        local item = table.remove(RedoStack)
        if not item then return false end
        ApplyHistory(item, item.New)
        table.insert(UndoStack, item)
        return true, item.Flag
    end
    function redzlib:GetHistory() return Copy(UndoStack) end
    function redzlib:ClearHistory() table.clear(UndoStack); table.clear(RedoStack) end

    -- ================================ CONFIGS ================================
    local function HasFS() return type(writefile) == "function" and type(readfile) == "function" end
    local function RootFolder()
        local f = Settings.ScriptFile
        return (type(f) == "string" and f ~= "") and f or "LyraLibrary"
    end
    local function ConfigFolder() return RootFolder() .. "/configs" end
    local function SafeName(name) return (tostring(name or ""):gsub("[^%w%s%-_%.]", ""):gsub("^%s+", ""):gsub("%s+$", "")) end
    local function ConfigPath(name) return ConfigFolder() .. "/" .. SafeName(name) .. ".json" end
    local function EnsureFolders()
        if type(makefolder) ~= "function" then return end
        for _, path in ipairs({RootFolder(), ConfigFolder()}) do
            local exists = false
            if type(isfolder) == "function" then
                local ok, r = pcall(isfolder, path)
                exists = ok and r
            end
            if not exists then pcall(makefolder, path) end
        end
    end
    local function FileExists(path)
        if type(isfile) == "function" then
            local ok, r = pcall(isfile, path)
            return ok and r
        end
        local ok = pcall(readfile, path)
        return ok
    end
    Plus.IgnoredFlags = {}

    function redzlib:IgnoreFlag(flag) Plus.IgnoredFlags[flag] = true end

    function redzlib:ExportConfig(copyToClipboard)
        local data = {Version = Plus.Version, Flags = {}}
        for flag, value in pairs(Flags) do
            if not Plus.IgnoredFlags[flag] then
                local e = Encode(value)
                if e ~= nil then data.Flags[flag] = e end
            end
        end
        local ok, json = pcall(HttpService.JSONEncode, HttpService, data)
        if not ok then return nil end
        if copyToClipboard ~= false and type(setclipboard) == "function" then pcall(setclipboard, json) end
        return json
    end

    function redzlib:ImportConfig(json, silent)
        local ok, data = pcall(HttpService.JSONDecode, HttpService, tostring(json or ""))
        if not ok or type(data) ~= "table" then
            if not silent then Toast(T("InvalidJson"), "Error") end
            return false
        end
        local flagsData = type(data.Flags) == "table" and data.Flags or data
        redzlib._SilentNotices = true
        Plus.Applying += 1
        for flag, raw in pairs(flagsData) do
            if type(flag) == "string" and not Plus.IgnoredFlags[flag] then
                local value = Decode(raw)
                if value ~= nil then
                    local entry = ByFlag[flag]
                    if entry and entry.Object then
                        Plus.Apply(entry, value)
                    else
                        Flags[flag] = value -- será lido quando o elemento for criado
                    end
                    Shadow[flag] = Copy(value)
                end
            end
        end
        Plus.Applying -= 1
        task.delay(0.4, function() redzlib._SilentNotices = false end)
        Connection:FireConnection("ConfigLoaded", flagsData)
        return true
    end

    function redzlib:SaveConfig(name)
        name = SafeName(name)
        if name == "" then Toast(T("ConfigNameEmpty"), "Warning"); return false end
        if not HasFS() then Toast(T("NoFileSystem"), "Error"); return false end
        EnsureFolders()
        local json = self:ExportConfig(false)
        if not json then return false end
        local ok = pcall(writefile, ConfigPath(name), json)
        if ok then
            Toast(T("ConfigSaved") .. ": " .. name, "Success")
            Connection:FireConnection("FileSaved", name)
        end
        return ok
    end

    function redzlib:LoadConfig(name, silent)
        name = SafeName(name)
        if not HasFS() then if not silent then Toast(T("NoFileSystem"), "Error") end; return false end
        local path = ConfigPath(name)
        if name == "" or not FileExists(path) then
            if not silent then Toast(T("ConfigMissing") .. ": " .. name, "Warning") end
            return false
        end
        local ok, content = pcall(readfile, path)
        if not ok then return false end
        local loaded = self:ImportConfig(content, silent)
        if loaded and not silent then Toast(T("ConfigLoaded") .. ": " .. name, "Success") end
        return loaded
    end

    function redzlib:ListConfigs()
        local list = {}
        if type(listfiles) ~= "function" then return list end
        EnsureFolders()
        local ok, files = pcall(listfiles, ConfigFolder())
        if not ok or type(files) ~= "table" then return list end
        for _, path in ipairs(files) do
            local n = tostring(path):match("([^/\\]+)%.json$")
            if n then table.insert(list, n) end
        end
        table.sort(list)
        return list
    end

    function redzlib:DeleteConfig(name)
        name = SafeName(name)
        if type(delfile) ~= "function" or name == "" then return false end
        local ok = pcall(delfile, ConfigPath(name))
        if ok then
            Toast(T("ConfigDeleted") .. ": " .. name, "Info")
            if Save.AutoLoad[RootFolder()] == name then Save.AutoLoad[RootFolder()] = nil; Persist() end
        end
        return ok
    end

    function redzlib:SetAutoLoad(name)
        name = name and SafeName(name) or nil
        if name == "" then name = nil end
        Save.AutoLoad[RootFolder()] = name
        Persist()
        Toast(name and T("AutoLoadSet", name) or T("AutoLoadOff"), "Info")
        return true
    end
    function redzlib:GetAutoLoad() return Save.AutoLoad[RootFolder()] end

    -- ============================ HIGHLIGHT / JUMP ============================
    function Plus.Highlight(entry)
        local f = entry and entry.Frame
        if not (f and f.Parent) then return end
        local old = f:FindFirstChild("LyraHighlight")
        if old then old:Destroy() end
        local ring = Create("Frame", f, {
            Name = "LyraHighlight", Size = UDim2.fromScale(1, 1), BackgroundColor3 = Theme["Color Theme"],
            BackgroundTransparency = 1, ZIndex = (f.ZIndex or 1) + 9, Active = false
        })
        Make("Corner", ring, UDim.new(0, 12))
        local stroke = Instance.new("UIStroke")
        stroke.Color = Theme["Color Theme"]
        stroke.Thickness = 2.4
        stroke.Transparency = 1
        stroke.Parent = ring
        task.spawn(function()
            for _ = 1, 3 do
                if not ring.Parent then return end
                local a = TweenService:Create(stroke, TweenInfo.new(0.2), {Transparency = 0})
                TweenService:Create(ring, TweenInfo.new(0.2), {BackgroundTransparency = 0.85}):Play()
                a:Play(); a.Completed:Wait()
                local b = TweenService:Create(stroke, TweenInfo.new(0.25), {Transparency = 0.9})
                TweenService:Create(ring, TweenInfo.new(0.25), {BackgroundTransparency = 1}):Play()
                b:Play(); b.Completed:Wait()
            end
            ring:Destroy()
        end)
    end

    function Plus.OpenWindow(win)
        local I = win and win._Internal
        if not I then return end
        I.MainFrame.Visible = true
        if I.IsMinimized() then win:MinimizeBtn() end
    end

    function Plus.Jump(entry)
        local tab, win = entry.Tab, entry.Window
        if not (tab and win) then return end
        Plus.OpenWindow(win)
        pcall(function() tab:Enable() end)
        task.delay(0.35, function()
            local c, f = tab.Cont, entry.Frame
            if not (c and f and f.Parent and c.Parent) then return end
            local k = GuiScale()
            local y = (f.AbsolutePosition.Y - c.AbsolutePosition.Y) / k + c.CanvasPosition.Y - 14
            TweenService:Create(c, TweenInfo.new(0.35, Enum.EasingStyle.Quint), {CanvasPosition = Vector2.new(0, math.max(0, y))}):Play()
            task.delay(0.3, function() Plus.Highlight(entry) end)
        end)
    end

    -- =============================== BLOQUEIO ===============================
    function Plus.SetLocked(entry, locked, reason)
        entry.Locked = locked and true or false
        local f = entry.Frame
        if not f then return end
        local ov = entry.LockOverlay
        if locked then
            if not (ov and ov.Parent) then
                ov = Create("TextButton", f, {
                    Name = "LyraLockOverlay", Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.fromRGB(6, 3, 12),
                    BackgroundTransparency = 1, Text = "", AutoButtonColor = false, ZIndex = (f.ZIndex or 1) + 8, Active = true
                })
                Make("Corner", ov, UDim.new(0, 12))
                local icon = Create("ImageLabel", ov, {
                    Name = "Icon", Size = UDim2.fromOffset(12, 12), Position = UDim2.new(1, -12, 0.5, 0), AnchorPoint = Vector2.new(1, 0.5),
                    BackgroundTransparency = 1, Image = redzlib.Icons.lock, ImageColor3 = Color3.fromRGB(235, 225, 255), ZIndex = ov.ZIndex + 1
                })
                Create("TextLabel", ov, {
                    Name = "Reason", Size = UDim2.new(1, -34, 1, 0), BackgroundTransparency = 1, TextXAlignment = "Right",
                    Font = Enum.Font.GothamBold, TextSize = 9, TextColor3 = Color3.fromRGB(235, 225, 255), ZIndex = ov.ZIndex + 1,
                    TextTruncate = "AtEnd", Text = ""
                })
                ov.Activated:Connect(function()
                    local t1 = TweenService:Create(icon, TweenInfo.new(0.05), {Rotation = 18})
                    t1:Play(); t1.Completed:Wait()
                    local t2 = TweenService:Create(icon, TweenInfo.new(0.35, Enum.EasingStyle.Elastic), {Rotation = 0})
                    t2:Play()
                end)
                entry.LockOverlay = ov
            end
            ov.Reason.Text = reason and tostring(reason) or T("Locked")
            ov.Visible = true
            CreateTween({ov, "BackgroundTransparency", 0.38, 0.2})
        elseif ov and ov.Parent then
            CreateTween({ov, "BackgroundTransparency", 1, 0.15})
            task.delay(0.15, function() if ov.Parent and not entry.Locked then ov.Visible = false end end)
        end
    end

    -- ============================== DEPENDÊNCIAS ==============================
    local Deps = {}
    local function EvalDep(entry)
        local d, ok = entry.DependsOn, true
        if type(d) == "function" then
            local s, r = pcall(d, Flags)
            ok = s and r
        elseif type(d) == "string" then
            ok = Flags[d]
        elseif type(d) == "table" then
            if d.Flag then
                local v = Flags[d.Flag]
                if d.Value ~= nil then ok = Same(v, d.Value)
                elseif d.Not then ok = not v
                else ok = v end
            else
                for _, f in ipairs(d) do if not Flags[f] then ok = false; break end end
            end
        end
        ok = ok and ok ~= "" and true or false
        if entry.DependsMode == "Lock" then
            Plus.SetLocked(entry, not ok, entry.DependsReason)
        elseif entry.Frame then
            entry.Frame.Visible = ok
        end
    end
    Global:Add(Connection.FlagsChanged:Connect(function()
        for i = #Deps, 1, -1 do
            local e = Deps[i]
            if e.Frame and e.Frame.Parent then EvalDep(e) else table.remove(Deps, i) end
        end
    end))

    -- =============================== FAVORITOS ===============================
    Plus.FavListeners = {}
    local function FireFavorites() for _, fn in ipairs(Plus.FavListeners) do task.spawn(fn) end end
    function Plus.SetFavorite(entry, value)
        if value == nil then value = not Save.Favorites[entry.Key] end
        Save.Favorites[entry.Key] = value and true or nil
        Persist()
        FireFavorites()
    end

    -- ============================== MENU DO ELEMENTO ==============================
    local ValueKinds = {Toggle = true, Slider = true, Dropdown = true, TextBox = true, Keybind = true, ColorPicker = true, Checkbox = true, Stepper = true}
    function Plus.OpenElementMenu(entry, pos)
        local items = {}
        local fav = Save.Favorites[entry.Key]
        table.insert(items, {Text = fav and T("Unfavorite") or T("Favorite"), Icon = "star", Callback = function() Plus.SetFavorite(entry) end})
        if ValueKinds[entry.Kind] and entry.Default ~= nil then
            table.insert(items, {Text = T("Reset"), Icon = "refresh", Callback = function() entry.Object:Reset() end})
        end
        if type(entry.MenuItems) == "table" then
            for _, item in ipairs(entry.MenuItems) do table.insert(items, item) end
        end
        redzlib:OpenContextMenu(items, pos)
    end

    -- ============================== OUVIR MUDANÇAS ==============================
    -- Um único listener do FlagsChanged distribui para quem ouve aquela flag
    -- (antes cada elemento tinha a própria conexão e todas rodavam em toda mudança).
    local FlagListeners = {}
    Global:Add(Connection.FlagsChanged:Connect(function(flag, value)
        local list = FlagListeners[flag]
        if not list then return end
        for _, fn in ipairs(list) do task.spawn(fn, value) end
    end))
    function Plus.OnFlag(flag, fn)
        local list = FlagListeners[flag]
        if not list then list = {}; FlagListeners[flag] = list end
        table.insert(list, fn)
        return {Disconnect = function()
            local i = table.find(list, fn)
            if i then table.remove(list, i) end
        end}
    end
    function Plus.Listen(entry, fn)
        if type(fn) ~= "function" then return nil end
        if entry.Flag then return Plus.OnFlag(entry.Flag, fn) end
        local obj = entry.Object
        if type(obj.Callback) == "function" and (entry.Kind == "Toggle" or entry.Kind == "Slider" or entry.Kind == "Dropdown" or entry.Kind == "Button" or entry.Kind == "Checkbox" or entry.Kind == "Stepper") then
            local ready, alive = false, true
            pcall(function() obj:Callback(function(...) if ready and alive then fn(...) end end) end)
            ready = true
            return {Disconnect = function() alive = false end}
        end
        return nil
    end

    -- ========================= ACESSÓRIOS DO TOGGLE =========================
    local function AccessoryRow(entry)
        if entry.AccessoryRow and entry.AccessoryRow.Parent then return entry.AccessoryRow end
        local f = entry.Frame
        local row = Create("Frame", f, {
            Name = "LyraAccessories", Size = UDim2.fromOffset(0, 20), AutomaticSize = "X", Position = UDim2.new(1, -58, 0.5, 0),
            AnchorPoint = Vector2.new(1, 0.5), BackgroundTransparency = 1, ZIndex = (f.ZIndex or 1) + 2
        }, {Create("UIListLayout", {FillDirection = "Horizontal", HorizontalAlignment = "Right", VerticalAlignment = "Center", Padding = UDim.new(0, 4), SortOrder = "LayoutOrder"})})
        local holder = entry.TitleLabel and entry.TitleLabel.Parent
        local function fit()
            if holder and holder.Parent then
                local width = row.AbsoluteSize.X / GuiScale()
                holder.Size = UDim2.new(1, -(64 + width), holder.Size.Y.Scale, holder.Size.Y.Offset)
            end
        end
        row:GetPropertyChangedSignal("AbsoluteSize"):Connect(fit)
        task.defer(fit)
        entry.AccessoryRow = row
        return row
    end

    local function AttachKeybind(entry, cfg)
        cfg = type(cfg) == "table" and cfg or {Default = cfg}
        local obj = entry.Object
        local flag = cfg.Flag
        local mode = cfg.Mode or "Toggle"
        local key = Plus.ResolveKey((flag and Flags[flag]) or cfg.Default or cfg.Key)
        local listening = false
        local row = AccessoryRow(entry)
        local chip = Create("TextButton", row, {
            Size = UDim2.fromOffset(0, 18), AutomaticSize = "X", BackgroundColor3 = Theme["Color Element"], BackgroundTransparency = 0.1,
            Text = Plus.KeyName(key), TextColor3 = Theme["Color Dark Text"], Font = Enum.Font.GothamBold, TextSize = 8,
            AutoButtonColor = false, LayoutOrder = 1, ZIndex = row.ZIndex + 1
        }, {Create("UIPadding", {PaddingLeft = UDim.new(0, 6), PaddingRight = UDim.new(0, 6)})})
        Make("Corner", chip, UDim.new(0, 5))
        local chipStroke = Make("Stroke", chip, {Thickness = 1})
        if flag then SetFlag(flag, Plus.KeyName(key)) end
        local bind = {Name = entry.Title, Mode = mode}
        function bind:GetKeyName() return Plus.KeyName(key) end
        function bind:Get() return key end
        function bind:GetState() return obj:Get() and true or false end
        function bind:Set(newKey)
            key = Plus.ResolveKey(newKey)
            chip.Text = Plus.KeyName(key)
            if flag then SetFlag(flag, Plus.KeyName(key)) end
        end
        function bind:SetValue(v) bind:Set(v) end
        chip.Activated:Connect(function()
            listening = true
            chip.Text = "..."
            chipStroke.Color = Theme["Color Theme"]
        end)
        local J = entry.Janitor
        J:Add(UserInputService.InputBegan:Connect(function(input, processed)
            if listening then
                local newKey
                if input.UserInputType == Enum.UserInputType.Keyboard then
                    newKey = (input.KeyCode == Enum.KeyCode.Escape or input.KeyCode == Enum.KeyCode.Backspace) and false or input.KeyCode
                elseif input.UserInputType == Enum.UserInputType.MouseButton2 or input.UserInputType == Enum.UserInputType.MouseButton3 then
                    newKey = input.UserInputType
                end
                if newKey ~= nil then
                    listening = false
                    chipStroke.Color = Theme["Color Element Stroke"]
                    bind:Set(newKey or nil)
                end
                return
            end
            if processed or entry.Locked or not Plus.MatchKey(key, input) then return end
            if mode == "Hold" then obj:Set(true) else obj:Set(not obj:Get()) end
        end))
        J:Add(UserInputService.InputEnded:Connect(function(input)
            if mode == "Hold" and Plus.MatchKey(key, input) then obj:Set(false) end
        end))
        local listener = Plus.Listen(entry, function(v)
            if type(v) == "boolean" then
                chip.TextColor3 = v and Theme["Color Theme"] or Theme["Color Dark Text"]
                Connection:FireConnection("KeybindStateChanged", bind, v)
            end
        end)
        if listener then J:Add(listener) end
        Plus.Binds[bind] = true
        J:Add(function() Plus.Binds[bind] = nil; Connection:FireConnection("KeybindStateChanged", bind, false) end)
        if flag then
            local fakeEntry = {Object = bind, Kind = "Keybind", Flag = flag, Title = entry.Title .. " (Key)"}
            ByFlag[flag] = fakeEntry
        end
        Connection:FireConnection("KeybindStateChanged", bind, obj:Get() and true or false)
        return bind
    end

    local function AttachColor(entry, cfg)
        cfg = type(cfg) == "table" and cfg or {Default = cfg}
        local flag = cfg.Flag
        local current = (flag and typeof(Flags[flag]) == "Color3" and Flags[flag]) or (typeof(cfg.Default) == "Color3" and cfg.Default) or Theme["Color Theme"]
        local callback = cfg.Callback
        local row = AccessoryRow(entry)
        local sw = Create("TextButton", row, {
            Size = UDim2.fromOffset(18, 18), BackgroundColor3 = current, Text = "", AutoButtonColor = false, LayoutOrder = 2, ZIndex = row.ZIndex + 1
        })
        Make("Corner", sw, UDim.new(0, 5))
        local swStroke = Instance.new("UIStroke")
        swStroke.Color = Color3.new(1, 1, 1)
        swStroke.Transparency = 0.6
        swStroke.Parent = sw
        local picker = {}
        function picker:Set(c)
            if typeof(c) ~= "Color3" then return end
            current = c
            sw.BackgroundColor3 = c
            if flag then SetFlag(flag, c) end
            if type(callback) == "function" then task.spawn(callback, c) end
        end
        function picker:SetValue(c) picker:Set(c) end
        function picker:Get() return current end
        sw.Activated:Connect(function() Plus.OpenColorPopup(sw, current, function(c) picker:Set(c) end) end)
        if flag then
            SetFlag(flag, current)
            ByFlag[flag] = {Object = picker, Kind = "ColorPicker", Flag = flag, Title = entry.Title .. " (Color)"}
        end
        if type(callback) == "function" then task.spawn(callback, current) end
        return picker
    end


    -- ============================ EFEITOS VISUAIS ============================
    -- Ripple no ponto do toque + barrinha de "ativo" nos toggles.
    -- redzlib.Settings.Ripple = false / redzlib.Settings.ToggleBars = false desligam.
    local RippleKinds = {Toggle = true, Dropdown = true, Checkbox = true, Keybind = true, TextBox = true, CopyBox = true}
    function Plus.Ripple(frame, screenPos)
        if Settings.Ripple == false or not (frame and frame.Parent) then return end
        local k = GuiScale()
        local rel = (screenPos - frame.AbsolutePosition) / k
        local dot = Create("Frame", frame, {
            Name = "LyraRipple", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(rel.X, rel.Y),
            Size = UDim2.fromOffset(6, 6), BackgroundColor3 = Theme["Color Theme"], BackgroundTransparency = 0.55,
            BorderSizePixel = 0, ZIndex = (frame.ZIndex or 1) + 2, Active = false
        })
        Make("Corner", dot, UDim.new(1, 0))
        local t = TweenService:Create(dot, TweenInfo.new(0.45, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Size = UDim2.fromOffset(80, 80), BackgroundTransparency = 1})
        t:Play()
        t.Completed:Connect(function() dot:Destroy() end)
    end
    function Plus.AddVisualEffects(entry)
        local f = entry.Frame
        if (entry.Kind == "Toggle" or entry.Kind == "Checkbox") and Settings.ToggleBars ~= false then
            local bar = InsertTheme(Create("Frame", f, {
                Name = "LyraActiveBar", Size = UDim2.new(0, 3, 0, 0), Position = UDim2.new(0, 3, 0.5, 0), AnchorPoint = Vector2.new(0, 0.5),
                BackgroundColor3 = Theme["Color Theme"], BorderSizePixel = 0, ZIndex = (f.ZIndex or 1) + 2
            }), "Theme")
            Make("Corner", bar, UDim.new(1, 0))
            local function show(on)
                TweenService:Create(bar, TweenInfo.new(0.25, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Size = UDim2.new(0, 3, on and 0.6 or 0, 0)}):Play()
            end
            local c = Plus.Listen(entry, function(v) if type(v) == "boolean" then show(v) end end)
            if c then entry.Janitor:Add(c) end
            task.defer(function()
                local ok, v = pcall(function() return entry.Object:Get() end)
                if ok then show(v == true) end
            end)
        end
    end

    -- ============================== DECORAR ELEMENTO ==============================
    local FlagIndex = {Toggle = 4, Dropdown = 5, Slider = 7, TextBox = 6}
    local DefaultIndex = {Toggle = 2, Dropdown = 3, Slider = 5, TextBox = 2}
    local KindDefault = {Toggle = false, Slider = 25, TextBox = "", Checkbox = false}
    local SetSupportsTwo = {Toggle = true, Slider = true, Button = true, TextBox = true, Keybind = true, Paragraph = true}

    local function FindTitleLabel(frame, title)
        if not frame or type(title) ~= "string" then return nil end
        for _, d in ipairs(frame:GetDescendants()) do
            if d:IsA("TextLabel") and d.Text == title then return d end
        end
        return nil
    end

    function Plus.Unregister(entry)
        local i = table.find(Registry, entry)
        if i then table.remove(Registry, i) end
        if entry.Flag and ByFlag[entry.Flag] == entry then ByFlag[entry.Flag] = nil end
        local d = table.find(Deps, entry)
        if d then table.remove(Deps, d) end
        if entry.Object then Plus.Binds[entry.Object] = nil end
        HideTip(entry)
        entry.Janitor:Cleanup()
        if Save.Favorites[entry.Key] then FireFavorites() end
    end

    function Plus.Decorate(win, tab, obj, frame, kind, Configs)
        rawset(obj, "_LyraDecorated", true)
        local cfg = type(Configs) == "table" and Configs or {}
        local title = type(Configs) == "string" and Configs or cfg.Name or cfg.Title or cfg[1]
        if type(title) ~= "string" then title = kind end
        local desc = cfg.Desc or cfg.Description
        if desc == nil and kind == "Paragraph" then desc = cfg[2] or cfg.Text end
        local flag = cfg.Flag
        if flag == nil and FlagIndex[kind] then flag = cfg[FlagIndex[kind]] end
        if type(flag) ~= "string" then flag = nil end
        local default = cfg.Default
        if default == nil and DefaultIndex[kind] then default = cfg[DefaultIndex[kind]] end
        if default == nil and kind == "Keybind" then default = cfg.Key or Enum.KeyCode.RightShift end
        if default == nil then default = KindDefault[kind] end
        if kind == "Dropdown" and not cfg.MultiSelect and type(default) == "table" then default = default[1] end

        local entry = {
            Object = obj, Frame = frame, Kind = kind, Flag = flag, Default = Copy(default), Title = title,
            Desc = type(desc) == "string" and desc or "", Tab = tab, Window = win, Janitor = redzlib:NewJanitor(),
            Key = flag or ((tab.Name or "?") .. "::" .. kind .. "::" .. title), Tooltip = cfg.Tooltip
        }
        entry.TitleLabel = FindTitleLabel(frame, title)
        if entry.TitleLabel then Plus.TrackLabel(entry.TitleLabel, title) end
        -- a descricao tambem entra no idioma
        if type(desc) == "string" and desc ~= "" then
            local dl = FindTitleLabel(frame, desc)
            if dl and dl ~= entry.TitleLabel then
                entry.DescLabel = dl
                Plus.TrackLabel(dl, desc)
            end
        end
        table.insert(Registry, entry)
        ByObject[obj] = entry
        if flag then ByFlag[flag] = entry end
        if rawget(obj, "Flag") == nil then rawset(obj, "Flag", flag) end
        if rawget(obj, "Frame") == nil then rawset(obj, "Frame", frame) end

        local function def(name, fn) if obj[name] == nil then obj[name] = fn end end
        def("Get", function() if flag then return Flags[flag] end return nil end)
        def("SetValue", function(_, v) if type(obj.Set) == "function" then obj:Set(v) end; if flag then SetFlag(flag, v) end end)
        def("SetTitle", function(_, t)
            t = tostring(GetStr(t))
            if entry.TitleLabel then entry.TitleLabel.Text = t; Plus.TrackLabel(entry.TitleLabel, t)
            elseif type(obj.Set) == "function" then obj:Set(t) end
            entry.Title = t
        end)
        def("SetDesc", function(_, t)
            t = tostring(GetStr(t) or "")
            entry.Desc = t
            if SetSupportsTwo[kind] and type(obj.Set) == "function" then obj:Set(entry.TitleLabel and entry.TitleLabel.Text or entry.Title, t); return end
            local tl = entry.TitleLabel
            if tl and tl.Parent then
                for _, c in ipairs(tl.Parent:GetChildren()) do
                    if c:IsA("TextLabel") and c ~= tl then
                        c.Text = t; c.Visible = t ~= ""
                        entry.DescLabel = c
                        if t ~= "" then Plus.TrackLabel(c, t) end
                        break
                    end
                end
            end
        end)
        def("Reset", function() if entry.Default ~= nil then return Plus.Apply(entry, Copy(entry.Default)) end end)
        def("OnChanged", function(_, fn)
            local c = Plus.Listen(entry, fn)
            if c then entry.Janitor:Add(c) end
            return c
        end)
        def("SetLocked", function(_, locked, reason) Plus.SetLocked(entry, locked, reason) end)
        def("Lock", function(_, reason) Plus.SetLocked(entry, true, reason) end)
        def("Unlock", function() Plus.SetLocked(entry, false) end)
        def("IsLocked", function() return entry.Locked == true end)
        def("SetTooltip", function(_, text) entry.Tooltip = text and tostring(text) or nil; if not entry.Tooltip then HideTip(entry) end end)
        def("Highlight", function() Plus.Highlight(entry) end)
        def("Jump", function() Plus.Jump(entry) end)
        def("SetFavorite", function(_, v) Plus.SetFavorite(entry, v ~= false) end)
        def("IsFavorite", function() return Save.Favorites[entry.Key] == true end)
        def("AddMenuItem", function(_, text, callback, icon)
            entry.MenuItems = entry.MenuItems or {}
            table.insert(entry.MenuItems, {Text = text, Callback = callback, Icon = icon})
        end)
        def("SetDependsOn", function(_, dep, mode, reason)
            entry.DependsOn, entry.DependsMode, entry.DependsReason = dep, mode, reason
            if not table.find(Deps, entry) then table.insert(Deps, entry) end
            EvalDep(entry)
        end)
        if obj.Visible == nil and frame then
            obj.Visible = function(_, v) Funcs:ToggleVisible(frame, v) end
        end
        if kind == "Toggle" then
            def("AddKeybind", function(_, kcfg) return AttachKeybind(entry, kcfg) end)
            def("AddColorPicker", function(_, ccfg) return AttachColor(entry, ccfg) end)
        end
        local oldDestroy = obj.Destroy
        obj.Destroy = function(self, ...)
            Plus.Unregister(entry)
            if type(oldDestroy) == "function" then return oldDestroy(self, ...) end
            if frame then frame:Destroy() end
        end

        if frame then
            local J = entry.Janitor
            J:Add(frame.MouseEnter:Connect(function()
                if not entry.Tooltip then return end
                entry.Hovering = true
                task.delay(0.35, function() if entry.Hovering and entry.Tooltip then ShowTip(entry.Tooltip, entry) end end)
            end))
            J:Add(frame.MouseLeave:Connect(function() entry.Hovering = false; HideTip(entry) end))
            local pressToken = 0
            J:Add(frame.InputBegan:Connect(function(input)
                if input.UserInputType == Enum.UserInputType.MouseButton2 then
                    Plus.OpenElementMenu(entry)
                elseif input.UserInputType == Enum.UserInputType.Touch then
                    pressToken += 1
                    local my, startPos = pressToken, input.Position
                    task.delay(0.6, function()
                        if my == pressToken and (input.Position - startPos).Magnitude < 12 then
                            Plus.OpenElementMenu(entry, Vector2.new(input.Position.X, input.Position.Y))
                        end
                    end)
                end
            end))
            J:Add(frame.InputEnded:Connect(function(input)
                if input.UserInputType == Enum.UserInputType.Touch then pressToken += 1 end
            end))
        end

        if frame then Plus.AddVisualEffects(entry) end
        if cfg.Locked then Plus.SetLocked(entry, true, type(cfg.Locked) == "string" and cfg.Locked or nil) end
        if cfg.DependsOn ~= nil then
            entry.DependsOn = cfg.DependsOn
            entry.DependsMode = cfg.DependsMode
            entry.DependsReason = cfg.DependsReason
            table.insert(Deps, entry)
            task.defer(EvalDep, entry)
        end
        if cfg.Visible == false and frame then frame.Visible = false end
        if kind == "Keybind" then
            Plus.Binds[obj] = true
            Connection:FireConnection("KeybindStateChanged", obj, type(obj.GetState) == "function" and obj:GetState() or false)
        end
        if Save.Favorites[entry.Key] then FireFavorites() end
        Connection:FireConnection("OptionAdded", obj, entry)
        return entry
    end

    -- ============================== ABAS ==============================
    local function WrapAdd(win, tab, name, fn)
        return function(self, Configs, ...)
            local cont = tab.Cont
            local before = {}
            if cont then for _, c in ipairs(cont:GetChildren()) do before[c] = true end end
            local obj = fn(self, Configs, ...)
            if type(obj) == "table" and Plus.NoDecorate == 0 and not rawget(obj, "_LyraDecorated") then
                local frame
                if cont then
                    for _, c in ipairs(cont:GetChildren()) do
                        if not before[c] and c:IsA("GuiObject") then frame = c; break end
                    end
                end
                local ok, err = pcall(Plus.Decorate, win, tab, obj, frame, name:sub(4), Configs)
                if not ok then warn("[Lyra Plus] decorate " .. name .. ": " .. tostring(err)) end
            end
            return obj
        end
    end

    function Plus.SetupTab(win, tab)
        local W = win._Plus
        table.insert(W.Tabs, tab)
        local I = tab._Internal or {}
        if I.Label then Plus.TrackLabel(I.Label, tab.Name) end

        function tab:Select() return tab:Enable() end
        function tab:SetTitle(t) if I.Label then I.Label.Text = tostring(t); Plus.TrackLabel(I.Label, tostring(t)) end; tab.Name = tostring(t) end
        function tab:SetBadge(value) return win:SetBadge(tab, value) end
        function tab:Clear()
            local cont = tab.Cont
            for i = #Registry, 1, -1 do
                local e = Registry[i]
                if e.Tab == tab then Plus.Unregister(e) end
            end
            if cont then
                for _, c in ipairs(cont:GetChildren()) do
                    if c:IsA("GuiObject") then c:Destroy() end
                end
                cont.CanvasPosition = Vector2.zero
            end
        end

        function tab:AddLabel(cfg)
            local text = type(cfg) == "table" and (cfg[1] or cfg.Text or cfg.Name or cfg.Title) or tostring(cfg or "")
            local label = InsertTheme(Create("TextLabel", tab.Cont, {
                Name = "Option", Size = UDim2.new(1, 0, 0, 0), AutomaticSize = "Y", BackgroundTransparency = 1,
                Text = text, TextColor3 = Theme["Color Text"], Font = Enum.Font.Gotham, TextSize = (type(cfg) == "table" and cfg.TextSize) or 10,
                TextXAlignment = (type(cfg) == "table" and cfg.Align) or "Left", TextWrapped = true, RichText = true
            }, {Create("UIPadding", {PaddingLeft = UDim.new(0, 6), PaddingRight = UDim.new(0, 6), PaddingTop = UDim.new(0, 2), PaddingBottom = UDim.new(0, 2)})}), "Text")
            if type(cfg) == "table" and typeof(cfg.Color) == "Color3" then label.TextColor3 = cfg.Color end
            local o = {}
            function o:Set(t) label.Text = tostring(GetStr(t)) end
            o.SetText = o.Set
            function o:Get() return label.Text end
            function o:SetColor(c) if typeof(c) == "Color3" then label.TextColor3 = c end end
            function o:Visible(v) Funcs:ToggleVisible(label, v) end
            function o:Destroy() label:Destroy() end
            return o
        end

        function tab:AddGroup(name)
            local group = {Members = {}, Name = name}
            function group:Add(o) table.insert(self.Members, o); return o end
            function group:ForEach(fn) for _, o in ipairs(self.Members) do pcall(fn, o) end end
            function group:Visible(v) self:ForEach(function(o) if o.Visible then o:Visible(v) end end) end
            function group:SetLocked(l, r) self:ForEach(function(o) if o.SetLocked then o:SetLocked(l, r) end end) end
            function group:Reset() self:ForEach(function(o) if o.Reset then o:Reset() end end) end
            function group:Destroy() self:ForEach(function(o) if o.Destroy then o:Destroy() end end); table.clear(self.Members) end
            setmetatable(group, {__index = function(_, key)
                local f = rawget(tab, key)
                if type(key) == "string" and key:sub(1, 3) == "Add" and type(f) == "function" then
                    return function(_, ...)
                        local o = f(tab, ...)
                        if type(o) == "table" then table.insert(group.Members, o) end
                        return o
                    end
                end
                return nil
            end})
            if type(name) == "string" and name ~= "" then group:Add(tab:AddSection({name})) end
            return group
        end

        function tab:AddPlayerDropdown(cfg)
            cfg = type(cfg) == "table" and cfg or {Name = cfg}
            local function names()
                local list = {}
                for _, p in ipairs(Players:GetPlayers()) do
                    if cfg.IncludeSelf or p ~= Player then table.insert(list, p.Name) end
                end
                table.sort(list)
                return list
            end
            local c = {}
            for k, v in pairs(cfg) do c[k] = v end
            c.Name = cfg.Name or cfg.Title or cfg[1] or T("Player")
            c[1] = nil
            c.Options = names()
            local dd = tab:AddDropdown(c)
            local J = redzlib:NewJanitor()
            local pending = false
            local function refresh()
                if pending then return end
                pending = true
                task.delay(0.15, function() pending = false; pcall(function() dd:Refresh(names(), true) end) end)
            end
            J:Add(Players.PlayerAdded:Connect(refresh))
            J:Add(Players.PlayerRemoving:Connect(refresh))
            Global:Add(J)
            local oldDestroy = dd.Destroy
            dd.Destroy = function(self, ...) J:Cleanup(); return oldDestroy(self, ...) end
            function dd:GetPlayer()
                local v = dd:Get()
                return type(v) == "string" and Players:FindFirstChild(v) or nil
            end
            function dd:RefreshPlayers() refresh() end
            return dd
        end

        function tab:AddConfigSection(cfg)
            cfg = cfg or {}
            local name = ""
            tab:AddSection({cfg.Title or T("Configs")})
            local importText = ""
            Plus.NoDecorate += 1
            local ok, err = pcall(function()
                tab:AddTextBox({Name = T("ConfigName"), PlaceholderText = "config", Callback = function(t) name = tostring(t) end})
                local list
                list = tab:AddDropdown({Name = T("ConfigList"), Options = redzlib:ListConfigs(), Callback = function(v)
                    if type(v) == "string" and v ~= "nil" then name = v end
                end})
                local function refresh() list:Refresh(redzlib:ListConfigs(), true) end
                tab:AddButton({Name = T("Save"), Callback = function() if redzlib:SaveConfig(name) then refresh() end end})
                tab:AddButton({Name = T("Load"), Callback = function() redzlib:LoadConfig(name) end})
                tab:AddButton({Name = T("Delete"), Callback = function()
                    if name == "" then return end
                    local answer = redzlib:Prompt({Title = T("Delete"), Text = T("ConfirmDelete", name), Buttons = {T("Yes"), T("No")}})
                    if answer == T("Yes") then redzlib:DeleteConfig(name); refresh() end
                end})
                tab:AddButton({Name = T("Refresh"), Callback = refresh})
                tab:AddButton({Name = T("AutoLoad"), Desc = redzlib:GetAutoLoad() and T("AutoLoadSet", redzlib:GetAutoLoad()) or T("AutoLoadOff"), Callback = function()
                    if name ~= "" and redzlib:GetAutoLoad() ~= name then redzlib:SetAutoLoad(name) else redzlib:SetAutoLoad(nil) end
                end})
                tab:AddButton({Name = T("Export"), Callback = function() if redzlib:ExportConfig(true) then Toast(T("Copied"), "Success") end end})
                tab:AddTextBox({Name = T("Import"), PlaceholderText = T("ImportPaste"), Callback = function(t) importText = t end})
                tab:AddButton({Name = T("Import"), Callback = function() if redzlib:ImportConfig(importText) then Toast(T("Imported"), "Success") end end})
            end)
            Plus.NoDecorate -= 1
            if not ok then warn("[Lyra Plus] AddConfigSection: " .. tostring(err)) end
        end

        -- --------------------------- ELEMENTOS NOVOS ---------------------------
        -- Stepper: número com botões - e + (segure para repetir)
        function tab:AddStepper(cfg)
            cfg = cfg or {}
            local title = cfg.Name or cfg.Title or cfg[1] or "Stepper"
            local min, max = tonumber(cfg.Min) or 0, tonumber(cfg.Max) or 100
            local step = tonumber(cfg.Step or cfg.Increase) or 1
            local flag = cfg.Flag
            local value = tonumber(cfg.Default) or min
            if flag and tonumber(Flags[flag]) then value = tonumber(Flags[flag]) end
            local callbacks = {}
            if type(cfg.Callback) == "function" then table.insert(callbacks, cfg.Callback) end
            local frame, label = ButtonFrame(tab.Cont, title, cfg.Desc or cfg.Description or "", UDim2.new(1, -130))
            local box = Create("Frame", frame, {
                Size = UDim2.fromOffset(108, 22), Position = UDim2.new(1, -10, 0.5, 0), AnchorPoint = Vector2.new(1, 0.5),
                BackgroundColor3 = Theme["Color Element"], BackgroundTransparency = 0.1, ZIndex = (frame.ZIndex or 1) + 1
            })
            Make("Corner", box, UDim.new(0, 8))
            Make("Stroke", box, {Color = Theme["Color Element Stroke"]})
            local function sideButton(text, xScale, anchorX)
                local b = InsertTheme(Create("TextButton", box, {
                    Size = UDim2.fromOffset(26, 22), Position = UDim2.new(xScale, 0, 0, 0), AnchorPoint = Vector2.new(anchorX, 0),
                    BackgroundColor3 = Theme["Color Theme"], BackgroundTransparency = 0.75, Text = text, TextColor3 = Theme["Color Text"],
                    Font = Enum.Font.GothamBold, TextSize = 13, AutoButtonColor = false, ZIndex = box.ZIndex + 1
                }), "Theme")
                Make("Corner", b, UDim.new(0, 8))
                b.MouseEnter:Connect(function() CreateTween({b, "BackgroundTransparency", 0.45, 0.12}) end)
                b.MouseLeave:Connect(function() CreateTween({b, "BackgroundTransparency", 0.75, 0.12}) end)
                return b
            end
            local minus = sideButton("-", 0, 0)
            local plus = sideButton("+", 1, 1)
            local valueBox = InsertTheme(Create("TextBox", box, {
                Size = UDim2.new(1, -56, 1, 0), Position = UDim2.fromOffset(28, 0), BackgroundTransparency = 1, Text = "",
                TextColor3 = Theme["Color Text"], Font = Enum.Font.GothamBold, TextSize = 10, ClearTextOnFocus = false, ZIndex = box.ZIndex + 1
            }), "Text")
            local valueScale = Instance.new("UIScale")
            valueScale.Parent = valueBox
            local function fmt(v) return tostring(math.floor(v * 10000 + 0.5) / 10000) end
            local o = {}
            local function set(v, silent)
                v = tonumber(v) or value
                v = min + math.floor((math.clamp(v, min, max) - min) / step + 0.5) * step
                v = math.floor(math.clamp(v, min, max) * 10000 + 0.5) / 10000
                local changed = v ~= value
                value = v
                valueBox.Text = fmt(v)
                SetFlag(flag, v)
                if changed then
                    valueScale.Scale = 1.18
                    TweenService:Create(valueScale, TweenInfo.new(0.2, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Scale = 1}):Play()
                end
                if not silent then for _, cb in ipairs(callbacks) do task.spawn(cb, v) end end
            end
            local function holdRepeat(button, delta)
                local token = 0
                button.InputBegan:Connect(function(input)
                    if not IsPointer(input) then return end
                    token += 1
                    local my = token
                    set(value + delta)
                    task.delay(0.4, function()
                        while my == token and button.Parent do
                            set(value + delta)
                            task.wait(0.07)
                        end
                    end)
                end)
                button.InputEnded:Connect(function(input) if IsPointer(input) then token += 1 end end)
                button.MouseLeave:Connect(function() token += 1 end)
            end
            holdRepeat(minus, -step)
            holdRepeat(plus, step)
            valueBox.FocusLost:Connect(function() set(valueBox.Text) end)
            set(value, true)
            for _, cb in ipairs(callbacks) do task.spawn(cb, value) end
            function o:Get() return value end
            function o:Set(a, b)
                if type(a) == "string" and type(b) == "string" then label:SetTitle(a); label:SetDesc(b)
                elseif type(a) == "function" then callbacks = {a}
                else set(a) end
            end
            function o:SetValue(v) set(v) end
            function o:SetMin(v) min = tonumber(v) or min; set(value) end
            function o:SetMax(v) max = tonumber(v) or max; set(value) end
            function o:SetStep(v) step = tonumber(v) or step; set(value) end
            function o:Callback(fn) if type(fn) == "function" then table.insert(callbacks, fn); fn(value) end end
            function o:Visible(v) Funcs:ToggleVisible(frame, v) end
            function o:Destroy() frame:Destroy() end
            return o
        end

        -- Checkbox: caixinha de marcar
        function tab:AddCheckbox(cfg)
            cfg = cfg or {}
            local title = cfg.Name or cfg.Title or cfg[1] or "Checkbox"
            local flag = cfg.Flag
            local value = cfg.Default == true
            if flag and type(Flags[flag]) == "boolean" then value = Flags[flag] end
            local callbacks = {}
            if type(cfg.Callback) == "function" then table.insert(callbacks, cfg.Callback) end
            local frame, label = ButtonFrame(tab.Cont, title, cfg.Desc or cfg.Description or "", UDim2.new(1, -40))
            local box = InsertTheme(Create("Frame", frame, {
                Size = UDim2.fromOffset(18, 18), Position = UDim2.new(1, -12, 0.5, 0), AnchorPoint = Vector2.new(1, 0.5),
                BackgroundColor3 = Theme["Color Theme"], BackgroundTransparency = 1, ZIndex = (frame.ZIndex or 1) + 1
            }), "Theme")
            Make("Corner", box, UDim.new(0, 5))
            local boxStroke = Instance.new("UIStroke")
            boxStroke.Color = Theme["Color Theme"]
            boxStroke.Thickness = 1.6
            boxStroke.Parent = box
            local check = Create("ImageLabel", box, {
                Size = UDim2.fromScale(0.8, 0.8), Position = UDim2.fromScale(0.5, 0.5), AnchorPoint = Vector2.new(0.5, 0.5),
                BackgroundTransparency = 1, Image = redzlib.Icons.check, ImageColor3 = Color3.new(1, 1, 1), ImageTransparency = 1, ZIndex = box.ZIndex + 1
            })
            local pop = Instance.new("UIScale")
            pop.Parent = box
            local o = {}
            local function set(v, silent)
                value = v and true or false
                SetFlag(flag, value)
                boxStroke.Color = Theme["Color Theme"]
                CreateTween({box, "BackgroundTransparency", value and 0 or 1, 0.18})
                CreateTween({check, "ImageTransparency", value and 0 or 1, 0.18})
                pop.Scale = 0.8
                TweenService:Create(pop, TweenInfo.new(0.25, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Scale = 1}):Play()
                if not silent then for _, cb in ipairs(callbacks) do task.spawn(cb, value) end end
            end
            frame.Activated:Connect(function() set(not value) end)
            set(value, true)
            for _, cb in ipairs(callbacks) do task.spawn(cb, value) end
            function o:Get() return value end
            function o:Set(a, b)
                if type(a) == "string" and type(b) == "string" then label:SetTitle(a); label:SetDesc(b)
                elseif type(a) == "string" then label:SetTitle(a)
                elseif type(a) == "function" then callbacks = {a}
                else set(a) end
            end
            function o:SetValue(v) set(v) end
            function o:Toggle() set(not value) end
            function o:Callback(fn) if type(fn) == "function" then table.insert(callbacks, fn); fn(value) end end
            function o:Visible(v) Funcs:ToggleVisible(frame, v) end
            function o:Destroy() frame:Destroy() end
            return o
        end

        -- HoldButton: segure para confirmar (bom para ações perigosas)
        function tab:AddHoldButton(cfg)
            cfg = cfg or {}
            local title = cfg.Name or cfg.Title or cfg[1] or "Segure"
            local holdTime = tonumber(cfg.HoldTime) or 1.2
            local callback = cfg.Callback or cfg[2]
            local frame, label = ButtonFrame(tab.Cont, title, cfg.Desc or cfg.Description or "Segure para confirmar", UDim2.new(1, -40))
            for _, d in ipairs(frame:GetDescendants()) do if d:IsA("TextLabel") then d.ZIndex = (frame.ZIndex or 1) + 3 end end
            local fill = InsertTheme(Create("Frame", frame, {
                Name = "LyraHoldFill", Size = UDim2.new(0, 0, 1, 0), BackgroundColor3 = Theme["Color Theme"], BackgroundTransparency = 0.55,
                BorderSizePixel = 0, ZIndex = (frame.ZIndex or 1) + 1
            }), "Theme")
            Make("Corner", fill, UDim.new(0, 12))
            local icon = Create("ImageLabel", frame, {
                Size = UDim2.fromOffset(14, 14), Position = UDim2.new(1, -12, 0.5, 0), AnchorPoint = Vector2.new(1, 0.5),
                BackgroundTransparency = 1, Image = redzlib.Icons.power, ImageColor3 = Theme["Color Text"], ZIndex = (frame.ZIndex or 1) + 3
            })
            local token, tween = 0, nil
            local function cancel()
                token += 1
                if tween then tween:Cancel() end
                tween = TweenService:Create(fill, TweenInfo.new(0.2, Enum.EasingStyle.Quad), {Size = UDim2.new(0, 0, 1, 0)})
                tween:Play()
            end
            frame.InputBegan:Connect(function(input)
                if not IsPointer(input) then return end
                token += 1
                local my = token
                if tween then tween:Cancel() end
                tween = TweenService:Create(fill, TweenInfo.new(holdTime, Enum.EasingStyle.Linear), {Size = UDim2.new(1, 0, 1, 0)})
                tween:Play()
                task.delay(holdTime, function()
                    if my ~= token then return end
                    icon.Image = redzlib.Icons.check
                    CreateTween({fill, "BackgroundTransparency", 0.2, 0.1})
                    if type(callback) == "function" then task.spawn(callback) end
                    task.delay(0.6, function()
                        icon.Image = redzlib.Icons.power
                        fill.BackgroundTransparency = 0.55
                        cancel()
                    end)
                end)
            end)
            frame.InputEnded:Connect(function(input) if IsPointer(input) then cancel() end end)
            frame.MouseLeave:Connect(cancel)
            local o = {}
            function o:Set(a, b)
                if type(a) == "string" and type(b) == "string" then label:SetTitle(a); label:SetDesc(b)
                elseif type(a) == "string" then label:SetTitle(a)
                elseif type(a) == "function" then callback = a end
            end
            function o:SetHoldTime(t) holdTime = tonumber(t) or holdTime end
            function o:Visible(v) Funcs:ToggleVisible(frame, v) end
            function o:Destroy() frame:Destroy() end
            return o
        end

        -- CopyBox: mostra um texto (link, código, ID) com botão de copiar
        function tab:AddCopyBox(cfg)
            cfg = type(cfg) == "table" and cfg or {Text = cfg}
            local title = cfg.Name or cfg.Title or cfg[1] or "Copiar"
            local text = tostring(cfg.Text or cfg.Value or cfg[2] or "")
            local frame, label = ButtonFrame(tab.Cont, title, cfg.Desc or cfg.Description or "", UDim2.new(1, -170))
            local box = Create("Frame", frame, {
                Size = UDim2.fromOffset(150, 22), Position = UDim2.new(1, -10, 0.5, 0), AnchorPoint = Vector2.new(1, 0.5),
                BackgroundColor3 = Theme["Color Element"], BackgroundTransparency = 0.1, ZIndex = (frame.ZIndex or 1) + 1
            })
            Make("Corner", box, UDim.new(0, 8))
            Make("Stroke", box, {Color = Theme["Color Element Stroke"]})
            local valueLabel = Create("TextLabel", box, {
                Size = UDim2.new(1, -30, 1, 0), Position = UDim2.fromOffset(8, 0), BackgroundTransparency = 1, Text = text,
                TextColor3 = Theme["Color Dark Text"], Font = Enum.Font.Code, TextSize = 9, TextXAlignment = "Left",
                TextTruncate = "AtEnd", ZIndex = box.ZIndex + 1
            })
            local icon = Create("ImageLabel", box, {
                Size = UDim2.fromOffset(12, 12), Position = UDim2.new(1, -8, 0.5, 0), AnchorPoint = Vector2.new(1, 0.5),
                BackgroundTransparency = 1, Image = redzlib.Icons.copy, ImageColor3 = Theme["Color Text"], ZIndex = box.ZIndex + 1
            })
            frame.Activated:Connect(function()
                if type(setclipboard) == "function" then pcall(setclipboard, text) end
                icon.Image = redzlib.Icons.check
                icon.ImageColor3 = Color3.fromRGB(90, 230, 120)
                if type(cfg.Callback) == "function" then task.spawn(cfg.Callback, text) end
                task.delay(1.2, function() icon.Image = redzlib.Icons.copy; icon.ImageColor3 = Theme["Color Text"] end)
            end)
            local o = {}
            function o:Set(v) text = tostring(v or ""); valueLabel.Text = text end
            o.SetText = o.Set
            function o:Get() return text end
            function o:Visible(v) Funcs:ToggleVisible(frame, v) end
            function o:Destroy() frame:Destroy() end
            return o
        end

        -- Spacer: espaço vazio
        function tab:AddSpacer(height)
            local f = Create("Frame", tab.Cont, {Name = "Option", Size = UDim2.new(1, 0, 0, tonumber(height) or 8), BackgroundTransparency = 1})
            local o = {}
            function o:SetHeight(h) f.Size = UDim2.new(1, 0, 0, tonumber(h) or 8) end
            function o:Visible(v) Funcs:ToggleVisible(f, v) end
            function o:Destroy() f:Destroy() end
            return o
        end

        function tab:SetIcon(icon)
            local img = redzlib:GetIcon(icon)
            if I.Icon and type(img) == "string" then I.Icon.Image = img end
        end

        function tab:AddCards(cfg) return Plus.AddCards(win, tab, cfg) end

        -- envolve todas as funções Add* para ganharem as funções novas
        local keys = {}
        for k, v in pairs(tab) do
            if type(k) == "string" and k:sub(1, 3) == "Add" and type(v) == "function" and k ~= "AddGroup" and k ~= "AddConfigSection" and k ~= "AddCards" then
                table.insert(keys, k)
            end
        end
        for _, k in ipairs(keys) do tab[k] = WrapAdd(win, tab, k, tab[k]) end

        local oldDestroy = tab.Destroy
        function tab:Destroy()
            for i = #Registry, 1, -1 do
                if Registry[i].Tab == tab then Plus.Unregister(Registry[i]) end
            end
            local idx = table.find(W.Tabs, tab)
            if idx then table.remove(W.Tabs, idx) end
            return oldDestroy(self)
        end
    end

    -- ============================== BUSCA ==============================
    function Plus.Search(win, query)
        query = tostring(query or ""):lower()
        local results = {}
        for _, tab in ipairs(win._Plus.Tabs) do
            local tname = tostring(tab.Name or "")
            if query ~= "" and tname:lower():find(query, 1, true) then
                table.insert(results, {Title = tname, Tab = tname, Kind = T("Tab"), Jump = function() Plus.OpenWindow(win); tab:Enable() end})
            end
        end
        for _, e in ipairs(Registry) do
            if e.Window == win and e.Frame and e.Frame.Parent and e.Frame.Visible and e.Kind ~= "Section" then
                local shown = e.TitleLabel and e.TitleLabel.Text or e.Title
                local hay = (tostring(shown) .. " " .. tostring(e.Title) .. " " .. tostring(e.Desc) .. " " .. tostring(e.Tab and e.Tab.Name or "")):lower()
                if query == "" or hay:find(query, 1, true) then
                    table.insert(results, {Title = shown, Tab = e.Tab and e.Tab.Name or "", Kind = e.Kind, Object = e.Object, Jump = function() Plus.Jump(e) end})
                end
            end
        end
        return results
    end

    function Plus.OpenSearch(win)
        local I = win._Internal
        local main = I.MainFrame
        if main:FindFirstChild("LyraSearch") then return end
        Plus.OpenWindow(win)
        local J = redzlib:NewJanitor()
        local overlay = Create("TextButton", main, {
            Name = "LyraSearch", Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.fromRGB(4, 2, 8), BackgroundTransparency = 1,
            Text = "", AutoButtonColor = false, ZIndex = 200
        })
        Make("Corner", overlay, UDim.new(0, 16))
        J:Add(overlay)
        local panel = Create("TextButton", overlay, {
            Size = UDim2.new(1, -60, 1, -60), Position = UDim2.new(0.5, 0, 0, 36), AnchorPoint = Vector2.new(0.5, 0),
            BackgroundColor3 = Theme["Color Hub 2"], BackgroundTransparency = 0.02, Text = "", AutoButtonColor = false, ZIndex = 201
        })
        Make("Corner", panel, UDim.new(0, 12))
        Make("Stroke", panel)
        PopIn(panel)
        local boxHolder = Create("Frame", panel, {
            Size = UDim2.new(1, -20, 0, 28), Position = UDim2.fromOffset(10, 10), BackgroundColor3 = Theme["Color Element"], ZIndex = 202
        })
        Make("Corner", boxHolder, UDim.new(0, 8))
        Make("Stroke", boxHolder, {Color = Theme["Color Theme"], Thickness = 1.2})
        Create("ImageLabel", boxHolder, {
            Size = UDim2.fromOffset(13, 13), Position = UDim2.new(0, 9, 0.5, 0), AnchorPoint = Vector2.new(0, 0.5),
            BackgroundTransparency = 1, Image = redzlib.Icons.search, ImageColor3 = Theme["Color Dark Text"], ZIndex = 203
        })
        local box = Create("TextBox", boxHolder, {
            Size = UDim2.new(1, -60, 1, 0), Position = UDim2.fromOffset(28, 0), BackgroundTransparency = 1, Text = "",
            PlaceholderText = T("Search"), PlaceholderColor3 = Theme["Color Dark Text"], TextColor3 = Theme["Color Text"],
            Font = Enum.Font.Gotham, TextSize = 11, TextXAlignment = "Left", ClearTextOnFocus = false, ZIndex = 203
        })
        local count = Create("TextLabel", boxHolder, {
            Size = UDim2.fromOffset(40, 28), Position = UDim2.new(1, -8, 0, 0), AnchorPoint = Vector2.new(1, 0), BackgroundTransparency = 1,
            Text = "", TextColor3 = Theme["Color Dark Text"], Font = Enum.Font.GothamBold, TextSize = 9, TextXAlignment = "Right", ZIndex = 203
        })
        local list = Create("ScrollingFrame", panel, {
            Size = UDim2.new(1, -20, 1, -54), Position = UDim2.fromOffset(10, 46), BackgroundTransparency = 1, BorderSizePixel = 0,
            ScrollBarThickness = 3, ScrollBarImageColor3 = Theme["Color Theme"], CanvasSize = UDim2.new(), AutomaticCanvasSize = "Y", ZIndex = 202
        }, {Create("UIListLayout", {Padding = UDim.new(0, 4), SortOrder = "LayoutOrder"})})

        local function close()
            CreateTween({overlay, "BackgroundTransparency", 1, 0.12})
            J:Cleanup()
        end
        local function render()
            for _, c in ipairs(list:GetChildren()) do if c:IsA("GuiObject") then c:Destroy() end end
            local results = Plus.Search(win, box.Text)
            count.Text = tostring(#results)
            if #results == 0 then
                Create("TextLabel", list, {
                    Size = UDim2.new(1, 0, 0, 40), BackgroundTransparency = 1, Text = T("NoResults"), TextColor3 = Theme["Color Dark Text"],
                    Font = Enum.Font.Gotham, TextSize = 11, ZIndex = 203
                })
                return
            end
            for i = 1, math.min(#results, 60) do
                local r = results[i]
                local row = Create("TextButton", list, {
                    Size = UDim2.new(1, -6, 0, 32), BackgroundColor3 = Theme["Color Element"], BackgroundTransparency = 0.35,
                    Text = "", AutoButtonColor = false, LayoutOrder = i, ZIndex = 203
                })
                Make("Corner", row, UDim.new(0, 8))
                Create("TextLabel", row, {
                    Size = UDim2.new(1, -90, 0, 16), Position = UDim2.fromOffset(10, 3), BackgroundTransparency = 1, Text = tostring(r.Title),
                    TextColor3 = Theme["Color Text"], Font = Enum.Font.GothamBold, TextSize = 10, TextXAlignment = "Left",
                    TextTruncate = "AtEnd", RichText = true, ZIndex = 204
                })
                Create("TextLabel", row, {
                    Size = UDim2.new(1, -90, 0, 12), Position = UDim2.fromOffset(10, 17), BackgroundTransparency = 1, Text = tostring(r.Tab),
                    TextColor3 = Theme["Color Dark Text"], Font = Enum.Font.Gotham, TextSize = 8, TextXAlignment = "Left", TextTruncate = "AtEnd", ZIndex = 204
                })
                local tag = Create("TextLabel", row, {
                    Size = UDim2.fromOffset(0, 16), AutomaticSize = "X", Position = UDim2.new(1, -8, 0.5, 0), AnchorPoint = Vector2.new(1, 0.5),
                    BackgroundColor3 = Theme["Color Theme"], BackgroundTransparency = 0.6, Text = tostring(r.Kind), TextColor3 = Theme["Color Text"],
                    Font = Enum.Font.GothamBold, TextSize = 8, ZIndex = 204
                }, {Create("UIPadding", {PaddingLeft = UDim.new(0, 6), PaddingRight = UDim.new(0, 6)})})
                Make("Corner", tag, UDim.new(0, 5))
                row.MouseEnter:Connect(function() CreateTween({row, "BackgroundTransparency", 0.05, 0.12}) end)
                row.MouseLeave:Connect(function() CreateTween({row, "BackgroundTransparency", 0.35, 0.12}) end)
                row.Activated:Connect(function() close(); r.Jump() end)
            end
        end
        J:Add(box:GetPropertyChangedSignal("Text"):Connect(render))
        J:Add(box.FocusLost:Connect(function(enter)
            if enter then
                local first = Plus.Search(win, box.Text)[1]
                if first then close(); first.Jump() end
            end
        end))
        J:Add(UserInputService.InputBegan:Connect(function(input)
            if input.KeyCode == Enum.KeyCode.Escape then close() end
        end))
        overlay.Activated:Connect(close)
        CreateTween({overlay, "BackgroundTransparency", 0.35, 0.15})
        render()
        task.defer(function() if box.Parent then box:CaptureFocus() end end)
    end

    -- ============================ FAVORITOS (ABA) ============================
    function Plus.BuildFavoritesTab(win)
        if win._Plus.FavTab then return end
        local tab = win:MakeTab({T("Favorites"), "star"})
        win._Plus.FavTab = tab
        if tab._Internal then win._StudioGroup(tab._Internal.Button, 1000) end -- sempre por último (abaixo do Lyra Studio)
        local building = false
        local function rebuild()
            if building then return end
            building = true
            task.defer(function()
                building = false
                if not tab.Cont or not tab.Cont.Parent and not tab._Internal.Button.Parent then return end
                Plus.NoDecorate += 1
                pcall(function()
                    for _, c in ipairs(tab.Cont:GetChildren()) do if c:IsA("GuiObject") then c:Destroy() end end
                    local count = 0
                    local D = win._Plus.Drag
                    for _, item in ipairs(D and D.List or {}) do
                        if item.Fav then
                            count += 1
                            tab:AddButton({Name = item.Tab._Internal.Label.Text, Desc = T("Tab"), Callback = function() item.Tab:Enable() end})
                        end
                    end
                    for _, e in ipairs(Registry) do
                        if e.Window == win and Save.Favorites[e.Key] and e.Frame and e.Frame.Parent then
                            count += 1
                            local shown = e.TitleLabel and e.TitleLabel.Text or e.Title
                            tab:AddButton({Name = shown, Desc = (e.Tab and e.Tab.Name or "") .. "  •  " .. e.Kind, Callback = function() Plus.Jump(e) end})
                        end
                    end
                    if count == 0 then tab:AddParagraph({T("Favorites"), T("NoFavorites")}) end
                    win:SetBadge(tab, count > 0 and count or nil)
                end)
                Plus.NoDecorate -= 1
            end)
        end
        table.insert(Plus.FavListeners, rebuild)
        rebuild()
    end



    -- ============================ APOIO: DEDO NA TELA ============================
    -- Uma conexão só guarda onde o dedo/mouse está. Quem precisa de "segurar" lê daqui.
    local Pointer = {Pos = Vector2.new(0, 0), Down = false, Token = 0}
    local function flat(p) return Vector2.new(p.X, p.Y) end
    Global:Add(UserInputService.InputBegan:Connect(function(input)
        if not IsPointer(input) then return end
        Pointer.Pos, Pointer.Down, Pointer.Input = flat(input.Position), true, input
        Pointer.Token = Pointer.Token + 1
    end))
    Global:Add(UserInputService.InputChanged:Connect(function(input)
        if not Pointer.Down then return end
        if input == Pointer.Input or input.UserInputType == Enum.UserInputType.MouseMovement then Pointer.Pos = flat(input.Position) end
    end))
    Global:Add(UserInputService.InputEnded:Connect(function(input)
        if not Pointer.Down or not IsPointer(input) then return end
        if input ~= Pointer.Input and input.UserInputType == Enum.UserInputType.Touch then return end -- outro dedo
        Pointer.Down = false
        Pointer.Token = Pointer.Token + 1
        if Pointer.OnUp then local fn = Pointer.OnUp; Pointer.OnUp = nil; fn() end
    end))
    -- chama fn se o dedo ficar parado em cima por "time" segundos
    local function OnHold(gui, time, fn)
        return gui.InputBegan:Connect(function(input)
            if not IsPointer(input) then return end
            local start = flat(input.Position)
            task.defer(function() -- o UserInputService pode avisar depois do botão
                local token = Pointer.Token
                task.delay(time, function()
                    if Pointer.Down and Pointer.Token == token and (Pointer.Pos - start).Magnitude < 10 and gui.Parent then fn(start) end
                end)
            end)
        end)
    end
    -- posição na tela -> posição dentro do ScreenGui (desconta barra do Roblox e escala)
    local function ToLocal(p)
        local o, k = ScreenGui.AbsolutePosition, GuiScale()
        return Vector2.new((p.X - o.X) / k, (p.Y - o.Y) / k)
    end
    local function ViewSize() return ScreenGui.AbsoluteSize / GuiScale() end
    -- escala de uma peça dentro da página agora, contando o hub abrindo e o Zoom da troca de aba
    local function PageScale(win, inst)
        local k = GuiScale()
        local intro, zoom = win._Internal.IntroScale, redzlib._PageZoom
        if intro then k = k * intro.Scale end
        if zoom and zoom.Parent and (inst == zoom.Parent or inst:IsDescendantOf(zoom.Parent)) then k = k * zoom.Scale end
        return math.max(k, 0.01)
    end

    -- ============================== ARRASTAR ABAS ==============================
    -- Pega na mãozinha da aba e arrasta. Lyra Studio e Favoritos ficam fixos no fim.
    -- A ordem fica salva pelo nome da aba.
    function Plus.SetupTabDrag(win)
        local I = win._Internal
        local scroll = I.MainScroll
        local D = {List = {}}
        win._Plus.Drag = D
        Save.TabOrder = type(Save.TabOrder) == "table" and Save.TabOrder or {}
        local rootKey = RootFolder()
        local rank, seen, last = {}, {}, 0
        for i, name in ipairs(type(Save.TabOrder[rootKey]) == "table" and Save.TabOrder[rootKey] or {}) do rank[name] = rank[name] or i * 1000 end

        local function renumber()
            table.sort(D.List, function(a, b) if a.Order ~= b.Order then return a.Order < b.Order end return a.Created < b.Created end)
            for i, item in ipairs(D.List) do item.Button.LayoutOrder = i end
        end
        local function removeButton(button)
            for i, item in ipairs(D.List) do
                if item.Button == button then
                    table.remove(D.List, i)
                    if item.Hold then item.Hold:Disconnect() end
                    local grip = button:FindFirstChild("LyraGrip")
                    if grip then grip:Destroy() end
                    if item.LabelSize and item.Tab._Internal.Label.Parent then item.Tab._Internal.Label.Size = item.LabelSize end
                    return
                end
            end
        end
        win._OnFixedTab = removeButton

        local OPEN, CLOSED = redzlib.Icons.hand, redzlib.Icons.grab
        local function drag(item, input)
            local button = item.Button
            if D.Active or not button.Parent or not button.Visible then return end
            local touch = input.UserInputType == Enum.UserInputType.Touch
            local started = os.clock()
            local first = Pointer.Pos
            local moved = false
            D.Active = item
            local k = GuiScale()
            local size = button.AbsoluteSize / k
            local from = ToLocal(button.AbsolutePosition)
            local grab = ToLocal(Pointer.Pos) - from

            -- lugar vazio na lista
            local hole = Create("Frame", scroll, {
                Name = "LyraTabHole", Size = button.Size, LayoutOrder = button.LayoutOrder, BorderSizePixel = 0,
                BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 0.94
            })
            Make("Corner", hole, UDim.new(0, 12))
            Create("UIStroke", hole, {Color = Color3.new(1, 1, 1), Transparency = 0.6, Thickness = 1.2})
            -- cópia que anda com o dedo
            local ghost = button:Clone()
            ghost.Name = "LyraTabGhost"
            ghost.Active = false
            for _, d in ipairs(ghost:GetDescendants()) do
                if d:IsA("UIScale") then d.Scale = 1 elseif d:IsA("GuiObject") then d.ZIndex = d.ZIndex + 60 end
            end
            ghost.ZIndex = ghost.ZIndex + 60
            ghost.BackgroundTransparency = 0.04
            ghost.Size = UDim2.fromOffset(size.X, size.Y)
            ghost.Position = UDim2.fromOffset(from.X, from.Y)
            local edge = ghost:FindFirstChild("LyraTwoTone")
            if edge then edge.Enabled, edge.Thickness, edge.Transparency = not ghost:FindFirstChild("LyraLiquidGlass"), 2, 0 end
            -- solta da lista: texto aceso e sombra embaixo
            ghost.ClipsDescendants = false
            for _, d in ipairs(ghost:GetChildren()) do
                if d:IsA("TextLabel") then d.TextTransparency = 0 elseif d:IsA("ImageLabel") then d.ImageTransparency = 0 end
            end
            local hand = ghost:FindFirstChild("Hand", true) -- a mão fecha: "peguei"
            if hand then
                hand.Image, hand.ImageTransparency, hand.Size = CLOSED, 0, UDim2.fromOffset(11, 11)
                TweenService:Create(hand, TweenInfo.new(0.22, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Size = UDim2.fromOffset(16, 16)}):Play()
            end
            local shadow = Create("Frame", ghost, {
                Name = "Shadow", Size = UDim2.new(1, 12, 1, 12), Position = UDim2.fromOffset(-6, -3), BackgroundColor3 = Color3.new(0, 0, 0),
                BackgroundTransparency = 0.55, BorderSizePixel = 0, ZIndex = ghost.ZIndex - 1, Active = false
            })
            Make("Corner", shadow, UDim.new(0, 17))
            ghost.Parent = ScreenGui
            button.Visible = false
            scroll.ScrollingEnabled = false
            TweenService:Create(ghost, TweenInfo.new(0.16, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Size = UDim2.fromOffset(size.X + 10, size.Y + 4)}):Play()

            local x, y = from.X, from.Y
            local loop, ended, finish
            -- soltou o dedo: escuta direto o toque que pegou a mãozinha (outro dedo na tela não atrapalha)
            ended = UserInputService.InputEnded:Connect(function(other)
                if other == input or not touch and other.UserInputType == input.UserInputType then finish() end
            end)
            loop = RunService.RenderStepped:Connect(function(dt)
                if not ghost.Parent or not scroll.Parent then -- fechou o hub no meio
                    loop:Disconnect(); ended:Disconnect(); ghost:Destroy()
                    D.Active = nil
                    return
                end
                local state = input.UserInputState
                if state == Enum.UserInputState.End or state == Enum.UserInputState.Cancel then finish() return end
                local finger = touch and flat(input.Position) or Pointer.Pos
                if (finger - first).Magnitude > 6 then moved = true end
                local p = ToLocal(finger)
                local ease = 1 - math.exp(-30 * math.min(dt, 0.1))
                x = x + (from.X + math.clamp(p.X - grab.X - from.X, -14, 26) - 5 - x) * ease
                y = y + (p.Y - grab.Y - 2 - y) * ease
                ghost.Position = UDim2.fromOffset(x, y)
                -- encostou na ponta da lista: ela anda sozinha
                local top = ToLocal(scroll.AbsolutePosition).Y
                local bottom = top + scroll.AbsoluteSize.Y / k
                local push = p.Y < top + 26 and -1 or p.Y > bottom - 26 and 1 or 0
                if push ~= 0 then scroll.CanvasPosition = scroll.CanvasPosition + Vector2.new(0, push * 260 * k * dt) end
                -- em que lugar a aba cairia (abas escondidas não contam, mas guardam o lugar delas)
                local index, place = 1, 0
                for _, other in ipairs(D.List) do
                    if other ~= item then
                        place = place + 1
                        local b = other.Button
                        if b.Visible and finger.Y > b.AbsolutePosition.Y + b.AbsoluteSize.Y / 2 then index = place + 1 end
                    end
                end
                if moved and index ~= D.Index then
                    D.Index = index
                    local n = 0
                    for _, other in ipairs(D.List) do
                        if other ~= item then
                            n = n + 1
                            if n == index then n = n + 1 end
                            other.Button.LayoutOrder = n
                        end
                    end
                    hole.LayoutOrder = index
                end
            end)

            local over = false
            finish = function()
                if over then return end
                over = true
                loop:Disconnect()
                ended:Disconnect()
                if not scroll.Parent then ghost:Destroy(); D.Active = nil return end
                local index = D.Index
                D.Index = nil
                if index then
                    table.remove(D.List, table.find(D.List, item))
                    table.insert(D.List, math.clamp(index, 1, #D.List + 1), item)
                    local names = {}
                    for i, other in ipairs(D.List) do other.Order = i * 1000; names[i] = other.Name end
                    Save.TabOrder[rootKey] = names
                    Persist()
                elseif not moved and os.clock() - started < 0.35 then
                    task.delay(0.19, function() if button.Parent then item.Tab:Enable() end end) -- só tocou na mãozinha: abre a aba
                end
                local to = ToLocal(hole.AbsolutePosition)
                TweenService:Create(ghost, TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    Position = UDim2.fromOffset(to.X, to.Y), Size = UDim2.fromOffset(size.X, size.Y)
                }):Play()
                task.delay(0.18, function()
                    renumber()
                    button.Visible = true
                    hole:Destroy()
                    ghost:Destroy()
                    if scroll.Parent then scroll.ScrollingEnabled = true end
                    D.Active = nil
                end)
            end
        end

        function D.Add(tab)
            local button = tab._Internal.Button
            if not button or button:GetAttribute("LyraFixedTab") or Settings.TabDrag == false then return end
            local name = tostring(tab.Name or "?")
            seen[name] = (seen[name] or 0) + 1
            if seen[name] > 1 then name = name .. "#" .. seen[name] end
            last = rank[name] or (last + 1) -- aba nova entra logo depois da que veio antes dela
            D.Born = (D.Born or 0) + 1
            local stars = type(Save.FavTabs[rootKey]) == "table" and Save.FavTabs[rootKey] or {}
            local item = {Button = button, Tab = tab, Name = name, Order = last, Created = D.Born, Fav = table.find(stars, name) ~= nil or nil}
            table.insert(D.List, item)
            -- mãozinha: encostou nela, a aba já vem junto. No resto da aba o toque só abre e a lista rola normal.
            local grip = Create("ImageButton", button, {
                Name = "LyraGrip", Size = UDim2.new(0, 32, 1, 0), Position = UDim2.fromScale(1, 0), AnchorPoint = Vector2.new(1, 0),
                BackgroundTransparency = 1, Image = "", AutoButtonColor = false, Active = true, ZIndex = button.ZIndex + 4
            })
            InsertTheme(Create("ImageLabel", grip, {
                Name = "Hand", Size = UDim2.fromOffset(13, 13), Position = UDim2.new(0.5, 3, 0.5, 0), AnchorPoint = Vector2.new(0.5, 0.5),
                BackgroundTransparency = 1, Image = OPEN, ImageColor3 = Theme["Color Text"], ImageTransparency = 0.4,
                ScaleType = Enum.ScaleType.Fit, ZIndex = button.ZIndex + 5
            }), "Text")
            local label = tab._Internal.Label
            if label then -- nome comprido termina antes da mãozinha
                item.LabelSize = label.Size
                label.Size = UDim2.new(1, label.Size.X.Offset - 22, 1, 0)
            end
            item.Hold = grip.InputBegan:Connect(function(input)
                if not IsPointer(input) or Settings.TabDrag == false or D.Active then return end
                scroll.ScrollingEnabled = false -- a lista fica parada enquanto o dedo está na mãozinha
                Pointer.Pos, Pointer.Down, Pointer.Input = flat(input.Position), true, input
                local ok, err = pcall(drag, item, input)
                if not ok then
                    warn("[Lyra Plus] arrastar: " .. tostring(err))
                    D.Active = nil
                end
                if not D.Active then scroll.ScrollingEnabled = true end
            end)
            button.Destroying:Connect(function() removeButton(button) end)
            renumber()
        end
        -- aba favorita: ganha a estrelinha e vai para o começo da lista
        Save.FavTabs = type(Save.FavTabs) == "table" and Save.FavTabs or {}
        function D.Find(tab)
            for i, item in ipairs(D.List) do if item.Tab == tab then return item, i end end
        end
        function D.IsFavorite(tab)
            local item = D.Find(tab)
            return item ~= nil and item.Fav == true
        end
        function D.SetFavorite(tab, value)
            local item, at = D.Find(tab)
            if not item or D.Active or (item.Fav == true) == (value == true) then return end
            item.Fav = value == true or nil
            table.remove(D.List, at)
            local place = 1
            if item.Fav then
                while D.List[place] and D.List[place].Fav do place = place + 1 end
            else -- deixou de ser favorita: volta para perto de onde nasceu
                while D.List[place] and (D.List[place].Fav or D.List[place].Created < item.Created) do place = place + 1 end
            end
            table.insert(D.List, place, item)
            local names, stars = {}, {}
            for i, other in ipairs(D.List) do
                other.Order = i * 1000
                names[i] = other.Name
                if other.Fav then table.insert(stars, other.Name) end
            end
            Save.TabOrder[rootKey] = names
            Save.FavTabs[rootKey] = #stars > 0 and stars or nil
            Persist()
            renumber()
            if win._Plus.DressTab then win._Plus.DressTab(tab) end
            for _, fn in ipairs(Plus.FavListeners) do pcall(fn) end
        end
        function win:FavoriteTab(ref, value)
            local tab = type(ref) == "table" and ref or win:GetTab(ref)
            if tab then D.SetFavorite(tab, value ~= false) end
        end
        function win:ResetTabOrder()
            Save.TabOrder[rootKey] = nil
            Persist()
            for _, item in ipairs(D.List) do item.Order = item.Created end
            renumber()
        end
    end

    -- cápsula de vidro nas duas cores do hub (aba espiada, botão principal)
    local function GlassFill(gui, soft)
        local black = Color3.new(0, 0, 0)
        local left, right = Theme["Color Theme"], Theme["Color Element Stroke"]
        gui.BackgroundColor3 = Color3.new(1, 1, 1)
        return Create("UIGradient", gui, {Name = "LyraWheelFill", Rotation = soft and 20 or 0, Color = soft and ColorSequence.new({
            ColorSequenceKeypoint.new(0, left:Lerp(black, 0.74)), ColorSequenceKeypoint.new(0.55, left:Lerp(black, 0.9)), ColorSequenceKeypoint.new(1, right:Lerp(black, 0.68))
        }) or ColorSequence.new({
            ColorSequenceKeypoint.new(0, left:Lerp(black, 0.06)), ColorSequenceKeypoint.new(0.34, left:Lerp(black, 0.5)),
            ColorSequenceKeypoint.new(0.6, right:Lerp(black, 0.82)), ColorSequenceKeypoint.new(1, right:Lerp(black, 0.05))
        })})
    end

    -- ============================== ESPIAR A ABA ==============================
    -- Segura uma aba fechada: abre uma janelinha com as funções dela, já funcionando,
    -- sem sair da aba em que a pessoa está.
    function Plus.SetupPeek(win)
        local I = win._Internal
        local main = I.MainFrame
        local P = {}
        win._Plus.Peek = P
        local Counted = {Toggle = true, Button = true, Slider = true, Dropdown = true, TextBox = true, Keybind = true, Checkbox = true, ColorPicker = true, Colorpicker = true}

        function P.Close(instant)
            local root, card = P.Root, P.Card
            if not root then return end
            P.Root, P.Card, P.Token = nil, nil, nil
            for _, c in ipairs(P.Conns) do c:Disconnect() end
            if I.MainScroll.Parent then I.MainScroll.ScrollingEnabled = true end
            if instant or not root.Parent or Settings.LiteMode == true then root:Destroy() return end
            root.Active = false
            TweenService:Create(root, TweenInfo.new(0.14), {BackgroundTransparency = 1}):Play()
            local scale = card:FindFirstChild("Pop")
            if scale then TweenService:Create(scale, TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {Scale = 0.86}):Play() end
            task.delay(0.13, function() root:Destroy() end)
        end

        function P.Open(tab)
            P.Close(true)
            local parts = tab._Internal
            local button = parts.Button
            local white, black = Color3.new(1, 1, 1), Color3.new(0, 0, 0)
            local k = GuiScale()
            local W, H = main.AbsoluteSize.X / k, main.AbsoluteSize.Y / k
            local at = (button.AbsolutePosition - main.AbsolutePosition) / k
            local size = button.AbsoluteSize / k
            local middle = at.Y + size.Y / 2

            local list, on = {}, 0
            for _, e in ipairs(Registry) do
                if e.Tab == tab and e.Window == win and Counted[e.Kind] and e.Frame and e.Frame.Parent then table.insert(list, e) end
            end

            local root = Create("TextButton", main, {
                Name = "LyraPeek", Size = UDim2.fromScale(1, 1), BackgroundColor3 = black, BackgroundTransparency = 1, BorderSizePixel = 0, Text = "", AutoButtonColor = false, Active = true, ZIndex = 300
            })
            root:SetAttribute("LyraNoTranslate", true)
            Make("Corner", root, UDim.new(0, 16))
            P.Root, P.Conns = root, {}
            local token = {}
            P.Token = token
            I.MainScroll.ScrollingEnabled = false
            TweenService:Create(root, TweenInfo.new(0.18), {BackgroundTransparency = 0.32}):Play()

            -- a aba continua acesa por cima do escuro
            local held = Create("Frame", root, {Name = "Held", Size = UDim2.fromOffset(size.X + 8, size.Y + 6), Position = UDim2.fromOffset(at.X - 4, at.Y - 3), BorderSizePixel = 0, ZIndex = 301})
            Make("Corner", held, UDim.new(1, 0))
            GlassFill(held)
            redzlib._GlassRim(held)
            local mini = win._Plus.Compact == true
            Create("ImageLabel", held, {
                Name = "Icon", Size = UDim2.fromOffset(15, 15), Position = mini and UDim2.fromScale(0.5, 0.5) or UDim2.new(0, 12, 0.5, 0), AnchorPoint = Vector2.new(mini and 0.5 or 0, 0.5), BackgroundTransparency = 1,
                Image = parts.Icon.Image, ImageColor3 = white, ScaleType = Enum.ScaleType.Fit, ZIndex = 302
            })
            Create("TextLabel", held, {
                Name = "Title", Size = UDim2.new(1, -44, 1, 0), Position = UDim2.fromOffset(33, 0), BackgroundTransparency = 1, Font = Enum.Font.GothamBold, TextSize = 11, TextColor3 = white,
                TextXAlignment = "Left", TextTruncate = "AtEnd", RichText = true, Text = parts.Label.Text, Visible = not mini, ZIndex = 302
            })

            -- janelinha do lado
            local ROW, GAP = 28, 5
            local x = at.X + size.X + 20
            local width = math.min(W - x - 12, 340)
            local rows = math.min(#list, 5)
            local body = math.min(rows * (ROW + GAP), H - 16 - 104)
            local height = 104 + math.max(body, 0)
            local top = math.clamp(middle - height / 2, 8, math.max(H - height - 8, 8))
            local card = Create("TextButton", root, {
                Name = "Card", Size = UDim2.fromOffset(width, height), Position = UDim2.fromOffset(x, middle), AnchorPoint = Vector2.new(0, (middle - top) / height),
                BorderSizePixel = 0, Text = "", AutoButtonColor = false, ZIndex = 304
            })
            P.Card = card
            Make("Corner", card, UDim.new(0, 20))
            GlassFill(card, true)
            redzlib._TwoTone(card, 1.6).Transparency = 0.1
            local arrow = Create("Frame", root, { -- fica meio escondida atrás da janelinha
                Name = "Arrow", Size = UDim2.fromOffset(14, 14), Position = UDim2.fromOffset(x, math.clamp(middle, top + 22, top + height - 22)), AnchorPoint = Vector2.new(0.5, 0.5), Rotation = 45,
                BackgroundColor3 = Theme["Color Theme"], BorderSizePixel = 0, ZIndex = 303
            })
            local pop = Create("UIScale", card, {Name = "Pop", Scale = 0.8})
            TweenService:Create(pop, TweenInfo.new(0.26, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Scale = 1}):Play()

            local badge = Create("Frame", card, {Name = "Badge", Size = UDim2.fromOffset(30, 30), Position = UDim2.fromOffset(13, 11), BackgroundColor3 = Theme["Color Theme"], BorderSizePixel = 0, ZIndex = 305})
            Make("Corner", badge, UDim.new(1, 0))
            Create("ImageLabel", badge, {
                Name = "Icon", Size = UDim2.fromOffset(16, 16), Position = UDim2.fromScale(0.5, 0.5), AnchorPoint = Vector2.new(0.5, 0.5), BackgroundTransparency = 1,
                Image = parts.Icon.Image ~= "" and parts.Icon.Image or redzlib.Icons.star, ImageColor3 = white, ScaleType = Enum.ScaleType.Fit, ZIndex = 306
            })
            Create("TextLabel", card, {
                Name = "Title", Size = UDim2.new(1, -66, 0, 18), Position = UDim2.fromOffset(52, 9), BackgroundTransparency = 1, Font = Enum.Font.GothamBold, TextSize = 15, TextColor3 = white,
                TextXAlignment = "Left", TextTruncate = "AtEnd", RichText = true, Text = parts.Label.Text, ZIndex = 305
            })
            local count = Create("TextLabel", card, {
                Name = "Count", Size = UDim2.new(1, -66, 0, 14), Position = UDim2.fromOffset(52, 27), BackgroundTransparency = 1, Font = Enum.Font.Gotham, TextSize = 11, TextColor3 = white, TextTransparency = 0.3,
                TextXAlignment = "Left", TextTruncate = "AtEnd", Text = "", ZIndex = 305
            })
            local holder = Create("ScrollingFrame", card, {
                Name = "List", Size = UDim2.new(1, -20, 0, math.max(body, 0)), Position = UDim2.fromOffset(10, 50), BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = #list > rows and 2 or 0,
                ScrollBarImageColor3 = white, ScrollBarImageTransparency = 0.5, CanvasSize = UDim2.fromOffset(0, #list * (ROW + GAP)), ScrollingDirection = "Y", ZIndex = 305
            })

            local shown = {}
            local function repaint(animated)
                on = 0
                for _, e in ipairs(list) do if e.Kind == "Toggle" and e.Object:Get() == true then on = on + 1 end end
                local text = #list == 0 and T("PeekEmpty") or #list == 1 and T("PeekOne") or T("PeekCount", #list)
                if on > 0 then text = text .. ", " .. (on == 1 and T("PeekOnOne") or T("PeekOn", on)) end
                count.Text = text
                for _, row in ipairs(shown) do
                    if row.Visual then
                        local value = row.Entry.Object:Get() == true
                        if row.Visual.Active ~= value then row.Visual:Set(value, animated) end
                        row.Title.Font = value and Enum.Font.GothamBold or Enum.Font.Gotham
                        row.Title.TextTransparency = value and 0 or 0.12
                    end
                end
            end
            local function add(i)
                local e = list[i]
                local row = Create("TextButton", holder, {
                    Name = "Row", Size = UDim2.new(1, -6, 0, ROW), Position = UDim2.fromOffset(3, (i - 1) * (ROW + GAP) + 2), BackgroundColor3 = white, BackgroundTransparency = 0.94, BorderSizePixel = 0,
                    Text = "", AutoButtonColor = false, ZIndex = 306
                })
                Make("Corner", row, UDim.new(1, 0))
                redzlib._GlassRim(row)
                local title = Create("TextLabel", row, {
                    Name = "Title", Size = UDim2.new(1, -72, 1, 0), Position = UDim2.fromOffset(13, 0), BackgroundTransparency = 1, Font = Enum.Font.Gotham, TextSize = 11, TextColor3 = white,
                    TextTransparency = 0.12, TextXAlignment = "Left", TextTruncate = "AtEnd", RichText = true, Text = e.TitleLabel and e.TitleLabel.Text or e.Title, ZIndex = 307
                })
                local item = {Entry = e, Title = title}
                if e.Kind == "Toggle" then
                    item.Visual = BuildToggle(row, {Name = e.Title, On = e.Object:Get() == true, Position = UDim2.new(1, -7, 0.5, 0)})
                    for _, d in ipairs(row.ToggleTrack:GetDescendants()) do if d:IsA("GuiObject") then d.ZIndex = d.ZIndex + 307 end end
                    row.ToggleTrack.ZIndex = 307
                else
                    local value = (e.Kind == "Slider" or e.Kind == "Dropdown") and type(e.Object.Get) == "function" and e.Object:Get() or nil
                    if type(value) == "table" then value = value[1] end
                    if type(value) == "string" or type(value) == "number" then
                        Create("TextLabel", row, {
                            Name = "Value", Size = UDim2.new(0, 70, 1, 0), Position = UDim2.new(1, -26, 0, 0), AnchorPoint = Vector2.new(1, 0), BackgroundTransparency = 1, Font = Enum.Font.GothamBold, TextSize = 10,
                            TextColor3 = white, TextTransparency = 0.25, TextXAlignment = "Right", TextTruncate = "AtEnd", Text = tostring(value), ZIndex = 307
                        })
                    end
                    Create("ImageLabel", row, {
                        Name = "Go", Size = UDim2.fromOffset(12, 12), Position = UDim2.new(1, -11, 0.5, 0), AnchorPoint = Vector2.new(1, 0.5), BackgroundTransparency = 1,
                        Image = redzlib.Icons.chevronright, ImageColor3 = white, ImageTransparency = 0.25, ZIndex = 307
                    })
                end
                if e.Locked then title.TextTransparency, row.BackgroundTransparency = 0.6, 1 end
                table.insert(shown, item)
                row.Activated:Connect(function()
                    if P.Token ~= token or e.Locked then return end
                    if e.Kind == "Toggle" then
                        local value = not (e.Object:Get() == true)
                        task.spawn(function() e.Object:Set(value) end)
                        task.delay(0.03, function() if P.Token == token then repaint(true) end end)
                    elseif e.Kind == "Button" and type(e.Object.Press) == "function" then
                        row.BackgroundTransparency = 0.6
                        TweenService:Create(row, TweenInfo.new(0.35), {BackgroundTransparency = 0.94}):Play()
                        task.spawn(function() e.Object:Press() end)
                    else -- slider, lista, texto...: leva até a função
                        P.Close()
                        Plus.Jump(e)
                    end
                end)
            end
            for i = 1, math.min(#list, 7) do add(i) end
            repaint(false)
            if #list > 7 then -- o resto entra aos poucos, sem travar
                task.spawn(function()
                    for i = 8, #list do
                        if i % 3 == 2 then task.wait() end
                        if P.Token ~= token then return end
                        add(i)
                        if i % 9 == 0 or i == #list then repaint(false) end
                    end
                end)
            end

            local D = win._Plus.Drag
            local canFavorite = D and D.Find and D.Find(tab) ~= nil
            local function wide(name, icon, text, px, sx, main_)
                local b = Create("TextButton", card, {
                    Name = name, Size = UDim2.new(sx, canFavorite and -14 or -24, 0, 30), Position = UDim2.new(px, px == 0 and 12 or 2, 1, -42), BorderSizePixel = 0, Text = "", AutoButtonColor = false, ZIndex = 305
                })
                Make("Corner", b, UDim.new(1, 0))
                if main_ then GlassFill(b) else b.BackgroundColor3, b.BackgroundTransparency = white, 0.88 end
                redzlib._GlassRim(b)
                local mid = Create("Frame", b, {Name = "Mid", Size = UDim2.fromScale(0, 1), AutomaticSize = "X", Position = UDim2.fromScale(0.5, 0), AnchorPoint = Vector2.new(0.5, 0), BackgroundTransparency = 1, ZIndex = 306}, {
                    Create("UIListLayout", {FillDirection = "Horizontal", VerticalAlignment = "Center", Padding = UDim.new(0, 7), SortOrder = "LayoutOrder"})
                })
                local pic = Create("ImageLabel", mid, {Name = "Icon", Size = UDim2.fromOffset(14, 14), BackgroundTransparency = 1, Image = icon, ImageColor3 = white, ScaleType = Enum.ScaleType.Fit, LayoutOrder = 1, ZIndex = 306})
                local label = Create("TextLabel", mid, {
                    Name = "Title", Size = UDim2.new(0, 0, 1, 0), AutomaticSize = "X", BackgroundTransparency = 1, Font = Enum.Font.GothamBold, TextSize = 12, TextColor3 = white, Text = text, LayoutOrder = 2, ZIndex = 306
                })
                return b, pic, label
            end
            local open = wide("Open", redzlib.Icons.folder, T("OpenTab"), 0, canFavorite and 0.5 or 1, true)
            open.Activated:Connect(function()
                if P.Token ~= token then return end
                P.Close()
                tab:Enable()
            end)
            if canFavorite then
                local fav, star, text = wide("Favorite", redzlib.Icons.star, "", 0.5, 0.5, false)
                local gold = Color3.fromRGB(255, 205, 90)
                local function paint()
                    local yes = D.IsFavorite(tab)
                    text.Text, star.ImageColor3 = T(yes and "TabFavOn" or "TabFavOff"), yes and gold or white
                end
                paint()
                fav.Activated:Connect(function()
                    if P.Token ~= token then return end
                    D.SetFavorite(tab, not D.IsFavorite(tab))
                    paint()
                    star.Size = UDim2.fromOffset(9, 9)
                    TweenService:Create(star, TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Size = UDim2.fromOffset(14, 14)}):Play()
                end)
            end
            root.Activated:Connect(function() if not win._TabHeld then P.Close() end end)
            table.insert(P.Conns, main:GetPropertyChangedSignal("Visible"):Connect(function() if not main.Visible then P.Close(true) end end))
            table.insert(P.Conns, main:GetPropertyChangedSignal("Size"):Connect(function() P.Close(true) end))
        end

        function P.Hook(tab)
            local button = tab._Internal and tab._Internal.Button
            if not button then return end
            OnHold(button, 0.4, function(at)
                if Settings.TabPeek == false or win._Locked or P.Root or I.IsMinimized() or tab.Cont.Parent then return end -- na aba aberta quem responde é o vidro
                if win._Plus.Drag and win._Plus.Drag.Active then return end
                local grip = button:FindFirstChild("LyraGrip")
                if grip and grip.Visible and at.X >= grip.AbsolutePosition.X then return end
                win._TabHeld = true -- soltar o dedo não abre a aba
                Pointer.OnUp = function() task.delay(0.12, function() win._TabHeld = nil end) end
                local ok, err = pcall(P.Open, tab)
                if not ok then warn("[Lyra Plus] espiar: " .. tostring(err)); P.Close(true) end
            end)
        end
        function win:PeekTab(ref)
            local tab = type(ref) == "table" and ref or win:GetTab(ref)
            if tab and tab._Internal then P.Open(tab) end
        end
        function win:ClosePeek() P.Close() end
        win._Plus.Janitor:Add(function() P.Close(true) end)
    end

    -- ============================== PUXAR DA BEIRADA ==============================
    -- Com o hub fechado aparece um pegador fininho na beirada da tela: puxou, o hub vem junto.
    -- Save.EdgePull: nil = direita, "left" = esquerda, "off" = desligado
    function Plus.SetupEdge(win)
        local I, WJ = win._Internal, win._Plus.Janitor
        local main = I.MainFrame
        local E = {}
        win._Plus.Edge = E
        local white = Color3.new(1, 1, 1)
        local zone = Create("TextButton", ScreenGui, {
            Name = "LyraEdge", Size = UDim2.fromOffset(26, 128), BackgroundTransparency = 1, Text = "", AutoButtonColor = false, Active = true, ZIndex = 900, Visible = false
        })
        E.Zone = zone
        local pill = Create("Frame", zone, {Name = "Pill", Size = UDim2.fromOffset(5, 66), BackgroundColor3 = white, BackgroundTransparency = 0.25, BorderSizePixel = 0, ZIndex = 901})
        pill:SetAttribute("LyraNoXmas", true)
        Make("Corner", pill, UDim.new(1, 0))
        Create("UIStroke", pill, {Color = Color3.new(0, 0, 0), Transparency = 0.7, Thickness = 1, ApplyStrokeMode = "Border"})
        local hint = Create("ImageLabel", zone, {
            Name = "Hint", Size = UDim2.fromOffset(12, 12), BackgroundTransparency = 1, ImageColor3 = white, ImageTransparency = 0.25, AnchorPoint = Vector2.new(0.5, 0.5), ZIndex = 901
        })
        hint:SetAttribute("LyraNoXmas", true)
        local function side() return Save.EdgePull == "left" and -1 or 1 end
        local function refresh()
            local right = side() == 1
            local edge = right and 1 or 0
            zone.AnchorPoint, zone.Position = Vector2.new(edge, 0.5), UDim2.fromScale(edge, 0.42)
            pill.AnchorPoint, pill.Position = Vector2.new(edge, 0.5), UDim2.new(edge, right and -4 or 4, 0.5, 0)
            hint.Image, hint.Position = right and redzlib.Icons.chevronleft or redzlib.Icons.chevronright, UDim2.new(edge, right and -18 or 18, 0.5, 0)
            hint.Visible = Save.EdgeUsed ~= true -- a setinha some depois que a pessoa aprende
            zone.Visible = Save.EdgePull ~= "off" and (E.Active ~= nil or not main.Visible)
        end
        E.Refresh = refresh

        local function pull(input)
            if E.Active or main.Visible or win._Locked or not main.Parent then return end
            local touch = input.UserInputType == Enum.UserInputType.Touch
            local dir = side()
            local view = ViewSize()
            local home = main.Position
            local width = main.Size.X.Offset
            local hx = home.X.Scale * view.X + home.X.Offset
            local out = dir == 1 and view.X - hx + 12 or -(hx + width + 12) -- quanto anda para sair da tela
            local my = {Home = home}
            E.Active = my
            win._Plus.Pulling = true
            if I.IntroScale then I.IntroScale.Scale = 1 end
            -- o pegador anda grudado na beirada do hub
            local function put(dx)
                my.X = dx
                main.Position = home + UDim2.fromOffset(dx, 0)
                if dir == 1 then
                    pill.Position = UDim2.new(1, math.min(hx + dx - 11 - view.X, -4), 0.5, 0)
                else
                    pill.Position = UDim2.new(0, math.max(hx + dx + width + 11, 4), 0.5, 0)
                end
            end
            hint.ImageTransparency = 1
            put(out)
            main.Visible = true
            TweenService:Create(pill, TweenInfo.new(0.18, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Size = UDim2.fromOffset(6, 90), BackgroundTransparency = 0}):Play()

            local start = ToLocal(flat(input.Position)).X
            local finger, speed, moved, began = start, 0, false, os.clock()
            local conns = {}
            local function clear() for _, c in ipairs(conns) do c:Disconnect() end; table.clear(conns) end
            function my.Finish(show) -- termina sempre com a janela no lugar da pessoa
                if E.Active ~= my then return end
                clear()
                if my.Tween then my.Tween:Cancel() end
                E.Active = nil
                main.Visible = show
                main.Position = home
                pill.Size, pill.BackgroundTransparency, hint.ImageTransparency = UDim2.fromOffset(5, 66), 0.25, 0.25
                if show and Save.EdgeUsed ~= true then Save.EdgeUsed = true; Persist() end
                refresh()
                task.defer(function() if not E.Active then win._Plus.Pulling = nil end end)
            end
            local let = false
            local function release()
                if let or E.Active ~= my then return end
                let = true
                clear()
                local toward = -speed * dir -- rápido para dentro = abre, mesmo puxando pouco
                local show = not moved and os.clock() - began < 0.35 or toward > 420 or (toward > -420 and math.abs(my.X) < math.abs(out) * 0.7)
                my.Tween = TweenService:Create(main, show and TweenInfo.new(0.36, Enum.EasingStyle.Quint, Enum.EasingDirection.Out) or TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                    Position = home + UDim2.fromOffset(show and 0 or out, 0)
                })
                my.Tween:Play()
                TweenService:Create(pill, TweenInfo.new(0.16), {BackgroundTransparency = show and 1 or 0.25}):Play()
                task.delay(show and 0.37 or 0.21, function() my.Finish(show) end)
            end
            table.insert(conns, UserInputService.InputEnded:Connect(function(other)
                if other == input or not touch and other.UserInputType == input.UserInputType then release() end
            end))
            table.insert(conns, RunService.RenderStepped:Connect(function(dt)
                if not main.Parent then clear(); E.Active = nil return end
                local state = input.UserInputState
                if state == Enum.UserInputState.End or state == Enum.UserInputState.Cancel then release() return end
                dt = math.min(dt, 0.1)
                local now = ToLocal(touch and flat(input.Position) or Pointer.Pos).X
                speed = speed + ((now - finger) / math.max(dt, 1 / 240) - speed) * (1 - math.exp(-16 * dt))
                finger = now
                if math.abs(finger - start) > 6 then moved = true end
                -- a beirada do hub fica colada no dedo; passou do lugar dele, estica só um pouquinho
                local want = moved and (dir == 1 and finger + 12 - hx or finger - 12 - width - hx) or out - 26 * dir
                if want * dir < 0 then want = want * 0.12 end
                if math.abs(want) > math.abs(out) then want = out end
                put(my.X + (want - my.X) * (1 - math.exp(-30 * dt)))
            end))
        end
        zone.InputBegan:Connect(function(input)
            if not IsPointer(input) or Save.EdgePull == "off" then return end
            Pointer.Pos, Pointer.Down, Pointer.Input = flat(input.Position), true, input
            local ok, err = pcall(pull, input)
            if not ok then warn("[Lyra Plus] beirada: " .. tostring(err)); if E.Active and E.Active.Finish then E.Active.Finish(true) end end
        end)
        WJ:Add(main:GetPropertyChangedSignal("Visible"):Connect(function()
            if E.Active and E.Active.Finish and not main.Visible then E.Active.Finish(false) end -- fecharam pelo logo no meio
            refresh()
        end))
        function win:SetEdgePull(mode) -- "right", "left" ou "off"
            Save.EdgePull = (mode == "left" or mode == "off") and mode or nil
            Persist()
            refresh()
        end
        WJ:Add(function() zone:Destroy() end)
        refresh()
    end

    -- ============================== LUZ DA BORDA ==============================
    -- Uma camada do tamanho do hub, por fora dele. Só existe conta por quadro em "Correndo",
    -- e só com o hub aberto. Nada pisca.
    Plus.BorderLooks = {"Parada", "Correndo", "Arco-íris", "Respirando"}
    function Plus.SetupBorderLight(win)
        local I, WJ = win._Internal, win._Plus.Janitor
        local main = I.MainFrame
        local B = {}
        win._Plus.Border = B
        local white = Color3.new(1, 1, 1)
        local layer = Create("Frame", ScreenGui, {Name = "LyraBorderLight", BackgroundTransparency = 1, BorderSizePixel = 0, Active = false, ZIndex = 2, Visible = false})
        B.Layer = layer
        local scale = Create("UIScale", layer, {Scale = 1})
        local corner = main:FindFirstChildOfClass("UICorner")
        local THICK = 4
        local Path = {}
        local function fade(list)
            local keys = {}
            for i, p in ipairs(list) do keys[i] = NumberSequenceKeypoint.new(p[1], p[2]) end
            return NumberSequence.new(keys)
        end

        -- um cometa = 4 retas (degradê anda) + 4 curvas + a cabecinha de luz
        local function comet()
            local c = {Lines = {}, Bends = {}, At = 0}
            for i = 1, 4 do
                local bar = Create("Frame", layer, {Name = "Line", BackgroundColor3 = white, BorderSizePixel = 0, Active = false, ZIndex = 3, Visible = false})
                bar:SetAttribute("LyraNoXmas", true)
                c.Lines[i] = {Gui = bar, Fade = Create("UIGradient", bar, {Name = "LyraWheelFill", Rotation = (i - 1) * 90})}
                local clip = Create("Frame", layer, {Name = "Bend", BackgroundTransparency = 1, BorderSizePixel = 0, ClipsDescendants = true, Active = false, ZIndex = 3, Visible = false})
                local round = Create("Frame", clip, {Name = "Round", BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 3})
                local cut = Make("Corner", round, UDim.new(0, 16))
                local stroke = Create("UIStroke", round, {Color = white, Thickness = THICK, ApplyStrokeMode = "Border"})
                stroke:SetAttribute("LyraNoXmas", true)
                c.Bends[i] = {Gui = clip, Round = round, Cut = cut, Stroke = stroke}
            end
            c.Head = Create("Frame", layer, {Name = "Head", Size = UDim2.fromOffset(6, 6), AnchorPoint = Vector2.new(0.5, 0.5), BackgroundColor3 = white, BorderSizePixel = 0, Active = false, ZIndex = 6})
            c.Head:SetAttribute("LyraNoXmas", true)
            Make("Corner", c.Head, UDim.new(1, 0))
            c.Glows = {}
            for i, g in ipairs({{10, 0.4}, {16, 0.68}, {23, 0.8}, {32, 0.88}, {42, 0.93}}) do
                local glow = Create("Frame", c.Head, {
                    Name = "Glow", Size = UDim2.fromOffset(g[1], g[1]), Position = UDim2.fromScale(0.5, 0.5), AnchorPoint = Vector2.new(0.5, 0.5), BackgroundColor3 = white, BackgroundTransparency = g[2], BorderSizePixel = 0,
                    Active = false, ZIndex = 5
                })
                glow:SetAttribute("LyraNoXmas", true)
                Make("Corner", glow, UDim.new(1, 0))
                c.Glows[i] = glow
            end
            return c
        end
        -- mede o caminho: reta de cima, curva, reta da direita, curva, reta de baixo, curva, reta da esquerda, curva
        local function measure()
            local w, h = main.Size.X.Offset, main.Size.Y.Offset
            local r = math.clamp(corner and corner.CornerRadius.Offset or 16, 1, math.max(math.min(w, h) / 2 - 1, 1))
            local bend = math.pi / 2 * (r + THICK / 2)
            Path.W, Path.H, Path.R, Path.Bend = w, h, r, bend
            Path.Line = {w - 2 * r, h - 2 * r, w - 2 * r, h - 2 * r}
            local s = 0
            Path.LineAt, Path.BendAt = {}, {}
            for i = 1, 4 do
                Path.LineAt[i] = s; s = s + Path.Line[i]
                Path.BendAt[i] = s; s = s + bend
            end
            Path.Total = s
            for _, c in ipairs(B.Comets or {}) do
                local t = THICK
                local bars = {{r, -t, w - 2 * r, t}, {w, r, t, h - 2 * r}, {r, h, w - 2 * r, t}, {-t, r, t, h - 2 * r}}
                -- curvas na ordem do caminho: direita em cima, direita embaixo, esquerda embaixo, esquerda em cima
                local spots = {{w - r, -t, -r, t}, {w - r, h - r, -r, -r}, {-t, h - r, t, -r}, {-t, -t, t, t}}
                for i = 1, 4 do
                    local b, q = bars[i], spots[i]
                    c.Lines[i].Gui.Position, c.Lines[i].Gui.Size = UDim2.fromOffset(b[1], b[2]), UDim2.fromOffset(b[3], b[4])
                    c.Bends[i].Gui.Position, c.Bends[i].Gui.Size = UDim2.fromOffset(q[1], q[2]), UDim2.fromOffset(r + t, r + t)
                    c.Bends[i].Round.Position, c.Bends[i].Round.Size = UDim2.fromOffset(q[3], q[4]), UDim2.fromOffset(2 * r, 2 * r)
                    c.Bends[i].Cut.CornerRadius = UDim.new(0, r)
                end
            end
        end
        local function point(s) -- distância no caminho -> posição
            local w, h, r, o = Path.W, Path.H, Path.R, THICK / 2
            s = s % Path.Total
            for i = 1, 4 do
                local n = Path.Line[i]
                if s < n then
                    if i == 1 then return r + s, -o elseif i == 2 then return w + o, r + s elseif i == 3 then return w - r - s, h + o else return -o, h - r - s end
                end
                s = s - n
                if s < Path.Bend then
                    local a = s / Path.Bend * math.pi / 2 + (i - 2) * math.pi / 2
                    local cx, cy = (i == 1 or i == 2) and w - r or r, (i == 2 or i == 3) and h - r or r
                    return cx + math.cos(a) * (r + o), cy + math.sin(a) * (r + o)
                end
                s = s - Path.Bend
            end
            return r, -o
        end
        local function drawComet(c)
            local total = Path.Total
            local tail = math.min(total * 0.24, 420)
            local head = c.At % total
            local from = head - tail
            local function glow(s) return 1 - 0.96 * math.clamp((s - from) / tail, 0, 1) ^ 1.4 end
            local function window(a, n) -- pedaço do rabo que cai nesta parte (o caminho dá a volta)
                if head > a and from < a + n then return math.max(from, a), math.min(head, a + n), 0 end
                if from < 0 and from + total < a + n then return math.max(from + total, a), a + n, total end
            end
            for i = 1, 4 do
                local a, n = Path.LineAt[i], Path.Line[i]
                local u0, u1, off = window(a, n)
                local bar = c.Lines[i]
                local on = u0 ~= nil and u1 - u0 > 0.5 and n > 1
                if bar.Gui.Visible ~= on then bar.Gui.Visible = on end
                if on then
                    local t0, t1 = (u0 - a) / n, (u1 - a) / n
                    local keys = {}
                    if t0 > 0.004 then keys[1] = {0, 1}; keys[2] = {t0, 1} else keys[1] = {0, glow(u0 - off)} end
                    for q = 1, 3 do
                        local at = t0 + (t1 - t0) * q / 4
                        if at > keys[#keys][1] + 0.0005 and at < 0.998 then keys[#keys + 1] = {at, glow(u0 - off + (u1 - u0) * q / 4)} end
                    end
                    if t1 < 0.994 then
                        keys[#keys + 1] = {math.max(t1, keys[#keys][1] + 0.001), glow(u1 - off)}
                        keys[#keys + 1] = {keys[#keys][1] + 0.002, 1}
                        keys[#keys + 1] = {1, 1}
                    else
                        keys[#keys + 1] = {1, glow(u1 - off)}
                    end
                    bar.Fade.Transparency = fade(keys)
                end
                local bend = c.Bends[i]
                local s = Path.BendAt[i] + Path.Bend / 2
                local value = 1
                if s <= head and s >= from then value = glow(s) elseif s - total >= from then value = glow(s - total) end
                local lit = value < 0.99
                if bend.Gui.Visible ~= lit then bend.Gui.Visible = lit end
                if lit then bend.Stroke.Transparency = value end
            end
            local x, y = point(head)
            c.Head.Position = UDim2.fromOffset(x, y)
        end

        local function paint()
            if B.Comets then
                for i, c in ipairs(B.Comets) do
                    local color = (i == 1 and Theme["Color Theme"] or Theme["Color Element Stroke"])
                    local h, s, v = color:ToHSV()
                    color = Color3.fromHSV(h, s * 0.5, 1) -- mais clara que a borda, para aparecer em cima dela
                    for _, bar in ipairs(c.Lines) do bar.Gui.BackgroundColor3 = color end
                    for _, bend in ipairs(c.Bends) do bend.Stroke.Color = color end
                    for _, glow in ipairs(c.Glows) do glow.BackgroundColor3 = color end
                end
            end
            if B.Breath then for _, s in ipairs(B.Breath) do s.Color = Theme["Color Theme"]:Lerp(white, 0.22) end end
        end
        local function rim(thickness, transparency, z)
            local f = Create("Frame", layer, {Name = "Rim", Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, BorderSizePixel = 0, Active = false, ZIndex = z})
            local cut = Make("Corner", f, UDim.new(0, Path.R or 16))
            local s = Create("UIStroke", f, {Color = white, Thickness = thickness, Transparency = transparency, ApplyStrokeMode = "Border"})
            s:SetAttribute("LyraNoXmas", true)
            table.insert(B.Rims, {Gui = f, Cut = cut, Stroke = s})
            return s
        end
        local function clear()
            if B.Loop then B.Loop:Disconnect(); B.Loop = nil end
            for _, t in ipairs(B.Tweens or {}) do t:Cancel() end
            for _, c in ipairs(B.Comets or {}) do
                for i = 1, 4 do c.Lines[i].Gui:Destroy(); c.Bends[i].Gui:Destroy() end
                c.Head:Destroy()
            end
            for _, r in ipairs(B.Rims or {}) do r.Gui:Destroy() end
            B.Tweens, B.Comets, B.Rims, B.Breath, B.Mode = {}, nil, {}, nil, nil
        end
        local function build(mode)
            if B.Mode == mode then return end
            clear()
            B.Mode = mode
            measure()
            if mode == "Correndo" then
                B.Comets = {comet(), comet()}
                measure()
                B.Comets[1].At, B.Comets[2].At = Path.Total * 0.2, Path.Total * 0.7 -- um de cada lado
                for _, c in ipairs(B.Comets) do drawComet(c) end
            elseif mode == "Arco-íris" then
                local keys = {}
                for i = 0, 6 do keys[i + 1] = ColorSequenceKeypoint.new(i / 6, Color3.fromHSV(i / 6 % 1, 0.8, 1)) end
                for i, s in ipairs({rim(7, 0.62, 2), rim(THICK, 0, 3)}) do
                    local g = Create("UIGradient", s, {Name = "LyraWheelFill", Color = ColorSequence.new(keys)})
                    B.Tweens[i] = TweenService:Create(g, TweenInfo.new(9, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1), {Rotation = 360})
                end
            elseif mode == "Respirando" then
                local info = TweenInfo.new(2.6, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true) -- bem devagar: respira, não pisca
                B.Breath = {rim(9, 0.72, 2), rim(THICK, 0.1, 3)}
                B.Tweens[1] = TweenService:Create(B.Breath[1], info, {Transparency = 0.93, Thickness = 5})
                B.Tweens[2] = TweenService:Create(B.Breath[2], info, {Transparency = 0.55})
            end
            paint()
        end
        local function refresh()
            local mode = Save.BorderLight
            if not table.find(Plus.BorderLooks, mode) then mode = "Correndo" end
            if Settings.LiteMode == true then mode = "Parada" end
            build(mode)
            local on = mode ~= "Parada" and main.Visible and main.Parent ~= nil
            layer.Visible = on
            if B.Playing ~= on or B.PlayMode ~= mode then
                B.Playing, B.PlayMode = on, mode
                for _, t in ipairs(B.Tweens) do if on then t:Play() else t:Pause() end end
            end
            if on and B.Comets and not B.Loop then
                B.Loop = RunService.RenderStepped:Connect(function(dt)
                    if not B.Comets then return end
                    local step = Path.Total / 9 * math.min(dt, 0.1) -- uma volta a cada 9 segundos
                    for _, c in ipairs(B.Comets) do c.At = (c.At + step) % Path.Total; drawComet(c) end
                end)
            elseif not (on and B.Comets) and B.Loop then
                B.Loop:Disconnect(); B.Loop = nil
            end
        end
        B.Refresh = refresh
        local function follow() layer.Position = main.Position end
        local function resize()
            layer.Size = main.Size
            measure()
            for _, r in ipairs(B.Rims or {}) do r.Cut.CornerRadius = UDim.new(0, Path.R) end
            for _, c in ipairs(B.Comets or {}) do drawComet(c) end
        end
        B.Tweens, B.Rims = {}, {}
        follow(); resize()
        WJ:Add(main:GetPropertyChangedSignal("Position"):Connect(follow))
        WJ:Add(main:GetPropertyChangedSignal("Size"):Connect(resize))
        WJ:Add(main:GetPropertyChangedSignal("Visible"):Connect(refresh))
        if corner then WJ:Add(corner:GetPropertyChangedSignal("CornerRadius"):Connect(resize)) end
        if I.IntroScale then
            scale.Scale = I.IntroScale.Scale
            WJ:Add(I.IntroScale:GetPropertyChangedSignal("Scale"):Connect(function() scale.Scale = I.IntroScale.Scale end))
        end
        Connection.ThemeChanged:Connect(function() if layer.Parent then paint() end end)
        function win:SetBorderLight(mode) -- "Parada", "Correndo", "Arco-íris" ou "Respirando"
            if mode == "Arco-iris" then mode = "Arco-íris" end
            if not table.find(Plus.BorderLooks, mode) then return false end
            Save.BorderLight = mode
            Persist()
            refresh()
            if B.OnLook then B.OnLook(mode) end
            return true
        end
        function win:GetBorderLight() return table.find(Plus.BorderLooks, Save.BorderLight) and Save.BorderLight or "Correndo" end
        WJ:Add(function() clear(); layer:Destroy() end)
        refresh()
    end

    -- ==================== ESCOLHER O ESTILO (LYRA STUDIO) ====================
    -- Grade de cartões com amostra. Os cartões só são montados quando a pessoa abre o Studio.
    -- cfg = {Title, Name, Order, Names, Get, Set, Draw = function(cartão, nome) end}
    function Plus.AddLookPicker(win, tab, cfg)
        local cont, white = tab.Cont, Color3.new(1, 1, 1)
        Plus.NoDecorate += 1
        tab:AddSection({cfg.Title})
        Plus.NoDecorate -= 1
        local all = cont:GetChildren()
        all[#all].LayoutOrder = cfg.Order
        local grid = Create("Frame", cont, {Name = cfg.Name, Size = UDim2.new(1, 0, 0, 0), BackgroundTransparency = 1, LayoutOrder = cfg.Order + 1})
        grid:SetAttribute("LyraNoTranslate", true)
        local cards = {}
        local function paint()
            local now = cfg.Get()
            for name, card in pairs(cards) do
                local on = now == name
                card.Edge.Color, card.Edge.Thickness, card.Edge.Transparency = on and Color3.fromRGB(52, 199, 89) or white, on and 2.2 or 1, on and 0 or 0.75
                card.Check.Visible = on
            end
        end
        local function build()
            for i, name in ipairs(cfg.Names) do
                local card = Create("TextButton", grid, {Name = "Look", BackgroundColor3 = Color3.fromRGB(14, 18, 18), BackgroundTransparency = 0.12, BorderSizePixel = 0, Text = "", AutoButtonColor = false})
                Make("Corner", card, UDim.new(0, 16))
                local edge = Create("UIStroke", card, {Name = "Edge", Color = white, ApplyStrokeMode = "Border"})
                edge:SetAttribute("LyraNoXmas", true)
                local ok, err = pcall(cfg.Draw, card, name)
                if not ok then warn("[Lyra Plus] amostra " .. name .. ": " .. tostring(err)) end
                Create("TextLabel", card, {
                    Name = "Title", Size = UDim2.new(1, -44, 0, 16), Position = UDim2.new(0, 14, 1, -22), BackgroundTransparency = 1, Font = Enum.Font.GothamBold, TextSize = 12, TextColor3 = white,
                    TextXAlignment = "Left", Text = name, ZIndex = 8
                })
                local check = Create("Frame", card, {
                    Name = "Check", Size = UDim2.fromOffset(17, 17), Position = UDim2.new(1, -12, 1, -14), AnchorPoint = Vector2.new(1, 0.5), BackgroundColor3 = Color3.fromRGB(52, 199, 89), BorderSizePixel = 0, Visible = false, ZIndex = 8
                })
                check:SetAttribute("LyraNoXmas", true)
                Make("Corner", check, UDim.new(1, 0))
                Create("ImageLabel", check, {
                    Name = "Icon", Size = UDim2.fromOffset(11, 11), Position = UDim2.fromScale(0.5, 0.5), AnchorPoint = Vector2.new(0.5, 0.5), BackgroundTransparency = 1, Image = redzlib.Icons.check, ImageColor3 = white, ZIndex = 9
                })
                card.Activated:Connect(function() cfg.Set(name) end)
                cards[name] = {Frame = card, Edge = edge, Check = check, Index = i}
            end
            paint()
        end
        local function place()
            local full = grid.AbsoluteSize.X / PageScale(win, grid)
            local columns = full > 450 and #cfg.Names % 3 == 0 and 3 or 2
            for _, card in pairs(cards) do
                local col, row = (card.Index - 1) % columns, math.floor((card.Index - 1) / columns)
                card.Frame.Position = UDim2.new(col / columns, col * 8 / columns, 0, row * 84)
                card.Frame.Size = UDim2.new(1 / columns, -8 * (columns - 1) / columns, 0, 76)
            end
            grid.Size = UDim2.new(1, 0, 0, math.ceil(#cfg.Names / columns) * 84 - 8)
        end
        grid:GetPropertyChangedSignal("AbsoluteSize"):Connect(place)
        table.insert(win._Plus.Relayout, function()
            if not next(cards) and cont.Parent then build() end
            place()
        end)
        if cont.Parent then build() end
        place()
        return paint
    end

    function Plus.AddLookPickers(win, tab)
        local rgb, white = Color3.fromRGB, Color3.new(1, 1, 1)
        local function box(parent, x, y, w, h, color, radius, z, transparency)
            local f = Create("Frame", parent, {
                Name = "Piece", Position = UDim2.new(0.5, x, 0, y), Size = UDim2.fromOffset(w, h), BackgroundColor3 = color, BackgroundTransparency = transparency or 0, BorderSizePixel = 0, ZIndex = z or 2
            })
            f:SetAttribute("LyraNoXmas", true)
            if radius then Make("Corner", f, UDim.new(0, radius)) end
            return f
        end
        local BLUE, WINE = rgb(74, 126, 226), rgb(112, 32, 44)
        local function page(parent, x, y, w, h, color, z) -- desenho de uma página com três linhas
            local f = box(parent, x, y, w, h, color, 5, z)
            local e = Create("UIStroke", f, {Color = white, Transparency = 0.7, Thickness = 1, ApplyStrokeMode = "Border"})
            e:SetAttribute("LyraNoXmas", true)
            for i = 1, 3 do
                local l = Create("Frame", f, {Name = "Row", Position = UDim2.new(0, 6, (i - 0.5) / 3, 0), Size = UDim2.new(1, -12, 0, h < 30 and 3 or 5), AnchorPoint = Vector2.new(0, 0.5), BackgroundColor3 = white, BackgroundTransparency = 0.68, BorderSizePixel = 0, ZIndex = (z or 2) + 1})
                l:SetAttribute("LyraNoXmas", true)
                Make("Corner", l, UDim.new(1, 0))
            end
            return f
        end

        redzlib._OnSliderLook = Plus.AddLookPicker(win, tab, {
            Title = "ESTILO DO SLIDER", Name = "LyraSliderLooks", Order = -18, Names = redzlib.SliderLooks,
            Get = function() return Settings.SliderLook end, Set = function(name) redzlib:SetSliderStyle(name) end,
            Draw = function(card, name)
                local holder = Create("Frame", card, {Name = "Sample", Size = UDim2.new(1, -40, 0, 30), Position = UDim2.fromOffset(20, 11), BackgroundTransparency = 1, ZIndex = 2})
                redzlib._BuildSlider(holder, {Look = name, Value = 0.6, Size = UDim2.new(1, 0, 0, 6)})
            end
        })

        local border = win._Plus.Border
        if border then
            border.OnLook = Plus.AddLookPicker(win, tab, {
                Title = "LUZ DA BORDA", Name = "LyraBorderLooks", Order = -16, Names = Plus.BorderLooks,
                Get = function() return win:GetBorderLight() end, Set = function(name) win:SetBorderLight(name) end,
                Draw = function(card, name)
                    local color = Theme["Color Theme"]
                    local hub = box(card, -48, 11, 96, 38, rgb(24, 12, 18), 7, 2)
                    for i = 1, 3 do box(hub, -40, i * 10 - 5, 20, 4, white, 2, 3, 0.82); box(hub, -14, i * 10 - 5, 54, 4, white, 2, 3, 0.82) end
                    local s = Create("UIStroke", hub, {Color = color, Thickness = 2, ApplyStrokeMode = "Border", Transparency = 0})
                    s:SetAttribute("LyraNoXmas", true)
                    if name == "Correndo" then
                        s.Color = white
                        Create("UIGradient", s, {Name = "LyraWheelFill", Rotation = -24, Color = ColorSequence.new({
                            ColorSequenceKeypoint.new(0, color:Lerp(Color3.new(0, 0, 0), 0.55)), ColorSequenceKeypoint.new(0.55, color:Lerp(Color3.new(0, 0, 0), 0.45)),
                            ColorSequenceKeypoint.new(0.86, color:Lerp(white, 0.35)), ColorSequenceKeypoint.new(1, white)
                        })})
                        for _, g in ipairs({{6, 0}, {14, 0.6}, {22, 0.82}}) do
                            local dot = box(hub, 47 - g[1] / 2 - 1, 3 - g[1] / 2, g[1], g[1], g[1] == 6 and white or color:Lerp(white, 0.3), g[1], g[1] == 6 and 6 or 5, g[2])
                            dot.Name = "Dot"
                        end
                    elseif name == "Arco-íris" then
                        s.Color = white
                        local keys = {}
                        for i = 0, 6 do keys[i + 1] = ColorSequenceKeypoint.new(i / 6, Color3.fromHSV(i / 6 % 1, 0.8, 1)) end
                        Create("UIGradient", s, {Name = "LyraWheelFill", Rotation = 25, Color = ColorSequence.new(keys)})
                    elseif name == "Respirando" then
                        s.Color = color:Lerp(white, 0.3)
                        local soft = box(hub, -48, 0, 96, 38, white, 7, 2, 1)
                        Create("UIStroke", soft, {Color = color:Lerp(white, 0.2), Thickness = 6, Transparency = 0.72, ApplyStrokeMode = "Border"}):SetAttribute("LyraNoXmas", true)
                    end
                end
            })
        end

        redzlib._OnTabAnim = Plus.AddLookPicker(win, tab, {
            Title = "ANIMAÇÃO DAS ABAS", Name = "LyraTabAnims", Order = -14, Names = redzlib.TabAnims,
            Get = function() return Settings.TabAnim end,
            Set = function(name)
                redzlib:SetTabAnimation(name)
                if win._PlayPage and tab.Cont.Parent then win._PlayPage(tab.Cont, name) end -- já mostra como fica
            end,
            Draw = function(card, name)
                if name == "Deslizar" then
                    page(card, -58, 9, 54, 40, WINE, 2).BackgroundTransparency = 0.35
                    page(card, -8, 9, 62, 40, BLUE, 4)
                    Create("ImageLabel", card, {Name = "Icon", Size = UDim2.fromOffset(14, 14), Position = UDim2.new(0.5, -27, 0, 22), BackgroundTransparency = 1, Image = redzlib.Icons.chevronsleft, ImageColor3 = white, ZIndex = 5})
                elseif name == "Zoom" then
                    for i = 1, 2 do
                        local ghost = box(card, -23 - i * 8, 15 - i * 5, 46 + i * 16, 27 + i * 10, BLUE, 5 + i, 2, 1)
                        Create("UIStroke", ghost, {Color = BLUE:Lerp(white, 0.4), Transparency = 0.15 + i * 0.25, Thickness = 1.4, ApplyStrokeMode = "Border"}):SetAttribute("LyraNoXmas", true)
                    end
                    page(card, -23, 15, 46, 27, BLUE, 3)
                elseif name == "Virar" then
                    page(card, -34, 9, 66, 40, BLUE, 2)
                    for i = 1, 9 do
                        local tall = 30 + i * 2
                        box(card, -2 + (i - 1) * 4, 29 - tall / 2, 4, tall, WINE:Lerp(rgb(236, 88, 104), i / 9), nil, 5)
                    end
                elseif name == "Cair" then
                    for i = 1, 3 do box(card, -46, 4 + i * 10, 2, 6, white, 1, 2, 0.75 - i * 0.18) end
                    page(card, -32, 11, 62, 38, BLUE, 3).Rotation = -8
                elseif name == "Sanfona" then
                    for i = 1, 4 do box(card, -34, 1 + i * 10, 40 + i * 7, 8, BLUE:Lerp(Color3.new(0, 0, 0), (i - 1) * 0.16), 4, 2) end
                else
                    page(card, -34, 9, 68, 40, WINE, 2)
                    for i = 0, 84 do -- os quadradinhos vão tomando o lugar da página antiga
                        local col, row = i % 17, math.floor(i / 17)
                        if (col * 7 + row * 11 + col * row * 5) % 17 < col + 1 then box(card, -34 + col * 4, 9 + row * 8, 4, 8, BLUE:Lerp(white, (i * 7 % 5) * 0.08), nil, 5) end
                    end
                end
            end
        })
    end

    -- ============================== HOLOFOTE (GUIA) ==============================
    -- Escurece a tela, deixa um pedaço aceso e explica ao lado.
    -- steps = {{Target = function() return gui end, Title = "...", Text = "...", Before = function() end}}
    function Plus.Spotlight(win, steps, onDone)
        if Plus.CloseSpotlight then Plus.CloseSpotlight() end
        local root = Create("TextButton", ScreenGui, {
            Name = "LyraGuide", Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = "", AutoButtonColor = false, ZIndex = 20000, Active = true
        })
        root:SetAttribute("LyraNoTranslate", true)
        local shades = {}
        for i = 1, 4 do
            shades[i] = Create("Frame", root, {Name = "Shade", BackgroundColor3 = Color3.new(0, 0, 0), BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 20001})
        end
        local ring = Create("Frame", root, {Name = "Ring", BackgroundTransparency = 1, ZIndex = 20002})
        Make("Corner", ring, UDim.new(0, 9))
        local glow = Create("UIStroke", ring, {Color = Color3.fromRGB(255, 205, 90), Thickness = 2.4})
        local W, H = 264, 128
        local card = Create("Frame", root, {
            Name = "Card", Size = UDim2.fromOffset(W, H), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0, ZIndex = 20004, Active = true
        })
        Make("Corner", card, UDim.new(0, 20))
        local black, white = Color3.new(0, 0, 0), Color3.new(1, 1, 1)
        local left, right = Theme["Color Theme"], Theme["Color Element Stroke"]
        local fill = Create("UIGradient", card, {Name = "LyraWheelFill", Rotation = 20, Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, left:Lerp(black, 0.74)), ColorSequenceKeypoint.new(0.55, left:Lerp(black, 0.9)), ColorSequenceKeypoint.new(1, right:Lerp(black, 0.68))
        })})
        redzlib._GlassRim(card)
        local arrow = Create("Frame", root, {
            Name = "Arrow", Size = UDim2.fromOffset(16, 16), AnchorPoint = Vector2.new(0.5, 0.5), Rotation = 45,
            BackgroundColor3 = left:Lerp(black, 0.76), BorderSizePixel = 0, ZIndex = 20003
        })
        local title = Create("TextLabel", card, {
            Name = "Title", Size = UDim2.new(1, -36, 0, 22), Position = UDim2.fromOffset(18, 13), BackgroundTransparency = 1,
            Font = Enum.Font.GothamBold, TextSize = 17, TextColor3 = white, TextXAlignment = "Left", ZIndex = 20005, Text = ""
        })
        local body = Create("TextLabel", card, {
            Name = "Body", Size = UDim2.new(1, -36, 0, 42), Position = UDim2.fromOffset(18, 38), BackgroundTransparency = 1,
            Font = Enum.Font.Gotham, TextSize = 12, TextColor3 = white, TextTransparency = 0.15, TextXAlignment = "Left", TextYAlignment = "Top",
            TextWrapped = true, ZIndex = 20005, Text = ""
        })
        local nextButton = Create("TextButton", card, {
            Name = "Next", Size = UDim2.fromOffset(86, 28), Position = UDim2.new(1, -16, 1, -14), AnchorPoint = Vector2.new(1, 1),
            BackgroundColor3 = left, Text = "", AutoButtonColor = false, ZIndex = 20005, BorderSizePixel = 0
        })
        Make("Corner", nextButton, UDim.new(1, 0))
        redzlib._GlassRim(nextButton)
        local nextText = Create("TextLabel", nextButton, {
            Name = "Text", Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Font = Enum.Font.GothamBold, TextSize = 12, TextColor3 = white, ZIndex = 20006, Text = ""
        })
        local skipButton = Create("TextButton", card, {
            Name = "Skip", Size = UDim2.fromOffset(54, 28), Position = UDim2.new(1, -108, 1, -14), AnchorPoint = Vector2.new(1, 1), BackgroundTransparency = 1,
            Text = T("GuideSkip"), Font = Enum.Font.Gotham, TextSize = 12, TextColor3 = white, TextTransparency = 0.35, AutoButtonColor = false, ZIndex = 20005
        })
        local dots = {}
        if #steps > 1 then
            for i = 1, #steps do
                dots[i] = Create("Frame", card, {Name = "Dot", Size = UDim2.fromOffset(6, 6), BackgroundColor3 = white, BorderSizePixel = 0, ZIndex = 20005})
                Make("Corner", dots[i], UDim.new(1, 0))
            end
        else
            skipButton.Visible = false
        end

        local current, closed = 0, false
        -- enquanto o guia está aberto o hub fica travado aberto, venha de onde vier o toque:
        -- logo, botão de fechar, tecla ou um botão do próprio script
        local main, guards = win._Internal.MainFrame, {}
        local function nudge() -- "é aqui": o contorno dá uma piscada só
            glow.Thickness = 6
            TweenService:Create(glow, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Thickness = 2.4}):Play()
        end
        if win._Internal.IsMinimized() then win:MinimizeBtn() end
        if not main.Visible then win:Minimize(true) end
        win._Locked = nudge
        table.insert(guards, main:GetPropertyChangedSignal("Visible"):Connect(function()
            if not closed and not main.Visible then main.Visible = true; nudge() end
        end))
        table.insert(guards, ScreenGui:GetPropertyChangedSignal("Enabled"):Connect(function()
            if not closed and not ScreenGui.Enabled then ScreenGui.Enabled = true; nudge() end
        end))
        table.insert(guards, root.Activated:Connect(nudge)) -- tocou fora do cartão
        local function close()
            if closed then return end
            closed = true
            for _, guard in ipairs(guards) do guard:Disconnect() end
            if win._Locked == nudge then win._Locked = nil end
            Plus.CloseSpotlight = nil
            root:Destroy()
            if type(onDone) == "function" then task.spawn(onDone) end
        end
        Plus.CloseSpotlight = close
        local function show(target, step, first)
            local view = ViewSize()
            local p = ToLocal(target.AbsolutePosition)
            local size = target.AbsoluteSize / GuiScale()
            local pad = step.Pad or 5
            -- números inteiros: sem fresta de luz entre as quatro sombras
            local x0, y0 = math.floor(math.max(p.X - pad, 4)), math.floor(math.max(p.Y - pad, 4))
            local x1, y1 = math.ceil(math.min(p.X + size.X + pad, view.X - 4)), math.ceil(math.min(p.Y + size.Y + pad, view.Y - 4))
            local info = TweenInfo.new(first and 0 or 0.28, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
            local function go(inst, props) if first then for k, v in pairs(props) do inst[k] = v end else TweenService:Create(inst, info, props):Play() end end
            go(shades[1], {Position = UDim2.fromOffset(0, 0), Size = UDim2.fromOffset(view.X, y0)})
            go(shades[2], {Position = UDim2.fromOffset(0, y1), Size = UDim2.fromOffset(view.X, math.max(view.Y - y1, 0))})
            go(shades[3], {Position = UDim2.fromOffset(0, y0), Size = UDim2.fromOffset(x0, y1 - y0)})
            go(shades[4], {Position = UDim2.fromOffset(x1, y0), Size = UDim2.fromOffset(math.max(view.X - x1, 0), y1 - y0)})
            go(ring, {Position = UDim2.fromOffset(x0 - 2, y0 - 2), Size = UDim2.fromOffset(x1 - x0 + 4, y1 - y0 + 4)})
            -- cartão ao lado do que está aceso: direita, esquerda, embaixo ou em cima
            local cx, cy, ax, ay
            local midX, midY = (x0 + x1) / 2, (y0 + y1) / 2
            if x1 + 18 + W < view.X - 6 then
                cx, cy = x1 + 18, math.clamp(midY - 34, 8, view.Y - H - 8); ax, ay = cx + 1, math.clamp(midY, cy + 20, cy + H - 20)
            elseif x0 - 18 - W > 6 then
                cx, cy = x0 - 18 - W, math.clamp(midY - 34, 8, view.Y - H - 8); ax, ay = cx + W - 1, math.clamp(midY, cy + 20, cy + H - 20)
            elseif y1 + 18 + H < view.Y - 6 then
                cx, cy = math.clamp(midX - W / 2, 8, view.X - W - 8), y1 + 18; ax, ay = math.clamp(midX, cx + 24, cx + W - 24), cy + 1
            else
                cx, cy = math.clamp(midX - W / 2, 8, view.X - W - 8), math.max(y0 - 18 - H, 8); ax, ay = math.clamp(midX, cx + 24, cx + W - 24), cy + H - 1
            end
            go(card, {Position = UDim2.fromOffset(cx, cy)})
            go(arrow, {Position = UDim2.fromOffset(ax, ay)})
            title.Text, body.Text = step.Title, step.Text
        end
        local function advance()
            current = current + 1
            local step = steps[current]
            if not step then close() return end
            if step.Before then pcall(step.Before); task.wait(0.34) end
            if closed then return end
            local ok, target = pcall(step.Target)
            if not ok or typeof(target) ~= "Instance" or not target.Parent or target.AbsoluteSize.X < 4 then advance() return end
            local x = 18
            for i, dot in ipairs(dots) do
                local on = i == current
                dot.Size = UDim2.fromOffset(on and 16 or 6, 6)
                dot.Position = UDim2.new(0, x, 1, -31)
                dot.BackgroundTransparency = on and 0 or 0.65
                x = x + (on and 21 or 11)
            end
            local final = current == #steps
            nextText.Text = final and T("GuideDone") or T("GuideNext")
            if final then skipButton.Visible = false end
            show(target, step, not root:GetAttribute("Shown"))
            if not root:GetAttribute("Shown") then
                root:SetAttribute("Shown", true)
                for _, shade in ipairs(shades) do TweenService:Create(shade, TweenInfo.new(0.25), {BackgroundTransparency = 0.28}):Play() end
            end
        end
        local busy = false
        local function step() -- se algo der errado o guia fecha: o hub nunca fica travado
            if busy then return end
            busy = true
            local ok, err = pcall(advance)
            busy = false
            if not ok then warn("[Lyra Plus] Guia: " .. tostring(err)); close() end
        end
        nextButton.Activated:Connect(step)
        skipButton.Activated:Connect(close)
        task.spawn(step)
        return close
    end

    -- primeira função (toggle ou botão) de uma aba, para mostrar onde favoritar
    local function FirstFunction(win)
        for _, e in ipairs(Registry) do
            if e.Window == win and (e.Kind == "Toggle" or e.Kind == "Button") and e.Tab and e.Tab.Name ~= "Lyra Studio" and e.Frame and e.Frame.Parent and e.Frame.Visible then return e end
        end
    end
    local function FavoriteStep(win)
        local entry = FirstFunction(win)
        if not entry then return nil end
        return {
            Title = T("GuideFav"), Text = T("GuideFavText"), Pad = 3,
            Before = function() entry.Tab:Enable(); entry.Tab.Cont.CanvasPosition = Vector2.new(0, 0) end,
            Target = function() return entry.Frame end
        }
    end
    function Plus.StartGuide(win)
        if win.SetCompactTabs then win:SetCompactTabs(false, true) end -- o guia mostra as abas inteiras
        local I = win._Internal
        local openTab
        for _, info in ipairs(redzlib.Tabs) do if info.Cont and info.Cont.Parent then openTab = info.func end end
        local steps = {}
        local function add(step) if step then table.insert(steps, step) end end
        local search = I.MainFrame:FindFirstChild("LyraTabSearch", true)
        if search and search.Visible then
            add({Title = T("GuideSearch"), Text = T("GuideSearchText"), Target = function() return search end})
        end
        local drag = win._Plus.Drag
        if drag and #drag.List > 2 and Settings.TabDrag ~= false then
            add({Title = T("GuideTabs"), Text = T("GuideTabsText"), Pad = 3, Target = function()
                local scroll = I.MainScroll
                local top, bottom = scroll.AbsolutePosition.Y, scroll.AbsolutePosition.Y + scroll.AbsoluteSize.Y
                local n = 0
                for _, item in ipairs(drag.List) do
                    local b = item.Button
                    if b.Visible and b.AbsolutePosition.Y > top + 40 and b.AbsolutePosition.Y + b.AbsoluteSize.Y < bottom then
                        n = n + 1
                        if n == 2 then return b end
                    end
                end
                return drag.List[2].Button
            end})
        end
        add(FavoriteStep(win))
        local wheel = win._Plus.Wheel
        if wheel and wheel.Anchor and wheel.Anchor.Parent and wheel.Anchor.Visible then
            add({Title = T("GuideWheel"), Text = Save.WheelTap and T("GuideWheelTap") or T("GuideWheelText"), Target = function() return wheel.Anchor end})
        end
        local lang = I.MainFrame:FindFirstChild("LyraLanguageButton", true)
        if lang and lang.Visible then
            add({Title = T("GuideLang"), Text = T("GuideLangText"), Target = function() return lang end})
        end
        if #steps == 0 then return end
        return Plus.Spotlight(win, steps, function()
            Save.GuideDone = true
            Persist()
            if openTab then pcall(function() openTab:Enable() end) end
        end)
    end

    -- ============================== CARTÕES ==============================
    -- Uma lista de botões que também pode virar cartões, com um botão para trocar e voltar:
    -- tab:AddCards({Title = "Ferramentas", Items = {{Name = "Planador", Icon = "plane", Color = Color3.fromRGB(70, 170, 255), Callback = function() end}}})
    -- Look = "name" desenha cada nome com um visual (Style = "neon", "hacker", "branco", "coroa", "ouro", "contorno", "fogo", "arcade")
    -- e Create = function(nome) end liga o cartão "Criar o meu".
    local CardLooks = {}
    do
        local rgb, white, black = Color3.fromRGB, Color3.new(1, 1, 1), Color3.new(0, 0, 0)
        local function two(a, b) return ColorSequence.new(a, b) end
        local function stripes(a, b, n) -- listras macias na diagonal
            local keys = {}
            for i = 0, n do table.insert(keys, ColorSequenceKeypoint.new(i / n, i % 2 == 0 and a or b)) end
            return ColorSequence.new(keys)
        end
        CardLooks = {
            neon = {Back = stripes(rgb(122, 14, 24), rgb(58, 6, 12), 7), Text = rgb(255, 205, 208), Stroke = rgb(255, 50, 62), Thick = 2.6, Fade = 0.35, Edge = rgb(255, 90, 100)},
            hacker = {Back = two(rgb(6, 52, 26), rgb(2, 16, 8)), Text = rgb(120, 255, 165), Font = Enum.Font.Code, Edge = rgb(60, 220, 120), Rain = true, Glitch = true},
            branco = {Back = two(rgb(40, 40, 52), rgb(12, 12, 16)), Text = white, Stroke = white, Thick = 2.4, Fade = 0.72, Edge = rgb(200, 200, 215), Big = true},
            coroa = {Back = two(rgb(70, 26, 122), rgb(24, 8, 46)), Text = white, Fill = two(rgb(236, 205, 255), rgb(156, 84, 255)), Edge = rgb(170, 110, 255), Icon = "crown", IconColor = rgb(255, 205, 90)},
            ouro = {Back = stripes(rgb(92, 62, 12), rgb(44, 28, 4), 6), Text = white, Fill = ColorSequence.new({
                ColorSequenceKeypoint.new(0, rgb(255, 246, 200)), ColorSequenceKeypoint.new(0.48, rgb(255, 205, 80)), ColorSequenceKeypoint.new(0.52, rgb(208, 138, 28)), ColorSequenceKeypoint.new(1, rgb(255, 224, 120))
            }), Edge = rgb(255, 205, 90)},
            contorno = {Back = two(rgb(18, 40, 78), rgb(6, 14, 30)), Text = rgb(12, 26, 52), Stroke = rgb(100, 180, 255), Thick = 1.6, Fade = 0, Edge = rgb(100, 180, 255)},
            fogo = {Back = two(rgb(104, 34, 6), rgb(34, 8, 4)), Text = white, Fill = two(rgb(255, 236, 130), rgb(255, 92, 36)), Edge = rgb(255, 140, 50), Icon = "flame", IconColor = rgb(255, 150, 50)},
            arcade = {Back = two(rgb(74, 14, 46), rgb(26, 5, 18)), Text = white, Font = Enum.Font.Arcade, Fill = ColorSequence.new({
                ColorSequenceKeypoint.new(0, rgb(255, 96, 106)), ColorSequenceKeypoint.new(0.5, white), ColorSequenceKeypoint.new(1, rgb(110, 230, 150))
            }), FillAcross = true, Edge = rgb(235, 110, 170)}
        }
    end
    local CardCycle = {"neon", "contorno", "ouro", "coroa", "fogo", "branco", "arcade", "hacker"}

    -- pergunta um texto num cartãozinho dentro do hub, no alto para o teclado do celular não tampar
    function Plus.AskText(win, title, placeholder, onSave)
        local main = win._Internal.MainFrame
        if main:FindFirstChild("LyraAsk") then return end
        local white, black = Color3.new(1, 1, 1), Color3.new(0, 0, 0)
        local left, right = Theme["Color Theme"], Theme["Color Element Stroke"]
        local root = Create("TextButton", main, {
            Name = "LyraAsk", Size = UDim2.fromScale(1, 1), BackgroundColor3 = black, BackgroundTransparency = 1, BorderSizePixel = 0,
            Text = "", AutoButtonColor = false, Active = true, ZIndex = 400
        })
        root:SetAttribute("LyraNoTranslate", true)
        Make("Corner", root, UDim.new(0, 16))
        TweenService:Create(root, TweenInfo.new(0.18), {BackgroundTransparency = 0.4}):Play()
        local card = Create("TextButton", root, {
            Name = "Card", Size = UDim2.fromOffset(270, 124), Position = UDim2.new(0.5, 0, 0, 44), AnchorPoint = Vector2.new(0.5, 0),
            BackgroundColor3 = white, BorderSizePixel = 0, Text = "", AutoButtonColor = false, ZIndex = 401
        })
        Make("Corner", card, UDim.new(0, 20))
        Create("UIGradient", card, {Name = "LyraWheelFill", Rotation = 20, Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, left:Lerp(black, 0.74)), ColorSequenceKeypoint.new(0.55, left:Lerp(black, 0.9)), ColorSequenceKeypoint.new(1, right:Lerp(black, 0.68))
        })})
        redzlib._GlassRim(card)
        Create("TextLabel", card, {
            Name = "Title", Size = UDim2.new(1, -36, 0, 20), Position = UDim2.fromOffset(18, 10), BackgroundTransparency = 1, Font = Enum.Font.GothamBold,
            TextSize = 14, TextColor3 = white, TextXAlignment = "Left", Text = title, ZIndex = 402
        })
        local box = Create("TextBox", card, {
            Name = "Box", Size = UDim2.new(1, -36, 0, 32), Position = UDim2.fromOffset(18, 36), BackgroundColor3 = black, BackgroundTransparency = 0.6, BorderSizePixel = 0,
            Font = Enum.Font.Gotham, TextSize = 12, TextColor3 = white, PlaceholderText = placeholder, PlaceholderColor3 = Color3.fromRGB(170, 165, 172),
            Text = "", ClearTextOnFocus = false, TextXAlignment = "Left", ZIndex = 402
        }, {Create("UIPadding", {PaddingLeft = UDim.new(0, 12), PaddingRight = UDim.new(0, 12)})})
        Make("Corner", box, UDim.new(0, 12))
        redzlib._GlassRim(box)
        local function close() if root.Parent then root:Destroy() end end
        local cancel = Create("TextButton", card, {
            Name = "Cancel", Size = UDim2.fromOffset(80, 28), Position = UDim2.new(1, -116, 1, -12), AnchorPoint = Vector2.new(1, 1), BackgroundTransparency = 1,
            Text = T("Cancel"), Font = Enum.Font.Gotham, TextSize = 12, TextColor3 = white, TextTransparency = 0.3, AutoButtonColor = false, ZIndex = 402
        })
        local save = Create("TextButton", card, {
            Name = "Save", Size = UDim2.fromOffset(92, 28), Position = UDim2.new(1, -18, 1, -12), AnchorPoint = Vector2.new(1, 1), BackgroundColor3 = left,
            BorderSizePixel = 0, Text = T("Save"), Font = Enum.Font.GothamBold, TextSize = 12, TextColor3 = white, AutoButtonColor = false, ZIndex = 402
        })
        Make("Corner", save, UDim.new(1, 0))
        redzlib._GlassRim(save)
        cancel.Activated:Connect(close)
        root.Activated:Connect(close)
        save.Activated:Connect(function()
            local text = box.Text:gsub("[%c]", " "):gsub("^%s+", ""):gsub("%s+$", "")
            if text == "" then return end
            close()
            onSave(text)
        end)
        return root
    end

    function Plus.AddCards(win, tab, cfg)
        cfg = cfg or {}
        local cont, naming = tab.Cont, cfg.Look == "name"
        local white, black = Color3.new(1, 1, 1), Color3.new(0, 0, 0)
        local title = cfg.Title or cfg.Name or cfg[1] or tab.Name
        local where = RootFolder() .. "::" .. tostring(tab.Name) .. "::" .. tostring(title)
        Save.CardView = type(Save.CardView) == "table" and Save.CardView or {}
        Save.MyNames = type(Save.MyNames) == "table" and Save.MyNames or {}
        local Cards = {Items = {}, List = Save.CardView[where] == "list" or (Save.CardView[where] == nil and cfg.View == "list")}
        local quick = TweenInfo.new(0.3, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)

        Plus.NoDecorate += 1
        local section = tab:AddSection({title})
        Plus.NoDecorate -= 1
        local all = cont:GetChildren()
        local header = all[#all]
        local switch = Create("TextButton", header, {
            Name = "LyraCardSwitch", Size = UDim2.fromOffset(74, 20), Position = UDim2.new(1, 0, 0.5, 0), AnchorPoint = Vector2.new(1, 0.5), BackgroundColor3 = white,
            BackgroundTransparency = 0.9, BorderSizePixel = 0, Text = "", AutoButtonColor = false, ZIndex = 3
        })
        switch:SetAttribute("LyraNoTranslate", true)
        Make("Corner", switch, UDim.new(1, 0))
        redzlib._GlassRim(switch)
        local switchIcon = Create("ImageLabel", switch, {
            Name = "Icon", Size = UDim2.fromOffset(11, 11), Position = UDim2.new(0, 10, 0.5, 0), AnchorPoint = Vector2.new(0, 0.5), BackgroundTransparency = 1, ImageColor3 = white, ZIndex = 4
        })
        local switchText = Create("TextLabel", switch, {
            Name = "Title", Size = UDim2.new(1, -28, 1, 0), Position = UDim2.fromOffset(25, 0), BackgroundTransparency = 1, Font = Enum.Font.GothamBold, TextSize = 9,
            TextColor3 = white, TextXAlignment = "Left", TextTruncate = "AtEnd", ZIndex = 4
        })
        local grid = Create("Frame", cont, {Name = "LyraCards", Size = UDim2.new(1, 0, 0, 0), BackgroundTransparency = 1})
        Cards.Frame = grid

        local function paintEdge(item, animated)
            local edge, on = item.Edge, item.Chosen
            local props = {Thickness = on and 2.4 or 1.2, Transparency = on and 0 or 0.45, Color = on and Color3.fromRGB(52, 199, 89) or item.EdgeColor}
            if animated then TweenService:Create(edge, quick, props):Play() else for k, v in pairs(props) do edge[k] = v end end
        end
        -- lista: igual às outras funções. cartões: desenho grande e nome embaixo.
        local function dress(item, width)
            local list = Cards.List
            item.Fill.Visible = not list
            item.Button.BackgroundTransparency = list and item.ListAlpha or 1
            if item.TwoTone then item.TwoTone.Enabled = list end
            item.Arrow.Visible = list and not item.IsCreate
            for _, inst in ipairs(item.OnlyCard) do inst.Visible = not list end
            local icon, label = item.Icon, item.Label
            local look = item.Look
            label.Font = list and Enum.Font.Gotham or look and look.Font or Enum.Font.GothamBold
            label.TextColor3 = list and Theme["Color Text"] or look and look.Text or white
            if item.TextFill then item.TextFill.Enabled = not list end
            if item.TextStroke then item.TextStroke.Enabled = not list end
            if list then
                label.TextSize, label.TextXAlignment = 10, "Left"
                label.Position, label.Size = UDim2.fromOffset(icon and 32 or 10, 0), UDim2.new(1, icon and -58 or -36, 1, 0)
                if icon then icon.Visible, icon.Size, icon.Position, icon.ImageTransparency = true, UDim2.fromOffset(14, 14), UDim2.new(0, 17, 0.5, 0), 0.1 end
            elseif item.IsCreate then
                label.TextSize, label.TextXAlignment = 12, "Center"
                label.Position, label.Size = UDim2.new(), UDim2.fromScale(1, 1)
            elseif naming then
                local crown = icon and look and look.Icon
                local max = look and look.Big and 28 or crown and 17 or 20
                label.TextSize = math.clamp(math.floor((width - 26) / (math.max(utf8.len(label.Text) or #label.Text, 1) * 0.74)), 9, max)
                label.TextXAlignment = "Center"
                label.Position, label.Size = UDim2.new(0, 6, 0, crown and 13 or 0), UDim2.new(1, -12, 1, crown and -13 or 0)
                if icon then icon.Visible, icon.Size, icon.Position, icon.ImageTransparency = crown ~= nil, UDim2.fromOffset(17, 17), UDim2.new(0.5, 0, 0, 17), 0 end
            else
                label.TextSize, label.TextXAlignment = 10, "Center"
                label.Position, label.Size = UDim2.new(0, 4, 1, -24), UDim2.new(1, -8, 0, 18)
                icon.Visible, icon.Size, icon.Position, icon.ImageTransparency = true, UDim2.fromOffset(32, 32), UDim2.new(0.5, 0, 0, 29), 0
            end
            for _, ghost in ipairs(item.Ghosts or {}) do
                ghost.TextSize, ghost.Size = label.TextSize, label.Size
                ghost.Position = label.Position + UDim2.fromOffset(ghost:GetAttribute("LyraShift") or 0, 0)
            end
        end
        local function layout(animated)
            local k = PageScale(win, grid)
            local full = grid.AbsoluteSize.X / k
            if full <= 0 then full = 380 end
            local list, gap = Cards.List, Cards.List and 5 or 8
            local columns = list and 1 or math.max(1, math.floor((full + gap) / ((naming and 172 or 112) + gap)))
            local h = list and 25 or naming and 64 or 74
            local width = (full - gap * (columns - 1)) / columns
            local n = 0
            for _, item in ipairs(Cards.Items) do
                local span = item.IsCreate and not list and n % columns == 0 and columns or 1 -- sozinho na linha: ocupa ela toda
                local col, row = n % columns, math.floor(n / columns)
                local pos = UDim2.new(col / columns, col * gap / columns, 0, row * (h + gap))
                local size = UDim2.new(span / columns, -gap * (columns - span) / columns, 0, item.IsCreate and span > 1 and 40 or h)
                if animated then
                    TweenService:Create(item.Button, quick, {Position = pos, Size = size}):Play()
                else
                    item.Button.Position, item.Button.Size = pos, size
                end
                dress(item, width)
                n = n + 1
                item.Bottom = row * (h + gap) + size.Y.Offset
            end
            local last = Cards.Items[#Cards.Items]
            grid.Size = UDim2.new(1, 0, 0, last and last.Bottom or 0)
            switchIcon.Image = list and redzlib.Icons.grid or redzlib.Icons.list
            switchText.Text = T(list and "ViewCards" or "ViewList")
        end
        Cards.Layout = layout

        local function choose(item)
            for _, other in ipairs(Cards.Items) do
                if other.Chosen and other ~= item then other.Chosen = false; paintEdge(other, true) end
            end
            item.Chosen = true
            paintEdge(item, true)
            item.Token = (item.Token or 0) + 1
            local my = item.Token
            item.Check.Visible = not Cards.List
            item.CheckScale.Scale = 0.4
            TweenService:Create(item.CheckScale, TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Scale = 1}):Play()
            if naming then return end -- nome aplicado continua marcado
            task.delay(1.6, function() -- ferramenta: mostra que pegou e volta
                if my ~= item.Token or not item.Button.Parent then return end
                item.Chosen, item.Check.Visible = false, false
                paintEdge(item, true)
            end)
        end

        local function build(data)
            local name = tostring(data.Name or data.Title or data[1] or "?")
            local color = typeof(data.Color) == "Color3" and data.Color or Color3.fromRGB(120, 126, 146)
            local look = naming and not data.IsCreate and (CardLooks[data.Style] or CardLooks[CardCycle[#Cards.Items % #CardCycle + 1]]) or nil
            local item = {Name = name, OnlyCard = {}, Look = look, IsCreate = data.IsCreate, EdgeColor = look and look.Edge or data.IsCreate and white or color:Lerp(white, 0.35)}
            local button = Make("Button", grid, {Name = "Card", Size = UDim2.new(0.3, 0, 0, 74)})
            button.ClipsDescendants = true
            button:SetAttribute("LyraNoTranslate", naming or nil)
            item.Button, item.ListAlpha, item.TwoTone = button, button.BackgroundTransparency, button:FindFirstChild("LyraTwoTone")
            local z = button.ZIndex
            local fill = Create("Frame", button, {Name = "Fill", Size = UDim2.new(1, -4, 1, -4), Position = UDim2.fromOffset(2, 2), BackgroundColor3 = white, BackgroundTransparency = data.IsCreate and 0.93 or 0, BorderSizePixel = 0, ZIndex = z})
            fill:SetAttribute("LyraNoXmas", true)
            Make("Corner", fill, UDim.new(0, 16))
            if not data.IsCreate then
                local shade = Create("UIGradient", fill, {Name = "LyraWheelFill", Rotation = look and 28 or 55, Color = look and look.Back or ColorSequence.new(color:Lerp(black, 0.52), color:Lerp(black, 0.86))})
                shade:SetAttribute("LyraNoXmas", true)
            end
            item.Fill = fill
            item.Edge = Create("UIStroke", fill, {Name = "Edge", Color = item.EdgeColor, Thickness = 1.2, Transparency = 0.45, ApplyStrokeMode = "Border"})
            item.Edge:SetAttribute("LyraNoXmas", true)
            local image = not data.IsCreate and (data.Icon or look and look.Icon) or nil
            if not naming and not data.IsCreate then
                for i, size in ipairs({50, 38}) do -- brilho atrás do desenho
                    local glow = Create("Frame", button, {
                        Name = "Glow", Size = UDim2.fromOffset(size, size), Position = UDim2.new(0.5, 0, 0, 29), AnchorPoint = Vector2.new(0.5, 0.5),
                        BackgroundColor3 = color, BackgroundTransparency = i == 1 and 0.86 or 0.8, BorderSizePixel = 0, ZIndex = z + 1
                    })
                    glow:SetAttribute("LyraNoXmas", true)
                    Make("Corner", glow, UDim.new(1, 0))
                    table.insert(item.OnlyCard, glow)
                end
            end
            if look and look.Rain then
                local lines = {}
                for r = 1, 7 do
                    local line = {}
                    for i = 1, 40 do line[i] = (r * 7 + i * i * 3 + i * r) % 5 < 2 and "0 " or (i * r) % 7 < 2 and "  " or "1 " end
                    lines[r] = table.concat(line)
                end
                local rain = Create("TextLabel", button, {
                    Name = "Rain", Size = UDim2.new(1, -8, 1, -4), Position = UDim2.fromOffset(4, 2), BackgroundTransparency = 1, Font = Enum.Font.Code, TextSize = 9, TextColor3 = Color3.fromRGB(70, 230, 130),
                    TextTransparency = 0.84, TextXAlignment = "Left", TextYAlignment = "Top", Text = table.concat(lines, "\n"), ZIndex = z + 1
                })
                rain:SetAttribute("LyraNoTranslate", true)
                table.insert(item.OnlyCard, rain)
            end
            if image then
                item.Icon = Create("ImageLabel", button, {
                    Name = "Icon", AnchorPoint = Vector2.new(0.5, 0.5), BackgroundTransparency = 1, Image = redzlib:GetIcon(image), ScaleType = Enum.ScaleType.Fit,
                    ImageColor3 = look and look.IconColor or data.IsCreate and white or color:Lerp(white, 0.62), ZIndex = z + 2
                })
                item.Icon:SetAttribute("LyraNoXmas", true)
            end
            if look and look.Glitch then
                item.Ghosts = {}
                for i, tint in ipairs({Color3.fromRGB(255, 40, 80), Color3.fromRGB(40, 160, 255)}) do
                    local ghost = Create("TextLabel", button, {Name = "Ghost", BackgroundTransparency = 1, Font = look.Font, TextColor3 = tint, TextTransparency = 0.3, Text = "", ZIndex = z + 2})
                    ghost:SetAttribute("LyraShift", i == 1 and -1.5 or 1.5)
                    ghost:SetAttribute("LyraNoTranslate", true)
                    table.insert(item.Ghosts, ghost)
                    table.insert(item.OnlyCard, ghost)
                end
            end
            item.Label = Create("TextLabel", button, {Name = "Title", BackgroundTransparency = 1, Text = name, TextTruncate = "AtEnd", RichText = false, ZIndex = z + 3})
            if naming then item.Label:SetAttribute("LyraNoTranslate", true) end
            item.Label:SetAttribute("LyraNoXmas", true)
            if look and look.Fill then item.TextFill = Create("UIGradient", item.Label, {Name = "LyraWheelFill", Rotation = look.FillAcross and 0 or 90, Color = look.Fill}) end
            if look and look.Stroke then
                item.TextStroke = Create("UIStroke", item.Label, {Name = "TextGlow", Color = look.Stroke, Thickness = look.Thick, Transparency = look.Fade})
                item.TextStroke:SetAttribute("LyraNoXmas", true)
            end
            item.Arrow = InsertTheme(Create("ImageLabel", button, {
                Name = "Arrow", Size = UDim2.fromOffset(14, 14), Position = UDim2.new(1, -10, 0.5, 0), AnchorPoint = Vector2.new(1, 0.5), BackgroundTransparency = 1,
                Image = redzlib.Icons.chevronright, ImageColor3 = Theme["Color Text"], ZIndex = z + 2
            }), "Text")
            item.Check = Create("Frame", button, {
                Name = "Check", Size = UDim2.fromOffset(17, 17), Position = UDim2.new(1, -14, 0, 14), AnchorPoint = Vector2.new(0.5, 0.5), BackgroundColor3 = Color3.fromRGB(52, 199, 89),
                BorderSizePixel = 0, Visible = false, ZIndex = z + 4
            })
            Make("Corner", item.Check, UDim.new(1, 0))
            item.CheckScale = Create("UIScale", item.Check, {})
            Create("ImageLabel", item.Check, {
                Name = "Icon", Size = UDim2.fromOffset(11, 11), Position = UDim2.fromScale(0.5, 0.5), AnchorPoint = Vector2.new(0.5, 0.5), BackgroundTransparency = 1,
                Image = redzlib.Icons.check, ImageColor3 = white, ZIndex = z + 5
            })

            local press = Create("UIScale", button, {Name = "LyraButtonScale"})
            local function squeeze(down)
                TweenService:Create(press, TweenInfo.new(down and 0.08 or 0.26, down and Enum.EasingStyle.Quad or Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Scale = down and 0.95 or 1}):Play()
            end
            button.InputBegan:Connect(function(input) if IsPointer(input) then squeeze(true) end end)
            button.InputEnded:Connect(function(input) if IsPointer(input) then squeeze(false) end end)
            button.MouseLeave:Connect(function() squeeze(false) end)
            return item
        end

        function Cards:Add(data, at)
            local item = build(data)
            table.insert(Cards.Items, at or #Cards.Items + 1, item)
            local callback = data.Callback or data[2]
            local obj = {}
            local function run()
                if type(callback) == "function" then
                    task.spawn(function()
                        local ok, err = pcall(callback, item.Name)
                        if not ok then warn("[Lyra Plus] " .. item.Name .. ": " .. tostring(err)) end
                    end)
                end
            end
            function obj:Press() run(); choose(item) end
            function obj:Callback(fn) local old = callback; callback = function(...) if type(old) == "function" then task.spawn(old, ...) end fn(...) end end
            function obj:Destroy()
                local i = table.find(Cards.Items, item)
                if i then table.remove(Cards.Items, i) end
                item.Button:Destroy()
                layout(true)
            end
            item.Button.Activated:Connect(function()
                obj:Press()
                if not tab.SilentNotices then redzlib:ActionNotice(item.Name, nil) end
            end)
            local ok, err = pcall(Plus.Decorate, win, tab, obj, item.Button, "Button", {Name = item.Name, Tooltip = data.Tooltip, Locked = data.Locked or nil})
            if not ok then warn("[Lyra Plus] AddCards: " .. tostring(err)) end
            item.Object = obj
            for _, ghost in ipairs(item.Ghosts or {}) do ghost.Text = item.Name end
            paintEdge(item, false)
            return obj, item
        end
        for _, data in ipairs(cfg.Items or cfg[2] or {}) do Cards:Add(data) end

        -- "Criar o meu": a pessoa escreve o próprio nome e ele vira um cartão, guardado para as próximas vezes
        if type(cfg.Create) == "function" then
            local mine = {}
            for _, name in ipairs(type(Save.MyNames[where]) == "table" and Save.MyNames[where] or {}) do if type(name) == "string" and name ~= "" then table.insert(mine, name) end end
            local function store() Save.MyNames[where] = #mine > 0 and mine or nil; Persist() end
            local maker
            local function addMine(name)
                local at = maker and table.find(Cards.Items, maker) or #Cards.Items + 1
                local obj, item = Cards:Add({Name = name, Style = CardCycle[(#mine - 1) % #CardCycle + 1], Callback = function() cfg.Create(name) end}, at)
                -- lixeira: o primeiro toque pergunta, o segundo apaga
                local bin = Create("TextButton", item.Button, {
                    Name = "Delete", Size = UDim2.fromOffset(28, 24), Position = UDim2.new(1, 0, 1, 0), AnchorPoint = Vector2.new(1, 1), BackgroundColor3 = Color3.fromRGB(222, 44, 58), BackgroundTransparency = 1,
                    BorderSizePixel = 0, Text = "", Font = Enum.Font.GothamBold, TextSize = 8, TextColor3 = white, AutoButtonColor = false, ZIndex = item.Button.ZIndex + 6
                })
                bin:SetAttribute("LyraNoTranslate", true)
                Make("Corner", bin, UDim.new(1, 0))
                local icon = Create("ImageLabel", bin, {
                    Name = "Icon", Size = UDim2.fromOffset(11, 11), Position = UDim2.fromScale(0.5, 0.5), AnchorPoint = Vector2.new(0.5, 0.5), BackgroundTransparency = 1,
                    Image = redzlib.Icons.trash, ImageColor3 = white, ImageTransparency = 0.4, ZIndex = item.Button.ZIndex + 7
                })
                table.insert(item.OnlyCard, bin)
                local asking = 0
                bin.Activated:Connect(function()
                    if bin.Text ~= "" then
                        local i = table.find(mine, name)
                        if i then table.remove(mine, i) end
                        store()
                        obj:Destroy()
                        return
                    end
                    asking = asking + 1
                    local my = asking
                    bin.Text, icon.Visible, bin.BackgroundTransparency, bin.Size, bin.Position = T("Sure"), false, 0, UDim2.fromOffset(50, 18), UDim2.new(1, -5, 1, -5)
                    task.delay(2.5, function()
                        if my ~= asking or not bin.Parent then return end
                        bin.Text, icon.Visible, bin.BackgroundTransparency, bin.Size, bin.Position = "", true, 1, UDim2.fromOffset(28, 24), UDim2.new(1, 0, 1, 0)
                    end)
                end)
                return obj
            end
            for i, name in ipairs(table.clone(mine)) do
                local keep = mine
                mine = {table.unpack(keep, 1, i)}
                addMine(name)
                mine = keep
            end
            maker = build({Name = "+  " .. T("CreateMine"), IsCreate = true})
            table.insert(Cards.Items, maker)
            paintEdge(maker, false)
            maker.Button.Activated:Connect(function()
                Plus.AskText(win, T("CreateMine"), T("YourName"), function(name)
                    if utf8.len(name) and utf8.len(name) > 24 then name = name:sub(1, utf8.offset(name, 25) - 1) end
                    if not table.find(mine, name) then table.insert(mine, name); store(); addMine(name); layout(true) end
                    for _, item in ipairs(Cards.Items) do if item.Name == name and item.Object then item.Object:Press() end end
                end)
            end)
            Plus.OnLanguage(function() if maker.Button.Parent then maker.Label.Text = "+  " .. T("CreateMine") end end)
        end

        function Cards:SetView(view)
            Cards.List = view == "list"
            Save.CardView[where] = Cards.List and "list" or "cards"
            Persist()
            for _, item in ipairs(Cards.Items) do if item.Chosen then item.Check.Visible = not Cards.List end end
            layout(true)
        end
        function Cards:GetView() return Cards.List and "list" or "cards" end
        function Cards:Visible(value) grid.Visible = value ~= false; header.Visible = value ~= false end
        function Cards:Destroy()
            for _, item in ipairs(table.clone(Cards.Items)) do if item.Object then pcall(function() item.Object:Destroy() end) end end
            grid:Destroy(); header:Destroy()
        end
        switch.Activated:Connect(function() Cards:SetView(Cards.List and "cards" or "list") end)
        Plus.OnLanguage(function() if switch.Parent then switchText.Text = T(Cards.List and "ViewCards" or "ViewList") end end)
        local width = 0
        local function refit()
            local now = grid.AbsoluteSize.X / PageScale(win, grid)
            if math.abs(now - width) > 0.8 and now > 0 then width = now; layout(false) end
        end
        grid:GetPropertyChangedSignal("AbsoluteSize"):Connect(refit)
        table.insert(win._Plus.Relayout, refit)
        layout(false)
        Cards.Section = section
        return Cards
    end

    -- Lyra Studio: escolher o desenho das toggles olhando cada um funcionando
    function Plus.AddTogglePicker(win, tab)
        local cont = tab.Cont
        local white, black = Color3.new(1, 1, 1), Color3.new(0, 0, 0)
        Plus.NoDecorate += 1
        tab:AddSection({"ESTILO DA TOGGLE"})
        Plus.NoDecorate -= 1
        local all = cont:GetChildren()
        all[#all].LayoutOrder = -20
        local grid = Create("Frame", cont, {Name = "LyraToggleLooks", Size = UDim2.new(1, 0, 0, 0), BackgroundTransparency = 1, LayoutOrder = -19})
        grid:SetAttribute("LyraNoTranslate", true)
        local cards = {}
        local function paint()
            for name, card in pairs(cards) do
                local on = Settings.ToggleLook == name
                card.Edge.Color, card.Edge.Thickness, card.Edge.Transparency = on and Color3.fromRGB(52, 199, 89) or white, on and 2.2 or 1, on and 0 or 0.75
                card.Check.Visible = on
            end
        end
        for i, name in ipairs(redzlib.ToggleLooks) do
            local card = Create("TextButton", grid, {
                Name = "Look", BackgroundColor3 = Color3.fromRGB(14, 18, 18), BackgroundTransparency = 0.12, BorderSizePixel = 0, Text = "", AutoButtonColor = false
            })
            Make("Corner", card, UDim.new(0, 16))
            local edge = Create("UIStroke", card, {Name = "Edge", Color = white, ApplyStrokeMode = "Border"})
            edge:SetAttribute("LyraNoXmas", true)
            local big = Create("Frame", card, {Name = "On", Size = UDim2.fromOffset(42, 22), Position = UDim2.fromOffset(14, 13), BackgroundTransparency = 1})
            Create("UIScale", big, {Scale = 1.5})
            BuildToggle(big, {Name = "Anti Sit", Look = name, On = true, Position = UDim2.fromScale(0, 0.5), AnchorPoint = Vector2.new(0, 0.5)})
            local small = Create("Frame", card, {Name = "Off", Size = UDim2.fromOffset(42, 22), Position = UDim2.new(1, -14, 0, 18), AnchorPoint = Vector2.new(1, 0), BackgroundTransparency = 1})
            BuildToggle(small, {Name = "Anti Sit", Look = name, On = false, Position = UDim2.fromScale(1, 0.5), AnchorPoint = Vector2.new(1, 0.5)})
            Create("TextLabel", card, {
                Name = "Title", Size = UDim2.new(1, -44, 0, 16), Position = UDim2.new(0, 14, 1, -22), BackgroundTransparency = 1, Font = Enum.Font.GothamBold, TextSize = 12,
                TextColor3 = white, TextXAlignment = "Left", Text = name
            })
            local check = Create("Frame", card, {
                Name = "Check", Size = UDim2.fromOffset(17, 17), Position = UDim2.new(1, -12, 1, -14), AnchorPoint = Vector2.new(1, 0.5), BackgroundColor3 = Color3.fromRGB(52, 199, 89), BorderSizePixel = 0, Visible = false
            })
            check:SetAttribute("LyraNoXmas", true)
            Make("Corner", check, UDim.new(1, 0))
            Create("ImageLabel", check, {
                Name = "Icon", Size = UDim2.fromOffset(11, 11), Position = UDim2.fromScale(0.5, 0.5), AnchorPoint = Vector2.new(0.5, 0.5), BackgroundTransparency = 1,
                Image = redzlib.Icons.check, ImageColor3 = white, ZIndex = 2
            })
            card.Activated:Connect(function() redzlib:SetToggleStyle(name) end)
            cards[name] = {Frame = card, Edge = edge, Check = check, Index = i}
        end
        local function place()
            local full = grid.AbsoluteSize.X / PageScale(win, grid)
            local columns = full > 450 and 3 or 2
            for _, card in pairs(cards) do
                local col, row = (card.Index - 1) % columns, math.floor((card.Index - 1) / columns)
                card.Frame.Position = UDim2.new(col / columns, col * 8 / columns, 0, row * 84)
                card.Frame.Size = UDim2.new(1 / columns, -8 * (columns - 1) / columns, 0, 76)
            end
            grid.Size = UDim2.new(1, 0, 0, math.ceil(#redzlib.ToggleLooks / columns) * 84 - 8)
        end
        grid:GetPropertyChangedSignal("AbsoluteSize"):Connect(place)
        table.insert(win._Plus.Relayout, place)
        place()
        paint()
        redzlib._OnToggleLook = paint
    end

    -- ============================== RODA RÁPIDA ==============================
    -- Segura o logo e as funções favoritas (até 6) abrem em volta dele.
    function Plus.SetupWheel(win)
        local I = win._Internal
        local Wheel = {Anchor = nil}
        win._Plus.Wheel = Wheel
        local R, RING, SLOT, CORE, MAX = 138, 95, 46, 92, 6

        local function favorites()
            local list = {}
            for _, e in ipairs(Registry) do
                if #list >= MAX then break end
                if e.Window == win and Save.Favorites[e.Key] and (e.Kind == "Toggle" or e.Kind == "Button") and not e.Locked and e.Frame and e.Frame.Parent then
                    table.insert(list, e)
                end
            end
            return list
        end
        local function tabIcon(entry)
            for _, info in ipairs(redzlib.Tabs) do
                if info.func == entry.Tab and type(info.TabInfo.Icon) == "string" then return info.TabInfo.Icon end
            end
            return redzlib.Icons.star
        end

        function Wheel.Close()
            local root = Wheel.Root
            if not root then return end
            Wheel.Root = nil
            local disc = root:FindFirstChild("Disc")
            local scale = disc and disc:FindFirstChild("Pop")
            TweenService:Create(root, TweenInfo.new(0.16), {BackgroundTransparency = 1}):Play()
            if scale then TweenService:Create(scale, TweenInfo.new(0.16, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {Scale = 0.2}):Play() end
            task.delay(0.16, function() root:Destroy() end)
        end

        function Wheel.Open(anchor)
            if Wheel.Root then Wheel.Close() return end
            anchor = anchor or Wheel.Anchor
            local view = ViewSize()
            local center = view / 2
            if anchor and anchor.Parent then
                center = ToLocal(anchor.AbsolutePosition) + anchor.AbsoluteSize / GuiScale() / 2
            end
            -- perto da borda a roda vem um pouco para dentro, para caber inteira
            local m = R + 8
            center = Vector2.new(view.X > m * 2 and math.clamp(center.X, m, view.X - m) or view.X / 2, view.Y > m * 2 and math.clamp(center.Y, m, view.Y - m) or view.Y / 2)

            local root = Create("TextButton", ScreenGui, {
                Name = "LyraWheel", Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(0, 0, 0), BackgroundTransparency = 1,
                BorderSizePixel = 0, Text = "", AutoButtonColor = false, ZIndex = 900, Active = true
            })
            Wheel.Root = root
            TweenService:Create(root, TweenInfo.new(0.2), {BackgroundTransparency = 0.55}):Play()
            root.Activated:Connect(Wheel.Close)
            local disc = Create("Frame", root, {
                Name = "Disc", Size = UDim2.fromOffset(R * 2, R * 2), Position = UDim2.fromOffset(center.X, center.Y), AnchorPoint = Vector2.new(0.5, 0.5),
                BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 0.1, BorderSizePixel = 0, ZIndex = 901, Active = true
            })
            Make("Corner", disc, UDim.new(1, 0))
            local black = Color3.new(0, 0, 0)
            local left, right = Theme["Color Theme"], Theme["Color Element Stroke"]
            Create("UIGradient", disc, {Name = "LyraWheelFill", Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, left:Lerp(black, 0.7)), ColorSequenceKeypoint.new(0.5, left:Lerp(black, 0.92)), ColorSequenceKeypoint.new(1, right:Lerp(black, 0.62))
            })})
            redzlib._GlassRim(disc, 1.4)
            local pop = Create("UIScale", disc, {Name = "Pop", Scale = 0.55})
            TweenService:Create(pop, TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Scale = 1}):Play()

            -- logo no meio
            local image = anchor and anchor:IsA("ImageButton") and anchor.Image or I.TitleIcon.Image
            local core = Create("ImageButton", disc, {
                Name = "Core", Size = UDim2.fromOffset(CORE, CORE), Position = UDim2.fromScale(0.5, 0.5), AnchorPoint = Vector2.new(0.5, 0.5),
                BackgroundColor3 = Color3.fromRGB(12, 8, 14), BackgroundTransparency = 0.1, BorderSizePixel = 0, Image = image, ScaleType = Enum.ScaleType.Fit,
                AutoButtonColor = false, ZIndex = 903
            })
            Make("Corner", core, UDim.new(1, 0))
            redzlib._GlassRim(core)
            core.Activated:Connect(function()
                Wheel.Close()
                if Save.WheelTap then win:Open() end -- no modo "um toque", o meio abre o hub
            end)

            local list = favorites()
            local slots = {}
            for _, e in ipairs(list) do table.insert(slots, {Entry = e, Icon = tabIcon(e), Text = e.TitleLabel and e.TitleLabel.Text or e.Title}) end
            if #slots < MAX then table.insert(slots, {Icon = redzlib.Icons.plus, Text = T("WheelAdd")}) end
            for i, slot in ipairs(slots) do
                local angle = -math.pi / 2 + (i - 1) * (math.pi * 2 / #slots)
                local target = UDim2.new(0.5, math.cos(angle) * RING, 0.5, math.sin(angle) * RING - 6)
                local button = Create("TextButton", disc, {
                    Name = "Slot", Size = UDim2.fromOffset(SLOT, SLOT), Position = UDim2.fromScale(0.5, 0.5), AnchorPoint = Vector2.new(0.5, 0.5),
                    BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 0.86, BorderSizePixel = 0, Text = "", AutoButtonColor = false, ZIndex = 904
                })
                Make("Corner", button, UDim.new(1, 0))
                redzlib._GlassRim(button)
                local icon = Create("ImageLabel", button, {
                    Name = "Icon", Size = UDim2.fromOffset(22, 22), Position = UDim2.fromScale(0.5, 0.5), AnchorPoint = Vector2.new(0.5, 0.5),
                    BackgroundTransparency = 1, Image = slot.Icon, ImageColor3 = Color3.new(1, 1, 1), ScaleType = Enum.ScaleType.Fit, ZIndex = 905
                })
                Create("TextLabel", button, {
                    Name = "Label", Size = UDim2.fromOffset(78, 12), Position = UDim2.new(0.5, 0, 1, 3), AnchorPoint = Vector2.new(0.5, 0),
                    BackgroundTransparency = 1, Text = slot.Text, TextColor3 = Color3.new(1, 1, 1), Font = Enum.Font.GothamBold, TextSize = 10,
                    TextTruncate = "AtEnd", ZIndex = 905
                })
                local function paint(animated)
                    if not slot.Entry or slot.Entry.Kind ~= "Toggle" then return end
                    local on = slot.Entry.Object:Get() == true
                    local props = {BackgroundColor3 = on and ToggleOnColor() or Color3.new(1, 1, 1), BackgroundTransparency = on and 0.08 or 0.86}
                    if animated then
                        TweenService:Create(button, TweenInfo.new(0.18), props):Play()
                    else
                        for key, value in pairs(props) do button[key] = value end
                    end
                end
                paint(false)
                TweenService:Create(button, TweenInfo.new(0.32, Enum.EasingStyle.Back, Enum.EasingDirection.Out, 0, false, (i - 1) * 0.025), {Position = target}):Play()
                button.Activated:Connect(function()
                    local e = slot.Entry
                    if not e then -- "+": abre o hub e mostra como favoritar
                        Wheel.Close()
                        win:Open()
                        task.delay(0.45, function() local step = FavoriteStep(win); if step then Plus.Spotlight(win, {step}) end end)
                        return
                    end
                    icon.Size = UDim2.fromOffset(16, 16)
                    TweenService:Create(icon, TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Size = UDim2.fromOffset(22, 22)}):Play()
                    if e.Kind == "Toggle" then
                        local value = not (e.Object:Get() == true)
                        task.spawn(function() e.Object:Set(value) end)
                        task.delay(0.03, paint, true)
                    else
                        button.BackgroundTransparency = 0.4
                        TweenService:Create(button, TweenInfo.new(0.35), {BackgroundTransparency = 0.86}):Play()
                        if type(e.Object.Press) == "function" then task.spawn(function() e.Object:Press() end) end
                    end
                end)
            end
        end

        -- qualquer botão pode abrir a roda: win:SetWheelButton(meuBotao)
        function win:SetWheelButton(button)
            if typeof(button) ~= "Instance" then return end
            Wheel.Anchor = button
            OnHold(button, 0.36, function()
                if Settings.Wheel == false or Save.WheelTap or win._Locked then return end
                Wheel.Held = true
                button:SetAttribute("LyraNoDrag", true)
                Wheel.Open(button)
                Pointer.OnUp = function()
                    task.delay(0.25, function() Wheel.Held = false; if button.Parent then button:SetAttribute("LyraNoDrag", nil) end end)
                end
            end)
        end
        function win._LogoTap(button)
            if win._Locked then -- guia aberto: o logo não fecha o hub
                if type(win._Locked) == "function" then win._Locked() end
                return true
            end
            if Wheel.Held then return true end -- foi "segurar": não abre nem fecha o hub
            if Settings.Wheel ~= false and Save.WheelTap and not I.MainFrame.Visible then Wheel.Open(button) return true end
            return false
        end
        local origButton = win.AddMinimizeButton
        function win:AddMinimizeButton(cfg)
            local made = origButton(self, cfg)
            if made and made.Button then win:SetWheelButton(made.Button) end
            return made
        end
        win._Plus.Janitor:Add(function()
            if Wheel.Root then Wheel.Root:Destroy(); Wheel.Root = nil end
            if Plus.CloseSpotlight then Plus.CloseSpotlight() end
        end)
        function win:OpenWheel() Wheel.Open() end
        function win:CloseWheel() Wheel.Close() end
        function win:SetWheelMode(mode) Save.WheelTap = mode == "tap" or nil; Persist() end
    end

    -- ============================== NATAL 🎄 ==============================
    -- Neve caindo, pisca-pisca embaixo da barra de título e cores de Natal.
    -- MakeWindow({..., Christmas = false}) desliga.
    function Plus.ApplyChristmas(win)
        local I = win._Internal
        local main = I.MainFrame
        local X = {}
        local WJ = win._Plus.Janitor
        win._Plus.Christmas = X
        -- [desempenho] toda animação da decoração passa por aqui para poder ser pausada.
        -- cada grupo (neve, fogos...) só anda quando está aparecendo.
        local Tweens = {}
        local group = "geral"
        local function play(inst, info, props)
            local t = TweenService:Create(inst, info, props)
            t:Play()
            table.insert(Tweens, {Tween = t, Group = group})
            return t
        end
        local rng = Random.new()

        local red, green, gold = Color3.fromRGB(225, 45, 60), Color3.fromRGB(40, 170, 80), Color3.fromRGB(255, 205, 90)
        local rgb = Color3.fromRGB
        local function three(a, b, c)
            return ColorSequence.new({ColorSequenceKeypoint.new(0, a), ColorSequenceKeypoint.new(0.5, b), ColorSequenceKeypoint.new(1, c)})
        end
        local bg = main:FindFirstChild("LyraBackground")
        local lift = main:FindFirstChild("LyraBackgroundLift")
        local aurora = main:FindFirstChild("LyraAuroraLayer")
        local auroraGradient = aurora and aurora:FindFirstChildOfClass("UIGradient")
        -- o que cada época pinta (Roxo = as cores que o hub já tinha antes do Natal)
        local Looks = {
            ["Natal"] = {
                Bg = rgb(255, 165, 160), Lift = rgb(190, 35, 45), LiftT = 0.88,
                Aurora = rgb(150, 22, 35), AuroraT = 0.6, AuroraSeq = three(rgb(20, 130, 60), rgb(215, 35, 50), rgb(20, 130, 60)),
                Title = three(rgb(255, 95, 105), rgb(255, 250, 245), rgb(120, 235, 145)),
                Pill = three(rgb(255, 95, 105), rgb(255, 235, 170), rgb(120, 235, 145)), PillStroke = rgb(200, 30, 45),
                Candy = three(red, Color3.new(1, 1, 1), green), Sparkle = gold, Hue = 0.988, Snow = true
            },
            ["Roxo"] = {
                Bg = bg and bg.ImageColor3, Lift = lift and lift.BackgroundColor3, LiftT = lift and lift.BackgroundTransparency,
                Aurora = aurora and aurora.BackgroundColor3, AuroraT = aurora and aurora.BackgroundTransparency, AuroraSeq = auroraGradient and auroraGradient.Color,
                Title = three(rgb(190, 110, 255), rgb(252, 246, 255), rgb(150, 95, 255)),
                Pill = three(rgb(205, 130, 255), rgb(255, 240, 255), rgb(160, 110, 255)), PillStroke = rgb(120, 20, 200),
                Candy = three(rgb(160, 0, 255), Color3.new(1, 1, 1), rgb(110, 70, 255)), Sparkle = rgb(200, 140, 255), Snow = true
            },
            ["Ano Novo"] = {
                Bg = rgb(170, 198, 255), Lift = rgb(45, 85, 210), LiftT = 0.88,
                Aurora = rgb(22, 40, 130), AuroraT = 0.6, AuroraSeq = three(rgb(30, 70, 200), rgb(70, 60, 150), rgb(190, 135, 40)),
                Title = three(rgb(120, 165, 255), rgb(255, 252, 245), rgb(255, 205, 90)),
                Pill = three(rgb(255, 205, 90), rgb(255, 250, 235), rgb(130, 170, 255)), PillStroke = rgb(40, 70, 190),
                Candy = three(rgb(60, 110, 235), Color3.new(1, 1, 1), rgb(255, 195, 70)), Sparkle = gold, Hue = 0.62, Fireworks = true
            }
        }
        local season = redzlib:GetSeason()
        local look = Looks[season]
        for _, d in ipairs(main:GetDescendants()) do
            if d.Name == "LyraAmbientParticle" and d:IsA("Frame") then d.BackgroundColor3 = Color3.new(1, 1, 1) end
        end
        I.Title.TextColor3 = Color3.new(1, 1, 1)
        local titleGradient = Instance.new("UIGradient")
        titleGradient.Name = "LyraChristmasTitle"
        titleGradient.Color = look.Title
        titleGradient.Parent = I.Title
        -- neon no nome, nas mesmas cores da época, pulsando devagar
        local neon = Instance.new("UIStroke")
        neon.Name = "LyraChristmasTitleNeon"
        neon.Thickness = 1.8
        neon.Transparency = 0.35
        neon.Parent = I.Title
        local neonGradient = Instance.new("UIGradient")
        neonGradient.Name = "LyraChristmasTitle"
        neonGradient.Color = look.Title
        neonGradient.Parent = neon
        play(neon, TweenInfo.new(1.4, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {Transparency = 0.75})

        -- neve: tudo animado pelo motor do Roblox (tween infinito), sem loop em Lua.
        -- cada floco cai (holder) e balança de um lado pro outro (floco dentro do holder)
        -- mora na camada de trás: passa por baixo dos textos, das abas e das linhas
        local back = main:FindFirstChild("LyraCornerLayer") or main
        local snow = Create("Frame", back, {Name = "LyraSnow", Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ZIndex = 1, Active = false})
        group = "neve"
        for i = 1, 14 do
            local big = i % 3 == 0
            local size = big and 16 or 11
            local x = rng:NextNumber(0.02, 0.98)
            local holder = Create("Frame", snow, {
                Size = UDim2.fromOffset(0, 0), Position = UDim2.new(x, 0, -0.06, 0), BackgroundTransparency = 1, ZIndex = 1, Active = false
            })
            local flake = Create("TextLabel", holder, {
                Size = UDim2.fromOffset(size, size), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(-6, 0),
                BackgroundTransparency = 1, Text = "❄", TextColor3 = Color3.fromRGB(235, 248, 255), TextSize = size,
                Font = Enum.Font.GothamBold, TextTransparency = big and 0.35 or 0.15, ZIndex = 1, Active = false
            })
            play(holder, TweenInfo.new(rng:NextNumber(8, 14), Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1, false, rng:NextNumber(0, 8)),
                {Position = UDim2.new(math.clamp(x + rng:NextNumber(-0.06, 0.06), 0, 1), 0, 1.06, 0)})
            play(flake, TweenInfo.new(rng:NextNumber(1.6, 2.8), Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true, rng:NextNumber(0, 1.5)),
                {Position = UDim2.fromOffset(6, 0)})
            if big then
                play(flake, TweenInfo.new(rng:NextNumber(5, 8), Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1), {Rotation = 360})
            end
        end
        X.Snow = snow

        -- pisca-pisca embaixo da barra de título
        -- (desligado de fabrica: so e montado se ligarem no Lyra Studio)
        local lights
        local function buildLights()
        lights = Create("Frame", main, {
            Name = "LyraChristmasLights", Size = UDim2.new(1, -40, 0, 8), Position = UDim2.new(0.5, 0, 0, 30),
            AnchorPoint = Vector2.new(0.5, 0), BackgroundTransparency = 1, ZIndex = 3, Active = false
        })
        Create("Frame", lights, {
            Name = "Wire", Size = UDim2.new(1, 0, 0, 1), Position = UDim2.fromScale(0, 0.5),
            BackgroundColor3 = Color3.fromRGB(30, 70, 40), BorderSizePixel = 0, ZIndex = 3
        })
        group = "luzes"
        local colors = {red, green, gold}
        local count = 20
        for i = 1, count do
            local c = colors[(i - 1) % #colors + 1]
            local bulb = Create("Frame", lights, {
                Size = UDim2.fromOffset(6, 7), AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.new((i - 0.5) / count, 0, 0.5, (i % 2 == 0) and 1 or -1),
                BackgroundColor3 = c, BorderSizePixel = 0, ZIndex = 4, BackgroundTransparency = 0
            })
            Make("Corner", bulb, UDim.new(1, 0))
            play(bulb, TweenInfo.new(0.9, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true, (i % 3) * 0.3), {BackgroundTransparency = 0.7})
        end
        X.Lights = lights
        end

        -- brilhos dourados piscando
        local sparkles = Create("Frame", back, {Name = "LyraSparkles", Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ZIndex = 1, Active = false})
        group = "brilhos"
        for _ = 1, 8 do
            local sp = Create("Frame", sparkles, {
                Size = UDim2.fromOffset(3, 3), AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.new(rng:NextNumber(0.3, 0.97), 0, rng:NextNumber(0.15, 0.95), 0),
                BackgroundColor3 = gold, BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 1, Active = false
            })
            Make("Corner", sp, UDim.new(1, 0))
            play(sp, TweenInfo.new(rng:NextNumber(0.9, 1.6), Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true, rng:NextNumber(0.5, 4)), {BackgroundTransparency = 0})
        end
        X.Sparkles = sparkles

        -- fogos do Ano Novo: 3 explosões na parte de baixo, atrás das funções.
        -- só são montados quando a época é Ano Novo.
        local fireworks
        local function buildFireworks()
            fireworks = Create("Frame", back, {Name = "LyraFireworks", Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ZIndex = 1, Active = false})
            group = "fogos"
            local bursts = {
                {0.80, 0.70, 62, rgb(255, 205, 90), 0}, {0.50, 0.80, 50, rgb(255, 120, 160), 0.9}, {0.64, 0.46, 42, rgb(130, 180, 255), 1.7}
            }
            for _, b in ipairs(bursts) do
                for i = 1, 14 do
                    local angle = i / 14 * math.pi * 2
                    local long = i % 2 == 0
                    local reach = b[3] * (long and 1 or 0.66)
                    -- risquinho apontado para fora: parece faísca, não bolinha
                    local spark = Create("Frame", fireworks, {
                        Name = "Spark", Size = UDim2.fromOffset(long and 13 or 8, 2), AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(b[1], b[2]),
                        Rotation = math.deg(angle), BackgroundColor3 = b[4], BorderSizePixel = 0, ZIndex = 1, Active = false
                    })
                    Make("Corner", spark, UDim.new(1, 0))
                    play(spark, TweenInfo.new(1.9, Enum.EasingStyle.Quint, Enum.EasingDirection.Out, -1, false, b[5]), {
                        Position = UDim2.new(b[1], math.cos(angle) * reach, b[2], math.sin(angle) * reach + 5)
                    })
                    play(spark, TweenInfo.new(1.9, Enum.EasingStyle.Quad, Enum.EasingDirection.In, -1, false, b[5]), {BackgroundTransparency = 1})
                end
            end
            X.Fireworks = fireworks
        end

        -- contagem para o Natal / Ano Novo na barra de título
        -- o texto da contagem sai do dicionario, entao muda junto com o idioma
        local function christmasText()
            local t = os.date("*t")
            local m, d = t.month, t.day
            if season == "Ano Novo" then return T("HappyNewYear") end
            if season == "Roxo" and m == 12 and d <= 25 then return T("NewYearInDays", 32 - d) end -- testando o roxo antes da hora
            if m == 12 and d == 24 then return T("ChristmasEve") end
            if m == 12 and d == 25 then return T("MerryChristmas") end
            if m == 12 and d > 25 then
                local left = 32 - d
                return T(left == 1 and "NewYearInDay" or "NewYearInDays", left)
            end
            if m == 1 and d == 1 then return T("HappyNewYear") end
            local now = os.time({year = t.year, month = m, day = d, hour = 12})
            local target = os.time({year = t.year, month = 12, day = 25, hour = 12})
            if target < now then target = os.time({year = t.year + 1, month = 12, day = 25, hour = 12}) end
            local left = math.floor((target - now) / 86400 + 0.5)
            return T(left == 1 and "ChristmasInDay" or "ChristmasInDays", left)
        end
        Plus.ChristmasText = christmasText
        -- texto em Arcade (mesma fonte do nome), sem caixinha, com degradê e neon de Natal
        local topRight = I.TopRight
        local pill = Create("TextLabel", topRight or I.TopBar, {
            Name = "LyraChristmasCountdown", Size = UDim2.fromOffset(0, 18), AutomaticSize = "X",
            BackgroundTransparency = 1, LayoutOrder = 2,
            Text = christmasText(), TextColor3 = Color3.new(1, 1, 1), Font = Enum.Font.Arcade, TextSize = 14, ZIndex = 12
        })
        if not topRight then
            pill.AnchorPoint = Vector2.new(1, 0.5)
            pill.Position = UDim2.new(1, -76, 0.5, 0)
        end
        local pillGradient = Instance.new("UIGradient")
        pillGradient.Name = "LyraChristmasTitle"
        pillGradient.Color = look.Pill
        pillGradient.Parent = pill
        local pillStroke = Instance.new("UIStroke")
        pillStroke.Color = look.PillStroke
        pillStroke.Thickness = 1.2
        pillStroke.Transparency = 0.45
        pillStroke.Parent = pill
        group = "geral"
        play(pillStroke, TweenInfo.new(1.4, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {Transparency = 0.8})
        -- O estado vem do que ja foi pedido antes, porque o Lyra Studio pode
        -- ser montado antes desta parte rodar e chamar SetCountdown mais cedo.
        local showPill = (win._Plus and win._Plus.CountdownWanted) ~= false
        local function fitPill()
            -- Regra simples: so some se a janela for mesmo estreita.
            -- Nada de medir o proprio texto; era isso que fazia ele sumir
            -- de vez, porque esconder zerava a medida e a conta se perdia.
            local k = math.max(GuiScale(), 0.01)
            local t = os.date("*t")
            local far = season == "Roxo" and t.month >= 1 and t.month <= 9 -- de janeiro a setembro o Natal está longe
            pill.Visible = showPill and not far and (I.TopBar.AbsoluteSize.X / k) >= 430
        end
        WJ:Add(I.TopBar:GetPropertyChangedSignal("AbsoluteSize"):Connect(fitPill))
        task.defer(fitPill)
        task.spawn(function()
            while pill.Parent do
                task.wait(30)
                if X.CheckSeason then X.CheckSeason() end -- virou o dia com o hub aberto? troca na hora
                pill.Text = christmasText()
                if win._Plus.FitTopBar then win._Plus.FitTopBar() end
            end
        end)
        WJ:Add(Connection.LanguageChanged:Connect(function()
            if pill.Parent then pill.Text = christmasText() end
        end))
        X.Countdown = pill

        -- Tudo que era roxo fixo no código ganha a cor da época (inclusive o que nascer depois).
        -- A cor original fica guardada, então dá para voltar ao roxo e ir para qualquer época.
        local Original = setmetatable({}, {__mode = "k"})
        local function isPurple(c)
            local h, sat, v = c:ToHSV()
            return h >= 0.70 and h <= 0.90 and sat >= 0.2 and v >= 0.1
        end
        local function shift(c)
            if not look.Hue or not isPurple(c) then return c end
            local _, sat, v = c:ToHSV()
            return Color3.fromHSV(look.Hue, math.min(1, sat * 1.05), v)
        end
        local function sameSeq(a, b)
            local x, y = a.Keypoints, b.Keypoints
            if #x ~= #y then return false end
            for i = 1, #x do if x[i].Value ~= y[i].Value then return false end end
            return true
        end
        local function repaint(inst, prop)
            local cur = inst[prop]
            local isSeq = typeof(cur) == "ColorSequence"
            local memo = Original[inst]
            local rec = memo and memo[prop]
            if rec and not (isSeq and sameSeq(cur, rec.Last) or not isSeq and cur == rec.Last) then rec = nil end -- o código mudou a cor
            local base = rec and rec.Base
            if not base then
                if not look.Hue then return end
                if isSeq then
                    for _, kp in ipairs(cur.Keypoints) do if isPurple(kp.Value) then base = cur break end end
                elseif isPurple(cur) then
                    base = cur
                end
                if not base then return end
            end
            local new = base
            if isSeq and look.Hue then
                local points = {}
                for _, kp in ipairs(base.Keypoints) do table.insert(points, ColorSequenceKeypoint.new(kp.Time, shift(kp.Value))) end
                new = ColorSequence.new(points)
            elseif not isSeq then
                new = shift(base)
            end
            inst[prop] = new
            memo = memo or {}
            memo[prop] = {Base = base, Last = inst[prop]}
            Original[inst] = memo
        end
        local skipGradients = {LyraSelectedTabGradient = true, LyraChristmasTitle = true, LyraCandy = true, LyraTwoToneGradient = true, LyraGlassFill = true, LyraWheelFill = true}
        local function fix(inst)
            -- só enquanto o tema for o da época (se a pessoa escolher outro tema, respeita)
            if Theme ~= redzlib.Themes[season] then return end
            if not inst.Parent or inst:GetAttribute("LyraNoXmas") then return end
            if inst:FindFirstAncestor("LyraColorPickerHolder") or inst:FindFirstAncestor("LyraColorPopup") then return end
            if inst:IsA("UIStroke") then
                repaint(inst, "Color")
            elseif inst:IsA("UIGradient") then
                if not skipGradients[inst.Name] then repaint(inst, "Color") end
            elseif inst:IsA("GuiObject") then
                if inst.Name == "LyraSectionAccent" then
                    -- sublinhado das seções nas cores da época
                    inst.BackgroundColor3 = Color3.new(1, 1, 1)
                    inst.Size = UDim2.new(0, 34, 0, 3)
                    local g = inst:FindFirstChild("LyraCandy")
                    if not g then
                        g = Instance.new("UIGradient")
                        g.Name = "LyraCandy"
                        g.Parent = inst
                    end
                    g.Color = look.Candy
                    return
                end
                repaint(inst, "BackgroundColor3")
                if inst:IsA("TextLabel") or inst:IsA("TextButton") or inst:IsA("TextBox") then
                    repaint(inst, "TextColor3")
                elseif inst:IsA("ImageLabel") or inst:IsA("ImageButton") then
                    if inst ~= bg then repaint(inst, "ImageColor3") end
                elseif inst:IsA("ScrollingFrame") then
                    repaint(inst, "ScrollBarImageColor3")
                end
            end
        end
        X.Recolor = true
        local function fixAll() for _, d in ipairs(ScreenGui:GetDescendants()) do fix(d) end end
        task.defer(fixAll)
        local queue, flushing = {}, false
        local function flush()
            flushing = false
            local list = queue
            queue = {}
            for i = 1, #list do fix(list[i]) end
        end
        WJ:Add(ScreenGui.DescendantAdded:Connect(function(d)
            if not X.Recolor then return end
            queue[#queue + 1] = d
            if not flushing then flushing = true; task.defer(flush) end
        end))

        -- pausa a decoração quando a janela está fechada/minimizada, ou o grupo que não aparece nesta época
        local want = {neve = true, luzes = false, brilhos = true, fogos = true}
        local function shown(name)
            if name == "geral" then return true end
            if X.Lite or not want[name] then return false end
            if name == "neve" then return look.Snow == true end
            if name == "fogos" then return look.Fireworks == true end
            return true
        end
        local function updatePause()
            local stopped = not main.Visible or I.IsMinimized() or X.Lite == true
            for _, t in ipairs(Tweens) do
                local pause = stopped or not shown(t.Group)
                if pause ~= (t.Paused == true) then
                    t.Paused = pause
                    if pause then t.Tween:Pause() else t.Tween:Play() end
                end
            end
        end
        local function applyDecor()
            if shown("fogos") and not fireworks then buildFireworks() end
            if shown("luzes") and not lights then buildLights() end
            snow.Visible = shown("neve")
            sparkles.Visible = shown("brilhos")
            if lights then lights.Visible = shown("luzes") end
            if fireworks then fireworks.Visible = shown("fogos") end
            updatePause()
        end
        WJ:Add(main:GetPropertyChangedSignal("Visible"):Connect(updatePause))
        WJ:Add(main:GetPropertyChangedSignal("Size"):Connect(function() task.defer(updatePause) end))
        WJ:Add(function() for _, t in ipairs(Tweens) do t.Tween:Cancel() end end)
        WJ:Add(Connection.ThemeChanged:Connect(function(name) if X.Recolor and name == season then task.defer(fixAll) end end))

        -- ---------------- TROCA DE ÉPOCA ----------------
        -- "Christmas" no nome do hub não combina com janeiro: no roxo volta o nome do jogo
        -- e no Ano Novo entra o ano. Settings.SeasonTitle = false desliga.
        local titleBase = I.Title.Text
        local titleShown = titleBase
        local function paintTitle()
            if Settings.SeasonTitle == false then return end
            if I.Title.Text ~= titleShown then titleBase = I.Title.Text end -- o script trocou o nome
            local word
            if season == "Roxo" then
                word = Settings.NormalTitle or "BrookHaven"
            elseif season == "Ano Novo" then
                local now = os.date("*t")
                word = tostring(now.month <= 6 and now.year or now.year + 1)
            end
            titleShown = titleBase
            if word then titleShown = (titleBase:gsub("[Cc]hristmas", word):gsub("[Nn]atal", word)) end
            I.Title.Text = titleShown
        end
        local function paintSeason()
            if bg and look.Bg then bg.ImageColor3 = look.Bg end
            if lift and look.Lift then lift.BackgroundColor3, lift.BackgroundTransparency = look.Lift, look.LiftT end
            if aurora and look.Aurora then
                aurora.BackgroundColor3, aurora.BackgroundTransparency = look.Aurora, look.AuroraT
                if auroraGradient and look.AuroraSeq then auroraGradient.Color = look.AuroraSeq end
            end
            titleGradient.Color, neonGradient.Color = look.Title, look.Title
            pillGradient.Color, pillStroke.Color = look.Pill, look.PillStroke
            for _, sp in ipairs(sparkles:GetChildren()) do if sp:IsA("Frame") then sp.BackgroundColor3 = look.Sparkle end end
            pill.Text = christmasText()
            paintTitle()
            fitPill()
            if win._Plus.FitTopBar then win._Plus.FitTopBar() end
            applyDecor()
        end
        local function useSeason(name)
            local before = {}
            for key, value in pairs(Theme) do before[key] = value end
            season, look = name, Looks[name]
            redzlib._Season = name
            for key, value in pairs(SeasonPalettes[name]) do redzlib.Themes[name][key] = value end
            local after = redzlib.Themes[name]
            redzlib:SetTheme(name)
            -- peças que guardaram a cor do tema antigo na criação: troca pela mesma cor do tema novo
            local keys = {"Color Theme", "Color Stroke", "Color Element Stroke", "Color Hub 2", "Color Element", "Color Dark Text"}
            local function swap(inst, prop)
                local cur = inst[prop]
                for _, key in ipairs(keys) do
                    if cur == before[key] then inst[prop] = after[key] return end
                end
            end
            for _, d in ipairs(ScreenGui:GetDescendants()) do
                if d:GetAttribute("LyraNoXmas") then
                    -- cor própria, não mexe
                elseif d:IsA("UIStroke") then
                    swap(d, "Color")
                elseif d:IsA("GuiObject") then
                    swap(d, "BackgroundColor3")
                    if d:IsA("TextLabel") or d:IsA("TextButton") or d:IsA("TextBox") then
                        swap(d, "TextColor3")
                    elseif d:IsA("ImageLabel") or d:IsA("ImageButton") then
                        if d ~= bg then swap(d, "ImageColor3") end
                    end
                end
            end
            fixAll()
            paintSeason()
            Connection:FireConnection("SeasonChanged", name)
        end
        paintSeason()
        function X.CheckSeason()
            local now = redzlib:GetSeason()
            if now ~= season and Theme == redzlib.Themes[season] then useSeason(now) end
        end
        -- "Automático", "Natal", "Roxo" ou "Ano Novo"
        function win:SetSeason(name)
            Save.SeasonMode = SeasonPalettes[name] and name or nil
            Persist()
            local now = redzlib:GetSeason()
            if now ~= season or Theme ~= redzlib.Themes[now] then useSeason(now) end
        end
        function win:GetSeason() return season end

        function win:SetSnow(enabled) want.neve = enabled ~= false; applyDecor() end
        function win:SetFireworks(enabled) want.fogos = enabled ~= false; applyDecor() end
        function win:SetSparkles(enabled) want.brilhos = enabled ~= false; applyDecor() end
        function win:SetChristmasLights(enabled) want.luzes = enabled ~= false; applyDecor() end
        -- modo leve: para todas as animações da decoração de vez
        function win:SetChristmasLite(on) X.Lite = on == true; applyDecor() end
        function win:SetCountdown(enabled)
            showPill = enabled ~= false
            if win._Plus then win._Plus.CountdownWanted = showPill end
            fitPill()
        end
    end

    -- ============================== JANELA ==============================
    function Plus.SetupWindow(win, cfg)
        local I = win._Internal
        win._Plus = {Tabs = {}, Relayout = {}, Janitor = redzlib:NewJanitor(), CountdownWanted = true}
        -- se o Lyra Studio for montado antes da decoracao de Natal, o botao
        -- ja encontra esta funcao e a escolha nao se perde
        function win:SetCountdown(enabled) win._Plus.CountdownWanted = enabled ~= false end
        local WJ = win._Plus.Janitor
        table.insert(Plus.Windows, win)
        Plus.LastWindow = win
        local main = I.MainFrame

        for _, setup in ipairs({Plus.SetupTabDrag, Plus.SetupWheel, Plus.SetupPeek, Plus.SetupEdge, Plus.SetupBorderLight}) do
            local ok, err = pcall(setup, win)
            if not ok then warn("[Lyra Plus] " .. tostring(err)) end
        end
        if cfg.TabDrag == false then Settings.TabDrag = false end
        if cfg.Wheel == false then Settings.Wheel = false end
        function win:ShowGuide() return Plus.StartGuide(win) end
        function win:AddCombo() end -- os combos saíram; fica vazio só para script antigo não dar erro
        -- guia: só na primeira vez, depois que o hub terminou de criar as abas
        if cfg.Guide ~= false and Save.GuideDone ~= true then
            task.spawn(function()
                local last, still = -1, 0
                for _ = 1, 120 do
                    task.wait(0.5)
                    if not main.Parent then return end
                    local n = #win._Plus.Tabs
                    still = (n == last and n > 0) and still + 1 or 0
                    last = n
                    if still >= 4 and main.Visible and not I.IsMinimized() then break end
                end
                if main.Parent and main.Visible and not I.IsMinimized() and Save.GuideDone ~= true then
                    local ok, err = pcall(Plus.StartGuide, win)
                    if not ok then warn("[Lyra Plus] Guia: " .. tostring(err)) end
                end
            end)
        end

        local origMakeTab = win.MakeTab
        function win:MakeTab(a, b)
            local tab = origMakeTab(self, a, b)
            local ok, err = pcall(Plus.SetupTab, win, tab)
            if not ok then warn("[Lyra Plus] SetupTab: " .. tostring(err)) end
            if win._Plus.Drag and tab and tab._Internal then win._Plus.Drag.Add(tab) end
            if win._Plus.DressTab and tab and tab._Internal then win._Plus.DressTab(tab) end
            if win._Plus.Peek and tab and tab._Internal then win._Plus.Peek.Hook(tab) end
            return tab
        end

        function win:SetTitle(text)
            I.Title.Text = tostring(text)
            if win._Plus.FitTopBar then win._Plus.FitTopBar() end
        end
        function win:SetSubtitle(text)
            local sub = I.Title:FindFirstChild("SubTitle")
            if sub then sub.Text = tostring(text) end
        end
        function win:SetIcon(image)
            image = redzlib:GetIcon(image)
            if type(image) == "string" then I.TitleIcon.Image = image end
        end
        function win:SetSize(x, y)
            local size = typeof(x) == "UDim2" and x or UDim2.fromOffset(tonumber(x) or main.Size.X.Offset, tonumber(y) or main.Size.Y.Offset)
            I.ResizeHandle.Position = UDim2.fromOffset(size.X.Offset, size.Y.Offset)
        end
        function win:GetSize() return main.Size end
        function win:Center()
            main.Position = UDim2.new(0.5, -main.Size.X.Offset / 2, 0.5, -main.Size.Y.Offset / 2)
        end
        function win:SetDraggable(value) main:SetAttribute("LyraNoDrag", value == false) end
        function win:SetVisible(value) main.Visible = value and true or false end
        function win:IsVisible() return main.Visible end
        function win:GetTabs() return win._Plus.Tabs end
        function win:GetTab(name)
            if type(name) == "number" then return win._Plus.Tabs[name] end
            for _, t in ipairs(win._Plus.Tabs) do if t.Name == name then return t end end
            return nil
        end
        function win:RemoveTab(ref)
            local tab = type(ref) == "table" and ref or win:GetTab(ref)
            if tab then tab:Destroy(); return true end
            return false
        end
        function win:SetBadge(ref, value)
            local tab = type(ref) == "table" and ref or win:GetTab(ref)
            local btn = tab and tab._Internal and tab._Internal.Button
            if not (btn and btn.Parent) then return end
            local badge = btn:FindFirstChild("LyraBadge")
            tab._LyraBadge = not (value == nil or value == 0 or value == "" or value == false)
            if not tab._LyraBadge then
                if badge then badge.Visible = false end
                if win._Plus.DressTab then win._Plus.DressTab(tab) end
                return
            end
            if not badge then
                badge = Create("TextLabel", btn, {
                    Name = "LyraBadge", Size = UDim2.fromOffset(0, 14), AutomaticSize = "X", Position = UDim2.new(1, -6, 0.5, 0),
                    AnchorPoint = Vector2.new(1, 0.5), BackgroundColor3 = Theme["Color Theme"], TextColor3 = Color3.new(1, 1, 1),
                    Font = Enum.Font.GothamBold, TextSize = 8, ZIndex = (btn.ZIndex or 1) + 6, Text = ""
                }, {Create("UIPadding", {PaddingLeft = UDim.new(0, 5), PaddingRight = UDim.new(0, 5)})})
                Make("Corner", badge, UDim.new(1, 0))
            end
            badge.Text = tostring(value)
            badge.Visible = true
            badge.Position = UDim2.new(1, btn:FindFirstChild("LyraGrip") and -27 or -6, 0.5, 0) -- do lado da mãozinha
            local sc = badge:FindFirstChildOfClass("UIScale") or Instance.new("UIScale", badge)
            sc.Scale = 0.6
            TweenService:Create(sc, TweenInfo.new(0.25, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Scale = 1}):Play()
            if win._Plus.DressTab then win._Plus.DressTab(tab) end
        end
        function win:Search(query) return Plus.Search(win, query) end
        function win:Open() win:Minimize(true) end
        function win:Close() win:Minimize(false) end
        function win:Toggle() win:Minimize() end
        function win:Shake(intensity)
            local amount = tonumber(intensity) or 6
            local base = main.Position
            task.spawn(function()
                for i = 1, 6 do
                    local dx = (i % 2 == 0 and 1 or -1) * amount * (1 - i / 7)
                    main.Position = base + UDim2.fromOffset(dx, 0)
                    task.wait(0.035)
                end
                main.Position = base
            end)
        end

        -- cantos e tamanho do texto (também controlados pelo Lyra Studio)
        local radius, textScale = 12, 1
        local function applyCorner(c)
            if not c:IsA("UICorner") or c.CornerRadius.Scale > 0 then return end
            local orig = c:GetAttribute("LyraOrigRadius")
            if orig == nil then orig = c.CornerRadius.Offset; c:SetAttribute("LyraOrigRadius", orig) end
            c.CornerRadius = UDim.new(0, orig * radius / 12)
        end
        local function applyText(t)
            if not (t:IsA("TextLabel") or t:IsA("TextButton") or t:IsA("TextBox")) or t.TextScaled then return end
            if not (t:IsDescendantOf(I.Containers) or t:IsDescendantOf(I.MainScroll)) then return end
            local orig = t:GetAttribute("LyraOrigTextSize")
            if orig == nil then orig = t.TextSize; t:SetAttribute("LyraOrigTextSize", orig) end
            t.TextSize = math.max(6, math.floor(orig * textScale + 0.5))
        end
        WJ:Add(main.DescendantAdded:Connect(function(d)
            if radius ~= 12 then applyCorner(d) end
            if textScale ~= 1 then task.defer(applyText, d) end
        end))
        function win:SetCornerRadius(value)
            value = math.clamp(tonumber(value) or 12, 0, 30)
            if value == radius then return end
            radius = value
            for _, d in ipairs(main:GetDescendants()) do applyCorner(d) end
        end
        function win:SetTextScale(percent)
            local scale = math.clamp((tonumber(percent) or 100) / 100, 0.5, 2)
            if scale == textScale then return end
            textScale = scale
            for _, d in ipairs(main:GetDescendants()) do applyText(d) end
        end
        function win:OpenSearch() Plus.OpenSearch(win) end
        function win:Notify(c) return redzlib:Notify(c) end
        function win:Prompt(c) c = c or {}; c.Window = win; return redzlib:Prompt(c) end
        function win:Destroy()
            WJ:Cleanup()
            local idx = table.find(Plus.Windows, win)
            if idx then table.remove(Plus.Windows, idx) end
            main:Destroy()
        end

        -- botão de busca na barra de cima (desligado por padrão; Ctrl+F continua funcionando)
        function win:SetSearchButton(enabled)
            local old = I.TopBar:FindFirstChild("LyraSearchButton")
            if not enabled then if old then old:Destroy() end; return end
            if old then return end
            local sb = Create("ImageButton", I.TopBar, {
                Name = "LyraSearchButton", Size = UDim2.fromOffset(14, 14), Position = UDim2.new(1, -54, 0.5, 0), AnchorPoint = Vector2.new(1, 0.5),
                BackgroundTransparency = 1, Image = redzlib.Icons.search, ImageColor3 = Theme["Color Text"], AutoButtonColor = false, ZIndex = 15
            })
            sb.MouseEnter:Connect(function() CreateTween({sb, "ImageColor3", Theme["Color Theme"], 0.15}) end)
            sb.MouseLeave:Connect(function() CreateTween({sb, "ImageColor3", Theme["Color Text"], 0.15}) end)
            sb.Activated:Connect(function() Plus.OpenSearch(win) end)
        end
        if cfg.SearchButton ~= false then win:SetSearchButton(true) end
        local controls = Create("Frame", I.TopBar, {
            Name = "LyraGlassControls", AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -4, 0.5, 0),
            Size = UDim2.fromOffset(cfg.SearchButton ~= false and 69 or 47, 20), BackgroundColor3 = Color3.new(1, 1, 1),
            BackgroundTransparency = 0.88, BorderSizePixel = 0, Active = false, ZIndex = 1
        })
        Make("Corner", controls, UDim.new(1, 0))
        redzlib._GlassRim(controls)
        I.CloseButton.ZIndex, I.MinimizeButton.ZIndex = 15, 15
        win._LyraStudioExtras = function(studio) Plus.AddStudioExtras(win, studio) end

        -- ============ CANTO DIREITO DA BARRA (idioma + contagem) ============
        -- Uma fileira so: o botao de idioma fica a esquerda e a contagem do
        -- Natal entra do lado dele. Assim os dois nunca se sobrepoem.
        local topRight = Create("Frame", I.TopBar, {
            Name = "LyraTopRight", AnchorPoint = Vector2.new(1, 0.5), Position = UDim2.new(1, -80, 0.5, 0),
            Size = UDim2.fromOffset(0, 20), AutomaticSize = "XY", BackgroundTransparency = 1, ZIndex = 12, Active = false
        }, {
            Create("UIListLayout", {
                FillDirection = "Horizontal", VerticalAlignment = "Center", HorizontalAlignment = "Right",
                SortOrder = "LayoutOrder", Padding = UDim.new(0, 8)
            })
        })
        I.TopRight = topRight
        if Plus.Lang and Plus.Lang.SkipRoots then Plus.Lang.SkipRoots[I.TopBar] = true end

        local langBtn = Create("TextButton", topRight, {
            Name = "LyraLanguageButton", Size = UDim2.fromOffset(0, 18), AutomaticSize = "X",
            BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = 0.88, AutoButtonColor = false,
            Text = redzlib:GetLanguageName(nil, true), TextColor3 = Theme["Color Text"],
            Font = Enum.Font.GothamBold, TextSize = 9, LayoutOrder = 1, ZIndex = 13
        }, {
            Create("UIPadding", {PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 8)})
        })
        langBtn:SetAttribute("LyraNoXmas", true)
        Make("Corner", langBtn, UDim.new(1, 0))
        redzlib._GlassRim(langBtn)

        -- Barra do topo: se o nome e a contagem forem compridos, primeiro o botão de idioma
        -- mostra só a bandeira; se ainda não couber, o subtítulo some. Nunca um em cima do outro.
        local function langText(short)
            if short then return Lang.Names[Lang.Current] and Lang.Names[Lang.Current].Flag or redzlib:GetLanguageShort() end
            return redzlib:GetLanguageName(nil, true)
        end
        local fitQueued, fitAgain = false, false
        local fitLangButton
        function fitLangButton()
            if not langBtn.Parent then return end
            if fitQueued then fitAgain = true return end -- mudou algo no meio da conta: refaz no fim
            fitQueued = true
            task.spawn(function()
                local sub = I.Title:FindFirstChild("SubTitle")
                local row = I.TopRight
                local function crowded()
                    task.wait() -- espera o Roblox medir os textos
                    if not (sub and row) then return false end
                    local k = GuiScale()
                    return sub.AbsolutePosition.X + math.max(sub.AbsoluteSize.X, sub.TextBounds.X) > row.AbsolutePosition.X - 3 * k
                end
                local narrow = I.TopBar.AbsoluteSize.X / math.max(GuiScale(), 0.01) < 330
                langBtn.Text = langText(narrow)
                if sub then sub.TextTransparency = 1 end
                local tight = crowded()
                if tight and not narrow then langBtn.Text = langText(true); tight = crowded() end
                if sub then sub.TextTransparency = tight and 1 or 0 end
                fitQueued = false
                if fitAgain then fitAgain = false; fitLangButton() end
            end)
        end
        win._Plus.FitTopBar = fitLangButton

        local function openLanguageMenu()
            local items = {}
            for _, code in ipairs(redzlib:GetLanguages()) do
                local isCurrent = code == redzlib:GetLanguage()
                table.insert(items, {
                    Text = redzlib:GetLanguageName(code),
                    Icon = isCurrent and "check" or "flag",
                    Callback = function()
                        if isCurrent then return end
                        redzlib:SetLanguage(code)
                    end
                })
            end
            local k = GuiScale()
            local pos = langBtn.AbsolutePosition
            local size = langBtn.AbsoluteSize
            redzlib:OpenContextMenu(items, Vector2.new(pos.X + size.X - 170 * k, pos.Y + size.Y + 6 * k))
        end
        langBtn.Activated:Connect(openLanguageMenu)
        langBtn.MouseEnter:Connect(function()
            CreateTween({langBtn, "BackgroundTransparency", 0.74, 0.14})
        end)
        langBtn.MouseLeave:Connect(function()
            CreateTween({langBtn, "BackgroundTransparency", 0.88, 0.14})
        end)
        WJ:Add(Connection.LanguageChanged:Connect(function() fitLangButton() end))
        WJ:Add(I.TopBar:GetPropertyChangedSignal("AbsoluteSize"):Connect(fitLangButton))
        task.defer(fitLangButton)

        -- ============ ACABAMENTO: LINHA DE VIDRO NO TOPO ============
        -- Uma listra clara bem fina na borda de cima da janela. E so um frame
        -- com degrade, nao anima nada, e da aquele ar de vidro polido.
        local glassLine = Create("Frame", I.TopBar, {
            Name = "LyraGlassLine", Size = UDim2.new(1, -26, 0, 1), Position = UDim2.new(0.5, 0, 0, 1),
            AnchorPoint = Vector2.new(0.5, 0), BackgroundColor3 = Color3.new(1, 1, 1),
            BackgroundTransparency = 0.72, BorderSizePixel = 0, ZIndex = 14, Active = false
        }, {
            Create("UIGradient", {
                Transparency = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, 1),
                    NumberSequenceKeypoint.new(0.5, 0),
                    NumberSequenceKeypoint.new(1, 1)
                })
            })
        })
        glassLine:SetAttribute("LyraNoXmas", true)
        function win:SetGlassLine(enabled) glassLine.Visible = enabled ~= false end

        -- ============ BUSCA DAS ABAS (em cima da lista) ============
        -- Fica parada no topo da coluna: nao e filha da lista que rola, entao
        -- nao sobe junto. A lista ganha um espaco a mais em cima para caber.
        local scroll = I.MainScroll
        local tabPad = scroll:FindFirstChildOfClass("UIPadding")
        local basePadTop = tabPad and tabPad.PaddingTop.Offset or 10

        local tabSearch = Create("Frame", scroll.Parent, {
            Name = "LyraTabSearch", BackgroundColor3 = Theme["Color Element"],
            BackgroundTransparency = 0.08, BorderSizePixel = 0, ZIndex = 8, Active = false
        })
        Make("Corner", tabSearch, UDim.new(0, 8))
        local tabStroke = redzlib._TwoTone(tabSearch)

        Create("ImageLabel", tabSearch, {
            Name = "Icon", Size = UDim2.fromOffset(13, 13),
            Position = UDim2.new(0, 9, 0.5, 0), AnchorPoint = Vector2.new(0, 0.5),
            Image = redzlib.Icons.search, ImageColor3 = Theme["Color Text"], ImageTransparency = 0.35,
            BackgroundTransparency = 1, ZIndex = 9, Active = false
        })

        local tabBox = Create("TextBox", tabSearch, {
            Name = "Box", Size = UDim2.new(1, -70, 1, 0), Position = UDim2.new(0, 27, 0, 0),
            BackgroundTransparency = 1, Font = Enum.Font.Gotham, TextSize = 12,
            TextColor3 = Theme["Color Text"], Text = "", TextXAlignment = "Left",
            PlaceholderText = T("SearchTabs"), PlaceholderColor3 = Color3.fromRGB(152, 138, 148),
            ClearTextOnFocus = false, ZIndex = 9
        })

        local tabClear = Create("ImageButton", tabSearch, {
            Name = "Clear", Size = UDim2.fromOffset(12, 12),
            Position = UDim2.new(1, -30, 0.5, 0), AnchorPoint = Vector2.new(1, 0.5),
            Image = redzlib.Icons.x, ImageColor3 = Theme["Color Text"], ImageTransparency = 0.3,
            BackgroundTransparency = 1, Visible = false, ZIndex = 9, AutoButtonColor = false
        })

        local tabEmpty = Create("TextLabel", scroll, {
            Name = "LyraTabSearchEmpty", Size = UDim2.new(1, 0, 0, 24), LayoutOrder = 99999,
            BackgroundTransparency = 1, Font = Enum.Font.Gotham, TextSize = 11,
            TextColor3 = Color3.fromRGB(152, 138, 148), Text = T("NoTabs"),
            Visible = false, ZIndex = 4, Active = false
        })

        -- A lista comeca 34px mais abaixo para a barra caber em cima dela.
        -- Qualquer coisa que reescreva o tamanho da lista (arrastar a alca da
        -- largura das abas, por exemplo) e corrigida aqui de novo.
        local TAB_INSET, applying = 34, false
        local function applyTabInset()
            if applying then return end
            applying = true
            local topY = I.TopBar.Size.Y.Offset
            local extra = tabSearch.Visible and TAB_INSET or 0
            local wantPos = UDim2.new(scroll.Position.X.Scale, scroll.Position.X.Offset, 0, topY + extra)
            local wantSize = UDim2.new(scroll.Size.X.Scale, scroll.Size.X.Offset, 1, -(topY + extra))
            if scroll.Position ~= wantPos then scroll.Position = wantPos end
            if scroll.Size ~= wantSize then scroll.Size = wantSize end
            applying = false
        end

        -- acompanha a largura da coluna (o slider "Largura das abas" mexe nela)
        local function fitTabSearch()
            tabSearch.Position = UDim2.new(0, scroll.Position.X.Offset + 10, 0, I.TopBar.Size.Y.Offset + 5)
            tabSearch.Size = UDim2.new(0, win._Plus.Compact and 34 or math.max(70, scroll.Size.X.Offset - 24), 0, 26)
        end
        local function applyTabPad()
            if tabPad then tabPad.PaddingTop = UDim.new(0, basePadTop) end
            applyTabInset()
        end

        -- "Proteções" tem que ser achado digitando "protecoes"
        local AccentMap = {
            ["\u{00E1}"]="a",["\u{00E0}"]="a",["\u{00E2}"]="a",["\u{00E3}"]="a",["\u{00E4}"]="a",
            ["\u{00C1}"]="a",["\u{00C0}"]="a",["\u{00C2}"]="a",["\u{00C3}"]="a",
            ["\u{00E9}"]="e",["\u{00E8}"]="e",["\u{00EA}"]="e",["\u{00C9}"]="e",["\u{00CA}"]="e",
            ["\u{00ED}"]="i",["\u{00EE}"]="i",["\u{00CD}"]="i",
            ["\u{00F3}"]="o",["\u{00F2}"]="o",["\u{00F4}"]="o",["\u{00F5}"]="o",["\u{00F6}"]="o",
            ["\u{00D3}"]="o",["\u{00D4}"]="o",["\u{00D5}"]="o",
            ["\u{00FA}"]="u",["\u{00FB}"]="u",["\u{00FC}"]="u",["\u{00DA}"]="u",
            ["\u{00E7}"]="c",["\u{00C7}"]="c"
        }
        local function Plain(txt)
            txt = tostring(txt or ""):lower()
            for from, to in pairs(AccentMap) do txt = txt:gsub(from, to) end
            return txt
        end

        -- so mexe no que a propria busca escondeu, para nao reaparecer aba
        -- que o hub tinha escondido de proposito
        local hiddenByMe, hooked = {}, {}
        local function filterTabs()
            local q = Plain(tabBox.Text)
            tabClear.Visible = q ~= ""
            local shown, total = 0, 0
            for _, tab in ipairs(win._Plus.Tabs) do
                local ti = tab._Internal
                local btn = ti and ti.Button
                if btn and btn.Parent then
                    total = total + 1
                    if not hooked[btn] then
                        hooked[btn] = true
                        -- escolheu uma aba: limpa, para a lista voltar inteira
                        WJ:Add(btn.Activated:Connect(function()
                            if tabBox.Text ~= "" then tabBox.Text = "" end
                        end))
                    end
                    local show = true
                    if q ~= "" then
                        local label = (ti.Label and ti.Label.Text) or tab.Name
                        show = Plain(label):find(q, 1, true) ~= nil
                            or Plain(tab.Name):find(q, 1, true) ~= nil
                        if not show then
                            -- nao achou pelo nome da aba, entao procura dentro dela
                            for _, e in ipairs(Registry) do
                                if e.Tab == tab and e.Kind ~= "Section" then
                                    local t = (e.TitleLabel and e.TitleLabel.Text) or e.Title
                                    if Plain(t):find(q, 1, true) then show = true; break end
                                end
                            end
                        end
                    end
                    if show then
                        if hiddenByMe[btn] then btn.Visible = true; hiddenByMe[btn] = nil end
                        if btn.Visible then shown = shown + 1 end
                    elseif btn.Visible then
                        btn.Visible = false
                        hiddenByMe[btn] = true
                    end
                end
            end
            tabEmpty.Visible = q ~= "" and shown == 0 and total > 0
        end

        WJ:Add(tabBox:GetPropertyChangedSignal("Text"):Connect(filterTabs))
        WJ:Add(tabClear.Activated:Connect(function() tabBox.Text = "" end))
        WJ:Add(tabBox.Focused:Connect(function()
            if tabStroke then CreateTween({tabStroke, "Thickness", 2.2, 0.15}) end
        end))
        WJ:Add(tabBox.FocusLost:Connect(function()
            if tabStroke then CreateTween({tabStroke, "Thickness", 1.5, 0.15}) end
        end))
        WJ:Add(scroll:GetPropertyChangedSignal("Size"):Connect(function()
            applyTabInset(); fitTabSearch()
        end))
        WJ:Add(scroll:GetPropertyChangedSignal("Position"):Connect(function()
            applyTabInset(); fitTabSearch()
        end))
        Plus.OnLanguage(function()
            tabBox.PlaceholderText = T("SearchTabs")
            tabEmpty.Text = T("NoTabs")
        end)
        fitTabSearch()
        applyTabPad()

        -- ============ ABAS SÓ COM ÍCONE ============
        -- As setinhas ficam no fim da barra de busca: encolhem as abas e, encolhidas, abrem de volta.
        local arrow = Create("ImageButton", tabSearch, {
            Name = "Collapse", Size = UDim2.new(0, 26, 1, 0), Position = UDim2.new(1, 0, 0, 0), AnchorPoint = Vector2.new(1, 0),
            BackgroundTransparency = 1, Image = "", AutoButtonColor = false, ZIndex = 10
        })
        local arrowIcon = InsertTheme(Create("ImageLabel", arrow, {
            Name = "Icon", Size = UDim2.fromOffset(14, 14), Position = UDim2.fromScale(0.5, 0.5), AnchorPoint = Vector2.new(0.5, 0.5),
            BackgroundTransparency = 1, Image = redzlib.Icons.chevronsleft, ImageColor3 = Theme["Color Text"], ImageTransparency = 0.15, ZIndex = 11
        }), "Text")
        local function dressTab(tab)
            local ti = tab._Internal
            local btn = ti and ti.Button
            if not btn or not btn.Parent then return end
            local mini = win._Plus.Compact == true
            local grip, badge = btn:FindFirstChild("LyraGrip"), btn:FindFirstChild("LyraBadge")
            ti.Label.Visible = not mini
            if grip then grip.Visible = not mini end
            if badge then badge.Visible = tab._LyraBadge == true and not mini end
            ti.Icon.Position = mini and UDim2.new(0.5, 0, 0.5, 0) or UDim2.new(0, 8, 0.5, 0)
            ti.Icon.AnchorPoint = Vector2.new(mini and 0.5 or 0, 0.5)
            ti.Icon.Size = mini and UDim2.fromOffset(15, 15) or UDim2.fromOffset(13, 13)
            local dot = btn:FindFirstChild("LyraDot") -- etiqueta encolhida
            if mini and tab._LyraBadge and not dot then
                dot = Create("Frame", btn, {
                    Name = "LyraDot", Size = UDim2.fromOffset(6, 6), Position = UDim2.new(1, -4, 0, 3), AnchorPoint = Vector2.new(1, 0),
                    BackgroundColor3 = Color3.fromRGB(255, 205, 90), BorderSizePixel = 0, ZIndex = btn.ZIndex + 6
                })
                Make("Corner", dot, UDim.new(1, 0))
            end
            if dot then dot.Visible = mini and tab._LyraBadge == true end
            local starred = win._Plus.Drag and win._Plus.Drag.IsFavorite and win._Plus.Drag.IsFavorite(tab)
            local star = btn:FindFirstChild("LyraStar") -- aba favorita
            if starred and not star then
                star = Create("ImageLabel", btn, {
                    Name = "LyraStar", Size = UDim2.fromOffset(9, 9), AnchorPoint = Vector2.new(0.5, 0.5), BackgroundTransparency = 1, Image = redzlib.Icons.star,
                    ImageColor3 = Color3.fromRGB(255, 205, 90), ZIndex = btn.ZIndex + 6
                })
                star:SetAttribute("LyraNoXmas", true)
            end
            if star then
                star.Visible = starred == true
                star.Position = mini and UDim2.new(0.5, 9, 0, 6) or UDim2.new(0, 21, 0, 6)
            end
            local letter = btn:FindFirstChild("LyraLetter") -- aba sem ícone mostra a primeira letra
            if mini and ti.Icon.Image == "" and not letter then
                letter = InsertTheme(Create("TextLabel", btn, {
                    Name = "LyraLetter", Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Font = Enum.Font.GothamBold, TextSize = 12,
                    TextColor3 = Theme["Color Text"], Text = string.upper(utf8.char(utf8.codepoint(tostring(tab.Name) .. " ", 1))), ZIndex = btn.ZIndex + 3
                }), "Text")
                letter:SetAttribute("LyraNoTranslate", true)
            end
            if letter then letter.Visible = mini end
            -- encolhida, a aba mostra o nome num balãozinho quando abre
            if not ti.MiniHook then
                ti.MiniHook = true
                WJ:Add(btn.Activated:Connect(function() if win._Plus.Compact and not win._TabHeld then win._Plus.TabBubble(tab) end end))
            end
        end
        win._Plus.DressTab = dressTab

        local bubble, bubbleToken
        function win._Plus.TabBubble(tab)
            local btn = tab._Internal.Button
            if bubble then bubble:Destroy() end
            local my = {}
            bubbleToken = my
            local k = GuiScale()
            local at = (btn.AbsolutePosition - main.AbsolutePosition) / k
            bubble = Create("TextLabel", main, {
                Name = "LyraTabName", AutomaticSize = "X", Size = UDim2.fromOffset(0, 22), AnchorPoint = Vector2.new(0, 0.5),
                Position = UDim2.fromOffset(at.X + btn.AbsoluteSize.X / k + 2, at.Y + btn.AbsoluteSize.Y / k / 2), BackgroundColor3 = Color3.new(1, 1, 1),
                BorderSizePixel = 0, Font = Enum.Font.GothamBold, TextSize = 11, TextColor3 = Color3.fromRGB(30, 16, 22), Text = tab._Internal.Label.Text, RichText = true, ZIndex = 60
            }, {Create("UIPadding", {PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 10)})})
            bubble:SetAttribute("LyraNoTranslate", true)
            Make("Corner", bubble, UDim.new(1, 0))
            TweenService:Create(bubble, TweenInfo.new(0.24, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {Position = bubble.Position + UDim2.fromOffset(8, 0)}):Play()
            local mine = bubble
            task.delay(1.1, function()
                if bubbleToken ~= my or not mine.Parent then return end
                TweenService:Create(mine, TweenInfo.new(0.2), {BackgroundTransparency = 1, TextTransparency = 1}):Play()
                task.wait(0.22)
                if mine.Parent then mine:Destroy() end
            end)
        end

        -- ---- duas funções por linha quando sobra espaço ----
        -- Só botão e toggle de nome curto dividem a linha; o resto continua inteiro.
        local Columns = setmetatable({}, {__mode = "k"})
        local function columnsFor(tab)
            local cont = tab.Cont
            local layout = cont:FindFirstChildOfClass("UIListLayout")
            local pad = cont:FindFirstChildOfClass("UIPadding")
            if not layout then return nil end
            local C = {Layout = layout, Kept = {}, Conns = {}, Watch = {}}
            local function fits(child, width)
                local entry = C.Entries[child]
                if not entry or entry.AccessoryRow or (entry.Kind ~= "Toggle" and entry.Kind ~= "Button") or child.Name ~= "Option" then return false end
                local label = entry.TitleLabel
                if not label then return false end
                local ok, size = pcall(TextService.GetTextSize, TextService, label.Text, label.TextSize, Enum.Font.Gotham, Vector2.new(1000, 60))
                if not ok or size.X > width - (entry.Kind == "Toggle" and 72 or 44) then return false end
                return not (entry.DescLabel and entry.DescLabel.Visible and #entry.DescLabel.Text > 44)
            end
            function C.Flow()
                C.Queued = false
                if C.Off or not cont.Parent then return end
                local k, gap = PageScale(win, cont), layout.Padding.Offset
                local full = cont.AbsoluteSize.X / k - (pad and pad.PaddingLeft.Offset + pad.PaddingRight.Offset or 0)
                if full <= 0 then return end
                C.Entries = {}
                for _, e in ipairs(Registry) do if e.Tab == tab and e.Frame then C.Entries[e.Frame] = e end end
                local list = {}
                for i, child in ipairs(cont:GetChildren()) do
                    if child:IsA("GuiObject") then
                        if not C.Kept[child] then C.Kept[child] = child.Size end
                        if not C.Watch[child] then
                            C.Watch[child] = {child:GetPropertyChangedSignal("AbsoluteSize"):Connect(C.Queue), child:GetPropertyChangedSignal("Visible"):Connect(C.Queue)}
                        end
                        if child.Visible then table.insert(list, {child, i}) end
                    end
                end
                table.sort(list, function(a, b)
                    if a[1].LayoutOrder ~= b[1].LayoutOrder then return a[1].LayoutOrder < b[1].LayoutOrder end
                    return a[2] < b[2]
                end)
                local side = gap + 3 -- espaço entre as duas colunas
                local half = (full - side) / 2
                local function height(child)
                    local scale = child:FindFirstChildOfClass("UIScale")
                    local h = child.AbsoluteSize.Y / k / (scale and scale.Scale > 0 and scale.Scale or 1)
                    return math.max(h, C.Kept[child].Y.Offset)
                end
                local y, i = 0, 1
                while i <= #list do
                    local a, b = list[i][1], list[i + 1] and list[i + 1][1]
                    local size = C.Kept[a]
                    if b and fits(a, half) and fits(b, half) then
                        local other = C.Kept[b]
                        a.Position, b.Position = UDim2.fromOffset(0, y), UDim2.new(0.5, side / 2, 0, y)
                        a.Size = UDim2.new(0.5, -side / 2, size.Y.Scale, size.Y.Offset)
                        b.Size = UDim2.new(0.5, -side / 2, other.Y.Scale, other.Y.Offset)
                        y = y + math.max(height(a), height(b)) + gap
                        i = i + 2
                    else
                        a.Position = UDim2.fromOffset(0, y)
                        if a.Size ~= size and a.Size.X.Scale == 0.5 then a.Size = size end
                        y = y + height(a) + gap
                        i = i + 1
                    end
                end
                cont.CanvasSize = UDim2.fromOffset(0, y + (pad and pad.PaddingTop.Offset + pad.PaddingBottom.Offset or 0))
            end
            function C.Queue()
                if C.Queued or C.Off then return end
                if redzlib._PageZoom and redzlib._PageZoom.Parent == cont and not C.First then return end -- no fim do zoom ele é chamado de novo
                C.First = nil
                C.Queued = true
                task.defer(C.Flow)
            end
            function C.Stop()
                C.Off = true
                for _, c in ipairs(C.Conns) do c:Disconnect() end
                for _, pair in pairs(C.Watch) do for _, c in ipairs(pair) do c:Disconnect() end end
                for child, size in pairs(C.Kept) do
                    if child.Parent == cont then
                        if child.Size.X.Scale == 0.5 then child.Size = size end
                        child.Position = UDim2.new()
                    end
                end
                cont.CanvasSize = UDim2.new()
                layout.Parent = cont
            end
            table.insert(C.Conns, cont.ChildAdded:Connect(C.Queue))
            table.insert(C.Conns, cont.ChildRemoved:Connect(C.Queue))
            table.insert(C.Conns, cont:GetPropertyChangedSignal("AbsoluteSize"):Connect(C.Queue))
            layout.Parent = nil
            C.Flow()
            C.Queue()
            return C
        end
        local function updateColumns()
            local wanted = win._Plus.Compact and Save.TwoColumns ~= false
            for _, tab in ipairs(win._Plus.Tabs) do
                local cont = tab.Cont
                if wanted then
                    if cont.Parent and not Columns[cont] then Columns[cont] = columnsFor(tab) end -- as outras entram quando abrirem
                    if cont.Parent and Columns[cont] then Columns[cont].First = true; Columns[cont].Queue() end
                elseif Columns[cont] then
                    Columns[cont].Stop()
                    Columns[cont] = nil
                end
            end
        end
        function win._OnPage() -- abriu uma aba: colunas e cartões se ajustam à largura de agora
            if win._Plus.Compact then updateColumns() end
            for _, fn in ipairs(win._Plus.Relayout) do fn() end
        end
        function win:SetTwoColumns(value)
            Save.TwoColumns = value ~= false
            Persist()
            updateColumns()
        end

        function win:SetCompactTabs(value, instant)
            value = value == true
            if value == (win._Plus.Compact == true) then return end
            if value and tabBox.Text ~= "" then tabBox.Text = "" end
            win._Plus.Compact = value
            if Save.CompactTabs ~= (value or nil) then Save.CompactTabs = value or nil; Persist() end
            tabBox.Visible = not value
            tabSearch.Icon.Visible = not value
            arrow.Size = value and UDim2.fromScale(1, 1) or UDim2.new(0, 26, 1, 0)
            arrowIcon.Image = value and redzlib.Icons.chevronsright or redzlib.Icons.chevronsleft
            I.SetTabsCompact(value)
            fitTabSearch()
            for _, tab in ipairs(win._Plus.Tabs) do dressTab(tab) end
            local header = scroll:FindFirstChild("LyraStudioHeader")
            if header then
                header.Title.Visible = not value
                header.Line.Size = value and UDim2.new(1, -8, 0, 2) or UDim2.new(1, -56, 0, 2)
                header.Line.Position = UDim2.new(0, value and 4 or 52, 0, 10)
            end
            updateColumns()
            if bubble then bubble:Destroy(); bubble = nil end
            if not instant then -- desliza só a página: redimensionar tudo a cada quadro travaria no celular
                for _, page in ipairs(I.Containers:GetChildren()) do
                    if page:IsA("ScrollingFrame") then
                        page.Position = UDim2.new(0, value and 46 or -46, 0, 0)
                        TweenService:Create(page, TweenInfo.new(0.34, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {Position = UDim2.new()}):Play()
                    end
                end
                task.defer(win._OnPage)
                arrowIcon.Rotation = value and -180 or 180
                TweenService:Create(arrowIcon, TweenInfo.new(0.34, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {Rotation = 0}):Play()
            end
            if win._Plus.OnCompact then win._Plus.OnCompact(value) end
        end
        function win:IsCompactTabs() return win._Plus.Compact == true end
        WJ:Add(arrow.Activated:Connect(function() win:SetCompactTabs(not win._Plus.Compact) end))
        if cfg.CompactTabs ~= nil and Save.CompactTabs == nil and not Save.GuideDone then Save.CompactTabs = cfg.CompactTabs == true or nil end
        if Save.CompactTabs then win:SetCompactTabs(true, true) end

        function win:SetTabSearch(enabled)
            tabSearch.Visible = enabled ~= false
            applyTabPad()
            if not tabSearch.Visible and tabBox.Text ~= "" then tabBox.Text = "" end
            fitTabSearch()
        end
        function win:FilterTabs(txt) tabBox.Text = tostring(txt or "") end
        if cfg.TabSearch == false then win:SetTabSearch(false) end

        function win:SetLanguageButton(enabled) langBtn.Visible = enabled ~= false end
        function win:OpenLanguageMenu() openLanguageMenu() end
        if cfg.LanguageButton == false then langBtn.Visible = false end

        -- lembrar posição da janela
        if type(Save.UIPosition) == "table" and #Save.UIPosition == 4 and cfg.RememberPosition ~= false then
            local p = Save.UIPosition
            if tonumber(p[1]) and tonumber(p[2]) and tonumber(p[3]) and tonumber(p[4]) then
                main.Position = UDim2.new(p[1], p[2], p[3], p[4])
                task.defer(function()
                    local view = workspace.CurrentCamera.ViewportSize
                    local a, s = main.AbsolutePosition, main.AbsoluteSize
                    if a.X + s.X < 40 or a.Y < -10 or a.X > view.X - 40 or a.Y > view.Y - 30 then win:Center() end
                end)
            end
        end
        local posToken = 0
        WJ:Add(main:GetPropertyChangedSignal("Position"):Connect(function()
            posToken += 1
            local my = posToken
            task.delay(0.8, function()
                if my ~= posToken or not main.Parent or win._Plus.Pulling then return end
                local p = main.Position
                Save.UIPosition = {p.X.Scale, p.X.Offset, p.Y.Scale, p.Y.Offset}
                Persist()
            end)
        end))

        -- botão flutuante no celular
        -- botão flutuante só se pedir (MobileButton = true), porque o hub já costuma ter o próprio
        if cfg.MobileButton == true then
            pcall(function()
                win:AddMinimizeButton({
                    Button = {Image = cfg.MobileIcon or "rbxassetid://81034145657954", BackgroundTransparency = 0.1, Size = UDim2.fromOffset(42, 42)},
                    Corner = {CornerRadius = UDim.new(1, 0)}
                })
            end)
        end

        if cfg.ToggleKey then redzlib:SetToggleKey(cfg.ToggleKey) end

        -- autoload (antes de criar os elementos, para eles já nascerem com os valores salvos)
        local auto = Save.AutoLoad[RootFolder()]
        if cfg.AutoLoad ~= false and type(auto) == "string" and HasFS() then
            redzlib:LoadConfig(auto, true)
        end

        if cfg.Favorites ~= false then task.defer(Plus.BuildFavoritesTab, win) end
        if cfg.Christmas ~= false and Settings.Christmas ~= false then
            local ok, err = pcall(Plus.ApplyChristmas, win)
            if not ok then warn("[Lyra Plus] Natal: " .. tostring(err)) end
        end
    end

    -- ============================== LYRA STUDIO • EXTRAS ==============================
    function Plus.AddStudioExtras(win, studio)
        local I = win._Internal
        local main = I.MainFrame
        local WJ = win._Plus.Janitor
        local bg = main:FindFirstChild("LyraBackground")
        local lift = main:FindFirstChild("LyraBackgroundLift")
        local aurora = main:FindFirstChild("LyraAuroraLayer")
        local auroraGradient = aurora and aurora:FindFirstChildOfClass("UIGradient")
        local leftImg = main:FindFirstChild("LeftCharacterImage")
        local rightImg = main:FindFirstChild("RightCharacterImage", true)
        local original = {
            Bg = bg and bg.Image, BgScale = bg and bg.ScaleType, Char = rightImg and rightImg.Image,
            TitleColor = I.Title.TextColor3, TitleIcon = I.TitleIcon.Image, Lift = lift and lift.BackgroundColor3,
            AuroraHeight = aurora and aurora.Size.Y.Offset or 145
        }
        local created = {}
        local function F(name) return "LyraStudio_" .. name end
        local function keep(obj) table.insert(created, obj); return obj end
        local function asset(text)
            local id = tostring(text or ""):match("%d+")
            return id and ("rbxassetid://" .. id) or nil
        end
        local function savedColor(flag, apply)
            if typeof(Flags[flag]) == "Color3" then apply(Flags[flag]) end
        end

        local okLooks, errLooks = pcall(Plus.AddTogglePicker, win, studio)
        if not okLooks then warn("[Lyra Plus] estilos de toggle: " .. tostring(errLooks)) end
        okLooks, errLooks = pcall(Plus.AddLookPickers, win, studio)
        if not okLooks then warn("[Lyra Plus] estilos: " .. tostring(errLooks)) end

        -- ---------------- JANELA ----------------
        studio:AddSection({"JANELA • TAMANHO E POSIÇÃO"})
        local Sizes = {["Pequena"] = {450, 300}, ["Média"] = {520, 360}, ["Grande"] = {600, 410}, ["Gigante"] = {720, 470}}
        keep(studio:AddDropdown({Name = "Tamanho da janela", Options = {"Pequena", "Média", "Grande", "Gigante"}, Flag = F("WindowSize"), Callback = function(v)
            local size = type(v) == "string" and Sizes[v]
            if size then win:SetSize(size[1], size[2]) end
        end}))
        keep(studio:AddSlider({Name = "Largura das abas", Min = 135, Max = 250, Increase = 1, Default = math.floor(I.TabResizeHandle.Position.X.Offset), Flag = F("TabWidth"), Callback = function(v)
            if I.TabResizeHandle and I.TabResizeHandle.Parent then I.TabResizeHandle.Position = UDim2.new(0, v, 1, 0) end
        end}))
        studio:AddButton({Name = "Centralizar janela", Callback = function() win:Center() end})
        keep(studio:AddToggle({Name = "Travar posição da janela", Default = false, Flag = F("LockDrag"), Callback = function(v)
            win:SetDraggable(not v)
        end}))

        -- ---------------- CANTOS E TEXTO ----------------
        studio:AddSection({"FORMAS • CANTOS E TEXTO"})
        keep(studio:AddSlider({Name = "Arredondamento dos cantos", Min = 0, Max = 24, Increase = 1, Default = 12, Flag = F("Radius"), Callback = function(v)
            win:SetCornerRadius(v)
        end}))
        keep(studio:AddSlider({Name = "Tamanho do texto (%)", Min = 80, Max = 140, Increase = 5, Default = 100, Flag = F("TextScale"), Callback = function(v)
            win:SetTextScale(v)
        end}))

        studio:AddSection({"VISUAL • ANIMAÇÕES E EFEITOS"})
        keep(studio:AddToggle({Name = "Animação ao abrir/fechar", Default = Settings.WindowAnimations ~= false, Flag = F("WindowAnim"), Callback = function(v)
            Settings.WindowAnimations = v
        end}))
        keep(studio:AddToggle({Name = "Barra colorida nos toggles ligados", Default = Settings.ToggleBars ~= false, Flag = F("ToggleBars"), Callback = function(v)
            Settings.ToggleBars = v
            for _, d in ipairs(ScreenGui:GetDescendants()) do
                if d.Name == "LyraActiveBar" then d.Visible = v end
            end
        end}))
        studio:AddButton({Name = "Testar animação da janela", Callback = function()
            win:Close()
            task.delay(0.35, function() win:Open() end)
        end})
        keep(studio:AddToggle({Name = "Toggle verde (Vidro e Gota)", Default = Settings.ToggleStyle ~= "theme", Flag = F("ToggleIOS"), Callback = function(v)
            redzlib:SetToggleStyle(v and "ios" or "theme")
        end}))
        keep(studio:AddDropdown({Name = "Limite de FPS", Desc = "Para telas de 120/144 Hz", Options = {"60", "120", "144", "240", "Sem limite"}, Flag = F("FpsCap"), Callback = function(v)
            if type(v) == "table" then v = v[1] end
            if type(v) ~= "string" or v == "" then return end
            local cap = tonumber(v) or 1000
            local fn = (type(setfpscap) == "function" and setfpscap) or (type(set_fps_cap) == "function" and set_fps_cap)
            if fn then pcall(fn, cap) end
        end}))

        -- ---------------- NATAL ----------------
        if win._Plus.Christmas then
            studio:AddSection({"ATALHOS • RODA, ABAS E GUIA"})
            studio:AddDropdown({Name = "Abrir a roda rápida", Desc = "Suas favoritas em volta do logo", Options = {"Segurar o logo", "Um toque no logo"},
                Default = Save.WheelTap and "Um toque no logo" or "Segurar o logo", Callback = function(v)
                    if type(v) == "table" then v = v[1] end
                    win:SetWheelMode(v == "Um toque no logo" and "tap" or "hold")
                end})
            studio:AddButton({Name = "Ver a roda rápida", Callback = function() win:OpenWheel() end})
            studio:AddToggle({Name = "Espiar a aba", Desc = "Segura uma aba e vê o que tem dentro", Default = Settings.TabPeek ~= false, Callback = function(v)
                Settings.TabPeek = v == true
                if v then Save.TabPeek = nil else Save.TabPeek = false end
                Persist()
            end})
            studio:AddToggle({Name = "Vidro segue o dedo", Desc = "Arrasta a aba aberta para passar pelas outras", Default = Settings.GlassDrag ~= false, Callback = function(v)
                Settings.GlassDrag = v == true
                if v then Save.GlassDrag = nil else Save.GlassDrag = false end
                Persist()
            end})
            if win.SetEdgePull then
                local Sides = {["Direita"] = "right", ["Esquerda"] = "left", ["Desligado"] = "off"}
                studio:AddDropdown({Name = "Puxar o hub da beirada", Desc = "Com o hub fechado, puxa o cantinho da tela", Options = {"Direita", "Esquerda", "Desligado"},
                    Default = Save.EdgePull == "left" and "Esquerda" or Save.EdgePull == "off" and "Desligado" or "Direita", Callback = function(v)
                        if type(v) == "table" then v = v[1] end
                        if Sides[v] then win:SetEdgePull(Sides[v]) end
                    end})
            end
            studio:AddButton({Name = "Ver o guia de novo", Callback = function() win:ShowGuide() end})
            studio:AddButton({Name = "Voltar a ordem normal das abas", Callback = function() win:ResetTabOrder() end})
            if win.SetCompactTabs then
                local mini
                mini = studio:AddToggle({Name = "Abas só com ícone", Default = win:IsCompactTabs(), Callback = function(v) win:SetCompactTabs(v) end})
                win._Plus.OnCompact = function(v) if mini:Get() ~= v then mini:Set(v) end end
                studio:AddToggle({Name = "Duas funções por linha", Desc = "Quando as abas estão só com ícone", Default = Save.TwoColumns ~= false, Callback = function(v) win:SetTwoColumns(v) end})
            end
            studio:AddSection({"ÉPOCA • VISUAL PELA DATA"})
            -- Automático segue a data; os outros servem para ver como fica antes da hora
            studio:AddDropdown({Name = "Visual da época", Desc = "Automático troca sozinho pela data", Options = {"Automático", "Natal", "Roxo", "Ano Novo"},
                Default = Save.SeasonMode or "Automático", Callback = function(v)
                    if type(v) == "table" then v = v[1] end
                    if type(v) == "string" then win:SetSeason(v) end
                end})
            studio:AddSection({"NATAL • DECORAÇÃO 🎄"})
            keep(studio:AddToggle({Name = "Neve caindo", Default = true, Flag = F("Snow"), Callback = function(v) win:SetSnow(v) end}))
            keep(studio:AddToggle({Name = "Pisca-pisca de Natal", Default = false, Flag = F("ChristmasLightsV2"), Callback = function(v) win:SetChristmasLights(v) end}))
            keep(studio:AddToggle({Name = "Brilhos dourados", Default = true, Flag = F("Sparkles"), Callback = function(v) win:SetSparkles(v) end}))
            keep(studio:AddToggle({Name = "Contagem para o Natal", Default = true, Flag = F("Countdown"), Callback = function(v) win:SetCountdown(v) end}))
            keep(studio:AddToggle({Name = "Fogos do Ano Novo", Default = true, Flag = F("Fireworks"), Callback = function(v) win:SetFireworks(v) end}))
        end

        -- ---------------- FUNDO ----------------
        if bg then
            studio:AddSection({"FUNDO • IMAGEM E COR"})
            keep(studio:AddToggle({Name = "Mostrar imagem de fundo", Default = true, Flag = F("ShowBackground"), Callback = function(v)
                bg.Visible = v
            end}))
            -- imagens prontas (IDs de decal públicos; rbxthumb funciona com decal)
            local thumb = function(id) return "rbxthumb://type=Asset&id=" .. id .. "&w=420&h=420" end
            local Backgrounds = {
                {"Original", original.Bg},
                {"Galáxia", thumb(1120738435)},
                {"Galáxia 2", thumb(13131549391)},
                {"Anime aesthetic", thumb(5252447904)},
                {"Anime aesthetic 2", thumb(5191098772)},
                {"Anime rosa", thumb(6981864761)},
                {"Soft aesthetic", thumb(5180300644)},
                {"Pastel", thumb(1314364778)},
                {"Animal wallpaper", thumb(11542614607)},
                {"Sem imagem", false}
            }
            local bgNames, bgById = {}, {}
            for _, item in ipairs(Backgrounds) do table.insert(bgNames, item[1]); bgById[item[1]] = item[2] end
            keep(studio:AddDropdown({Name = "Imagem de fundo", Desc = "Imagens prontas", Options = bgNames, Default = "Original", Flag = F("BackgroundPreset"), Callback = function(v)
                local img = type(v) == "string" and bgById[v]
                if img == nil then return end
                if img == false then bg.Visible = false; return end
                bg.Visible = true
                bg.Image = img
            end}))
            keep(studio:AddTextBox({Name = "ID da imagem de fundo", PlaceholderText = "rbxassetid://...", Flag = F("BackgroundId"), Callback = function(t)
                local id = asset(t)
                if id then bg.Image = id end
            end}))
            keep(studio:AddDropdown({Name = "Ajuste da imagem", Options = {"Crop", "Fit", "Stretch", "Tile"}, Flag = F("BackgroundScale"), Callback = function(v)
                if type(v) == "string" and Enum.ScaleType[v] then bg.ScaleType = Enum.ScaleType[v] end
            end}))
            if lift then
                keep(studio:AddColorPicker({Name = "Tom do fundo", Default = original.Lift, Flag = F("TintColor"), Callback = function(c)
                    lift.BackgroundColor3 = c
                end}))
                savedColor(F("TintColor"), function(c) lift.BackgroundColor3 = c end)
                keep(studio:AddSlider({Name = "Intensidade do tom (%)", Min = 0, Max = 60, Increase = 1, Default = math.floor((1 - lift.BackgroundTransparency) * 100 + 0.5), Flag = F("TintAmount"), Callback = function(v)
                    lift.BackgroundTransparency = 1 - v / 100
                end}))
            end
            studio:AddButton({Name = "Restaurar fundo original", Callback = function()
                bg.Image = original.Bg
                bg.ScaleType = original.BgScale
                bg.Visible = true
                if lift then lift.BackgroundColor3 = original.Lift; lift.BackgroundTransparency = 0.91 end
            end})
        end

        -- ---------------- AURORA ----------------
        if aurora then
            studio:AddSection({"AURORA • BRILHO DO TOPO"})
            local function setAurora(c)
                aurora.BackgroundColor3 = c
                if auroraGradient then
                    local dark = c:Lerp(Color3.new(0, 0, 0), 0.7)
                    auroraGradient.Color = ColorSequence.new({ColorSequenceKeypoint.new(0, dark), ColorSequenceKeypoint.new(0.5, c), ColorSequenceKeypoint.new(1, dark)})
                end
            end
            keep(studio:AddToggle({Name = "Aurora", Default = true, Flag = F("Aurora"), Callback = function(v) aurora.Visible = v end}))
            keep(studio:AddColorPicker({Name = "Cor da aurora", Default = aurora.BackgroundColor3, Flag = F("AuroraColor"), Callback = setAurora}))
            savedColor(F("AuroraColor"), setAurora)
        end

        -- ---------------- PERSONAGEM ----------------
        if rightImg then
            studio:AddSection({"PERSONAGEM • IMAGEM DECORATIVA"})
            keep(studio:AddToggle({Name = "Mostrar personagem", Default = true, Flag = F("ShowCharacter"), Callback = function(v)
                rightImg.Visible = v
                if leftImg then leftImg.Visible = v end
            end}))
            keep(studio:AddTextBox({Name = "ID da imagem do personagem", PlaceholderText = "rbxassetid://...", Flag = F("CharacterId"), Callback = function(t)
                local id = asset(t)
                if id then rightImg.Image = id; if leftImg then leftImg.Image = id end end
            end}))
            studio:AddButton({Name = "Restaurar personagem original", Callback = function()
                rightImg.Image = original.Char
                if leftImg then leftImg.Image = original.Char end
                rightImg.Visible = true
            end})
        end

        -- ---------------- ARCO-ÍRIS ----------------
        studio:AddSection({"RGB • MODO ARCO-ÍRIS"})
        local rainbowOn, rainbowSpeed, rainbowRun, savedAccent = false, 3, 0, nil
        keep(studio:AddSlider({Name = "Velocidade do arco-íris", Min = 1, Max = 10, Increase = 1, Default = 3, Flag = F("RainbowSpeed"), Callback = function(v)
            rainbowSpeed = v
        end}))
        keep(studio:AddToggle({Name = "Modo arco-íris (cor animada)", Default = false, Flag = F("Rainbow"), Callback = function(v)
            if v == rainbowOn then return end
            rainbowOn = v
            rainbowRun += 1
            local my = rainbowRun
            if v then
                savedAccent = Theme["Color Theme"]
                task.spawn(function()
                    local hue = 0
                    while rainbowOn and my == rainbowRun and main.Parent do
                        if main.Visible then
                            hue = (hue + 0.008 * rainbowSpeed) % 1
                            pcall(function() redzlib:SetAccentColor(Color3.fromHSV(hue, 0.72, 1)) end)
                            task.wait(0.25)
                        else
                            task.wait(0.5)
                        end
                    end
                end)
            elseif savedAccent then
                pcall(function() redzlib:SetAccentColor(savedAccent) end)
            end
        end}))
        WJ:Add(function() rainbowOn = false end)

        -- ---------------- TELA ----------------
        studio:AddSection({"TELA • DESFOQUE E ESCURECER"})
        local Lighting = game:GetService("Lighting")

        -- [Lyra Plus] Limpa sobra de uma execucao anterior do hub. Sem isso,
        -- rodar o script duas vezes deixava um desfoque orfao ligado para sempre.
        for _, old in ipairs(Lighting:GetChildren()) do
            if old.Name == "LyraBlur" and old:IsA("BlurEffect") then old:Destroy() end
        end
        pcall(function()
            for _, old in ipairs(ScreenGui.Parent:GetChildren()) do
                if old.Name == "LyraDim" and old:IsA("ScreenGui") then old:Destroy() end
            end
        end)

        -- desfoque desligado de fabrica: o efeito nem e criado, so nasce se o slider subir
        local blur
        local function ensureBlur()
            if blur then return end
            blur = Instance.new("BlurEffect")
            blur.Name = "LyraBlur"
            blur.Size = 0
            blur.Enabled = false
            blur.Parent = Lighting
            WJ:Add(blur)
        end
        local dimGui = Instance.new("ScreenGui")
        dimGui.Name = "LyraDim"
        dimGui.IgnoreGuiInset = true
        dimGui.ResetOnSpawn = false
        dimGui.DisplayOrder = (ScreenGui.DisplayOrder or 0) - 1
        local dim = Create("Frame", dimGui, {Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(0, 0, 0), BackgroundTransparency = 1, BorderSizePixel = 0})
        pcall(function() dimGui.Parent = ScreenGui.Parent end)
        WJ:Add(dimGui)
        local blurSize, dimAmount, dead = 0, 0, false

        -- o desfoque e o escurecer so valem com a janela aberta de verdade
        local function refreshScreen()
            if dead then return end
            local alive = main.Parent ~= nil and ScreenGui.Parent ~= nil
            local open = alive and main.Visible and not I.IsMinimized() and main.AbsoluteSize.Y > 60
            if blurSize > 0 then ensureBlur() end
            if blur then
                blur.Enabled = open and blurSize > 0
                blur.Size = blurSize
            end
            dim.BackgroundTransparency = open and (1 - dimAmount / 100) or 1
        end

        -- Desliga tudo e some com as sobras. O desfoque mora na Lighting e a
        -- camada escura e outra ScreenGui, entao nenhum dos dois morre junto
        -- com a janela: tem que apagar na mao quando o hub fecha.
        local function killScreen()
            dead = true
            if blur then
                blur.Enabled = false
                blur.Size = 0
                blur.Parent = nil
            end
            dim.BackgroundTransparency = 1
            pcall(function() dimGui:Destroy() end)
        end

        WJ:Add(main:GetPropertyChangedSignal("Visible"):Connect(refreshScreen))
        WJ:Add(main:GetPropertyChangedSignal("Size"):Connect(refreshScreen)) -- minimizar (só a barra) tira o desfoque
        WJ:Add(main:GetPropertyChangedSignal("AbsoluteSize"):Connect(refreshScreen))
        WJ:Add(ScreenGui.Destroying:Connect(killScreen))          -- botao X do hub
        WJ:Add(main.Destroying:Connect(killScreen))
        WJ:Add(ScreenGui.AncestryChanged:Connect(function(_, parent)
            if parent == nil then killScreen() else refreshScreen() end
        end))
        -- rede de seguranca: confere de novo depois da animacao de minimizar
        WJ:Add(I.MinimizeButton.Activated:Connect(function()
            task.delay(0.35, refreshScreen)
        end))
        keep(studio:AddSlider({Name = "Desfoque do jogo atrás", Min = 0, Max = 24, Increase = 1, Default = 0, Flag = F("BlurV2"), Callback = function(v)
            blurSize = v; refreshScreen()
        end}))
        keep(studio:AddSlider({Name = "Escurecer o jogo (%)", Min = 0, Max = 80, Increase = 5, Default = 0, Flag = F("Dim"), Callback = function(v)
            dimAmount = v; refreshScreen()
        end}))
        -- [Lyra Plus] modo leve: tira o que mais pesa no celular (desfoque do jogo,
        -- neve, luzes, partículas e animação de cor das abas)
        local liteBlurBackup
        keep(studio:AddToggle({Name = "Modo leve (mais FPS)", Desc = "Tira desfoque, neve, luzes e partículas", Default = Settings.LiteMode == true, Flag = F("LiteMode"), Callback = function(v)
            Settings.LiteMode = v == true
            if v then
                liteBlurBackup = liteBlurBackup or blurSize
                blurSize = 0
            elseif liteBlurBackup then
                blurSize = liteBlurBackup; liteBlurBackup = nil
            end
            refreshScreen()
            if win.SetChristmasLite then win:SetChristmasLite(v) end
            if win._Plus.Border then win._Plus.Border.Refresh() end
            for _, d in ipairs(main:GetDescendants()) do
                if d.Name == "LyraAmbientParticle" then d.Visible = not v end
            end
        end}))

        -- ---------------- HUD / EXTRAS ----------------
        studio:AddSection({"HUD • EXTRAS"})
        local watermark, keybindList
        keep(studio:AddToggle({Name = "Watermark (FPS • ping • hora)", Default = false, Flag = F("Watermark"), Callback = function(v)
            if v and not watermark then
                watermark = redzlib:CreateWatermark({Title = I.Title.ContentText ~= "" and I.Title.ContentText or "Lyra"})
            elseif not v and watermark then
                watermark:Destroy(); watermark = nil
            end
        end}))
        keep(studio:AddToggle({Name = "Lista de keybinds na tela", Default = false, Flag = F("KeybindList"), Callback = function(v)
            if v and not keybindList then
                keybindList = redzlib:CreateKeybindList({ShowAll = true})
            elseif not v and keybindList then
                keybindList:Destroy(); keybindList = nil
            end
        end}))
        WJ:Add(function()
            if watermark then watermark:Destroy() end
            if keybindList then keybindList:Destroy() end
        end)
        keep(studio:AddToggle({Name = "Avisos de Ativado/Desativado", Default = Settings.ActionNotices ~= false, Flag = F("ActionNotices"), Callback = function(v)
            redzlib:SetActionNotices(v)
        end}))
        keep(studio:AddToggle({Name = "Botão de busca na barra", Default = I.TopBar:FindFirstChild("LyraSearchButton") ~= nil, Flag = F("SearchButton"), Callback = function(v)
            win:SetSearchButton(v)
        end}))
        local toggleKey = keep(studio:AddKeybind({Name = "Tecla para abrir/fechar", Desc = "Esc ou Backspace para limpar",
            Default = Plus.ToggleKey and Plus.KeyName(Plus.ToggleKey) or "None", Flag = F("ToggleKey"),
            ChangedCallback = function(key) redzlib:SetToggleKey(key) end}))
        if toggleKey and toggleKey:Get() then redzlib:SetToggleKey(toggleKey:Get()) end

        -- ---------------- IDIOMA ----------------
        studio:AddSection({"IDIOMA • LANGUAGE"})
        keep(studio:AddToggle({Name = "Tradução automática (internet)", Desc = "Traduz tudo do hub, até o que não está no dicionário", Default = Save.AutoTranslate ~= false, Flag = F("AutoTranslate"), Callback = function(v)
            redzlib:SetAutoTranslate(v)
        end}))
        -- cada idioma aparece escrito nele mesmo, entao da para achar o seu
        -- mesmo que a interface esteja num idioma que voce nao le.
        local langCodes, langNames, langByName = redzlib:GetLanguages(), {}, {}
        for _, code in ipairs(langCodes) do
            local label = redzlib:GetLanguageName(code)
            table.insert(langNames, label)
            langByName[label] = code
        end
        local langDrop
        langDrop = keep(studio:AddDropdown({
            Name = "Idioma da biblioteca", Options = langNames,
            Default = redzlib:GetLanguageName(redzlib:GetLanguage()), Flag = F("Language"),
            Callback = function(v)
                local code = langByName[tostring(v)] or tostring(v)
                if Lang.Dict[code] and code ~= redzlib:GetLanguage() then
                    redzlib:SetLanguage(code)
                end
            end
        }))
        -- se trocar pelo botao da barra, o dropdown acompanha
        WJ:Add(Connection.LanguageChanged:Connect(function(code)
            if langDrop and type(langDrop.Set) == "function" then
                pcall(langDrop.Set, langDrop, redzlib:GetLanguageName(code))
            end
        end))
        keep(studio:AddToggle({Name = "Barra de busca das abas", Default = true, Flag = F("TabSearch"),
            Callback = function(v) win:SetTabSearch(v) end}))
        keep(studio:AddToggle({Name = "Linha de vidro no topo", Default = true, Flag = F("GlassLine"),
            Callback = function(v) win:SetGlassLine(v) end}))
        keep(studio:AddToggle({Name = "Botão de idioma na barra", Desc = "Fica ao lado da contagem do Natal",
            Default = true, Flag = F("LanguageButton"), Callback = function(v) win:SetLanguageButton(v) end}))

        -- ---------------- RESET ----------------
        studio:AddSection({"RESTAURAR • EXTRAS"})
        studio:AddButton({Name = "Resetar personalizações extras", Desc = "Volta tudo desta parte ao padrão", Callback = function()
            for _, obj in ipairs(created) do
                if type(obj) == "table" and type(obj.Reset) == "function" then pcall(obj.Reset, obj) end
            end
            win:SetCornerRadius(12)
            win:SetTextScale(100)
            redzlib:SetSliderStyle("Vidro")
            redzlib:SetTabAnimation("Zoom")
            if win.SetBorderLight then win:SetBorderLight("Correndo") end
            if bg then bg.Image = original.Bg; bg.ScaleType = original.BgScale end
            if rightImg then rightImg.Image = original.Char; if leftImg then leftImg.Image = original.Char end end
            if lift then lift.BackgroundColor3 = original.Lift end
        end})
    end

    local OriginalMakeWindow = redzlib.MakeWindow
    function redzlib:MakeWindow(Configs)
        Configs = Configs or {}
        if Configs.Christmas == false then Settings.Christmas = false end
        local win = OriginalMakeWindow(self, Configs)
        local ok, err = pcall(Plus.SetupWindow, win, Configs)
        if not ok then warn("[Lyra Plus] SetupWindow: " .. tostring(err)) end
        return win
    end

    -- ============================== ATALHOS ==============================
    Plus.ToggleKey = nil
    function redzlib:SetToggleKey(key) Plus.ToggleKey = Plus.ResolveKey(key) return Plus.ToggleKey end
    function redzlib:GetToggleKey() return Plus.ToggleKey end
    function redzlib:Toggle(state)
        for _, win in ipairs(Plus.Windows) do
            local main = win._Internal.MainFrame
            if main.Parent then
                win:Minimize(state)
            end
        end
        HideTip()
        ClosePopup()
    end
    function redzlib:IsOpen()
        for _, win in ipairs(Plus.Windows) do
            if win._Internal.MainFrame.Parent and win._Internal.MainFrame.Visible then return true end
        end
        return false
    end
    Global:Add(UserInputService.InputBegan:Connect(function(input, processed)
        if UserInputService:GetFocusedTextBox() then return end
        if Plus.ToggleKey and not processed and Plus.MatchKey(Plus.ToggleKey, input) then
            redzlib:Toggle()
            return
        end
        local ctrl = UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) or UserInputService:IsKeyDown(Enum.KeyCode.RightControl)
        if not ctrl or not redzlib:IsOpen() then return end
        if input.KeyCode == Enum.KeyCode.F then
            local win = Plus.LastWindow
            if win and win._Internal.MainFrame.Visible then Plus.OpenSearch(win) end
        elseif input.KeyCode == Enum.KeyCode.Z then
            if not redzlib:Undo() then Toast(T("NothingToUndo"), "Info") end
        elseif input.KeyCode == Enum.KeyCode.Y then
            redzlib:Redo()
        end
    end))

    -- ============================== PROMPT ==============================
    -- local escolha = redzlib:Prompt({Title = "Teleportar?", Text = "...", Buttons = {"Sim", "Não"}, Timeout = 10})
    function redzlib:Prompt(cfg)
        cfg = cfg or {}
        local win = cfg.Window or Plus.LastWindow
        if not win then return nil end
        local thread = coroutine.running()
        local done = false
        local function finish(value)
            if done then return end
            done = true
            task.spawn(thread, value)
        end
        local options = {}
        for i, b in ipairs(cfg.Buttons or cfg.Options or {"OK"}) do
            local label = type(b) == "table" and (b[1] or b.Name) or tostring(b)
            options[i] = {label, function() finish(label) end}
        end
        local dialog = win:Dialog({Title = cfg.Title or "Lyra", Text = cfg.Text or cfg.Description or "", Options = options})
        if not dialog then return nil end
        if tonumber(cfg.Timeout) then
            task.delay(tonumber(cfg.Timeout), function()
                if not done then pcall(function() dialog:Close() end); finish(nil) end
            end)
        end
        return coroutine.yield()
    end

    -- ============================== WATERMARK / HUD ==============================
    -- local wm = redzlib:CreateWatermark({Title = "Meu Hub", FPS = true, Ping = true, Time = true})
    function redzlib:CreateWatermark(cfg)
        cfg = cfg or {}
        local title = cfg.Title or cfg[1] or "Lyra"
        local showFPS, showPing, showTime = cfg.FPS ~= false, cfg.Ping ~= false, cfg.Time ~= false
        local J = redzlib:NewJanitor()
        local root = Create("TextButton", ScreenGui, {
            Name = "LyraWatermark", Position = cfg.Position or UDim2.fromOffset(14, 14), Size = UDim2.fromOffset(0, 26), AutomaticSize = "X",
            BackgroundColor3 = Theme["Color Hub 2"], BackgroundTransparency = 0.08, Text = "", AutoButtonColor = false, ZIndex = 900
        }, {
            Create("UIPadding", {PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 12)}),
            Create("UIListLayout", {FillDirection = "Horizontal", VerticalAlignment = "Center", Padding = UDim.new(0, 8), SortOrder = "LayoutOrder"})
        })
        J:Add(root)
        Make("Corner", root, UDim.new(0, 8))
        Make("Stroke", root)
        local dot = InsertTheme(Create("Frame", root, {Size = UDim2.fromOffset(6, 6), BackgroundColor3 = Theme["Color Theme"], LayoutOrder = 1, ZIndex = 901}), "Theme")
        Make("Corner", dot, UDim.new(1, 0))
        local label = Create("TextLabel", root, {
            Size = UDim2.new(0, 0, 1, 0), AutomaticSize = "X", BackgroundTransparency = 1, Text = title, TextColor3 = Theme["Color Text"],
            Font = Enum.Font.GothamBold, TextSize = 10, RichText = true, LayoutOrder = 2, ZIndex = 901
        })
        MakeDrag(root)
        local frames, fps = 0, 0
        J:Add(RunService.RenderStepped:Connect(function() frames += 1 end))
        local function ping()
            local ok, v = pcall(function() return Player:GetNetworkPing() * 1000 end)
            if ok and v and v > 0 then return math.floor(v + 0.5) end
            ok, v = pcall(function() return StatsService.Network.ServerStatsItem["Data Ping"]:GetValue() end)
            return ok and math.floor(tonumber(v) or 0) or 0
        end
        local function render()
            local sep = string.format(" <font color=\"%s\">|</font> ", ToHex(Theme["Color Theme"]))
            local parts = {"<b>" .. tostring(title) .. "</b>"}
            if showFPS then table.insert(parts, fps .. " fps") end
            if showPing then table.insert(parts, ping() .. " ms") end
            if showTime then table.insert(parts, os.date("%H:%M:%S")) end
            if cfg.Extra then
                local ok, extra = pcall(cfg.Extra)
                if ok and extra then table.insert(parts, tostring(extra)) end
            end
            label.Text = table.concat(parts, sep)
            dot.BackgroundColor3 = Theme["Color Theme"]
        end
        local alive = true
        J:Add(function() alive = false end)
        task.spawn(function()
            while alive and root.Parent do
                task.wait(1)
                fps, frames = frames, 0
                render()
            end
        end)
        render()
        Global:Add(J)
        local o = {}
        function o:SetTitle(t) title = tostring(t); render() end
        function o:Visible(v) Funcs:ToggleVisible(root, v) end
        function o:SetPosition(p) root.Position = p end
        function o:Destroy() J:Cleanup() end
        o.Frame = root
        return o
    end

    -- ============================== LISTA DE KEYBINDS ==============================
    -- local kl = redzlib:CreateKeybindList({ShowAll = false})
    function redzlib:CreateKeybindList(cfg)
        cfg = cfg or {}
        local J = redzlib:NewJanitor()
        local states = setmetatable({}, {__mode = "k"})
        local root = Create("TextButton", ScreenGui, {
            Name = "LyraKeybindList", Position = cfg.Position or UDim2.new(0, 14, 0.4, 0), Size = UDim2.fromOffset(180, 0),
            AutomaticSize = "Y", BackgroundColor3 = Theme["Color Hub 2"], BackgroundTransparency = 0.08, Text = "", AutoButtonColor = false, ZIndex = 900
        }, {
            Create("UIPadding", {PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 8), PaddingTop = UDim.new(0, 6), PaddingBottom = UDim.new(0, 8)}),
            Create("UIListLayout", {Padding = UDim.new(0, 3), SortOrder = "LayoutOrder"})
        })
        J:Add(root)
        Make("Corner", root, UDim.new(0, 8))
        Make("Stroke", root)
        local header = Create("Frame", root, {Size = UDim2.new(1, 0, 0, 20), BackgroundTransparency = 1, LayoutOrder = 0, ZIndex = 901})
        Create("ImageLabel", header, {
            Size = UDim2.fromOffset(13, 13), Position = UDim2.new(0, 0, 0.5, 0), AnchorPoint = Vector2.new(0, 0.5), BackgroundTransparency = 1,
            Image = redzlib.Icons.menu, ImageColor3 = Theme["Color Theme"], ZIndex = 902
        })
        local headerLabel = Create("TextLabel", header, {
            Size = UDim2.new(1, -20, 1, 0), Position = UDim2.fromOffset(19, 0), BackgroundTransparency = 1, Text = cfg.Title or T("Keybinds"),
            TextColor3 = Theme["Color Text"], Font = Enum.Font.GothamBold, TextSize = 10, TextXAlignment = "Left", ZIndex = 902
        })
        local line = Create("Frame", root, {Size = UDim2.new(1, 0, 0, 1), BackgroundColor3 = Theme["Color Theme"], BackgroundTransparency = 0.4, BorderSizePixel = 0, LayoutOrder = 1, ZIndex = 901})
        MakeDrag(root)
        local rows = {}
        local queued = false
        local function render()
            if queued then return end
            queued = true
            task.defer(function()
                queued = false
                for _, r in ipairs(rows) do r:Destroy() end
                table.clear(rows)
                local list = {}
                for bind in pairs(Plus.Binds) do
                    local active = states[bind]
                    if active == nil and type(bind.GetState) == "function" then
                        local ok, s = pcall(bind.GetState, bind)
                        active = ok and s or false
                    end
                    if cfg.ShowAll or active then table.insert(list, {bind = bind, active = active}) end
                end
                table.sort(list, function(a, b) return tostring(a.bind.Name) < tostring(b.bind.Name) end)
                for i, item in ipairs(list) do
                    local keyName = "?"
                    pcall(function() keyName = item.bind:GetKeyName() end)
                    local row = Create("Frame", root, {Size = UDim2.new(1, 0, 0, 16), BackgroundTransparency = 1, LayoutOrder = i + 1, ZIndex = 901})
                    Create("TextLabel", row, {
                        Size = UDim2.new(1, -60, 1, 0), BackgroundTransparency = 1, Text = tostring(item.bind.Name or "?"),
                        TextColor3 = item.active and Theme["Color Text"] or Theme["Color Dark Text"], Font = Enum.Font.Gotham, TextSize = 9,
                        TextXAlignment = "Left", TextTruncate = "AtEnd", ZIndex = 902
                    })
                    Create("TextLabel", row, {
                        Size = UDim2.new(0, 58, 1, 0), Position = UDim2.new(1, 0, 0, 0), AnchorPoint = Vector2.new(1, 0), BackgroundTransparency = 1,
                        Text = "[" .. keyName .. "]", TextColor3 = item.active and Theme["Color Theme"] or Theme["Color Dark Text"],
                        Font = Enum.Font.GothamBold, TextSize = 8, TextXAlignment = "Right", ZIndex = 902
                    })
                    table.insert(rows, row)
                end
                line.Visible = #list > 0
            end)
        end
        J:Add(Connection.KeybindStateChanged:Connect(function(bind, state)
            states[bind] = state and true or false
            render()
        end))
        J:Add(Connection.OptionAdded:Connect(render))
        render()
        Global:Add(J)
        local o = {}
        function o:Visible(v) Funcs:ToggleVisible(root, v) end
        function o:SetShowAll(v) cfg.ShowAll = v and true or false; render() end
        function o:SetTitle(t) headerLabel.Text = tostring(t) end
        function o:Refresh() render() end
        function o:Destroy() J:Cleanup() end
        o.Frame = root
        return o
    end

    -- ============================== EXTRAS ==============================
    function redzlib:SetActionNotices(enabled) Settings.ActionNotices = enabled ~= false end
    function redzlib:SetAnimations(enabled) Settings.WindowAnimations = enabled ~= false end
    function redzlib:SetRipple(enabled) Settings.Ripple = enabled ~= false end
    function redzlib:SetToggleBars(enabled) Settings.ToggleBars = enabled ~= false end
    -- if redzlib:Confirm("Resetar?", "Tem certeza?") then ... end
    function redzlib:Confirm(title, text)
        return self:Prompt({Title = title or "Lyra", Text = text or "", Buttons = {T("Yes"), T("No")}}) == T("Yes")
    end

    function redzlib:Destroy()
        HideTip()
        ClosePopup()
        for _, win in ipairs(Plus.Windows) do pcall(function() win._Plus.Janitor:Cleanup() end) end
        for i = #Registry, 1, -1 do pcall(Plus.Unregister, Registry[i]) end
        Global:Cleanup()
        table.clear(Plus.Windows)
        if ScreenGui then ScreenGui:Destroy() end
    end
    Global:Add(ScreenGui.Destroying:Connect(function()
        for i = #Registry, 1, -1 do pcall(function() Registry[i].Janitor:Cleanup() end) end
        task.defer(function() Global:Cleanup() end)
    end))
    return true
end)()

return redzlib
