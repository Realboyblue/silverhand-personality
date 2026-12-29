-- Johnny Takes the Wheel. Derived from Project Silverhand (see Credits.md).
local mod = {version="0.1.0"}
local prefs = {enabled=true, voice=true, captions=true}
local settings
local lines={
    run={"Lose the tail first, V.", "Company. Hold onto something."},
    back={"Lost ’em. Now, where were we?", "Still got your stop, V."},
    clear={"Coast is clear, V.", "Take a breath. We lost ’em."},
    start={"I'll take it from here, V.", "Hang on, V. Watch this."},
    hand={"Fine. Your turn.", "All yours, V."},
    block={"Look at these fucking amateurs.", "C'mon. Pick a lane."},
    walk={"Rest of the way's on foot, V."},
    arrived={"End of the line, V.", "Here's your stop, V."},
    caught={"Felt that one, huh?", "Still with me, V?"},
    pass={"Blink and you’ll miss ’em, V.", "That gap was plenty."},
    hit={"Paint’s cheaper than time, V.", "Shit. Still rolls."},
    fail={"You're gonna have to take this one."}
}
-- Localized dialogue identifiers only. No assets, quest nodes, speaker
-- changes, scene starts or global audio controls. Preserve all 64 bits.
local clips={
    start={0x1a05bfc5c944d000ULL,0x1ad8ef0c9e610000ULL,0x18b24353374b6004ULL},
    pass={0x1a05c20a0244d000ULL,0x1a9afbec192c5000ULL},
    caught={0x190fde47be4b6004ULL,0x19dc6f006b62a000ULL,0x1921bcb062351000ULL},
    block={0x192ca4f4424ea000ULL,0x195aabb9e12b6000ULL},
    hit={0x16f3609c26351000ULL,0x1f454ae3b343e008ULL},
    run={0x1b209cfacd2c5004ULL,0x1a8a45fe8350200cULL},
    clear={0x1a818b836d502004ULL,0x1a58bfa39d2c5000ULL},
    back={0x1c8f7be335386000ULL,0x1b1cb73ccb386000ULL},
    arrived={0x1f44ee9ae343e008ULL,0x21c0427adf610000ULL},
    hand={0x43d38bd22f3e7000ULL,0x1f4507028243e008ULL}
}

local ride
local last = {}
local quiet, community = 0, 0
local voice = {cool=0, block=0}
local function interrupt(seconds)
    if ride then ride.reply=nil end
    voice.block=math.max(seconds,voice.block)
    local id=voice.id
    voice.id=nil
    if id then
        pcall(function()
            local e=gameaudioeventsStopDialogLine.new()
            e.stringId=id
            e.fadeOut=.10
            Game.GetPlayer():QueueEvent(e)
        end)
    end
end

local function seat()
    local p=Game.GetPlayer()
    local car=p and GetMountedVehicle(p)
    if car and car:IsPlayerDriver() then
        return tostring(car:GetEntityID().hash),car,p
    end
end

local function allowedDriver()
    local models=GetMod and GetMod('SilverhandDriverModels')
    local name=models and models.getDriver()
    -- The model can be torn down before the terminal event reaches us.
    if ride then
        if name~=nil then ride.driver=name end
        name=ride.driver
    end
    return name==nil or name=='johnny' or name=='v'
end

local function ready(vehicle)
    if not prefs.enabled or not allowedDriver() then return false end
    local id,car,p=seat()
    if id~=vehicle or p:IsPhoneCallActive() or PlayerPuppet.GetSceneTier(p)~=1
        or car:IsPerformingSceneAnimation() or car:IsInQuestOrScenePhysicsState()
        or Game.GetSystemRequestsHandler():IsGamePaused()
        or Game.GetSystemRequestsHandler():IsPreGame() then return false end
    local def=GetAllBlackboardDefs().UIInteractions
    local hubs=FromVariant(Game.GetBlackboardSystem():Get(def):GetVariant(def.DialogChoiceHubs))
    return hubs and #hubs.choiceHubs==0
end

local function canSpeak()
    return ride and quiet<=0 and voice.block<=0 and not voice.id and ready(ride.vehicle)
end

local function play(which)
    local pool=clips[which]
    if not pool or not prefs.voice or not voice.ready or voice.cool>0 then return false end
    local i=math.random(#pool)
    if i==last[pool] then i=i%#pool+1 end
    local raw=pool[i]
    local data=audioDialogLineEventData.new()
    data.stringId=Game.HashToCRUID(raw)
    data.isPlayer=true
    data.expression=locVoiceoverExpression.Vo_Expression_InnerDialog
    data.context=locVoiceoverContext.Vo_Context_Quest
    data.playbackSpeedParameter=1
    local ev=DialogLineEvent.new()
    ev.data=data
    if Game.CRUIDToHash(ev.data.stringId)~=raw then return false end
    Game.GetPlayer():QueueEvent(ev)
    last[pool]=i
    voice.id,voice.left,voice.cool=data.stringId,3.6,math.random(22,37)
    voice.vehicle=ride.vehicle
    return true
end

local function show(text)
    Game.GetPlayer():SetWarningMessage(text,SimpleMessageType.Autodrive)
end

local function speak(which)
    if not canSpeak() then return end
    local ok,played=pcall(play,which)
    if not ok or not played then
        if not prefs.captions then return end
        local pool=lines[which]
        local i=(last[which] or 0)%#pool+1
        last[which]=i
        show("Johnny Silverhand | "..pool[i])
    end
    quiet=which=='start' and 6 or 12
    return true
end

-- Community exchange from 0.9.3. One chance per ride, even on a miss.
local function action(_,input)
    if not ride or ride.arrival then return end
    local name=Game.NameToString(input:GetName(input))
    if name=='RangedAttack' or name=='ShootPrimary' or name=='MeleeAttack' then
        if ride.tried or not input:IsButtonJustPressed(input) then return end
        ride.tried=true
        if community>0 or not prefs.captions or not canSpeak() or math.random(4)~=1 then return end
        show("V | Johnny, keep driving while I flatline these gonk fucks.")
        quiet,community,ride.reply=12,180,4.2
    end
end

local function reset()
    ride=nil
    interrupt(0)
end

local function start(vehicle,trip)
    ride={vehicle=vehicle,trip=trip,age=0,still=0,moving=0,slide=0,safe=0}
    allowedDriver()
end

local function finish(reason)
    -- Release the trip even if the UI is unavailable at this instant.
    local ok,err=pcall(speak,reason)
    ride=nil
    if not ok then error(err) end
end

local function blocked()
    if ride.blocked then return end
    ride.blocked=true
    ride.pending=true
end

local function clear()
    ride.blocked,ride.pending,ride.spoken=nil,nil,nil
end

local reactions={collision='hit',recovery='caught',combat='run',escape='back',pass='pass'}
local function receive(event)
    if type(event)~='table' or event.v~=1 or event.controller~='independent'
        or type(event.vehicle)~='string' or type(event.trip)~='string' or event.trip=='' or event.vehicle~=seat() then return false end
    if event.kind=='start' then
        if not ride or ride.vehicle~=event.vehicle or ride.trip~=event.trip then
            start(event.vehicle,event.trip)
        end
        return true
    end
    if not ride or ride.vehicle~=event.vehicle or ride.trip~=event.trip then return false end
    local kind=event.kind
    if kind=='arrival' or kind=='stop' then finish(kind=='arrival' and 'arrived' or 'hand')
    elseif kind=='blocked' then blocked()
    elseif kind=='clear' then clear()
    elseif reactions[kind] then speak(reactions[kind])
    else return false end
    return true
end

function mod.onDriveEvent(event)
    local ok,result=pcall(receive,event)
    return ok and result or false
end

-- Native AutoDrive has no blockage callback. Confirm a slow queue or
-- obstruction with a short ray instead of commenting at every red light.
local function obstacle(car)
    local p,f=car:GetWorldPosition(),car:GetWorldForward()
    local function ahead(d)
        return Vector4.new(p.x+f.x*d,p.y+f.y*d,p.z+.65+f.z*d,1)
    end
    local sq=Game.GetSpatialQueriesSystem()
    for _,group in ipairs({'Vehicle','Character','Static'}) do
        local hit,ray=sq:SyncRaycastByCollisionGroup(ahead(2.65),ahead(11),CName.new(group),false,false)
        if hit then
            local entity=ray:GetHitEntity(ray)
            if not entity or entity:GetEntityID().hash~=car:GetEntityID().hash then return true end
        end
    end
end

local function motion(car,dt)
    local v,f=car:GetLinearVelocity(),car:GetWorldForward()
    local speed=math.sqrt(v.x^2+v.y^2)
    ride.still=speed<1.5 and ride.still+dt or 0
    ride.moving=speed>3 and ride.moving+dt or 0
    if ride.still>3 and not ride.blocked and obstacle(car) then blocked() end
    if ride.moving>=3 then clear() end
    if ride.blocked and not ride.spoken then ride.pending=ride.still>3 end

    local forward=f.x*v.x+f.y*v.y
    local side=math.abs(f.y*v.x-f.x*v.y)
    if forward<=0 or speed<=9 then ride.slide=0
    elseif side>math.tan(.18)*forward then ride.slide=ride.slide+dt
    elseif side<math.tan(.055)*forward then
        if ride.slide>.8 and speed>12 and ride.age>16 then speak('caught') end
        ride.slide=0
    end
end

local function threat(p,dt)
    local police=Game.GetScriptableSystemsContainer():Get('PreventionSystem')
    if p:IsInCombat() or police and (police:IsChasingPlayer() or police:GetHeatStageAsInt()>0) then
        ride.safe=0
        if not ride.danger then
            ride.danger=true
            speak('run')
        end
    elseif ride.danger and police and police:IsChasingPlayer()==false and police:GetHeatStageAsInt()==0 then
        ride.safe=ride.safe+dt
        if ride.safe>=5 then
            ride.danger=false
            speak('clear')
        end
    else ride.safe=0 end
end

local function arrivalCue(car)
    local map=Game.GetMappinSystem()
    local pin=map:GetMappin(map:GetManuallyTrackedMappinID())
    if pin then
        local a,b=pin:GetWorldPosition(),car:GetWorldPosition()
        if (a.x-b.x)^2+(a.y-b.y)^2>32^2 then return 'walk' end
    end
    return 'arrived'
end

local function nativeTrip(car)
    if not car:IsAutoDriveModeEnabled() then return false end
    local system=Game.GetScriptableSystemsContainer():Get('AutoDriveSystem')
    return system and not system:GetAutodriveIsDelamain()
end

local function tick(dt)
    quiet,community=math.max(0,quiet-dt),math.max(0,community-dt)
    voice.cool,voice.block=math.max(0,voice.cool-dt),math.max(0,voice.block-dt)
    if voice.id then
        voice.left=voice.left-dt
        if voice.left<=0 then voice.id=nil
        elseif not prefs.voice or not ready(voice.vehicle) then interrupt(5) end
    end
    if not prefs.enabled or Game.GetSystemRequestsHandler():IsPreGame() then reset();return end
    if Game.GetSystemRequestsHandler():IsGamePaused() then
        if ride then ride.reply=nil end
        return
    end
    local id,car,p=seat()
    if ride and ride.vehicle~=id then reset() end
    if not id then return end
    if ride then allowedDriver() end
    if ride and ride.trip then
        local controller=GetMod and GetMod('SilverhandAutopilot')
        if controller and controller.isDriving and not controller.isDriving(id) then reset() end
    end
    if not ride or not ride.trip then
        local active=nativeTrip(car)
        if not active then
            if ride and ride.arrival then
                local ok,reason=pcall(arrivalCue,car)
                finish(ok and reason or 'arrived')
            elseif ride then finish(ride.hit and 'fail' or 'hand') end
            return
        end
        if not ride then start(id) end
        if ride.arrival then
            ride.arrival=ride.arrival-dt
            if ride.arrival<=0 then ride.arrival=nil end
        end
        if ride.hit then speak('hit');ride.hit=nil end
        -- Missing pursuit data or raycasts must not restart the trip.
        if not pcall(threat,p,dt) then ride.safe=0 end
        pcall(motion,car,dt)
    end
    ride.age=ride.age+dt
    if not ride.started and ride.age>=1.2 then
        ride.started=true
        speak('start')
    end
    if ride.pending and ride.started and speak('block') then
        ride.pending,ride.spoken=nil,true
    end
    if ride.reply then
        local left=ride.reply-dt
        ride.reply=nil
        if prefs.captions and ready(id) then
            if left>0 then ride.reply=left
            else show("Johnny Silverhand | Are you fuckin' skezzed? I can't drive shit without your body.") end
        end
    end
end

-- Observers are passive. No action, request or AutoDrive method is overridden.
registerForEvent('onInit',function()
    local ok=pcall(function()
        local obj=assert(NewObject('SilverhandPersonalityPreferences'))
        ModSettings.RegisterListenerToClass(obj)
        settings,prefs=obj,obj
    end)
    if not ok then print('SilverhandPersonality: settings unavailable, using defaults') end
    voice.ready=pcall(function()
        ObserveBefore('BaseSubtitlesGameController','OnShowDialogLine',function() interrupt(15) end)
        ObserveBefore('BaseSubtitlesGameController','OnHideDialogLine',function() interrupt(4) end)
        ObserveBefore('BaseSubtitlesGameController','OnHideDialogLineByData',function() interrupt(4) end)
    end)
    Observe('AutoDriveSystem','OnPlayerDetachedCallback',reset)
    Observe('AutoDriveSystem','OnAutoDriveHitRequest',function()
        if ride and not ride.trip then ride.hit=true end
    end)
    Observe('AutoDriveSystem','OnStopAutoDriveOnDestinationReachedRequest',function()
        if ride and not ride.trip then ride.arrival=2;ride.reply=nil end
    end)
    Observe('AutoDriveController','OnAction',function(...) pcall(action,...) end)
end)

local elapsed,warned=0,false
registerForEvent('onUpdate',function(dt)
    elapsed=elapsed+dt
    if elapsed<.1 then return end
    local ok=pcall(tick,math.min(elapsed,.5))
    elapsed=0
    if not ok then
        reset()
        if not warned then
            warned=true
            print('SilverhandPersonality: game state unavailable, skipping dialogue')
        end
    end
end)
registerForEvent('onShutdown',function()
    reset()
    if settings then ModSettings.UnregisterListenerToClass(settings) end
end)
return mod
