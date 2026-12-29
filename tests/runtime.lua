local function same(v) return v end
local function yes() return true end
local function no() return false end
local function object() return {} end
local hooks,shown,sounds,settings,mods,api
local sys={IsGamePaused=no, IsPreGame=no, GetAutodriveIsDelamain=no,
    IsChasingPlayer=no, GetHeatStageAsInt=function() return 0 end,
    GetVariant=function() return {choiceHubs={}} end}
function sys:Get() return self end
local function system() return sys end
local car={IsPlayerDriver=yes,IsPerformingSceneAnimation=no,IsInQuestOrScenePhysicsState=no,
    GetWorldForward=function() return {x=1,y=0,z=0} end, GetWorldPosition=function() return {x=0,y=0,z=0} end}
local p={IsPhoneCallActive=no,IsInCombat=no}
function car:GetLinearVelocity() return {x=self.speed,y=self.side} end
function car:GetEntityID() return {hash=self.hash} end
function p:SetWarningMessage(msg) table.insert(shown,msg) end
function p:QueueEvent(event) table.insert(sounds,event) end
function sys:SyncRaycastByCollisionGroup()
    return self.blocked,{GetHitEntity=function() return self.obstacle end}
end
Game={GetPlayer=function() return p end,GetSystemRequestsHandler=system,NameToString=same,
    GetBlackboardSystem=system,GetScriptableSystemsContainer=system,GetSpatialQueriesSystem=system,
    HashToCRUID=same,CRUIDToHash=same}
PlayerPuppet={GetSceneTier=function() return 1 end}
SimpleMessageType={Autodrive=1}
FromVariant=same
Vector4,CName={new=object},{new=same}
audioDialogLineEventData,DialogLineEvent,gameaudioeventsStopDialogLine={new=object},{new=object},{new=object}
locVoiceoverExpression,locVoiceoverContext={Vo_Expression_InnerDialog=1},{Vo_Context_Quest=1}
function GetMountedVehicle() return car end
function GetAllBlackboardDefs() return {UIInteractions={}} end
function GetMod(name) return mods[name] end
function NewObject(name) assert(name=='SilverhandPersonalityPreferences');return settings end
ModSettings={RegisterListenerToClass=same,UnregisterListenerToClass=same}
function registerForEvent(event,fn) hooks[event]=fn end
function Observe(_,event,fn) hooks[event]=fn end
ObserveBefore=Observe
local function boot(voice)
    hooks,shown,sounds,settings,mods={},{},{},{enabled=true,captions=true,voice=voice},{}
    car.speed,car.side,car.hash=14,0,83
    car.IsAutoDriveModeEnabled,car.IsPlayerDriver=yes,yes
    p.IsPhoneCallActive,p.IsInCombat=no,no
    sys.blocked,sys.obstacle,sys.IsGamePaused=false,nil,no
    sys.GetAutodriveIsDelamain=no
    api=loadMod()
    hooks.onInit()
end
local function wait(seconds)
    for _=1,math.floor(seconds*10+.5) do hooks.onUpdate(.1) end
end
local function contains(text) assert((shown[#shown] or ''):find(text,1,true),tostring(shown[#shown])) end
local function event(kind,trip,vehicle)
    return api.onDriveEvent({v=1,kind=kind,trip=trip or 'trip1',vehicle=vehicle or '83',controller='independent'})
end

boot(false)
wait(1);assert(#shown==0)
wait(7);contains("take it from here")
hooks.OnAutoDriveHitRequest();wait(13);contains("Paint")
hooks.OnStopAutoDriveOnDestinationReachedRequest();car.IsAutoDriveModeEnabled=no
wait(20);contains("End of the line");assert(#shown==3 and #sounds==0)
car.IsAutoDriveModeEnabled=yes;wait(9);car.IsAutoDriveModeEnabled=no
wait(1);contains("Your turn")
boot(false);wait(10)
Game.GetMappinSystem=system
sys.GetManuallyTrackedMappinID=same
sys.GetMappin=function() return {GetWorldPosition=function() return {x=36,y=0} end} end
hooks.OnStopAutoDriveOnDestinationReachedRequest();car.IsAutoDriveModeEnabled=no;wait(1);contains("on foot")
boot(false);car.speed=0;wait(16);assert(#shown==1)
sys.blocked=true;sys.obstacle=car;wait(8);assert(#shown==1)
sys.obstacle=nil;wait(16);contains("amateurs");assert(#shown==2)
car.speed=7;wait(3);car.speed=0;wait(5);contains("Pick a lane")
boot(false);wait(18);car.side=5;wait(1);car.side=0;wait(13);contains("Felt that one")
p.IsInCombat=yes;wait(13);contains("Lose the tail")
p.IsInCombat=no;wait(4);assert(#shown==3);wait(2);contains("Coast is clear")

boot(false);car.IsAutoDriveModeEnabled=no
assert(not event("pass") and not event("start","a","84") and not event("start",""))
assert(not api.onDriveEvent({v=2}) and not api.onDriveEvent(nil))
assert(event("start"));wait(2);assert(event("start"));wait(6);assert(#shown==1)
assert(not event('stop','old') and not event('blocked','trip1','84') and not event('unknown'))
for _=1,20 do assert(event('blocked'));wait(1) end
assert(#shown==2);contains("amateurs")
assert(event('clear'));assert(event('blocked'));wait(13);contains("Pick a lane")
for _,case in ipairs({{'collision','Paint'},{'recovery','Felt that'},{'combat','Lose the tail'},
    {'escape','Lost ’em'},{'pass','Blink'},{'arrival','End of the line'}}) do
    assert(event(case[1]));contains(case[2]);wait(13)
end
assert(not event('stop'));assert(event('start','trip2'));wait(10);assert(event('stop','trip2'));contains("Your turn")
assert(event("start"));mods.SilverhandAutopilot={isDriving=no};wait(1);assert(not event('pass'))

boot(false);car.IsAutoDriveModeEnabled=no
assert(event('start'));assert(event('blocked'));wait(3);contains('take it')
assert(event('clear'));wait(8);assert(#shown==1)
hooks.OnShowDialogLine();assert(event('blocked'));wait(10);assert(#shown==1)
wait(6);contains("amateurs");wait(15);assert(#shown==2)
car.IsPlayerDriver=no
assert(not api.onDriveEvent({v=1,controller='independent',kind='start',trip='x'}))

boot(true);wait(2)
assert(#sounds==1 and sounds[1].data.isPlayer and #shown==0)
hooks.OnShowDialogLine()
assert(#sounds==2 and sounds[2].stringId==sounds[1].data.stringId)
wait(8);hooks.OnAutoDriveHitRequest();wait(1);assert(#shown==0)
wait(7);hooks.OnAutoDriveHitRequest();wait(1);contains("Paint")
wait(40);hooks.OnAutoDriveHitRequest();wait(1);assert(#sounds==3)
hooks.onShutdown();assert(#sounds==4)
boot(true);Game.CRUIDToHash=function() return 0 end;wait(2);contains('take it');assert(#sounds==0);Game.CRUIDToHash=same
boot(true);mods.SilverhandDriverModels={getDriver=function() return 'other' end};wait(12)
assert(#shown==0 and #sounds==0)
mods.SilverhandDriverModels.getDriver=function() return 'johnny' end
hooks.OnAutoDriveHitRequest();wait(1);assert(#sounds==1)
mods.SilverhandDriverModels.getDriver=function() return 'panam' end
wait(1);assert(sounds[2].stringId==sounds[1].data.stringId)
boot(false);car.IsAutoDriveModeEnabled=no
mods.SilverhandDriverModels={getDriver=function() return 'other' end}
assert(event('start'));wait(9);mods.SilverhandDriverModels.getDriver=function() end
assert(event('arrival'));assert(#shown==0)
boot(false);mods.SilverhandDriverModels={getDriver=function() return 'v' end};wait(3);contains('take it')
boot(true);settings.enabled=false;wait(2);assert(#shown+#sounds==0)
boot(true);sys.GetAutodriveIsDelamain=yes;wait(2);assert(#sounds+#shown==0)
boot(true);p.IsPhoneCallActive=yes;wait(2);assert(#shown+#sounds==0)
boot(true);wait(2);hooks.OnPlayerDetachedCallback();assert(#sounds==2)

local rolls=0
math.random=function(n) assert(n==4);rolls=rolls+1;return 1 end
local function fire()
    hooks.OnAction(nil,{GetName=function() return 'ShootPrimary' end,IsButtonJustPressed=yes})
end
boot(false);wait(10);fire();fire();wait(4)
assert(rolls==1 and #shown==2);contains("flatline")
wait(.3);contains('skezzed');wait(14);fire();assert(rolls==1)
car.IsAutoDriveModeEnabled=no;wait(14);car.IsAutoDriveModeEnabled=yes;wait(10);fire();assert(rolls==1)
for _,interrupt in ipairs({function() hooks.OnPlayerDetachedCallback() end,
    function() hooks.OnShowDialogLine() end,function() car.IsAutoDriveModeEnabled=no end,
    function() p.IsPhoneCallActive=yes end,function() car.hash=5 end,function() settings.captions=false end}) do
    boot(false);wait(10);fire();interrupt();wait(5);assert(#shown==2)
end
print("Native and independent trips, dialogue guards, combat exchange, cooldowns and interruptions passed")
