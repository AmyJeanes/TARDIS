AddCSLuaFile("cl_init.lua")
AddCSLuaFile("shared.lua")

include("shared.lua")

function ENT:Initialize()
    self:SetModel(self.Model)
    self:PhysicsInit(SOLID_VPHYSICS)
    self:SetCollisionGroup(COLLISION_GROUP_WORLD)
    self:DrawShadow(false)
    self:SetUseType(SIMPLE_USE)

    local phys = self:GetPhysicsObject()
    if IsValid(phys) then
        phys:EnableGravity(false)
        phys:EnableMotion(false)
    end
end

--- Copies a lamp definition onto this debug lamp, placing its light at the lamp's position relative to ent.
---@param lamp tardis_lamp
---@param ent Entity
function ENT:SetupFromLamp(lamp, ent)
    self.tardis = ent
    self.lamp_data = lamp

    local data = TARDIS:CopyTable(lamp) --[[@as tardis_lamp_complete]]
    TARDIS:ParseLampTable(data)

    local ang = ent:LocalToWorldAngles(data.ang)
    self:SetAngles(ang)
    self:SetPos(ent:LocalToWorld(data.pos) - ang:Forward() * self.LightOffset.x)

    local c = data.color
    self:SetOn(data.enabled ~= false)
    self:SetLightColor(Vector(c.r / 255, c.g / 255, c.b / 255))
    self:SetBrightness(data.brightness)
    self:SetDistance(data.distance)
    self:SetHorizFOV(math.Round(data.horizfov or data.fov))
    self:SetVertFOV(math.Round(data.vertfov or data.fov))
    self:SetShadows(data.shadows)
    self:SetShadowFilter(data.shadowfilter)
    self:SetSprite(data.sprite or false)
    self:SetSpriteBrightness(data.sprite_brightness or 1)
    self:SetNoPower(data.nopower or false)
    self:SetTexture(data.texture)
end

---@param n number
---@return number
local function Round(n)
    return math.Round(n, 3)
end

--- Prints this lamp's definition, relative to its TARDIS, ready to paste into metadata.
function ENT:PrintLampDefinition()
    local ent = self.tardis
    if not IsValid(ent) then return end

    local lamp = self:GetLampTable()
    local pos = ent:WorldToLocal(self:GetLightPos())
    local ang = ent:WorldToLocalAngles(self:GetAngles())
    local c = lamp.color

    local lines = { "{" }
    ---@param line string
    local function add(line) lines[#lines + 1] = "\t" .. line end

    add("pos = Vector(" .. Round(pos.x) .. ", " .. Round(pos.y) .. ", " .. Round(pos.z) .. "),")
    add("ang = Angle(" .. Round(ang.p) .. ", " .. Round(ang.y) .. ", " .. Round(ang.r) .. "),")
    add("color = Color(" .. c.r .. ", " .. c.g .. ", " .. c.b .. "),")
    add("texture = \"" .. lamp.texture .. "\",")
    if lamp.horizfov == lamp.vertfov then
        add("fov = " .. Round(lamp.horizfov) .. ",")
    else
        add("horizfov = " .. Round(lamp.horizfov) .. ",")
        add("vertfov = " .. Round(lamp.vertfov) .. ",")
    end
    add("distance = " .. Round(lamp.distance) .. ",")
    add("brightness = " .. Round(lamp.brightness) .. ",")
    if lamp.shadows then
        add("shadows = true,")
        add("shadowfilter = " .. Round(lamp.shadowfilter) .. ",")
        if lamp.horizfov ~= lamp.vertfov then
            add("-- the shadows only line up when horizfov and vertfov match")
        end
    end
    if lamp.sprite then
        add("sprite = true,")
        add("sprite_brightness = " .. Round(lamp.sprite_brightness) .. ",")
    end
    if lamp.nopower then
        add("nopower = true,")
    end
    local orig = self.lamp_data
    if orig and (orig.warn or orig.off or orig.off_warn or orig.states) then
        add("-- this lamp's warn/off/states variants aren't edited here: keep them from the original")
    end
    lines[#lines + 1] = "},"

    print(table.concat(lines, "\n"))
end

---@param activator Entity
---@param caller Entity
function ENT:Use(activator, caller)
    self:PrintLampDefinition()
end

hook.Add("PhysgunPickup", "tardis_debug_lamp", function(ply, ent)
    if ent:GetClass() ~= "gmod_tardis_debug_lamp" then return end
    ---@cast ent gmod_tardis_debug_lamp
    ent.held = true
end)

-- with gravity off, a released lamp would otherwise drift away
hook.Add("PhysgunDrop", "tardis_debug_lamp", function(ply, ent)
    if ent:GetClass() ~= "gmod_tardis_debug_lamp" then return end
    ---@cast ent gmod_tardis_debug_lamp
    ent.held = nil
    local phys = ent:GetPhysicsObject()
    if IsValid(phys) then
        phys:EnableMotion(false)
    end
end)
