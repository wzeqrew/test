local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")
local RS = game:GetService("ReplicatedStorage")
local LP = Players.LocalPlayer
local Drawing = Drawing or (getgenv and getgenv().Drawing)
if not Drawing then return end
local FONT = (Drawing.Fonts and Drawing.Fonts.System) or 2

local Cam = Workspace.CurrentCamera
Workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(function()
	if Workspace.CurrentCamera then Cam = Workspace.CurrentCamera end
end)

local PALETTE = {
	Blue = Color3.fromRGB(64, 150, 255),
	Lime = Color3.fromRGB(132, 230, 96),
	Gold = Color3.fromRGB(249, 202, 67),
	Ice = Color3.fromRGB(90, 197, 245),
	Rose = Color3.fromRGB(255, 75, 170),
}
local ACCENT = PALETTE.Blue
local ACCENT_DIM = Color3.fromRGB(42, 52, 68)
local BG = Color3.fromRGB(18, 19, 24)
local PANEL = Color3.fromRGB(28, 30, 38)
local TITLE = Color3.fromRGB(33, 36, 46)
local ROW_HOVER = Color3.fromRGB(37, 40, 52)
local TXT = Color3.fromRGB(232, 234, 240)
local TXT_DIM = Color3.fromRGB(150, 154, 168)
local SWITCH_OFF = Color3.fromRGB(52, 55, 68)
local FIELD = Color3.fromRGB(40, 43, 56)

local Cfg = {
	aimEnabled = false, aimKey = "MouseButton2", aimPart = "Head",
	aimVisible = true, aimTeam = true,
	aimFov = 150, aimSmooth = 3, showFov = true,
	espEnabled = true, espBox = true, espName = true, espDist = true,
	espHealth = true, espTracer = false, espVisOnly = false, espTeam = true,
	espMaxDist = 1000,
	noRecoil = false,
	noSpread = false,
	menuKey = "Insert",
	accent = "Blue",
}

local function clamp(v, lo, hi)
	if v < lo then return lo elseif v > hi then return hi else return v end
end

local function dispKey(k)
	if k == "MouseButton1" then return "MB1" end
	if k == "MouseButton2" then return "MB2" end
	if k == "MouseButton3" then return "MB3" end
	return tostring(k)
end

local function keyName(input)
	if input.UserInputType == Enum.UserInputType.Keyboard then return input.KeyCode.Name end
	if input.UserInputType == Enum.UserInputType.MouseButton1 then return "MouseButton1" end
	if input.UserInputType == Enum.UserInputType.MouseButton2 then return "MouseButton2" end
	if input.UserInputType == Enum.UserInputType.MouseButton3 then return "MouseButton3" end
	return nil
end

local held = {}
local rp = RaycastParams.new()
rp.FilterType = Enum.RaycastFilterType.Exclude
rp.IgnoreWater = true

local function sameTeam(plr)
	local a, b = LP.Team, plr.Team
	if a ~= nil and b ~= nil then return a == b end
	local c, d = LP.TeamColor, plr.TeamColor
	if c ~= nil and d ~= nil then return c == d end
	local e, f = LP:GetAttribute("Team"), plr:GetAttribute("Team")
	if e ~= nil and f ~= nil then return e == f end
	return false
end

local function isEnemy(plr, teamCheck)
	if plr == LP then return false end
	if teamCheck and sameTeam(plr) then return false end
	return true
end

local function isVisible(char, part)
	if not Cam then return false end
	local origin = Cam.CFrame.Position
	local filter = {}
	if LP.Character then filter[1] = LP.Character end
	rp.FilterDescendantsInstances = filter
	local hit = Workspace:Raycast(origin, part.Position - origin, rp)
	return (not hit) or hit.Instance:IsDescendantOf(char)
end

local ESP = {}
local function mkLine()
	local l = Drawing.new("Line"); l.Visible = false; l.Thickness = 1
	l.Color = Color3.fromRGB(80, 255, 140); return l
end
local function mkTxt(sz)
	local t = Drawing.new("Text"); t.Visible = false; t.Center = true
	t.Outline = true; t.OutlineColor = Color3.new(0, 0, 0)
	t.Size = sz; t.Font = FONT; t.Color = Color3.new(1, 1, 1); return t
end
local function mkSq()
	local s = Drawing.new("Square"); s.Visible = false; s.Filled = true; return s
end
local function newESP()
	return {
		bt = mkLine(), bb = mkLine(), bl = mkLine(), br = mkLine(),
		name = mkTxt(14), dist = mkTxt(12), hbg = mkSq(), hfill = mkSq(), tr = mkLine(),
	}
end
local function hideESP(s)
	s.bt.Visible = false; s.bb.Visible = false; s.bl.Visible = false; s.br.Visible = false
	s.name.Visible = false; s.dist.Visible = false
	s.hbg.Visible = false; s.hfill.Visible = false; s.tr.Visible = false
end
local function destroyESP(s)
	for _, o in pairs(s) do pcall(function() o:Remove() end) end
end
local function hideIf(plr)
	local s = ESP[plr]; if s then hideESP(s) end
end

local function updateESP(plr)
	local cam = Cam
	if not cam or not Cfg.espEnabled or plr == LP or not isEnemy(plr, Cfg.espTeam) then hideIf(plr) return end
	local char = plr.Character
	if not char then hideIf(plr) return end
	local hum = char:FindFirstChildOfClass("Humanoid")
	local hrp = char:FindFirstChild("HumanoidRootPart")
	local head = char:FindFirstChild("Head")
	if not hum or not hrp or hum.Health <= 0 then hideIf(plr) return end
	local dist = (hrp.Position - cam.CFrame.Position).Magnitude
	if dist > Cfg.espMaxDist then hideIf(plr) return end
	local vis = isVisible(char, head or hrp)
	if Cfg.espVisOnly and not vis then hideIf(plr) return end
	local ok, cf, size = pcall(function() return char:GetBoundingBox() end)
	if not ok or not cf or not size then hideIf(plr) return end
	local minX, minY, maxX, maxY = math.huge, math.huge, -math.huge, -math.huge
	local any = false
	for _, sx in ipairs({-0.5, 0.5}) do
		for _, sy in ipairs({-0.5, 0.5}) do
			for _, sz in ipairs({-0.5, 0.5}) do
				local sp = cam:WorldToViewportPoint(cf:PointToWorldSpace(Vector3.new(sx * size.X, sy * size.Y, sz * size.Z)))
				if sp.Z > 0 then
					any = true
					if sp.X < minX then minX = sp.X end
					if sp.X > maxX then maxX = sp.X end
					if sp.Y < minY then minY = sp.Y end
					if sp.Y > maxY then maxY = sp.Y end
				end
			end
		end
	end
	local vp = cam.ViewportSize
	if not any or maxX < 0 or minX > vp.X or maxY < 0 or minY > vp.Y then hideIf(plr) return end
	local s = ESP[plr]
	if not s then s = newESP(); ESP[plr] = s end
	local col = vis and Color3.fromRGB(80, 255, 140) or Color3.fromRGB(255, 90, 90)
	local bh = maxY - minY
	s.bt.Visible = Cfg.espBox; s.bb.Visible = Cfg.espBox; s.bl.Visible = Cfg.espBox; s.br.Visible = Cfg.espBox
	if Cfg.espBox then
		s.bt.From = Vector2.new(minX, minY); s.bt.To = Vector2.new(maxX, minY)
		s.bb.From = Vector2.new(minX, maxY); s.bb.To = Vector2.new(maxX, maxY)
		s.bl.From = Vector2.new(minX, minY); s.bl.To = Vector2.new(minX, maxY)
		s.br.From = Vector2.new(maxX, minY); s.br.To = Vector2.new(maxX, maxY)
		for _, L in ipairs({s.bt, s.bb, s.bl, s.br}) do L.Color = col; L.Thickness = 1 end
	end
	s.name.Visible = Cfg.espName
	if Cfg.espName then
		s.name.Text = plr.DisplayName or plr.Name
		s.name.Position = Vector2.new((minX + maxX) / 2, minY - 16); s.name.Color = col
	end
	s.dist.Visible = Cfg.espDist
	if Cfg.espDist then
		s.dist.Text = string.format("%.0f studs", dist)
		s.dist.Position = Vector2.new((minX + maxX) / 2, maxY + 14); s.dist.Color = col
	end
	if Cfg.espHealth then
		local f = clamp(hum.Health / math.max(hum.MaxHealth, 1), 0, 1)
		local bx = minX - 8
		s.hbg.Visible = true; s.hbg.Position = Vector2.new(bx, minY); s.hbg.Size = Vector2.new(4, bh); s.hbg.Color = Color3.fromRGB(20, 20, 20)
		s.hfill.Visible = true; s.hfill.Position = Vector2.new(bx, minY + bh * (1 - f)); s.hfill.Size = Vector2.new(4, bh * f); s.hfill.Color = Color3.fromRGB(0, 220, 90)
	else
		s.hbg.Visible = false; s.hfill.Visible = false
	end
	s.tr.Visible = Cfg.espTracer
	if Cfg.espTracer then
		s.tr.From = Vector2.new(vp.X / 2, vp.Y); s.tr.To = Vector2.new((minX + maxX) / 2, maxY)
		s.tr.Color = col; s.tr.Thickness = 1
	end
end

local aimCircle = Drawing.new("Circle")
aimCircle.Visible = false; aimCircle.Thickness = 1; aimCircle.Filled = false; aimCircle.Color = Color3.new(1, 1, 1)

local function findTarget()
	local cam = Cam; if not cam then return nil end
	local vp = cam.ViewportSize
	local center = Vector2.new(vp.X / 2, vp.Y / 2)
	local best, bestD = nil, math.huge
	for _, plr in ipairs(Players:GetPlayers()) do
		if isEnemy(plr, Cfg.aimTeam) then
			local char = plr.Character
			if char then
				local hum = char:FindFirstChildOfClass("Humanoid")
				if hum and hum.Health > 0 then
					local part = (Cfg.aimPart == "Head" and char:FindFirstChild("Head")) or char:FindFirstChild("HumanoidRootPart")
					if part and part.Parent then
						local sp = cam:WorldToViewportPoint(part.Position)
						if sp.Z > 0 then
							local d = (Vector2.new(sp.X, sp.Y) - center).Magnitude
							if d <= Cfg.aimFov and ((not Cfg.aimVisible) or isVisible(char, part)) and d < bestD then
								bestD = d; best = { pos = part.Position }
							end
						end
					end
				end
			end
		end
	end
	return best
end

local aimCarry = Vector2.new(0, 0)
local aimTarget = nil

local RECOIL_KEYS = {
	"GunRecoilUp", "GunRecoilSides",
	"CameraRecoilUp", "CameraRecoilSides",
	"GunRecoil", "CameraRecoil",
	"Recoil", "RecoilUp", "RecoilSides",
	"TEWRecoilShare", "TEWKickX",
	"CameraRecoilDrift", "CameraRecoilPull",
	"TEW_TOUCH_RECOIL",
	"kickY", "kickP", "punch", "Shake",
}
local SPREAD_KEYS = {
	"Spread", "HipSpread", "HipSpreadValue", "AimSpread",
	"WeaponSpread", "GunSpread", "BulletSpread", "BulletSpreadValue",
	"SpreadMin", "SpreadMax", "MinSpread", "MaxSpread",
	"SpreadUp", "SpreadSides", "SpreadX", "SpreadY",
	"CurrentSpread", "BaseSpread", "SpreadMultiplier",
	"SpreadIncrease", "SpreadIncrement", "TEWSpread",
	"ShotSpread", "RecoilSpread", "GunSpreadValue", "SpreadValue",
	"GunSpreadMin", "GunSpreadMax",
}
local GROUP_KEYS = { recoil = RECOIL_KEYS, spread = SPREAD_KEYS }
local DYNAMIC_KEYS = { kickY = true, kickP = true, punch = true, Shake = true }
local state = { recoil = Cfg.noRecoil, spread = Cfg.noSpread }
local saved = {}
local liveTables = {}
local moduleTables = {}
local patched = {}
local alive = true

local function groupHas(t, group)
	local keys = GROUP_KEYS[group]
	for i = 1, #keys do
		if type(rawget(t, keys[i])) == "number" then return true end
	end
	return false
end

local function zeroGroup(t, group)
	local keys = GROUP_KEYS[group]
	local n = 0
	for i = 1, #keys do
		local k = keys[i]
		local v = rawget(t, k)
		if type(v) == "number" and v ~= 0 then
			if not DYNAMIC_KEYS[k] then
				local m = saved[t]
				if not m then m = {}; saved[t] = m end
				if m[k] == nil then m[k] = v end
			end
			if pcall(rawset, t, k, 0) then n = n + 1 end
		end
	end
	return n
end

local function restoreGroup(t, group)
	local m = saved[t]
	if not m then return end
	local keys = GROUP_KEYS[group]
	for i = 1, #keys do
		local k = keys[i]
		if m[k] ~= nil then
			pcall(rawset, t, k, m[k])
			m[k] = nil
		end
	end
	local has = false
	for _ in pairs(m) do has = true; break end
	if not has then saved[t] = nil end
end

local function refreshModules()
	local fw = RS:FindFirstChild("FW_Weapons")
	local gs = fw and fw:FindFirstChild("GunSettings")
	if not gs then return end
	for _, m in ipairs(gs:GetChildren()) do
		if m:IsA("ModuleScript") and not patched[m] then
			local ok, res = pcall(require, m)
			if ok and type(res) == "table" then
				patched[m] = res
				moduleTables[#moduleTables + 1] = res
				if state.recoil then zeroGroup(res, "recoil") end
				if state.spread then zeroGroup(res, "spread") end
			end
		end
	end
end

local function rebuild()
	refreshModules()
	local new, set = {}, {}
	for i = 1, #moduleTables do
		local t = moduleTables[i]
		if not set[t] then set[t] = true; new[#new + 1] = t end
	end
	local ok, gc = pcall(getgc, true)
	if ok and type(gc) == "table" then
		for i = 1, #gc do
			if not alive then return end
			local o = gc[i]
			if type(o) == "table" and not set[o] then
				local hit = groupHas(o, "recoil") or groupHas(o, "spread")
				if hit then
					set[o] = true
					new[#new + 1] = o
					if state.recoil and groupHas(o, "recoil") then zeroGroup(o, "recoil") end
					if state.spread and groupHas(o, "spread") then zeroGroup(o, "spread") end
				end
			end
			if i % 8000 == 0 then task.wait() end
		end
	end
	liveTables = new
end

local function setGroup(group, on)
	on = on == true
	if state[group] == on then return end
	state[group] = on
	if on then
		refreshModules()
		for i = 1, #moduleTables do
			if groupHas(moduleTables[i], group) then zeroGroup(moduleTables[i], group) end
		end
		for i = 1, #liveTables do
			if groupHas(liveTables[i], group) then zeroGroup(liveTables[i], group) end
		end
	else
		for t in pairs(saved) do
			if groupHas(t, group) then restoreGroup(t, group) end
		end
	end
end

task.spawn(function()
	while alive do
		rebuild()
		if not alive then break end
		task.wait(6)
	end
end)

local ui = { all = {}, tabs = {}, w = {}, hover = {} }
local function reg(o) ui.all[#ui.all + 1] = o; return o end
local function sqW() local s = reg(Drawing.new("Square")); s.Filled = true; s.Visible = false; return s end
local function txW(sz, center)
	local t = reg(Drawing.new("Text")); t.Visible = false; t.Outline = true; t.OutlineColor = Color3.new(0, 0, 0)
	t.Size = sz or 14; t.Font = FONT; t.Center = (center ~= false); return t
end

ui.border = sqW(); ui.bg = sqW(); ui.title = sqW(); ui.titleLine = sqW(); ui.dot = sqW()
ui.titleTx = txW(16, false); ui.closeBg = sqW(); ui.closeTx = txW(14, true); ui.footTx = txW(12, true)

local tabOrder = { "Aimbot", "Visuals", "Weapons", "Settings" }
for _, name in ipairs(tabOrder) do
	ui.tabs[name] = { bg = sqW(), text = txW(13, true) }
	ui.hover[name] = sqW()
end

local controls = {
	Aimbot = {
		{ t = "toggle", k = "aimEnabled", l = "Aimbot" },
		{ t = "keybind", k = "aimKey", l = "Aim Key" },
		{ t = "select", k = "aimPart", l = "Aim Part", opts = { "Head", "Body" } },
		{ t = "toggle", k = "aimVisible", l = "Visible Check" },
		{ t = "toggle", k = "aimTeam", l = "Team Check" },
		{ t = "slider", k = "aimSmooth", l = "Smoothing", min = 1, max = 20, step = 1 },
		{ t = "slider", k = "aimFov", l = "FOV Radius", min = 20, max = 600, step = 1 },
		{ t = "toggle", k = "showFov", l = "Show FOV Circle" },
	},
	Visuals = {
		{ t = "toggle", k = "espEnabled", l = "ESP Enabled" },
		{ t = "toggle", k = "espBox", l = "Box" },
		{ t = "toggle", k = "espName", l = "Name" },
		{ t = "toggle", k = "espDist", l = "Distance" },
		{ t = "toggle", k = "espHealth", l = "Health Bar" },
		{ t = "toggle", k = "espTracer", l = "Tracer" },
		{ t = "toggle", k = "espVisOnly", l = "Visible Only" },
		{ t = "toggle", k = "espTeam", l = "Team Check" },
		{ t = "slider", k = "espMaxDist", l = "Max Distance", min = 50, max = 3000, step = 10 },
	},
	Weapons = {
		{ t = "toggle", k = "noRecoil", l = "No Recoil" },
		{ t = "toggle", k = "noSpread", l = "No Spread" },
	},
	Settings = {
		{ t = "keybind", k = "menuKey", l = "Menu Key" },
		{ t = "select", k = "accent", l = "Accent", opts = { "Blue", "Lime", "Gold", "Ice", "Rose" } },
		{ t = "button", k = "unload", l = "Unload Script" },
	},
}

for _, tab in ipairs(tabOrder) do
	ui.w[tab] = {}
	for i, it in ipairs(controls[tab]) do
		local w = {}
		if it.t == "toggle" then
			w.label = txW(15, false); w.bg = sqW(); w.knob = sqW()
		elseif it.t == "slider" then
			w.label = txW(15, false); w.tbg = sqW(); w.tfill = sqW(); w.val = txW(13, true)
		elseif it.t == "keybind" or it.t == "select" then
			w.label = txW(15, false); w.bg = sqW(); w.text = txW(13, true)
		elseif it.t == "button" then
			w.bg = sqW(); w.text = txW(14, true)
		end
		ui.w[tab][i] = w
	end
end

local Win = { x = 80, y = 80, w = 450, vis = true, drag = false, off = Vector2.new() }
local tabName = "Aimbot"
local listening = nil
local activeSlider = nil
local mouseDown = false

local function hideAll()
	for _, o in ipairs(ui.all) do o.Visible = false end
end

local function hideW(w)
	for _, f in ipairs({ "label", "bg", "knob", "tbg", "tfill", "val", "text" }) do
		if w[f] then w[f].Visible = false end
	end
end

local function renderUI()
	if not Win.vis then hideAll(); return end
	ACCENT = PALETTE[Cfg.accent] or PALETTE.Blue
	local mp = UIS:GetMouseLocation()
	local list = controls[tabName]
	local y0 = Win.y + 84
	local H = 84 + #list * 44 + 24
	local tabW = (Win.w - 24 - (#tabOrder - 1) * 6) / #tabOrder

	ui.border.Visible = true; ui.border.Position = Vector2.new(Win.x - 1, Win.y - 1); ui.border.Size = Vector2.new(Win.w + 2, H + 2); ui.border.Color = ACCENT_DIM
	ui.bg.Visible = true; ui.bg.Position = Vector2.new(Win.x, Win.y); ui.bg.Size = Vector2.new(Win.w, H); ui.bg.Color = BG

	ui.title.Visible = true; ui.title.Position = Vector2.new(Win.x, Win.y); ui.title.Size = Vector2.new(Win.w, 40); ui.title.Color = TITLE
	ui.titleLine.Visible = true; ui.titleLine.Position = Vector2.new(Win.x, Win.y + 40); ui.titleLine.Size = Vector2.new(Win.w, 1); ui.titleLine.Color = ACCENT_DIM
	ui.dot.Visible = true; ui.dot.Position = Vector2.new(Win.x + 14, Win.y + 16); ui.dot.Size = Vector2.new(8, 8); ui.dot.Color = ACCENT
	ui.titleTx.Visible = true; ui.titleTx.Text = "javen // tew"; ui.titleTx.Position = Vector2.new(Win.x + 30, Win.y + 11); ui.titleTx.Color = TXT

	local cHover = mp.X >= Win.x + Win.w - 34 and mp.X <= Win.x + Win.w - 10 and mp.Y >= Win.y + 8 and mp.Y <= Win.y + 32
	ui.closeBg.Visible = true; ui.closeBg.Position = Vector2.new(Win.x + Win.w - 34, Win.y + 8); ui.closeBg.Size = Vector2.new(24, 24)
	ui.closeBg.Color = cHover and Color3.fromRGB(120, 48, 48) or TITLE
	ui.closeTx.Visible = true; ui.closeTx.Text = "X"; ui.closeTx.Position = Vector2.new(Win.x + Win.w - 22, Win.y + 20)
	ui.closeTx.Color = cHover and Color3.new(1, 1, 1) or Color3.fromRGB(200, 120, 120)

	for i, name in ipairs(tabOrder) do
		local t = ui.tabs[name]
		local tx = Win.x + 12 + (i - 1) * (tabW + 6); local ty = Win.y + 46
		local thov = mp.X >= tx and mp.X <= tx + tabW and mp.Y >= ty and mp.Y <= ty + 26
		t.bg.Visible = true; t.bg.Position = Vector2.new(tx, ty); t.bg.Size = Vector2.new(tabW, 26)
		if name == tabName then t.bg.Color = ACCENT elseif thov then t.bg.Color = ROW_HOVER else t.bg.Color = PANEL end
		t.text.Visible = true; t.text.Text = name; t.text.Position = Vector2.new(tx + tabW / 2, ty + 13)
		t.text.Color = (name == tabName) and Color3.new(1, 1, 1) or (thov and TXT or TXT_DIM)
	end

	for name, arr in pairs(ui.w) do
		if name ~= tabName then
			for _, w in ipairs(arr) do hideW(w) end
			ui.hover[name].Visible = false
		end
	end

	local hoverRow = -1
	if mp.X >= Win.x + 8 and mp.X <= Win.x + Win.w - 8 then
		for i = 1, #list do
			local ry = y0 + (i - 1) * 44
			if mp.Y >= ry and mp.Y <= ry + 40 then hoverRow = i; break end
		end
	end
	local hov = ui.hover[tabName]
	if hoverRow > 0 then
		hov.Visible = true; hov.Position = Vector2.new(Win.x + 8, y0 + (hoverRow - 1) * 44 + 1); hov.Size = Vector2.new(Win.w - 16, 38); hov.Color = ROW_HOVER
	else
		hov.Visible = false
	end

	for i, it in ipairs(list) do
		local ry = y0 + (i - 1) * 44
		local w = ui.w[tabName][i]
		local rowHov = hoverRow == i
		if it.t == "button" then
			w.bg.Visible = true; w.bg.Position = Vector2.new(Win.x + 16, ry + 6); w.bg.Size = Vector2.new(Win.w - 32, 28)
			w.bg.Color = rowHov and Color3.fromRGB(150, 60, 60) or FIELD
			w.text.Visible = true; w.text.Text = it.l; w.text.Position = Vector2.new(Win.x + Win.w / 2, ry + 20); w.text.Color = TXT
		else
			w.label.Visible = true; w.label.Text = it.l; w.label.Color = TXT
			if it.t == "toggle" then
				w.label.Position = Vector2.new(Win.x + 16, ry + 11)
				local on = Cfg[it.k] == true
				w.bg.Visible = true; w.bg.Position = Vector2.new(Win.x + Win.w - 62, ry + 9); w.bg.Size = Vector2.new(46, 22)
				w.bg.Color = on and ACCENT or SWITCH_OFF
				w.knob.Visible = true; w.knob.Position = Vector2.new(Win.x + Win.w - 62 + (on and 27 or 3), ry + 12); w.knob.Size = Vector2.new(16, 16); w.knob.Color = Color3.fromRGB(240, 240, 245)
			elseif it.t == "slider" then
				w.label.Position = Vector2.new(Win.x + 16, ry + 4)
				local v = Cfg[it.k]; local f = clamp((v - it.min) / (it.max - it.min), 0, 1); local tw = Win.w - 32
				w.tbg.Visible = true; w.tbg.Position = Vector2.new(Win.x + 16, ry + 26); w.tbg.Size = Vector2.new(tw, 6); w.tbg.Color = SWITCH_OFF
				w.tfill.Visible = true; w.tfill.Position = Vector2.new(Win.x + 16, ry + 26); w.tfill.Size = Vector2.new(tw * f, 6); w.tfill.Color = ACCENT
				w.val.Visible = true; w.val.Text = tostring(math.floor(v + 0.5)); w.val.Position = Vector2.new(Win.x + Win.w - 36, ry + 11); w.val.Color = TXT
			elseif it.t == "keybind" then
				w.label.Position = Vector2.new(Win.x + 16, ry + 11)
				local lis = listening == it.k
				w.bg.Visible = true; w.bg.Position = Vector2.new(Win.x + Win.w - 112, ry + 8); w.bg.Size = Vector2.new(96, 24)
				w.bg.Color = lis and Color3.fromRGB(190, 140, 45) or FIELD
				w.text.Visible = true; w.text.Text = lis and "..." or dispKey(Cfg[it.k]); w.text.Position = Vector2.new(Win.x + Win.w - 64, ry + 20); w.text.Color = TXT
			elseif it.t == "select" then
				w.label.Position = Vector2.new(Win.x + 16, ry + 11)
				w.bg.Visible = true; w.bg.Position = Vector2.new(Win.x + Win.w - 112, ry + 8); w.bg.Size = Vector2.new(96, 24); w.bg.Color = FIELD
				w.text.Visible = true; w.text.Text = tostring(Cfg[it.k]); w.text.Position = Vector2.new(Win.x + Win.w - 64, ry + 20); w.text.Color = TXT
			end
		end
	end

	ui.footTx.Visible = true
	ui.footTx.Text = dispKey(Cfg.menuKey) .. "  —  menu"
	ui.footTx.Position = Vector2.new(Win.x + Win.w / 2, Win.y + H - 14)
	ui.footTx.Color = TXT_DIM
end

local conns = {}
local function bind(sig, fn) conns[#conns + 1] = sig:Connect(fn) end
local cleanup

local function press()
	if not Win.vis then return end
	local mp = UIS:GetMouseLocation()
	if mp.X >= Win.x + Win.w - 34 and mp.X <= Win.x + Win.w - 10 and mp.Y >= Win.y + 8 and mp.Y <= Win.y + 32 then
		Win.vis = false; Win.drag = false; activeSlider = nil; listening = nil; return
	end
	if mp.X >= Win.x and mp.X <= Win.x + Win.w and mp.Y >= Win.y and mp.Y <= Win.y + 40 then
		Win.drag = true; Win.off = Vector2.new(mp.X - Win.x, mp.Y - Win.y); return
	end
	local tabW = (Win.w - 24 - (#tabOrder - 1) * 6) / #tabOrder
	for i, name in ipairs(tabOrder) do
		local tx = Win.x + 12 + (i - 1) * (tabW + 6); local ty = Win.y + 46
		if mp.X >= tx and mp.X <= tx + tabW and mp.Y >= ty and mp.Y <= ty + 26 then
			tabName = name; listening = nil; activeSlider = nil; return
		end
	end
	local list = controls[tabName]; local y0 = Win.y + 84
	for i, it in ipairs(list) do
		local ry = y0 + (i - 1) * 44
		if mp.Y >= ry and mp.Y <= ry + 40 and mp.X >= Win.x + 8 and mp.X <= Win.x + Win.w - 8 then
			if it.t == "toggle" then
				Cfg[it.k] = not Cfg[it.k]
				if it.k == "noRecoil" then setGroup("recoil", Cfg.noRecoil) end
				if it.k == "noSpread" then setGroup("spread", Cfg.noSpread) end
			elseif it.t == "select" then
				local idx = 1
				for j, o in ipairs(it.opts) do if o == Cfg[it.k] then idx = j end end
				Cfg[it.k] = it.opts[(idx % #it.opts) + 1]
			elseif it.t == "keybind" then
				listening = it.k
			elseif it.t == "button" then
				if it.k == "unload" then cleanup() end
			elseif it.t == "slider" then
				activeSlider = it
			end
			return
		end
	end
end

bind(UIS.InputBegan, function(input)
	local kn = keyName(input)
	if not kn then return end
	held[kn] = true
	if listening then
		if kn == "Escape" then listening = nil
		else Cfg[listening] = kn; listening = nil end
		return
	end
	if kn == Cfg.menuKey then
		Win.vis = not Win.vis
		if not Win.vis then Win.drag = false; activeSlider = nil end
		return
	end
	if input.UserInputType == Enum.UserInputType.MouseButton1 then
		mouseDown = true; press()
	end
end)

bind(UIS.InputEnded, function(input)
	local kn = keyName(input)
	if kn then held[kn] = false end
	if input.UserInputType == Enum.UserInputType.MouseButton1 then
		mouseDown = false; Win.drag = false; activeSlider = nil
	end
end)

bind(UIS.WindowFocusReleased, function()
	held = {}; mouseDown = false; Win.drag = false; activeSlider = nil
end)

cleanup = function()
	alive = false
	for t, m in pairs(saved) do
		for k, v in pairs(m) do pcall(rawset, t, k, v) end
	end
	saved = {}
	for _, c in ipairs(conns) do pcall(function() c:Disconnect() end) end
	conns = {}
	pcall(function() RunService:UnbindFromRenderStep("javen_tew_aim") end)
	pcall(function() RunService:UnbindFromRenderStep("javen_tew_menu") end)
	for plr, s in pairs(ESP) do destroyESP(s); ESP[plr] = nil end
	for _, o in ipairs(ui.all) do pcall(function() o:Remove() end) end
	pcall(function() aimCircle:Remove() end)
end

RunService:BindToRenderStep("javen_tew_aim", Enum.RenderPriority.Last.Value, function(dt)
	local cam = Cam
	if not cam or not Cfg.aimEnabled then aimCarry = Vector2.new(0, 0); return end
	if not held[Cfg.aimKey] then aimCarry = Vector2.new(0, 0); return end
	local t = findTarget()
	if not t then aimCarry = Vector2.new(0, 0); return end
	local vp = cam.ViewportSize
	local sp, onScreen = cam:WorldToViewportPoint(t.pos)
	if not onScreen or sp.Z <= 0 then aimCarry = Vector2.new(0, 0); return end
	local dx = sp.X - vp.X / 2
	local dy = sp.Y - vp.Y / 2
	local base = clamp(1 / (1 + Cfg.aimSmooth * 0.25), 0.05, 0.9)
	local factor = 1 - (1 - base) ^ math.max(dt, 1 / 240) * 60
	if type(mousemoverel) == "function" then
		aimCarry += Vector2.new(dx, dy) * factor
		local ix = aimCarry.X >= 0 and math.floor(aimCarry.X + 0.5) or math.ceil(aimCarry.X - 0.5)
		local iy = aimCarry.Y >= 0 and math.floor(aimCarry.Y + 0.5) or math.ceil(aimCarry.Y - 0.5)
		if ix ~= 0 or iy ~= 0 then
			pcall(mousemoverel, ix, iy)
			aimCarry -= Vector2.new(ix, iy)
		end
	else
		cam.CFrame = cam.CFrame:Lerp(CFrame.lookAt(cam.CFrame.Position, t.pos), factor)
	end
end)

local function onRender()
	local mp = UIS:GetMouseLocation()
	if Win.vis and Win.drag and mouseDown then
		Win.x = mp.X - Win.off.X; Win.y = mp.Y - Win.off.Y
	end
	if activeSlider and mouseDown then
		local it = activeSlider
		local tw = Win.w - 32
		local f = clamp((mp.X - (Win.x + 16)) / tw, 0, 1)
		local raw = it.min + f * (it.max - it.min)
		Cfg[it.k] = clamp(math.floor(raw / it.step + 0.5) * it.step, it.min, it.max)
	end
	renderUI()
	if state.recoil then
		for i = 1, #liveTables do
			if groupHas(liveTables[i], "recoil") then zeroGroup(liveTables[i], "recoil") end
		end
	end
	if state.spread then
		for i = 1, #liveTables do
			if groupHas(liveTables[i], "spread") then zeroGroup(liveTables[i], "spread") end
		end
	end
	for plr, s in pairs(ESP) do
		if not plr.Parent then destroyESP(s); ESP[plr] = nil end
	end
	for _, plr in ipairs(Players:GetPlayers()) do updateESP(plr) end
	if Cam then
		local vp = Cam.ViewportSize
		aimCircle.Position = Vector2.new(vp.X / 2, vp.Y / 2)
		aimCircle.Radius = Cfg.aimFov
		aimCircle.Color = PALETTE[Cfg.accent] or ACCENT
		aimCircle.Visible = Cfg.aimEnabled and Cfg.showFov
	else
		aimCircle.Visible = false
	end
end

RunService:BindToRenderStep("javen_tew_menu", Enum.RenderPriority.Camera.Value + 2, onRender)
