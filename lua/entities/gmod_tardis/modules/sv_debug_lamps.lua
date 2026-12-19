-- Debug lamps

---@class gmod_tardis
---@field debug_lamps gmod_tardis_debug_lamp[]?
---@field debug_lamps_pos Vector?
---@field debug_lamps_ang Angle?

---@param self gmod_tardis
local function CreateExteriorDebugLamps(self)
    TARDIS:RemoveDebugLamps(self.debug_lamps)
    self.debug_lamps = nil
    if not TARDIS.debug_lamps then return end
    self.debug_lamps = TARDIS:CreateDebugLamps(self, self.metadata.Exterior.Lamps)
    self.debug_lamps_pos, self.debug_lamps_ang = self:GetPos(), self:GetAngles()
end

ENT:AddHook("Initialize", "debug_lamps", CreateExteriorDebugLamps)

-- a chameleon exterior (including one applied at spawn) swaps the lamps
ENT:AddHook("ExteriorChanged", "debug_lamps", function(self)
    CreateExteriorDebugLamps(self)
    TARDIS:SetDebugLampsPower(self.debug_lamps, self:GetPower())
end)

ENT:AddHook("OnRemove", "debug_lamps", function(self)
    TARDIS:RemoveDebugLamps(self.debug_lamps)
end)

ENT:AddHook("PowerToggled", "debug_lamps", function(self, on)
    TARDIS:SetDebugLampsPower(self.debug_lamps, on)
end)

-- the exterior moves, unlike the interior, so carry its debug lamps along
ENT:AddHook("Think", "debug_lamps", function(self)
    if not self.debug_lamps then return end
    local pos, ang = self:GetPos(), self:GetAngles()
    local old_pos, old_ang = self.debug_lamps_pos, self.debug_lamps_ang
    if old_pos and old_ang and (pos ~= old_pos or ang ~= old_ang) then
        TARDIS:MoveDebugLamps(self.debug_lamps, self, old_pos, old_ang)
    end
    self.debug_lamps_pos, self.debug_lamps_ang = pos, ang
end)

ENT:AddHook("ShouldThinkFast", "debug_lamps", function(self)
    if self.debug_lamps then return true end
end)
