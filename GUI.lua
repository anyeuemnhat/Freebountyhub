-- Free Bounty Hub GUI library. Use as a ModuleScript.
local Library = {}
function Library.new()
    -- FREE BOUNTY HUB | GUI Library V12.
    -- Read-only UI module. No combat, movement or external assets.
    local Players = game:GetService('Players')
    local RunService = game:GetService('RunService')
    local TweenService = game:GetService('TweenService')
    local UIS = game:GetService('UserInputService')
    local player = Players.LocalPlayer
    local pg = player:WaitForChild('PlayerGui')
    for _, name in ipairs({'LEX_BOUNTY_V1','LEX_BOUNTY_V2','LEX_BOUNTY_V21','LEX_BOUNTY_V3','FREE_BOUNTY_HUB'}) do
        local old = pg:FindFirstChild(name)
        if old then old:Destroy() end
    end
    local C = {bg=Color3.fromRGB(12,13,16), card=Color3.fromRGB(29,31,36),
        soft=Color3.fromRGB(48,51,58), text=Color3.fromRGB(249,250,252),
        muted=Color3.fromRGB(181,185,195), line=Color3.fromRGB(223,229,237),
        green=Color3.fromRGB(102,224,167), red=Color3.fromRGB(255,119,137),
        yellow=Color3.fromRGB(241,190,76)}
    local function make(kind,parent,props)
        local o=Instance.new(kind)
        for k,v in pairs(props or {}) do o[k]=v end
        o.Parent=parent
        return o
    end
    local function round(o,r) make('UICorner',o,{CornerRadius=UDim.new(0,r)}) end
    local function frame(p,x,y,w,h,c,r)
        local o=make('Frame',p,{Position=UDim2.fromOffset(x,y),Size=UDim2.fromOffset(w,h),BackgroundColor3=c,BorderSizePixel=0})
        if r then round(o,r) end
        return o
    end
    local function label(p,t,x,y,w,h,s,c,b,right)
        return make('TextLabel',p,{Position=UDim2.fromOffset(x,y),Size=UDim2.fromOffset(w,h),BackgroundTransparency=1,
            Text=t,TextSize=s,TextColor3=c,Font=b and Enum.Font.GothamBold or Enum.Font.GothamMedium,
            TextXAlignment=right and Enum.TextXAlignment.Right or Enum.TextXAlignment.Left,TextTruncate=Enum.TextTruncate.AtEnd,
            TextStrokeColor3=Color3.fromRGB(0,0,0),TextStrokeTransparency=1})
    end
    local function button(p,t,x,y,w,h,primary)
        local o=make('TextButton',p,{Position=UDim2.fromOffset(x,y),Size=UDim2.fromOffset(w,h),Text=t,
            BackgroundColor3=primary and C.text or C.soft,TextColor3=primary and C.bg or C.text,BorderSizePixel=0,
            Font=Enum.Font.GothamBold,TextSize=12,AutoButtonColor=true})
        round(o,7);return o
    end
    local function fmt(n,signed)
        if n==nil then return '--' end
        local s=tostring(math.floor(math.abs(n)+0.5)):reverse():gsub('(%d%d%d)','%1,'):reverse():gsub('^,','')
        return (n<0 and '-' or (signed and n>0 and '+' or ''))..s
    end
    local gui=make('ScreenGui',pg,{Name='FREE_BOUNTY_HUB',ResetOnSpawn=false,DisplayOrder=30,ZIndexBehavior=Enum.ZIndexBehavior.Sibling})
    pcall(function() gui.ScreenInsets=Enum.ScreenInsets.CoreUISafeInsets end)
    local root=frame(gui,0,0,550,314,C.bg,19)
    root.AnchorPoint=Vector2.new(0,0)
    root.BackgroundColor3=C.bg
    root.BackgroundTransparency=.24
    root.ClipsDescendants=true
    make('UIStroke',root,{Color=Color3.fromRGB(255,255,255),Thickness=1,Transparency=.72})
    -- Soft specular layers, full-window and behind all content. No raster textures.
    local banner=frame(root,0,0,550,314,Color3.fromRGB(170,181,201),19)
    banner.BackgroundTransparency=.87;banner.ZIndex=1
    local liquid=make('UIGradient',banner,{Rotation=30,Color=ColorSequence.new(Color3.fromRGB(72,78,89),Color3.fromRGB(238,242,248)),Transparency=NumberSequence.new({NumberSequenceKeypoint.new(0,1),NumberSequenceKeypoint.new(.24,.92),NumberSequenceKeypoint.new(.46,.12),NumberSequenceKeypoint.new(.65,.78),NumberSequenceKeypoint.new(1,1)}),Offset=Vector2.new(-.3,0)})
    local gloss=frame(root,0,0,550,314,Color3.fromRGB(255,255,255),19)
    gloss.BackgroundTransparency=.90;gloss.ZIndex=2
    local sheen=make('UIGradient',gloss,{Rotation=118,Transparency=NumberSequence.new({NumberSequenceKeypoint.new(0,1),NumberSequenceKeypoint.new(.30,1),NumberSequenceKeypoint.new(.48,.40),NumberSequenceKeypoint.new(.63,1),NumberSequenceKeypoint.new(1,1)}),Offset=Vector2.new(.25,0)})
    local scale=make('UIScale',root,{Scale=1})
    local zoom=make('NumberValue',gui,{Value=1})
    -- Symmetric iPhone-style pill: true black, no shiny gradient, responsive child alignment.
    local island=make('TextButton',gui,{Name='DynamicIsland',Size=UDim2.fromOffset(124,24),AnchorPoint=Vector2.new(.5,0),Position=UDim2.new(.5,0,0,3),BackgroundColor3=Color3.fromRGB(3,3,4),BackgroundTransparency=0,BorderSizePixel=0,Text='',AutoButtonColor=false,ZIndex=10,ClipsDescendants=true})
    make('UICorner',island,{CornerRadius=UDim.new(.5,0)})
    local islandDot=frame(island,0,0,5,5,Color3.fromRGB(107,222,163),3)
    islandDot.AnchorPoint=Vector2.new(.5,.5);islandDot.Position=UDim2.new(0,9,.5,0);islandDot.ZIndex=11
    local islandTitle=label(island,'No target',0,0,0,0,10,Color3.fromRGB(248,249,252),true)
    islandTitle.Position=UDim2.new(0,15,0,0);islandTitle.Size=UDim2.new(1,-30,1,0);islandTitle.TextXAlignment=Enum.TextXAlignment.Center;islandTitle.ZIndex=11
    islandTitle.TextScaled=true
    make('UITextSizeConstraint',islandTitle,{MinTextSize=8,MaxTextSize=10})
    local islandStatus=label(island,'Standby',0,0,0,0,8,Color3.fromRGB(174,179,186),true)
    islandStatus.Visible=false;islandStatus.Position=UDim2.new(0,20,0,16);islandStatus.Size=UDim2.new(1,-40,0,11);islandStatus.TextXAlignment=Enum.TextXAlignment.Center;islandStatus.ZIndex=11
    local islandArrow=label(island,'−',0,0,14,18,12,Color3.fromRGB(230,230,234),true)
    islandArrow.AnchorPoint=Vector2.new(.5,.5);islandArrow.Position=UDim2.new(1,-11,.5,0);islandArrow.TextXAlignment=Enum.TextXAlignment.Center;islandArrow.ZIndex=11;islandArrow.Visible=false
    local islandScale=make('UIScale',island,{Scale=1})
    local islandPulse=make('NumberValue',gui,{Value=1})
    local islandBase=1
    local mainFactor,islandFactor=1,1 -- fixed automatic scaling
    local baseScale=1
    local lastViewport,placed,lastBase
    local sizeDirty=true
    local function viewport()
        local v=gui.AbsoluteSize
        if v.X>0 and v.Y>0 then return v end
        local cam=workspace.CurrentCamera
        return cam and cam.ViewportSize or Vector2.new(800,450)
    end
    local function clampPosition(x,y,v)
        local w,h=550*baseScale,314*baseScale
        local top=math.min(3+24*islandBase+8,math.max(0,v.Y-h-8))
        return math.clamp(x,0,math.max(0,v.X-w)),math.clamp(y,top,math.max(top,v.Y-h-4))
    end
    local function fit()
        local v=viewport()
        if v~=lastViewport or sizeDirty then
            local oldView=lastViewport or v
            local oldBase=lastBase or baseScale
            lastViewport=v;sizeDirty=false
            local landscape=v.X>=v.Y
            islandBase=math.max(.35,math.min(math.clamp(math.min(v.X/960,v.Y/550),.70,.92)*islandFactor,(v.X-20)/124,(v.Y-8)/24))
            local reserve=3+24*islandBase+10
            local auto=math.min(v.X*(landscape and .55 or .94)/550,(v.Y-reserve)*(landscape and .69 or .77)/314,1.22)
            local limit=math.max(.05,math.min((v.X-16)/550,(v.Y-reserve-8)/314))
            baseScale=math.max(.05,math.min(auto*mainFactor,limit));lastBase=baseScale
            local x,y=root.Position.X.Offset,root.Position.Y.Offset
            if not placed then
                x=(v.X-550*baseScale)/2;y=reserve+(v.Y-reserve-314*baseScale)/2;placed=true
            else
                x=(x+550*oldBase/2)*v.X/math.max(1,oldView.X)-550*baseScale/2
                y=(y+314*oldBase/2)*v.Y/math.max(1,oldView.Y)-314*baseScale/2
            end
            x,y=clampPosition(x,y,v)
            root.Position=UDim2.fromOffset(x,y)
        end
        islandScale.Scale=islandBase*islandPulse.Value
        local desired=baseScale*zoom.Value
        if math.abs(scale.Scale-desired)>.0001 then scale.Scale=desired end
    end
    fit()
    local lightTime=0
    local fitConn=RunService.RenderStepped:Connect(function(dt)
        fit()
        if root.Visible then
            lightTime=lightTime+dt
            sheen.Offset=Vector2.new(math.sin(lightTime*.31)*.48,0)
            liquid.Offset=Vector2.new(math.sin(lightTime*.22+.8)*.48,math.cos(lightTime*.19)*.12)
        end
    end)
    -- Drag using the header, for both touch and mouse. Clamp after screen rotation.
    local dragInput,dragStart,dragOrigin
    local dragZone=frame(root,62,0,148,39,C.bg)
    dragZone.BackgroundTransparency=1;dragZone.Active=true;dragZone.ZIndex=9
    local dragBegin=dragZone.InputBegan:Connect(function(input)
        if dragInput then return end
        if input.UserInputType==Enum.UserInputType.Touch or input.UserInputType==Enum.UserInputType.MouseButton1 then
            dragInput=input;dragStart=input.Position;dragOrigin=Vector2.new(root.Position.X.Offset,root.Position.Y.Offset)
        end
    end)
    local dragMove=UIS.InputChanged:Connect(function(input)
        if not dragInput then return end
        if input==dragInput or (dragInput.UserInputType==Enum.UserInputType.MouseButton1 and input.UserInputType==Enum.UserInputType.MouseMovement) then
            local delta=input.Position-dragStart
            local x,y=clampPosition(dragOrigin.X+delta.X,dragOrigin.Y+delta.Y,viewport())
            root.Position=UDim2.fromOffset(x,y)
        end
    end)
    local dragEnd=UIS.InputEnded:Connect(function(input)
        if input==dragInput then dragInput=nil end
    end)
    local opened=true
    local animSerial=0
    local zoomTween,islandTween,islandWidthTween
    local function setOpen(v)
        if opened==v then return end
        opened=v;animSerial=animSerial+1
        local ticket=animSerial
        dragInput=nil
        if zoomTween then zoomTween:Cancel() end
        if islandTween then islandTween:Cancel() end
        if islandWidthTween then islandWidthTween:Cancel() end
        if v then root.Visible=true end
        islandArrow.Text=v and '−' or '+'
        islandTitle.TextSize=v and 10 or 9
        zoomTween=TweenService:Create(zoom,TweenInfo.new(v and .25 or .16,v and Enum.EasingStyle.Back or Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{Value=v and 1 or .93})
        zoomTween:Play()
        islandTween=TweenService:Create(islandPulse,TweenInfo.new(.10,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),{Value=.91})
        islandTween:Play()
        task.delay(.10,function()
            if not gui.Parent or ticket~=animSerial then return end
            if not v then root.Visible=false end
            -- The pill shrinks/expands about its center; relative child positions stay balanced.
            local width=v and 124 or 116
            islandWidthTween=TweenService:Create(island,TweenInfo.new(.22,Enum.EasingStyle.Quart,Enum.EasingDirection.Out),{Size=UDim2.fromOffset(width,24)})
            islandWidthTween:Play()
            islandTween=TweenService:Create(islandPulse,TweenInfo.new(.25,Enum.EasingStyle.Back,Enum.EasingDirection.Out),{Value=1})
            islandTween:Play()
        end)
    end
    island.Activated:Connect(function() setOpen(not opened) end)
    gui.Destroying:Connect(function()
        fitConn:Disconnect();dragBegin:Disconnect();dragMove:Disconnect();dragEnd:Disconnect()
        if zoomTween then zoomTween:Cancel() end
        if islandTween then islandTween:Cancel() end
        if islandWidthTween then islandWidthTween:Cancel() end
    end)
    local hide=button(root,'',8,8,20,24,false);hide.BackgroundTransparency=1
    local hideLight=frame(hide,5,7,10,10,C.red,5)
    local pauseDot=button(root,'',28,8,20,24,false);pauseDot.BackgroundTransparency=1
    local pauseLight=frame(pauseDot,5,7,10,10,C.yellow,5)
    local liveDot=frame(root,51,15,10,10,C.green,5)
    label(root,'Free Bounty Hub',66,8,151,25,14,C.text,true)
    local left=frame(root,9,40,265,224,C.card,12)
    local right=frame(root,281,40,260,224,C.card,12)
    local function glass(panel)
        panel.BackgroundTransparency=.55;panel.ZIndex=3
        make('UIStroke',panel,{Color=Color3.fromRGB(255,255,255),Thickness=1,Transparency=.65})
        make('UIGradient',panel,{Rotation=105,Color=ColorSequence.new(Color3.fromRGB(255,255,255),Color3.fromRGB(172,181,198)),Transparency=NumberSequence.new({NumberSequenceKeypoint.new(0,0),NumberSequenceKeypoint.new(.5,.12),NumberSequenceKeypoint.new(1,0)})})
    end
    glass(left);glass(right)
    label(left,'SESSION',13,10,230,17,12,C.text,true)
    local net=label(left,'+0',13,27,239,32,30,C.text,true)
    -- White sparkline is a separate foreground layer; no axes or grid.
    local graphInk=Color3.fromRGB(255,255,255)
    local graphShadow=Color3.fromRGB(13,15,19)
    local plot=frame(left,13,84,239,68,C.card)
    plot.BackgroundTransparency=1;plot.ClipsDescendants=true;plot.ZIndex=3
    local function row(p,y,title)
        label(p,title,13,y,112,17,12,C.text,true)
        return label(p,'--',120,y,p.Size.X.Offset-133,17,12,C.text,true,true)
    end
    local elapsed=row(left,162,'Time elapsed')
    local changes=row(left,181,'Bounty changes')
    local total=row(left,200,'Total bounty')
    label(right,'TARGET',13,10,234,17,12,C.text,true)
    local avatar=make('ImageLabel',right,{Position=UDim2.fromOffset(13,34),Size=UDim2.fromOffset(43,43),BackgroundColor3=C.soft,BorderSizePixel=0})
    round(avatar,25)
    local targetName=label(right,'No target',66,34,181,23,15,C.text,true)
    local targetHandle=label(right,'Waiting for target',66,56,181,17,10,C.muted,false)
    local targetBounty=row(right,99,'Bounty / Honor')
    local targetLevel=row(right,132,'Level')
    local health=row(right,165,'Health')
    local hpTrack=frame(right,13,190,234,5,C.soft,2)
    local hpFill=make('Frame',hpTrack,{BackgroundColor3=C.line,BorderSizePixel=0,Size=UDim2.fromScale(0,1)});round(hpFill,2)
    local gainLoss=label(left,'Gain 0  /  Loss 0',13,59,239,16,10,C.muted,true)
    -- The target panel displays the target supplied by a local caller.
    local selectedTarget=nil
    local activeHunt=false
    local targetSerial=0
    local targetEvent=make('BindableEvent',gui,{Name='SetTarget'})
    local function readNumeric(p,containers,names)
        if not p then return nil end
        for _,containerName in ipairs(containers) do
            local folder=p:FindFirstChild(containerName)
            if folder then
                for _,name in ipairs(names) do
                    local value=folder:FindFirstChild(name)
                    if value and (value:IsA('IntValue') or value:IsA('NumberValue')) then return value.Value end
                end
            end
        end
        return nil
    end
    local function updateTarget()
        local p=selectedTarget
        if not p or p.Parent~=Players then
            targetBounty.Text='--';targetLevel.Text='--';health.Text='--';hpFill.Size=UDim2.fromScale(0,1)
            return
        end
        targetBounty.Text=fmt(readNumeric(p,{'leaderstats','Data'},{'Bounty/Honor','Bounty','Honor'}))
        targetLevel.Text=fmt(readNumeric(p,{'Data','leaderstats'},{'Level','Lv'}))
        local char=p.Character;local hum=char and char:FindFirstChildOfClass('Humanoid')
        local pct=hum and hum.MaxHealth>0 and math.clamp(hum.Health/hum.MaxHealth,0,1) or nil
        health.Text=pct and string.format('%d%%',math.floor(pct*100+.5)) or '--'
        hpFill.Size=UDim2.fromScale(pct or 0,1)
        hpFill.BackgroundColor3=pct and (pct<.3 and C.red or C.green) or C.muted
    end
    local function updateIslandTarget(paused)
        local p=selectedTarget
        if p and p.Parent==Players then
            islandTitle.Text=(paused and 'Pause: ' or (activeHunt and 'Săn: ' or 'Target: '))..p.Name
            islandDot.BackgroundColor3=paused and C.yellow or (activeHunt and C.green or C.muted)
        else
            islandTitle.Text=paused and 'Paused' or 'No target'
            islandDot.BackgroundColor3=paused and C.yellow or C.muted
        end
    end
    local function setTarget(p,hunting)
        if typeof(p)~='Instance' or not p:IsA('Player') or p.Parent~=Players or p==player then p=nil end
        if p==selectedTarget then
            activeHunt=p~=nil and hunting==true;updateTarget();return
        end
        selectedTarget=p;activeHunt=p~=nil and hunting==true;targetSerial=targetSerial+1
        local ticket=targetSerial
        avatar.Image=''
        targetName.Text=p and p.DisplayName or 'No target'
        targetHandle.Text=p and ('@'..p.Name) or 'Waiting for target'
        updateTarget()
        if p then
            task.spawn(function()
                local ok,img=pcall(function() return Players:GetUserThumbnailAsync(p.UserId,Enum.ThumbnailType.HeadShot,Enum.ThumbnailSize.Size100x100) end)
                if ok and avatar.Parent and ticket==targetSerial then avatar.Image=img end
            end)
        end
    end
    local reset=button(root,'Reset',9,274,100,30,false)
    local pause=button(root,'Pause',441,274,100,30,false)
    for _,b in ipairs({reset,pause}) do
        b.BackgroundTransparency=.22
        make('UIStroke',b,{Color=Color3.fromRGB(255,255,255),Thickness=1,Transparency=.85})
    end
    -- Keep content above the full-window background (sibling Z ordering).
    for _,child in ipairs(root:GetChildren()) do
        if child:IsA('GuiObject') and child~=banner and child~=gloss and child~=dragZone then
            child.ZIndex=3
        end
    end
    dragZone.ZIndex=9
    local settingsTab=button(root,'Settings',225,8,100,25,false);settingsTab.ZIndex=10
    settingsTab.BackgroundTransparency=.18
    -- Reserved page for PvP options. The main controller can populate this container.
    local settings=frame(root,9,40,532,224,C.card,12)
    glass(settings);settings.ZIndex=20;settings.Active=true;settings.Visible=false
    local function showSettings(open)
        settings.Visible=open
        left.Visible=not open;right.Visible=not open
        settingsTab.Text=open and 'Dashboard' or 'Settings'
        settingsTab.BackgroundColor3=open and C.text or C.soft
        settingsTab.TextColor3=open and C.bg or C.text
    end
    settingsTab.Activated:Connect(function() showSettings(not settings.Visible) end)
    local pauseEvent=make('BindableEvent',gui,{Name='PauseChanged'})
    local state={base=nil,current=nil,gain=0,loss=0,count=0,history={},paused=false,seconds=0}
    local function findBounty()
        for _,folderName in ipairs({'leaderstats','Data'}) do
            local stats=player:FindFirstChild(folderName)
            if stats then
                for _,name in ipairs({'Bounty/Honor','Bounty','Honor'}) do
                    local v=stats:FindFirstChild(name)
                    if v and (v:IsA('IntValue') or v:IsA('NumberValue')) then return v end
                end
            end
        end
    end
    local function readBounty()
        local value=findBounty()
        return value and value.Value or nil
    end
    -- Persistent line geometry; interpolate only when the history changes.
    local N, W, H, DURATION = 48, 239, 68, 0.18
    local segments, shadows, currentY, fromY, targetY = {}, {}, {}, {}, {}
    local age, animating, visible = 0, false, false
    local lastHistory = nil
    for i=1,N do
        local shadow=frame(plot,0,0,1,4.6,graphShadow);shadow.AnchorPoint=Vector2.new(.5,.5);shadow.Visible=false;shadow.ZIndex=4;shadows[i]=shadow
        local seg=frame(plot,0,0,1,2.8,graphInk)
        seg.AnchorPoint=Vector2.new(.5,.5);seg.Visible=false;seg.ZIndex=5
        segments[i]=seg
    end
    local dot=frame(plot,0,0,7,7,graphInk,4)
    dot.ZIndex=6;make('UIStroke',dot,{Color=graphShadow,Thickness=1.5})
    dot.AnchorPoint=Vector2.new(.5,.5);dot.Visible=false
    local function drawSpark()
        local step=(W-9)/N
        for i=1,N do
            local y1,y2=currentY[i],currentY[i+1]
            local dy=y2-y1;local seg=segments[i]
            seg.Position=UDim2.fromOffset(4+(i-.5)*step,(y1+y2)/2)
            seg.Size=UDim2.fromOffset(math.sqrt(step*step+dy*dy)+1.7,2.8)
            seg.Rotation=math.deg(math.atan2(dy,step))
            local shadow=shadows[i];shadow.Position=seg.Position;shadow.Size=UDim2.fromOffset(seg.Size.X.Offset,4.6);shadow.Rotation=seg.Rotation
        end
        dot.Position=UDim2.fromOffset(W-5,currentY[N+1])
    end
    local function setSparkVisible(v)
        visible=v;dot.Visible=v
        for i,seg in ipairs(segments) do seg.Visible=v;shadows[i].Visible=v end
    end
    local function spark()
        local a=state.history
        -- Refresh also runs on pause/resume; do not restart unchanged animations.
        local signature=table.concat(a,',')
        if signature==lastHistory then return end
        lastHistory=signature
        if #a==0 then animating=false;setSparkVisible(false);return end
        local lo,hi=a[1],a[1]
        for _,v in ipairs(a) do lo=math.min(lo,v);hi=math.max(hi,v) end
        for i=1,N+1 do
            local index=1+(i-1)/N*(#a-1)
            local j=math.floor(index)
            local t=index-j; t=t*t*(3-2*t)
            local value=a[j]+((a[math.min(j+1,#a)] or a[j])-a[j])*t
            targetY[i]=hi==lo and H/2 or H-4-(value-lo)/(hi-lo)*(H-8)
            fromY[i]=visible and currentY[i] or H/2
            currentY[i]=fromY[i]
        end
        age=0;animating=true
        drawSpark();setSparkVisible(true)
    end
    local animationConnection=RunService.RenderStepped:Connect(function(dt)
        if not animating then return end
        age=root.Visible and math.min(age+dt,DURATION) or DURATION
        local t=age/DURATION
        local eased=1-(1-t)^3
        for i=1,N+1 do
            currentY[i]=fromY[i]+(targetY[i]-fromY[i])*eased
        end
        drawSpark()
        if age>=DURATION then animating=false end
    end)
    gui.Destroying:Connect(function() animationConnection:Disconnect() end)
    local function refresh()
        local n=state.gain-state.loss
        net.Text=state.current~=nil and fmt(n,true) or '--';net.TextColor3=n<0 and C.red or C.text
        total.Text=fmt(state.current)
        gainLoss.Text=state.current~=nil and ('Gain '..fmt(state.gain,true)..'  /  Loss '..fmt(-state.loss)) or 'Waiting for bounty data'
        changes.Text=tostring(state.count)
        local t=state.seconds
        elapsed.Text=string.format('%02d:%02d:%02d',math.floor(t/3600),math.floor(t/60)%60,t%60)
        pause.Text=state.paused and 'Resume' or 'Pause'
        liveDot.BackgroundColor3=state.paused and C.yellow or (state.current and C.green or C.muted)
        islandStatus.Text=state.paused and 'Paused' or (state.current and ('Bounty  '..fmt(n,true)) or 'Waiting for data')
        updateIslandTarget(state.paused)
        spark()
    end
    -- A local caller can publish the currently selected player and whether a session is active.
    -- This event only updates the display. It does not control movement or combat.
    targetEvent.Event:Connect(function(p,hunting)
        setTarget(p,hunting)
        refresh()
    end)
    local leaving=Players.PlayerRemoving:Connect(function(p)
        if p==selectedTarget then setTarget(nil,false);refresh() end
    end)
    gui.Destroying:Connect(function() leaving:Disconnect() end)
    local function clear(v)
        lastHistory=nil;animating=false;setSparkVisible(false);dot.BackgroundColor3=graphInk
        state.base=v;state.current=v;state.gain=0;state.loss=0;state.count=0;state.seconds=0;state.history=v and {v} or {}
        refresh()
    end
    local function record(v)
        if type(v)~='number' or v~=v or math.abs(v)==math.huge then return end
        if not state.current then clear(v);return end
        local d=v-state.current;if d==0 then return end
        dot.BackgroundColor3=d>0 and Color3.fromRGB(102,237,170) or Color3.fromRGB(255,119,137)
        state.current=v;state.count=state.count+1
        if d>0 then state.gain=state.gain+d else state.loss=state.loss-d end
        table.insert(state.history,v);if #state.history>32 then table.remove(state.history,1) end
        refresh()
    end
    local function setPaused(value)
        value=value==true
        if state.paused==value then return end
        state.paused=value
        refresh()
        pauseEvent:Fire(state.paused)
    end
    local function togglePause() setPaused(not state.paused) end
    pause.Activated:Connect(togglePause);pauseDot.Activated:Connect(togglePause)
    hide.Activated:Connect(function() setOpen(false) end)
    reset.Activated:Connect(function() clear(readBounty()) end)
    -- Subscribe to replicated stat changes instead of waiting for the 1-second poll.
    local watched,watchConn
    local function bindBounty()
        local found=findBounty()
        if found==watched then return end
        if watchConn then watchConn:Disconnect();watchConn=nil end
        watched=found
        if found then
            watchConn=found:GetPropertyChangedSignal('Value'):Connect(function()
                if gui.Parent then record(found.Value) end
            end)
            record(found.Value)
        end
    end
    gui.Destroying:Connect(function() if watchConn then watchConn:Disconnect() end end)
    clear(readBounty());bindBounty()
    task.spawn(function()
        while gui.Parent do
            task.wait(1);if not gui.Parent then break end
            updateTarget()
            bindBounty()
            state.seconds=state.seconds+1
            record(readBounty())
            elapsed.Text=string.format('%02d:%02d:%02d',math.floor(state.seconds/3600),math.floor(state.seconds/60)%60,state.seconds%60)
        end
    end)

    -- Public UI interface. A game-owned PvP controller supplies target/status data.
    local api = {ScreenGui=gui, SettingsPage=settings, PauseChanged=pauseEvent.Event}
    function api:SetTarget(p, active)
        if gui.Parent then setTarget(p,active);refresh() end
    end
    function api:SetPaused(value)
        if gui.Parent then setPaused(value) end
    end
    function api:IsPaused() return state.paused end
    function api:GetSession()
        return {bounty=state.current,startBounty=state.base,gain=state.gain,loss=state.loss,
            changes=state.count,seconds=state.seconds,paused=state.paused}
    end
    function api:ResetSession()
        if gui.Parent then clear(readBounty()) end
    end
    function api:SetOpen(value)
        if gui.Parent then setOpen(value==true) end
    end
    function api:Destroy()
        if gui.Parent then gui:Destroy() end
    end
    return api
end
return Library
