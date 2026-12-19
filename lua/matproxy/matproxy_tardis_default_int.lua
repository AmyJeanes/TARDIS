-- GetData evaluates its default every call, so an inline Color() below would
-- allocate one per material bind whether or not the default is used.
local DEFAULT_ENV_COL = Color(0, 200, 255)
local DEFAULT_FLOOR_COL = Color(230, 230, 210)
local DEFAULT_ROTOR_COL = Color(255, 255, 255)

matproxy.Add({
    name = "TARDIS_DefaultInt_EnvColor",

    ---@param self table
    ---@param mat IMaterial
    ---@param values table
    init = function(self, mat, values)
        self.ResultTo = values.resultvar
    end,

    ---@param self table
    ---@param mat IMaterial
    ---@param ent Entity?
    bind = function(self, mat, ent)
        local ext = TARDIS:GetMatProxyExterior(ent)
        if not ext then return end

        local col = ext:GetData("default_int_env_color", DEFAULT_ENV_COL)
        local power = ext:GetPower()

        if self.lastcol ~= col or self.lastpower ~= power then
            self.lastcol = col
            self.lastpower = power

            col = Color(col.r, col.g, col.b):ToVector()
            if not power then
                col = col * 0.1
            end

            mat:SetVector(self.ResultTo, col);
        end
    end
})

matproxy.Add({
    name = "TARDIS_DefaultInt_FloorLightsColor",

    ---@param self table
    ---@param mat IMaterial
    ---@param values table
    init = function(self, mat, values)
        self.ResultTo = values.resultvar
    end,

    ---@param self table
    ---@param mat IMaterial
    ---@param ent Entity?
    bind = function(self, mat, ent)
        local ext = TARDIS:GetMatProxyExterior(ent)
        if not ext then return end

        local col = ext:GetData("default_int_floor_lights_color", DEFAULT_FLOOR_COL)

        if self.lastcol ~= col then
            self.lastcol = col

            col = Color(col.r, col.g, col.b):ToVector()
            mat:SetVector(self.ResultTo, col);
        end
    end
})

matproxy.Add({
    name = "TARDIS_DefaultInt_RotorInColor",

    ---@param self table
    ---@param mat IMaterial
    ---@param values table
    init = function(self, mat, values)
        self.ResultTo = values.resultvar
    end,

    ---@param self table
    ---@param mat IMaterial
    ---@param ent Entity?
    bind = function(self, mat, ent)
        local ext = TARDIS:GetMatProxyExterior(ent)
        if not ext then return end

        local col = ext:GetData("default_int_rotor_color", DEFAULT_ROTOR_COL)

        if self.lastcol ~= col then
            self.lastcol = col

            col = Color(col.r, col.g, col.b):ToVector()
            mat:SetVector(self.ResultTo, col)
        end
    end
})

matproxy.Add({
    name = "TARDIS_DefaultInt_TelepathicsAddColor",

    ---@param self table
    ---@param mat IMaterial
    ---@param values table
    init = function(self, mat, values)
        self.ResultTo = values.resultvar
    end,

    ---@param self table
    ---@param mat IMaterial
    ---@param ent Entity?
    bind = function(self, mat, ent)
        local ext = TARDIS:GetMatProxyExterior(ent)
        if not ext then return end

        local time = ext:GetData("destination_last_toggle")
        local timediff = time and (RealTime() - time)

        if time then
            timediff = math.Clamp(math.abs(timediff), 0, 1)
            mat:SetFloat(self.ResultTo, 3 * (1 - timediff))
            return
        end

        if mat:GetFloat(self.ResultTo) ~= 0 then
            mat:SetFloat(self.ResultTo, 0)
        end
    end
})


matproxy.Add({
    name = "TARDIS_DefaultInt_SonicCharger",
    init = function (self, mat, values)
        self.ResultTo = values.resultvar
        self.on_var = values.onvar
        self.off_var = values.offvar
    end,
    ---@param self table
    ---@param mat IMaterial
    ---@param ent Entity?
    bind = function(self, mat, ent)
        local ext = TARDIS:GetMatProxyExterior(ent)
        if not ext then return end

        local active = ext:GetData("default_sonic_charger_active")

        if active ~= self.last_active then
            self.last_active = active
            local var = active and self.on_var or self.off_var
            if not var then return end

            mat:SetVector(self.ResultTo, mat:GetVector(var))
        end
    end,
})

matproxy.Add({
    name = "TARDIS_DefaultInt_ThrottleLights",
    init = function (self, mat, values)
        self.ResultTo = values.resultvar
        self.on_var = values.onvar
        self.off_var = values.offvar

        self.ResultTo2 = values.resultvar2
        self.on_var2 = values.onvar2
        self.off_var2 = values.offvar2

        self.ResultTo3 = values.resultvar3
        self.on_var3 = values.onvar3
        self.off_var3 = values.offvar3
    end,
    ---@param self table
    ---@param mat IMaterial
    ---@param ent Entity?
    bind = function(self, mat, ent)
        if not IsValid(ent) or not ent.TardisPart or not IsValid(ent.interior) or ent.ID ~= "default_throttle_lights" then
            if not self.last_on then
                self.last_on = true
                mat:SetVector(self.ResultTo, mat:GetVector(self.on_var))
                mat:SetVector(self.ResultTo2, mat:GetVector(self.on_var2))
                mat:SetVector(self.ResultTo3, mat:GetVector(self.on_var3))
            end
            return
        end

        local throttle = ent.interior:GetPart("default_throttle")
        if not IsValid(throttle) then return end

        local on = throttle:GetOn()

        if on ~= self.last_on then
            self.last_on = on
            local var = on and self.on_var or self.off_var
            local var2 = on and self.on_var2 or self.off_var2
            local var3 = on and self.on_var3 or self.off_var3
            if not var or not var2 or not var3 then return end

            mat:SetVector(self.ResultTo, mat:GetVector(var))
            mat:SetVector(self.ResultTo2, mat:GetVector(var2))
            mat:SetVector(self.ResultTo3, mat:GetVector(var3))
        end
    end,
})

