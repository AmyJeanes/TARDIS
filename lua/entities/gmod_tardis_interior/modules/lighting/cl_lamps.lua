-- Lamps (projected lights)

---@class gmod_tardis_interior
---@field lamps_data table<string, tardis_lamp_complete>?

function ENT:LoadLamps()
    local lamps = self.metadata.Interior.Lamps
    if not lamps then return end

    self.lamps_data = {}

    for k,v in pairs(lamps) do
        -- authorable lamp -> runtime lamp: ParseLampTable fills it in place
        local lamp = v
        TARDIS:ParseLampTable(lamp) -- only once per metadata
        local this_lamp = TARDIS:CopyTable(lamp)
        TARDIS:InitLampData(this_lamp, self)
        self.lamps_data[k] = this_lamp
    end
end

ENT:AddHook("Initialize", "lamps", function(self)
    self:LoadLamps()
    self:CreateLamps()
end)

---@param self gmod_tardis_interior
---@param lmp tardis_lamp_complete
local function SelectLampTable(self, lmp)
    return TARDIS:SelectLampTable(lmp, self:GetData("light_state"), self:GetPower(), self:GetData("warning", false))
end

function ENT:CreateLamps()
    if not TARDIS:GetSetting("lamps-enabled") then return end
    if TARDIS.debug_lamps then return end
    if not self.lamps_data then return end

    self:RemoveLamps() -- drop existing projected textures first, else they leak until GC (double-bright flash)
    local lamps = {}
    self.lamps = lamps
    for k,v in pairs(self.lamps_data) do
        local lamp = SelectLampTable(self, v)
        lamps[k] = lamp and TARDIS:CreateLamp(lamp, lamp.pos_global, lamp.ang)
    end
    self:RunLampUpdate()
end

function ENT:RemoveLamps()
    if not self.lamps then return end
    for _,v in pairs(self.lamps) do
        if IsValid(v) then
            v:Remove()
        end
    end
    self.lamps = nil
end

ENT:AddHook("LightStateChanged", "lamps", function(self) self:CreateLamps() end)

ENT:AddHook("PowerToggled", "lamps", function(self) self:CreateLamps() end)

ENT:AddHook("WarningToggled", "lamps", function(self) self:CreateLamps() end)


function ENT:RunLampUpdate()
    if not TARDIS:GetSetting("lamps-enabled") then return end
    if not self.lamps then return end

    self.lamps_need_updating = true

    self:Timer("lamps_update_stop", 0.3, function()
        self.lamps_need_updating = false
    end)
end

ENT:AddHook("Think", "lamps_updates", function(self)
    if not self.lamps_need_updating then return end

    if not TARDIS:GetSetting("lamps-enabled") then return end
    if not self.lamps then return end

    for _,v in pairs(self.lamps) do
        if IsValid(v) then
            v:Update()
        end
    end
end)

ENT:AddHook("Draw", "lamps", function(self)
    if not TARDIS:GetSetting("lamps-enabled") then return end
    if not self.lamps_data then return end

    for _,v in pairs(self.lamps_data) do
        local data = SelectLampTable(self, v)
        if data then
            TARDIS:DrawLampSprite(data, data.pos_global)
        end
    end
end)


ENT:AddHook("SettingChanged", "lamps", function(self, id, val)
    if id ~= "lamps-enabled" then return end

    if val and self.lamps == nil then
        self:CreateLamps()
    elseif not val and self.lamps then
        self:RemoveLamps()
    end
end)

ENT:AddHook("PostInitialize", "lamps", function(self)
    self:RunLampUpdate()
end)

ENT:AddHook("ToggleDoor", "lamps", function(self)
    self:RunLampUpdate()
end)

ENT:AddHook("PlayerEnter", "lamps", function(self)
    self:RunLampUpdate()
end)

ENT:AddHook("OnRemove", "lamps", function(self)
    self:RemoveLamps()
end)
