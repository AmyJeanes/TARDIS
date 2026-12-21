-- Prompts

---@param text string
---@param yes_func fun()?
---@param no_func fun(dontask: boolean)?
local function query_dontask(text, yes_func, no_func)
    local window = vgui.Create("DFrame")
    window:SetTitle(TARDIS:GetPhrase("Common.TARDIS"))
    window:SetDraggable(false)
    window:ShowCloseButton(false)
    window:SetBackgroundBlur(true)
    window:SetDrawOnTop(true)

    local panel = vgui.Create("DPanel", window)
    panel:SetPaintBackground(false)

    local lines = string.Explode( "\n", text )

    local labels = {}
    for i=1,#lines do
        local label = vgui.Create("DLabel", panel)
        label:SetText(lines[i])
        label:SizeToContents()
        label:SetContentAlignment(5)
        label:SetTextColor(color_white)
        labels[i] = label
    end

    local buttonPanel = vgui.Create("DPanel", window)
    buttonPanel:SetTall(30)
    buttonPanel:SetPaintBackground(false)

    local x = 5
    local dontask = false

    local buttonYes = vgui.Create("DButton", buttonPanel)
    buttonYes:SetText(TARDIS:GetPhrase("Common.Yes"))
    buttonYes:SizeToContents()
    buttonYes:SetTall(20)
    buttonYes:SetWide(buttonYes:GetWide() + 20)
    buttonYes.DoClick = function() window:Close() if yes_func then yes_func() end end
    buttonYes:SetPos(x, 5)

    x = x + buttonYes:GetWide() + 5

    local buttonNo = vgui.Create("DButton", buttonPanel)
    buttonNo:SetText(TARDIS:GetPhrase("Common.No"))
    buttonNo:SizeToContents()
    buttonNo:SetTall(20)
    buttonNo:SetWide(buttonNo:GetWide() + 20)
    buttonNo.DoClick = function() window:Close() if no_func then no_func(dontask) end end
    buttonNo:SetPos(x, 5)

    x = x + buttonNo:GetWide() + 5

    local buttonDontAsk = vgui.Create("DCheckBoxLabel", buttonPanel)
    buttonDontAsk:SetText(TARDIS:GetPhrase("Common.DontAskAgain"))
    buttonDontAsk:SizeToContents()
    buttonDontAsk:SetTall(20)
    buttonDontAsk:SetWide(buttonDontAsk:GetWide() + 20)
    ---@param val boolean
    buttonDontAsk.OnChange = function(_, val) dontask = val end
    buttonDontAsk:SetPos(x, 5)
    x = x + buttonDontAsk:GetWide() + 5

    buttonPanel:SetWide(x)

    local w, h = 0, 0
    for i=1,#labels do
        local lw, lh = labels[i]:GetSize()
        w = math.max(w, lw)
        h = h + lh
    end
    w = math.max(w, buttonPanel:GetWide())
    window:SetSize(w + 50, h + 25 + 45 + 10)
    window:Center()
    panel:StretchToParent(5, 25, 5, 45)
    local y = 5
    for i=1,#labels do
        local label = labels[i]
        label:SetPos(5, y)
        label:SetWide(panel:GetWide() - 10)
        y = y + label:GetTall()
    end

    buttonPanel:CenterHorizontal()
    buttonPanel:AlignBottom(8)

    window:MakePopup()
    window:DoModal()
end

ENT:AddHook("PlayerEnter", "lightingoverride_prompt", function(self, ply)
    if ply ~= LocalPlayer() then return end
    local require_override = (self.metadata.Interior.RequireLightOverride == true)
    local light_override = TARDIS:GetSetting("lightoverride-enabled")
    local noshow = TARDIS:GetSetting("light_override_prompt_noshow")
    local shown = self:GetData("light_override_prompt_shown", false)
    if require_override and not light_override and not noshow and not shown then
        query_dontask(
            TARDIS:GetPhrase("Prompts.LightingOverride"),
            function() TARDIS:SetSetting("lightoverride-enabled", true) end,
            function(dontask) if dontask then TARDIS:SetSetting("light_override_prompt_noshow", true) end end
        )
        self:SetData("light_override_prompt_shown", true)
    end
end)

ENT:AddHook("PlayerEnter", "lod_prompt", function(self, ply)
    if ply ~= LocalPlayer() then return end
    if self.metadata.Interior.RequireHighModelDetail ~= false and GetConVarNumber("r_rootlod")>0 then
            Derma_Query(
            TARDIS:GetPhrase("Prompts.LOD"),
            TARDIS:GetPhrase("Common.TARDIS"),
            TARDIS:GetPhrase("Common.Yes"),
            function()
                RunConsoleCommand("r_rootlod", 0)
            end,
            TARDIS:GetPhrase("Common.No"),
            nil
       )
    end
end)

ENT:AddHook("PlayerEnter", "shadowdetail_prompt", function(self, ply)
    if ply ~= LocalPlayer() then return end
    local require_override = (self.metadata.Interior.RequireHighShadowDetail == true)
    local noshow = TARDIS:GetSetting("shadow_detail_prompt_noshow")
    local shown = self:GetData("shadow_detail_prompt_shown", false)
    if require_override and GetConVarNumber("r_flashlightdepthres")<4096 and not noshow and not shown then
        query_dontask(
            TARDIS:GetPhrase("Prompts.ShadowDetail"),
            function() RunConsoleCommand("r_flashlightdepthres", 4096) end,
            function(dontask) if dontask then TARDIS:SetSetting("shadow_detail_prompt_noshow", true) end end
        )

        self:SetData("shadow_detail_prompt_shown", true)
    end
end)
