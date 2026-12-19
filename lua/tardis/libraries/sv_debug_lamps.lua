-- Debug lamps

--- Spawns a debug lamp for each lamp; using one prints its definition relative to ent.
---@param ent Entity
---@param lamps tardis_lamp[]?
---@return gmod_tardis_debug_lamp[]?
function TARDIS:CreateDebugLamps(ent, lamps)
    if not lamps then return end

    local debug_lamps = {}
    for _,v in pairs(lamps) do
        if v then
            local lamp = ents.Create("gmod_tardis_debug_lamp") --[[@as gmod_tardis_debug_lamp]]
            if IsValid(lamp) then
                lamp:Spawn()
                lamp:SetupFromLamp(v, ent)
                table.insert(debug_lamps, lamp)
            end
        end
    end
    return debug_lamps
end

---@param debug_lamps gmod_tardis_debug_lamp[]?
function TARDIS:RemoveDebugLamps(debug_lamps)
    if not debug_lamps then return end
    for _,v in pairs(debug_lamps) do
        if IsValid(v) then
            v:Remove()
        end
    end
end

---@param debug_lamps gmod_tardis_debug_lamp[]?
---@param on boolean
function TARDIS:SetDebugLampsPower(debug_lamps, on)
    if not debug_lamps then return end
    for _,v in pairs(debug_lamps) do
        if IsValid(v) and not v:GetNoPower() then
            v:SetOn(on)
        end
    end
end

--- Carries debug lamps along when the entity they belong to moves from (old_pos, old_ang) to its current place.
---@param debug_lamps gmod_tardis_debug_lamp[]?
---@param ent Entity
---@param old_pos Vector
---@param old_ang Angle
function TARDIS:MoveDebugLamps(debug_lamps, ent, old_pos, old_ang)
    if not debug_lamps then return end
    local pos, ang = ent:GetPos(), ent:GetAngles()
    for _,v in pairs(debug_lamps) do
        if IsValid(v) and not v.held then
            local lpos, lang = WorldToLocal(v:GetPos(), v:GetAngles(), old_pos, old_ang)
            local wpos, wang = LocalToWorld(lpos, lang, pos, ang)
            v:SetPos(wpos)
            v:SetAngles(wang)
        end
    end
end
