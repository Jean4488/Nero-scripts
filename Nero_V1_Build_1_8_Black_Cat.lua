-- NERO V1 | BLACK CAT | Build 1.8 | identidade visual original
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
 color=Color3.fromRGB(166,87,255),chamColor=Color3.fromRGB(255,75,90),boxColor=Color3.fromRGB(50,180,255),skeletonColor=Color3.fromRGB(160,100,255),tracerColor=Color3.fromRGB(75,225,255),
 binds={fly=nil,jump=nil,speed=nil,noclip=nil,freecam='F6',legit=nil,rage=nil,esp=nil,panic=nil,quickbar=nil}}
-- Novas opcoes gerais, com limites explicitos de integracao por jogo.
C.aimMode='Segurar';C.targetLock=false;C.prediction=false;C.predictionTime=.10;C.hitChance=100;C.aimMode='Segurar';C.mobileAim=false
C.espThroughWalls=false;C.proximity=false;C.proximityRange=120;C.autoSprint=false;C.sprintSpeed=24
C.bunnyHop=false;C.sniperFov=55;C.hudScale=100;C.hudOpacity=90;C.descriptions=true
C.oreMarkers=false;C.oreIron=true;C.oreSulfur=true;C.oreStone=true;C.oreRange=1200;C.baseScanner=false;C.weaponProfile='Padrao';C.aimPoint='Head'
-- Arcos: parametros fisicos ESTIMADOS, calibraveis. DEGRADE pode usar fisica propria.
C.bowEnabled=true;C.bowAutoDetect=true;C.bowAlwaysAim=true;C.bowManualCompound=false
C.bowSpeed=220;C.compoundBowSpeed=300;C.bowGravityScale=.65
C.bowLeadScale=1;C.bowFov=230;C.bowRange=400
C.bowSmooth=14;C.bowTeamCheck=true;C.bowWallCheck=true;C.bowHud=true
C.fullbrightLevel=2;C.fullbrightLocalLight=true
-- Camera terceirizada e mira fixa: somente renderizacao do cliente.
C.thirdPerson=false;C.thirdDistance=6.5;C.thirdHeight=1.9
C.thirdShoulder=1.3;C.thirdSensitivity=1.3;C.thirdSmooth=18
C.thirdCollision=true;C.thirdCrosshair=true;C.thirdShowBody=true;C.thirdFov=75
C.thirdHideViewModel=true;C.thirdRightTurn=true;C.thirdParallaxFix=true;C.thirdADS=false;C.thirdADSDistance=4
C.animatedBackground=true;C.animatedKitten=true
local defaults={}; for k,v in pairs(C) do if type(v)~='table' then defaults[k]=v end end
local savedGravity=workspace.Gravity; local savedFov=cam.FieldOfView; local savedLighting={Brightness=Lighting.Brightness,ClockTime=Lighting.ClockTime,GlobalShadows=Lighting.GlobalShadows,Ambient=Lighting.Ambient,OutdoorAmbient=Lighting.OutdoorAmbient}
local gui=Instance.new('ScreenGui'); gui.Name='NeroV1Completa'; gui.ResetOnSpawn=false; gui.IgnoreGuiInset=true; gui.ZIndexBehavior=Enum.ZIndexBehavior.Sibling; gui.Parent=(gethui and gethui()) or me:WaitForChild('PlayerGui')
local connections={}; local drawings={}; local uiControls={}; local highlights={}; local dead=false; local fps=60; local frameCount=0; local fpsTime=os.clock(); local selectedTab='Player'; local activeTarget=nil; local flyUp=false; local flyDown=false; local noclipSaved={}; local dragActive=false
local function connect(sig,fn) local c=sig:Connect(fn); table.insert(connections,c); return c end
local function mk(class,parent,props) local x=Instance.new(class); for k,v in pairs(props or {}) do x[k]=v end; x.Parent=parent; return x end
local function corner(x,r) mk('UICorner',x,{CornerRadius=UDim.new(0,r or 6)}) end
local function stroke(x,col,thick) mk('UIStroke',x,{Color=col or Color3.fromRGB(45,65,85),Thickness=thick or 1}) end
local function text(parent,s,size,col,bold) return mk('TextLabel',parent,{BackgroundTransparency=1,Text=s,Font=bold and Enum.Font.GothamBold or Enum.Font.Gotham,TextSize=size or 12,TextColor3=col or Color3.fromRGB(215,225,240),TextXAlignment=Enum.TextXAlignment.Left}) end
local function button(parent,label,fn)
 local b=mk('TextButton',parent,{Text=label,Font=Enum.Font.GothamMedium,TextSize=12,TextColor3=Color3.fromRGB(229,232,241),BackgroundColor3=Color3.fromRGB(35,38,50),BorderSizePixel=0,AutoButtonColor=true,TextTruncate=Enum.TextTruncate.AtEnd})
 corner(b,7);connect(b.MouseButton1Click,fn);return b
end
local root=mk('Frame',gui,{Size=UDim2.fromOffset(660,410),AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromScale(.5,.56),BackgroundColor3=Color3.fromRGB(12,9,17),BorderSizePixel=0,Active=true,ClipsDescendants=false});corner(root,12);stroke(root,Color3.fromRGB(144,55,220),1.5)
local scaler=mk('UIScale',root,{Scale=1})
local header=mk('Frame',root,{Size=UDim2.new(1,0,0,49),BackgroundColor3=Color3.fromRGB(21,14,30),BorderSizePixel=0,Active=true})
local brand=text(header,'NERO V1',17,Color3.fromRGB(246,231,255),true);brand.Position=UDim2.fromOffset(17,3);brand.Size=UDim2.fromOffset(180,25);brand.TextTruncate=Enum.TextTruncate.AtEnd
local hide=button(header,'—',function()root.Visible=false end);hide.Size=UDim2.fromOffset(32,30);hide.Position=UDim2.new(1,-42,0,9)
local tabs=mk('ScrollingFrame',root,{Position=UDim2.fromOffset(8,58),Size=UDim2.new(0,156,1,-67),BackgroundColor3=Color3.fromRGB(18,12,25),BorderSizePixel=0,ScrollBarThickness=2,ScrollBarImageColor3=Color3.fromRGB(83,88,110),ScrollingDirection=Enum.ScrollingDirection.Y,CanvasSize=UDim2.new(),AutomaticCanvasSize=Enum.AutomaticSize.Y});corner(tabs,8)
mk('UIListLayout',tabs,{FillDirection=Enum.FillDirection.Vertical,Padding=UDim.new(0,3),SortOrder=Enum.SortOrder.LayoutOrder})
mk('UIPadding',tabs,{PaddingTop=UDim.new(0,5),PaddingBottom=UDim.new(0,5),PaddingLeft=UDim.new(0,5),PaddingRight=UDim.new(0,5)})
local content=mk('ScrollingFrame',root,{Position=UDim2.fromOffset(176,94),Size=UDim2.new(1,-188,1,-105),BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=3,ScrollBarImageColor3=Color3.fromRGB(103,110,137),ScrollingDirection=Enum.ScrollingDirection.Y,AutomaticCanvasSize=Enum.AutomaticSize.Y,CanvasSize=UDim2.new()})
mk('UIListLayout',content,{Padding=UDim.new(0,5),SortOrder=Enum.SortOrder.LayoutOrder})
local layout={buttons={},names={},row=0}
layout.subtitle=text(header,'BLACK CAT  /  BUILD 1.8',9,Color3.fromRGB(186,126,237),true)
layout.subtitle.Position=UDim2.fromOffset(17,27);layout.subtitle.Size=UDim2.fromOffset(220,17)
layout.toastLabel=text(header,'',10,Color3.fromRGB(209,164,255),true)
layout.toastLabel.Position=UDim2.fromOffset(230,10);layout.toastLabel.Size=UDim2.new(1,-370,0,28);layout.toastLabel.TextTruncate=Enum.TextTruncate.AtEnd
layout.search=mk('TextBox',root,{Position=UDim2.new(1,-208,0,59),Size=UDim2.fromOffset(192,28),BackgroundColor3=Color3.fromRGB(35,24,48),BorderSizePixel=0,Text='',PlaceholderText='Buscar nesta aba...',PlaceholderColor3=Color3.fromRGB(167,139,190),TextColor3=Color3.fromRGB(245,234,255),TextSize=11,Font=Enum.Font.Gotham,ClearTextOnFocus=false})
corner(layout.search,7)
layout.filter=function()
 local q=layout.search.Text:lower()
 for _,row in ipairs(content:GetChildren())do
  if row:IsA('Frame') then row.Visible=q=='' or (not row:GetAttribute('Section') and row.Name:lower():find(q,1,true)~=nil) end
 end
end
connect(layout.search:GetPropertyChangedSignal('Text'),function()layout.filter()end)
layout.title=text(root,'Inicio',19,Color3.fromRGB(236,239,250),true);layout.title.Position=UDim2.fromOffset(178,55);layout.title.Size=UDim2.new(1,-385,0,32);layout.title.TextTruncate=Enum.TextTruncate.AtEnd
layout.fit=function()
 local v=workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize or Vector2.new(660,410)
 scaler.Scale=math.max(.15,math.min(C.uiScale,(v.X-16)/660,(v.Y-16)/485))
end
layout.fit()
connect(cam:GetPropertyChangedSignal('ViewportSize'),function()layout.fit()end)
local quick=mk('Frame',gui,{Size=UDim2.fromOffset(415,43),Position=UDim2.new(.5,-207,1,-60),BackgroundColor3=Color3.fromRGB(15,24,37),BorderSizePixel=0});corner(quick,8);stroke(quick)
quick.Visible=C.quickbar
local quickLayout=mk('UIListLayout',quick,{FillDirection=Enum.FillDirection.Horizontal,Padding=UDim.new(0,5),HorizontalAlignment=Enum.HorizontalAlignment.Center,VerticalAlignment=Enum.VerticalAlignment.Center})
local open=button(gui,'N',function()root.Visible=not root.Visible end);open.Size=UDim2.fromOffset(42,42);open.Position=UDim2.fromOffset(10,90)
local flyUpBtn=button(gui,'▲',function()end);flyUpBtn.Size=UDim2.fromOffset(43,42);flyUpBtn.Position=UDim2.new(1,-53,.62,0)
local flyDownBtn=button(gui,'▼',function()end);flyDownBtn.Size=UDim2.fromOffset(43,42);flyDownBtn.Position=UDim2.new(1,-53,.62,48)
local function flyTouch(b,key) connect(b.InputBegan,function(i)if i.UserInputType==Enum.UserInputType.Touch or i.UserInputType==Enum.UserInputType.MouseButton1 then if key=='up' then flyUp=true else flyDown=true end end end);connect(b.InputEnded,function(i)if i.UserInputType==Enum.UserInputType.Touch or i.UserInputType==Enum.UserInputType.MouseButton1 then if key=='up' then flyUp=false else flyDown=false end end end)end
flyTouch(flyUpBtn,'up');flyTouch(flyDownBtn,'down')
local function updateFlyButtons()flyUpBtn.Visible=C.fly;flyDownBtn.Visible=C.fly end
local function notify(msg)
 layout.toast=(layout.toast or 0)+1;local token=layout.toast
 layout.toastLabel.Text=msg
 task.delay(2.5,function()if not dead and brand.Parent and layout.toast==token then layout.toastLabel.Text='' end end)
end
local function char()local ch=me.Character;return ch,ch and ch:FindFirstChildOfClass('Humanoid'),ch and ch:FindFirstChild('HumanoidRootPart')end
local function setNoclip(on)
 if not on then for part,val in pairs(noclipSaved)do if part and part.Parent then pcall(function()part.CanCollide=val end)end end;table.clear(noclipSaved)end
end
local function stopAll()for _,k in ipairs({'speed','jump','jumpPower','gravity','fly','noclip','legit','rage','silent','esp','chams','skeleton','tracers','look','awareness','radar','arrows','targetInfo','fullbright','performance','oreMarkers','wallAssist','showLegitFov','showRageFov','farmHotspots','rivalHud','bowEnabled','thirdPerson'})do C[k]=false end;setNoclip(false);workspace.Gravity=savedGravity;cam.FieldOfView=savedFov;if _G.NeroStableBrightSet then _G.NeroStableBrightSet() end;updateFlyButtons()end
local function toggle(k,v)
 C[k]=v
 if k=='legit' and v then C.rage=false end
 if k=='rage' and v then C.legit=false end
 if k=='noclip' and not v then setNoclip(false)end
 if k=='gravity' then workspace.Gravity=v and C.gravityValue or savedGravity end
 if (k=='fullbright' or k=='fullbrightLocalLight') and _G.NeroStableBrightSet then _G.NeroStableBrightSet() end
 if k=='fly' then updateFlyButtons()end
 if k=='quickbar' then quick.Visible=v end
 if k=='fov' then cam.FieldOfView=C.fov end
 if k=='thirdPerson' and _G.NeroTPSToggle then _G.NeroTPSToggle(v) end
 for _,fn in pairs(uiControls)do pcall(fn)end
end
local function addRow(label,height)
 layout.row=layout.row+1
 local row=mk('Frame',content,{Name=label,LayoutOrder=layout.row,Size=UDim2.new(1,-7,0,height or 35),BackgroundColor3=Color3.fromRGB(26,19,36),BackgroundTransparency=.08,BorderSizePixel=0});corner(row,7);return row
end
layout.switchStyle=function(b)
 b.Text='';b.Size=UDim2.fromOffset(48,24);b.Position=UDim2.new(1,-61,.5,-12)
 local c=b:FindFirstChildOfClass('UICorner');if c then c.CornerRadius=UDim.new(1,0)end
 local knob=mk('Frame',b,{Size=UDim2.fromOffset(18,18),Position=UDim2.fromOffset(3,3),BackgroundColor3=Color3.fromRGB(230,220,240),BorderSizePixel=0,Active=false})
 corner(knob,20)
 return function(on)
  b.BackgroundColor3=on and Color3.fromRGB(147,49,231) or Color3.fromRGB(56,46,70)
  knob.Position=UDim2.fromOffset(on and 27 or 3,3)
  knob.BackgroundColor3=on and Color3.fromRGB(255,248,255) or Color3.fromRGB(167,153,183)
 end
end
local function check(label,key)
 local row=addRow(label,40)
 local t=text(row,label,12);t.Position=UDim2.fromOffset(12,0);t.Size=UDim2.new(1,-82,1,0);t.TextTruncate=Enum.TextTruncate.AtEnd
 local b=button(row,'',function()toggle(key,not C[key])end);b.Size=UDim2.fromOffset(54,26);b.Position=UDim2.new(1,-65,.5,-13);b.TextSize=10
 local paint=layout.switchStyle(b)
 local function update()paint(C[key])end
 table.insert(uiControls,update);update()
end
local function slider(label,key,min,max,step)
 local row=addRow(label,52);local t=text(row,label,12);t.Position=UDim2.fromOffset(11,4);t.Size=UDim2.new(1,-100,0,22)
 local value=text(row,'',12,C.color,true);value.Position=UDim2.new(1,-75,0,5);value.Size=UDim2.fromOffset(68,20);value.TextXAlignment=Enum.TextXAlignment.Right
 local bar=mk('Frame',row,{Position=UDim2.fromOffset(12,30),Size=UDim2.new(1,-24,0,14),BackgroundColor3=Color3.fromRGB(46,49,64),BorderSizePixel=0,Active=true});corner(bar,4)
 local fill=mk('Frame',bar,{Size=UDim2.new(),BackgroundColor3=C.color});corner(fill,4)
 local function update()local pct=math.clamp((C[key]-min)/(max-min),0,1);fill.Size=UDim2.new(pct,0,1,0);value.Text=tostring(math.floor(C[key]*100+.5)/100)end;table.insert(uiControls,update);update()
 local function apply(input)local x=(input.Position.X-bar.AbsolutePosition.X)/math.max(1,bar.AbsoluteSize.X);C[key]=math.clamp(math.floor((min+x*(max-min))/step+.5)*step,min,max);if key=='fov' then cam.FieldOfView=C.fov elseif key=='gravityValue' and C.gravity then workspace.Gravity=C.gravityValue elseif key=='uiScale' then layout.fit() elseif key=='uiOpacity' then root.BackgroundTransparency=1-C.uiOpacity/100 end;update()end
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
local function clearRows()for _,x in ipairs(content:GetChildren())do if x:IsA('Frame')then x:Destroy()end end;table.clear(uiControls);layout.row=0;content.CanvasPosition=Vector2.zero end
local function section(label)
 local r=addRow(label,30);r.BackgroundTransparency=1;r:SetAttribute('Section',true)
 local line=mk('Frame',r,{Position=UDim2.fromOffset(2,9),Size=UDim2.fromOffset(3,13),BackgroundColor3=Color3.fromRGB(184,88,255),BorderSizePixel=0});corner(line,2)
 local t=text(r,label,11,Color3.fromRGB(200,145,245),true);t.Position=UDim2.fromOffset(12,3);t.Size=UDim2.new(1,-20,1,-6);t.TextTruncate=Enum.TextTruncate.AtEnd
end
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
 layout.fit();root.BackgroundTransparency=1-C.uiOpacity/100;cam.FieldOfView=C.fov;workspace.Gravity=C.gravity and C.gravityValue or savedGravity;updateFlyButtons();quick.Visible=C.quickbar;notify('CONFIG CARREGADA');if _G.NeroStableBrightSet then _G.NeroStableBrightSet() end;if _G.NeroTPSToggle then _G.NeroTPSToggle(C.thirdPerson)end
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
 if _G.NeroDegradeESPRepairActive then return end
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
local dgNames={boxes='Chams caixas pequenas e grandes',bags='Chams bolsas de morte',cabinets='Chams gabinetes / armarios',marks='Marcas de coleta',assist='Aim Assist (segurar)',auto='Auto Aim',freecam='Camera livre visual'}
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
   local all=workspace:GetDescendants()
   for i,o in ipairs(all)do
    if dead then return end
    dgIndexPart(o)
    if i%160==0 then task.wait()end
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
 local hasActive=dg.marks or
  ((dg.boxes or dg.bags or dg.cabinets) and not _G.NeroDegradeESPRepairActive)
 local rootPart=me.Character and me.Character:FindFirstChild('HumanoidRootPart')
 if not rootPart then return end
 for o,m in pairs(dgMarkers)do if not o.Parent or (m.kind~='manual' and not dg[m.kind]) then dgClear(o)end end
 if not hasActive then return end
 dgEnsureIndex()
 local count=0
 for o,kind in pairs(dgKnownObjects)do
  if o.Parent and dg[kind] and
    (not _G.NeroDegradeESPRepairActive or
     (kind~='boxes' and kind~='cabinets' and kind~='bags')) and
    not o:IsDescendantOf(me.Character) then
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
 local row=addRow(label,40)
 local t=text(row,label,12);t.Position=UDim2.fromOffset(12,0);t.Size=UDim2.new(1,-82,1,0);t.TextTruncate=Enum.TextTruncate.AtEnd
 local b
 local paint
 local function refresh()
  if b.Parent and paint then paint(dg[key])end
 end
 b=button(row,'',function()if change then change(not dg[key])else dg[key]=not dg[key]end;refresh()end)
 paint=layout.switchStyle(b)
 table.insert(uiControls,refresh);refresh()
end
local function dgScanner()
 section('SCANNER DE OBJETOS')
 local row=addRow('Busca',36)
 local input=mk('TextBox',row,{Position=UDim2.fromOffset(8,4),Size=UDim2.new(1,-16,1,-8),PlaceholderText='Filtrar nome de objeto',Text=dgScanFilter,TextColor3=Color3.new(1,1,1),BackgroundColor3=Color3.fromRGB(35,49,68),ClearTextOnFocus=false,TextSize=12})
 connect(input.FocusLost,function()dgScanFilter=input.Text end)
 action('Atualizar scanner',function()dgScanFilter=input.Text;render('Diagnostico')end)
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
 if selectedTab~=tab then layout.search.Text='' end
 selectedTab=tab;clearRows();layout.title.Text=layout.names[tab] or tab
 for key,b in pairs(layout.buttons)do
  b.BackgroundColor3=key==tab and Color3.fromRGB(83,35,125) or Color3.fromRGB(18,12,25)
  b.TextColor3=key==tab and Color3.fromRGB(232,237,255) or Color3.fromRGB(165,171,194)
 end
 if tab=='Player' then
  section('MOVIMENTO');check('WalkSpeed','speed');slider('Velocidade','speedValue',16,200,1)
  check('Infinite Jump','jump');check('JumpPower personalizado','jumpPower');slider('Forca do pulo','jumpValue',50,200,5)
  section('FISICA');check('Gravidade personalizada','gravity');slider('Gravidade','gravityValue',0,196.2,5)
  section('VOO E CAMERA LIVRE');check('Fly','fly');slider('Velocidade do Fly','flySpeed',10,150,5);check('NoClip fisico (personagem)','noclip')
  action('Fly + NoClip',function()local v=not C.fly;toggle('fly',v);toggle('noclip',v)end)
  check('Escalada controlada | parede/telhado','wallAssist')
  dgToggleRow('NoClip VISUAL / Freecam','freecam',dgCamera)
  slider('Velocidade do Freecam','freecamSpeed',10,160,5)
 elseif tab=='Legitbot' then
  section('CONTROLE DE MIRA');check('Assistencia de camera','legit');check('Trava Caps Lock (fora do FOV)','capsLockAim');choice('Ponto Caps Lock','capsAimPoint',{'Centro','Cabeca'});check('Mostrar circulo FOV','showLegitFov');slider('FOV em pixels','legitFov',30,600,10);slider('Suavidade','legitSmooth',2,30,1);slider('Alcance','legitRange',0,1500,25)
  choice('Parte do corpo','legitPart',{'Head','HumanoidRootPart'});check('Wall Check','legitWall');check('Team Check','legitTeam')
  check('Prediction','prediction');slider('Prediction (segundos)','predictionTime',0,.35,.01)
  choice('Ativacao','aimMode',{'Segurar','Alternar','Sempre ativo'});check('Mira no celular','mobileAim')
 elseif tab=='Ragebot' then
  section('CONTROLE DE MIRA');check('Camera snap','rage');check('Trava Caps Lock (fora do FOV)','capsLockAim');choice('Ponto Caps Lock','capsAimPoint',{'Centro','Cabeca'});check('Mostrar circulo FOV','showRageFov');slider('FOV em pixels','rageFov',30,800,10);slider('Alcance','rageRange',0,1500,25)
  choice('Parte do corpo','ragePart',{'Head','HumanoidRootPart'});check('Wall Check','rageWall');check('Team Check','rageTeam')
 elseif tab=='Players' then
  section('VISUAIS PRINCIPAIS');check('Rival Tracker minimalista','rivalHud');check('ESP principal','esp');check('Nomes','names');check('Vida','health');check('Box ESP','boxes');check('Distancia','distance');check('Chams','chams');check('Skeleton R6 / R15','skeleton');check('Tracers','tracers')
  section('FILTROS E ALCANCE');check('Look Direction','look');check('LOOKING / LOCKING estimado','awareness');check('Team Check','teamCheck');check('Visible Only','visibleOnly');slider('Alcance','espRange',0,1500,25);slider('Opacidade','opacity',20,100,5)
  section('CORES');check('Box vermelha se visivel','espVisibleRed');check('Tracer vermelho se visivel','espTracerVisibleRed');colorChoice('Cor Box','boxColor');colorChoice('Cor Chams','chamColor');colorChoice('Cor Skeleton','skeletonColor');colorChoice('Cor Tracer','tracerColor')
  section('INFORMACOES ADICIONAIS');check('Radar 2D','radar');check('Setas fora da tela','arrows');check('Target Info','targetInfo');check('Smart ESP','smartEsp')
 elseif tab=='Arco' then
  if _G.NeroBowBuildUI then _G.NeroBowBuildUI() else action('MODULO ARCO CARREGANDO',function()end)end
 elseif tab=='Terceira Pessoa' then
  if _G.NeroTPSBuildUI then _G.NeroTPSBuildUI()
  else action('CAMERA TERCEIRA PESSOA CARREGANDO',function()end)end
 elseif tab=='DEGRADE' then
  section('ACESSO RAPIDO')
  action('Ativar todos os Chams',function()
   dg.boxes=true;dg.cabinets=true;dg.bags=true;C.oreMarkers=true
   C.oreIron=true;C.oreSulfur=true;C.oreStone=true
   if _G.NeroDegradeESPForceScan then _G.NeroDegradeESPForceScan()end
   render('DEGRADE')
  end)
  section('MINERIOS')
  check('Chams de minerios','oreMarkers');check('Metal','oreIron');check('Enxofre','oreSulfur');check('Pedra','oreStone')
  slider('Alcance dos minerios','oreRange',100,3000,100)
  action('Limpar Chams de minerios',function()C.oreMarkers=false;clearOre();if _G.NeroDegradeESPForceScan then _G.NeroDegradeESPForceScan()end;render('DEGRADE')end)
  section('ARMAZENAMENTO E LOOT')
  for _,k in ipairs({'boxes','bags','cabinets'})do dgToggleRow(dgNames[k],k)end
  action('Abrir diagnostico',function()render('Diagnostico')end)
  section('HOTSPOTS DE MINERIOS')
  check('Marcar concentracoes de minerios','farmHotspots');slider('Alcance hotspots','hotspotRange',300,2000,100)
  section('HITBOX VISUAL')
  dgToggleRow('Mostrar hitbox de pedra/madeira','hitbox')
  section('COLETA')
  dgToggleRow(dgNames.marks,'marks');dgToggleRow(dgNames.auto,'auto')
  local aimRow=addRow('Segurar Aim Assist',38)
  local aimBtn=button(aimRow,'SEGURAR AIM ASSIST',function()end)
  aimBtn.Size=UDim2.new(1,-12,1,-6);aimBtn.Position=UDim2.fromOffset(6,3)
  connect(aimBtn.InputBegan,function(i)if i.UserInputType==Enum.UserInputType.Touch or i.UserInputType==Enum.UserInputType.MouseButton1 then dgHeld=true end end)
  connect(aimBtn.InputEnded,function(i)if i.UserInputType==Enum.UserInputType.Touch or i.UserInputType==Enum.UserInputType.MouseButton1 then dgHeld=false end end)
  section('MOVIMENTACAO')
  check('Escalada de paredes / telhados','wallAssist')
 elseif tab=='Diagnostico' then
  section('STATUS E MANUTENCAO')
  action('REFAZER BUSCA DOS ESP',function()
   if _G.NeroDegradeESPForceScan then
    _G.NeroDegradeESPForceScan()
   else notify('ESP REPARO INICIALIZANDO')end
  end)
  action('DIAGNOSTICAR NOMES REAIS (COPIAR)',function()
   if not _G.NeroDegradeESPDiagnose then
    notify('DIAGNOSTICO AINDA NAO CARREGOU')
    return
   end
   local ok,err=pcall(_G.NeroDegradeESPDiagnose)
   if ok then
    notify('NOMES NO CONSOLE; COPIADOS SE POSSIVEL')
   else
    warn('NERO ESP DIAGNOSTICO: '..tostring(err))
    notify('ERRO NA BUSCA DE NOMES')
   end
  end)
  local repairStatusRow=addRow('ESP Status',73)
  local repairStatusText=text(repairStatusRow,'AGUARDANDO INDEXACAO DE OBJETOS...',11,C.color,true)
  repairStatusText.Position=UDim2.fromOffset(10,5)
  repairStatusText.Size=UDim2.new(1,-20,1,-10)
  repairStatusText.TextWrapped=true
  local statusClock=0
  local statusConnection
  statusConnection=RS.Heartbeat:Connect(function(dt)
   if dead or not repairStatusRow.Parent then
    statusConnection:Disconnect();return
   end
   statusClock=statusClock+dt
   if statusClock<.5 then return end
   statusClock=0
   repairStatusText.Text=_G.NeroDegradeESPStatus or
      'MODULO ESP INICIALIZANDO...'
  end)
  dgScanner()
 elseif tab=='Inicio' then
  local welcome=addRow('Bem-vindo',86)
  local t=text(welcome,'NERO  /  BLACK CAT',19,Color3.fromRGB(233,237,255),true);t.Position=UDim2.fromOffset(13,9);t.Size=UDim2.new(1,-26,0,28)
  local sub=text(welcome,'Build 1.8  |  BLACK CAT\nEscolha uma categoria no menu lateral.',12,Color3.fromRGB(166,173,196));sub.Position=UDim2.fromOffset(13,39);sub.Size=UDim2.new(1,-26,0,38);sub.TextWrapped=true
  section('ACESSO RAPIDO')
  action('Visuais de jogadores',function()render('Players')end)
  action('DEGRADE / recursos',function()render('DEGRADE')end)
  action('Camera em terceira pessoa',function()render('Terceira Pessoa')end)
  action('Diagnostico e scanner',function()render('Diagnostico')end)
  section('SESSAO')
  action('Desligar todas as funcoes',function()stopAll();notify('FUNCOES DESLIGADAS')end)
 elseif tab=='Misc' then
  section('ILUMINACAO E CAMERA');check('FullBright','fullbright');slider('Intensidade FullBright','fullbrightLevel',1,3,1);check('Luz de proximidade (interiores)','fullbrightLocalLight');slider('FOV da camera','fov',50,120,5);section('DESEMPENHO');check('FPS na tela','fps');check('Performance Mode','performance')
  action('Restaurar iluminacao e camera',function()toggle('fullbright',false);C.fov=savedFov;cam.FieldOfView=savedFov;render('Misc')end)
 elseif tab=='Settings' then
  section('INTERFACE');check('Fundo animado','animatedBackground');check('Gatinho animado','animatedKitten');slider('Escala da UI','uiScale',.7,1.2,.05);slider('Opacidade do fundo','uiOpacity',60,100,5);colorChoice('Cor principal','color')
  section('ATALHOS');for _,item in ipairs({{'Fly','fly'},{'Infinite Jump','jump'},{'WalkSpeed','speed'},{'NoClip fisico','noclip'},{'Freecam visual / tecla rapida','freecam'},{'Legitbot','legit'},{'Ragebot','rage'},{'ESP','esp'},{'Panic','panic'},{'Quick Bar','quickbar'}})do keybind(item[1],item[2])end
  section('ACESSO RAPIDO')
  check('Mostrar barra de clique rapido','quickbar')
  action('Ativar/desativar Freecam visual',function()dgCamera(not dg.freecam)end)
  section('PERFIS');action('Salvar configuracao',save);action('Carregar configuracao',function()load();render('Settings')end)
  action('Restaurar padroes',function()stopAll();for k,v in pairs(defaults)do C[k]=v end;C.binds={};render('Settings')end)
  action('UNLOAD: remover painel',function()_G.NeroV1Unload()end)
 end
 layout.filter()
 if scrollY and scrollY>0 then
  task.defer(function()
   RS.Heartbeat:Wait()
   if dead or selectedTab~=tab or not content.Parent then return end
   local maxY=math.max(0,content.AbsoluteCanvasSize.Y-content.AbsoluteWindowSize.Y)
   content.CanvasPosition=Vector2.new(0,math.min(scrollY,maxY))
  end)
 end
end
for index,item in ipairs({
 {'Inicio','Inicio'},{'Player','Movimento'},{'Legitbot','Mira suave'},{'Ragebot','Mira rapida'},
 {'Players','Visuais'},{'Arco','Arco'},{'Terceira Pessoa','Camera 3P'},{'DEGRADE','DEGRADE'},
 {'Misc','Ambiente'},{'Diagnostico','Diagnostico'},{'Settings','Configuracoes'}
})do
 local tab,label=item[1],item[2];layout.names[tab]=label
 local b=button(tabs,'  '..label,function()render(tab)end);b.Size=UDim2.new(1,-3,0,36);b.LayoutOrder=index;b.TextXAlignment=Enum.TextXAlignment.Left
 layout.buttons[tab]=b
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
 -- FullBright robusto aplicado no final da renderizacao, nunca em pulsos de .5s.
 if C.performance and not C.fullbright then Lighting.GlobalShadows=false end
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
 if _G.NeroBowAimHook and _G.NeroBowAimHook(dt) then
  neroCapsTarget=nil;neroWasHoldingCaps=false;aimCache=nil
  neroCapsButton.Visible=false
  return
 end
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
RS:BindToRenderStep('NeroV14EspVisual',Enum.RenderPriority.Last.Value-7,function()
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

-- NERO V1 | BLACK CAT | Build 1.8: arte animada opcional (atlas PNG local).
task.defer(function()
 local ok,err=pcall(function()
  local function localImage(name)
   local path='NeroV1_Assets/'..name
   local register=getcustomasset or getsynasset
   if type(register)~='function' then return nil end
   if type(isfile)=='function' and not isfile(path) then return nil end
   local success,id=pcall(register,path)
   if success and type(id)=='string' and id~='' then return id end
   return nil
  end
  local bgId=localImage('background.png')
  local catId=localImage('kitten.png')
  layout.assetStatus=(bgId and 'FUNDO OK' or 'FUNDO AUSENTE')..' | '..(catId and 'GATO OK' or 'GATO AUSENTE')
  local bg,kitty
  if bgId then
   bg=mk('ImageLabel',root,{Name='NeroAnimatedBackground',Size=UDim2.fromScale(1,1),BackgroundTransparency=1,Image=bgId,ImageTransparency=.43,ScaleType=Enum.ScaleType.Crop,ImageRectSize=Vector2.new(192,152),ZIndex=1})
   corner(bg,12)
   -- Root children with controls draw above the image; their descendants keep inherited stacking.
   header.ZIndex=3;tabs.ZIndex=3;content.ZIndex=3;layout.title.ZIndex=3;layout.search.ZIndex=3
   for _,child in ipairs(root:GetChildren())do
    if child:IsA('GuiObject') and child~=bg and child.ZIndex<3 then child.ZIndex=3 end
   end
   content.BackgroundTransparency=1
  end
  if catId then
   kitty=mk('ImageLabel',root,{Name='NeroKitten',Position=UDim2.new(1,-195,0,-74),Size=UDim2.fromOffset(130,84.5),BackgroundTransparency=1,Image=catId,ImageRectSize=Vector2.new(160,104),ZIndex=20})
  end
  layout.hasKitten=kitty~=nil
  local backgroundClock=0
  local kittenClock=0
  local pause=0
  local prevBg=-1
  local prevCat=-1
  connect(RS.Heartbeat,function(dt)
   if dead or not root.Parent then return end
   if bg then bg.Visible=C.animatedBackground end
   if kitty then kitty.Visible=C.animatedKitten end
   if not root.Visible then return end
   if bg and bg.Visible then
    backgroundClock=(backgroundClock+dt)%1
    local frame=math.min(24,math.floor(backgroundClock/.04))
    if frame~=prevBg then bg.ImageRectOffset=Vector2.new((frame%5)*192,math.floor(frame/5)*152);prevBg=frame end
   end
   if kitty and kitty.Visible then
    if pause>0 then pause=math.max(0,pause-dt)
    else
     kittenClock=kittenClock+dt
     if kittenClock>=5.04 then kittenClock=0;pause=math.random(20,55)/10 end
    end
    local frame=math.min(35,math.floor(kittenClock/.14))
    if frame~=prevCat then kitty.ImageRectOffset=Vector2.new((frame%6)*160,math.floor(frame/6)*104);prevCat=frame end
   end
  end)
 end)
 if not ok then warn('NERO V1 ART: '..tostring(err))end
end)

-- Nero V1.4 Black Cat cosmetic extension; V1.3 initialization remains intact.
task.defer(function()
 local ok,err=pcall(function()
  local TS=game:GetService('TweenService')
  if dead or not root or not root.Parent then return end
  brand.Text='NERO V1'
  local cat=mk('Frame',root,{Name='BlackCatMascot',Visible=not layout.hasKitten and C.animatedKitten,Size=UDim2.fromOffset(86,80),Position=UDim2.new(1,-145,0,-68),BackgroundTransparency=1,ZIndex=12})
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
    cat.Visible=not layout.hasKitten and C.animatedKitten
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




-- NERO SKIN LAB | MODULO ISOLADO / NAO IMPEDE INICIALIZACAO DO NERO
-- A interface principal ja foi criada antes deste modulo iniciar.
task.defer(function()
 local ok,problem=pcall(function()
  local skinGui=gui
  local skinClosed=false
  local skinEnabled=false
  local skinGlow=false
  local skinTextures=true
  local skinAllTools=true
  local preset='Nero Gold'
  local saved={} -- referencias fortes: SurfaceAppearance removida temporariamente precisa ser restauravel
  local overlays={}
  local modelCache=nil
  local toolCache=nil
  local queued=false
  local busy=false
  local lastStatus='PRONTO'
  local connectionsLocal={}
  local palettes={
   ['Nero Gold']={Color3.fromRGB(19,21,27),Color3.fromRGB(77,57,30),Color3.fromRGB(250,192,63)},
   ['Nero Cyber']={Color3.fromRGB(12,32,53),Color3.fromRGB(25,90,117),Color3.fromRGB(48,235,255)},
   ['Nero Crimson']={Color3.fromRGB(31,17,22),Color3.fromRGB(114,28,45),Color3.fromRGB(255,70,94)},
   ['Nero Frost']={Color3.fromRGB(169,195,220),Color3.fromRGB(101,147,183),Color3.fromRGB(212,245,255)},
   ['Nero Phantom']={Color3.fromRGB(14,17,24),Color3.fromRGB(51,38,67),Color3.fromRGB(167,89,250)},
   ['Nero Toxic']={Color3.fromRGB(19,29,21),Color3.fromRGB(60,84,34),Color3.fromRGB(155,240,65)}
  }
  local order={'Nero Gold','Nero Cyber','Nero Crimson','Nero Frost','Nero Phantom','Nero Toxic'}
  local originalUnload=_G.NeroV1Unload
  local function conn(signal,fn)
   local c=signal:Connect(fn)
   connectionsLocal[#connectionsLocal+1]=c
   return c
  end
  local function restore()
   for _,v in ipairs(overlays)do pcall(function()v:Destroy()end)end
   table.clear(overlays)
   for obj,data in pairs(saved)do
    pcall(function()
     if obj.Parent then
      if data.kind=='part' then
       obj.Color=data.color
       obj.Material=data.material
       obj.Reflectance=data.reflectance
       if data.variant~=nil then obj.MaterialVariant=data.variant end
       if data.texture~=nil then obj.TextureID=data.texture end
      elseif data.kind=='mesh' then obj.TextureId=data.texture
      elseif data.kind=='decal' then obj.Transparency=data.opacity
      elseif data.kind=='surface' then obj.Parent=data.parent end
     elseif data.kind=='surface' and data.parent and data.parent.Parent then
      obj.Parent=data.parent
     end
    end)
    saved[obj]=nil
   end
  end
  local function equipped()
   local ch=me.Character
   if not ch then return nil end
   for _,node in ipairs(ch:GetChildren())do
    if node:IsA('Tool') then return node end
   end
   return nil
  end
  local function findView(tool)
   local camera=workspace.CurrentCamera
   if not camera then return nil end
   for _,node in ipairs(camera:GetChildren())do
    if node:IsA('Model') then
     local name=node.Name:lower()
     if name:find('view',1,true) or name:find('arm',1,true) or
        name:find('weapon',1,true) or name=='vm' or
        name:find('firstperson',1,true) then
      if tool then return node end
      for _,item in ipairs(node:GetDescendants())do
       local partName=item.Name:lower()
       if partName:find('barrel',1,true) or
          partName:find('magazine',1,true) or
          partName:find('receiver',1,true) or
          partName:find('muzzle',1,true) then return node end
      end
     end
    end
   end
   return nil
  end
  local function isBodyPart(part,owner)
   local node=part
   while node and node~=owner do
    local name=node.Name:lower():gsub('[^%w]','')
    if name:find('leftarm',1,true) or name:find('rightarm',1,true) or
      name:find('lefthand',1,true) or name:find('righthand',1,true) or
      name=='glove' or name=='gloves' or name=='finger' or
      name=='head' or name=='humanoidrootpart' or name=='sleeve' then return true end
    node=node.Parent
   end
   return false
  end
  local function capture(part)
   if saved[part] then return end
   local data={kind='part',color=part.Color,
    material=part.Material,reflectance=part.Reflectance}
   pcall(function()data.variant=part.MaterialVariant end)
   if part:IsA('MeshPart')then pcall(function()data.texture=part.TextureID end)end
   saved[part]=data
  end
  local function paint(owner,skipArms,colors)
   if not owner or not owner.Parent then return 0 end
   local parts={}
   for _,part in ipairs(owner:GetDescendants())do
    if part:IsA('BasePart') and part.Transparency<.96 and
      (not skipArms or not isBodyPart(part,owner)) then
     parts[#parts+1]=part
    end
   end
   table.sort(parts,function(a,b)return a.Name<b.Name end)
   local total=0
   for i,part in ipairs(parts)do
    capture(part)
    local lower=part.Name:lower()
    local accent=lower:find('sight',1,true) or lower:find('scope',1,true) or
       lower:find('bolt',1,true) or lower:find('muzzle',1,true) or
       lower:find('accent',1,true) or lower:find('stripe',1,true)
    local secondary=lower:find('mag',1,true) or
       lower:find('grip',1,true) or lower:find('barrel',1,true)
    local tier=accent and 3 or secondary and 2 or
       (i%7==0 and 3 or i%3==0 and 2 or 1)
    local good=pcall(function()
     part.Color=colors[tier]
     part.Material=tier==3 and Enum.Material.Neon or Enum.Material.Metal
     part.Reflectance=tier==3 and .06 or .015
     part.MaterialVariant=''
    end)
    if good then total=total+1 end
    if skinTextures and part:IsA('MeshPart') then
     pcall(function()part.TextureID='' end)
    end
   end
   if skinTextures then
    for _,item in ipairs(owner:GetDescendants())do
     local isAppearance=item:IsA('SurfaceAppearance')
     local isMesh=item:IsA('SpecialMesh')
     local isDecal=item:IsA('Decal') or item:IsA('Texture')
     if isAppearance or isMesh or isDecal then
      local host=item:FindFirstAncestorWhichIsA('BasePart')
      if host and host:IsDescendantOf(owner) and
        (not skipArms or not isBodyPart(host,owner)) then
       if not saved[item] then
        if isAppearance then
         saved[item]={kind='surface',parent=item.Parent}
         pcall(function()item.Parent=nil end)
        elseif isMesh then
         saved[item]={kind='mesh',texture=item.TextureId}
         pcall(function()item.TextureId='' end)
        else
         saved[item]={kind='decal',opacity=item.Transparency}
         pcall(function()item.Transparency=1 end)
        end
       end
      end
     end
    end
   end
   if skinGlow and #parts>0 then
    local anchor=owner:IsA('Tool') and owner:FindFirstChild('Handle') or parts[1]
    if anchor and anchor:IsA('BasePart') then
     local h=Instance.new('Highlight')
     h.Adornee=anchor
     h.FillColor=colors[3]
     h.OutlineColor=colors[3]
     h.FillTransparency=.84
     h.OutlineTransparency=.3
     h.DepthMode=Enum.HighlightDepthMode.Occluded
     h.Parent=skinGui
     overlays[#overlays+1]=h
    end
   end
   return total
  end
  local function refresh()
   if skinClosed or busy then return end
   busy=true
   local ok,err=pcall(function()
    restore()
    if not skinEnabled then
     lastStatus='DESLIGADO | ORIGINAL RESTAURADO'
     modelCache=nil
     toolCache=nil
     return
    end
    local tool=equipped()
    local vm=findView(tool)
    local palette=palettes[preset]
    local applied=0
    if tool then applied=applied+paint(tool,false,palette)end
    if vm then applied=applied+paint(vm,true,palette)end
    toolCache=tool
    modelCache=vm
    if applied>0 then
     lastStatus=preset..' | '..applied..' PECAS COLORIDAS'
    else
     lastStatus='NENHUMA ARMA / MODELO ACESSIVEL'
    end
   end)
   if not ok then
    lastStatus='ERRO: '..string.sub(tostring(err),1,100)
    warn('NERO SKINS: '..tostring(err))
   end
   busy=false
  end
  local function schedule()
   if queued or skinClosed or not skinEnabled then return end
   queued=true
   task.delay(.2,function()
    queued=false
    if not skinClosed then refresh()end
   end)
  end
  local top=button(header,'SKINS',function()end)
  top.Size=UDim2.fromOffset(68,27)
  top.Position=UDim2.new(1,-114,0,8)
  top.BackgroundColor3=Color3.fromRGB(49,68,89)
  local panel=mk('Frame',gui,{
   Name='NeroSkinLab',Size=UDim2.fromOffset(310,358),
   AnchorPoint=Vector2.new(1,.5),
   Position=UDim2.new(1,-9,.5,0),Visible=false,
   BackgroundColor3=Color3.fromRGB(12,20,33),
   BorderSizePixel=0,ZIndex=80,Active=true
  })
  corner(panel,9);stroke(panel,Color3.fromRGB(52,89,117),1.3)
  local headerSkin=text(panel,'NERO SKIN LAB  |  ARMAS',13,Color3.fromRGB(84,196,255),true)
  headerSkin.Position=UDim2.fromOffset(12,9)
  headerSkin.Size=UDim2.new(1,-48,0,24)
  headerSkin.ZIndex=81
  local close=button(panel,'X',function()panel.Visible=false end)
  close.Size=UDim2.fromOffset(26,25)
  close.Position=UDim2.new(1,-34,0,8)
  close.ZIndex=81
  local scroll=mk('ScrollingFrame',panel,{
   Position=UDim2.fromOffset(8,40),Size=UDim2.new(1,-16,1,-86),
   BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=3,
   AutomaticCanvasSize=Enum.AutomaticSize.Y,CanvasSize=UDim2.new(),
   ZIndex=81
  })
  mk('UIListLayout',scroll,{Padding=UDim.new(0,6),SortOrder=Enum.SortOrder.LayoutOrder})
  local status=text(panel,'DESLIGADO',10,Color3.fromRGB(191,210,232),false)
  status.Position=UDim2.new(0,12,1,-42)
  status.Size=UDim2.new(1,-24,0,34)
  status.TextWrapped=true
  status.ZIndex=81
  local function entry(label,action,color)
   local b=button(scroll,label,action)
   b.Size=UDim2.new(1,-6,0,31)
   b.ZIndex=82
   if color then b.BackgroundColor3=color end
   return b
  end
  for _,name in ipairs(order)do
   local colors=palettes[name]
   entry(name,function()
    preset=name
    skinEnabled=true
    refresh()
   end,colors[2])
  end
  entry('REAPLICAR NA ARMA ATUAL',function()refresh()end)
  entry('LIGAR / DESLIGAR SKIN',function()
   skinEnabled=not skinEnabled
   refresh()
  end,Color3.fromRGB(33,92,100))
  entry('MOSTRAR BRILHO: LIGAR / DESLIGAR',function()
   skinGlow=not skinGlow
   refresh()
  end)
  entry('SOBREPOR TEXTURAS: LIGAR / DESLIGAR',function()
   skinTextures=not skinTextures
   refresh()
  end)
  entry('VOLTAR A APARENCIA ORIGINAL',function()
   skinEnabled=false
   refresh()
  end,Color3.fromRGB(104,43,57))
  top.MouseButton1Click:Connect(function()
   panel.Visible=not panel.Visible
   if panel.Visible then
    local tool=equipped()
    status.Text='ARMA: '..(tool and tool.Name or 'SEM TOOL')..' | '..lastStatus
   end
  end)
  conn(me.CharacterAdded,function()
   schedule()
  end)
  conn(workspace:GetPropertyChangedSignal('CurrentCamera'),schedule)
  local skinCheckClock=0
  conn(RS.Heartbeat,function(dt)
   if skinClosed or not panel.Parent then return end
   skinCheckClock=skinCheckClock+dt
   if skinCheckClock<.55 then return end
   skinCheckClock=0
   if skinEnabled and not busy then
    local current=equipped()
    local view=findView(current)
    if current~=toolCache or view~=modelCache then schedule()end
   end
   if panel.Visible then
    local tool=equipped()
    local info='ARMA: '..(tool and tool.Name or 'SEM TOOL')
    status.Text=info..' | '..lastStatus
   end
  end)
  _G.NeroV1Unload=function()
   skinClosed=true
   restore()
   for _,c in ipairs(connectionsLocal)do pcall(function()c:Disconnect()end)end
   if originalUnload then originalUnload()end
  end
 end)
 if not ok then
  warn('NERO SKIN LAB: Falha isolada: '..tostring(problem))
  pcall(function()
   local t=text(header,'SKINS ERRO (VER CONSOLE)',10,Color3.fromRGB(255,130,130))
   t.Position=UDim2.new(1,-210,0,12)
   t.Size=UDim2.fromOffset(160,25)
  end)
 end
end)


-- NERO V1.4 | FULLBRIGHT ESTAVEL + ARCO PREDITIVO
-- Modulos de inicializacao protegida, apos a abertura do painel principal.
task.defer(function()
 local ok,problem=pcall(function()
-- NERO FULLBRIGHT V3 | MODO ESTAVEL
  -- Nao reescreve ClockTime, Brightness, neblina nem iluminacao do jogo.
  -- Corrige a imagem com efeito proprio e luz local opcional; sem disputa.
  local brightRunning=true
  local brightEffect=nil
  local brightRoot=nil
  local brightPoint=nil
  local brightLastEffectLevel=nil
  local brightLastLightLevel=nil
  local brightLastNearby=nil
  local brightClock=0
  local brightParams={
   [1]={brightness=.26,contrast=-.09,localBrightness=1.6,range=32},
   [2]={brightness=.39,contrast=-.15,localBrightness=2.6,range=42},
   [3]={brightness=.52,contrast=-.22,localBrightness=3.7,range=52}
  }
  local function removeBrightLight()
   if brightPoint then pcall(function()brightPoint:Destroy()end)end
   brightPoint=nil
   brightRoot=nil
  end
  local function brightRestore()
   if brightEffect then pcall(function()brightEffect:Destroy()end)end
   brightEffect=nil
   removeBrightLight()
   brightLastEffectLevel=nil
   brightLastLightLevel=nil
   brightLastNearby=nil
  end
  local function applyBrightState()
   if not brightRunning or dead or not C.fullbright then
    if brightEffect or brightPoint then brightRestore()end
    return
   end
   local lvl=math.clamp(math.floor(tonumber(C.fullbrightLevel) or 2),1,3)
   local nearby=C.fullbrightLocalLight~=false
   local profile=brightParams[lvl]
   if not brightEffect or brightEffect.Parent~=Lighting then
    if brightEffect then pcall(function()brightEffect:Destroy()end)end
    brightEffect=Instance.new('ColorCorrectionEffect')
    brightEffect.Name='NeroStableFullBrightColor'
    brightEffect.Enabled=true
    brightEffect.TintColor=Color3.new(1,1,1)
    brightEffect.Saturation=0
    brightEffect.Parent=Lighting
    brightLastEffectLevel=nil
   end
   if brightLastEffectLevel~=lvl then
    brightEffect.Brightness=profile.brightness
    brightEffect.Contrast=profile.contrast
    brightLastEffectLevel=lvl
   end
   if not nearby then
    if brightPoint then removeBrightLight()end
   else
    local character=me.Character
    local rootPart=character and character:FindFirstChild('HumanoidRootPart')
    if not rootPart then
     if brightPoint then removeBrightLight()end
    else
     if brightPoint and (brightRoot~=rootPart or
          brightPoint.Parent~=rootPart) then
      removeBrightLight()
     end
     if not brightPoint then
      brightPoint=Instance.new('PointLight')
      brightPoint.Name='NeroStableFullBrightNearby'
      brightPoint.Color=Color3.new(1,1,1)
      brightPoint.Shadows=false
      brightPoint.Parent=rootPart
      brightRoot=rootPart
      brightLastLightLevel=nil
     end
     if brightLastLightLevel~=lvl or brightLastNearby~=nearby then
      brightPoint.Brightness=profile.localBrightness
      brightPoint.Range=profile.range
      brightLastLightLevel=lvl
     end
    end
   end
   brightLastNearby=nearby
  end
  _G.NeroStableBrightSet=applyBrightState
  -- O polling verifica somente se a opcao/forca mudou ou se houve respawn.
  -- Nenhuma propriedade de Lighting do DEGRADE e reescrita por frame.
  local lastBrightFlag=false
  local lastLevelValue=nil
  local lastLocalValue=nil
  local brightConnection=RS.Heartbeat:Connect(function(dt)
   if not brightRunning or dead then return end
   brightClock=brightClock+dt
   if brightClock<.25 then return end
   brightClock=0
   local on=C.fullbright==true
   local level=C.fullbrightLevel
   local localLight=C.fullbrightLocalLight
   if on~=lastBrightFlag or level~=lastLevelValue or
       localLight~=lastLocalValue or
       (on and (not brightEffect or brightEffect.Parent~=Lighting or
       (localLight and me.Character and
         (brightRoot~=me.Character:FindFirstChild('HumanoidRootPart') or
          (brightPoint and brightPoint.Parent~=brightRoot) or
          not brightPoint)))) then
    lastBrightFlag=on
    lastLevelValue=level
    lastLocalValue=localLight
    local good,problem=pcall(applyBrightState)
    if not good then warn('NERO FULLBRIGHT ESTAVEL: '..tostring(problem))end
   end
  end)
  applyBrightState()

    -- Arma atual -> perfil balistico (estimativas, NAO dados oficiais DEGRADE).
  local bowTool=nil
  local bowKind=nil
  local bowName=nil
  local bowClock=0
  local bowTarget=nil
  local bowTargetClock=0
  local bowHeld=false
  local bowStatus='SEM ARCO'
  local bowFlight=0
  local bowError=nil
  local bowClosed=false
  local bowLastWarn=0
  local connectionsBow={}
  local bowWeapons={'bow','recurve','longbow','arco','compound'}
  local function bowClassify(raw)
   if type(raw)~='string' then return nil end
   local n=raw:lower()
   if n:find('crossbow',1,true) or n:find('besta',1,true) or
      n:find('bowling',1,true) then return nil end
   if n:find('compound',1,true) or n:find('composto',1,true)then
    return 'Composto'
   end
   if n:find('bow',1,true) or n:find('arco',1,true) or
      n:find('recurve',1,true) then return 'Comum' end
   return nil
  end
  local function bowDetect()
   local ch=me.Character
   local weapon=nil
   local name=nil
   local kind=nil
   if ch then
    for _,node in ipairs(ch:GetChildren())do
     if node:IsA('Tool') then
      weapon=node
      name=node.Name
      kind=bowClassify(name)
      if not kind then
       for _,attr in ipairs({'WeaponType','ItemType','ToolType'})do
        kind=bowClassify(node:GetAttribute(attr))
        if kind then break end
       end
      end
      break
     end
    end
   end
   if not kind then
    local camera=workspace.CurrentCamera
    if camera then
     -- Alguns jogos colocam o arco como ViewModel na camera, nao como Tool.
     for _,node in ipairs(camera:GetChildren())do
      if node:IsA('Model') then
       kind=bowClassify(node.Name)
       if kind then name=node.Name;break end
       local count=0
       for _,desc in ipairs(node:GetDescendants())do
        if desc:IsA('Model') or desc:IsA('Tool') then
         kind=bowClassify(desc.Name)
         if kind then name=desc.Name;break end
        end
        count=count+1
        if count>=250 then break end
       end
       if kind then break end
      end
     end
    end
   end
   if not C.bowAutoDetect then
    -- Modo manual requer pelo menos um objeto armado/equipado.
    if weapon then
     kind=C.bowManualCompound and 'Composto' or 'Comum'
     name=weapon.Name
    end
   end
   return kind,name,weapon
  end
  local function bowConnected(signal,fn)
   local c=signal:Connect(fn)
   connectionsBow[#connectionsBow+1]=c
   return c
  end
  local bowHud=text(gui,'',12,Color3.fromRGB(138,225,255),true)
  bowHud.Name='NeroBowHud'
  bowHud.Size=UDim2.fromOffset(275,25)
  bowHud.Position=UDim2.new(.5,-137,0,44)
  bowHud.TextXAlignment=Enum.TextXAlignment.Center
  bowHud.Visible=false
  local bowHold=button(gui,'MIRAR ARCO',function()end)
  bowHold.Size=UDim2.fromOffset(115,42)
  bowHold.Position=UDim2.new(1,-126,1,-126)
  bowHold.Visible=false
  bowHold.BackgroundColor3=Color3.fromRGB(21,90,130)
  bowHold.ZIndex=22
  bowConnected(bowHold.InputBegan,function(input)
   if input.UserInputType==Enum.UserInputType.Touch or
      input.UserInputType==Enum.UserInputType.MouseButton1 then
    bowHeld=true
   end
  end)
  bowConnected(bowHold.InputEnded,function(input)
   if input.UserInputType==Enum.UserInputType.Touch or
      input.UserInputType==Enum.UserInputType.MouseButton1 then
    bowHeld=false
   end
  end)
  bowConnected(UIS.InputEnded,function(input)
   if input.UserInputType==Enum.UserInputType.Touch or
      input.UserInputType==Enum.UserInputType.MouseButton1 then
    bowHeld=false
   end
  end)
  local function bowGetSpeed(kind)
   return math.clamp(tonumber(kind=='Composto' and
     C.compoundBowSpeed or C.bowSpeed) or 220,40,600)
  end
  local function bowFindTarget()
   local camera=workspace.CurrentCamera
   local ch=me.Character
   local rootPart=ch and ch:FindFirstChild('HumanoidRootPart')
   if not camera or not rootPart then return nil end
   local viewport=camera.ViewportSize*.5
   local best,score=nil,math.huge
   for _,plr in ipairs(P:GetPlayers())do
    if plr~=me and
       (not C.bowTeamCheck or not me.Team or plr.Team~=me.Team) then
     local character=plr.Character
     local humanoid=character and character:FindFirstChildOfClass('Humanoid')
     local part=character and (character:FindFirstChild('UpperTorso') or
       character:FindFirstChild('Torso') or
       character:FindFirstChild('HumanoidRootPart') or
       character:FindFirstChild('Head'))
     if part and humanoid and humanoid.Health>0 and
       (part.Position-rootPart.Position).Magnitude<=C.bowRange then
      local pos,on=camera:WorldToViewportPoint(part.Position)
      if on and pos.Z>0 then
       local dist=(Vector2.new(pos.X,pos.Y)-viewport).Magnitude
       if dist<=C.bowFov and dist<score and
         (not C.bowWallCheck or visible(part,character)) then
        best=part;score=dist
       end
      end
     end
    end
   end
   return best
  end
  local function bowTargetValid(part)
   if not part or not part.Parent then return false end
   local character=part:FindFirstAncestorOfClass('Model')
   local humanoid=character and character:FindFirstChildOfClass('Humanoid')
   local plr=character and P:GetPlayerFromCharacter(character)
   if not plr or plr==me or not humanoid or humanoid.Health<=0 then
    return false
   end
   if C.bowTeamCheck and me.Team and plr.Team==me.Team then
    return false
   end
   local rootPart=me.Character and me.Character:FindFirstChild('HumanoidRootPart')
   if not rootPart or (rootPart.Position-part.Position).Magnitude>C.bowRange then
    return false
   end
   if C.bowWallCheck and not visible(part,character) then return false end
   local camera=workspace.CurrentCamera
   if not camera then return false end
   local pos,on=camera:WorldToViewportPoint(part.Position)
   if not on or pos.Z<=0 then return false end
   return (Vector2.new(pos.X,pos.Y)-camera.ViewportSize*.5).Magnitude<=C.bowFov*1.3
  end
  local function bowSolution(origin,part,speed)
   local g=math.max(0,workspace.Gravity*
     math.clamp(tonumber(C.bowGravityScale) or .65,0,2.5))
   local lead=math.clamp(tonumber(C.bowLeadScale) or 1,0,2)
   local velocity=part.AssemblyLinearVelocity
   local time=math.clamp((part.Position-origin).Magnitude/speed,0,3)
   local aimDirection=nil
   for iteration=1,5 do
    local future=part.Position+velocity*time*lead
    local delta=future-origin
    local flat=Vector3.new(delta.X,0,delta.Z)
    local horiz=flat.Magnitude
    local newTime,dir
    if g<.01 then
     dir=delta.Magnitude>.1 and delta.Unit or Vector3.new(0,0,-1)
     newTime=delta.Magnitude/speed
    elseif horiz>.1 then
     local v2=speed*speed
     local discriminant=v2*v2-g*(g*horiz*horiz+2*delta.Y*v2)
     if discriminant<0 then return nil,nil,'ALVO FORA DO ARCO BALISTICO' end
     local angle=math.atan((v2-math.sqrt(discriminant))/(g*horiz))
     local cs=math.cos(angle)
     dir=flat.Unit*cs+Vector3.new(0,math.sin(angle),0)
     newTime=horiz/(speed*math.max(.1,cs))
    else
     dir=delta.Magnitude>.1 and delta.Unit or Vector3.new(0,1,0)
     newTime=delta.Magnitude/speed
    end
    aimDirection=dir.Unit
    time=math.clamp(newTime,0,3)
   end
   return origin+aimDirection*1500,time,nil
  end
  _G.NeroBowAimHook=function(dt)
   _G.NeroBowAimDirection=nil
   if dead or bowClosed or not C.bowEnabled or dg.freecam then
    bowHud.Visible=false;bowHold.Visible=false
    return false
   end
   bowClock=bowClock+dt
   if bowClock>=.2 then
    bowClock=0
    local kind,name,tool=bowDetect()
    if kind~=bowKind or tool~=bowTool then
     bowTarget=nil;bowTargetClock=1
    end
    bowKind=kind;bowName=name;bowTool=tool
   end
   local kind=bowKind
   if not kind then
    bowHud.Visible=false;bowHold.Visible=false
    bowStatus='SEM ARCO EQUIPADO'
    return false
   end
   local speed=bowGetSpeed(kind)
   bowHud.Visible=C.bowHud
   bowHold.Visible=not C.bowAlwaysAim
   bowHud.Text=string.format('ARCO %s | %.0f STUDS/S | T=%.2fs',
     kind:upper(),speed,bowFlight)
   local activate=C.bowAlwaysAim or bowHeld or
     UIS:IsMouseButtonPressed(Enum.UserInputType.MouseButton2)
   if not activate then
    bowStatus='ARCO DETECTADO | SEGURE MIRAR'
    return true
   end
   bowTargetClock=bowTargetClock+dt
   if bowTargetClock>=.14 or not bowTargetValid(bowTarget) then
    bowTargetClock=0
    bowTarget=bowFindTarget()
   end
   if not bowTarget then bowStatus='ARCO DETECTADO | SEM ALVO' return true end
   local camera=workspace.CurrentCamera
   if not camera then return true end
   local position,t,err=bowSolution(camera.CFrame.Position,bowTarget,speed)
   if not position then
    bowStatus=err or 'TRAJETORIA INVALIDA'
    bowFlight=0
    return true
   end
   bowFlight=t or 0
   bowStatus=kind..' | COMPENSACAO ATIVA | T='..
     string.format('%.2f',bowFlight)
   if (position-camera.CFrame.Position).Magnitude>.1 then
    local desired=CFrame.lookAt(camera.CFrame.Position,position)
    local smooth=math.clamp(tonumber(C.bowSmooth) or 14,2,40)
    camera.CFrame=camera.CFrame:Lerp(desired,
      1-math.exp(-math.min(dt,.05)*smooth))
    _G.NeroBowAimDirection=camera.CFrame.LookVector
   end
   return true
  end
  _G.NeroBowBuildUI=function()
   section('ARCO E FLECHA | MIRA BALISTICA')
   check('Ativar aimbot para arco','bowEnabled')
   check('Identificar arco automaticamente','bowAutoDetect')
   check('Se manual: arco composto','bowManualCompound')
   check('Mirar automaticamente ao equipar','bowAlwaysAim')
   check('Ver HUD de arco','bowHud')
   check('Verificar paredes','bowWallCheck')
   check('Ignorar jogadores do time','bowTeamCheck')
   slider('Velocidade arco comum (estim.)','bowSpeed',80,600,10)
   slider('Velocidade arco composto (estim.)','compoundBowSpeed',80,600,10)
   slider('Multiplicador de gravidade','bowGravityScale',0,2.5,.05)
   slider('Antecipacao do movimento','bowLeadScale',0,2,.1)
   slider('Suavidade da mira','bowSmooth',2,40,1)
   slider('FOV alvo do arco','bowFov',40,550,10)
   slider('Alcance do arco','bowRange',50,1000,25)
   local row=addRow('Status Arco',62)
   local label=text(row,'',11,C.color,true)
   label.Position=UDim2.fromOffset(10,5)
   label.Size=UDim2.new(1,-20,1,-10)
   label.TextWrapped=true
   local elapsed=0
   local evt
   evt=RS.Heartbeat:Connect(function(dt)
    if dead or not row.Parent then evt:Disconnect();return end
    elapsed=elapsed+dt
    if elapsed<.3 then return end
    elapsed=0
    label.Text='ARMA: '..(bowName or 'SEM ARCO')..
     '\nSTATUS: '..bowStatus
   end)
   local info=addRow('Info balistica',64)
   local lbl=text(info,
    'Valores de velocidade e queda sao estimativas; ajuste\n'..
    'em jogo. Nao altera flechas, dano ou tiros no servidor.',11,
    Color3.fromRGB(177,194,220))
   lbl.Position=UDim2.fromOffset(10,5)
   lbl.Size=UDim2.new(1,-20,1,-10)
   lbl.TextWrapped=true
  end
  local previousUnload=_G.NeroV1Unload
  _G.NeroV1Unload=function()
   bowClosed=true
   brightRunning=false
   _G.NeroStableBrightSet=nil
   pcall(function()brightConnection:Disconnect()end)
   pcall(brightRestore)
   for _,connection in ipairs(connectionsBow)do
    pcall(function()connection:Disconnect()end)
   end
   pcall(function()bowHud:Destroy();bowHold:Destroy()end)
   _G.NeroBowAimHook=nil
   _G.NeroBowAimDirection=nil
   _G.NeroBowBuildUI=nil
   if previousUnload then previousUnload()end
  end
 end)
 if not ok then
  warn('NERO ARCO/FULLBRIGHT: '..tostring(problem))
 end
end)


-- NERO V1.4 | CAMARA TERCEIRA PESSOA
-- Inicio isolado; nao altera armas, tiro, municao ou dano no servidor.
task.defer(function()
 local success,err=pcall(function()
  local enabled=false
  local cleaned=false
  local oldCameraType=nil
  local oldCameraMode=nil
  local oldCameraSubject=nil
  local oldCameraFov=nil
  local trackedCamera=nil
  local yaw=0
  local pitch=0
  local shoulderSide=1
  local actualPosition=nil
  local touchLook=nil
  local mouseFallback=Vector2.zero
  local turnedHumanoid=nil
  local oldAutoRotate=nil
  local savedMouseBehavior=nil
  local savedMouseIcon=nil
  local hasMouseCapture=false
  local status='TERCEIRA PESSOA DESATIVADA'
  local connectionsTPS={}
  local bodyOriginal={}
  local vmOriginal={}
  local visibilityClock=0
  local lastCamPosition=nil
  local function track(signal,fn)
   local connection=signal:Connect(fn)
   connectionsTPS[#connectionsTPS+1]=connection
   return connection
  end
  local function resetPartVisibility(cache)
   for part,alpha in pairs(cache)do
    if part and part.Parent then
     pcall(function()part.LocalTransparencyModifier=alpha end)
    end
    cache[part]=nil
   end
  end
  local function getCharacter()
   local character=me.Character
   local humanoid=character and character:FindFirstChildOfClass('Humanoid')
   local root=character and character:FindFirstChild('HumanoidRootPart')
   return character,humanoid,root
  end
  local function isViewModel(model)
   local n=model.Name:lower()
   return n=='vm' or n:find('viewmodel',1,true) or
    n:find('firstperson',1,true) or
    n:find('arms',1,true) or
    n:find('weapon',1,true) or n:find('view',1,true)
  end
  local function updateVisibility()
   local ch=me.Character
   if C.thirdShowBody and ch then
    for _,part in ipairs(ch:GetDescendants())do
     if part:IsA('BasePart') and part.Transparency<1 and
       not part:FindFirstAncestorWhichIsA('Tool') and
       part.Name~='HumanoidRootPart' then
      if bodyOriginal[part]==nil then
       bodyOriginal[part]=part.LocalTransparencyModifier
      end
      if part.LocalTransparencyModifier~=0 then
       pcall(function()part.LocalTransparencyModifier=0 end)
      end
     end
    end
   else
    resetPartVisibility(bodyOriginal)
   end
   local camera=workspace.CurrentCamera
   if C.thirdHideViewModel and camera then
    for _,view in ipairs(camera:GetChildren())do
     if view:IsA('Model') and isViewModel(view) then
      for _,part in ipairs(view:GetDescendants())do
       if part:IsA('BasePart') then
        if vmOriginal[part]==nil then
         vmOriginal[part]=part.LocalTransparencyModifier
        end
        if part.LocalTransparencyModifier~=1 then
         pcall(function()part.LocalTransparencyModifier=1 end)
        end
       end
      end
     end
    end
   else
    resetPartVisibility(vmOriginal)
   end
  end
  local guiCross=mk('Frame',gui,{
   Name='NeroThirdCrosshair',Size=UDim2.fromOffset(40,40),
   AnchorPoint=Vector2.new(.5,.5),Position=UDim2.fromScale(.5,.5),
   BackgroundTransparency=1,ZIndex=45,Visible=false
  })
  local crossColor=Color3.fromRGB(105,239,255)
  local crossData={
   {19,5,2,10},{19,25,2,10},{5,19,10,2},{25,19,10,2}
  }
  for _,p in ipairs(crossData)do
   local shadow=mk('Frame',guiCross,{
    Position=UDim2.fromOffset(p[1]-1,p[2]-1),
    Size=UDim2.fromOffset(p[3]+2,p[4]+2),
    BackgroundColor3=Color3.fromRGB(8,12,19),
    BorderSizePixel=0,ZIndex=46
   })
   corner(shadow,3)
   local segment=mk('Frame',guiCross,{
    Position=UDim2.fromOffset(p[1],p[2]),
    Size=UDim2.fromOffset(p[3],p[4]),
    BackgroundColor3=crossColor,BorderSizePixel=0,ZIndex=47
   })
   corner(segment,2)
  end
  local center=mk('Frame',guiCross,{
   AnchorPoint=Vector2.new(.5,.5),
   Position=UDim2.fromScale(.5,.5),
   Size=UDim2.fromOffset(4,4),
   BackgroundColor3=Color3.new(1,1,1),BorderSizePixel=0,ZIndex=48
  })
  corner(center,4)

  local toggleButton=button(gui,'3P',function()end)
  toggleButton.Name='NeroThirdToggle'
  toggleButton.Size=UDim2.fromOffset(44,42)
  toggleButton.Position=UDim2.fromOffset(59,90)
  toggleButton.BackgroundColor3=Color3.fromRGB(28,74,102)
  toggleButton.ZIndex=45
  -- Em teclado/mouse, o terceiro modo nao precisa de botoes ADS ou OMBRO.
  -- O deslocamento do ombro permanece ajustavel na aba de configuracoes.

  local function fromDirection(direction)
   if not direction or direction.Magnitude<.001 then return end
   yaw=math.atan2(-direction.X,-direction.Z)
   pitch=math.clamp(math.asin(math.clamp(direction.Y,-1,1)),
      math.rad(-72),math.rad(72))
  end
  local function restore()
   if turnedHumanoid and turnedHumanoid.Parent and oldAutoRotate~=nil then
    pcall(function()turnedHumanoid.AutoRotate=oldAutoRotate end)
   end
   turnedHumanoid=nil
   oldAutoRotate=nil
   mouseFallback=Vector2.zero
   touchLook=nil
   if savedMouseBehavior~=nil then
    pcall(function()UIS.MouseBehavior=savedMouseBehavior end)
   end
   if savedMouseIcon~=nil then
    pcall(function()UIS.MouseIconEnabled=savedMouseIcon end)
   end
   hasMouseCapture=false
   guiCross.Visible=false
   toggleButton.BackgroundColor3=Color3.fromRGB(28,74,102)
   resetPartVisibility(vmOriginal)
   resetPartVisibility(bodyOriginal)
   if trackedCamera and trackedCamera.Parent then
    pcall(function()
     if oldCameraType then trackedCamera.CameraType=oldCameraType end
     if oldCameraSubject then trackedCamera.CameraSubject=oldCameraSubject end
     if oldCameraFov then trackedCamera.FieldOfView=oldCameraFov end
    end)
   end
   if oldCameraMode then
    pcall(function()me.CameraMode=oldCameraMode end)
   end
   enabled=false
   actualPosition=nil
   trackedCamera=nil
   oldCameraType=nil
   oldCameraMode=nil
   oldCameraSubject=nil
   oldCameraFov=nil
   status='PRIMEIRA PESSOA RESTAURADA'
  end
  local function activate()
   if enabled or cleaned then return end
   local character,h,r=getCharacter()
   if not r or not h or h.Health<=0 then
    C.thirdPerson=false
    status='SEM PERSONAGEM PARA CAMERA'
    return
   end
   local camera=workspace.CurrentCamera
   if not camera then
    C.thirdPerson=false
    status='CAMERA INDISPONIVEL'
    return
   end
   trackedCamera=camera
   oldCameraType=camera.CameraType
   oldCameraSubject=camera.CameraSubject
   oldCameraFov=camera.FieldOfView
   oldCameraMode=me.CameraMode
   savedMouseBehavior=UIS.MouseBehavior
   savedMouseIcon=UIS.MouseIconEnabled
   fromDirection(camera.CFrame.LookVector)
   actualPosition=nil
   enabled=true
   pcall(function()me.CameraMode=Enum.CameraMode.Classic end)
   pcall(function()camera.CameraType=Enum.CameraType.Scriptable end)
   toggleButton.BackgroundColor3=Color3.fromRGB(23,126,146)
   status='TERCEIRA PESSOA ATIVADA | MIRA CENTRAL'
  end
  local function setEnabled(nextValue)
   C.thirdPerson=nextValue==true
   if C.thirdPerson then
    if not enabled then activate() end
   elseif enabled then
    restore()
   end
  end
  _G.NeroTPSToggle=setEnabled

  track(toggleButton.MouseButton1Click,function()
   setEnabled(not C.thirdPerson)
   -- Fecha o menu para liberar o mouse para jogar de imediato.
   if C.thirdPerson then root.Visible=false end
   notify(C.thirdPerson and 'CAMERA 3P LIGADA' or 'CAMERA 1P RESTAURADA')
  end)
  track(UIS.InputBegan,function(input,processed)
   if UIS:GetFocusedTextBox() then return end
   if input.KeyCode==Enum.KeyCode.V and not processed then
    setEnabled(not C.thirdPerson)
    if C.thirdPerson then root.Visible=false end
    return
   end
   if not enabled or processed then return end
   if input.UserInputType==Enum.UserInputType.Touch then
    local camera=workspace.CurrentCamera
    if camera and input.Position.X>camera.ViewportSize.X*.47 and
      input.Position.Y>48 then
     touchLook=input
    end
   end
  end)
  track(UIS.InputEnded,function(input)
   if input==touchLook then touchLook=nil end
  end)
  local function turn(dx,dy)
   if not enabled then return end
   local sensitivity=math.clamp(tonumber(C.thirdSensitivity) or 1.3,.25,4)
   yaw=yaw-math.rad(dx*.18*sensitivity)
   pitch=math.clamp(pitch-math.rad(dy*.18*sensitivity),
     math.rad(-72),math.rad(72))
  end
  track(UIS.InputChanged,function(input)
   if not enabled then return end
   if input==touchLook and
      input.UserInputType==Enum.UserInputType.Touch then
    turn(input.Delta.X,input.Delta.Y)
   elseif input.UserInputType==Enum.UserInputType.MouseMovement then
    -- MouseMovement serve como fallback se GetMouseDelta retornar zero,
    -- especialmente com RMB em mouse externo no Android.
    mouseFallback=mouseFallback+Vector2.new(input.Delta.X,input.Delta.Y)
   end
  end)
  local function updateMouseControl()
   -- Permite teclado/mouse externo em Android (TouchEnabled pode ser true).
   local isUsingMouse=UIS.MouseEnabled
   local menuOpen=root.Visible or UIS:GetFocusedTextBox()~=nil
   local needsLock=enabled and isUsingMouse and not menuOpen
   if needsLock then
    if UIS.MouseBehavior~=Enum.MouseBehavior.LockCenter then
     pcall(function()UIS.MouseBehavior=Enum.MouseBehavior.LockCenter end)
    end
    if UIS.MouseIconEnabled then
     pcall(function()UIS.MouseIconEnabled=false end)
    end
    hasMouseCapture=true
    local fallback=mouseFallback
    mouseFallback=Vector2.zero
    local ok,delta=pcall(function()return UIS:GetMouseDelta()end)
    if ok and delta and delta.Magnitude>.01 then
     turn(delta.X,delta.Y)
    elseif fallback.Magnitude>.01 then
     turn(fallback.X,fallback.Y)
    end
   elseif hasMouseCapture then
    hasMouseCapture=false
    -- Menu aberto: nao deixe o cursor preso no centro.
    pcall(function()UIS.MouseBehavior=Enum.MouseBehavior.Default end)
    pcall(function()UIS.MouseIconEnabled=true end)
   end
  end

  local stepName='NeroV14ThirdPerson'
  local function step(dt)
   if cleaned or dead then return end
   if not C.thirdPerson then
    if enabled then restore()end
    return
   end
   if dg.freecam then
    -- Freecam tem prioridade; ao voltar, a 3P retoma automaticamente.
    if enabled then restore()end
    return
   end
   if not enabled then activate()end
   if not enabled then return end
   updateMouseControl()
   local camera=workspace.CurrentCamera
   local ch,h,r=getCharacter()
   if not camera or not r or not h or h.Health<=0 then
    status='AGUARDANDO AVATAR'
    return
   end
   if camera~=trackedCamera then
    restore()
    if C.thirdPerson then activate()end
    if not enabled then return end
   end
   -- Captura a direcao corrigida pelo aimbot de arco e flecha.
   local bowDirection=_G.NeroBowAimDirection
   if typeof(bowDirection)=='Vector3' and bowDirection.Magnitude>.5 then
    fromDirection(bowDirection)
   elseif (C.rage or C.legit) and
       ((aimCache and aimCache.Parent) or
        (neroCapsTarget and neroCapsTarget.Parent)) then
    -- Impede realimentar o yaw com paralaxe quando nao ha alvo.
    fromDirection(camera.CFrame.LookVector)
   end
   if camera.CameraType~=Enum.CameraType.Scriptable then
    pcall(function()camera.CameraType=Enum.CameraType.Scriptable end)
   end
   -- Mantem o FOV externo, inclusive enquanto o jogo tenta entrar em ADS.
   local fov=math.clamp(tonumber(C.thirdFov) or 75,50,105)
   if math.abs(camera.FieldOfView-fov)>.01 then
    pcall(function()camera.FieldOfView=fov end)
   end
   local rotated=CFrame.Angles(0,yaw,0)*CFrame.Angles(pitch,0,0)
   local forward=rotated.LookVector
   local right=rotated.RightVector
   local rightHeld=UIS.MouseEnabled and
     UIS:IsMouseButtonPressed(Enum.UserInputType.MouseButton2)
   if C.thirdRightTurn and rightHeld then
    if turnedHumanoid~=h then
     if turnedHumanoid and turnedHumanoid.Parent and
       oldAutoRotate~=nil then
      pcall(function()turnedHumanoid.AutoRotate=oldAutoRotate end)
     end
     turnedHumanoid=h
     oldAutoRotate=h.AutoRotate
    end
    if h.AutoRotate then h.AutoRotate=false end
    local planar=Vector3.new(forward.X,0,forward.Z)
    if planar.Magnitude>.001 then
     -- O corpo acompanha a direcao horizontal da camera ao mirar.
     pcall(function()
      r.CFrame=CFrame.lookAt(r.Position,r.Position+planar.Unit)
     end)
    end
   elseif turnedHumanoid then
    if turnedHumanoid.Parent and oldAutoRotate~=nil then
     pcall(function()turnedHumanoid.AutoRotate=oldAutoRotate end)
    end
    turnedHumanoid=nil
    oldAutoRotate=nil
   end
   local height=math.clamp(tonumber(C.thirdHeight) or 1.9,.5,4.5)
   local shoulder=math.clamp(tonumber(C.thirdShoulder) or 1.3,0,3)*shoulderSide
   local distance=math.clamp(tonumber(C.thirdDistance) or 6.5,2.5,15)
   -- RMB continua acionando o sistema de arma do jogo, mas a camera
   -- permanece ATRAS do personagem e usa apenas a mira central Nero.
   -- Nao mover a camera para a mira de ferro / primeiro plano.
   local focus=r.Position+Vector3.new(0,height,0)
   local desired=focus-forward*distance+right*shoulder
   local collision=false
   if C.thirdCollision then
    local rp=RaycastParams.new()
    rp.FilterType=Enum.RaycastFilterType.Exclude
    rp.FilterDescendantsInstances={ch,camera}
    rp.IgnoreWater=true
    local delta=desired-focus
    local hit=workspace:Raycast(focus,delta,rp)
    if hit then
     collision=true
     desired=focus+delta.Unit*math.max(.3,(hit.Position-focus).Magnitude-.45)
    end
   end
   local smooth=math.clamp(tonumber(C.thirdSmooth) or 18,3,45)
   local alpha=1-math.exp(-math.min(dt,.05)*smooth)
   if not actualPosition or (actualPosition-desired).Magnitude>35 then
    actualPosition=desired
   elseif collision and (desired-focus).Magnitude<
       (actualPosition-focus).Magnitude then
    actualPosition=desired
   else
    actualPosition=actualPosition:Lerp(desired,alpha)
   end
   -- Alinha a mira ao raio a partir da cabeca (origem proxima da 1P).
   -- Sem isto, a camera lateral aponta para outro alvo por paralaxe.
   local aimPoint=actualPosition+forward*2000
   if C.thirdParallaxFix then
    local head=ch and ch:FindFirstChild('Head')
    local aimOrigin=head and head.Position or focus
    local rpAim=RaycastParams.new()
    rpAim.FilterType=Enum.RaycastFilterType.Exclude
    rpAim.FilterDescendantsInstances={ch,camera}
    rpAim.IgnoreWater=true
    local hitAim=workspace:Raycast(aimOrigin,forward*2000,rpAim)
    aimPoint=hitAim and hitAim.Position or (aimOrigin+forward*2000)
    if (aimPoint-actualPosition).Magnitude<1 then
     aimPoint=actualPosition+forward*100
    end
   end
   camera.CFrame=CFrame.lookAt(actualPosition,aimPoint)
   camera.Focus=CFrame.new(focus)
   guiCross.Visible=C.thirdCrosshair
   toggleButton.BackgroundColor3=Color3.fromRGB(23,126,146)
   visibilityClock=visibilityClock+dt
   if visibilityClock>.25 then
    visibilityClock=0
    updateVisibility()
   end
   -- Outros scripts podem tornar o avatar invisivel a cada quadro.
   -- Atualizar apenas as partes ja catalogadas evita o piscar do corpo.
   if C.thirdShowBody then
    for part in pairs(bodyOriginal)do
     if part.Parent and part.LocalTransparencyModifier~=0 then
      pcall(function()part.LocalTransparencyModifier=0 end)
     end
    end
   end
   if C.thirdHideViewModel then
    for part in pairs(vmOriginal)do
     if part.Parent and part.LocalTransparencyModifier~=1 then
      pcall(function()part.LocalTransparencyModifier=1 end)
     end
    end
   end
   status=string.format('3P | DIST %.1f | OMBRO %s | %s',
     distance,shoulderSide>0 and 'D' or 'E',
     collision and 'PERTO DA PAREDE' or 'MIRA FIXA')
  end
  RS:BindToRenderStep(stepName,Enum.RenderPriority.Last.Value-8,step)

  _G.NeroTPSBuildUI=function()
   section('CAMERA | TERCEIRA PESSOA - TECLADO/MOUSE')
   action('V: ALTERNAR 1P / 3P  |  RIGHT SHIFT: MENU',function()
    setEnabled(not C.thirdPerson)
    if C.thirdPerson then root.Visible=false end
   end)
   check('Ativar terceira pessoa','thirdPerson')
   check('Mira fixa no centro','thirdCrosshair')
   check('Corrigir paralaxe da mira 1P / 3P','thirdParallaxFix')
   check('Girar personagem ao mirar (botao direito)','thirdRightTurn')
   check('Evitar paredes e objetos','thirdCollision')
   check('Mostrar o corpo do personagem','thirdShowBody')
   check('Esconder armas e bracos em 1P','thirdHideViewModel')
   slider('Distancia atras do personagem','thirdDistance',2.5,15,.5)
   slider('FOV da terceira pessoa','thirdFov',50,105,1)
   slider('Altura da camera','thirdHeight',.5,4.5,.1)
   slider('Deslocamento lateral do ombro','thirdShoulder',0,3,.1)
   slider('Sensibilidade do toque','thirdSensitivity',.25,4,.05)
   slider('Suavidade da camera','thirdSmooth',3,45,1)
   action('VOLTAR PARA PRIMEIRA PESSOA',function()
    setEnabled(false)
    render('Terceira Pessoa')
   end)
   local row=addRow('Camera Status',55)
   local label=text(row,'',11,C.color,true)
   label.Position=UDim2.fromOffset(9,7)
   label.Size=UDim2.new(1,-18,1,-14)
   label.TextWrapped=true
   local tick=0
   local connection
   connection=RS.Heartbeat:Connect(function(dt)
    if dead or not row.Parent then connection:Disconnect();return end
    tick=tick+dt
    if tick<.35 then return end
    tick=0
    label.Text=status
   end)
   local note=addRow('Aviso',62)
   local tip=text(note,
     'A mira utiliza o raio da cabeca para reduzir a paralaxe 1P/3P.\n'..
     'Se o DEGRADE usar origem de disparo propria, pode haver desvio.',10,
      Color3.fromRGB(182,199,218))
   tip.Position=UDim2.fromOffset(9,6)
   tip.Size=UDim2.new(1,-18,1,-10)
   tip.TextWrapped=true
  end
  local priorUnload=_G.NeroV1Unload
  _G.NeroV1Unload=function()
   cleaned=true
   C.thirdPerson=false
   if enabled then restore()end
   pcall(function()RS:UnbindFromRenderStep(stepName)end)
   for _,connection in ipairs(connectionsTPS)do
    pcall(function()connection:Disconnect()end)
   end
   pcall(function()guiCross:Destroy()end)
   pcall(function()toggleButton:Destroy()end)
   _G.NeroTPSToggle=nil
   _G.NeroTPSBuildUI=nil
   if priorUnload then priorUnload()end
  end
 end)
 if not success then
  warn('NERO TERCEIRA PESSOA: '..tostring(err))
 end
end)


-- NERO ESP DEGRADE V1.6 | Chams unificados
-- Executado APOS abrir o painel. Nao muda recursos, inventario ou servidor.
task.defer(function()
 local ok,err=pcall(function()
  local enabled=true
  local busy=false
  local indexRunning=false
  local indexDone=false
  local indexed=0
  local indexStarted=0
  local scanPhase=0
  local scanClock=0
  local refreshClock=0
  local serial=0
  local counts={boxes=0,cabinets=0,bags=0,ore=0}
  local visibleCounts={boxes=0,cabinets=0,bags=0,ore=0}
  local byKind={
   boxes=setmetatable({},{__mode='k'}),
   cabinets=setmetatable({},{__mode='k'}),
   bags=setmetatable({},{__mode='k'}),
   ore=setmetatable({},{__mode='k'})
  }
  local markers={}
  local dynamicConnections={}
  local kindLabels={boxes='CAIXA',cabinets='GABINETE',
   iron='FERRO',stone='PEDRA',sulfur='ENXOFRE'}
  local kindColors={
   boxes=Color3.fromRGB(255,205,94),
   small=Color3.fromRGB(255,165,60),
   large=Color3.fromRGB(255,85,55),
   bags=Color3.fromRGB(80,230,125),
   cabinets=Color3.fromRGB(192,110,255),
   iron=Color3.fromRGB(94,179,255),
   stone=Color3.fromRGB(219,224,233),
   sulfur=Color3.fromRGB(250,228,60)
  }
  local limits={boxes=24,cabinets=20,bags=16,ore=40}
  local function connectLocal(signal,fn)
   local c=signal:Connect(fn)
   dynamicConnections[#dynamicConnections+1]=c
   return c
  end
  local function normalize(name)
   return tostring(name or ''):lower():gsub('[^%w]','')
  end
  local function has(haystack,needle)
   return haystack and haystack:find(needle,1,true)~=nil
  end
  -- Classificacao por nomes fornecidos; T:0;x,z e o formato de gabinete informado.
  local function classify(obj)
   if not obj or not (obj:IsA('Model') or obj:IsA('BasePart') or obj:IsA('Folder')) then return nil,nil end
   local raw=obj.Name
   local name=normalize(raw)
   if name=='metalore' then return 'ore','iron' end
   if name=='sulfurore' then return 'ore','sulfur' end
   if name=='stonerock' then return 'ore','stone' end
   if name=='smallwoodenbox' then return 'boxes','small' end
   if name=='largewoodbox' or name=='largewoodenbox' then return 'boxes','large' end
   if name=='deathbackpack' then return 'bags','bags' end
   if raw:upper():match('^T:0;%s*[+-]?%d+%s*,%s*[+-]?%d+%s*$') or name=='toolcupboard'
      or name=='cupboard' or name=='cabinet' or name=='gabinete' or name=='armario' then
    return 'cabinets','cabinets'
   end
   return nil,nil
  end
  local function canonical(obj,kind,subtype)
   local result=obj
   local parent=obj.Parent
   for depth=1,8 do
    if not parent or parent==workspace then break end
    local k,t=classify(parent)
    if k==kind and t==subtype then result=parent end
    parent=parent.Parent
   end
   return result
  end
  local function observe(obj)
   local kind,subtype=classify(obj)
   if not kind then return end
   local item=canonical(obj,kind,subtype)
   if item~=obj then byKind[kind][obj]=nil end
   byKind[kind][item]=subtype
  end
  local function getPart(obj)
   if not obj or not obj.Parent then return nil end
   if obj:IsA('BasePart') then return obj end
   if obj:IsA('Model') then
    local main=obj.PrimaryPart
    if main and main.Parent then return main end
    -- Evita usar get pivot de um Model vazio.
    return obj:FindFirstChildWhichIsA('BasePart',true)
   end
   if obj:IsA('Folder') then return obj:FindFirstChildWhichIsA('BasePart',true) end
   return nil
  end
  local function active(kind,subtype)
   if kind=='boxes' then return dg.boxes end
   if kind=='bags' then return dg.bags end
   if kind=='cabinets' then return dg.cabinets end
   if kind=='ore' then
    return C.oreMarkers and
      ((subtype=='iron' and C.oreIron) or
       (subtype=='sulfur' and C.oreSulfur) or
       (subtype=='stone' and C.oreStone))
   end
   return false
  end
  local function remove(obj)
   local m=markers[obj]
   if not m then return end

   if m.glow then pcall(function()m.glow:Destroy()end)end
   markers[obj]=nil
  end
  local function clearAll()
   for obj in pairs(markers)do remove(obj)end
  end
  local function create(obj,category,subtype,part,withGlow)
   local color=kindColors[subtype or category] or Color3.new(1,1,1)
   local target=obj
   if obj:IsA('Folder') then
    target=part
    local parent=part.Parent
    while parent and parent~=obj do
     if parent:IsA('Model') then target=parent end
     parent=parent.Parent
    end
   end
   local glow=Instance.new('Highlight')
   glow.Name='NeroDegradeV16Chams'
   glow.Adornee=target
   glow.Enabled=true
   glow.DepthMode=Enum.HighlightDepthMode.AlwaysOnTop
   glow.FillColor=color
   glow.OutlineColor=color
   glow.FillTransparency=.35
   glow.OutlineTransparency=.05
   glow.Parent=workspace
   markers[obj]={glow=glow,part=part,kind=category,subtype=subtype}
   return markers[obj]
  end
  local function updateStatus()
   local total={boxes=0,cabinets=0,bags=0,ore=0}
   for kind,entries in pairs(byKind)do
    for obj in pairs(entries)do
     if obj and obj.Parent and obj:IsDescendantOf(workspace) then
      total[kind]=total[kind]+1
     else entries[obj]=nil end
    end
   end
   counts=total
   local stage=indexDone and 'INDEXADO' or
     (indexRunning and 'INDEXANDO' or 'PRONTO PARA BUSCA')
   _G.NeroDegradeESPStatus=string.format(
    '%s: %d OBJETOS ANALISADOS\nCAIXAS %d/%d | GABINETES %d/%d\nMINERIOS %d/%d | BOLSAS %d/%d',
    stage,indexed,visibleCounts.boxes,counts.boxes,
    visibleCounts.cabinets,counts.cabinets,
    visibleCounts.ore,counts.ore,visibleCounts.bags,counts.bags)
  end
  local function refresh()
   if not enabled or dead or busy then return end
   busy=true
   local good,problem=pcall(function()
    local character=me.Character
    local root=character and character:FindFirstChild('HumanoidRootPart')
    if not root then
     visibleCounts={boxes=0,cabinets=0,bags=0,ore=0}
     clearAll()
     return
    end
    local all={}
    local countVisible={boxes=0,cabinets=0,bags=0,ore=0}
    local limitsDistance={boxes=1300,cabinets=1300,bags=1300,ore=C.oreRange}
    for kind,entries in pairs(byKind)do
     local candidates={}
     if active(kind,'iron') or active(kind,'sulfur') or
        active(kind,'stone') then
      for obj,subtype in pairs(entries)do
       if obj and obj.Parent and obj:IsDescendantOf(workspace) and
         not (character and obj:IsDescendantOf(character)) and
         active(kind,subtype) and canonical(obj,kind,subtype)==obj then
        local part=getPart(obj)
        if part then
         local d=(part.Position-root.Position).Magnitude
         if d<=limitsDistance[kind] then
          candidates[#candidates+1]={
           obj=obj,part=part,distance=d,subtype=subtype==true and nil or subtype
          }
         end
        end
       end
      end
     end
     table.sort(candidates,function(a,b)return a.distance<b.distance end)
     for i=1,math.min(limits[kind],#candidates)do
      local item=candidates[i]
      item.kind=kind
      item.glow=true
      all[#all+1]=item
      countVisible[kind]=countVisible[kind]+1
     end
    end
    local keep={}
    for _,item in ipairs(all)do
     local obj=item.obj
     keep[obj]=true
     local marker=markers[obj]
     if marker and (marker.part~=item.part or marker.kind~=item.kind or
        marker.subtype~=item.subtype or
        (marker.glow~=nil)~=item.glow) then
      remove(obj)
      marker=nil
     end
     if not marker then
      marker=create(obj,item.kind,item.subtype,item.part,item.glow)
     end

    end
    for obj in pairs(markers)do
     if not keep[obj] then remove(obj)end
    end
    visibleCounts=countVisible
   end)
   busy=false
   if not good then
    warn('NERO ESP V2 ERRO: '..tostring(problem))
    _G.NeroDegradeESPStatus='ERRO AO RENDERIZAR: '..tostring(problem)
   else
    updateStatus()
   end
  end
  local function localProbe()
   if not enabled or dead then return end
   local character=me.Character
   local root=character and character:FindFirstChild('HumanoidRootPart')
   if not root then return end
   local offsets={Vector3.zero,Vector3.new(65,0,0),
     Vector3.new(-65,0,0),Vector3.new(0,0,65),
     Vector3.new(0,0,-65)}
   scanPhase=scanPhase%#offsets+1
   local params=OverlapParams.new()
   params.FilterType=Enum.RaycastFilterType.Exclude
   params.FilterDescendantsInstances={character}
   params.MaxParts=380
   local okParts,parts=pcall(function()
    return workspace:GetPartBoundsInRadius(root.Position+offsets[scanPhase],
     160,params)
   end)
   if not okParts then return end
   for _,part in ipairs(parts)do
    observe(part)
    local parent=part.Parent
    for n=1,3 do
     if not parent or parent==workspace then break end
     if parent:IsA('Model') or parent:IsA('Folder') then observe(parent)end
     parent=parent.Parent
    end
   end
  end
  local function beginIndex()
   if indexRunning then return end
   indexRunning=true
   indexDone=false
   indexStarted=os.clock()
   serial=serial+1
   local token=serial
   task.spawn(function()
    local good,problem=pcall(function()
     local stack=workspace:GetChildren()
     local processed=0
     while #stack>0 do
      if dead or not enabled or token~=serial then return end
      local node=table.remove(stack)
      if node and node.Parent then
       observe(node)
       local descendants=node:GetChildren()
       for i=1,#descendants do stack[#stack+1]=descendants[i]end
      end
      processed=processed+1
      indexed=processed
      if processed%155==0 then task.wait()end
     end
     indexDone=true
    end)
    indexRunning=false
    if not good then
     warn('NERO ESP V2 INDEX: '..tostring(problem))
     _G.NeroDegradeESPStatus='ERRO INDEX: '..tostring(problem)
    end
   end)
  end
  local function forceScan()
   -- Se ja esta percorrendo o mapa, a indexacao continua, sem reiniciar.
   if not indexRunning then
    indexed=0
    beginIndex()
   end
   pcall(localProbe)
   refresh()
  end
  _G.NeroDegradeESPForceScan=forceScan
  _G.NeroDegradeESPRepairActive=true
  if game.PlaceId==129437813830973 then
   dg.boxes=true;dg.cabinets=true;dg.bags=true
   C.oreMarkers=true;C.oreIron=true;C.oreSulfur=true;C.oreStone=true
  end
  for obj,m in pairs(dgMarkers)do
   if m.kind=='boxes' or m.kind=='bags' or m.kind=='cabinets' then dgClear(obj)end
  end
  clearOre()
  -- Se uma variante antiga deixou highlights no Workspace, limpe apenas
  -- as instancias com o prefixo especifico da Nero, nao objetos do jogo.
  for _,node in ipairs(workspace:GetChildren())do
   if node:IsA('Highlight') and (node.Name=='NeroCabinetChams' or node.Name=='NeroDegradeEspV2Glow' or node.Name=='NeroDegradeV16Chams') then
    pcall(function()node:Destroy()end)
   end
  end
  connectLocal(workspace.DescendantAdded,function(node)
   if not enabled or dead then return end
   observe(node)
   local parent=node.Parent
   for i=1,8 do
    if not parent or parent==workspace then break end
    observe(parent);parent=parent.Parent
   end
  end)
  connectLocal(workspace.DescendantRemoving,function(node)
   if node:IsA('Model') or node:IsA('BasePart') or node:IsA('Folder') then
    for kind,entries in pairs(byKind)do entries[node]=nil end
    remove(node)
   end
  end)
  local heartbeatClock=0
  connectLocal(RS.Heartbeat,function(dt)
   if not enabled or dead then return end
   scanClock=scanClock+dt
   refreshClock=refreshClock+dt
   if scanClock>=1.1 then
    scanClock=0
    local okProbe,errProbe=pcall(localProbe)
    if not okProbe then warn('NERO ESP V2 PROBE: '..tostring(errProbe))end
   end
   if refreshClock>=.85 then
    refreshClock=0
    refresh()
   end
  end)
  beginIndex()
  pcall(localProbe)
  refresh()

  -- Scanner de nomes reais de instancias replicadas para ESTE cliente.
  -- Copia o relatorio quando o executor expuser setclipboard.
  local function diagnoseNames()
   local character=me.Character
   local rootPart=character and character:FindFirstChild('HumanoidRootPart')
   local lines={'NERO V1 - BUILD 1.8 - DIAGNOSTICO DE OBJETOS DO DEGRADE',
    'PlaceId: '..tostring(game.PlaceId),
    'StreamingEnabled: '..tostring(workspace.StreamingEnabled),
    'ESP encontrado: caixas '..counts.boxes..
      ', gabinetes '..counts.cabinets..', minerios '..counts.ore..', bolsas '..counts.bags}
   if rootPart then
    local params=OverlapParams.new()
    params.FilterType=Enum.RaycastFilterType.Exclude
    params.FilterDescendantsInstances={character}
    params.MaxParts=1800
    local okScan,parts=pcall(function()
     return workspace:GetPartBoundsInRadius(rootPart.Position,230,params)
    end)
    if okScan then
     lines[#lines+1]='Parts proximas pesquisadas: '..tostring(#parts)
     local freq={}
     local notable={}
     local seen={}
     for _,part in ipairs(parts)do
      local node=part
      for depth=1,4 do
       if not node or node==workspace then break end
       if node:IsA('Model') or node:IsA('Folder') or
          (node:IsA('BasePart') and depth==1) then
        if not seen[node] then
         seen[node]=true
         local name=node.Name
         local norm=normalize(name)
         if node:IsA('Model') then
          freq[name]=(freq[name] or 0)+1
         end
         local kind,subtype=classify(node)
         if #notable<35 and
            (kind or has(norm,'ore') or has(norm,'mine') or
            has(norm,'resource') or has(norm,'metal') or
            has(norm,'iron') or has(norm,'sulfur') or
            has(norm,'stone') or has(norm,'rock') or
            has(norm,'box') or has(norm,'loot') or
            has(norm,'crate') or has(norm,'chest') or
            has(norm,'cabinet') or has(norm,'cupboard') or
            has(norm,'storage')) then
          notable[#notable+1]=(kind and
           ('['..kind..'/'..tostring(subtype or '-')..'] ') or
           '[DESCONHECIDO] ')..node:GetFullName()
         end
        end
       end
       node=node.Parent
      end
     end
     lines[#lines+1]='--- OBJETOS QUE PODEM SER RECURSOS/CAIXAS ---'
     if #notable==0 then
      lines[#lines+1]='Nenhum nome obvio; verificar modelos mais comuns.'
     else
      for _,record in ipairs(notable)do
       lines[#lines+1]=record
      end
     end
     local top={}
     for name,num in pairs(freq)do
      top[#top+1]={name=name,num=num}
     end
     table.sort(top,function(a,b)
      if a.num==b.num then return a.name<b.name end
      return a.num>b.num
     end)
     lines[#lines+1]='--- MODELOS PROXIMOS (POR QUANTIDADE) ---'
     for j=1,math.min(#top,24)do
      lines[#lines+1]=top[j].name..' x'..top[j].num
     end
    else
     lines[#lines+1]='ERRO: busca em raio indisponivel'
    end
   else
    lines[#lines+1]='Personagem ainda nao carregou'
   end
   local report=table.concat(lines,'\n')
   _G.NeroDegradeESPDiagnostics=report
   print(report)
   if type(setclipboard)=='function' then
    pcall(function()setclipboard(report)end)
   end
   return report
  end
  _G.NeroDegradeESPDiagnose=diagnoseNames

  local previousUnload=_G.NeroV1Unload
  _G.NeroV1Unload=function()
   enabled=false
   serial=serial+1
   _G.NeroDegradeESPRepairActive=nil
   _G.NeroDegradeESPForceScan=nil
   _G.NeroDegradeESPDiagnose=nil
   _G.NeroDegradeESPDiagnostics=nil
   _G.NeroDegradeESPStatus=nil
   clearAll()
   for _,connection in ipairs(dynamicConnections)do
    pcall(function()connection:Disconnect()end)
   end
   if previousUnload then previousUnload()end
  end
 end)
 if not ok then
  _G.NeroDegradeESPRepairActive=nil
  _G.NeroDegradeESPStatus='ERRO AO INICIAR ESP: '..tostring(err)
  warn('NERO ESP V2 BOOT: '..tostring(err))
 end
end)
