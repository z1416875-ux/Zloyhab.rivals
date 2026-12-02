local P,U,R,T,TS=game:GetService("Players"),game:GetService("UserInputService"),game:GetService("RunService"),game:GetService("TweenService"),game:GetService("TeleportService")
local plr=P.LocalPlayer local pg=plr:WaitForChild("PlayerGui")
if pg:FindFirstChild("WGui") then pg.WGui:Destroy() end

local st={fly=false,nc=false,spd=false,jmp=false,wS=50,fS=50}
local cn,parts,att,lv,ao,sCon,tws={}, {},nil,nil,nil,nil,{}
local ti=TweenInfo.new(0.18,Enum.EasingStyle.Quart,Enum.EasingDirection.Out)
local function tw(o,p) if tws[o] then tws[o]:Cancel() end tws[o]=T:Create(o,ti,p) tws[o]:Play() end
local function mk(c,p,par) local o=Instance.new(c) for k,v in pairs(p) do o[k]=v end o.Parent=par return o end

local gui=mk("ScreenGui",{Name="WGui",ResetOnSpawn=false,DisplayOrder=999999,ZIndexBehavior=Enum.ZIndexBehavior.Sibling},pg)
local m=mk("Frame",{Size=UDim2.new(0,220,0,348),Position=UDim2.new(0,80,0,110),BackgroundColor3=Color3.fromRGB(248,249,252),BorderSizePixel=0},gui)
local mSc=mk("UIScale",{Scale=0},m) tw(mSc,{Scale=1})
mk("UICorner",{CornerRadius=UDim.new(0,8)},m) mk("UIStroke",{Color=Color3.fromRGB(205,210,220),Thickness=1.5},m)

local orb=mk("TextButton",{Size=UDim2.new(0,48,0,48),Position=m.Position,BackgroundColor3=Color3.fromRGB(248,249,252),Text="🎈",TextSize=24,Visible=false,ZIndex=20},gui)
local oSc=mk("UIScale",{Scale=0},orb)
mk("UICorner",{CornerRadius=UDim.new(1,0)},orb) mk("UIStroke",{Color=Color3.fromRGB(205,210,220),Thickness=1.5},orb)

local top=mk("Frame",{Size=UDim2.new(1,0,0,32),BackgroundColor3=Color3.fromRGB(232,235,242),BorderSizePixel=0},m)
mk("UICorner",{CornerRadius=UDim.new(0,8)},top)
local ttl=mk("TextLabel",{Size=UDim2.new(1,-68,1,0),Position=UDim2.new(0,10,0,0),BackgroundTransparency=1,Text="Меню керування",TextColor3=Color3.fromRGB(30,35,45),TextXAlignment=0,Font=Enum.Font.SourceSansBold,TextSize=15,Active=true},top)
local bMin=mk("TextButton",{Size=UDim2.new(0,26,0,26),Position=UDim2.new(1,-58,0,3),BackgroundColor3=Color3.fromRGB(210,215,225),Text="-",TextColor3=Color3.fromRGB(30,35,45),Font=Enum.Font.SourceSansBold,TextSize=18,ZIndex=10},top)
mk("UICorner",{CornerRadius=UDim.new(0,6)},bMin)
local bCls=mk("TextButton",{Size=UDim2.new(0,26,0,26),Position=UDim2.new(1,-29,0,3),BackgroundColor3=Color3.fromRGB(230,75,75),Text="X",TextColor3=Color3.new(1,1,1),Font=Enum.Font.SourceSansBold,TextSize=15,ZIndex=10},top)
mk("UICorner",{CornerRadius=UDim.new(0,6)},bCls)
local box=mk("Frame",{Size=UDim2.new(1,0,1,-32),Position=UDim2.new(0,0,0,32),BackgroundTransparency=1},m)

local function btn(y,w,x,txt,bg,tc) local b=mk("TextButton",{Size=UDim2.new(w,0,0,34),Position=UDim2.new(x,0,0,y),BackgroundColor3=bg or Color3.fromRGB(225,229,238),Text=txt,TextColor3=tc or Color3.fromRGB(30,35,45),Font=Enum.Font.SourceSansBold,TextSize=15},box) mk("UICorner",{CornerRadius=UDim.new(0,6)},b) return b end
local bFly=btn(10,0.86,0.07,"Fly: ВИМК")
mk("TextLabel",{Size=UDim2.new(0.42,0,0,28),Position=UDim2.new(0.07,0,0,50),BackgroundTransparency=1,Text="Швидк. польоту:",TextColor3=Color3.fromRGB(70,75,90),TextXAlignment=0,Font=Enum.Font.SourceSans,TextSize=14},box)
local fIn=mk("TextBox",{Size=UDim2.new(0.22,0,0,28),Position=UDim2.new(0.50,0,0,50),BackgroundColor3=Color3.fromRGB(238,240,246),Text="50",TextColor3=Color3.fromRGB(30,35,45),Font=Enum.Font.SourceSansBold,TextSize=14,ClearTextOnFocus=false},box)
mk("UICorner",{CornerRadius=UDim.new(0,6)},fIn)
local fOk=btn(50,0.19,0.74,"OK",Color3.fromRGB(46,160,67),Color3.new(1,1,1)) fOk.Size=UDim2.new(0.19,0,0,28)

local bNc=btn(88,0.86,0.07,"Noclip: ВИМК")
local bJmp=btn(130,0.86,0.07,"Inf Jump: ВИМК")
local bSpd=btn(172,0.56,0.07,"Speed: ВИМК")
local sIn=mk("TextBox",{Size=UDim2.new(0.27,0,0,34),Position=UDim2.new(0.66,0,0,172),BackgroundColor3=Color3.fromRGB(238,240,246),Text="50",TextColor3=Color3.fromRGB(30,35,45),Font=Enum.Font.SourceSansBold,TextSize=15,ClearTextOnFocus=false},box)
mk("UICorner",{CornerRadius=UDim.new(0,6)},sIn)

local slBg=mk("Frame",{Size=UDim2.new(0.86,0,0,14),Position=UDim2.new(0.07,0,0,216),BackgroundColor3=Color3.fromRGB(215,220,230),BorderSizePixel=0},box)
mk("UICorner",{CornerRadius=UDim.new(1,0)},slBg)
local slF=mk("Frame",{Size=UDim2.new(34/284,0,1,0),BackgroundColor3=Color3.fromRGB(46,160,67),BorderSizePixel=0},slBg)
mk("UICorner",{CornerRadius=UDim.new(1,0)},slF)
local slB=mk("TextButton",{Size=UDim2.new(1,0,1,0),BackgroundTransparency=1,Text=""},slBg)

local bRj=btn(242,0.86,0.07,"Rejoin (Перезайти)",Color3.fromRGB(59,130,246),Color3.new(1,1,1))

local function cache(c) table.clear(parts) if c then for _,p in ipairs(c:GetDescendants()) do if p:IsA("BasePart") then table.insert(parts,p) end end end end
cache(plr.Character)

local dO,dS,dSt,sP,mv=nil,false,nil,nil,false
local function uSpd(v) v=math.clamp(math.floor(v),1,1000) st.wS=v sIn.Text=tostring(v) tw(slF,{Size=UDim2.new(math.clamp((v-16)/284,0,1),0,1,0)}) if st.spd and plr.Character then local h=plr.Character:FindFirstChildOfClass("Humanoid") if h then h.WalkSpeed=v end end end
local function sDrg(o,i) if i.UserInputType.Name=="MouseButton1" or i.UserInputType.Name=="Touch" then dO=o dSt=i.Position sP=o.Position mv=false end end
table.insert(cn,ttl.InputBegan:Connect(function(i) sDrg(m,i) end))
table.insert(cn,orb.InputBegan:Connect(function(i) sDrg(orb,i) end))
table.insert(cn,slB.InputBegan:Connect(function(i) if i.UserInputType.Name=="MouseButton1" or i.UserInputType.Name=="Touch" then dS=true uSpd(16+284*math.clamp((i.Position.X-slBg.AbsolutePosition.X)/slBg.AbsoluteSize.X,0,1)) end end))
table.insert(cn,U.InputChanged:Connect(function(i) if i.UserInputType.Name=="MouseMovement" or i.UserInputType.Name=="Touch" then if dO then local d=i.Position-dSt if d.Magnitude>4 then mv=true end dO.Position=UDim2.new(sP.X.Scale,sP.X.Offset+d.X,sP.Y.Scale,sP.Y.Offset+d.Y) elseif dS then uSpd(16+284*math.clamp((i.Position.X-slBg.AbsolutePosition.X)/slBg.AbsoluteSize.X,0,1)) end end end))
table.insert(cn,U.InputEnded:Connect(function(i) if i.UserInputType.Name=="MouseButton1" or i.UserInputType.Name=="Touch" then if dO==orb and not mv then tw(oSc,{Scale=0}) task.delay(0.16,function() orb.Visible=false m.Position=orb.Position m.Visible=true tw(mSc,{Scale=1}) end) end dO=nil dS=false end end))
table.insert(cn,fOk.MouseButton1Down:Connect(function() fIn:ReleaseFocus() local n=tonumber(fIn.Text) st.fS=(n and n>0) and math.clamp(math.floor(n),1,2000) or st.fS fIn.Text=tostring(st.fS) tw(fOk,{BackgroundColor3=Color3.fromRGB(30,120,50)}) task.delay(0.15,function() tw(fOk,{BackgroundColor3=Color3.fromRGB(46,160,67)}) end) end))
table.insert(cn,sIn.FocusLost:Connect(function() local n=tonumber(sIn.Text) if n then uSpd(n) else sIn.Text=tostring(st.wS) end end))

local function sBtn(b,on,l) b.Text=l..(on and ": УВІМК" or ": ВИМК") tw(b,{BackgroundColor3=on and Color3.fromRGB(46,160,67) or Color3.fromRGB(225,229,238),TextColor3=on and Color3.new(1,1,1) or Color3.fromRGB(30,35,45)}) end
local function setFly(on) st.fly=on sBtn(bFly,on,"Fly") if lv then lv:Destroy() lv=nil end if ao then ao:Destroy() ao=nil end if att then att:Destroy() att=nil end local c=plr.Character local h=c and c:FindFirstChildOfClass("Humanoid") local r=c and c:FindFirstChild("HumanoidRootPart") if h then h:ChangeState(on and Enum.HumanoidStateType.Physics or Enum.HumanoidStateType.GettingUp) end if on and r then r.AssemblyLinearVelocity=Vector3.zero att=mk("Attachment",{},r) lv=mk("LinearVelocity",{Attachment0=att,MaxForce=1e6,VectorVelocity=Vector3.zero},r) ao=mk("AlignOrientation",{Attachment0=att,Mode=Enum.OrientationAlignmentMode.OneAttachment,MaxTorque=1e6,Responsiveness=30,CFrame=r.CFrame},r) end end
local function setNc(on) st.nc=on sBtn(bNc,on,"Noclip") if not on then for _,p in ipairs(parts) do if p and p.Parent then p.CanCollide=true end end end end
local function setJmp(on) st.jmp=on sBtn(bJmp,on,"Inf Jump") end
local function setSpd(on) st.spd=on sBtn(bSpd,on,"Speed") if sCon then sCon:Disconnect() sCon=nil end local h=plr.Character and plr.Character:FindFirstChildOfClass("Humanoid") if h then h.WalkSpeed=on and st.wS or 16 if on then sCon=h:GetPropertyChangedSignal("WalkSpeed"):Connect(function() if st.spd and h.WalkSpeed~=st.wS then h.WalkSpeed=st.wS end end) end end end

table.insert(cn,bFly.MouseButton1Down:Connect(function() setFly(not st.fly) end))
table.insert(cn,bNc.MouseButton1Down:Connect(function() setNc(not st.nc) end))
table.insert(cn,bJmp.MouseButton1Down:Connect(function() setJmp(not st.jmp) end))
table.insert(cn,bSpd.MouseButton1Down:Connect(function() setSpd(not st.spd) end))
table.insert(cn,bRj.MouseButton1Down:Connect(function() bRj.Text="Підключення..." tw(bRj,{BackgroundColor3=Color3.fromRGB(37,99,235)}) pcall(function() if #P:GetPlayers()<=1 then plr:Kick("\nПерепідключення...") task.wait(0.5) TS:Teleport(game.PlaceId,plr) else TS:TeleportToPlaceInstance(game.PlaceId,game.JobId,plr) end end) end))
table.insert(cn,U.JumpRequest:Connect(function() if st.jmp and plr.Character then local h=plr.Character:FindFirstChildOfClass("Humanoid") if h then h:ChangeState(Enum.HumanoidStateType.Jumping) end end end))
table.insert(cn,plr.CharacterAdded:Connect(function(c) task.wait(0.2) cache(c) if st.fly then setFly(false) end if st.spd then setSpd(true) end end))

table.insert(cn,R.Stepped:Connect(function() if st.nc then for _,p in ipairs(parts) do if p and p.Parent then p.CanCollide=false end end end end))

