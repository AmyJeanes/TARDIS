-- Lamps (projected lights)

---@class gmod_tardis_exterior_lamp
---@field light ProjectedTexture
---@field data tardis_lamp_complete

---@class gmod_tardis
---@field lamps_data table<string, tardis_lamp_complete>?
---@field lamps_source tardis_lamp[]?
---@field lamps table<string, gmod_tardis_exterior_lamp>?
---@field lamps_key string?
---@field lamps_pos Vector?
---@field lamps_ang Angle?
---@field lamps_alpha number?

function ENT:LoadLamps()
    local lamps = self.metadata.Exterior.Lamps
    self.lamps_source = lamps
    self.lamps_data = nil
    if not lamps then return end

    self.lamps_data = {}
    for k,v in pairs(lamps) do
        TARDIS:ParseLampTable(v) -- only once per metadata
        local lamp = TARDIS:CopyTable(v)
        TARDIS:InitLampData(lamp, self)
        self.lamps_data[k] = lamp
    end
end

function ENT:RemoveLamps()
    if not self.lamps then return end
    for _,v in pairs(self.lamps) do
        if IsValid(v.light) then
            v.light:Remove()
        end
    end
    self.lamps = nil
    self.lamps_pos = nil
end

function ENT:CreateLamps()
    self:RemoveLamps() -- drop existing projected textures first, else they leak until GC
    if not self.lamps_data then return end

    local state, power, warning = self:GetData("light_state"), self:GetPower(), self:GetData("warning", false)
    local lamps = {}
    for k,v in pairs(self.lamps_data) do
        local data = TARDIS:SelectLampTable(v, state, power, warning)
        local light = data and TARDIS:CreateLamp(data, self:LocalToWorld(data.pos), self:LocalToWorldAngles(data.ang))
        if light then
            lamps[k] = { light = light, data = data }
        end
    end
    self.lamps = lamps
end

---@return boolean
function ENT:ShouldDrawLamps()
    if not TARDIS:GetSetting("lamps-enabled") then return false end
    if TARDIS.debug_lamps then return false end -- the debug lamps stand in for them
    if self:GetData("vortex", false) or self:GetCloak() then return false end
    if self:CallHook("ShouldNotDrawLamps") then return false end
    return self:GetAlpha() > 0
end

ENT:AddHook("Think", "lamps", function(self)
    if self.metadata.Exterior.Lamps ~= self.lamps_source then
        -- the exterior changed (e.g. chameleon), so its lamps did too
        self:RemoveLamps()
        self:LoadLamps()
    end
    if not self.lamps_data then return end

    if not self:ShouldDrawLamps() then
        self:RemoveLamps()
        return
    end

    local key = tostring(self:GetPower()) .. "|" .. tostring(self:GetData("warning", false)) .. "|" .. tostring(self:GetData("light_state"))
    if not self.lamps or key ~= self.lamps_key then
        self.lamps_key = key
        self:CreateLamps()
    end

    -- projected textures don't follow their parent, so move them whenever the exterior moves or fades
    local pos, ang, alpha = self:GetPos(), self:GetAngles(), self:GetAlpha()
    if pos == self.lamps_pos and ang == self.lamps_ang and alpha == self.lamps_alpha then return end
    self.lamps_pos, self.lamps_ang, self.lamps_alpha = pos, ang, alpha

    for _,v in pairs(self.lamps) do
        if IsValid(v.light) then
            v.light:SetPos(self:LocalToWorld(v.data.pos))
            v.light:SetAngles(self:LocalToWorldAngles(v.data.ang))
            v.light:SetBrightness(TARDIS:GetLampBrightness(v.data) * alpha)
            v.light:Update()
        end
    end
end)

ENT:AddHook("Draw", "lamps", function(self)
    if not self.lamps then return end
    if wp.drawing or halo.RenderedEntity() == self then return end

    local alpha = self:GetAlpha()
    for _,v in pairs(self.lamps) do
        TARDIS:DrawLampSprite(v.data, self:LocalToWorld(v.data.pos), alpha)
    end
end)

ENT:AddHook("OnRemove", "lamps", function(self)
    self:RemoveLamps()
end)
