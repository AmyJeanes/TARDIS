-- Lamps (projected lights)

---@param tbl tardis_lamp_complete?
---@param base tardis_lamp_complete
---@param keep_warn_off_options boolean
---@return tardis_lamp_complete?
local function MergeLampTable(tbl, base, keep_warn_off_options)
    if not tbl then return nil end

    local new_table = TARDIS:CopyTable(base)
    new_table.states = nil
    if not keep_warn_off_options then
        new_table.warn = nil
        new_table.off = nil
        new_table.off_warn = nil
    end
    table.Merge(new_table, tbl)
    return new_table
end

--- Fills in lamp defaults and merges its variants, in place and only once per metadata table.
---@param lmp tardis_lamp_complete
function TARDIS:ParseLampTable(lmp)
    if not lmp then return end
    if lmp.parsed == true then return end

    lmp.texture = lmp.texture or "effects/flashlight/soft"
    lmp.pos = lmp.pos or Vector(0,0,0)
    lmp.ang = lmp.ang or Angle(0,0,0)
    lmp.fov = lmp.fov or 90
    lmp.color = lmp.color or Color(255,255,255)
    lmp.brightness = lmp.brightness or 3.0
    lmp.distance = lmp.distance or 1024
    lmp.shadows = lmp.shadows or false
    lmp.shadowfilter = lmp.shadowfilter or 1

    lmp.warn = MergeLampTable(lmp.warn, lmp, false)
    lmp.off = MergeLampTable(lmp.off, lmp, false)
    lmp.off_warn = MergeLampTable(lmp.off_warn, lmp.off or lmp, false)

    if lmp.states then
        for k,v in pairs(lmp.states) do
            lmp.states[k] = MergeLampTable(v, lmp, true)
        end
    end

    lmp.parsed = true
end

--- Picks the variant of a lamp to show, or nil if it should be off.
---@param lmp tardis_lamp_complete
---@param state string?
---@param power boolean
---@param warning boolean
---@return tardis_lamp_complete?
function TARDIS:SelectLampTable(lmp, state, power, warning)
    local l = lmp

    if lmp and lmp.states then
        l = lmp.states[state] or l
    end

    if not power and lmp.nopower ~= true then
        return nil
    end

    if not power and warning then
        l = l.off_warn or l
    elseif not power then
        l = l.off or l
    elseif warning then
        l = l.warn or l
    end

    return l
end

if not CLIENT then return end

-- Source engine renders projected textures at 1/8th brightness in HDR mode so we multiply to compensate:
-- https://github.com/ValveSoftware/source-sdk-2013/blob/22288b919617be6c8ca3cefd7cca979cbb39a88c/src/materialsystem/stdshaders/BaseVSShader.h#L352-L359
local LAMP_HDR_BRIGHTNESS_MULT = 8

--- Sets up the per-entity runtime data of a parsed lamp and all its variants.
---@param lamp tardis_lamp_complete?
---@param ent Entity
function TARDIS:InitLampData(lamp, ent)
    if not lamp or not lamp.pos then return end
    lamp.pos_global = ent:LocalToWorld(lamp.pos)
    if lamp.sprite then
        lamp.spritepixvis = util.GetPixelVisibleHandle()
        lamp.sprite_brightness = lamp.sprite_brightness or 1
    end
    self:InitLampData(lamp.warn, ent)
    self:InitLampData(lamp.off, ent)
    self:InitLampData(lamp.off_warn, ent)

    if not lamp.states then return end
    for _,v in pairs(lamp.states) do
        self:InitLampData(v, ent)
    end
end

---@param lamp tardis_lamp_complete
---@return number
function TARDIS:GetLampBrightness(lamp)
    local mult = TARDIS.IsHDREnabled() and LAMP_HDR_BRIGHTNESS_MULT or 1
    return lamp.brightness * mult
end

---@param lamp tardis_lamp_complete?
---@param pos Vector
---@param ang Angle
---@return ProjectedTexture?
function TARDIS:CreateLamp(lamp, pos, ang)
    if not lamp then return end
    if lamp.enabled == false then return end
    local pl = ProjectedTexture()
    pl:SetTexture(lamp.texture)
    pl:SetPos(pos)
    pl:SetAngles(ang)
    pl:SetHorizontalFOV(lamp.horizfov or lamp.fov)
    pl:SetVerticalFOV(lamp.vertfov or lamp.fov)
    pl:SetColor(lamp.color)
    pl:SetBrightness(self:GetLampBrightness(lamp))
    pl:SetFarZ(lamp.distance)
    pl:SetEnableShadows(lamp.shadows)
    pl:SetShadowFilter(lamp.shadowfilter)
    pl:SetNoCull(true)
    pl:Update()
    return pl
end

local matLight = Material("sprites/light_ignorez")

--- Draws a lamp's glow sprite, if it has one and it's visible from the eye.
---@param lamp tardis_lamp_complete
---@param pos Vector
---@param alpha_mult number?
function TARDIS:DrawLampSprite(lamp, pos, alpha_mult)
    if not lamp.sprite or not lamp.spritepixvis then return end
    -- adapted from https://github.com/Facepunch/garrysmod/blob/master/garrysmod/gamemodes/sandbox/entities/entities/gmod_lamp.lua

    local viewNormal = pos - EyePos()
    local distance = viewNormal:Length()

    render.SetMaterial(matLight)
    local visible = util.PixelVisible(pos, 16, lamp.spritepixvis)
    if not visible or visible <= 0 then return end

    local size = math.Clamp(distance * visible * 2, 64, 512)

    distance = math.Clamp(distance, 32, 800)
    local alpha = math.Clamp((1000 - distance) * visible * lamp.sprite_brightness, 0, 100) * (alpha_mult or 1)

    render.DrawSprite(pos, size, size, ColorAlpha(lamp.color, alpha))
    render.DrawSprite(pos, size * 0.4, size * 0.4, Color(255, 255, 255, alpha))
end
