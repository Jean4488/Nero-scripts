-- NERO PANEL V3.2 | Restauracao completa da lista de opcoes V2.1
-- Interface experimental; destinada a teste de UI. Funcionalidades de jogo nao implementadas.
-- Funcoes de combate e de jogos terceiros sao PROTOTIPOS DE INTERFACE,
-- nao cheats implementados. Nao contorna validacoes de servidores.
local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local player = Players.LocalPlayer
local core = game:GetService("CoreGui")
local pg = player:FindFirstChildOfClass("PlayerGui")
local okCore=pcall(function() local p=Instance.new("ScreenGui");p.Parent=core;p:Destroy() end)
local destination=okCore and core or (pg or player:WaitForChild("PlayerGui",10))
if not destination then warn("[NERO V3.2] Nenhum destino GUI");return end
for _,parent in ipairs({core,pg}) do
 if parent then for _,name in ipairs({"NeroPanelV21","NeroPanelV31","NeroPanelV32"}) do
  local old=parent:FindFirstChild(name);if old then old:Destroy()end
 end end
end

local gui = Instance.new("ScreenGui")
gui.Name = "NeroPanelV32"
gui.DisplayOrder = 9999
gui.ResetOnSpawn = false
gui.IgnoreGuiInset = true
gui.Parent = destination

local function make(class, parent, props)
    local obj = Instance.new(class)
    for k,v in pairs(props or {}) do obj[k] = v end
    obj.Parent = parent
    return obj
end
local C = {
    bg=Color3.fromRGB(13,16,24),
    panel=Color3.fromRGB(23,28,39),
    tile=Color3.fromRGB(32,38,52),
    accent=Color3.fromRGB(50,218,199),
    text=Color3.fromRGB(240,245,250),
    muted=Color3.fromRGB(163,174,192)
}
local state, widgets = {}, {}
local settings = {titleSize=16, descSize=11, descriptions=true, quickBar=false, hudEdit=false, hudScale=100, hudOpacity=90, activation="Segurar", theme="Neon", mode="Equilibrado"}
local tabs = {
    ["Início"]={
        {"Sobre a V3.2","Painel restaurado com todas as categorias. Itens TESTE ainda não são recursos funcionais.","info"},
        {"Editor de HUD","Ajusta tamanho e posição das sobreposições.","setting"},
        {"Quick Bar","Atalho visual opcional na tela.","setting"},
        {"Modo de testes","Sinaliza funções ainda não implementadas.","info"}
    },
    ["Legitbot"]={
        {"Aim Assist","Assistência de mira configurável.","experimental"},
        {"FOV","Limita a região de seleção de alvos.","experimental"},
        {"Suavização","Ajusta a transição da mira.","experimental"},
        {"Target Lock","Mantém o alvo selecionado.","experimental"},
        {"Troca Inteligente","Troca de alvo sob condições definidas.","experimental"},
        {"Multipoint Aim","Seleciona pontos diferentes do alvo.","experimental"},
        {"Adaptive Aim","Adapta assistência à distância e velocidade.","experimental"},
        {"Threat Priority","Prioriza ameaças mais próximas ou perigosas.","experimental"},
        {"Prediction","Prevê movimento do alvo.","experimental"},
        {"Modo de Ativação","Segurar, Alternar ou Sempre ativo.","info"},
        {"Hit Chance","Define a frequência da assistência.","experimental"}
    },
    ["Ragebot"]={
        {"Silent Aim","Mira assistida sem movimento visível.","experimental"},
        {"FOV do Ragebot","Região válida de seleção de alvo.","experimental"},
        {"Target Lock Fixo","Mantém o alvo selecionado.","experimental"},
        {"Target Lock Inteligente","Troca alvo sob condições definidas.","experimental"},
        {"Prediction","Prevê movimento de alvos.","experimental"},
        {"Triggerbot","Disparo condicionado a um alvo válido.","experimental"},
        {"No-Recoil","Compensação de recuo por arma.","experimental"},
        {"Hitbox Expander","Avalia área de acerto.","experimental"},
        {"Magic Bullet","Depende de regras do servidor.","experimental"},
        {"Bullet Tracking","Acompanha alvos em movimento.","experimental"},
        {"Backtrack","Avalia posições anteriores.","experimental"},
        {"Auto Wall","Verifica superfícies penetráveis.","experimental"},
        {"Wallbang Assist","Identifica linhas de tiro possíveis.","experimental"},
        {"Anti-Aim","Orientação alternativa do personagem.","experimental"},
        {"Auto Dodge","Resposta automática a ameaças.","experimental"}
    },
    ["ESP"]={
        {"ESP de Jogadores","Marca jogadores no mapa.","experimental"},
        {"Caixas","Desenha contornos de personagens.","experimental"},
        {"Nomes","Mostra nomes dos jogadores.","experimental"},
        {"Distância","Mostra distância dos alvos.","experimental"},
        {"Visibility Check","Diferencia alvos visíveis.","experimental"},
        {"Chams","Realça modelos selecionados.","experimental"},
        {"Skeleton","Mostra estrutura visual do personagem.","experimental"},
        {"Tracer","Traça linha até o jogador.","experimental"},
        {"LOOKING AT YOU","Estima direção do olhar do alvo.","experimental"},
        {"ESP Sync","Diagnóstico do alinhamento do Box.","experimental"},
        {"Alerta de Proximidade","Notifica alvos próximos.","experimental"},
        {"Radar","Mostra marcadores em minimapa.","experimental"}
    },
    ["Jogador"]={
        {"Auto Sprint","Corre automaticamente.","experimental"},
        {"Bunny Hop","Executa saltos consecutivos.","experimental"},
        {"Auto Crouch","Agachamento automatizado.","experimental"},
        {"Quick Weapon Switch","Alterna armas rapidamente.","experimental"},
        {"Aim Stabilizer","Suaviza movimento da câmera.","experimental"},
        {"Sensibilidade Sniper","Sensibilidade separada para sniper.","experimental"},
        {"Limitador de Rajada","Limita tiros por rajada.","experimental"},
        {"Contador de Munição","Exibe munição disponível.","experimental"},
        {"NoClip","Movimentação sem colisão, se permitida.","experimental"}
    },
    ["Guerra de Blocos"]={
        {"Sniper Zeroing","Calibra queda do projétil.","experimental"},
        {"Velocidade do Projétil","Ajusta previsão por arma.","experimental"},
        {"Recuo por Arma","Perfis individuais de recuo.","experimental"},
        {"Shot Timing Assist","Avalia momento do disparo.","experimental"},
        {"Penetration Scanner","Analisa materiais penetráveis.","experimental"},
        {"Visibilidade no Helicóptero","Considera portas e janelas expostas.","experimental"},
        {"No-Recoil","Compensação específica por arma.","experimental"},
        {"Sniper Prediction","Estima a queda de projéteis.","experimental"}
    },
    ["DEGRADE"]={
        {"ESP de Jogadores","Destaca jogadores e distância.","experimental"},
        {"Visualizar Minérios","Exibe depósitos selecionados.","experimental"},
        {"Ferro","Destaca depósitos de ferro.","experimental"},
        {"Enxofre","Destaca depósitos de enxofre.","experimental"},
        {"Pedra","Destaca depósitos de pedra.","experimental"},
        {"Scanner de Bases","Identifica portas e possíveis entradas.","experimental"},
        {"Atravessar Portas","Pesquisa experimental de colisões.","experimental"},
        {"Move Fly","Movimentação experimental não verificada.","experimental"}
    },
    ["Configurações"]={
        {"Descrições visíveis","Mostra textos explicativos.","setting"},
        {"Quick Bar","Mostra atalhos rápidos na tela.","setting"},
        {"Editor de HUD","Permite mover o radar e os avisos.","setting"},
        {"Smart Performance","Otimização opcional de elementos visuais.","experimental"},
        {"Diagnóstico","Exibe métricas e falhas da interface.","info"},
        {"Compatibilidade","Mostra recursos experimentais por jogo.","info"},
        {"Recuperação de Erros","Isola falhas na interface.","info"}
    }
}
local frame=make("Frame",gui,{Size=UDim2.fromOffset(610,425),Position=UDim2.new(.5,-305,.5,-212),BackgroundColor3=C.bg,BorderSizePixel=0})
make("UICorner",frame,{CornerRadius=UDim.new(0,12)})
local header=make("Frame",frame,{Size=UDim2.new(1,0,0,46),BackgroundColor3=C.panel,BorderSizePixel=0})
make("UICorner",header,{CornerRadius=UDim.new(0,12)})
make("TextLabel",header,{Size=UDim2.new(1,-90,1,0),Position=UDim2.fromOffset(15,0),BackgroundTransparency=1,Text="NERO PANEL  V3.2  •  BRASIL",TextColor3=C.accent,Font=Enum.Font.GothamBold,TextSize=17,TextXAlignment=Enum.TextXAlignment.Left})
local close=make("TextButton",header,{Size=UDim2.fromOffset(35,30),Position=UDim2.new(1,-42,0,8),BackgroundColor3=C.tile,Text="×",TextColor3=C.text,TextSize=23,Font=Enum.Font.GothamBold})
make("UICorner",close,{CornerRadius=UDim.new(0,7)})
local sidebar=make("ScrollingFrame",frame,{Size=UDim2.fromOffset(160,369),Position=UDim2.fromOffset(8,50),BackgroundTransparency=1,ScrollBarThickness=3,AutomaticCanvasSize=Enum.AutomaticSize.Y,CanvasSize=UDim2.fromOffset(0,0)})
make("UIListLayout",sidebar,{Padding=UDim.new(0,5),SortOrder=Enum.SortOrder.LayoutOrder})
local content=make("ScrollingFrame",frame,{Size=UDim2.new(1,-181,1,-61),Position=UDim2.fromOffset(174,52),BackgroundTransparency=1,ScrollBarThickness=4,AutomaticCanvasSize=Enum.AutomaticSize.Y,CanvasSize=UDim2.fromOffset(0,0)})
local list=make("UIListLayout",content,{Padding=UDim.new(0,7),SortOrder=Enum.SortOrder.LayoutOrder})
local current="Início"
local function clear()
    for _,c in ipairs(content:GetChildren()) do
        if c:IsA("GuiObject") then c:Destroy() end
    end
end
local function textLabel(parent,value,size,color,pos,dimensions)
    return make("TextLabel",parent,{Position=pos,Size=dimensions,BackgroundTransparency=1,Text=value,TextSize=size,TextColor3=color,Font=Enum.Font.Gotham,TextXAlignment=Enum.TextXAlignment.Left,TextWrapped=true})
end
local render
local function slider(title, key, minimum, maximum)
    local wrap=make("Frame",content,{Size=UDim2.new(1,-7,0,65),BackgroundColor3=C.tile,BorderSizePixel=0})
    make("UICorner",wrap,{CornerRadius=UDim.new(0,8)})
    local label=textLabel(wrap,title..": "..settings[key],14,C.text,UDim2.fromOffset(12,6),UDim2.new(1,-20,0,23))
    local minus=make("TextButton",wrap,{Size=UDim2.fromOffset(38,27),Position=UDim2.fromOffset(12,32),Text="−",TextSize=20,TextColor3=C.text,BackgroundColor3=C.panel})
    local plus=make("TextButton",wrap,{Size=UDim2.fromOffset(38,27),Position=UDim2.new(1,-50,0,32),Text="+",TextSize=20,TextColor3=C.text,BackgroundColor3=C.panel})
    minus.MouseButton1Click:Connect(function() settings[key]=math.max(minimum,settings[key]-1);render() end)
    plus.MouseButton1Click:Connect(function() settings[key]=math.min(maximum,settings[key]+1);render() end)
end
render=function()
    clear()
    textLabel(content,current,20,C.accent,UDim2.fromOffset(4,0),UDim2.new(1,-8,0,32)).LayoutOrder=0
    local pad=make("Frame",content,{Size=UDim2.new(1,0,0,5),BackgroundTransparency=1,LayoutOrder=1})
    if current=="Configurações" then
        slider("Tamanho dos nomes", "titleSize",12,24)
        slider("Tamanho das descrições","descSize",10,20)
        slider("Escala do HUD (%)","hudScale",60,150)
        slider("Opacidade do HUD (%)","hudOpacity",40,100)
    end
    for i,entry in ipairs(tabs[current]) do
        local name,desc,kind=entry[1],entry[2],entry[3]
        local h=settings.descriptions and math.max(64,settings.titleSize+settings.descSize+29) or 45
        local tile=make("Frame",content,{Size=UDim2.new(1,-7,0,h),BackgroundColor3=C.tile,BorderSizePixel=0,LayoutOrder=i+2})
        make("UICorner",tile,{CornerRadius=UDim.new(0,8)})
        textLabel(tile,name,settings.titleSize,C.text,UDim2.fromOffset(11,5),UDim2.new(1,-105,0,settings.titleSize+7))
        if settings.descriptions then
            textLabel(tile,desc,settings.descSize,C.muted,UDim2.fromOffset(11,settings.titleSize+13),UDim2.new(1,-20,0,h-settings.titleSize-17))
        end
        local risky = { ["Silent Aim"]=true,["NoClip"]=true,["Hitbox Expander"]=true,["Magic Bullet"]=true,["Bullet Tracking"]=true,["Backtrack"]=true,["Auto Wall"]=true,["Anti-Aim"]=true,["Atravessar Portas"]=true,["Move Fly"]=true,["Visualizar Minérios"]=true,["ESP de Jogadores"]=true,["No-Recoil"]=true,["Aim Assist"]=true,["Triggerbot"]=true }
        if risky[name] then
            textLabel(tile,"RISK",10,Color3.fromRGB(255,95,105),UDim2.new(1,-127,0,31),UDim2.fromOffset(43,17))
        end
        if kind=="experimental" or kind=="setting" then
            local key=current.."/"..name
            local value=(kind=="setting" and (name=="Descrições visíveis" and settings.descriptions or name=="Quick Bar" and settings.quickBar or name=="Editor de HUD" and settings.hudEdit)) or (state[key] or false)
            local btn=make("TextButton",tile,{Size=UDim2.fromOffset(72,29),Position=UDim2.new(1,-81,0,8),BackgroundColor3=value and C.accent or C.panel,Text=kind=="experimental" and (value and "PLANEJ." or "TESTE") or (value and "LIGADO" or "DESL."),TextColor3=value and C.bg or C.text,TextSize=11,Font=Enum.Font.GothamBold})
            make("UICorner",btn,{CornerRadius=UDim.new(0,6)})
            btn.MouseButton1Click:Connect(function()
                if kind=="setting" then
                    if name=="Descrições visíveis" then settings.descriptions=not settings.descriptions
                    elseif name=="Quick Bar" then settings.quickBar=not settings.quickBar
                    elseif name=="Editor de HUD" then settings.hudEdit=not settings.hudEdit end
                else state[key]=not (state[key] or false) end
                render()
            end)
        end
    end
    if current~="Configurações" then
        local note=make("TextLabel",content,{Size=UDim2.new(1,-7,0,54),BackgroundTransparency=1,Text="TRANSPARÊNCIA: TESTE/PLANEJ. não executa a função. Apenas configurações do painel são operacionais. RISK sinaliza risco de punição.",TextColor3=C.muted,TextWrapped=true,TextSize=12,Font=Enum.Font.Gotham,LayoutOrder=1000})
    end
end
for i,name in ipairs({"Início","Legitbot","Ragebot","ESP","Jogador","Guerra de Blocos","DEGRADE","Configurações"}) do
    local b=make("TextButton",sidebar,{Size=UDim2.new(1,-8,0,38),BackgroundColor3=C.panel,Text=name,TextColor3=C.text,Font=Enum.Font.Gotham,TextSize=13,LayoutOrder=i})
    make("UICorner",b,{CornerRadius=UDim.new(0,7)})
    b.MouseButton1Click:Connect(function() current=name;render() end)
end
local reopen=make("TextButton",gui,{Size=UDim2.fromOffset(55,42),Position=UDim2.fromOffset(8,100),Text="NERO",TextColor3=C.bg,BackgroundColor3=C.accent,TextSize=12,Font=Enum.Font.GothamBold,Visible=false})
make("UICorner",reopen,{CornerRadius=UDim.new(0,8)})
close.MouseButton1Click:Connect(function() gui.Enabled=true;frame.Visible=false;reopen.Visible=true end)
reopen.MouseButton1Click:Connect(function() frame.Visible=true;reopen.Visible=false end)
UIS.InputBegan:Connect(function(input,processed)
 if not processed and input.KeyCode==Enum.KeyCode.RightShift then
  frame.Visible=not frame.Visible
  reopen.Visible=not frame.Visible
 end
end)
local dragging,dragStart,startPos=false,nil,nil
header.InputBegan:Connect(function(input)
    if input.UserInputType==Enum.UserInputType.MouseButton1 or input.UserInputType==Enum.UserInputType.Touch then
        dragging=true;dragStart=input.Position;startPos=frame.Position
    end
end)
header.InputEnded:Connect(function(input)
    if input.UserInputType==Enum.UserInputType.MouseButton1 or input.UserInputType==Enum.UserInputType.Touch then dragging=false end
end)
UIS.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType==Enum.UserInputType.MouseMovement or input.UserInputType==Enum.UserInputType.Touch) then
        local delta=input.Position-dragStart
        frame.Position=UDim2.new(startPos.X.Scale,startPos.X.Offset+delta.X,startPos.Y.Scale,startPos.Y.Offset+delta.Y)
    end
end)
-- Adaptar painel a telas menores
local camera=workspace.CurrentCamera
local function fit()
    camera=workspace.CurrentCamera
    if not camera then return end
    local v=camera.ViewportSize
    local scale=math.min(1,(v.X-18)/610,(v.Y-18)/425)
    local s=frame:FindFirstChildOfClass("UIScale") or Instance.new("UIScale",frame)
    s.Scale=math.max(.5,scale)
end
fit()
if camera then camera:GetPropertyChangedSignal("ViewportSize"):Connect(fit) end
render()

-- Painel de opções de protótipo (não modifica sistemas de tiro).
-- Perfis em memória nesta versão; sem sincronização na nuvem.
local profiles = {}
local function cloneTable(t)
    local n={}
    for k,v in pairs(t) do n[k]=type(v)=="table" and cloneTable(v) or v end
    return n
end
local function addOptionButton(parent,label,callback)
    local b=make("TextButton",parent,{Size=UDim2.new(1,-7,0,34),BackgroundColor3=C.panel,Text=label,TextColor3=C.text,TextSize=12,Font=Enum.Font.Gotham})
    make("UICorner",b,{CornerRadius=UDim.new(0,7)})
    b.MouseButton1Click:Connect(callback)
    return b
end
local baseRender=render
render=function()
    baseRender()
    if current=="Configurações" then
        local label=textLabel(content,"Modo do botão direito: "..settings.activation,12,C.muted,UDim2.fromOffset(0,0),UDim2.new(1,-7,0,28))
        addOptionButton(content,"Alternar modo de ativação",function()
            local opts={"Segurar","Alternar","Sempre ativo"}
            local idx=table.find(opts,settings.activation) or 1
            settings.activation=opts[idx%#opts+1]
            render()
        end)
        local input=make("TextBox",content,{Size=UDim2.new(1,-7,0,34),BackgroundColor3=C.tile,Text="",PlaceholderText="Nome do perfil local",TextColor3=C.text,PlaceholderColor3=C.muted,Font=Enum.Font.Gotham,TextSize=13,ClearTextOnFocus=false})
        make("UICorner",input,{CornerRadius=UDim.new(0,7)})
        addOptionButton(content,"Salvar perfil (sessão)",function()
            if input.Text~="" then profiles[input.Text]={state=cloneTable(state),settings=cloneTable(settings)} end
        end)
        for name,_ in pairs(profiles) do
            addOptionButton(content,"Carregar: "..name,function()
                local p=profiles[name]
                state=cloneTable(p.state)
                settings=cloneTable(p.settings)
                render()
            end)
        end
        textLabel(content,"Os perfis desta edição ficam apenas na sessão. Salvar em arquivo depende do ambiente e ainda não foi implementado.",11,C.muted,UDim2.fromOffset(0,0),UDim2.new(1,-7,0,48))
    end
end
render()