local P,R,U=game:GetService("Players"),game:GetService("RunService"),game:GetService("UserInputService")
local LP,Cam=P.LocalPlayer,workspace.CurrentCamera
local ok,pg=pcall(function()return gethui()end);if not ok or not pg then pg=game:GetService("CoreGui")end
if pg:FindFirstChild("LEP_T")then pg.LEP_T:Destroy()end

local sg=Instance.new("ScreenGui",pg);sg.Name="LEP_T";sg.ResetOnSpawn=false;sg.IgnoreGuiInset=true
local fov=Instance.new("Frame",sg);fov.AnchorPoint=Vector2.new(0.5,0.5);fov.Position=UDim2.new(0.5,0,0.5,0);fov.Size=UDim2.new(0,200,0,200);fov.BackgroundTransparency=1;fov.Visible=false
Instance.new("UICorner",fov).CornerRadius=UDim.new(1,0);local fs=Instance.new("UIStroke",fov);fs.Color=Color3.fromRGB(0,255,127);fs.Thickness=1.5

local ob=Instance.new("TextButton",sg);ob.Size=UDim2.new(0,45,0,45);ob.Position=UDim2.new(0.05,0,0.15,0);ob.BackgroundColor3=Color3.fromRGB(20,20,25);ob.Text="⚡";ob.TextColor3=Color3.fromRGB(0,255,127);ob.TextSize=22;Instance.new("UICorner",ob).CornerRadius=UDim.new(1,0)
local mf=Instance.new("Frame",sg);mf.Size=UDim2.new(0,330,0,260);mf.Position=UDim2.new(0.5,-165,0.5,-130);mf.BackgroundColor3=Color3.fromRGB(15,15,18);mf.Active=true;mf.Draggable=true;Instance.new("UICorner",mf).CornerRadius=UDim.new(0,12);Instance.new("UIStroke",mf).Color=Color3.fromRGB(0,255,127)
ob.MouseButton1Click:Connect(function()mf.Visible=not mf.Visible end)

local tt=Instance.new("TextLabel",mf);tt.Size=UDim2.new(1,0,0,34);tt.BackgroundTransparency=1;tt.Text="ลูกอีแพรว ⚡";tt.TextColor3=Color3.fromRGB(0,255,127);tt.Font=Enum.Font.GothamBold;tt.TextSize=18
local tb=Instance.new("Frame",mf);tb.Position=UDim2.new(0.03,0,0.15,0);tb.Size=UDim2.new(0.28,0,0.8,0);tb.BackgroundColor3=Color3.fromRGB(22,22,26);Instance.new("UICorner",tb).CornerRadius=UDim.new(0,10)
local tl=Instance.new("UIListLayout",tb);tl.Padding=UDim.new(0,6);tl.HorizontalAlignment=Enum.HorizontalAlignment.Center;tl.VerticalAlignment=Enum.VerticalAlignment.Center
local pb=Instance.new("Frame",mf);pb.Position=UDim2.new(0.34,0,0.15,0);pb.Size=UDim2.new(0.63,0,0.8,0);pb.BackgroundColor3=Color3.fromRGB(22,22,26);Instance.new("UICorner",pb).CornerRadius=UDim.new(0,10)

local tabs,pages={},{}
local function Tab(n)
    local b=Instance.new("TextButton",tb);b.Size=UDim2.new(0.88,0,0,38);b.BackgroundColor3=Color3.fromRGB(35,35,40);b.Font=Enum.Font.GothamBold;b.Text=n;b.TextColor3=Color3.new(0.8,0.8,0.8);b.TextSize=11;Instance.new("UICorner",b).CornerRadius=UDim.new(0,8)
    local p=Instance.new("ScrollingFrame",pb);p.Size=UDim2.new(1,0,1,0);p.BackgroundTransparency=1;p.ScrollBarThickness=2;p.CanvasSize=UDim2.new(0,0,0,340);p.Visible=false
    local l=Instance.new("UIListLayout",p);l.Padding=UDim.new(0,6);l.HorizontalAlignment=Enum.HorizontalAlignment.Center;Instance.new("UIPadding",p).PaddingTop=UDim.new(0,8)
    b.MouseButton1Click:Connect(function()for _,v in pairs(pages)do v.Visible=false end;for _,v in pairs(tabs)do v.BackgroundColor3=Color3.fromRGB(35,35,40);v.TextColor3=Color3.new(0.8,0.8,0.8)end;p.Visible=true;b.BackgroundColor3=Color3.fromRGB(0,255,127);b.TextColor3=Color3.new(0,0,0)end)
    table.insert(tabs,b);table.insert(pages,p);return p,b
end

local st={aim=false,sil=false,part="Head",fov=false,rad=100,hb=false,hsz=10,esp=false,fly=false,fsp=60,spd=false,wsp=50,jmp=false,nc=false,god=false,inv=false}
local tpIdx,tpTg=0,nil
local function Add(p,txt,key,fn)
    local b=Instance.new("TextButton",p);b.Size=UDim2.new(0.9,0,0,30);b.BackgroundColor3=Color3.fromRGB(35,35,42);b.Text=txt..": OFF";b.TextColor3=Color3.new(1,1,1);b.Font=Enum.Font.GothamBold;b.TextSize=11;Instance.new("UICorner",b).CornerRadius=UDim.new(0,8)
    b.MouseButton1Click:Connect(function()st[key]=not st[key];b.Text=txt..(st[key]and": ON"or": OFF");b.TextColor3=st[key]and Color3.fromRGB(0,255,127)or Color3.new(1,1,1);if fn then fn(st[key])end end)
end
local function Val(p,txt,fn)
    local b=Instance.new("TextButton",p);b.Size=UDim2.new(0.9,0,0,30);b.BackgroundColor3=Color3.fromRGB(45,45,55);b.Text=txt;b.TextColor3=Color3.fromRGB(0,255,127);b.Font=Enum.Font.GothamBold;b.TextSize=11;Instance.new("UICorner",b).CornerRadius=UDim.new(0,8);b.MouseButton1Click:Connect(function()fn(b)end)
end

local p1,t1=Tab("⚔️ ต่อสู้");local p2=Tab("👁️ มองทะลุ");local p3=Tab("🕊️ เคลื่อนที่");local p4=Tab("🛡️ ตัวละคร")
t1.BackgroundColor3=Color3.fromRGB(0,255,127);t1.TextColor3=Color3.new(0,0,0);p1.Visible=true

Add(p1,"🎯 Aimbot","aim");Add(p1,"👻 Silent Aim","sil")
Val(p1,"📍 เป้า: หัว",function(b)st.part=st.part=="Head"and"Torso"or"Head";b.Text="📍 เป้า: "..(st.part=="Head"and"หัว"or"ตัว")end)
Add(p1,"⭕ วงกลม FOV","fov",function(s)fov.Visible=s end)
Val(p1,"📏 ขนาด FOV: 100",function(b)st.rad=st.rad>=300 and 50 or st.rad+50;b.Text="📏 ขนาด FOV: "..st.rad;fov.Size=UDim2.new(0,st.rad*2,0,st.rad*2)end)
Add(p1,"💥 Hitbox หัวโต","hb");Val(p1,"🗿 ขนาดหัว: 10",function(b)st.hsz=st.hsz>=40 and 5 or st.hsz+5;b.Text="🗿 ขนาดหัว: "..st.hsz end)
Add(p2,"👁️ มองทะลุ+ชื่อ","esp")

local bv
Add(p3,"🕊️ บิน (Fly)","fly",function(s)if bv then bv:Destroy();bv=nil end;local r=LP.Character and LP.Character:FindFirstChild("HumanoidRootPart");if s and r then bv=Instance.new("BodyVelocity",r);bv.MaxForce=Vector3.new(9e9,9e9,9e9)end end)
Val(p3,"🚀 ความเร็วบิน: 60",function(b)st.fsp=st.fsp>=240 and 30 or st.fsp+30;b.Text="🚀 ความเร็วบิน: "..st.fsp end)
Add(p3,"⚡ วิ่งไว (Speed)","spd",function(s)local h=LP.Character and LP.Character:FindFirstChildOfClass("Humanoid");if h then h.WalkSpeed=s and st.wsp or 16 end end)
Val(p3,"👟 ความเร็ววิ่ง: 50",function(b)st.wsp=st.wsp>=200 and 25 or st.wsp+25;b.Text="👟 ความเร็ววิ่ง: "..st.wsp end)
Add(p3,"🦘 กระโดดไม่จำกัด","jmp");Add(p3,"🧱 ทะลุกำแพง","nc",function(s)if not s and LP.Character then for _,v in pairs(LP.Character:GetDescendants())do if v:IsA("BasePart")then v.CanCollide=true end end end end)
Val(p3,"👤 เลือกคน: ยังไม่เลือก",function(b)local ls={}for _,p in pairs(P:GetPlayers())do if p~=LP then table.insert(ls,p)end end;if #ls==0 then tpTg=nil;b.Text="👤 ไม่มีคนอื่น";return end;tpIdx=(tpIdx%#ls)+1;tpTg=ls[tpIdx];b.Text="👤 "..tpTg.Name end)
Val(p3,"🌀 วาร์ปไปหา (TP)",function()local r1=LP.Character and LP.Character:FindFirstChild("HumanoidRootPart");local r2=tpTg and tpTg.Character and tpTg.Character:FindFirstChild("HumanoidRootPart");if r1 and r2 then r1.CFrame=r2.CFrame*CFrame.new(0,0,3)end end)

local function SetInv(s)local c=LP.Character;if not c then return end;for _,v in pairs(c:GetDescendants())do if(v:IsA("BasePart")and v.Name~="HumanoidRootPart")or v:IsA("Decal")then v.Transparency=s and 1 or 0 elseif v:IsA("BillboardGui")then v.Enabled=not s end end;local h=c:FindFirstChildOfClass("Humanoid");if h then h.DisplayDistanceType=s and Enum.HumanoidDisplayDistanceType.None or Enum.HumanoidDisplayDistanceType.Viewer end end
Add(p4,"🛡️ อมตะ (God Mode)","god");Add(p4,"👻 ล่องหน+ซ่อนชื่อ","inv",SetInv)

local function GetClosest()local best,dist=nil,st.fov and st.rad or math.huge;local mid=Vector2.new(Cam.ViewportSize.X/2,Cam.ViewportSize.Y/2);for _,p in pairs(P:GetPlayers())do if p~=LP and p.Character then local hm=p.Character:FindFirstChildOfClass("Humanoid");local pt=st.part=="Head"and p.Character:FindFirstChild("Head")or p.Character:FindFirstChild("HumanoidRootPart");if hm and hm.Health>0 and pt then local pos,vis=Cam:WorldToViewportPoint(pt.Position);if vis then local d=(Vector2.new(pos.X,pos.Y)-mid).Magnitude if d<dist then dist=d;best=pt end end end end end;return best end

pcall(function()local mt=getrawmetatable(game);local old=mt.__index;setreadonly(mt,false);mt.__index=newcclosure(function(t,k)if st.sil and not checkcaller()and t:IsA("Mouse")and(k=="Hit"or k=="Target")then local tg=GetClosest()if tg then return k=="Hit"and CFrame.new(tg.Position)or tg end end return old(t,k)end);setreadonly(mt,true)end)
R.Stepped:Connect(function()if st.nc and LP.Character then for _,v in pairs(LP.Character:GetDescendants())do if v:IsA("BasePart")then v.CanCollide=false end end end end)
R.RenderStepped:Connect(function()if st.aim then local t=GetClosest()if t then Cam.CFrame=CFrame.new(Cam.CFrame.Position,t.Position)end end;if st.fly and bv then local h=LP.Character and LP.Character:FindFirstChildOfClass("Humanoid");bv.Velocity=(h and h.MoveDirection.Magnitude>0)and Cam.CFrame.LookVector*st.fsp or Vector3.zero end end)
U.JumpRequest:Connect(function()if st.jmp and LP.Character and LP.Character:FindFirstChildOfClass("Humanoid")then LP.Character:FindFirstChildOfClass("Humanoid"):ChangeState(3)end end)

task.spawn(function()while sg.Parent do for _,p in pairs(P:GetPlayers())do if p~=LP and p.Character then local c=p.Character;local hd,hm=c:FindFirstChild("Head"),c:FindFirstChildOfClass("Humanoid");if hd then hd.Size=st.hb and Vector3.new(st.hsz,st.hsz,st.hsz)or Vector3.new(2,1,1);hd.Transparency=st.hb and 0.6 or 0;hd.CanCollide=not st.hb end;local hl,bb=c:FindFirstChild("LEP_H"),hd and hd:FindFirstChild("LEP_N");if st.esp and hm and hm.Health>0 then if not hl then hl=Instance.new("Highlight",c);hl.Name="LEP_H";hl.FillColor=Color3.fromRGB(0,255,127)end;if hd and not bb then bb=Instance.new("BillboardGui",hd);bb.Name="LEP_N";bb.Size=UDim2.new(0,150,0,30);bb.StudsOffset=Vector3.new(0,3,0);bb.AlwaysOnTop=true;local tl=Instance.new("TextLabel",bb);tl.Name="T";tl.Size=UDim2.new(1,0,1,0);tl.BackgroundTransparency=1;tl.Font=Enum.Font.GothamBold;tl.TextSize=12;tl.TextColor3=Color3.fromRGB(0,255,127);tl.TextStrokeTransparency=0.3 end;if bb and bb:FindFirstChild("T")then bb.T.Text=p.Name.." ["..math.floor(hm.Health).."]"end else if hl then hl:Destroy()end;if bb then bb:Destroy()end end end end;local h=LP.Character and LP.Character:FindFirstChildOfClass("Humanoid");if h then if st.spd then h.WalkSpeed=st.wsp end;if st.god then h.MaxHealth=9e9;h.Health=9e9 end end;if st.inv then SetInv(true)end;task.wait(0.2)end end)
