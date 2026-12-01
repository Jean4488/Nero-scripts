-- NERO PANEL V3 MOBILE | Adaptacao experimental para executores Android
-- Uso experimental em Arceus X; nenhuma compatibilidade garantida.
-- Sem bypass de anticheat, alteracao de remotes, tiros ou colisao do servidor.
-- NPCs de teste: modelos com Humanoid e atributo NeroTestTarget=true.
local Players=game:GetService('Players')
local UIS=game:GetService('UserInputService')
local RS=game:GetService('RunService')
local LP=Players.LocalPlayer
local CoreGui=game:GetService('CoreGui')
local PG=LP:FindFirstChildOfClass('PlayerGui')
local okCore=pcall(function()local p=Instance.new('ScreenGui');p.Parent=CoreGui;p:Destroy()end)
local guiParent=okCore and CoreGui or (PG or LP:WaitForChild('PlayerGui',10))
if not guiParent then warn('[NERO V3.3] GUI indisponivel');return end
local Camera=workspace.CurrentCamera
for _,parent in ipairs({CoreGui,PG}) do
 if parent then for _,name in ipairs({'NeroPanelV3','NeroPanelV31','NeroPanelV32','NeroPanelV33'}) do
  local old=parent:FindFirstChild(name);if old then old:Destroy() end
 end end
end
local function new(class,parent,props)
 local o=Instance.new(class)
 for k,v in pairs(props or {}) do o[k]=v end
 o.Parent=parent;return o
end
local colors={bg=Color3.fromRGB(12,17,26),tile=Color3.fromRGB(29,37,51),ink=Color3.fromRGB(232,244,250),muted=Color3.fromRGB(154,176,191),aqua=Color3.fromRGB(40,214,196),red=Color3.fromRGB(255,91,105)}
local cfg={esp=false,boxes=false,names=false,distance=false,chams=false,tracer=false,radar=false,aim=false,fov=true,fovRadius=150,range=600,walk=16,jump=50,fullbright=false,quickbar=false,desc=true,titleSize=14,descSize=11,activation='Segurar',aimSmooth=.18,teamCheck=true,wallCheck=true}
local profiles={}
local function copy(t) local n={} for k,v in pairs(t) do n[k]=v end return n end
local gui=new('ScreenGui',guiParent,{Name='NeroPanelV31',ResetOnSpawn=false,IgnoreGuiInset=true,DisplayOrder=9999})
local notice=new('TextLabel',gui,{Size=UDim2.fromOffset(220,32),Position=UDim2.fromOffset(12,12),BackgroundColor3=colors.tile,TextColor3=colors.ink,Text='NERO V3.1 CARREGANDO',TextSize=12,ZIndex=30})
local panel=new('Frame',gui,{Size=UDim2.fromOffset(630,420),Position=UDim2.new(.5,-315,.5,-210),BackgroundColor3=colors.bg,BorderSizePixel=0})
new('UICorner',panel,{CornerRadius=UDim.new(0,12)})
local scale=new('UIScale',panel,{Scale=1})
local head=new('Frame',panel,{Size=UDim2.new(1,0,0,43),BackgroundColor3=colors.tile,BorderSizePixel=0})
new('UICorner',head,{CornerRadius=UDim.new(0,12)})
new('TextLabel',head,{Size=UDim2.new(1,-80,1,0),Position=UDim2.fromOffset(13,0),BackgroundTransparency=1,Text='NERO PANEL V3.3  |  MOBILE TEST',TextXAlignment=Enum.TextXAlignment.Left,TextColor3=colors.aqua,TextSize=16,Font=Enum.Font.GothamBold})
local close=new('TextButton',head,{Size=UDim2.fromOffset(36,29),Position=UDim2.new(1,-42,0,7),Text='X',TextColor3=colors.ink,BackgroundColor3=colors.bg,Font=Enum.Font.GothamBold,TextSize=15})
new('UICorner',close,{CornerRadius=UDim.new(0,6)})
local reopen=new('TextButton',gui,{Size=UDim2.fromOffset(63,39),Position=UDim2.fromOffset(10,90),Visible=false,Text='NERO',TextColor3=colors.bg,BackgroundColor3=colors.aqua,Font=Enum.Font.GothamBold,TextSize=12})
new('UICorner',reopen,{CornerRadius=UDim.new(0,7)})
local function setOpen(v)panel.Visible=v;reopen.Visible=not v end
close.MouseButton1Click:Connect(function()setOpen(false)end)
reopen.MouseButton1Click:Connect(function()setOpen(true)end)
UIS.InputBegan:Connect(function(input,processed)
 if not processed and input.KeyCode==Enum.KeyCode.RightShift then setOpen(not panel.Visible) end
end)
local side=new('ScrollingFrame',panel,{Size=UDim2.fromOffset(157,368),Position=UDim2.fromOffset(8,47),BackgroundTransparency=1,ScrollBarThickness=3,AutomaticCanvasSize=Enum.AutomaticSize.Y,CanvasSize=UDim2.new()})
new('UIListLayout',side,{Padding=UDim.new(0,5)})
local body=new('ScrollingFrame',panel,{Size=UDim2.new(1,-178,1,-54),Position=UDim2.fromOffset(170,48),BackgroundTransparency=1,ScrollBarThickness=4,AutomaticCanvasSize=Enum.AutomaticSize.Y,CanvasSize=UDim2.new()})
new('UIListLayout',body,{Padding=UDim.new(0,6),SortOrder=Enum.SortOrder.LayoutOrder})
local tabs={'Início','Visual','Mira de teste','Jogador','Guerra de Blocos','DEGRADE','Catálogo completo','Configurações'}
local catalog={
    ["Início"]={
        {"Sobre a V2.1","Interface futurista em português brasileiro.","info"},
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
local current=tabs[1]
local status='Pronto. Recursos reais limitados ao ambiente de teste.'
local function label(parent,text,size,color,height)
 return new('TextLabel',parent,{Size=UDim2.new(1,-10,0,height or 25),BackgroundTransparency=1,Text=text,TextWrapped=true,TextColor3=color or colors.ink,Font=Enum.Font.Gotham,TextSize=size or 13,TextXAlignment=Enum.TextXAlignment.Left})
end
local function clear()
 for _,c in ipairs(body:GetChildren()) do if c:IsA('GuiObject') then c:Destroy() end end
end
local draw
local function line(name,description,key,risk)
 local h=cfg.desc and 63 or 43
 local row=new('Frame',body,{Size=UDim2.new(1,-7,0,h),BackgroundColor3=colors.tile,BorderSizePixel=0})
 new('UICorner',row,{CornerRadius=UDim.new(0,7)})
 new('TextLabel',row,{Size=UDim2.new(1,-110,0,23),Position=UDim2.fromOffset(10,3),BackgroundTransparency=1,Text=name,TextXAlignment=Enum.TextXAlignment.Left,TextColor3=colors.ink,Font=Enum.Font.GothamBold,TextSize=cfg.titleSize})
 if cfg.desc then new('TextLabel',row,{Size=UDim2.new(1,-16,0,28),Position=UDim2.fromOffset(10,27),BackgroundTransparency=1,Text=description,TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Left,TextColor3=colors.muted,Font=Enum.Font.Gotham,TextSize=cfg.descSize}) end
 if risk then new('TextLabel',row,{Size=UDim2.fromOffset(40,16),Position=UDim2.new(1,-120,0,27),BackgroundTransparency=1,Text='RISK',TextColor3=colors.red,TextSize=10,Font=Enum.Font.GothamBold}) end
 local b=new('TextButton',row,{Size=UDim2.fromOffset(70,28),Position=UDim2.new(1,-78,0,7),BackgroundColor3=cfg[key] and colors.aqua or colors.bg,Text=cfg[key] and 'ON' or 'OFF',TextColor3=cfg[key] and colors.bg or colors.ink,TextSize=12,Font=Enum.Font.GothamBold})
 new('UICorner',b,{CornerRadius=UDim.new(0,6)})
 b.MouseButton1Click:Connect(function() cfg[key]=not cfg[key];draw() end)
end
local function action(title,fn)
 local b=new('TextButton',body,{Size=UDim2.new(1,-7,0,36),Text=title,TextColor3=colors.ink,BackgroundColor3=colors.tile,Font=Enum.Font.Gotham,TextSize=13})
 new('UICorner',b,{CornerRadius=UDim.new(0,6)})
 b.MouseButton1Click:Connect(function()fn();draw()end)
end
local function number(title,key,lo,hi,step)
 label(body,title..': '..tostring(cfg[key]),13,colors.ink,23)
 local row=new('Frame',body,{Size=UDim2.new(1,-7,0,34),BackgroundTransparency=1})
 for _,x in ipairs({{'−',-step,0},{'+',step,1}}) do
  local b=new('TextButton',row,{Size=UDim2.new(.49,0,1,0),Position=UDim2.new(x[3]*.51,0,0,0),Text=x[1],TextColor3=colors.ink,BackgroundColor3=colors.tile,Font=Enum.Font.GothamBold,TextSize=18})
  new('UICorner',b,{CornerRadius=UDim.new(0,6)})
  b.MouseButton1Click:Connect(function()cfg[key]=math.clamp(cfg[key]+x[2],lo,hi);draw()end)
 end
end
local function applyMovement()
 local char=LP.Character;local hum=char and char:FindFirstChildOfClass('Humanoid')
 if hum then hum.WalkSpeed=cfg.walk;hum.UseJumpPower=true;hum.JumpPower=cfg.jump end
end
local originalLight={Brightness=game.Lighting.Brightness,ClockTime=game.Lighting.ClockTime,GlobalShadows=game.Lighting.GlobalShadows}
local function light()
 local l=game.Lighting
 if cfg.fullbright then l.Brightness=3;l.ClockTime=12;l.GlobalShadows=false
 else l.Brightness=originalLight.Brightness;l.ClockTime=originalLight.ClockTime;l.GlobalShadows=originalLight.GlobalShadows end
end
local quick=new('Frame',gui,{Size=UDim2.fromOffset(170,44),Position=UDim2.new(1,-185,1,-58),BackgroundColor3=colors.bg,Visible=false})
new('UICorner',quick,{CornerRadius=UDim.new(0,8)})
local qbtn=new('TextButton',quick,{Size=UDim2.new(1,-8,1,-8),Position=UDim2.fromOffset(4,4),BackgroundColor3=colors.tile,Text='ESP: OFF',TextColor3=colors.ink,TextSize=13,Font=Enum.Font.GothamBold})
qbtn.MouseButton1Click:Connect(function()cfg.esp=not cfg.esp;draw()end)
local visualFolder=new('Folder',gui,{Name='Visuals'})
local overlays={}
local function removeOverlay(model)
 local a=overlays[model];if not a then return end
 for _,o in pairs(a) do if typeof(o)=='Instance' then o:Destroy() end end
 overlays[model]=nil
end
local function candidates()
 local t={}
 for _,p in ipairs(Players:GetPlayers()) do
  if p~=LP and p.Character and p.Character:FindFirstChildOfClass('Humanoid') then
   if not cfg.teamCheck or not (p.Team~=nil and p.Team==LP.Team) then table.insert(t,p.Character) end
  end
 end
 for _,m in ipairs(workspace:GetDescendants()) do
  if m:IsA('Model') and m:GetAttribute('NeroTestTarget')==true and m:FindFirstChildOfClass('Humanoid') and not Players:GetPlayerFromCharacter(m) then table.insert(t,m) end
 end
 return t
end
local function root(model) return model:FindFirstChild('HumanoidRootPart') or model.PrimaryPart end
local function visible(model,part)
 if not cfg.wallCheck then return true end
 local rp=RaycastParams.new();rp.FilterType=Enum.RaycastFilterType.Exclude;rp.FilterDescendantsInstances={LP.Character,Camera}
 local origin=Camera.CFrame.Position;local hit=workspace:Raycast(origin,part.Position-origin,rp)
 return not hit or hit.Instance:IsDescendantOf(model)
end
local function ensureOverlay(m)
 if overlays[m] then return overlays[m] end
 local a={}
 a.hl=new('Highlight',visualFolder,{Adornee=m,FillColor=colors.aqua,OutlineColor=colors.ink,FillTransparency=.68,DepthMode=Enum.HighlightDepthMode.Occluded})
 a.box=new('SelectionBox',visualFolder,{Adornee=m,Color3=colors.aqua,LineThickness=.04,SurfaceTransparency=1})
 local part=root(m)
 if part then
  a.tag=new('BillboardGui',visualFolder,{Adornee=part,Size=UDim2.fromOffset(180,35),StudsOffset=Vector3.new(0,3.5,0),AlwaysOnTop=false})
  a.text=new('TextLabel',a.tag,{Size=UDim2.fromScale(1,1),BackgroundTransparency=1,TextColor3=colors.ink,TextStrokeTransparency=.45,Font=Enum.Font.GothamBold,TextSize=12})
 end
 overlays[m]=a;return a
end
local function updateVisuals()
 local seen={}
 if cfg.esp then
  for _,m in ipairs(candidates()) do
   local h=m:FindFirstChildOfClass('Humanoid');local r=root(m)
   if h and h.Health>0 and r and (r.Position-Camera.CFrame.Position).Magnitude<=cfg.range then
    seen[m]=true;local a=ensureOverlay(m)
    a.hl.Enabled=cfg.chams;a.box.Visible=cfg.boxes
    if a.tag then
     a.tag.Enabled=cfg.names or cfg.distance
     local p=Players:GetPlayerFromCharacter(m)
     local dist=math.floor((r.Position-Camera.CFrame.Position).Magnitude)
     a.text.Text=(cfg.names and (p and p.DisplayName or m.Name) or '')..(cfg.distance and ('  '..dist..' studs') or '')
    end
   end
  end
 end
 for m in pairs(overlays) do if not seen[m] then removeOverlay(m) end end
end
local circle=new('Frame',gui,{Size=UDim2.fromOffset(300,300),BackgroundTransparency=1,Visible=false})
new('UICorner',circle,{CornerRadius=UDim.new(1,0)})
local stroke=new('UIStroke',circle,{Color=colors.aqua,Thickness=1.4,Transparency=.2})
local aiming=false;local toggled=false
-- Botao de ativacao para telas touch: o toque alterna o estado da mira.
local touchAim=new('TextButton',gui,{
 Size=UDim2.fromOffset(74,46),Position=UDim2.new(1,-90,1,-100),
 BackgroundColor3=colors.tile,Text='MIRA OFF',TextColor3=colors.ink,
 Font=Enum.Font.GothamBold,TextSize=12,Visible=UIS.TouchEnabled
})
new('UICorner',touchAim,{CornerRadius=UDim.new(0,10)})
local touchEnabled=false
touchAim.MouseButton1Click:Connect(function()
 touchEnabled=not touchEnabled
 touchAim.Text=touchEnabled and 'MIRA ON' or 'MIRA OFF'
 touchAim.BackgroundColor3=touchEnabled and colors.aqua or colors.tile
 touchAim.TextColor3=touchEnabled and colors.bg or colors.ink
end)
UIS.InputBegan:Connect(function(input,gp)
 if gp then return end
 if input.UserInputType==Enum.UserInputType.MouseButton2 then
  if cfg.activation=='Alternar' then toggled=not toggled else aiming=true end
 end
end)
UIS.InputEnded:Connect(function(input)
 if input.UserInputType==Enum.UserInputType.MouseButton2 then aiming=false end
end)
local radar=new('Frame',gui,{Size=UDim2.fromOffset(125,125),Position=UDim2.new(1,-140,0,65),BackgroundColor3=colors.bg,BackgroundTransparency=.18,Visible=false})
new('UICorner',radar,{CornerRadius=UDim.new(1,0)})
new('UIStroke',radar,{Color=colors.aqua,Thickness=1})
local dots={}
local function updateRadar()
 radar.Visible=cfg.radar and cfg.esp
 for _,d in ipairs(dots) do d:Destroy() end;table.clear(dots)
 if not radar.Visible then return end
 local own=root(LP.Character or Instance.new('Model'))
 if not own then return end
 for _,m in ipairs(candidates()) do
  local r=root(m)
  if r then
   local relative=own.CFrame:VectorToObjectSpace(r.Position-own.Position)
   local x=math.clamp(relative.X/200,-1,1)*52;local y=math.clamp(relative.Z/200,-1,1)*52
   local dot=new('Frame',radar,{Size=UDim2.fromOffset(5,5),Position=UDim2.new(.5,x-2,.5,y-2),BackgroundColor3=colors.red,BorderSizePixel=0})
   new('UICorner',dot,{CornerRadius=UDim.new(1,0)});table.insert(dots,dot)
  end
 end
end
local renderAccum=0
RS.RenderStepped:Connect(function(dt)
 Camera=workspace.CurrentCamera
 if not Camera then return end
 local vp=Camera.ViewportSize
 local center=Vector2.new(vp.X/2,vp.Y/2)
 circle.Visible=cfg.aim and cfg.fov
 circle.Size=UDim2.fromOffset(cfg.fovRadius*2,cfg.fovRadius*2)
 circle.Position=UDim2.fromOffset(center.X-cfg.fovRadius,center.Y-cfg.fovRadius)
 if cfg.aim and (cfg.activation=='Sempre ativo' or cfg.activation=='Segurar' and aiming or cfg.activation=='Alternar' and toggled or UIS.TouchEnabled and touchEnabled) then
  local best,score=nil,cfg.fov and cfg.fovRadius or math.huge
  for _,m in ipairs(candidates()) do
   local h=m:FindFirstChildOfClass('Humanoid');local r=m:FindFirstChild('Head') or root(m)
   if h and h.Health>0 and r and (r.Position-Camera.CFrame.Position).Magnitude<=cfg.range and visible(m,r) then
    local screen,on=Camera:WorldToViewportPoint(r.Position)
    if on and screen.Z>0 then
     local d=(Vector2.new(screen.X,screen.Y)-center).Magnitude
     if d<score then best=r;score=d end
    end
   end
  end
  if best then
   local desired=CFrame.lookAt(Camera.CFrame.Position,best.Position)
   Camera.CFrame=Camera.CFrame:Lerp(desired,math.clamp(cfg.aimSmooth*dt*60,0,1))
  end
 end
 renderAccum=renderAccum+dt
 if renderAccum>.12 then renderAccum=0;local ok,err=pcall(function()updateVisuals();updateRadar()end);if not ok then warn('[NERO V3.1][visual] '..tostring(err)) end end
end)
local function fit()
 local cam=workspace.CurrentCamera;if not cam then return end
 local v=cam.ViewportSize
 scale.Scale=math.clamp(math.min((v.X-16)/630,(v.Y-16)/420,1),.45,1)
end
fit()
if workspace.CurrentCamera then workspace.CurrentCamera:GetPropertyChangedSignal('ViewportSize'):Connect(fit) end
local dragging=false;local dragStart,startPos
head.InputBegan:Connect(function(input)
 if input.UserInputType==Enum.UserInputType.MouseButton1 or input.UserInputType==Enum.UserInputType.Touch then dragging=true;dragStart=input.Position;startPos=panel.Position end
end)
UIS.InputEnded:Connect(function(input)
 if input.UserInputType==Enum.UserInputType.MouseButton1 or input.UserInputType==Enum.UserInputType.Touch then dragging=false end
end)
UIS.InputChanged:Connect(function(input)
 if dragging and (input.UserInputType==Enum.UserInputType.MouseMovement or input.UserInputType==Enum.UserInputType.Touch) then
  local d=input.Position-dragStart;panel.Position=UDim2.new(startPos.X.Scale,startPos.X.Offset+d.X,startPos.Y.Scale,startPos.Y.Offset+d.Y)
 end
end)
local function unsupported(title)
 label(body,title,14,colors.aqua,27)
 label(body,'Esta integração não foi implementada. Requer lógica própria do jogo e testes autorizados. Nenhuma alteração de tiros, remotes ou colisões é realizada.',12,colors.muted,75)
end
draw=function()
 clear();quick.Visible=cfg.quickbar;qbtn.Text='ESP: '..(cfg.esp and 'ON' or 'OFF')
 label(body,current,19,colors.aqua,31)
 if current=='Início' then
  label(body,'Ferramenta de desenvolvimento para seu próprio jogo. ESP, radar, mira em NPCs de teste, iluminação e ajustes locais de movimento têm lógica implementada.',13,colors.ink,82)
  label(body,'Para testes autorizados, use NPC com Humanoid e atributo NeroTestTarget=true. Compatibilidade com Arceus X nao verificada.',12,colors.muted,66)
  label(body,'Perfis são temporários nesta edição. A persistência entre sessões precisa de servidor/DataStore.',12,colors.muted,60)
 elseif current=='Visual' then
  line('ESP principal','Ativa as sobreposições em jogadores e NPCs de teste.','esp',true)
  line('Box','Contorno 3D do personagem.','boxes',true)
  line('Chams','Highlight sem atravessar paredes.','chams',true)
  line('Nomes','Exibe nome do personagem.','names',true)
  line('Distância','Mostra a distância em studs.','distance',true)
  line('Radar','Radar local simplificado.','radar',true)
  number('Distância máxima (studs)','range',50,1500,50)
 elseif current=='Mira de teste' then
  line('Assistência de câmera','Aponta suavemente para NPCs de teste e personagens válidos.','aim',true)
  line('Círculo FOV','Exibe limite de seleção de alvos.','fov',false)
  line('Wall Check','Não seleciona alvos atrás de paredes.','wallCheck',false)
  line('Team Check','Ignora personagens do mesmo time.','teamCheck',false)
  number('Raio do FOV (pixels)','fovRadius',30,450,10)
  number('Suavização','aimSmooth',.02,1,.02)
  action('Modo de ativação: '..cfg.activation,function()
   local a={'Segurar','Alternar','Sempre ativo'}
   local i=table.find(a,cfg.activation) or 1;cfg.activation=a[i%3+1];toggled=false
  end)
  label(body,'No celular, use Sempre ativo para testar. Esta câmera não altera acertos ou projéteis.',11,colors.muted,46)
 elseif current=='Jogador' then
  number('Velocidade local','walk',8,50,2)
  number('Pulo local','jump',25,100,5)
  action('Aplicar movimento ao Humanoid',applyMovement)
  line('Iluminação clara','Altera Lighting apenas no cliente.','fullbright',false)
  action('Aplicar iluminação',light)
  label(body,'O servidor pode restaurar velocidade e pulo. Isto não desativa verificações do jogo.',11,colors.muted,50)
 elseif current=='Guerra de Blocos' then
  unsupported('Integração Guerra de Blocos')
  label(body,'Planejado: portas e janelas de helicópteros, perfis de sniper, queda de projéteis e calibração de recuo.',12,colors.muted,60)
 elseif current=='DEGRADE' then
  unsupported('Integração DEGRADE')
  label(body,'Planejado: scanner de bases e identificação de ferro, pedra e enxofre. Atravessar portas e Move Fly não são suportados.',12,colors.muted,65)
 elseif current=='Catálogo completo' then
  label(body,'Todas as opções da V2.1 restauradas. Os itens marcados PLANEJADO não executam ações; opções operacionais estão nas abas Visual, Mira de teste e Jogador.',12,colors.muted,90)
  for _,group in ipairs({'Início','Legitbot','Ragebot','ESP','Jogador','Guerra de Blocos','DEGRADE','Configurações'}) do
   label(body,group,16,colors.aqua,30)
   for _,entry in ipairs(catalog[group] or {}) do
    local item=new('Frame',body,{Size=UDim2.new(1,-7,0,cfg.desc and 56 or 31),BackgroundColor3=colors.tile})
    new('TextLabel',item,{Size=UDim2.new(1,-110,0,26),Position=UDim2.fromOffset(9,2),BackgroundTransparency=1,Text=entry[1],TextColor3=colors.ink,TextXAlignment=Enum.TextXAlignment.Left,Font=Enum.Font.GothamBold,TextSize=cfg.titleSize})
    new('TextLabel',item,{Size=UDim2.fromOffset(99,25),Position=UDim2.new(1,-103,0,2),BackgroundTransparency=1,Text='PLANEJADO',TextColor3=colors.muted,TextSize=10,Font=Enum.Font.GothamBold})
    if cfg.desc then new('TextLabel',item,{Size=UDim2.new(1,-18,0,25),Position=UDim2.fromOffset(9,27),BackgroundTransparency=1,Text=entry[2],TextWrapped=true,TextColor3=colors.muted,TextSize=cfg.descSize,TextXAlignment=Enum.TextXAlignment.Left}) end
   end
  end
 elseif current=='Configurações' then
  line('Descrições','Exibe explicações de cada recurso.','desc',false)
  line('Quick Bar','Mostra botão flutuante de ESP.','quickbar',false)
  number('Tamanho dos títulos','titleSize',11,20,1)
  number('Tamanho das descrições','descSize',9,17,1)
  local box=new('TextBox',body,{Size=UDim2.new(1,-7,0,34),Text='',PlaceholderText='Nome do perfil',ClearTextOnFocus=false,TextColor3=colors.ink,PlaceholderColor3=colors.muted,BackgroundColor3=colors.tile,TextSize=13,Font=Enum.Font.Gotham})
  action('Salvar perfil na sessão',function()if box.Text~='' then profiles[box.Text]=copy(cfg);status='Perfil salvo: '..box.Text end end)
  for name in pairs(profiles) do
   action('Carregar perfil: '..name,function()cfg=copy(profiles[name]);status='Perfil carregado: '..name;applyMovement();light() end)
  end
  label(body,status,11,colors.muted,48)
 end
end
for _,name in ipairs(tabs) do
 local b=new('TextButton',side,{Size=UDim2.new(1,-8,0,39),BackgroundColor3=colors.tile,Text=name,TextColor3=colors.ink,Font=Enum.Font.Gotham,TextSize=13})
 new('UICorner',b,{CornerRadius=UDim.new(0,7)})
 b.MouseButton1Click:Connect(function()current=name;draw()end)
end
LP.CharacterAdded:Connect(function()task.wait(.5);applyMovement()end)
local ok,err=pcall(draw)
if ok then notice:Destroy() else notice.Text='ERRO NO MENU';warn('[NERO V3.1] '..tostring(err)) end
print('[NERO V3.1] GUI: '..guiParent.Name)
