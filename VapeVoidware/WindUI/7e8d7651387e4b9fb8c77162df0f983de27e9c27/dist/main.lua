--[[
     _      ___         ____  ______
    | | /| / (_)__  ___/ / / / /  _/
    | |/ |/ / / _ \/ _  / /_/ // /  
    |__/|__/_/_//_/\_,_/\____/___/
    
    v1.6.53  |  2025-09-28  |  Roblox UI Library for scripts
    
    This script is NOT intended to be modified.
    To view the source code, see the `src/` folder on the official GitHub repository.
    
    Author: Footagesus (Footages, .ftgs, oftgs)
    Github: https://github.com/Footagesus/WindUI
    Discord: https://discord.gg/ftgs-development-hub-1300692552005189632
    License: MIT
]]

local a=(cloneref or clonereference or function(a:any)
return a
end)

if not shared.VoidwareInkGame or shared.CLONEREF_BACKUP_MODE then
if shared.VoidDev then
warn"clone backup mode"
end
a=function(b:any)
return b
end
end
local b
pcall(function()
b=a(game:GetService"CoreGui")
end)
local d:Players=a(game:GetService"Players")
local e:RunService=a(game:GetService"RunService")
local f:UserInputService=a(game:GetService"UserInputService")
local g:TweenService=a(game:GetService"TweenService")
a(game:GetService"TextService")
local h:Workspace=a(game:GetService"Workspace")
a(game:GetService"SoundService")
a(game:GetService"Teams")
a(game:GetService"TouchInputService")
local i:LocalizationService=a(game:GetService"LocalizationService")
local j:HttpService=a(game:GetService"HttpService")
local l:Lighting=a(game:GetService"Lighting")
local m:GuiService=a(game:GetService"GuiService")

local p=d.LocalPlayer or d.PlayerAdded:Wait()
local r

if shared.CLONEREF_BACKUP_MODE then
r=setmetatable({},{
__tostring=function()
return tostring(f:GetMouseLocation()-m:GetGuiInset())
end,
__index=function(u,v)
if v=="X"or v=="Y"then
local x=f:GetMouseLocation()-m:GetGuiInset()
return x[v]
elseif v=="Position"then
return f:GetMouseLocation()-m:GetGuiInset()
end
end,
})
else
r=a(p:GetMouse())
end




local u=setclipboard or nil
local v=protectgui or(syn and syn.protect_gui)or function()end
local x=gethui or function()
return b
end

local z
z={
cache={},
load=function(A)
if not z.cache[A]then
z.cache[A]={c=z[A]()}
end
return z.cache[A].c
end,
}
do
function z.a()
local A=function(A,B,C)
B=B or 3
local F,G
task.spawn(function()
F,G=pcall(function()
return A()
end)
end)
local H=tick()
repeat
task.wait()
until F~=nil or tick()-H>=B
if not F then
warn(debug.traceback(G))
end
if C~=nil then
return C(F,G)
end
return F,G
end
local B=e local C=
B.Heartbeat
local F=f
local G=g
local H=i


local J="https://raw.githubusercontent.com/Footagesus/Icons/main/Main-v2.lua"
local L,M=A(function()
return loadstring(game:HttpGet(J))()
end,3)
local N
if not(L~=nil and L==true and M~=nil and type(M)=="table")then
N={
SetIconsType=function()end,
Init=function()end,
Icon=function()return{[1]='',[2]={ImageRectSize=Vector2.new(0,0),ImageRectOffset=0}}end
}
else
N=M
end
N.SetIconsType"lucide"

local O

local P={
Font="rbxassetid://12187365364",
Localization=nil,
CanDraggable=true,
Theme=nil,
Themes=nil,
Icons=N,
Signals={},
Objects={},
LocalizationObjects={},
FontObjects={},
Language=string.match(H.SystemLocaleId,"^[a-z]+"),
Request=http_request or(syn and syn.request)or request,
DefaultProperties={
ScreenGui={
ResetOnSpawn=false,
ZIndexBehavior="Sibling",
},
CanvasGroup={
BorderSizePixel=0,
BackgroundColor3=Color3.new(1,1,1),
},
Frame={
BorderSizePixel=0,
BackgroundColor3=Color3.new(1,1,1),
},
TextLabel={
BackgroundColor3=Color3.new(1,1,1),
BorderSizePixel=0,
Text="",
RichText=true,
TextColor3=Color3.new(1,1,1),
TextSize=14,
},
TextButton={
BackgroundColor3=Color3.new(1,1,1),
BorderSizePixel=0,
Text="",
AutoButtonColor=false,
TextColor3=Color3.new(1,1,1),
TextSize=14,
},
TextBox={
BackgroundColor3=Color3.new(1,1,1),
BorderColor3=Color3.new(0,0,0),
ClearTextOnFocus=false,
Text="",
TextColor3=Color3.new(0,0,0),
TextSize=14,
},
ImageLabel={
BackgroundTransparency=1,
BackgroundColor3=Color3.new(1,1,1),
BorderSizePixel=0,
},
ImageButton={
BackgroundColor3=Color3.new(1,1,1),
BorderSizePixel=0,
AutoButtonColor=false,
},
UIListLayout={
SortOrder="LayoutOrder",
},
ScrollingFrame={
ScrollBarImageTransparency=1,
BorderSizePixel=0,
},
VideoFrame={
BorderSizePixel=0,
},
},
Colors={
Red="#e53935",
Orange="#f57c00",
Green="#43a047",
Blue="#039be5",
White="#ffffff",
Grey="#484848",
},
}

function P.Init(Q)
O=Q
end

function P.AddSignal(Q,R)
local S=Q:Connect(R)
table.insert(P.Signals,S)
return S
end

function P.DisconnectAll()
for Q,R in next,P.Signals do
local S=table.remove(P.Signals,Q)
S:Disconnect()
end
end

function P.SafeCallback(Q,...)
if not Q then
return
end

local R,S=pcall(Q,...)
if not R then
if O and O.Window and O.Window.Debug then local
T, U=S:find":%d+: "

warn("[ WindUI: DEBUG Mode ] "..S)

return O:Notify{
Title="DEBUG Mode: Error",
Content=not U and S or S:sub(U+1),
Duration=8,
}
end
end
end

function P.Gradient(Q,R)
if O and O.Gradient then
return O:Gradient(Q,R)
end

local S={}
local T={}

for U,V in next,Q do
local W=tonumber(U)
if W then
W=math.clamp(W/100,0,1)
table.insert(S,ColorSequenceKeypoint.new(W,V.Color))
table.insert(T,NumberSequenceKeypoint.new(W,V.Transparency or 0))
end
end

table.sort(S,function(U,V)
return U.Time<V.Time
end)
table.sort(T,function(U,V)
return U.Time<V.Time
end)

if#S<2 then
error"ColorSequence requires at least 2 keypoints"
end

local U={
Color=ColorSequence.new(S),
Transparency=NumberSequence.new(T),
}

if R then
for V,W in pairs(R)do
U[V]=W
end
end

return U
end

function P.SetTheme(Q)
P.Theme=Q
P.UpdateTheme(nil,true)
end

function P.AddFontObject(Q)
table.insert(P.FontObjects,Q)
P.UpdateFont(P.Font)
end

function P.UpdateFont(Q)
P.Font=Q
for R,S in next,P.FontObjects do
S.FontFace=Font.new(Q,S.FontFace.Weight,S.FontFace.Style)
end
end

function P.GetThemeProperty(Q,R)
local S=R[Q]or P.Themes.Dark[Q]

if not S then
return nil
end

if type(S)=="string"and string.sub(S,1,1)=="#"then
return Color3.fromHex(S)
end

if typeof(S)=="Color3"then
return S
end

if type(S)=="table"and S.Color and S.Transparency then
return S
end

if type(S)=="function"then
return S()
end

return nil
end

function P.AddThemeObject(Q,R)
P.Objects[Q]={Object=Q,Properties=R}
P.UpdateTheme(Q,false)
return Q
end

function P.AddLangObject(Q)
local R=P.LocalizationObjects[Q]
local S=R.Object
local T=currentObjTranslationId
P.UpdateLang(S,T)
return S
end

function P.UpdateTheme(Q,R)
local function ApplyTheme(S)
for T,U in pairs(S.Properties or{})do
local V=P.GetThemeProperty(U,P.Theme)
if V then
if typeof(V)=="Color3"then
local W=S.Object:FindFirstChild"WindUIGradient"
if W then
W:Destroy()
end

if not R then
S.Object[T]=V
else
P.Tween(S.Object,0.08,{[T]=V}):Play()
end
elseif type(V)=="table"and V.Color and V.Transparency then
S.Object[T]=Color3.new(1,1,1)

local W=S.Object:FindFirstChild"WindUIGradient"
if not W then
W=Instance.new"UIGradient"
W.Name="WindUIGradient"
W.Parent=S.Object
end

W.Color=V.Color
W.Transparency=V.Transparency

for X,Y in pairs(V)do
if X~="Color"and X~="Transparency"and W[X]~=nil then
W[X]=Y
end
end
end
else
local W=S.Object:FindFirstChild"WindUIGradient"
if W then
W:Destroy()
end
end
end
end

if Q then
local S=P.Objects[Q]
if S then
ApplyTheme(S)
end
else
for S,T in pairs(P.Objects)do
ApplyTheme(T)
end
end
end

function P.SetLangForObject(Q)
if P.Localization and P.Localization.Enabled then
local R=P.LocalizationObjects[Q]
if not R then
return
end

local S=R.Object
local T=R.TranslationId

local U=P.Localization.Translations[P.Language]
if U and U[T]then
S.Text=U[T]
else
local V=P.Localization and P.Localization.Translations and P.Localization.Translations.en or nil
if V and V[T]then
S.Text=V[T]
else
S.Text="["..T.."]"
end
end
end
end

function P.ChangeTranslationKey(Q,R,S)
if P.Localization and P.Localization.Enabled then
local T=string.match(S,"^"..P.Localization.Prefix.."(.+)")
if T then
for U,V in ipairs(P.LocalizationObjects)do
if V.Object==R then
V.TranslationId=T
P.SetLangForObject(U)
return
end
end

table.insert(P.LocalizationObjects,{
TranslationId=T,
Object=R,
})
P.SetLangForObject(#P.LocalizationObjects)
end
end
end

function P.UpdateLang(Q)
if Q then
P.Language=Q
end

for R=1,#P.LocalizationObjects do
local S=P.LocalizationObjects[R]
if S.Object and S.Object.Parent~=nil then
P.SetLangForObject(R)
else
P.LocalizationObjects[R]=nil
end
end
end

function P.SetLanguage(Q)
P.Language=Q
P.UpdateLang()
end

function P.Icon(Q)
return N.Icon(Q,nil,true)
end

function P.AddIcons(Q,R)
return N.AddIcons(Q,R)
end

function P.New(Q,R,S)
local T=Instance.new(Q)

for U,V in next,P.DefaultProperties[Q]or{}do
T[U]=V
end

for U,V in next,R or{}do
if U~="ThemeTag"then
T[U]=V
end
if P.Localization and P.Localization.Enabled and U=="Text"then
local W=string.match(V,"^"..P.Localization.Prefix.."(.+)")
if W then
local X=#P.LocalizationObjects+1
P.LocalizationObjects[X]={TranslationId=W,Object=T}

P.SetLangForObject(X)
end
end
end

for U,V in next,S or{}do
if type(V)=="string"then continue end
V.Parent=T
end

if R and R.ThemeTag then
P.AddThemeObject(T,R.ThemeTag)
end
if R and R.FontFace then
P.AddFontObject(T)
end
return T
end

function P.Tween(Q,R,S,...)
return G:Create(Q,TweenInfo.new(R,...),S)
end

function P.NewRoundFrame(Q,R,S,T,U,V)
local function getImageForType(W)
return W=="Squircle"and"rbxassetid://80999662900595"
or W=="SquircleOutline"and"rbxassetid://117788349049947"
or W=="SquircleOutline2"and"rbxassetid://117817408534198"
or W=="Squircle-Outline"and"rbxassetid://117817408534198"
or W=="Shadow-sm"and"rbxassetid://84825982946844"
or W=="Squircle-TL-TR"and"rbxassetid://73569156276236"
or W=="Squircle-BL-BR"and"rbxassetid://93853842912264"
or W=="Squircle-TL-TR-Outline"and"rbxassetid://136702870075563"
or W=="Squircle-BL-BR-Outline"and"rbxassetid://75035847706564"
or W=="Square"and"rbxassetid://82909646051652"
or W=="Square-Outline"and"rbxassetid://72946211851948"
end

local function getSliceCenterForType(W)
return W~="Shadow-sm"and Rect.new(256,256,256,256)or Rect.new(512,512,512,512)
end

local W=P.New(U and"ImageButton"or"ImageLabel",{
Image=getImageForType(R),
ScaleType="Slice",
SliceCenter=getSliceCenterForType(R),
SliceScale=1,
BackgroundTransparency=1,
ThemeTag=S.ThemeTag and S.ThemeTag,
},T)

for X,Y in pairs(S or{})do
if X~="ThemeTag"then
W[X]=Y
end
end

local function UpdateSliceScale(X)
local Y=R~="Shadow-sm"and(X/256)or(X/512)
W.SliceScale=math.max(Y,0.0001)
end

local X={}

function X.SetRadius(Y,_)
UpdateSliceScale(_)
end

function X.SetType(Y,_)
R=_
W.Image=getImageForType(_)
W.SliceCenter=getSliceCenterForType(_)
UpdateSliceScale(Q)
end

function X.UpdateShape(Y,_,aa)
if aa then
R=aa
W.Image=getImageForType(aa)
W.SliceCenter=getSliceCenterForType(aa)
end
if _ then
Q=_
end
UpdateSliceScale(Q)
end

function X.GetRadius(aa)
return Q
end

function X.GetType(aa)
return R
end

UpdateSliceScale(Q)

return W,V and X or nil
end

local aa=P.New local Q=
P.Tween

function P.SetDraggable(R)
P.CanDraggable=R
end

function P.Drag(R,S,T)
local U
local V,W,X,Y
local _={
CanDraggable=true,
}

if not S or type(S)~="table"then
S={R}
end

local function update(ab)
local ac=ab.Position-X
P.Tween(R,0.02,{Position=UDim2.new(Y.X.Scale,Y.X.Offset+ac.X,Y.Y.Scale,Y.Y.Offset+ac.Y)})
:Play()
end

for ab,ac in pairs(S)do
ac.InputBegan:Connect(function(ad)
if
(
ad.UserInputType==Enum.UserInputType.MouseButton1
or ad.UserInputType==Enum.UserInputType.Touch
)and _.CanDraggable
then
if U==nil then
U=ac
V=true
X=ad.Position
Y=R.Position

if T and type(T)=="function"then
T(true,U)
end

ad.Changed:Connect(function()
if ad.UserInputState==Enum.UserInputState.End then
V=false
U=nil

if T and type(T)=="function"then
T(false,U)
end
end
end)
end
end
end)

ac.InputChanged:Connect(function(ad)
if U==ac and V then
if
ad.UserInputType==Enum.UserInputType.MouseMovement
or ad.UserInputType==Enum.UserInputType.Touch
then
W=ad
end
end
end)
end

F.InputChanged:Connect(function(ab)
if ab==W and V and U~=nil then
if _.CanDraggable then
update(ab)
end
end
end)

function _.Set(ab,ac)
_.CanDraggable=ac
end

return _
end

N.Init(aa,"Icon")

function P.Image(ab,ac,ad,R,S,T,U)
local function SanitizeFilename(V)
V=V:gsub('[%s/\\:*?"<>|]+',"-")
V=V:gsub("[^%w%-_%.]","")
return V
end

R=R or"Temp"
ac=SanitizeFilename(ac)

local V=aa("Frame",{
Size=UDim2.new(0,0,0,0),
BackgroundTransparency=1,
},{
aa("ImageLabel",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
ScaleType="Crop",
ThemeTag=(P.Icon(ab)or U)and{
ImageColor3=T and"Icon"or nil,
}or nil,
},{
aa("UICorner",{
CornerRadius=UDim.new(0,ad),
}),
}),
})
if P.Icon(ab)then
V.ImageLabel:Destroy()
if N.Image then
local W=N.Image{
Icon=ab,
Size=UDim2.new(1,0,1,0),
Colors={
(T and"Icon"or false),
"Button",
},
}.IconFrame
W.Parent=V
else
Instance.new("ImageLabel",V)
end
elseif string.find(ab,"http")then
local W="WindUI/"..R.."/Assets/."..S.."-"..ac..".png"
local X,Y=pcall(function()
task.spawn(function()
if not isfile(W)then
local X=P.Request{
Url=ab,
Method="GET",
}.Body

writefile(W,X)
end
V.ImageLabel.Image=getcustomasset(W)
end)
end)
if not X then
warn(
"[ WindUI.Creator ]  '"..identifyexecutor().."' doesnt support the URL Images. Error: "..Y
)

V:Destroy()
end
elseif ab==""then
V.Visible=false
else
V.ImageLabel.Image=ab
end

return V
end

return P
end
function z.b()
local aa={}

function aa.New(ab,ac,ad)
local A={
Enabled=ac.Enabled or false,
Translations=ac.Translations or{},
Prefix=ac.Prefix or"loc:",
DefaultLanguage=ac.DefaultLanguage or"en",
}

ad.Localization=A

return A
end

return aa
end
function z.c()
local aa=z.load"a"
local ab=aa.New
local ac=aa.Tween

local ad={
Size=UDim2.new(0,300,1,-156),
SizeLower=UDim2.new(0,300,1,-56),
UICorner=13,
UIPadding=14,

Holder=nil,
NotificationIndex=0,
Notifications={},
}

function ad.Init(A)
local B={
Lower=false,
}

function B.SetLower(F)
B.Lower=F
B.Frame.Size=F and ad.SizeLower or ad.Size
end

B.Frame=ab("Frame",{
Position=UDim2.new(1,-29,0,56),
AnchorPoint=Vector2.new(1,0),
Size=ad.Size,
Parent=A,
BackgroundTransparency=1,
},{
ab("UIListLayout",{
HorizontalAlignment="Center",
SortOrder="LayoutOrder",
VerticalAlignment="Bottom",
Padding=UDim.new(0,8),
}),
ab("UIPadding",{
PaddingBottom=UDim.new(0,29),
}),
})
return B
end

function ad.New(A)
local B={
Title=A.Title or"Notification",
Content=A.Content or nil,
Icon=A.Icon or nil,
IconThemed=A.IconThemed,
Background=A.Background,
BackgroundImageTransparency=A.BackgroundImageTransparency,
Duration=A.Duration or 5,
Buttons=A.Buttons or{},
CanClose=true,
UIElements={},
Closed=false,
}
if B.CanClose==nil then
B.CanClose=true
end
ad.NotificationIndex=ad.NotificationIndex+1
ad.Notifications[ad.NotificationIndex]=B

local F

if B.Icon then
F=aa.Image(B.Icon,B.Title..":"..B.Icon,0,A.Window,"Notification",B.IconThemed)
F.Size=UDim2.new(0,26,0,26)
F.Position=UDim2.new(0,ad.UIPadding,0,ad.UIPadding)
end

local G
if B.CanClose then
G=ab("ImageButton",{
Image=aa.Icon"x"[1],
ImageRectSize=aa.Icon"x"[2].ImageRectSize,
ImageRectOffset=aa.Icon"x"[2].ImageRectPosition,
BackgroundTransparency=1,
Size=UDim2.new(0,16,0,16),
Position=UDim2.new(1,-ad.UIPadding,0,ad.UIPadding),
AnchorPoint=Vector2.new(1,0),
ThemeTag={
ImageColor3="Text",
},
ImageTransparency=0.4,
},{
ab("TextButton",{
Size=UDim2.new(1,8,1,8),
BackgroundTransparency=1,
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
Text="",
}),
})
end

local H=ab("Frame",{
Size=UDim2.new(0,0,1,0),
BackgroundTransparency=0.95,
ThemeTag={
BackgroundColor3="Text",
},
})

local J=ab("Frame",{
Size=UDim2.new(1,B.Icon and-28-ad.UIPadding or 0,1,0),
Position=UDim2.new(1,0,0,0),
AnchorPoint=Vector2.new(1,0),
BackgroundTransparency=1,
AutomaticSize="Y",
},{
ab("UIPadding",{
PaddingTop=UDim.new(0,ad.UIPadding),
PaddingLeft=UDim.new(0,ad.UIPadding),
PaddingRight=UDim.new(0,ad.UIPadding),
PaddingBottom=UDim.new(0,ad.UIPadding),
}),
ab("TextLabel",{
AutomaticSize="Y",
Size=UDim2.new(1,-30-ad.UIPadding,0,0),
TextWrapped=true,
TextXAlignment="Left",
RichText=true,
BackgroundTransparency=1,
TextSize=16,
ThemeTag={
TextColor3="Text",
},
Text=B.Title,
FontFace=Font.new(aa.Font,Enum.FontWeight.Medium),
}),
ab("UIListLayout",{
Padding=UDim.new(0,ad.UIPadding/3),
}),
})

if B.Content then
ab("TextLabel",{
AutomaticSize="Y",
Size=UDim2.new(1,0,0,0),
TextWrapped=true,
TextXAlignment="Left",
RichText=true,
BackgroundTransparency=1,
TextTransparency=0.4,
TextSize=15,
ThemeTag={
TextColor3="Text",
},
Text=B.Content,
FontFace=Font.new(aa.Font,Enum.FontWeight.Medium),
Parent=J,
})
end

local L=aa.NewRoundFrame(ad.UICorner,"Squircle",{
Size=UDim2.new(1,0,0,0),
Position=UDim2.new(2,0,1,0),
AnchorPoint=Vector2.new(0,1),
AutomaticSize="Y",
ImageTransparency=0.05,
ThemeTag={
ImageColor3="Background",
},
},{
ab("CanvasGroup",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
},{
H,
ab("UICorner",{
CornerRadius=UDim.new(0,ad.UICorner),
}),
}),
ab("ImageLabel",{
Name="Background",
Image=B.Background,
BackgroundTransparency=1,
Size=UDim2.new(1,0,1,0),
ScaleType="Crop",
ImageTransparency=B.BackgroundImageTransparency,
},{
ab("UICorner",{
CornerRadius=UDim.new(0,ad.UICorner),
}),
}),

J,
F,
G,
})

local M=ab("Frame",{
BackgroundTransparency=1,
Size=UDim2.new(1,0,0,0),
Parent=A.Holder,
},{
L,
})

function B.Close(N)
if not B.Closed then
B.Closed=true
ac(M,0.45,{Size=UDim2.new(1,0,0,-8)},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
ac(L,0.55,{Position=UDim2.new(2,0,1,0)},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
task.wait(0.45)
M:Destroy()
end
end

task.spawn(function()
task.wait()
ac(
M,
0.45,
{Size=UDim2.new(1,0,0,L.AbsoluteSize.Y)},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
ac(L,0.45,{Position=UDim2.new(0,0,1,0)},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
if B.Duration then
ac(
H,
B.Duration,
{Size=UDim2.new(1,0,1,0)},
Enum.EasingStyle.Linear,
Enum.EasingDirection.InOut
):Play()
task.wait(B.Duration)
B:Close()
end
end)

if G then
aa.AddSignal(G.TextButton.MouseButton1Click,function()
B:Close()
end)
end

return B
end

return ad
end
function z.d()
local aa=4294967296
local ab=aa-1
local function c(ac,ad)
local A,B=0,1
while ac~=0 or ad~=0 do
local F,G=ac%2,ad%2
local H=(F+G)%2
A=A+H*B
ac=math.floor(ac/2)
ad=math.floor(ad/2)
B=B*2
end
return A%aa
end
local function k(ac,ad,A,...)
local B
if ad then
ac=ac%aa
ad=ad%aa
B=c(ac,ad)
if A then
B=k(B,A,...)
end
return B
elseif ac then
return ac%aa
else
return 0
end
end
local function n(ac,ad,A,...)
local B
if ad then
ac=ac%aa
ad=ad%aa
B=(ac+ad-c(ac,ad))/2
if A then
B=n(B,A,...)
end
return B
elseif ac then
return ac%aa
else
return ab
end
end
local function o(ac)
return ab-ac
end
local function q(ac,ad)
if ad<0 then
return lshift(ac,-ad)
end
return math.floor(ac%4294967296/2^ad)
end
local function s(ac,ad)
if ad>31 or ad<-31 then
return 0
end
return q(ac%aa,ad)
end
local function lshift(ac,ad)
if ad<0 then
return s(ac,-ad)
end
return ac*2^ad%4294967296
end
local function t(ac,ad)
ac=ac%aa
ad=ad%32
local A=n(ac,2^ad-1)
return s(ac,ad)+lshift(A,32-ad)
end
local ac={
0x428a2f98,
0x71374491,
0xb5c0fbcf,
0xe9b5dba5,
0x3956c25b,
0x59f111f1,
0x923f82a4,
0xab1c5ed5,
0xd807aa98,
0x12835b01,
0x243185be,
0x550c7dc3,
0x72be5d74,
0x80deb1fe,
0x9bdc06a7,
0xc19bf174,
0xe49b69c1,
0xefbe4786,
0x0fc19dc6,
0x240ca1cc,
0x2de92c6f,
0x4a7484aa,
0x5cb0a9dc,
0x76f988da,
0x983e5152,
0xa831c66d,
0xb00327c8,
0xbf597fc7,
0xc6e00bf3,
0xd5a79147,
0x06ca6351,
0x14292967,
0x27b70a85,
0x2e1b2138,
0x4d2c6dfc,
0x53380d13,
0x650a7354,
0x766a0abb,
0x81c2c92e,
0x92722c85,
0xa2bfe8a1,
0xa81a664b,
0xc24b8b70,
0xc76c51a3,
0xd192e819,
0xd6990624,
0xf40e3585,
0x106aa070,
0x19a4c116,
0x1e376c08,
0x2748774c,
0x34b0bcb5,
0x391c0cb3,
0x4ed8aa4a,
0x5b9cca4f,
0x682e6ff3,
0x748f82ee,
0x78a5636f,
0x84c87814,
0x8cc70208,
0x90befffa,
0xa4506ceb,
0xbef9a3f7,
0xc67178f2,
}
local function w(ad)
return string.gsub(ad,".",function(A)
return string.format("%02x",string.byte(A))
end)
end
local function y(ad,A)
local B=""
for F=1,A do
local G=ad%256
B=string.char(G)..B
ad=(ad-G)/256
end
return B
end
local function D(ad,A)
local B=0
for F=A,A+3 do
B=B*256+string.byte(ad,F)
end
return B
end
local function E(ad,A)
local B=64-(A+9)%64
A=y(8*A,8)
ad=ad.."\128"..string.rep("\0",B)..A
assert(#ad%64==0)
return ad
end
local function I(ad)
ad[1]=0x6a09e667
ad[2]=0xbb67ae85
ad[3]=0x3c6ef372
ad[4]=0xa54ff53a
ad[5]=0x510e527f
ad[6]=0x9b05688c
ad[7]=0x1f83d9ab
ad[8]=0x5be0cd19
return ad
end
local function K(ad,A,B)
local F={}
for G=1,16 do
F[G]=D(ad,A+(G-1)*4)
end
for G=17,64 do
local H=F[G-15]
local J=k(t(H,7),t(H,18),s(H,3))
H=F[G-2]
F[G]=(F[G-16]+J+F[G-7]+k(t(H,17),t(H,19),s(H,10)))%aa
end
local G,H,J,L,M,N,O,P=B[1],B[2],B[3],B[4],B[5],B[6],B[7],B[8]
for Q=1,64 do
local R=k(t(G,2),t(G,13),t(G,22))
local S=k(n(G,H),n(G,J),n(H,J))
local T=(R+S)%aa
local U=k(t(M,6),t(M,11),t(M,25))
local V=k(n(M,N),n(o(M),O))
local W=(P+U+V+ac[Q]+F[Q])%aa
P=O
O=N
N=M
M=(L+W)%aa
L=J
J=H
H=G
G=(W+T)%aa
end
B[1]=(B[1]+G)%aa
B[2]=(B[2]+H)%aa
B[3]=(B[3]+J)%aa
B[4]=(B[4]+L)%aa
B[5]=(B[5]+M)%aa
B[6]=(B[6]+N)%aa
B[7]=(B[7]+O)%aa
B[8]=(B[8]+P)%aa
end
local function Z(ad)
ad=E(ad,#ad)
local A=I{}
for B=1,#ad,64 do
K(ad,B,A)
end
return w(
y(A[1],4)
..y(A[2],4)
..y(A[3],4)
..y(A[4],4)
..y(A[5],4)
..y(A[6],4)
..y(A[7],4)
..y(A[8],4)
)
end
local ad
local A={["\\"]="\\",['"']='"',["\b"]="b",["\f"]="f",["\n"]="n",["\r"]="r",["\t"]="t"}
local B={["/"]="/"}
for F,G in pairs(A)do
B[G]=F
end
local F=function(F)
return"\\"..(A[F]or string.format("u%04x",F:byte()))
end
local G=function(G)
return"null"
end
local H=function(H,J)
local L={}
J=J or{}
if J[H]then
error"circular reference"
end
J[H]=true
if rawget(H,1)~=nil or next(H)==nil then
local M=0
for N in pairs(H)do
if type(N)~="number"then
error"invalid table: mixed or invalid key types"
end
M=M+1
end
if M~=#H then
error"invalid table: sparse array"
end
for N,O in ipairs(H)do
table.insert(L,ad(O,J))
end
J[H]=nil
return"["..table.concat(L,",").."]"
else
for M,N in pairs(H)do
if type(M)~="string"then
error"invalid table: mixed or invalid key types"
end
table.insert(L,ad(M,J)..":"..ad(N,J))
end
J[H]=nil
return"{"..table.concat(L,",").."}"
end
end
local J=function(J)
return'"'..J:gsub('[%z\1-\31\\"]',F)..'"'
end
local L=function(L)
if L~=L or L<=-math.huge or L>=math.huge then
error("unexpected number value '"..tostring(L).."'")
end
return string.format("%.14g",L)
end
local M={["nil"]=G,table=H,string=J,number=L,boolean=tostring}
ad=function(N,O)
local P=type(N)
local Q=M[P]
if Q then
return Q(N,O)
end
error("unexpected type '"..P.."'")
end
local N=function(N)
return ad(N)
end
local O
local P=function(...)
local P={}
for Q=1,select("#",...)do
P[select(Q,...)]=true
end
return P
end
local Q=P(" ","\t","\r","\n")
local R=P(" ","\t","\r","\n","]","}",",")
local S=P("\\","/",'"',"b","f","n","r","t","u")
local T=P("true","false","null")
local U={["true"]=true,["false"]=false,null=nil}
local V=function(V,W,X,Y)
for _=W,#V do
if X[V:sub(_,_)]~=Y then
return _
end
end
return#V+1
end
local ae=function(W,X,Y)
local _=1
local ae=1
for af=1,X-1 do
ae=ae+1
if W:sub(af,af)=="\n"then
_=_+1
ae=1
end
end
error(string.format("%s at line %d col %d",Y,_,ae))
end
local af=function(af)
local W=math.floor
if af<=0x7f then
return string.char(af)
elseif af<=0x7ff then
return string.char(W(af/64)+192,af%64+128)
elseif af<=0xffff then
return string.char(W(af/4096)+224,W(af%4096/64)+128,af%64+128)
elseif af<=0x10ffff then
return string.char(
W(af/262144)+240,
W(af%262144/4096)+128,
W(af%4096/64)+128,
af%64+128
)
end
error(string.format("invalid unicode codepoint '%x'",af))
end
local W=function(W)
local X=tonumber(W:sub(1,4),16)
local Y=tonumber(W:sub(7,10),16)
if Y then
return af((X-0xd800)*0x400+Y-0xdc00+0x10000)
else
return af(X)
end
end
local ag=function(X,Y)
local _=""
local ag=Y+1
local ah=ag
while ag<=#X do
local ai=X:byte(ag)
if ai<32 then
ae(X,ag,"control character in string")
elseif ai==92 then
_=_..X:sub(ah,ag-1)
ag=ag+1
local aj=X:sub(ag,ag)
if aj=="u"then
local ak=X:match("^[dD][89aAbB]%x%x\\u%x%x%x%x",ag+1)
or X:match("^%x%x%x%x",ag+1)
or ae(X,ag-1,"invalid unicode escape in string")
_=_..W(ak)
ag=ag+#ak
else
if not S[aj]then
ae(X,ag-1,"invalid escape char '"..aj.."' in string")
end
_=_..B[aj]
end
ah=ag+1
elseif ai==34 then
_=_..X:sub(ah,ag-1)
return _,ag+1
end
ag=ag+1
end
ae(X,Y,"expected closing quote for string")
end
local ah=function(ah,ai)
local aj=V(ah,ai,R)
local ak=ah:sub(ai,aj-1)
local X=tonumber(ak)
if not X then
ae(ah,ai,"invalid number '"..ak.."'")
end
return X,aj
end
local ai=function(ai,aj)
local ak=V(ai,aj,R)
local X=ai:sub(aj,ak-1)
if not T[X]then
ae(ai,aj,"invalid literal '"..X.."'")
end
return U[X],ak
end
local aj=function(aj,ak)
local X={}
local Y=1
ak=ak+1
while 1 do
local _
ak=V(aj,ak,Q,true)
if aj:sub(ak,ak)=="]"then
ak=ak+1
break
end
_,ak=O(aj,ak)
X[Y]=_
Y=Y+1
ak=V(aj,ak,Q,true)
local al=aj:sub(ak,ak)
ak=ak+1
if al=="]"then
break
end
if al~=","then
ae(aj,ak,"expected ']' or ','")
end
end
return X,ak
end
local ak=function(ak,al)
local X={}
al=al+1
while 1 do
local Y,_
al=V(ak,al,Q,true)
if ak:sub(al,al)=="}"then
al=al+1
break
end
if ak:sub(al,al)~='"'then
ae(ak,al,"expected string for key")
end
Y,al=O(ak,al)
al=V(ak,al,Q,true)
if ak:sub(al,al)~=":"then
ae(ak,al,"expected ':' after key")
end
al=V(ak,al+1,Q,true)
_,al=O(ak,al)
X[Y]=_
al=V(ak,al,Q,true)
local am=ak:sub(al,al)
al=al+1
if am=="}"then
break
end
if am~=","then
ae(ak,al,"expected '}' or ','")
end
end
return X,al
end
local al={
['"']=ag,
["0"]=ah,
["1"]=ah,
["2"]=ah,
["3"]=ah,
["4"]=ah,
["5"]=ah,
["6"]=ah,
["7"]=ah,
["8"]=ah,
["9"]=ah,
["-"]=ah,
t=ai,
f=ai,
n=ai,
["["]=aj,
["{"]=ak,
}
O=function(am,X)
local Y=am:sub(X,X)
local _=al[Y]
if _ then
return _(am,X)
end
ae(am,X,"unexpected character '"..Y.."'")
end
local am=function(am)
if type(am)~="string"then
error("expected argument of type string, got "..type(am))
end
local X,Y=O(am,V(am,1,Q,true))
Y=V(am,Y,Q,true)
if Y<=#am then
ae(am,Y,"trailing garbage")
end
return X
end
local X,Y,_=N,am,Z

local an={}

function an.New(ao,aq)
local ar=ao
local as=aq
local at=true

local au=function(au)end

repeat
task.wait(1)
until game:IsLoaded()

local av=false
local aw,ax,ay,az,aA,aB,aC,aD,aE=
u or toclipboard,
request or http_request or syn_request,
string.char,
tostring,
string.sub,
os.time,
math.random,
math.floor,
gethwid or function()
return p.UserId
end
local aF,aG="",0

local aH="https://api.platoboost.com"
local aI=ax{
Url=aH.."/public/connectivity",
Method="GET",
}
if aI.StatusCode~=200 or aI.StatusCode~=429 then
aH="https://api.platoboost.net"
end

function cacheLink()
if aG+600<aB()then
local aJ=ax{
Url=aH.."/public/start",
Method="POST",
Body=X{
service=ar,
identifier=_(aE()),
},
Headers={
["Content-Type"]="application/json",
["User-Agent"]="Roblox/Exploit",
},
}

if aJ.StatusCode==200 then
local aK=Y(aJ.Body)

if aK.success==true then
aF=aK.data.url
aG=aB()
return true,aF
else
au(aK.message)
return false,aK.message
end
elseif aJ.StatusCode==429 then
local aK="you are being rate limited, please wait 20 seconds and try again."
au(aK)
return false,aK
end

local aK="Failed to cache link."
au(aK)
return false,aK
else
return true,aF
end
end

cacheLink()

local aJ=function()
local aJ=""
for aK=1,16 do
aJ=aJ..ay(aD(aC()*26)+97)
end
return aJ
end

for aK=1,5 do
local aL=aJ()
task.wait(0.2)
if aJ()==aL then
local aM="platoboost nonce error."
au(aM)
error(aM)
end
end

local aK=function()
local aK,aL=cacheLink()

if aK then
aw(aL)
end
end

local aL=function(aL)
local aM=aJ()
local aN=aH.."/public/redeem/"..az(ar)

local aO={
identifier=_(aE()),
key=aL,
}

if at then
aO.nonce=aM
end

local aP=ax{
Url=aN,
Method="POST",
Body=X(aO),
Headers={
["Content-Type"]="application/json",
},
}

if aP.StatusCode==200 then
local aQ=Y(aP.Body)

if aQ.success==true then
if aQ.data.valid==true then
if at then
if aQ.data.hash==_("true".."-"..aM.."-"..as)then
return true
else
au"failed to verify integrity."
return false
end
else
return true
end
else
au"key is invalid."
return false
end
else
if aA(aQ.message,1,27)=="unique constraint violation"then
au"you already have an active key, please wait for it to expire before redeeming it."
return false
else
au(aQ.message)
return false
end
end
elseif aP.StatusCode==429 then
au"you are being rate limited, please wait 20 seconds and try again."
return false
else
au"server returned an invalid status code, please try again later."
return false
end
end

local aM=function(aM)
if av==true then
return false,"A request is already being sent, please slow down."
else
av=true
end

local aN=aJ()
local aO=aH.."/public/whitelist/"..az(ar).."?identifier=".._(aE()).."&key="..aM

if at then
aO=aO.."&nonce="..aN
end

local aP=ax{
Url=aO,
Method="GET",
}

av=false

if aP.StatusCode==200 then
local aQ=Y(aP.Body)

if aQ.success==true then
if aQ.data.valid==true then
if at then
if aQ.data.hash==_("true".."-"..aN.."-"..as)then
return true,""
else
return false,"failed to verify integrity."
end
else
return true
end
else
if aA(aM,1,4)=="KEY_"then
return true,aL(aM)
else
return false,"Key is invalid."
end
end
else
return false,aQ.message
end
elseif aP.StatusCode==429 then
return false,"You are being rate limited, please wait 20 seconds and try again."
else
return false,"Server returned an invalid status code, please try again later."
end
end

local aN=function(aN)
local aO=aJ()
local aP=aH.."/public/flag/"..az(ar).."?name="..aN

if at then
aP=aP.."&nonce="..aO
end

local aQ=ax{
Url=aP,
Method="GET",
}

if aQ.StatusCode==200 then
local aR=Y(aQ.Body)

if aR.success==true then
if at then
if aR.data.hash==_(az(aR.data.value).."-"..aO.."-"..as)then
return aR.data.value
else
au"failed to verify integrity."
return nil
end
else
return aR.data.value
end
else
au(aR.message)
return nil
end
else
return nil
end
end

return{
Verify=aM,
GetFlag=aN,
Copy=aK,
}
end

return an
end
function z.e()
local aa=game:GetService"HttpService"
local ab={}

function ab.New(ac)
local ad=gethwid or function()
return p.UserId
end
local ae,af=request or http_request or syn_request,u or toclipboard

function ValidateKey(ag)
local ah="https://pandadevelopment.net/v2_validation?key="
..tostring(ag)
.."&service="
..tostring(ac)
.."&hwid="
..tostring(ad())

local ai,aj=pcall(function()
return ae{
Url=ah,
Method="GET",
Headers={["User-Agent"]="Roblox/Exploit"},
}
end)

if ai and aj then
if aj.Success then
local ak,al=pcall(function()
return aa:JSONDecode(aj.Body)
end)

if ak and al then
if al.V2_Authentication and al.V2_Authentication=="success"then
return true,"Authenticated"
else
local am=al.Key_Information.Notes or"Unknown reason"

return false,"Authentication failed: "..am
end
else
return false,"JSON decode error"
end
else
warn(
"[Pelinda Ov2.5] HTTP request was not successful. Code: "
..tostring(aj.StatusCode)
.." Message: "
..aj.StatusMessage
)
return false,"HTTP request failed: "..aj.StatusMessage
end
else
return false,"Request pcall error"
end
end

function GetKeyLink()
return"https://pandadevelopment.net/getkey?service="..tostring(ac).."&hwid="..tostring(ad())
end

function CopyLink()
return af(GetKeyLink())
end

return{
Verify=ValidateKey,
Copy=CopyLink,
}
end

return ab
end
function z.f()
local aa={}

function aa.New(ab,ac)
local ad="https://sdkapi-public.luarmor.net/library.lua"

local ae=loadstring(game.HttpGetAsync and game:HttpGetAsync(ad)or j:GetAsync(ad))()
local af=u or toclipboard

ae.script_id=ab

function ValidateKey(ag)
local ah=ae.check_key(ag)

if ah.code=="KEY_VALID"then
return true,"Whitelisted!"
elseif ah.code=="KEY_HWID_LOCKED"then
return false,"Key linked to a different HWID. Please reset it using our bot"
elseif ah.code=="KEY_INCORRECT"then
return false,"Key is wrong or deleted!"
else
return false,"Key check failed:"..ah.message.." Code: "..ah.code
end
end

function CopyLink()
af(tostring(ac))
end

return{
Verify=ValidateKey,
Copy=CopyLink,
}
end

return aa
end
function z.g()
return{
platoboost={
Name="Platoboost",
Icon="rbxassetid://75920162824531",
Args={"ServiceId","Secret"},

New=z.load"d".New,
},
pandadevelopment={
Name="Panda Development",
Icon="panda",
Args={"ServiceId"},

New=z.load"e".New,
},
luarmor={
Name="Luarmor",
Icon="rbxassetid://130918283130165",
Args={"ScriptId","Discord"},

New=z.load"f".New,
},
}
end
function z.h()
return[[
{
    "name": "windui",
    "version": "1.6.53",
    "main": "./dist/main.lua",
    "repository": "https://github.com/Footagesus/WindUI",
    "discord": "https://discord.gg/ftgs-development-hub-1300692552005189632",
    "author": "Footagesus",
    "description": "Roblox UI Library for scripts",
    "license": "MIT",
    "scripts": {
        "dev": "sh build/build.sh dev $INPUT_FILE",
        "build": "sh build/build.sh build $INPUT_FILE",
        "live": "python -m http.server 8642",
        "watch": "chokidar . -i 'node_modules' -i 'dist' -i 'build' -c 'npm run dev --'",
        "live-build": "concurrently \"npm run live\" \"npm run watch --\"",
        "updater": "python updater/main.py"
    },
    "keywords": [
        "ui-library",
        "ui-design",
        "script",
        "script-hub",
        "exploiting"
    ],
    "devDependencies": {
        "chokidar-cli": "^3.0.0",
        "concurrently": "^9.2.0"
    }
}]]
end
function z.i()
local aa={}

local ab=z.load"a"
local ac=ab.New
local ad=ab.Tween

function aa.New(ae,af,ag,ah,ai,aj,ak)
ah=ah or"Primary"
local al=not ak and 10 or 99
local am
if af and af~=""then
am=ac("ImageLabel",{
Image=ab.Icon(af)[1],
ImageRectSize=ab.Icon(af)[2].ImageRectSize,
ImageRectOffset=ab.Icon(af)[2].ImageRectPosition,
Size=UDim2.new(0,21,0,21),
BackgroundTransparency=1,
ImageColor3=ah=="White"and Color3.new(0,0,0)or nil,
ImageTransparency=ah=="White"and 0.4 or 0,
ThemeTag={
ImageColor3=ah~="White"and"Icon"or nil,
},
})
end

local an=ac("TextButton",{
Size=UDim2.new(0,0,1,0),
AutomaticSize="X",
Parent=ai,
BackgroundTransparency=1,
},{
ab.NewRoundFrame(al,"Squircle",{
ThemeTag={
ImageColor3=ah~="White"and"Button"or nil,
},
ImageColor3=ah=="White"and Color3.new(1,1,1)or nil,
Size=UDim2.new(1,0,1,0),
Name="Squircle",
ImageTransparency=ah=="Primary"and 0 or ah=="White"and 0 or 1,
}),

ab.NewRoundFrame(al,"Squircle",{

ImageColor3=Color3.new(1,1,1),
Size=UDim2.new(1,0,1,0),
Name="Special",
ImageTransparency=ah=="Secondary"and 0.95 or 1,
}),

ab.NewRoundFrame(al,"Shadow-sm",{

ImageColor3=Color3.new(0,0,0),
Size=UDim2.new(1,3,1,3),
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
Name="Shadow",

ImageTransparency=1,
Visible=not ak,
}),

ab.NewRoundFrame(al,not ak and"SquircleOutline"or"SquircleOutline2",{
ThemeTag={
ImageColor3=ah~="White"and"Outline"or nil,
},
Size=UDim2.new(1,0,1,0),
ImageColor3=ah=="White"and Color3.new(0,0,0)or nil,
ImageTransparency=ah=="Primary"and 0.95 or 0.85,
Name="SquircleOutline",
},{
ac("UIGradient",{
Rotation=70,
Color=ColorSequence.new{
ColorSequenceKeypoint.new(0.0,Color3.fromRGB(255,255,255)),
ColorSequenceKeypoint.new(0.5,Color3.fromRGB(255,255,255)),
ColorSequenceKeypoint.new(1.0,Color3.fromRGB(255,255,255)),
},
Transparency=NumberSequence.new{
NumberSequenceKeypoint.new(0.0,0.1),
NumberSequenceKeypoint.new(0.5,1),
NumberSequenceKeypoint.new(1.0,0.1),
},
}),
}),

ab.NewRoundFrame(al,"Squircle",{
Size=UDim2.new(1,0,1,0),
Name="Frame",
ThemeTag={
ImageColor3=ah~="White"and"Text"or nil,
},
ImageColor3=ah=="White"and Color3.new(0,0,0)or nil,
ImageTransparency=1,
},{
ac("UIPadding",{
PaddingLeft=UDim.new(0,16),
PaddingRight=UDim.new(0,16),
}),
ac("UIListLayout",{
FillDirection="Horizontal",
Padding=UDim.new(0,8),
VerticalAlignment="Center",
HorizontalAlignment="Center",
}),
am,
ac("TextLabel",{
BackgroundTransparency=1,
FontFace=Font.new(ab.Font,Enum.FontWeight.SemiBold),
Text=ae or"Button",
ThemeTag={
TextColor3=(ah~="Primary"and ah~="White")and"Text",
},
TextColor3=ah=="Primary"and Color3.new(1,1,1)
or ah=="White"and Color3.new(0,0,0)
or nil,
AutomaticSize="XY",
TextSize=18,
}),
}),
})

ab.AddSignal(an.MouseEnter,function()
ad(an.Frame,0.047,{ImageTransparency=0.95}):Play()
end)
ab.AddSignal(an.MouseLeave,function()
ad(an.Frame,0.047,{ImageTransparency=1}):Play()
end)
ab.AddSignal(an.MouseButton1Up,function()
if aj then
aj:Close()()
end
if ag then
ab.SafeCallback(ag)
end
end)

return an
end

return aa
end
function z.j()
local aa={}

local ab=z.load"a"
local ac=ab.New local ad=
ab.Tween

function aa.New(ae,af,ag,ah,ai,aj,ak,al)
ah=ah or"Input"
local am=ak or 10
local an
if af and af~=""then
an=ac("ImageLabel",{
Image=ab.Icon(af)[1],
ImageRectSize=ab.Icon(af)[2].ImageRectSize,
ImageRectOffset=ab.Icon(af)[2].ImageRectPosition,
Size=UDim2.new(0,21,0,21),
BackgroundTransparency=1,
ThemeTag={
ImageColor3="Icon",
},
})
end

local ao=ah~="Input"

local aq=ac("TextBox",{
BackgroundTransparency=1,
TextSize=17,
FontFace=Font.new(ab.Font,Enum.FontWeight.Regular),
Size=UDim2.new(1,an and-29 or 0,1,0),
PlaceholderText=ae,
ClearTextOnFocus=al or false,
ClipsDescendants=true,
TextWrapped=ao,
MultiLine=ao,
TextXAlignment="Left",
TextYAlignment=ah=="Input"and"Center"or"Top",

ThemeTag={
PlaceholderColor3="PlaceholderText",
TextColor3="Text",
},
})

local ar=ac("Frame",{
Size=UDim2.new(1,0,0,42),
Parent=ag,
BackgroundTransparency=1,
},{
ac("Frame",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
},{
ab.NewRoundFrame(am,"Squircle",{
ThemeTag={
ImageColor3="Accent",
},
Size=UDim2.new(1,0,1,0),
ImageTransparency=0.97,
}),
ab.NewRoundFrame(am,"SquircleOutline",{
ThemeTag={
ImageColor3="Outline",
},
Size=UDim2.new(1,0,1,0),
ImageTransparency=0.95,
},{}),
ab.NewRoundFrame(am,"Squircle",{
Size=UDim2.new(1,0,1,0),
Name="Frame",
ImageColor3=Color3.new(1,1,1),
ImageTransparency=0.95,
},{
ac("UIPadding",{
PaddingTop=UDim.new(0,ah=="Input"and 0 or 12),
PaddingLeft=UDim.new(0,12),
PaddingRight=UDim.new(0,12),
PaddingBottom=UDim.new(0,ah=="Input"and 0 or 12),
}),
ac("UIListLayout",{
FillDirection="Horizontal",
Padding=UDim.new(0,8),
VerticalAlignment=ah=="Input"and"Center"or"Top",
HorizontalAlignment="Left",
}),
an,
aq,
}),
}),
})

if aj then
ab.AddSignal(aq:GetPropertyChangedSignal"Text",function()
if ai then
ab.SafeCallback(ai,aq.Text)
end
end)
else
ab.AddSignal(aq.FocusLost,function()
if ai then
ab.SafeCallback(ai,aq.Text)
end
end)
end

return ar
end

return aa
end
function z.k()
local aa=z.load"a"
local ab=aa.New
local ac=aa.Tween

local ad={
Holder=nil,

Parent=nil,
}

function ad.Init(ae,af)
Window=ae
ad.Parent=af
return ad
end

function ad.Create(ae)
local af={
UICorner=24,
UIPadding=15,
UIElements={},
}

if ae then
af.UIPadding=0
end
if ae then
af.UICorner=26
end

if not ae then
af.UIElements.FullScreen=ab("Frame",{
ZIndex=999,
BackgroundTransparency=1,
BackgroundColor3=Color3.fromHex"#000000",
Size=UDim2.new(1,0,1,0),
Active=false,
Visible=false,
Parent=ad.Parent
or(Window and Window.UIElements and Window.UIElements.Main and Window.UIElements.Main.Main),
},{
ab("UICorner",{
CornerRadius=UDim.new(0,Window.UICorner),
}),
})
end

af.UIElements.Main=ab("Frame",{
Size=UDim2.new(0,280,0,0),
ThemeTag={
BackgroundColor3="Dialog",
},
AutomaticSize="Y",
BackgroundTransparency=1,
Visible=false,
ZIndex=99999,
},{
ab("UIPadding",{
PaddingTop=UDim.new(0,af.UIPadding),
PaddingLeft=UDim.new(0,af.UIPadding),
PaddingRight=UDim.new(0,af.UIPadding),
PaddingBottom=UDim.new(0,af.UIPadding),
}),
})

af.UIElements.MainContainer=aa.NewRoundFrame(af.UICorner,"Squircle",{
Visible=false,

ImageTransparency=ae and 0.15 or 0,
Parent=ae and ad.Parent or af.UIElements.FullScreen,
Position=UDim2.new(0.5,0,0.5,0),
AnchorPoint=Vector2.new(0.5,0.5),
AutomaticSize="XY",
ThemeTag={
ImageColor3="Dialog",
},
ZIndex=9999,
},{

af.UIElements.Main,

aa.NewRoundFrame(af.UICorner,"SquircleOutline2",{
Size=UDim2.new(1,0,1,0),
ImageTransparency=1,
ThemeTag={
ImageColor3="Outline",
},
},{
ab("UIGradient",{
Rotation=45,
Transparency=NumberSequence.new{
NumberSequenceKeypoint.new(0,0.55),
NumberSequenceKeypoint.new(0.5,0.8),
NumberSequenceKeypoint.new(1,0.6),
},
}),
}),
})

function af.Open(ag)
if not ae then
af.UIElements.FullScreen.Visible=true
af.UIElements.FullScreen.Active=true
end

task.spawn(function()
af.UIElements.MainContainer.Visible=true

if not ae then
ac(af.UIElements.FullScreen,0.1,{BackgroundTransparency=0.3}):Play()
end
ac(af.UIElements.MainContainer,0.1,{ImageTransparency=0}):Play()

task.spawn(function()
task.wait(0.05)
af.UIElements.Main.Visible=true
end)
end)
end
function af.Close(ag)
if not ae then
ac(af.UIElements.FullScreen,0.1,{BackgroundTransparency=1}):Play()
af.UIElements.FullScreen.Active=false
task.spawn(function()
task.wait(0.1)
af.UIElements.FullScreen.Visible=false
end)
end
af.UIElements.Main.Visible=false

ac(af.UIElements.MainContainer,0.1,{ImageTransparency=1}):Play()

task.spawn(function()
task.wait(0.1)
if not ae then
af.UIElements.FullScreen:Destroy()
else
af.UIElements.MainContainer:Destroy()
end
end)

return function()end
end

return af
end

return ad
end
function z.l()
local aa={}

local ab=z.load"a"
local ac=ab.New
local ad=ab.Tween

local ae=z.load"i".New
local af=z.load"j".New

function aa.new(ag,ah,ai)
local aj=z.load"k".Init(nil,ag.WindUI.ScreenGui.KeySystem)
local ak=aj.Create(true)

local al={}

local am

local an=(ag.KeySystem.Thumbnail and ag.KeySystem.Thumbnail.Width)or 200

local ao=430
if ag.KeySystem.Thumbnail and ag.KeySystem.Thumbnail.Image then
ao=430+(an/2)
end

ak.UIElements.Main.AutomaticSize="Y"
ak.UIElements.Main.Size=UDim2.new(0,ao,0,0)

local aq

if ag.Icon then
aq=ab.Image(ag.Icon,ag.Title..":"..ag.Icon,0,"Temp","KeySystem",ag.IconThemed)
aq.Size=UDim2.new(0,24,0,24)
aq.LayoutOrder=-1
end

local ar=ac("TextLabel",{
AutomaticSize="XY",
BackgroundTransparency=1,
Text=ag.Title,
FontFace=Font.new(ab.Font,Enum.FontWeight.SemiBold),
ThemeTag={
TextColor3="Text",
},
TextSize=20,
})
local as=ac("TextLabel",{
AutomaticSize="XY",
BackgroundTransparency=1,
Text="Key System",
AnchorPoint=Vector2.new(1,0.5),
Position=UDim2.new(1,0,0.5,0),
TextTransparency=1,
FontFace=Font.new(ab.Font,Enum.FontWeight.Medium),
ThemeTag={
TextColor3="Text",
},
TextSize=16,
})

local at=ac("Frame",{
BackgroundTransparency=1,
AutomaticSize="XY",
},{
ac("UIListLayout",{
Padding=UDim.new(0,14),
FillDirection="Horizontal",
VerticalAlignment="Center",
}),
aq,
ar,
})

local au=ac("Frame",{
AutomaticSize="Y",
Size=UDim2.new(1,0,0,0),
BackgroundTransparency=1,
},{

at,
as,
})

local av=af("Enter Key","key",nil,"Input",function(av)
am=av
end)

local aw
if ag.KeySystem.Note and ag.KeySystem.Note~=""then
aw=ac("TextLabel",{
Size=UDim2.new(1,0,0,0),
AutomaticSize="Y",
FontFace=Font.new(ab.Font,Enum.FontWeight.Medium),
TextXAlignment="Left",
Text=ag.KeySystem.Note,
TextSize=18,
TextTransparency=0.4,
ThemeTag={
TextColor3="Text",
},
BackgroundTransparency=1,
RichText=true,
TextWrapped=true,
})
end

local ax=ac("Frame",{
Size=UDim2.new(1,0,0,42),
BackgroundTransparency=1,
},{
ac("Frame",{
BackgroundTransparency=1,
AutomaticSize="X",
Size=UDim2.new(0,0,1,0),
},{
ac("UIListLayout",{
Padding=UDim.new(0,9),
FillDirection="Horizontal",
}),
}),
})

local ay
if ag.KeySystem.Thumbnail and ag.KeySystem.Thumbnail.Image then
local az
if ag.KeySystem.Thumbnail.Title then
az=ac("TextLabel",{
Text=ag.KeySystem.Thumbnail.Title,
ThemeTag={
TextColor3="Text",
},
TextSize=18,
FontFace=Font.new(ab.Font,Enum.FontWeight.Medium),
BackgroundTransparency=1,
AutomaticSize="XY",
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
})
end
ay=ac("ImageLabel",{
Image=ag.KeySystem.Thumbnail.Image,
BackgroundTransparency=1,
Size=UDim2.new(0,an,1,-12),
Position=UDim2.new(0,6,0,6),
Parent=ak.UIElements.Main,
ScaleType="Crop",
},{
az,
ac("UICorner",{
CornerRadius=UDim.new(0,20),
}),
})
end

ac("Frame",{

Size=UDim2.new(1,ay and-an or 0,1,0),
Position=UDim2.new(0,ay and an or 0,0,0),
BackgroundTransparency=1,
Parent=ak.UIElements.Main,
},{
ac("Frame",{

Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
},{
ac("UIListLayout",{
Padding=UDim.new(0,18),
FillDirection="Vertical",
}),
au,
aw,
av,
ax,
ac("UIPadding",{
PaddingTop=UDim.new(0,16),
PaddingLeft=UDim.new(0,16),
PaddingRight=UDim.new(0,16),
PaddingBottom=UDim.new(0,16),
}),
}),
})

local az=ae("Exit","log-out",function()
ak:Close()()
end,"Tertiary",ax.Frame)

if ay then
az.Parent=ay
az.Size=UDim2.new(0,0,0,42)
az.Position=UDim2.new(0,10,1,-10)
az.AnchorPoint=Vector2.new(0,1)
end

if ag.KeySystem.URL then
ae("Get key","key",function()
u(ag.KeySystem.URL)
end,"Secondary",ax.Frame)
end

if ag.KeySystem.API then
local aA=240
local aB=false
local aC=ae("Get key","key",nil,"Secondary",ax.Frame)

local aD=ab.NewRoundFrame(99,"Squircle",{
Size=UDim2.new(0,1,1,0),
ThemeTag={
ImageColor3="Text",
},
ImageTransparency=0.9,
})

ac("Frame",{
BackgroundTransparency=1,
Size=UDim2.new(0,0,1,0),
AutomaticSize="X",
Parent=aC.Frame,
},{
aD,
ac("UIPadding",{
PaddingLeft=UDim.new(0,5),
PaddingRight=UDim.new(0,5),
}),
})

local aE=ab.Image("chevron-down","chevron-down",0,"Temp","KeySystem",true)

aE.Size=UDim2.new(1,0,1,0)

ac("Frame",{
Size=UDim2.new(0,21,0,21),
Parent=aC.Frame,
BackgroundTransparency=1,
},{
aE,
})

local aF=ab.NewRoundFrame(15,"Squircle",{
Size=UDim2.new(1,0,0,0),
AutomaticSize="Y",
ThemeTag={
ImageColor3="Background",
},
},{
ac("UIPadding",{
PaddingTop=UDim.new(0,5),
PaddingLeft=UDim.new(0,5),
PaddingRight=UDim.new(0,5),
PaddingBottom=UDim.new(0,5),
}),
ac("UIListLayout",{
FillDirection="Vertical",
Padding=UDim.new(0,5),
}),
})

local aG=ac("Frame",{
BackgroundTransparency=1,
Size=UDim2.new(0,aA,0,0),
ClipsDescendants=true,
AnchorPoint=Vector2.new(1,0),
Parent=aC,
Position=UDim2.new(1,0,1,15),
},{
aF,
})

ac("TextLabel",{
Text="Select Service",
BackgroundTransparency=1,
FontFace=Font.new(ab.Font,Enum.FontWeight.Medium),
ThemeTag={TextColor3="Text"},
TextTransparency=0.2,
TextSize=16,
Size=UDim2.new(1,0,0,0),
AutomaticSize="Y",
TextWrapped=true,
TextXAlignment="Left",
Parent=aF,
},{
ac("UIPadding",{
PaddingTop=UDim.new(0,10),
PaddingLeft=UDim.new(0,10),
PaddingRight=UDim.new(0,10),
PaddingBottom=UDim.new(0,10),
}),
})

for aH,aI in next,ag.KeySystem.API do
local aJ=ag.WindUI.Services[aI.Type]
if aJ then
local aK={}
for aL,aM in next,aJ.Args do
table.insert(aK,aI[aM])
end

local aL=aJ.New(table.unpack(aK))
aL.Type=aI.Type
table.insert(al,aL)

local aM=ab.Image(
aI.Icon or aJ.Icon or Icons[aI.Type]or"user",
aI.Icon or aJ.Icon or Icons[aI.Type]or"user",
0,
"Temp",
"KeySystem",
true
)
aM.Size=UDim2.new(0,24,0,24)

local aN=ab.NewRoundFrame(10,"Squircle",{
Size=UDim2.new(1,0,0,0),
ThemeTag={ImageColor3="Text"},
ImageTransparency=1,
Parent=aF,
AutomaticSize="Y",
},{
ac("UIListLayout",{
FillDirection="Horizontal",
Padding=UDim.new(0,10),
VerticalAlignment="Center",
}),
aM,
ac("UIPadding",{
PaddingTop=UDim.new(0,10),
PaddingLeft=UDim.new(0,10),
PaddingRight=UDim.new(0,10),
PaddingBottom=UDim.new(0,10),
}),
ac("Frame",{
BackgroundTransparency=1,
Size=UDim2.new(1,-34,0,0),
AutomaticSize="Y",
},{
ac("UIListLayout",{
FillDirection="Vertical",
Padding=UDim.new(0,5),
HorizontalAlignment="Center",
}),
ac("TextLabel",{
Text=aI.Title or aJ.Name,
BackgroundTransparency=1,
FontFace=Font.new(ab.Font,Enum.FontWeight.Medium),
ThemeTag={TextColor3="Text"},
TextTransparency=0.05,
TextSize=18,
Size=UDim2.new(1,0,0,0),
AutomaticSize="Y",
TextWrapped=true,
TextXAlignment="Left",
}),
ac("TextLabel",{
Text=aI.Desc or"",
BackgroundTransparency=1,
FontFace=Font.new(ab.Font,Enum.FontWeight.Regular),
ThemeTag={TextColor3="Text"},
TextTransparency=0.2,
TextSize=16,
Size=UDim2.new(1,0,0,0),
AutomaticSize="Y",
TextWrapped=true,
Visible=aI.Desc and true or false,
TextXAlignment="Left",
}),
}),
},true)

ab.AddSignal(aN.MouseEnter,function()
ad(aN,0.08,{ImageTransparency=0.95}):Play()
end)
ab.AddSignal(aN.InputEnded,function()
ad(aN,0.08,{ImageTransparency=1}):Play()
end)
ab.AddSignal(aN.MouseButton1Click,function()
aL.Copy()
ag.WindUI:Notify{
Title="Key System",
Content="Key link copied to clipboard.",
Image="key",
}
end)
end
end

ab.AddSignal(aC.MouseButton1Click,function()
if not aB then
ad(
aG,
0.3,
{Size=UDim2.new(0,aA,0,aF.AbsoluteSize.Y+1)},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
ad(aE,0.3,{Rotation=180},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
else
ad(aG,0.25,{Size=UDim2.new(0,aA,0,0)},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
ad(aE,0.25,{Rotation=0},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end
aB=not aB
end)
end

local function handleSuccess(aA)
ak:Close()()
writefile((ag.Folder or ag.Title).."/"..ah..".key",tostring(aA))
task.wait(0.4)
ai(true)
end

local aA=ae("Submit","arrow-right",function()
local aA=tostring(am or"empty")local aB=
ag.Folder or ag.Title

if not ag.KeySystem.API then
local aC=type(ag.KeySystem.Key)=="table"and table.find(ag.KeySystem.Key,aA)
or ag.KeySystem.Key==aA

if aC then
if ag.KeySystem.SaveKey then
handleSuccess(aA)
else
ak:Close()()
task.wait(0.4)
ai(true)
end
end
else
local aC,aD
for aE,aF in next,al do
local aG,aH=aF.Verify(aA)
if aG then
aC,aD=true,aH
break
end
aD=aH
end

if aC then
handleSuccess(aA)
else
ag.WindUI:Notify{
Title="Key System. Error",
Content=aD,
Icon="triangle-alert",
}
end
end
end,"Primary",ax)

aA.AnchorPoint=Vector2.new(1,0.5)
aA.Position=UDim2.new(1,0,0.5,0)

ak:Open()
end

return aa
end
function z.m()
local function map(aa,ab,ac,ad,ae)
return(aa-ab)*(ae-ad)/(ac-ab)+ad
end

local function viewportPointToWorld(aa,ab)
local ac=h.CurrentCamera:ScreenPointToRay(aa.X,aa.Y)
return ac.Origin+ac.Direction*ab
end

local function getOffset()
local aa=h.CurrentCamera.ViewportSize.Y
return map(aa,0,2560,8,56)
end

return{viewportPointToWorld,getOffset}
end
function z.n()









































































































































end
function z.o()
local aa=z.load"a"
local ab=z.load"n"

local ac=aa.New

return function(ad)
local ae={}

ae.Frame=ac("Frame",{
Size=UDim2.fromScale(1,1),
BackgroundTransparency=1,
BackgroundColor3=Color3.fromRGB(255,255,255),
BorderSizePixel=0,
},{

ac("UICorner",{
CornerRadius=UDim.new(0,8),
}),

ac("Frame",{
BackgroundTransparency=1,
Size=UDim2.fromScale(1,1),
Name="Background",
ThemeTag={
BackgroundColor3="AcrylicMain",
},
},{
ac("UICorner",{
CornerRadius=UDim.new(0,8),
}),
}),

ac("Frame",{
BackgroundColor3=Color3.fromRGB(255,255,255),
BackgroundTransparency=1,
Size=UDim2.fromScale(1,1),
},{}),

ac("ImageLabel",{
Image="rbxassetid://9968344105",
ImageTransparency=0.98,
ScaleType=Enum.ScaleType.Tile,
TileSize=UDim2.new(0,128,0,128),
Size=UDim2.fromScale(1,1),
BackgroundTransparency=1,
},{
ac("UICorner",{
CornerRadius=UDim.new(0,8),
}),
}),

ac("ImageLabel",{
Image="rbxassetid://9968344227",
ImageTransparency=0.9,
ScaleType=Enum.ScaleType.Tile,
TileSize=UDim2.new(0,128,0,128),
Size=UDim2.fromScale(1,1),
BackgroundTransparency=1,
ThemeTag={
ImageTransparency="AcrylicNoise",
},
},{
ac("UICorner",{
CornerRadius=UDim.new(0,8),
}),
}),

ac("Frame",{
BackgroundTransparency=1,
Size=UDim2.fromScale(1,1),
ZIndex=2,
},{}),
})

local af

task.wait()
if ad.UseAcrylic then
af=ab()

af.Frame.Parent=ae.Frame
ae.Model=af.Model
ae.AddParent=af.AddParent
ae.SetVisibility=af.SetVisibility
end

return ae,af
end
end
function z.p()
local aa={
AcrylicBlur=z.load"n",

AcrylicPaint=z.load"o",
}

function aa.init()
local ab=Instance.new"DepthOfFieldEffect"
ab.FarIntensity=0
ab.InFocusRadius=0.1
ab.NearIntensity=1

local ac={}

function aa.Enable()
for ad,ae in pairs(ac)do
ae.Enabled=false
end
ab.Parent=nil
end

function aa.Disable()
for ad,ae in pairs(ac)do
ae.Enabled=ae.enabled
end
ab.Parent=nil
end

local function registerDefaults()
local function register(ad)
if ad:IsA"DepthOfFieldEffect"then
ac[ad]={enabled=ad.Enabled}
end
end

for ad,ae in pairs(l:GetChildren())do
register(ae)
end

if h.CurrentCamera then
for ad,ae in pairs(h.CurrentCamera:GetChildren())do
register(ae)
end
end
end

registerDefaults()
aa.Enable()
end

return aa
end
function z.q()
local aa={}

local ab=z.load"a"
local ac=ab.New local ad=
ab.Tween

function aa.new(ae)
local af={
Title=ae.Title or"Dialog",
Content=ae.Content,
Icon=ae.Icon,
IconThemed=ae.IconThemed,
Thumbnail=ae.Thumbnail,
Buttons=ae.Buttons,

IconSize=22,
}

local ag=z.load"k".Init(nil,ae.WindUI.ScreenGui.Popups)
local ah=ag.Create(true)

local ai=200

local aj=430
if af.Thumbnail and af.Thumbnail.Image then
aj=430+(ai/2)
end

ah.UIElements.Main.AutomaticSize="Y"
ah.UIElements.Main.Size=UDim2.new(0,aj,0,0)

local ak

if af.Icon then
ak=ab.Image(af.Icon,af.Title..":"..af.Icon,0,ae.WindUI.Window,"Popup",true,ae.IconThemed)
ak.Size=UDim2.new(0,af.IconSize,0,af.IconSize)
ak.LayoutOrder=-1
end

local al=ac("TextLabel",{
AutomaticSize="Y",
BackgroundTransparency=1,
Text=af.Title,
TextXAlignment="Left",
FontFace=Font.new(ab.Font,Enum.FontWeight.SemiBold),
ThemeTag={
TextColor3="Text",
},
TextSize=20,
TextWrapped=true,
Size=UDim2.new(1,ak and-af.IconSize-14 or 0,0,0),
})

local am=ac("Frame",{
BackgroundTransparency=1,
AutomaticSize="XY",
},{
ac("UIListLayout",{
Padding=UDim.new(0,14),
FillDirection="Horizontal",
VerticalAlignment="Center",
}),
ak,
al,
})

local an=ac("Frame",{
AutomaticSize="Y",
Size=UDim2.new(1,0,0,0),
BackgroundTransparency=1,
},{

am,
})

local ao
if af.Content and af.Content~=""then
ao=ac("TextLabel",{
Size=UDim2.new(1,0,0,0),
AutomaticSize="Y",
FontFace=Font.new(ab.Font,Enum.FontWeight.Medium),
TextXAlignment="Left",
Text=af.Content,
TextSize=18,
TextTransparency=0.2,
ThemeTag={
TextColor3="Text",
},
BackgroundTransparency=1,
RichText=true,
TextWrapped=true,
})
end

local aq=ac("Frame",{
Size=UDim2.new(1,0,0,42),
BackgroundTransparency=1,
},{
ac("UIListLayout",{
Padding=UDim.new(0,9),
FillDirection="Horizontal",
HorizontalAlignment="Right",
}),
})

local ar
if af.Thumbnail and af.Thumbnail.Image then
local as
if af.Thumbnail.Title then
as=ac("TextLabel",{
Text=af.Thumbnail.Title,
ThemeTag={
TextColor3="Text",
},
TextSize=18,
FontFace=Font.new(ab.Font,Enum.FontWeight.Medium),
BackgroundTransparency=1,
AutomaticSize="XY",
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
})
end
ar=ac("ImageLabel",{
Image=af.Thumbnail.Image,
BackgroundTransparency=1,
Size=UDim2.new(0,ai,1,0),
Parent=ah.UIElements.Main,
ScaleType="Crop",
},{
as,
ac("UICorner",{
CornerRadius=UDim.new(0,0),
}),
})
end

ac("Frame",{

Size=UDim2.new(1,ar and-ai or 0,1,0),
Position=UDim2.new(0,ar and ai or 0,0,0),
BackgroundTransparency=1,
Parent=ah.UIElements.Main,
},{
ac("Frame",{

Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
},{
ac("UIListLayout",{
Padding=UDim.new(0,18),
FillDirection="Vertical",
}),
an,
ao,
aq,
ac("UIPadding",{
PaddingTop=UDim.new(0,16),
PaddingLeft=UDim.new(0,16),
PaddingRight=UDim.new(0,16),
PaddingBottom=UDim.new(0,16),
}),
}),
})

local as=z.load"i".New

for at,au in next,af.Buttons do
as(au.Title,au.Icon,au.Callback,au.Variant,aq,ah)
end

ah:Open()

return af
end

return aa
end
function z.r()
return function(aa)
return{
Easter={
Name="Easter",
Accent=Color3.fromHex"#f06fbb",
Dialog=Color3.fromHex"#8c2460",
Outline=Color3.fromHex"#fde8f8",
Text=Color3.fromHex"#fde8f8",
Placeholder=Color3.fromHex"#f0a0d5",
Background=Color3.fromHex"#4a1038",
Button=Color3.fromHex"#f06fbb",
Icon=Color3.fromHex"#f8ccea",
},
LoveLetter={
Name="Love Letter",
Accent=Color3.fromHex"#e2e2d5",
Dialog=Color3.fromHex"#f5f5dc",
Outline=Color3.fromHex"#977171",
Text=Color3.fromHex"#2d2d2d",
Placeholder=Color3.fromHex"#a68a8a",
Background=Color3.fromHex"#ece0d1",
Button=Color3.fromHex"#5d3a3a",
Icon=Color3.fromHex"#8c6b6b",
},
PhantomStorm={
Name="PhantomStorm",
Accent=Color3.fromHex"#7b2fff",
Dialog=Color3.fromHex"#1a0a2e",
Outline=Color3.fromHex"#c084fc",
Text=Color3.fromHex"#f0e6ff",
Placeholder=Color3.fromHex"#a855f7",
Background=Color3.fromHex"#0a0014",
Button=Color3.fromHex"#c026d3",
Icon=Color3.fromHex"#e879f9",
},
Sweetheart={
Name="Sweetheart",
Accent=Color3.fromHex"#ff85a1",
Dialog=Color3.fromHex"#ffc2d1",
Outline=Color3.fromHex"#fb6f92",
Text=Color3.fromHex"#ffe5ec",
Placeholder=Color3.fromHex"#ffb3c1",
Background=Color3.fromHex"#4d0d1d",
Button=Color3.fromHex"#ff5c8a",
Icon=Color3.fromHex"#ffafcc",
},
Valentine={
Name="Valentine",
Accent=Color3.fromHex"#e11d48",
Dialog=Color3.fromHex"#4c0519",
Outline=Color3.fromHex"#ffe4e6",
Text=Color3.fromHex"#fff1f2",
Placeholder=Color3.fromHex"#fb7185",
Background=Color3.fromHex"#1f030b",
Button=Color3.fromHex"#be123c",
Icon=Color3.fromHex"#fda4af",
},
Christmas={
Name="Christmas",
Accent=Color3.fromHex"#2ecc71",
Dialog=Color3.fromHex"#144d12",
Outline=Color3.fromHex"#e74c3c",
Text=Color3.fromHex"#fffaf5",
Placeholder=Color3.fromHex"#c7d9c7",
Background=Color3.fromHex"#1b2e1b",
Button=Color3.fromHex"#e63939",
Icon=Color3.fromHex"#ffdfba",
},

Dark={
Name="Dark",
Accent=Color3.fromHex"#18181b",
Dialog=Color3.fromHex"#161616",
Outline=Color3.fromHex"#FFFFFF",
Text=Color3.fromHex"#FFFFFF",
Placeholder=Color3.fromHex"#7a7a7a",
Background=Color3.fromHex"#101010",
Button=Color3.fromHex"#52525b",
Icon=Color3.fromHex"#a1a1aa",
},
Light={
Name="Light",
Accent=Color3.fromHex"#FFFFFF",
Dialog=Color3.fromHex"#f4f4f5",
Outline=Color3.fromHex"#09090b",
Text=Color3.fromHex"#000000",
Placeholder=Color3.fromHex"#777777",
Background=Color3.fromHex"#e4e4e7",
Button=Color3.fromHex"#18181b",
Icon=Color3.fromHex"#52525b",
},
Red={
Name="Red",
Accent=Color3.fromHex"#991b1b",
Dialog=Color3.fromHex"#450a0a",
Outline=Color3.fromHex"#fecaca",
Text=Color3.fromHex"#fef2f2",
Placeholder=Color3.fromHex"#d95353",
Background=Color3.fromHex"#1c0606",
Button=Color3.fromHex"#dc2626",
Icon=Color3.fromHex"#ef4444",
},
Lavender={
Name="Lavender",
Accent="#b497bd",
Outline="#f3e8ff",
Text="#f3e8ff",
Placeholder="#d8b4ff",
Background="#5d3a6d",
Button="#b497bd",
Icon="#e9d5ff",
},

Indigo={
Name="Indigo",
Accent=Color3.fromHex"#3730a3",
Dialog=Color3.fromHex"#1e1b4b",
Outline=Color3.fromHex"#c7d2fe",
Text=Color3.fromHex"#f1f5f9",
Placeholder=Color3.fromHex"#7078d9",
Background=Color3.fromHex"#0f0a2e",
Button=Color3.fromHex"#4f46e5",
Icon=Color3.fromHex"#6366f1",
},
Violet={
Name="Violet",
Accent=Color3.fromHex"#7c3aed",
Dialog=Color3.fromHex"#3c1361",
Outline=Color3.fromHex"#ddd6fe",
Text=Color3.fromHex"#faf5ff",
Placeholder=Color3.fromHex"#c4b5fd",
Background=Color3.fromHex"#1e0a3e",
Button=Color3.fromHex"#7c3aed",
Icon=Color3.fromHex"#a78bfa",
},
Amber={
Name="Amber",
Accent=Color3.fromHex"#b45309",
Dialog=Color3.fromHex"#451a03",
Outline=Color3.fromHex"#fde68a",
Text=Color3.fromHex"#fffbeb",
Placeholder=Color3.fromHex"#fcd34d",
Background=Color3.fromHex"#1c1003",
Button=Color3.fromHex"#d97706",
Icon=Color3.fromHex"#f59e0b",
},
Emerald={
Name="Emerald",
Accent=Color3.fromHex"#047857",
Dialog=Color3.fromHex"#022c22",
Outline=Color3.fromHex"#a7f3d0",
Text=Color3.fromHex"#ecfdf5",
Placeholder=Color3.fromHex"#3fbf8f",
Background=Color3.fromHex"#011411",
Button=Color3.fromHex"#059669",
Icon=Color3.fromHex"#10b981",
},

Christmas={
Name="Christmas",
Accent=Color3.fromHex"#2ecc71",
Dialog=Color3.fromHex"#144d12",
Outline=Color3.fromHex"#e74c3c",
Text=Color3.fromHex"#fffaf5",
Placeholder=Color3.fromHex"#c7d9c7",
Background=Color3.fromHex"#1b2e1b",
Button=Color3.fromHex"#e63939",
Icon=Color3.fromHex"#ffdfba",
},

Halloween={
Name="Halloween",
Accent=Color3.fromHex"#ff7518",
Dialog=Color3.fromHex"#2e1408",
Outline=Color3.fromHex"#ffb66a",
Text=Color3.fromHex"#fff3e0",
Placeholder=Color3.fromHex"#d88a4a",
Background=Color3.fromHex"#3b180b",
Button=Color3.fromHex"#ff8c33",
Icon=Color3.fromHex"#ffbb88",
},

HalloweenMidnight={
Name="Halloween Midnight",
Accent=Color3.fromHex"#b347ff",
Dialog=Color3.fromHex"#1a0a26",
Outline=Color3.fromHex"#ff7518",
Text=Color3.fromHex"#f3e8ff",
Placeholder=Color3.fromHex"#b080d9",
Background=Color3.fromHex"#0a0214",
Button=Color3.fromHex"#d97706",
Icon=Color3.fromHex"#ffb347",
},

HalloweenNight={
Name="Halloween Night",
Accent=Color3.fromHex"#ff6600",
Dialog=Color3.fromHex"#140a0a",
Outline=Color3.fromHex"#fbbf24",
Text=Color3.fromHex"#fef3c7",
Placeholder=Color3.fromHex"#b45309",
Background=Color3.fromHex"#0a0603",
Button=Color3.fromHex"#ff7518",
Icon=Color3.fromHex"#ff9900",
},

Forest={
Name="Forest",
Accent=Color3.fromHex"#1e5631",
Dialog=Color3.fromHex"#0b2f1a",
Outline=Color3.fromHex"#d4edda",
Text=Color3.fromHex"#d4edda",
Placeholder=Color3.fromHex"#a7d7a7",
Background=Color3.fromHex"#061a0f",
Button=Color3.fromHex"#1e5631",
Icon=Color3.fromHex"#76c893",
},
Ocean={
Name="Ocean",
Accent=Color3.fromHex"#0288d1",
Dialog=Color3.fromHex"#014f86",
Outline=Color3.fromHex"#cce7ff",
Text=Color3.fromHex"#cce7ff",
Placeholder=Color3.fromHex"#80d0ff",
Background=Color3.fromHex"#012a47",
Button=Color3.fromHex"#0288d1",
Icon=Color3.fromHex"#99e0ff",
},
Coral={
Name="Coral",
Accent=Color3.fromHex"#ff6f61",
Dialog=Color3.fromHex"#7a2c27",
Outline=Color3.fromHex"#ffe5e0",
Text=Color3.fromHex"#ffe5e0",
Placeholder=Color3.fromHex"#ff9f91",
Background=Color3.fromHex"#3d1613",
Button=Color3.fromHex"#ff6f61",
Icon=Color3.fromHex"#ffb3ab",
},
Sunset={
Name="Sunset",
Accent=Color3.fromHex"#ff7e5f",
Dialog=Color3.fromHex"#882d17",
Outline=Color3.fromHex"#ffe3de",
Text=Color3.fromHex"#ffe3de",
Placeholder=Color3.fromHex"#ffad99",
Background=Color3.fromHex"#44160b",
Button=Color3.fromHex"#ff7e5f",
Icon=Color3.fromHex"#ffc4b1",
},
Peach={
Name="Peach",
Accent=Color3.fromHex"#ffb380",
Dialog=Color3.fromHex"#7a3e23",
Outline=Color3.fromHex"#fff0e0",
Text=Color3.fromHex"#fff0e0",
Placeholder=Color3.fromHex"#ffc9a3",
Background=Color3.fromHex"#3d1f11",
Button=Color3.fromHex"#ff9966",
Icon=Color3.fromHex"#ffd7b3",
},

Aqua={
Name="Aqua",
Accent=Color3.fromHex"#00bcd4",
Dialog=Color3.fromHex"#004d59",
Outline=Color3.fromHex"#c0f4ff",
Text=Color3.fromHex"#c0f4ff",
Placeholder=Color3.fromHex"#80e5ff",
Background=Color3.fromHex"#002b33",
Button=Color3.fromHex"#00bcd4",
Icon=Color3.fromHex"#9ff7ff",
},
Aurora={
Name="Aurora",
Accent=Color3.fromHex"#8fffc1",
Dialog=Color3.fromHex"#00332d",
Outline=Color3.fromHex"#e0fff9",
Text=Color3.fromHex"#e0fff9",
Placeholder=Color3.fromHex"#b0ffe0",
Background=Color3.fromHex"#001a16",
Button=Color3.fromHex"#8fffc1",
Icon=Color3.fromHex"#b8fff0",
},

NeonBlue={
Name="Neon Blue",
Accent=Color3.fromHex"#33f6ff",
Dialog=Color3.fromHex"#121a33",
Outline=Color3.fromHex"#66faff",
Text=Color3.fromHex"#e6fcff",
Placeholder=Color3.fromHex"#99fdff",
Background=Color3.fromHex"#0a101f",
Button=Color3.fromHex"#1abfff",
Icon=Color3.fromHex"#66e0ff",
},
NeonPink={
Name="Neon Pink",
Accent=Color3.fromHex"#ff33cc",
Dialog=Color3.fromHex"#291133",
Outline=Color3.fromHex"#ff66e0",
Text=Color3.fromHex"#ffe6f9",
Placeholder=Color3.fromHex"#ff99eb",
Background=Color3.fromHex"#14061a",
Button=Color3.fromHex"#ff4dd2",
Icon=Color3.fromHex"#ff80df",
},
NeonGreen={
Name="Neon Green",
Accent=Color3.fromHex"#66ff33",
Dialog=Color3.fromHex"#123312",
Outline=Color3.fromHex"#80ff80",
Text=Color3.fromHex"#ebffeb",
Placeholder=Color3.fromHex"#aaffaa",
Background=Color3.fromHex"#0a1a0f",
Button=Color3.fromHex"#33ff66",
Icon=Color3.fromHex"#80ffaa",
},
NeonYellow={
Name="Neon Yellow",
Accent=Color3.fromHex"#ffff4d",
Dialog=Color3.fromHex"#333300",
Outline=Color3.fromHex"#ffff80",
Text=Color3.fromHex"#ffffe6",
Placeholder=Color3.fromHex"#ffffb3",
Background=Color3.fromHex"#1a1a0a",
Button=Color3.fromHex"#ffeb4d",
Icon=Color3.fromHex"#fff799",
},
Cyberpunk={
Name="Cyberpunk",
Accent=Color3.fromHex"#ff33aa",
Dialog=Color3.fromHex"#261133",
Outline=Color3.fromHex"#ff66ff",
Text=Color3.fromHex"#ffd6ff",
Placeholder=Color3.fromHex"#ff99ff",
Background=Color3.fromHex"#14061a",
Button=Color3.fromHex"#ff4de6",
Icon=Color3.fromHex"#ff80ff",
},
}
end
end
function z.s()
local aa={}

local ab=z.load"a"
local ac=ab.New local ad=
ab.Tween

function aa.New(ae,af,ag,ah)
local ai=10
local aj
if af and af~=""then
aj=ac("ImageLabel",{
Image=ab.Icon(af)[1],
ImageRectSize=ab.Icon(af)[2].ImageRectSize,
ImageRectOffset=ab.Icon(af)[2].ImageRectPosition,
Size=UDim2.new(0,21,0,21),
BackgroundTransparency=1,
ThemeTag={
ImageColor3="Icon",
},
})
end

local ak=ac("TextLabel",{
BackgroundTransparency=1,
TextSize=17,
FontFace=Font.new(ab.Font,Enum.FontWeight.Regular),
Size=UDim2.new(1,aj and-29 or 0,1,0),
TextXAlignment="Left",
ThemeTag={
TextColor3=ah and"Placeholder"or"Text",
},
Text=ae,
})

local al=ac("TextButton",{
Size=UDim2.new(1,0,0,42),
Parent=ag,
BackgroundTransparency=1,
Text="",
},{
ac("Frame",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
},{
ab.NewRoundFrame(ai,"Squircle",{
ThemeTag={
ImageColor3="Accent",
},
Size=UDim2.new(1,0,1,0),
ImageTransparency=0.97,
}),
ab.NewRoundFrame(ai,"SquircleOutline",{
ThemeTag={
ImageColor3="Outline",
},
Size=UDim2.new(1,0,1,0),
ImageTransparency=0.95,
},{
ac("UIGradient",{
Rotation=70,
Color=ColorSequence.new{
ColorSequenceKeypoint.new(0.0,Color3.fromRGB(255,255,255)),
ColorSequenceKeypoint.new(0.5,Color3.fromRGB(255,255,255)),
ColorSequenceKeypoint.new(1.0,Color3.fromRGB(255,255,255)),
},
Transparency=NumberSequence.new{
NumberSequenceKeypoint.new(0.0,0.1),
NumberSequenceKeypoint.new(0.5,1),
NumberSequenceKeypoint.new(1.0,0.1),
},
}),
}),
ab.NewRoundFrame(ai,"Squircle",{
Size=UDim2.new(1,0,1,0),
Name="Frame",
ImageColor3=Color3.new(1,1,1),
ImageTransparency=0.95,
},{
ac("UIPadding",{
PaddingLeft=UDim.new(0,12),
PaddingRight=UDim.new(0,12),
}),
ac("UIListLayout",{
FillDirection="Horizontal",
Padding=UDim.new(0,8),
VerticalAlignment="Center",
HorizontalAlignment="Left",
}),
aj,
ak,
}),
}),
})

return al
end

return aa
end
function z.t()
local aa={}

local ab=f

local ac=z.load"a"
local ad=ac.New local ae=
ac.Tween

function aa.New(af,ag,ah,ai)
local aj=ad("Frame",{
Size=UDim2.new(0,ai,1,0),
BackgroundTransparency=1,
Position=UDim2.new(1,0,0,0),
AnchorPoint=Vector2.new(1,0),
Parent=ag,
ZIndex=999,
Active=true,
})

local ak=ac.NewRoundFrame(ai/2,"Squircle",{
Size=UDim2.new(1,0,0,0),
ImageTransparency=0.85,
ThemeTag={ImageColor3="Text"},
Parent=aj,
})

local al=ad("Frame",{
Size=UDim2.new(1,12,1,12),
Position=UDim2.new(0.5,0,0.5,0),
AnchorPoint=Vector2.new(0.5,0.5),
BackgroundTransparency=1,
Active=true,
ZIndex=999,
Parent=ak,
})

local am=false
local an=0

local function updateSliderSize()
local ao=af
local aq=ao.AbsoluteCanvasSize.Y
local ar=ao.AbsoluteWindowSize.Y

if aq<=ar then
ak.Visible=false
return
end

local as=math.clamp(ar/aq,0.1,1)
ak.Size=UDim2.new(1,0,as,0)
ak.Visible=true
end

local function updateScrollingFramePosition()
local ao=ak.Position.Y.Scale
local aq=af.AbsoluteCanvasSize.Y
local ar=af.AbsoluteWindowSize.Y
local as=math.max(aq-ar,0)

if as<=0 then
return
end

local at=math.max(1-ak.Size.Y.Scale,0)
if at<=0 then
return
end

local au=ao/at

af.CanvasPosition=Vector2.new(af.CanvasPosition.X,au*as)
end

local function updateThumbPosition()
if am then
return
end

local ao=af.CanvasPosition.Y
local aq=af.AbsoluteCanvasSize.Y
local ar=af.AbsoluteWindowSize.Y
local as=math.max(aq-ar,0)

if as<=0 then
ak.Position=UDim2.new(0,0,0,0)
return
end

local at=ao/as
local au=math.max(1-ak.Size.Y.Scale,0)
local av=math.clamp(at*au,0,au)

ak.Position=UDim2.new(0,0,av,0)
end

ac.AddSignal(aj.InputBegan,function(ao)
if
ao.UserInputType==Enum.UserInputType.MouseButton1
or ao.UserInputType==Enum.UserInputType.Touch
then
local aq=ak.AbsolutePosition.Y
local ar=aq+ak.AbsoluteSize.Y

if not(ao.Position.Y>=aq and ao.Position.Y<=ar)then
local as=aj.AbsolutePosition.Y
local at=aj.AbsoluteSize.Y
local au=ak.AbsoluteSize.Y

local av=ao.Position.Y-as-au/2
local aw=at-au

local ax=math.clamp(av/aw,0,1-ak.Size.Y.Scale)

ak.Position=UDim2.new(0,0,ax,0)
updateScrollingFramePosition()
end
end
end)

ac.AddSignal(al.InputBegan,function(ao)
if
ao.UserInputType==Enum.UserInputType.MouseButton1
or ao.UserInputType==Enum.UserInputType.Touch
then
am=true
an=ao.Position.Y-ak.AbsolutePosition.Y

local aq
local ar

aq=ab.InputChanged:Connect(function(as)
if
as.UserInputType==Enum.UserInputType.MouseMovement
or as.UserInputType==Enum.UserInputType.Touch
then
local at=aj.AbsolutePosition.Y
local au=aj.AbsoluteSize.Y
local av=ak.AbsoluteSize.Y

local aw=as.Position.Y-at-an
local ax=au-av

local ay=math.clamp(aw/ax,0,1-ak.Size.Y.Scale)

ak.Position=UDim2.new(0,0,ay,0)
updateScrollingFramePosition()
end
end)

ar=ab.InputEnded:Connect(function(as)
if
as.UserInputType==Enum.UserInputType.MouseButton1
or as.UserInputType==Enum.UserInputType.Touch
then
am=false
if aq then
aq:Disconnect()
end
if ar then
ar:Disconnect()
end
end
end)
end
end)

ac.AddSignal(af:GetPropertyChangedSignal"AbsoluteWindowSize",function()
updateSliderSize()
updateThumbPosition()
end)

ac.AddSignal(af:GetPropertyChangedSignal"AbsoluteCanvasSize",function()
updateSliderSize()
updateThumbPosition()
end)

ac.AddSignal(af:GetPropertyChangedSignal"CanvasPosition",function()
if not am then
updateThumbPosition()
end
end)

updateSliderSize()
updateThumbPosition()

return aj
end

return aa
end
function z.u()
local aa={}

local ab=z.load"a"
local ac=ab.New
local ad=ab.Tween

local function Color3ToHSB(ae)
local af,ag,ah=ae.R,ae.G,ae.B
local ai=math.max(af,ag,ah)
local aj=math.min(af,ag,ah)
local ak=ai-aj

local al=0
if ak~=0 then
if ai==af then
al=(ag-ah)/ak%6
elseif ai==ag then
al=(ah-af)/ak+2
else
al=(af-ag)/ak+4
end
al=al*60
else
al=0
end

local am=(ai==0)and 0 or(ak/ai)
local an=ai

return{
h=math.floor(al+0.5),
s=am,
b=an,
}
end

local function GetPerceivedBrightness(ae)
local af=ae.R
local ag=ae.G
local ah=ae.B
return 0.299*af+0.587*ag+0.114*ah
end

local function GetTextColorForHSB(ae)
local af=Color3ToHSB(ae)local
ag, ah, ai=af.h, af.s, af.b
if GetPerceivedBrightness(ae)>0.5 then
return Color3.fromHSV(ag/360,0,0.05)
else
return Color3.fromHSV(ag/360,0,0.98)
end
end

local function GetAverageColor(ae)
local af,ag,ah=0,0,0
local ai=ae.Color.Keypoints
for aj,ak in ipairs(ai)do
af=af+ak.Value.R
ag=ag+ak.Value.G
ah=ah+ak.Value.B
end
local aj=#ai
return Color3.new(af/aj,ag/aj,ah/aj)
end

function aa.New(ae,af,ag)
local ah={
Title=af.Title or"Tag",
Color=af.Color or Color3.fromHex"#315dff",
Radius=af.Radius or 999,

TagFrame=nil,
Height=26,
Padding=10,
TextSize=14,
}

local ai=ac("TextLabel",{
BackgroundTransparency=1,
AutomaticSize="XY",
TextSize=ah.TextSize,
FontFace=Font.new(ab.Font,Enum.FontWeight.SemiBold),
Text=ah.Title,
TextColor3=typeof(ah.Color)=="Color3"and GetTextColorForHSB(ah.Color)or nil,
})

local aj

if typeof(ah.Color)=="table"then
aj=ac"UIGradient"
for ak,al in next,ah.Color do
aj[ak]=al
end

ai.TextColor3=GetTextColorForHSB(GetAverageColor(aj))
end

local ak=ab.NewRoundFrame(ah.Radius,"Squircle",{
AutomaticSize="X",
Size=UDim2.new(0,0,0,ah.Height),
Parent=ag,
ImageColor3=typeof(ah.Color)=="Color3"and ah.Color or Color3.new(1,1,1),
},{
aj,
ac("UIPadding",{
PaddingLeft=UDim.new(0,ah.Padding),
PaddingRight=UDim.new(0,ah.Padding),
}),
ai,
ac("UIListLayout",{
FillDirection="Horizontal",
VerticalAlignment="Center",
}),
})

function ah.SetTitle(al,am)
ah.Title=am
ai.Text=am
end

function ah.SetColor(al,am)
ah.Color=am
if typeof(am)=="table"then
local an=GetAverageColor(am)
ad(ai,0.06,{TextColor3=GetTextColorForHSB(an)}):Play()
local ao=ak:FindFirstChildOfClass"UIGradient"or ac("UIGradient",{Parent=ak})
for aq,ar in next,am do
ao[aq]=ar
end
ad(ak,0.06,{ImageColor3=Color3.new(1,1,1)}):Play()
else
if aj then
aj:Destroy()
end
ad(ai,0.06,{TextColor3=GetTextColorForHSB(am)}):Play()
ad(ak,0.06,{ImageColor3=am}):Play()
end
end

return ah
end

return aa
end
function z.v()
local aa=game:GetService"HttpService"

local ab

local ac
ac={

Folder=nil,
Path=nil,
Configs={},
Parser={
Colorpicker={
Save=function(ad)
return{
__type=ad.__type,
value=ad.Default:ToHex(),
transparency=ad.Transparency or nil,
}
end,
Load=function(ad,ae)
if ad then
ad:Update(Color3.fromHex(ae.value),ae.transparency or nil)
end
end,
},
Dropdown={
Save=function(ad)
return{
__type=ad.__type,
value=ad.Value,
}
end,
Load=function(ad,ae)
if ad then
ad:Select(ae.value)
end
end,
},
Input={
Save=function(ad)
return{
__type=ad.__type,
value=ad.Value,
}
end,
Load=function(ad,ae)
if ad then
ad:Set(ae.value)
end
end,
},
Keybind={
Save=function(ad)
return{
__type=ad.__type,
value=ad.Value,
}
end,
Load=function(ad,ae)
if ad then
ad:Set(ae.value)
end
end,
},
Slider={
Save=function(ad)
return{
__type=ad.__type,
value=ad.Value.Default,
}
end,
Load=function(ad,ae)
if ad then
ad:Set(ae.value)
end
end,
},
Toggle={
Save=function(ad)
return{
__type=ad.__type,
value=ad.Value,
}
end,
Load=function(ad,ae)
if ad then
ad:Set(ae.value)
end
end,
},
},
}

function ac.Init(ad,ae)
if not ae.Folder then
warn"[ WindUI.ConfigManager ] Window.Folder is not specified."
return false
end

ab=ae
ac.Folder=ab.Folder
ac.Path="WindUI/"..tostring(ac.Folder).."/config/"

if not isfolder("WindUI/"..ac.Folder)then
makefolder("WindUI/"..ac.Folder)
if not isfolder("WindUI/"..ac.Folder.."/config/")then
makefolder("WindUI/"..ac.Folder.."/config/")
end
end

local af=ac:AllConfigs()

for ag,ah in next,af do
if isfile and readfile and isfile(ah..".json")then
ac.Configs[ah]=readfile(ah..".json")
end
end

return ac
end

function ac.CreateConfig(ad,ae)
local af={
Path=ac.Path..ae..".json",
Elements={},
CustomData={},
Version=1.1,
}

if not ae then
return false,"No config file is selected"
end

function af.Register(ag,ah,ai)
af.Elements[ah]=ai
end

function af.Set(ag,ah,ai)
af.CustomData[ah]=ai
end

function af.Get(ag,ah)
return af.CustomData[ah]
end

function af.Save(ag)
local ah={
__version=af.Version,
__elements={},
__custom=af.CustomData,
}

for ai,aj in next,af.Elements do
if ac.Parser[aj.__type]then
ah.__elements[tostring(ai)]=ac.Parser[aj.__type].Save(aj)
end
end

local ai=aa:JSONEncode(ah)
if writefile then
writefile(af.Path,ai)
end

return ah
end

function af.Load(ag)
if isfile and not isfile(af.Path)then
return false,"Config file does not exist"
end

local ah,ai=pcall(function()
local ah=readfile
or function()
warn"[ WindUI.ConfigManager ] The config system doesn't work in the studio."
return nil
end
return aa:JSONDecode(ah(af.Path))
end)

if not ah then
return false,"Failed to parse config file"
end

if not ai.__version then
local aj={
__version=af.Version,
__elements=ai,
__custom={},
}
ai=aj
end

for aj,ak in next,(ai.__elements or{})do
if af.Elements[aj]and ac.Parser[ak.__type]then
task.spawn(function()
ac.Parser[ak.__type].Load(af.Elements[aj],ak)
end)
end
end

af.CustomData=ai.__custom or{}

return af.CustomData
end

function af.GetData(ag)
return{
elements=af.Elements,
custom=af.CustomData,
}
end

ac.Configs[ae]=af
return af
end

function ac.AllConfigs(ad)
if not listfiles then
return{}
end

local ae={}
if not isfolder(ac.Path)then
makefolder(ac.Path)
return ae
end

for af,ag in next,listfiles(ac.Path)do
local ah=ag:match"([^\\/]+)%.json$"
if ah then
table.insert(ae,ah)
end
end

return ae
end

function ac.GetConfig(ad,ae)
return ac.Configs[ae]
end

return ac
end
function z.w()
local aa={}

local ab=z.load"a"
local ac=ab.New
local ad=ab.Tween

function aa.New(ae)
local af={
Button=nil,
}

local ag

local ah=ac("TextLabel",{
Text=ae.Title,
TextSize=17,
FontFace=Font.new(ab.Font,Enum.FontWeight.Medium),
BackgroundTransparency=1,
AutomaticSize="XY",
})

local ai=ac("Frame",{
Size=UDim2.new(0,36,0,36),
BackgroundTransparency=1,
Name="Drag",
},{
ac("ImageLabel",{
Image=ab.Icon"move"[1],
ImageRectOffset=ab.Icon"move"[2].ImageRectPosition,
ImageRectSize=ab.Icon"move"[2].ImageRectSize,
Size=UDim2.new(0,18,0,18),
BackgroundTransparency=1,
Position=UDim2.new(0.5,0,0.5,0),
AnchorPoint=Vector2.new(0.5,0.5),
ThemeTag={
ImageColor3="Icon",
},
ImageTransparency=0.3,
}),
})
local aj=ac("Frame",{
Size=UDim2.new(0,1,1,0),
Position=UDim2.new(0,36,0.5,0),
AnchorPoint=Vector2.new(0,0.5),
BackgroundColor3=Color3.new(1,1,1),
BackgroundTransparency=0.9,
})

local ak=ac("Frame",{
Size=UDim2.new(0,0,0,0),
Position=UDim2.new(0.5,0,0,28),
AnchorPoint=Vector2.new(0.5,0.5),
Parent=ae.Parent,
BackgroundTransparency=1,
Active=true,
Visible=false,
})
local al=ac("TextButton",{
Size=UDim2.new(0,0,0,44),
AutomaticSize="X",
Parent=ak,
Active=false,
BackgroundTransparency=0.25,
ZIndex=99,
BackgroundColor3=Color3.new(0,0,0),
},{

ac("UICorner",{
CornerRadius=UDim.new(1,0),
}),
ac("UIStroke",{
Thickness=1,
ApplyStrokeMode="Border",
Color=Color3.new(1,1,1),
Transparency=0,
},{
ac("UIGradient",{
Color=ColorSequence.new(Color3.fromHex"40c9ff",Color3.fromHex"e81cff"),
}),
}),
ai,
aj,

ac("UIListLayout",{
Padding=UDim.new(0,4),
FillDirection="Horizontal",
VerticalAlignment="Center",
}),

ac("TextButton",{
AutomaticSize="XY",
Active=true,
BackgroundTransparency=1,
Size=UDim2.new(0,0,0,36),

BackgroundColor3=Color3.new(1,1,1),
},{
ac("UICorner",{
CornerRadius=UDim.new(1,-4),
}),
ag,
ac("UIListLayout",{
Padding=UDim.new(0,ae.UIPadding),
FillDirection="Horizontal",
VerticalAlignment="Center",
}),
ah,
ac("UIPadding",{
PaddingLeft=UDim.new(0,11),
PaddingRight=UDim.new(0,11),
}),
}),
ac("UIPadding",{
PaddingLeft=UDim.new(0,4),
PaddingRight=UDim.new(0,4),
}),
})

af.Button=al

function af.SetIcon(am,an)
if ag then
ag:Destroy()
end
if an then
ag=ab.Image(an,ae.Title,0,ae.Folder,"OpenButton",true,ae.IconThemed)
ag.Size=UDim2.new(0,22,0,22)
ag.LayoutOrder=-1
ag.Parent=af.Button.TextButton
end
end

if ae.Icon then
af:SetIcon(ae.Icon)
end

ab.AddSignal(al:GetPropertyChangedSignal"AbsoluteSize",function()
ak.Size=UDim2.new(0,al.AbsoluteSize.X,0,al.AbsoluteSize.Y)
end)

ab.AddSignal(al.TextButton.MouseEnter,function()
ad(al.TextButton,0.1,{BackgroundTransparency=0.93}):Play()
end)
ab.AddSignal(al.TextButton.MouseLeave,function()
ad(al.TextButton,0.1,{BackgroundTransparency=1}):Play()
end)

local am=ab.Drag(ak)

function af.Visible(an,ao)
ak.Visible=ao
end

function af.Edit(an,ao)
local aq={
Title=ao.Title,
Icon=ao.Icon,
Enabled=ao.Enabled,
Position=ao.Position,
OnlyIcon=ao.OnlyIcon or false,
Draggable=ao.Draggable,
OnlyMobile=ao.OnlyMobile,
CornerRadius=ao.CornerRadius or UDim.new(1,0),
StrokeThickness=ao.StrokeThickness or 2,
Color=ao.Color or ColorSequence.new(Color3.fromHex"40c9ff",Color3.fromHex"e81cff"),
}

if aq.Enabled==false then
ae.IsOpenButtonEnabled=false
end

if aq.OnlyMobile~=false then
aq.OnlyMobile=true
else
ae.IsPC=false
end

if aq.Draggable==false and ai and aj then
ai.Visible=aq.Draggable
aj.Visible=aq.Draggable

if am then
am:Set(aq.Draggable)
end
end

if aq.Position and ak then
ak.Position=aq.Position
end

if aq.OnlyIcon and ah then
ah.Visible=false
al.TextButton.UIPadding.PaddingLeft=UDim.new(0,7)
al.TextButton.UIPadding.PaddingRight=UDim.new(0,7)
end

if ah then
if aq.Title then
ah.Text=aq.Title
ab:ChangeTranslationKey(ah,aq.Title)
elseif aq.Title==nil then
end
end

if aq.Icon then
af:SetIcon(aq.Icon)
end

al.UIStroke.UIGradient.Color=aq.Color
if Glow then
Glow.UIGradient.Color=aq.Color
end

al.UICorner.CornerRadius=aq.CornerRadius
al.TextButton.UICorner.CornerRadius=UDim.new(aq.CornerRadius.Scale,aq.CornerRadius.Offset-4)
al.UIStroke.Thickness=aq.StrokeThickness
end

return af
end

return aa
end
function z.x()
local aa={}

local ab=z.load"a"
local ac=ab.New
local ad=ab.Tween

function aa.New(ae,af)
local ag={
Container=nil,
ToolTipSize=16,
}

local ah=ac("TextLabel",{
AutomaticSize="XY",
TextWrapped=true,
BackgroundTransparency=1,
FontFace=Font.new(ab.Font,Enum.FontWeight.Medium),
Text=ae,
TextSize=17,
TextTransparency=1,
ThemeTag={
TextColor3="Text",
},
})

local ai=ac("UIScale",{
Scale=0.9,
})

local aj=ac("Frame",{
AnchorPoint=Vector2.new(0.5,0),
AutomaticSize="XY",
BackgroundTransparency=1,
Parent=af,

Visible=false,
},{
ac("UISizeConstraint",{
MaxSize=Vector2.new(400,math.huge),
}),
ac("Frame",{
AutomaticSize="XY",
BackgroundTransparency=1,
LayoutOrder=99,
Visible=false,
},{
ac("ImageLabel",{
Size=UDim2.new(0,ag.ToolTipSize,0,ag.ToolTipSize/2),
BackgroundTransparency=1,
Rotation=180,
Image="rbxassetid://89524607682719",
ThemeTag={
ImageColor3="Accent",
},
},{
ac("ImageLabel",{
Size=UDim2.new(0,ag.ToolTipSize,0,ag.ToolTipSize/2),
BackgroundTransparency=1,
LayoutOrder=99,
ImageTransparency=0.9,
Image="rbxassetid://89524607682719",
ThemeTag={
ImageColor3="Text",
},
}),
}),
}),
ab.NewRoundFrame(14,"Squircle",{
AutomaticSize="XY",
ThemeTag={
ImageColor3="Accent",
},
ImageTransparency=1,
Name="Background",
},{

ac("Frame",{
ThemeTag={
BackgroundColor3="Text",
},
AutomaticSize="XY",
BackgroundTransparency=1,
},{
ac("UICorner",{
CornerRadius=UDim.new(0,16),
}),
ac("UIListLayout",{
Padding=UDim.new(0,12),
FillDirection="Horizontal",
VerticalAlignment="Center",
}),

ah,
ac("UIPadding",{
PaddingTop=UDim.new(0,12),
PaddingLeft=UDim.new(0,12),
PaddingRight=UDim.new(0,12),
PaddingBottom=UDim.new(0,12),
}),
}),
}),
ai,
ac("UIListLayout",{
Padding=UDim.new(0,0),
FillDirection="Vertical",
VerticalAlignment="Center",
HorizontalAlignment="Center",
}),
})
ag.Container=aj

function ag.Open(ak)
aj.Visible=true

ad(aj.Background,0.2,{ImageTransparency=0},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
ad(ah,0.2,{TextTransparency=0},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
ad(ai,0.18,{Scale=1},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end

function ag.Close(ak)
ad(aj.Background,0.3,{ImageTransparency=1},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
ad(ah,0.3,{TextTransparency=1},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
ad(ai,0.35,{Scale=0.9},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()

task.wait(0.35)

aj.Visible=false
aj:Destroy()
end

return ag
end

return aa
end
function z.y()
local aa=z.load"a"
local ab=aa.New
local ac=aa.NewRoundFrame
local ad=aa.Tween

local function Color3ToHSB(ae)
local af,ag,ah=ae.R,ae.G,ae.B
local ai=math.max(af,ag,ah)
local aj=math.min(af,ag,ah)
local ak=ai-aj

local al=0
if ak~=0 then
if ai==af then
al=(ag-ah)/ak%6
elseif ai==ag then
al=(ah-af)/ak+2
else
al=(af-ag)/ak+4
end
al=al*60
else
al=0
end

local am=(ai==0)and 0 or(ak/ai)
local an=ai

return{
h=math.floor(al+0.5),
s=am,
b=an,
}
end

local function GetPerceivedBrightness(ae)
local af=ae.R
local ag=ae.G
local ah=ae.B
return 0.299*af+0.587*ag+0.114*ah
end

local function GetTextColorForHSB(ae)
local af=Color3ToHSB(ae)local
ag, ah, ai=af.h, af.s, af.b
if GetPerceivedBrightness(ae)>0.5 then
return Color3.fromHSV(ag/360,0,0.05)
else
return Color3.fromHSV(ag/360,0,0.98)
end
end

local function getElementPosition(ae,af)
if type(af)~="number"or af~=math.floor(af)then
return nil,1
end

local ag=#ae

if ag==0 or af<1 or af>ag then
return nil,2
end

local function isDelimiter(ah)
if ah==nil then
return true
end
local ai=ah.__type
return ai=="Divider"or ai=="Space"or ai=="Section"or ai=="Code"
end

if isDelimiter(ae[af])then
return nil,3
end

local function calculate(ah,ai)
if ai==1 then
return"Squircle"
end
if ah==1 then
return"Squircle-TL-TR"
end
if ah==ai then
return"Squircle-BL-BR"
end
return"Square"
end

local ah=1
local ai=0

for aj=1,ag do
local ak=ae[aj]
if isDelimiter(ak)then
if af>=ah and af<=aj-1 then
local al=af-ah+1
return calculate(al,ai)
end
ah=aj+1
ai=0
else
ai=ai+1
end
end

if af>=ah and af<=ag then
local aj=af-ah+1
return calculate(aj,ai)
end

return nil,4
end

return function(ae)
local af={
Title=ae.Title,
Desc=ae.Desc or nil,
Hover=ae.Hover,
Thumbnail=ae.Thumbnail,
ThumbnailSize=ae.ThumbnailSize or 80,
Image=ae.Image,
IconThemed=ae.IconThemed or false,
ImageSize=ae.ImageSize or 30,
Color=ae.Color,
Scalable=ae.Scalable,
Parent=ae.Parent,
Justify=ae.Justify or"Between",
UIPadding=ae.Window.ElementConfig.UIPadding,
UICorner=ae.Window.ElementConfig.UICorner,
UIElements={},
LockText=ae.LockText or"Locked",

Index=ae.Index,
}

local ag=af.ImageSize
local ah=af.ThumbnailSize
local ai=true

local aj=0

local ak
local al
if af.Thumbnail then
ak=aa.Image(
af.Thumbnail,
af.Title,
af.UICorner-3,
ae.Window.Folder,
"Thumbnail",
false,
af.IconThemed
)
ak.Size=UDim2.new(1,0,0,ah)
end
if af.Image then
al=aa.Image(
af.Image,
af.Title,
af.UICorner-3,
ae.Window.Folder,
"Image",
not af.Color and true or false
)
if typeof(af.Color)=="string"then
al.ImageLabel.ImageColor3=GetTextColorForHSB(Color3.fromHex(aa.Colors[af.Color]))
elseif typeof(af.Color)=="Color3"then
al.ImageLabel.ImageColor3=GetTextColorForHSB(af.Color)
end

al.Size=UDim2.new(0,ag,0,ag)

aj=ag
end

local function CreateText(am,an)
local ao=typeof(af.Color)=="string"and GetTextColorForHSB(Color3.fromHex(aa.Colors[af.Color]))
or typeof(af.Color)=="Color3"and GetTextColorForHSB(af.Color)

return ab("TextLabel",{
BackgroundTransparency=1,
Text=am or"",
TextSize=an=="Desc"and 15 or 17,
TextXAlignment="Left",
ThemeTag={
TextColor3=not af.Color and"Text"or nil,
},
TextColor3=af.Color and ao or nil,
TextTransparency=an=="Desc"and 0.3 or 0,
TextWrapped=true,
Size=UDim2.new(af.Justify=="Between"and 1 or 0,0,0,0),
AutomaticSize=af.Justify=="Between"and"Y"or"XY",
FontFace=Font.new(aa.Font,an=="Desc"and Enum.FontWeight.Medium or Enum.FontWeight.SemiBold),
})
end

local am=CreateText(af.Title,"Title")
local an=CreateText(af.Desc,"Desc")
if not af.Desc or af.Desc==""then
an.Visible=false
end

af.UIElements.Container=ab("Frame",{
Size=UDim2.new(1,0,1,0),
AutomaticSize="Y",
BackgroundTransparency=1,
},{
ab("UIListLayout",{
Padding=UDim.new(0,af.UIPadding),
FillDirection="Vertical",
VerticalAlignment=ae.Window.NewElements and"Top"or"Center",
HorizontalAlignment=af.Justify=="Between"and"Left"or"Center",
}),
ak,
ab("Frame",{
Size=UDim2.new(
af.Justify=="Between"and 1 or 0,
af.Justify=="Between"and-ae.TextOffset or 0,
0,
0
),
AutomaticSize=af.Justify=="Between"and"Y"or"XY",
BackgroundTransparency=1,
Name="TitleFrame",
},{
ab("UIListLayout",{
Padding=UDim.new(0,af.UIPadding),
FillDirection="Horizontal",
VerticalAlignment=ae.Window.NewElements and(af.Justify=="Between"and"Top"or"Center")
or"Center",
HorizontalAlignment=af.Justify~="Between"and af.Justify or"Center",
}),
al,
ab("Frame",{
BackgroundTransparency=1,
AutomaticSize=af.Justify=="Between"and"Y"or"XY",
Size=UDim2.new(
af.Justify=="Between"and 1 or 0,
af.Justify=="Between"and(al and-aj-af.UIPadding or-aj)or 0,
1,
0
),
Name="TitleFrame",
},{
ab("UIPadding",{
PaddingTop=UDim.new(0,ae.Window.NewElements and af.UIPadding/2 or 0),
PaddingLeft=UDim.new(0,ae.Window.NewElements and af.UIPadding/2 or 0),
PaddingRight=UDim.new(0,ae.Window.NewElements and af.UIPadding/2 or 0),
PaddingBottom=UDim.new(0,ae.Window.NewElements and af.UIPadding/2 or 0),
}),
ab("UIListLayout",{
Padding=UDim.new(0,6),
FillDirection="Vertical",
VerticalAlignment="Center",
HorizontalAlignment="Left",
}),
am,
an,
}),
}),
})

local ao=aa.Image("lock","lock",0,ae.Window.Folder,"Lock",false)
ao.Size=UDim2.new(0,20,0,20)
ao.ImageLabel.ImageColor3=Color3.new(1,1,1)
ao.ImageLabel.ImageTransparency=0.4

local aq=ab("TextLabel",{
Text=af.LockText,
TextSize=18,
FontFace=Font.new(aa.Font,Enum.FontWeight.Medium),
AutomaticSize="XY",
BackgroundTransparency=1,
TextColor3=Color3.new(1,1,1),
TextTransparency=0.05,
})

local ar=ab("Frame",{
Size=UDim2.new(1,af.UIPadding*2,1,af.UIPadding*2),
BackgroundTransparency=1,
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
ZIndex=9999999,
})

local as,at=ac(af.UICorner,"Squircle",{
Size=UDim2.new(1,0,1,0),
ImageTransparency=0.25,
ImageColor3=Color3.new(0,0,0),
Visible=false,
Active=false,
Parent=ar,
},{
ab("UIListLayout",{
FillDirection="Horizontal",
VerticalAlignment="Center",
HorizontalAlignment="Center",
Padding=UDim.new(0,8),
}),
ao,
aq,
},nil,true)

local au,av=ac(af.UICorner,"Squircle-Outline",{
Size=UDim2.new(1,0,1,0),
ImageTransparency=1,
Active=false,
ThemeTag={
ImageColor3="Text",
},
Parent=ar,
},{
ab("UIListLayout",{
FillDirection="Horizontal",
VerticalAlignment="Center",
HorizontalAlignment="Center",
Padding=UDim.new(0,8),
}),
},nil,true)

local aw,ax=ac(af.UICorner,"Squircle",{
Size=UDim2.new(1,0,1,0),
ImageTransparency=1,
Active=false,
ThemeTag={
ImageColor3="Text",
},
Parent=ar,
},{
ab("UIListLayout",{
FillDirection="Horizontal",
VerticalAlignment="Center",
HorizontalAlignment="Center",
Padding=UDim.new(0,8),
}),
},nil,true)

local ay,az=ac(af.UICorner,"Squircle",{
Size=UDim2.new(1,0,0,0),
AutomaticSize="Y",
ImageTransparency=af.Color and 0.05 or 0.93,

Parent=ae.Parent,
ThemeTag={
ImageColor3=not af.Color and"Text"or nil,
},
ImageColor3=af.Color
and(typeof(af.Color)=="string"and Color3.fromHex(aa.Colors[af.Color])or typeof(af.Color)=="Color3"and af.Color)
or nil,
},{
af.UIElements.Container,
ar,
ab("UIPadding",{
PaddingTop=UDim.new(0,af.UIPadding),
PaddingLeft=UDim.new(0,af.UIPadding),
PaddingRight=UDim.new(0,af.UIPadding),
PaddingBottom=UDim.new(0,af.UIPadding),
}),
},true,true)

af.UIElements.Main=ay
af.UIElements.Locked=as

if af.Hover then
aa.AddSignal(ay.MouseEnter,function()
if ai then
ad(ay,0.05,{ImageTransparency=af.Color and 0.15 or 0.9}):Play()
end
end)
aa.AddSignal(ay.InputEnded,function()
if ai then
ad(ay,0.05,{ImageTransparency=af.Color and 0.05 or 0.93}):Play()
end
end)
end

function af.SetTitle(aA,aB)
af.Title=aB
am.Text=aB
end

function af.SetDesc(aA,aB)
af.Desc=aB
an.Text=aB or""
if not aB then
an.Visible=false
elseif not an.Visible then
an.Visible=true
end
end

function af.Colorize(aA,aB,aC)
if af.Color then
aB[aC]=typeof(af.Color)=="string"and GetTextColorForHSB(Color3.fromHex(aa.Colors[af.Color]))
or typeof(af.Color)=="Color3"and GetTextColorForHSB(af.Color)
or nil
end
end

if ae.ElementTable then
aa.AddSignal(am:GetPropertyChangedSignal"Text",function()
if af.Title~=am.Text then
af:SetTitle(am.Text)
ae.ElementTable.Title=am.Text
end
end)
aa.AddSignal(an:GetPropertyChangedSignal"Text",function()
if af.Desc~=an.Text then
af:SetDesc(an.Text)
ae.ElementTable.Desc=an.Text
end
end)
end

function af.SetThumbnail(aA,aB,aC)
af.Thumbnail=aB
if aC then
af.ThumbnailSize=aC
ah=aC
end

if ak then
if aB then
ak:Destroy()
ak=
aa.Image(aB,af.Title,af.UICorner-3,ae.Window.Folder,"Thumbnail",false,af.IconThemed)
ak.Size=UDim2.new(1,0,0,ah)
ak.Parent=af.UIElements.Container
local aD=af.UIElements.Container:FindFirstChild"UIListLayout"
if aD then
ak.LayoutOrder=-1
end
else
ak.Visible=false
end
else
if aB then
ak=
aa.Image(aB,af.Title,af.UICorner-3,ae.Window.Folder,"Thumbnail",false,af.IconThemed)
ak.Size=UDim2.new(1,0,0,ah)
ak.Parent=af.UIElements.Container
local aD=af.UIElements.Container:FindFirstChild"UIListLayout"
if aD then
ak.LayoutOrder=-1
end
end
end
end

function af.SetImage(aA,aB,aC,aD,aE)
af.Image=aB
if aC then
af.ImageSize=aC
ag=aC
end
if aD~=nil then
af.Color=aD
end
if aE~=nil then
af.IconThemed=aE
end

if al then
if aB then
al.Size=UDim2.new(0,ag,0,ag)
aa.UpdateImage(al,aB,af.Title)

if typeof(af.Color)=="string"then
al.ImageLabel.ImageColor3=GetTextColorForHSB(Color3.fromHex(aa.Colors[af.Color]))
elseif typeof(af.Color)=="Color3"then
al.ImageLabel.ImageColor3=GetTextColorForHSB(af.Color)
elseif not af.Color then
al.ImageLabel.ImageColor3=Color3.new(1,1,1)
end

al.Visible=true
aj=ag
else
al.Visible=false
aj=0
end
else
if aB then
al=aa.Image(
aB,
af.Title,
af.UICorner-3,
ae.Window.Folder,
"Image",
not af.Color and true or false
)

if typeof(af.Color)=="string"then
al.ImageLabel.ImageColor3=GetTextColorForHSB(Color3.fromHex(aa.Colors[af.Color]))
elseif typeof(af.Color)=="Color3"then
al.ImageLabel.ImageColor3=GetTextColorForHSB(af.Color)
end

al.Size=UDim2.new(0,ag,0,ag)
aj=ag

local aF=af.UIElements.Container:FindFirstChild"Frame"
if aF then
al.Parent=aF
local aG=aF:FindFirstChild"UIListLayout"
if aG then
al.LayoutOrder=0
end
end
end
end
end

function af.Destroy(aA)
ay:Destroy()
end

function af.Lock(aA)
ai=false
as.Active=true
as.Visible=true
end

function af.Unlock(aA)
ai=true
as.Active=false
as.Visible=false
end

function af.Highlight(aA)
local aB=ab("UIGradient",{
Color=ColorSequence.new{
ColorSequenceKeypoint.new(0,Color3.new(1,1,1)),
ColorSequenceKeypoint.new(0.5,Color3.new(1,1,1)),
ColorSequenceKeypoint.new(1,Color3.new(1,1,1)),
},
Transparency=NumberSequence.new{
NumberSequenceKeypoint.new(0,1),
NumberSequenceKeypoint.new(0.1,0.9),
NumberSequenceKeypoint.new(0.5,0.3),
NumberSequenceKeypoint.new(0.9,0.9),
NumberSequenceKeypoint.new(1,1),
},
Rotation=0,
Offset=Vector2.new(-1,0),
Parent=au,
})

local aC=ab("UIGradient",{
Color=ColorSequence.new{
ColorSequenceKeypoint.new(0,Color3.new(1,1,1)),
ColorSequenceKeypoint.new(0.5,Color3.new(1,1,1)),
ColorSequenceKeypoint.new(1,Color3.new(1,1,1)),
},
Transparency=NumberSequence.new{
NumberSequenceKeypoint.new(0,1),
NumberSequenceKeypoint.new(0.15,0.8),
NumberSequenceKeypoint.new(0.5,0.1),
NumberSequenceKeypoint.new(0.85,0.8),
NumberSequenceKeypoint.new(1,1),
},
Rotation=0,
Offset=Vector2.new(-1,0),
Parent=aw,
})

au.ImageTransparency=0.25
aw.ImageTransparency=0.88

ad(aB,0.75,{
Offset=Vector2.new(1,0),
}):Play()

ad(aC,0.75,{
Offset=Vector2.new(1,0),
}):Play()

task.spawn(function()
task.wait(0.75)
au.ImageTransparency=1
aw.ImageTransparency=1
aB:Destroy()
aC:Destroy()
end)
end

function af.UpdateShape(aA)
if ae.Window.NewElements then
local aB=getElementPosition(aA.Elements,af.Index)
if aB and ay then
az:SetType(aB)
at:SetType(aB)
ax:SetType(aB)
av:SetType(aB.."-Outline")
end
end
end

return af
end
end
function z.z()
local aa=z.load"a"
local ab=aa.New

local ac={}

local ad=z.load"i".New

function ac.New(ae,af)
af.Hover=false
af.TextOffset=0
af.IsButtons=af.Buttons and#af.Buttons>0 and true or false

local ag={
__type="Paragraph",
Title=af.Title or"Paragraph",
Desc=af.Desc or nil,

Locked=af.Locked or false,
}
local ah=z.load"y"(af)

ag.ParagraphFrame=ah
if af.Buttons and#af.Buttons>0 then
local ai=ab("Frame",{
Size=UDim2.new(1,0,0,38),
BackgroundTransparency=1,
AutomaticSize="Y",
Parent=ah.UIElements.Container,
},{
ab("UIListLayout",{
Padding=UDim.new(0,10),
FillDirection="Vertical",
}),
})

for aj,ak in next,af.Buttons do
local al=ad(ak.Title,ak.Icon,ak.Callback,"White",ai)
al.Size=UDim2.new(1,0,0,38)
end
end

return ag.__type,ag
end

return ac
end
function z.A()
local aa=z.load"a"local ab=
aa.New

local ac={}

function ac.New(ad,ae)
local af={
__type="Button",
Title=ae.Title or"Button",
Desc=ae.Desc or nil,
LockText=ae.LockText or nil,
Icon=ae.Icon or"mouse-pointer-click",
IconThemed=ae.IconThemed or false,
Color=ae.Color,
Justify=ae.Justify or"Between",
IconAlign=ae.IconAlign or"Right",
Locked=ae.Locked or false,
Callback=ae.Callback or function()end,
UIElements={},
}

local ag=true

af.ButtonFrame=z.load"y"{
Title=af.Title,
Desc=af.Desc,
LockText=af.LockText,
Parent=ae.Parent,

Window=ae.Window,
Color=af.Color,
Justify=af.Justify,
TextOffset=20,
Hover=true,
Scalable=true,
Tab=ae.Tab,
Index=ae.Index,
ElementTable=af,
}

af.UIElements.ButtonIcon=
aa.Image(af.Icon,af.Icon,0,ae.Window.Folder,"Button",not af.Color and true or nil,af.IconThemed)

af.UIElements.ButtonIcon.Size=UDim2.new(0,20,0,20)
af.UIElements.ButtonIcon.Parent=af.Justify=="Between"and af.ButtonFrame.UIElements.Main
or af.ButtonFrame.UIElements.Container.TitleFrame
af.UIElements.ButtonIcon.LayoutOrder=af.IconAlign=="Left"and-99999 or 99999
af.UIElements.ButtonIcon.AnchorPoint=Vector2.new(1,0.5)
af.UIElements.ButtonIcon.Position=UDim2.new(1,0,0.5,0)

af.ButtonFrame:Colorize(af.UIElements.ButtonIcon.ImageLabel,"ImageColor3")

function af.Lock(ah)
af.Locked=true
ag=false
return af.ButtonFrame:Lock()
end
function af.Unlock(ah)
af.Locked=false
ag=true
return af.ButtonFrame:Unlock()
end

if af.Locked then
af:Lock()
end

aa.AddSignal(af.ButtonFrame.UIElements.Main.MouseButton1Click,function()
if ag then
task.spawn(function()
aa.SafeCallback(af.Callback)
end)
end
end)
return af.__type,af
end

return ac
end
function z.B()
local aa={}

local ab=z.load"a"
local ac=ab.New
local ad=ab.Tween

function aa.New(ae,af,ag,ah)
local ai={}

local aj=13
local ak
if af and af~=""then
ak=ac("ImageLabel",{
Size=UDim2.new(1,-7,1,-7),
BackgroundTransparency=1,
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
Image=ab.Icon(af)[1],
ImageRectOffset=ab.Icon(af)[2].ImageRectPosition,
ImageRectSize=ab.Icon(af)[2].ImageRectSize,
ImageTransparency=1,
ImageColor3=Color3.new(0,0,0),
})
end

local al=ab.NewRoundFrame(aj,"Squircle",{
ImageTransparency=0.93,
ThemeTag={
ImageColor3="Text",
},
Parent=ag,
Size=UDim2.new(0,41.6,0,26),
},{
ab.NewRoundFrame(aj,"Squircle",{
Size=UDim2.new(1,0,1,0),
Name="Layer",
ThemeTag={
ImageColor3="Button",
},
ImageTransparency=1,
}),
ab.NewRoundFrame(aj,"SquircleOutline",{
Size=UDim2.new(1,0,1,0),
Name="Stroke",
ImageColor3=Color3.new(1,1,1),
ImageTransparency=1,
},{
ac("UIGradient",{
Rotation=90,
Transparency=NumberSequence.new{
NumberSequenceKeypoint.new(0,0),
NumberSequenceKeypoint.new(1,1),
},
}),
}),

ab.NewRoundFrame(aj,"Squircle",{
Size=UDim2.new(0,18,0,18),
Position=UDim2.new(0,3,0.5,0),
AnchorPoint=Vector2.new(0,0.5),
ImageTransparency=0,
ImageColor3=Color3.new(1,1,1),

Name="Frame",
},{
ak,
}),
})

function ai.Set(am,an,ao)
if an then
ad(al.Frame,0.15,{
Position=UDim2.new(1,-22,0.5,0),
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
ad(al.Layer,0.1,{
ImageTransparency=0,
}):Play()
ad(al.Stroke,0.1,{
ImageTransparency=0.95,
}):Play()

if ak then
ad(ak,0.1,{
ImageTransparency=0,
}):Play()
end
else
ad(al.Frame,0.15,{
Position=UDim2.new(0,4,0.5,0),
Size=UDim2.new(0,18,0,18),
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
ad(al.Layer,0.1,{
ImageTransparency=1,
}):Play()
ad(al.Stroke,0.1,{
ImageTransparency=1,
}):Play()

if ak then
ad(ak,0.1,{
ImageTransparency=1,
}):Play()
end
end

if ao~=false then
ao=true
end

task.spawn(function()
if ah and ao then
ab.SafeCallback(ah,an)
end
end)
end

return al,ai
end

return aa
end
function z.C()
local aa={}

local ab=z.load"a"
local ac=ab.New
local ad=ab.Tween

function aa.New(ae,af,ag,ah)
local ai={}

af=af or"check"

local aj=10
local ak=ac("ImageLabel",{
Size=UDim2.new(1,-10,1,-10),
BackgroundTransparency=1,
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
Image=ab.Icon(af)[1],
ImageRectOffset=ab.Icon(af)[2].ImageRectPosition,
ImageRectSize=ab.Icon(af)[2].ImageRectSize,
ImageTransparency=1,
ImageColor3=Color3.new(1,1,1),
})

local al=ab.NewRoundFrame(aj,"Squircle",{
ImageTransparency=0.95,
ThemeTag={
ImageColor3="Text",
},
Parent=ag,
Size=UDim2.new(0,27,0,27),
},{
ab.NewRoundFrame(aj,"Squircle",{
Size=UDim2.new(1,0,1,0),
Name="Layer",
ThemeTag={
ImageColor3="Button",
},
ImageTransparency=1,
}),
ab.NewRoundFrame(aj,"SquircleOutline",{
Size=UDim2.new(1,0,1,0),
Name="Stroke",
ImageColor3=Color3.new(1,1,1),
ImageTransparency=1,
},{
ac("UIGradient",{
Rotation=90,
Transparency=NumberSequence.new{
NumberSequenceKeypoint.new(0,0),
NumberSequenceKeypoint.new(1,1),
},
}),
}),

ak,
})

function ai.Set(am,an)
if an then
ad(al.Layer,0.06,{
ImageTransparency=0,
}):Play()
ad(al.Stroke,0.06,{
ImageTransparency=0.95,
}):Play()
ad(ak,0.06,{
ImageTransparency=0,
}):Play()
else
ad(al.Layer,0.05,{
ImageTransparency=1,
}):Play()
ad(al.Stroke,0.05,{
ImageTransparency=1,
}):Play()
ad(ak,0.06,{
ImageTransparency=1,
}):Play()
end

task.spawn(function()
if ah then
ab.SafeCallback(ah,an)
end
end)
end

return al,ai
end

return aa
end
function z.D()
local aa=z.load"a"local ab=
aa.New local ac=
aa.Tween

local ad=z.load"B".New
local ae=z.load"C".New

local af={}

function af.New(ag,ah)
local ai={
__type="Toggle",
Title=ah.Title or"Toggle",
Desc=ah.Desc or nil,
Locked=ah.Locked or false,
Value=ah.Value,
Icon=ah.Icon or nil,
Type=ah.Type or"Toggle",
Callback=ah.Callback or function()end,
UIElements={},
}
ai.ToggleFrame=z.load"y"{
Title=ai.Title,
Desc=ai.Desc,

Window=ah.Window,
Parent=ah.Parent,
TextOffset=44,
Hover=false,
Tab=ah.Tab,
Index=ah.Index,
ElementTable=ai,
}

local aj=true

if ai.Value==nil then
ai.Value=false
end

function ai.Lock(ak)
ai.Locked=true
aj=false
return ai.ToggleFrame:Lock()
end
function ai.Unlock(ak)
ai.Locked=false
aj=true
return ai.ToggleFrame:Unlock()
end

if ai.Locked then
ai:Lock()
end

local ak=ai.Value

local al,am
if ai.Type=="Toggle"then
al,am=ad(ak,ai.Icon,ai.ToggleFrame.UIElements.Main,ai.Callback)
elseif ai.Type=="Checkbox"then
al,am=ae(ak,ai.Icon,ai.ToggleFrame.UIElements.Main,ai.Callback)
else
error("Unknown Toggle Type: "..tostring(ai.Type))
end

al.AnchorPoint=Vector2.new(1,ah.Window.NewElements and 0 or 0.5)
al.Position=UDim2.new(1,0,ah.Window.NewElements and 0 or 0.5,0)

function ai.Set(an,ao,aq)
if aj then
am:Set(ao,aq)
ak=ao
ai.Value=ao
end
end

ai:Set(ak,false)

aa.AddSignal(ai.ToggleFrame.UIElements.Main.MouseButton1Click,function()
ai:Set(not ak)
end)

return ai.__type,ai
end

return af
end
function z.E()
local aa=z.load"a"
local ac=aa.New
local ad=aa.Tween

local ae={}

local af=false

function ae.New(ag,ah)
local ai={
__type="Slider",
Title=ah.Title or"Slider",
Desc=ah.Desc or nil,
Locked=ah.Locked or nil,
Value=ah.Value or{},
Step=ah.Step or 1,
Callback=ah.Callback or function()end,
UIElements={},
IsFocusing=false,

Width=130,
TextBoxWidth=30,
ThumbSize=13,
}
local aj
local ak
local al
local am=ai.Value.Default or ai.Value.Min or 0

local an=am
local ao=(am-(ai.Value.Min or 0))/((ai.Value.Max or 100)-(ai.Value.Min or 0))

local aq=true
local ar=ai.Step%1~=0

local function FormatValue(as)
if ar then
return string.format("%.2f",as)
else
return tostring(math.floor(as+0.5))
end
end

local function CalculateValue(as)
if ar then
return math.floor(as/ai.Step+0.5)*ai.Step
else
return math.floor(as/ai.Step+0.5)*ai.Step
end
end

ai.SliderFrame=z.load"y"{
Title=ai.Title,
Desc=ai.Desc,
Parent=ah.Parent,
TextOffset=ai.Width,
Hover=false,
Tab=ah.Tab,
Index=ah.Index,
Window=ah.Window,
ElementTable=ai,
}

ai.UIElements.SliderIcon=aa.NewRoundFrame(99,"Squircle",{
ImageTransparency=0.95,
Size=UDim2.new(1,-ai.TextBoxWidth-8,0,4),
Name="Frame",
ThemeTag={
ImageColor3="Text",
},
},{
aa.NewRoundFrame(99,"Squircle",{
Name="Frame",
Size=UDim2.new(ao,0,1,0),
ImageTransparency=0.1,
ThemeTag={
ImageColor3="Button",
},
},{
aa.NewRoundFrame(99,"Squircle",{
Size=UDim2.new(0,ai.ThumbSize,0,ai.ThumbSize),
Position=UDim2.new(1,0,0.5,0),
AnchorPoint=Vector2.new(0.5,0.5),
ThemeTag={
ImageColor3="Text",
},
Name="Thumb",
}),
}),
})

ai.UIElements.SliderContainer=ac("Frame",{
Size=UDim2.new(0,ai.Width,0,0),
AutomaticSize="Y",
Position=UDim2.new(1,0,0.5,0),
AnchorPoint=Vector2.new(1,0.5),
BackgroundTransparency=1,
Parent=ai.SliderFrame.UIElements.Main,
},{
ac("UIListLayout",{
Padding=UDim.new(0,8),
FillDirection="Horizontal",
VerticalAlignment="Center",
}),
ai.UIElements.SliderIcon,
ac("TextBox",{
Size=UDim2.new(0,ai.TextBoxWidth,0,0),
TextXAlignment="Left",
Text=FormatValue(am),
ThemeTag={
TextColor3="Text",
},
TextTransparency=0.4,
AutomaticSize="Y",
TextSize=15,
FontFace=Font.new(aa.Font,Enum.FontWeight.Medium),
BackgroundTransparency=1,
LayoutOrder=-1,
}),
})

function ai.Lock(as)
ai.Locked=true
aq=false
return ai.SliderFrame:Lock()
end
function ai.Unlock(as)
ai.Locked=false
aq=true
return ai.SliderFrame:Unlock()
end

if ai.Locked then
ai:Lock()
end

local as=ai.SliderFrame.Parent:IsA"ScrollingFrame"and ai.SliderFrame.Parent
or ai.SliderFrame.Parent.Parent.Parent

function ai.Set(at,au,av)
if aq then
if
not ai.IsFocusing
and not af
and(
not av
or(
av.UserInputType==Enum.UserInputType.MouseButton1
or av.UserInputType==Enum.UserInputType.Touch
)
)
then
au=math.clamp(au,ai.Value.Min or 0,ai.Value.Max or 100)

local aw=
math.clamp((au-(ai.Value.Min or 0))/((ai.Value.Max or 100)-(ai.Value.Min or 0)),0,1)
au=CalculateValue(ai.Value.Min+aw*(ai.Value.Max-ai.Value.Min))

if au~=an then
ad(ai.UIElements.SliderIcon.Frame,0.05,{Size=UDim2.new(aw,0,1,0)}):Play()
ai.UIElements.SliderContainer.TextBox.Text=FormatValue(au)
ai.Value.Default=FormatValue(au)
an=au
aa.SafeCallback(ai.Callback,FormatValue(au))
end

if av then
aj=(av.UserInputType==Enum.UserInputType.Touch)
as.ScrollingEnabled=false
af=true
ak=e.RenderStepped:Connect(function()
local ax=aj and av.Position.X or f:GetMouseLocation().X
local ay=math.clamp(
(ax-ai.UIElements.SliderIcon.AbsolutePosition.X)
/ai.UIElements.SliderIcon.AbsoluteSize.X,
0,
1
)
au=CalculateValue(ai.Value.Min+ay*(ai.Value.Max-ai.Value.Min))

if au~=an then
ad(ai.UIElements.SliderIcon.Frame,0.05,{Size=UDim2.new(ay,0,1,0)}):Play()
ai.UIElements.SliderContainer.TextBox.Text=FormatValue(au)
ai.Value.Default=FormatValue(au)
an=au
aa.SafeCallback(ai.Callback,FormatValue(au))
end
end)
al=f.InputEnded:Connect(function(ax)
if
(
ax.UserInputType==Enum.UserInputType.MouseButton1
or ax.UserInputType==Enum.UserInputType.Touch
)and av==ax
then
ak:Disconnect()
al:Disconnect()
af=false
as.ScrollingEnabled=true

ad(
ai.UIElements.SliderIcon.Frame.Thumb,
0.12,
{Size=UDim2.new(0,ai.ThumbSize,0,ai.ThumbSize)},
Enum.EasingStyle.Quint,
Enum.EasingDirection.InOut
):Play()
end
end)
end
end
end
end

function ai.SetMax(at,au)
ai.Value.Max=au

local av=tonumber(ai.Value.Default)or an
if av>au then
ai:Set(au)
else
local aw=math.clamp((av-(ai.Value.Min or 0))/(au-(ai.Value.Min or 0)),0,1)
ad(ai.UIElements.SliderIcon.Frame,0.1,{Size=UDim2.new(aw,0,1,0)}):Play()
end
end

function ai.SetMin(at,au)
ai.Value.Min=au

local av=tonumber(ai.Value.Default)or an
if av<au then
ai:Set(au)
else
local aw=math.clamp((av-au)/((ai.Value.Max or 100)-au),0,1)
ad(ai.UIElements.SliderIcon.Frame,0.1,{Size=UDim2.new(aw,0,1,0)}):Play()
end
end

aa.AddSignal(ai.UIElements.SliderContainer.TextBox.FocusLost,function(at)
if at then
local au=tonumber(ai.UIElements.SliderContainer.TextBox.Text)
if au then
ai:Set(au)
else
ai.UIElements.SliderContainer.TextBox.Text=FormatValue(an)
end
end
end)

aa.AddSignal(ai.UIElements.SliderContainer.InputBegan,function(at)
ai:Set(am,at)

if
at.UserInputType==Enum.UserInputType.MouseButton1
or at.UserInputType==Enum.UserInputType.Touch
then
ad(
ai.UIElements.SliderIcon.Frame.Thumb,
0.12,
{Size=UDim2.new(0,ai.ThumbSize+8,0,ai.ThumbSize+8)},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
end
end)

return ai.__type,ai
end

return ae
end
function z.F()
local aa=f

local ac=z.load"a"
local ad=ac.New local ae=
ac.Tween

local af={
UICorner=6,
UIPadding=8,
}

local ag=z.load"s".New

function af.New(ah,ai)
local aj={
__type="Keybind",
Title=ai.Title or"Keybind",
Desc=ai.Desc or nil,
Locked=ai.Locked or false,
Value=ai.Value or"F",
Callback=ai.Callback or function()end,
CanChange=ai.CanChange or true,
Picking=false,
UIElements={},
}
if shared.KEYBIND_FRAME_WIND_UI_ADD_KEYBIND_FUNCTION then
pcall(shared.KEYBIND_FRAME_WIND_UI_ADD_KEYBIND_FUNCTION,aj.Title,aj.Value,aj.Callback)
end

local ak=true

aj.KeybindFrame=z.load"y"{
Title=aj.Title,
Desc=aj.Desc,
Parent=ai.Parent,
TextOffset=85,
Hover=aj.CanChange,
Tab=ai.Tab,
Index=ai.Index,
Window=ai.Window,
ElementTable=aj,
}

aj.UIElements.Keybind=ag(aj.Value,nil,aj.KeybindFrame.UIElements.Main)

aj.UIElements.Keybind.Size=
UDim2.new(0,24+aj.UIElements.Keybind.Frame.Frame.TextLabel.TextBounds.X,0,42)
aj.UIElements.Keybind.AnchorPoint=Vector2.new(1,0.5)
aj.UIElements.Keybind.Position=UDim2.new(1,0,0.5,0)

ad("UIScale",{
Parent=aj.UIElements.Keybind,
Scale=0.85,
})

ac.AddSignal(aj.UIElements.Keybind.Frame.Frame.TextLabel:GetPropertyChangedSignal"TextBounds",function()
aj.UIElements.Keybind.Size=
UDim2.new(0,24+aj.UIElements.Keybind.Frame.Frame.TextLabel.TextBounds.X,0,42)
end)

function aj.Lock(al)
aj.Locked=true
ak=false
return aj.KeybindtrueFrame:Lock()
end
function aj.Unlock(al)
aj.Locked=false
ak=true
return aj.KeybindFrame:Unlock()
end

function aj.Set(al,am)
aj.Value=am
aj.UIElements.Keybind.Frame.Frame.TextLabel.Text=am
end

if aj.Locked then
aj:Lock()
end

ac.AddSignal(aj.KeybindFrame.UIElements.Main.MouseButton1Click,function()
if ak then
if aj.CanChange then
aj.Picking=true
aj.UIElements.Keybind.Frame.Frame.TextLabel.Text="..."

task.wait(0.2)

local al
al=aa.InputBegan:Connect(function(am)
local an

if am.UserInputType==Enum.UserInputType.Keyboard then
an=am.KeyCode.Name
elseif am.UserInputType==Enum.UserInputType.MouseButton1 then
an="MouseLeft"
elseif am.UserInputType==Enum.UserInputType.MouseButton2 then
an="MouseRight"
end

local ao
ao=aa.InputEnded:Connect(function(aq)
if
aq.KeyCode.Name==an
or an=="MouseLeft"and aq.UserInputType==Enum.UserInputType.MouseButton1
or an=="MouseRight"and aq.UserInputType==Enum.UserInputType.MouseButton2
then
aj.Picking=false

aj.UIElements.Keybind.Frame.Frame.TextLabel.Text=an
aj.Value=an

al:Disconnect()
ao:Disconnect()
end
end)
end)
end
end
end)
ac.AddSignal(aa.InputBegan,function(al)
if ak then
if al.KeyCode.Name==aj.Value then
ac.SafeCallback(aj.Callback,al.KeyCode.Name)
end
end
end)
return aj.__type,aj
end

return af
end
function z.G()
local aa=z.load"a"
local ac=aa.New local ad=
aa.Tween

local ae={
UICorner=8,
UIPadding=8,
}local af=
z.load"i".New
local ag=z.load"j".New

function ae.New(ah,ai)
local aj={
__type="Input",
Title=ai.Title or"Input",
Desc=ai.Desc or nil,
Type=ai.Type or"Input",
Locked=ai.Locked or false,
InputIcon=ai.InputIcon or false,
Placeholder=ai.Placeholder or"Enter Text...",
Value=ai.Value or"",
Callback=ai.Callback or function()end,
ClearTextOnFocus=ai.ClearTextOnFocus or false,
UIElements={},

Width=150,
}

local ak=true

aj.InputFrame=z.load"y"{
Title=aj.Title,
Desc=aj.Desc,
Parent=ai.Parent,
TextOffset=aj.Width,
Hover=false,
Tab=ai.Tab,
Index=ai.Index,
Window=ai.Window,
ElementTable=aj,
}

local al=ag(
aj.Placeholder,
aj.InputIcon,
aj.Type=="Textarea"and aj.InputFrame.UIElements.Container or aj.InputFrame.UIElements.Main,
aj.Type,
function(al)
aj:Set(al)
end,
nil,
ai.Window.NewElements and 12 or 10,
aj.ClearTextOnFocus
)

if aj.Type=="Input"then
al.Size=UDim2.new(0,aj.Width,0,36)
al.Position=UDim2.new(1,0,0.5,0)
al.AnchorPoint=Vector2.new(1,0.5)
else
al.Size=UDim2.new(1,0,0,148)
end

ac("UIScale",{
Parent=al,
Scale=1,
})

function aj.Lock(am)
aj.Locked=true
ak=false
return aj.InputFrame:Lock()
end
function aj.Unlock(am)
aj.Locked=false
ak=true
return aj.InputFrame:Unlock()
end

function aj.Set(am,an)
if ak then
aa.SafeCallback(aj.Callback,an)

al.Frame.Frame.TextBox.Text=an
aj.Value=an
end
end
function aj.SetPlaceholder(am,an)
al.Frame.Frame.TextBox.PlaceholderText=an
aj.Placeholder=an
end

aj:Set(aj.Value)

if aj.Locked then
aj:Lock()
end

return aj.__type,aj
end

return ae
end
function z.H()
local aa={}

local ac=f
local ae=r
local af=h.CurrentCamera

local ag=workspace.CurrentCamera

local ah=z.load"j".New

local ai=z.load"a"
local aj=ai.New
local ak=ai.Tween

function aa.New(al,am,an,ao,aq)
local ar={}

am.UIElements.UIListLayout=aj("UIListLayout",{
Padding=UDim.new(0,an.MenuPadding),
FillDirection="Vertical",
})

am.UIElements.Menu=ai.NewRoundFrame(an.MenuCorner,"Squircle",{
ThemeTag={
ImageColor3="Background",
},
ImageTransparency=1,
Size=UDim2.new(1,0,1,0),
AnchorPoint=Vector2.new(1,0),
Position=UDim2.new(1,0,0,0),
},{
aj("UIPadding",{
PaddingTop=UDim.new(0,an.MenuPadding),
PaddingLeft=UDim.new(0,an.MenuPadding),
PaddingRight=UDim.new(0,an.MenuPadding),
PaddingBottom=UDim.new(0,an.MenuPadding),
}),
aj("UIListLayout",{
FillDirection="Vertical",
Padding=UDim.new(0,an.MenuPadding),
}),
aj("Frame",{
BackgroundTransparency=1,
Size=UDim2.new(1,0,1,am.SearchBarEnabled and-an.MenuPadding-an.SearchBarHeight),

ClipsDescendants=true,
LayoutOrder=999,
},{
aj("UICorner",{
CornerRadius=UDim.new(0,an.MenuCorner-an.MenuPadding),
}),
aj("ScrollingFrame",{
Size=UDim2.new(1,0,1,0),
ScrollBarThickness=0,
ScrollingDirection="Y",
AutomaticCanvasSize="Y",
CanvasSize=UDim2.new(0,0,0,0),
BackgroundTransparency=1,
ScrollBarImageTransparency=1,
},{
am.UIElements.UIListLayout,
}),
}),
})

am.UIElements.MenuCanvas=aj("Frame",{
Size=UDim2.new(0,am.MenuWidth,0,300),
BackgroundTransparency=1,
Position=UDim2.new(-10,0,-10,0),
Visible=false,
Active=false,

Parent=al.WindUI.DropdownGui,
AnchorPoint=Vector2.new(1,0),
},{
am.UIElements.Menu,

aj("UISizeConstraint",{
MinSize=Vector2.new(170,0),
}),
})

local function RecalculateCanvasSize()
am.UIElements.Menu.Frame.ScrollingFrame.CanvasSize=
UDim2.fromOffset(0,am.UIElements.UIListLayout.AbsoluteContentSize.Y)
end

local function RecalculateListSize()
local as=ag.ViewportSize.Y*0.6

local at=am.UIElements.UIListLayout.AbsoluteContentSize.Y
local au=am.SearchBarEnabled and(an.SearchBarHeight+(an.MenuPadding*3))or(an.MenuPadding*2)
local av=at+au

if av>as then
am.UIElements.MenuCanvas.Size=UDim2.fromOffset(am.UIElements.MenuCanvas.AbsoluteSize.X,as)
else
am.UIElements.MenuCanvas.Size=UDim2.fromOffset(am.UIElements.MenuCanvas.AbsoluteSize.X,av)
end
end

function UpdatePosition()
local as=am.UIElements.Dropdown
local at=am.UIElements.MenuCanvas

local au=af.ViewportSize.Y-(as.AbsolutePosition.Y+as.AbsoluteSize.Y)-an.MenuPadding-54
local av=at.AbsoluteSize.Y+an.MenuPadding

local aw=-54
if au<av then
aw=av-au-54
end

at.Position=UDim2.new(
0,
as.AbsolutePosition.X+as.AbsoluteSize.X,
0,
as.AbsolutePosition.Y+as.AbsoluteSize.Y-aw+an.MenuPadding
)
end

local as

function ar.Display(at)
local au=am.Values
local av=""

if am.Multi then
for aw,ax in next,au do
local ay=typeof(ax)=="table"and ax.Title or ax
if table.find(am.Value,ay)then
av=av..ay..", "
end
end
av=av:sub(1,#av-2)
else
av=typeof(am.Value)=="table"and am.Value.Title or am.Value or""
end

am.UIElements.Dropdown.Frame.Frame.TextLabel.Text=(av==""and"--"or av)
end

function ar.Refresh(at,au)
for av,aw in next,am.UIElements.Menu.Frame.ScrollingFrame:GetChildren()do
if not aw:IsA"UIListLayout"then
aw:Destroy()
end
end

am.Tabs={}

if am.SearchBarEnabled then
if not as then
as=ah("Search...","search",am.UIElements.Menu,nil,function(av)
for aw,ax in next,am.Tabs do
if string.find(string.lower(ax.Name),string.lower(av),1,true)then
ax.UIElements.TabItem.Visible=true
else
ax.UIElements.TabItem.Visible=false
end
RecalculateListSize()
end
end,true)
as.Size=UDim2.new(1,0,0,an.SearchBarHeight)
as.Position=UDim2.new(0,0,0,0)
as.Name="SearchBar"
end
end

for av,aw in next,au do
local ax={
Name=typeof(aw)=="table"and aw.Title or aw,
Icon=typeof(aw)=="table"and aw.Icon or nil,
Original=aw,
Selected=false,
UIElements={},
}
local ay
if ax.Icon then
ay=ai.Image(ax.Icon,ax.Icon,0,al.Window.Folder,"Dropdown",true)
ay.Size=UDim2.new(0,an.TabIcon,0,an.TabIcon)
ay.ImageLabel.ImageTransparency=0.2
ax.UIElements.TabIcon=ay
end
ax.UIElements.TabItem=ai.NewRoundFrame(an.MenuCorner-an.MenuPadding,"Squircle",{
Size=UDim2.new(1,0,0,36),

ImageTransparency=1,
Parent=am.UIElements.Menu.Frame.ScrollingFrame,

ImageColor3=Color3.new(1,1,1),
},{
ai.NewRoundFrame(an.MenuCorner-an.MenuPadding,"SquircleOutline",{
Size=UDim2.new(1,0,1,0),
ImageColor3=Color3.new(1,1,1),
ImageTransparency=1,
Name="Highlight",
},{
aj("UIGradient",{
Rotation=80,
Color=ColorSequence.new{
ColorSequenceKeypoint.new(0.0,Color3.fromRGB(255,255,255)),
ColorSequenceKeypoint.new(0.5,Color3.fromRGB(255,255,255)),
ColorSequenceKeypoint.new(1.0,Color3.fromRGB(255,255,255)),
},
Transparency=NumberSequence.new{
NumberSequenceKeypoint.new(0.0,0.1),
NumberSequenceKeypoint.new(0.5,1),
NumberSequenceKeypoint.new(1.0,0.1),
},
}),
}),
aj("Frame",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
},{
aj("UIListLayout",{
Padding=UDim.new(0,an.TabPadding),
FillDirection="Horizontal",
VerticalAlignment="Center",
}),
aj("UIPadding",{

PaddingLeft=UDim.new(0,an.TabPadding),
PaddingRight=UDim.new(0,an.TabPadding),
}),
aj("UICorner",{
CornerRadius=UDim.new(0,an.MenuCorner-an.MenuPadding),
}),

ay,
aj("TextLabel",{
Text=ax.Name,
TextXAlignment="Left",
FontFace=Font.new(ai.Font,Enum.FontWeight.Regular),
ThemeTag={
TextColor3="Text",
BackgroundColor3="Text",
},
TextSize=15,
BackgroundTransparency=1,
TextTransparency=0.4,
LayoutOrder=999,
AutomaticSize="Y",

Size=UDim2.new(1,ay and-an.TabPadding-an.TabIcon or 0,0,0),
AnchorPoint=Vector2.new(0,0.5),
Position=UDim2.new(0,0,0.5,0),
}),
}),
},true)

if am.Multi then
ax.Selected=table.find(am.Value or{},ax.Name)
else
ax.Selected=typeof(am.Value)=="table"and am.Value.Title==ax.Name or am.Value==ax.Name
end

if ax.Selected then
ax.UIElements.TabItem.ImageTransparency=0.95
ax.UIElements.TabItem.Highlight.ImageTransparency=0.75

ax.UIElements.TabItem.Frame.TextLabel.TextTransparency=0
if ax.UIElements.TabIcon then
ax.UIElements.TabIcon.ImageLabel.ImageTransparency=0
end
end

am.Tabs[av]=ax

ar:Display()

local function Callback()
ar:Display()
task.spawn(function()
ai.SafeCallback(am.Callback,am.Value)
end)
end

ai.AddSignal(ax.UIElements.TabItem.MouseButton1Click,function()
if aq=="Dropdown"then
if am.Multi then
if not ax.Selected then
ax.Selected=true
ak(ax.UIElements.TabItem,0.1,{ImageTransparency=0.95}):Play()
ak(ax.UIElements.TabItem.Highlight,0.1,{ImageTransparency=0.75}):Play()

ak(ax.UIElements.TabItem.Frame.TextLabel,0.1,{TextTransparency=0}):Play()
if ax.UIElements.TabIcon then
ak(ax.UIElements.TabIcon.ImageLabel,0.1,{ImageTransparency=0}):Play()
end
table.insert(am.Value,ax.Original)
else
if not am.AllowNone and#am.Value==1 then
return
end
ax.Selected=false
ak(ax.UIElements.TabItem,0.1,{ImageTransparency=1}):Play()
ak(ax.UIElements.TabItem.Highlight,0.1,{ImageTransparency=1}):Play()

ak(ax.UIElements.TabItem.Frame.TextLabel,0.1,{TextTransparency=0.4}):Play()
if ax.UIElements.TabIcon then
ak(ax.UIElements.TabIcon.ImageLabel,0.1,{ImageTransparency=0.2}):Play()
end

for az,aA in ipairs(am.Value)do
if typeof(aA)=="table"and(aA.Title==ax.Name)or(aA==ax.Name)then
table.remove(am.Value,az)
break
end
end
end
else
for az,aA in next,am.Tabs do
ak(aA.UIElements.TabItem,0.1,{ImageTransparency=1}):Play()
ak(aA.UIElements.TabItem.Highlight,0.1,{ImageTransparency=1}):Play()

ak(aA.UIElements.TabItem.Frame.TextLabel,0.1,{TextTransparency=0.4}):Play()
if aA.UIElements.TabIcon then
ak(aA.UIElements.TabIcon.ImageLabel,0.1,{ImageTransparency=0.2}):Play()
end
aA.Selected=false
end
ax.Selected=true
ak(ax.UIElements.TabItem,0.1,{ImageTransparency=0.95}):Play()
ak(ax.UIElements.TabItem.Highlight,0.1,{ImageTransparency=0.75}):Play()

ak(ax.UIElements.TabItem.Frame.TextLabel,0.1,{TextTransparency=0}):Play()
if ax.UIElements.TabIcon then
ak(ax.UIElements.TabIcon.ImageLabel,0.1,{ImageTransparency=0}):Play()
end
am.Value=ax.Original
end
Callback()
end
end)

RecalculateCanvasSize()
RecalculateListSize()
end

local av=0
for aw,ax in next,am.Tabs do
if ax.UIElements.TabItem.Frame.TextLabel then
local ay=ax.UIElements.TabItem.Frame.TextLabel.TextBounds.X
av=math.max(av,ay)
end
end

am.UIElements.MenuCanvas.Size=UDim2.new(
0,
av+6+6+5+5+18+6+6,
am.UIElements.MenuCanvas.Size.Y.Scale,
am.UIElements.MenuCanvas.Size.Y.Offset
)
end

ar:Refresh(am.Values)

function ar.Select(at,au)
if au then
am.Value=au
else
if am.Multi then
am.Value={}
else
am.Value=nil
end
end
ar:Refresh(am.Values)
end

RecalculateListSize()

function ar.Open(at)
if ao then
am.UIElements.Menu.Visible=true
am.UIElements.MenuCanvas.Visible=true
am.UIElements.MenuCanvas.Active=true
am.UIElements.Menu.Size=UDim2.new(1,0,0,0)
ak(am.UIElements.Menu,0.1,{
Size=UDim2.new(1,0,1,0),
ImageTransparency=0.05,
},Enum.EasingStyle.Quart,Enum.EasingDirection.Out):Play()

task.spawn(function()
task.wait(0.1)
am.Opened=true
end)

UpdatePosition()
end
end
function ar.Close(at)
am.Opened=false

ak(am.UIElements.Menu,0.25,{
Size=UDim2.new(1,0,0,0),
ImageTransparency=1,
},Enum.EasingStyle.Quart,Enum.EasingDirection.Out):Play()

task.spawn(function()
task.wait(0.1)
am.UIElements.Menu.Visible=false
end)

task.spawn(function()
task.wait(0.25)
am.UIElements.MenuCanvas.Visible=false
am.UIElements.MenuCanvas.Active=false
end)
end

ai.AddSignal(am.UIElements.Dropdown.MouseButton1Click,function()
ar:Open()
end)

ai.AddSignal(ac.InputBegan,function(at)
if
at.UserInputType==Enum.UserInputType.MouseButton1
or at.UserInputType==Enum.UserInputType.Touch
then
local au=am.UIElements.MenuCanvas
local av,aw=au.AbsolutePosition,au.AbsoluteSize

local ax=am.UIElements.Dropdown
local ay=ax.AbsolutePosition
local az=ax.AbsoluteSize

local aA=ae.X>=ay.X and ae.X<=ay.X+az.X and ae.Y>=ay.Y and ae.Y<=ay.Y+az.Y

local aB=ae.X>=av.X and ae.X<=av.X+aw.X and ae.Y>=av.Y and ae.Y<=av.Y+aw.Y

if al.Window.CanDropdown and am.Opened and not aA and not aB then
ar:Close()
end
end
end)

ai.AddSignal(am.UIElements.Dropdown:GetPropertyChangedSignal"AbsolutePosition",UpdatePosition)

return ar
end

return aa
end
function z.I()local aa=
h.CurrentCamera

local ac=z.load"a"
local ae=ac.New local af=
ac.Tween

local ag=z.load"s".New local ah=
z.load"j".New
local ai=z.load"H".New local aj=
workspace.CurrentCamera

local ak={
UICorner=10,
UIPadding=12,
MenuCorner=15,
MenuPadding=5,
TabPadding=10,
SearchBarHeight=39,
TabIcon=18,
}

function ak.New(al,am)
local an={
__type="Dropdown",
Title=am.Title or"Dropdown",
Desc=am.Desc or nil,
Locked=am.Locked or false,
Values=am.Values or{},
MenuWidth=am.MenuWidth or 170,
Value=am.Value,
AllowNone=am.AllowNone,
SearchBarEnabled=am.SearchBarEnabled or false,
Multi=am.Multi,
Callback=am.Callback or function()end,

UIElements={},

Opened=false,
Tabs={},

Width=150,
}

if an.Multi and not an.Value then
an.Value={}
end

local ao=true

an.DropdownFrame=z.load"y"{
Title=an.Title,
Desc=an.Desc,
Parent=am.Parent,
TextOffset=an.Width,
Hover=false,
Tab=am.Tab,
Index=am.Index,
Window=am.Window,
ElementTable=an,
}

an.UIElements.Dropdown=ag("",nil,an.DropdownFrame.UIElements.Main)

an.UIElements.Dropdown.Frame.Frame.TextLabel.TextTruncate="AtEnd"
an.UIElements.Dropdown.Frame.Frame.TextLabel.Size=
UDim2.new(1,an.UIElements.Dropdown.Frame.Frame.TextLabel.Size.X.Offset-18-12-12,0,0)

an.UIElements.Dropdown.Size=UDim2.new(0,an.Width,0,36)
an.UIElements.Dropdown.Position=UDim2.new(1,0,0.5,0)
an.UIElements.Dropdown.AnchorPoint=Vector2.new(1,0.5)

ae("ImageLabel",{
Image=ac.Icon"chevrons-up-down"[1],
ImageRectOffset=ac.Icon"chevrons-up-down"[2].ImageRectPosition,
ImageRectSize=ac.Icon"chevrons-up-down"[2].ImageRectSize,
Size=UDim2.new(0,18,0,18),
Position=UDim2.new(1,-12,0.5,0),
ThemeTag={
ImageColor3="Icon",
},
AnchorPoint=Vector2.new(1,0.5),
Parent=an.UIElements.Dropdown.Frame,
})

an.DropdownMenu=ai(am,an,ak,ao,"Dropdown")

an.Display=an.DropdownMenu.Display
an.Refresh=an.DropdownMenu.Refresh
an.Select=an.DropdownMenu.Select
an.Open=an.DropdownMenu.Open
an.Close=an.DropdownMenu.Close

function an.Lock(aq)
an.Locked=true
ao=false
return an.DropdownFrame:Lock()
end
function an.Unlock(aq)
an.Locked=false
ao=true
return an.DropdownFrame:Unlock()
end

if an.Locked then
an:Lock()
end

return an.__type,an
end

return ak
end
function z.J()
local ac={}
local ae={
lua={
"and",
"break",
"or",
"else",
"elseif",
"if",
"then",
"until",
"repeat",
"while",
"do",
"for",
"in",
"end",
"local",
"return",
"function",
"export",
},
rbx={
"game",
"workspace",
"script",
"math",
"string",
"table",
"task",
"wait",
"select",
"next",
"Enum",
"tick",
"assert",
"shared",
"loadstring",
"tonumber",
"tostring",
"type",
"typeof",
"unpack",
"Instance",
"CFrame",
"Vector3",
"Vector2",
"Color3",
"UDim",
"UDim2",
"Ray",
"BrickColor",
"OverlapParams",
"RaycastParams",
"Axes",
"Random",
"Region3",
"Rect",
"TweenInfo",
"collectgarbage",
"not",
"utf8",
"pcall",
"xpcall",
"_G",
"setmetatable",
"getmetatable",
"os",
"pairs",
"ipairs",
},
operators={
"#",
"+",
"-",
"*",
"%",
"/",
"^",
"=",
"~",
"=",
"<",
">",
},
}

local ag={
numbers=Color3.fromHex"#FAB387",
boolean=Color3.fromHex"#FAB387",
operator=Color3.fromHex"#94E2D5",
lua=Color3.fromHex"#CBA6F7",
rbx=Color3.fromHex"#F38BA8",
str=Color3.fromHex"#A6E3A1",
comment=Color3.fromHex"#9399B2",
null=Color3.fromHex"#F38BA8",
call=Color3.fromHex"#89B4FA",
self_call=Color3.fromHex"#89B4FA",
local_property=Color3.fromHex"#CBA6F7",
}

local function createKeywordSet(ai)
local aj={}
for ak,al in ipairs(ai)do
aj[al]=true
end
return aj
end

local ai=createKeywordSet(ae.lua)
local aj=createKeywordSet(ae.rbx)
local ak=createKeywordSet(ae.operators)

local function getHighlight(al,am)
local an=al[am]

if ag[an.."_color"]then
return ag[an.."_color"]
end

if tonumber(an)then
return ag.numbers
elseif an=="nil"then
return ag.null
elseif an:sub(1,2)=="--"then
return ag.comment
elseif ak[an]then
return ag.operator
elseif ai[an]then
return ag.lua
elseif aj[an]then
return ag.rbx
elseif an:sub(1,1)=='"'or an:sub(1,1)=="'"then
return ag.str
elseif an=="true"or an=="false"then
return ag.boolean
end

if al[am+1]=="("then
if al[am-1]==":"then
return ag.self_call
end

return ag.call
end

if al[am-1]=="."then
if al[am-2]=="Enum"then
return ag.rbx
end

return ag.local_property
end
end

function ac.run(al)
local am={}
local an=""

local ao=false
local aq=false
local ar=false

for as=1,#al do
local at=al:sub(as,as)

if aq then
if at=="\n"and not ar then
table.insert(am,an)
table.insert(am,at)
an=""

aq=false
elseif al:sub(as-1,as)=="]]"and ar then
an=an.."]"

table.insert(am,an)
an=""

aq=false
ar=false
else
an=an..at
end
elseif ao then
if at==ao and al:sub(as-1,as-1)~="\\"or at=="\n"then
an=an..at
ao=false
else
an=an..at
end
else
if al:sub(as,as+1)=="--"then
table.insert(am,an)
an="-"
aq=true
ar=al:sub(as+2,as+3)=="[["
elseif at=='"'or at=="'"then
table.insert(am,an)
an=at
ao=at
elseif ak[at]then
table.insert(am,an)
table.insert(am,at)
an=""
elseif at:match"[%w_]"then
an=an..at
else
table.insert(am,an)
table.insert(am,at)
an=""
end
end
end

table.insert(am,an)

local as={}

for at,au in ipairs(am)do
local av=getHighlight(am,at)

if av then
local aw=string.format(
'<font color = "#%s">%s</font>',
av:ToHex(),
au:gsub("<","&lt;"):gsub(">","&gt;")
)

table.insert(as,aw)
else
table.insert(as,au)
end
end

return table.concat(as)
end

return ac
end
function z.K()
local ac={}

local ae=z.load"a"
local ag=ae.New
local ai=ae.Tween

local aj=z.load"J"

function ac.New(ak,al,am,an,ao)
local aq={
Radius=12,
Padding=10,
}

local ar=ag("TextLabel",{
Text="",
TextColor3=Color3.fromHex"#CDD6F4",
TextTransparency=0,
TextSize=14,
TextWrapped=false,
LineHeight=1.15,
RichText=true,
TextXAlignment="Left",
Size=UDim2.new(0,0,0,0),
BackgroundTransparency=1,
AutomaticSize="XY",
},{
ag("UIPadding",{
PaddingTop=UDim.new(0,aq.Padding+3),
PaddingLeft=UDim.new(0,aq.Padding+3),
PaddingRight=UDim.new(0,aq.Padding+3),
PaddingBottom=UDim.new(0,aq.Padding+3),
}),
})
ar.Font="Code"

local as=ag("ScrollingFrame",{
Size=UDim2.new(1,0,0,0),
BackgroundTransparency=1,
AutomaticCanvasSize="X",
ScrollingDirection="X",
ElasticBehavior="Never",
CanvasSize=UDim2.new(0,0,0,0),
ScrollBarThickness=0,
},{
ar,
})

local at=ag("TextButton",{
BackgroundTransparency=1,
Size=UDim2.new(0,30,0,30),
Position=UDim2.new(1,-aq.Padding/2,0,aq.Padding/2),
AnchorPoint=Vector2.new(1,0),
Visible=an and true or false,
},{
ae.NewRoundFrame(aq.Radius-4,"Squircle",{

ImageColor3=Color3.fromHex"#ffffff",
ImageTransparency=1,
Size=UDim2.new(1,0,1,0),
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
Name="Button",
},{
ag("UIScale",{
Scale=1,
}),
ag("ImageLabel",{
Image=ae.Icon"copy"[1],
ImageRectSize=ae.Icon"copy"[2].ImageRectSize,
ImageRectOffset=ae.Icon"copy"[2].ImageRectPosition,
BackgroundTransparency=1,
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
Size=UDim2.new(0,12,0,12),

ImageColor3=Color3.fromHex"#ffffff",
ImageTransparency=0.1,
}),
}),
})

ae.AddSignal(at.MouseEnter,function()
ai(at.Button,0.05,{ImageTransparency=0.95}):Play()
ai(at.Button.UIScale,0.05,{Scale=0.9}):Play()
end)
ae.AddSignal(at.InputEnded,function()
ai(at.Button,0.08,{ImageTransparency=1}):Play()
ai(at.Button.UIScale,0.08,{Scale=1}):Play()
end)

local au=ae.NewRoundFrame(aq.Radius,"Squircle",{

ImageColor3=Color3.fromHex"#212121",
ImageTransparency=0.035,
Size=UDim2.new(1,0,0,20+(aq.Padding*2)),
AutomaticSize="Y",
Parent=am,
},{
ae.NewRoundFrame(aq.Radius,"SquircleOutline",{
Size=UDim2.new(1,0,1,0),

ImageColor3=Color3.fromHex"#ffffff",
ImageTransparency=0.955,
}),
ag("Frame",{
BackgroundTransparency=1,
Size=UDim2.new(1,0,0,0),
AutomaticSize="Y",
},{
ae.NewRoundFrame(aq.Radius,"Squircle-TL-TR",{

ImageColor3=Color3.fromHex"#ffffff",
ImageTransparency=0.96,
Size=UDim2.new(1,0,0,20+(aq.Padding*2)),
Visible=al and true or false,
},{
ag("ImageLabel",{
Size=UDim2.new(0,18,0,18),
BackgroundTransparency=1,
Image="rbxassetid://132464694294269",

ImageColor3=Color3.fromHex"#ffffff",
ImageTransparency=0.2,
}),
ag("TextLabel",{
Text=al,

TextColor3=Color3.fromHex"#ffffff",
TextTransparency=0.2,
TextSize=16,
AutomaticSize="Y",
FontFace=Font.new(ae.Font,Enum.FontWeight.Medium),
TextXAlignment="Left",
BackgroundTransparency=1,
TextTruncate="AtEnd",
Size=UDim2.new(1,at and-20-(aq.Padding*2),0,0),
}),
ag("UIPadding",{

PaddingLeft=UDim.new(0,aq.Padding+3),
PaddingRight=UDim.new(0,aq.Padding+3),
}),
ag("UIListLayout",{
Padding=UDim.new(0,aq.Padding),
FillDirection="Horizontal",
VerticalAlignment="Center",
}),
}),
as,
ag("UIListLayout",{
Padding=UDim.new(0,0),
FillDirection="Vertical",
}),
}),
at,
})

aq.CodeFrame=au

ae.AddSignal(ar:GetPropertyChangedSignal"TextBounds",function()
as.Size=UDim2.new(1,0,0,(ar.TextBounds.Y/(ao or 1))+((aq.Padding+3)*2))
end)

function aq.Set(av)
ar.Text=aj.run(av)
end

function aq.Destroy()
au:Destroy()
aq=nil
end

aq.Set(ak)

ae.AddSignal(at.MouseButton1Click,function()
if an then
an()
local av=ae.Icon"check"
at.Button.ImageLabel.Image=av[1]
at.Button.ImageLabel.ImageRectSize=av[2].ImageRectSize
at.Button.ImageLabel.ImageRectOffset=av[2].ImageRectPosition

task.wait(1)
local aw=ae.Icon"copy"
at.Button.ImageLabel.Image=aw[1]
at.Button.ImageLabel.ImageRectSize=aw[2].ImageRectSize
at.Button.ImageLabel.ImageRectOffset=aw[2].ImageRectPosition
end
end)
return aq
end

return ac
end
function z.L()
local ac=z.load"a"local ae=
ac.New

local ag=z.load"K"

local ai={}

function ai.New(aj,ak)
local al={
__type="Code",
Title=ak.Title,
Code=ak.Code,
OnCopy=ak.OnCopy,
}

local am=not al.Locked

local an=ag.New(al.Code,al.Title,ak.Parent,function()
if am then
local an=al.Title or"code"
local ao,aq=pcall(function()
toclipboard(al.Code)

if al.OnCopy then
al.OnCopy()
end
end)
if not ao then
ak.WindUI:Notify{
Title="Error",
Content="The "..an.." is not copied. Error: "..aq,
Icon="x",
Duration=5,
}
end
end
end,ak.WindUI.UIScale,al)

function al.SetCode(ao,aq)
an.Set(aq)
end

function al.Destroy(ao)
an.Destroy()
al=nil
end

al.ElementFrame=an.CodeFrame

return al.__type,al
end

return ai
end
function z.M()
local ac=z.load"a"
local ae=ac.New local ag=
ac.Tween

local ai=f
local aj=e
local ak=d

local al=aj.RenderStepped local am=
ak.LocalPlayer
local an=r

local ao=z.load"i".New
local aq=z.load"j".New

local ar={
UICorner=8,
UIPadding=8,
}

function ar.Colorpicker(as,at,au,av)
local aw={
__type="Colorpicker",
Title=at.Title,
Desc=at.Desc,
Default=at.Default,
Callback=at.Callback,
Transparency=at.Transparency,
UIElements=at.UIElements,

TextPadding=10,
}

function aw.SetHSVFromRGB(ax,ay)
local az,aA,aB=Color3.toHSV(ay)
aw.Hue=az
aw.Sat=aA
aw.Vib=aB
end

aw:SetHSVFromRGB(aw.Default)

local ax=z.load"k".Init(au)
local ay=ax.Create()

aw.ColorpickerFrame=ay

ay.UIElements.Main.Size=UDim2.new(1,0,0,0)

local az,aA,aB=aw.Hue,aw.Sat,aw.Vib

aw.UIElements.Title=ae("TextLabel",{
Text=aw.Title,
TextSize=20,
FontFace=Font.new(ac.Font,Enum.FontWeight.SemiBold),
TextXAlignment="Left",
Size=UDim2.new(1,0,0,0),
AutomaticSize="Y",
ThemeTag={
TextColor3="Text",
},
BackgroundTransparency=1,
Parent=ay.UIElements.Main,
},{
ae("UIPadding",{
PaddingTop=UDim.new(0,aw.TextPadding/2),
PaddingLeft=UDim.new(0,aw.TextPadding/2),
PaddingRight=UDim.new(0,aw.TextPadding/2),
PaddingBottom=UDim.new(0,aw.TextPadding/2),
}),
})

local aC=ae("Frame",{
Size=UDim2.new(0,14,0,14),
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0,0),
Parent=HueDragHolder,
BackgroundColor3=aw.Default,
},{
ae("UIStroke",{
Thickness=2,
Transparency=0.1,
ThemeTag={
Color="Text",
},
}),
ae("UICorner",{
CornerRadius=UDim.new(1,0),
}),
})

aw.UIElements.SatVibMap=ae("ImageLabel",{
Size=UDim2.fromOffset(160,158),
Position=UDim2.fromOffset(0,40+aw.TextPadding),
Image="rbxassetid://4155801252",
BackgroundColor3=Color3.fromHSV(az,1,1),
BackgroundTransparency=0,
Parent=ay.UIElements.Main,
},{
ae("UICorner",{
CornerRadius=UDim.new(0,8),
}),
ac.NewRoundFrame(8,"SquircleOutline",{
ThemeTag={
ImageColor3="Outline",
},
Size=UDim2.new(1,0,1,0),
ImageTransparency=0.85,
ZIndex=99999,
},{
ae("UIGradient",{
Rotation=45,
Color=ColorSequence.new{
ColorSequenceKeypoint.new(0.0,Color3.fromRGB(255,255,255)),
ColorSequenceKeypoint.new(0.5,Color3.fromRGB(255,255,255)),
ColorSequenceKeypoint.new(1.0,Color3.fromRGB(255,255,255)),
},
Transparency=NumberSequence.new{
NumberSequenceKeypoint.new(0.0,0.1),
NumberSequenceKeypoint.new(0.5,1),
NumberSequenceKeypoint.new(1.0,0.1),
},
}),
}),

aC,
})

aw.UIElements.Inputs=ae("Frame",{
AutomaticSize="XY",
Size=UDim2.new(0,0,0,0),
Position=UDim2.fromOffset(aw.Transparency and 240 or 210,40+aw.TextPadding),
BackgroundTransparency=1,
Parent=ay.UIElements.Main,
},{
ae("UIListLayout",{
Padding=UDim.new(0,4),
FillDirection="Vertical",
}),
})

local aD=ae("Frame",{
BackgroundColor3=aw.Default,
Size=UDim2.fromScale(1,1),
BackgroundTransparency=aw.Transparency,
},{
ae("UICorner",{
CornerRadius=UDim.new(0,8),
}),
})

ae("ImageLabel",{
Image="http://www.roblox.com/asset/?id=14204231522",
ImageTransparency=0.45,
ScaleType=Enum.ScaleType.Tile,
TileSize=UDim2.fromOffset(40,40),
BackgroundTransparency=1,
Position=UDim2.fromOffset(85,208+aw.TextPadding),
Size=UDim2.fromOffset(75,24),
Parent=ay.UIElements.Main,
},{
ae("UICorner",{
CornerRadius=UDim.new(0,8),
}),
ac.NewRoundFrame(8,"SquircleOutline",{
ThemeTag={
ImageColor3="Outline",
},
Size=UDim2.new(1,0,1,0),
ImageTransparency=0.85,
ZIndex=99999,
},{
ae("UIGradient",{
Rotation=60,
Color=ColorSequence.new{
ColorSequenceKeypoint.new(0.0,Color3.fromRGB(255,255,255)),
ColorSequenceKeypoint.new(0.5,Color3.fromRGB(255,255,255)),
ColorSequenceKeypoint.new(1.0,Color3.fromRGB(255,255,255)),
},
Transparency=NumberSequence.new{
NumberSequenceKeypoint.new(0.0,0.1),
NumberSequenceKeypoint.new(0.5,1),
NumberSequenceKeypoint.new(1.0,0.1),
},
}),
}),

aD,
})

local aE=ae("Frame",{
BackgroundColor3=aw.Default,
Size=UDim2.fromScale(1,1),
BackgroundTransparency=0,
ZIndex=9,
},{
ae("UICorner",{
CornerRadius=UDim.new(0,8),
}),
})

ae("ImageLabel",{
Image="http://www.roblox.com/asset/?id=14204231522",
ImageTransparency=0.45,
ScaleType=Enum.ScaleType.Tile,
TileSize=UDim2.fromOffset(40,40),
BackgroundTransparency=1,
Position=UDim2.fromOffset(0,208+aw.TextPadding),
Size=UDim2.fromOffset(75,24),
Parent=ay.UIElements.Main,
},{
ae("UICorner",{
CornerRadius=UDim.new(0,8),
}),

ac.NewRoundFrame(8,"SquircleOutline",{
ThemeTag={
ImageColor3="Outline",
},
Size=UDim2.new(1,0,1,0),
ImageTransparency=0.85,
ZIndex=99999,
},{
ae("UIGradient",{
Rotation=60,
Color=ColorSequence.new{
ColorSequenceKeypoint.new(0.0,Color3.fromRGB(255,255,255)),
ColorSequenceKeypoint.new(0.5,Color3.fromRGB(255,255,255)),
ColorSequenceKeypoint.new(1.0,Color3.fromRGB(255,255,255)),
},
Transparency=NumberSequence.new{
NumberSequenceKeypoint.new(0.0,0.1),
NumberSequenceKeypoint.new(0.5,1),
NumberSequenceKeypoint.new(1.0,0.1),
},
}),
}),
aE,
})

local aF={}

for aG=0,1,0.1 do
table.insert(aF,ColorSequenceKeypoint.new(aG,Color3.fromHSV(aG,1,1)))
end

local aG=ae("UIGradient",{
Color=ColorSequence.new(aF),
Rotation=90,
})

local aH=ae("Frame",{
Size=UDim2.new(1,0,1,0),
Position=UDim2.new(0,0,0,0),
BackgroundTransparency=1,
})

local aI=ae("Frame",{
Size=UDim2.new(0,14,0,14),
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0,0),
Parent=aH,

BackgroundColor3=aw.Default,
},{
ae("UIStroke",{
Thickness=2,
Transparency=0.1,
ThemeTag={
Color="Text",
},
}),
ae("UICorner",{
CornerRadius=UDim.new(1,0),
}),
})

local aJ=ae("Frame",{
Size=UDim2.fromOffset(6,192),
Position=UDim2.fromOffset(180,40+aw.TextPadding),
Parent=ay.UIElements.Main,
},{
ae("UICorner",{
CornerRadius=UDim.new(1,0),
}),
aG,
aH,
})

function CreateNewInput(aK,aL)
local aM=aq(aK,nil,aw.UIElements.Inputs)

ae("TextLabel",{
BackgroundTransparency=1,
TextTransparency=0.4,
TextSize=17,
FontFace=Font.new(ac.Font,Enum.FontWeight.Regular),
AutomaticSize="XY",
ThemeTag={
TextColor3="Placeholder",
},
AnchorPoint=Vector2.new(1,0.5),
Position=UDim2.new(1,-12,0.5,0),
Parent=aM.Frame,
Text=aK,
})

ae("UIScale",{
Parent=aM,
Scale=0.85,
})

aM.Frame.Frame.TextBox.Text=aL
aM.Size=UDim2.new(0,150,0,42)

return aM
end

local function ToRGB(aK)
return{
R=math.floor(aK.R*255),
G=math.floor(aK.G*255),
B=math.floor(aK.B*255),
}
end

local aK=CreateNewInput("Hex","#"..aw.Default:ToHex())

local aL=CreateNewInput("Red",ToRGB(aw.Default).R)
local aM=CreateNewInput("Green",ToRGB(aw.Default).G)
local aN=CreateNewInput("Blue",ToRGB(aw.Default).B)
local aO
if aw.Transparency then
aO=CreateNewInput("Alpha",((1-aw.Transparency)*100).."%")
end

local aP=ae("Frame",{
Size=UDim2.new(1,0,0,40),
AutomaticSize="Y",
Position=UDim2.new(0,0,0,254+aw.TextPadding),
BackgroundTransparency=1,
Parent=ay.UIElements.Main,
LayoutOrder=4,
},{
ae("UIListLayout",{
Padding=UDim.new(0,6),
FillDirection="Horizontal",
HorizontalAlignment="Right",
}),
})

local aQ={
{
Title="Cancel",
Variant="Secondary",
Callback=function()end,
},
{
Title="Apply",
Icon="chevron-right",
Variant="Primary",
Callback=function()
av(Color3.fromHSV(aw.Hue,aw.Sat,aw.Vib),aw.Transparency)
end,
},
}

for aR,A in next,aQ do
local B=ao(A.Title,A.Icon,A.Callback,A.Variant,aP,ay,false)
B.Size=UDim2.new(0.5,-3,0,40)
B.AutomaticSize="None"
end

local aR,A,B
if aw.Transparency then
local F=ae("Frame",{
Size=UDim2.new(1,0,1,0),
Position=UDim2.fromOffset(0,0),
BackgroundTransparency=1,
})

A=ae("ImageLabel",{
Size=UDim2.new(0,14,0,14),
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0,0),
ThemeTag={
BackgroundColor3="Text",
},
Parent=F,
},{
ae("UIStroke",{
Thickness=2,
Transparency=0.1,
ThemeTag={
Color="Text",
},
}),
ae("UICorner",{
CornerRadius=UDim.new(1,0),
}),
})

B=ae("Frame",{
Size=UDim2.fromScale(1,1),
},{
ae("UIGradient",{
Transparency=NumberSequence.new{
NumberSequenceKeypoint.new(0,0),
NumberSequenceKeypoint.new(1,1),
},
Rotation=270,
}),
ae("UICorner",{
CornerRadius=UDim.new(0,6),
}),
})

aR=ae("Frame",{
Size=UDim2.fromOffset(6,192),
Position=UDim2.fromOffset(210,40+aw.TextPadding),
Parent=ay.UIElements.Main,
BackgroundTransparency=1,
},{
ae("UICorner",{
CornerRadius=UDim.new(1,0),
}),
ae("ImageLabel",{
Image="rbxassetid://14204231522",
ImageTransparency=0.45,
ScaleType=Enum.ScaleType.Tile,
TileSize=UDim2.fromOffset(40,40),
BackgroundTransparency=1,
Size=UDim2.fromScale(1,1),
},{
ae("UICorner",{
CornerRadius=UDim.new(1,0),
}),
}),
B,
F,
})
end

function aw.Round(F,G,H)
if H==0 then
return math.floor(G)
end
G=tostring(G)
return G:find"%."and tonumber(G:sub(1,G:find"%."+H))or G
end

function aw.Update(F,G,H)
if G then
az,aA,aB=Color3.toHSV(G)
else
az,aA,aB=aw.Hue,aw.Sat,aw.Vib
end

aw.UIElements.SatVibMap.BackgroundColor3=Color3.fromHSV(az,1,1)
aC.Position=UDim2.new(aA,0,1-aB,0)
aC.BackgroundColor3=Color3.fromHSV(az,aA,aB)
aE.BackgroundColor3=Color3.fromHSV(az,aA,aB)
aI.BackgroundColor3=Color3.fromHSV(az,1,1)
aI.Position=UDim2.new(0.5,0,az,0)

aK.Frame.Frame.TextBox.Text="#"..Color3.fromHSV(az,aA,aB):ToHex()
aL.Frame.Frame.TextBox.Text=ToRGB(Color3.fromHSV(az,aA,aB)).R
aM.Frame.Frame.TextBox.Text=ToRGB(Color3.fromHSV(az,aA,aB)).G
aN.Frame.Frame.TextBox.Text=ToRGB(Color3.fromHSV(az,aA,aB)).B

if H or aw.Transparency then
aE.BackgroundTransparency=aw.Transparency or H
B.BackgroundColor3=Color3.fromHSV(az,aA,aB)
A.BackgroundColor3=Color3.fromHSV(az,aA,aB)
A.BackgroundTransparency=aw.Transparency or H
A.Position=UDim2.new(0.5,0,1-aw.Transparency or H,0)
aO.Frame.Frame.TextBox.Text=aw:Round((1-aw.Transparency or H)*100,0).."%"
end
end

aw:Update(aw.Default,aw.Transparency)

local function GetRGB()
local F=Color3.fromHSV(aw.Hue,aw.Sat,aw.Vib)
return{R=math.floor(F.r*255),G=math.floor(F.g*255),B=math.floor(F.b*255)}
end

local function clamp(F,G,H)
return math.clamp(tonumber(F)or 0,G,H)
end

ac.AddSignal(aK.Frame.Frame.TextBox.FocusLost,function(F)
if F then
local G=aK.Frame.Frame.TextBox.Text:gsub("#","")
local H,J=pcall(Color3.fromHex,G)
if H and typeof(J)=="Color3"then
aw.Hue,aw.Sat,aw.Vib=Color3.toHSV(J)
aw:Update()
aw.Default=J
end
end
end)

local function updateColorFromInput(F,G)
ac.AddSignal(F.Frame.Frame.TextBox.FocusLost,function(H)
if H then
local J=F.Frame.Frame.TextBox
local L=GetRGB()
local M=clamp(J.Text,0,255)
J.Text=tostring(M)

L[G]=M
local N=Color3.fromRGB(L.R,L.G,L.B)
aw.Hue,aw.Sat,aw.Vib=Color3.toHSV(N)
aw:Update()
end
end)
end

updateColorFromInput(aL,"R")
updateColorFromInput(aM,"G")
updateColorFromInput(aN,"B")

if aw.Transparency then
ac.AddSignal(aO.Frame.Frame.TextBox.FocusLost,function(F)
if F then
local G=aO.Frame.Frame.TextBox
local H=clamp(G.Text,0,100)
G.Text=tostring(H)

aw.Transparency=1-H*0.01
aw:Update(nil,aw.Transparency)
end
end)
end

local F=aw.UIElements.SatVibMap
ac.AddSignal(F.InputBegan,function(G)
if
G.UserInputType==Enum.UserInputType.MouseButton1
or G.UserInputType==Enum.UserInputType.Touch
then
while ai:IsMouseButtonPressed(Enum.UserInputType.MouseButton1)do
local H=F.AbsolutePosition.X
local J=H+F.AbsoluteSize.X
local L=math.clamp(an.X,H,J)

local M=F.AbsolutePosition.Y
local N=M+F.AbsoluteSize.Y
local O=math.clamp(an.Y,M,N)

aw.Sat=(L-H)/(J-H)
aw.Vib=1-((O-M)/(N-M))
aw:Update()

al:Wait()
end
end
end)

ac.AddSignal(aJ.InputBegan,function(G)
if
G.UserInputType==Enum.UserInputType.MouseButton1
or G.UserInputType==Enum.UserInputType.Touch
then
while ai:IsMouseButtonPressed(Enum.UserInputType.MouseButton1)do
local H=aJ.AbsolutePosition.Y
local J=H+aJ.AbsoluteSize.Y
local L=math.clamp(an.Y,H,J)

aw.Hue=((L-H)/(J-H))
aw:Update()

al:Wait()
end
end
end)

if aw.Transparency then
ac.AddSignal(aR.InputBegan,function(G)
if
G.UserInputType==Enum.UserInputType.MouseButton1
or G.UserInputType==Enum.UserInputType.Touch
then
while ai:IsMouseButtonPressed(Enum.UserInputType.MouseButton1)do
local H=aR.AbsolutePosition.Y
local J=H+aR.AbsoluteSize.Y
local L=math.clamp(an.Y,H,J)

aw.Transparency=1-((L-H)/(J-H))
aw:Update()

al:Wait()
end
end
end)
end

return aw
end

function ar.New(as,at)
local au={
__type="Colorpicker",
Title=at.Title or"Colorpicker",
Desc=at.Desc or nil,
Locked=at.Locked or false,
Default=at.Default or Color3.new(1,1,1),
Callback=at.Callback or function()end,

UIScale=at.UIScale,
Transparency=at.Transparency,
UIElements={},
}

local av=true

if at.Window.NewElements then
ar.UICorner=14
end

au.ColorpickerFrame=z.load"y"{
Title=au.Title,
Desc=au.Desc,
Parent=at.Parent,
TextOffset=40,
Hover=false,
Tab=at.Tab,
Index=at.Index,
Window=at.Window,
ElementTable=au,
}

au.UIElements.Colorpicker=ac.NewRoundFrame(ar.UICorner,"Squircle",{
ImageTransparency=0,
Active=true,
ImageColor3=au.Default,
Parent=au.ColorpickerFrame.UIElements.Main,
Size=UDim2.new(0,30,0,30),
AnchorPoint=Vector2.new(1,0),
Position=UDim2.new(1,0,0,0),
ZIndex=2,
},nil,true)

function au.Lock(aw)
au.Locked=true
av=false
return au.ColorpickerFrame:Lock()
end
function au.Unlock(aw)
au.Locked=false
av=true
return au.ColorpickerFrame:Unlock()
end

if au.Locked then
au:Lock()
end

function au.Update(aw,ax,ay)
au.UIElements.Colorpicker.ImageTransparency=ay or 0
au.UIElements.Colorpicker.ImageColor3=ax
au.Default=ax
if ay then
au.Transparency=ay
end
end

function au.Set(aw,ax,ay)
return au:Update(ax,ay)
end

ac.AddSignal(au.UIElements.Colorpicker.MouseButton1Click,function()
if av then
ar:Colorpicker(au,at.Window,function(aw,ax)
au:Update(aw,ax)
au.Default=aw
au.Transparency=ax
ac.SafeCallback(au.Callback,aw,ax)
end).ColorpickerFrame
:Open()
end
end)

return au.__type,au
end

return ar
end
function z.N()
local ac=z.load"a"
local ae=ac.New
local ai=ac.Tween

local aj={}

function aj.New(ak,al)
local am={
__type="Section",
Title=al.Title or"Section",
Icon=al.Icon,
TextXAlignment=al.TextXAlignment or"Left",
TextSize=al.TextSize or 19,
Box=al.Box or false,
FontWeight=al.FontWeight or Enum.FontWeight.SemiBold,
TextTransparency=al.TextTransparency or 0.05,
Opened=al.Opened or false,
UIElements={},
Highlight=al.Highlight or false,
Tags=al.Tags or{},

HeaderSize=42,
IconSize=20,
Padding=10,

Elements={},

Expandable=false,
}

local an
local ao

function am.SetIcon(aq,ar)
am.Icon=ar or nil
if an then
an:Destroy()
end
if ar then
an=ac.Image(ar,ar..":"..am.Title,0,al.Window.Folder,am.__type,true)
an.Size=UDim2.new(0,am.IconSize,0,am.IconSize)
end
end

local aq=ae("Frame",{
Size=UDim2.new(0,am.IconSize,0,am.IconSize),
BackgroundTransparency=1,
Visible=false,
},{
ae("ImageLabel",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
Image=ac.Icon"chevron-down"[1],
ImageRectSize=ac.Icon"chevron-down"[2].ImageRectSize,
ImageRectOffset=ac.Icon"chevron-down"[2].ImageRectPosition,
ThemeTag={
ImageColor3="Icon",
},
ImageTransparency=0.7,
}),
})

if am.Icon then
am:SetIcon(am.Icon)
end

local ar=ae("TextLabel",{
BackgroundTransparency=1,
TextXAlignment=am.TextXAlignment,
AutomaticSize="Y",
TextSize=am.TextSize,
TextTransparency=am.TextTransparency,
ThemeTag={
TextColor3="Text",
},
FontFace=Font.new(ac.Font,am.FontWeight),

Text=am.Title,
Size=UDim2.new(1,0,0,0),
TextWrapped=true,
})


local as=ae("Frame",{
Size=UDim2.new(1,0,0,0),
BackgroundTransparency=1,
AutomaticSize="Y",
LayoutOrder=2,
},{
ae("UIListLayout",{
Padding=UDim.new(0,4),
FillDirection="Horizontal",
VerticalAlignment="Center",
}),
})

local function CreateTag(at)
local au=ae("Frame",{
Size=UDim2.new(0,0,0,18),
BackgroundTransparency=0.8,
AutomaticSize="X",
ThemeTag={
BackgroundColor3=at.Color or"Accent",
},
},{
ae("UICorner",{
CornerRadius=UDim.new(0,6),
}),
ae("UIPadding",{
PaddingLeft=UDim.new(0,6),
PaddingRight=UDim.new(0,6),
}),
ae("TextLabel",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
Text=at.Text or"Tag",
TextSize=11,
ThemeTag={
TextColor3="Text",
},
FontFace=Font.new(ac.Font,Enum.FontWeight.Medium),
}),
})
return au
end

local function UpdateTitleSize()
local at=0
if an then
at=at-(am.IconSize+8)
end
if aq.Visible then
at=at-(am.IconSize+8)
end
ar.Size=UDim2.new(1,at,0,0)
end

local function SetHighlight(at)
am.Highlight=at
if at then
if not ao then
ao=ae("Frame",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=0.92,
BorderSizePixel=0,
ZIndex=0,
ThemeTag={
BackgroundColor3="Accent",
},
},{
ae("UICorner",{
CornerRadius=al.Window.ElementConfig.UICorner,
}),
})
ao.Parent=ap
end
ai(
ao,
0.2,
{BackgroundTransparency=0.88},
Enum.EasingStyle.Quad,
Enum.EasingDirection.Out
):Play()
elseif ao then
ai(
ao,
0.2,
{BackgroundTransparency=1},
Enum.EasingStyle.Quad,
Enum.EasingDirection.Out
):Play()
end
end

local at=ac.NewRoundFrame(al.Window.ElementConfig.UICorner,"Squircle",{
Size=UDim2.new(1,0,0,0),
BackgroundTransparency=1,
Parent=al.Parent,
ClipsDescendants=true,
AutomaticSize="Y",
ImageTransparency=am.Box and 0.93 or 1,
ThemeTag={
ImageColor3="Text",
},
},{
ae("TextButton",{
Size=UDim2.new(1,0,0,Expandable and 0 or am.HeaderSize),
BackgroundTransparency=1,
AutomaticSize=Expandable and nil or"Y",
Text="",
Name="Top",
},{
am.Box and ae("UIPadding",{
PaddingLeft=UDim.new(0,al.Window.ElementConfig.UIPadding),
PaddingRight=UDim.new(0,al.Window.ElementConfig.UIPadding),
})or nil,
an,
ae("Frame",{
Size=UDim2.new(0,0,0,0),
BackgroundTransparency=1,
AutomaticSize="XY",
LayoutOrder=1,
},{
ar,
as,
ae("UIListLayout",{
Padding=UDim.new(0,6),
FillDirection="Vertical",
VerticalAlignment="Center",
}),
}),
ae("UIListLayout",{
Padding=UDim.new(0,8),
FillDirection="Horizontal",
VerticalAlignment="Center",
HorizontalAlignment="Left",
}),
aq,
}),
ae("Frame",{
BackgroundTransparency=1,
Size=UDim2.new(1,0,0,0),
AutomaticSize="Y",
Name="Content",
Visible=false,
Position=UDim2.new(0,0,0,am.HeaderSize),
},{
am.Box and ae("UIPadding",{
PaddingLeft=UDim.new(0,al.Window.ElementConfig.UIPadding),
PaddingRight=UDim.new(0,al.Window.ElementConfig.UIPadding),
PaddingBottom=UDim.new(0,al.Window.ElementConfig.UIPadding),
})or nil,
ae("UIListLayout",{
FillDirection="Vertical",
Padding=UDim.new(0,al.Tab.Gap),
VerticalAlignment="Top",
}),
}),
})

local au=al.ElementsModule

au.Load(am,at.Content,au.Elements,al.Window,al.WindUI,function()
if not am.Expandable then
am.Expandable=true
aq.Visible=true
UpdateTitleSize()
end
end,au,al.UIScale,al.Tab)

UpdateTitleSize()


if#am.Tags>0 then
for av,aw in ipairs(am.Tags)do
CreateTag(aw).Parent=as
end
end

function am.SetTitle(av,aw)
ar.Text=aw
end

function am.SetTags(av,aw)
am.Tags=aw or{}

for ax,ay in pairs(as:GetChildren())do
if ay:IsA"Frame"then
ay:Destroy()
end
end

for ax,ay in ipairs(am.Tags)do
CreateTag(ay).Parent=as
end
end

function am.SetHighlight(av,aw)
SetHighlight(aw)
end

function am.AddTag(av,aw)
table.insert(am.Tags,aw)
CreateTag(aw).Parent=as
end

function am.RemoveTag(av,aw)
if am.Tags[aw]then
table.remove(am.Tags,aw)
local ax=as:GetChildren()
if ax[aw]and ax[aw]:IsA"Frame"then
ax[aw]:Destroy()
end
end
end

function am.Destroy(av)
for aw,ax in next,am.Elements do
ax:Destroy()
end

at:Destroy()
end


local av


local function updateSectionSize()
if am.Opened then
ai(at,0.33,{
Size=UDim2.new(1,0,0,am.HeaderSize+(at.Content.AbsoluteSize.Y/al.UIScale)),
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end
end

function am.Open(aw)
if am.Expandable then
am.Opened=true
ai(at,0.33,{
Size=UDim2.new(1,0,0,am.HeaderSize+(at.Content.AbsoluteSize.Y/al.UIScale)),
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()

ai(aq.ImageLabel,0.1,{Rotation=180},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()


if not av then
av=at.Content:GetPropertyChangedSignal"AbsoluteSize":Connect(function()
updateSectionSize()
end)
end
end
end

function am.Close(aw)
if am.Expandable then
am.Opened=false
ai(at,0.26,{
Size=UDim2.new(1,0,0,am.HeaderSize),
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
ai(aq.ImageLabel,0.1,{Rotation=0},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()


if av then
av:Disconnect()
av=nil
end
end
end

ac.AddSignal(at.Top.MouseButton1Click,function()
if am.Expandable then
if am.Opened then
am:Close()
else
am:Open()
end
end
end)

task.spawn(function()
task.wait()
if am.Expandable then
at.Size=UDim2.new(1,0,0,am.HeaderSize)
at.AutomaticSize="None"
at.Top.Size=UDim2.new(1,0,0,am.HeaderSize)
at.Top.AutomaticSize="None"
at.Content.Visible=true
end
if am.Opened then
am:Open()
end
end)

return am.__type,am
end

return aj
end
function z.O()
local ac=z.load"a"
local ae=ac.New

local ai={}

function ai.New(aj,ak)
local al=ae("Frame",{
Size=UDim2.new(1,0,0,1),
Position=UDim2.new(0.5,0,0.5,0),
AnchorPoint=Vector2.new(0.5,0.5),
BackgroundTransparency=0.9,
ThemeTag={
BackgroundColor3="Text",
},
})
local am=ae("Frame",{
Parent=ak.Parent,
Size=UDim2.new(1,-7,0,7),
BackgroundTransparency=1,
},{
al,
})

return"Divider",{__type="Divider",ElementFrame=am}
end

return ai
end
function z.P()
local ac=z.load"a"
local ae=ac.New

local ai={}

function ai.New(aj,ak)
local al=ae("Frame",{
Parent=ak.Parent,
Size=UDim2.new(1,-7,0,7*(ak.Columns or 1)),
BackgroundTransparency=1,
})

return"Space",{__type="Space",ElementFrame=al}
end

return ai
end
function z.Q()
local ac=z.load"a"
local ae=ac.New

local ai={}

local function ParseAspectRatio(aj)
if type(aj)=="string"then
local ak,al=aj:match"(%d+):(%d+)"
if ak and al then
return tonumber(ak)/tonumber(al)
end
elseif type(aj)=="number"then
return aj
end
return nil
end

function ai.New(aj,ak)
local al={
__type="Image",
Image=ak.Image or"",
AspectRatio=ak.AspectRatio or"16:9",
Radius=ak.Radius or ak.Window.ElementConfig.UICorner,
}
local am=ac.Image(al.Image,al.Image,al.Radius,ak.Window.Folder,"Image",false)
am.Parent=ak.Parent
am.Size=UDim2.new(1,0,0,0)
am.BackgroundTransparency=1

local an=ParseAspectRatio(ak.AspectRatio)
local ao

if an then
ao=ae("UIAspectRatioConstraint",{
Parent=am,
AspectRatio=an,
AspectType="ScaleWithParentSize",
DominantAxis="Width",
})
end

function al.Destroy(aq)
am:Destroy()
end

return al.__type,al
end

return ai
end
function z.R()
return{
Elements={
Paragraph=z.load"z",
Button=z.load"A",
Toggle=z.load"D",
Slider=z.load"E",
Keybind=z.load"F",
Input=z.load"G",
Dropdown=z.load"I",
Code=z.load"L",
Colorpicker=z.load"M",
Section=z.load"N",
Divider=z.load"O",
Space=z.load"P",
Image=z.load"Q",
},
Load=function(ac,ae,ai,aj,ak,al,am,an,ao)
for aq,ar in next,ai do
ac[aq]=function(as,at)
at=at or{}
at.Tab=ao or ac
at.ParentTable=ac
at.Index=#ac.Elements+1
at.GlobalIndex=#aj.AllElements+1
at.Parent=ae
at.Window=aj
at.WindUI=ak
at.UIScale=an
at.ElementsModule=am local
au, av=ar:New(at)

local aw
for ax,ay in pairs(av)do
if typeof(ay)=="table"and ax:match"Frame$"then
aw=ay
break
end
end

if aw then
av.ElementFrame=aw.UIElements.Main
function av.SetTitle(ax,ay)
aw:SetTitle(ay)
end
function av.SetDesc(ax,ay)
aw:SetDesc(ay)
end
function av.Highlight(ax)
aw:Highlight()
end
function av.Destroy(ax)
table.remove(aj.AllElements,at.GlobalIndex)
table.remove(ac.Elements,at.Index)
table.remove(ao.Elements,at.Index)
ac:UpdateAllElementShapes(ac)

aw:Destroy()
end
end

aj.AllElements[at.Index]=av
ac.Elements[at.Index]=av
if ao then
ao.Elements[at.Index]=av
end

if aj.NewElements then
ac:UpdateAllElementShapes(ac)
end

if al then
al()
end
return av
end
end
function ac.UpdateAllElementShapes(aq,ar)
for as,at in next,ar.Elements do
local au
for av,aw in pairs(at)do
if typeof(aw)=="table"and av:match"Frame$"then
au=aw
break
end
end

if au then
au.Index=as
if au.UpdateShape then
au.UpdateShape(ar)
end
end
end
end
end,
}
end
function z.S()
local ac=r

local ae=z.load"a"
local ai=ae.New
local aj=ae.Tween

local ak=z.load"x".New
local al=z.load"t".New

local am={

Tabs={},
Containers={},
SelectedTab=nil,
TabCount=0,
ToolTipParent=nil,
TabHighlight=nil,

OnChangeFunc=function(am)end,
}

function am.Init(an,ao,aq,ar)
Window=an
WindUI=ao
am.ToolTipParent=aq
am.TabHighlight=ar
return am
end

function am.New(an,ao)
local aq={
__type="Tab",
Title=an.Title or"Tab",
Desc=an.Desc,
Icon=an.Icon,
IconThemed=an.IconThemed,
Locked=an.Locked,
ShowTabTitle=an.ShowTabTitle,
Selected=false,
Index=nil,
Parent=an.Parent,
UIElements={},
Elements={},
ContainerFrame=nil,
UICorner=Window.UICorner-(Window.UIPadding/2),

Gap=Window.NewElements and 1 or 6,
}

am.TabCount=am.TabCount+1

local ar=am.TabCount
aq.Index=ar

aq.UIElements.Main=ae.NewRoundFrame(aq.UICorner,"Squircle",{
BackgroundTransparency=1,
Size=UDim2.new(1,-7,0,0),
AutomaticSize="Y",
Parent=an.Parent,
ThemeTag={
ImageColor3="Text",
},
ImageTransparency=1,
},{
ae.NewRoundFrame(aq.UICorner,"SquircleOutline",{
Size=UDim2.new(1,0,1,0),
ThemeTag={
ImageColor3="Text",
},
ImageTransparency=1,
Name="Outline",
},{
ai("UIGradient",{
Rotation=80,
Color=ColorSequence.new{
ColorSequenceKeypoint.new(0.0,Color3.fromRGB(255,255,255)),
ColorSequenceKeypoint.new(0.5,Color3.fromRGB(255,255,255)),
ColorSequenceKeypoint.new(1.0,Color3.fromRGB(255,255,255)),
},
Transparency=NumberSequence.new{
NumberSequenceKeypoint.new(0.0,0.1),
NumberSequenceKeypoint.new(0.5,1),
NumberSequenceKeypoint.new(1.0,0.1),
},
}),
}),
ae.NewRoundFrame(aq.UICorner,"Squircle",{
Size=UDim2.new(1,0,0,0),
AutomaticSize="Y",
ThemeTag={
ImageColor3="Text",
},
ImageTransparency=1,
Name="Frame",
},{
ai("UIListLayout",{
SortOrder="LayoutOrder",
Padding=UDim.new(0,10),
FillDirection="Horizontal",
VerticalAlignment="Center",
}),
ai("TextLabel",{
Text=aq.Title,
ThemeTag={
TextColor3="Text",
},
TextTransparency=not aq.Locked and 0.4 or 0.7,
TextSize=15,
Size=UDim2.new(1,0,0,0),
FontFace=Font.new(ae.Font,Enum.FontWeight.Medium),
TextWrapped=true,
RichText=true,
AutomaticSize="Y",
LayoutOrder=2,
TextXAlignment="Left",
BackgroundTransparency=1,
}),
ai("UIPadding",{
PaddingTop=UDim.new(0,2+(Window.UIPadding/2)),
PaddingLeft=UDim.new(0,4+(Window.UIPadding/2)),
PaddingRight=UDim.new(0,4+(Window.UIPadding/2)),
PaddingBottom=UDim.new(0,2+(Window.UIPadding/2)),
}),
}),
},true)

local as=0
local at
local au

if aq.Icon then
at=ae.Image(aq.Icon,aq.Icon..":"..aq.Title,0,Window.Folder,aq.__type,true,aq.IconThemed)
at.Size=UDim2.new(0,16,0,16)
at.Parent=aq.UIElements.Main.Frame
at.ImageLabel.ImageTransparency=not aq.Locked and 0 or 0.7
aq.UIElements.Main.Frame.TextLabel.Size=UDim2.new(1,-30,0,0)
as=-30

aq.UIElements.Icon=at

au=ae.Image(aq.Icon,aq.Icon..":"..aq.Title,0,Window.Folder,aq.__type,true,aq.IconThemed)
au.Size=UDim2.new(0,16,0,16)
au.ImageLabel.ImageTransparency=not aq.Locked and 0 or 0.7
as=-30
end

function aq.SetTabTitle(av,aw)
pcall(function()
aq.UIElements.Main.Frame.TextLabel.Text=aw
end)
end

aq.UIElements.ContainerFrame=ai("ScrollingFrame",{
Size=UDim2.new(1,0,1,aq.ShowTabTitle and-((Window.UIPadding*2.4)+12)or 0),
BackgroundTransparency=1,
ScrollBarThickness=0,
ElasticBehavior="Never",
CanvasSize=UDim2.new(0,0,0,0),
AnchorPoint=Vector2.new(0,1),
Position=UDim2.new(0,0,1,0),
AutomaticCanvasSize="Y",

ScrollingDirection="Y",
},{
ai("UIPadding",{
PaddingTop=UDim.new(0,not Window.HidePanelBackground and 20 or 10),
PaddingLeft=UDim.new(0,not Window.HidePanelBackground and 20 or 10),
PaddingRight=UDim.new(0,not Window.HidePanelBackground and 20 or 10),
PaddingBottom=UDim.new(0,not Window.HidePanelBackground and 20 or 10),
}),
ai("UIListLayout",{
SortOrder="LayoutOrder",
Padding=UDim.new(0,aq.Gap),
HorizontalAlignment="Center",
}),
})

aq.UIElements.ContainerFrameCanvas=ai("Frame",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
Visible=false,
Parent=Window.UIElements.MainBar,
ZIndex=5,
},{
aq.UIElements.ContainerFrame,
ai("Frame",{
Size=UDim2.new(1,0,0,((Window.UIPadding*2.4)+12)),
BackgroundTransparency=1,
Visible=aq.ShowTabTitle or false,
Name="TabTitle",
},{
au,
ai("TextLabel",{
Text=aq.Title,
ThemeTag={
TextColor3="Text",
},
TextSize=20,
TextTransparency=0.1,
Size=UDim2.new(1,-as,1,0),
FontFace=Font.new(ae.Font,Enum.FontWeight.SemiBold),
TextTruncate="AtEnd",
RichText=true,
LayoutOrder=2,
TextXAlignment="Left",
BackgroundTransparency=1,
}),
ai("UIPadding",{
PaddingTop=UDim.new(0,20),
PaddingLeft=UDim.new(0,20),
PaddingRight=UDim.new(0,20),
PaddingBottom=UDim.new(0,20),
}),
ai("UIListLayout",{
SortOrder="LayoutOrder",
Padding=UDim.new(0,10),
FillDirection="Horizontal",
VerticalAlignment="Center",
}),
}),
ai("Frame",{
Size=UDim2.new(1,0,0,1),
BackgroundTransparency=0.9,
ThemeTag={
BackgroundColor3="Text",
},
Position=UDim2.new(0,0,0,((Window.UIPadding*2.4)+12)),
Visible=aq.ShowTabTitle or false,
}),
})

am.Containers[ar]=aq.UIElements.ContainerFrameCanvas
am.Tabs[ar]=aq

aq.ContainerFrame=ContainerFrameCanvas

ae.AddSignal(aq.UIElements.Main.MouseButton1Click,function()
if not aq.Locked then
am:SelectTab(ar)
end
end)

if Window.ScrollBarEnabled then
al(aq.UIElements.ContainerFrame,aq.UIElements.ContainerFrameCanvas,Window,3)
end

local av
local aw
local ax
local ay=false

if aq.Desc then
ae.AddSignal(aq.UIElements.Main.InputBegan,function()
ay=true
aw=task.spawn(function()
task.wait(0.35)
if ay and not av then
av=ak(aq.Desc,am.ToolTipParent)

local function updatePosition()
if av then
av.Container.Position=UDim2.new(0,ac.X,0,ac.Y-20)
end
end

updatePosition()
ax=ac.Move:Connect(updatePosition)
av:Open()
end
end)
end)
end

ae.AddSignal(aq.UIElements.Main.MouseEnter,function()
if not aq.Locked then
aj(aq.UIElements.Main.Frame,0.08,{ImageTransparency=0.97}):Play()
end
end)
ae.AddSignal(aq.UIElements.Main.InputEnded,function()
if aq.Desc then
ay=false
if aw then
task.cancel(aw)
aw=nil
end
if ax then
ax:Disconnect()
ax=nil
end
if av then
av:Close()
av=nil
end
end

if not aq.Locked then
aj(aq.UIElements.Main.Frame,0.08,{ImageTransparency=1}):Play()
end
end)

function aq.ScrollToTheElement(az,aA)
aq.UIElements.ContainerFrame.ScrollingEnabled=false
aj(aq.UIElements.ContainerFrame,0.45,{
CanvasPosition=Vector2.new(
0,

aq.Elements[aA].ElementFrame.AbsolutePosition.Y
-aq.UIElements.ContainerFrame.AbsolutePosition.Y
-aq.UIElements.ContainerFrame.UIPadding.PaddingTop.Offset
),
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()

task.spawn(function()
task.wait(0.48)

if aq.Elements[aA].Highlight then
aq.Elements[aA]:Highlight()
aq.UIElements.ContainerFrame.ScrollingEnabled=true
end
end)

return aq
end

aq.ElementsModule=z.load"R"

aq.ElementsModule.Load(
aq,
aq.UIElements.ContainerFrame,
aq.ElementsModule.Elements,
Window,
WindUI,
nil,
aq.ElementsModule,
ao
)

function aq.LockAll(az)
for aA,aB in next,Window.AllElements do
if aB.Tab and aB.Tab.Index and aB.Tab.Index==aq.Index and aB.Lock then
aB:Lock()
end
end
end
function aq.UnlockAll(az)
for aA,aB in next,Window.AllElements do
if aB.Tab and aB.Tab.Index and aB.Tab.Index==aq.Index and aB.Unlock then
aB:Unlock()
end
end
end
function aq.GetLocked(az)
local aA={}

for aB,aC in next,Window.AllElements do
if aC.Tab and aC.Tab.Index and aC.Tab.Index==aq.Index and aC.Locked==true then
table.insert(aA,aC)
end
end

return aA
end
function aq.GetUnlocked(az)
local aA={}

for aB,aC in next,Window.AllElements do
if aC.Tab and aC.Tab.Index and aC.Tab.Index==aq.Index and aC.Locked==false then
table.insert(aA,aC)
end
end

return aA
end

function aq.Select(az)
return am:SelectTab(aq.Index)
end

task.spawn(function()
local az=ai("Frame",{
BackgroundTransparency=1,
Size=UDim2.new(1,0,1,-Window.UIElements.Main.Main.Topbar.AbsoluteSize.Y),
Parent=aq.UIElements.ContainerFrame,
},{
ai("UIListLayout",{
Padding=UDim.new(0,8),
SortOrder="LayoutOrder",
VerticalAlignment="Center",
HorizontalAlignment="Center",
FillDirection="Vertical",
}),
ai("ImageLabel",{
Size=UDim2.new(0,48,0,48),
Image=ae.Icon"frown"[1],
ImageRectOffset=ae.Icon"frown"[2].ImageRectPosition,
ImageRectSize=ae.Icon"frown"[2].ImageRectSize,
ThemeTag={
ImageColor3="Icon",
},
BackgroundTransparency=1,
ImageTransparency=0.6,
}),
ai("TextLabel",{
AutomaticSize="XY",
Text="This tab is empty",
ThemeTag={
TextColor3="Text",
},
TextSize=18,
TextTransparency=0.5,
BackgroundTransparency=1,
FontFace=Font.new(ae.Font,Enum.FontWeight.Medium),
}),
})

local aA
aA=ae.AddSignal(aq.UIElements.ContainerFrame.ChildAdded,function()
az.Visible=false
aA:Disconnect()
end)
end)

return aq
end

function am.OnChange(an,ao)
am.OnChangeFunc=ao
end

function am.SelectTab(an,ao)
if not am.Tabs[ao].Locked then
am.SelectedTab=ao

for aq,ar in next,am.Tabs do
if not ar.Locked then
aj(ar.UIElements.Main,0.15,{ImageTransparency=1}):Play()
aj(ar.UIElements.Main.Outline,0.15,{ImageTransparency=1}):Play()
aj(ar.UIElements.Main.Frame.TextLabel,0.15,{TextTransparency=0.3}):Play()
if ar.UIElements.Icon then
aj(ar.UIElements.Icon.ImageLabel,0.15,{ImageTransparency=0.4}):Play()
end
ar.Selected=false
end
end
aj(am.Tabs[ao].UIElements.Main,0.15,{ImageTransparency=0.95}):Play()
aj(am.Tabs[ao].UIElements.Main.Outline,0.15,{ImageTransparency=0.85}):Play()
aj(am.Tabs[ao].UIElements.Main.Frame.TextLabel,0.15,{TextTransparency=0}):Play()
if am.Tabs[ao].UIElements.Icon then
aj(am.Tabs[ao].UIElements.Icon.ImageLabel,0.15,{ImageTransparency=0.1}):Play()
end
am.Tabs[ao].Selected=true

task.spawn(function()
for aq,ar in next,am.Containers do
ar.AnchorPoint=Vector2.new(0,0.05)
ar.Visible=false
end
am.Containers[ao].Visible=true
aj(
am.Containers[ao],
0.15,
{AnchorPoint=Vector2.new(0,0)},
Enum.EasingStyle.Quart,
Enum.EasingDirection.Out
):Play()
end)

am.OnChangeFunc(ao)
end
end

return am
end
function z.T()
local ac={}

local ae=z.load"a"
local ai=ae.New
local aj=ae.Tween

local ak=z.load"S"

function ac.New(al,am,an,ao,aq)
local ar={
Title=al.Title or"Section",
Icon=al.Icon,
IconThemed=al.IconThemed,
Opened=al.Opened or false,

HeaderSize=42,
IconSize=18,

Expandable=false,
}

local as
if ar.Icon then
as=ae.Image(ar.Icon,ar.Icon,0,an,"Section",true,ar.IconThemed)

as.Size=UDim2.new(0,ar.IconSize,0,ar.IconSize)
as.ImageLabel.ImageTransparency=0.25
end

local at=ai("Frame",{
Size=UDim2.new(0,ar.IconSize,0,ar.IconSize),
BackgroundTransparency=1,
Visible=false,
},{
ai("ImageLabel",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
Image=ae.Icon"chevron-down"[1],
ImageRectSize=ae.Icon"chevron-down"[2].ImageRectSize,
ImageRectOffset=ae.Icon"chevron-down"[2].ImageRectPosition,
ThemeTag={
ImageColor3="Icon",
},
ImageTransparency=0.7,
}),
})

local au=ai("Frame",{
Size=UDim2.new(1,0,0,ar.HeaderSize),
BackgroundTransparency=1,
Parent=am,
ClipsDescendants=true,
},{
ai("TextButton",{
Size=UDim2.new(1,0,0,ar.HeaderSize),
BackgroundTransparency=1,
Text="",
},{
as,
ai("TextLabel",{
Text=ar.Title,
TextXAlignment="Left",
Size=UDim2.new(1,as and(-ar.IconSize-10)*2 or(-ar.IconSize-10),1,0),
ThemeTag={
TextColor3="Text",
},
FontFace=Font.new(ae.Font,Enum.FontWeight.SemiBold),
TextSize=14,
BackgroundTransparency=1,
TextTransparency=0.7,

TextWrapped=true,
}),
ai("UIListLayout",{
FillDirection="Horizontal",
VerticalAlignment="Center",
Padding=UDim.new(0,10),
}),
at,
ai("UIPadding",{
PaddingLeft=UDim.new(0,11),
PaddingRight=UDim.new(0,11),
}),
}),
ai("Frame",{
BackgroundTransparency=1,
Size=UDim2.new(1,0,0,0),
AutomaticSize="Y",
Name="Content",
Visible=true,
Position=UDim2.new(0,0,0,ar.HeaderSize),
},{
ai("UIListLayout",{
FillDirection="Vertical",
Padding=UDim.new(0,aq.Gap),
VerticalAlignment="Bottom",
}),
}),
})

function ar.Tab(av,aw)
if not ar.Expandable then
ar.Expandable=true
at.Visible=true
end
aw.Parent=au.Content
return ak.New(aw,ao)
end

function ar.Open(av)
if ar.Expandable then
ar.Opened=true
aj(au,0.33,{
Size=UDim2.new(1,0,0,ar.HeaderSize+(au.Content.AbsoluteSize.Y/ao)),
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()

aj(at.ImageLabel,0.1,{Rotation=180},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end
end
function ar.Close(av)
if ar.Expandable then
ar.Opened=false
aj(au,0.26,{
Size=UDim2.new(1,0,0,ar.HeaderSize),
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
aj(at.ImageLabel,0.1,{Rotation=0},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end
end

ae.AddSignal(au.TextButton.MouseButton1Click,function()
if ar.Expandable then
if ar.Opened then
ar:Close()
else
ar:Open()
end
end
end)

if ar.Opened then
task.spawn(function()
task.wait()
ar:Open()
end)
end

return ar
end

return ac
end
function z.U()
return{
Tab="table-of-contents",
Paragraph="type",
Button="square-mouse-pointer",
Toggle="toggle-right",
Slider="sliders-horizontal",
Keybind="command",
Input="text-cursor-input",
Dropdown="chevrons-up-down",
Code="terminal",
Colorpicker="palette",
}
end
function z.V()
local ac={
Margin=8,
Padding=9,
}

local ae=z.load"a"
local ai=ae.New
local aj=ae.Tween

function ac.new(ak,al,am)
local an={
IconSize=18,
Padding=14,
Radius=22,
Width=400,
MaxHeight=380,

Icons=z.load"U",
}

local ao=ai("TextBox",{
Text="",
PlaceholderText="Search...",
ThemeTag={
PlaceholderColor3="Placeholder",
TextColor3="Text",
},
Size=UDim2.new(1,-((an.IconSize*2)+(an.Padding*2)),0,0),
AutomaticSize="Y",
ClipsDescendants=true,
ClearTextOnFocus=false,
BackgroundTransparency=1,
TextXAlignment="Left",
FontFace=Font.new(ae.Font,Enum.FontWeight.Regular),
TextSize=18,
})

local aq=ai("ImageLabel",{
Image=ae.Icon"x"[1],
ImageRectSize=ae.Icon"x"[2].ImageRectSize,
ImageRectOffset=ae.Icon"x"[2].ImageRectPosition,
BackgroundTransparency=1,
ThemeTag={
ImageColor3="Icon",
},
ImageTransparency=0.1,
Size=UDim2.new(0,an.IconSize,0,an.IconSize),
},{
ai("TextButton",{
Size=UDim2.new(1,8,1,8),
BackgroundTransparency=1,
Active=true,
ZIndex=999999999,
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
Text="",
}),
})

local ar=ai("ScrollingFrame",{
Size=UDim2.new(1,0,0,0),
AutomaticCanvasSize="Y",
ScrollingDirection="Y",
ElasticBehavior="Never",
ScrollBarThickness=0,
CanvasSize=UDim2.new(0,0,0,0),
BackgroundTransparency=1,
Visible=false,
},{
ai("UIListLayout",{
Padding=UDim.new(0,0),
FillDirection="Vertical",
}),
ai("UIPadding",{
PaddingTop=UDim.new(0,an.Padding),
PaddingLeft=UDim.new(0,an.Padding),
PaddingRight=UDim.new(0,an.Padding),
PaddingBottom=UDim.new(0,an.Padding),
}),
})

local as=ae.NewRoundFrame(an.Radius,"Squircle",{
Size=UDim2.new(1,0,1,0),
ThemeTag={
ImageColor3="Background",
},
ImageTransparency=0,
},{
ae.NewRoundFrame(an.Radius,"Squircle",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,

Visible=false,
ImageColor3=Color3.new(1,1,1),
ImageTransparency=0.98,
Name="Frame",
},{
ai("Frame",{
Size=UDim2.new(1,0,0,46),
BackgroundTransparency=1,
},{

ai("Frame",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
},{
ai("ImageLabel",{
Image=ae.Icon"search"[1],
ImageRectSize=ae.Icon"search"[2].ImageRectSize,
ImageRectOffset=ae.Icon"search"[2].ImageRectPosition,
BackgroundTransparency=1,
ThemeTag={
ImageColor3="Icon",
},
ImageTransparency=0.1,
Size=UDim2.new(0,an.IconSize,0,an.IconSize),
}),
ao,
aq,
ai("UIListLayout",{
Padding=UDim.new(0,an.Padding),
FillDirection="Horizontal",
VerticalAlignment="Center",
}),
ai("UIPadding",{
PaddingLeft=UDim.new(0,an.Padding),
PaddingRight=UDim.new(0,an.Padding),
}),
}),
}),
ai("Frame",{
BackgroundTransparency=1,
AutomaticSize="Y",
Size=UDim2.new(1,0,0,0),
Name="Results",
},{
ai("Frame",{
Size=UDim2.new(1,0,0,1),
ThemeTag={
BackgroundColor3="Outline",
},
BackgroundTransparency=0.9,
Visible=false,
}),
ar,
ai("UISizeConstraint",{
MaxSize=Vector2.new(an.Width,an.MaxHeight),
}),
}),
ai("UIListLayout",{
Padding=UDim.new(0,0),
FillDirection="Vertical",
}),
}),
})

local at=ai("Frame",{
Size=UDim2.new(0,an.Width,0,0),
AutomaticSize="Y",
Parent=al,
BackgroundTransparency=1,
Position=UDim2.new(0.5,0,0.5,0),
AnchorPoint=Vector2.new(0.5,0.5),
Visible=false,

ZIndex=99999999,
},{
ai("UIScale",{
Scale=0.9,
}),
as,
ae.NewRoundFrame(an.Radius,"SquircleOutline2",{
Size=UDim2.new(1,0,1,0),
ThemeTag={
ImageColor3="Outline",
},
ImageTransparency=1,
},{
ai("UIGradient",{
Rotation=45,
Transparency=NumberSequence.new{
NumberSequenceKeypoint.new(0,0.55),
NumberSequenceKeypoint.new(0.5,0.8),
NumberSequenceKeypoint.new(1,0.6),
},
}),
}),
})

local function CreateSearchTab(au,av,aw,ax,ay,az)
local aA=ai("TextButton",{
Size=UDim2.new(1,0,0,0),
AutomaticSize="Y",
BackgroundTransparency=1,
Parent=ax or nil,
},{
ae.NewRoundFrame(an.Radius-11,"Squircle",{
Size=UDim2.new(1,0,0,0),
Position=UDim2.new(0.5,0,0.5,0),
AnchorPoint=Vector2.new(0.5,0.5),

ThemeTag={
ImageColor3="Text",
},
ImageTransparency=1,
Name="Main",
},{
ae.NewRoundFrame(an.Radius-11,"SquircleOutline2",{
Size=UDim2.new(1,0,1,0),
Position=UDim2.new(0.5,0,0.5,0),
AnchorPoint=Vector2.new(0.5,0.5),
ThemeTag={
ImageColor3="Outline",
},
ImageTransparency=1,
Name="Outline",
},{
ai("UIGradient",{
Rotation=65,
Transparency=NumberSequence.new{
NumberSequenceKeypoint.new(0,0.55),
NumberSequenceKeypoint.new(0.5,0.8),
NumberSequenceKeypoint.new(1,0.6),
},
}),
ai("UIPadding",{
PaddingTop=UDim.new(0,an.Padding-2),
PaddingLeft=UDim.new(0,an.Padding),
PaddingRight=UDim.new(0,an.Padding),
PaddingBottom=UDim.new(0,an.Padding-2),
}),
ai("ImageLabel",{
Image=ae.Icon(aw)[1],
ImageRectSize=ae.Icon(aw)[2].ImageRectSize,
ImageRectOffset=ae.Icon(aw)[2].ImageRectPosition,
BackgroundTransparency=1,
ThemeTag={
ImageColor3="Icon",
},
ImageTransparency=0.1,
Size=UDim2.new(0,an.IconSize,0,an.IconSize),
}),
ai("Frame",{
Size=UDim2.new(1,-an.IconSize-an.Padding,0,0),
BackgroundTransparency=1,
},{
ai("TextLabel",{
Text=au,
ThemeTag={
TextColor3="Text",
},
TextSize=17,
BackgroundTransparency=1,
TextXAlignment="Left",
FontFace=Font.new(ae.Font,Enum.FontWeight.Medium),
Size=UDim2.new(1,0,0,0),
TextTruncate="AtEnd",
AutomaticSize="Y",
Name="Title",
}),
ai("TextLabel",{
Text=av or"",
Visible=av and true or false,
ThemeTag={
TextColor3="Text",
},
TextSize=15,
TextTransparency=0.3,
BackgroundTransparency=1,
TextXAlignment="Left",
FontFace=Font.new(ae.Font,Enum.FontWeight.Medium),
Size=UDim2.new(1,0,0,0),
TextTruncate="AtEnd",
AutomaticSize="Y",
Name="Desc",
})or nil,
ai("UIListLayout",{
Padding=UDim.new(0,6),
FillDirection="Vertical",
}),
}),
ai("UIListLayout",{
Padding=UDim.new(0,an.Padding),
FillDirection="Horizontal",
}),
}),
},true),
ai("Frame",{
Name="ParentContainer",
Size=UDim2.new(1,-an.Padding,0,0),
AutomaticSize="Y",
BackgroundTransparency=1,
Visible=ay,
},{
ae.NewRoundFrame(99,"Squircle",{
Size=UDim2.new(0,2,1,0),
BackgroundTransparency=1,
ThemeTag={
ImageColor3="Text",
},
ImageTransparency=0.9,
}),
ai("Frame",{
Size=UDim2.new(1,-an.Padding-2,0,0),
Position=UDim2.new(0,an.Padding+2,0,0),
BackgroundTransparency=1,
},{
ai("UIListLayout",{
Padding=UDim.new(0,0),
FillDirection="Vertical",
}),
}),
}),
ai("UIListLayout",{
Padding=UDim.new(0,0),
FillDirection="Vertical",
HorizontalAlignment="Right",
}),
})

aA.Main.Size=UDim2.new(
1,
0,
0,
aA.Main.Outline.Frame.Desc.Visible
and(((an.Padding-2)*2)+aA.Main.Outline.Frame.Title.TextBounds.Y+6+aA.Main.Outline.Frame.Desc.TextBounds.Y)
or(((an.Padding-2)*2)+aA.Main.Outline.Frame.Title.TextBounds.Y)
)

ae.AddSignal(aA.Main.MouseEnter,function()
aj(aA.Main,0.04,{ImageTransparency=0.95}):Play()
aj(aA.Main.Outline,0.04,{ImageTransparency=0.7}):Play()
end)
ae.AddSignal(aA.Main.InputEnded,function()
aj(aA.Main,0.08,{ImageTransparency=1}):Play()
aj(aA.Main.Outline,0.08,{ImageTransparency=1}):Play()
end)
ae.AddSignal(aA.Main.MouseButton1Click,function()
if az then
az()
end
end)

return aA
end

local function ContainsText(au,av)
if not av or av==""then
return false
end

if not au or au==""then
return false
end

local aw=string.lower(au)
local ax=string.lower(av)

return string.find(aw,ax,1,true)~=nil
end

local function Search(au)
if not au or au==""then
return{}
end

local av={}
for aw,ax in next,ak.Tabs do
local ay=ContainsText(ax.Title or"",au)
local az={}

for aA,aB in next,ax.Elements do
if aB.__type~="Section"then
local aC=ContainsText(aB.Title or"",au)
local aD=ContainsText(aB.Desc or"",au)

if aC or aD then
az[aA]={
Title=aB.Title,
Desc=aB.Desc,
Original=aB,
__type=aB.__type,
Index=aA,
}
end
end
end

if ay or next(az)~=nil then
av[aw]={
Tab=ax,
Title=ax.Title,
Icon=ax.Icon,
Elements=az,
}
end
end
return av
end

function an.Search(au,av)
av=av or""

local aw=Search(av)

ar.Visible=true
as.Frame.Results.Frame.Visible=true
for ax,ay in next,ar:GetChildren()do
if ay.ClassName~="UIListLayout"and ay.ClassName~="UIPadding"then
ay:Destroy()
end
end

if aw and next(aw)~=nil then
for ax,ay in next,aw do
local az=an.Icons.Tab
local aA=CreateSearchTab(ay.Title,nil,az,ar,true,function()
an:Close()
ak:SelectTab(ax)
end)
if ay.Elements and next(ay.Elements)~=nil then
for aB,aC in next,ay.Elements do
local aD=an.Icons[aC.__type]
CreateSearchTab(
aC.Title,
aC.Desc,
aD,
aA:FindFirstChild"ParentContainer"and aA.ParentContainer.Frame or nil,
false,
function()
an:Close()
ak:SelectTab(ax)
if ay.Tab.ScrollToTheElement then
ay.Tab:ScrollToTheElement(aC.Index)
end
end
)
end
end
end
elseif av~=""then
ai("TextLabel",{
Size=UDim2.new(1,0,0,70),
BackgroundTransparency=1,
Text="No results found",
TextSize=16,
ThemeTag={
TextColor3="Text",
},
TextTransparency=0.2,
BackgroundTransparency=1,
FontFace=Font.new(ae.Font,Enum.FontWeight.Medium),
Parent=ar,
Name="NotFound",
})
else
ar.Visible=false
as.Frame.Results.Frame.Visible=false
end
end

ae.AddSignal(ao:GetPropertyChangedSignal"Text",function()
an:Search(ao.Text)
end)

ae.AddSignal(ar.UIListLayout:GetPropertyChangedSignal"AbsoluteContentSize",function()
aj(ar,0.06,{
Size=UDim2.new(
1,
0,
0,
math.clamp(ar.UIListLayout.AbsoluteContentSize.Y+(an.Padding*2),0,an.MaxHeight)
),
},Enum.EasingStyle.Quint,Enum.EasingDirection.InOut):Play()
end)

function an.Open(au)
task.spawn(function()
as.Frame.Visible=true
at.Visible=true
aj(at.UIScale,0.12,{Scale=1},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end)
end

function an.Close(au)
task.spawn(function()
am()
as.Frame.Visible=false
aj(at.UIScale,0.12,{Scale=1},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()

task.wait(0.12)
at.Visible=false
end)
end

ae.AddSignal(aq.TextButton.MouseButton1Click,function()
an:Close()
end)

an:Open()

return an
end

return ac
end
function z.W()
local ac=f

local ae=workspace.CurrentCamera

local ai=z.load"a"
local aj=ai.New
aj=function(...)
local ak={...}
local al,am=pcall(ai.New,unpack(ak))
if not al then
warn(`[Wind GUI Error]: {tostring(am)}`)
end
return am
end
local ak=ai.Tween

local al=z.load"s".New
local am=z.load"i".New
local an=z.load"t".New
local ao=z.load"u"

local aq=z.load"v"

return function(ar)
local as={
Title=ar.Title or"UI Library",
Author=ar.Author,
Icon=ar.Icon,
IconThemed=ar.IconThemed,
Folder=ar.Folder,
Resizable=ar.Resizable,
Background=ar.Background,
BackgroundImageTransparency=ar.BackgroundImageTransparency or 0,
User=ar.User or{},

Size=ar.Size,

MinSize=ar.MinSize or Vector2.new(560,350),
MaxSize=ar.MaxSize or Vector2.new(850,560),

ToggleKey=ar.ToggleKey,
Transparent=ar.Transparent or false,
HideSearchBar=ar.HideSearchBar,
ScrollBarEnabled=ar.ScrollBarEnabled or false,
SideBarWidth=ar.SideBarWidth or 200,

NewElements=ar.NewElements or false,
HidePanelBackground=ar.HidePanelBackground or false,
AutoScale=ar.AutoScale,
OpenButton=ar.OpenButton,

Position=UDim2.new(0.5,0,0.5,0),
IconSize=ar.IconSize or 22,
UICorner=16,
UIPadding=14,
UIElements={},
CanDropdown=true,
Closed=false,
Parent=ar.Parent,
Destroyed=false,
IsFullscreen=false,
CanResize=false,
IsOpenButtonEnabled=true,

ConfigManager=nil,

CurrentTab=nil,
TabModule=nil,

OnOpenCallback=nil,
OnCloseCallback=nil,
OnDestroyCallback=nil,

IsPC=false,

Gap=5,

TopBarButtons={},
AllElements={},

ElementConfig={},
}

as.ElementConfig={
UIPadding=as.NewElements and 10 or 13,
UICorner=as.NewElements and 23 or 12,
}

local at=as.Size or UDim2.new(0,580,0,460)
as.Size=UDim2.new(
at.X.Scale,
math.clamp(at.X.Offset,as.MinSize.X,as.MaxSize.X),
at.Y.Scale,
math.clamp(at.Y.Offset,as.MinSize.Y,as.MaxSize.Y)
)

if as.HideSearchBar~=false then
as.HideSearchBar=true
end
if as.AutoScale~=false then
as.AutoScale=true
end
if as.Resizable~=false then
as.CanResize=true
as.Resizable=true
end

if as.Folder then
makefolder("WindUI/"..as.Folder)
end

local au=aj("UICorner",{
CornerRadius=UDim.new(0,as.UICorner),
})

if as.Folder then
as.ConfigManager=aq:Init(as)
end

local av=aj("Frame",{
Size=UDim2.new(0,32,0,32),
Position=UDim2.new(1,0,1,0),
AnchorPoint=Vector2.new(0.5,0.5),
BackgroundTransparency=1,
ZIndex=99,
Active=true,
},{
aj("ImageLabel",{
Size=UDim2.new(0,96,0,96),
BackgroundTransparency=1,
Image="rbxassetid://120997033468887",
Position=UDim2.new(0.5,-16,0.5,-16),
AnchorPoint=Vector2.new(0.5,0.5),
ImageTransparency=1,
}),
})
local aw=ai.NewRoundFrame(as.UICorner,"Squircle",{
Size=UDim2.new(1,0,1,0),
ImageTransparency=1,
ImageColor3=Color3.new(0,0,0),
ZIndex=98,
Active=false,
},{
aj("ImageLabel",{
Size=UDim2.new(0,70,0,70),
Image=ai.Icon"expand"[1],
ImageRectOffset=ai.Icon"expand"[2].ImageRectPosition,
ImageRectSize=ai.Icon"expand"[2].ImageRectSize,
BackgroundTransparency=1,
Position=UDim2.new(0.5,0,0.5,0),
AnchorPoint=Vector2.new(0.5,0.5),
ImageTransparency=1,
}),
})

local ax=ai.NewRoundFrame(as.UICorner,"Squircle",{
Size=UDim2.new(1,0,1,0),
ImageTransparency=1,
ImageColor3=Color3.new(0,0,0),
ZIndex=999,
Active=false,
})

as.UIElements.SideBar=aj("ScrollingFrame",{
Size=UDim2.new(
1,
as.ScrollBarEnabled and-3-(as.UIPadding/2)or 0,
1,
not as.HideSearchBar and-45 or 0
),
Position=UDim2.new(0,0,1,0),
AnchorPoint=Vector2.new(0,1),
BackgroundTransparency=1,
ScrollBarThickness=0,
ElasticBehavior="Never",
CanvasSize=UDim2.new(0,0,0,0),
AutomaticCanvasSize="Y",
ScrollingDirection="Y",
ClipsDescendants=true,
VerticalScrollBarPosition="Left",
},{
aj("Frame",{
BackgroundTransparency=1,
AutomaticSize="Y",
Size=UDim2.new(1,0,0,0),
Name="Frame",
},{
aj("UIPadding",{
PaddingTop=UDim.new(0,as.UIPadding/2),

PaddingBottom=UDim.new(0,as.UIPadding/2),
}),
aj("UIListLayout",{
SortOrder="LayoutOrder",
Padding=UDim.new(0,as.Gap),
}),
}),
aj("UIPadding",{

PaddingLeft=UDim.new(0,as.UIPadding/2),
PaddingRight=UDim.new(0,as.UIPadding/2),
}),
})

as.UIElements.SideBarContainer=aj("Frame",{
Size=UDim2.new(0,as.SideBarWidth,1,as.User.Enabled and-94-(as.UIPadding*2)or-52),
Position=UDim2.new(0,0,0,52),
BackgroundTransparency=1,
Visible=true,
},{
aj("Frame",{
Name="Content",
BackgroundTransparency=1,
Size=UDim2.new(1,0,1,not as.HideSearchBar and-45-as.UIPadding/2 or 0),
Position=UDim2.new(0,0,1,0),
AnchorPoint=Vector2.new(0,1),
}),
as.UIElements.SideBar,
})

if as.ScrollBarEnabled then
an(as.UIElements.SideBar,as.UIElements.SideBarContainer.Content,as,3)
end

as.UIElements.MainBar=aj("Frame",{
Size=UDim2.new(1,-as.UIElements.SideBarContainer.AbsoluteSize.X,1,-52),
Position=UDim2.new(1,0,1,0),
AnchorPoint=Vector2.new(1,1),
BackgroundTransparency=1,
},{
ai.NewRoundFrame(as.UICorner-(as.UIPadding/2),"Squircle",{
Size=UDim2.new(1,0,1,0),
ImageColor3=Color3.new(1,1,1),
ZIndex=3,
ImageTransparency=0.95,
Name="Background",
Visible=not as.HidePanelBackground,
}),
aj("UIPadding",{
PaddingTop=UDim.new(0,as.UIPadding/2),
PaddingLeft=UDim.new(0,as.UIPadding/2),
PaddingRight=UDim.new(0,as.UIPadding/2),
PaddingBottom=UDim.new(0,as.UIPadding/2),
}),
})

local ay=aj("ImageLabel",{
Image="rbxassetid://8992230677",
ImageColor3=Color3.new(0,0,0),
ImageTransparency=1,
Size=UDim2.new(1,120,1,116),
Position=UDim2.new(0,-60,0,-58),
ScaleType="Slice",
SliceCenter=Rect.new(99,99,99,99),
BackgroundTransparency=1,
ZIndex=-999999999999999,
Name="Blur",
})

if ac.TouchEnabled and not ac.KeyboardEnabled then
as.IsPC=false
elseif ac.KeyboardEnabled then
as.IsPC=true
else
as.IsPC=nil
end

local az
if as.User then
local function GetUserThumb()local
aA=d:GetUserThumbnailAsync(
as.User.Anonymous and 1 or p.UserId,
Enum.ThumbnailType.HeadShot,
Enum.ThumbnailSize.Size420x420
)
return aA
end

az=aj("TextButton",{
Size=UDim2.new(
0,
as.UIElements.SideBarContainer.AbsoluteSize.X-(as.UIPadding/2),
0,
42+as.UIPadding
),
Position=UDim2.new(0,as.UIPadding/2,1,-(as.UIPadding/2)),
AnchorPoint=Vector2.new(0,1),
BackgroundTransparency=1,
Visible=as.User.Enabled or false,
},{
ai.NewRoundFrame(as.UICorner-(as.UIPadding/2),"SquircleOutline",{
Size=UDim2.new(1,0,1,0),
ThemeTag={
ImageColor3="Text",
},
ImageTransparency=1,
Name="Outline",
},{
aj("UIGradient",{
Rotation=78,
Color=ColorSequence.new{
ColorSequenceKeypoint.new(0.0,Color3.fromRGB(255,255,255)),
ColorSequenceKeypoint.new(0.5,Color3.fromRGB(255,255,255)),
ColorSequenceKeypoint.new(1.0,Color3.fromRGB(255,255,255)),
},
Transparency=NumberSequence.new{
NumberSequenceKeypoint.new(0.0,0.1),
NumberSequenceKeypoint.new(0.5,1),
NumberSequenceKeypoint.new(1.0,0.1),
},
}),
}),
ai.NewRoundFrame(as.UICorner-(as.UIPadding/2),"Squircle",{
Size=UDim2.new(1,0,1,0),
ThemeTag={
ImageColor3="Text",
},
ImageTransparency=1,
Name="UserIcon",
},{
aj("ImageLabel",{
Image=GetUserThumb(),
BackgroundTransparency=1,
Size=UDim2.new(0,42,0,42),
ThemeTag={
BackgroundColor3="Text",
},
BackgroundTransparency=0.93,
},{
aj("UICorner",{
CornerRadius=UDim.new(1,0),
}),
}),
aj("Frame",{
AutomaticSize="XY",
BackgroundTransparency=1,
},{
aj("TextLabel",{
Text=as.User.Anonymous and"Anonymous"or d.LocalPlayer.DisplayName,
TextSize=17,
ThemeTag={
TextColor3="Text",
},
FontFace=Font.new(ai.Font,Enum.FontWeight.SemiBold),
AutomaticSize="Y",
BackgroundTransparency=1,
Size=UDim2.new(1,-27,0,0),
TextTruncate="AtEnd",
TextXAlignment="Left",
Name="DisplayName",
}),
aj("TextLabel",{
Text=as.User.Anonymous and"anonymous"or d.LocalPlayer.Name,
TextSize=15,
TextTransparency=0.6,
ThemeTag={
TextColor3="Text",
},
FontFace=Font.new(ai.Font,Enum.FontWeight.Medium),
AutomaticSize="Y",
BackgroundTransparency=1,
Size=UDim2.new(1,-27,0,0),
TextTruncate="AtEnd",
TextXAlignment="Left",
Name="UserName",
}),
aj("UIListLayout",{
Padding=UDim.new(0,4),
HorizontalAlignment="Left",
}),
}),
aj("UIListLayout",{
Padding=UDim.new(0,as.UIPadding),
FillDirection="Horizontal",
VerticalAlignment="Center",
}),
aj("UIPadding",{
PaddingLeft=UDim.new(0,as.UIPadding/2),
PaddingRight=UDim.new(0,as.UIPadding/2),
}),
}),
})

function as.User.Enable(aA)
as.User.Enabled=true
ak(
as.UIElements.SideBarContainer,
0.25,
{Size=UDim2.new(0,as.SideBarWidth,1,-94-(as.UIPadding*2))},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
az.Visible=true
end
function as.User.Disable(aA)
as.User.Enabled=false
ak(
as.UIElements.SideBarContainer,
0.25,
{Size=UDim2.new(0,as.SideBarWidth,1,-52)},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
az.Visible=false
end
function as.User.SetAnonymous(aA,aB)
if aB~=false then
aB=true
end
as.User.Anonymous=aB
az.UserIcon.ImageLabel.Image=GetUserThumb()
az.UserIcon.Frame.DisplayName.Text=aB and"Anonymous"or d.LocalPlayer.DisplayName
az.UserIcon.Frame.UserName.Text=aB and"anonymous"or d.LocalPlayer.Name
end

if as.User.Enabled then
as.User:Enable()
else
as.User:Disable()
end

if as.User.Callback then
ai.AddSignal(az.MouseButton1Click,function()
as.User.Callback()
end)
ai.AddSignal(az.MouseEnter,function()
ak(az.UserIcon,0.04,{ImageTransparency=0.95}):Play()
ak(az.Outline,0.04,{ImageTransparency=0.85}):Play()
end)
ai.AddSignal(az.InputEnded,function()
ak(az.UserIcon,0.04,{ImageTransparency=1}):Play()
ak(az.Outline,0.04,{ImageTransparency=1}):Play()
end)
end
end

local aA
local aB

local aC=false
local aD

local aE=typeof(as.Background)=="string"and string.match(as.Background,"^video:(.+)")or nil
local aF=typeof(as.Background)=="string"and not aE and string.match(as.Background,"^https?://.+")
or nil

local function SanitizeFilename(aG)
aG=aG:gsub('[%s/\\:*?"<>|]+',"-")
aG=aG:gsub("[^%w%-_%.]","")
return aG
end

if typeof(as.Background)=="string"and aE then
aC=true

if string.find(aE,"http")then
local aG=as.Folder.."/Assets/."..SanitizeFilename(aE)..".webm"
if not isfile(aG)then
local aH,aI=pcall(function()
local aH=ai.Request{Url=aE,Method="GET"}
writefile(aG,aH.Body)
end)
if not aH then
warn("[ Window.Background ] Failed to download video: "..tostring(aI))
return
end
end

local aH,aI=pcall(function()
return getcustomasset(aG)
end)
if not aH then
warn("[ Window.Background ] Failed to load custom asset: "..tostring(aI))
return
end
aE=aI
end

aD=aj("VideoFrame",{
BackgroundTransparency=1,
Size=UDim2.new(1,0,1,0),
Video=aE,
Looped=true,
Volume=0,
},{
aj("UICorner",{
CornerRadius=UDim.new(0,as.UICorner),
}),
})
aD:Play()
elseif aF then
local aG=as.Folder.."/Assets/."..SanitizeFilename(aF)..".png"
if not isfile(aG)then
local aH,aI=pcall(function()
local aH=ai.Request{Url=aF,Method="GET"}
writefile(aG,aH.Body)
end)
if not aH then
warn("[ Window.Background ] Failed to download image: "..tostring(aI))
return
end
end

local aH,aI=pcall(function()
return getcustomasset(aG)
end)
if not aH then
warn("[ Window.Background ] Failed to load custom asset: "..tostring(aI))
return
end

aD=aj("ImageLabel",{
BackgroundTransparency=1,
Size=UDim2.new(1,0,1,0),
Image=aI,
ImageTransparency=0,
ScaleType="Crop",
},{
aj("UICorner",{
CornerRadius=UDim.new(0,as.UICorner),
}),
})
elseif as.Background then
aD=aj("ImageLabel",{
BackgroundTransparency=1,
Size=UDim2.new(1,0,1,0),
Image=typeof(as.Background)=="string"and as.Background or"",
ImageTransparency=1,
ScaleType="Crop",
},{
aj("UICorner",{
CornerRadius=UDim.new(0,as.UICorner),
}),
})
end

local aG=ai.NewRoundFrame(99,"Squircle",{
ImageTransparency=0.8,
ImageColor3=Color3.new(1,1,1),
Size=UDim2.new(0,0,0,4),
Position=UDim2.new(0.5,0,1,4),
AnchorPoint=Vector2.new(0.5,0),
},{
aj("TextButton",{
Size=UDim2.new(1,12,1,12),
BackgroundTransparency=1,
Position=UDim2.new(0.5,0,0.5,0),
AnchorPoint=Vector2.new(0.5,0.5),
Active=true,
ZIndex=99,
Name="Frame",
}),
})

function createAuthor(aH)
return aj("TextLabel",{
Text=aH,
FontFace=Font.new(ai.Font,Enum.FontWeight.Medium),
BackgroundTransparency=1,
TextTransparency=0.35,
AutomaticSize="XY",
Parent=as.UIElements.Main and as.UIElements.Main.Main.Topbar.Left.Title,
TextXAlignment="Left",
TextSize=13,
LayoutOrder=2,
ThemeTag={
TextColor3="Text",
},
Name="Author",
})
end

local aH
local aI

if as.Author then
aH=createAuthor(as.Author)
end

local aJ=aj("TextLabel",{
Text=as.Title,
FontFace=Font.new(ai.Font,Enum.FontWeight.SemiBold),
BackgroundTransparency=1,
AutomaticSize="XY",
Name="Title",
TextXAlignment="Left",
TextSize=16,
ThemeTag={
TextColor3="Text",
},
})

as.UIElements.Main=aj("Frame",{
Size=as.Size,
Position=as.Position,
BackgroundTransparency=1,
Parent=ar.Parent,
AnchorPoint=Vector2.new(0.5,0.5),
Active=true,
},{

ay,
ai.NewRoundFrame(as.UICorner,"Squircle",{
ImageTransparency=1,
Size=UDim2.new(1,0,1,-240),
AnchorPoint=Vector2.new(0.5,0.5),
Position=UDim2.new(0.5,0,0.5,0),
Name="Background",
ThemeTag={
ImageColor3="Background",
},
},{
aD,
aG,
av,
}),
UIStroke,
au,
aw,
ax,
aj("Frame",{
Size=UDim2.new(1,0,1,0),
BackgroundTransparency=1,
Name="Main",

Visible=false,
ZIndex=97,
},{
aj("UICorner",{
CornerRadius=UDim.new(0,as.UICorner),
}),
as.UIElements.SideBarContainer,
as.UIElements.MainBar,

az,

aB,
aj("Frame",{
Size=UDim2.new(1,0,0,52),
BackgroundTransparency=1,
BackgroundColor3=Color3.fromRGB(50,50,50),
Name="Topbar",
},{
aA,

aj("Frame",{
AutomaticSize="X",
Size=UDim2.new(0,0,1,0),
BackgroundTransparency=1,
Name="Left",
},{
aj("UIListLayout",{
Padding=UDim.new(0,as.UIPadding+4),
SortOrder="LayoutOrder",
FillDirection="Horizontal",
VerticalAlignment="Center",
}),
aj("Frame",{
AutomaticSize="XY",
BackgroundTransparency=1,
Name="Title",
Size=UDim2.new(0,0,1,0),
LayoutOrder=2,
},{
aj("UIListLayout",{
Padding=UDim.new(0,0),
SortOrder="LayoutOrder",
FillDirection="Vertical",
VerticalAlignment="Center",
}),
aJ,
aH,
}),
aj("UIPadding",{
PaddingLeft=UDim.new(0,4),
}),
}),
aj("ScrollingFrame",{
Name="Center",
BackgroundTransparency=1,
AutomaticSize="Y",
ScrollBarThickness=0,
ScrollingDirection="X",
AutomaticCanvasSize="X",
CanvasSize=UDim2.new(0,0,0,0),
Size=UDim2.new(0,0,1,0),
AnchorPoint=Vector2.new(0,0.5),
Position=UDim2.new(0,0,0.5,0),
Visible=false,
},{
aj("UIListLayout",{
FillDirection="Horizontal",
VerticalAlignment="Center",
HorizontalAlignment="Left",
Padding=UDim.new(0,as.UIPadding/2),
}),
}),
aj("Frame",{
AutomaticSize="XY",
BackgroundTransparency=1,
Position=UDim2.new(1,0,0.5,0),
AnchorPoint=Vector2.new(1,0.5),
Name="Right",
},{
aj("UIListLayout",{
Padding=UDim.new(0,9),
FillDirection="Horizontal",
SortOrder="LayoutOrder",
}),
}),
aj("UIPadding",{
PaddingTop=UDim.new(0,as.UIPadding),
PaddingLeft=UDim.new(0,as.UIPadding),
PaddingRight=UDim.new(0,8),
PaddingBottom=UDim.new(0,as.UIPadding),
}),
}),
}),
})

ai.AddSignal(as.UIElements.Main.Main.Topbar.Left:GetPropertyChangedSignal"AbsoluteSize",function()
local aK=0
local aL=as.UIElements.Main.Main.Topbar.Right.UIListLayout.AbsoluteContentSize.X
if aJ and aH then
aK=math.max(aJ.TextBounds.X,aH.TextBounds.X)
else
aK=aJ.TextBounds.X
end
if aI then
aK=aK+as.IconSize+as.UIPadding+4
end
as.UIElements.Main.Main.Topbar.Center.Position=UDim2.new(0,aK+as.UIPadding,0.5,0)
as.UIElements.Main.Main.Topbar.Center.Size=UDim2.new(1,-aK-aL-(as.UIPadding*2),1,0)
end)

function as.CreateTopbarButton(aK,aL,aM,aN,aO,aP)
local aQ=ai.Image(aM,aM,0,as.Folder,"TopbarIcon",true,aP)
aQ.Size=UDim2.new(0,16,0,16)
aQ.AnchorPoint=Vector2.new(0.5,0.5)
aQ.Position=UDim2.new(0.5,0,0.5,0)

local aR=ai.NewRoundFrame(9,"Squircle",{
Size=UDim2.new(0,36,0,36),
LayoutOrder=aO or 999,
Parent=as.UIElements.Main.Main.Topbar.Right,

ZIndex=9999,
ThemeTag={
ImageColor3="Text",
},
ImageTransparency=1,
},{
ai.NewRoundFrame(9,"SquircleOutline",{
Size=UDim2.new(1,0,1,0),
ThemeTag={
ImageColor3="Text",
},
ImageTransparency=1,
Name="Outline",
},{
aj("UIGradient",{
Rotation=45,
Color=ColorSequence.new{
ColorSequenceKeypoint.new(0.0,Color3.fromRGB(255,255,255)),
ColorSequenceKeypoint.new(0.5,Color3.fromRGB(255,255,255)),
ColorSequenceKeypoint.new(1.0,Color3.fromRGB(255,255,255)),
},
Transparency=NumberSequence.new{
NumberSequenceKeypoint.new(0.0,0.1),
NumberSequenceKeypoint.new(0.5,1),
NumberSequenceKeypoint.new(1.0,0.1),
},
}),
}),
aQ,
},true)

as.TopBarButtons[100-aO]={
Name=aL,
Object=aR,
}

ai.AddSignal(aR.MouseButton1Click,function()
aN()
end)
ai.AddSignal(aR.MouseEnter,function()
ak(aR,0.15,{ImageTransparency=0.93}):Play()
ak(aR.Outline,0.15,{ImageTransparency=0.75}):Play()
end)
ai.AddSignal(aR.MouseLeave,function()
ak(aR,0.1,{ImageTransparency=1}):Play()
ak(aR.Outline,0.1,{ImageTransparency=1}):Play()
end)

return aR
end

local aK=ai.Drag(as.UIElements.Main,{as.UIElements.Main.Main.Topbar,aG.Frame},function(aK,aL)
if not as.Closed then
if aK and aL==aG.Frame then
ak(aG,0.1,{ImageTransparency=0.35}):Play()
else
ak(aG,0.2,{ImageTransparency=0.8}):Play()
end
as.Position=as.UIElements.Main.Position
as.Dragging=aK
end
end)

if not aC and as.Background and typeof(as.Background)=="table"then
local aL=aj"UIGradient"
for aM,aN in next,as.Background do
aL[aM]=aN
end

as.UIElements.BackgroundGradient=ai.NewRoundFrame(as.UICorner,"Squircle",{
Size=UDim2.new(1,0,1,0),
Parent=as.UIElements.Main.Background,
ImageTransparency=as.Transparent and ar.WindUI.TransparencyValue or 0,
},{
aL,
})
end

as.OpenButtonMain=z.load"w".New(as)

task.spawn(function()
if as.Icon then
aI=ai.Image(as.Icon,as.Title,0,as.Folder,"Window",true,as.IconThemed)
aI.Parent=as.UIElements.Main.Main.Topbar.Left
aI.Size=UDim2.new(0,as.IconSize,0,as.IconSize)

as.OpenButtonMain:SetIcon(as.Icon)
else
as.OpenButtonMain:SetIcon(as.Icon)
end
end)
































































































































local function AddDraggableMenu(aL,aM)
local aN=ai.New("Frame",{
AutomaticSize="Y",
Position=UDim2.fromOffset(6,6),
Size=UDim2.fromOffset(0,0),
BackgroundTransparency=1,
Parent=aM,
ZIndex=999,
},{
ai.NewRoundFrame(as.UICorner,"SquircleOutline",{
Size=UDim2.new(1,0,1,0),
ThemeTag={
ImageColor3="Outline",
},
}),
})
ai.AddThemeObject(aN,{BackgroundColor3="Background"})

local aO=ai.New("Frame",{
Position=UDim2.fromOffset(2,2),
Size=UDim2.new(1,-4,1,-4),
ThemeTag={
BackgroundColor3="Background",
},
Parent=aN,
},{
ai.New("UICorner",{
CornerRadius=UDim.new(0,as.UICorner-1),
}),
ai.New("Frame",{
Position=UDim2.fromOffset(0,34),
Size=UDim2.new(1,0,0,1),
ThemeTag={
BackgroundColor3="Text",
},
}),
})

local aP=ai.New("TextLabel",{
Size=UDim2.new(1,0,0,34),
Text=aL,
TextXAlignment="Left",
TextSize=15,
FontFace=Font.new(ai.Font,Enum.FontWeight.Medium),
ThemeTag={
TextColor3="Text",
},
BackgroundTransparency=1,
Parent=aO,
},{
ai.New("UIPadding",{
PaddingLeft=UDim.new(0,12),
PaddingRight=UDim.new(0,12),
}),
})

local aQ=ai.New("Frame",{
Position=UDim2.fromOffset(0,35),
Size=UDim2.new(1,0,1,-35),
BackgroundTransparency=1,
Parent=aO,
},{
ai.New("UIListLayout",{
Padding=UDim.new(0,7),
}),
ai.New("UIPadding",{
PaddingBottom=UDim.new(0,7),
PaddingLeft=UDim.new(0,7),
PaddingRight=UDim.new(0,7),
PaddingTop=UDim.new(0,7),
}),
})

ai.Drag(aN,{aP},nil)

return aN,aQ,aP
end

as.KeybindFrame,as.KeybindContainer,as.KeybindLabel=AddDraggableMenu("Keybinds",as.UIElements.Main)
as.KeybindFrame.AnchorPoint=Vector2.new(0,0.5)
as.KeybindFrame.Position=UDim2.new(0,6,0.5,0)
as.KeybindFrame.Visible=false
as.KeybindFrame.AutomaticSize="Y"

local aL=ai.New("TextButton",{
Size=UDim2.new(0,20,0,20),
Position=UDim2.new(1,-12,0,7),
AnchorPoint=Vector2.new(1,0),
BackgroundTransparency=1,
Text="x",
TextYAlignment=Enum.TextYAlignment.Center,
Parent=as.KeybindLabel,
},{
ai.Image("x","close",0,as.Folder,"KeybindClose",true),
ai.New("UICorner",{
CornerRadius=UDim.new(0,10),
}),
})

ai.AddSignal(aL.MouseButton1Click,function()
as.KeybindFrame.Visible=false
end)





function as.AddKeybind(aM,aN,aO,aP)
local aQ=ai.New("Frame",{
Size=UDim2.new(1,0,0,20),
BackgroundTransparency=1,
Parent=as.KeybindContainer,
},{
ai.New("TextLabel",{
Size=UDim2.new(1,-60,1,0),
BackgroundTransparency=1,
Text=aN,
TextXAlignment="Left",
TextSize=14,
FontFace=Font.new(ai.Font,Enum.FontWeight.Medium),
ThemeTag={
TextColor3="Text",
},
}),
ai.New("TextButton",{
Size=UDim2.new(0,50,1,0),
Position=UDim2.new(1,-50,0,0),
BackgroundTransparency=1,
Text=aO or"None",
TextSize=12,
FontFace=Font.new(ai.Font,Enum.FontWeight.SemiBold),
ThemeTag={
TextColor3="Accent",
},
}),
})

ai.AddSignal(aQ.TextButton.MouseButton1Click,function()
if aP then
aP()
end
end)

as.KeybindFrame.Size=UDim2.new(0,300,0,as.KeybindFrame.AbsoluteSize.Y+18)
end

shared.KEYBIND_FRAME_WIND_UI_ADD_KEYBIND_FUNCTION=function(aM,aN,aO)
as:AddKeybind(aM,aN,aO)
end

function as.SetToggleKey(aM,aN)
as.ToggleKey=aN
end

function as.SetTitle(aM,aN)
as.Title=aN
aJ.Text=aN
end

function as.SetAuthor(aM,aN)
as.Author=aN
if not aH then
aH=createAuthor(as.Author)
end

aH.Text=aN
end

function as.SetBackgroundImage(aM,aN)
as.UIElements.Main.Background.ImageLabel.Image=aN
end
function as.SetBackgroundImageTransparency(aM,aN)
if aD and aD:IsA"ImageLabel"then
aD.ImageTransparency=math.floor(aN+0.5)
end
as.BackgroundImageTransparency=math.floor(aN+0.5)
end
function as.SetBackgroundTransparency(aM,aN)
WindUI.TransparencyValue=math.floor(tonumber(aN)+0.5)
as:ToggleTransparency(math.floor(tonumber(aN)+0.5)>0)
end

local aM
local aN
ai.Icon"minimize"
ai.Icon"maximize"

as:CreateTopbarButton("Fullscreen","maximize",function()
as:ToggleFullscreen()
end,998)

function as.ToggleFullscreen(aO)
local aP=as.IsFullscreen

aK:Set(aP)

if not aP then
aM=as.UIElements.Main.Position
aN=as.UIElements.Main.Size

as.CanResize=false
else
if as.Resizable then
as.CanResize=true
end
end

ak(
as.UIElements.Main,
0.45,
{Size=aP and aN or UDim2.new(1,-20,1,-72)},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()

ak(
as.UIElements.Main,
0.45,
{Position=aP and aM or UDim2.new(0.5,0,0.5,26)},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()

as.IsFullscreen=not aP
end

as:CreateTopbarButton("Minimize","minus",function()
as:Close()
task.spawn(function()
task.wait(0.3)
if not as.IsPC and as.IsOpenButtonEnabled then
as.OpenButtonMain:Visible(true)
end
end)
end,997)

function as.OnOpen(aO,aP)
as.OnOpenCallback=aP
end
function as.OnClose(aO,aP)
as.OnCloseCallback=aP
end
function as.OnDestroy(aO,aP)
as.OnDestroyCallback=aP
end

function as.SetIconSize(aO,aP)
local aQ
if typeof(aP)=="number"then
aQ=UDim2.new(0,aP,0,aP)
as.IconSize=aP
elseif typeof(aP)=="UDim2"then
aQ=aP
as.IconSize=aP.X.Offset
end

if aI then
aI.Size=aQ
end
end

function as.Open(aO)
task.spawn(function()
if as.OnOpenCallback then
task.spawn(function()
ai.SafeCallback(as.OnOpenCallback)
end)
end

task.wait(0.06)
as.Closed=false

ak(as.UIElements.Main.Background,0.2,{
ImageTransparency=as.Transparent and ar.WindUI.TransparencyValue or 0,
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()

if as.UIElements.BackgroundGradient then
ak(as.UIElements.BackgroundGradient,0.2,{
ImageTransparency=0,
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end

ak(as.UIElements.Main.Background,0.4,{
Size=UDim2.new(1,0,1,0),
},Enum.EasingStyle.Exponential,Enum.EasingDirection.Out):Play()

if aD then
if aD:IsA"VideoFrame"then
aD.Visible=true
else
ak(aD,0.2,{
ImageTransparency=as.BackgroundImageTransparency,
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end
end

ak(ay,0.25,{ImageTransparency=0.7},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
if UIStroke then
ak(UIStroke,0.25,{Transparency=0.8},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end

task.spawn(function()
task.wait(0.3)
ak(
aG,
0.45,
{Size=UDim2.new(0,200,0,4),ImageTransparency=0.8},
Enum.EasingStyle.Exponential,
Enum.EasingDirection.Out
):Play()
aK:Set(true)
task.wait(0.45)
if as.Resizable then
ak(
av.ImageLabel,
0.45,
{ImageTransparency=0.8},
Enum.EasingStyle.Exponential,
Enum.EasingDirection.Out
):Play()
as.CanResize=true
end
end)

as.CanDropdown=true

as.UIElements.Main.Visible=true
task.spawn(function()
task.wait(0.05)
as.UIElements.Main:WaitForChild"Main".Visible=true
end)
end)
end
function as.Close(aO)
local aP={}

if as.OnCloseCallback then
task.spawn(function()
ai.SafeCallback(as.OnCloseCallback)
end)
end

as.UIElements.Main:WaitForChild"Main".Visible=false

as.CanDropdown=false
as.Closed=true

ak(as.UIElements.Main.Background,0.32,{
ImageTransparency=1,
},Enum.EasingStyle.Quint,Enum.EasingDirection.InOut):Play()
if as.UIElements.BackgroundGradient then
ak(as.UIElements.BackgroundGradient,0.32,{
ImageTransparency=1,
},Enum.EasingStyle.Quint,Enum.EasingDirection.InOut):Play()
end

ak(as.UIElements.Main.Background,0.4,{
Size=UDim2.new(1,0,1,-240),
},Enum.EasingStyle.Exponential,Enum.EasingDirection.InOut):Play()

if aD then
if aD:IsA"VideoFrame"then
aD.Visible=false
else
ak(aD,0.3,{
ImageTransparency=1,
},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end
end
ak(ay,0.25,{ImageTransparency=1},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
if UIStroke then
ak(UIStroke,0.25,{Transparency=1},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
end

ak(
aG,
0.3,
{Size=UDim2.new(0,0,0,4),ImageTransparency=1},
Enum.EasingStyle.Exponential,
Enum.EasingDirection.InOut
):Play()
ak(
av.ImageLabel,
0.3,
{ImageTransparency=1},
Enum.EasingStyle.Exponential,
Enum.EasingDirection.Out
):Play()
aK:Set(false)
as.CanResize=false

task.spawn(function()
task.wait(0.4)
as.UIElements.Main.Visible=false
end)

function aP.Destroy(aQ)
if as.OnDestroyCallback then
task.spawn(function()
ai.SafeCallback(as.OnDestroyCallback)
end)
end

as.Destroyed=true
task.wait(0.4)
ar.WindUI.ScreenGui:Destroy()
ar.WindUI.NotificationGui:Destroy()
ar.WindUI.DropdownGui:Destroy()
end

return aP
end
function as.Destroy(aO)
return as:Close():Destroy()
end
function as.Toggle(aO)
if as.Closed then
as:Open()
else
as:Close()
end
end

function as.ToggleTransparency(aO,aP)
as.Transparent=aP
ar.WindUI.Transparent=aP

as.UIElements.Main.Background.ImageTransparency=aP and ar.WindUI.TransparencyValue or 0

as.UIElements.MainBar.Background.ImageTransparency=aP and 0.97 or 0.95
end

function as.LockAll(aO)
for aP,aQ in next,as.AllElements do
if aQ.Lock then
aQ:Lock()
end
end
end
function as.UnlockAll(aO)
for aP,aQ in next,as.AllElements do
if aQ.Unlock then
aQ:Unlock()
end
end
end
function as.GetLocked(aO)
local aP={}

for aQ,aR in next,as.AllElements do
if aR.Locked then
table.insert(aP,aR)
end
end

return aP
end
function as.GetUnlocked(aO)
local aP={}

for aQ,aR in next,as.AllElements do
if aR.Locked==false then
table.insert(aP,aR)
end
end

return aP
end

function as.GetUIScale(aO,aP)
return ar.WindUI.UIScale
end

function as.SetUIScale(aO,aP)
ar.WindUI.UIScale=aP
ak(ar.WindUI.ScreenGui.UIScale,0.2,{Scale=aP},Enum.EasingStyle.Quint,Enum.EasingDirection.Out):Play()
return as
end

function as.SetToTheCenter(aO)
ak(
as.UIElements.Main,
0.45,
{Position=UDim2.new(0.5,0,0.5,0)},
Enum.EasingStyle.Quint,
Enum.EasingDirection.Out
):Play()
return as
end

do
local aO=40
local aP=ae.ViewportSize
local aQ=as.UIElements.Main.AbsoluteSize

if not as.IsFullscreen and as.AutoScale then
local aR=aP.X-(aO*2)
local A=aP.Y-(aO*2)

local B=aR/aQ.X
local F=A/aQ.Y

local G=math.min(B,F)

local H=0.3
local J=1.0

local L=math.clamp(G,H,J)

local M=as:GetUIScale()or 1
local N=0.05

if math.abs(L-M)>N then
as:SetUIScale(L)
end
end
end

if as.OpenButtonMain and as.OpenButtonMain.Button then
ai.AddSignal(as.OpenButtonMain.Button.TextButton.MouseButton1Click,function()
as.OpenButtonMain:Visible(false)
as:Open()
end)
end

ai.AddSignal(ac.InputBegan,function(aO,aP)
if aP then
return
end

if as.ToggleKey then
if aO.KeyCode==as.ToggleKey then
as:Toggle()
end
end
end)

task.spawn(function()
as:Open()
end)

function as.EditOpenButton(aO,aP)
return as.OpenButtonMain:Edit(aP)
end

if as.OpenButton and typeof(as.OpenButton)=="table"then
as:EditOpenButton(as.OpenButton)
end

local aO=z.load"S"
local aP=z.load"T"
local aQ=aO.Init(as,ar.WindUI,ar.Parent.Parent.ToolTips)
aQ:OnChange(function(aR)
as.CurrentTab=aR
end)

as.TabModule=aO

function as.Tab(aR,A)
A.Parent=as.UIElements.SideBar.Frame
return aQ.New(A,ar.WindUI.UIScale)
end

function as.SelectTab(aR,A)
aQ:SelectTab(A)
end

function as.Section(aR,A)
return aP.New(A,as.UIElements.SideBar.Frame,as.Folder,ar.WindUI.UIScale,as)
end

function as.IsResizable(aR,A)
as.Resizable=A
as.CanResize=A
end

function as.Divider(aR)
local A=aj("Frame",{
Size=UDim2.new(1,0,0,1),
Position=UDim2.new(0.5,0,0,0),
AnchorPoint=Vector2.new(0.5,0),
BackgroundTransparency=0.9,
ThemeTag={
BackgroundColor3="Text",
},
})
local B=aj("Frame",{
Parent=as.UIElements.SideBar.Frame,

Size=UDim2.new(1,-7,0,5),
BackgroundTransparency=1,
},{
A,
})

return B
end

local aR=z.load"k".Init(as,nil)
function as.Dialog(A,B)
local F={
Title=B.Title or"Dialog",
Width=B.Width or 320,
Content=B.Content,
Buttons=B.Buttons or{},

TextPadding=10,
}
local G=aR.Create(false)

G.UIElements.Main.Size=UDim2.new(0,F.Width,0,0)

local H=aj("Frame",{
Size=UDim2.new(1,0,0,0),
AutomaticSize="Y",
BackgroundTransparency=1,
Parent=G.UIElements.Main,
},{
aj("UIListLayout",{
FillDirection="Horizontal",
Padding=UDim.new(0,G.UIPadding),
VerticalAlignment="Center",
}),
aj("UIPadding",{
PaddingTop=UDim.new(0,F.TextPadding/2),
PaddingLeft=UDim.new(0,F.TextPadding/2),
PaddingRight=UDim.new(0,F.TextPadding/2),
}),
})

local J
if B.Icon then
J=ai.Image(B.Icon,F.Title..":"..B.Icon,0,as,"Dialog",true,B.IconThemed)
J.Size=UDim2.new(0,22,0,22)
J.Parent=H
end

G.UIElements.UIListLayout=aj("UIListLayout",{
Padding=UDim.new(0,12),
FillDirection="Vertical",
HorizontalAlignment="Left",
Parent=G.UIElements.Main,
})

aj("UISizeConstraint",{
MinSize=Vector2.new(180,20),
MaxSize=Vector2.new(400,math.huge),
Parent=G.UIElements.Main,
})

G.UIElements.Title=aj("TextLabel",{
Text=F.Title,
TextSize=20,
FontFace=Font.new(ai.Font,Enum.FontWeight.SemiBold),
TextXAlignment="Left",
TextWrapped=true,
RichText=true,
Size=UDim2.new(1,J and-26-G.UIPadding or 0,0,0),
AutomaticSize="Y",
ThemeTag={
TextColor3="Text",
},
BackgroundTransparency=1,
Parent=H,
})
if F.Content then
aj("TextLabel",{
Text=F.Content,
TextSize=18,
TextTransparency=0.4,
TextWrapped=true,
RichText=true,
FontFace=Font.new(ai.Font,Enum.FontWeight.Medium),
TextXAlignment="Left",
Size=UDim2.new(1,0,0,0),
AutomaticSize="Y",
LayoutOrder=2,
ThemeTag={
TextColor3="Text",
},
BackgroundTransparency=1,
Parent=G.UIElements.Main,
},{
aj("UIPadding",{
PaddingLeft=UDim.new(0,F.TextPadding/2),
PaddingRight=UDim.new(0,F.TextPadding/2),
PaddingBottom=UDim.new(0,F.TextPadding/2),
}),
})
end

local L=aj("UIListLayout",{
Padding=UDim.new(0,6),
FillDirection="Horizontal",
HorizontalAlignment="Right",
})

local M=aj("Frame",{
Size=UDim2.new(1,0,0,40),
AutomaticSize="None",
BackgroundTransparency=1,
Parent=G.UIElements.Main,
LayoutOrder=4,
},{
L,
})

local N={}

for O,P in next,F.Buttons do
local Q=am(P.Title,P.Icon,P.Callback,P.Variant,M,G,false)
table.insert(N,Q)
end

local function CheckButtonsOverflow()
L.FillDirection=Enum.FillDirection.Horizontal
L.HorizontalAlignment=Enum.HorizontalAlignment.Right
L.VerticalAlignment=Enum.VerticalAlignment.Center
M.AutomaticSize=Enum.AutomaticSize.None

for O,P in ipairs(N)do
P.Size=UDim2.new(0,0,1,0)
P.AutomaticSize=Enum.AutomaticSize.X
end

wait()

local O=L.AbsoluteContentSize.X/ar.WindUI.UIScale
local P=M.AbsoluteSize.X/ar.WindUI.UIScale

if O>P then
L.FillDirection=Enum.FillDirection.Vertical
L.HorizontalAlignment=Enum.HorizontalAlignment.Right
L.VerticalAlignment=Enum.VerticalAlignment.Bottom
M.AutomaticSize=Enum.AutomaticSize.Y

for Q,R in ipairs(N)do
R.Size=UDim2.new(1,0,0,40)
R.AutomaticSize=Enum.AutomaticSize.None
end
else
local Q=P-O
if Q>0 then
local R
local S=math.huge

for T,U in ipairs(N)do
local V=U.AbsoluteSize.X/ar.WindUI.UIScale
if V<S then
S=V
R=U
end
end

if R then
R.Size=UDim2.new(0,S+Q,1,0)
R.AutomaticSize=Enum.AutomaticSize.None
end
end
end
end

ai.AddSignal(G.UIElements.Main:GetPropertyChangedSignal"AbsoluteSize",CheckButtonsOverflow)
CheckButtonsOverflow()

wait()
G:Open()

return G
end

as:CreateTopbarButton("Close","x",function()
as:SetToTheCenter()
as:Dialog{

Title="Close Window",
Content="Do you want to close this window? You will not be able to open it again.",
Buttons={
{
Title="Cancel",

Callback=function()end,
Variant="Secondary",
},
{
Title="Close Window",

Callback=function()
as:Close():Destroy()
end,
Variant="Primary",
},
},
}
end,999)

function as.Tag(A,B)
if as.UIElements.Main.Main.Topbar.Center.Visible==false then
as.UIElements.Main.Main.Topbar.Center.Visible=true
end
return ao:New(B,as.UIElements.Main.Main.Topbar.Center)
end

local function startResizing(A)
if as.CanResize then
isResizing=true
aw.Active=true
initialSize=as.UIElements.Main.Size
initialInputPosition=A.Position

ak(av.ImageLabel,0.1,{ImageTransparency=0.35}):Play()

ai.AddSignal(A.Changed,function()
if A.UserInputState==Enum.UserInputState.End then
isResizing=false
aw.Active=false

ak(av.ImageLabel,0.17,{ImageTransparency=0.8}):Play()
end
end)
end
end

ai.AddSignal(av.InputBegan,function(A)
if
A.UserInputType==Enum.UserInputType.MouseButton1
or A.UserInputType==Enum.UserInputType.Touch
then
if as.CanResize then
startResizing(A)
end
end
end)

ai.AddSignal(ac.InputChanged,function(A)
if
A.UserInputType==Enum.UserInputType.MouseMovement
or A.UserInputType==Enum.UserInputType.Touch
then
if isResizing and as.CanResize then
local B=A.Position-initialInputPosition
local F=UDim2.new(0,initialSize.X.Offset+B.X*2,0,initialSize.Y.Offset+B.Y*2)

F=UDim2.new(
F.X.Scale,
math.clamp(F.X.Offset,as.MinSize.X,as.MaxSize.X),
F.Y.Scale,
math.clamp(F.Y.Offset,as.MinSize.Y,as.MaxSize.Y)
)

ak(as.UIElements.Main,0,{
Size=F,
}):Play()

as.Size=F
end
end
end)

local A=0
local B=0.4
local F
local G=0

function onDoubleClick()
as:SetToTheCenter()
end

aG.Frame.MouseButton1Up:Connect(function()
local H=tick()
local J=as.Position

G=G+1

if G==1 then
A=H
F=J

task.spawn(function()
task.wait(B)
if G==1 then
G=0
F=nil
end
end)
elseif G==2 then
if H-A<=B and J==F then
onDoubleClick()
end

G=0
F=nil
A=0
else
G=1
A=H
F=J
end
end)

if not as.HideSearchBar then
local H=z.load"V"
local J=false

local L=al("Search","search",as.UIElements.SideBarContainer,true)
L.Size=UDim2.new(1,-as.UIPadding/2,0,39)
L.Position=UDim2.new(0,as.UIPadding/2,0,as.UIPadding/2)

ai.AddSignal(L.MouseButton1Click,function()
if J then
return
end

H.new(as.TabModule,as.UIElements.Main,function()
J=false
if as.Resizable then
as.CanResize=true
end

ak(ax,0.1,{ImageTransparency=1}):Play()
ax.Active=false
end)
ak(ax,0.1,{ImageTransparency=0.65}):Play()
ax.Active=true

J=true
as.CanResize=false
end)
end

function as.DisableTopbarButtons(H,J)
for L,M in next,J do
for N,O in next,as.TopBarButtons do
if O.Name==M then
O.Object.Visible=false
end
end
end
end

return as
end
end
end

local ac={
Window=nil,
Theme=nil,
Creator=z.load"a",
LocalizationModule=z.load"b",
NotificationModule=z.load"c",
Themes=nil,
Transparent=false,

TransparencyValue=0.15,

UIScale=1,

Version="0.0.0",

Services=z.load"g",

OnThemeChangeFunction=nil,
}

local ae=game:GetService"HttpService"

local ai=ae:JSONDecode(z.load"h")
if ai then
ac.Version=ai.version
end

local aj=z.load"l"local ak=
ac.Services

local al=ac.Creator

local am=al.New local an=
al.Tween

local ao=z.load"p"


local aq=shared.ForcePlayerGui local ar=

not aq and v or(syn and syn.protect_gui)or function()end


local function SafeParentUI(as:Instance,at:Instance|(()->Instance))local
au=pcall(function()
if not at then
at=b
end

local au
if typeof(at)=="function"then
au=at()
else
au=at
end

as.Parent=au
end)

if not(au and as.Parent)then
as.Parent=d.LocalPlayer:WaitForChild("PlayerGui",math.huge)
end
end

local function ParentUI(as:Instance,at:boolean?)
if at then
SafeParentUI(as,b)
return
end

pcall(v,as)
SafeParentUI(as,x)
end local as=

not aq and x and x()
or(not aq and b or p:WaitForChild"PlayerGui")

ac.ScreenGui=am("ScreenGui",{
Name="WindUI",
IgnoreGuiInset=true,
ScreenInsets="None",
},{
am("UIScale",{
Scale=ac.Scale,
}),
am("Folder",{
Name="Window",
}),

am("Folder",{
Name="KeySystem",
}),
am("Folder",{
Name="Popups",
}),
am("Folder",{
Name="ToolTips",
}),
})
ParentUI(ac.ScreenGui)

ac.NotificationGui=am("ScreenGui",{
Name="WindUI/Notifications",
IgnoreGuiInset=true,
})
ParentUI(ac.NotificationGui)

ac.DropdownGui=am("ScreenGui",{
Name="WindUI/Dropdowns",
IgnoreGuiInset=true,
})
ParentUI(ac.DropdownGui)

al.Init(ac)

math.clamp(ac.TransparencyValue,0,1)

local at=ac.NotificationModule.Init(ac.NotificationGui)

function ac.Notify(au,av)
av.Holder=at.Frame
av.Window=ac.Window

return ac.NotificationModule.New(av)
end

function ac.SetNotificationLower(au,av)
at.SetLower(av)
end

function ac.SetFont(au,av)
al.UpdateFont(av)
end

function ac.OnThemeChange(au,av)
ac.OnThemeChangeFunction=av
end

function ac.AddTheme(au,av)
ac.Themes[av.Name]=av
return av
end

function ac.SetTheme(au,av)
if ac.Themes[av]then
ac.Theme=ac.Themes[av]
al.SetTheme(ac.Themes[av])

if ac.OnThemeChangeFunction then
ac.OnThemeChangeFunction(av)
end

return ac.Themes[av]
end
return nil
end

function ac.GetThemes(au)
return ac.Themes
end
function ac.GetCurrentTheme(au)
return ac.Theme.Name
end
function ac.GetTransparency(au)
return ac.Transparent or false
end
function ac.GetWindowSize(au)
return Window.UIElements.Main.Size
end
function ac.Localization(au,av)
return ac.LocalizationModule:New(av,al)
end

function ac.SetLanguage(au,av)
if al.Localization then
return al.SetLanguage(av)
end
return false
end

function ac.ToggleAcrylic(au,av)
if ac.Window and ac.Window.AcrylicPaint and ac.Window.AcrylicPaint.Model then
ac.Window.Acrylic=av
ac.Window.AcrylicPaint.Model.Transparency=av and 0.98 or 1
if av then
ao.Enable()
else
ao.Disable()
end
end
end

function ac.Gradient(au,av,aw)
local ax={}
local ay={}

for az,aA in next,av do
local aB=tonumber(az)
if aB then
aB=math.clamp(aB/100,0,1)
table.insert(ax,ColorSequenceKeypoint.new(aB,aA.Color))
table.insert(ay,NumberSequenceKeypoint.new(aB,aA.Transparency or 0))
end
end

table.sort(ax,function(az,aA)
return az.Time<aA.Time
end)
table.sort(ay,function(az,aA)
return az.Time<aA.Time
end)

if#ax<2 then
error"ColorSequence requires at least 2 keypoints"
end

local az={
Color=ColorSequence.new(ax),
Transparency=NumberSequence.new(ay),
}

if aw then
for aA,aB in pairs(aw)do
az[aA]=aB
end
end

return az
end

function ac.Popup(au,av)
av.WindUI=ac
return z.load"q".new(av)
end

ac.Themes=z.load"r"(ac)

al.Themes=ac.Themes

ac:SetTheme"Dark"
ac:SetLanguage(al.Language)

function ac.CreateWindow(au,av)
local aw=z.load"W"

if not isfolder"WindUI"then
makefolder"WindUI"
end
if av.Folder then
makefolder(av.Folder)
else
makefolder(av.Title)
end

av.WindUI=ac
av.Parent=ac.ScreenGui.Window

if ac.Window then
warn"You cannot create more than one window"
return
end

local ax=true

local ay=ac.Themes[av.Theme or"Dark"]

al.SetTheme(ay)

local az=gethwid or function()
return p.UserId
end

local aA=az()

if av.KeySystem then
ax=false

local function loadKeysystem()
aj.new(av,aA,function(aB)
ax=aB
end)
end

local aB=av.Folder.."/"..aA..".key"

if not av.KeySystem.API then
if av.KeySystem.SaveKey and isfile(aB)then
local aC=readfile(aB)
local aD=(type(av.KeySystem.Key)=="table")and table.find(av.KeySystem.Key,aC)
or tostring(av.KeySystem.Key)==tostring(aC)

if aD then
ax=true
else
loadKeysystem()
end
else
loadKeysystem()
end
else
if isfile(aB)then
local aC=readfile(aB)
local aD=false

for aE,aF in next,av.KeySystem.API do
local aG=ac.Services[aF.Type]
if aG then
local aH={}
for aI,aJ in next,aG.Args do
table.insert(aH,aF[aJ])
end

local aI=aG.New(table.unpack(aH))
local aJ=aI.Verify(aC)
if aJ then
aD=true
break
end
end
end

ax=aD
if not aD then
loadKeysystem()
end
else
loadKeysystem()
end
end

repeat
task.wait()
until ax
end

local aB=aw(av)

ac.Transparent=av.Transparent
ac.Window=aB

if av.Acrylic then
ao.init()
end

return aB
end

return ac