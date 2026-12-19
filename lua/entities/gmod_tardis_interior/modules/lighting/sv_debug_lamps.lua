-- Debug lamps

ENT:AddHook("Initialize", "debug_lamps", function(self)
    if not TARDIS.debug_lamps then return end
    self.debug_lamps = TARDIS:CreateDebugLamps(self, self.metadata.Interior.Lamps)
end)

ENT:AddHook("OnRemove", "debug_lamps", function(self)
    TARDIS:RemoveDebugLamps(self.debug_lamps)
end)

ENT:AddHook("PowerToggled", "debug_lamps", function(self, on)
    TARDIS:SetDebugLampsPower(self.debug_lamps, on)
end)
