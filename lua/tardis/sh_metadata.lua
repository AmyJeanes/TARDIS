-- Interiors

CreateConVar("tardis2_selected_interior", "", {FCVAR_REPLICATED}, "TARDIS - selected interior to spawn when not using the spawnmenu")

---@class tardis_metadata
---@field Interior tardis_interior_metadata
---@field Exterior tardis_exterior_metadata
---@field ExteriorOriginal tardis_exterior_metadata?
---@field ID string
---@field Name string?
---@field Base string|boolean
---@field BaseMerged boolean?
---@field Templates table<string, tardis_interior_template|false>?
---@field TemplatesMergeOrder string[]?
---@field Timings tardis_timings
---@field Versions tardis_versions?
---@field IsVersionOf string?
---@field CustomHooks table<string, tardis_custom_hook>?
---@field CustomControls table<string, tardis_custom_control>?
---@field CustomSettings table<string, tardis_custom_setting>?
---@field CustomMessages table<string, function>?
---@field SyncExteriorBodygroupToDoors boolean?
---@field SyncDoorBodygroups boolean?
---@field EnableClassicDoors boolean?
---@field NoSoundOnEnter boolean?
---@field Hidden boolean?

---@class tardis_interior_metadata
---@field Model string?
---@field ExitDistance number?
---@field Size tardis_box
---@field Portal tardis_interior_portal
---@field Fallback tardis_interior_fallback
---@field Sounds tardis_interior_sound_metadata
---@field IdleSound tardis_sound_entry[]?
---@field Tips table[]
---@field CustomTips tardis_custom_tip[]?
---@field PartTips table<string, tardis_part_tip>?
---@field TipSettings tardis_tip_settings
---@field LightOverride tardis_light_override
---@field Light tardis_interior_light?
---@field Lights table<string, tardis_interior_light>?
---@field ScreensEnabled boolean?
---@field UseFullName boolean
---@field Screens tardis_screen[]?
---@field Parts table<string, table|false>
---@field Controls table<string, string>?
---@field TextureSets table<string, tardis_texture_set>
---@field CustomPortals table<string, doors_custom_portal>?
---@field FalseWorlds table<string, worldportals_false_world>?
---@field FalseWorldWindows table<string, tardis_false_world_window>?
---@field ExitBox tardis_box?
---@field UI_Theme string?
---@field MatProxy tardis_matproxy?
---@field FloorLevel number?
---@field IntDoorAnimationTime number?
---@field CustomHooks { [1]: string|table<string, boolean>, [2]: function }[]?
---@field RequireLightOverride boolean?
---@field RequireHighModelDetail boolean?
---@field RequireHighShadowDetail boolean?
---@field BreakdownEffectPos Vector?
---@field Sequences string?
---@field PortalNoCollide boolean?
---@field RoundThings Vector[]?
---@field Scanners tardis_scanner[]?
---@field Lamps tardis_lamp[]?
---@field Seats tardis_seat[]?

---@class tardis_exterior_metadata
---@field Model string?
---@field Mass number?
---@field ExcludedSkins integer[]?
---@field WinterSkins integer[]?
---@field DoorAnimationTime number
---@field ScannerOffset Vector
---@field PhaseMaterial string?
---@field Portal tardis_exterior_portal
---@field Fallback tardis_exterior_fallback
---@field Light tardis_exterior_light
---@field ProjectedLight tardis_projected_light
---@field Lamps tardis_lamp[]?
---@field Sounds tardis_exterior_sound_metadata
---@field Chameleon tardis_chameleon
---@field LockedDoor tardis_locked_door
---@field Parts table<string, table|false>
---@field Controls table<string, string>?
---@field Teleport tardis_teleport
---@field TextureSets table<string, tardis_texture_set>
---@field CustomHooks { [1]: string|table<string, boolean>, [2]: function }[]?
---@field UseLegacyDoors boolean?
---@field PortalNoCollide boolean?
---@field ID string?
---@field Base string|boolean|nil
---@field Name string?
---@field Category string?

---@class tardis_portal_point
---@field pos Vector
---@field ang Angle

---@class tardis_interior_portal
---@field pos Vector
---@field ang Angle
---@field width number
---@field height number
---@field thickness number?
---@field inverted boolean?
---@field exit_point_offset tardis_portal_point?
---@field exit_point tardis_portal_point?

---@class tardis_exterior_portal
---@field pos Vector
---@field ang Angle
---@field width number
---@field height number
---@field model string?
---@field model_offset tardis_model_offset
---@field thickness number?
---@field inverted boolean?
---@field exit_point_offset tardis_portal_point?
---@field exit_point tardis_portal_point?

---@class tardis_box
---@field Min Vector
---@field Max Vector

---@class tardis_interior_fallback
---@field pos Vector
---@field ang Angle

---@class tardis_exterior_fallback
---@field pos Vector
---@field ang Angle

---@class tardis_exterior_light
---@field enabled boolean?
---@field pos Vector?
---@field color Color
---@field warncolor Color?
---@field dynamicpos Vector?
---@field dynamicbrightness number?
---@field dynamicsize number

---@class tardis_interior_light_state
---@field enabled boolean?
---@field color Color?
---@field pos Vector?
---@field brightness number?
---@field falloff number?
---@field warn_color Color?
---@field warncolor Color?
---@field warn_pos Vector?
---@field warn_brightness number?
---@field warn_falloff number?
---@field nopower boolean?
---@field off_color Color?
---@field off_pos Vector?
---@field off_brightness number?
---@field off_falloff number?
---@field off_warn_color Color?
---@field off_warn_pos Vector?
---@field off_warn_brightness number?
---@field off_warn_falloff number?
---@field states table<string, tardis_interior_light_state>?

---@class tardis_interior_light : tardis_interior_light_state
---@field NoLO tardis_interior_light_state?
---@field NoExtra tardis_interior_light_state?
---@field NoExtraNoLO tardis_interior_light_state?

--- Runtime variant of a light state after ParseLightTable: the base fields are
--- defaulted (so non-optional here) plus the precomputed colour vectors, world
--- positions and local-model-light render tables.
---@class tardis_interior_light_state_complete : tardis_interior_light_state
---@field color Color
---@field pos Vector
---@field brightness number
---@field falloff number
---@field warn_color Color
---@field warn_pos Vector
---@field warn_brightness number
---@field warn_falloff number
---@field off_color Color
---@field off_pos Vector
---@field off_brightness number
---@field off_falloff number
---@field off_warn_color Color
---@field off_warn_pos Vector
---@field off_warn_brightness number
---@field off_warn_falloff number
---@field color_vec Vector
---@field pos_global Vector
---@field warn_color_vec Vector
---@field warn_pos_global Vector
---@field off_color_vec Vector
---@field off_pos_global Vector
---@field off_warn_color_vec Vector
---@field off_warn_pos_global Vector
---@field render_table table
---@field warn_render_table table
---@field off_render_table table
---@field off_warn_render_table table

---@class tardis_interior_light_data
---@field main tardis_interior_light_state_complete
---@field extra table<string, tardis_interior_light_state_complete>

---@class tardis_light_override
---@field basebrightness number
---@field nopowerbrightness number
---@field transitionspeed number
---@field basebrightnessRGB Vector|number[]|nil
---@field nopowerbrightnessRGB Vector|number[]|nil
---@field parts table<string, number>?
---@field parts_nopower table<string, number>?

---@class tardis_projected_light
---@field brightness number?
---@field farz number?
---@field offset Vector?
---@field texture string?
---@field baselightmix number
---@field color Color?
---@field warncolor Color?
---@field vertfov number?
---@field horizfov number?

---@class tardis_chameleon
---@field AnimTime number
---@field Enable boolean?

---@class tardis_locked_door
---@field AnimPos number
---@field AnimTime number
---@field AnimEnabled boolean?

---@class tardis_tip_settings
---@field style string?
---@field view_range_min number
---@field view_range_max number
---@field TextOverrides table<string, string>?

---@class tardis_timings
---@field DematAbortState number
---@field DematFail number
---@field MatFail number
---@field TakeOffState number
---@field ParkingState number

---@alias tardis_sequence_speed number|{ Demat: number, Mat: number }

---@class tardis_teleport
---@field SequenceSpeed tardis_sequence_speed
---@field SequenceSpeedWarning tardis_sequence_speed
---@field SequenceSpeedHads tardis_sequence_speed
---@field DematInterruptSpeed number
---@field PrematDelay number
---@field DematSequence number[]
---@field MatSequence number[]
---@field HadsDematSequence number[]
---@field DematSequenceSaved number[]?
---@field MatSequenceSaved number[]?
---@field HadsDematSequenceSaved number[]?
---@field DematSequenceDelays number[]?
---@field DematHadsSequenceDelays number[]?
---@field MatSequenceDelays number[]?
--- Use `tardis2_debug_crossfade` to configure
---@field Crossfade tardis_teleport_crossfade
--- When to return the throttle during a teleport:
--- `jump`: At the time of the teleport jump, just before mat starts
--- `finish`: When the tardis has finished landing after mat finishes
--- `none`: Disabled, never return the throttle automatically
---@field ThrottleReset ("jump"|"finish"|"none")?

---@class tardis_teleport_crossfade
---@field MatStart number
---@field MatFade number
---@field DematStart number
---@field DematFade number

---@class tardis_interior_sound_metadata
---@field Damage tardis_sound_damage
---@field Teleport tardis_interior_sound_teleport
---@field Power tardis_sound_power
---@field SequenceOK string?
---@field SequenceFail string?
---@field Cloister string?
---@field Lock string?
---@field Unlock string?
---@field Idle tardis_sound_entry[]?
---@field Door tardis_sound_door?
---@field Chameleon string?
---@field FlightLoop string|tardis_sound_entry|nil
---@field FlightLoopDamaged string|tardis_sound_entry|nil
---@field FlightLoopBroken string|tardis_sound_entry|nil
---@field FlightLand string?
---@field FlightFall string?

---@class tardis_exterior_sound_metadata
---@field Teleport tardis_exterior_sound_teleport
---@field Door tardis_sound_door
---@field Idle tardis_sound_entry[]?
---@field RepairFinish string
---@field RepairLoop string?
---@field Lock string
---@field Unlock string
---@field Spawn string
---@field Delete string
---@field FlightLoop string|tardis_sound_entry
---@field FlightLoopDamaged string|tardis_sound_entry
---@field FlightLoopBroken string|tardis_sound_entry
---@field FlightLand string
---@field FlightFall string
---@field BrokenFlightTurn string[]
---@field BrokenFlightExplosion string
---@field BrokenFlightEnable string
---@field BrokenFlightDisable string
---@field Cloak string
---@field CloakOff string
---@field Chameleon string

---@class tardis_sound_damage
---@field Crash string
---@field BigCrash string
---@field Explosion string
---@field Death string
---@field Artron string

---@class tardis_sound_door
---@field enabled boolean?
---@field open string
---@field close string
---@field locked string

---@class tardis_sound_power
---@field On string
---@field Off string

---@class tardis_interior_sound_teleport
---@field demat string?
---@field demat_damaged string?
---@field demat_hads string?
---@field demat_fail string?
---@field demat_fail_loop string?
---@field demat_fail_loop_stop string?
---@field mat string?
---@field mat_damaged string?
---@field mat_fail string?
---@field interrupt string?

---@class tardis_exterior_sound_teleport
---@field demat string
---@field demat_damaged string
---@field demat_hads string
---@field demat_fail string
---@field demat_fail_loop string?
---@field demat_fail_loop_stop string?
---@field mat string
---@field mat_damaged string
---@field mat_fail string
---@field interrupt string

---@class tardis_version_entry
---@field id string
---@field name string?
---@field classic_doors_id string?
---@field double_doors_id string?

---@class tardis_versions
---@field main tardis_version_entry?
---@field other tardis_version_entry[]?
---@field randomize boolean?
---@field custom table<string, table>?
---@field list_all table?
---@field list_original table?
---@field allow_custom boolean?
---@field randomize_custom boolean?

---@class tardis_versions_complete : tardis_versions
---@field main tardis_version_entry
---@field other tardis_version_entry[]
---@field custom table<string, table>
---@field list_all table
---@field list_original table

---@class tardis_model_offset
---@field pos Vector
---@field ang Angle

---@class tardis_sound_entry
---@field path string
---@field volume number?
---@field through_doors number?

---@class tardis_matproxy
---@field Color1 Color
---@field Color2 Color
---@field Color3 Color
---@field VortexColor Color?

---@class tardis_seat
---@field pos Vector
---@field ang Angle

---@class tardis_screen
---@field pos Vector
---@field ang Angle
---@field width number
---@field height number
---@field gui_rows number?
---@field power_off_black boolean?

---@class tardis_scanner
---@field part string?
---@field mat string
---@field width number
---@field height number
---@field ang Angle
---@field fov number

---@class tardis_custom_tip
---@field pos Vector
---@field right boolean?
---@field down boolean?
---@field part string?

---@class tardis_part_tip
---@field pos Vector?
---@field right boolean?
---@field down boolean?

---@class tardis_lamp
---@field pos Vector
---@field color Color
---@field texture string?
---@field fov number?
---@field horizfov number? Shadows only line up when this matches `vertfov`
---@field vertfov number? Shadows only line up when this matches `horizfov`
---@field distance number?
---@field brightness number?
---@field ang Angle?
---@field shadows boolean?
---@field shadowfilter number?
---@field sprite boolean?
---@field sprite_brightness number?
---@field enabled boolean?
---@field nopower boolean?
---@field states table<string, tardis_lamp>?
---@field warn tardis_lamp?
---@field off tardis_lamp?
---@field off_warn tardis_lamp?

--- Runtime variant of a lamp after ParseLampTable/InitLampData: the base fields
--- are defaulted (so non-optional here) plus the parsed flag, precomputed world
--- position and sprite pixel-visibility handle.
---@class tardis_lamp_complete : tardis_lamp
---@field texture string
---@field fov number
---@field distance number
---@field brightness number
---@field ang Angle
---@field shadows boolean
---@field shadowfilter number
---@field sprite_brightness number
---@field parsed boolean
---@field pos_global Vector
---@field spritepixvis pixelvis_handle_t
---@field states table<string, tardis_lamp_complete>?
---@field warn tardis_lamp_complete?
---@field off tardis_lamp_complete?
---@field off_warn tardis_lamp_complete?

---@class tardis_interior_template
---@field override boolean?
---@field condition (fun(id: string, ply: Player, ent: gmod_tardis|gmod_tardis_interior): boolean?)?
---@field ignore_missing boolean?
---@field fail_msg string?
---@field fail function?
---@field realID string?
---@field parts_rotation Angle?
---@field parts_offset Vector?

---@class tardis_custom_control
---@field int_func function
---@field power_independent boolean?
---@field screen_button boolean?
---@field tip_text string?

---@class tardis_custom_setting
---@field text string?
---@field value_type string?
---@field value any
---@field options table<string, string>?

---@class tardis_custom_hook
---@field inthooks table<string, boolean>?
---@field exthooks table<string, boolean>?
---@field func fun(ext: gmod_tardis, int: gmod_tardis_interior, ...): any

---@class tardis_texture_set
---@field prefix string?
---@field base string?
---@field [integer] { [1]: string, [2]: integer, [3]: string }

---@class tardis_false_world_window : doors_portal_side
---@field falseworld string?

function TARDIS:LoadInteriors()
    if TARDIS.InteriorsLoading then return end

    ---@type table<string, tardis_metadata>
    TARDIS.Metadata = {}
    ---@type table<string, tardis_metadata>
    TARDIS.MetadataRaw = {}
    ---@type table<string, tardis_metadata>
    TARDIS.MetadataTemplates = {}
    ---@type table<string, tardis_versions_complete>
    TARDIS.MetadataVersions = {}
    ---@type table<string, table<string, table>>
    TARDIS.MetadataCustomVersions = {}

    ---@type table<string, tardis_exterior_metadata>
    TARDIS.ExteriorsMetadata = {}
    ---@type table<string, table>
    TARDIS.ExteriorsMetadataRaw = {}
    TARDIS.ExteriorCategories = {}

    TARDIS.ImportedExteriors = {}

    TARDIS.IntCustomSettings = {}
    TARDIS.IntUpdatesPerTemplate = {}

    TARDIS.InteriorsLoading = true
    TARDIS:LoadFolder("metadata")
    TARDIS:LoadFolder("interiors/templates", nil, true)
    TARDIS:LoadFolder("interiors", nil, true)
    TARDIS:LoadFolder("interiors/exteriors", nil, true)
    TARDIS:LoadFolder("interiors/versions", nil, true)
    TARDIS.InteriorsLoading = nil

    hook.Call("TARDIS_MetadataLoaded", GAMEMODE)
    hook.Call("TARDIS_PostMetadataLoaded", GAMEMODE)
end

---@param ext_m table?
function TARDIS:PreMergeExteriorMetadata(ext_m)
    if ext_m and ext_m.Teleport then
        if ext_m.Teleport.HadsDematSequence then
            ext_m.Teleport.HadsDematSequenceSaved = table.Copy(ext_m.Teleport.HadsDematSequence)
        end

        if ext_m.Teleport.DematSequence then
            ext_m.Teleport.DematSequenceSaved = table.Copy(ext_m.Teleport.DematSequence)
        end

        if ext_m.Teleport.MatSequence then
            ext_m.Teleport.MatSequenceSaved = table.Copy(ext_m.Teleport.MatSequence)
        end
    end
end

---@param ext_m table?
function TARDIS:PostMergeExteriorMetadata(ext_m)
    if ext_m and ext_m.Teleport then
        if ext_m.Teleport.DematSequenceSaved then
            ext_m.Teleport.DematSequence = ext_m.Teleport.DematSequenceSaved
            ext_m.Teleport.DematSequenceSaved = nil
        end

        if ext_m.Teleport.MatSequenceSaved then
            ext_m.Teleport.MatSequence = ext_m.Teleport.MatSequenceSaved
            ext_m.Teleport.MatSequenceSaved = nil
        end

        if ext_m.Teleport.HadsDematSequenceSaved then
            ext_m.Teleport.HadsDematSequence = ext_m.Teleport.HadsDematSequenceSaved
            ext_m.Teleport.HadsDematSequenceSaved = nil
        end
    end
end

---@param base table
---@param override table
---@return tardis_metadata
function TARDIS:MergeMetadata(base, override)
    ---@type tardis_metadata
    local copy=table.Copy(base)
    self:PreMergeExteriorMetadata(override.Exterior)
    table.Merge(copy,override)
    self:PostMergeExteriorMetadata(copy.Exterior)
    return copy
end

---@param id string
function TARDIS:ClearMetadata(id)
    self.Metadata[id] = nil
    for k,v in pairs(self.MetadataRaw) do
        if v.Base == id then
            self:ClearMetadata(k)
        end
    end
end

---@param metadata table
function TARDIS:ValidateMetadata(metadata)
    if metadata.Interior then
        if metadata.Interior.Size and (metadata.Interior.Size.Min or metadata.Interior.Size.Max) then
            if not metadata.Interior.Size.Min then
                return "Interior.Size.Min not set"
            end

            if not metadata.Interior.Size.Max then
                return "Interior.Size.Max not set"
            end

            if metadata.Interior.Size.Min.x >= metadata.Interior.Size.Max.x then
                return "Interior.Size.Min.x >= Maxs.x"
            end

            if metadata.Interior.Size.Min.y >= metadata.Interior.Size.Max.y then
                return "Interior.Size.Min.y >= Maxs.y"
            end

            if metadata.Interior.Size.Min.z >= metadata.Interior.Size.Max.z then
                return "Interior.Size.Min.z >= Maxs.z"
            end
        end

        if metadata.Interior.ExitBox and (metadata.Interior.ExitBox.Min or metadata.Interior.ExitBox.Max) then
            if not metadata.Interior.ExitBox.Min then
                return "Interior.ExitBox.Min not set"
            end

            if not metadata.Interior.ExitBox.Max then
                return "Interior.ExitBox.Max not set"
            end

            if metadata.Interior.ExitDistance then
                return "Interior.ExitDistance cannot be used with Interior.ExitBox"
            end

            if metadata.Interior.ExitBox.Min.x >= metadata.Interior.ExitBox.Max.x then
                return "Interior.ExitBox.Min.x >= Maxs.x"
            end

            if metadata.Interior.ExitBox.Min.y >= metadata.Interior.ExitBox.Max.y then
                return "Interior.ExitBox.Min.y >= Maxs.y"
            end

            if metadata.Interior.ExitBox.Min.z >= metadata.Interior.ExitBox.Max.z then
                return "Interior.ExitBox.Min.z >= Maxs.z"
            end
        end
    end
end

---@param int_id string
function TARDIS:SetupFalseWorlds(int_id)
    if not (wp and wp.addfalseworld) then return end

    local t = self.MetadataRaw[int_id]
    if not (t and t.Interior) then return end

    local locals = t.Interior.FalseWorlds
    if locals then
        for k, world in pairs(locals) do
            local fw_id = "tardis_" .. tostring(int_id) .. "_" .. tostring(k)
            local copy = table.Copy(world) --[[@as worldportals_false_world]]
            copy.id = fw_id
            wp.addfalseworld(copy)
        end
    end

    if t.Interior.FalseWorldWindows then
        for _, entry in pairs(t.Interior.FalseWorldWindows) do
            local name = entry.falseworld
            if name and locals and locals[name] then
                entry.falseworld = "tardis_" .. tostring(int_id) .. "_" .. tostring(name)
            end
        end
    end
end

-- wp may not have loaded yet during interior metadata load, so setup all false worlds after world init
hook.Add("InitPostEntity", "TARDIS_FalseWorlds", function()
    if not (wp and wp.addfalseworld) then return end
    for int_id in pairs(TARDIS.MetadataRaw) do
        TARDIS:SetupFalseWorlds(int_id)
    end
end)

-- Functionally identical to T = {} but gives proper type checking for interiors
---@api
---@return tardis_metadata
function TARDIS:NewInterior()
    return {}
end

---@api
---@param interior tardis_metadata
function TARDIS:AddInterior(interior)
    interior = table.Copy(interior) --[[@as tardis_metadata]]

    local id = interior.ID

    self.MetadataRaw[id] = interior

    local error = self:ValidateMetadata(interior)
    if error then
        ErrorNoHalt("TARDIS: Error in interior '"..id.."' metadata: "..error.."\n")
        return
    end

    self:ClearMetadata(id)

    -- setting up the stuff we need before spawning, e.g. in spawnmenu
    self:SetupVersions(id)
    self:AddSpawnmenuInterior(id)
    self:SetupTemplateUpdates(id)
    self:SetupCustomSettings(id)
    self:SetupFalseWorlds(id)

    if self.ImportedExteriors and self.ImportedExteriors[id] then
        self:ImportExterior(id, self.ImportedExteriors[id])
    end
end

---@param id string?
function TARDIS:SetupMetadata(id)
    if self.Metadata[id] then return end
    local t = self.MetadataRaw[id]
    if not t then return end

    local base = t.Base

    if base == true then
        self.Metadata[id] = t
        return
    end

    self:SetupMetadata(base)

    local m_base = self.Metadata[base]
    if not m_base then return end

    self.Metadata[id] = self:MergeMetadata(m_base, t)
    self.Metadata[id].Versions = nil -- we don't want those mixing up anywhere
end

local metadata_warned = {}

local deprecated_teleport_sound_fields = { "demat_fast", "mat_fast", "mat_damaged_fast", "fullflight", "fullflight_damaged" }
local deprecated_teleport_fields = { "SequenceSpeedFast", "SequenceSpeedWarnFast", "PrematDelayFast", "DematFastSequenceDelays", "MatFastSequenceDelays" }

---@param container table?
---@param fields string[]
---@param prefix string
---@param found string[]
local function collect_deprecated(container, fields, prefix, found)
    if not istable(container) then return end
    for _, key in ipairs(fields) do
        if container[key] ~= nil then
            found[#found + 1] = prefix .. key
        end
    end
end

---@param metadata tardis_metadata
---@param exterior boolean check the exterior part (true) or interior part (false)
---@param part_id string
---@param field string
---@param bad_value any
---@return boolean overridden
local function override_part_field(metadata, exterior, part_id, field, bad_value)
    local section = exterior and metadata.Exterior or metadata.Interior
    local part = section.Parts and section.Parts[part_id]
    if not istable(part) then return false end
    local lower = field:lower()
    local overridden = false
    for k, v in pairs(part) do
        if isstring(k) and v == bad_value and k:lower() == lower then
            part[k] = nil
            overridden = true
        end
    end
    return overridden
end

---@param id string?
---@param ent Entity?
---@return tardis_metadata
function TARDIS:CreateInteriorMetadata(id, ent)
    if ent then
        if ent.TardisExterior and ent.interior and ent.interior.metadata then
            if ent.interior.templates then
                ent.templates = ent.interior.templates
            end
            return ent.interior.metadata
        end
        if ent.TardisInterior and ent.exterior and ent.exterior.metadata then
            if ent.exterior.templates then
                ent.templates = ent.exterior.templates
            end
            return ent.exterior.metadata
        end
    end

    if id == nil then
        local cv_id = GetConVar("tardis2_selected_interior"):GetString()
        if cv_id ~= "" then
            id = cv_id
        end
    end

    self:SetupMetadata(id)

    local raw = self.Metadata[id]
    if raw == nil or raw.BaseMerged ~= true then
        return self:CreateInteriorMetadata("default", ent)
    end

    local metadata = TARDIS:CopyTable(raw)

    metadata = TARDIS:MergeTemplates(metadata, ent)

    metadata.Interior.TextureSets = TARDIS:GetMergedTextureSets(metadata.Interior.TextureSets)
    metadata.Exterior.TextureSets = TARDIS:GetMergedTextureSets(metadata.Exterior.TextureSets)

    local rgb_was_table = false
    local rgb = metadata.Interior.LightOverride.basebrightnessRGB
    if rgb and type(rgb) == "table" then
        metadata.Interior.LightOverride.basebrightnessRGB = Vector(rgb[1], rgb[2], rgb[3])
        rgb_was_table = true
    end

    -- Door collision is required, so an author disabling it is ignored
    local door_ext_overridden = override_part_field(metadata, true, "door", "collision", false)
    local door_int_overridden = override_part_field(metadata, false, "door", "collision", false)

    if SERVER and TARDIS.DevMode and not metadata_warned[id] then
        metadata_warned[id] = true

        if rgb_was_table then
            TARDIS:DevWarning("interior '%s' metadata: Interior.LightOverride.basebrightnessRGB should be a Vector, not a table", id)
        end
        if door_ext_overridden then
            TARDIS:DevWarning("interior '%s' metadata: Exterior.Parts[\"door\"].collision should not be false; ignoring it", id)
        end
        if door_int_overridden then
            TARDIS:DevWarning("interior '%s' metadata: Interior.Parts[\"door\"].collision should not be false; ignoring it", id)
        end

        local found = {}
        local ext_sounds = metadata.Exterior.Sounds and metadata.Exterior.Sounds.Teleport
        local int_sounds = metadata.Interior.Sounds and metadata.Interior.Sounds.Teleport
        collect_deprecated(ext_sounds, deprecated_teleport_sound_fields, "Exterior.Sounds.Teleport.", found)
        collect_deprecated(int_sounds, deprecated_teleport_sound_fields, "Interior.Sounds.Teleport.", found)
        collect_deprecated(metadata.Exterior.Teleport, deprecated_teleport_fields, "Exterior.Teleport.", found)
        if #found > 0 then
            TARDIS:DevInfo("interior '%s' sets teleport fields that are no longer used and can be removed: %s", id, table.concat(found, ", "))
        end

        local reset = metadata.Exterior.Teleport.ThrottleReset
        if reset ~= nil and reset ~= "jump" and reset ~= "finish" and reset ~= "none" then
            TARDIS:DevWarning("interior '%s' metadata: Exterior.Teleport.ThrottleReset is '%s', expected 'jump', 'finish' or 'none'; the throttle will not auto-return", id, tostring(reset))
        end
    end

    return metadata
end

---@api
function TARDIS:GetInteriors()
    return self.MetadataRaw
end

---@api
---@param id string
---@return tardis_metadata?
function TARDIS:GetInterior(id)
    return self.Metadata[id] or self.MetadataRaw[id]
end

---@api
---@param metadata tardis_metadata
---@return string
function TARDIS:GetTARDISName(metadata)
    local namekey = metadata.Name
    if not namekey then return TARDIS:GetPhrase("Common.TARDIS") end
    local name = TARDIS:GetPhrase(namekey)
    if metadata.Interior and metadata.Interior.UseFullName == false then return name end
    return TARDIS:GetPhrase("Common.TARDIS") .. " (" .. name .. ")"
end

---@param entry string|tardis_sound_entry|nil
---@return tardis_sound_entry?
function TARDIS:SoundEntry(entry)
    if entry == nil then return nil end
    if isstring(entry) then
        return { path = entry }
    end
    return entry.path and entry or nil
end

-- A single entry or path is accepted as a list of one
---@param sounds string|tardis_sound_entry|tardis_sound_entry[]|nil
---@return tardis_sound_entry[]?
function TARDIS:SoundEntries(sounds)
    if isstring(sounds) or (istable(sounds) and sounds.path) then
        return { self:SoundEntry(sounds) }
    end
    return sounds
end

TARDIS:LoadInteriors()
