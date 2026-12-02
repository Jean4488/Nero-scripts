-- Nero V2.2.1 Executor | Executar no cliente Roblox. Recursos locais; sem bypass.
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Input = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local Collection = game:GetService("CollectionService")

local player = Players.LocalPlayer
local studio = RunService:IsStudio()
-- Executor edition: client-side inspection UI. No anticheat bypass.
-- Roblox server authority may reject or reset local movement changes.

local playerGui = player:WaitForChild("PlayerGui")
if playerGui:FindFirstChild("NeroV221Executor") then
    return
end

local function create(class, parent, properties)
    local instance = Instance.new(class)
    for key, value in pairs(properties) do
        instance[key] = value
    end
    instance.Parent = parent
    return instance
end

local red = Color3.fromRGB(164, 39, 58)
local light = Color3.fromRGB(244, 238, 240)
local muted = Color3.fromRGB(191, 175, 183)
local surface = Color3.fromRGB(37, 33, 39)
local background = Color3.fromRGB(22, 19, 24)
local accent = Color3.fromRGB(255, 134, 149)

local connections = {}
local function connect(signal, callback)
    local connection = signal:Connect(callback)
    table.insert(connections, connection)
end

local function round(instance, radius)
    create("UICorner", instance, { CornerRadius = UDim.new(0, radius) })
end

local function label(parent, caption, position, size, color)
    return create("TextLabel", parent, {
        Position = position, Size = size, BackgroundTransparency = 1,
        Text = caption, TextColor3 = color or light, TextSize = 15,
        Font = Enum.Font.GothamMedium, TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
    })
end

local function button(parent, caption, position, size)
    local instance = create("TextButton", parent, {
        Position = position, Size = size, BackgroundColor3 = surface,
        Text = caption, TextColor3 = light, TextSize = 14, Font = Enum.Font.GothamBold,
        TextTruncate = Enum.TextTruncate.AtEnd,
    })
    round(instance, 9)
    return instance
end

local gui = create("ScreenGui", playerGui, {
    Name = "NeroV221Executor", ResetOnSpawn = false, ScreenInsets = Enum.ScreenInsets.CoreUISafeInsets,
})
local bounds = create("Frame", gui, {
    Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1,
})
local panel = create("CanvasGroup", bounds, {
    BackgroundColor3 = background, BorderSizePixel = 0,
})
round(panel, 15)
create("UIStroke", panel, { Color = red, Transparency = 0.25 })
local header = label(panel, "NERO / 2.1", UDim2.fromOffset(14, 4), UDim2.new(1, -146, 0, 48), accent)
header.Active = true
local fpsLabel = label(panel, "", UDim2.new(1, -130, 0, 4), UDim2.fromOffset(66, 48), muted)
fpsLabel.TextXAlignment = Enum.TextXAlignment.Right
local collapse = button(panel, "−", UDim2.new(1, -56, 0, 4), UDim2.fromOffset(48, 48))
collapse.Name = "Minimizar"
local restore = button(bounds, "Abrir Nero", UDim2.fromOffset(12, 12), UDim2.fromOffset(108, 48))
restore.Visible = false
restore.BackgroundColor3 = red

local tabNames = { "Início", "Visualização", "Câmera", "Movimentação", "Diagnóstico", "Configurações" }
local tabStrip = create("ScrollingFrame", panel, {
    Position = UDim2.fromOffset(8, 56), Size = UDim2.new(1, -16, 0, 52),
    BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 4,
    ScrollBarImageColor3 = accent, AutomaticCanvasSize = Enum.AutomaticSize.X,
    CanvasSize = UDim2.new(), ScrollingDirection = Enum.ScrollingDirection.X,
})
create("UIListLayout", tabStrip, {
    FillDirection = Enum.FillDirection.Horizontal, SortOrder = Enum.SortOrder.LayoutOrder,
    Padding = UDim.new(0, 6),
})
local tabs = {}
for index, caption in ipairs(tabNames) do
    local control = button(tabStrip, caption, UDim2.new(), UDim2.fromOffset(116, 46))
    control.LayoutOrder = index
    tabs[caption] = control
end

local search = create("TextBox", panel, {
    Position = UDim2.fromOffset(8, 112), Size = UDim2.new(1, -16, 0, 46),
    BackgroundColor3 = surface, PlaceholderText = "Pesquisar configurações",
    PlaceholderColor3 = muted, Text = "", ClearTextOnFocus = false,
    TextColor3 = light, Font = Enum.Font.GothamMedium, TextSize = 15,
    TextXAlignment = Enum.TextXAlignment.Left,
})
round(search, 9)
create("UIPadding", search, { PaddingLeft = UDim.new(0, 12) })

local list = create("ScrollingFrame", panel, {
    Position = UDim2.fromOffset(8, 166), Size = UDim2.new(1, -16, 1, -210),
    BackgroundTransparency = 1, BorderSizePixel = 0, ScrollBarThickness = 4,
    ScrollBarImageColor3 = accent, AutomaticCanvasSize = Enum.AutomaticSize.Y,
    CanvasSize = UDim2.new(), ScrollingDirection = Enum.ScrollingDirection.Y,
})
create("UIListLayout", list, { Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder })
local footer = label(panel, "", UDim2.new(0, 12, 1, -40), UDim2.new(1, -24, 0, 34), muted)

local defaults = {
    mining = false, rigs = false, outline = true, skeleton = false, tracers = false,
    iron = true, sulfur = true, stone = true,
    fps = true, economy = Input.TouchEnabled, range = 250,
    speedTest = false, jumpTest = false, speed = 16, jump = 50,
}
local config = table.clone(defaults)
local profiles = {}
local rows = {}
local tab = "Início"
local errors = {}
local noticeUntil = 0
local layoutPosition
local panelTween
local closed = false
local gesture

local function notify(message)
    footer.Text = message
    noticeUntil = os.clock() + 3
end

local function guard(context, callback)
    local ok, message = pcall(callback)
    if ok then
        return
    end
    local entry = context .. " / " .. tostring(message):sub(1, 260)
    if errors[1] == entry then
        return
    end
    table.insert(errors, 1, entry)
    if #errors > 8 then
        table.remove(errors)
    end
    warn("[Nero] " .. entry)
    notify("Falha registrada em Diagnóstico")
end

local function resize()
    local area = bounds.AbsoluteSize
    local width, height = math.min(520, math.max(0, area.X - 16)), math.min(540, math.max(0, area.Y - 16))
    panel.Size = UDim2.fromOffset(width, height)
    local position = layoutPosition or Vector2.new((area.X - width) / 2, (area.Y - height) / 2)
    panel.Position = UDim2.fromOffset(
        math.clamp(position.X, 0, math.max(0, area.X - width)),
        math.clamp(position.Y, 0, math.max(0, area.Y - height))
    )
    list.Size = UDim2.new(1, -16, 0, math.max(0, height - 210))
end

local function setOpen(open)
    if panelTween then
        panelTween:Cancel()
        panelTween:Destroy()
        panelTween = nil
    end
    gesture = nil
    list.ScrollingEnabled = true
    panel.Visible = open
    restore.Visible = not open
    if open and not config.economy then
        panel.GroupTransparency = 0.32
        panelTween = TweenService:Create(panel, TweenInfo.new(0.18), { GroupTransparency = 0 })
        panelTween:Play()
    else
        panel.GroupTransparency = 0
    end
end

local function refresh()
    local query = string.lower(search.Text:match("^%s*(.-)%s*$"))
    local count = 0
    for _, row in ipairs(rows) do
        local visible = (query == "" and row.tab == tab)
            or (query ~= "" and string.find(string.lower(row.caption), query, 1, true) ~= nil)
        row.frame.Visible = visible
        if visible then
            count += 1
        end
        if row.update then
            row.update()
        end
    end
    for name, instance in pairs(tabs) do
        instance.BackgroundColor3 = name == tab and red or surface
    end
    if count == 0 then
        footer.Text = "Nenhuma configuração encontrada"
        noticeUntil = 0
    elseif os.clock() >= noticeUntil then
        footer.Text = ""
    end
end

local function selectTab(name)
    tab = name
    search.Text = ""
    list.CanvasPosition = Vector2.zero
    refresh()
end

local function row(caption, height)
    local frame = create("Frame", list, {
        Size = UDim2.new(1, -7, 0, height), BackgroundColor3 = surface,
        BorderSizePixel = 0, LayoutOrder = #rows + 1,
    })
    round(frame, 10)
    local record = { frame = frame, tab = tab, caption = caption }
    table.insert(rows, record)
    return record
end

local function action(caption, callback)
    local record = row(caption, 48)
    local control = button(record.frame, caption, UDim2.new(), UDim2.fromScale(1, 1))
    connect(control.Activated, function()
        guard(caption, callback)
    end)
end

local function toggle(caption, key)
    local record = row(caption, 52)
    label(record.frame, caption, UDim2.fromOffset(10, 0), UDim2.new(1, -105, 1, 0))
    local control = button(record.frame, "", UDim2.new(1, -91, 0, 3), UDim2.fromOffset(86, 46))
    record.update = function()
        control.Text = config[key] and "Ativo" or "Inativo"
        control.BackgroundColor3 = config[key] and red or background
        fpsLabel.Visible = config.fps
    end
    connect(control.Activated, function()
        config[key] = not config[key]
        refresh()
    end)
end

local function pointer(input)
    local kind = input.UserInputType
    return kind == Enum.UserInputType.Touch or kind == Enum.UserInputType.MouseButton1
end

local function beginGesture(input, apply, lockScroll)
    if not pointer(input) or gesture then
        return
    end
    gesture = { input = input, apply = apply }
    list.ScrollingEnabled = not lockScroll
    apply(input.Position)
end

local function numberSlider(caption, key, minimum, maximum, step, unit)
    local record = row(caption, 88)
    local value = label(record.frame, "", UDim2.fromOffset(10, 4), UDim2.new(1, -20, 0, 28))
    local track = create("Frame", record.frame, {
        Position = UDim2.fromOffset(12, 34), Size = UDim2.new(1, -24, 0, 48),
        BackgroundTransparency = 1, Active = true,
    })
    local rail = create("Frame", track, {
        Position = UDim2.fromScale(0, 0.4), Size = UDim2.new(1, 0, 0, 8), BackgroundColor3 = background,
    })
    round(rail, 4)
    local fill = create("Frame", rail, { BackgroundColor3 = accent })
    round(fill, 4)
    record.update = function()
        value.Text = string.format("%s · %d %s", caption, config[key], unit)
        fill.Size = UDim2.fromScale((config[key] - minimum) / (maximum - minimum), 1)
    end
    connect(track.InputBegan, function(input)
        beginGesture(input, function(position)
            local ratio = math.clamp((position.X - track.AbsolutePosition.X) / math.max(1, track.AbsoluteSize.X), 0, 1)
            config[key] = minimum + math.round(ratio * (maximum - minimum) / step) * step
            record.update()
        end, true)
    end)
end

for _, name in ipairs(tabNames) do
    if name ~= "Início" then
        action("Abrir " .. name, function()
            selectTab(name)
        end)
    end
end

tab = "Visualização"
toggle("Marcadores de minérios", "mining")
toggle("Marcadores de rigs", "rigs")
toggle("Contorno de objetos", "outline")
toggle("Skeleton R6", "skeleton")
toggle("Tracers de cena", "tracers")
toggle("Minério de ferro", "iron")
toggle("Minério de enxofre", "sulfur")
toggle("Minério de pedra", "stone")
numberSlider("Alcance", "range", 50, 500, 10, "studs")

tab = "Movimentação"
if true then
    toggle("Testar velocidade", "speedTest")
    numberSlider("Velocidade", "speed", 8, 40, 1, "studs/s")
    toggle("Testar salto", "jumpTest")
    numberSlider("Força de salto", "jump", 25, 100, 5, "")
else
    local notice = row("Movimentação no Studio", 64)
    local caption = label(notice.frame, "Teste de movimento disponível no Studio", UDim2.fromOffset(10, 0), UDim2.new(1, -20, 1, 0))
    caption.TextWrapped = true
end

tab = "Configurações"
for _, name in ipairs({ "A", "B", "C" }) do
    action("Salvar perfil " .. name, function()
        profiles[name] = table.clone(config)
        notify("Perfil " .. name .. " salvo nesta sessão")
    end)
    action("Carregar perfil " .. name, function()
        if profiles[name] then
            config = table.clone(profiles[name])
            refresh()
            notify("Perfil " .. name .. " carregado")
        else
            notify("Perfil " .. name .. " está vazio")
        end
    end)
end
action("Restaurar padrões", function()
    config = table.clone(defaults)
    refresh()
    notify("Padrões restaurados")
end)

tab = "Diagnóstico"
toggle("Contador de FPS", "fps")
toggle("Modo econômico", "economy")
local status = row("Ambiente e resolução", 92)
local statusLabel = label(status.frame, "", UDim2.fromOffset(10, 0), UDim2.new(1, -20, 1, 0))
statusLabel.TextWrapped = true
local errorRow = row("Registro de erros", 180)
local errorLabel = label(errorRow.frame, "Sem erros registrados", UDim2.fromOffset(10, 8), UDim2.new(1, -20, 1, -16))
errorLabel.TextWrapped = true
errorLabel.TextYAlignment = Enum.TextYAlignment.Top
local unloadButton = button(row("UNLOAD", 48).frame, "UNLOAD", UDim2.new(), UDim2.fromScale(1, 1))
unloadButton.BackgroundColor3 = red

-- Somente objetos marcados no projeto. A renderização 3D respeita oclusão.
local oreTag, rigTag = "NeroMinerio", "NeroRigTeste"
local originTag = "NeroOrigemTracer"
local minerals = { ferro = "iron", enxofre = "sulfur", pedra = "stone" }
local mineralNames = { iron = "Ferro", sulfur = "Enxofre", stone = "Pedra" }
local mineralColors = {
    iron = Color3.fromRGB(191, 204, 224),
    sulfur = Color3.fromRGB(255, 222, 111),
    stone = Color3.fromRGB(219, 202, 195),
}
local jointsR6 = { "Head", "Left Arm", "Right Arm", "Left Leg", "Right Leg" }

local function clearLine(line)
    line.beam:Destroy()
    line.start:Destroy()
    line.finish:Destroy()
end
local function syncLine(line, startPart, endPart, color)
    if line and (line.start.Parent ~= startPart or line.finish.Parent ~= endPart) then
        clearLine(line)
        line = nil
    end
    if line or not startPart or not endPart or startPart == endPart then
        return line
    end
    local start = create("Attachment", startPart, {})
    local finish = create("Attachment", endPart, {})
    local beam = create("Beam", startPart, {
        Attachment0 = start, Attachment1 = finish, FaceCamera = true,
        Color = ColorSequence.new(color), Width0 = 0.04, Width1 = 0.04,
    })
    return { beam = beam, start = start, finish = finish }
end
local candidates = {}
local markers = {}
local markerCount = 0

local function removeMarker(object)
    local marker = markers[object]
    if marker then
        if marker.tracer then
            clearLine(marker.tracer)
        end
        for _, line in pairs(marker.bones) do
            clearLine(line)
        end
        marker.bill:Destroy()
        marker.outline:Destroy()
        markers[object] = nil
        markerCount -= 1
    end
end

local function isPlayerObject(object)
    local ancestor = object
    while ancestor and ancestor ~= workspace do
        if ancestor:IsA("Model") and Players:GetPlayerFromCharacter(ancestor) then
            return true
        end
        ancestor = ancestor.Parent
    end
    return false
end

local function scenePart(object)
    if not object:IsDescendantOf(workspace) or isPlayerObject(object) then
        return nil
    end
    if object:IsA("BasePart") then
        return object
    end
    if object:IsA("Model") then
        return object.PrimaryPart
    end
    return nil
end

local function bodyPart(model, name)
    local part = model:FindFirstChild(name)
    return part and part:IsA("BasePart") and part or nil
end

local function updateLines(marker, object, part, rig, origin)
    marker.tracer = syncLine(marker.tracer, origin ~= part and origin or nil, part, accent)
    local humanoid = rig and config.skeleton and object:IsA("Model") and object:FindFirstChildOfClass("Humanoid")
    local torso = humanoid and humanoid.RigType == Enum.HumanoidRigType.R6 and bodyPart(object, "Torso") or nil
    for _, name in ipairs(jointsR6) do
        local endpoint = torso and bodyPart(object, name)
        marker.bones[name] = syncLine(marker.bones[name], torso, endpoint, light)
    end
end

local function track(tag)
    local function update(object)
        if object:IsDescendantOf(game) and (Collection:HasTag(object, oreTag) or Collection:HasTag(object, rigTag)) then
            candidates[object] = true
        else
            candidates[object] = nil
            removeMarker(object)
        end
    end
    connect(Collection:GetInstanceAddedSignal(tag), update)
    connect(Collection:GetInstanceRemovedSignal(tag), update)
    for _, object in ipairs(Collection:GetTagged(tag)) do
        update(object)
    end
end
track(oreTag)
track(rigTag)

local function updateScene()
    if not config.mining and not config.rigs then
        for object in pairs(markers) do
            removeMarker(object)
        end
        return
    end
    local cap = config.economy and 12 or 24
    local camera = workspace.CurrentCamera
    local cameraPosition = camera and camera.CFrame.Position
    local origin
    if config.tracers then
        local origins = Collection:GetTagged(originTag)
        if #origins == 1 then
            origin = scenePart(origins[1])
        end
    end
    for object in pairs(candidates) do
        local ore = config.mining and Collection:HasTag(object, oreTag)
        local rig = config.rigs and Collection:HasTag(object, rigTag)
        local mineral = ore and minerals[object:GetAttribute("TipoMinerio")]
        if mineral and not config[mineral] then
            ore = false
        end
        local part = cameraPosition and (ore or rig) and scenePart(object) or nil
        local distance = part and (part.Position - cameraPosition).Magnitude
        local onScreen = false
        if distance and distance <= config.range then
            local projected, visible = camera:WorldToViewportPoint(part.Position)
            onScreen = visible and projected.Z > 0
        end
        if not onScreen then
            removeMarker(object)
            continue
        end
        local marker = markers[object]
        if markerCount > cap then
            removeMarker(object)
            continue
        end
        if not marker and markerCount < cap then
            local bill = create("BillboardGui", gui, {
                Adornee = part, AlwaysOnTop = false, Size = UDim2.fromOffset(144, 27),
                StudsOffsetWorldSpace = Vector3.new(0, 2.5, 0),
            })
            local nameLabel = label(bill, "", UDim2.new(), UDim2.fromScale(1, 1), light)
            nameLabel.TextXAlignment = Enum.TextXAlignment.Center
            nameLabel.TextStrokeTransparency = 0.3
            local outline = create("Highlight", gui, {
                Adornee = object, DepthMode = Enum.HighlightDepthMode.Occluded,
                FillColor = red, OutlineColor = accent, FillTransparency = 0.84,
            })
            marker = { bill = bill, label = nameLabel, outline = outline, bones = {} }
            markers[object] = marker
            markerCount += 1
        end
        if marker then
            marker.bill.Adornee = part
            marker.bill.MaxDistance = config.range
            marker.outline.Enabled = config.outline
            local color = ore and mineralColors[mineral] or accent
            marker.outline.FillColor = color
            marker.outline.OutlineColor = color
            marker.label.TextColor3 = ore and mineralColors[mineral] or light
            local caption = ore and (mineralNames[mineral] or "Minério") or object.Name
            local humanoid = rig and object:IsA("Model") and object:FindFirstChildOfClass("Humanoid")
            if humanoid then
                caption = string.format("%s · %d HP", caption, math.floor(humanoid.Health))
            end
            marker.label.Text = string.format("%s · %d studs", caption, math.floor(distance))
            updateLines(marker, object, part, rig, origin)
        end
    end
end

-- Câmera de inspeção. O controlador padrão do Roblox mantém o controle do enquadramento.
local cameraSession
local inspected
local cameraStatus

local function stopInspection()
    local session = cameraSession
    cameraSession = nil
    inspected = nil
    if session and session.camera.CameraSubject == session.part then
        local character = player.Character
        local fallback = character and character:FindFirstChildOfClass("Humanoid")
        local previous = session.previous
        local subject = previous and previous:IsDescendantOf(workspace) and previous or fallback
        if subject then
            session.camera.CameraSubject = subject
        end
    end
    cameraStatus.Text = "Câmera do jogador"
end

local function nextInspection()
    local camera = workspace.CurrentCamera
    if not camera or camera.CameraType ~= Enum.CameraType.Custom then
        notify("A inspeção requer câmera padrão")
        return
    end
    local options = {}
    for object in pairs(candidates) do
        if scenePart(object) then
            table.insert(options, object)
        end
    end
    table.sort(options, function(a, b)
        return a:GetFullName() < b:GetFullName()
    end)
    if #options == 0 then
        notify("Adicione objetos marcados à cena")
        return
    end
    local index = table.find(options, inspected) or 0
    local object = options[index % #options + 1]
    local part = scenePart(object)
    stopInspection()
    cameraSession = { camera = camera, previous = camera.CameraSubject, part = part }
    inspected = object
    camera.CameraSubject = part
    cameraStatus.Text = "Inspecionando " .. object.Name
end

tab = "Câmera"
local cameraRow = row("Estado da câmera", 58)
cameraStatus = label(cameraRow.frame, "Câmera do jogador", UDim2.fromOffset(10, 0), UDim2.new(1, -20, 1, 0))
action("Inspecionar próximo objeto", nextInspection)
action("Voltar à câmera do jogador", stopInspection)

-- Salva cada propriedade somente ao iniciar o teste. Escritas externas têm prioridade na restauração.
local testHumanoid
local overrides = {}

local function restoreProperty(property)
    local saved = overrides[property]
    if saved then
        overrides[property] = nil
        if testHumanoid[property] == saved.applied then
            testHumanoid[property] = saved.original
        end
    end
end

local function restoreMovement()
    for property in pairs(overrides) do
        restoreProperty(property)
    end
    testHumanoid = nil
end

local function applyProperty(property, desired)
    local current = testHumanoid[property]
    local saved = overrides[property]
    if not saved then
        saved = { original = current }
        overrides[property] = saved
    elseif current ~= saved.applied then
        saved.original = current
    end
    saved.applied = desired
    if current ~= desired then
        testHumanoid[property] = desired
    end
end

local function updateMovement()
    if not (config.speedTest or config.jumpTest) then
        restoreMovement()
        return
    end
    local character = player.Character
    local humanoid = character and character:FindFirstChildOfClass("Humanoid")
    if humanoid ~= testHumanoid then
        restoreMovement()
        testHumanoid = humanoid
    end
    if not testHumanoid then
        return
    end
    if config.speedTest then
        applyProperty("WalkSpeed", config.speed)
    else
        restoreProperty("WalkSpeed")
    end
    if config.jumpTest then
        applyProperty("UseJumpPower", true)
        applyProperty("JumpPower", config.jump)
    else
        restoreProperty("JumpPower")
        restoreProperty("UseJumpPower")
    end
end

connect(player.CharacterRemoving, function()
    guard("Restaurar movimentação", restoreMovement)
    guard("Restaurar câmera", stopInspection)
end)
connect(workspace:GetPropertyChangedSignal("CurrentCamera"), function()
    guard("Restaurar câmera", stopInspection)
end)

local function unload(destroyGui)
    if closed then
        return
    end
    closed = true
    for _, connection in ipairs(connections) do
        connection:Disconnect()
    end
    table.clear(connections)
    if panelTween then
        panelTween:Cancel()
        panelTween:Destroy()
        panelTween = nil
    end
    guard("Restaurar câmera", stopInspection)
    guard("Restaurar movimentação", restoreMovement)
    for object in pairs(markers) do
        guard("Remover marcador", function()
            removeMarker(object)
        end)
    end
    table.clear(markers)
    table.clear(candidates)
    if destroyGui then
        gui:Destroy()
    end
end
connect(unloadButton.Activated, function()
    unload(true)
end)
connect(gui.Destroying, function()
    unload(false)
end)
-- Executor environments may not expose a valid LocalScript instance.
if typeof(script) == "Instance" then
    connect(script.Destroying, function()
        unload(true)
    end)
end

for name, control in pairs(tabs) do
    connect(control.Activated, function()
        selectTab(name)
    end)
end
connect(search:GetPropertyChangedSignal("Text"), function()
    list.CanvasPosition = Vector2.zero
    refresh()
end)
connect(collapse.Activated, function()
    setOpen(false)
end)
connect(restore.Activated, function()
    setOpen(true)
end)
connect(header.InputBegan, function(input)
    local start = input.Position
    local initial = Vector2.new(panel.Position.X.Offset, panel.Position.Y.Offset)
    beginGesture(input, function(position)
        local delta = position - start
        layoutPosition = initial + Vector2.new(delta.X, delta.Y)
        resize()
        layoutPosition = Vector2.new(panel.Position.X.Offset, panel.Position.Y.Offset)
    end, false)
end)
connect(Input.InputChanged, function(input)
    if gesture and (input == gesture.input or
        (gesture.input.UserInputType == Enum.UserInputType.MouseButton1
            and input.UserInputType == Enum.UserInputType.MouseMovement)) then
        gesture.apply(input.Position)
    end
end)
connect(Input.InputEnded, function(input)
    if gesture and input == gesture.input then
        gesture = nil
        list.ScrollingEnabled = true
    end
end)
connect(Input.WindowFocusReleased, function()
    gesture = nil
    list.ScrollingEnabled = true
end)
connect(Input.InputBegan, function(input, handled)
    if not handled and not Input:GetFocusedTextBox() and input.KeyCode == Enum.KeyCode.RightShift then
        setOpen(not panel.Visible)
    end
end)
connect(bounds:GetPropertyChangedSignal("AbsoluteSize"), resize)

local sceneTime, fpsTime, frames = 0, 0, 0
connect(RunService.PreRender, function(dt)
    fpsTime += dt
    frames += 1
    sceneTime += dt
    if sceneTime >= (config.economy and 0.35 or 0.15) then
        sceneTime = 0
        guard("Marcadores", updateScene)
        guard("Movimentação", updateMovement)
        if cameraSession and (not candidates[inspected] or scenePart(inspected) ~= cameraSession.part
            or cameraSession.camera.CameraType ~= Enum.CameraType.Custom
            or cameraSession.camera.CameraSubject ~= cameraSession.part) then
            guard("Restaurar câmera", stopInspection)
        end
    end
    if fpsTime >= 1 then
        fpsLabel.Text = string.format("%d FPS", math.round(frames / fpsTime))
        fpsTime, frames = 0, 0
        statusLabel.Text = string.format("%s · %s\n%d × %d px · %d marcadores\nShift direito alterna o painel",
            studio and "Studio" or "Cliente / executor",
            Input.TouchEnabled and "Toque disponível" or "Sem toque",
            bounds.AbsoluteSize.X, bounds.AbsoluteSize.Y, markerCount)
        errorLabel.Text = #errors > 0 and table.concat(errors, "\n\n", 1, math.min(3, #errors))
            or "Sem erros registrados"
        if noticeUntil > 0 and os.clock() >= noticeUntil then
            footer.Text = ""
            noticeUntil = 0
        end
    end
end)

tab = "Início"
resize()
refresh()
setOpen(true)
