include("shared.lua")

function ENT:Initialize()
    self.pixvis = util.GetPixelVisibleHandle()
end

function ENT:RemoveLight()
    if IsValid(self.light) then
        self.light:Remove()
    end
    self.light = nil
    self.light_data = nil
    self.light_key = nil
end

---@param lamp tardis_lamp_complete
---@return string
local function LampKey(lamp)
    local c = lamp.color
    return table.concat({
        lamp.texture, c.r, c.g, c.b, lamp.brightness, lamp.distance, lamp.horizfov, lamp.vertfov,
        tostring(lamp.shadows), lamp.shadowfilter, tostring(TARDIS.IsHDREnabled()),
    }, "|")
end

function ENT:Think()
    if not self:GetOn() then
        self:RemoveLight()
        return
    end

    local lamp = self:GetLampTable()
    local pos, ang = self:GetLightPos(), self:GetAngles()

    -- recreate the light when any of its settings change, so it matches the real lamp exactly
    local key = LampKey(lamp)
    if key ~= self.light_key or not IsValid(self.light) then
        self:RemoveLight()
        lamp.spritepixvis = self.pixvis
        self.light = TARDIS:CreateLamp(lamp, pos, ang)
        self.light_data = lamp
        self.light_key = key
        self.light_pos, self.light_ang = pos, ang
        return
    end

    -- sprite settings don't affect the projected texture
    local data = self.light_data
    if data then
        data.sprite = lamp.sprite
        data.sprite_brightness = lamp.sprite_brightness
    end

    if pos ~= self.light_pos or ang ~= self.light_ang then
        self.light_pos, self.light_ang = pos, ang
        self.light:SetPos(pos)
        self.light:SetAngles(ang)
        self.light:Update()
    end
end

function ENT:OnRemove()
    self:RemoveLight()
end

function ENT:Draw()
    if self:GetHideModel() then return end
    self:DrawModel()
end

function ENT:DrawTranslucent()
    if self.light_data and IsValid(self.light) then
        TARDIS:DrawLampSprite(self.light_data, self:GetLightPos())
    end
end
