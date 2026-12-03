-- Nero V1.1 | ESP de minerios compacto com Chams
-- NERO V1 | Roblox client / Arceus X | ferramentas locais
-- Nenhum bypass de anticheat ou Silent Aim universal e prometido.
if _G.NeroV1Unload then pcall(_G.NeroV1Unload) end
for _,n in ipairs({'NeroObjectScanner','NeroDegradeTools','NeroDegradeAim','NeroIntegratedDegradeControls'})do local old=game:GetService('Players').LocalPlayer:WaitForChild('PlayerGui'):FindFirstChild(n);if old then old:Destroy()end end
if _G.NeroV1Unload then pcall(_G.NeroV1Unload) end
if _G.BluePanelUnload then pcall(_G.BluePanelUnload) end
local P=game:GetService('Players'); local RS=game:GetService('RunService'); local UIS=game:GetService('UserInputService'); local Lighting=game:GetService('Lighting'); local Http=game:GetService('HttpService')
local me=P.LocalPlayer; local cam=workspace.CurrentCamera
local C={freecamSpeed=45,capsAimPoint='Centro',capsLockAim=true,wallAssist=false,showLegitFov=false,showRageFov=false,rivalHud=true,farmHotspots=false,hotspotRange=1200,espVisibleRed=true,espTracerVisibleRed=true,speed=false,speedValue=32,jump=false,jumpPower=false,jumpValue=80,gravity=false,gravityValue=196.2,fly=false,flySpeed=55,noclip=false,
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
-- Skin Changer local: aparencia somente, sem tocar em logica ou danos.
C.skinEnabled=false;C.skinPreset='Nero Gold';C.skinGlow=true
C.skinOverrideTextures=true;C.skinViewModel=true;C.skinAutoEquip=true
C.skinAnyTool=false;C.skinR=24;C.skinG=52;C.skinB=85
C.skinAccentR=51;C.skinAccentG=211;C.skinAccentB=245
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
local function button(parent,label,fn) local b=mk('TextButton',parent,{Text=label,Font=Enum.Font.GothamMedium,TextSize=12,TextColor3=Color3.fromRGB(235,240,250),BackgroundColor3=Color3.fromRGB(30,43,60),AutoButtonColor=true});corner(b,5); b.MouseButton1Click:Connect(fn);return b end
local root=mk('Frame',gui,{Size=UDim2.fromOffset(620,390),Position=UDim2.new(.5,-310,.5,-195),BackgroundColor3=Color3.fromRGB(13,19,29),BorderSizePixel=0,Active=true});corner(root,9);stroke(root)
local scaler=mk('UIScale',root,{Scale=1})
local header=mk('Frame',root,{Size=UDim2.new(1,0,0,43),BackgroundColor3=Color3.fromRGB(20,31,46),BorderSizePixel=0});corner(header,8)
local brand=text(header,'NERO V1.3 / CLIENT',14,C.color,true);brand.Position=UDim2.fromOffset(16,11);brand.Size=UDim2.fromOffset(260,24)
local hide=button(header,'—',function() root.Visible=false end);hide.Size=UDim2.fromOffset(30,27);hide.Position=UDim2.new(1,-39,0,8)
local tabs=mk('ScrollingFrame',root,{Position=UDim2.fromOffset(12,52),Size=UDim2.new(1,-24,0,35),BackgroundTransparency=1,ScrollBarThickness=3,ScrollingDirection=Enum.ScrollingDirection.X,CanvasSize=UDim2.fromOffset(0,0),AutomaticCanvasSize=Enum.AutomaticSize.X});mk('UIListLayout',tabs,{FillDirection=Enum.FillDirection.Horizontal,Padding=UDim.new(0,5)})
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
local neroSkinRefresh=function()end
local neroSkinRestore=function()end
local neroSkinDisconnectWatchers=function()end
local neroSkinDrawUI=function()end
local function stopAll()for _,k in ipairs({'speed','jump','jumpPower','gravity','fly','noclip','legit','rage','silent','esp','chams','skeleton','tracers','look','awareness','radar','arrows','targetInfo','fullbright','performance','oreMarkers','wallAssist','showLegitFov','showRageFov','farmHotspots','rivalHud','skinEnabled'})do C[k]=false end;setNoclip(false);workspace.Gravity=savedGravity;cam.FieldOfView=savedFov;for k,v in pairs(savedLighting)do Lighting[k]=v end;updateFlyButtons();neroSkinRestore()end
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
 if k=='skinEnabled' or k=='skinGlow' or k=='skinOverrideTextures' or k=='skinViewModel' or k=='skinAnyTool' or k=='skinAutoEquip' then neroSkinRefresh()end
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
 local row=addRow(label,52)
 local t=text(row,label,12)
 t.Position=UDim2.fromOffset(11,4)
 t.Size=UDim2.new(1,-100,0,22)
 local value=text(row,'',12,C.color,true)
 value.Position=UDim2.new(1,-75,0,5)
 value.Size=UDim2.fromOffset(68,20)
 value.TextXAlignment=Enum.TextXAlignment.Right
 local bar=mk('Frame',row,{Position=UDim2.fromOffset(12,34),Size=UDim2.new(1,-24,0,7),BackgroundColor3=Color3.fromRGB(48,57,70)})
 corner(bar,4)
 local fill=mk('Frame',bar,{Size=UDim2.new(),BackgroundColor3=C.color})
 corner(fill,4)
 local function update()
  local pct=math.clamp((C[key]-min)/(max-min),0,1)
  fill.Size=UDim2.new(pct,0,1,0)
  value.Text=tostring(math.floor(C[key]*100+.5)/100)
 end
 table.insert(uiControls,update);update()
 local function apply(input)
  local x=(input.Position.X-bar.AbsolutePosition.X)/math.max(1,bar.AbsoluteSize.X)
  C[key]=math.clamp(math.floor((min+x*(max-min))/step+.5)*step,min,max)
  if key=='fov' then cam.FieldOfView=C.fov
  elseif key=='gravityValue' and C.gravity then workspace.Gravity=C.gravityValue
  elseif key=='uiScale' then scaler.Scale=C.uiScale
  elseif key=='uiOpacity' then root.BackgroundTransparency=1-C.uiOpacity/100 end
  update()
 end
 local holding=false
 local changedConn=nil
 local endedConn=nil
 local function endDrag()
  holding=false
  if changedConn then changedConn:Disconnect();changedConn=nil end
  if endedConn then endedConn:Disconnect();endedConn=nil end
 end
 bar.InputBegan:Connect(function(i)
  if i.UserInputType~=Enum.UserInputType.Touch and
     i.UserInputType~=Enum.UserInputType.MouseButton1 then return end
  endDrag()
  holding=true
  apply(i)
  changedConn=UIS.InputChanged:Connect(function(input)
   if holding and (input.UserInputType==Enum.UserInputType.Touch or
      input.UserInputType==Enum.UserInputType.MouseMovement) then apply(input)end
  end)
  endedConn=UIS.InputEnded:Connect(function(input)
   if input.UserInputType==Enum.UserInputType.Touch or
      input.UserInputType==Enum.UserInputType.MouseButton1 then endDrag()end
  end)
 end)
 row.Destroying:Connect(endDrag)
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
local activeKeybindConnection=nil
local activeKeybindClose=nil
local function keybind(label,key)
 local row=addRow(label,35)
 local t=text(row,label,12)
 t.Position=UDim2.fromOffset(11,8)
 t.Size=UDim2.new(.52,0,0,20)
 local b
 local waiting=nil
 local function cancel()
  if waiting then
   waiting:Disconnect()
   if activeKeybindConnection==waiting then activeKeybindConnection=nil end
   waiting=nil
  end
  if b and b.Parent then b.Text=C.binds[key] or 'SEM TECLA' end
  if activeKeybindClose==cancel then activeKeybindClose=nil end
 end
 b=button(row,'SEM TECLA',function()
  if activeKeybindClose then activeKeybindClose() end
  b.Text='PRESSIONE...'
  local conn
  conn=UIS.InputBegan:Connect(function(i)
   if i.UserInputType==Enum.UserInputType.Keyboard then
    if i.KeyCode==Enum.KeyCode.Backspace then
     C.binds[key]=nil
    else C.binds[key]=i.KeyCode.Name end
    cancel()
   end
  end)
  waiting=conn
  activeKeybindConnection=conn
  activeKeybindClose=cancel
  task.delay(12,function()
   if activeKeybindConnection==conn then cancel() end
  end)
 end)
 b.Size=UDim2.new(.42,0,0,25)
 b.Position=UDim2.new(.56,0,0,5)
 b.Text=C.binds[key] or 'SEM TECLA'
 row.Destroying:Connect(cancel)
 table.insert(uiControls,function()if b.Parent and not waiting then b.Text=C.binds[key] or 'SEM TECLA' end end)
end
local function clearRows()if activeKeybindClose then activeKeybindClose() end;for _,x in ipairs(content:GetChildren())do if x:IsA('Frame')then x:Destroy()end end;table.clear(uiControls);content.CanvasPosition=Vector2.zero end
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
 scaler.Scale=C.uiScale;root.BackgroundTransparency=1-C.uiOpacity/100;cam.FieldOfView=C.fov;workspace.Gravity=C.gravity and C.gravityValue or savedGravity;updateFlyButtons();quick.Visible=C.quickbar;task.defer(neroSkinRefresh);notify('CONFIG CARREGADA')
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
local function dgIndexPart(o)
 if not o or not o.Parent then return end
 local category=dgKind(o)
 if category then dgKnownObjects[o]=category end
 if (o:IsA('Model') or o:IsA('BasePart')) and oreType(o.Name) then neroOreIndex[o]=true end
 if o:IsA('BasePart') then
  local n=string.lower(o.Name)
  local parentModel=o:FindFirstAncestorOfClass('Model')
  local mn=parentModel and string.lower(parentModel.Name) or ''
  if n=='stonerock' or n=='metalore' or n=='sulfurore' or n=='tree' or
     mn=='stonerock' or mn=='metalore' or mn=='sulfurore' or mn=='tree' then
   dgResourceParts[o]=true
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
   -- Iteracao incremental: evita criar um array de todos os objetos do mapa.
   local stack=workspace:GetChildren()
   local processed=0
   while #stack>0 do
    if dead then return end
    local o=table.remove(stack)
    if o and o.Parent then
     dgIndexPart(o)
     local children=o:GetChildren()
     for i=1,#children do stack[#stack+1]=children[i] end
    end
    processed=processed+1
    if processed%120==0 then task.wait()end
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
local neroStopAllOriginal=stopAll
stopAll=function()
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
 if dead or dg.freecam or neroCapsPriority or not (dg.auto or dgHeld) then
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
-- Scanner completo mantido: busca em blocos para nao congelar a interface.
-- Resultados repetidos sao reutilizados por alguns segundos.
local dgScannerCache=nil
local dgScannerCacheFilter=nil
local dgScannerCacheTime=0
local dgScannerCacheOrigin=nil
local dgScannerRun=0
local function dgScanner()
 section('SCANNER DE OBJETOS')
 local row=addRow('Busca',36)
 local input=mk('TextBox',row,{
  Position=UDim2.fromOffset(8,4),Size=UDim2.new(1,-16,1,-8),
  PlaceholderText='Filtrar nome de objeto',
  Text=dgScanFilter,TextColor3=Color3.new(1,1,1),
  BackgroundColor3=Color3.fromRGB(35,49,68),
  ClearTextOnFocus=false,TextSize=12
 })
 input.FocusLost:Connect(function()dgScanFilter=input.Text end)
 action('Atualizar scanner',function()
  dgScanFilter=input.Text
  dgScannerCache=nil
  render('DEGRADE')
 end)
 local rootPart=me.Character and me.Character:FindFirstChild('HumanoidRootPart')
 if not rootPart then return end

 local results=mk('ScrollingFrame',content,{
  Size=UDim2.new(1,-5,0,164),
  BackgroundColor3=Color3.fromRGB(21,31,45),
  BackgroundTransparency=.05,BorderSizePixel=0,
  ScrollBarThickness=3,CanvasSize=UDim2.new(),
  AutomaticCanvasSize=Enum.AutomaticSize.Y
 })
 corner(results,5)
 mk('UIPadding',results,{
  PaddingTop=UDim.new(0,6),PaddingLeft=UDim.new(0,6),
  PaddingRight=UDim.new(0,6),PaddingBottom=UDim.new(0,6)
 })
 mk('UIListLayout',results,{Padding=UDim.new(0,4),
  SortOrder=Enum.SortOrder.LayoutOrder})
 local status=text(results,'PROCURANDO OBJETOS...',11,C.color)
 status.Size=UDim2.new(1,-12,0,24)

 local function showItems(items)
  if not results.Parent or dead or selectedTab~='DEGRADE' then return end
  status:Destroy()
  if not items or #items==0 then
   local empty=text(results,'Nenhum objeto encontrado com esse filtro.',11)
   empty.Size=UDim2.new(1,-12,0,24)
   return
  end
  for i=1,math.min(35,#items)do
   local item=items[i]
   local obj=item.obj
   if obj and obj.Parent then
    local b=button(results,obj.Name..' | '..math.floor(item.dist)..' studs',function()
     if not obj or not obj.Parent then return end
     if dgMarkers[obj] then dgClear(obj)
     else
      local pos,part=dgPosition(obj)
      if part then
       local h=mk('Highlight',dgControlGui,{
        Adornee=obj,DepthMode=Enum.HighlightDepthMode.AlwaysOnTop,
        FillTransparency=.7
       })
       local bill=mk('BillboardGui',dgControlGui,{
        Adornee=part,AlwaysOnTop=true,Size=UDim2.fromOffset(160,22)
       })
       local lbl=mk('TextLabel',bill,{
        Size=UDim2.fromScale(1,1),BackgroundTransparency=1,
        Text=obj.Name,TextColor3=Color3.new(1,1,1),TextSize=11
       })
       dgMarkers[obj]={h,bill,lbl,kind='manual'}
      end
     end
    end)
    b.Size=UDim2.new(1,-10,0,29)
   end
  end
 end

 dgScannerRun=dgScannerRun+1
 local generation=dgScannerRun
 local filter=string.lower(dgScanFilter)
 local origin=rootPart.Position
 if dgScannerCache and dgScannerCacheFilter==filter and
  os.clock()-dgScannerCacheTime<8 and dgScannerCacheOrigin and
  (dgScannerCacheOrigin-origin).Magnitude<32 then
  showItems(dgScannerCache)
  return
 end
 task.spawn(function()
  local ok,err=pcall(function()
   local found={}
   local stack=workspace:GetChildren()
   local count=0
   local character=me.Character
   while #stack>0 do
    if dead or generation~=dgScannerRun or not results.Parent or
      selectedTab~='DEGRADE' then return end
    local o=table.remove(stack)
    if o and o.Parent then
     if o:IsA('BasePart') and (not character or not o:IsDescendantOf(character)) then
      local target=o:FindFirstAncestorOfClass('Model') or o
      local name=string.lower(target.Name)
      if filter=='' or string.find(name,filter,1,true) then
       local dist=(o.Position-origin).Magnitude
       if not found[target] or dist<found[target].dist then
        found[target]={dist=dist,obj=target}
       end
      end
     end
     local children=o:GetChildren()
     for i=1,#children do stack[#stack+1]=children[i] end
    end
    count=count+1
    if count%200==0 then task.wait() end
   end
   local sorted={}
   for _,entry in pairs(found)do sorted[#sorted+1]=entry end
   table.sort(sorted,function(a,b)return a.dist<b.dist end)
   if dead or generation~=dgScannerRun or not results.Parent then return end
   dgScannerCache=sorted
   dgScannerCacheFilter=filter
   dgScannerCacheTime=os.clock()
   dgScannerCacheOrigin=origin
   showItems(sorted)
  end)
  if not ok and generation==dgScannerRun and results.Parent then
   status.Text='ERRO NO SCANNER'
   warn('Nero scanner: '..tostring(err))
  end
 end)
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


-- NERO SKIN LAB V1 | Paletas originais criadas em codigo
-- Efeito apenas visual do CLIENTE. Nao desbloqueia ou compra skins.
-- Isolamento do modulo para evitar estouro de variaveis locais no script principal.
do
local neroSkinPalettes={
 ['Nero Gold']={base=Color3.fromRGB(18,21,28),
  second=Color3.fromRGB(73,60,39),accent=Color3.fromRGB(255,194,62),
  material=Enum.Material.Metal,accentMaterial=Enum.Material.Metal},
 ['Nero Cyber']={base=Color3.fromRGB(10,28,49),
  second=Color3.fromRGB(20,92,121),accent=Color3.fromRGB(44,238,255),
  material=Enum.Material.Metal,accentMaterial=Enum.Material.Neon},
 ['Nero Crimson']={base=Color3.fromRGB(28,17,24),
  second=Color3.fromRGB(108,25,45),accent=Color3.fromRGB(255,64,91),
  material=Enum.Material.Metal,accentMaterial=Enum.Material.Neon},
 ['Nero Frost']={base=Color3.fromRGB(170,195,218),
  second=Color3.fromRGB(84,137,184),accent=Color3.fromRGB(211,250,255),
  material=Enum.Material.SmoothPlastic,accentMaterial=Enum.Material.Neon},
 ['Nero Phantom']={base=Color3.fromRGB(15,15,24),
  second=Color3.fromRGB(54,35,71),accent=Color3.fromRGB(166,84,255),
  material=Enum.Material.Metal,accentMaterial=Enum.Material.Neon},
 ['Nero Toxic']={base=Color3.fromRGB(19,31,25),
  second=Color3.fromRGB(54,85,30),accent=Color3.fromRGB(150,243,61),
  material=Enum.Material.Metal,accentMaterial=Enum.Material.Neon}
}
local neroSkinOrder={
 'Nero Gold','Nero Cyber','Nero Crimson',
 'Nero Frost','Nero Phantom','Nero Toxic'
}
local neroSkinSaved={}
local neroSkinGlows={}
local neroSkinStatus='INATIVO'
local neroSkinCount=0
local neroSkinBusy=false
local neroSkinQueued=false
local neroSkinCharacter=nil
local neroSkinCamera=nil
local neroSkinCharAdded=nil
local neroSkinCharRemoved=nil
local neroSkinCharDescendant=nil
local neroSkinCamAdded=nil
local neroSkinCamDescendant=nil
local neroSkinCurrentTool=nil

local function neroSkinPreset()
 if C.skinPreset=='Personalizada' then
  local base=Color3.fromRGB(C.skinR,C.skinG,C.skinB)
  return {
   base=base,second=base:Lerp(Color3.fromRGB(16,18,24),.47),
   accent=Color3.fromRGB(C.skinAccentR,C.skinAccentG,C.skinAccentB),
   material=Enum.Material.Metal,accentMaterial=Enum.Material.Neon
  }
 end
 return neroSkinPalettes[C.skinPreset] or neroSkinPalettes['Nero Gold']
end

local neroSkinGunWords={
 'pistol','rifle','gun','shotgun','sniper','revolver','smg','lmg',
 'thompson','python','m249','mp5','mp7','m92','eoka','sar','ak47',
 'ak-','m4a1','m4','m16','ar15','scar','aug','famas','sks','uzi',
 'glock','desert','deagle','magnum','barrett','lr300','lr-300',
 'nailgun','crossbow','bow','machinegun','weapon','carbine','tommy',
 'semi-auto','automatic','hunting','musket'
}
local function neroSkinLooksGunName(name)
 if type(name)~='string' then return false end
 local n=string.lower(name)
 for _,word in ipairs(neroSkinGunWords)do
  if n:find(word,1,true) then return true end
 end
 return false
end
local function neroSkinIsGun(tool)
 if not tool or not tool:IsA('Tool') then return false end
 if C.skinAnyTool then return true end
 if neroSkinLooksGunName(tool.Name) then return true end
 for _,attr in ipairs({'WeaponType','ItemType','ToolType','Category'})do
  local value=tool:GetAttribute(attr)
  if type(value)=='string' and
    (value:lower():find('weapon',1,true) or
     value:lower():find('gun',1,true) or
     value:lower():find('firearm',1,true)) then return true end
 end
 for _,name in ipairs({'Ammo','CurrentAmmo','Clip','Bullets','Magazine'})do
  if tool:FindFirstChild(name,true) then return true end
 end
 for _,attr in ipairs({'Ammo','CurrentAmmo','Bullets','MagazineSize','ClipSize'})do
  if type(tool:GetAttribute(attr))=='number' then return true end
 end
 -- Armas com nomes personalizados no DEGRADE podem nao ter "rifle" no nome.
 -- Detecta componentes caracteristicos sem aceitar qualquer Tool generica.
 for _,node in ipairs(tool:GetDescendants())do
  local name=node.Name:lower()
  if node:IsA('BasePart') and
    (name:find('receiver',1,true) or name:find('barrel',1,true) or
     name:find('magazine',1,true) or name:find('muzzle',1,true) or
     name:find('cylinder',1,true) or name:find('gunbody',1,true)) then
   return true
  end
 end
 return false
end
local function neroSkinEquippedTool()
 local character=me.Character
 if not character then return nil end
 for _,child in ipairs(character:GetChildren())do
  if child:IsA('Tool') and neroSkinIsGun(child) then return child end
 end
 return nil
end
local function neroSkinIsBodyPart(part,root)
 local ancestor=part
 while ancestor and ancestor~=root do
  local name=ancestor.Name:lower():gsub('[^%w]','')
  if name=='leftarm' or name=='rightarm' or
    name=='lefthand' or name=='righthand' or
    name=='leftupperarm' or name=='rightupperarm' or
    name=='leftlowerarm' or name=='rightlowerarm' or
    name=='armleft' or name=='armright' or
    name=='leftfinger' or name=='rightfinger' or
    name=='fingers' or name=='glove' or name=='gloves' or
    name=='sleeve' or name=='sleeves' or name=='head' or
    name=='humanoidrootpart' or name=='camera' then return true end
  ancestor=ancestor.Parent
 end
 return false
end
local function neroSkinViewRoot(tool)
 if not C.skinViewModel then return nil end
 local camera=workspace.CurrentCamera
 if not camera then return nil end
 for _,node in ipairs(camera:GetChildren())do
  if node:IsA('Model') then
   local n=node.Name:lower()
   local isVM=n:find('view',1,true) or n=='vm' or
     n:find('arm',1,true) or n:find('firstperson',1,true)
   local isGun=neroSkinLooksGunName(n)
   if isVM or isGun then
    if tool or isGun then return node end
    -- Sem Tool, busca uma arma real dentro do ViewModel de primeira pessoa.
    -- Um modelo contendo apenas bracos nao e considerado arma.
    for _,child in ipairs(node:GetDescendants())do
     local n2=child.Name:lower()
     if child:IsA('Model') and neroSkinLooksGunName(child.Name) then
      return node
     end
     if child:IsA('BasePart') and
       (n2:find('barrel',1,true) or n2:find('receiver',1,true) or
        n2:find('muzzle',1,true) or n2:find('magazine',1,true)) then
      return node
     end
    end
   end
  end
 end
 return nil
end
local function neroSkinRestoreImpl()
 for _,highlight in ipairs(neroSkinGlows)do
  pcall(function()highlight:Destroy()end)
 end
 table.clear(neroSkinGlows)
 -- Texturas e materiais originais sao preservados durante toda a sessao.
 for instance,saved in pairs(neroSkinSaved)do
  pcall(function()
   if saved.kind=='part' then
    if instance.Parent then
     instance.Color=saved.color
     instance.Material=saved.material
     instance.Reflectance=saved.reflectance
     instance.MaterialVariant=saved.variant
     if saved.texture~=nil then instance.TextureID=saved.texture end
    end
   elseif saved.kind=='mesh' then
    if instance.Parent then instance.TextureId=saved.texture end
   elseif saved.kind=='decal' then
    if instance.Parent then instance.Transparency=saved.transparency end
   elseif saved.kind=='surface' then
    if instance.Parent~=saved.parent and saved.parent then
     instance.Parent=saved.parent
    end
   end
  end)
 end
 table.clear(neroSkinSaved)
 neroSkinCount=0
end
neroSkinRestore=function()
 if neroSkinBusy then return end
 neroSkinBusy=true
 neroSkinRestoreImpl()
 neroSkinStatus='APARENCIA ORIGINAL RESTAURADA'
 neroSkinBusy=false
end

local function neroSkinCapturePart(part)
 if neroSkinSaved[part] then return end
 local snapshot={kind='part',color=part.Color,
  material=part.Material,reflectance=part.Reflectance,
  variant=part.MaterialVariant}
 if part:IsA('MeshPart') then
  pcall(function()snapshot.texture=part.TextureID end)
 end
 neroSkinSaved[part]=snapshot
end
local function neroSkinAccentPart(name,index)
 local n=name:lower()
 local highlight=n:find('sight',1,true) or n:find('scope',1,true)
  or n:find('bolt',1,true) or n:find('suppress',1,true)
  or n:find('muzzle',1,true) or n:find('stripe',1,true)
  or n:find('accent',1,true) or n:find('slide',1,true)
 if highlight then return 3 end
 if n:find('mag',1,true) or n:find('stock',1,true) or
  n:find('grip',1,true) or n:find('barrel',1,true) or
  n:find('trigger',1,true) then return 2 end
 if index%7==0 then return 3 end
 if index%3==0 then return 2 end
 return 1
end
local function neroSkinPaintContainer(container,excludeArms,palette)
 if not container or not container.Parent then return 0 end
 local parts={}
 local appearances={}
 for _,node in ipairs(container:GetDescendants())do
  if node:IsA('BasePart') and node.Transparency<.96 and
    (not excludeArms or not neroSkinIsBodyPart(node,container)) then
   parts[#parts+1]=node
  elseif C.skinOverrideTextures and
    (node:IsA('SurfaceAppearance') or node:IsA('SpecialMesh') or
     node:IsA('Decal') or node:IsA('Texture')) then
   local host=node:FindFirstAncestorWhichIsA('BasePart')
   if host and host:IsDescendantOf(container) and
     (not excludeArms or not neroSkinIsBodyPart(host,container)) then
    appearances[#appearances+1]=node
   end
  end
 end
 table.sort(parts,function(a,b)return a.Name<b.Name end)
 local painted=0
 for i,part in ipairs(parts)do
  neroSkinCapturePart(part)
  local tier=neroSkinAccentPart(part.Name,i)
  local color=tier==3 and palette.accent or
    tier==2 and palette.second or palette.base
  local finish=tier==3 and palette.accentMaterial or palette.material
  local ok=pcall(function()
   part.Color=color
   part.Material=finish
   part.MaterialVariant=''
   part.Reflectance=tier==3 and .08 or .015
  end)
  if ok then painted=painted+1 end
  if C.skinOverrideTextures and part:IsA('MeshPart') then
   pcall(function()part.TextureID='' end)
  end
 end
 if C.skinOverrideTextures then
  for _,node in ipairs(appearances)do
   if not neroSkinSaved[node] then
    if node:IsA('SurfaceAppearance') then
     neroSkinSaved[node]={kind='surface',parent=node.Parent}
     pcall(function()node.Parent=nil end)
    elseif node:IsA('SpecialMesh') then
     neroSkinSaved[node]={kind='mesh',texture=node.TextureId}
     pcall(function()node.TextureId='' end)
    else
     neroSkinSaved[node]={kind='decal',transparency=node.Transparency}
     pcall(function()node.Transparency=1 end)
    end
   end
  end
 end
 if C.skinGlow and painted>0 then
  local host=container:IsA('Tool') and
     (container:FindFirstChild('Handle') or parts[1]) or parts[1]
  if host and host:IsA('BasePart') then
   local glow=Instance.new('Highlight')
   glow.Name='NeroSkinVisualGlow'
   glow.Adornee=host
   glow.FillColor=palette.accent
   glow.OutlineColor=palette.accent
   glow.FillTransparency=.86
   glow.OutlineTransparency=.25
   glow.DepthMode=Enum.HighlightDepthMode.Occluded
   glow.Parent=gui
   neroSkinGlows[#neroSkinGlows+1]=glow
  end
 end
 return painted
end
neroSkinRefresh=function()
 if neroSkinBusy or dead then return end
 neroSkinBusy=true
 local ok,err=pcall(function()
  neroSkinRestoreImpl()
  if not C.skinEnabled then
   neroSkinStatus='DESLIGADO / APARENCIA ORIGINAL'
   return
  end
  local tool=neroSkinEquippedTool()
  local view=neroSkinViewRoot(tool)
  local palette=neroSkinPreset()
  local count=0
  if tool then count=count+neroSkinPaintContainer(tool,false,palette)end
  if view then count=count+neroSkinPaintContainer(view,true,palette)end
  neroSkinCurrentTool=tool
  neroSkinCount=count
  if count==0 then
   neroSkinStatus='NAO IDENTIFICOU ARMA | TESTE A OPCAO QUALQUER TOOL'
  else
   neroSkinStatus=string.format('%s | %d PECAS | %s',
    C.skinPreset,count,view and '1A PESSOA' or 'TOOL')
  end
 end)
 if not ok then
  neroSkinStatus='ERRO SKIN: '..string.sub(tostring(err),1,105)
  warn('Nero Skin Lab: '..tostring(err))
 end
 neroSkinBusy=false
end
local function neroSkinSchedule()
 if not C.skinEnabled or not C.skinAutoEquip or dead or
    neroSkinBusy or neroSkinQueued then return end
 neroSkinQueued=true
 task.delay(.14,function()
  neroSkinQueued=false
  if not dead and C.skinEnabled then neroSkinRefresh() end
 end)
end
local function neroSkinBindCharacter(character)
 if neroSkinCharAdded then neroSkinCharAdded:Disconnect();neroSkinCharAdded=nil end
 if neroSkinCharRemoved then neroSkinCharRemoved:Disconnect();neroSkinCharRemoved=nil end
 if neroSkinCharDescendant then neroSkinCharDescendant:Disconnect();neroSkinCharDescendant=nil end
 neroSkinCharacter=character
 if character then
  neroSkinCharAdded=character.ChildAdded:Connect(function(node)
   if node:IsA('Tool') then neroSkinSchedule() end
  end)
  neroSkinCharRemoved=character.ChildRemoved:Connect(function(node)
   if node:IsA('Tool') then neroSkinSchedule() end
  end)
  neroSkinCharDescendant=character.DescendantAdded:Connect(function(node)
   if node:IsA('BasePart') and node:FindFirstAncestorOfClass('Tool') then
    neroSkinSchedule()
   end
  end)
 end
 neroSkinSchedule()
end
local function neroSkinBindCamera(camera)
 if neroSkinCamAdded then neroSkinCamAdded:Disconnect();neroSkinCamAdded=nil end
 if neroSkinCamDescendant then
  neroSkinCamDescendant:Disconnect();neroSkinCamDescendant=nil
 end
 neroSkinCamera=camera
 if camera then
  neroSkinCamAdded=camera.ChildAdded:Connect(function(node)
   if node:IsA('Model') then neroSkinSchedule()end
  end)
  neroSkinCamDescendant=camera.DescendantAdded:Connect(function(node)
   if not C.skinEnabled or neroSkinBusy then return end
   if node:IsA('BasePart') or node:IsA('SurfaceAppearance') then
    local currentRoot=neroSkinViewRoot(neroSkinEquippedTool())
    if currentRoot and node:IsDescendantOf(currentRoot) then
     neroSkinSchedule()
    end
   end
  end)
 end
 neroSkinSchedule()
end
neroSkinDisconnectWatchers=function()
 for _,c in ipairs({neroSkinCharAdded,neroSkinCharRemoved,
   neroSkinCharDescendant,neroSkinCamAdded,neroSkinCamDescendant})do
  if c then pcall(function()c:Disconnect()end)end
 end
 neroSkinCharAdded=nil;neroSkinCharRemoved=nil
 neroSkinCharDescendant=nil;neroSkinCamAdded=nil
 neroSkinCamDescendant=nil
end
connect(me.CharacterAdded,function(ch)
 neroSkinBindCharacter(ch)
 if C.skinEnabled then task.delay(.3,neroSkinRefresh) end
end)
connect(workspace:GetPropertyChangedSignal('CurrentCamera'),function()
 neroSkinBindCamera(workspace.CurrentCamera)
end)
neroSkinBindCharacter(me.Character)
neroSkinBindCamera(workspace.CurrentCamera)

neroSkinDrawUI=function()
 section('SKIN CHANGER | VISUAL LOCAL')
 check('Ativar skins de armas','skinEnabled')
 check('Reaplicar ao equipar outra arma','skinAutoEquip')
 check('Alterar arma em 1a pessoa','skinViewModel')
 check('Revelar cores sobre texturas','skinOverrideTextures')
 check('Contorno luminoso discreto','skinGlow')
 check('Permitir qualquer Tool equipada','skinAnyTool')
 local statusRow=addRow('Visualizacao',58)
 local statusLabel=text(statusRow,'',11,C.color,true)
 statusLabel.Position=UDim2.fromOffset(10,5)
 statusLabel.Size=UDim2.new(1,-20,1,-10)
 statusLabel.TextWrapped=true
 local statusClock=0
 local statusConn
 statusConn=RS.Heartbeat:Connect(function(dt)
  if not statusRow.Parent then
   statusConn:Disconnect();return
  end
  statusClock=statusClock+dt
  if statusClock<.35 then return end
  statusClock=0
  local tool=neroSkinEquippedTool()
  local toolName=tool and tool.Name or
    (neroSkinViewRoot(tool) and 'VIEWMODEL' or 'NENHUMA')
  statusLabel.Text='ARMA: '..toolName..'\n'..
    neroSkinStatus
 end)
 section('COLECAO NERO | SKINS ORIGINAIS')
 for i=1,#neroSkinOrder,2 do
  local row=addRow('Skin',42)
  local function addPreset(name,left)
   local palette=neroSkinPalettes[name]
   local title=name:gsub('Nero ','')
   local b=button(row,title,function()
    C.skinPreset=name
    C.skinEnabled=true
    neroSkinRefresh()
    render('Skins')
   end)
   b.Size=UDim2.new(.47,0,0,31)
   b.Position=UDim2.new(left and .02 or .51,0,0,5)
   b.BackgroundColor3=palette.second:Lerp(palette.accent,.28)
   b.TextColor3=Color3.fromRGB(240,245,255)
   b.Text='NERO '..title..(C.skinPreset==name and C.skinEnabled and ' ✓' or '')
  end
  addPreset(neroSkinOrder[i],true)
  if neroSkinOrder[i+1] then addPreset(neroSkinOrder[i+1],false)end
 end
 section('SKIN PERSONALIZADA | RGB')
 slider('Cor base - Vermelho','skinR',0,255,1)
 slider('Cor base - Verde','skinG',0,255,1)
 slider('Cor base - Azul','skinB',0,255,1)
 slider('Detalhe - Vermelho','skinAccentR',0,255,1)
 slider('Detalhe - Verde','skinAccentG',0,255,1)
 slider('Detalhe - Azul','skinAccentB',0,255,1)
 action('APLICAR PERSONALIZADA',function()
  C.skinPreset='Personalizada'
  C.skinEnabled=true
  neroSkinRefresh()
  render('Skins')
 end)
 action('REAPLICAR NA ARMA ATUAL',function()
  neroSkinRefresh()
  notify(neroSkinCount>0 and 'SKIN APLICADA' or 'SEM ARMA VISUAL')
 end)
 action('VERIFICAR ARMA / VIEWMODEL',function()
  local tool=neroSkinEquippedTool()
  local vm=neroSkinViewRoot(tool)
  neroSkinStatus='TOOL: '..(tool and tool.Name or 'NAO DETECTADA')..
   ' | VM: '..(vm and vm.Name or 'NAO DETECTADO')..
   ' | PECAS: '..neroSkinCount
 end)
 action('SALVAR SKIN + CONFIGURACOES',save)
 action('CARREGAR SKIN + CONFIGURACOES',function()
  load()
  task.defer(function()if not dead then render('Skins')end end)
 end)
 action('RESTAURAR APARENCIA ORIGINAL',function()
  C.skinEnabled=false
  neroSkinRefresh()
  render('Skins')
 end)
 local hint=addRow('Info',55)
 local hintLabel=text(hint,
  'Local: so voce ve. Nao altera dano, colisao ou inventario.\n'..
  'Texturas de algumas armas podem impedir a recoloracao.',10,
  Color3.fromRGB(173,189,212))
 hintLabel.Position=UDim2.fromOffset(10,5)
 hintLabel.Size=UDim2.new(1,-20,1,-10)
 hintLabel.TextWrapped=true
end
end -- fim do modulo isolado Skin Lab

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
 elseif tab=='Skins' then
  neroSkinDrawUI()
 elseif tab=='DEGRADE' then
  check('ESP de minerios','oreMarkers');check('Ferro','oreIron');check('Enxofre','oreSulfur');check('Pedra','oreStone');slider('Alcance dos minerios','oreRange',100,3000,100)
  action('Limpar marcadores',clearOre)
  section('ESP DEGRADE')
  for _,k in ipairs({'boxes','bags','cabinets','marks','auto'})do dgToggleRow(dgNames[k],k)end
  section('HOTSPOTS DE MINERIOS')
  check('Marcar concentracoes de minerios','farmHotspots');slider('Alcance hotspots','hotspotRange',300,2000,100)
  section('HITBOX VISUAL')
  dgToggleRow('Mostrar hitbox de pedra/madeira','hitbox')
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
for _,tab in ipairs({'Inicio','Player','Legitbot','Ragebot','Players','DEGRADE','Skins','Misc','Settings'})do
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
local neroEspR15Body={'Head','UpperTorso','LowerTorso','LeftHand','RightHand','LeftUpperArm','RightUpperArm','LeftFoot','RightFoot'}
local neroEspR6Body={'Head','Torso','Left Arm','Right Arm','Left Leg','Right Leg'}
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
     local bodyNames=h.RigType==Enum.HumanoidRigType.R15 and neroEspR15Body or neroEspR6Body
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
-- NoClip/Fly: indexa as pecas do avatar apenas ao mudar de personagem,
-- e adiciona pecas novas por evento em vez de GetDescendants() a cada 0.12s.
local neroMotionCharacter=nil
local neroMotionParts={}
local neroMotionKnown=setmetatable({},{__mode='k'})
local neroMotionAdded=nil
local function neroGetMotionParts(ch)
 if neroMotionCharacter~=ch then
  if neroMotionAdded then neroMotionAdded:Disconnect();neroMotionAdded=nil end
  neroMotionCharacter=ch
  table.clear(neroMotionParts)
  neroMotionKnown=setmetatable({},{__mode='k'})
  for _,v in ipairs(ch:GetDescendants())do
   if v:IsA('BasePart') then
    neroMotionKnown[v]=true
    neroMotionParts[#neroMotionParts+1]=v
   end
  end
  neroMotionAdded=ch.DescendantAdded:Connect(function(v)
   if v:IsA('BasePart') and not neroMotionKnown[v] then
    neroMotionKnown[v]=true
    neroMotionParts[#neroMotionParts+1]=v
   end
  end)
 end
 return neroMotionParts
end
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
  if (C.noclip or C.fly) and movementTick>=.12 then movementTick=0;for _,part in ipairs(neroGetMotionParts(ch))do if part.Parent then if noclipSaved[part]==nil then noclipSaved[part]=part.CanCollide end;part.CanCollide=false end end elseif next(noclipSaved) then setNoclip(false)end
  if C.fly then
   h.PlatformStand=true;local dir=h.MoveDirection;local vertical=(flyUp and 1 or 0)-(flyDown and 1 or 0)
   if UIS:IsKeyDown(Enum.KeyCode.Space)then vertical=1 end;if UIS:IsKeyDown(Enum.KeyCode.LeftControl)then vertical=-1 end
   r.AssemblyLinearVelocity=(dir+Vector3.new(0,vertical,0))*C.flySpeed
  elseif h.PlatformStand then h.PlatformStand=false end
 end
 if C.fullbright and lightingTick>=.5 then lightingTick=0;Lighting.Brightness=3;Lighting.ClockTime=14;Lighting.GlobalShadows=false;Lighting.Ambient=Color3.new(1,1,1);Lighting.OutdoorAmbient=Color3.new(1,1,1)end
 if C.performance then Lighting.GlobalShadows=false end
 frameCount=frameCount+1
 local fpsNow=os.clock()
 if fpsNow-fpsTime>=1 then
  fps=math.floor(frameCount/(fpsNow-fpsTime))
  frameCount=0;fpsTime=fpsNow
  if C.fps then fpsLabel.Text='FPS: '..fps end
 end
 if fpsLabel.Visible~=C.fps then fpsLabel.Visible=C.fps end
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
local neroEspWasVisible=false
local neroEspClock=0
RS:BindToRenderStep('NeroV14EspVisual',Enum.RenderPriority.Camera.Value+3,function(dt)
 if dead then return end
 cam=workspace.CurrentCamera or cam
 if C.esp then
  -- Modo normal: ESP suave por frame. Modo performance: ~30 atualizacoes/s.
  if C.performance then
   neroEspClock=neroEspClock+dt
   if neroEspClock<1/30 then return end
  end
  neroEspClock=0
  neroEspWasVisible=true
  local ok,err=pcall(updateESP)
  if not ok and not _G.NeroEspFrameErrorShown then
   _G.NeroEspFrameErrorShown=true;warn('Nero ESP render: '..tostring(err))
  end
 elseif neroEspWasVisible then
  neroEspWasVisible=false
  neroEspClock=0
  for _,obj in pairs(espObjects)do hideESP(obj)end
 end
end)
connect(P.PlayerRemoving,function(p)neroSightCache[p]=nil;local o=espObjects[p];if o then hideESP(o);for _,v in pairs(o)do if typeof(v)=='Instance' then v:Destroy()end end;espObjects[p]=nil end end)
_G.NeroV1Unload=function()
 if dead then return end;neroSkinDisconnectWatchers();neroSkinRestore();dead=true;if neroMotionAdded then neroMotionAdded:Disconnect();neroMotionAdded=nil end;RS:UnbindFromRenderStep('NeroV14HarvestAim');RS:UnbindFromRenderStep('NeroV14EspVisual');RS:UnbindFromRenderStep('NeroV14AimCamera');stopAll();clearOre();for _,c in ipairs(connections)do pcall(function()c:Disconnect()end)end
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


