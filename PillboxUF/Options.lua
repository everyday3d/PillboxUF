-- The options window: a big sample square with a button at each spot to pick what shows there, and the size switches.
local ADDON, ns = ...
local F = ns.F

local WIDTH, HEIGHT = 820, 696
local win, body, panel     -- my own window, everything on it, and the page in the game's AddOns options

-- the size profile the steppers work on
local function Profile() return F.DB().sizes[F.editing] end

local function Changed()
    if F.Apply then F.Apply() end
    if win and win.Refresh then win.Refresh() end
end

local function Button(parent, text, w, click)
    local b = CreateFrame("Button", nil, parent, "UIPanelButtonTemplate")
    b:SetSize(w, 22)
    b:SetText(text)
    b:RegisterForClicks("AnyUp")
    b:SetScript("OnClick", click)
    return b
end

local function Check(parent, text, key, y, after, x, where)
    where = where or F.DB
    local cb = CreateFrame("CheckButton", nil, parent, "UICheckButtonTemplate")
    cb:SetPoint("TOPLEFT", x or 14, y)
    cb:SetSize(24, 24)
    local fs = cb:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
    fs:SetPoint("LEFT", cb, "RIGHT", 4, 0)
    fs:SetText(text)
    cb:SetScript("OnClick", function(self)
        where()[key] = self:GetChecked() and true or false
        if after then after() end
        Changed()
    end)
    cb.Refresh = function() cb:SetChecked(where()[key] == true) end
    return cb
end

local function Stepper(parent, text, key, low, high, step, y)
    local fs = parent:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
    fs:SetPoint("TOPLEFT", 20, y - 5)
    local function move(by)
        local db = Profile()
        db[key] = math.max(low, math.min(high, db[key] + by))
        Changed()
    end
    local less = Button(parent, "-", 26, function() move(-step) end)
    less:SetPoint("TOPLEFT", 170, y)
    local more = Button(parent, "+", 26, function() move(step) end)
    more:SetPoint("LEFT", less, "RIGHT", 4, 0)
    return { Refresh = function() fs:SetText(text .. ": " .. Profile()[key]) end }
end

-- where each spot's button sits around the big sample (from the window's top middle)
local AT = {
    topleft = { -140, -62 }, topright = { 140, -62 }, center = { -140, -102 }, border = { 140, -102 },
    bottomleft = { -140, -142 }, bottomright = { 140, -142 },
}

local function Build()
    local w = CreateFrame("Frame", "PillboxUFOptions", UIParent, "BackdropTemplate")
    w:SetSize(WIDTH, HEIGHT)
    w:SetPoint("CENTER", 0, 60)
    w:SetFrameStrata("DIALOG")
    w:SetClampedToScreen(true)
    w:SetMovable(true); w:EnableMouse(true); w:RegisterForDrag("LeftButton")
    w:SetScript("OnDragStart", function(self) self:StartMoving() end)
    w:SetScript("OnDragStop", function(self) self:StopMovingOrSizing() end)
    w:SetBackdrop({ bgFile = "Interface\\Buttons\\WHITE8X8", edgeFile = "Interface\\Tooltips\\UI-Tooltip-Border", edgeSize = 14,
                    insets = { left = 3, right = 3, top = 3, bottom = 3 } })
    w:SetBackdropColor(0.04, 0.04, 0.06, 0.96)
    w:SetBackdropBorderColor(0.6, 0.6, 0.7, 1)
    if UISpecialFrames then table.insert(UISpecialFrames, "PillboxUFOptions") end

    local close = CreateFrame("Button", nil, w, "UIPanelCloseButton")
    close:SetPoint("TOPRIGHT", 2, 2)
    -- the controls sit on their own frame, so the same ones can show in the game's AddOns options
    body = CreateFrame("Frame", nil, w)
    local title = body:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
    title:SetPoint("TOP", 0, -12)  -- the raid frames fill the left 440, unit frames the rest
    title:SetText("Pillbox UF")
    local hint = body:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
    hint:SetPoint("TOP", body, "TOPLEFT", 220, -34)
    hint:SetText("Click a spot to change what it shows (right-click goes back).")

    local big = CreateFrame("Frame", nil, body)
    big:SetSize(144, 84)
    big:SetPoint("TOP", body, "TOPLEFT", 220, -76)
    big.face = F.MakeFace(big)

    local widgets, spots = {}, {}
    for spot, at in pairs(AT) do
        local b = Button(body, "", 130, function(_, which)
            local db = F.DB()
            db.spots[spot] = F.NextStatus(db.spots[spot], which == "RightButton")
            Changed()
        end)
        b:SetPoint("TOP", body, "TOPLEFT", 220 + at[1], at[2])
        local label = b:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
        label:SetPoint("BOTTOM", b, "TOP", 0, 0)
        label:SetText(F.SPOT_NAMES[spot])
        spots[spot] = b
    end

    local y = -180
    local sizeLabel = body:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    sizeLabel:SetPoint("TOPLEFT", 20, y - 5)
    sizeLabel:SetText("Set up for:")
    local sizeButtons = {}
    for i, size in ipairs(F.SIZES) do
        local b = Button(body, size .. "-man", 70, function() F.EditSize(size); Changed() end)
        b:SetPoint("TOPLEFT", 110 + (i - 1) * 74, y)
        sizeButtons[size] = b
    end
    local sizeNote = body:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
    sizeNote:SetPoint("TOPLEFT", 20, y - 27)
    sizeNote:SetText("Each size keeps its own squares and place. A party uses 10-man.")
    y = y - 44
    widgets[#widgets + 1] = Stepper(body, "Width", "width", 40, 160, 4, y)
    widgets[#widgets + 1] = Stepper(body, "Height", "height", 24, 90, 2, y - 26)
    widgets[#widgets + 1] = Stepper(body, "Space between", "spacing", 0, 12, 1, y - 52)
    widgets[#widgets + 1] = Check(body, "Groups run across instead of down", "horizontal", y - 80, nil, nil, Profile)
    y = y - 114     -- the rest is the same for every size
    for _, row in ipairs({
        { "Mana bar", "mana" },
        { "Light red square on anyone with aggro", "aggroTint" },
        { "Fade players out of range", "rangeFade" },
        { "Show when I am alone", "solo" },
        { "Hide the game's party and raid frames (/reload to get them back)", "hideGame" },
    }) do
        widgets[#widgets + 1] = Check(body, row[1], row[2], y, row[2] == "hideGame" and function()
            F.Print(F.DB().hideGame and "type /reload to hide the game's frames" or "type /reload to get the game's frames back")
        end or nil)
        y = y - 24
    end

    local ry = -40
    local function Head(text)
        local head = body:CreateFontString(nil, "OVERLAY", "GameFontNormal")
        head:SetPoint("TOPLEFT", 460, ry - 6)
        head:SetText(text)
        ry = ry - 24
    end
    local function Row(text, key, after)
        widgets[#widgets + 1] = Check(body, text, key, ry, after, 456)
        ry = ry - 24
    end
    local function Back(key, what)
        return function() if not F.DB()[key] then F.Print("type /reload to get the game's " .. what .. " back") end end
    end
    Head("All unit frames")
    Row("3D portraits (flat round faces when unticked)", "player3d")
    Row("Class coloured health bars (raid squares too)", "classColor")
    Head("Player frame")
    Row("Show it", "player")
    Row("Experience and rested strip", "playerXP")
    Row("Mana tick spark (MP5), for mana users", "playerTick")
    Row("Zzz while gaining rested experience", "playerResting")
    Row("Cast bar in the mana bar", "playerCast")
    Row("Hide the game's cast bar (/reload to get it back)", "hideGameCast", Back("hideGameCast", "cast bar"))
    Row("My buffs (right-click drops one)", "playerBuffs")
    Row("My debuffs", "playerDebuffs")
    Row("Reverse: debuffs above, buffs under", "playerFlip")
    Row("Hide the game's (/reload to get it back)", "hideGamePlayer", Back("hideGamePlayer", "player frame"))
    Head("Target")
    Row("Show it", "target")
    Row("Debuffs", "targetDebuffs")
    Row("Buffs", "targetBuffs")
    Row("Reverse: debuffs above, buffs under", "targetFlip")
    Row("Big buffs I can dispel, click to cast", "targetDispel")

    Row("Hide the game's (/reload to get it back)", "hideGameTarget", Back("hideGameTarget", "target frame"))
    Head("Target of target")
    Row("Show it", "targettarget")
    Row("Debuffs", "totDebuffs")
    Row("Buffs", "totBuffs")
    Row("Reverse: debuffs above, buffs under", "totFlip")
    local x = 16
    for _, n in ipairs({ 0, 5, 10, 25, 40 }) do
        local b = Button(body, n == 0 and "Preview off" or ("Preview " .. n), n == 0 and 96 or 76, function() F.SetTest(n); Changed() end)
        b:SetPoint("BOTTOMLEFT", x, 40)
        x = x + (n == 0 and 100 or 80)
    end
    local lock = Button(body, "", 160, function()
        local db = F.DB()
        db.locked = not db.locked
        Changed()
    end)
    lock:SetPoint("BOTTOMLEFT", 16, 12)

    w.Refresh = function()
        local db = F.DB()
        for spot, b in pairs(spots) do b:SetText(F.StatusName(db.spots[spot])) end
        for _, widget in ipairs(widgets) do widget.Refresh() end
        for size, b in pairs(sizeButtons) do b:SetEnabled(size ~= F.editing) end
        lock:SetText(db.locked and "Unlock the frames" or "Lock the frames")
        -- the big sample is a double-size square with everything on it at once
        local sample = { width = 144, height = 84, mana = db.mana, aggroTint = db.aggroTint, classColor = db.classColor, spots = db.spots }
        F.SizeFace(big.face, sample)
        F.Paint(big.face, { name = "Sample", class = "PALADIN", hp = 70, hpMax = 100, mp = 60, mpMax = 100, aggro = true,
            leader = true, mark = 8, ready = "ready", role = "TANK",
            dispel = { icon = "Interface\\Icons\\Spell_Shadow_CurseOfTounges", kind = "Magic" } }, sample)
    end
    local how = body:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
    how:SetPoint("LEFT", lock, "RIGHT", 10, 0)
    how:SetText("Unlocked, drag any frame. The gray box and target frames show while this is open.")
    w:Hide()
    -- the target frames come up for arranging, and go again, with this window
    w:SetScript("OnShow", function() if F.Apply then F.Apply() end end)
    w:SetScript("OnHide", function() if F.Apply then F.Apply() end end)
    return w
end

-- move the controls onto whichever of the two is showing
local function AttachTo(parent, scale)
    body:SetParent(parent)
    body:SetScale(scale)
    body:ClearAllPoints()
    body:SetPoint("TOPLEFT", parent, "TOPLEFT")
    body:SetSize(WIDTH, HEIGHT)
    body:Show()
end

function F.OptionsOpen()
    if not win then return false end
    return (win:IsShown() or (panel ~= nil and panel:IsVisible())) and true or false
end

-- start on the size of the group I am in
local function Opening()
    win = win or Build()
    if F.GroupSize and F.TestCount() == 0 then F.editing = F.GroupSize() end
end

function F.ToggleOptions()
    if win and win:IsShown() then win:Hide(); return end
    Opening()
    AttachTo(win, 1)
    win:Show()
    win.Refresh()
end

-- the page under Options > AddOns, shrunk to fit it
panel = CreateFrame("Frame", "PillboxUF_OptionsPanel")
panel:Hide()
panel.name = "Pillbox UF"
panel:SetScript("OnShow", function()
    Opening()
    if win:IsShown() then win:Hide() end
    local w, h = panel:GetWidth() or 0, panel:GetHeight() or 0
    local scale = (w > 0 and h > 0) and math.min(1, w / WIDTH, h / HEIGHT) or 0.8
    AttachTo(panel, scale)
    if F.Apply then F.Apply() end
    win.Refresh()
end)
panel:SetScript("OnHide", function() if F.Apply then F.Apply() end end)

if Settings and Settings.RegisterCanvasLayoutCategory then
    Settings.RegisterAddOnCategory(Settings.RegisterCanvasLayoutCategory(panel, "Pillbox UF"))
elseif InterfaceOptions_AddCategory then
    InterfaceOptions_AddCategory(panel)
end
