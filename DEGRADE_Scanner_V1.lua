-- DEGRADE Scanner V1 - diagnostico de objetos replicados no cliente
if _G.DegradeScannerUnload then pcall(_G.DegradeScannerUnload) end
local Players=game:GetService('Players')
local UIS=game:GetService('UserInputService')
local player=Players.LocalPlayer
local parent=(gethui and gethui()) or player:WaitForChild('PlayerGui')
local gui=Instance.new('ScreenGui')
gui.Name='DegradeScannerV1';gui.ResetOnSpawn=false;gui.IgnoreGuiInset=true;gui.Parent=parent
local function mk(class,par,props)
 local o=Instance.new(class)
 for k,v in pairs(props or {}) do o[k]=v end
 o.Parent=par;return o
end
local bg=mk('Frame',gui,{Size=UDim2.new(0,330,0,425),Position=UDim2.new(.5,-165,.5,-212),BackgroundColor3=Color3.fromRGB(20,24,32),BorderSizePixel=0,Active=true})
mk('UICorner',bg,{CornerRadius=UDim.new(0,12)})
local title=mk('TextLabel',bg,{Position=UDim2.fromOffset(12,8),Size=UDim2.new(1,-56,0,28),BackgroundTransparency=1,Text='DEGRADE | Scanner de Objetos',TextColor3=Color3.new(1,1,1),TextSize=17,Font=Enum.Font.GothamBold,TextXAlignment=Enum.TextXAlignment.Left})
local close=mk('TextButton',bg,{Position=UDim2.new(1,-39,0,8),Size=UDim2.fromOffset(30,28),Text='X',TextSize=17,BackgroundColor3=Color3.fromRGB(120,40,45),TextColor3=Color3.new(1,1,1)})
mk('UICorner',close,{CornerRadius=UDim.new(0,6)})
local filter=mk('TextBox',bg,{Position=UDim2.fromOffset(12,46),Size=UDim2.new(1,-24,0,34),PlaceholderText='Ex.: ori, sulfur ori, sulfur, stone',Text='ori, sulfur ori, sulfur, stone',ClearTextOnFocus=false,TextSize=14,TextColor3=Color3.new(1,1,1),PlaceholderColor3=Color3.fromRGB(160,160,160),BackgroundColor3=Color3.fromRGB(40,47,60)})
mk('UICorner',filter,{CornerRadius=UDim.new(0,6)})
local function btn(label,x,w)
 local b=mk('TextButton',bg,{Position=UDim2.new(x,0,0,89),Size=UDim2.new(w,-6,0,32),Text=label,TextSize=13,Font=Enum.Font.GothamBold,TextColor3=Color3.new(1,1,1),BackgroundColor3=Color3.fromRGB(45,105,165)})
 mk('UICorner',b,{CornerRadius=UDim.new(0,6)});return b
end
local scan=btn('ESCANEAR',.035,.31)
local copy=btn('COPIAR',.35,.30)
local mode=btn('PROXIMOS',.665,.30)
local status=mk('TextLabel',bg,{Position=UDim2.fromOffset(12,126),Size=UDim2.new(1,-24,0,36),Text='Filtros prontos: ori, sulfur ori, sulfur, stone. Aperte ESCANEAR.',TextWrapped=true,TextSize=12,TextColor3=Color3.fromRGB(205,213,225),BackgroundTransparency=1,TextXAlignment=Enum.TextXAlignment.Left})
local scroll=mk('ScrollingFrame',bg,{Position=UDim2.fromOffset(12,166),Size=UDim2.new(1,-24,1,-178),BackgroundColor3=Color3.fromRGB(29,34,44),BorderSizePixel=0,ScrollBarThickness=5,CanvasSize=UDim2.new()})
mk('UICorner',scroll,{CornerRadius=UDim.new(0,6)})
local layout=mk('UIListLayout',scroll,{Padding=UDim.new(0,3),SortOrder=Enum.SortOrder.LayoutOrder})
local latest='';local nearOnly=true;local busy=false;local alive=true
local function partOf(o)
 if o:IsA('BasePart') then return o end
 if o:IsA('Model') then return o.PrimaryPart or o:FindFirstChildWhichIsA('BasePart',true) end
 return nil
end
local function positionOf(o)
 local p=partOf(o)
 return p and p.Position or nil
end
local function clear()
 for _,v in ipairs(scroll:GetChildren()) do if v:IsA('TextButton') or v:IsA('TextLabel') then v:Destroy() end end
end
local function row(textValue)
 local b=mk('TextButton',scroll,{Size=UDim2.new(1,-7,0,52),BackgroundColor3=Color3.fromRGB(42,49,64),BorderSizePixel=0,Text=textValue,TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Left,TextYAlignment=Enum.TextYAlignment.Center,TextSize=11,Font=Enum.Font.Code,TextColor3=Color3.new(1,1,1)})
 mk('UICorner',b,{CornerRadius=UDim.new(0,4)})
 b.MouseButton1Click:Connect(function() if setclipboard then pcall(setclipboard,textValue);status.Text='Linha copiada.' else status.Text='Sem setclipboard. Use COPIAR ou copie o texto exibido.' end end)
end
local function scanNow()
 if busy or not alive then return end
 busy=true;scan.Text='AGUARDE';clear();latest=''
 task.spawn(function()
  local terms={}
  for word in string.gmatch(string.lower(filter.Text),'[^,;]+') do
   local t=word:gsub('^%s+',''):gsub('%s+
  local root=player.Character and player.Character:FindFirstChild('HumanoidRootPart')
  local found={};local visited=0;local maxResults=180
  for _,o in ipairs(workspace:GetDescendants()) do
   if not alive then break end
   visited=visited+1
   if (o:IsA('Model') or o:IsA('BasePart')) and matches(o.Name) then
    local pos=positionOf(o)
    local dist=(pos and root) and math.floor((pos-root.Position).Magnitude) or nil
    if (not nearOnly or (dist and dist<=600)) and (not player.Character or not o:IsDescendantOf(player.Character)) then
     found[#found+1]={obj=o,dist=dist}
     if #found>=maxResults then break end
    end
   end
   if visited%600==0 then task.wait() end
  end
  table.sort(found,function(a,b)return (a.dist or math.huge)<(b.dist or math.huge) end)
  local lines={};for i,v in ipairs(found) do
   local o=v.obj
   local line=string.format('%d. [%s] %s | %s | %s',i,o.ClassName,o.Name,v.dist and (tostring(v.dist)..' studs') or 'distancia N/D',o:GetFullName())
   lines[#lines+1]=line
   row(line)
   if i%35==0 then task.wait() end
  end
  latest=table.concat(lines,'\n')
  scroll.CanvasSize=UDim2.fromOffset(0,layout.AbsoluteContentSize.Y+8)
  status.Text=string.format('%d resultados | %d objetos verificados%s',#found,visited,#found==maxResults and ' | limite de 180' or '')
  scan.Text='ESCANEAR';busy=false
 end)
end
scan.MouseButton1Click:Connect(scanNow)
copy.MouseButton1Click:Connect(function()
 if latest=='' then status.Text='Escaneie primeiro.';return end
 if setclipboard then local ok=pcall(setclipboard,latest);status.Text=ok and 'Resultados copiados!' or 'Falha ao copiar.' else status.Text='Seu executor nao oferece setclipboard.' end
end)
mode.MouseButton1Click:Connect(function()
 nearOnly=not nearOnly;mode.Text=nearOnly and 'PROXIMOS' or 'MAPA TODO';status.Text=nearOnly and 'Modo: ate 600 studs do jogador.' or 'Modo: todos os objetos carregados no cliente.'
end)
layout:GetPropertyChangedSignal('AbsoluteContentSize'):Connect(function()scroll.CanvasSize=UDim2.fromOffset(0,layout.AbsoluteContentSize.Y+8)end)
local dragging=false;local startInput;local startPos
local function startDrag(input)
 dragging=true;startInput=input.Position;startPos=bg.Position
end
title.InputBegan:Connect(function(input)if input.UserInputType==Enum.UserInputType.Touch or input.UserInputType==Enum.UserInputType.MouseButton1 then startDrag(input)end end)
UIS.InputChanged:Connect(function(input)
 if dragging and (input.UserInputType==Enum.UserInputType.Touch or input.UserInputType==Enum.UserInputType.MouseMovement) then
  local delta=input.Position-startInput;bg.Position=UDim2.new(startPos.X.Scale,startPos.X.Offset+delta.X,startPos.Y.Scale,startPos.Y.Offset+delta.Y)
 end
end)
UIS.InputEnded:Connect(function(input)if input.UserInputType==Enum.UserInputType.Touch or input.UserInputType==Enum.UserInputType.MouseButton1 then dragging=false end end)
_G.DegradeScannerUnload=function()alive=false;gui:Destroy()end
close.MouseButton1Click:Connect(_G.DegradeScannerUnload),'')
   if t~='' then terms[#terms+1]=t end
  end
  local function matches(name)
   if #terms==0 then return true end
   name=string.lower(name)
   for _,t in ipairs(terms) do
    if (t=='ori' and name=='ori') or (t~='ori' and string.find(name,t,1,true)) then return true end
   end
   return false
  end
  local root=player.Character and player.Character:FindFirstChild('HumanoidRootPart')
  local found={};local visited=0;local maxResults=180
  for _,o in ipairs(workspace:GetDescendants()) do
   if not alive then break end
   visited=visited+1
   if (o:IsA('Model') or o:IsA('BasePart')) and (term=='' or string.find(string.lower(o.Name),term,1,true)) then
    local pos=positionOf(o)
    local dist=(pos and root) and math.floor((pos-root.Position).Magnitude) or nil
    if (not nearOnly or (dist and dist<=600)) and (not player.Character or not o:IsDescendantOf(player.Character)) then
     found[#found+1]={obj=o,dist=dist}
     if #found>=maxResults then break end
    end
   end
   if visited%600==0 then task.wait() end
  end
  table.sort(found,function(a,b)return (a.dist or math.huge)<(b.dist or math.huge) end)
  local lines={};for i,v in ipairs(found) do
   local o=v.obj
   local line=string.format('%d. [%s] %s | %s | %s',i,o.ClassName,o.Name,v.dist and (tostring(v.dist)..' studs') or 'distancia N/D',o:GetFullName())
   lines[#lines+1]=line
   row(line)
   if i%35==0 then task.wait() end
  end
  latest=table.concat(lines,'\n')
  scroll.CanvasSize=UDim2.fromOffset(0,layout.AbsoluteContentSize.Y+8)
  status.Text=string.format('%d resultados | %d objetos verificados%s',#found,visited,#found==maxResults and ' | limite de 180' or '')
  scan.Text='ESCANEAR';busy=false
 end)
end
scan.MouseButton1Click:Connect(scanNow)
copy.MouseButton1Click:Connect(function()
 if latest=='' then status.Text='Escaneie primeiro.';return end
 if setclipboard then local ok=pcall(setclipboard,latest);status.Text=ok and 'Resultados copiados!' or 'Falha ao copiar.' else status.Text='Seu executor nao oferece setclipboard.' end
end)
mode.MouseButton1Click:Connect(function()
 nearOnly=not nearOnly;mode.Text=nearOnly and 'PROXIMOS' or 'MAPA TODO';status.Text=nearOnly and 'Modo: ate 600 studs do jogador.' or 'Modo: todos os objetos carregados no cliente.'
end)
layout:GetPropertyChangedSignal('AbsoluteContentSize'):Connect(function()scroll.CanvasSize=UDim2.fromOffset(0,layout.AbsoluteContentSize.Y+8)end)
local dragging=false;local startInput;local startPos
local function startDrag(input)
 dragging=true;startInput=input.Position;startPos=bg.Position
end
title.InputBegan:Connect(function(input)if input.UserInputType==Enum.UserInputType.Touch or input.UserInputType==Enum.UserInputType.MouseButton1 then startDrag(input)end end)
UIS.InputChanged:Connect(function(input)
 if dragging and (input.UserInputType==Enum.UserInputType.Touch or input.UserInputType==Enum.UserInputType.MouseMovement) then
  local delta=input.Position-startInput;bg.Position=UDim2.new(startPos.X.Scale,startPos.X.Offset+delta.X,startPos.Y.Scale,startPos.Y.Offset+delta.Y)
 end
end)
UIS.InputEnded:Connect(function(input)if input.UserInputType==Enum.UserInputType.Touch or input.UserInputType==Enum.UserInputType.MouseButton1 then dragging=false end end)
_G.DegradeScannerUnload=function()alive=false;gui:Destroy()end
close.MouseButton1Click:Connect(_G.DegradeScannerUnload)