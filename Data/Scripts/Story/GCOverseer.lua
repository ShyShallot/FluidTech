require("PGStoryMode")

function Definitions()
    ServiceRate = 0.3

    StoryModeEvents = {
        Init_GC = Init_GC,
        Update = Update,
        Flush = Flush,
    }

    ---@type Fluid_Tech_Main|nil
    FluidTech = nil

    Faction_List = {
        "Rebel",
        "Empire",
        "Underworld",
    }

    ---@type PlayerWrapper|nil
    Player = nil
end

function Init_GC(message)
    if message ~= OnEnter then
        return
    end

    Player = Find_Human_Player() -- FluidTech only affects the Player currently, AI will not properly use this system currently

    local Example_Table = require("FluidTech/Example_Table") -- Replace this with your unit table
    
    FluidTech = require("FluidTech/Main")

    if FluidTech == nil then
        return
    end

    FluidTech:Init(Player, Example_Table, "FluidTech\\GCOverseerEvents.xml") -- Replace this if you have a different plot file you want to use, however make sure you carry over the events

    if not FluidTech.Setup then -- Unneeded for actual use, this is only here for the example script
        return
    end

    FluidTech:Activate_Display() -- Comment this out to disable the default display

    Set_Next_State("Flush")
end

function Update(message)
    if message ~= OnUpdate then
        return
    end

    if FluidTech == nil then
        return
    end

    FluidTech:Update()

    DebugMessage("%s -- Value for Industrial: %s", tostring(Script), tostring(GlobalValue.Get("FluidTech_Value_Industrial")))

    DebugMessage("%s -- Value for Scientific: %s", tostring(Script), tostring(GlobalValue.Get("FluidTech_Value_Scientific")))
end

function Flush(message)
    if message == OnEnter then
        Set_Next_State("Update")
    end
end

---@return PlayerWrapper|nil
function Find_Human_Player()
    
    for _, faction_name in pairs(Faction_List) do
        local faction = Find_Player(faction_name)

        if TestValid(faction) then
            if faction.Is_Human() then
                return faction
            end
        end
    end

    return nil
end