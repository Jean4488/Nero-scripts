-- Nero V1.1 | ESP de minerios compacto com Chams
-- NERO V1 | Roblox client / Arceus X | ferramentas locais
-- Nenhum bypass de anticheat ou Silent Aim universal e prometido.
if _G.NeroV1Unload then pcall(_G.NeroV1Unload) end
for _,n in ipairs({'NeroObjectScanner','NeroDegradeTools','NeroDegradeAim','NeroIntegratedDegradeControls'})do local old=game:GetService('Players').LocalPlayer:WaitForChild('PlayerGui'):FindFirstChild(n);if old then old:Destroy()end end
if _G.NeroV1Unload then pcall(_G.NeroV1Unload) end
if _G.BluePanelUnload then pcall(_G.BluePanelUnload) end
local P=game:GetService('Players'); local RS=game:GetService('RunService'); local UIS=game:GetService('UserInputService'); local Lighting=game:GetService('Lighting'); local Http=game:GetService('HttpService')
local me=P.LocalPlayer; local cam=workspace.CurrentCamera
local C={autoFarmAim=true,autoFarmGoalMode='Ilimitado',autoFarmGoalWood=1000,autoFarmGoalSulfur=1000,autoFarmGoalIron=1000,autoFarmGoalStone=1000,autoFarmTargetWood=5,autoFarmTargetSulfur=5,autoFarmTargetIron=5,autoFarmTargetStone=5,autoFarmAttackMode='Auto',autoFarmAttackInterval=.7,autoFarmSwitchTools=true,autoFarm=false,autoFarmWood=true,autoFarmSulfur=true,autoFarmIron=true,autoFarmStone=true,autoFarmRange=500,autoFarmExplore=true,autoFarmExploreRadius=160,autoFarmWalkSpeed=20,freecamSpeed=45,capsAimPoint='Centro',capsLockAim=true,wallAssist=false,showLegitFov=false,showRageFov=false,rivalHud=true,farmHotspots=false,hotspotRange=1200,espVisibleRed=true,espTracerVisibleRed=true,speed=false,speedValue=32,jump=false,jumpPower=false,jumpValue=80,gravity=false,gravityValue=196.2,fly=false,flySpeed=55,noclip=false,
 legit=false,legitFov=180,legitSmooth=12,legitRange=1500,legitPart='Head',legitWall=true,legitTeam=true,
 rage=false,rageFov=350,rageRange=1500,ragePart='Head',rageWall=true,rageTeam=true,silent=false,silentRange=1500,
 esp=true,names=true,health=true,boxes=true,distance=true,chams=false,skeleton=false,tracers=false,look=false,awareness=false,visibleOnly=false,teamCheck=true,espRange=1500,opacity=80,
 radar=false,arrows=false,targetInfo=false,smartEsp=true,fullbright=false,fov=70,fps=true,performance=false,quickbar=false,uiScale=1,uiOpacity=95,
 color=Color3.fromRGB(40,155,255),chamColor=Color3.fromRGB(255,75,90),boxColor=Color3.fromRGB(50,180,255),skeletonColor=Color3.fromRGB(160,100,255),tracerColor=Color3.fromRGB(75,225,255),
 binds={fly=nil,jump=nil,speed=nil,noclip=nil,freecam='F6',legit=nil,rage=nil,esp=nil,panic=nil,quickbar=nil}}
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
local brand=text(header,'NERO V1.3 / CLIENT',14,C.color,true);brand.Position=UDim2.fromOffset(16,11);brand.Size=UDim2.fromOffset(260,24)
local hide=button(header,'—',function() root.Visible=false end);hide.Size=UDim2.fromOffset(30,27);hide.Position=UDim2.new(1,-39,0,8)
local tabs=mk('ScrollingFrame',root,{Position=UDim2.fromOffset(12,52),Size=UDim2.new(1,-24,0,35),BackgroundTransparency=1,ScrollBarThickness=3,ScrollingDirection=Enum.ScrollingDirection.X,CanvasSize=UDim2.fromOffset(870,0)});mk('UIListLayout',tabs,{FillDirection=Enum.FillDirection.Horizontal,Padding=UDim.new(0,5)})
local content=mk('ScrollingFrame',root,{Position=UDim2.fromOffset(12,91),Size=UDim2.new(1,-24,1,-103),BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=3,AutomaticCanvasSize=Enum.AutomaticSize.Y,CanvasSize=UDim2.new()});
local layout=mk('UIListLayout',content,{Padding=UDim.new(0,7),SortOrder=Enum.SortOrder.LayoutOrder})
local quick=mk('Frame',gui,{Size=UDim2.fromOffset(415,43),Position=UDim2.new(.5,-207,1,-60),BackgroundColor3=Color3.fromRGB(15,24,37),BorderSizePixel=0});corner(quick,8);stroke(quick)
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
local function stopAll()for _,k in ipairs({'autoFarm','speed','jump','jumpPower','gravity','fly','noclip','legit','rage','silent','esp','chams','skeleton','tracers','look','awareness','radar','arrows','targetInfo','fullbright','performance','oreMarkers','wallAssist','showLegitFov','showRageFov','farmHotspots','rivalHud'})do C[k]=false end;setNoclip(false);workspace.Gravity=savedGravity;cam.FieldOfView=savedFov;for k,v in pairs(savedLighting)do Lighting[k]=v end;updateFlyButtons()end
local neroFarmSetActive=function()end
local neroFarmStatus='PARADO'
local neroFarmNavDiag='SEM FALHAS REGISTRADAS'
local neroFarmAimActive=false
local neroFarmAimWorld=nil
local neroFarmCollected={wood=0,iron=0,sulfur=0,stone=0}
local neroFarmMeasured={wood=false,iron=false,sulfur=false,stone=false}
local neroFarmTargetCount={wood=0,iron=0,sulfur=0,stone=0}
local function toggle(k,v)
 C[k]=v
 if k=='autoFarm' then neroFarmSetActive(v) end
 if C.autoFarm and v and (k=='fly' or k=='noclip' or k=='wallAssist') then C.autoFarm=false;neroFarmSetActive(false) end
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
local activeKeybindCapture=nil
local function keybind(label,key)
 local row=addRow(label,35)
 local t=text(row,label,12)
 t.Position=UDim2.fromOffset(11,8)
 t.Size=UDim2.new(.52,0,0,20)
 local b
 local waitingConn=nil
 local function closeCapture()
  if waitingConn then
   waitingConn:Disconnect()
   if activeKeybindCapture==waitingConn then activeKeybindCapture=nil end
   waitingConn=nil
  end
  if b and b.Parent then b.Text=C.binds[key] or 'SEM TECLA' end
 end
 b=button(row,'SEM TECLA',function()
  if activeKeybindCapture then activeKeybindCapture:Disconnect();activeKeybindCapture=nil end
  closeCapture()
  b.Text='PRESSIONE...'
  local conn
  conn=UIS.InputBegan:Connect(function(input)
   if input.UserInputType==Enum.UserInputType.Keyboard then
    if input.KeyCode==Enum.KeyCode.Backspace then
     C.binds[key]=nil
    else
     C.binds[key]=input.KeyCode.Name
    end
    closeCapture()
   end
  end)
  waitingConn=conn
  activeKeybindCapture=conn
  -- No Android pode nunca haver uma entrada de teclado.
  task.delay(12,function()
   if activeKeybindCapture==conn and waitingConn==conn then closeCapture()end
  end)
 end)
 b.Size=UDim2.new(.42,0,0,25)
 b.Position=UDim2.new(.56,0,0,5)
 b.Text=C.binds[key] or 'SEM TECLA'
 b.Destroying:Connect(closeCapture)
 table.insert(uiControls,function()
  if not waitingConn and b.Parent then b.Text=C.binds[key] or 'SEM TECLA' end
 end)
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

-- Marcadores de minerios: objetos ja carregados no cliente
local oreMarkers={}
local oreColors={iron=Color3.fromRGB(95,160,215),sulfur=Color3.fromRGB(255,220,55),stone=Color3.fromRGB(190,190,190)}
local function oreType(n)
 n=string.lower(n)
 if n=='metalore' then return 'iron' end
 if n=='sulfurore' then return 'sulfur' end
 if n=='stonerock' then return 'stone' end
end
local function orePart(o)
 if o:IsA('BasePart') then return o end
 if o:IsA('Model') then return o.PrimaryPart or o:FindFirstChildWhichIsA('BasePart',true) end
end
local function clearOre()
 for o,v in pairs(oreMarkers) do pcall(function()v.gui:Destroy()end);pcall(function()if v.highlight then v.highlight:Destroy() end end);oreMarkers[o]=nil end
end
local oreClock=0
local neroOreIndex=setmetatable({},{__mode='k'})
local dgEnsureIndex=function()end
local function updateOre(dt)
 oreClock=oreClock+dt
 if not C.oreMarkers then if next(oreMarkers) then clearOre() end;return end
 if oreClock<3.5 then return end
 oreClock=0
 dgEnsureIndex()
 local root=me.Character and me.Character:FindFirstChild('HumanoidRootPart')
 if not root then return end
 local count=0
 for obj,entry in pairs(oreMarkers) do
  local p=orePart(obj)
  local enabled=C['ore'..entry.kind:sub(1,1):upper()..entry.kind:sub(2)]
  if not p or not obj.Parent or not enabled or (p.Position-root.Position).Magnitude>C.oreRange then
   entry.gui:Destroy();if entry.highlight then entry.highlight:Destroy() end;oreMarkers[obj]=nil
  else
   entry.label.Text=string.format('%s | %d studs',(entry.kind=='iron' and 'METAL' or entry.kind=='stone' and 'PEDRA' or 'ENXOFRE'),math.floor((p.Position-root.Position).Magnitude))
   count=count+1
  end
 end
 if count>=100 then return end
 local n=0
 for obj in pairs(neroOreIndex)do
  n=n+1
  if n%90==0 then task.wait()end
  if dead or not C.oreMarkers then return end
  if not obj.Parent then neroOreIndex[obj]=nil
  elseif (obj:IsA('Model') or obj:IsA('BasePart')) and not oreMarkers[obj] then
   local kind=oreType(obj.Name)
   if kind and C['ore'..kind:sub(1,1):upper()..kind:sub(2)] then
    local parent=obj.Parent;local nested=false
    while parent and parent~=workspace do
     if oreType(parent.Name) then nested=true;break end
     parent=parent.Parent
    end
    local p=orePart(obj)
    if not nested and p and (p.Position-root.Position).Magnitude<=C.oreRange then
     local bill=Instance.new('BillboardGui')
     bill.Name='NeroOreESP';bill.Adornee=p;bill.AlwaysOnTop=true
     bill.Size=UDim2.fromOffset(112,25);bill.StudsOffsetWorldSpace=Vector3.new(0,3,0);bill.Parent=gui
     local label=Instance.new('TextLabel');label.Size=UDim2.fromScale(1,1)
     label.BackgroundTransparency=1;label.TextStrokeTransparency=.3;label.TextStrokeColor3=Color3.fromRGB(0,0,0)
     label.TextColor3=oreColors[kind];label.Font=Enum.Font.GothamBold;label.TextSize=11
     label.Parent=bill;label.Text=string.format('%s | %d studs',(kind=='iron' and 'METAL' or kind=='stone' and 'PEDRA' or 'ENXOFRE'),math.floor((p.Position-root.Position).Magnitude))
     local hl=Instance.new('Highlight');hl.Name='NeroOreChams';hl.Adornee=obj;hl.DepthMode=Enum.HighlightDepthMode.AlwaysOnTop;hl.FillColor=oreColors[kind];hl.OutlineColor=oreColors[kind];hl.FillTransparency=.5;hl.OutlineTransparency=.1;hl.Parent=gui
     oreMarkers[obj]={gui=bill,label=label,highlight=hl,kind=kind};count=count+1
     if count>=100 then break end
    end
   end
  end
 end
end

-- DEGRADE integrado: estado e marcadores (sem janelas extras)
local dg={boxes=false,bags=false,cabinets=false,marks=false,assist=false,auto=false,freecam=false,hitbox=false}
local dgMarkers={}
local dgHitboxes={}
local dgScanFilter=''
local dgCameraOld=nil
local dgControls=nil
local dgMenuBeforeFreecam=false
local dgHeld=false
local dgMove={}
local dgLastTarget=nil
local dgLastScan=0
local dgNames={boxes='ESP caixas pequenas e grandes',bags='ESP mochilas de mortos',cabinets='Chams gabinetes / armarios',marks='Marcas de coleta',assist='Aim Assist (segurar)',auto='Auto Aim',freecam='Camera livre visual'}
local function dgKind(o)
 local n=string.lower(o.Name)
 if n=='small wooden box' or n=='large wood box' or n=='large wooden box' then return 'boxes' end
 if n=='deathbackpack' then return 'bags' end
 if n=='toolcupboard' or n=='tool cupboard' or n=='tool_cupboard' or n=='cupboard' or n=='cabinet' or n=='storage cabinet' or n=='tool cabinet' or n=='building cupboard' or n=='gabinete' or n=='armario' then return 'cabinets' end
 if n=='chopmark' or n=='minemark' or n=='hitmark' or n=='weakspot' or n=='weakpoint' then return 'marks' end
end
local function dgPosition(o)
 if o:IsA('BasePart') then return o.Position,o end
 if o:IsA('Attachment') then return o.WorldPosition,o.Parent end
 if o:IsA('Model') then local p=o.PrimaryPart or o:FindFirstChildWhichIsA('BasePart',true);if p then return p.Position,p end end
end

-- Indice atualizado por eventos: uma leitura inicial fatiada, nunca
-- uma varredura completa do mapa repetida a cada 0.2 segundos.
local dgKnownObjects=setmetatable({},{__mode='k'})
local dgResourceParts=setmetatable({},{__mode='k'})
local dgIndexRunning=false
local dgIndexReady=false
-- Reconhece recursos carregados mesmo com nomes de modelos diferentes.
local function neroResourceKindFromInstance(obj)
 if not obj then return nil end
 local names={}
 -- Atributos explicitos identificam o tipo antes do nome generico da peca.
 for _,attr in ipairs({'ResourceType','OreType','MaterialType','GatherType'})do
  local value=obj:GetAttribute(attr)
  if type(value)=='string' then names[#names+1]=value end
 end
 names[#names+1]=obj.Name
 for _,name in ipairs(names)do
  local n=string.lower(name):gsub('[^%w]','')
  if n=='tree' or n=='woodtree' or n=='oaktree' or n=='pinetree'
     or n=='birchtree' or n=='resourcewood' or n:match('^tree%d+$') then return 'wood' end
  if n=='metalore' or n=='ironore' or n=='metalnode' or n=='ironnode'
     or n=='oremetal' or n=='oreiron' or n=='metalrock'
     or n=='ironrock' or n=='iron' or n=='metal' or n=='ferro' then return 'iron' end
  if n=='sulfurore' or n=='sulphurore' or n=='sulfurnode'
     or n=='sulphurnode' or n=='sulfurrock' or n=='sulphurrock'
     or n=='sulfur' or n=='sulphur' or n=='oresulfur'
     or n=='oresulphur' or n=='enxofre' then return 'sulfur' end
  if n=='stonerock' or n=='stoneore' or n=='stonenode' or n=='rockstone'
     or n=='orestone' or n=='resourcestone'
     or n=='stone' or n=='pedra' then return 'stone' end
 end
end
local function dgIndexPart(o)
 if not o or not o.Parent then return end
 local category=dgKind(o)
 if category then dgKnownObjects[o]=category end
 if o:IsA('Model') or o:IsA('BasePart') then
  local kind=neroResourceKindFromInstance(o)
  if kind and kind~='wood' then neroOreIndex[o]=true end
 end
 if o:IsA('BasePart') then
  local ancestor=o
  for depth=1,9 do
   if not ancestor or ancestor==workspace then break end
   if neroResourceKindFromInstance(ancestor) then
    dgResourceParts[o]=true
    break
   end
   ancestor=ancestor.Parent
  end
 end
end
connect(workspace.DescendantAdded,function(o)
 if dead then return end
 dgIndexPart(o)
end)
connect(workspace.DescendantRemoving,function(o)
 dgKnownObjects[o]=nil
 dgResourceParts[o]=nil
 neroOreIndex[o]=nil
end)
dgEnsureIndex=function()
 if dead or dgIndexReady or dgIndexRunning then return end
 dgIndexRunning=true
 task.spawn(function()
  local ok,err=pcall(function()
   -- Iteracao incremental em profundidade: nao materializa o mapa inteiro.
   -- DescendantAdded continua cobrindo recursos carregados depois.
   local stack=workspace:GetChildren()
   local done=0
   while #stack>0 do
    if dead then return end
    local o=table.remove(stack)
    if o and o.Parent then
     dgIndexPart(o)
     local children=o:GetChildren()
     for i=1,#children do stack[#stack+1]=children[i] end
    end
    done=done+1
    if done%100==0 then task.wait() end
   end
   dgIndexReady=true
  end)
  dgIndexRunning=false
  if not ok then warn('Nero indice de objetos: '..tostring(err))end
 end)
end
local function dgClear(o)
 local m=dgMarkers[o]
 if m then for _,v in ipairs(m)do pcall(function()v:Destroy()end)end;dgMarkers[o]=nil end
end
-- Freecam verdadeiro: somente a camera se desloca. O personagem nao e movido.
-- WASD desloca relativamente a visao, Space sobe, Ctrl/C desce, Shift acelera.
-- No PC, basta mexer o mouse. No celular, arrastar a tela muda a direcao.
local dgFreeCamStep='NeroV14Freecam'
local dgFreeCamPosition=nil
local dgFreeCamPitch=0
local dgFreeCamYaw=0
local dgFreeLookDelta=Vector2.zero
local dgFreeTouchLook=nil
local dgFreeMouseState=nil
local dgFreeIconState=nil
local dgFreeControlModule=nil
local dgFreeControlsDisabled=false
local dgFreeActiveTouch={}
local dgFreeControlActions='NeroV14FreecamStopCharacter'
local dgCAS=game:GetService('ContextActionService')
-- Congelamento local do avatar enquanto a camera se desloca.
-- Nenhuma alteracao de CFrame/posicao do personagem e feita pela Freecam.
local dgFreeAvatarSaved=nil
local function dgFreeFreezeAvatar()
 local ch,h,r=char()
 if not ch or not h or not r or h.Health<=0 then return end
 if dgFreeAvatarSaved and dgFreeAvatarSaved.root==r then
  -- Redundancia se algum controle nativo voltar a pedir movimento.
  if not r.Anchored then r.Anchored=true end
  if h.WalkSpeed~=0 then h.WalkSpeed=0 end
  if h.JumpPower~=0 then h.JumpPower=0 end
  if h.JumpHeight~=0 then h.JumpHeight=0 end
  h.Jump=false
  h:Move(Vector3.zero,false)
  return
 end
 dgFreeAvatarSaved={
  root=r,humanoid=h,anchored=r.Anchored,
  walkSpeed=h.WalkSpeed,jumpPower=h.JumpPower,
  jumpHeight=h.JumpHeight,autoRotate=h.AutoRotate,
  platformStand=h.PlatformStand
 }
 -- Evita transmitir movimento a partir de input do teclado ou joystick.
 h:Move(Vector3.zero,false)
 h.Jump=false
 h.WalkSpeed=0
 h.JumpPower=0
 h.JumpHeight=0
 h.AutoRotate=false
 h.PlatformStand=false
 r.AssemblyLinearVelocity=Vector3.zero
 r.AssemblyAngularVelocity=Vector3.zero
 r.Anchored=true
end
local function dgFreeRestoreAvatar()
 local saved=dgFreeAvatarSaved
 dgFreeAvatarSaved=nil
 if not saved then return end
 local r,h=saved.root,saved.humanoid
 if r and r.Parent then
  r.AssemblyLinearVelocity=Vector3.zero
  r.AssemblyAngularVelocity=Vector3.zero
  r.Anchored=saved.anchored
 end
 if h and h.Parent and h.Health>0 then
  h.WalkSpeed=saved.walkSpeed
  h.JumpPower=saved.jumpPower
  h.JumpHeight=saved.jumpHeight
  h.AutoRotate=saved.autoRotate
  h.PlatformStand=saved.platformStand
  h.Jump=false
  h:Move(Vector3.zero,false)
 end
end
connect(me.CharacterAdded,function(ch)
 if not dg.freecam then return end
 task.defer(function()
  local hrp=ch:WaitForChild('HumanoidRootPart',7)
  local h=ch:WaitForChild('Humanoid',7)
  if dead or not dg.freecam or not hrp or not h then return end
  dgFreeAvatarSaved=nil
  dgFreeFreezeAvatar()
 end)
end)


local function dgFreeAxis(key,button)
 return UIS:IsKeyDown(key) or dgMove[button]==true
end

local function dgFreeRender(dt)
 if dead or not dg.freecam then return end
 local camera=workspace.CurrentCamera
 if not camera then return end
 cam=camera
 if camera.CameraType~=Enum.CameraType.Scriptable then camera.CameraType=Enum.CameraType.Scriptable end
 if UIS.MouseEnabled and UIS.MouseBehavior~=Enum.MouseBehavior.LockCenter then
  UIS.MouseBehavior=Enum.MouseBehavior.LockCenter
 end
 local mouseDelta=dgFreeLookDelta
 dgFreeLookDelta=Vector2.zero
 local sensitivity=.0026
 dgFreeCamYaw=dgFreeCamYaw-mouseDelta.X*sensitivity
 dgFreeCamPitch=math.clamp(dgFreeCamPitch-mouseDelta.Y*sensitivity,-math.rad(88),math.rad(88))
 local rotation=CFrame.Angles(0,dgFreeCamYaw,0)*CFrame.Angles(dgFreeCamPitch,0,0)
 local f=(dgFreeAxis(Enum.KeyCode.W,'F') and 1 or 0)-(dgFreeAxis(Enum.KeyCode.S,'B') and 1 or 0)
 local side=(dgFreeAxis(Enum.KeyCode.D,'R') and 1 or 0)-(dgFreeAxis(Enum.KeyCode.A,'L') and 1 or 0)
 local up=((UIS:IsKeyDown(Enum.KeyCode.Space) or UIS:IsKeyDown(Enum.KeyCode.E) or dgMove.U) and 1 or 0)
       -((UIS:IsKeyDown(Enum.KeyCode.LeftControl) or UIS:IsKeyDown(Enum.KeyCode.RightControl)
         or UIS:IsKeyDown(Enum.KeyCode.C) or UIS:IsKeyDown(Enum.KeyCode.Q) or dgMove.D) and 1 or 0)
 local velocity=rotation.LookVector*f+rotation.RightVector*side+Vector3.new(0,up,0)
 if velocity.Magnitude>0 then
  local multiplier=(UIS:IsKeyDown(Enum.KeyCode.LeftShift) or UIS:IsKeyDown(Enum.KeyCode.RightShift)) and 2.2 or 1
  dgFreeCamPosition=dgFreeCamPosition+velocity.Unit*C.freecamSpeed*multiplier*math.min(dt,.07)
 end
 camera.CFrame=CFrame.new(dgFreeCamPosition)*rotation
 camera.Focus=camera.CFrame*CFrame.new(0,0,-30)
end

local function dgCamera(on)
 if dg.freecam==on then return end
 dg.freecam=on
 if on then
  cam=workspace.CurrentCamera or cam
  dgCameraOld={cam.CameraType,cam.CameraSubject}
  dgFreeMouseState=UIS.MouseBehavior
  dgFreeIconState=UIS.MouseIconEnabled
  dgMenuBeforeFreecam=root.Visible
  local look=cam.CFrame.LookVector
  dgFreeCamYaw=math.atan2(-look.X,-look.Z)
  dgFreeCamPitch=math.asin(math.clamp(look.Y,-1,1))
  dgFreeCamPosition=cam.CFrame.Position
  dgFreeLookDelta=Vector2.zero
  dgFreeFreezeAvatar()
  root.Visible=false
  cam.CameraType=Enum.CameraType.Scriptable
  -- Impede que WASD/Space tambem desloquem o avatar no jogo.
  local ps=me:FindFirstChild('PlayerScripts')
  local pm=ps and ps:FindFirstChild('PlayerModule')
  if pm then
   local ok,controls=pcall(function()return require(pm):GetControls()end)
   if ok and controls then
    dgFreeControlModule=controls
    dgFreeControlsDisabled=pcall(function()controls:Disable()end)
   end
  end
  dgCAS:BindActionAtPriority(dgFreeControlActions,function()
   return Enum.ContextActionResult.Sink
  end,false,Enum.ContextActionPriority.High.Value+100,
   Enum.KeyCode.W,Enum.KeyCode.A,Enum.KeyCode.S,Enum.KeyCode.D,
   Enum.KeyCode.Space,Enum.KeyCode.LeftControl,Enum.KeyCode.RightControl,
   Enum.KeyCode.C,Enum.KeyCode.Q,Enum.KeyCode.E)
  if UIS.MouseEnabled then
   UIS.MouseBehavior=Enum.MouseBehavior.LockCenter
   UIS.MouseIconEnabled=false
  end
  RS:BindToRenderStep(dgFreeCamStep,Enum.RenderPriority.Camera.Value+1,dgFreeRender)
 else
  RS:UnbindFromRenderStep(dgFreeCamStep)
  dgCAS:UnbindAction(dgFreeControlActions)
  if dgFreeControlsDisabled and dgFreeControlModule then
   pcall(function()dgFreeControlModule:Enable()end)
  end
  dgFreeControlsDisabled=false;dgFreeControlModule=nil
  dgFreeRestoreAvatar()
  if dgFreeMouseState then UIS.MouseBehavior=dgFreeMouseState end
  if dgFreeIconState~=nil then UIS.MouseIconEnabled=dgFreeIconState end
  dgFreeMouseState=nil;dgFreeIconState=nil
  dgFreeTouchLook=nil
  dgFreeLookDelta=Vector2.zero
  table.clear(dgMove)
  table.clear(dgFreeActiveTouch)
  cam=workspace.CurrentCamera or cam
  cam.CameraType=dgCameraOld and dgCameraOld[1] or Enum.CameraType.Custom
  if dgCameraOld and dgCameraOld[2] and dgCameraOld[2].Parent then
   cam.CameraSubject=dgCameraOld[2]
  else
   local current=me.Character and me.Character:FindFirstChildOfClass('Humanoid')
   if current then cam.CameraSubject=current end
  end
  dgCameraOld=nil
  root.Visible=dgMenuBeforeFreecam
 end
 if dgControls then dgControls.Visible=on end
 if selectedTab=='DEGRADE' or selectedTab=='Player' then
  for _,update in ipairs(uiControls)do pcall(update)end
 end
end
local dgControlGui=mk('ScreenGui',me:WaitForChild('PlayerGui'),{Name='NeroIntegratedDegradeControls',ResetOnSpawn=false,DisplayOrder=34})
dgControls=mk('Frame',dgControlGui,{Position=UDim2.new(1,-162,1,-225),Size=UDim2.fromOffset(156,210),BackgroundTransparency=1,Visible=false})
local dgExit=button(dgControls,'SAIR FREECAM',function()dgCamera(false)end)
dgExit.Position=UDim2.fromOffset(20,0);dgExit.Size=UDim2.fromOffset(116,30)
dgExit.BackgroundColor3=Color3.fromRGB(120,38,55)
-- Botoes touch preservados, com tratamento individual dos dedos.
for _,v in ipairs({{'F',52,0},{'L',0,43},{'R',104,43},{'B',52,86},{'U',0,128},{'D',78,128}})do
 local key=v[1]
 local b=mk('TextButton',dgControls,{
  Position=UDim2.fromOffset(v[2],v[3]+39),
  Size=UDim2.fromOffset((key=='U' or key=='D') and 76 or 49,34),
  Text=key,TextColor3=Color3.new(1,1,1),TextSize=13,
  BackgroundColor3=Color3.fromRGB(20,84,143)
 })
 corner(b,6)
 connect(b.InputBegan,function(i)
  if not dg.freecam then return end
  if i.UserInputType==Enum.UserInputType.Touch then
   dgFreeActiveTouch[i]=key;dgMove[key]=true
  elseif i.UserInputType==Enum.UserInputType.MouseButton1 then dgMove[key]=true end
 end)
 connect(b.InputEnded,function(i)
  if i.UserInputType==Enum.UserInputType.Touch then
   dgFreeActiveTouch[i]=nil
   local another=false
   for _,code in pairs(dgFreeActiveTouch)do if code==key then another=true;break end end
   if not another then dgMove[key]=nil end
  elseif i.UserInputType==Enum.UserInputType.MouseButton1 then dgMove[key]=nil end
 end)
end

connect(UIS.TouchStarted,function(t,processed)
 if not dg.freecam or processed or dgFreeTouchLook then return end
 -- Nao use o dedo dos botoes de movimentacao para olhar.
 local p=t.Position
 if dgControls.Visible and p.X>=dgControls.AbsolutePosition.X-6 and
    p.X<=dgControls.AbsolutePosition.X+dgControls.AbsoluteSize.X+6 and
    p.Y>=dgControls.AbsolutePosition.Y-8 and
    p.Y<=dgControls.AbsolutePosition.Y+dgControls.AbsoluteSize.Y+6 then return end
 dgFreeTouchLook=t
end)
connect(UIS.TouchMoved,function(t)
 if dg.freecam and t==dgFreeTouchLook then
  dgFreeLookDelta=dgFreeLookDelta+Vector2.new(t.Delta.X,t.Delta.Y)
 end
end)
connect(UIS.TouchEnded,function(t)
 if dgFreeTouchLook==t then dgFreeTouchLook=nil end
 local key=dgFreeActiveTouch[t]
 if key then
  dgFreeActiveTouch[t]=nil
  dgMove[key]=nil
 end
end)
connect(UIS.InputChanged,function(i)
 if dg.freecam and i.UserInputType==Enum.UserInputType.MouseMovement then
  dgFreeLookDelta=dgFreeLookDelta+Vector2.new(i.Delta.X,i.Delta.Y)
 end
end)
connect(UIS.InputBegan,function(i)
 if dg.freecam and i.KeyCode==Enum.KeyCode.X and not UIS:GetFocusedTextBox() then
  dgCamera(false)
 end
end)
connect(UIS.WindowFocusReleased,function()
 if dg.freecam then
  dgFreeLookDelta=Vector2.zero
  dgFreeTouchLook=nil
  table.clear(dgMove)
  table.clear(dgFreeActiveTouch)
 end
end)
-- PANIC tambem encerra o Freecam e limpa os Chams do DEGRADE.

-- AUTO FARM: CAMINHADA REAL, SEM FLY, TELEPORTE OU NOCLIP.
-- Nao chama remotes internos do jogo. Usa Humanoid:MoveTo, Pathfinding,
-- ferramenta normal e Tool:Activate, que pode exigir integracao por jogo.
do
 local Pathfinding=game:GetService('PathfindingService')
 local farmControls=nil
 local farmControlsDisabled=false
 local function farmDisablePlayerControls()
  if farmControlsDisabled then return end
  local scripts=me:FindFirstChild('PlayerScripts')
  local module=scripts and scripts:FindFirstChild('PlayerModule')
  if not module then return end
  local ok,ctrl=pcall(function()return require(module):GetControls()end)
  if ok and ctrl then
   local done=pcall(function()ctrl:Disable()end)
   if done then farmControls=ctrl;farmControlsDisabled=true end
  end
 end
 local function farmRestorePlayerControls()
  if farmControlsDisabled and farmControls then
   pcall(function()farmControls:Enable()end)
  end
  farmControls=nil;farmControlsDisabled=false
 end

 local farmEpoch=0
 local farmTarget=nil
 local farmTargetPart=nil
 local farmBlacklisted=setmetatable({},{__mode='k'})
 local farmWorking=false
 local farmNoTargetCount=0
 local farmLastError=nil
 local farmSavedWalk=nil
 local farmSavedCamera=nil

 local function farmState(msg)
  neroFarmStatus=msg
 end
 local function farmValid(token)
  return not dead and C.autoFarm and token==farmEpoch and not dg.freecam
 end
 local function farmKind(obj)
  if typeof(obj)=='Instance' then return neroResourceKindFromInstance(obj) end
 end
 local farmEnabled={
  wood='autoFarmWood',iron='autoFarmIron',
  sulfur='autoFarmSulfur',stone='autoFarmStone'
 }
 local farmToolTerms={
  wood={'hatchet','machado','axe','chainsaw','motosserra','woodcutter','chopper','rock','stone tool','pedra'},
  iron={'pickaxe','picareta','jackhammer','britadeira','miningtool','miner','pick','rock','stone tool','pedra'},
  sulfur={'pickaxe','picareta','jackhammer','britadeira','miningtool','miner','pick','rock','stone tool','pedra'},
  stone={'pickaxe','picareta','jackhammer','britadeira','miningtool','miner','pick','rock','stone tool','pedra'}
 }
 local farmLabels={wood='MADEIRA',iron='FERRO',sulfur='ENXOFRE',stone='PEDRA'}
 -- Metas: itens so sao contados quando uma quantidade numerica
 -- realmente aparece nos dados replicados ao cliente.
 -- Se o jogo nao expor quantidade, exibe SEM LEITURA (nao inventa ganhos).
 local farmQuantities={
  wood='autoFarmGoalWood',sulfur='autoFarmGoalSulfur',
  iron='autoFarmGoalIron',stone='autoFarmGoalStone'
 }
 local farmTargets={
  wood='autoFarmTargetWood',sulfur='autoFarmTargetSulfur',
  iron='autoFarmTargetIron',stone='autoFarmTargetStone'
 }
 local farmSynonyms={
  wood={'wood','madeira','lumber'},
  sulfur={'sulfur','sulphur','enxofre','sulfurore'},
  iron={'ironore','metalore','ferro','metalore'},
  stone={'stone','stones','pedra','pedras','stonerock'}
 }
 local farmInitialAmounts={}
 local farmInventoryLast=0
 local function farmMatchKind(name)
  if type(name)~='string' then return nil end
  local clean=string.lower(name):gsub('[^%w]','')
  for kind,names in pairs(farmSynonyms)do
   for _,alias in ipairs(names)do if clean==alias then return kind end end
  end
 end
 local function farmCollectAmounts()
  local found={}
  local function put(name,value)
   local kind=farmMatchKind(name)
   local amount=tonumber(value)
   if kind and amount and amount>=0 and amount<1e10 then
    found[kind]=math.max(found[kind] or 0,amount)
   end
  end
  local function attributes(instance)
   for name,value in pairs(instance:GetAttributes())do put(name,value)end
  end
  attributes(me)
  -- Nao montar uma lista com nil: ipairs pararia no primeiro slot vazio.
  for _,rootName in ipairs({'Inventory','Resources','Data','PlayerData','Stats','leaderstats'})do
   local root=me:FindFirstChild(rootName)
   if root then
    attributes(root)
    -- DFS com limite REAL de 350 nos: evita criar lista completa.
    local pending=root:GetChildren()
    local visited=0
    while #pending>0 and visited<350 do
     local item=table.remove(pending)
     visited=visited+1
     if item:IsA('NumberValue') or item:IsA('IntValue') then
      put(item.Name,item.Value)
     elseif item:IsA('StringValue') then
      put(item.Name,item.Value)
     elseif farmMatchKind(item.Name) then
      for _,attribute in ipairs({'Count','Amount','Quantity','Stack','Value'})do
       put(item.Name,item:GetAttribute(attribute))
      end
     end
     if visited<350 then
      local children=item:GetChildren()
      for i=1,#children do pending[#pending+1]=children[i] end
     end
    end
   end
  end
  -- Alguns jogos representam recursos como Tools empilhados na mochila.
  local bag=me:FindFirstChildOfClass('Backpack')
  if bag then
   for _,item in ipairs(bag:GetChildren())do
    if farmMatchKind(item.Name) then
     local amount=item:GetAttribute('Amount') or item:GetAttribute('Quantity')
          or item:GetAttribute('Count') or item:GetAttribute('Stack')
     if amount then put(item.Name,amount) end
    end
   end
  end
  return found
 end
 local function farmSample(force)
  local now=os.clock()
  if not force and now-farmInventoryLast<1.5 then return end
  farmInventoryLast=now
  local amounts=farmCollectAmounts()
  for kind,value in pairs(amounts)do
   neroFarmMeasured[kind]=true
   if farmInitialAmounts[kind]==nil then farmInitialAmounts[kind]=value end
   neroFarmCollected[kind]=math.max(0,math.floor(value-farmInitialAmounts[kind]))
  end
 end
 local function farmGoalReached(kind)
  if C.autoFarmGoalMode=='Itens' then
   return neroFarmMeasured[kind] and
     neroFarmCollected[kind]>=C[farmQuantities[kind]]
  elseif C.autoFarmGoalMode=='Alvos' then
   return neroFarmTargetCount[kind]>=C[farmTargets[kind]]
  end
  return false
 end
 local function farmAllGoalsReached()
  if C.autoFarmGoalMode=='Ilimitado' then return false end
  for kind,key in pairs(farmEnabled)do
   if C[key] and not farmGoalReached(kind) then return false end
  end
  return true
 end
 local function farmResetMetrics()
  table.clear(farmInitialAmounts)
  farmInventoryLast=0
  for kind in pairs(farmEnabled)do
   neroFarmCollected[kind]=0
   neroFarmMeasured[kind]=false
   neroFarmTargetCount[kind]=0
  end
  farmSample(true)
 end

 local function farmToolFor(kind)
  local ch=me.Character
  local bag=me:FindFirstChildOfClass('Backpack')
  if not ch then return nil end
  -- Opcao manual: aceita a ferramenta que a pessoa ja estiver segurando.
  if not C.autoFarmSwitchTools then
   return ch:FindFirstChildWhichIsA('Tool')
  end
  local terms=farmToolTerms[kind]
  if not terms then return nil end
  local function score(tool)
   if not tool:IsA('Tool') then return nil end
   local n=string.lower(tool.Name)
   for j,term in ipairs(terms)do
    if (term=='rock' or term=='pedra') and n==term then return j end
    if term~='rock' and term~='pedra' and string.find(n,term,1,true) then return j end
   end
   -- Alguns jogos usam nomes personalizados e um atributo de finalidade.
   local resourceType=tool:GetAttribute('ResourceType') or tool:GetAttribute('GatherType')
   if type(resourceType)=='string' then
    local lower=string.lower(resourceType)
    if lower==kind or (lower=='ore' and kind~='wood') then return 3 end
   end
  end
  local best,bestScore=nil,math.huge
  for _,container in ipairs({ch,bag})do
   if container then
    for _,tool in ipairs(container:GetChildren())do
     local sc=score(tool)
     if sc then
      -- Prioriza machado para madeira e picareta para minerios;
      -- em empate, evita tirar a ferramenta que ja esta equipada.
      local effective=sc+(tool.Parent==ch and -.15 or 0)
      if effective<bestScore then best=tool;bestScore=effective end
     end
    end
   end
  end
  if best then return best end
  -- Nomes customizados: usa a ferramenta ja equipada se nao for arma.
  local equipped=ch:FindFirstChildWhichIsA('Tool')
  if equipped then
   local n=string.lower(equipped.Name)
   if not (n:find('gun',1,true) or n:find('rifle',1,true)
    or n:find('pistol',1,true) or n:find('shotgun',1,true)
    or n:find('smg',1,true) or n:find('revolver',1,true)
    or n:find('grenade',1,true) or n:find('bow',1,true)
    or n:find('sword',1,true) or n:find('rocket',1,true)) then
    return equipped
   end
  end
  return nil
 end
 local function farmIdentify(part)
  if not part or not part.Parent then return end
  local root,kind=nil,nil
  local node=part
  -- Mesma profundidade do indice, preservando o tipo explicito
  -- mais proximo mesmo se o ancestral tiver um nome generico.
  for depth=1,9 do
   if not node or node==workspace then break end
   local found=farmKind(node)
   if found then
    if not kind then root=node;kind=found end
    for _,attr in ipairs({'ResourceType','OreType','MaterialType','GatherType'})do
     local v=node:GetAttribute(attr)
     if type(v)=='string' and v~='' then
      return node,found
     end
    end
   end
   node=node.Parent
  end
  return root,kind
 end
 -- Mede a distancia ate a superficie visivel da peca, nao ate seu centro.
 local function farmSurfaceDistance(part,worldPos)
  if not part or not part.Parent then return math.huge,nil end
  -- MeshPart respeita CollisionFidelity; distancias orientadas pela caixa
  -- sao usadas so como fallback se o metodo nao estiver disponivel.
  local ok,point=pcall(function()
   return part:GetClosestPointOnSurface(worldPos)
  end)
  if ok and typeof(point)=='Vector3' then
   return (worldPos-point).Magnitude,point
  end
  local localPos=part.CFrame:PointToObjectSpace(worldPos)
  local half=part.Size*.5
  local clamped=Vector3.new(
   math.clamp(localPos.X,-half.X,half.X),
   math.clamp(localPos.Y,-half.Y,half.Y),
   math.clamp(localPos.Z,-half.Z,half.Z)
  )
  point=part.CFrame:PointToWorldSpace(clamped)
  return (worldPos-point).Magnitude,point
 end

 local function farmInReach(ch,r,targetPart,target)
  if not ch or not r or not targetPart or not targetPart.Parent then return false end
  -- Posicao aproximada da ferramenta, nao o centro da hitbox da rocha.
  local from=r.Position+Vector3.new(0,-.35,0)
  local dist,surface=farmSurfaceDistance(targetPart,from)
  if not surface or dist>3.15 or math.abs(surface.Y-from.Y)>2.8 then return false end
  local delta=surface-from
  if delta.Magnitude>.1 then
   local rp=RaycastParams.new()
   rp.FilterType=Enum.RaycastFilterType.Exclude
   rp.FilterDescendantsInstances={ch}
   rp.IgnoreWater=true
   local hit=workspace:Raycast(from,delta,rp)
   if hit and hit.Instance~=targetPart and not hit.Instance:IsDescendantOf(target) then
    return false
   end
  end
  return true
 end


 local farmLocalScanClock=0
 local farmScanPhase=0
 local farmIdentityCache=setmetatable({},{__mode='k'})
 local function farmCachedIdentity(part)
  local old=farmIdentityCache[part]
  if old and old.resource and old.resource.Parent and
    (part==old.resource or part:IsDescendantOf(old.resource)) then
   return old.resource,old.kind
  end
  local res,kind=farmIdentify(part)
  if res and kind then farmIdentityCache[part]={resource=res,kind=kind}end
  return res,kind
 end
 local function farmQuickDistance(part,origin)
  local p=part.CFrame:PointToObjectSpace(origin)
  local h=part.Size*.5
  local pt=part.CFrame:PointToWorldSpace(Vector3.new(
   math.clamp(p.X,-h.X,h.X),math.clamp(p.Y,-h.Y,h.Y),
   math.clamp(p.Z,-h.Z,h.Z)))
  return (origin-pt).Magnitude
 end
 local function farmRefreshNearby(origin,force)
  local now=os.clock()
  if not force and now-farmLocalScanClock<.28 then return end
  farmLocalScanClock=now
  -- Primeira varredura perto do jogador, mesmo com indice global incompleto.
  local offsets={Vector3.zero,Vector3.new(26,0,0),
   Vector3.new(-26,0,0),Vector3.new(0,0,26),Vector3.new(0,0,-26)}
  farmScanPhase=(farmScanPhase%#offsets)+1
  local params=OverlapParams.new()
  params.FilterType=Enum.RaycastFilterType.Exclude
  if me.Character then params.FilterDescendantsInstances={me.Character}end
  params.MaxParts=240
  local radius=farmScanPhase==1 and 72 or 92
  local ok,parts=pcall(function()
   return workspace:GetPartBoundsInRadius(origin+offsets[farmScanPhase],radius,params)
  end)
  if not ok or not parts then return end
  for _,part in ipairs(parts)do
   if part and part.Parent and part:IsA('BasePart') then
    local res,kind=farmCachedIdentity(part)
    if res and kind then dgResourceParts[part]=true end
   end
  end
 end

 local function farmChoose(myRoot,overrideRange)
  local radius=overrideRange or C.autoFarmRange
  local now=os.clock()
  farmRefreshNearby(myRoot.Position)
  local available={}
  for kind,key in pairs(farmEnabled)do
   available[kind]=C[key] and not farmGoalReached(kind) and farmToolFor(kind)~=nil
  end
  -- Agrupa pecas por recurso; evita medir centenas de pedacos da mesma arvore.
  local byResource={}
  for part in pairs(dgResourceParts)do
   if part and part.Parent and part:IsA('BasePart') then
    local res,kind=farmCachedIdentity(part)
    if res and res.Parent and kind and available[kind] and
      not (farmBlacklisted[res] and farmBlacklisted[res]>now) then
     local n=string.lower(part.Name)
     local foliage=kind=='wood' and (n:find('leaf',1,true) or
      n:find('folha',1,true) or n:find('branch',1,true) or
      n:find('galho',1,true))
     if not foliage then
      local cheap=farmQuickDistance(part,myRoot.Position)
      if cheap<radius+3 then
       local entry=byResource[res]
       if not entry or cheap<entry.cheap then
        byResource[res]={resource=res,part=part,kind=kind,cheap=cheap}
       end
      end
     end
    end
   else dgResourceParts[part]=nil end
  end
  local choices={}
  for _,entry in pairs(byResource)do choices[#choices+1]=entry end
  table.sort(choices,function(a,b)return a.cheap<b.cheap end)
  local best,bestKind,bestPart,bestDist=nil,nil,nil,radius+1
  for i=1,math.min(#choices,12)do
   local entry=choices[i]
   local dist,hit=farmSurfaceDistance(entry.part,myRoot.Position)
   if hit and dist<bestDist and math.abs(hit.Y-myRoot.Position.Y)<7.5 then
    best,bestKind,bestPart=entry.resource,entry.kind,entry.part
    bestDist=dist
   end
  end
  return best,bestKind,bestPart
 end
 -- Manter a camera normal seguindo o Humanoid enquanto o Auto Farm anda.
 local function farmFollowCamera(h)
  local camera=workspace.CurrentCamera
  if not camera or not h then return end
  if not farmSavedCamera then
   farmSavedCamera={camera=camera,cameraType=camera.CameraType,subject=camera.CameraSubject}
  end
  if camera.CameraSubject~=h then camera.CameraSubject=h end
  if camera.CameraType~=Enum.CameraType.Custom then camera.CameraType=Enum.CameraType.Custom end
 end
 local function farmApplyWalkSpeed(h)
  if not h or not h.Parent or h.Health<=0 then return end
  if not farmSavedWalk or farmSavedWalk.humanoid~=h then
   farmSavedWalk={humanoid=h,speed=(C.speed and 16 or h.WalkSpeed)}
  end
  local speed=math.clamp(C.autoFarmWalkSpeed,12,30)
  if h.WalkSpeed~=speed then h.WalkSpeed=speed end
 end
 local function farmRestoreMovement()
  local saved=farmSavedWalk
  farmSavedWalk=nil
  if saved and saved.humanoid and saved.humanoid.Parent then
   pcall(function()saved.humanoid.WalkSpeed=saved.speed end)
  end
  local prior=farmSavedCamera
  farmSavedCamera=nil
  if prior and prior.camera and prior.camera.Parent then
   pcall(function()
    prior.camera.CameraType=prior.cameraType
    if prior.subject and prior.subject.Parent then prior.camera.CameraSubject=prior.subject end
   end)
  end
 end
 local function farmStopMovement(token,expectedHumanoid,expectedRoot)
  if token and token~=farmEpoch then return end
  local _,h,r=char()
  -- Uma tarefa antiga nao pode parar o avatar de um respawn.
  if expectedHumanoid and h~=expectedHumanoid then return end
  if expectedRoot and r~=expectedRoot then return end
  if h and r and h.Health>0 then
   h:MoveTo(r.Position)
   h:Move(Vector3.zero,false)
   h.Jump=false
  end
 end

 local function farmGroundApproach(ch,r,targetPart,target,avoid)
  if not ch or not r or not targetPart or not targetPart.Parent then return nil end
  if farmInReach(ch,r,targetPart,target) then return r.Position end
  local center=targetPart.Position
  local dir=Vector3.new(r.Position.X-center.X,0,r.Position.Z-center.Z)
  if dir.Magnitude<.2 then dir=Vector3.new(1,0,0)end
  dir=dir.Unit
  local side=Vector3.new(-dir.Z,0,dir.X)
  local directions={dir,(dir+side).Unit,(dir-side).Unit,side,-side,
   (-dir+side).Unit,(-dir-side).Unit,-dir}
  local rp=RaycastParams.new()
  rp.FilterType=Enum.RaycastFilterType.Exclude
  rp.FilterDescendantsInstances={ch,target}
  rp.IgnoreWater=true
  local candidates={}
  local half=targetPart.Size*.5
  for _,v in ipairs(directions)do
   local axis=targetPart.CFrame:VectorToObjectSpace(v)
   local extent=math.abs(axis.X)*half.X+math.abs(axis.Z)*half.Z
   for _,gap in ipairs({1.65,2.3})do
    local sample=center+v*(extent+gap)
    local high=math.max(r.Position.Y,center.Y-half.Y)+18
    local hit=workspace:Raycast(Vector3.new(sample.X,high,sample.Z),
     Vector3.new(0,-65,0),rp)
    if hit and hit.Normal.Y>.64 then
     local point=hit.Position+Vector3.new(0,2.45,0)
     if math.abs(point.Y-r.Position.Y)<6 and
       (not avoid or (point-avoid).Magnitude>2.6) then
      local arm=point+Vector3.new(0,-.35,0)
      local dist,surface=farmSurfaceDistance(targetPart,arm)
      if surface and dist<3.0 and math.abs(surface.Y-arm.Y)<2.8 then
       local to=surface-arm
       local see=to.Magnitude<.1 and nil or workspace:Raycast(arm,to,rp)
       if not see or see.Instance==targetPart or see.Instance:IsDescendantOf(target) then
        candidates[#candidates+1]={point=point,
          score=(point-r.Position).Magnitude+dist*.6}
       end
      end
     end
    end
   end
  end
  -- Malhas irregulares podem ter caixa enorme: tenta acesso
  -- diretamente pela superficie de colisao, sem confiar na bounding box.
  if #candidates==0 then
   local hitOrigin=r.Position+Vector3.new(0,-.35,0)
   local _,surface=farmSurfaceDistance(targetPart,hitOrigin)
   if surface then
    local away=Vector3.new(hitOrigin.X-surface.X,0,hitOrigin.Z-surface.Z)
    if away.Magnitude<.2 then away=dir end
    away=away.Unit
    for _,gap in ipairs({1.75,2.15,2.6})do
     local sample=surface+away*gap
     local ground=workspace:Raycast(
       Vector3.new(sample.X,r.Position.Y+18,sample.Z),
       Vector3.new(0,-60,0),rp)
     if ground and ground.Normal.Y>.62 then
      local pt=ground.Position+Vector3.new(0,2.45,0)
      local arm=pt+Vector3.new(0,-.35,0)
      local distance=farmSurfaceDistance(targetPart,arm)
      if distance<3.0 and math.abs(pt.Y-r.Position.Y)<6 and
         (not avoid or (pt-avoid).Magnitude>2.5) then
       candidates[#candidates+1]={point=pt,
         score=(pt-r.Position).Magnitude+distance*.6}
      end
     end
    end
   end
  end
  -- Se nenhum ponto de golpe for encontrado, ainda tenta caminhar
  -- ate uma posicao segura. A coleta so comeca se o alcance for validado.
  if #candidates==0 then
   local origin=r.Position+Vector3.new(0,-.35,0)
   local _,surface=farmSurfaceDistance(targetPart,origin)
   if surface then
    local outward=Vector3.new(origin.X-surface.X,0,origin.Z-surface.Z)
    if outward.Magnitude<.2 then outward=dir end
    outward=outward.Unit
    local sample=surface+outward*2.3
    local floor=workspace:Raycast(
      Vector3.new(sample.X,r.Position.Y+18,sample.Z),
      Vector3.new(0,-60,0),rp)
    if floor and floor.Normal.Y>.62 then
     local point=floor.Position+Vector3.new(0,2.45,0)
     if math.abs(point.Y-r.Position.Y)<5 and
       (not avoid or (point-avoid).Magnitude>2.5) then
      candidates[#candidates+1]={point=point,
        score=(point-r.Position).Magnitude+25}
     end
    end
   end
  end
  table.sort(candidates,function(a,b)return a.score<b.score end)
  return candidates[1] and candidates[1].point or nil
 end
 local function farmWalkTo(token,goal,resource,targetPart)
  local ch,h,r=char()
  if not ch or not h or not r or not goal or not targetPart then return false end
  if not farmValid(token) then return false end
  if farmInReach(ch,r,targetPart,resource) then
   farmStopMovement(token,h,r)
   return true
  end
  local path=Pathfinding:CreatePath({
   AgentRadius=2,AgentHeight=5,AgentCanJump=true,
   AgentCanClimb=false,WaypointSpacing=4
  })
  local waypoints
  local diff=goal-r.Position
  local direct=false
  if diff.Magnitude<24 then
   local rp=RaycastParams.new()
   rp.FilterType=Enum.RaycastFilterType.Exclude
   rp.FilterDescendantsInstances={ch,resource}
   rp.IgnoreWater=true
   local obstruction=workspace:Raycast(r.Position,diff,rp)
   direct=not obstruction or (obstruction.Position-goal).Magnitude<2.5
  end
  if direct then
   -- Sem custo de pathfinding se a passagem curta esta livre.
   waypoints={{Position=goal,Action=Enum.PathWaypointAction.Walk}}
  else
   local ok=pcall(function()path:ComputeAsync(r.Position,goal)end)
   if not farmValid(token) or h.Parent~=ch or r.Parent~=ch then return false end
   if ok and path.Status==Enum.PathStatus.Success then
    waypoints=path:GetWaypoints()
   elseif diff.Magnitude<12 then
    -- Um alvo muito perto pode ser alcancavel mesmo sem navmesh.
    waypoints={{Position=goal,Action=Enum.PathWaypointAction.Walk}}
   else
    return false
   end
  end

  local currentWaypoint=1
  local blocked=false
  local moveResult=nil
  local blockedConn=path.Blocked:Connect(function(index)
   if index>=currentWaypoint then blocked=true end
  end)
  local reachedConn=h.MoveToFinished:Connect(function(reached)
   moveResult=reached
  end)
  local function finish(success,reason)
   blockedConn:Disconnect()
   reachedConn:Disconnect()
   farmStopMovement(token,h,r)
   if token==farmEpoch and not success and reason then
    local wp=waypoints[currentWaypoint]
    local d=wp and (r.Position-wp.Position) or Vector3.zero
    neroFarmNavDiag=string.format('%s | wp %d/%d | d=%.1f | dy=%.1f',
     reason,currentWaypoint,#waypoints,d.Magnitude,math.abs(d.Y))
    farmState('CAMINHO: '..reason)
    warn('NeroFarm NAV '..neroFarmNavDiag)
   end
   return success
  end

  local started=os.clock()
  local navTimeout=math.clamp((goal-r.Position).Magnitude/
    math.max(12,h.WalkSpeed)*1.9+6,12,60)
  for i,wp in ipairs(waypoints)do
   currentWaypoint=i
   if not farmValid(token) or not resource.Parent or not targetPart.Parent then
    return finish(false,'ALVO INDISPONIVEL')
   end
   local cc,hh,rr=char()
   if cc~=ch or hh~=h or rr~=r or h.Health<=0 then
    return finish(false,'AVATAR ALTERADO')
   end
   if farmInReach(ch,r,targetPart,resource) then return finish(true) end
   local pos=wp.Position
   local d=(r.Position-pos).Magnitude
   if d>2.5 then
    moveResult=nil
    h:MoveTo(pos)
    if wp.Action==Enum.PathWaypointAction.Jump then h.Jump=true end
    local bestDist=d
    local lastProgress=os.clock()
    local lastRefresh=os.clock()
    while farmValid(token) and h.Health>0 and resource.Parent and targetPart.Parent do
     if me.Character~=ch or h.Parent~=ch or r.Parent~=ch then
      return finish(false,'AVATAR ALTERADO')
     end
     farmApplyWalkSpeed(h)
     if farmInReach(ch,r,targetPart,resource) then return finish(true) end
     local dist=(r.Position-pos).Magnitude
     if dist<=2.5 then break end -- Inclui a altura (3D), nao apenas X/Z.
     local now=os.clock()
     if dist<bestDist-.55 then
      bestDist=dist
      lastProgress=now
     end
     if blocked then return finish(false,'ROTA BLOQUEADA')end
     if moveResult==false then return finish(false,'MOVETO FALHOU') end
     if now-lastProgress>3.2 then return finish(false,'SEM PROGRESSO') end
     if now-started>navTimeout then return finish(false,'TEMPO ESGOTADO')end
     if now-lastRefresh>3.5 then
      h:MoveTo(pos)
      moveResult=nil
      lastRefresh=now
     end
     task.wait(.12)
    end
    if not farmValid(token) or not resource.Parent then
     return finish(false,'INTERROMPIDO')
    end
   end
  end
  return finish(farmInReach(ch,r,targetPart,resource),'FORA DO ALCANCE')
 end
 local function farmHasTool()
  for kind,key in pairs(farmEnabled)do
   if C[key] and not farmGoalReached(kind) and farmToolFor(kind) then
    return true
   end
  end
  return false
 end
 -- Exploracao natural a pe, sem teleporte e limitada perto do ponto de inicio.
 -- Evita ficar parado quando todos os nos carregados ja foram visitados.
 -- Explora apenas rumo a um recurso identificado, nunca direcoes aleatorias.
 local function farmRoam(token)
  local ch,h,r=char()
  if not ch or not h or not r or not farmValid(token) then return false end
  dgEnsureIndex()
  local resource,kind,part=farmChoose(r,C.autoFarmRange+C.autoFarmExploreRadius)
  if not resource or not part then
   farmState('SEM NOVOS RECURSOS VISIVEIS | AGUARDANDO')
   return false
  end
  farmState('CAMINHANDO ATE '..farmLabels[kind]..' DISTANTE')
  local goal=farmGroundApproach(ch,r,part,resource)
  if not goal then
   farmBlacklisted[resource]=os.clock()+9
   return false
  end
  local success=farmWalkTo(token,goal,resource,part)
  if not success then farmBlacklisted[resource]=os.clock()+9 end
  return success
 end

 local function farmWeakspot(resource,part,rootPart)
  -- Prioriza pontos vitais na frente do avatar, nao proximidade ao
  -- centro da malha (modelos grandes podem ter centros muito distantes).
  local chest=rootPart.Position+Vector3.new(0,-.25,0)
  local _,surface=farmSurfaceDistance(part,chest)
  local best,bestScore=nil,math.huge
  local params=RaycastParams.new()
  params.FilterType=Enum.RaycastFilterType.Exclude
  params.FilterDescendantsInstances={me.Character}
  params.IgnoreWater=true
  for marker,kind in pairs(dgKnownObjects)do
   if kind=='marks' and marker.Parent then
    local pos=dgPosition(marker)
    if pos then
     local d=(pos-chest).Magnitude
     if d<4.4 and math.abs(pos.Y-chest.Y)<3.1 then
      local belongs=marker:IsDescendantOf(resource)
      local near=farmSurfaceDistance(part,pos)
      if belongs or near<2.1 then
       local ray=workspace:Raycast(chest,pos-chest,params)
       local nearImpact=ray and
         (ray.Instance==part or ray.Instance:IsDescendantOf(resource)) and
         (ray.Position-pos).Magnitude<1.35
       local visible=not ray or nearImpact or ray.Instance==marker or
         marker:IsA('Attachment') and ray.Instance==marker.Parent
       if visible then
        local score=d+(belongs and -.8 or 0)
        if score<bestScore then best=pos;bestScore=score end
       end
      end
     end
    end
   end
  end
  if best then return best,true end
  -- Fallback apenas na propria superficie de colisao, nao no ar.
  if surface and (surface-chest).Magnitude>.25 then
   return surface,false
  end
  local fallback=part.Position
  return Vector3.new(fallback.X,math.clamp(fallback.Y,
   rootPart.Position.Y-2,rootPart.Position.Y+1),fallback.Z),false
 end
 -- Ativa o golpe com a ferramenta equipada e, quando autorizado pelo
 -- executor, tambem simula o clique real. O servidor pode rejeitar ataques.
 local farmVIM=nil
 local farmVU=nil
 pcall(function()farmVIM=game:GetService('VirtualInputManager')end)
 pcall(function()farmVU=game:GetService('VirtualUser')end)
 local function farmClick()
  local camera=workspace.CurrentCamera
  if not camera then return false end
  local v=camera.ViewportSize
  local x,y=math.floor(v.X*.5),math.floor(v.Y*.5)
  if farmVIM then
   local ok=pcall(function()
    farmVIM:SendMouseButtonEvent(x,y,0,true,game,0)
    task.wait(.04)
    farmVIM:SendMouseButtonEvent(x,y,0,false,game,0)
   end)
   if ok then return true end
  end
  if farmVU then
   local ok=pcall(function()
    farmVU:CaptureController()
    farmVU:Button1Down(Vector2.new(x,y),camera.CFrame)
    task.wait(.04)
    farmVU:Button1Up(Vector2.new(x,y),camera.CFrame)
   end)
   if ok then return true end
  end
  return false
 end
 local function farmEquip(token,kind)
  local ch,h=char()
  if not ch or not h then return nil end
  local selected=farmToolFor(kind)
  if not selected or not selected.Parent then
   farmState('SEM FERRAMENTA PARA '..farmLabels[kind])
   return nil
  end
  if selected.Parent==ch then return selected end
  farmState('EQUIPANDO '..selected.Name)
  pcall(function()h:UnequipTools()end)
  task.wait(.14)
  for attempt=1,3 do
   if not farmValid(token) or not selected.Parent then return nil end
   pcall(function()h:EquipTool(selected)end)
   task.wait(.2)
   if selected.Parent==ch then return selected end
  end
  farmState('EQUIPAMENTO NAO DISPONIVEL: '..selected.Name)
  return nil
 end
 local function farmStrike(tool)
  if not tool or not tool.Parent then return false end
  local mode=C.autoFarmAttackMode
  local toolOK=false
  local clickOK=false
  if mode~='Clique' then
   toolOK=pcall(function()tool:Activate()end)
  end
  if mode=='Clique' or mode=='Auto' then
   clickOK=farmClick()
  end
  if not toolOK and not clickOK then
   toolOK=pcall(function()tool:Activate()end)
  end
  return toolOK or clickOK
 end
 local function farmHarvest(token,resource,kind,part)
  local ch,h,r=char()
  if not ch or not h or not r or not resource.Parent then return end
  local tool=farmEquip(token,kind)
  if not tool then return end
  if not farmValid(token) then return end
  local start=os.clock()
  local strikes=0
  neroFarmAimActive=C.autoFarmAim
  neroFarmAimWorld=nil
  local lastSwing=-math.huge
  local interval=math.clamp(C.autoFarmAttackInterval,.4,1.5)
  while farmValid(token) and resource.Parent and h.Health>0 do
   farmSample(false)
   if farmGoalReached(kind) then break end
   if os.clock()-start>14 or strikes>=22 then break end
   if not part.Parent then break end
   local pos=part.Position
   if not farmInReach(ch,r,part,resource) then
    farmState('REPOSICIONANDO PARA BATER')
    break
   end
   if tool.Parent~=ch then
    tool=farmEquip(token,kind)
    if not tool then break end
   end
   if os.clock()-lastSwing>=interval then
    lastSwing=os.clock()
    local hit,vital=farmWeakspot(resource,part,r)
    neroFarmAimActive=C.autoFarmAim
    neroFarmAimWorld=C.autoFarmAim and hit or nil
    if C.autoFarmAim and hit then
     -- Alinhamento final antes do golpe, mesmo quando outro sistema
     -- reescreve a camera depois do RenderStep.
     local camera=workspace.CurrentCamera
     if camera and (hit-camera.CFrame.Position).Magnitude>.1 then
      camera.CFrame=CFrame.lookAt(camera.CFrame.Position,hit)
     end
     task.wait(.04)
    end
    if not farmValid(token) then break end
    farmState((vital and 'VITAL ' or 'SUPERFICIE ')..farmLabels[kind]..' | '..tool.Name..' | '..(strikes+1))
    if not farmStrike(tool) then
     farmState('ATAQUE NAO DISPONIVEL NA FERRAMENTA')
     break
    end
    strikes=strikes+1
   end
   task.wait(.08)
  end
  if token==farmEpoch then
   neroFarmAimActive=false
   neroFarmAimWorld=nil
  end
  farmStopMovement(token,h,r)
  return strikes
 end
 local function farmRun(token)
  farmWorking=true
  local ok,err=pcall(function()
   while farmValid(token) do
    local ch,h,r=char()
    if not ch or not h or not r or h.Health<=0 then
     farmState('AGUARDANDO PERSONAGEM')
     task.wait(.8)
    elseif r.Anchored then
     farmState('PERSONAGEM IMOBILIZADO')
     task.wait(.6)
    else
     farmDisablePlayerControls()
     farmApplyWalkSpeed(h)
     farmFollowCamera(h)
     farmSample(false)
     if farmAllGoalsReached() then
      C.autoFarm=false
      farmState('METAS CONCLUIDAS')
      break
     end
     -- Indice global continua em segundo plano; varredura local e imediata.
     dgEnsureIndex()
     farmState('PROCURANDO RECURSOS')
     local target,kind,part=farmChoose(r)
      if not target then
       farmNoTargetCount=farmNoTargetCount+1
       if not farmHasTool() then
        farmState('SEM MACHADO/PICARETA COMPATIVEL')
        task.wait(1.0)
       elseif C.autoFarmExplore and farmNoTargetCount>=2 then
        -- Ao explorar, a StreamingEnabled pode carregar novos recursos.
        farmRoam(token)
        task.wait(.12)
       else
        farmState('SEM ALVO DISPONIVEL NO RAIO | '..math.floor(C.autoFarmRange)..' STUDS')
        task.wait(.45)
       end
      else
       farmNoTargetCount=0
       farmTarget=target;farmTargetPart=part
       farmState('CAMINHANDO ATE '..farmLabels[kind])
       local destination=farmGroundApproach(ch,r,part,target)
       if not destination then
        neroFarmNavDiag='RECURSO VISIVEL, MAS SEM ACESSO DE COLETA'
        farmState('SEM POSICAO SEGURA PERTO DO RECURSO')
       end
       local arrived=destination and farmWalkTo(token,destination,target,part) or false
       if farmValid(token) and target.Parent and not arrived then
        farmState('TENTANDO OUTRO ACESSO')
        -- Recalcula a partir da nova posicao para evitar desistir logo.
        local retryGoal=farmGroundApproach(ch,r,part,target,destination)
        if retryGoal then arrived=farmWalkTo(token,retryGoal,target,part)end
       end
       if farmValid(token) and target.Parent then
        local swings=arrived and farmHarvest(token,target,kind,part) or 0
        if swings and swings>0 then
         -- ALVOS = alvos trabalhados, NAO unidades de material recebidas.
         neroFarmTargetCount[kind]=neroFarmTargetCount[kind]+1
        end
        farmSample(true)
        -- Nao martela sempre a mesma pedra; procura outra apos cada visita.
        farmBlacklisted[target]=os.clock()+(arrived and 15 or 8)
       end
       farmTarget=nil;farmTargetPart=nil
       task.wait(.08)
      end
    end
   end
  end)
  if not ok and token==farmEpoch then
   farmLastError=tostring(err)
   warn('Nero Auto Farm: '..farmLastError)
   farmState('ERRO: '..string.sub(farmLastError,1,80))
  end
  if token==farmEpoch then
   neroFarmAimActive=false;neroFarmAimWorld=nil
   farmWorking=false;farmTarget=nil;farmTargetPart=nil
   farmStopMovement(token)
   farmRestoreMovement()
   farmRestorePlayerControls()
   if C.autoFarm then
    C.autoFarm=false
    farmState('ERRO: '..string.sub(farmLastError or 'ROTINA INTERROMPIDA',1,60))
   elseif neroFarmStatus~='METAS CONCLUIDAS' and
          not string.find(neroFarmStatus,'^ERRO:') then farmState('PARADO')end
  end
 end
 neroFarmSetActive=function(enabled)
  neroFarmAimActive=false;neroFarmAimWorld=nil
  farmEpoch=farmEpoch+1
  local token=farmEpoch
  if not enabled then
   farmState('PARADO')
   farmStopMovement(token)
   farmRestoreMovement()
   farmRestorePlayerControls()
   return
  end
  if dg.freecam then dgCamera(false) end
  farmDisablePlayerControls()
  -- Garante movimento comum, independente de outros modificadores da Nero.
  if C.fly then C.fly=false end
  if C.noclip then C.noclip=false;setNoclip(false)end
  C.wallAssist=false;C.jump=false;C.jumpPower=false
  if C.gravity then C.gravity=false;workspace.Gravity=savedGravity end
  local _,h=char()
  if h then
   farmApplyWalkSpeed(h)
   farmFollowCamera(h)
   if h.PlatformStand then h.PlatformStand=false end
  end
  C.speed=false
  updateFlyButtons()
  for _,f in ipairs(uiControls)do pcall(f)end
  farmNoTargetCount=0
  farmLastError=nil
  neroFarmNavDiag='SEM FALHAS REGISTRADAS'
  farmResetMetrics()
  -- Sem disputa com a mira de combate durante a coleta automatica.
  C.legit=false;C.rage=false
  farmState('INICIANDO AUTO FARM')
  task.spawn(farmRun,token)
 end
end

local neroStopAllOriginal=stopAll
stopAll=function()
 neroFarmSetActive(false)
 neroStopAllOriginal()
 if dg.freecam then dgCamera(false)end
 for _,key in ipairs({'boxes','bags','cabinets','marks','auto','hitbox'})do dg[key]=false end
 for obj in pairs(dgMarkers)do dgClear(obj)end
 for part,box in pairs(dgHitboxes)do pcall(function()box:Destroy()end);dgHitboxes[part]=nil end
end
local dgElapsed=0
local dgHitboxClock=0
connect(RS.Heartbeat,function(dt)
 dgHitboxClock=dgHitboxClock+dt
 if dgHitboxClock<1.3 then return end
 dgHitboxClock=0
 if not dg.hitbox then
  for part,box in pairs(dgHitboxes)do pcall(function()box:Destroy()end);dgHitboxes[part]=nil end
  return
 end
 local rootPart=me.Character and me.Character:FindFirstChild('HumanoidRootPart')
 if not rootPart then return end
 dgEnsureIndex()
 local keep={};local count=0
 for o in pairs(dgResourceParts)do
  if o.Parent and o.CanCollide and not o:IsDescendantOf(me.Character) and
   (o.Position-rootPart.Position).Magnitude<=75 then
   keep[o]=true
   if not dgHitboxes[o] then
    local sb=mk('SelectionBox',dgControlGui,{Adornee=o,Color3=Color3.fromRGB(255,218,70),LineThickness=.045,SurfaceTransparency=1})
    dgHitboxes[o]=sb
   end
   count=count+1;if count>=100 then break end
  end
 end
 for part,box in pairs(dgHitboxes)do if not keep[part] or not part.Parent then pcall(function()box:Destroy()end);dgHitboxes[part]=nil end end
end)
connect(RS.Heartbeat,function(dt)
 if dead then return end
 -- Freecam roda no RenderStep apos a camera, evitando atraso e sobrescrita.
 dgElapsed=dgElapsed+dt;if dgElapsed<1.75 then return end;dgElapsed=0
 local hasActive=dg.boxes or dg.bags or dg.cabinets or dg.marks
 local rootPart=me.Character and me.Character:FindFirstChild('HumanoidRootPart')
 if not rootPart then return end
 for o,m in pairs(dgMarkers)do if not o.Parent or (m.kind~='manual' and not dg[m.kind]) then dgClear(o)end end
 if not hasActive then return end
 dgEnsureIndex()
 local count=0
 for o,kind in pairs(dgKnownObjects)do
  if o.Parent and dg[kind] and not o:IsDescendantOf(me.Character) then
   local pos,part=dgPosition(o)
   if pos and part and (pos-rootPart.Position).Magnitude<1300 then
    if not dgMarkers[o] then
     if kind=='cabinets' then
      -- Chams real: preenchimento no objeto 3D, visivel atraves de paredes.
      local adorn=o
      if o:IsA('BasePart') then
       local parent=o.Parent
       if parent and parent:IsA('Model') and parent:GetExtentsSize().Magnitude<=32 then adorn=parent end
      end
      local h=mk('Highlight',workspace,{
       Name='NeroCabinetChams',Adornee=adorn,
       Enabled=true,DepthMode=Enum.HighlightDepthMode.AlwaysOnTop,
       FillColor=Color3.fromRGB(172,64,240),OutlineColor=Color3.fromRGB(255,174,255),
       FillTransparency=.35,OutlineTransparency=0
      })
      dgMarkers[o]={h,kind=kind}
     else
      local h=mk('Highlight',dgControlGui,{Adornee=o,DepthMode=Enum.HighlightDepthMode.AlwaysOnTop,FillTransparency=.85,OutlineTransparency=.1,OutlineColor=Color3.fromRGB(90,185,255)})
      local bill=mk('BillboardGui',dgControlGui,{Adornee=part,AlwaysOnTop=true,Size=UDim2.fromOffset(165,22),StudsOffsetWorldSpace=Vector3.new(0,2.5,0)})
      local label=mk('TextLabel',bill,{Size=UDim2.fromScale(1,1),BackgroundTransparency=1,TextColor3=Color3.fromRGB(160,215,255),TextStrokeTransparency=.2,TextSize=11,TextTruncate=Enum.TextTruncate.AtEnd})
      dgMarkers[o]={h,bill,label,kind=kind}
     end
    end
    local entry=dgMarkers[o]
    if entry[3] then
     local owner=''
     if kind=='bags' then local a=o:GetAttribute('OwnerName') or o:GetAttribute('PlayerName');if type(a)=='string' then owner=' ('..a..')'end end
     entry[3].Text=o.Name..owner..' | '..math.floor((pos-rootPart.Position).Magnitude)..' studs'
    end
    count=count+1;if count>=100 then break end
   end
  end
 end
end)
local neroCapsPriority=false
local dgHarvestTarget=nil
local dgHarvestReady=false
RS:BindToRenderStep('NeroV14HarvestAim',Enum.RenderPriority.Camera.Value+2,function(dt)
 if dead or dg.freecam or (neroCapsPriority and not C.autoFarm) then
  dgHarvestTarget=nil;dgHarvestReady=false;return
 end
 -- Reutiliza o mesmo sistema otimizado, priorizando APENAS o alvo do Auto Farm.
 -- Nao procura novos objetos por frame durante o farm automatico.
 if C.autoFarm then
  if C.autoFarmAim and neroFarmAimActive and neroFarmAimWorld then
   local camera=workspace.CurrentCamera or cam
   if (neroFarmAimWorld-camera.CFrame.Position).Magnitude>.1 then
    local desired=CFrame.lookAt(camera.CFrame.Position,neroFarmAimWorld)
    camera.CFrame=camera.CFrame:Lerp(desired,1-math.exp(-math.min(dt,.05)*25))
   end
  end
  return
 end
 if not (dg.auto or dgHeld) then
  dgHarvestTarget=nil;dgHarvestReady=false;return
 end
 dgEnsureIndex()
 local rootPart=me.Character and me.Character:FindFirstChild('HumanoidRootPart')
 if not rootPart then return end
 local now=os.clock()
 if now-dgLastScan>=.13 then
  dgLastScan=now
  local best=230
  local selected=nil
  for o,kind in pairs(dgKnownObjects)do
   if kind=='marks' and o.Parent then
    local pos=dgPosition(o)
    if pos then
     local delta=pos-rootPart.Position
     if delta.Magnitude<=32 then
      local screen,on=cam:WorldToViewportPoint(pos)
      if on and screen.Z>0 then
       local d=(Vector2.new(screen.X,screen.Y)-cam.ViewportSize*.5).Magnitude
       if d<best then best=d;selected=o end
      end
     end
    end
   end
  end
  -- Mantem o mesmo ponto enquanto ele continuar valido.
  if dgHarvestTarget and dgHarvestTarget.Parent then
   local prev=dgPosition(dgHarvestTarget)
   if prev and (prev-rootPart.Position).Magnitude<=32 then
    local screen,on=cam:WorldToViewportPoint(prev)
    if on and screen.Z>0 then
     local d=(Vector2.new(screen.X,screen.Y)-cam.ViewportSize*.5).Magnitude
     if d<245 and (not selected or d<best+42)then selected=dgHarvestTarget end
    end
   end
  end
  dgHarvestTarget=selected
 end
 if dgHarvestTarget and dgHarvestTarget.Parent then
  local pos=dgPosition(dgHarvestTarget)
  if pos then
   local target=CFrame.lookAt(cam.CFrame.Position,pos)
   local speed=dgHeld and 11 or 7
   cam.CFrame=cam.CFrame:Lerp(target,1-math.exp(-math.min(dt,.05)*speed))
  end
 end
end)

-- NERO WALL ASSIST / escalada curta e somente junto a superficies solidas.
-- Nao altera colisoes, nao teleporta, nao altera gravidade global.
-- Em jogos com movimento controlado pelo servidor, pode ser ignorado.
local neroWallHeld=false
local neroWallHoldInput=nil
local neroWallTime=0
local neroWallLimit=3.15
local neroWallSpeed=12
local neroWallButton=button(gui,'ESCALAR',function()end)
neroWallButton.Name='NeroWallClimbButton'
neroWallButton.Size=UDim2.fromOffset(78,39)
neroWallButton.Position=UDim2.new(1,-90,.39,0)
neroWallButton.BackgroundColor3=Color3.fromRGB(31,93,107)
neroWallButton.TextSize=12
neroWallButton.Visible=false

local function neroWallSetHeld(on)
 if on and not neroWallHeld then neroWallTime=0 end
 neroWallHeld=on
 neroWallButton.Text=on and 'ESCALANDO' or 'ESCALAR'
end
connect(neroWallButton.InputBegan,function(i)
 if not C.wallAssist then return end
 if i.UserInputType==Enum.UserInputType.Touch or i.UserInputType==Enum.UserInputType.MouseButton1 then
  neroWallHoldInput=i
  neroWallSetHeld(true)
 end
end)
connect(neroWallButton.InputEnded,function(i)
 if i==neroWallHoldInput then
  neroWallHoldInput=nil
  neroWallSetHeld(false)
 end
end)
connect(UIS.InputBegan,function(i,processed)
 if not processed and C.wallAssist and i.KeyCode==Enum.KeyCode.V then neroWallSetHeld(true)end
end)
connect(UIS.InputEnded,function(i)
 if i==neroWallHoldInput then neroWallHoldInput=nil;neroWallSetHeld(false)end
 if i.KeyCode==Enum.KeyCode.V then neroWallSetHeld(false)end
end)
local neroWallVisibleTick=0
connect(RS.Heartbeat,function(dt)
 if dead then return end
 neroWallVisibleTick=neroWallVisibleTick+dt
 if neroWallVisibleTick>=.25 then
  neroWallVisibleTick=0
  neroWallButton.Visible=C.wallAssist and not dg.freecam
 end
 if not C.wallAssist or not neroWallHeld or dg.freecam or C.fly or C.noclip then
  if not C.wallAssist or dg.freecam or C.fly or C.noclip then neroWallSetHeld(false)end
  return
 end
 neroWallTime=neroWallTime+math.min(dt,.1)
 if neroWallTime>neroWallLimit then return end
 local ch,h,hrp=char()
 if not ch or not h or not hrp or h.Health<=0 or h.Sit then return end
 local state=h:GetState()
 if state==Enum.HumanoidStateType.Swimming or state==Enum.HumanoidStateType.Climbing or state==Enum.HumanoidStateType.Seated then return end
 local look=hrp.CFrame.LookVector
 local flat=Vector3.new(look.X,0,look.Z)
 if flat.Magnitude<.01 then return end
 flat=flat.Unit
 local params=RaycastParams.new()
 params.FilterType=Enum.RaycastFilterType.Exclude
 params.FilterDescendantsInstances={ch,cam}
 params.IgnoreWater=true
 local origin=hrp.Position
 local wall=workspace:Raycast(origin+Vector3.new(0,.65,0),flat*3.0,params)
 local v=hrp.AssemblyLinearVelocity
 if wall and wall.Instance.CanCollide and math.abs(wall.Normal.Y)<.3 then
  -- Empurrao vertical breve, sem ultrapassar as partes solidas.
  hrp.AssemblyLinearVelocity=Vector3.new(v.X,math.max(v.Y,neroWallSpeed),v.Z)
  return
 end
 -- Ao chegar na borda de uma parede, ajuda a apoiar-se no topo
 -- apenas se houver parede abaixo, plataforma em frente e espaco livre.
 local lower=workspace:Raycast(origin+Vector3.new(0,-1.65,0),flat*3.0,params)
 if not lower or not lower.Instance.CanCollide or math.abs(lower.Normal.Y)>.35 then return end
 local roofStart=origin+flat*2.65+Vector3.new(0,3.2,0)
 local roof=workspace:Raycast(roofStart,Vector3.new(0,-6.0,0),params)
 if not roof or not roof.Instance.CanCollide or roof.Normal.Y<.7 then return end
 if roof.Position.Y>origin.Y+2.5 or roof.Position.Y<origin.Y-2.7 then return end
 local clearance=workspace:Raycast(origin+Vector3.new(0,1.1,0),flat*2.65,params)
 if clearance then return end
 hrp.AssemblyLinearVelocity=Vector3.new(flat.X*7,math.max(v.Y,8),flat.Z*7)
end)

local render
-- Alterna sem reconstruir a aba; a rolagem permanece no mesmo ponto.
local function dgToggleRow(label,key,change)
 local row=addRow(label,35)
 local b
 local function refresh()
  if b.Parent then b.Text=label..' : '..(dg[key] and 'ON' or 'OFF')end
 end
 b=button(row,'',function()
  if change then change(not dg[key]) else dg[key]=not dg[key]end
  refresh()
 end)
 b.Size=UDim2.new(1,-12,1,-8);b.Position=UDim2.fromOffset(6,4)
 table.insert(uiControls,refresh);refresh()
end
local function dgScanner()
 section('SCANNER DE OBJETOS')
 local row=addRow('Busca',36)
 local input=mk('TextBox',row,{Position=UDim2.fromOffset(8,4),Size=UDim2.new(1,-16,1,-8),PlaceholderText='Filtrar nome de objeto',Text=dgScanFilter,TextColor3=Color3.new(1,1,1),BackgroundColor3=Color3.fromRGB(35,49,68),ClearTextOnFocus=false,TextSize=12})
 connect(input.FocusLost,function()dgScanFilter=input.Text end)
 action('Atualizar scanner',function()dgScanFilter=input.Text;render('DEGRADE')end)
 local rootPart=me.Character and me.Character:FindFirstChild('HumanoidRootPart')
 if not rootPart then return end
 local found={}
 for i,o in ipairs(workspace:GetDescendants())do
  if o:IsA('BasePart') and not o:IsDescendantOf(me.Character) then
   local target=o:FindFirstAncestorOfClass('Model') or o
   local name=string.lower(target.Name)
   if dgScanFilter=='' or string.find(name,string.lower(dgScanFilter),1,true) then
    local dist=(o.Position-rootPart.Position).Magnitude
    if not found[target] or dist<found[target].dist then found[target]={dist=dist,obj=target} end
   end
  end
 end
 local sorted={}
 for _,v in pairs(found)do table.insert(sorted,v)end
 table.sort(sorted,function(a,b)return a.dist<b.dist end)
 for i=1,math.min(35,#sorted)do
  local item=sorted[i]
  action(item.obj.Name..' | '..math.floor(item.dist)..'m',function()
   if dgMarkers[item.obj] then dgClear(item.obj) else
    local pos,part=dgPosition(item.obj)
    if part then
     local h=mk('Highlight',dgControlGui,{Adornee=item.obj,DepthMode=Enum.HighlightDepthMode.AlwaysOnTop,FillTransparency=.7})
     local b=mk('BillboardGui',dgControlGui,{Adornee=part,AlwaysOnTop=true,Size=UDim2.fromOffset(160,22)})
     local t=mk('TextLabel',b,{Size=UDim2.fromScale(1,1),BackgroundTransparency=1,Text=item.obj.Name,TextColor3=Color3.new(1,1,1),TextSize=11})
     dgMarkers[item.obj]={h,b,t,kind='manual'}
    end
   end
  end)
 end
end


-- Nero V1.4 | FOV visual, Rival Tracker e Hotspots.
-- Tudo e integrado as abas existentes; nenhum painel flutuante adicional.
local function neroFovRing(color)
 local circle=mk('Frame',gui,{
  Name='FovRing',BackgroundTransparency=1,BorderSizePixel=0,
  AnchorPoint=Vector2.new(.5,.5),Visible=false,ZIndex=2
 })
 mk('UICorner',circle,{CornerRadius=UDim.new(1,0)})
 mk('UIStroke',circle,{Color=color,Thickness=1.7,Transparency=.1,ApplyStrokeMode=Enum.ApplyStrokeMode.Border})
 return circle
end
local neroLegitRing=neroFovRing(Color3.fromRGB(65,190,255))
local neroRageRing=neroFovRing(Color3.fromRGB(255,80,90))
connect(RS.RenderStepped,function()
 if dead then return end
 local v=cam.ViewportSize
 neroLegitRing.Visible=C.showLegitFov
 neroRageRing.Visible=C.showRageFov
 if C.showLegitFov then
  neroLegitRing.Position=UDim2.fromOffset(v.X*.5,v.Y*.5)
  neroLegitRing.Size=UDim2.fromOffset(C.legitFov*2,C.legitFov*2)
 end
 if C.showRageFov then
  neroRageRing.Position=UDim2.fromOffset(v.X*.5,v.Y*.5)
  neroRageRing.Size=UDim2.fromOffset(C.rageFov*2,C.rageFov*2)
 end
end)

-- Rival Tracker: apenas eliminações com credito verificavel no Humanoid.
-- Arquivo local por experiencia (GameId) e rival (UserId).
local neroRivals={}
local neroRivalSelected=nil
local neroGameKey=tostring(game.GameId>0 and game.GameId or game.PlaceId)
local neroRivalFile='Nero_RivalTracker_'..neroGameKey..'.json'
local neroRivalStored=type(writefile)=='function' and type(readfile)=='function'
local neroRivalHud=mk('Frame',gui,{
 Name='RivalTrackerHUD',AnchorPoint=Vector2.new(1,0),Position=UDim2.new(1,-14,0,44),
 Size=UDim2.fromOffset(234,27),BackgroundColor3=Color3.fromRGB(11,19,29),
 BackgroundTransparency=.3,BorderSizePixel=0,Visible=false,ZIndex=12
})
corner(neroRivalHud,6)
local neroRivalText=mk('TextLabel',neroRivalHud,{
 Position=UDim2.fromOffset(8,2),Size=UDim2.new(1,-16,1,-4),
 BackgroundTransparency=1,Text='',
 Font=Enum.Font.GothamMedium,TextSize=11,
 TextTruncate=Enum.TextTruncate.AtEnd,TextColor3=Color3.fromRGB(230,235,245),
 TextXAlignment=Enum.TextXAlignment.Center,ZIndex=13
})
local function neroLoadRivals()
 if not neroRivalStored then return end
 local ok,dat=pcall(function()return Http:JSONDecode(readfile(neroRivalFile))end)
 if not ok or type(dat)~='table' or type(dat.rivals)~='table' then return end
 for id,entry in pairs(dat.rivals)do
  if type(entry)=='table' and type(id)=='string' then
   local wins=tonumber(entry.wins)
   local losses=tonumber(entry.losses)
   if wins and losses then
    neroRivals[id]={wins=math.max(0,math.floor(wins)),losses=math.max(0,math.floor(losses)),name=tostring(entry.name or id)}
   end
  end
 end
end
neroLoadRivals()
local function neroSaveRivals()
 if not neroRivalStored then return end
 local data={version=1,gameId=neroGameKey,rivals=neroRivals}
 local ok,err=pcall(function()writefile(neroRivalFile,Http:JSONEncode(data))end)
 if not ok then warn('Nero rival save: '..tostring(err))end
end
local function neroRivalOnline(id)
 local p=P:GetPlayerByUserId(tonumber(id) or -1)
 return p~=nil and p~=me,p
end
local function neroUpdateRivalHud()
 if not C.rivalHud then neroRivalHud.Visible=false;return end
 local id=neroRivalSelected
 local ok,p=false,nil
 if id then ok,p=neroRivalOnline(id)end
 if not ok then
  id=nil;p=nil
  for _,candidate in ipairs(P:GetPlayers())do
   local key=tostring(candidate.UserId)
   local e=neroRivals[key]
   if candidate~=me and e and e.wins+e.losses>0 then id=key;p=candidate;break end
  end
 end
 neroRivalSelected=id
 if not id or not p then neroRivalHud.Visible=false;return end
 local entry=neroRivals[id]
 if not entry or entry.wins+entry.losses==0 then neroRivalHud.Visible=false;return end
 entry.name=p.DisplayName
 local displayName=string.sub(p.DisplayName,1,17)
 neroRivalText.Text=string.format('VOCE  %d   x   %s  %d',entry.wins,displayName,entry.losses)
 neroRivalHud.Visible=true
end
local function neroRivalRecord(p,ours)
 if not p or p==me or p.UserId<=0 then return end
 local id=tostring(p.UserId)
 local entry=neroRivals[id] or {wins=0,losses=0,name=p.DisplayName}
 entry.name=p.DisplayName
 if ours then entry.wins=entry.wins+1 else entry.losses=entry.losses+1 end
 neroRivals[id]=entry;neroRivalSelected=id
 neroSaveRivals();neroUpdateRivalHud()
end
local function neroKillerFromHumanoid(h)
 for _,tagName in ipairs({'creator','Creator','killer','Killer'})do
  local tag=h:FindFirstChild(tagName)
  if tag and tag:IsA('ObjectValue') and tag.Value and tag.Value:IsA('Player') then return tag.Value end
 end
 for _,attrName in ipairs({'KillerUserId','LastAttackerUserId'})do
  local id=h:GetAttribute(attrName)
  if typeof(id)=='number' and id>0 then return P:GetPlayerByUserId(id) end
 end
 return nil
end
local function neroWatchChar(p,ch)
 task.spawn(function()
  local h=ch:FindFirstChildOfClass('Humanoid') or ch:WaitForChild('Humanoid',8)
  if dead or not h or ch~=p.Character then return end
  connect(h.Died,function()
   if dead then return end
   local killer=neroKillerFromHumanoid(h)
   if not killer or killer==p then return end
   if killer==me and p~=me then neroRivalRecord(p,true)
   elseif p==me and killer~=me then neroRivalRecord(killer,false)end
  end)
 end)
end
local function neroWatchPlayer(p)
 connect(p.CharacterAdded,function(ch)neroWatchChar(p,ch)end)
 if p.Character then neroWatchChar(p,p.Character)end
end
for _,p in ipairs(P:GetPlayers())do neroWatchPlayer(p)end
connect(P.PlayerAdded,function(p)
 neroWatchPlayer(p);task.defer(neroUpdateRivalHud)
end)
connect(P.PlayerRemoving,function(p)
 if neroRivalSelected==tostring(p.UserId)then neroRivalSelected=nil end
 task.defer(neroUpdateRivalHud)
end)
neroUpdateRivalHud()
local neroRivalHudClock=0
connect(RS.Heartbeat,function(dt)
 neroRivalHudClock=neroRivalHudClock+dt
 if neroRivalHudClock>=2 then neroRivalHudClock=0;neroUpdateRivalHud()end
end)

-- Hotspots: densidade de nos de recurso que o cliente realmente carregou,
-- nao taxas de drop nem previsao de respawn do servidor.
local neroHotspots={}
local neroHotMarkers={}
for i=1,3 do
 local f=mk('TextLabel',gui,{
  Name='FarmHotspot'..i,Size=UDim2.fromOffset(212,25),Visible=false,
  BackgroundColor3=Color3.fromRGB(24,29,35),BackgroundTransparency=.22,
  TextColor3=Color3.fromRGB(255,219,91),TextSize=11,Font=Enum.Font.GothamBold,
  TextStrokeTransparency=.7,TextTruncate=Enum.TextTruncate.AtEnd,
  BorderSizePixel=0,ZIndex=3,AnchorPoint=Vector2.new(.5,1)
 })
 corner(f,5)
 neroHotMarkers[i]=f
end
local function neroOreKind(o)
 local n=string.lower(o.Name)
 if n=='metalore' then return 'metal' end
 if n=='sulfurore' then return 'sulfur' end
 if n=='stonerock' then return 'stone' end
end
local neroHotBusy=false
local neroHotClock=10
local function neroScanHotspots()
 if neroHotBusy or dead or not C.farmHotspots then return end
 neroHotBusy=true
 task.spawn(function()
  local ok,err=pcall(function()
   local root=me.Character and me.Character:FindFirstChild('HumanoidRootPart')
   if not root then return end
   local groups={}
   dgEnsureIndex()
   local n=0
   for o in pairs(neroOreIndex)do
    n=n+1;if n%100==0 then task.wait()end
    if dead or not C.farmHotspots then return end
    local kind=neroOreKind(o)
    if o.Parent and kind and (o:IsA('BasePart') or o:IsA('Model')) then
     local parent=o.Parent
     if not (parent and neroOreKind(parent)) then
      local part=orePart(o)
      if part and (part.Position-root.Position).Magnitude<=C.hotspotRange then
       local x,z=math.floor(part.Position.X/145),math.floor(part.Position.Z/145)
       local id=x..':'..z
       local group=groups[id]
       if not group then
        group={pos=Vector3.zero,amount=0,metal=0,sulfur=0,stone=0}
        groups[id]=group
       end
       group.amount=group.amount+1
       group.pos=group.pos+part.Position
       group[kind]=group[kind]+1
      end
     end
    end
   end
   local ranked={}
   for _,g in pairs(groups)do
    if g.amount>=3 then
     g.pos=g.pos/g.amount
     g.dist=(g.pos-root.Position).Magnitude
     table.insert(ranked,g)
    end
   end
   table.sort(ranked,function(a,b)
    if a.amount~=b.amount then return a.amount>b.amount end
    return a.dist<b.dist
   end)
   table.clear(neroHotspots)
   for i=1,math.min(3,#ranked)do neroHotspots[i]=ranked[i]end
  end)
  neroHotBusy=false
  if not ok then warn('Nero Hotspots: '..tostring(err))end
 end)
end
connect(RS.Heartbeat,function(dt)
 if dead then return end
 neroHotClock=neroHotClock+dt
 if neroHotClock>=9 then
  neroHotClock=0
  if C.farmHotspots then neroScanHotspots()
  else table.clear(neroHotspots)end
 end
end)
connect(RS.RenderStepped,function()
 if dead then return end
 local root=me.Character and me.Character:FindFirstChild('HumanoidRootPart')
 for i,marker in ipairs(neroHotMarkers)do
  local h=C.farmHotspots and neroHotspots[i]
  if h and root then
   local pt,on=cam:WorldToViewportPoint(h.pos)
   local v=cam.ViewportSize
   marker.Visible=on and pt.Z>0 and pt.X>0 and pt.Y>0 and pt.X<v.X and pt.Y<v.Y
   if marker.Visible then
    marker.Position=UDim2.fromOffset(pt.X,pt.Y-10)
    marker.Text=string.format('HOTSPOT %d | %d nos | %dm',i,h.amount,math.floor((h.pos-root.Position).Magnitude))
   end
  else marker.Visible=false end
 end
end)

render=function(tab)
 local scrollY=(selectedTab==tab) and content.CanvasPosition.Y or nil
 selectedTab=tab;clearRows();section(tab:upper())
 if tab=='Player' then
  check('WalkSpeed','speed');slider('Velocidade','speedValue',16,200,1)
  check('Infinite Jump','jump');check('JumpPower personalizado','jumpPower');slider('Forca do pulo','jumpValue',50,200,5)
  check('Gravidade personalizada','gravity');slider('Gravidade','gravityValue',0,196.2,5)
  check('Fly','fly');slider('Velocidade do Fly','flySpeed',10,150,5);check('NoClip fisico (personagem)','noclip')
  action('Fly + NoClip',function()local v=not C.fly;toggle('fly',v);toggle('noclip',v)end)
  check('Escalada controlada | parede/telhado','wallAssist')
  dgToggleRow('NoClip VISUAL / Freecam','freecam',dgCamera)
  slider('Velocidade do Freecam','freecamSpeed',10,160,5)
 elseif tab=='Legitbot' then
  check('Assistencia de camera','legit');check('Trava Caps Lock (fora do FOV)','capsLockAim');choice('Ponto Caps Lock','capsAimPoint',{'Centro','Cabeca'});check('Mostrar circulo FOV','showLegitFov');slider('FOV em pixels','legitFov',30,600,10);slider('Suavidade','legitSmooth',2,30,1);slider('Alcance','legitRange',0,1500,25)
  choice('Parte do corpo','legitPart',{'Head','HumanoidRootPart'});check('Wall Check','legitWall');check('Team Check','legitTeam')
  check('Prediction','prediction');slider('Prediction (segundos)','predictionTime',0,.35,.01)
  choice('Ativacao','aimMode',{'Segurar','Alternar','Sempre ativo'});check('Mira no celular','mobileAim')
 elseif tab=='Ragebot' then
  check('Camera snap','rage');check('Trava Caps Lock (fora do FOV)','capsLockAim');choice('Ponto Caps Lock','capsAimPoint',{'Centro','Cabeca'});check('Mostrar circulo FOV','showRageFov');slider('FOV em pixels','rageFov',30,800,10);slider('Alcance','rageRange',0,1500,25)
  choice('Parte do corpo','ragePart',{'Head','HumanoidRootPart'});check('Wall Check','rageWall');check('Team Check','rageTeam')
 elseif tab=='Players' then
  check('Rival Tracker minimalista','rivalHud');check('ESP principal','esp');check('Nomes','names');check('Vida','health');check('Box ESP','boxes');check('Distancia','distance');check('Chams','chams');check('Skeleton R6 / R15','skeleton');check('Tracers','tracers')
  check('Look Direction','look');check('LOOKING / LOCKING estimado','awareness');check('Team Check','teamCheck');check('Visible Only','visibleOnly');slider('Alcance','espRange',0,1500,25);slider('Opacidade','opacity',20,100,5)
  check('Box vermelha se visivel','espVisibleRed');check('Tracer vermelho se visivel','espTracerVisibleRed');colorChoice('Cor Box','boxColor');colorChoice('Cor Chams','chamColor');colorChoice('Cor Skeleton','skeletonColor');colorChoice('Cor Tracer','tracerColor')
  check('Radar 2D','radar');check('Setas fora da tela','arrows');check('Target Info','targetInfo');check('Smart ESP','smartEsp')
 elseif tab=='DEGRADE' then
  check('ESP de minerios','oreMarkers');check('Ferro','oreIron');check('Enxofre','oreSulfur');check('Pedra','oreStone');slider('Alcance dos minerios','oreRange',100,3000,100)
  action('Limpar marcadores',clearOre)
  section('ESP DEGRADE')
  for _,k in ipairs({'boxes','bags','cabinets','marks','auto'})do dgToggleRow(dgNames[k],k)end
  section('HOTSPOTS DE MINERIOS')
  check('Marcar concentracoes de minerios','farmHotspots');slider('Alcance hotspots','hotspotRange',300,2000,100)
  section('HITBOX VISUAL')
  dgToggleRow('Mostrar hitbox de pedra/madeira','hitbox')
  section('AUTO FARM | SEM FLY / SEM TELEPORTE')
  check('AUTO FARM: iniciar/parar','autoFarm')
  check('Coletar madeira','autoFarmWood')
  check('Coletar enxofre','autoFarmSulfur')
  check('Coletar ferro','autoFarmIron')
  check('Coletar pedra','autoFarmStone')
  check('Trocar machado / picareta automaticamente','autoFarmSwitchTools')
  check('Mira de recursos durante Auto Farm','autoFarmAim')
  check('Buscar outros recursos identificados','autoFarmExplore')
  slider('Velocidade caminhada do Auto Farm','autoFarmWalkSpeed',12,30,1)
  slider('Area de exploracao a pe','autoFarmExploreRadius',60,400,20)
  choice('Modo de limite','autoFarmGoalMode',{'Ilimitado','Itens','Alvos'})
  section('META DE ITENS (so com inventario legivel)')
  slider('Meta madeira (itens)','autoFarmGoalWood',100,10000,100)
  slider('Meta enxofre (itens)','autoFarmGoalSulfur',100,10000,100)
  slider('Meta ferro (itens)','autoFarmGoalIron',100,10000,100)
  slider('Meta pedra (itens)','autoFarmGoalStone',100,10000,100)
  section('META DE ALVOS (tentativas, nao itens)')
  slider('Arvores a trabalhar','autoFarmTargetWood',1,50,1)
  slider('Nos de enxofre a trabalhar','autoFarmTargetSulfur',1,50,1)
  slider('Nos de ferro a trabalhar','autoFarmTargetIron',1,50,1)
  slider('Nos de pedra a trabalhar','autoFarmTargetStone',1,50,1)
  choice('Modo de bater','autoFarmAttackMode',{'Auto','Tool','Clique'})
  slider('Intervalo de golpes','autoFarmAttackInterval',.4,1.5,.1)
  slider('Raio de busca (studs)','autoFarmRange',60,900,20)
  local farmRow=addRow('Estado Auto Farm',32)
  local farmLabel=text(farmRow,'AUTO FARM: '..neroFarmStatus,11,Color3.fromRGB(145,235,168),true)
  farmLabel.Position=UDim2.fromOffset(9,5)
  farmLabel.Size=UDim2.new(1,-18,1,-10)
  local diagRow=addRow('Diagnostico',46)
  local diagLabel=text(diagRow,'',10,Color3.fromRGB(225,191,141),false)
  diagLabel.Position=UDim2.fromOffset(9,4)
  diagLabel.Size=UDim2.new(1,-18,1,-8)
  diagLabel.TextWrapped=true
  local farmStatusClock=0
  local farmStatusConn
  farmStatusConn=RS.Heartbeat:Connect(function(dt)
   if not farmRow.Parent then farmStatusConn:Disconnect();return end
   farmStatusClock=farmStatusClock+dt
   if farmStatusClock<.25 then return end
   farmStatusClock=0
   farmLabel.Text='FARM: '..neroFarmStatus
   diagLabel.Text='ULTIMA ROTA: '..neroFarmNavDiag
  end)
  local progressRow=addRow('Progresso do Auto Farm',74)
  local progressLabel=text(progressRow,'',10,Color3.fromRGB(210,225,235),false)
  progressLabel.Position=UDim2.fromOffset(9,4)
  progressLabel.Size=UDim2.new(1,-18,1,-8)
  progressLabel.TextWrapped=true
  local progressClock=0
  local progressConn
  progressConn=RS.Heartbeat:Connect(function(dt)
   if not progressRow.Parent then progressConn:Disconnect();return end
   progressClock=progressClock+dt
   if progressClock<.4 then return end
   progressClock=0
   local parts={}
   for _,entry in ipairs({{'wood','Mad'}, {'sulfur','Enx'}, {'iron','Fer'}, {'stone','Ped'}})do
    local k,label=entry[1],entry[2]
    if C.autoFarmGoalMode=='Alvos' then
     local limit=C[k=='wood' and 'autoFarmTargetWood' or k=='sulfur' and 'autoFarmTargetSulfur' or k=='iron' and 'autoFarmTargetIron' or 'autoFarmTargetStone']
     table.insert(parts,label..' '..neroFarmTargetCount[k]..'/'..limit..' alvos')
    elseif C.autoFarmGoalMode=='Itens' then
     local amount=neroFarmMeasured[k] and tostring(neroFarmCollected[k]) or '?'
     local limit=C[k=='wood' and 'autoFarmGoalWood' or k=='sulfur' and 'autoFarmGoalSulfur' or k=='iron' and 'autoFarmGoalIron' or 'autoFarmGoalStone']
     table.insert(parts,label..' '..amount..'/'..limit..' itens')
    else
     table.insert(parts,label..' '..neroFarmTargetCount[k]..' alvos tentados')
    end
   end
   progressLabel.Text=table.concat(parts,' | ')
  end)
  action('PARAR FARM AGORA',function()toggle('autoFarm',false)end)
  section('COLETA')
  local aimRow=addRow('Segurar Aim Assist',38)
  local aimBtn=button(aimRow,'SEGURAR AIM ASSIST',function()end)
  aimBtn.Size=UDim2.new(1,-12,1,-6);aimBtn.Position=UDim2.fromOffset(6,3)
  connect(aimBtn.InputBegan,function(i)if i.UserInputType==Enum.UserInputType.Touch or i.UserInputType==Enum.UserInputType.MouseButton1 then dgHeld=true end end)
  connect(aimBtn.InputEnded,function(i)if i.UserInputType==Enum.UserInputType.Touch or i.UserInputType==Enum.UserInputType.MouseButton1 then dgHeld=false end end)
  section('MOVIMENTACAO')
  check('Escalada de paredes / telhados','wallAssist')
  dgScanner()
 elseif tab=='Inicio' then
  action('Abrir ESP',function()render('Players')end)
  action('Abrir minerios',function()render('DEGRADE')end)
  action('PANIC: desligar tudo',function()stopAll()end)
 elseif tab=='Misc' then
  check('FullBright','fullbright');slider('FOV da camera','fov',50,120,5);check('FPS na tela','fps');check('Performance Mode','performance')
  action('Restaurar iluminacao e camera',function()toggle('fullbright',false);for k,v in pairs(savedLighting)do Lighting[k]=v end;C.fov=savedFov;cam.FieldOfView=savedFov;render('Misc')end)
 elseif tab=='Settings' then
  section('INTERFACE');slider('Escala da UI','uiScale',.7,1.2,.05);slider('Opacidade do fundo','uiOpacity',60,100,5);colorChoice('Cor principal','color')
  section('ATALHOS');for _,item in ipairs({{'Fly','fly'},{'Infinite Jump','jump'},{'WalkSpeed','speed'},{'NoClip fisico','noclip'},{'Freecam visual / tecla rapida','freecam'},{'Legitbot','legit'},{'Ragebot','rage'},{'ESP','esp'},{'Panic','panic'},{'Quick Bar','quickbar'}})do keybind(item[1],item[2])end
  section('ACESSO RAPIDO')
  check('Mostrar barra de clique rapido','quickbar')
  action('Ativar/desativar Freecam visual',function()dgCamera(not dg.freecam)end)
  section('PERFIS');action('Salvar configuracao',save);action('Carregar configuracao',function()load();render('Settings')end)
  action('Restaurar padroes',function()stopAll();for k,v in pairs(defaults)do C[k]=v end;C.binds={};render('Settings')end)
  action('UNLOAD: remover painel',function()_G.NeroV1Unload()end)
 end
 if scrollY and scrollY>0 then
  task.defer(function()
   RS.Heartbeat:Wait()
   if dead or selectedTab~=tab or not content.Parent then return end
   local maxY=math.max(0,content.AbsoluteCanvasSize.Y-content.AbsoluteWindowSize.Y)
   content.CanvasPosition=Vector2.new(0,math.min(scrollY,maxY))
  end)
 end
end
for _,tab in ipairs({'Inicio','Player','Legitbot','Ragebot','Players','DEGRADE','Misc','Settings'})do
 local b=button(tabs,tab,function()render(tab)end);b.Size=UDim2.fromOffset(91,30)
end
local quickButtons={}
for _,it in ipairs({{'FLY','fly'},{'JUMP','jump'},{'SPEED','speed'},{'ESP','esp'},{'CAM','freecam'},{'PANIC','panic'}})do
 local b=button(quick,it[1],function()
  if it[2]=='panic' then stopAll()
  elseif it[2]=='freecam' then dgCamera(not dg.freecam)
  else toggle(it[2],not C[it[2]]) end
 end)
 b.Size=UDim2.fromOffset(62,30)
 quickButtons[it[2]]=b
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
 local delta=b-a
 local len=delta.Magnitude
 frame.Visible=len>1
 if len<=1 then return end
 -- Roblox rotates UI frames around their center: place the center at midpoint.
 frame.AnchorPoint=Vector2.new(.5,.5)
 frame.Position=UDim2.fromOffset((a.X+b.X)/2,(a.Y+b.Y)/2)
 frame.Size=UDim2.fromOffset(len,2)
 frame.Rotation=math.deg(math.atan2(delta.Y,delta.X))
 frame.BackgroundColor3=col
end
local function hideESP(obj)
 for _,k in ipairs({'box','name','hpBg','dist','look'})do obj[k].Visible=false end;obj.highlight.Enabled=false
 if obj.tracer then obj.tracer.Visible=false end;if obj.gaze then obj.gaze.Visible=false end;if obj.bones then for _,v in ipairs(obj.bones)do v.Visible=false end end
end
local neroSightCache={}
local neroLastSightTick=0
local function updateESP()
 local _,_,myRoot=char();if not myRoot then return end
 local now=os.clock()
 local count=0
 for _,p in ipairs(P:GetPlayers())do
  if p~=me then
   local obj=getESP(p);hideESP(obj)
   local ch=p.Character;local h=ch and ch:FindFirstChildOfClass('Humanoid');local rootPart=ch and ch:FindFirstChild('HumanoidRootPart');local head=ch and ch:FindFirstChild('Head')
   if C.esp and isEnemy(p,C.teamCheck) and h and h.Health>0 and rootPart and head then
    local dist=(rootPart.Position-myRoot.Position).Magnitude;local pt,on=cam:WorldToViewportPoint(rootPart.Position)
    local needsSight=C.visibleOnly or (C.espVisibleRed and C.boxes) or (C.espTracerVisibleRed and C.tracers)
    local cache=neroSightCache[p]
    local sight=false
    if needsSight then
     if not cache or cache.ch~=ch or now-cache.time>=.07 then
      sight=visible(head,ch)
      neroSightCache[p]={ch=ch,time=now,result=sight}
     else sight=cache.result end
    end
    if dist<=C.espRange and on and pt.Z>0 and (not C.visibleOnly or sight)then
     -- Calcula os limites pela projecao de partes reais do corpo.
     -- Ignora acessorios, armas e HumanoidRootPart, evitando caixas gigantes.
     local minX,maxX,minY,maxY=math.huge,-math.huge,math.huge,-math.huge
     local bodyNames=h.RigType==Enum.HumanoidRigType.R15 and
      {'Head','UpperTorso','LowerTorso','LeftHand','RightHand','LeftUpperArm','RightUpperArm','LeftFoot','RightFoot'} or
      {'Head','Torso','Left Arm','Right Arm','Left Leg','Right Leg'}
     for _,name in ipairs(bodyNames)do
      local part=ch:FindFirstChild(name)
      if part and part:IsA('BasePart') then
       local halfX=part.Size.X*.52
       local halfY=part.Size.Y*.52
       local center=part.Position
       -- Pontos extremos em camera (com 4 projecoes por parte).
       for _,offset in ipairs({
        Vector3.new(0,halfY,0),Vector3.new(0,-halfY,0),
        part.CFrame.RightVector*halfX,part.CFrame.RightVector*-halfX
       })do
        local v=cam:WorldToViewportPoint(center+offset)
        if v.Z>0 then
         minX=math.min(minX,v.X);maxX=math.max(maxX,v.X)
         minY=math.min(minY,v.Y);maxY=math.max(maxY,v.Y)
        end
       end
      end
     end
     if minX==math.huge then
      local top=cam:WorldToViewportPoint(head.Position+Vector3.new(0,1,0))
      local bottomPt=cam:WorldToViewportPoint(rootPart.Position-Vector3.new(0,3,0))
      minY=math.min(top.Y,bottomPt.Y);maxY=math.max(top.Y,bottomPt.Y)
      minX=pt.X-(maxY-minY)*.26;maxX=pt.X+(maxY-minY)*.26
     end
     local pad=math.clamp((maxY-minY)*.035,2,9)
     local x=minX-pad;local y=minY-pad
     local width=math.max(9,maxX-minX+pad*2)
     local height=math.max(12,maxY-minY+pad*2)
     local bottom=Vector3.new(pt.X,y+height,pt.Z)
     obj.box.Position=UDim2.fromOffset(x,y);obj.box.Size=UDim2.fromOffset(width,height);obj.box.Visible=C.boxes
     obj.box.UIStroke.Color=sight and Color3.fromRGB(255,45,55) or C.boxColor
     obj.box.UIStroke.Thickness=sight and 3.5 or 1
     obj.box.UIStroke.Transparency=1-C.opacity/100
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
     if obj.tracer then obj.tracer.Visible=C.tracers;if C.tracers and pt.Z>0 then drawLine(obj.tracer,Vector2.new(cam.ViewportSize.X/2,cam.ViewportSize.Y),Vector2.new(pt.X,bottom.Y),(C.espTracerVisibleRed and sight) and Color3.fromRGB(255,45,55) or C.tracerColor);obj.tracer.Size=UDim2.fromOffset(obj.tracer.Size.X.Offset,(C.espTracerVisibleRed and sight) and 4 or 2)end end
     if obj.gaze then local a=cam:WorldToViewportPoint(head.Position);local b=cam:WorldToViewportPoint(head.Position+head.CFrame.LookVector*8);obj.gaze.Visible=C.look;if C.look and a.Z>0 and b.Z>0 then drawLine(obj.gaze,Vector2.new(a.X,a.Y),Vector2.new(b.X,b.Y),C.color)end end
     if obj.bones then
      local pairsR15={{'Head','UpperTorso'},{'UpperTorso','LowerTorso'},{'UpperTorso','LeftUpperArm'},{'LeftUpperArm','LeftLowerArm'},{'UpperTorso','RightUpperArm'},{'RightUpperArm','RightLowerArm'},{'LowerTorso','LeftUpperLeg'},{'LowerTorso','RightUpperLeg'}}
      local pairsR6={{'Head','Torso'},{'Torso','Left Arm'},{'Torso','Right Arm'},{'Torso','Left Leg'},{'Torso','Right Leg'}}
      local joints=h.RigType==Enum.HumanoidRigType.R15 and pairsR15 or pairsR6
      for i,line in ipairs(obj.bones)do local j=joints[i];local a=j and ch:FindFirstChild(j[1]);local b=j and ch:FindFirstChild(j[2]);line.Visible=C.skeleton and a~=nil and b~=nil and (not C.smartEsp or dist<500);if line.Visible then local ap=cam:WorldToViewportPoint(a.Position);local bp=cam:WorldToViewportPoint(b.Position);if ap.Z>0 and bp.Z>0 then drawLine(line,Vector2.new(ap.X,ap.Y),Vector2.new(bp.X,bp.Y),C.skeletonColor) else line.Visible=false end end end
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
local function updateQuick()
 quick.Visible=C.quickbar
 for k,b in pairs(quickButtons)do
  if k~='panic' then
   local enabled=(k=='freecam') and dg.freecam or C[k]
   b.BackgroundColor3=enabled and Color3.fromRGB(20,95,145) or Color3.fromRGB(30,43,60)
  end
 end
end
local function handleKey(i,processed)
 if i.UserInputType~=Enum.UserInputType.Keyboard then return end
 if i.KeyCode==Enum.KeyCode.RightShift then root.Visible=not root.Visible;return end
 if processed or UIS:GetFocusedTextBox() then return end
 for k,v in pairs(C.binds)do
  if v==i.KeyCode.Name then
   if k=='panic' then stopAll()
   elseif k=='quickbar' then toggle('quickbar',not C.quickbar)
   elseif k=='freecam' then dgCamera(not dg.freecam)
   else toggle(k,not C[k])end
  end
 end
end
connect(UIS.InputBegan,handleKey)
connect(UIS.JumpRequest,function()if C.jump and not dg.freecam then local _,h=char();if h then h:ChangeState(Enum.HumanoidStateType.Jumping)end end end)
local dragStart,frameStart
connect(header.InputBegan,function(i)if i.UserInputType==Enum.UserInputType.Touch or i.UserInputType==Enum.UserInputType.MouseButton1 then dragActive=true;dragStart=i.Position;frameStart=root.Position end end)
connect(UIS.InputChanged,function(i)if dragActive and (i.UserInputType==Enum.UserInputType.Touch or i.UserInputType==Enum.UserInputType.MouseMovement)then local d=i.Position-dragStart;root.Position=UDim2.new(frameStart.X.Scale,frameStart.X.Offset+d.X,frameStart.Y.Scale,frameStart.Y.Offset+d.Y)end end)
connect(UIS.InputEnded,function(i)if i.UserInputType==Enum.UserInputType.Touch or i.UserInputType==Enum.UserInputType.MouseButton1 then dragActive=false end end)
local tickCounter=0;local radarTick=0;local movementTick=0;local lightingTick=0
connect(RS.Heartbeat,function(dt)
 if dead then return end
 pcall(updateOre,dt)
 local ch,h,r=char()
 if dg.freecam then
  -- Bloqueia movimentos enviados pelo avatar durante visualizacao livre.
  dgFreeFreezeAvatar()
 elseif h and r then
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
 -- A geometria de ESP e desenhada no passo de renderizacao, nao no Heartbeat.
 -- Isso remove o atraso de 45 a 160 ms das caixas e dos tracers.
 if radarTick>=.3 then radarTick=0;if C.radar then pcall(updateRadar)else radarFrame.Visible=false end;if C.arrows then pcall(updateArrows)end;if C.targetInfo then pcall(updateTargetInfo)else targetLabel.Visible=false end;updateQuick()end
end)
local aimCache=nil;local aimClock=0;local aimToggle=false
local neroCapsHeld=false;local neroCapsTouchHeld=false;local neroCapsTouchInput=nil
local neroCapsTarget=nil;local neroCapsScanClock=0
local neroCapsRigWasRage=nil;local neroWasHoldingCaps=false

-- A trava ignora apenas o circulo de FOV: respeita distancia,
-- time e Wall Check configurados para o Legitbot / Ragebot.
-- Caps Lock mira no centro fisico do corpo, nunca em previsao de movimento.
local function neroCapsAimPart(part)
 local ch=part and part.Parent
 if not ch then return part end
 if C.capsAimPoint=='Cabeca' then
  return ch:FindFirstChild('Head') or part
 end
 return ch:FindFirstChild('UpperTorso') or ch:FindFirstChild('Torso')
     or ch:FindFirstChild('HumanoidRootPart') or part
end

local function neroValidCapsTarget(part,rage)
 if not part or not part.Parent or not part:IsA('BasePart') then return false end
 local ch=part.Parent
 local p=P:GetPlayerFromCharacter(ch)
 if not p or p==me then return false end
 local team=rage and C.rageTeam or C.legitTeam
 local wall=rage and C.rageWall or C.legitWall
 local partName=rage and C.ragePart or C.legitPart
 if not isEnemy(p,team) or part.Name~=partName then return false end
 local h=ch:FindFirstChildOfClass('Humanoid')
 local _,_,myRoot=char()
 if not h or h.Health<=0 or not myRoot then return false end
 local range=rage and C.rageRange or C.legitRange
 if (part.Position-myRoot.Position).Magnitude>range then return false end
 local aimPart=neroCapsAimPart(part)
 if not aimPart then return false end
 if wall and not visible(aimPart,ch) then return false end
 return true
end

local function neroFindCapsTarget(rage)
 local _,_,rootPart=char()
 if not rootPart then return nil end
 local partName=rage and C.ragePart or C.legitPart
 local maxRange=rage and C.rageRange or C.legitRange
 local viewportCenter=cam.ViewportSize*.5
 local onScreenBest=nil
 local bestScreenScore=math.huge
 local nearbyBest=nil
 local bestWorldDistance=maxRange
 for _,p in ipairs(P:GetPlayers())do
  if p~=me and p.Character then
   local part=p.Character:FindFirstChild(partName)
   if part and part:IsA('BasePart') then
    local dist=(part.Position-rootPart.Position).Magnitude
    if dist<=maxRange and neroValidCapsTarget(part,rage) then
     if dist<bestWorldDistance then bestWorldDistance=dist;nearbyBest=part end
     local body=neroCapsAimPart(part)
     local projected,on=cam:WorldToViewportPoint(body.Position)
     if on and projected.Z>0 then
      -- Um alvo na tela recebe prioridade em vez de outro escondido atras da camera.
      local delta=(Vector2.new(projected.X,projected.Y)-viewportCenter).Magnitude
      local score=delta+dist*.12
      if score<bestScreenScore then bestScreenScore=score;onScreenBest=part end
     end
    end
   end
  end
 end
 return onScreenBest or nearbyBest
end

-- Em celular, um botao discreto funciona como Caps Lock segurado.
local neroCapsButton=button(gui,'TRAVAR',function()end)
neroCapsButton.Name='NeroCapsHold'
neroCapsButton.Size=UDim2.fromOffset(73,35)
neroCapsButton.Position=UDim2.fromOffset(9,145)
neroCapsButton.TextSize=11
neroCapsButton.BackgroundColor3=Color3.fromRGB(24,81,121)
neroCapsButton.Visible=false
connect(neroCapsButton.InputBegan,function(i)
 if (i.UserInputType==Enum.UserInputType.Touch or i.UserInputType==Enum.UserInputType.MouseButton1) and C.capsLockAim then
  neroCapsTouchInput=i;neroCapsTouchHeld=true
 end
end)
local function neroReleaseCapsTouch(i)
 if neroCapsTouchInput==i then neroCapsTouchInput=nil;neroCapsTouchHeld=false end
end
connect(neroCapsButton.InputEnded,neroReleaseCapsTouch)
connect(UIS.InputEnded,neroReleaseCapsTouch)
connect(UIS.InputBegan,function(i,gp)
 if i.KeyCode==Enum.KeyCode.CapsLock and not UIS:GetFocusedTextBox() then
  neroCapsHeld=true
 end
 if not gp and i.UserInputType==Enum.UserInputType.MouseButton2 and C.aimMode=='Alternar' then aimToggle=not aimToggle end
end)
connect(UIS.InputEnded,function(i)
 if i.KeyCode==Enum.KeyCode.CapsLock then neroCapsHeld=false end
end)
connect(UIS.WindowFocusReleased,function()
 neroCapsHeld=false;neroCapsTouchHeld=false;neroCapsTouchInput=nil
 neroCapsTarget=nil;neroWasHoldingCaps=false
end)

RS:BindToRenderStep('NeroV14AimCamera',Enum.RenderPriority.Camera.Value+1,function(dt)
 if dead then return end
 cam=workspace.CurrentCamera or cam
 local rage=C.rage;local legit=C.legit
 local buttonVisible=C.capsLockAim and (rage or legit) and not dg.freecam
 neroCapsButton.Visible=buttonVisible
 if not C.capsLockAim then neroCapsTouchHeld=false end
 local capsActive=buttonVisible and (neroCapsHeld or neroCapsTouchHeld)
 neroCapsPriority=capsActive
 neroCapsButton.Text=capsActive and 'TRAVADO' or 'TRAVAR'
 neroCapsButton.BackgroundColor3=capsActive and Color3.fromRGB(156,48,69) or Color3.fromRGB(24,81,121)
 if dg.freecam then neroCapsTarget=nil;neroWasHoldingCaps=false;return end
 local active=C.aimMode=='Sempre ativo' or (C.aimMode=='Alternar' and aimToggle) or (C.aimMode=='Segurar' and UIS:IsMouseButtonPressed(Enum.UserInputType.MouseButton2)) or C.mobileAim
 if capsActive then
  if not neroWasHoldingCaps or neroCapsRigWasRage~=rage then
   neroCapsTarget=nil;neroCapsScanClock=1;aimCache=nil
  end
  neroCapsRigWasRage=rage;neroWasHoldingCaps=true
  neroCapsScanClock=neroCapsScanClock+dt
  if not neroValidCapsTarget(neroCapsTarget,rage) then neroCapsTarget=nil end
  if not neroCapsTarget and neroCapsScanClock>=.14 then
   neroCapsScanClock=0
   neroCapsTarget=neroFindCapsTarget(rage)
  end
  if neroCapsTarget then
   -- Somente ponto atual do corpo, sem offset por velocidade/prediction.
   local bodyPart=neroCapsAimPart(neroCapsTarget)
   local aimPos=bodyPart and bodyPart.Position
   if aimPos and (aimPos-cam.CFrame.Position).Magnitude>.01 then
    cam.CFrame=CFrame.lookAt(cam.CFrame.Position,aimPos)
   end
  end
 else
  if neroWasHoldingCaps then
   neroCapsTarget=nil;aimCache=nil;aimClock=.2
  end
  neroWasHoldingCaps=false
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
 end
end)
-- Posição da câmera e do personagem finalizadas neste frame:
-- atualizar caixas e tracer depois da camera, em vez de no Heartbeat.
RS:BindToRenderStep('NeroV14EspVisual',Enum.RenderPriority.Camera.Value+3,function()
 if dead then return end
 cam=workspace.CurrentCamera or cam
 if C.esp then
  local ok,err=pcall(updateESP)
  if not ok and not _G.NeroEspFrameErrorShown then
   _G.NeroEspFrameErrorShown=true;warn('Nero ESP render: '..tostring(err))
  end
 else
  for _,obj in pairs(espObjects)do hideESP(obj)end
 end
end)
connect(P.PlayerRemoving,function(p)neroSightCache[p]=nil;local o=espObjects[p];if o then hideESP(o);for _,v in pairs(o)do if typeof(v)=='Instance' then v:Destroy()end end;espObjects[p]=nil end end)
_G.NeroV1Unload=function()
 if dead then return end;dead=true;RS:UnbindFromRenderStep('NeroV14HarvestAim');RS:UnbindFromRenderStep('NeroV14EspVisual');RS:UnbindFromRenderStep('NeroV14AimCamera');stopAll();clearOre();for _,c in ipairs(connections)do pcall(function()c:Disconnect()end)end
 for _,d in ipairs(drawings)do pcall(function()d:Remove()end)end
 for _,o in pairs(espObjects)do for _,v in pairs(o)do if typeof(v)=='Instance' then pcall(function()v:Destroy()end)end end end
 pcall(function()local _,h=char();if h then h.PlatformStand=false;h.WalkSpeed=16;h.JumpPower=50 end end)
 pcall(function()dgCamera(false);dgControlGui:Destroy()end);gui:Destroy();_G.NeroV1Unload=nil
end
render('Inicio');updateFlyButtons();notify('PRONTO')

-- Nero V1.4 Black Cat cosmetic extension; V1.3 initialization remains intact.
task.defer(function()
 local ok,err=pcall(function()
  local TS=game:GetService('TweenService')
  if dead or not root or not root.Parent then return end
  brand.Text='NERO V1.4 / BLACK CAT'
  local cat=mk('Frame',root,{Name='BlackCatMascot',Size=UDim2.fromOffset(86,80),Position=UDim2.new(1,-145,0,-68),BackgroundTransparency=1,ZIndex=12})
  local blue=Color3.fromRGB(74,165,255)
  local black=Color3.fromRGB(9,13,24)
  local function part(name,w,h,x,y,color,r,rot)
   local p=mk('Frame',cat,{Name=name,Size=UDim2.fromOffset(w,h),Position=UDim2.fromOffset(x,y),BackgroundColor3=color,BorderSizePixel=0,ZIndex=13,Rotation=rot or 0})
   corner(p,r or 8)
   return p
  end
  local tail=part('Tail',12,49,64,26,black,9,24)
  part('Body',54,42,16,32,black,21)
  part('EarL',20,23,19,6,black,4,-24)
  part('EarR',20,23,49,6,black,4,24)
  local head=part('Head',61,48,13,13,black,22)
  local eyeL=part('EyeL',9,13,27,33,blue,7)
  local eyeR=part('EyeR',9,13,53,33,blue,7)
  part('Nose',5,4,42,47,blue,4)
  part('PawL',17,12,20,64,black,8)
  part('PawR',17,12,50,64,black,8)
  local tailTween=TS:Create(tail,TweenInfo.new(1.3,Enum.EasingStyle.Sine,Enum.EasingDirection.InOut,-1,true),{Rotation=-20})
  tailTween:Play()
  local tap=mk('TextButton',cat,{Size=UDim2.fromScale(1,1),BackgroundTransparency=1,Text='',ZIndex=15})
  connect(tap.Activated,function()
   if dead then return end
   TS:Create(head,TweenInfo.new(.16,Enum.EasingStyle.Quad,Enum.EasingDirection.Out,0,true),{Position=UDim2.fromOffset(13,8)}):Play()
  end)
  task.spawn(function()
   while not dead and cat.Parent do
    task.wait(3.5)
    if dead or not cat.Parent then break end
    eyeL.Size=UDim2.fromOffset(9,2);eyeR.Size=UDim2.fromOffset(9,2)
    task.wait(.15)
    if not dead and cat.Parent then
     eyeL.Size=UDim2.fromOffset(9,13);eyeR.Size=UDim2.fromOffset(9,13)
    end
   end
   tailTween:Cancel()
  end)
 end)
 if not ok then warn('Nero V1.4 cosmetic error: '..tostring(err)) end
end)


