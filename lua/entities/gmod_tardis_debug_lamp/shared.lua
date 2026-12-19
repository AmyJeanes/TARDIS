-- TARDIS debug lamp: a movable, editable stand-in for a TARDIS lamp while positioning it (tardis2_debug_lamps)

---@class gmod_tardis_debug_lamp : Entity
---@field tardis Entity?
---@field lamp_data tardis_lamp?
---@field held boolean? held by a physgun
---@field pixvis pixelvis_handle_t?
---@field light ProjectedTexture?
---@field light_data tardis_lamp_complete?
---@field light_key string?
---@field light_pos Vector?
---@field light_ang Angle?
---@field GetOn fun(self: gmod_tardis_debug_lamp): boolean
---@field SetOn fun(self: gmod_tardis_debug_lamp, on: boolean)
---@field GetHideModel fun(self: gmod_tardis_debug_lamp): boolean
---@field SetHideModel fun(self: gmod_tardis_debug_lamp, hide: boolean)
---@field GetLightColor fun(self: gmod_tardis_debug_lamp): Vector
---@field SetLightColor fun(self: gmod_tardis_debug_lamp, color: Vector)
---@field GetBrightness fun(self: gmod_tardis_debug_lamp): number
---@field SetBrightness fun(self: gmod_tardis_debug_lamp, brightness: number)
---@field GetDistance fun(self: gmod_tardis_debug_lamp): number
---@field SetDistance fun(self: gmod_tardis_debug_lamp, distance: number)
---@field GetHorizFOV fun(self: gmod_tardis_debug_lamp): integer
---@field SetHorizFOV fun(self: gmod_tardis_debug_lamp, fov: integer)
---@field GetVertFOV fun(self: gmod_tardis_debug_lamp): integer
---@field SetVertFOV fun(self: gmod_tardis_debug_lamp, fov: integer)
---@field GetShadows fun(self: gmod_tardis_debug_lamp): boolean
---@field SetShadows fun(self: gmod_tardis_debug_lamp, shadows: boolean)
---@field GetShadowFilter fun(self: gmod_tardis_debug_lamp): number
---@field SetShadowFilter fun(self: gmod_tardis_debug_lamp, filter: number)
---@field GetSprite fun(self: gmod_tardis_debug_lamp): boolean
---@field SetSprite fun(self: gmod_tardis_debug_lamp, sprite: boolean)
---@field GetSpriteBrightness fun(self: gmod_tardis_debug_lamp): number
---@field SetSpriteBrightness fun(self: gmod_tardis_debug_lamp, brightness: number)
---@field GetNoPower fun(self: gmod_tardis_debug_lamp): boolean
---@field SetNoPower fun(self: gmod_tardis_debug_lamp, nopower: boolean)
---@field GetTexture fun(self: gmod_tardis_debug_lamp): string
---@field SetTexture fun(self: gmod_tardis_debug_lamp, texture: string)

ENT.Type = "anim"
ENT.Base = "base_gmodentity"
ENT.RenderGroup = RENDERGROUP_BOTH

ENT.PrintName = "TARDIS Debug Lamp"
ENT.Category = "Doctor Who - TARDIS"
ENT.Spawnable = false
ENT.AdminOnly = true
ENT.Editable = true
ENT.DoNotDuplicate = true

ENT.Model = "models/maxofs2d/lamp_projector.mdl"
-- just in front of the projector's lens, so the model never blocks or shadows the light
ENT.LightOffset = Vector(11, 0, 0)

function ENT:SetupDataTables()
    self:NetworkVar("Bool", 0, "On", { KeyName = "on", Edit = { type = "Boolean", order = 1, title = "Enabled" } })
    self:NetworkVar("Bool", 1, "HideModel", { KeyName = "hidemodel", Edit = { type = "Boolean", order = 2, title = "Hide model" } })
    self:NetworkVar("Vector", 0, "LightColor", { KeyName = "color", Edit = { type = "VectorColor", order = 3, title = "Color" } })
    self:NetworkVar("Float", 0, "Brightness", { KeyName = "brightness", Edit = { type = "Float", order = 4, min = 0, max = 10, title = "Brightness" } })
    self:NetworkVar("Float", 1, "Distance", { KeyName = "distance", Edit = { type = "Float", order = 5, min = 8, max = 4096, title = "Distance" } })
    self:NetworkVar("Int", 0, "HorizFOV", { KeyName = "horizfov", Edit = { type = "Int", order = 6, min = 1, max = 179, title = "Horizontal FOV" } })
    self:NetworkVar("Int", 1, "VertFOV", { KeyName = "vertfov", Edit = { type = "Int", order = 7, min = 1, max = 179, title = "Vertical FOV" } })
    self:NetworkVar("Bool", 2, "Shadows", { KeyName = "shadows", Edit = { type = "Boolean", order = 8, title = "Shadows" } })
    self:NetworkVar("Float", 4, "ShadowFilter", { KeyName = "shadowfilter", Edit = { type = "Float", order = 9, min = 0, max = 10, title = "Shadow filter" } })
    self:NetworkVar("Bool", 3, "Sprite", { KeyName = "sprite", Edit = { type = "Boolean", order = 10, title = "Sprite" } })
    self:NetworkVar("Float", 5, "SpriteBrightness", { KeyName = "spritebrightness", Edit = { type = "Float", order = 11, min = 0, max = 5, title = "Sprite brightness" } })
    self:NetworkVar("Bool", 4, "NoPower", { KeyName = "nopower", Edit = { type = "Boolean", order = 12, title = "On without power" } })
    self:NetworkVar("String", 0, "Texture", { KeyName = "texture", Edit = { type = "Generic", order = 13, title = "Texture" } })
end

---@return Vector
function ENT:GetLightPos()
    return self:LocalToWorld(self.LightOffset)
end

--- The lamp definition this debug lamp currently describes, without position.
---@return tardis_lamp_complete
function ENT:GetLampTable()
    local c = self:GetLightColor()
    ---@type tardis_lamp
    local lamp = {
        pos = Vector(0, 0, 0),
        ang = Angle(0, 0, 0),
        texture = self:GetTexture(),
        color = Color(math.Round(c.x * 255), math.Round(c.y * 255), math.Round(c.z * 255)),
        brightness = self:GetBrightness(),
        distance = self:GetDistance(),
        horizfov = self:GetHorizFOV(),
        vertfov = self:GetVertFOV(),
        shadows = self:GetShadows(),
        shadowfilter = self:GetShadowFilter(),
        sprite = self:GetSprite(),
        sprite_brightness = self:GetSpriteBrightness(),
        nopower = self:GetNoPower(),
    }
    local complete = lamp --[[@as tardis_lamp_complete]]
    TARDIS:ParseLampTable(complete)
    return complete
end
