-- NERO V1 | Roblox client / Arceus X | ferramentas locais
-- Nenhum bypass de anticheat ou Silent Aim universal e prometido.
if _G.NeroV1Unload then pcall(_G.NeroV1Unload) end
if _G.NeroV1Unload then pcall(_G.NeroV1Unload) end
if _G.BluePanelUnload then pcall(_G.BluePanelUnload) end
local P=game:GetService('Players'); local RS=game:GetService('RunService'); local UIS=game:GetService('UserInputService'); local Lighting=game:GetService('Lighting'); local Http=game:GetService('HttpService')
local me=P.LocalPlayer; local cam=workspace.CurrentCamera
local C={speed=false,speedValue=32,jump=false,jumpPower=false,jumpValue=80,gravity=false,gravityValue=196.2,fly=false,flySpeed=55,noclip=false,
 legit=false,legitFov=180,legitSmooth=12,legitRange=1500,legitPart='Head',legitWall=true,legitTeam=true,
 rage=false,rageFov=350,rageRange=1500,ragePart='Head',rageWall=true,rageTeam=true,silent=false,silentRange=1500,
 esp=true,names=true,health=true,boxes=true,distance=true,chams=false,skeleton=false,tracers=false,look=false,awareness=false,visibleOnly=false,teamCheck=true,espRange=1500,opacity=80,
 radar=false,arrows=false,targetInfo=false,smartEsp=true,fullbright=false,fov=70,fps=true,performance=false,quickbar=false,uiScale=1,uiOpacity=95,
 color=Color3.fromRGB(40,155,255),chamColor=Color3.fromRGB(255,75,90),boxColor=Color3.fromRGB(50,180,255),skeletonColor=Color3.fromRGB(160,100,255),tracerColor=Color3.fromRGB(75,225,255),
 binds={fly=nil,jump=nil,speed=nil,noclip=nil,legit=nil,rage=nil,esp=nil,panic=nil,quickbar=nil}}
-- Novas opcoes gerais, com limites explicitos de integracao por jogo.
C.aimMode='Segurar';C.targetLock=false;C.prediction=false;C.predictionTime=.10;C.hitChance=100;C.aimMode='Segurar';C.mobileAim=false
C.espThroughWalls=false;C.proximity=false;C.proximityRange=120;C.autoSprint=false;C.sprintSpeed=24
C.bunnyHop=false;C.sniperFov=55;C.hudScale=100;C.hudOpacity=90;C.descriptions=true
C.oreMarkers=false;C.oreIron=true;C.oreSulfur=true;C.oreStone=true;C.oreRange=1200;C.baseScanner=false;C.weaponProfile='Padrao';C.aimPoint='Head'
local defaults={}; for k,v in pairs(C) do if type(v)~='table' then defaults[k]=v end end
local savedGravity=workspace.Gravity; local savedFov=cam.FieldOfView; local savedLighting={Brightness=Lighting.Brightness,ClockTime=Lighting.ClockTime,GlobalShadows=Lighting.GlobalShadows,Ambient=Lighting.Ambient,OutdoorAmbient=Lighting.OutdoorAmbient}
local gui=Instance.new('ScreenGui'); gui.Name='NeroV1Completa'; gui.ResetOnSpawn=false; gui.IgnoreGuiInset=true; gui.ZIndexBehavior=Enum.ZIndexBehavior.Sibling; gui.Parent=(gethui and gethui()) or me:WaitForChild('PlayerGui')
local connections={}; local drawings={}; local uiControls={}; local highlights={}; local dead=false; local fps=60; local frameCount=0; local fpsTime=os.clock(); local selectedTab='Player'; local activeTarget=nil; local flyUp=false; local flyDown=false; local noclipSaved={}; local dragActive=false
local function connect(sig,fn) local c=sig:Connect(fn); table.insert(connections,c); return c end
local function mk(class,parent,props) local x=Instance.new(class); for k,v in pairs(props or {}) do x[k]=v end; x.Parent=parent; return x end
local function corner(x,r) mk('UICorner',x,{CornerRadius=UDim.new(0,r or 6)}) end
local function stroke(x,col,thick) mk('UIStroke',x,{Color=col or Color3.fromRGB(45,65,85),Thickness=thick or 1}) end
local function text(parent,s,size,col,bold) return mk('TextLabel',parent,{BackgroundTransparency=1,Text=s,Font=bold and Enum.Font.GothamBold or Enum.Font.Gotham,TextSize=size or 12,TextColor3=col or Color3.fromRGB(215,225,240),TextXAlignment=Enum.TextXAlignment.Left}) end
local function button(parent,label,fn) local b=mk('TextButton',parent,{Text=label,Font=Enum.Font.GothamMedium,TextSize=12,TextColor3=Color3.fromRGB(235,240,250),BackgroundColor3=Color3.fromRGB(30,43,60),AutoButtonColor=true});corner(b,5); connect(b.MouseButton1Click,fn);return b end
local root=mk('Frame',gui,{Size=UDim2.fromOffset(620,390),Position=UDim2.new(.5,-310,.5,-195),BackgroundColor3=Color3.fromRGB(13,19,29),BorderSizePixel=0,Active=true});corner(root,9);stroke(root)
local scaler=mk('UIScale',root,{Scale=1})
local header=mk('Frame',root,{Size=UDim2.new(1,0,0,43),BackgroundColor3=Color3.fromRGB(20,31,46),BorderSizePixel=0});corner(header,8)
local brand=text(header,'NERO V1  /  CLIENT',14,C.color,true);brand.Position=UDim2.fromOffset(16,11);brand.Size=UDim2.fromOffset(260,24)
local hide=button(header,'—',function() root.Visible=false end);hide.Size=UDim2.fromOffset(30,27);hide.Position=UDim2.new(1,-39,0,8)
local tabs=mk('ScrollingFrame',root,{Position=UDim2.fromOffset(12,52),Size=UDim2.new(1,-24,0,35),BackgroundTransparency=1,ScrollBarThickness=3,ScrollingDirection=Enum.ScrollingDirection.X,CanvasSize=UDim2.fromOffset(870,0)});mk('UIListLayout',tabs,{FillDirection=Enum.FillDirection.Horizontal,Padding=UDim.new(0,5)})
local content=mk('ScrollingFrame',root,{Position=UDim2.fromOffset(12,91),Size=UDim2.new(1,-24,1,-103),BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=3,AutomaticCanvasSize=Enum.AutomaticSize.Y,CanvasSize=UDim2.new()});
local layout=mk('UIListLayout',content,{Padding=UDim.new(0,7),SortOrder=Enum.SortOrder.LayoutOrder})
local quick=mk('Frame',gui,{Size=UDim2.fromOffset(350,43),Position=UDim2.new(.5,-175,1,-60),BackgroundColor3=Color3.fromRGB(15,24,37),BorderSizePixel=0});corner(quick,8);stroke(quick)
quick.Visible=C.quickbar
local quickLayout=mk('UIListLayout',quick,{FillDirection=Enum.FillDirection.Horizontal,Padding=UDim.new(0,5),HorizontalAlignment=Enum.HorizontalAlignment.Center,VerticalAlignment=Enum.VerticalAlignment.Center})
local open=button(gui,'BP',function()root.Visible=not root.Visible end);open.Size=UDim2.fromOffset(42,42);open.Position=UDim2.fromOffset(10,90)
local flyUpBtn=button(gui,'▲',function()end);flyUpBtn.Size=UDim2.fromOffset(43,42);flyUpBtn.Position=UDim2.new(1,-53,.62,0)
local flyDownBtn=button(gui,'▼',function()end);flyDownBtn.Size=UDim2.fromOffset(43,42);flyDownBtn.Position=UDim2.new(1,-53,.62,48)
local function flyTouch(b,key) connect(b.InputBegan,function(i)if i.UserInputType==Enum.UserInputType.Touch or i.UserInputType==Enum.UserInputType.MouseButton1 then if key=='up' then flyUp=true else flyDown=true end end end);connect(b.InputEnded,function(i)if i.UserInputType==Enum.UserInputType.Touch or i.UserInputType==Enum.UserInputType.MouseButton1 then if key=='up' then flyUp=false else flyDown=false end end end)end
flyTouch(flyUpBtn,'up');flyTouch(flyDownBtn,'down')
local function updateFlyButtons()flyUpBtn.Visible=C.fly;flyDownBtn.Visible=C.fly end
local function notify(msg)brand.Text='NERO V1  /  '..msg;task.delay(2,function()if not dead and brand.Parent then brand.Text='NERO V1  /  CLIENT' end end)end
local function char()local ch=me.Character;return ch,ch and ch:FindFirstChildOfClass('Humanoid'),ch and ch:FindFirstChild('HumanoidRootPart')end
local function setNoclip(on)
 if not on then for part,val in pairs(noclipSaved)do if part and part.Parent then pcall(function()part.CanCollide=val end)end end;table.clear(noclipSaved)end
end
local function stopAll()for _,k in ipairs({'speed','jump','jumpPower','gravity','fly','noclip','legit','rage','silent','esp','chams','skeleton','tracers','look','awareness','radar','arrows','targetInfo','fullbright','performance','oreMarkers'})do C[k]=false end;setNoclip(false);workspace.Gravity=savedGravity;cam.FieldOfView=savedFov;for k,v in pairs(savedLighting)do Lighting[k]=v end;updateFlyButtons()end
local function toggle(k,v)
 C[k]=v
 if k=='legit' and v then C.rage=false end
 if k=='rage' and v then C.legit=false end
 if k=='noclip' and not v then setNoclip(false)end
 if k=='gravity' then workspace.Gravity=v and C.gravityValue or savedGravity end
 if k=='fullbright' and not v then for key,val in pairs(savedLighting)do Lighting[key]=val end end
 if k=='fly' then updateFlyButtons()end
 if k=='quickbar' then quick.Visible=v end
 if k=='fov' then cam.FieldOfView=C.fov end
 for _,fn in pairs(uiControls)do pcall(fn)end
end
local function addRow(label,height)
 local row=mk('Frame',content,{Size=UDim2.new(1,-5,0,height or 35),BackgroundColor3=Color3.fromRGB(21,31,45),BorderSizePixel=0});corner(row,5);return row
end
local function check(label,key)
 local row=addRow(label,34);local t=text(row,label,12);t.Position=UDim2.fromOffset(11,7);t.Size=UDim2.new(1,-70,0,20)
 local b=button(row,'',function()toggle(key,not C[key])end);b.Size=UDim2.fromOffset(56,24);b.Position=UDim2.new(1,-65,0,5)
 local function update()b.Text=C[key] and 'ON' or 'OFF';b.BackgroundColor3=C[key] and Color3.fromRGB(17,95,140) or Color3.fromRGB(44,50,63)end;table.insert(uiControls,update);update()
end
local function slider(label,key,min,max,step)
 local row=addRow(label,52);local t=text(row,label,12);t.Position=UDim2.fromOffset(11,4);t.Size=UDim2.new(1,-100,0,22)
 local value=text(row,'',12,C.color,true);value.Position=UDim2.new(1,-75,0,5);value.Size=UDim2.fromOffset(68,20);value.TextXAlignment=Enum.TextXAlignment.Right
 local bar=mk('Frame',row,{Position=UDim2.fromOffset(12,34),Size=UDim2.new(1,-24,0,7),BackgroundColor3=Color3.fromRGB(48,57,70)});corner(bar,4)
 local fill=mk('Frame',bar,{Size=UDim2.new(),BackgroundColor3=C.color});corner(fill,4)
 local function update()local pct=math.clamp((C[key]-min)/(max-min),0,1);fill.Size=UDim2.new(pct,0,1,0);value.Text=tostring(math.floor(C[key]*100+.5)/100)end;table.insert(uiControls,update);update()
 local function apply(input)local x=(input.Position.X-bar.AbsolutePosition.X)/math.max(1,bar.AbsoluteSize.X);C[key]=math.clamp(math.floor((min+x*(max-min))/step+.5)*step,min,max);if key=='fov' then cam.FieldOfView=C.fov elseif key=='gravityValue' and C.gravity then workspace.Gravity=C.gravityValue elseif key=='uiScale' then scaler.Scale=C.uiScale elseif key=='uiOpacity' then root.BackgroundTransparency=1-C.uiOpacity/100 end;update()end
 local holding=false;connect(bar.InputBegan,function(i)if i.UserInputType==Enum.UserInputType.Touch or i.UserInputType==Enum.UserInputType.MouseButton1 then holding=true;apply(i)end end);connect(UIS.InputChanged,function(i)if holding and (i.UserInputType==Enum.UserInputType.Touch or i.UserInputType==Enum.UserInputType.MouseMovement)then apply(i)end end);connect(UIS.InputEnded,function(i)if i.UserInputType==Enum.UserInputType.Touch or i.UserInputType==Enum.UserInputType.MouseButton1 then holding=false end end)
end
local function choice(label,key,opts)
 local row=addRow(label,36);local t=text(row,label,12);t.Position=UDim2.fromOffset(11,8);t.Size=UDim2.new(.5,0,0,20)
 local b; b=button(row,'',function()local idx=table.find(opts,C[key]) or 0;C[key]=opts[idx%#opts+1];b.Text=tostring(C[key])end);b.Size=UDim2.new(.45,0,0,26);b.Position=UDim2.new(.53,0,0,5);b.Text=tostring(C[key])
end
local function colorChoice(label,key)
 local palette={Color3.fromRGB(40,155,255),Color3.fromRGB(255,75,90),Color3.fromRGB(75,225,145),Color3.fromRGB(255,215,65),Color3.fromRGB(190,110,255),Color3.fromRGB(255,255,255)}
 local row=addRow(label,36);local t=text(row,label,12);t.Position=UDim2.fromOffset(11,8);t.Size=UDim2.new(.7,0,0,20)
 local b; b=button(row,'TOCAR PARA MUDAR',function()local idx=1;local best=math.huge;for i,c in ipairs(palette)do local d=math.abs(C[key].R-c.R)+math.abs(C[key].G-c.G)+math.abs(C[key].B-c.B);if d<best then best=d;idx=i end end;C[key]=palette[idx%#palette+1];b.BackgroundColor3=C[key] end);b.Size=UDim2.fromOffset(165,26);b.Position=UDim2.new(1,-175,0,5);b.BackgroundColor3=C[key]
end
local function unavailable(label)
 local row=addRow(label,36)
 local b=button(row,'NAO INTEGRADO  |  '..label,function()notify('REQUER CODIGO DO JOGO / SERVIDOR')end)
 b.Size=UDim2.new(1,-12,1,-8);b.Position=UDim2.fromOffset(6,4)
 b.BackgroundColor3=Color3.fromRGB(64,37,43)
end
local function action(label,fn)
 local row=addRow(label,35);local b=button(row,label,fn);b.Size=UDim2.new(1,-12,1,-8);b.Position=UDim2.fromOffset(6,4)
end
local function keybind(label,key)
 local row=addRow(label,35);local t=text(row,label,12);t.Position=UDim2.fromOffset(11,8);t.Size=UDim2.new(.52,0,0,20)
 local b; b=button(row,'SEM TECLA',function()b.Text='PRESSIONE...';local c;c=UIS.InputBegan:Connect(function(i,processed)if i.UserInputType==Enum.UserInputType.Keyboard then if i.KeyCode==Enum.KeyCode.Backspace then C.binds[key]=nil else C.binds[key]=i.KeyCode.Name end;c:Disconnect();b.Text=C.binds[key] or 'SEM TECLA' end end)end);b.Size=UDim2.new(.42,0,0,25);b.Position=UDim2.new(.56,0,0,5);b.Text=C.binds[key] or 'SEM TECLA'
 table.insert(uiControls,function()b.Text=C.binds[key] or 'SEM TECLA'end)
end
local function clearRows()for _,x in ipairs(content:GetChildren())do if x:IsA('Frame')then x:Destroy()end end;table.clear(uiControls);content.CanvasPosition=Vector2.zero end
local function section(label)local r=addRow(label,27);r.BackgroundColor3=Color3.fromRGB(14,52,79);local t=text(r,label,12,C.color,true);t.Position=UDim2.fromOffset(11,4);t.Size=UDim2.new(1,-20,1,-8)end
local saveName='Nero_V1_Config.json'
local function save()
 if type(writefile)~='function' then notify('SAVE INDISPONIVEL');return end
 local data={};for k,v in pairs(C)do if typeof(v)=='Color3' then data[k]={v.R,v.G,v.B} else data[k]=v end end
 local ok=pcall(function()writefile(saveName,Http:JSONEncode(data))end);notify(ok and 'CONFIG SALVA' or 'ERRO NO SAVE')
end
local function load()
 if type(readfile)~='function' then notify('LOAD INDISPONIVEL');return end
 local ok,data=pcall(function()return Http:JSONDecode(readfile(saveName))end)
 if not ok or type(data)~='table' then notify('SEM CONFIG SALVA');return end
 for k,v in pairs(data)do if C[k]~=nil then if typeof(C[k])=='Color3' and type(v)=='table' then C[k]=Color3.new(v[1],v[2],v[3]) elseif k=='binds' and type(v)=='table' then C.binds=v elseif type(v)==type(C[k]) then C[k]=v end end end
 if C.legit and C.rage then C.rage=false end
 scaler.Scale=C.uiScale;root.BackgroundTransparency=1-C.uiOpacity/100;cam.FieldOfView=C.fov;workspace.Gravity=C.gravity and C.gravityValue or savedGravity;updateFlyButtons();quick.Visible=C.quickbar;notify('CONFIG CARREGADA')
end
-- ESP de minerios DEGRADE: somente objetos replicados ao cliente.
local oreObjects={}
local oreColors={iron=Color3.fromRGB(130,195,255),sulfur=Color3.fromRGB(255,220,55),stone=Color3.fromRGB(185,185,185)}
local function oreKind(name)
 name=string.lower(name):gsub('^%s+',''):gsub('%s+
 selectedTab=tab;clearRows();section(tab:upper())
 if tab=='Player' then
  check('WalkSpeed','speed');slider('Velocidade','speedValue',16,200,1)
  check('Infinite Jump','jump');check('JumpPower personalizado','jumpPower');slider('Forca do pulo','jumpValue',50,200,5)
  check('Gravidade personalizada','gravity');slider('Gravidade','gravityValue',0,196.2,5)
  check('Fly','fly');slider('Velocidade do Fly','flySpeed',10,150,5);check('NoClip (colisao local)','noclip')
  action('Fly + NoClip: ativar/desativar juntos',function()local v=not C.fly;toggle('fly',v);toggle('noclip',v)end)
  check('Auto Sprint','autoSprint');slider('Velocidade Sprint','sprintSpeed',16,60,2);check('Bunny Hop','bunnyHop')
  for _,n in ipairs({'Auto Crouch','Quick Weapon Switch','Aim Stabilizer','Limitador de Rajada','Contador de Municao'})do unavailable(n)end
  slider('Sensibilidade sniper (FOV local)','sniperFov',30,90,5)
 elseif tab=='Legitbot' then
  check('Assistencia de camera (segurar botao direito no PC)','legit');slider('FOV em pixels','legitFov',30,600,10);slider('Suavidade','legitSmooth',2,30,1);slider('Alcance em studs','legitRange',0,1500,25)
  choice('Parte do corpo','legitPart',{'Head','HumanoidRootPart'});check('Wall Check','legitWall');check('Team Check','legitTeam')
  check('Target Lock','targetLock');check('Prediction','prediction');slider('Prediction (segundos)','predictionTime',0,.35,.01)
  slider('Hit Chance (%)','hitChance',0,100,5);choice('Ativacao: direito / alternar / automatica','aimMode',{'Segurar','Alternar','Sempre ativo'});check('Ativar mira no celular','mobileAim')
  unavailable('Troca Inteligente');unavailable('Multipoint Aim');unavailable('Adaptive Aim');unavailable('Threat Priority')
 elseif tab=='Ragebot' then
  check('Camera snap (segurar botao direito no PC)','rage');slider('FOV em pixels','rageFov',30,800,10);slider('Alcance em studs','rageRange',0,1500,25)
  choice('Parte do corpo','ragePart',{'Head','HumanoidRootPart'});check('Wall Check','rageWall');check('Team Check','rageTeam')
  section('SILENT AIM');check('Silent Aim (nao universal; somente indicador)','silent');slider('Alcance Silent Aim','silentRange',0,1500,25)
  action('Sobre Silent Aim',function()notify('REQUER INTEGRACAO COM ARMAS DO JOGO')end)
  for _,n in ipairs({'Target Lock Fixo','Target Lock Inteligente','Prediction de projetil','Triggerbot','No-Recoil','Hitbox Expander','Magic Bullet','Bullet Tracking','Backtrack','Auto Wall','Wallbang Assist','Anti-Aim','Auto Dodge'})do unavailable(n)end
 elseif tab=='Players' then
  check('ESP principal','esp');check('Nomes','names');check('Vida (barra discreta)','health');check('Box ESP','boxes');check('Distancia','distance');check('Chams','chams');check('Skeleton','skeleton');check('Tracers','tracers');check('Look Direction','look');check('LOOKING / LOCKING (estimado)','awareness');check('Team Check','teamCheck');check('Visible Only','visibleOnly');slider('Distancia maxima em studs','espRange',0,1500,25);slider('Opacidade ESP','opacity',20,100,5)
  colorChoice('Cor Box','boxColor');colorChoice('Cor Chams','chamColor');colorChoice('Cor Skeleton','skeletonColor');colorChoice('Cor Tracer','tracerColor')
  check('Radar 2D','radar');check('Setas fora da tela','arrows');check('Target Info','targetInfo');check('Smart ESP','smartEsp')
  check('ESP por paredes (Chams)','chams');check('Visibility Check (somente visiveis)','visibleOnly')
  check('Alerta de proximidade','proximity');slider('Raio alerta (studs)','proximityRange',30,400,10)
  unavailable('ESP Sync automatico')
 elseif tab=='Guerra de Blocos' then
  section('INTEGRACOES ESPECIFICAS')
  choice('Perfil de arma (rotulo)','weaponProfile',{'Padrao','Sniper','Fuzil','Escopeta'})
  for _,n in ipairs({'Sniper Zeroing','Velocidade de projetil','Recuo por arma','Shot Timing Assist','Penetration Scanner','Visibilidade no helicoptero','No-Recoil por arma','Sniper Prediction'})do unavailable(n)end
 elseif tab=='DEGRADE' then
  section('INTEGRACOES ESPECIFICAS')
  check('ESP de minerios','oreMarkers');check('Ferro: Iron / Ori','oreIron');check('Enxofre: Sulfur / Sulfur Ori','oreSulfur');check('Pedra: Stone','oreStone');slider('Alcance dos minerios','oreRange',100,3000,100)
  action('Limpar marcadores de minerio',clearOre)
  for _,n in ipairs({'Scanner de Bases','Atravessar Portas','Move Fly'})do unavailable(n)end
 elseif tab=='Inicio' then
  section('NERO V1 COMPLETA')
  action('Abrir Legitbot',function()render('Legitbot')end)
  action('Abrir Ragebot',function()render('Ragebot')end)
  action('Abrir ESP',function()render('Players')end)
  action('Modo desempenho',function()toggle('performance',not C.performance)end)
  action('PANIC: desligar tudo',function()stopAll()end)
  section('STATUS REAL')
  unavailable('Silent Aim universal / tiros de servidor')
  unavailable('Integracoes de Guerra de Blocos e DEGRADE')
 elseif tab=='Misc' then
  check('FullBright','fullbright');slider('FOV da camera','fov',50,120,5);check('FPS na tela','fps');check('Performance Mode','performance')
  action('Restaurar iluminacao e camera',function()toggle('fullbright',false);for k,v in pairs(savedLighting)do Lighting[k]=v end;C.fov=savedFov;cam.FieldOfView=savedFov;render('Misc')end)
 elseif tab=='Settings' then
  section('INTERFACE');check('Descricoes visiveis','descriptions');slider('Escala HUD (%)','hudScale',60,150,5);slider('Opacidade HUD (%)','hudOpacity',40,100,5);slider('Escala da UI','uiScale',.7,1.2,.05);slider('Opacidade do fundo','uiOpacity',60,100,5);colorChoice('Cor principal','color');check('Quick Bar (Fly / Jump / Speed)','quickbar')
  section('ATALHOS (BACKSPACE REMOVE)');action('Mostrar / esconder: RightShift (fixo)',function()notify('RIGHTSHIFT')end)
  for _,item in ipairs({{'Fly','fly'},{'Infinite Jump','jump'},{'WalkSpeed','speed'},{'NoClip','noclip'},{'Legitbot','legit'},{'Ragebot','rage'},{'ESP','esp'},{'Panic','panic'},{'Quick Bar','quickbar'}})do keybind(item[1],item[2])end
  section('PERFIS');action('Salvar configuracao',save);action('Carregar configuracao',function()load();render('Settings')end)
  action('Restaurar padroes',function()stopAll();for k,v in pairs(defaults)do C[k]=v end;C.binds={};render('Settings')end)
  action('PANIC: desligar funcoes',function()stopAll();render('Settings')end)
  action('UNLOAD: remover painel',function()_G.NeroV1Unload()end)
 end
end
for _,tab in ipairs({'Inicio','Player','Legitbot','Ragebot','Players','Guerra de Blocos','DEGRADE','Misc','Settings'})do
 local b=button(tabs,tab,function()render(tab)end);b.Size=UDim2.fromOffset(91,30)
end
local quickButtons={}
for _,it in ipairs({{'FLY','fly'},{'JUMP','jump'},{'SPEED','speed'},{'ESP','esp'},{'PANIC','panic'}})do
 local b=button(quick,it[1],function()if it[2]=='panic' then stopAll() else toggle(it[2],not C[it[2]])end end);b.Size=UDim2.fromOffset(63,30);quickButtons[it[2]]=b
end
local function isEnemy(p,teamCheck) return p~=me and (not teamCheck or not me.Team or p.Team~=me.Team) end
local function visible(part,targetChar)
 local ch=me.Character;if not ch then return false end
 local params=RaycastParams.new();params.FilterType=Enum.RaycastFilterType.Exclude;params.FilterDescendantsInstances={ch,cam};params.IgnoreWater=true
 local origin=cam.CFrame.Position;local result=workspace:Raycast(origin,part.Position-origin,params)
 return not result or result.Instance:IsDescendantOf(targetChar)
end
local function findTarget(rage)
 local _,_,rootPart=char();if not rootPart then return nil end
 local best,bestDist=nil,math.huge;local maxRange=rage and C.rageRange or C.legitRange;local fov=rage and C.rageFov or C.legitFov;local partName=rage and C.ragePart or C.legitPart;local team=rage and C.rageTeam or C.legitTeam;local wall=rage and C.rageWall or C.legitWall
 for _,p in ipairs(P:GetPlayers())do
  if isEnemy(p,team) and p.Character then local h=p.Character:FindFirstChildOfClass('Humanoid');local part=p.Character:FindFirstChild(partName)
   if h and h.Health>0 and part and (part.Position-rootPart.Position).Magnitude<=maxRange then
    local pt,on=cam:WorldToViewportPoint(part.Position);local delta=(Vector2.new(pt.X,pt.Y)-cam.ViewportSize/2).Magnitude
    if on and delta<fov and delta<bestDist and (not wall or visible(part,p.Character))then best=part;bestDist=delta end
   end
  end
 end
 return best
end
local function newDraw(class,props)
 local o=Drawing.new(class);for k,v in pairs(props)do o[k]=v end;table.insert(drawings,o);return o
end
local drawingAvailable=type(Drawing)=='table' and type(Drawing.new)=='function'
local espObjects={};local radarDots={};local overlay=mk('Frame',gui,{Size=UDim2.fromScale(1,1),BackgroundTransparency=1,Active=false})
local fpsLabel=text(gui,'FPS: --',13,C.color,true);fpsLabel.Position=UDim2.fromOffset(12,45);fpsLabel.Size=UDim2.fromOffset(120,22)
local targetLabel=text(gui,'',12,C.color,true);targetLabel.Position=UDim2.new(.5,-110,0,16);targetLabel.Size=UDim2.fromOffset(220,26);targetLabel.TextXAlignment=Enum.TextXAlignment.Center
local radarFrame=mk('Frame',gui,{Size=UDim2.fromOffset(135,135),Position=UDim2.new(1,-148,0,65),BackgroundColor3=Color3.fromRGB(12,20,32),BackgroundTransparency=.15});corner(radarFrame,70);stroke(radarFrame,C.color)
local radarCenter=mk('Frame',radarFrame,{Size=UDim2.fromOffset(5,5),Position=UDim2.new(.5,-2,.5,-2),BackgroundColor3=Color3.fromRGB(70,255,150)});corner(radarCenter,5)
local function getESP(p)
 if espObjects[p] then return espObjects[p] end
 local obj={}
 obj.box=mk('Frame',overlay,{BackgroundTransparency=1,BorderSizePixel=0});stroke(obj.box,C.boxColor,1)
 obj.name=text(overlay,'',11,Color3.new(1,1,1),true);obj.name.TextXAlignment=Enum.TextXAlignment.Center
 obj.hpBg=mk('Frame',overlay,{BackgroundColor3=Color3.fromRGB(70,25,25),BorderSizePixel=0});obj.hp=mk('Frame',obj.hpBg,{BackgroundColor3=Color3.fromRGB(65,225,95),BorderSizePixel=0})
 obj.dist=text(overlay,'',10,Color3.fromRGB(210,220,235));obj.dist.TextXAlignment=Enum.TextXAlignment.Center
 obj.look=text(overlay,'',10,Color3.fromRGB(255,200,60),true);obj.look.TextXAlignment=Enum.TextXAlignment.Center
 obj.highlight=mk('Highlight',gui,{Enabled=false,FillTransparency=.55,OutlineTransparency=0,DepthMode=Enum.HighlightDepthMode.AlwaysOnTop,FillColor=C.chamColor,OutlineColor=C.chamColor})
 -- Tracers e skeleton usam GUI nativa: funciona mesmo sem Drawing API.
 obj.tracer=mk('Frame',overlay,{BorderSizePixel=0,BackgroundColor3=C.tracerColor,Visible=false,AnchorPoint=Vector2.new(0,.5)})
 obj.gaze=mk('Frame',overlay,{BorderSizePixel=0,BackgroundColor3=C.color,Visible=false,AnchorPoint=Vector2.new(0,.5)})
 obj.bones={}
 for i=1,8 do obj.bones[i]=mk('Frame',overlay,{BorderSizePixel=0,BackgroundColor3=C.skeletonColor,Visible=false,AnchorPoint=Vector2.new(0,.5)})end
 espObjects[p]=obj;return obj
end
local function drawLine(frame,a,b,col)
 local delta=b-a;local len=delta.Magnitude
 frame.Visible=len>1
 if len<=1 then return end
 frame.Position=UDim2.fromOffset(a.X,a.Y)
 frame.Size=UDim2.fromOffset(len,2)
 frame.Rotation=math.deg(math.atan2(delta.Y,delta.X))
 frame.BackgroundColor3=col
end
local function hideESP(obj)
 for _,k in ipairs({'box','name','hpBg','dist','look'})do obj[k].Visible=false end;obj.highlight.Enabled=false
 if obj.tracer then obj.tracer.Visible=false end;if obj.gaze then obj.gaze.Visible=false end;if obj.bones then for _,v in ipairs(obj.bones)do v.Visible=false end end
end
local function updateESP()
 local _,_,myRoot=char();if not myRoot then return end
 local count=0
 for _,p in ipairs(P:GetPlayers())do
  if p~=me then
   local obj=getESP(p);hideESP(obj)
   local ch=p.Character;local h=ch and ch:FindFirstChildOfClass('Humanoid');local rootPart=ch and ch:FindFirstChild('HumanoidRootPart');local head=ch and ch:FindFirstChild('Head')
   if C.esp and isEnemy(p,C.teamCheck) and h and h.Health>0 and rootPart and head then
    local dist=(rootPart.Position-myRoot.Position).Magnitude;local pt,on=cam:WorldToViewportPoint(rootPart.Position)
    if dist<=C.espRange and on and (not C.visibleOnly or visible(head,ch))then
     count=count+1;local top=cam:WorldToViewportPoint(head.Position+Vector3.new(0,1.1,0));local bottom=cam:WorldToViewportPoint(rootPart.Position-Vector3.new(0,3.1,0));local height=math.clamp(math.abs(bottom.Y-top.Y),12,500);local width=height*.52;local x=pt.X-width/2;local y=top.Y
     obj.box.Position=UDim2.fromOffset(x,y);obj.box.Size=UDim2.fromOffset(width,height);obj.box.Visible=C.boxes;obj.box.UIStroke.Color=C.boxColor;obj.box.UIStroke.Transparency=1-C.opacity/100
     obj.name.Position=UDim2.fromOffset(x-25,y-18);obj.name.Size=UDim2.fromOffset(width+50,16);obj.name.Text=p.DisplayName;obj.name.Visible=C.names
     obj.hpBg.Position=UDim2.fromOffset(x-7,y);obj.hpBg.Size=UDim2.fromOffset(3,height);obj.hpBg.Visible=C.health
     local pct=math.clamp(h.Health/math.max(1,h.MaxHealth),0,1);obj.hp.Size=UDim2.new(1,0,pct,0);obj.hp.Position=UDim2.new(0,0,1-pct,0);obj.hp.BackgroundColor3=Color3.fromRGB(255*(1-pct),255*pct,65)
     obj.dist.Position=UDim2.fromOffset(x-25,y+height+3);obj.dist.Size=UDim2.fromOffset(width+50,15);obj.dist.Text=math.floor(dist)..' studs';obj.dist.Visible=C.distance
     obj.highlight.Adornee=ch;obj.highlight.Enabled=C.chams;obj.highlight.FillColor=C.chamColor;obj.highlight.OutlineColor=C.chamColor
     if C.awareness then
      local dir=head.CFrame.LookVector;local toMe=(myRoot.Position-head.Position).Unit;local dot=dir:Dot(toMe)
      local status=dot>.94 and 'LOCKING' or dot>.72 and 'LOOKING' or ''
      obj.look.Text=status;obj.look.TextColor3=status=='LOCKING' and Color3.fromRGB(255,75,80) or Color3.fromRGB(255,210,70);obj.look.Position=UDim2.fromOffset(x-28,y+height+17);obj.look.Size=UDim2.fromOffset(width+56,15);obj.look.Visible=status~=''
     end
     if obj.tracer then obj.tracer.Visible=C.tracers;if C.tracers then drawLine(obj.tracer,Vector2.new(cam.ViewportSize.X/2,cam.ViewportSize.Y),Vector2.new(pt.X,bottom.Y),C.tracerColor)end end
     if obj.gaze then local a=cam:WorldToViewportPoint(head.Position);local b=cam:WorldToViewportPoint(head.Position+head.CFrame.LookVector*8);obj.gaze.Visible=C.look;if C.look then drawLine(obj.gaze,Vector2.new(a.X,a.Y),Vector2.new(b.X,b.Y),C.color)end end
     if obj.bones then
      local pairsR15={{'Head','UpperTorso'},{'UpperTorso','LowerTorso'},{'UpperTorso','LeftUpperArm'},{'LeftUpperArm','LeftLowerArm'},{'UpperTorso','RightUpperArm'},{'RightUpperArm','RightLowerArm'},{'LowerTorso','LeftUpperLeg'},{'LowerTorso','RightUpperLeg'}}
      local pairsR6={{'Head','Torso'},{'Torso','Left Arm'},{'Torso','Right Arm'},{'Torso','Left Leg'},{'Torso','Right Leg'}}
      local joints=h.RigType==Enum.HumanoidRigType.R15 and pairsR15 or pairsR6
      for i,line in ipairs(obj.bones)do local j=joints[i];local a=j and ch:FindFirstChild(j[1]);local b=j and ch:FindFirstChild(j[2]);line.Visible=C.skeleton and a~=nil and b~=nil and (not C.smartEsp or dist<500);if line.Visible then local ap=cam:WorldToViewportPoint(a.Position);local bp=cam:WorldToViewportPoint(b.Position);drawLine(line,Vector2.new(ap.X,ap.Y),Vector2.new(bp.X,bp.Y),C.skeletonColor) end end
     end
    end
   end
  end
 end
end
local function updateRadar()
 radarFrame.Visible=C.radar;for _,d in ipairs(radarDots)do d:Destroy()end;table.clear(radarDots)
 if not C.radar then return end
 local _,_,myRoot=char();if not myRoot then return end
 for _,p in ipairs(P:GetPlayers())do if isEnemy(p,C.teamCheck) and p.Character then local r=p.Character:FindFirstChild('HumanoidRootPart');if r then local delta=myRoot.CFrame:VectorToObjectSpace(r.Position-myRoot.Position);local range=math.max(1,C.espRange);local x=math.clamp(delta.X/range*62,-61,61);local y=math.clamp(delta.Z/range*62,-61,61);local dot=mk('Frame',radarFrame,{Size=UDim2.fromOffset(5,5),Position=UDim2.new(.5,x-2,.5,y-2),BackgroundColor3=C.boxColor});corner(dot,5);table.insert(radarDots,dot)end end end
end
local arrows={}
local function updateArrows()
 for _,a in ipairs(arrows)do a:Destroy()end;table.clear(arrows)
 if not C.arrows then return end
 local _,_,myRoot=char();if not myRoot then return end
 for _,p in ipairs(P:GetPlayers())do if isEnemy(p,C.teamCheck) and p.Character then local r=p.Character:FindFirstChild('HumanoidRootPart');if r and (r.Position-myRoot.Position).Magnitude<=C.espRange then local pos,on=cam:WorldToViewportPoint(r.Position);if not on then local v=Vector2.new(pos.X,pos.Y)-cam.ViewportSize/2;if v.Magnitude>0 then local unit=v.Unit;local x=math.clamp(cam.ViewportSize.X/2+unit.X*cam.ViewportSize.X*.42,20,cam.ViewportSize.X-20);local y=math.clamp(cam.ViewportSize.Y/2+unit.Y*cam.ViewportSize.Y*.4,20,cam.ViewportSize.Y-20);local a=text(overlay,'▲',17,C.boxColor,true);a.Size=UDim2.fromOffset(24,24);a.Position=UDim2.fromOffset(x-12,y-12);a.Rotation=math.deg(math.atan2(unit.Y,unit.X))+90;table.insert(arrows,a)end end end end end
end
local function updateTargetInfo()
 targetLabel.Visible=C.targetInfo
 if not C.targetInfo then return end
 local target=findTarget(C.rage);if target then local p=P:GetPlayerFromCharacter(target.Parent);local h=target.Parent:FindFirstChildOfClass('Humanoid');local _,_,r=char();targetLabel.Text=(p and p.DisplayName or 'Target')..'  |  '..math.floor(h and h.Health or 0)..' HP  |  '..(r and math.floor((target.Position-r.Position).Magnitude) or 0)..' studs' else targetLabel.Text='SEM ALVO' end
end
local function updateQuick()quick.Visible=C.quickbar;for k,b in pairs(quickButtons)do if k~='panic' then b.BackgroundColor3=C[k] and Color3.fromRGB(20,95,145) or Color3.fromRGB(30,43,60)end end end
local function handleKey(i,processed)
 if i.UserInputType~=Enum.UserInputType.Keyboard then return end
 if i.KeyCode==Enum.KeyCode.RightShift then root.Visible=not root.Visible;return end
 if processed or UIS:GetFocusedTextBox() then return end
 for k,v in pairs(C.binds)do if v==i.KeyCode.Name then if k=='panic' then stopAll()elseif k=='quickbar' then toggle('quickbar',not C.quickbar)else toggle(k,not C[k])end end end
end
connect(UIS.InputBegan,handleKey)
connect(UIS.JumpRequest,function()if C.jump then local _,h=char();if h then h:ChangeState(Enum.HumanoidStateType.Jumping)end end end)
local dragStart,frameStart
connect(header.InputBegan,function(i)if i.UserInputType==Enum.UserInputType.Touch or i.UserInputType==Enum.UserInputType.MouseButton1 then dragActive=true;dragStart=i.Position;frameStart=root.Position end end)
connect(UIS.InputChanged,function(i)if dragActive and (i.UserInputType==Enum.UserInputType.Touch or i.UserInputType==Enum.UserInputType.MouseMovement)then local d=i.Position-dragStart;root.Position=UDim2.new(frameStart.X.Scale,frameStart.X.Offset+d.X,frameStart.Y.Scale,frameStart.Y.Offset+d.Y)end end)
connect(UIS.InputEnded,function(i)if i.UserInputType==Enum.UserInputType.Touch or i.UserInputType==Enum.UserInputType.MouseButton1 then dragActive=false end end)
local tickCounter=0;local radarTick=0;local movementTick=0;local lightingTick=0
connect(RS.Heartbeat,function(dt)
 if dead then return end
 pcall(updateOre,dt)
 local ch,h,r=char()
 if h and r then
  if C.speed then h.WalkSpeed=C.speedValue end
  if C.jumpPower then h.UseJumpPower=true;h.JumpPower=C.jumpValue end
  if (C.noclip or C.fly) and movementTick>=.12 then movementTick=0;for _,part in ipairs(ch:GetDescendants())do if part:IsA('BasePart')then if noclipSaved[part]==nil then noclipSaved[part]=part.CanCollide end;part.CanCollide=false end end elseif next(noclipSaved) then setNoclip(false)end
  if C.fly then
   h.PlatformStand=true;local dir=h.MoveDirection;local vertical=(flyUp and 1 or 0)-(flyDown and 1 or 0)
   if UIS:IsKeyDown(Enum.KeyCode.Space)then vertical=1 end;if UIS:IsKeyDown(Enum.KeyCode.LeftControl)then vertical=-1 end
   r.AssemblyLinearVelocity=(dir+Vector3.new(0,vertical,0))*C.flySpeed
  elseif h.PlatformStand then h.PlatformStand=false end
 end
 if C.fullbright and lightingTick>=.5 then lightingTick=0;Lighting.Brightness=3;Lighting.ClockTime=14;Lighting.GlobalShadows=false;Lighting.Ambient=Color3.new(1,1,1);Lighting.OutdoorAmbient=Color3.new(1,1,1)end
 if C.performance then Lighting.GlobalShadows=false end
 frameCount=frameCount+1;if os.clock()-fpsTime>=1 then fps=math.floor(frameCount/(os.clock()-fpsTime));frameCount=0;fpsTime=os.clock()end
 fpsLabel.Visible=C.fps;fpsLabel.Text='FPS: '..fps
 tickCounter=tickCounter+dt;radarTick=radarTick+dt;movementTick=movementTick+dt;lightingTick=lightingTick+dt
 if tickCounter>=(C.performance and .16 or .045) then tickCounter=0;if C.esp then pcall(updateESP)else for _,o in pairs(espObjects)do hideESP(o)end end end
 if radarTick>=.3 then radarTick=0;if C.radar then pcall(updateRadar)else radarFrame.Visible=false end;if C.arrows then pcall(updateArrows)end;if C.targetInfo then pcall(updateTargetInfo)else targetLabel.Visible=false end;updateQuick()end
end)
local aimCache=nil;local aimClock=0;local aimToggle=false
connect(UIS.InputBegan,function(i,gp)if not gp and i.UserInputType==Enum.UserInputType.MouseButton2 and C.aimMode=='Alternar' then aimToggle=not aimToggle end end)
connect(RS.RenderStepped,function(dt)
 if dead then return end
 cam=workspace.CurrentCamera or cam
 local rage=C.rage;local legit=C.legit
 local active=C.aimMode=='Sempre ativo' or (C.aimMode=='Alternar' and aimToggle) or (C.aimMode=='Segurar' and UIS:IsMouseButtonPressed(Enum.UserInputType.MouseButton2)) or C.mobileAim
 if (rage or legit) and active then
  aimClock=aimClock+dt
  if aimClock>=.12 or not aimCache or not aimCache.Parent then aimClock=0;aimCache=findTarget(rage)end
  local part=aimCache
  if part then
   local aimPos=part.Position
   if C.prediction then aimPos=aimPos+part.AssemblyLinearVelocity*C.predictionTime end
   local desired=CFrame.lookAt(cam.CFrame.Position,aimPos)
   cam.CFrame=rage and desired or cam.CFrame:Lerp(desired,math.clamp(dt*C.legitSmooth,0,1))
  end
 else aimCache=nil end
end)
connect(P.PlayerRemoving,function(p)local o=espObjects[p];if o then hideESP(o);for _,v in pairs(o)do if typeof(v)=='Instance' then v:Destroy()end end;espObjects[p]=nil end end)
_G.NeroV1Unload=function()
 if dead then return end;dead=true;stopAll();clearOre();for _,c in ipairs(connections)do pcall(function()c:Disconnect()end)end
 for _,d in ipairs(drawings)do pcall(function()d:Remove()end)end
 for _,o in pairs(espObjects)do for _,v in pairs(o)do if typeof(v)=='Instance' then pcall(function()v:Destroy()end)end end end
 pcall(function()local _,h=char();if h then h.PlatformStand=false;h.WalkSpeed=16;h.JumpPower=50 end end)
 gui:Destroy();_G.NeroV1Unload=nil
end
render('Inicio');updateFlyButtons();notify('PRONTO'),'')
 if name=='iron' or name=='iron ore' or name=='ori' or name=='ore iron' then return 'iron' end
 if name=='sulfur' or name=='sulfur ori' or name=='sulfur ore' or name=='sulphur' then return 'sulfur' end
 if name=='stone' or name=='stone ore' then return 'stone' end
 return nil
end
local function orePart(o)
 if o:IsA('BasePart') then return o end
 if o:IsA('Model') then return o.PrimaryPart or o:FindFirstChildWhichIsA('BasePart',true) end
 return nil
end
local function clearOre()
 for obj,entry in pairs(oreObjects) do
  if entry.gui then pcall(function()entry.gui:Destroy()end) end
  oreObjects[obj]=nil
 end
end
local oreElapsed=0
local function updateOre(dt)
 oreElapsed=oreElapsed+dt
 if not C.oreMarkers then
  if next(oreObjects) then clearOre() end
  return
 end
 if oreElapsed<2.5 then return end
 oreElapsed=0
 local root=me.Character and me.Character:FindFirstChild('HumanoidRootPart')
 if not root then return end
 for obj,entry in pairs(oreObjects) do
  local part=orePart(obj)
  local enabled=(entry.kind=='iron' and C.oreIron) or (entry.kind=='sulfur' and C.oreSulfur) or (entry.kind=='stone' and C.oreStone)
  if not obj.Parent or not part or not enabled or (part.Position-root.Position).Magnitude>C.oreRange then
   if entry.gui then entry.gui:Destroy() end
   oreObjects[obj]=nil
  else
   entry.label.Text=string.format('%s | %d studs',entry.kind=='iron' and 'FERRO' or entry.kind=='sulfur' and 'ENXOFRE' or 'PEDRA',math.floor((part.Position-root.Position).Magnitude))
  end
 end
 local count=0
 for _ in pairs(oreObjects) do count=count+1 end
 if count>=120 then return end
 local checked=0
 for _,obj in ipairs(workspace:GetDescendants()) do
  checked=checked+1
  if checked%700==0 then task.wait() end
  if not C.oreMarkers or dead then return end
  if (obj:IsA('Model') or obj:IsA('BasePart')) and not oreObjects[obj] then
   local kind=oreKind(obj.Name)
   local enabled=(kind=='iron' and C.oreIron) or (kind=='sulfur' and C.oreSulfur) or (kind=='stone' and C.oreStone)
   if enabled then
    -- Evita duplicar marcadores de pecas internas de um modelo de minerio.
    local ancestor=obj.Parent;local nested=false
    while ancestor and ancestor~=workspace do
     if oreKind(ancestor.Name) then nested=true;break end
     ancestor=ancestor.Parent
    end
    local part=orePart(obj)
    if not nested and part and (part.Position-root.Position).Magnitude<=C.oreRange then
     local bill=Instance.new('BillboardGui')
     bill.Name='NeroOreESP';bill.Adornee=part;bill.AlwaysOnTop=true
     bill.Size=UDim2.fromOffset(150,34);bill.StudsOffsetWorldSpace=Vector3.new(0,3,0)
     bill.Parent=gui
     local label=Instance.new('TextLabel')
     label.Size=UDim2.fromScale(1,1);label.BackgroundTransparency=.3
     label.BackgroundColor3=Color3.fromRGB(12,17,25)
     label.TextColor3=oreColors[kind];label.Font=Enum.Font.GothamBold
     label.TextSize=13;label.TextStrokeTransparency=.3;label.Parent=bill
     oreObjects[obj]={gui=bill,label=label,kind=kind}
     label.Text=string.format('%s | %d studs',kind=='iron' and 'FERRO' or kind=='sulfur' and 'ENXOFRE' or 'PEDRA',math.floor((part.Position-root.Position).Magnitude))
     count=count+1
     if count>=120 then break end
    end
   end
  end
 end
end
local function render(tab)
 selectedTab=tab;clearRows();section(tab:upper())
 if tab=='Player' then
  check('WalkSpeed','speed');slider('Velocidade','speedValue',16,200,1)
  check('Infinite Jump','jump');check('JumpPower personalizado','jumpPower');slider('Forca do pulo','jumpValue',50,200,5)
  check('Gravidade personalizada','gravity');slider('Gravidade','gravityValue',0,196.2,5)
  check('Fly','fly');slider('Velocidade do Fly','flySpeed',10,150,5);check('NoClip (colisao local)','noclip')
  action('Fly + NoClip: ativar/desativar juntos',function()local v=not C.fly;toggle('fly',v);toggle('noclip',v)end)
  check('Auto Sprint','autoSprint');slider('Velocidade Sprint','sprintSpeed',16,60,2);check('Bunny Hop','bunnyHop')
  for _,n in ipairs({'Auto Crouch','Quick Weapon Switch','Aim Stabilizer','Limitador de Rajada','Contador de Municao'})do unavailable(n)end
  slider('Sensibilidade sniper (FOV local)','sniperFov',30,90,5)
 elseif tab=='Legitbot' then
  check('Assistencia de camera (segurar botao direito no PC)','legit');slider('FOV em pixels','legitFov',30,600,10);slider('Suavidade','legitSmooth',2,30,1);slider('Alcance em studs','legitRange',0,1500,25)
  choice('Parte do corpo','legitPart',{'Head','HumanoidRootPart'});check('Wall Check','legitWall');check('Team Check','legitTeam')
  check('Target Lock','targetLock');check('Prediction','prediction');slider('Prediction (segundos)','predictionTime',0,.35,.01)
  slider('Hit Chance (%)','hitChance',0,100,5);choice('Ativacao: direito / alternar / automatica','aimMode',{'Segurar','Alternar','Sempre ativo'});check('Ativar mira no celular','mobileAim')
  unavailable('Troca Inteligente');unavailable('Multipoint Aim');unavailable('Adaptive Aim');unavailable('Threat Priority')
 elseif tab=='Ragebot' then
  check('Camera snap (segurar botao direito no PC)','rage');slider('FOV em pixels','rageFov',30,800,10);slider('Alcance em studs','rageRange',0,1500,25)
  choice('Parte do corpo','ragePart',{'Head','HumanoidRootPart'});check('Wall Check','rageWall');check('Team Check','rageTeam')
  section('SILENT AIM');check('Silent Aim (nao universal; somente indicador)','silent');slider('Alcance Silent Aim','silentRange',0,1500,25)
  action('Sobre Silent Aim',function()notify('REQUER INTEGRACAO COM ARMAS DO JOGO')end)
  for _,n in ipairs({'Target Lock Fixo','Target Lock Inteligente','Prediction de projetil','Triggerbot','No-Recoil','Hitbox Expander','Magic Bullet','Bullet Tracking','Backtrack','Auto Wall','Wallbang Assist','Anti-Aim','Auto Dodge'})do unavailable(n)end
 elseif tab=='Players' then
  check('ESP principal','esp');check('Nomes','names');check('Vida (barra discreta)','health');check('Box ESP','boxes');check('Distancia','distance');check('Chams','chams');check('Skeleton','skeleton');check('Tracers','tracers');check('Look Direction','look');check('LOOKING / LOCKING (estimado)','awareness');check('Team Check','teamCheck');check('Visible Only','visibleOnly');slider('Distancia maxima em studs','espRange',0,1500,25);slider('Opacidade ESP','opacity',20,100,5)
  colorChoice('Cor Box','boxColor');colorChoice('Cor Chams','chamColor');colorChoice('Cor Skeleton','skeletonColor');colorChoice('Cor Tracer','tracerColor')
  check('Radar 2D','radar');check('Setas fora da tela','arrows');check('Target Info','targetInfo');check('Smart ESP','smartEsp')
  check('ESP por paredes (Chams)','chams');check('Visibility Check (somente visiveis)','visibleOnly')
  check('Alerta de proximidade','proximity');slider('Raio alerta (studs)','proximityRange',30,400,10)
  unavailable('ESP Sync automatico')
 elseif tab=='Guerra de Blocos' then
  section('INTEGRACOES ESPECIFICAS')
  choice('Perfil de arma (rotulo)','weaponProfile',{'Padrao','Sniper','Fuzil','Escopeta'})
  for _,n in ipairs({'Sniper Zeroing','Velocidade de projetil','Recuo por arma','Shot Timing Assist','Penetration Scanner','Visibilidade no helicoptero','No-Recoil por arma','Sniper Prediction'})do unavailable(n)end
 elseif tab=='DEGRADE' then
  section('INTEGRACOES ESPECIFICAS')
  for _,n in ipairs({'Visualizar Minerios','Ferro','Enxofre','Pedra','Scanner de Bases','Atravessar Portas','Move Fly'})do unavailable(n)end
 elseif tab=='Inicio' then
  section('NERO V1 COMPLETA')
  action('Abrir Legitbot',function()render('Legitbot')end)
  action('Abrir Ragebot',function()render('Ragebot')end)
  action('Abrir ESP',function()render('Players')end)
  action('Modo desempenho',function()toggle('performance',not C.performance)end)
  action('PANIC: desligar tudo',function()stopAll()end)
  section('STATUS REAL')
  unavailable('Silent Aim universal / tiros de servidor')
  unavailable('Integracoes de Guerra de Blocos e DEGRADE')
 elseif tab=='Misc' then
  check('FullBright','fullbright');slider('FOV da camera','fov',50,120,5);check('FPS na tela','fps');check('Performance Mode','performance')
  action('Restaurar iluminacao e camera',function()toggle('fullbright',false);for k,v in pairs(savedLighting)do Lighting[k]=v end;C.fov=savedFov;cam.FieldOfView=savedFov;render('Misc')end)
 elseif tab=='Settings' then
  section('INTERFACE');check('Descricoes visiveis','descriptions');slider('Escala HUD (%)','hudScale',60,150,5);slider('Opacidade HUD (%)','hudOpacity',40,100,5);slider('Escala da UI','uiScale',.7,1.2,.05);slider('Opacidade do fundo','uiOpacity',60,100,5);colorChoice('Cor principal','color');check('Quick Bar (Fly / Jump / Speed)','quickbar')
  section('ATALHOS (BACKSPACE REMOVE)');action('Mostrar / esconder: RightShift (fixo)',function()notify('RIGHTSHIFT')end)
  for _,item in ipairs({{'Fly','fly'},{'Infinite Jump','jump'},{'WalkSpeed','speed'},{'NoClip','noclip'},{'Legitbot','legit'},{'Ragebot','rage'},{'ESP','esp'},{'Panic','panic'},{'Quick Bar','quickbar'}})do keybind(item[1],item[2])end
  section('PERFIS');action('Salvar configuracao',save);action('Carregar configuracao',function()load();render('Settings')end)
  action('Restaurar padroes',function()stopAll();for k,v in pairs(defaults)do C[k]=v end;C.binds={};render('Settings')end)
  action('PANIC: desligar funcoes',function()stopAll();render('Settings')end)
  action('UNLOAD: remover painel',function()_G.NeroV1Unload()end)
 end
end
for _,tab in ipairs({'Inicio','Player','Legitbot','Ragebot','Players','Guerra de Blocos','DEGRADE','Misc','Settings'})do
 local b=button(tabs,tab,function()render(tab)end);b.Size=UDim2.fromOffset(91,30)
end
local quickButtons={}
for _,it in ipairs({{'FLY','fly'},{'JUMP','jump'},{'SPEED','speed'},{'ESP','esp'},{'PANIC','panic'}})do
 local b=button(quick,it[1],function()if it[2]=='panic' then stopAll() else toggle(it[2],not C[it[2]])end end);b.Size=UDim2.fromOffset(63,30);quickButtons[it[2]]=b
end
local function isEnemy(p,teamCheck) return p~=me and (not teamCheck or not me.Team or p.Team~=me.Team) end
local function visible(part,targetChar)
 local ch=me.Character;if not ch then return false end
 local params=RaycastParams.new();params.FilterType=Enum.RaycastFilterType.Exclude;params.FilterDescendantsInstances={ch,cam};params.IgnoreWater=true
 local origin=cam.CFrame.Position;local result=workspace:Raycast(origin,part.Position-origin,params)
 return not result or result.Instance:IsDescendantOf(targetChar)
end
local function findTarget(rage)
 local _,_,rootPart=char();if not rootPart then return nil end
 local best,bestDist=nil,math.huge;local maxRange=rage and C.rageRange or C.legitRange;local fov=rage and C.rageFov or C.legitFov;local partName=rage and C.ragePart or C.legitPart;local team=rage and C.rageTeam or C.legitTeam;local wall=rage and C.rageWall or C.legitWall
 for _,p in ipairs(P:GetPlayers())do
  if isEnemy(p,team) and p.Character then local h=p.Character:FindFirstChildOfClass('Humanoid');local part=p.Character:FindFirstChild(partName)
   if h and h.Health>0 and part and (part.Position-rootPart.Position).Magnitude<=maxRange then
    local pt,on=cam:WorldToViewportPoint(part.Position);local delta=(Vector2.new(pt.X,pt.Y)-cam.ViewportSize/2).Magnitude
    if on and delta<fov and delta<bestDist and (not wall or visible(part,p.Character))then best=part;bestDist=delta end
   end
  end
 end
 return best
end
local function newDraw(class,props)
 local o=Drawing.new(class);for k,v in pairs(props)do o[k]=v end;table.insert(drawings,o);return o
end
local drawingAvailable=type(Drawing)=='table' and type(Drawing.new)=='function'
local espObjects={};local radarDots={};local overlay=mk('Frame',gui,{Size=UDim2.fromScale(1,1),BackgroundTransparency=1,Active=false})
local fpsLabel=text(gui,'FPS: --',13,C.color,true);fpsLabel.Position=UDim2.fromOffset(12,45);fpsLabel.Size=UDim2.fromOffset(120,22)
local targetLabel=text(gui,'',12,C.color,true);targetLabel.Position=UDim2.new(.5,-110,0,16);targetLabel.Size=UDim2.fromOffset(220,26);targetLabel.TextXAlignment=Enum.TextXAlignment.Center
local radarFrame=mk('Frame',gui,{Size=UDim2.fromOffset(135,135),Position=UDim2.new(1,-148,0,65),BackgroundColor3=Color3.fromRGB(12,20,32),BackgroundTransparency=.15});corner(radarFrame,70);stroke(radarFrame,C.color)
local radarCenter=mk('Frame',radarFrame,{Size=UDim2.fromOffset(5,5),Position=UDim2.new(.5,-2,.5,-2),BackgroundColor3=Color3.fromRGB(70,255,150)});corner(radarCenter,5)
local function getESP(p)
 if espObjects[p] then return espObjects[p] end
 local obj={}
 obj.box=mk('Frame',overlay,{BackgroundTransparency=1,BorderSizePixel=0});stroke(obj.box,C.boxColor,1)
 obj.name=text(overlay,'',11,Color3.new(1,1,1),true);obj.name.TextXAlignment=Enum.TextXAlignment.Center
 obj.hpBg=mk('Frame',overlay,{BackgroundColor3=Color3.fromRGB(70,25,25),BorderSizePixel=0});obj.hp=mk('Frame',obj.hpBg,{BackgroundColor3=Color3.fromRGB(65,225,95),BorderSizePixel=0})
 obj.dist=text(overlay,'',10,Color3.fromRGB(210,220,235));obj.dist.TextXAlignment=Enum.TextXAlignment.Center
 obj.look=text(overlay,'',10,Color3.fromRGB(255,200,60),true);obj.look.TextXAlignment=Enum.TextXAlignment.Center
 obj.highlight=mk('Highlight',gui,{Enabled=false,FillTransparency=.55,OutlineTransparency=0,DepthMode=Enum.HighlightDepthMode.AlwaysOnTop,FillColor=C.chamColor,OutlineColor=C.chamColor})
 -- Tracers e skeleton usam GUI nativa: funciona mesmo sem Drawing API.
 obj.tracer=mk('Frame',overlay,{BorderSizePixel=0,BackgroundColor3=C.tracerColor,Visible=false,AnchorPoint=Vector2.new(0,.5)})
 obj.gaze=mk('Frame',overlay,{BorderSizePixel=0,BackgroundColor3=C.color,Visible=false,AnchorPoint=Vector2.new(0,.5)})
 obj.bones={}
 for i=1,8 do obj.bones[i]=mk('Frame',overlay,{BorderSizePixel=0,BackgroundColor3=C.skeletonColor,Visible=false,AnchorPoint=Vector2.new(0,.5)})end
 espObjects[p]=obj;return obj
end
local function drawLine(frame,a,b,col)
 local delta=b-a;local len=delta.Magnitude
 frame.Visible=len>1
 if len<=1 then return end
 frame.Position=UDim2.fromOffset(a.X,a.Y)
 frame.Size=UDim2.fromOffset(len,2)
 frame.Rotation=math.deg(math.atan2(delta.Y,delta.X))
 frame.BackgroundColor3=col
end
local function hideESP(obj)
 for _,k in ipairs({'box','name','hpBg','dist','look'})do obj[k].Visible=false end;obj.highlight.Enabled=false
 if obj.tracer then obj.tracer.Visible=false end;if obj.gaze then obj.gaze.Visible=false end;if obj.bones then for _,v in ipairs(obj.bones)do v.Visible=false end end
end
local function updateESP()
 local _,_,myRoot=char();if not myRoot then return end
 local count=0
 for _,p in ipairs(P:GetPlayers())do
  if p~=me then
   local obj=getESP(p);hideESP(obj)
   local ch=p.Character;local h=ch and ch:FindFirstChildOfClass('Humanoid');local rootPart=ch and ch:FindFirstChild('HumanoidRootPart');local head=ch and ch:FindFirstChild('Head')
   if C.esp and isEnemy(p,C.teamCheck) and h and h.Health>0 and rootPart and head then
    local dist=(rootPart.Position-myRoot.Position).Magnitude;local pt,on=cam:WorldToViewportPoint(rootPart.Position)
    if dist<=C.espRange and on and (not C.visibleOnly or visible(head,ch))then
     count=count+1;local top=cam:WorldToViewportPoint(head.Position+Vector3.new(0,1.1,0));local bottom=cam:WorldToViewportPoint(rootPart.Position-Vector3.new(0,3.1,0));local height=math.clamp(math.abs(bottom.Y-top.Y),12,500);local width=height*.52;local x=pt.X-width/2;local y=top.Y
     obj.box.Position=UDim2.fromOffset(x,y);obj.box.Size=UDim2.fromOffset(width,height);obj.box.Visible=C.boxes;obj.box.UIStroke.Color=C.boxColor;obj.box.UIStroke.Transparency=1-C.opacity/100
     obj.name.Position=UDim2.fromOffset(x-25,y-18);obj.name.Size=UDim2.fromOffset(width+50,16);obj.name.Text=p.DisplayName;obj.name.Visible=C.names
     obj.hpBg.Position=UDim2.fromOffset(x-7,y);obj.hpBg.Size=UDim2.fromOffset(3,height);obj.hpBg.Visible=C.health
     local pct=math.clamp(h.Health/math.max(1,h.MaxHealth),0,1);obj.hp.Size=UDim2.new(1,0,pct,0);obj.hp.Position=UDim2.new(0,0,1-pct,0);obj.hp.BackgroundColor3=Color3.fromRGB(255*(1-pct),255*pct,65)
     obj.dist.Position=UDim2.fromOffset(x-25,y+height+3);obj.dist.Size=UDim2.fromOffset(width+50,15);obj.dist.Text=math.floor(dist)..' studs';obj.dist.Visible=C.distance
     obj.highlight.Adornee=ch;obj.highlight.Enabled=C.chams;obj.highlight.FillColor=C.chamColor;obj.highlight.OutlineColor=C.chamColor
     if C.awareness then
      local dir=head.CFrame.LookVector;local toMe=(myRoot.Position-head.Position).Unit;local dot=dir:Dot(toMe)
      local status=dot>.94 and 'LOCKING' or dot>.72 and 'LOOKING' or ''
      obj.look.Text=status;obj.look.TextColor3=status=='LOCKING' and Color3.fromRGB(255,75,80) or Color3.fromRGB(255,210,70);obj.look.Position=UDim2.fromOffset(x-28,y+height+17);obj.look.Size=UDim2.fromOffset(width+56,15);obj.look.Visible=status~=''
     end
     if obj.tracer then obj.tracer.Visible=C.tracers;if C.tracers then drawLine(obj.tracer,Vector2.new(cam.ViewportSize.X/2,cam.ViewportSize.Y),Vector2.new(pt.X,bottom.Y),C.tracerColor)end end
     if obj.gaze then local a=cam:WorldToViewportPoint(head.Position);local b=cam:WorldToViewportPoint(head.Position+head.CFrame.LookVector*8);obj.gaze.Visible=C.look;if C.look then drawLine(obj.gaze,Vector2.new(a.X,a.Y),Vector2.new(b.X,b.Y),C.color)end end
     if obj.bones then
      local pairsR15={{'Head','UpperTorso'},{'UpperTorso','LowerTorso'},{'UpperTorso','LeftUpperArm'},{'LeftUpperArm','LeftLowerArm'},{'UpperTorso','RightUpperArm'},{'RightUpperArm','RightLowerArm'},{'LowerTorso','LeftUpperLeg'},{'LowerTorso','RightUpperLeg'}}
      local pairsR6={{'Head','Torso'},{'Torso','Left Arm'},{'Torso','Right Arm'},{'Torso','Left Leg'},{'Torso','Right Leg'}}
      local joints=h.RigType==Enum.HumanoidRigType.R15 and pairsR15 or pairsR6
      for i,line in ipairs(obj.bones)do local j=joints[i];local a=j and ch:FindFirstChild(j[1]);local b=j and ch:FindFirstChild(j[2]);line.Visible=C.skeleton and a~=nil and b~=nil and (not C.smartEsp or dist<500);if line.Visible then local ap=cam:WorldToViewportPoint(a.Position);local bp=cam:WorldToViewportPoint(b.Position);drawLine(line,Vector2.new(ap.X,ap.Y),Vector2.new(bp.X,bp.Y),C.skeletonColor) end end
     end
    end
   end
  end
 end
end
local function updateRadar()
 radarFrame.Visible=C.radar;for _,d in ipairs(radarDots)do d:Destroy()end;table.clear(radarDots)
 if not C.radar then return end
 local _,_,myRoot=char();if not myRoot then return end
 for _,p in ipairs(P:GetPlayers())do if isEnemy(p,C.teamCheck) and p.Character then local r=p.Character:FindFirstChild('HumanoidRootPart');if r then local delta=myRoot.CFrame:VectorToObjectSpace(r.Position-myRoot.Position);local range=math.max(1,C.espRange);local x=math.clamp(delta.X/range*62,-61,61);local y=math.clamp(delta.Z/range*62,-61,61);local dot=mk('Frame',radarFrame,{Size=UDim2.fromOffset(5,5),Position=UDim2.new(.5,x-2,.5,y-2),BackgroundColor3=C.boxColor});corner(dot,5);table.insert(radarDots,dot)end end end
end
local arrows={}
local function updateArrows()
 for _,a in ipairs(arrows)do a:Destroy()end;table.clear(arrows)
 if not C.arrows then return end
 local _,_,myRoot=char();if not myRoot then return end
 for _,p in ipairs(P:GetPlayers())do if isEnemy(p,C.teamCheck) and p.Character then local r=p.Character:FindFirstChild('HumanoidRootPart');if r and (r.Position-myRoot.Position).Magnitude<=C.espRange then local pos,on=cam:WorldToViewportPoint(r.Position);if not on then local v=Vector2.new(pos.X,pos.Y)-cam.ViewportSize/2;if v.Magnitude>0 then local unit=v.Unit;local x=math.clamp(cam.ViewportSize.X/2+unit.X*cam.ViewportSize.X*.42,20,cam.ViewportSize.X-20);local y=math.clamp(cam.ViewportSize.Y/2+unit.Y*cam.ViewportSize.Y*.4,20,cam.ViewportSize.Y-20);local a=text(overlay,'▲',17,C.boxColor,true);a.Size=UDim2.fromOffset(24,24);a.Position=UDim2.fromOffset(x-12,y-12);a.Rotation=math.deg(math.atan2(unit.Y,unit.X))+90;table.insert(arrows,a)end end end end end
end
local function updateTargetInfo()
 targetLabel.Visible=C.targetInfo
 if not C.targetInfo then return end
 local target=findTarget(C.rage);if target then local p=P:GetPlayerFromCharacter(target.Parent);local h=target.Parent:FindFirstChildOfClass('Humanoid');local _,_,r=char();targetLabel.Text=(p and p.DisplayName or 'Target')..'  |  '..math.floor(h and h.Health or 0)..' HP  |  '..(r and math.floor((target.Position-r.Position).Magnitude) or 0)..' studs' else targetLabel.Text='SEM ALVO' end
end
local function updateQuick()quick.Visible=C.quickbar;for k,b in pairs(quickButtons)do if k~='panic' then b.BackgroundColor3=C[k] and Color3.fromRGB(20,95,145) or Color3.fromRGB(30,43,60)end end end
local function handleKey(i,processed)
 if i.UserInputType~=Enum.UserInputType.Keyboard then return end
 if i.KeyCode==Enum.KeyCode.RightShift then root.Visible=not root.Visible;return end
 if processed or UIS:GetFocusedTextBox() then return end
 for k,v in pairs(C.binds)do if v==i.KeyCode.Name then if k=='panic' then stopAll()elseif k=='quickbar' then toggle('quickbar',not C.quickbar)else toggle(k,not C[k])end end end
end
connect(UIS.InputBegan,handleKey)
connect(UIS.JumpRequest,function()if C.jump then local _,h=char();if h then h:ChangeState(Enum.HumanoidStateType.Jumping)end end end)
local dragStart,frameStart
connect(header.InputBegan,function(i)if i.UserInputType==Enum.UserInputType.Touch or i.UserInputType==Enum.UserInputType.MouseButton1 then dragActive=true;dragStart=i.Position;frameStart=root.Position end end)
connect(UIS.InputChanged,function(i)if dragActive and (i.UserInputType==Enum.UserInputType.Touch or i.UserInputType==Enum.UserInputType.MouseMovement)then local d=i.Position-dragStart;root.Position=UDim2.new(frameStart.X.Scale,frameStart.X.Offset+d.X,frameStart.Y.Scale,frameStart.Y.Offset+d.Y)end end)
connect(UIS.InputEnded,function(i)if i.UserInputType==Enum.UserInputType.Touch or i.UserInputType==Enum.UserInputType.MouseButton1 then dragActive=false end end)
local tickCounter=0;local radarTick=0;local movementTick=0;local lightingTick=0
connect(RS.Heartbeat,function(dt)
 if dead then return end
 local ch,h,r=char()
 if h and r then
  if C.speed then h.WalkSpeed=C.speedValue end
  if C.jumpPower then h.UseJumpPower=true;h.JumpPower=C.jumpValue end
  if (C.noclip or C.fly) and movementTick>=.12 then movementTick=0;for _,part in ipairs(ch:GetDescendants())do if part:IsA('BasePart')then if noclipSaved[part]==nil then noclipSaved[part]=part.CanCollide end;part.CanCollide=false end end elseif next(noclipSaved) then setNoclip(false)end
  if C.fly then
   h.PlatformStand=true;local dir=h.MoveDirection;local vertical=(flyUp and 1 or 0)-(flyDown and 1 or 0)
   if UIS:IsKeyDown(Enum.KeyCode.Space)then vertical=1 end;if UIS:IsKeyDown(Enum.KeyCode.LeftControl)then vertical=-1 end
   r.AssemblyLinearVelocity=(dir+Vector3.new(0,vertical,0))*C.flySpeed
  elseif h.PlatformStand then h.PlatformStand=false end
 end
 if C.fullbright and lightingTick>=.5 then lightingTick=0;Lighting.Brightness=3;Lighting.ClockTime=14;Lighting.GlobalShadows=false;Lighting.Ambient=Color3.new(1,1,1);Lighting.OutdoorAmbient=Color3.new(1,1,1)end
 if C.performance then Lighting.GlobalShadows=false end
 frameCount=frameCount+1;if os.clock()-fpsTime>=1 then fps=math.floor(frameCount/(os.clock()-fpsTime));frameCount=0;fpsTime=os.clock()end
 fpsLabel.Visible=C.fps;fpsLabel.Text='FPS: '..fps
 tickCounter=tickCounter+dt;radarTick=radarTick+dt;movementTick=movementTick+dt;lightingTick=lightingTick+dt
 if tickCounter>=(C.performance and .16 or .045) then tickCounter=0;if C.esp then pcall(updateESP)else for _,o in pairs(espObjects)do hideESP(o)end end end
 if radarTick>=.3 then radarTick=0;if C.radar then pcall(updateRadar)else radarFrame.Visible=false end;if C.arrows then pcall(updateArrows)end;if C.targetInfo then pcall(updateTargetInfo)else targetLabel.Visible=false end;updateQuick()end
end)
local aimCache=nil;local aimClock=0;local aimToggle=false
connect(UIS.InputBegan,function(i,gp)if not gp and i.UserInputType==Enum.UserInputType.MouseButton2 and C.aimMode=='Alternar' then aimToggle=not aimToggle end end)
connect(RS.RenderStepped,function(dt)
 if dead then return end
 cam=workspace.CurrentCamera or cam
 local rage=C.rage;local legit=C.legit
 local active=C.aimMode=='Sempre ativo' or (C.aimMode=='Alternar' and aimToggle) or (C.aimMode=='Segurar' and UIS:IsMouseButtonPressed(Enum.UserInputType.MouseButton2)) or C.mobileAim
 if (rage or legit) and active then
  aimClock=aimClock+dt
  if aimClock>=.12 or not aimCache or not aimCache.Parent then aimClock=0;aimCache=findTarget(rage)end
  local part=aimCache
  if part then
   local aimPos=part.Position
   if C.prediction then aimPos=aimPos+part.AssemblyLinearVelocity*C.predictionTime end
   local desired=CFrame.lookAt(cam.CFrame.Position,aimPos)
   cam.CFrame=rage and desired or cam.CFrame:Lerp(desired,math.clamp(dt*C.legitSmooth,0,1))
  end
 else aimCache=nil end
end)
connect(P.PlayerRemoving,function(p)local o=espObjects[p];if o then hideESP(o);for _,v in pairs(o)do if typeof(v)=='Instance' then v:Destroy()end end;espObjects[p]=nil end end)
_G.NeroV1Unload=function()
 if dead then return end;dead=true;stopAll();for _,c in ipairs(connections)do pcall(function()c:Disconnect()end)end
 for _,d in ipairs(drawings)do pcall(function()d:Remove()end)end
 for _,o in pairs(espObjects)do for _,v in pairs(o)do if typeof(v)=='Instance' then pcall(function()v:Destroy()end)end end end
 pcall(function()local _,h=char();if h then h.PlatformStand=false;h.WalkSpeed=16;h.JumpPower=50 end end)
 gui:Destroy();_G.NeroV1Unload=nil
end
render('Inicio');updateFlyButtons();notify('PRONTO')