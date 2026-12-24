local uis = game:GetService("UserInputService")
local hs = game:GetService("HttpService")
local cg = game:GetService("CoreGui")
local hud, extras
local cleanupEsp
local cleanupHands, cleanupRaid, cleanupResources, handReadout
local widgetRevision, appliedRevision = 0, -1

local SkeetWidgets = {}
local unloaded = false
local menuOpen = true
local blurStrength = 14
local sliderHitbox, protectedPanel, blurPanel
local blurOn = true

local menuKey = "RightShift"


local locale = {code = "en"}
do
	local ru: {[string]: string} = {
		["Language"] = "Язык",
		["HUD motion"] = "Анимация интерфейса",
		["ON"] = "ВКЛ",
		["Menu"] = "Меню",
		["Menu blur"] = "Размытие меню",
		["Blur strength"] = "Сила размытия",
		["Appearance"] = "Оформление",
		["Accent color"] = "Цвет акцента",
		["Lime"] = "Лайм",
		["Gold"] = "Золото",
		["Ice"] = "Лёд",
		["Rose"] = "Роза",
		["Watermark"] = "Водяной знак",
		["Watermark   [on]"] = "Водяной знак   [вкл.]",
		["Watermark   [off]"] = "Водяной знак   [выкл.]",
		["Menu key"] = "Клавиша меню",
		["Reset HUD positions"] = "Сбросить позиции индикаторов",
		["Hit notify"] = "Попадания",
		["Hit notifications"] = "Уведомления о попаданиях",
		["Hit notifications   [on]"] = "Уведомления о попаданиях   [вкл.]",
		["Hit notifications   [off]"] = "Уведомления о попаданиях   [выкл.]",
		["Preview hit"] = "Проверить попадание",
		["Preview"] = "Пример",
		["PING"] = "ПИНГ",
		["FPS"] = "К/С",
		[" px"] = " пкс",
		[" s"] = " с",
		["m"] = " м",
		["[always]"] = "[всегда]",
		["[keyboard only]"] = "[только клавиатура]",
		["[key in use]"] = "[занято]",
		["[menu]"] = "[меню]",
		["Always on"] = "Всегда включено",
		["On hotkey"] = "При удержании",
		["Toggle"] = "Переключение",
		["Off hotkey"] = "Пока отпущена",
		["Silent Aim"] = "Скрытое наведение",
		["This sample only changes the menu. It does not direct shots."] = "Этот пример меняет только меню и не влияет на выстрелы.",
		["Aimbot settings    >   03"] = "Настройки аимбота    >   03",
		["Gun Mods"] = "Оружие",
		["No Recoil"] = "Без отдачи",
		["ForceShoot"] = "Принудительный выстрел",
		["No Spread"] = "Без разброса",
		["No Gun Effects"] = "Без эффектов оружия",
		["Rapid Fire"] = "Скорострельность",
		["Rapid Fire Speed"] = "Темп стрельбы",
		["Full Auto"] = "Автоматический огонь",
		["Melee Mods"] = "Ближний бой",
		["Swing Speed"] = "Скорость удара",
		["Swing Range"] = "Дальность удара",
		["Anti-Aim"] = "Антиаим",
		["Spinbot"] = "Вращение",
		["Local Head Rappery"] = "Повороты головы",
		["Spinbot Speed"] = "Скорость вращения",
		["Underground AA"] = "Подземный антиаим",
		["Rotation sample"] = "Пример вращения",
		["Rotating sample"] = "Идёт вращение",
		["Enable Spinbot to rotate the dial"] = "Включите вращение для просмотра",
		["Aimbot"] = "Аимбот",
		["Aimbot Speed"] = "Скорость наведения",
		["Max Distance"] = "Макс. дальность",
		["Aimbone"] = "Точка наведения",
		["Head"] = "Голова",
		["Torso"] = "Торс",
		["HumanoidRootPart"] = "Центр модели",
		["Closest Bone"] = "Ближайшая кость",
		["Team Check"] = "Проверять команду",
		["Visible Check"] = "Проверять видимость",
		["Aimbot Settings"] = "Настройки аимбота",
		["FOV Circle"] = "Круг обзора",
		["FOV Filled"] = "Заливка круга",
		["FOV Fill Opacity"] = "Плотность заливки",
		["FOV Radius"] = "Радиус круга",
		["Snaplines"] = "Линии к цели",
		["Scale 1/8. Edit colors in hex."] = "Масштаб 1/8. Цвета в формате HEX.",
		["Main Visuals"] = "Отображение игроков",
		["Master Switch"] = "Включить отображение",
		["Players paused"] = "Игроки · пауза",
		["Resources paused"] = "Ресурсы · пауза",
		["Select a resource"] = "Выберите ресурс",
		["Connecting controls…"] = "Подключение настроек…",
		["Controls connected"] = "Настройки подключены",
		["Controls failed to load"] = "Ошибка загрузки настроек",
		["Some controls are unavailable"] = "Часть настроек недоступна",
		["Player display failed to load"] = "Ошибка отображения игроков",
		["Names"] = "Имена",
		["Box"] = "Рамка",
		["Box Fill"] = "Заливка рамки",
		["Health Bar"] = "Полоса здоровья",
		["Health Text"] = "Здоровье числом",
		["Distance"] = "Дистанция",
		["Weapon"] = "Оружие",
		["Tracers"] = "Линии",
		["Dynamic HP color"] = "Цвет по уровню здоровья",
		["Tracer Origin"] = "Начало линий",
		["Bottom"] = "Снизу",
		["Top"] = "Сверху",
		["Mouse"] = "От курсора",
		["Visual Settings"] = "Параметры отображения",
		["Visible Only ESP"] = "Только видимые игроки",
		["Distance Limit"] = "Ограничить дальность",
		["Max Distance Amount"] = "Макс. дальность",
		["Admin List"] = "Список администраторов",
		["Chams opacity"] = "Плотность подсветки",
		["World ESP"] = "Объекты мира",
		["Hemp"] = "Конопля",
		["Stone"] = "Камень",
		["Sulfur"] = "Сера",
		["Iron"] = "Железо",
		["Hemp Distance"] = "Дальность конопли",
		["Stone Distance"] = "Дальность камня",
		["Sulfur Distance"] = "Дальность серы",
		["Iron Distance"] = "Дальность железа",
		["Raid ESP"] = "Метки взрывов",
		["Raid Lifetime"] = "Длительность метки",
		["Player Chams"] = "Подсветка игроков",
		["Enabled"] = "Вкл.",
		["Visible fill"] = "Видимые · цвет",
		["Visible outline"] = "Видимые · контур",
		["Hidden fill"] = "Скрытые · цвет",
		["Hidden outline"] = "Скрытые · контур",
		["Style"] = "Стиль",
		["Classic"] = "Классика",
		["Outline"] = "Контур",
		["Solid"] = "Заливка",
		["Ghost"] = "Призрак",
		["Carbon"] = "Карбон",
		["Pearl"] = "Перламутр",
		["Pulse"] = "Пульс",
		["Aurora"] = "Сияние",
		["Spectrum"] = "Спектр",
		["SmoothPlastic"] = "Гладкий пластик",
		["Metal"] = "Металл",
		["Neon"] = "Неон",
		["ForceField"] = "Силовое поле",
		["Glass"] = "Стекло",
		["Chrome"] = "Хром",
		["Foil"] = "Фольга",
		["DiamondPlate"] = "Рифлёный металл",
		["Marble"] = "Мрамор",
		["Granite"] = "Гранит",
		["Fabric"] = "Ткань",
		["Wood"] = "Дерево",
		["Movement"] = "Движение",
		["Always Shoot"] = "Стрелять всегда",
		["No Jump Cooldown"] = "Прыжки без задержки",
		["Always Sprint"] = "Постоянный бег",
		["Sprint Speed"] = "Скорость бега",
		["No Fall Damage"] = "Без урона от падения",
		["Silent Walk"] = "Тихая ходьба",
		["Minicopter Fly"] = "Полёт на миникоптере",
		["Fly Speed"] = "Скорость полёта",
		["Local Player"] = "Свой персонаж",
		["Gun Chams"] = "Цвет оружия",
		["Arm Chams"] = "Цвет рук",
		["Gun Chams Material"] = "Материал оружия",
		["Arm Chams Material"] = "Материал рук",
		["Bullet Tracers"] = "Следы пуль",
		["Tracer Type"] = "Тип следа",
		["Double Helix"] = "Двойная спираль",
		["Electric"] = "Молния",
		["Electric + Glow"] = "Молния со свечением",
		["Fade"] = "Затухание",
		["Pulsate"] = "Пульсация",
		["Red Lazer"] = "Красный лазер",
		["Smoke"] = "Дым",
		["Warp"] = "Искажение",
		["Reload Indicator"] = "Индикатор перезарядки",
		["HANDS"] = "РУКИ",
		["WEAPON"] = "ОРУЖИЕ",
		["off"] = "выкл.",
		["Blue Sky"] = "Голубое небо",
		["Vaporwave"] = "Вейпорвейв",
		["Redshift"] = "Красное смещение",
		["Blaze"] = "Пламя",
		["Among Us"] = "Среди нас",
		["Dark Night"] = "Тёмная ночь",
		["Bright Pink"] = "Ярко-розовое небо",
		["Purple Sky"] = "Фиолетовое небо",
		["Galaxy"] = "Галактика",
		["Pinky Sky"] = "Розовое небо",
		["Dink"] = "Щелчок",
		["Bubble"] = "Пузырь",
		["Among-Us"] = "Среди нас",
		["Ding"] = "Звон",
		["Blackout"] = "Затмение",
		["Effects"] = "Эффекты",
		["Keybind List"] = "Список горячих клавиш",
		["Snow Background Effect"] = "Снег на фоне",
		["Menu Background Snow"] = "Снег в меню",
		["Snow pauses when the menu closes."] = "Снег замирает при закрытии меню.",
		["Controls"] = "Управление",
		["Click the value to cycle forward or the left arrow to go back."] = "Нажмите на значение для смены. Стрелка слева вернёт предыдущее.",
		["Firelight"] = "Огоньки",
		["Snowfall"] = "Снегопад",
		["Storm"] = "Гроза",
		["Glow"] = "Свечение",
		["Light trails"] = "Световые шлейфы",
		["Reset"] = "Сброс",
		["Pause"] = "Пауза",
		["Resume"] = "Продолжить",
		["World particles"] = "Частицы в мире",
		["Fireflies"] = "Светлячки",
		["Embers"] = "Искры",
		["Snowflakes"] = "Снежинки",
		["Rain"] = "Дождь",
		["Count"] = "Количество",
		["Particle settings  >"] = "Настройки частиц  >",
		["Shapes and colors"] = "Виды и цвета",
		["Particle field"] = "Область частиц",
		["Particle controls"] = "Управление частицами",
		["Radius"] = "Радиус",
		["Height"] = "Высота",
		["Particle size"] = "Размер частиц",
		["Motion speed"] = "Скорость",
		["Wind"] = "Ветер",
		["Placement"] = "Размещение",
		["Wide area"] = "Широкая область",
		["Fixed in world"] = "Закрепить в мире",
		["Set center here"] = "Установить центр здесь",
		["Pause particles"] = "Выключить частицы",
		["Resume particles"] = "Включить частицы",
		["Reset particles"] = "Сбросить частицы",
		["<  Back to settings"] = "<  Назад к настройкам",
		["Wide area fills nearby and distant space. Fixed keeps the field at the chosen point."] = "Широкая область охватывает ближний и дальний план. Фиксация сохраняет центр в выбранной точке.",
		["%d particles  /  %d studs"] = "Частиц %d  /  %d студ.",
		[" studs"] = " студ.",
		["3D cubes"] = "3D-кубики",
		["Electric arcs"] = "Электродуги",
		["Spheres"] = "Шарики",
		["Color picker"] = "Выбор цвета",
		["Default color"] = "Исходный цвет",
		["Cancel"] = "Отмена",
		["Apply"] = "Применить",
		["Click a color to open the palette or enter a HEX value."] = "Нажмите на цвет для выбора из палитры или ввода HEX.",
		["Left-click [key] to bind. Right-click for modes. Esc cancels. Backspace or Delete clears a shortcut."] = "ЛКМ по клавише назначает её, ПКМ открывает режимы. Esc отменяет ввод. Backspace или Delete снимает привязку.",
		["Hit feedback"] = "Попадания",
		["Hitmarkers"] = "Маркеры попаданий",
		["Hitlogs"] = "Журнал попаданий",
		["Hitsounds"] = "Звуки попаданий",
		["Sound Type"] = "Звук",
		["Camera"] = "Камера",
		["Camera FOV"] = "Угол обзора камеры",
		["FOV Amount"] = "Угол обзора",
		["Zoom"] = "Приближение",
		["Zoom Amount"] = "Угол приближения",
		["Freecam"] = "Свободная камера",
		["Freecam Speed"] = "Скорость камеры",
		["Freecam Sensitivity"] = "Чувствительность",
		["Third Person"] = "От третьего лица",
		["Third Person Distance"] = "Отступ камеры",
		["Close the menu to use camera keys. In freecam use WASD, Q/E and the mouse."] = "Закройте меню для управления камерой. Свободный полёт — WASD, Q/E и мышь.",
		["Atmospheric Fog"] = "Атмосферный туман",
		["Fog"] = "Туман",
		["Arctic Dusk"] = "Полярные сумерки",
		["Sakura"] = "Сакура",
		["Golden Hour"] = "Золотой час",
		["Silver Rain"] = "Серебряный дождь",
		["Density"] = "Плотность",
		["World Modifications"] = "Окружение",
		["No Fog"] = "Убрать туман",
		["Override brightness"] = "Своя яркость",
		["Brightness"] = "Яркость",
		["Fullbright"] = "Полное освещение",
		["Ambient"] = "Свет в помещении",
		["Outdoor Ambient"] = "Свет снаружи",
		["Skybox"] = "Небо",
		["Reset scene and camera"] = "Сбросить сцену и камеру",
		["Terrain"] = "Ландшафт",
		["No Grass"] = "Убрать траву",
		["Potato Graphics"] = "Упрощённая графика",
		["Temporarily reduces shadows, water reflections and post-processing. Restores them when disabled."] = "Упрощает тени, отражения на воде и обработку изображения. При отключении возвращает прежние настройки.",
		["Presets"] = "Мои профили",
		["Menu size"] = "Размер меню",
		["Limited by screen size"] = "Масштаб ограничен размером экрана",
		["Click percentage to reset"] = "Нажмите на процент для сброса",
		["Config name"] = "Название профиля",
		["Enter config name..."] = "Введите название…",
		["New"] = "Создать",
		["Save"] = "Сохранить",
		["Load"] = "Загрузить",
		["Delete"] = "Удалить",
		["Type a name and press Enter"] = "Введите название и нажмите Enter",
		["Read failed. File left untouched."] = "Ошибка чтения. Файл не изменён.",
		["Local profiles"] = "Локальные профили",
		["Session only"] = "Только на время сеанса",
		["No saved configs"] = "Нет сохранённых профилей",
		["Selected: %s"] = "Выбран профиль «%s»",
		["Could not verify save"] = "Не удалось проверить сохранение",
		["Enter a name (1-64 bytes)"] = "Введите название от 1 до 64 байт",
		["Profile not found"] = "Профиль не найден",
		["Loaded: %s"] = "Загружен профиль «%s»",
		["Click Save again to overwrite"] = "Для замены ещё раз нажмите «Сохранить»",
		["Click Delete again to confirm"] = "Для подтверждения ещё раз нажмите «Удалить»",
		["Deleted: %s"] = "Удалён профиль «%s»",
		["Limit: 100 profiles"] = "Максимум 100 профилей",
		["Saved: %s"] = "Сохранён профиль «%s»",
		["Read failed. Profiles unchanged."] = "Ошибка чтения. Профили не изменены.",
		["Profiles refreshed"] = "Профили обновлены",
		["Session list refreshed"] = "Список сеанса обновлён",
		["Profiles"] = "О профилях",
		["Refresh"] = "Обновить",
		["Unload"] = "Выгрузить",
		["Admin Online"] = "Администраторы в игре",
		["0 admin online"] = "Нет администраторов",
		["Admin"] = "Админ",
		["Admin+"] = "Админ+",
		["Explosion\n%dm"] = "Взрыв\n%d м",
		["%s [%dm]"] = "%s [%d м]",
		["stone"] = "Камень",
		["iron"] = "Железо",
		["sulfur"] = "Сера",
		["hemp"] = "Конопля",
		["Loadout"] = "Снаряжение",
		["No target"] = "Нет цели",
		["%s's Loadout"] = "Снаряжение · %s",
		["Hit %s in the %s for %s damage (%s health remaining)"] = "Попадание в %s · %s · урон %s · осталось здоровья %s",
		["head"] = "голова",
		["torso"] = "торс",
		["upper torso"] = "грудь",
		["lower torso"] = "живот",
		["left arm"] = "левая рука",
		["right arm"] = "правая рука",
		["left leg"] = "левая нога",
		["right leg"] = "правая нога",
		["left hand"] = "левая кисть",
		["right hand"] = "правая кисть",
		["left foot"] = "левая стопа",
		["right foot"] = "правая стопа",
		["body"] = "тело",
		["chest"] = "грудь",
		["arm"] = "рука",
		["leg"] = "нога",
		["unknown"] = "неизвестно",
		["Error"] = "Ошибка",
		["FPS | Potato Mode enabled!"] = "Включена упрощённая графика",
		["loaded propperly"] = "Загрузка завершена",
		["loaded"] = "загружено",
		["Hit"] = "Попадание",
		["HP"] = "здоровья",
		["Profiles store keys, modes, menu, HUD, effects and Studio settings. Held and toggled states reset on load.\n\nIn Studio the profiles stay in memory for the current session.\n\nClick Save twice to replace a profile. Delete also asks for a second click."] = "Профиль хранит язык, клавиши, режимы, оформление и эффекты. При загрузке активные привязки сбрасываются.\n\nВ Studio профили доступны до конца сеанса.\n\nДля замены или удаления профиля нажмите нужную кнопку дважды.",
		["left upper arm"] = "левое плечо",
		["right upper arm"] = "правое плечо",
		["left lower arm"] = "левое предплечье",
		["right lower arm"] = "правое предплечье",
		["left upper leg"] = "левое бедро",
		["right upper leg"] = "правое бедро",
		["left lower leg"] = "левая голень",
		["right lower leg"] = "правая голень",
		["humanoid root part"] = "центр модели",
		["neck"] = "шея",
		["stomach"] = "живот",
		["pelvis"] = "таз",
	}
	local en: {[string]: string} = {
		["Hit notify"] = "Hit alerts",
		["On hotkey"] = "While held",
		["Off hotkey"] = "While released",
		["Gun Mods"] = "Weapon settings",
		["ForceShoot"] = "Force shot",
		["Rapid Fire"] = "Rapid fire",
		["Rapid Fire Speed"] = "Fire rate",
		["Melee Mods"] = "Melee",
		["Local Head Rappery"] = "Head rotation",
		["Underground AA"] = "Underground anti-aim",
		["Rotation sample"] = "Rotation preview",
		["Rotating sample"] = "Rotating",
		["Aimbone"] = "Target part",
		["HumanoidRootPart"] = "Model center",
		["Visible Check"] = "Visibility check",
		["FOV Filled"] = "Fill circle",
		["FOV Fill Opacity"] = "Fill opacity",
		["Main Visuals"] = "Player visuals",
		["Health Text"] = "Health value",
		["Visible Only ESP"] = "Visible players only",
		["Max Distance Amount"] = "Maximum distance",
		["World ESP"] = "World objects",
		["Raid ESP"] = "Raid markers",
		["Raid Lifetime"] = "Marker lifetime",
		["SmoothPlastic"] = "Smooth plastic",
		["ForceField"] = "Force field",
		["DiamondPlate"] = "Diamond plate",
		["Always Shoot"] = "Always shoot",
		["Minicopter Fly"] = "Minicopter flight",
		["Gun Chams Material"] = "Weapon material",
		["Arm Chams Material"] = "Hand material",
		["Red Lazer"] = "Red laser",
		["Among-Us"] = "Among Us",
		["Hitlogs"] = "Hit log",
		["Hitsounds"] = "Hit sounds",
		["FOV Amount"] = "Field of view",
		["Zoom Amount"] = "Zoom angle",
		["Freecam"] = "Free camera",
		["Freecam Speed"] = "Free camera speed",
		["Freecam Sensitivity"] = "Camera sensitivity",
		["Third Person Distance"] = "Camera distance",
		["World Modifications"] = "Environment",
		["Fullbright"] = "Full brightness",
		["Ambient"] = "Indoor light",
		["Outdoor Ambient"] = "Outdoor light",
		["Potato Graphics"] = "Low graphics",
		["Config name"] = "Profile name",
		["Enter config name..."] = "Enter profile name…",
		["No saved configs"] = "No saved profiles",
		["Profiles"] = "About profiles",
		["Admin Online"] = "Admins online",
		["0 admin online"] = "No admins online",
		["FPS | Potato Mode enabled!"] = "Low graphics enabled!",
		["loaded propperly"] = "Loaded successfully",
		["Profiles store keys, modes, menu, HUD, effects and Studio settings. Held and toggled states reset on load.\n\nIn Studio the profiles stay in memory for the current session.\n\nClick Save twice to replace a profile. Delete also asks for a second click."] = "Profiles save language, keys, modes, menu, HUD, effects and Studio settings. Active binds reset on load.\n\nIn Studio, profiles last for this session.\n\nClick Save or Delete twice to confirm.",
	}
	local labels = setmetatable({}, {__mode = "k"})
	local listeners = {}
	function locale.text(key: string): string
		if locale.code == "ru" then return ru[key] or key end
		return en[key] or key
	end
	function locale.part(value: string): string
		local key = value:gsub("(%l)(%u)", "%1 %2"):lower()
		if ru[key] then return locale.text(key) end
		return value
	end
	local function paint(object, entry)
		local value = locale.text(entry.key)
		if entry.arg ~= nil then value = string.format(value, entry.arg) end
		object[entry.property] = value
	end
	function locale.bind(object, key, arg, property)
		if ru[key] or en[key] then
			local entry = {key = key, arg = arg, property = property or "Text"}
			labels[object] = entry
			paint(object, entry)
		else
			labels[object] = nil
			object[property or "Text"] = key
		end
		return object
	end
	function locale.onChange(fn)
		table.insert(listeners, fn)
	end
	function locale.valid(code)
		return code == "ru" or code == "en"
	end
	function locale.use(code)
		if not locale.valid(code) or locale.code == code then return end
		locale.code = code
		for object, entry in pairs(labels) do
			if object.Parent then paint(object, entry) else labels[object] = nil end
		end
		for _, fn in ipairs(listeners) do fn() end
	end
end

local function canDrag()
	return not unloaded and menuOpen and uis:IsMouseButtonPressed(Enum.UserInputType.MouseButton1)
end


local utility = {
	is_dragging_blocked = false
}

do
	local newInstance = Instance.new

	utility.setDraggable = function(win)
        local frame = win.frame
        local types = Enum.UserInputType
        local held, start, origin
        local connections = {}
        local function listen(signal, fn)
            table.insert(connections,signal:Connect(fn))
        end
        local function stop()
            held = nil
            start, origin = nil, nil
        end
        listen(uis.InputBegan,function(input)
            if held then return end
            utility.menuMoved = false
            local p, corner, size = input.Position, frame.AbsolutePosition, frame.AbsoluteSize
            if p.X < corner.X or p.Y < corner.Y or p.X >= corner.X + size.X or p.Y >= corner.Y + size.Y then return end
            if held or unloaded or not menuOpen or utility.is_dragging_blocked then return end
            if input.UserInputType ~= types.MouseButton1 and input.UserInputType ~= types.Touch then return end
            held, start, origin = input, input.Position, frame.Position
            
        end)
        listen(uis.InputChanged,function(input)
            if not held then return end
            if unloaded or not menuOpen or utility.is_dragging_blocked then stop() return end
            if held.UserInputType == types.Touch then
                if input ~= held then return end
            elseif input.UserInputType ~= types.MouseMovement then return end
            if input.UserInputState == Enum.UserInputState.Cancel then stop() return end
            local dx, dy = input.Position.X-start.X, input.Position.Y-start.Y
            if not utility.menuMoved and dx*dx + dy*dy < 36 then return end
            utility.menuMoved = true
            win:Place(math.round(origin.X.Offset + input.Position.X - start.X),
                math.round(origin.Y.Offset + input.Position.Y - start.Y))
        end)
        listen(uis.InputEnded,function(input)
            if held and (input == held or (held.UserInputType == types.MouseButton1
                and input.UserInputType == types.MouseButton1)) then stop() end
        end)
        listen(uis.WindowFocusReleased,stop)
        listen(frame.Parent:GetPropertyChangedSignal("Enabled"),stop)
        frame.Destroying:Connect(function()
            for _,connection in ipairs(connections) do connection:Disconnect() end
        end)
    end

	utility.newObject = function(class, properties)
		local object = newInstance(class)
		if class == "TextLabel" or class == "TextButton" or class == "TextBox" or class == "ScreenGui" then
			object.AutoLocalize = false
		end

		for property, value in pairs(properties) do
			object[property] = value
		end

		object.Name = hs:GenerateGUID(false)

		return object
	end
end



local menu = {}
local window = {}
window.__index = window
local tab = {}
tab.__index = tab
local section = {}
section.__index = section

do
	local newObject = utility.newObject

	local _screenGui = newObject("ScreenGui", {
		
		DisplayOrder = 2147483646,
		ResetOnSpawn = false,
	})
	_screenGui.Parent = game.Players.LocalPlayer:WaitForChild("PlayerGui")

	local blur = newObject("BlurEffect", {
		Size = 0,
		Enabled = false,
		Parent = game:GetService("Lighting"),
	})
	local tweenService = game:GetService("TweenService")
	local transition = TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
	local motion
	local function syncMenu()
		if unloaded then return end
		menuOpen = _screenGui.Enabled
		if hud then hud.menuChanged() end
		if extras then extras.menuChanged() end
		if not menuOpen then utility.is_dragging_blocked = false end
		if motion then motion:Cancel() end
		if not blurOn or blurStrength == 0 then
			blur.Enabled = false
			blur.Size = 0
			return
		end
		blur.Enabled = true
		local tween = tweenService:Create(blur, transition, {Size = menuOpen and blurOn and blurStrength or 0})
		motion = tween
		tween.Completed:Once(function(state)
			if not unloaded and motion == tween and state == Enum.PlaybackState.Completed then
				blur.Enabled = menuOpen and blurOn and blurStrength > 0
				motion = nil
			end
		end)
		tween:Play()
	end

	local function cleanup(reason)
		if unloaded then return end
		unloaded = true
		menuOpen = false
		warn("[SkeetHUD] unload reason=" .. reason)
		if cleanupHands then cleanupHands() end
		if cleanupRaid then cleanupRaid() end
		if cleanupResources then cleanupResources() end
		if cleanupEsp then cleanupEsp() end

		if extras then extras.destroy() end
		if hud then hud.destroy() end
		if motion then motion:Cancel() end
		blur:Destroy()
	end

	function window:SetBlur(value)
		if unloaded then return end
		blurStrength = math.clamp(math.round(value), 0, 32)
		if motion then motion:Cancel() motion = nil end
		blur.Size = menuOpen and blurOn and blurStrength or 0
		blur.Enabled = blur.Size > 0
	end

	function window:Unload()
		if unloaded then return end
		cleanup("manual")
		_screenGui:Destroy()
	end

	_screenGui.Destroying:Connect(function()
		cleanup("ScreenGui.Destroying")
	end)
	_screenGui:GetPropertyChangedSignal("Enabled"):Connect(syncMenu)
	function window:Place(x,y)
		local size = _screenGui.AbsoluteSize
		if size.X > 0 and size.Y > 0 then
			x = math.clamp(x,0,math.max(0,size.X-math.ceil(658*self.zoom.Scale)))
			y = math.clamp(y,0,math.max(0,size.Y-math.ceil(558*self.zoom.Scale)))
		end
		self.frame.Position = UDim2.fromOffset(x,y)
	end

	function menu:init(tabs)
		local Border = newObject("Frame", {
			BackgroundColor3 = Color3.fromRGB(60, 60, 60);
			BorderColor3 = Color3.fromRGB(12, 12, 12);
			Position = UDim2.new(0, 500, 0, 300);
			Size = UDim2.new(0, 658, 0, 558);
			Parent = _screenGui
		})
		local Border2 = newObject("Frame", {
			BackgroundColor3 = Color3.fromRGB(40, 40, 40);
			BorderColor3 = Color3.fromRGB(40, 40, 40);
			Position = UDim2.new(0, 2, 0, 2);
			Size = UDim2.new(1, -4, 1, -4);
			Parent = Border;
		})
		local Background = newObject("ImageLabel", {
			BackgroundColor3 = Color3.fromRGB(255, 255, 255);
			BorderColor3 = Color3.fromRGB(60, 60, 60);
			Position = UDim2.new(0, 3, 0, 3);
			Size = UDim2.new(1, -6, 1, -6);
			Image = "rbxassetid://15453092054";
			ScaleType = Enum.ScaleType.Tile;
			TileSize = UDim2.new(0, 4, 0, 548);
			Parent = Border2
		})
		local TabHolder = newObject("Frame", {
			BackgroundColor3 = Color3.fromRGB(12, 12, 12);
			BackgroundTransparency = 1.000;
			BorderColor3 = Color3.fromRGB(0, 0, 0);
			BorderSizePixel = 0;
			Position = UDim2.new(0, 0, 0, 14);
			Size = UDim2.new(0, 73, 0, 0);
			Parent = Background
		})
		local TabLayout = newObject("UIListLayout", {
			HorizontalAlignment = Enum.HorizontalAlignment.Center;
			SortOrder = Enum.SortOrder.LayoutOrder;
			Parent = TabHolder
		})
		local TopGap = newObject("Frame", {
			BackgroundColor3 = Color3.fromRGB(12, 12, 12);
			BorderColor3 = Color3.fromRGB(0, 0, 0);
			BorderSizePixel = 0;
			Size = UDim2.new(0, 73, 0, 14);
			Parent = Background
		})
		local TopSideFix = newObject("Frame", {
			BackgroundColor3 = Color3.fromRGB(0, 0, 0);
			BorderColor3 = Color3.fromRGB(0, 0, 0);
			BorderSizePixel = 0;
			Position = UDim2.new(0, 73, 0, 0);
			Size = UDim2.new(0, 1, 1, 0);
			Parent = TopGap
		})
		local TopSideFix2 = newObject("Frame", {
			BackgroundColor3 = Color3.fromRGB(40, 40, 40);
			BorderColor3 = Color3.fromRGB(0, 0, 0);
			BorderSizePixel = 0;
			Position = UDim2.new(1, 0, 0, 0);
			Size = UDim2.new(0, 1, 1, 0);
			Parent = TopSideFix
		})
		local BottomGap = newObject("Frame", {
			BackgroundColor3 = Color3.fromRGB(12, 12, 12);
			BorderColor3 = Color3.fromRGB(0, 0, 0);
			BorderSizePixel = 0;
			Position = UDim2.new(0, 0, 1, -22);
			Size = UDim2.new(0, 73, 0, 22);
			Parent = Background
		})
		local BottomSideFix = newObject("Frame", {
			BackgroundColor3 = Color3.fromRGB(0, 0, 0);
			BorderColor3 = Color3.fromRGB(0, 0, 0);
			BorderSizePixel = 0;
			Position = UDim2.new(0, 73, 0, 0);
			Size = UDim2.new(0, 1, 1, 0);
			Parent = BottomGap
		})
		local BottomSideFix2 = newObject("Frame", {
			BackgroundColor3 = Color3.fromRGB(40, 40, 40);
			BorderColor3 = Color3.fromRGB(0, 0, 0);
			BorderSizePixel = 0;
			Position = UDim2.new(1, 0, 0, 0);
			Size = UDim2.new(0, 1, 1, 0);
			Parent = BottomSideFix
		})
		local TopBar_2 = newObject("ImageLabel", {
			BackgroundColor3 = Color3.fromRGB(255, 255, 255);
			BorderColor3 = Color3.fromRGB(12, 12, 12);
			Position = UDim2.new(0, 1, 0, 1);
			Size = UDim2.new(1, -2, 0, 2);
			ZIndex = 2;
			Image = "rbxassetid://15453122383";
			Parent = Background
		})
		local BlackBar = newObject("Frame", {
			BackgroundColor3 = Color3.fromRGB(6, 6, 6);
			BorderColor3 = Color3.fromRGB(0, 0, 0);
			BorderSizePixel = 0;
			Position = UDim2.new(0, 0, 1, 0);
			Size = UDim2.new(1, 0, 0, 1);
			ZIndex = 2;
			Parent = TopBar_2
		})

		

		local new_window = {
			frame = Border,
			tab_holder = TabHolder,
            active_tab = nil,
			background = Background,
			tabs = {}
		}

		setmetatable(new_window, window)
		new_window.zoom = Instance.new("UIScale")
		new_window.zoom.Parent = Border
		new_window:Place(500,300)
		utility.setDraggable(new_window)

		local window_tabs = new_window.tabs
		local is_first_tab = true
		
		for int = 1, 8 do
			new_window:_registerTab(int, tabs[int], is_first_tab)
			is_first_tab = false
		end

		local tabOrder = { 3, 4, 1, 5 }
		local shownTabs = {}
		for order, idx in ipairs(tabOrder) do
			local tab = new_window.tabs[idx]
			if tab then
				shownTabs[idx] = true
				tab.button.LayoutOrder = order
				tab.button.Visible = true
			end
		end
		for int = 1, 8 do
			local tab = new_window.tabs[int]
			if tab and not shownTabs[int] then
				tab.button.Visible = false
				tab.button.LayoutOrder = 100 + int
			end
		end
		new_window:_setActiveTab(tabOrder[1])

		syncMenu()
		return new_window
	end

	function window:_registerTab(int, info, is_first_tab)
		local new_tab = {
			sections = {},
			is_open = false
		}

        local Button = newObject("TextButton", {Text="", AutoButtonColor=false,
            BackgroundColor3 = Color3.fromRGB(12, 12, 12);
            BorderColor3 = Color3.fromRGB(0, 0, 0);
            BorderSizePixel = 0;
            Size = UDim2.new(0, 73, 0, 64);
            LayoutOrder = int;
            Parent = self.tab_holder
        })
        local BottomBar = newObject("Frame", {
            BackgroundColor3 = Color3.fromRGB(0, 0, 0);
            BorderColor3 = Color3.fromRGB(0, 0, 0);
            BorderSizePixel = 0;
            Position = UDim2.new(0, 0, 1, 1);
            Size = UDim2.new(1, 0, 0, 1);
            Visible = false;
            ZIndex = 2;
            Parent = Button
        })
        local BottomBar2 = newObject("Frame", {
            BackgroundColor3 = Color3.fromRGB(40, 40, 40);
            BorderColor3 = Color3.fromRGB(0, 0, 0);
            BorderSizePixel = 0;
            Position = UDim2.new(0, 0, 0, -1);
            Size = UDim2.new(1, 2, 1, 0);
            ZIndex = 2;
            Parent = BottomBar
        })
        local Icon = newObject("ImageLabel", {
            BackgroundColor3 = Color3.fromRGB(255, 255, 255);
            BackgroundTransparency = 1.000;
            BorderColor3 = Color3.fromRGB(0, 0, 0);
            BorderSizePixel = 0;
            Size = UDim2.new(1,0,1,0);
            Image = info.icon;
            ImageColor3 = Color3.fromRGB(109, 109, 109);
            Parent = Button
        })

        local TopBar = newObject("Frame", {
            BackgroundColor3 = Color3.fromRGB(0, 0, 0);
            BorderColor3 = Color3.fromRGB(0, 0, 0);
            BorderSizePixel = 0;
            Position = UDim2.new(0, 0, 0, -2);
            Size = UDim2.new(1, 0, 0, 1);
            Visible = false;
            ZIndex = 2;
            Parent = Button
        })
        local TopBar2 = newObject("Frame", {
            BackgroundColor3 = Color3.fromRGB(40, 40, 40);
            BorderColor3 = Color3.fromRGB(0, 0, 0);
            BorderSizePixel = 0;
            Position = UDim2.new(0, 0, 0, 1);
            Size = UDim2.new(1, 2, 1, 0);
            ZIndex = 2;
            Parent = TopBar
        })
        local SideBar = newObject("Frame", {
            BackgroundColor3 = Color3.fromRGB(0, 0, 0);
            BorderColor3 = Color3.fromRGB(0, 0, 0);
            BorderSizePixel = 0;
            Position = UDim2.new(0, 73, 0, 0);
            Size = UDim2.new(0, 1, 1, 0);
            Parent = Button
        })
        local SideBar2 = newObject("Frame", {
            BackgroundColor3 = Color3.fromRGB(40, 40, 40);
            BorderColor3 = Color3.fromRGB(0, 0, 0);
            BorderSizePixel = 0;
            Position = UDim2.new(1, 0, 0, 0);
            Size = UDim2.new(0, 1, 1, 0);
            Parent = SideBar    
        })

		local _Tab = newObject("Frame", {
			BackgroundColor3 = Color3.fromRGB(255, 255, 255);
			BackgroundTransparency = 1.000;
			BorderColor3 = Color3.fromRGB(0, 0, 0);
			BorderSizePixel = 0;
			Position = UDim2.new(0, 96, 0, 23);
			Size = UDim2.new(0, 532, 0, 506);
			Visible = false;
			Parent = self.background
		})

		Button.Activated:Connect(function() if utility.menuMoved then return end 
            if self.active_tab ~= int then self:_setActiveTab(int) end
        end)

		Button.MouseEnter:Connect(function()
			if self.active_tab == int then return end
			Icon.ImageColor3 = Color3.fromRGB(204, 204, 204)
		end)

		Button.MouseLeave:Connect(function()
			if self.active_tab == int then return end
			Icon.ImageColor3 = Color3.fromRGB(109, 109, 109)
		end)

        new_tab.button = Button
		new_tab.icon = Icon
		new_tab.bottom_bar = BottomBar
		new_tab.top_bar = TopBar
		new_tab.side_bar = SideBar
		new_tab.frame = _Tab

		setmetatable(new_tab, tab)

		self.tabs[int] = new_tab

		if is_first_tab then self:_setActiveTab(int) end

		return new_tab
	end

    function window:_setActiveTab(int)
		if extras then extras.dismiss() end
		if not self.tabs[int] or not self.tabs[int].button.Visible then return end
        self.active_tab = int

		local tabs = self.tabs
		for _int = 1, 8 do
			local tab = tabs[_int]
			if not tab then continue end
			local is_active_tab = int == _int
			tab.icon.ImageColor3 = is_active_tab and Color3.fromRGB(255,255,255) or Color3.fromRGB(109,109,109)
			tab.bottom_bar.Visible = is_active_tab
			tab.top_bar.Visible = is_active_tab
			tab.side_bar.Visible = not is_active_tab
			tab.button.BackgroundTransparency = is_active_tab and 1 or 0
			tab.frame.Visible = is_active_tab and tab.button.Visible == true

		end
    end

	function window:getTab(int)
		return self.tabs[int]
	end

	local _minimumSize = {
		x = 0.11,
		y = 0.048
	}

	function tab:newSection(info)
		local Section = newObject("Frame", {
			BackgroundColor3 = Color3.fromRGB(12, 12, 12);
			BorderColor3 = Color3.fromRGB(0, 0, 0);
			BorderSizePixel = 0;
			Size = UDim2.new(0.5, -9, info.scale, -9);
			Parent = self.frame
		})
		local Inside = newObject("Frame", {
			BackgroundColor3 = Color3.fromRGB(40, 40, 40);
			BorderColor3 = Color3.fromRGB(0, 0, 0);
			BorderSizePixel = 0;
			Position = UDim2.new(0, 1, 0, 1);
			Size = UDim2.new(1, -2, 1, -2);
			Parent = Section
		})
		local Inside2 = newObject("Frame", {
			BackgroundColor3 = Color3.fromRGB(23, 23, 23);
			BorderColor3 = Color3.fromRGB(0, 0, 0);
			BorderSizePixel = 0;
			Position = UDim2.new(0, 1, 0, 1);
			Size = UDim2.new(1, -2, 1, -2);
			Parent = Inside
		})
		local SectionLabel = newObject("TextLabel", {
			BackgroundColor3 = Color3.fromRGB(255, 255, 255);
			BorderColor3 = Color3.fromRGB(0, 0, 0);
			BorderSizePixel = 0;
			Position = UDim2.new(0, 12, 0, -2);
			Font = Enum.Font.SourceSansBold;
			Text = "";
			TextColor3 = Color3.fromRGB(198, 198, 198);
			TextSize = 14.000;
			TextXAlignment = Enum.TextXAlignment.Left;
			Parent = Inside2
		})
		locale.bind(SectionLabel, info.name)

		local new_section = {
			fixed = not info.is_changeable,
			frame = Section,
			content = Inside2,
		}

		setmetatable(new_section, section)

		if info.is_changeable then
			local DragImage = newObject("ImageLabel", {
				BackgroundColor3 = Color3.fromRGB(255, 255, 255);
				BackgroundTransparency = 1.000;
				BorderColor3 = Color3.fromRGB(0, 0, 0);
				BorderSizePixel = 0;
				Position = UDim2.new(1, -5, 1, -5);
				Size = UDim2.new(0, 5, 0, 5);
				Image = "rbxassetid://15501723105";
				Parent = Inside2
			})

			local Frame = self.frame

			local isMoving = false
			local isDragging = false

			DragImage.InputBegan:Connect(function(input, gpe)
				if gpe then return end
				if input.UserInputType == Enum.UserInputType.MouseButton1 then
					local mouseLocation = uis:GetMouseLocation()
					if not isDragging then
						isDragging = true
						utility.is_dragging_blocked = true
						task.spawn(function()
							while canDrag() and isDragging do
								local minimumXDistance = Frame.AbsoluteSize.X/20
								local minimumYDistance = Frame.AbsoluteSize.Y/20
								local _mouseLocation = uis:GetMouseLocation()
								local xDifference = _mouseLocation.X-mouseLocation.X 
								local yDifference = _mouseLocation.Y-mouseLocation.Y
								if math.abs(xDifference) > minimumXDistance or math.abs(yDifference) > minimumYDistance then
									local xAdd = math.round(xDifference/minimumXDistance)
									local yAdd = math.round(yDifference/minimumYDistance)

									mouseLocation = uis:GetMouseLocation()
									Section.Size = UDim2.new(math.clamp(Section.Size.X.Scale + xAdd * 0.05, info.body and 0.5 or 0.11, 1), Section.Size.X.Offset, math.clamp(Section.Size.Y.Scale + yAdd * 0.05, info.body and 0.2 or 0.048, 1), Section.Size.Y.Offset)
								end
								task.wait()
							end
							if not canDrag() then
								isDragging = false
								utility.is_dragging_blocked = false
							end
						end)
					end
				end
			end)

			local function collidesWith(gui1, gui2)
				local gui1_topLeft = gui1.AbsolutePosition
				local gui1_bottomRight = gui1_topLeft + gui1.AbsoluteSize
			
				local gui2_topLeft = gui2.AbsolutePosition
				local gui2_bottomRight = gui2_topLeft + gui2.AbsoluteSize
				 
				return ((gui1_topLeft.x < gui2_bottomRight.x and gui1_bottomRight.x > gui2_topLeft.x) and (gui1_topLeft.y < gui2_bottomRight.y and gui1_bottomRight.y > gui2_topLeft.y))
			end

			Section.InputBegan:Connect(function(input, gpe)
				if gpe then return end
				if input.UserInputType == Enum.UserInputType.MouseButton1 then
					local absolutePosition = SectionLabel.AbsolutePosition
					local mouseLocation = uis:GetMouseLocation()
					if mouseLocation.Y - absolutePosition.Y < (info.body and 14 or 50) then
						isMoving = true
						utility.is_dragging_blocked = true

						task.spawn(function()
							while canDrag() and isMoving do
								local minimumXDistance = Frame.AbsoluteSize.X/20
								local minimumYDistance = Frame.AbsoluteSize.Y/20
								local _mouseLocation = uis:GetMouseLocation()
								local xDifference = _mouseLocation.X-mouseLocation.X 
								local yDifference = _mouseLocation.Y-mouseLocation.Y
								local oldPosition = Section.Position
								if math.abs(xDifference) > minimumXDistance or math.abs(yDifference) > minimumYDistance then
									local xAdd = math.round(xDifference/minimumXDistance)
									local yAdd = math.round(yDifference/minimumYDistance)
									absolutePosition = SectionLabel.AbsolutePosition
									mouseLocation = uis:GetMouseLocation()
									Section.Position = UDim2.new(math.clamp(Section.Position.X.Scale + xAdd * 0.05, 0, 0.5), Section.Position.X.Offset, math.clamp(Section.Position.Y.Scale + yAdd * 0.05, 0, 1), Section.Position.Y.Offset)
									for _, section in pairs(self.sections) do
										if section.frame == Section then continue end
										if collidesWith(section.frame, Section) then
											if section.fixed then
												Section.Position = oldPosition
												break
											end
											local oldSize = section.frame.Size
											local _oldPosition = section.frame.Position
											section.frame.Position = oldPosition
											section.frame.Size = Section.Size
											Section.Size = oldSize
											Section.Position = _oldPosition
											continue
										end
									end
								end
								task.wait()
							end
							if not canDrag() then
								isMoving = false
								utility.is_dragging_blocked = false
							end
						end)
					end
				end
			end)

			DragImage.InputEnded:Connect(function(input, gpe)
				if gpe then return end
				if input.UserInputType == Enum.UserInputType.MouseButton1 then
					if isDragging then isDragging = false; utility.is_dragging_blocked = false end
				end
			end)

			Section.InputEnded:Connect(function(input, gpe)
				if gpe then return end
				if input.UserInputType == Enum.UserInputType.MouseButton1 then
					if isMoving then isMoving = false; utility.is_dragging_blocked = false end
				end
			end)
		end

		self.sections[info.name] = new_section

		return new_section
	end

end

local window = menu:init(
	{
		[1] = {
			icon = "rbxassetid://15453302474"
		},
		[2] = {
			icon = "rbxassetid://15453313321"
		},
		[3] = {
			icon = "rbxassetid://15453335745"
		},
		[4] = {
			icon = "rbxassetid://15453344494"
		},
		[5] = {
			icon = "rbxassetid://15453349637"
		},
		[6] = {
			icon = "rbxassetid://15453354931"
		},
		[7] = {
			icon = "rbxassetid://15453359751"
		},
		[8] = {
			icon = "rbxassetid://15453364412"
		}
	}
)

local rage = window:getTab(1)

local palette = {
	Lime = Color3.fromRGB(165,203,72),
	Gold = Color3.fromRGB(249,202,67),
	Ice = Color3.fromRGB(90,197,245),
	Rose = Color3.fromRGB(255,75,170),
}


local visual = {
    name = "F4FAFF", box = "99DFFF", boxFill = "416BA7",
    health = "53E9AC", healthText = "C4FFEA", low = "FF586D", mid = "FFC46A",
    distance = "B0C6E5", weapon = "FFE4B8", tracer = "7BDEFF",
    exposed = "55E5CA", exposedEdge = "C1FFF6",
    covered = "A28AFF", coveredEdge = "DCCFFF",
    gun = "FFC38F", arms = "78DFFF", bullet = "D0F6FF", hit = "FFF4CB",
    hemp = "80E7A8", stone = "C9D9F0", sulfur = "FFDD67", iron = "FFA577", raid = "FF657D",
    fov = "D5F0FF", fovFill = "394E81", snap = "FF93C4",
    ambient = "827FA2", outdoor = "AFC9E7",
}
local tint = {}
for key, hex in pairs(visual) do tint[key] = Color3.fromHex(hex) end
local themeName = "Lime"
local accent = palette[themeName]

local chamsStyles = {
    player = {"Classic", "Outline", "Solid", "Ghost", "Carbon", "Pearl", "Pulse", "Aurora", "Spectrum"},
    materials = {},
    finishes = {},
}
do
    local function finish(name, material, reflectance, transparency)
        table.insert(chamsStyles.materials, name)
        chamsStyles.finishes[name] = {
            material = material, reflectance = reflectance, transparency = transparency,
            animated = name == "Pulse" or name == "Aurora" or name == "Spectrum",
        }
    end
    for _, name in ipairs({"SmoothPlastic", "Metal", "Neon", "ForceField", "Glass"}) do
        finish(name, Enum.Material[name])
    end
    finish("Chrome", Enum.Material.SmoothPlastic, 0.38)
    finish("Ghost", Enum.Material.SmoothPlastic, 0.08, 0.46)
    finish("Carbon", Enum.Material.Fabric, 0)
    finish("Pearl", Enum.Material.SmoothPlastic, 0.22)
    finish("Pulse", Enum.Material.Neon, 0)
    finish("Aurora", Enum.Material.SmoothPlastic, 0.16)
    finish("Spectrum", Enum.Material.Neon, 0)
    for _, name in ipairs({"Ice", "Foil", "DiamondPlate", "Marble", "Granite", "Fabric", "Wood"}) do
        finish(name, Enum.Material[name])
    end

    local darkTint, pearl = Color3.fromHex("080B13"), Color3.fromHex("F4F7FF")
    function chamsStyles.pulse(now)
        return 0.78 + 0.22 * math.sin(now * (2 * math.pi / 3.2))
    end
    function chamsStyles.color(style, base, secondary, now)
        if style == "Carbon" then return base:Lerp(darkTint, 0.86) end
        if style == "Pearl" then return base:Lerp(pearl, 0.55) end
        if style == "Aurora" then return base:Lerp(secondary, 0.45 + 0.45 * math.sin(now * (2 * math.pi / 4.8))) end
        if style == "Spectrum" then return Color3.fromHSV((now / 10) % 1, 0.72, 1) end
        return base
    end
    function chamsStyles.resolve(name, fallback, base, now)
        local preset = chamsStyles.finishes[name] or chamsStyles.finishes[fallback]
        if name == "Pulse" then
            return preset, darkTint:Lerp(base, chamsStyles.pulse(now))
        end
        return preset, chamsStyles.color(name, base, accent, now)
    end
end

local showMark = true
local ink = Color3.fromRGB(208,208,208)
local dim = Color3.fromRGB(145,145,145)


local uiFx = {animated = true}
do
	local new = utility.newObject
	local white = Color3.new(1,1,1)
	local strokes = {}
	function uiFx.sweep(parent)
		local gradient = new("UIGradient", {Rotation = 12, Offset = Vector2.new(-1,0), Parent = parent})
		table.insert(strokes, gradient)
		return gradient
	end
	function uiFx.trim(parent)
		local bar = new("Frame", {
			BackgroundColor3 = white, BorderSizePixel = 0, Active = false, ZIndex = 3,
			Size = UDim2.new(1,-4,0,2), Position = UDim2.fromOffset(2,0), Parent = parent,
		})
		return uiFx.sweep(bar)
	end
	function uiFx.surface(parent, opacity)
		parent.BackgroundColor3 = Color3.fromRGB(24,24,32)
		parent.BackgroundTransparency = 1 - opacity
		new("UICorner", {CornerRadius = UDim.new(0,4), Parent = parent})
		new("UIGradient", {Rotation = 90, Color = ColorSequence.new(white,Color3.fromRGB(124,127,148)), Parent = parent})
		return new("UIStroke", {Thickness = 1, Color = Color3.fromRGB(89,86,103), Transparency = 0.55,
			ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Parent = parent})
	end
	function uiFx.theme()
		local peak = themeName == "Rose" and Color3.fromRGB(255,220,245) or accent:Lerp(white,0.84)
		local colors = ColorSequence.new({
			ColorSequenceKeypoint.new(0,accent), ColorSequenceKeypoint.new(0.28,accent),
			ColorSequenceKeypoint.new(0.50,peak), ColorSequenceKeypoint.new(0.72,accent),
			ColorSequenceKeypoint.new(1,accent),
		})
		for _, gradient in ipairs(strokes) do gradient.Color = colors end
	end
	local phase, last, pending = 0, -1, 0
	function uiFx.step(dt)
		if not uiFx.animated and last == -1 then return end
		pending += dt
		if pending < 1/45 then return end
		local x = -1
		if uiFx.animated and (showMark or menuOpen) then
			phase = (phase + pending) % 4.65
			local t = phase < 1.15 and phase or phase - 1.15
			if t < 1 then x = -1 + 2*t*t*(3-2*t) end
		end
		pending = 0
		if x == last then return end
		last = x
		local offset = Vector2.new(x,0)
		for _, gradient in ipairs(strokes) do gradient.Offset = offset end
	end
	
	function uiFx.remainder(age)
		if not uiFx.animated or age >= 0.32 then return 0 end
		local t = age * (2 * math.pi * 5)
		return (1+t)*math.exp(-t)
	end
end
local function bevel(widget, top, bottom)
	return utility.newObject("UIGradient", {
		Rotation = 90, Color = ColorSequence.new(Color3.fromRGB(top,top,top),Color3.fromRGB(bottom,bottom,bottom)),
		Parent = widget,
	})
end
local function label(parent,text,x,y,w)
	local line = utility.newObject("TextLabel", {
		BackgroundTransparency = 1, Font = Enum.Font.SourceSans, TextSize = 14,
		TextColor3 = ink, Text = "", TextXAlignment = Enum.TextXAlignment.Left,
		Position = UDim2.fromOffset(x,y), Size = UDim2.fromOffset(w,17), Parent = parent,
	})
	return locale.bind(line, text)
end
local function button(parent,text,x,y,w)
	local b = utility.newObject("TextButton", {
		AutoButtonColor = false, Text = "", Font = Enum.Font.SourceSansBold,
		TextSize = 14, TextColor3 = ink, BackgroundColor3 = Color3.fromRGB(45,45,45),
		BorderColor3 = Color3.new(0,0,0), Position = UDim2.fromOffset(x,y),
		Size = UDim2.fromOffset(w,22), Parent = parent,
	})
	bevel(b,255,194)
	b.MouseEnter:Connect(function() b.BackgroundColor3 = Color3.fromRGB(56,56,56) end)
	b.MouseLeave:Connect(function() b.BackgroundColor3 = Color3.fromRGB(45,45,45) end)
	return locale.bind(b, text)
end

local settings = window:getTab(5):newSection({name = "Menu",is_changeable = false,scale = 0.19})
blurPanel = settings.frame
local toggle = utility.newObject("TextButton", {
	BackgroundTransparency = 1, Text = "", Position = UDim2.fromOffset(13,14),
	Size = UDim2.fromOffset(222,20), Parent = settings.content,
})
local blurTick = utility.newObject("Frame", {
	Position = UDim2.fromOffset(0,5), Size = UDim2.fromOffset(9,9),
	BorderColor3 = Color3.new(0,0,0), Parent = toggle,
})
bevel(blurTick,255,155)
label(toggle,"Menu blur",17,1,160)
local caption = label(settings.content,"Blur strength",30,34,140)
local readout = label(settings.content,"",174,34,50)
readout.TextXAlignment = Enum.TextXAlignment.Right
sliderHitbox = utility.newObject("TextButton", {
	BackgroundTransparency = 1, Text = "", AutoButtonColor = false,
	Position = UDim2.fromOffset(30,49), Size = UDim2.fromOffset(194,22),
	Parent = settings.content,
})
local track = utility.newObject("Frame", {
	BackgroundColor3 = Color3.fromRGB(46,46,46), BorderColor3 = Color3.new(0,0,0),
	Position = UDim2.fromOffset(0,7), Size = UDim2.new(1,0,0,7), Parent = sliderHitbox,
})
bevel(track,190,255)
local fill = utility.newObject("Frame", {BorderSizePixel = 0,Parent = track})
bevel(fill,255,165)
local function renderBlur()
	blurTick.BackgroundColor3 = blurOn and accent or Color3.fromRGB(60,60,60)
	fill.BackgroundColor3 = blurOn and accent or dim
	fill.Size = UDim2.fromScale(blurStrength / 32,1)
	caption.TextColor3 = blurOn and ink or dim
	readout.Text = tostring(blurStrength) .. locale.text(" px")
end
renderBlur()
toggle.Activated:Connect(function() if utility.menuMoved then return end 
	blurOn = not blurOn
	window:SetBlur(blurStrength)
	renderBlur()
end)
sliderHitbox.InputBegan:Connect(function(input)
	local touch = input.UserInputType == Enum.UserInputType.Touch
	if unloaded or (not touch and input.UserInputType ~= Enum.UserInputType.MouseButton1) then return end
	utility.is_dragging_blocked = true
	repeat
		local x = touch and input.Position.X or uis:GetMouseLocation().X
		local fraction = (x-track.AbsolutePosition.X)/math.max(1,track.AbsoluteSize.X)
		window:SetBlur(fraction*32)
		renderBlur()
		task.wait()
	until unloaded or not menuOpen or input.UserInputState == Enum.UserInputState.End
		or input.UserInputState == Enum.UserInputState.Cancel or (not touch and not canDrag())
	utility.is_dragging_blocked = false
end)

local look = window:getTab(5):newSection({name = "Appearance",is_changeable = false,scale = 0.39})
look.frame.Position = UDim2.new(0.5,9,0,0)
label(look.content,"Accent color",14,15,212)
local swatches = {}
for i,key in ipairs({"Lime","Gold","Ice","Rose"}) do
	local b = button(look.content,key,14+(i-1)*57,36,52)
	utility.newObject("Frame",{
		BackgroundColor3 = palette[key], BorderSizePixel = 0,
		Position = UDim2.new(0,0,1,-2), Size = UDim2.new(1,0,0,2), Parent = b,
	})
	swatches[key] = b
end
local markButton = button(look.content,"Watermark",14,73,223)
label(look.content,"Menu key",14,104,210)
local keyButton = button(look.content,"RightShift",14,125,223)

local function createHud()
	local player = game:GetService("Players").LocalPlayer
	local runService = game:GetService("RunService")
	local textService = game:GetService("TextService")
	local screen = utility.newObject("ScreenGui", {
		DisplayOrder = window.frame.Parent.DisplayOrder + 1,
		ScreenInsets = Enum.ScreenInsets.DeviceSafeInsets,
		ResetOnSpawn = window.frame.Parent.ResetOnSpawn,
		ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
		Parent = window.frame.Parent.Parent,
	})
	screen.Name = "SkeetHUD"
	local api = {}
	local connections = {}
	local function listen(signal, callback)
		table.insert(connections, signal:Connect(callback))
	end

	local function frame(parent, x, y, width, height)
		return utility.newObject("Frame", {
			BorderSizePixel = 0, BackgroundTransparency = 1,
			Position = UDim2.fromOffset(x, y), Size = UDim2.fromOffset(width, height),
			Parent = parent,
		})
	end

	local function band(parent, width, height, opacity)
		local box = frame(parent, 0, 0, width, height)
		uiFx.surface(box, opacity)
		return box
	end
	local function rule(parent,x,y,w,h,color,alpha)
		local line = frame(parent,x,y,w,h)
		line.BackgroundColor3, line.BackgroundTransparency = color, alpha or 0
		return line
	end

	local function text(parent, content, x, y, width, height, size, font, color)
		return utility.newObject("TextLabel", {
			Text = content, Font = font, TextSize = size, TextColor3 = color,
			TextStrokeColor3 = Color3.new(0, 0, 0), TextStrokeTransparency = 0.45,
			Position = UDim2.fromOffset(x, y), Size = UDim2.fromOffset(width, height),
			BackgroundTransparency = 1, ZIndex = 2, Parent = parent,
		})
	end

	local regular, bold = Enum.Font.SourceSans, Enum.Font.SourceSansBold
	local white = Color3.fromRGB(234, 232, 238)
	local function measure(value, size, font)
		return textService:GetTextSize(value, size, font, Vector2.new(4096, 100)).X
	end

	
	local playerWidth = math.clamp(measure(player.DisplayName,14,regular)+6, 42, 105)
	local markWidth, markHeight = 356 + playerWidth, 27
	local mark = band(screen,markWidth,markHeight,0.93)
	mark.AnchorPoint = Vector2.new(0.5,0)
	local markScale = utility.newObject("UIScale",{Parent=mark})
	uiFx.trim(mark)
	local dx = 106 + playerWidth
	for _,x in ipairs({94,dx,dx+106,dx+178}) do
		rule(mark,x,8,1,13,white,0.82)
	end
	local hudWidth = measure("hud",16,bold)
	local hackWidth = measure("hack",16,bold)
	local logoX = math.floor((94-hudWidth-hackWidth)/2)
	text(mark,"hud",logoX,1,hudWidth,25,16,bold,palette.Lime)
	text(mark,"hack",logoX+hudWidth,1,hackWidth,25,16,bold,Color3.new(1,1,1))
	local playerName = text(mark,player.DisplayName,100,1,playerWidth,25,14,regular,white)
	playerName.TextTruncate = Enum.TextTruncate.AtEnd
	local signalBars = {}
	for i = 1,3 do
		local height = i*3+1
		signalBars[i] = rule(mark,dx+5+i*4,19-height,3,height,accent)
	end
	local ping = text(mark,"--",dx+23,1,47,25,14,bold,accent)
	locale.bind(text(mark,"",dx+70,2,30,25,11,bold,ink),"PING")
	local fps = text(mark,"--",dx+111,1,39,25,14,bold,accent)
	locale.bind(text(mark,"",dx+150,2,22,25,11,bold,ink),"FPS")
	local clock = text(mark,"",dx+185,1,56,25,13,regular,white)

	local function updateStats()
		clock.Text = os.date("%H:%M:%S")
		
		local ok, seconds = pcall(function() return player:GetNetworkPing() end)
		local levels = 0
		if ok and type(seconds) == "number" and seconds >= 0 and seconds < math.huge then
			ping.Text = string.format("%.1f", seconds * 1000)
			levels = seconds < 0.085 and 3 or (seconds < 0.16 and 2 or 1)
		else
			ping.Text = "--"
		end
		for i,bar in ipairs(signalBars) do bar.BackgroundTransparency = i <= levels and 0.06 or 0.72 end
	end

	
	local hitEvent = Instance.new("BindableEvent")
	hitEvent.Name = "HitNotify"
	hitEvent.Parent = screen
	local hitEnabled = true
	local hits = {}
	local hitHeight, hitPitch, hitLife = 26, 30, 3.2
	local function clearHits()
		for _, hit in ipairs(hits) do hit.box:Destroy() end
		table.clear(hits)
	end
	local function clean(value, maxLength)
		if type(value) ~= "string" or #value > 512 or not utf8.len(value :: string) then return "" end
		local trimmed = value:gsub("%c", " "):match("^%s*(.-)%s*$")
		local endAt = utf8.offset(trimmed, maxLength + 1)
		return endAt and trimmed:sub(1, endAt - 1) or trimmed
	end
	local function escape(value)
		return (value:gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;"))
	end
	local function validNumber(value)
		return type(value) == "number" and value >= 0 and value <= 1000000000
	end
	
	local function handle(name)
		local area = utility.newObject("TextButton", {
			AnchorPoint = Vector2.new(0.5, 0), BackgroundTransparency = 1,
			Text = "", AutoButtonColor = false, Selectable = false,
			Active = true, Visible = false, ZIndex = 10, Parent = screen,
		})
		area.Name = name
		local outline = utility.newObject("UIStroke", {
			ApplyStrokeMode = Enum.ApplyStrokeMode.Border, Color = accent,
			Thickness = 1, Transparency = 0.25, Enabled = false, Parent = area,
		})
		local item = {area = area, outline = outline}
		area.MouseEnter:Connect(function() outline.Enabled = menuOpen end)
		area.MouseLeave:Connect(function() outline.Enabled = false end)
		return item
	end
	local watermark = handle("WatermarkDrag")
	local notices = handle("HitNotifyDrag")
	local placeholder = band(screen, 152, 23, 0.75)
	placeholder.AnchorPoint = Vector2.new(0.5, 0)
	local placeholderScale = utility.newObject("UIScale", {Parent = placeholder})
	local hint = text(placeholder, "Hit notify", 16, 0, 120, 23, 15, bold, accent)
	locale.bind(hint, "Hit notify")
	for _, x in ipairs({22, 126}) do
		for i = 0, 2 do
			local dot = frame(placeholder, x, 6 + i * 4, 3, 2)
			dot.BackgroundColor3 = ink
			dot.BackgroundTransparency = 0.3
		end
	end
	local drag
	local function finishDrag()
		if not drag then return end
		drag.item.outline.Enabled = false
		drag = nil
		utility.is_dragging_blocked = false
	end

	local function clampHud(x, y, w, h)
		local size = screen.AbsoluteSize
		local half = w / 2
		return math.clamp(x, half, math.max(half, size.X - half)),
			math.clamp(y, 0, math.max(0, size.Y - h))
	end

	local function position(item, w, h, defaultX, defaultY, visible)
		local size = screen.AbsoluteSize
		local pos = item.position
		
		local x = pos and pos.x * size.X or defaultX
		local y = pos and pos.y * size.Y or defaultY
		x, y = clampHud(x, y, w, h)
		item.area.Position = UDim2.fromOffset(x, y)
		item.area.Size = UDim2.fromOffset(w, h)
		item.area.Visible = menuOpen and visible
		if not item.area.Visible then item.outline.Enabled = false end
		return x, y
	end

	local function layoutHud()
		if unloaded then return end
		local width, height = screen.AbsoluteSize.X, screen.AbsoluteSize.Y
		if width <= 0 or height <= 0 then return end
		local scale = math.min(math.max(1,width-16) / markWidth, math.max(1,height-12) / markHeight, 1)
		markScale.Scale = scale
		local mw, mh = markWidth * scale, markHeight * scale
		local mx, my = position(watermark, mw, mh, width - mw / 2 - 8, 7, showMark)
		mark.Position = watermark.area.Position

		local widest = 152
		for _, hit in ipairs(hits) do widest = math.max(widest, hit.width) end
		local count = math.max(1, #hits)
		local ratio = math.min(1, width / widest, height / (hitPitch * count))
		local w, h = widest * ratio, count * hitPitch * ratio
		local defaultY = 7
		if showMark and math.abs(mx - (w / 2 + 5)) < (mw + w) / 2 + 10 and my < defaultY + h + 4 then
			defaultY = math.ceil(my + mh + 7)
		end
		local x, y = position(notices, w, h, w / 2 + 5, defaultY, hitEnabled or #hits > 0)
		placeholder.Visible = menuOpen and hitEnabled and #hits == 0
		placeholderScale.Scale = ratio
		placeholder.Position = notices.area.Position
		for index, hit in ipairs(hits) do
			hit.scale.Scale = ratio
			local centerX = notices.position and x or x - (widest - hit.width)*ratio/2
			hit.box.Position = UDim2.fromOffset(centerX, y + (index-1)*hitPitch*ratio)
			if hit.slot and hit.slot ~= index then
				hit.lift = (hit.lift or 0) * uiFx.remainder(hit.shiftAge or 0) + (hit.slot-index)*hitPitch
				hit.shiftAge = 0
			end
			hit.slot = index
			
			hit.side = centerX > width/2 and 1 or -1
		end
	end

	local function beginDrag(item, input)
		if unloaded or drag or not menuOpen or not item.area.Visible then return end
		local kind = input.UserInputType
		if kind ~= Enum.UserInputType.MouseButton1 and kind ~= Enum.UserInputType.Touch then return end
		drag = {
			item = item, input = input, startX = input.Position.X, startY = input.Position.Y,
			x = item.area.Position.X.Offset, y = item.area.Position.Y.Offset,
		}
		utility.is_dragging_blocked = true
		item.outline.Enabled = true
	end
	watermark.area.InputBegan:Connect(function(input) beginDrag(watermark, input) end)
	notices.area.InputBegan:Connect(function(input) beginDrag(notices, input) end)
	listen(uis.InputChanged, function(input)
		if not drag or not menuOpen or unloaded then return end
		if drag.input.UserInputType == Enum.UserInputType.Touch then
			if input ~= drag.input then return end
		elseif input.UserInputType ~= Enum.UserInputType.MouseMovement then
			return
		end
		local item = drag.item
		local dx = input.Position.X - drag.startX
		local dy = input.Position.Y - drag.startY
		local size = screen.AbsoluteSize
		if size.X <= 0 or size.Y <= 0 then return end
		local x, y = clampHud(drag.x + dx, drag.y + dy, item.area.Size.X.Offset, item.area.Size.Y.Offset)
		item.position = {x = x / size.X, y = y / size.Y}
		layoutHud()
	end)
	listen(uis.InputEnded, function(input)
		if not drag then return end
		if input == drag.input or (input.UserInputType == Enum.UserInputType.MouseButton1
			and drag.input.UserInputType == Enum.UserInputType.MouseButton1) then
			finishDrag()
		end
	end)
	listen(uis.WindowFocusReleased, finishDrag)
	listen(screen:GetPropertyChangedSignal("AbsoluteSize"), function()
		finishDrag()
		layoutHud()
	end)
	function api.menuChanged()
		finishDrag()
		layoutHud()
	end
	local function formatHit(hit)
		local part = locale.part(hit.part)
		local name = hit.preview and locale.text("Preview") or hit.name
		local template = locale.text("Hit %s in the %s for %s damage (%s health remaining)")
		local function highlight(value)
			return '<font color="#' .. accent:ToHex() .. '">' .. escape(value) .. '</font>'
		end
		local plain = template:format(name, part, hit.amount, hit.remaining)
		hit.width = measure(plain, 15, bold) + 48
		hit.rich = template:format(highlight(name), highlight(part), highlight(hit.amount), hit.remaining)
	end
	local function refreshHitCards()
		for _, hit in ipairs(hits) do
			formatHit(hit)
			hit.label.Text = hit.rich
			hit.box.Size = UDim2.fromOffset(hit.width,hitHeight)
			hit.timer.BackgroundColor3 = accent
			for _, segment in ipairs(hit.icon) do segment.BackgroundColor3 = accent end
		end
		layoutHud()
	end
	locale.onChange(refreshHitCards)
	local function notify(target, bodyPart, damage, remaining, preview)
		if unloaded then return end
		local name, part = clean(target, 24), clean(bodyPart, 16)
		if name == "" or part == "" or not validNumber(damage) or not validNumber(remaining) then return end
		if extras then extras.hit() end
		if not hitEnabled and not preview then return end
		local hit = {name = name, part = part, preview = preview, amount = tostring(math.round(damage)),
			remaining = tostring(math.round(remaining)), age = 0}
		formatHit(hit)
		local width, rich = hit.width, hit.rich
		local box = frame(screen,0,0,width,hitHeight)
		box.AnchorPoint = Vector2.new(0.5,0)
		local card = utility.newObject("CanvasGroup", {
			BorderSizePixel = 0, BackgroundTransparency = 1, GroupTransparency = uiFx.animated and 1 or 0,
			Size = UDim2.fromScale(1,1), Parent = box,
		})
		local surface = frame(card,1,1,0,0)
		surface.Size = UDim2.new(1,-2,1,-2)
		uiFx.surface(surface,0.93)
		local icon = {}
		for i = 0,3 do
			local angle = math.rad(45 + i*90)
			local segment = rule(card,15+math.cos(angle)*5,12+math.sin(angle)*5,5,2,accent)
			segment.AnchorPoint = Vector2.new(0.5,0.5)
			segment.Rotation = 45 + i*90
			table.insert(icon,segment)
		end
		rule(card,28,6,1,12,white,0.8)
		local caption = text(card,rich,36,0,0,hitHeight-2,15,bold,white)
		caption.Size = UDim2.new(1,-48,1,-2)
		caption.RichText = true
		caption.TextStrokeTransparency = 0.62
		local timer = rule(card,5,hitHeight-3,width-10,1,accent,0.18)
		hit.card, hit.icon, hit.timer = card, icon, timer
		local scale = utility.newObject("UIScale", {Parent = box})
		if #hits == 4 then table.remove(hits, 1).box:Destroy() end
		hit.box, hit.label, hit.scale = box, caption, scale
		table.insert(hits, hit)
		layoutHud()
	end
	listen(hitEvent.Event, function(target, bodyPart, damage, remaining)
		notify(target, bodyPart, damage, remaining, false)
	end)

	local function animateHits(dt)
		local removed = false
		for i = #hits, 1, -1 do
			local hit = hits[i]
			hit.age += dt
			if hit.age >= hitLife then
				hit.box:Destroy()
				table.remove(hits,i)
				removed = true
			else
				local enter = uiFx.remainder(hit.age)
				local exit = uiFx.animated and math.clamp((hit.age-hitLife+0.29)/0.29,0,1) or 0
				local lift = 0
				if hit.lift then
					hit.shiftAge += dt
					lift = hit.lift * uiFx.remainder(hit.shiftAge)
					if lift == 0 then hit.lift = nil end
				end
				local fade = math.max(enter,exit*exit)
				local offsetX = math.round((hit.side or -1)*(24*enter+14*exit*exit))
				local y = math.round(lift)
				if hit.x ~= offsetX or hit.y ~= y then
					hit.x,hit.y = offsetX,y
					hit.card.Position = UDim2.fromOffset(offsetX,y)
				end
				if hit.fade ~= fade then
					hit.card.GroupTransparency = fade
					hit.fade = fade
				end
				local width = math.round((hit.width-10)*(1-hit.age/hitLife))
				if hit.remainingWidth ~= width then
					hit.timer.Size = UDim2.fromOffset(width,1)
					hit.remainingWidth = width
				end
			end
		end
		if removed then layoutHud() end
	end

	
	local sampleTime, sampleFrames = 0, 0
	listen(runService.RenderStepped, function(dt)
		if unloaded then return end
		uiFx.step(dt)
		if #hits > 0 then animateHits(dt) end
		if not showMark or dt <= 0 then return end
		sampleTime += dt
		sampleFrames += 1
		if sampleTime >= 0.25 then
			local rate = math.round(sampleFrames / sampleTime)
			fps.Text = tostring(rate)
			sampleTime, sampleFrames = 0, 0
			updateStats()
		end
	end)

	local gear = window:getTab(5)
	local resetPositions = button(look.content, "Reset HUD positions", 14, 155, 223)
	resetPositions.Activated:Connect(function() if utility.menuMoved then return end 
		finishDrag()
		watermark.position, notices.position = nil, nil
		layoutHud()
	end)
	local hitPanel = gear:newSection({name = "Hit notify", is_changeable = false, scale = 0.23})
	hitPanel.frame.Position = UDim2.new(0.5, 9, 0, 205)
	local hitToggle = button(hitPanel.content, "Hit notifications", 14, 17, 222)
	local preview = button(hitPanel.content, "Preview hit", 14, 49, 222)
	function api.preview()
		notify("Preview", "head", 114, 0, true)
	end
	preview.Activated:Connect(function() if utility.menuMoved then return end  api.preview() end)

	local function updateHitToggle()
		hitToggle.Text = locale.text(hitEnabled and "Hit notifications   [on]" or "Hit notifications   [off]")
		hitToggle.TextColor3 = hitEnabled and accent or ink
	end
	function api.logsEnabled() return hitEnabled end
	function api.setLogs(value)
		hitEnabled = value
		if not hitEnabled then clearHits() end
		updateHitToggle()
		layoutHud()
		if extras then extras.syncLogs() end
	end
	hitToggle.Activated:Connect(function() if utility.menuMoved then return end  api.setLogs(not hitEnabled) end)
	local function copyPosition(pos)
		if type(pos) ~= "table" then return nil end
		if not validNumber(pos.x) or not validNumber(pos.y) or pos.x > 1 or pos.y > 1 then return nil end
		return {x = pos.x, y = pos.y}
	end
	function api.snapshot()
		return {
			notifications = hitEnabled,
			watermarkPosition = copyPosition(watermark.position),
			hitPosition = copyPosition(notices.position),
		}
	end
	function api.restore(saved)
		finishDrag()
		local data = type(saved) == "table" and saved or {}
		hitEnabled = data.notifications ~= false
		watermark.position = copyPosition(data.watermarkPosition)
		notices.position = copyPosition(data.hitPosition)
		clearHits()
	end
	function api.refresh()
		hint.TextColor3 = accent
		watermark.outline.Color = accent
		notices.outline.Color = accent
		local bright = accent:Lerp(white,0.22)
		ping.TextColor3, fps.TextColor3 = bright, bright
		for _,bar in ipairs(signalBars) do bar.BackgroundColor3 = accent end
		refreshHitCards()
		if showMark and not mark.Visible then
			sampleTime, sampleFrames = 0, 0
			fps.Text = "--"
		end
		mark.Visible = showMark
		if showMark then updateStats() end
		layoutHud()
		updateHitToggle()
	end
	function api.destroy()
		finishDrag()
		for _, connection in ipairs(connections) do connection:Disconnect() end
		table.clear(connections)
		clearHits()
		screen:Destroy()
	end
	return api
end
hud = createHud()


local function createPanels()
	local api, connections, refreshers, saved = {}, {}, {}, {}
	local new = utility.newObject
	local run = game:GetService("RunService")
	local studio = run:IsStudio()
	local lighting = game:GetService("Lighting")
	local world = game:GetService("Workspace")
	local player = game:GetService("Players").LocalPlayer
	local screen = window.frame.Parent
	local dark = Color3.fromRGB(15,15,15)
	local gray = Color3.fromRGB(54,54,54)
	local function listen(signal, fn)
		table.insert(connections, signal:Connect(fn))
	end
	local function onPaint(fn)
		table.insert(refreshers, fn)
		fn()
	end
	local function drawRect(parent,x,y,w,h,color)
		return new("Frame", {BorderSizePixel=0, BackgroundColor3=color,
			Position=UDim2.fromOffset(x,y), Size=UDim2.fromOffset(w,h), Parent=parent})
	end
	local function center(parent,text,x,y,w)
		local line = label(parent,text,x,y,w)
		line.TextXAlignment = Enum.TextXAlignment.Center
		return line
	end
	local Panel = {}
	Panel.__index = Panel
	local function panel(index, title, right, y, height, movable)
		local item = window:getTab(index):newSection({
			name=title, body=true, scale=(height+9)/506, is_changeable=movable == true,
		})
		item.frame.Position = UDim2.new(right and 0.5 or 0, right and 9 or 0, 0, y)
		local body = new("ScrollingFrame", {
			BackgroundTransparency=1, BorderSizePixel=0, Active=true,
			Position=UDim2.fromOffset(5,14), Size=UDim2.new(1,-10,1,-20),
			ScrollingDirection=Enum.ScrollingDirection.Y, ScrollBarThickness=3,
			CanvasSize=UDim2.fromOffset(0,0), ScrollBarImageColor3=dim,
			ClipsDescendants=true, Parent=item.content,
		})
		return setmetatable({body=body,y=0,frame=item.frame,tab=index,title=title},Panel)
	end
	function Panel:space(h)
		local start = self.y
		self.y += h
		self.body.CanvasSize = UDim2.fromOffset(0,self.y+2)
		return start
	end
	function Panel:note(text, height)
		local line = label(self.body,text,8,self:space(height),221)
		line.Size = UDim2.fromOffset(221,height-3)
		line.TextColor3 = dim
		line.TextWrapped = true
		line.TextYAlignment = Enum.TextYAlignment.Top
		return line
	end
	function Panel:action(text,fn)
		local b = button(self.body,text,8,self:space(29),222)
		b.Activated:Connect(function(...) if not utility.menuMoved then fn(...) end end)
		return b
	end

	local function field(initial,id,valid)
		local f = {value=initial, initial=initial, valid=valid}
		if id then saved[id] = f end
		function f:set(v)
			if valid(v) and v ~= self.value then
				self.value = v
				widgetRevision += 1
				self.paint()
				if self.changed then self.changed(v) end
			end
		end
		return f
	end
	
	local function preferenceId(tab: number, kind: string, text: string, id: (string | false)?): string?
		if id == false then return nil end
		if id then return id end
		return "ui." .. tab .. "." .. kind .. "." .. text
	end
	local function isHex(v)
		return type(v)=="string" and v:match("^%x%x%x%x%x%x$") ~= nil
	end
	
	local function createColorPicker()
		local white,black = Color3.new(1,1,1),Color3.new(0,0,0)
		local sheet = new("TextButton",{
			Active=true,Text="",AutoButtonColor=false,BackgroundColor3=black,
			BackgroundTransparency=0.76,Visible=false,Size=UDim2.fromScale(1,1),ZIndex=40,Parent=screen,
		})
		local card = new("Frame",{
			Active=true,Visible=false,Size=UDim2.fromOffset(272,296),ZIndex=41,
			AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),
			BackgroundColor3=Color3.fromRGB(23,23,23),BorderColor3=black,Parent=screen,
		})
		card.Name="ColorPicker"
		local scale = new("UIScale",{Parent=card})
		local function fit()
			local size=screen.AbsoluteSize
			scale.Scale=math.max(0.02,math.min(math.max(1,window.zoom.Scale),(size.X-12)/272,(size.Y-12)/296))
		end
		local function rect(parent,x,y,w,h,c,z)
			local obj=drawRect(parent,x,y,w,h,c)
			obj.ZIndex=z
			return obj
		end
		local function pad(x,y,w,h)
			return new("TextButton",{Text="",BackgroundTransparency=1,AutoButtonColor=false,
				Position=UDim2.fromOffset(x,y),Size=UDim2.fromOffset(w,h),ZIndex=48,Parent=card})
		end
		local header=rect(card,0,0,272,2,accent,42)
		local title=label(card,"Color picker",14,11,166)
		title.Font=Enum.Font.SourceSansBold
		title.TextSize=16
		title.ZIndex=42
		local before=rect(card,190,12,34,15,white,42)
		local after=rect(card,224,12,34,15,white,42)
		local area=rect(card,14,40,210,136,white,42)
		local pale=rect(area,0,0,210,136,white,43)
		new("UIGradient",{Transparency=NumberSequence.new(0,1),Parent=pale})
		local shade=rect(area,0,0,210,136,black,44)
		new("UIGradient",{Rotation=90,Transparency=NumberSequence.new(1,0),Parent=shade})
		local spectrum=rect(card,234,40,24,136,white,42)
		local points={}
		for i=0,6 do
			table.insert(points,ColorSequenceKeypoint.new(i/6,Color3.fromHSV(i/6,1,1)))
		end
		new("UIGradient",{Rotation=90,Color=ColorSequence.new(points),Parent=spectrum})
		local cursor=rect(area,0,0,10,10,white,46)
		cursor.AnchorPoint=Vector2.new(0.5,0.5)
		cursor.BackgroundTransparency=1
		new("UICorner",{CornerRadius=UDim.new(1,0),Parent=cursor})
		new("UIStroke",{Thickness=2,Color=white,Parent=cursor})
		local rim=rect(cursor,1,1,8,8,black,47)
		rim.BackgroundTransparency=1
		new("UICorner",{CornerRadius=UDim.new(1,0),Parent=rim})
		new("UIStroke",{Thickness=1,Color=black,Parent=rim})
		local tickBar=rect(spectrum,0,0,28,3,white,46)
		tickBar.AnchorPoint=Vector2.new(0.5,0.5)
		tickBar.BorderColor3=black
		tickBar.BorderSizePixel=1
		local input=new("TextBox",{
			ClearTextOnFocus=false,MultiLine=false,Text="",Font=Enum.Font.Code,TextSize=15,
			BackgroundColor3=dark,TextColor3=ink,BorderColor3=black,ZIndex=43,
			Position=UDim2.fromOffset(14,221),Size=UDim2.fromOffset(116,24),Parent=card,
		})
		local reset=button(card,"Default color",142,222,116)
		local cancel=button(card,"Cancel",14,260,116)
		local accept=button(card,"Apply",142,260,116)
		reset.ZIndex,cancel.ZIndex,accept.ZIndex=43,43,43
		local active,previous,drag,held
		local h,s,v=0,0,1
		local picker={}
		local function update(exact)
			local color=exact and Color3.fromHex(exact) or Color3.fromHSV(h,s,v)
			local hex=exact or color:ToHex():upper()
			area.BackgroundColor3=Color3.fromHSV(h,1,1)
			cursor.Position=UDim2.fromScale(s,1-v)
			tickBar.Position=UDim2.fromScale(0.5,h)
			after.BackgroundColor3=color
			input.Text="#"..hex
			active:set(hex)
		end
		local function choose(hex)
			local hue,sat,val=Color3.fromHex(hex):ToHSV()
			if sat>0 then h=hue end
			s,v=sat,val
			update(hex)
		end
		local function readHex()
			local hex=input.Text:match("^%s*#?(%x%x%x%x%x%x)%s*$")
			if hex then choose(hex:upper()) else input.Text="#"..active.value end
		end
		function picker.isOpen() return active~=nil end
		function picker.close(keep)
			if not active then return end
			if keep and input:IsFocused() then readHex() end
			local f,old=active,previous
			active,previous,drag,held=nil,nil,nil,nil
			if input:IsFocused() then input:ReleaseFocus() end
			sheet.Visible,card.Visible=false,false
			if not keep and not unloaded then f:set(old) end
		end
		function picker.open(f)
			if unloaded or not menuOpen then return end
			picker.close(false)
			active,previous=f,f.value
			header.BackgroundColor3,accept.TextColor3=accent,accent
			before.BackgroundColor3=Color3.fromHex(previous)
			h=0
			choose(previous)
			fit()
			sheet.Visible,card.Visible=true,true
		end
		local function move(position)
			if not drag or not active then return end
			local a,b=drag.AbsolutePosition,drag.AbsoluteSize
			local y=math.clamp((position.Y-a.Y)/math.max(1,b.Y),0,1)
			if drag==spectrum then
				h=y
				if s==0 or v==0 then s,v=0.85,1 end
			else
				s=math.clamp((position.X-a.X)/math.max(1,b.X),0,1)
				v=1-y
			end
			update()
		end
		local function attach(hit,target)
			hit.InputBegan:Connect(function(event)
				local kind=event.UserInputType
				if not active or held or (kind~=Enum.UserInputType.Touch and kind~=Enum.UserInputType.MouseButton1) then return end
				if input:IsFocused() then input:ReleaseFocus() end
				held,drag=event,target
				move(event.Position)
			end)
		end
		attach(pad(14,40,210,136),area)
		attach(pad(234,40,24,136),spectrum)
		listen(uis.InputChanged,function(event)
			if not held then return end
			if held.UserInputType==Enum.UserInputType.Touch then
				if event==held then move(event.Position) end
			elseif event.UserInputType==Enum.UserInputType.MouseMovement then
				move(event.Position)
			end
		end)
		listen(uis.InputEnded,function(event)
			if held and (held==event or (held.UserInputType==Enum.UserInputType.MouseButton1 and event.UserInputType==held.UserInputType)) then
				held,drag=nil,nil
			end
		end)
		listen(screen:GetPropertyChangedSignal("AbsoluteSize"),function() if active then fit() end end)
		input.Focused:Connect(function() input.BorderColor3=accent end)
		input.FocusLost:Connect(function(enter)
			input.BorderColor3=black
			if not active then return end
			readHex()
			if enter then picker.close(true) end
		end)
		local samples={"FFFFFF","161616","A5CB48","FFCD50","FF8A49","FF585E","FF4BAA","B392FF","558FFF","52E9D1"}
		for i,hex in ipairs(samples) do
			local value=hex
			local b=pad(14+(i-1)*25,188,19,21)
			b.BackgroundTransparency=0
			b.BackgroundColor3=Color3.fromHex(value)
			b.BorderSizePixel=1
			b.BorderColor3=black
			b.MouseEnter:Connect(function() b.BorderColor3=white end)
			b.MouseLeave:Connect(function() b.BorderColor3=black end)
			b.Activated:Connect(function() if utility.menuMoved then return end  if active then choose(value) end end)
		end
		pad(190,12,34,15).Activated:Connect(function() if utility.menuMoved then return end  if active then choose(previous) end end)
		reset.Activated:Connect(function() if utility.menuMoved then return end  if active then choose(active.initial) end end)
		cancel.Activated:Connect(function() if utility.menuMoved then return end  picker.close(false) end)
		accept.Activated:Connect(function() if utility.menuMoved then return end  picker.close(true) end)
		sheet.Activated:Connect(function() if utility.menuMoved then return end  picker.close(false) end)
		return picker
	end
	local picker=createColorPicker()
	local function colorBox(parent,x,y,initial,id)
		local f=field(initial,id,isHex)
		local tap=new("TextButton",{
			AutoButtonColor=false,Text="",BackgroundColor3=dark,BorderColor3=Color3.new(0,0,0),
			Position=UDim2.fromOffset(x,y),Size=UDim2.fromOffset(74,19),Parent=parent,
		})
		local chip=drawRect(tap,2,2,19,15,dark)
		local value=label(tap,"",23,1,49)
		value.TextXAlignment=Enum.TextXAlignment.Center
		value.Font=Enum.Font.Code
		value.TextSize=13
		function f.paint()
			value.Text=f.value
			chip.BackgroundColor3=Color3.fromHex(f.value)
		end
		tap.MouseEnter:Connect(function() tap.BorderColor3=accent end)
		tap.MouseLeave:Connect(function() tap.BorderColor3=Color3.new(0,0,0) end)
		tap.Activated:Connect(function() if utility.menuMoved then return end  picker.open(f) end)
		f.paint()
		return f
	end
	function Panel:check(text, initial, id, hex)
		local y = self:space(24)
		local f = field(initial == true,preferenceId(self.tab,"check",text,id),function(v) return type(v)=="boolean" end)
		local b = new("TextButton", {BackgroundTransparency=1,Text="",
			Position=UDim2.fromOffset(8,y), Size=UDim2.fromOffset(hex and 142 or 221,21),Parent=self.body})
		local dot = drawRect(b,0,5,9,9,gray)
		dot.BorderSizePixel = 1
		dot.BorderColor3 = Color3.new(0,0,0)
		bevel(dot,255,155)
		local caption = label(b,text,17,1,hex and 124 or 202)
		if hex then f.color = colorBox(self.body,156,y+1,hex,id and id.."Color" or ("visual."..self.tab.."."..text)) end
		function f.paint()
			local paused = f.value and f.paused
			dot.BackgroundColor3 = paused and dim or (f.value and accent or gray)
			caption.TextColor3 = paused and dim or (f.value and Color3.new(1,1,1) or ink)
		end
		f.button,f.caption,f.title=b,caption,text
		SkeetWidgets[#SkeetWidgets+1]={kind="check",tab=self.tab,panel=self.title,text=text,field=f}
		if hex then SkeetWidgets[#SkeetWidgets+1]={kind="color",tab=self.tab,panel=self.title,text=text,field=f.color} end
		onPaint(f.paint)
		b.Activated:Connect(function() if utility.menuMoved then return end  f:set(not f.value) end)
		return f
	end
	function Panel:swatch(text,key)
		local y = self:space(21)
		label(self.body,text,25,y+1,125)
		local color = colorBox(self.body,156,y,visual[key],"visual."..key)
		SkeetWidgets[#SkeetWidgets+1]={kind="color",tab=self.tab,panel=self.title,text=text,field=color}
	end
	function Panel:range(text,lo,hi,initial,step,unit,id)
		local y = self:space(38)
		local f = field(initial,preferenceId(self.tab,"range",text,id),function(v)
			if type(v)~="number" or not (v>=lo and v<=hi) then return false end
			local n = (v-lo)/step
			return math.abs(n-math.round(n))<0.00001
		end)
		local format = step >= 1 and "%.0f" or step >= 0.1 and "%.1f" or "%.2f"
		label(self.body,text,25,y,144)
		local value = label(self.body,"",165,y,64)
		value.TextXAlignment = Enum.TextXAlignment.Right
		local hit = new("TextButton", {Text="",BackgroundTransparency=1,
			Size=UDim2.fromOffset(204,20), Position=UDim2.fromOffset(25,y+15),Parent=self.body})
		local bar = drawRect(hit,0,6,204,7,gray)
		bar.BorderSizePixel = 1
		bar.BorderColor3 = Color3.new(0,0,0)
		local fill = drawRect(bar,0,0,0,7,accent)
		bevel(bar,188,255)
		bevel(fill,255,170)
		function f.paint()
			value.Text = string.format(format,f.value)..locale.text(unit or "")
			fill.Size = UDim2.fromScale((f.value-lo)/(hi-lo),1)
			fill.BackgroundColor3 = accent
		end
		onPaint(f.paint)
		hit.InputBegan:Connect(function(input)
			local touch = input.UserInputType == Enum.UserInputType.Touch
			if unloaded or not menuOpen or (not touch and input.UserInputType~=Enum.UserInputType.MouseButton1) then return end
			utility.is_dragging_blocked = true
			repeat
				local x = touch and input.Position.X or uis:GetMouseLocation().X
				local t = math.clamp((x-bar.AbsolutePosition.X)/math.max(bar.AbsoluteSize.X,1),0,1)
				f:set(math.clamp(lo+math.round(t*(hi-lo)/step)*step,lo,hi))
				task.wait()
			until unloaded or not menuOpen or input.UserInputState==Enum.UserInputState.End
				or input.UserInputState==Enum.UserInputState.Cancel or (not touch and not canDrag())
			utility.is_dragging_blocked = false
		end)
		SkeetWidgets[#SkeetWidgets+1]={kind="range",tab=self.tab,panel=self.title,text=text,field=f}
		return f
	end
	function Panel:choice(text,items,initial,id,inline)
		local f = field(initial or items[1],preferenceId(self.tab,"choice",text,id),function(v) return table.find(items,v)~=nil end)
		local x,y
		if inline then
			inline.button.Size = UDim2.fromOffset(76,21)
			inline.caption.Size = UDim2.fromOffset(59,17)
			x,y = 89,inline.button.Position.Y.Offset + 1
		else
			local top = self:space(45)
			label(self.body,text,25,top,190).TextColor3 = dim
			x,y = 25,top+17
		end
		local left = button(self.body,"<",x,y,21)
		local nextItem = button(self.body,"",x+24,y,205-x)
		function f.paint() nextItem.Text = locale.text(f.value).."   >" end
		local function step(delta)
			local index = table.find(items,f.value)
			f:set(items[(index-1+delta)%#items+1])
		end
		left.Activated:Connect(function() if utility.menuMoved then return end  step(-1) end)
		nextItem.Activated:Connect(function() if utility.menuMoved then return end  step(1) end)
		SkeetWidgets[#SkeetWidgets+1]={kind="choice",tab=self.tab,panel=self.title,text=text,field=f}
		onPaint(f.paint)
		return f
	end
	
	local modeNames = {"Always on", "On hotkey", "Toggle", "Off hotkey"}
	local function validMode(value)
		return table.find(modeNames,value)~=nil
	end
	local short = {
		None="-", MouseButton1="m1", MouseButton2="m2", MouseButton3="m3",
		LeftAlt="lalt", RightAlt="ralt", LeftControl="lctrl", RightControl="rctrl",
		RightShift="rshift", LeftShift="lshift", Insert="ins", PageUp="pgup", PageDown="pgdn",
		Home="home", End="end", Tab="tab", Space="space", Return="enter", CapsLock="caps",
		Minus="minus", Equals="=", Comma=",", Period=".", Slash="/", Semicolon=";",
		LeftBracket="[", RightBracket="]", BackSlash="\\", Backquote="~", Quote="'",
	}
	for i,name in ipairs({"Zero","One","Two","Three","Four","Five","Six","Seven","Eight","Nine"}) do
		short[name]=tostring(i-1)
		short["Keypad"..(i-1)]="num"..(i-1)
	end
	local function validKey(v)
		return type(v)=="string" and (short[v]~=nil or v:match("^[A-Z]$")~=nil
			or v:match("^F[1-9]$")~=nil or v:match("^F1[012]$")~=nil)
	end
	function api.validMenuKey(v)
		return validKey(v) and v~="None" and not v:match("^MouseButton")
	end
	local function keyText(name)
		return "["..(short[name] or string.lower(name)).."]"
	end
	local function keyName(input)
		local kind=input.UserInputType
		if kind==Enum.UserInputType.Keyboard then return input.KeyCode.Name end
		if kind==Enum.UserInputType.MouseButton1 or kind==Enum.UserInputType.MouseButton2 or kind==Enum.UserInputType.MouseButton3 then
			return kind.Name
		end
		return nil
	end
	local bindings = {}
	local capture,selected,captureHint
	local shield = new("TextButton",{
		Text="", Active=true, AutoButtonColor=false, BackgroundTransparency=1, Visible=false,
		Size=UDim2.fromScale(1,1), ZIndex=30, Parent=screen,
	})
	local popup = drawRect(screen,0,0,134,94,Color3.fromRGB(25,25,25))
	popup.Name="BindModes"
	popup.BorderSizePixel=1
	popup.BorderColor3=Color3.new(0,0,0)
	popup.ZIndex=31
	popup.Active=true
	popup.Visible=false
	local popScale=new("UIScale",{Parent=popup})
	local options={}
	local function dismiss()
		local old=capture or selected
		capture,selected,captureHint=nil,nil,nil
		popup.Visible=false
		shield.Visible=false
		if old then old.paint() end
	end
	function api.dismiss()
		picker.close(false)
		if api.particlePage then api.particlePage(false) end
		dismiss()
	end
	shield.Activated:Connect(function() if utility.menuMoved then return end  if selected then dismiss() end end)
	shield.MouseButton2Click:Connect(function() if selected then dismiss() end end)
	local function startCapture(item)
		if unloaded or not menuOpen then return end
		dismiss()
		capture=item
		shield.Visible=true
		item.paint()
	end
	local menuBind={}
	function menuBind.paint()
		keyButton.Text=capture==menuBind and locale.text(captureHint or "[...]") or keyText(menuKey)
		keyButton.TextColor3=capture==menuBind and ink or accent
	end
	keyButton.Activated:Connect(function() if utility.menuMoved then return end  startCapture(menuBind) end)
	onPaint(menuBind.paint)
	local function showModes(item)
		if unloaded or not menuOpen then return end
		dismiss()
		selected=item
		local box=item.box
		local scale=math.max(0.01,window.zoom.Scale)
		local size=screen.AbsoluteSize
		local x=window.frame.Position.X.Offset+box.AbsolutePosition.X-window.frame.AbsolutePosition.X
		local y=window.frame.Position.Y.Offset+box.AbsolutePosition.Y-window.frame.AbsolutePosition.Y
		local w,h=134*scale,94*scale
		x+=box.AbsoluteSize.X-w
		if y+box.AbsoluteSize.Y+h+3 > size.Y then y-=h+2 else y+=box.AbsoluteSize.Y+2 end
		popScale.Scale=scale
		popup.Position=UDim2.fromOffset(math.clamp(x,1,math.max(1,size.X-w-1)),math.clamp(y,1,math.max(1,size.Y-h-1)))
		for mode,row in pairs(options) do
			row.TextColor3=item.mode.value==mode and accent or ink
			row.BackgroundColor3=popup.BackgroundColor3
		end
		shield.Visible=true
		popup.Visible=true
		item.paint()
	end
	for i,mode in ipairs(modeNames) do
		local row=new("TextButton",{
			AutoButtonColor=false,BackgroundColor3=popup.BackgroundColor3,BorderSizePixel=0,
			Position=UDim2.fromOffset(3,3+(i-1)*22),Size=UDim2.fromOffset(128,22),
			Text="",TextSize=14,Font=Enum.Font.SourceSans,TextColor3=ink,
			TextXAlignment=Enum.TextXAlignment.Left,ZIndex=32,Parent=popup,
		})
		locale.bind(row,mode)
		new("UIPadding",{PaddingLeft=UDim.new(0,8),Parent=row})
		options[mode]=row
		row.MouseEnter:Connect(function() row.BackgroundColor3=gray end)
		row.MouseLeave:Connect(function() row.BackgroundColor3=popup.BackgroundColor3 end)
		row.Activated:Connect(function() if utility.menuMoved then return end 
			local item=selected
			dismiss()
			if item then item.mode:set(mode) end
		end)
	end
	function Panel:binding(control,initial,id,mode,preview)
		local key=field(initial,id,validKey)
		local policy=field(mode,id.."Mode",validMode)
		local item={id=id,key=key,mode=policy,control=control,title=control.title,
			preview=preview==true,held=false,latched=false,active=false}
		local y=control.button.Position.Y.Offset
		control.button.Size=UDim2.fromOffset(151,21)
		control.caption.Size=UDim2.fromOffset(134,17)
		local box=new("TextButton",{
			BackgroundTransparency=1,Text="",TextSize=13,Font=Enum.Font.Code,AutoButtonColor=false,
			TextXAlignment=Enum.TextXAlignment.Right,TextColor3=dim,
			Position=UDim2.fromOffset(160,y),Size=UDim2.fromOffset(70,21),Parent=self.body,
		})
		box.Name="Bind_"..id
		item.box=box
		local hover=false
		function item.paint()
			if capture==item then
				box.Text=locale.text(captureHint or "[...]")
			elseif policy.value=="Always on" then
				box.Text=locale.text("[always]")
			else
				box.Text=keyText(key.value)
			end
			box.TextColor3=(item.active or selected==item or capture==item) and accent or (hover and ink or dim)
		end
		key.paint=item.paint
		policy.paint=item.paint
		box.MouseEnter:Connect(function()
			hover=true
			item.paint()
		end)
		box.MouseLeave:Connect(function()
			hover=false
			item.paint()
		end)
		box.Activated:Connect(function() if utility.menuMoved then return end  startCapture(item) end)
		box.MouseButton2Click:Connect(function() showModes(item) end)
		table.insert(bindings,item)
		SkeetWidgets[#SkeetWidgets+1]={kind="binding",tab=self.tab,panel=self.title,text=item.title,field=key,item=item}
		onPaint(item.paint)
		return item
	end
	local function assign(name)
		local item=capture
		if not item then return end
		if name=="Escape" then
			dismiss()
			return
		end
		local clear=name=="Backspace" or name=="Delete"
		if item==menuBind then
			if clear then
				dismiss()
				return
			end
			if not api.validMenuKey(name) then
				captureHint="[keyboard only]"
				item.paint()
				return
			end
			for _,other in ipairs(bindings) do
				if other.key.value==name then
					captureHint="[key in use]"
					item.paint()
					return
				end
			end
			menuKey=name
			dismiss()
			api.refresh()
			return
		end
		if clear then name="None" end
		if not validKey(name) or name==menuKey then
			captureHint=name==menuKey and "[menu]" or "[?]"
			item.paint()
			return
		end
		dismiss()
		
		if name~="None" then
			for _,other in ipairs(bindings) do
				if other~=item and other.preview==item.preview and other.key.value==name then
					other.key:set(item.key.value)
					break
				end
			end
		end
		item.key:set(name)
	end



	
	local spinPreview
	do
		local silent = panel(1,"Silent Aim",false,0,219)
		silent:binding(silent:check("Silent Aim"),"None","silentKey","On hotkey",true)
		silent:note("This sample only changes the menu. It does not direct shots.",46)
		local go = silent:action("Aimbot settings    >   03",function() window:_setActiveTab(3) end)
		onPaint(function() go.TextColor3=accent end)
		local guns = panel(1,"Gun Mods",true,0,254)
		guns:check("No Recoil")
		guns:check("ForceShoot")
		guns:check("No Spread")
		guns:check("No Gun Effects")
		guns:check("Rapid Fire")
		guns:range("Rapid Fire Speed",1,10,3,0.1,"x")
		guns:check("Full Auto")
		local melee = panel(1,"Melee Mods",true,270,198)
		melee:check("Melee Mods")
		melee:range("Swing Speed",1,10,3,0.1,"x")
		melee:range("Swing Range",2,20,5,0.5)

		local aa = panel(2,"Anti-Aim",false,0,265)
		local spin = aa:check("Spinbot")
		aa:binding(aa:check("Local Head Rappery"),"N","headKey","Toggle",true)
		local rate = aa:range("Spinbot Speed",1,200,50,1)
		aa:binding(aa:check("Underground AA"),"X","undergroundKey","Toggle",true)
		local dial = panel(2,"Rotation sample",true,0,265)
		local box = drawRect(dial.body,9,dial:space(174),220,166,dark)
		local ring = drawRect(box,46,19,128,128,dark)
		new("UICorner",{CornerRadius=UDim.new(1,0),Parent=ring})
		new("UIStroke",{Thickness=1,Color=gray,Parent=ring})
		local needle = drawRect(ring,0,0,128,128,dark)
		needle.BackgroundTransparency=1
		local arm = drawRect(needle,63,5,2,59,accent)
		local pin = drawRect(needle,61,3,6,6,accent)
		local joint = drawRect(needle,60,60,8,8,ink)
		new("UICorner",{CornerRadius=UDim.new(1,0),Parent=joint})
		for i=0,11 do
			local a = i*math.pi/6
			drawRect(box,109+math.round(72*math.sin(a)),82-math.round(72*math.cos(a)),2,2,dim)
		end
		local state = center(dial.body,"",8,dial:space(20),222)
		function spinPreview(dt)
			if not menuOpen or window.active_tab~=2 then return end
			if spin.value then needle.Rotation=(needle.Rotation+rate.value*dt)%360 end
		end
		function spin.changed()
			state.Text=locale.text(spin.value and "Rotating sample" or "Enable Spinbot to rotate the dial")
			state.TextColor3=spin.value and accent or dim
		end
		onPaint(function()
			arm.BackgroundColor3=accent
			pin.BackgroundColor3=accent
			spin.changed()
		end)

		local aim = panel(3,"Aimbot",false,0,315,true)
		aim:binding(aim:check("Aimbot"),"None","aimKey","On hotkey",true)
		aim:range("Aimbot Speed",0.05,1,0.5,0.01)
		aim:range("Max Distance",100,2500,500,1)
		aim:choice("Aimbone",{"Head","Torso","HumanoidRootPart","Closest Bone"})
		aim:check("Team Check")
		aim:check("Visible Check")
		local draw = panel(3,"Aimbot Settings",true,0,480)
		local circle = draw:check("FOV Circle",false,nil,visual.fov)
		local filled = draw:check("FOV Filled",false,nil,visual.fovFill)
		local opacity = draw:range("FOV Fill Opacity",0,100,50,1,"%")
		local radius = draw:range("FOV Radius",30,750,120,1," px")
		local trace = draw:check("Snaplines",false,nil,visual.snap)
		local canvas = drawRect(draw.body,9,draw:space(215),220,205,dark)
		local disk = drawRect(canvas,0,0,0,0,dark)
		disk.AnchorPoint=Vector2.new(0.5,0.5)
		disk.Position=UDim2.fromScale(0.5,0.5)
		new("UICorner",{CornerRadius=UDim.new(1,0),Parent=disk})
		local outline = new("UIStroke",{Thickness=1,Parent=disk})
		local line = drawRect(canvas,109,102,2,103,dim)
		drawRect(canvas,104,102,13,1,ink)
		drawRect(canvas,110,96,1,13,ink)
		local function sample()
			local d = math.round(2*radius.value/8)
			disk.Visible=circle.value
			disk.Size=UDim2.fromOffset(d,d)
			outline.Color=Color3.fromHex(circle.color.value)
			disk.BackgroundColor3=Color3.fromHex(filled.color.value)
			disk.BackgroundTransparency=filled.value and (1-opacity.value/100) or 1
			line.Visible=trace.value
			line.BackgroundColor3=Color3.fromHex(trace.color.value)
		end
		for _,f in ipairs({circle,circle.color,filled,filled.color,opacity,radius,trace,trace.color}) do f.changed=sample end
		onPaint(sample)
		draw:note("Scale 1/8. Edit colors in hex.",20)

		local esp = panel(4,"Main Visuals",false,0,312)
		local playerMaster = esp:check("Master Switch",false,"espMaster")
		local playerLayers = {}
		for _,v in ipairs({
			{"Names",visual.name},{"Box",visual.box},{"Box Fill",visual.boxFill},
			{"Health Bar",visual.health},{"Health Text",visual.healthText},
			{"Distance",visual.distance},{"Weapon",visual.weapon},{"Tracers",visual.tracer},
		}) do
			table.insert(playerLayers, esp:check(v[1],false,nil,v[2]))
		end
		esp:check("Dynamic HP color",true,"dynamicHP")
		esp:choice("Tracer Origin",{"Bottom","Top","Mouse"})
		local limits = panel(4,"Visual Settings",false,324,180)
		limits:check("Visible Only ESP",false,"espVisibleOnly")
		limits:check("Distance Limit")
		limits:range("Max Distance Amount",100,5000,1000,1)
		limits:check("Admin List")
		limits:range("Chams opacity",0,100,64,1,"%","chamsOpacity")
		local items = panel(4,"World ESP",true,0,360)
		local resourceMaster = items:check("World ESP")
		local resourceLayers = {}
		for _,v in ipairs({{"Hemp",visual.hemp,300},{"Stone",visual.stone,450},{"Sulfur",visual.sulfur,400},{"Iron",visual.iron,500}}) do
			table.insert(resourceLayers, items:check(v[1],false,nil,v[2]))
			items:range(v[1].." Distance",100,1000,v[3],1)
		end
		items:check("Raid ESP",false,nil,visual.raid)
		items:range("Raid Lifetime",1,40,15,1," s")

		local chams=panel(4,"Player Chams",true,370,134)
		local chamsEnabled=chams:check("Enabled",false,"playerChams")
		chams:choice("Style",chamsStyles.player,"Classic","playerChamsStyle",chamsEnabled)
		chams:swatch("Visible fill","exposed")
		chams:swatch("Visible outline","exposedEdge")
		chams:swatch("Hidden fill","covered")
		chams:swatch("Hidden outline","coveredEdge")

		
		
		type DisplayChoice = {value: boolean, paused: boolean?, paint: () -> (),
			set: (DisplayChoice, boolean) -> (), changed: ((boolean) -> ())?}
		local function linkDisplay(master, choices: {DisplayChoice}, pausedText: string, defaultChoice: DisplayChoice?)
			local function hasSelection()
				for _, choice in ipairs(choices) do
					if choice.value then return true end
				end
				return false
			end
			local function paintGroup()
				local title = master.title
				if not master.value and hasSelection() then
					title = pausedText
				elseif master.value and not defaultChoice and not hasSelection() then
					title = "Select a resource"
				end
				locale.bind(master.caption, title)
				for _, choice in ipairs(choices) do
					choice.paused = not master.value
					choice.paint()
				end
			end
			local function syncGroup()
				if master.value and defaultChoice and not hasSelection() then
					defaultChoice:set(true)
				end
				paintGroup()
			end
			master.changed = syncGroup
			for _, choice in ipairs(choices) do
				choice.changed = function(enabled)
					if enabled then
						master:set(true)
					elseif not hasSelection() then
						master:set(false)
					end
					paintGroup()
				end
			end
			return syncGroup
		end
		table.insert(playerLayers, chamsEnabled)
		local syncPlayers = linkDisplay(playerMaster, playerLayers, "Players paused", playerLayers[1])
		local syncResources = linkDisplay(resourceMaster, resourceLayers, "Resources paused")
		function api.syncDisplay()
			syncPlayers()
			syncResources()
		end

		local mov = panel(7,"Movement",true,0,293)
		mov:check("Always Shoot")
		mov:check("No Jump Cooldown")
		mov:check("Always Sprint")
		mov:range("Sprint Speed",0,37,27,0.01)
		mov:check("No Fall Damage")
		mov:check("Silent Walk")
		mov:check("Minicopter Fly")
		mov:range("Fly Speed",10,100,80,1)

		local model = panel(6,"Local Player",false,0,290)
		local materials = chamsStyles.materials
		model:check("Gun Chams",false,nil,visual.gun)
		model:check("Arm Chams",false,nil,visual.arms)
		model:choice("Gun Chams Material",materials,"Metal","gunFinish")
		model:choice("Arm Chams Material",materials,"SmoothPlastic","armFinish")
		model:check("Bullet Tracers",false,nil,visual.bullet)
		model:choice("Tracer Type",{"Double Helix","Electric","Electric + Glow","Fade","Pulsate","Red Lazer","Smoke","Warp","1","2","3"})
		model:check("Reload Indicator")
		local stateBar = drawRect(model.body,8,model:space(25)+2,222,21,dark)
		handReadout = label(stateBar,"",6,2,210)
		handReadout.RichText = true
		handReadout.Font = Enum.Font.Code
		handReadout.TextSize = 12
		handReadout.TextColor3 = dim
		local function initialReadout()
			handReadout.Text = locale.text("HANDS").."  "..locale.text("off").."     "..locale.text("WEAPON").."  "..locale.text("off")
		end
		initialReadout()
		locale.onChange(initialReadout)
	end

	
	local skyboxes = {
		["Blue Sky"] = { "591058823", "591059876", "591058104", "591057861", "591057625", "591059642" },
		["Vaporwave"] = { "1417494030", "1417494146", "1417494253", "1417494402", "1417494499", "1417494643" },
		["Redshift"] = { "401664839", "401664862", "401664960", "401664881", "401664901", "401664936" },
		["Blaze"] = { "150939022", "150939038", "150939047", "150939056", "150939063", "150939082" },
		["Among Us"] = { "5752463190", "5752463190", "5752463190", "5752463190", "5752463190", "5752463190" },
		["Dark Night"] = { "6285719338", "6285721078", "6285722964", "6285724682", "6285726335", "6285730635" },
		["Bright Pink"] = { "271042516", "271077243", "271042556", "271042310", "271042467", "271077958" },
		["Purple Sky"] = { "570557514", "570557775", "570557559", "570557620", "570557672", "570557727" },
		["Galaxy"] = { "15125283003", "15125281008", "15125277539", "15125279325", "15125274388", "15125275800" },
		["Pinky Sky"] = { "11427769401", "11427770685", "11427769401", "11427769401", "11427769401", "11427771954" },
	}

	local hit_sounds = {
		["Dink"]      = "rbxassetid://988593556",
		["TF2"]       = "rbxassetid://8255306220",
		["Gamesense"] = "rbxassetid://4817809188",
		["Rust"]      = "rbxassetid://1255040462",
		["Neverlose"] = "rbxassetid://8726881116",
		["Bubble"]    = "rbxassetid://198598793",
		["Quake"]     = "rbxassetid://1455817260",
		["Among-Us"]  = "rbxassetid://7227567562",
		["Ding"]      = "rbxassetid://2868331684",
		["Minecraft"] = "rbxassetid://6361963422",
		["Blackout"]  = "rbxassetid://3748776946",
		["Osu"]       = "rbxassetid://7151989073",
		["UWU"]       = "rbxassetid://8679659744",
	}

	local function names(t)
		local keys = {}
		for key in pairs(t) do table.insert(keys,key) end
		table.sort(keys)
		return keys
	end
	
	local function createWorldParticles()
		local gear=window:getTab(5).frame
		local main=panel(5,"World particles",true,404,100)
		local master=main:check("Enabled",true,"ambientEnabled")
		local summary=center(main.body,"",8,main:space(19),222)
		local open=main:action("Particle settings  >",function() api.particlePage(true) end)

		local shapes=panel(5,"Shapes and colors",false,0,504)
		local fieldPanel=panel(5,"Particle field",true,0,316)
		local actions=panel(5,"Particle controls",true,326,178)
		local pages={shapes.frame,fieldPanel.frame,actions.frame}
		local hidden={}
		local expanded=false
		for _,frame in ipairs(pages) do frame.Visible=false end
		function api.particlePage(show)
			if show==expanded then return end
			picker.close(false)
			expanded=show
			if show then
				for _,child in ipairs(gear:GetChildren()) do
					if child:IsA("GuiObject") and child.Visible and not table.find(pages,child) then
						table.insert(hidden,child)
						child.Visible=false
					end
				end
			else
				for _,child in ipairs(hidden) do
					if child.Parent==gear then child.Visible=true end
				end
				table.clear(hidden)
			end
			for _,frame in ipairs(pages) do frame.Visible=show end
		end
	local presets={
		{name="Aurora",colors={"A9F2B1","93CFFF","82E5EB","FFE997","FD9569","CEE5FF","A1E2FF"},
			counts={28,5,34,32,0,0,0},wind=1,speed=83},
		{name="Firelight",colors={"FF9658","FFBB72","FFBE75","FFEC91","FA6932","FFEBD2","FFBB88"},
			counts={10,0,12,30,48,0,0},wind=2,speed=110},
		{name="Snowfall",colors={"C9DDFF","B9CCFF","D9EEFC","FFEDB0","F2A888","E8F7FF","93BCFF"},
			counts={8,0,22,10,0,90,0},wind=-3,speed=72},
		{name="Storm",colors={"6996DC","ABACFF","87BEFF","70C4DF","FFA25A","D2EDFF","86BDED"},
			counts={0,10,22,0,0,0,72},wind=6,speed=106},
	}
		local groups={}
		local function layer(kind,name,id,hex,defaultOn,count,limit)
			local toggle=shapes:check(name,defaultOn,id,hex)
			local amount=shapes:range("Count",0,limit,count,1,"",id.."Count")
			table.insert(groups,{kind=kind,toggle=toggle,amount=amount,pool={},target=0})
		end
		layer("cube","3D cubes","ambientCubes","A5CB48",true,38,80)
		layer("arc","Electric arcs","ambientArcs","67CFFF",true,8,14)
		layer("ball","Spheres","ambientSpheres","F1F6FF",true,52,90)
		layer("fly","Fireflies","ambientFlies","FFE887",true,16,64)
		layer("ember","Embers","ambientEmbers","FF9856",true,20,56)
		layer("snow","Snowflakes","ambientSnow","DCF1FF",false,72,90)
		layer("rain","Rain","ambientRain","95C7F3",false,60,72)
		local glow=shapes:range("Glow",0,145,80,5,"%","ambientGlow")
		local radius=fieldPanel:range("Radius",60,600,240,10," studs","ambientRadius")
		local height=fieldPanel:range("Height",20,260,90,10," studs","ambientHeight")
		local size=fieldPanel:range("Particle size",40,200,100,5,"%","ambientScale")
		local speed=fieldPanel:range("Motion speed",10,250,100,5,"%","ambientSpeed")
		local wind=fieldPanel:range("Wind",-12,12,2,1,"","ambientWind")
		local trails=fieldPanel:check("Light trails",true,"ambientTrails")
		local mode=fieldPanel:choice("Placement",{"Wide area","Fixed in world"},"Wide area","ambientMode")
		local state=center(actions.body,"",8,actions:space(22),222)
		local fx={}
		function fx.isOpen() return expanded end
		local choices={}
		local y0=actions:space(64)
		local stripes={{1,2,4},{5,3,4},{6,3,4},{7,3,2}}
		for i,preset in ipairs(presets) do
			local index=i
			local x=8+((i-1)%2)*114
			local y=y0+math.floor((i-1)/2)*32
			local b=button(actions.body,preset.name,x,y,108)
			local strip=drawRect(actions.body,x,y+23,108,2,Color3.new(1,1,1))
			local swatches=stripes[i]
			new("UIGradient",{Parent=strip,Color=ColorSequence.new({
				ColorSequenceKeypoint.new(0,Color3.fromHex(preset.colors[swatches[1]])),
				ColorSequenceKeypoint.new(0.5,Color3.fromHex(preset.colors[swatches[2]])),
				ColorSequenceKeypoint.new(1,Color3.fromHex(preset.colors[swatches[3]])),
			})})
			choices[i]=b
			b.Activated:Connect(function() if utility.menuMoved then return end  fx.preset(index) end)
		end
		local actionY=actions:space(30)
		local toggleAll=button(actions.body,"",8,actionY,108)
		local resetAll=button(actions.body,"Reset",122,actionY,108)
		toggleAll.Activated:Connect(function() if utility.menuMoved then return end  master:set(not master.value) end)
		resetAll.Activated:Connect(function() if utility.menuMoved then return end  fx.reset() end)
		local back=actions:action("<  Back to settings",function() api.particlePage(false) end)
		local function paintChoices()
			for i,preset in ipairs(presets) do
				local match=wind.value==preset.wind and speed.value==preset.speed
				if match then
					for j,g in ipairs(groups) do
						local count=preset.counts[j]
						if g.toggle.value~=(count>0) or (count>0 and
							(g.amount.value~=count or g.toggle.color.value:upper()~=preset.colors[j])) then
							match=false
							break
						end
					end
				end
				choices[i].TextColor3=match and accent or ink
			end
		end
		speed.changed=paintChoices
		wind.changed=paintChoices
		local function describe()
			local n=0
			for _,g in ipairs(groups) do
				if g.toggle.value then n+=g.amount.value end
			end
			local status=string.format(locale.text("%d particles  /  %d studs"),master.value and n or 0,radius.value)
			summary.Text,state.Text=status,status
			summary.TextColor3=master.value and ink or dim
			state.TextColor3,open.TextColor3,back.TextColor3=accent,accent,accent
			toggleAll.Text=locale.text(master.value and "Pause" or "Resume")
			paintChoices()
		end
		onPaint(describe)

		local rng=Random.new()
		local function rand(lo,hi) return rng:NextNumber(lo,hi) end
		local function finite(v)
			return math.abs(v.X)<1e7 and math.abs(v.Y)<1e7 and math.abs(v.Z)<1e7
		end
		local up=Vector3.new(0,1,0)
		local white=Color3.new(1,1,1)
		local tau=2*math.pi
		local centerPoint,fixedPoint,lastEye,previousAngle
		local pending,running=0,false
		local function chooseCenter(eye)
			if mode.value=="Fixed in world" then
				fixedPoint=fixedPoint or eye
				return fixedPoint
			end
			
			local step=radius.value*0.35
			local rise=height.value*0.4
			return Vector3.new(math.round(eye.X/step)*step,math.round(eye.Y/rise)*rise,math.round(eye.Z/step)*step)
		end
		fieldPanel:action("Set center here",function()
			local camera=world.CurrentCamera
			if not camera then return end
			local eye=camera:GetRenderCFrame().Position
			if not finite(eye) then return end
			mode:set("Fixed in world")
			fixedPoint,centerPoint=eye,nil
		end)
		local function makePart(root,kind)
			local part=Instance.new("Part")
			part.Name="Ambient_"..kind
			part.Anchored=true
			part.CanCollide=false
			part.CanQuery=false
			part.CanTouch=false
			part.CastShadow=false
			part.Transparency=1
			part.Size=Vector3.new(0.08,0.08,0.08)
			part.Shape=(kind=="ball" or kind=="fly") and Enum.PartType.Ball or Enum.PartType.Block
			part.Material=(kind=="cube" or kind=="snow") and Enum.Material.SmoothPlastic or Enum.Material.Neon
			part.Parent=root
			return part
		end
		
		local function halo(p)
			local board=new("BillboardGui",{Name="Aura",AlwaysOnTop=false,Adornee=p.body,
				LightInfluence=0,Enabled=false,Size=UDim2.fromScale(1,1),Parent=p.body})
			p.aura,p.rings=board,{}
			for i=1,6 do
				local f=1-(i-1)*0.155
				local ring=new("Frame",{BackgroundTransparency=1,BorderSizePixel=0,
					Position=UDim2.fromScale(0.5,0.5),AnchorPoint=Vector2.new(0.5,0.5),
					Size=UDim2.fromScale(f,f),Parent=board})
				new("UICorner",{CornerRadius=UDim.new(0.5,0),Parent=ring})
				p.rings[i]=ring
			end
		end
		local function intensity(p,alpha)
			if not p.aura then return end
			local step=math.clamp(math.floor(alpha*glow.value*0.14+0.5),0,20)
			if p.step==step then return end
			p.step=step
			p.aura.Enabled=step>0
			if step>0 then
				for i,ring in ipairs(p.rings) do
					ring.BackgroundTransparency=1-(step/20)*(0.019+0.0045*i*i)
				end
			end
		end
		local function ribbon(p,k)
			p.a0=new("Attachment",{Parent=p.body})
			p.a1=new("Attachment",{Parent=p.body})
			local life=k=="rain" and 0.095 or (k=="fly" and 0.32 or 0.24)
			p.trail=new("Trail",{Name="Afterglow",Enabled=false,Attachment0=p.a0,Attachment1=p.a1,
				LightEmission=0.82,LightInfluence=0,FaceCamera=true,Lifetime=life,MinLength=0.018,
				MaxLength=2.8,WidthScale=NumberSequence.new(1,0),
				Transparency=NumberSequence.new({NumberSequenceKeypoint.new(0,0.24),
					NumberSequenceKeypoint.new(0.38,0.61),NumberSequenceKeypoint.new(1,1)}),
				Parent=p.body})
		end
		local function paint(g,p)
			if p.body then
				p.body.Color=(g.kind=="cube" or g.kind=="ball") and g.color or g.light
				if p.core then p.core.Color=g.light end
				if p.fins then for _,fin in ipairs(p.fins) do fin.Color=g.color end end
				if p.trail then p.trail.Color=ColorSequence.new(g.light,g.color) end
				if p.rings then
					for i,ring in ipairs(p.rings) do ring.BackgroundColor3=g.color:Lerp(g.light,i*0.07) end
				end
			else
				for i,part in ipairs(p.links) do part.Color=i>5 and g.color or g.light end
			end
		end
		local function recolor(g)
			g.color=Color3.fromHex(g.toggle.color.value)
			g.light=g.color:Lerp(white,g.kind=="arc" and 0.58 or 0.32)
			for _,p in ipairs(g.pool) do paint(g,p) end
		end
		local function make(g)
			local p={slot=#g.pool+1,visible=false}
			local k=g.kind
			if k=="arc" then
				p.links,p.offset,p.frames={},{},{}
				for i=1,7 do p.links[i]=makePart(g.root,k) end
			else
				p.body=makePart(g.root,k)
				if k=="cube" or k=="ball" then
					p.core=makePart(p.body,k)
					p.body.Material=Enum.Material.SmoothPlastic
					p.body.Reflectance=0.09
					p.core.Material=Enum.Material.Neon
				elseif k=="snow" then
					p.fins={makePart(p.body,k),makePart(p.body,k)}
				end
				if k=="fly" or k=="ember" or k=="rain" then ribbon(p,k) end
				if k=="fly" or (k=="ball" and p.slot%2==0) or (k=="ember" and p.slot%3==0) then halo(p) end
			end
			paint(g,p)
			table.insert(g.pool,p)
			return p
		end
		local function hide(p)
			if not p.visible then return end
			p.visible=false
			if p.body then
				p.body.Transparency=1
				if p.core then p.core.Transparency=1 end
				if p.fins then for _,fin in ipairs(p.fins) do fin.Transparency=1 end end
				if p.trail then
					p.trail.Enabled=false
					p.trail:Clear()
					p.last=nil
				end
				intensity(p,0)
			else
				for _,part in ipairs(p.links) do part.Transparency=1 end
			end
		end
		local function release(g)
			if g.root then g.root:Destroy() end
			g.root=nil
			table.clear(g.pool)
		end
		local function trim(g)
			if g.target==0 then release(g) return end
			for i=#g.pool,g.target+1,-1 do
				local p=table.remove(g.pool)
				if p.body then p.body:Destroy()
				else for _,part in ipairs(p.links) do part:Destroy() end end
			end
		end

		local function shape(g,p)
			local unit=p.scale*size.value*0.01
			local kind=g.kind
			if kind=="arc" then
				p.length=math.clamp(1.48*unit,0.55,7)
				p.width=math.clamp(0.037*unit,0.018,0.17)
				p.nextFork=0
				p.span=p.length*1.35
				return
			end
			local dims
			if kind=="rain" then
				dims=Vector3.new(0.023,0.44,0.023)*unit
			elseif kind=="ember" then
				dims=Vector3.new(0.052,0.19,0.052)*unit
			elseif kind=="snow" then
				dims=Vector3.new(0.2,0.024,0.027)*unit
			else
				local diameter=kind=="cube" and 0.30 or (kind=="fly" and 0.12 or 0.17)
				dims=Vector3.new(1,1,1)*(diameter*unit)
			end
			p.body.Size=dims
			p.span=dims.Magnitude
			if p.core then
				p.core.Size=dims*(kind=="cube" and 0.53 or 0.69)
			end
			if p.fins then for _,fin in ipairs(p.fins) do fin.Size=dims end end
			if p.aura then
				local width=unit*(kind=="fly" and 1.24 or 0.92)
				p.aura.Size=UDim2.fromScale(width,width)
				p.span=math.max(p.span,width*0.70)
			end
			if p.trail then
				local half=unit*(kind=="rain" and 0.012 or 0.029)
				p.a0.Position=Vector3.new(-half,0,0)
				p.a1.Position=Vector3.new(half,0,0)
				p.trail.MaxLength=math.clamp(1.45*unit,0.65,4.2)
			end
		end
		local function scatter(g,p,warm)
			hide(p)
			local kind=g.kind
			local r,h=radius.value,height.value
			local zone=(p.slot-1)%5
			local near=math.min(42,r*0.36)
			local middle=r*0.56
			local distance
			if zone==0 then distance=rand(12,near)
			elseif zone<=2 then distance=rand(near,middle)
			else distance=rand(middle,r*0.97) end
			local angle=rand(0,tau)
			local x,z=math.cos(angle),math.sin(angle)
			local y=rand(-0.25,0.75)*h*math.min(1,distance/near)
			p.origin=centerPoint+Vector3.new(x*distance,y,z*distance)
			p.phase=rand(0,tau)
			p.spin=rand(0.45,1.4)*(rand(0,1)<0.5 and -1 or 1)
			p.scale=math.clamp(rand(0.7,1.24)*(0.86+distance/72),0.60,5)
			p.flow=rand(0.42,1.0)
			p.lift=rand(0.35,1.05)
			p.life=rand(7,12)
			if kind=="arc" then
				p.axis=Vector3.new(x,0,z)
				p.side=Vector3.new(-z,0,x)
				p.life=rand(1.4,2.7)
			elseif kind=="rain" then
				p.life=rand(1.5,2.8)
				p.lift=-math.min(h*0.9/p.life,48)
			elseif kind=="snow" then
				p.lift=-rand(1.5,3.8)
			elseif kind=="ember" then
				p.lift=rand(2,4.2)
				p.life=rand(3.2,5.6)
			elseif kind=="fly" then
				p.lift=0
			end
			p.age=warm and rand(0.1,0.9)*p.life or 0
			shape(g,p)
		end
		local function fork(p)
			local a,b=p.axis,p.side
			local offsets=p.offset
			local phase=p.phase
			local t=p.age
			local axis=(up+a*(0.78*math.sin(phase))+b*(0.32*math.cos(phase+t))).Unit
			for i=0,5 do
				local k=0
				if i>0 and i<5 then k=(i%2==0 and 1 or -1)*(0.10+0.047*math.sin(t*21+i*4.25+phase)) end
				offsets[i+1]=(axis*(i/5-0.5)+b*k+a*(0.04*math.sin(t*13+i*3.1+phase)))*p.length
			end
			local branch=b*(math.sin(phase)<0 and -1 or 1)
			offsets[7]=offsets[3]+(branch*0.18+up*0.04)*p.length
			offsets[8]=offsets[7]+(branch*0.11+up*(0.19+0.05*math.cos(phase+t*10)))*p.length
			for i,part in ipairs(p.links) do
				local u=offsets[i==6 and 3 or i]
				local v=offsets[i+1]
				local d=(v-u).Magnitude
				if not (d>0.005 and d<=4 and finite(u) and finite(v)) then return false end
				local w=i>5 and p.width*0.65 or p.width
				local ref=math.abs((v-u).Unit.Y)>0.97 and p.axis or up
				p.frames[i]=CFrame.lookAt((u+v)*0.5,v,ref)
				part.Size=Vector3.new(w,w,d+w*0.55)
			end
			p.nextFork=p.age+1/34
			return true
		end
		local function move(g,p,eye,look,dt,depthScale)
			if not p.origin then scatter(g,p,true)
			elseif p.age+dt>=p.life then scatter(g,p,false)
			else p.age+=dt end
			local t=p.age
			local wave=t*(1.08+0.52*p.flow)+p.phase
			local k=g.kind
			local offset=t-p.life*0.5
			local breeze=wind.value*p.flow
			local dx=breeze*offset
			local dy=p.lift*offset
			local dz=0
			if k~="rain" then
				local sway=k=="fly" and 2.8 or (k=="snow" and 1.65 or 0.6)
				local eddy=math.noise(p.origin.X*0.035,t*0.34,p.phase)*sway
				dx+=math.sin(wave)*sway+eddy
				dy+=math.sin(wave*1.54)*sway*0.52
				dz=math.cos(wave*0.91)*sway-0.8*eddy
				if k=="fly" then dy+=math.sin(0.61*wave)*1.23 end
			end
			local pos=p.origin+Vector3.new(dx,dy,dz)
			local delta=pos-eye
			local d=delta.Magnitude
			local near=math.max(10,p.span*11)
			local depth=look:Dot(delta)
			local depthLimit=math.max(3,p.span*depthScale)
			local far=radius.value*(mode.value=="Fixed in world" and 2.2 or 1.3)+height.value*0.5
			if not finite(pos) or not (d>near and d<far) or not (depth>depthLimit) then
				hide(p)
				return
			end
			local fade=math.clamp(math.min(t,p.life-t)/(p.links and 0.24 or math.min(1.1,p.life*0.2)),0,1)
			fade*=math.clamp(math.min((d-near)/7,(depth-depthLimit)/5,(far-d)/20),0,1)
			fade=fade*fade*(3-2*fade)
			if fade<0.015 then hide(p) return end
			if p.links then
				if t>=p.nextFork and not fork(p) then hide(p) return end
				local pulse=math.sin(t*7+p.phase)^6
				for i,link in ipairs(p.links) do
					local traveling=0.5+0.5*math.sin(13*t-i*0.87+p.phase)
					local weight=i>5 and 0.66 or 1
					link.CFrame=p.frames[i]+pos
					link.Transparency=1-fade*weight*(0.49+0.27*traveling+0.22*pulse)
				end
			else
				local body=p.body
				local spin=t*p.spin+p.phase
				local alpha=0.76
				if k=="ball" then
					local breath=0.5+0.5*math.sin(wave*1.65)
					body.Position=pos
					p.core.Position=pos
					p.core.Transparency=1-fade*(0.65+0.25*breath)
					alpha=0.29
					intensity(p,fade*(0.64+0.28*breath))
				elseif k=="cube" then
					local base=CFrame.new(pos)
					body.CFrame=base*CFrame.Angles(spin*0.68,spin,spin*0.41)
					p.core.CFrame=base*CFrame.Angles(-spin*0.63,spin*0.42,-spin)
					p.core.Transparency=1-fade*(0.76+0.13*math.cos(wave))
					alpha=0.40
				elseif k=="fly" then
					body.Position=pos
					alpha=0.32+0.66*(0.5+0.5*math.cos(wave*2.35))^2
					intensity(p,fade*alpha*1.32)
				elseif k=="snow" then
					local turn=CFrame.new(pos)*CFrame.Angles(spin*0.46,spin,spin*0.78)
					body.CFrame=turn
					alpha=0.73+0.15*math.cos(wave*1.5)
					for i,fin in ipairs(p.fins) do
						fin.CFrame=turn*CFrame.Angles(0,i*math.pi/3,0)
						fin.Transparency=1-fade*alpha
					end
				else
					body.CFrame=CFrame.new(pos)*CFrame.Angles(0,0,-math.atan(breeze/p.lift))
					alpha=k=="rain" and 0.46 or (0.84+0.11*math.sin(wave*5))
					intensity(p,fade*alpha)
				end
				body.Transparency=1-alpha*fade
				if p.trail then
					local gap=p.last and (p.last-pos).Magnitude>p.trail.MaxLength
					local show=trails.value and fade>0.38 and not gap and depth>12
					if not show and p.trail.Enabled then
						p.trail.Enabled=false
						p.trail:Clear()
					elseif show and not p.trail.Enabled then
						p.trail:Clear()
						p.trail.Enabled=true
					end
					p.last=pos
				end
			end
			p.visible=true
		end
		local settings={master,radius,height,size,speed,wind,mode,glow,trails}
		for _,g in ipairs(groups) do
			table.insert(settings,g.toggle)
			table.insert(settings,g.toggle.color)
			table.insert(settings,g.amount)
		end
		local function targets()
			running=false
			for _,g in ipairs(groups) do
				g.target=master.value and g.toggle.value and g.amount.value or 0
				trim(g)
				if g.target>0 then running=true end
			end
			if not running then lastEye=nil end
			describe()
		end
		local function redistribute()
			centerPoint=nil
			describe()
		end
		radius.changed=redistribute
		height.changed=redistribute
		mode.changed=function()
			fixedPoint=nil
			redistribute()
		end
		size.changed=function()
			for _,g in ipairs(groups) do
				for _,p in ipairs(g.pool) do
					hide(p)
					if p.origin then shape(g,p) end
				end
			end
		end
		master.changed=targets
		for _,g in ipairs(groups) do
			local layerGroup=g
			g.toggle.changed=targets
			g.amount.changed=targets
			g.toggle.color.changed=function()
				recolor(layerGroup)
				paintChoices()
			end
		end
		function fx.destroy()
			for _,g in ipairs(groups) do release(g) end
			centerPoint,fixedPoint,lastEye=nil,nil,nil
			running,pending=false,0
		end
		function fx.sync()
			fx.destroy()
			for _,g in ipairs(groups) do recolor(g) end
			targets()
		end
		function fx.reset()
			for _,item in ipairs(settings) do
				item.value=item.initial
				item.paint()
			end
			fx.sync()
		end
		function fx.preset(index)
			local preset=presets[index]
			if not preset then return end
			local origin=fixedPoint
			master.value=true
			wind.value,speed.value=preset.wind,preset.speed
			for i,g in ipairs(groups) do
				local count=preset.counts[i]
				g.toggle.value=count>0
				g.toggle.color.value=preset.colors[i]
				
				if count>0 then
					g.amount.value=count
				elseif g.amount.value==0 then
					g.amount.value=g.amount.initial
				end
			end
			for _,item in ipairs(settings) do item.paint() end
			fx.sync()
			fixedPoint=origin
		end
		function fx.step(dt)
			if not running then return end
			local camera=world.CurrentCamera
			local view=camera and camera:GetRenderCFrame()
			if not view or not finite(view.Position) or not finite(view.LookVector) then
				if lastEye then
					for _,g in ipairs(groups) do release(g) end
					lastEye=nil
				end
				return
			end
			local eye=view.Position
			local viewAngle=math.clamp(camera.FieldOfView,1,120)
			local depthScale=5/math.tan(math.rad(viewAngle*0.5))
			pending+=math.clamp(dt,0,0.1)
			
			if pending<1/65 and lastEye and (eye-lastEye).Magnitude<0.25 and previousAngle==viewAngle then return end
			previousAngle=viewAngle
			local delta=math.min(pending,0.1)*speed.value*0.01
			pending=0
			lastEye=eye
			local point=chooseCenter(eye)
			local rebase=not centerPoint or (point-centerPoint).Magnitude>radius.value
			centerPoint=point
			local additions=24
			for _,g in ipairs(groups) do
				if g.target>0 then
					if not g.root or g.root.Parent~=world then
						release(g)
						g.root=Instance.new("Folder")
						g.root.Name="Ambient_"..g.kind
						g.root.Parent=world
					end
					local cost=g.kind=="arc" and 7 or (g.kind=="snow" and 3 or (g.kind=="cube" or g.kind=="ball") and 2 or 1)
					while #g.pool<g.target and additions>=cost do
						make(g)
						additions-=cost
					end
					for _,p in ipairs(g.pool) do
						if rebase then p.origin=nil end
						move(g,p,eye,view.LookVector,delta,depthScale)
					end
				end
			end
		end
		fx.sync()
		return fx
	end
	local worldParticles=createWorldParticles()

	local effects = panel(5,"Effects",false,104,144)
	local showKeys = effects:check("Keybind List",true,"keys")
	local outside = effects:check("Snow Background Effect",false,"snow")
	local inside = effects:check("Menu Background Snow",true,"flakes")
	local hudMotion = effects:check("HUD motion",true,"hudMotion")
	local function motionChanged() uiFx.animated = hudMotion.value end
	hudMotion.changed = motionChanged
	onPaint(motionChanged)
	effects:note("Snow pauses when the menu closes.",22).TextSize = 12
	local help = panel(5,"Controls",false,265,186)
	help:note("Click the value to cycle forward or the left arrow to go back.",40)
	help:note("Click a color to open the palette or enter a HEX value.",40)
	help:note("Left-click [key] to bind. Right-click for modes. Esc cancels. Backspace or Delete clears a shortcut.",65)
	local feedback = panel(6,"Hit feedback",false,305,197)
	local hitMark = feedback:check("Hitmarkers",false,"hitMark",visual.hit)
	local logs = feedback:check("Hitlogs",hud.logsEnabled(),false) 
	logs.changed = hud.setLogs
	function api.syncLogs()
		logs.value=hud.logsEnabled()
		widgetRevision += 1
		logs.paint()
	end
	local soundOn = feedback:check("Hitsounds",false,"sound")
	local soundName = feedback:choice("Sound Type",names(hit_sounds),"Dink","soundName")
	feedback:action("Preview hit",hud.preview)
	local overlay = new("ScreenGui",{DisplayOrder=screen.DisplayOrder-1,ResetOnSpawn=screen.ResetOnSpawn,
		IgnoreGuiInset=true, ZIndexBehavior=Enum.ZIndexBehavior.Sibling, Parent=screen.Parent})
	overlay.Name="SkeetEffects"
	local audio = new("Sound",{Volume=0.45,Parent=overlay})
	local marker = drawRect(overlay,0,0,24,24,dark)
	marker.Position=UDim2.fromScale(0.5,0.5)
	marker.AnchorPoint=Vector2.new(0.5,0.5)
	marker.BackgroundTransparency=1
	marker.Visible=false
	local strokes = {}
	for _,pos in ipairs({{5,5,45},{19,5,-45},{5,19,-45},{19,19,45}}) do
		local stroke = drawRect(marker,pos[1],pos[2],8,2,ink)
		stroke.AnchorPoint=Vector2.new(0.5,0.5)
		stroke.Rotation=pos[3]
		table.insert(strokes,stroke)
	end
	local life = 0
	function api.hit()
		if hitMark.value then
			for _,stroke in ipairs(strokes) do
				stroke.BackgroundColor3=Color3.fromHex(hitMark.color.value)
				stroke.BackgroundTransparency=0
			end
			life=0.32
			marker.Visible=true
		end
		if soundOn.value then
			audio:Stop()
			audio.SoundId=hit_sounds[soundName.value]
			audio:Play()
		end
	end
	local function snow(parent,count,z)
		local layer=new("Frame",{BackgroundTransparency=1,BorderSizePixel=0,Size=UDim2.fromScale(1,1),
			ClipsDescendants=true,Active=false,Visible=false,ZIndex=z,Parent=parent})
		local rng=Random.new()
		local flakes={}
		for i=1,count do
			local r=rng:NextInteger(1,3)
			local dot=drawRect(layer,0,0,r,r,Color3.new(1,1,1))
			dot.ZIndex=z
			dot.BackgroundTransparency=rng:NextNumber(0.46,0.81)
			new("UICorner",{CornerRadius=UDim.new(1,0),Parent=dot})
			flakes[i]={dot=dot,x=rng:NextNumber(),y=rng:NextNumber(),speed=rng:NextNumber(0.05,0.16)}
		end
		local clock=0
		local pending = 0
		return function(dt,enabled)
			if layer.Visible~=enabled then layer.Visible=enabled end
			if not enabled then return end
			pending+=dt
			if pending < 1/30 then return end
			dt,pending=pending,0
			clock+=dt
			for i,flake in ipairs(flakes) do
				flake.y=(flake.y+dt*flake.speed)%1
				flake.dot.Position=UDim2.fromScale(flake.x+0.009*math.sin(clock+i),flake.y)
			end
		end
	end
	local backdrop=snow(overlay,80,1)
	local snowfall=snow(window.background,35,3)
	local binds=drawRect(overlay,18,0,142,#bindings*30,dark)
	binds.Name="KeybindList"
	binds.AnchorPoint=Vector2.new(0,1)
	binds.Position=UDim2.new(0,18,0.78,0)
	binds.BackgroundTransparency=1
	binds.Visible=false

	local cam = panel(6,"Camera",true,0,503)
	local fov = cam:check("Camera FOV",false,"fov")
	local angle = cam:range("FOV Amount",30,120,70,1,"°","angle")
	local zoom = cam:check("Zoom",false,"zoom")
	local zoomBind = cam:binding(zoom,"V","zoomKey","On hotkey")
	local zoomAngle = cam:range("Zoom Amount",5,70,30,1,"°","zoomAngle")
	local free = cam:check("Freecam",false,"free")
	local freeBind = cam:binding(free,"Z","freeKey","Toggle")
	local speed = cam:range("Freecam Speed",0.5,10,2,0.1,"","freeSpeed")
	local sensitivity = cam:range("Freecam Sensitivity",0.1,1,0.3,0.01,"","sensitivity")
	local third = cam:check("Third Person",false,"third")
	local thirdBind = cam:binding(third,"I","thirdKey","Toggle")
	local distance = cam:range("Third Person Distance",1,30,5,0.1,"","thirdDistance")
	cam:note("Close the menu to use camera keys. In freecam use WASD, Q/E and the mouse.",49)
	local fogPanel = panel(7,"Atmospheric Fog",false,0,143)
	local fogStyles = {
		["Arctic Dusk"] = {mist="BCD7F5", horizon="837CCB", light="FFE3F2", haze=3.0, glare=0.36},
		["Sakura"]      = {mist="F7C7DA", horizon="A184C2", light="FFF2DF", haze=3.5, glare=0.32},
		["Golden Hour"] = {mist="FFD39C", horizon="D57865", light="FFF4D1", haze=3.1, glare=0.56},
		["Aurora"]      = {mist="A5EAD9", horizon="466CB3", light="D7FFF4", haze=2.7, glare=0.25},
		["Silver Rain"] = {mist="C8D1DA", horizon="748394", light="EDF3F6", haze=4.0, glare=0.12},
	}
	local mist = fogPanel:check("Fog",false,"mist",fogStyles["Arctic Dusk"].mist)
	local mood = fogPanel:choice("Style",{"Arctic Dusk","Sakura","Golden Hour","Aurora","Silver Rain"},
		"Arctic Dusk","mistStyle")
	local paletteBand = drawRect(fogPanel.body,25,fogPanel:space(10)+1,204,5,Color3.new(1,1,1))
	paletteBand.BorderSizePixel = 1
	paletteBand.BorderColor3 = Color3.new(0,0,0)
	local swatch = new("UIGradient",{Parent=paletteBand})
	local strength = fogPanel:range("Density",1,100,45,1,"%","mistDensity")

	local sky = panel(7,"World Modifications",false,155,284)
	local fog = sky:check("No Fog",false,"fog")
	local brightnessOn = sky:check("Override brightness",false,"brightnessOn")
	local bright = sky:range("Brightness",0,12,2,0.1,"","brightness")
	local full = sky:check("Fullbright",false,"full")
	local ambient = sky:check("Ambient",false,"ambient",visual.ambient)
	local outdoor = sky:check("Outdoor Ambient",false,"outdoor",visual.outdoor)
	local skyOn = sky:check("Skybox",false,"sky")
	local skyName = sky:choice("Skybox",names(skyboxes),"Purple Sky","skyName")
	sky:action("Reset scene and camera",function() api.resetScene() end)
	local grass = panel(7,"Terrain",false,450,54)
	grass:check("No Grass")
	local graphics = panel(7,"Potato Graphics",true,310,170)
	local potato = graphics:check("Potato Graphics",false,"basic")
	graphics:note("Temporarily reduces shadows, water reflections and post-processing. Restores them when disabled.",75)

	local zooming, flying, following = false,false,false
	local function createBindPainter()
		local white=Color3.fromRGB(235,231,224)
		local gold=tint.mid
		
		local styles={
			aimKey={"AM",white,{{8,8,11,11,0,true},{8,2,2,4},{8,14,2,4},{2,8,4,2},{14,8,4,2}}},
			silentKey={"SA",tint.exposedEdge,{{8,8,10,10,45,true},{8,8,3,3}}},
			headKey={"LHR",white,{{8,6,8,8,0,true},{5,12,8,2,-30},{11,12,8,2,30}}},
			undergroundKey={"UAA",gold,{{5,8,13,2,-62},{11,8,13,2,62},{8,14,14,2},{8,8,1,4},{8,12,1,1}}},
			zoomKey={"ZM",tint.coveredEdge,{{6,6,10,10,0,true},{12,12,8,2,45}}},
			freeKey={"FC",tint.arms,{{6,8,10,8,0,true},{13,8,3,7}}},
			thirdKey={"TP",tint.weapon,{{5,6,6,6,0,true},{5,12,9,3},{12,5,4,4},{13,10,5,2}}},
		}
		local rows = {}
		local moving = false
		local bindScale = new("UIScale",{Parent=binds})
		local function resizeBinds()
			local size = overlay.AbsoluteSize
			if size.X <= 0 or size.Y <= 0 then return end
			bindScale.Scale = math.min(1, math.max(1,size.X-24)/142, size.Y*0.75/(#bindings*30))
		end
		listen(overlay:GetPropertyChangedSignal("AbsoluteSize"),resizeBinds)
		resizeBinds()
		for i,item in ipairs(bindings) do
			local style = styles[item.id] or {item.title,white,{}}
			local row = new("CanvasGroup",{
				BackgroundTransparency=1, BorderSizePixel=0, Size=UDim2.fromOffset(142,27),
				Visible=false, Parent=binds,
			})
			row.Name=item.id
			local panelBack = drawRect(row,1,1,140,25,dark)
			local outline = uiFx.surface(panelBack,0.89)
			local edge = drawRect(row,2,6,2,15,accent)
			local text=label(row,style[1],32,0,40)
			text.Size=UDim2.fromOffset(40,27)
			text.Font=Enum.Font.GothamBold
			text.TextSize=14
			text.TextColor3=white
			local keycap=drawRect(row,75,5,60,17,accent)
			keycap.BackgroundTransparency=0.87
			new("UICorner",{CornerRadius=UDim.new(0,3),Parent=keycap})
			local key=label(keycap,"",0,0,60)
			key.Font=Enum.Font.Code
			key.TextSize=12
			key.TextXAlignment=Enum.TextXAlignment.Center
			local icon = {}

			for _,p in ipairs(style[3]) do
				local part=drawRect(row,18+p[1]-8,13+p[2]-8,p[3],p[4],style[2])
				part.AnchorPoint=Vector2.new(0.5,0.5)
				part.Rotation=p[5] or 0
				if p[6] then
					part.BackgroundTransparency=1
					if item.id~="silentKey" and item.id~="freeKey" then
						new("UICorner",{CornerRadius=UDim.new(0.5,0),Parent=part})
					end
					local ring = new("UIStroke",{Thickness=1.6,Color=style[2],Parent=part})
					table.insert(icon,{object=ring,property="Color"})
				else
					table.insert(icon,{object=part,property="BackgroundColor3"})
				end
			end
			rows[i] = {node=row, item=item, key=key, badge=keycap, outline=outline, icon=icon,
				source=style[2], edge=edge, x=0, y=0, target=0, age=0.32}
		end
		local function step(dt)
			if not moving then return end
			moving=false
			for _,r in ipairs(rows) do
				if r.node.Visible and r.age < 0.32 then
					r.age = math.min(0.32,r.age+dt)
					local amount = uiFx.remainder(r.age)
					r.x = r.fromX * amount
					r.y = r.target + (r.fromY-r.target) * amount
					r.node.Position = UDim2.fromOffset(math.round(r.x),math.round(r.y))
					r.node.GroupTransparency = r.fromFade * amount
					if amount > 0 then moving=true else r.age=0.32 end
				end
			end
		end
		local function paint()
			local count = 0
			for i = #rows,1,-1 do
				local r = rows[i]
				local item = r.item
				if not showKeys.value or not item.active then
					r.node.Visible = false
				else
					count += 1
					local y = (#rows-count)*30
					local entering = not r.node.Visible
					if entering or y ~= r.target then
						r.fromX = entering and -14 or r.x
						r.fromY = entering and y or r.y
						r.fromFade = entering and 1 or r.node.GroupTransparency
						r.target, r.age = y,0
						r.node.Visible, moving = true,true
					end
					local fixed = item.mode.value == "Always on" or item.key.value == "None"
					r.key.Text = fixed and locale.text("ON") or string.upper(short[item.key.value] or item.key.value)
					if r.tint ~= accent then
						r.tint = accent
						local hue = r.source:Lerp(accent,0.6)
						r.badge.BackgroundColor3, r.edge.BackgroundColor3 = accent, accent
						r.key.TextColor3 = accent:Lerp(white,0.33)
						r.outline.Color = accent:Lerp(dark,0.58)
						for _,v in ipairs(r.icon) do v.object[v.property] = hue end
					end
				end
			end
			binds.Visible=count>0
			step(0)
		end
		return paint,step
	end
	local paintBinds, animateBinds=createBindPainter()
	showKeys.changed=paintBinds
	onPaint(paintBinds)

	
	local function overrides()
		local previous = {}
		return function(wanted)
			for object,props in pairs(previous) do
				for key,old in pairs(props) do
					if not wanted[object] or wanted[object][key]==nil then
						if object[key]==old.applied then object[key]=old.original end
						props[key]=nil
					end
				end
				if not next(props) then previous[object]=nil end
			end
			for object,props in pairs(wanted) do
				for key,value in pairs(props) do
					if not previous[object] then previous[object]={} end
					local record=previous[object][key] or {original=object[key]}
					if object[key]~=value then object[key]=value end
					record.applied=object[key]
					previous[object][key]=record
				end
			end
		end
	end
	local applyWorld,applyCamera=overrides(),overrides()

	
	local applyMist = overrides()
	local madeMist
	local function releaseMist()
		applyMist({})
		if madeMist then
			local old = madeMist
			madeMist = nil
			old:Destroy()
		end
	end

	local function updateMist()
		if unloaded then return end
		local style = fogStyles[mood.value]
		local hue = Color3.fromHex(mist.color.value)
		local far = Color3.fromHex(style.horizon)
		local light = Color3.fromHex(style.light)
		swatch.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, far),
			ColorSequenceKeypoint.new(0.58, hue),
			ColorSequenceKeypoint.new(1, light),
		})
		if not mist.value and not fog.value then
			releaseMist()
			if potato.value then applyMist({[lighting]={FogStart=9999,FogEnd=9999}}) end
			return
		end

		local targets = {}
		local amount = strength.value / 100
		local properties
		if fog.value then
			targets[lighting] = {FogStart=99999,FogEnd=100000}
			properties = {Density=0, Haze=0, Offset=0, Glare=0}
		else
			properties = {
				Color=hue, Decay=far, Density=0.09 + 0.53*amount,
				Offset=0.12 - 0.10*amount, Haze=style.haze*amount,
				Glare=style.glare*amount,
			}
		end
		local hasSceneMist = false
		for _,object in ipairs(lighting:GetChildren()) do
			if object:IsA("Atmosphere") and object ~= madeMist then
				targets[object] = properties
				hasSceneMist = true
			end
		end
		if madeMist and (madeMist.Parent ~= lighting or hasSceneMist or fog.value) then
			releaseMist()
		end
		if mist.value and not fog.value and not hasSceneMist then
			if not madeMist then
				madeMist = Instance.new("Atmosphere")
				madeMist.Name = "SkeetMist"
			end
			targets[madeMist] = properties
		end
		applyMist(targets)
		if madeMist and not madeMist.Parent then madeMist.Parent = lighting end
	end

	local function sceneMistChanged(child)
		if child ~= madeMist and child:IsA("Atmosphere") and (mist.value or fog.value) then
			task.defer(updateMist)
		end
	end
	listen(lighting.ChildAdded, sceneMistChanged)
	listen(lighting.ChildRemoved, sceneMistChanged)
    do
        
        local profiles = {
            ["Blue Sky"]    = {"F4FAFF", .045, .08, 0},
            ["Vaporwave"]   = {"FFF1FC", .055, .025, 480},
            ["Redshift"]    = {"FFEDE4", .065, -.045, 760},
            ["Blaze"]       = {"FFF3DC", .04, -.03, 0},
            ["Among Us"]    = {"EDF4FF", .035, .02, 360},
            ["Dark Night"]  = {"DEE8FF", .025, -.08, 2450},
            ["Bright Pink"] = {"FFF5FB", .035, -.095, 0},
            ["Purple Sky"]  = {"F5EEFF", .055, .035, 920},
            ["Galaxy"]      = {"EAEFFF", .065, .04, 1350},
            ["Pinky Sky"]   = {"FFF0EC", .03, -.055, 120},
        }
        local applySky = overrides()
        local owned, grade, tween, active, target
        function api.syncSky(enabled, name)
            local preset = enabled and profiles[name]
            if not preset or not skyboxes[name] then
                applySky({})
                if tween then tween:Cancel() end
                if grade then grade:Destroy() end
                if owned then owned:Destroy() end
                owned, grade, tween, active, target = nil,nil,nil,nil,nil
                return
            end
            if active == name and target.Parent == lighting and grade.Parent == lighting then return end
            target = lighting:FindFirstChildOfClass("Sky")
            if not target then
                owned = new("Sky", {})
                target = owned
            end
            local props = {StarCount=preset[4], CelestialBodiesShown=preset[4] > 0,
                SunAngularSize=0, MoonAngularSize=0}
            for i,side in ipairs({"Bk","Dn","Ft","Lf","Rt","Up"}) do
                props["Skybox"..side]="rbxassetid://"..skyboxes[name][i]
            end
            applySky({[target]=props})
            if target == owned then target.Parent = lighting end
            if tween then tween:Cancel() end
            if not grade or grade.Parent ~= lighting then
                grade = new("ColorCorrectionEffect",{Name="SkyTone",Parent=lighting})
            end
            tween = game:GetService("TweenService"):Create(grade,
                TweenInfo.new(.42,Enum.EasingStyle.Sine,Enum.EasingDirection.Out),
                {TintColor=Color3.fromHex(preset[1]),Contrast=preset[2],Saturation=preset[3]})
            tween:Play()
            active = name
        end
    end
    local function updateWorld()
        if not unloaded then api.syncSky(skyOn.value,skyName.value) end
		if not studio or unloaded then return end
		local settings={}
		local data={[lighting]=settings}
		if brightnessOn.value then settings.Brightness=bright.value end
		if full.value or potato.value then settings.GlobalShadows=false end
		if ambient.value then settings.Ambient=Color3.fromHex(ambient.color.value) end
		if outdoor.value then settings.OutdoorAmbient=Color3.fromHex(outdoor.color.value) end
		if potato.value then
			local terrain=world:FindFirstChildOfClass("Terrain")
			if terrain then data[terrain]={WaterWaveSize=0,WaterWaveSpeed=0,WaterReflectance=0} end
			for _,obj in ipairs(lighting:GetChildren()) do
				if obj:IsA("BloomEffect") or obj:IsA("DepthOfFieldEffect") or obj:IsA("SunRaysEffect") then
					data[obj]={Enabled=false}
				end
			end
		end
        applyWorld(data)
	end
	local actions = game:GetService("ContextActionService")
	local actionName = "StudioCamera_"..hs:GenerateGUID(false)
	local moveKeys = {Enum.KeyCode.W,Enum.KeyCode.A,Enum.KeyCode.S,Enum.KeyCode.D,Enum.KeyCode.Q,Enum.KeyCode.E}
	local pose, pitch, yaw
	local function updateCamera()
		if not studio or unloaded then return end
		local camera=world.CurrentCamera
		local data={}
		if camera then
			local settings={}
			data[camera]=settings
			if zooming then settings.FieldOfView=zoomAngle.value
			elseif fov.value then settings.FieldOfView=angle.value end
			if flying then
				settings.CameraType=Enum.CameraType.Scriptable
				data[uis]={MouseBehavior=Enum.MouseBehavior.LockCenter,MouseIconEnabled=false}
			elseif following then
				data[player]={CameraMode=Enum.CameraMode.Classic,CameraMinZoomDistance=distance.value,
					CameraMaxZoomDistance=distance.value}
			end
		end
		applyCamera(data)
		paintBinds()
	end
	local function endFlight()
		if flying then
			actions:UnbindAction(actionName)
			local camera=world.CurrentCamera
			if pose and pose.camera==camera and camera.CameraType==Enum.CameraType.Scriptable then
				camera.CFrame=pose.origin
				camera.Focus=pose.focus
			end
			pose=nil
		end
		flying=false
	end
	local function releaseCamera()
		endFlight()
		zooming,following=false,false
		updateCamera()
	end
	local function startFlight()
		local camera=world.CurrentCamera
		if not camera then return end
		pose={camera=camera, origin=camera.CFrame, focus=camera.Focus, position=camera.CFrame.Position}
		pitch,yaw=camera.CFrame:ToOrientation()
		actions:BindActionAtPriority(actionName,function() return Enum.ContextActionResult.Sink end,
			false,Enum.ContextActionPriority.High.Value+1,table.unpack(moveKeys))
		flying=true
	end
	
	local function moveCamera(dt)
		if not pose or pose.camera~=world.CurrentCamera or menuOpen or uis:GetFocusedTextBox() then
			releaseCamera()
			return
		end
		local delta=uis:GetMouseDelta()
		local radians=math.rad(sensitivity.value)
		yaw-=delta.X*radians
		pitch=math.clamp(pitch-delta.Y*radians,-math.rad(89),math.rad(89))
		local function down(index) return uis:IsKeyDown(moveKeys[index]) and 1 or 0 end
		local v=Vector3.new(down(4)-down(2),down(6)-down(5),down(3)-down(1))
		local rot=CFrame.fromOrientation(pitch,yaw,0)
		if v.Magnitude>0 then
			pose.position+=rot:VectorToWorldSpace(v.Unit)*speed.value*10*math.min(dt,0.1)
		end
		pose.camera.CFrame=CFrame.new(pose.position)*rot
		pose.camera.Focus=pose.camera.CFrame*CFrame.new(0,0,-12)
	end
	local worldFields={fog,mist,mist.color,mood,strength,brightnessOn,bright,full,ambient,ambient.color,
		outdoor,outdoor.color,skyOn,skyName,potato}
	local cameraFields={fov,angle,zoom,zoomBind.key,zoomBind.mode,zoomAngle,free,freeBind.key,freeBind.mode,
		speed,sensitivity,third,thirdBind.key,thirdBind.mode,distance}
	for _,entry in ipairs(worldFields) do entry.changed=updateWorld end
	function mist.changed(enabled)
		if enabled and fog.value then fog:set(false) else updateMist() end
	end
	function fog.changed(enabled)
		if enabled and mist.value then mist:set(false) else updateMist() end
	end
	function mood.changed(value)
		local nextHue = fogStyles[value].mist
		if mist.color.value == nextHue then updateMist() else mist.color:set(nextHue) end
	end
	mist.color.changed = updateMist
	strength.changed = updateMist
	function potato.changed()
		updateWorld()
		updateMist()
	end
	updateMist()
	function bright.changed()
		brightnessOn.value=true
		widgetRevision += 1
		brightnessOn.paint()
		updateWorld()
	end
	local focused=true
	local preferred=freeBind
	local function enabled(item)
		if not focused or unloaded or uis:GetFocusedTextBox() or not item.control.value then return false end
		if item.preview then return menuOpen end
		return studio and not menuOpen and world.CurrentCamera~=nil
	end
	local function wantsActivation(item)
		if not enabled(item) then return false end
		local mode=item.mode.value
		if mode=="Always on" then return true end
		if item.key.value=="None" then return false end
		if mode=="On hotkey" then return item.held end
		if mode=="Off hotkey" then return not item.held end
		return item.latched
	end
	local function syncBinds()
		if unloaded then return end
		for _,item in ipairs(bindings) do item.active=wantsActivation(item) end
		if freeBind.active and thirdBind.active then
			local other=preferred==freeBind and thirdBind or freeBind
			other.active=false
			other.latched=false
		end
		if flying and not freeBind.active then endFlight() end
		if freeBind.active and not flying then startFlight() end
		zooming=zoomBind.active
		following=thirdBind.active
		for _,item in ipairs(bindings) do item.paint() end
		if studio then updateCamera() else paintBinds() end
	end
	local function releaseKeys()
		dismiss()
		preferred=freeBind
		for _,item in ipairs(bindings) do
			item.held,item.latched,item.active=false,false,false
			item.paint()
		end
		releaseCamera()
		paintBinds()
	end
	local function resetBinds()
		releaseKeys()
		syncBinds()
	end
	for _,entry in ipairs(cameraFields) do entry.changed=updateCamera end
	for _,item in ipairs(bindings) do
		local function changed()
			item.held,item.latched=false,false
			syncBinds()
		end
		item.key.changed=changed
		item.mode.changed=changed
		item.control.changed=changed
	end
	function api.resetScene()
		picker.close(false)
		worldParticles.reset()
		widgetRevision += 1
		for _,entries in ipairs({worldFields,cameraFields}) do
			for _,entry in ipairs(entries) do
				entry.value=entry.initial
				entry.paint()
			end
		end
		for _,item in ipairs(bindings) do
			if item.key.value==menuKey then item.key.value="None" end
		end
		resetBinds()
		updateWorld()
		updateMist()
	end
	if studio then
		listen(world:GetPropertyChangedSignal("CurrentCamera"),resetBinds)
		listen(player.CharacterRemoving,releaseKeys)
	end
	function api.menuChanged()
		picker.close(false)
		resetBinds()
		backdrop(0,menuOpen and outside.value)
		snowfall(0,menuOpen and inside.value)
	end
	listen(uis.WindowFocusReleased,function()
		picker.close(false)
		focused=false
		releaseKeys()
	end)
	listen(uis.WindowFocused,function()
		focused=true
		syncBinds()
	end)
	listen(uis.TextBoxFocused,releaseKeys)
	listen(uis.TextBoxFocusReleased,syncBinds)
	listen(uis.InputBegan,function(input,processed)
		if unloaded or not focused or uis:GetFocusedTextBox() then return end
		local name=keyName(input)
		if not name then return end
		if picker.isOpen() then
			if name=="Escape" then picker.close(false)
			elseif name==menuKey then screen.Enabled=false end
			return
		end
		if name=="Escape" and worldParticles.isOpen() then
			api.particlePage(false)
			return
		end
		if capture then
			assign(name)
			return
		end
		if selected then
			if name=="Escape" then dismiss() end
			return
		end
		if name==menuKey then
			screen.Enabled=not screen.Enabled
			return
		end
		if processed then return end
		for _,item in ipairs(bindings) do
			if item.key.value==name and enabled(item) and not item.held then
				item.held=true
				if item.mode.value=="Toggle" then item.latched=not item.latched end
				if item==freeBind or item==thirdBind then preferred=item end
				syncBinds()
				return
			end
		end
	end)
	listen(uis.InputEnded,function(input)
		local name=keyName(input)
		if not name then return end
		for _,item in ipairs(bindings) do
			if item.key.value==name and item.held then
				item.held=false
				syncBinds()
				return
			end
		end
	end)
	listen(run.RenderStepped,function(dt)
		if unloaded then return end
		if flying then moveCamera(dt) end
		animateBinds(dt)
		if life>0 then
			life=math.max(life-dt,0)
			marker.Visible=life>0
			for _,stroke in ipairs(strokes) do stroke.BackgroundTransparency=1-math.min(1,life*5) end
		end
		worldParticles.step(dt)
		if menuOpen then
			spinPreview(dt)
			backdrop(dt,outside.value)
			snowfall(dt,inside.value)
		end
	end)
	function api.snapshot()
		local record={}
		for key,f in pairs(saved) do
			if f.value~=f.initial then record[key]=f.value end
		end
		return record
	end
	function api.valid(data,profileKey)
		if data==nil then data={} end
		if type(data)~="table" then return false end
		if data.fog and data.mist then return false end
		for key,value in pairs(data) do
			if not saved[key] or not saved[key].valid(value) then return false end
		end
		local previews,sceneKeys={},{}
		for _,item in ipairs(bindings) do
			local name=data[item.id] or item.key.initial
			local seen=item.preview and previews or sceneKeys
			if name~="None" then
				if seen[name] or name==(profileKey or menuKey) then return false end
				seen[name]=true
			end
		end
		return true
	end
	function api.restore(data)
		if not api.valid(data) then return end
		picker.close(false)
		dismiss()
		widgetRevision += 1
		for key,f in pairs(saved) do
			f.value=f.initial
			if data and data[key]~=nil then f.value=data[key] end
			f.paint()
		end
		worldParticles.sync()
		api.syncDisplay()
		audio:Stop()
		life=0
		marker.Visible=false
		resetBinds()
		updateWorld()
		updateMist()
		api.syncLogs()
	end
	function api.refresh()
		for _,fn in ipairs(refreshers) do fn() end
	end
	function api.destroy()
		picker.close(false)
		worldParticles.destroy()
		for _,connection in ipairs(connections) do connection:Disconnect() end
		table.clear(connections)
		releaseMist()
		releaseCamera()
		applyCamera({})
		applyWorld({})
        api.syncSky(false)
		overlay:Destroy()
	end
	api.menuChanged()
	return api
end
extras=createPanels()

local config = window:getTab(8):newSection({name = "Presets",is_changeable = false,scale = 0.96})
protectedPanel = config.frame
local sizing = window:getTab(8):newSection({name = "Menu size",is_changeable = false,scale = 0.18})
sizing.frame.Position = UDim2.new(0.5,9,0,0)
local smaller = button(sizing.content,"-",12,17,40)
local resetZoom = button(sizing.content,"100%",58,17,136)
local larger = button(sizing.content,"+",200,17,40)
local zoomHint = label(sizing.content,"",12,45,228)
zoomHint.TextXAlignment = Enum.TextXAlignment.Center
zoomHint.TextColor3 = dim
local requested = 100
local function fitMenu()
	if unloaded then return end
	local size = window.frame.Parent.AbsoluteSize
	local limit = 175
	if size.X > 0 and size.Y > 0 then
		limit = math.max(1,math.min(175,math.floor(100*math.min(size.X/658,size.Y/558))))
	end
	local actual = math.min(requested,limit)
	window.zoom.Scale = actual / 100
	local pos = window.frame.Position
	window:Place(pos.X.Offset,pos.Y.Offset)
	resetZoom.Text = tostring(actual) .. "%"
	resetZoom.TextColor3 = accent
	locale.bind(zoomHint, actual < requested and "Limited by screen size" or "Click percentage to reset")
	smaller.TextColor3 = actual <= 75 and dim or ink
	larger.TextColor3 = actual >= limit and dim or ink
end
local function adjustZoom(step)
	local actual = math.round(window.zoom.Scale * 100)
	if (step < 0 and actual <= 75) or (step > 0 and actual < requested) then return end
	requested = math.clamp(actual + step,75,175)
	fitMenu()
end
smaller.Activated:Connect(function() if utility.menuMoved then return end  adjustZoom(-5) end)
larger.Activated:Connect(function() if utility.menuMoved then return end  adjustZoom(5) end)
resetZoom.Activated:Connect(function() if utility.menuMoved then return end 
	requested = 100
	fitMenu()
end)
window.frame.Parent:GetPropertyChangedSignal("AbsoluteSize"):Connect(fitMenu)
fitMenu()
local panel = config.content
local profiles = {}
local path = "skeetui_profiles_v1.json"
local disk = type(readfile) == "function" and type(writefile) == "function" and type(isfile) == "function"
local storage = label(panel,"",20,15,212)
storage.TextColor3 = dim
local list = utility.newObject("ScrollingFrame", {
	Position = UDim2.fromOffset(20,36), Size = UDim2.fromOffset(212,148),
	BackgroundColor3 = Color3.fromRGB(16,16,16), BorderColor3 = Color3.new(0,0,0),
	ScrollBarThickness = 4, ScrollBarImageColor3 = dim,
	CanvasSize = UDim2.fromOffset(0,0), Parent = panel,
})
label(panel,"Config name",20,192,212)
local nameBox = utility.newObject("TextBox", {
	Text = "", PlaceholderText = "", PlaceholderColor3 = dim,
	TextEditable = true, Active = true, ClearTextOnFocus = false, MultiLine = false,
	TextXAlignment = Enum.TextXAlignment.Left, Font = Enum.Font.SourceSans,
	TextSize = 15, TextColor3 = ink, BackgroundColor3 = Color3.fromRGB(28,28,28),
	BorderColor3 = Color3.new(0,0,0), Position = UDim2.fromOffset(20,212),
	Size = UDim2.fromOffset(212,24), Parent = panel,
})
locale.bind(nameBox, "Enter config name...", nil, "PlaceholderText")
utility.newObject("UIPadding",{PaddingLeft = UDim.new(0,6),PaddingRight = UDim.new(0,6),Parent = nameBox})
local fresh = button(panel,"New",20,245,212)
local save = button(panel,"Save",20,273,212)
local loadButton = button(panel,"Load",20,301,212)
local remove = button(panel,"Delete",20,329,212)
local status = label(panel,"Type a name and press Enter",20,358,212)
status.TextWrapped = true
status.Size = UDim2.fromOffset(212,39)
status.TextColor3 = dim
fresh.Activated:Connect(function() if utility.menuMoved then return end 
	nameBox.Text = ""
	nameBox:CaptureFocus()
	locale.bind(status, "Type a name and press Enter")
end)
nameBox.Focused:Connect(function()
	utility.is_dragging_blocked = true
	nameBox.BorderColor3 = accent
end)
local function validName(name)
	return type(name) == "string" and #name > 0 and #name <= 64
		and not name:find("%c") and name:match("%S") ~= nil and utf8.len(name :: string) ~= nil
end
local function readProfiles()
	if not isfile(path) then return {} end
	local raw = readfile(path)
	assert(#raw <= 65536)
	local data = hs:JSONDecode(raw)
	assert(type(data) == "table" and data.version == 1 and type(data.items) == "table")
	local count = 0
	for name, item in pairs(data.items) do
		count += 1
		assert(count <= 100 and validName(name) and type(item) == "table")
		assert(item.zoom == nil or (type(item.zoom) == "number" and item.zoom >= 75 and item.zoom <= 175 and item.zoom % 1 == 0))
		assert(item.theme == nil or (type(item.theme) == "string" and palette[item.theme] ~= nil))
		assert(item.language == nil or locale.valid(item.language))
		assert(item.key == nil or extras.validMenuKey(item.key))
		assert(item.watermark == nil or type(item.watermark) == "boolean")
		assert(extras.valid(item.display,item.key or "RightShift"))
		assert(item.blurOn == nil or type(item.blurOn) == "boolean")
		assert(type(item.blur) == "number" and item.blur >= 0 and item.blur <= 32 and item.blur % 1 == 0)
		assert(type(item.x) == "number" and math.abs(item.x) <= 100000)
		assert(type(item.y) == "number" and math.abs(item.y) <= 100000)
	end
	return data.items
end
if disk then
	local ok, items = pcall(readProfiles)
	if ok then
		profiles = items
	else
		disk = false
		locale.bind(status, "Read failed. File left untouched.")
	end
end
locale.bind(storage, disk and "Local profiles" or "Session only")
local rows = {}
local function highlight()
	for name,row in pairs(rows) do
		local selected = name == nameBox.Text
		row.TextColor3 = selected and accent or ink
		row.BackgroundTransparency = selected and 0 or 1
	end
end
local languageButtons = {}
local connectionLabels = {}
local function showConnection(state)
	if unloaded then return end
	for _, line in ipairs(connectionLabels) do
		locale.bind(line, state)
		line.TextColor3 = state == "Controls connected" and dim or Color3.fromHex(visual.mid)
	end
end
local function applyAppearance()
	accent = palette[themeName]
	uiFx.theme()
	resetZoom.TextColor3 = accent
	for _, entry in ipairs(languageButtons) do
		local active = entry.code == locale.code
		entry.button.TextColor3 = active and accent or ink
		entry.line.BackgroundColor3 = active and accent or dim
		entry.line.BackgroundTransparency = active and 0 or 0.85
	end
	for key,b in pairs(swatches) do
		b.TextColor3 = key == themeName and accent or ink
		b.BorderColor3 = key == themeName and accent or Color3.new(0,0,0)
	end
	hud.refresh()
	extras.refresh()
	markButton.Text = locale.text(showMark and "Watermark   [on]" or "Watermark   [off]")
	markButton.TextColor3 = showMark and accent or ink

	if nameBox:IsFocused() then nameBox.BorderColor3 = accent end
	renderBlur()
	highlight()
end
for key,b in pairs(swatches) do
	b.Activated:Connect(function() if utility.menuMoved then return end 
		themeName = key
		applyAppearance()
	end)
end
markButton.Activated:Connect(function() if utility.menuMoved then return end 
	showMark = not showMark
	applyAppearance()
end)

do
	local function languagePanel(tab, right, y)
		local group = tab:newSection({name = "Language", is_changeable = false, scale = 0.15})
		group.frame.Position = UDim2.new(right and 0.5 or 0, right and 9 or 0, 0, y)
		for index, option in ipairs({{"ru", "Русский"}, {"en", "English"}}) do
			local code = option[1]
			local b = button(group.content, option[2], 14+(index-1)*114, 20, 109)
			local line = utility.newObject("Frame", {BorderSizePixel = 0, Position = UDim2.new(0,0,1,-2),
				Size = UDim2.new(1,0,0,2), Parent = b})
			table.insert(languageButtons, {code = code, button = b, line = line})
			b.Activated:Connect(function() if utility.menuMoved then return end 
				if unloaded or code == locale.code then return end
				locale.use(code)
				applyAppearance()
			end)
		end
		local line = label(group.content, "Connecting controls…", 14, 44, 223)
		line.TextSize = 12
		line.TextColor3 = dim
		line.TextXAlignment = Enum.TextXAlignment.Center
		table.insert(connectionLabels, line)
	end
	languagePanel(rage, false, 236)
	languagePanel(window:getTab(5), true, 326)
end
applyAppearance()
local function redraw()
	list:ClearAllChildren()
	table.clear(rows)
	local names = {}
	for name in pairs(profiles) do table.insert(names,name) end
	table.sort(names)
	list.CanvasSize = UDim2.fromOffset(0,#names * 21)
	if #names == 0 then label(list,"No saved configs",7,3,190).TextColor3 = dim end
	for index,name in ipairs(names) do
		local row = utility.newObject("TextButton",{
			Position = UDim2.fromOffset(0,(index-1)*21), Size = UDim2.fromOffset(207,21),
			BorderSizePixel = 0, BackgroundColor3 = Color3.fromRGB(39,39,39),
			TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
			Font = Enum.Font.SourceSans, TextSize = 14, Text = "  " .. name, Parent = list,
		})
		rows[name] = row
		row.Activated:Connect(function() if utility.menuMoved then return end 
			nameBox.Text = name
			locale.bind(status, "Selected: %s", name)
			highlight()
		end)
	end
	highlight()
end
local function commit(items, message, name)
	if disk then
		local ok = pcall(function()
			local json = hs:JSONEncode({version = 1, items = items})
			assert(#json <= 65536)
			writefile(path,json)
			assert(readfile(path) == json)
		end)
		if not ok then
			locale.bind(status, "Could not verify save")
			return
		end
	end
	profiles = items
	redraw()
	locale.bind(status, message, name)
end
local pending, deadline
nameBox:GetPropertyChangedSignal("Text"):Connect(function()
	highlight()
	pending = nil
end)
local function act(action)
	local name = nameBox.Text:match("^%s*(.-)%s*$")
	if not validName(name) then locale.bind(status, "Enter a name (1-64 bytes)") return end
	if nameBox.Text ~= name then nameBox.Text = name end
	local exists = profiles[name] ~= nil
	if action ~= "Save" and not exists then locale.bind(status, "Profile not found") return end
	if action == "Load" then
		pending = nil
		local item = profiles[name]
		locale.use(item.language)
		requested = item.zoom or 100
		fitMenu()
		window:Place(item.x,item.y)
		themeName = item.theme or "Lime"
		menuKey = item.key or "RightShift"
		showMark = item.watermark ~= false
		hud.restore(item.hud)
		extras.restore(item.display)
		blurOn = item.blurOn ~= false
		window:SetBlur(item.blur)
		applyAppearance()
		locale.bind(status, "Loaded: %s", name)
		redraw()
		return
	end
	local key = action .. "/" .. name
	if exists and (pending ~= key or os.clock() > deadline) then
		pending, deadline = key, os.clock() + 4
		locale.bind(status, action == "Save" and "Click Save again to overwrite" or "Click Delete again to confirm")
		return
	end
	pending = nil
	local items = table.clone(profiles)
	if action == "Delete" then
		items[name] = nil
		commit(items,"Deleted: %s", name)
	else
		local count = 0
		for _ in pairs(items) do count += 1 end
		if not exists and count >= 100 then locale.bind(status, "Limit: 100 profiles") return end
		local pos = window.frame.Position
		items[name] = {
			zoom = requested, theme = themeName, language = locale.code, key = menuKey,
			watermark = showMark, hud = hud.snapshot(), display = extras.snapshot(),
			blur = blurStrength, blurOn = blurOn,
			x = pos.X.Offset, y = pos.Y.Offset,
		}
		commit(items,"Saved: %s", name)
	end
end
save.Activated:Connect(function() if utility.menuMoved then return end  act("Save") end)
loadButton.Activated:Connect(function() if utility.menuMoved then return end  act("Load") end)
remove.Activated:Connect(function() if utility.menuMoved then return end  act("Delete") end)
redraw()

nameBox.FocusLost:Connect(function(enterPressed)
	utility.is_dragging_blocked = false
	nameBox.BorderColor3 = Color3.new(0,0,0)
	if enterPressed and not unloaded then act("Save") end
end)
local refresh = button(panel,"Refresh",20,395,212)
refresh.Activated:Connect(function() if utility.menuMoved then return end 
	pending = nil
	if disk then
		local ok, items = pcall(readProfiles)
		if not ok then
			locale.bind(status, "Read failed. Profiles unchanged.")
			return
		end
		profiles = items
	end
	redraw()
	locale.bind(status, disk and "Profiles refreshed" or "Session list refreshed")
end)
local guide = window:getTab(8):newSection({name="Profiles",is_changeable=false,scale=0.46})
guide.frame.Position = UDim2.new(0.5,9,0,102)
local guideText = label(guide.content,
	"Profiles store keys, modes, menu, HUD, effects and Studio settings. Held and toggled states reset on load.\n\nIn Studio the profiles stay in memory for the current session.\n\nClick Save twice to replace a profile. Delete also asks for a second click.",16,16,219)
guideText.TextWrapped = true
guideText.TextYAlignment = Enum.TextYAlignment.Top
guideText.TextColor3 = dim
guideText.Size = UDim2.fromOffset(220,190)
local unloadButton = button(panel,"Unload",20,427,212)
unloadButton.Activated:Connect(function() if utility.menuMoved then return end 
	window:Unload()
end)

task.wait(5)
if unloaded then return end






local DopamineEngine
do
    local ok, result = pcall(function()
        local flagCallbacks = {}

        
        
        local function makeStub()
            local node = {}
            setmetatable(node, {
                __index = function(self, key)
                    return function(_, a)
                        if type(a) == "table" and a.Flag and type(a.Callback) == "function" then
                            local list = flagCallbacks[a.Flag]
                            if not list then
                                list = {}
                                flagCallbacks[a.Flag] = list
                            end
                            list[#list + 1] = a.Callback
                        end
                        return self
                    end
                end,
            })
            return node
        end

        local holderParent
        pcall(function() holderParent = game:GetService("CoreGui") end)
        pcall(function()
            if type(gethui) == "function" then
                local h = gethui()
                if h then holderParent = h end
            end
        end)
        if not holderParent then
            pcall(function() holderParent = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui", 5) end)
        end
        local holder = Instance.new("ScreenGui")
        holder.Name = "DopamineHolder"
        holder.ResetOnSpawn = false
        holder.IgnoreGuiInset = true
        holder.DisplayOrder = 10
        if holderParent then holder.Parent = holderParent end

        local libraryFont
        pcall(function()
            libraryFont = Font.fromEnum(Enum.Font.Code)
        end)
        pcall(function()
            local f = Font.new("rbxasset://fonts/families/RobotoMono.json")
            local probe = Instance.new("TextLabel")
            probe.FontFace = f
            probe:Destroy()
            libraryFont = f
        end)
        if not libraryFont then libraryFont = Enum.Font.Code end

        local Library = {
            Theme = setmetatable({Accent = palette.Lime, Text = tint.name}, { __index = function() return Color3.fromRGB(200, 200, 200) end }),
            Font = libraryFont,
            Holder = { Instance = holder },
            Notification = function() end,
        }
        local rootStub = makeStub()
        function Library:Window(_) return rootStub end
        function Library:Watermark(_) return rootStub end
        function Library:KeybindList() return rootStub end
        function Library:CreateSettingsPage() return rootStub end

        
        local _origGetGenv = (type(getgenv) == "function") and getgenv or nil
        local getgenv = _origGetGenv or function() return _G end
        local cloneref = (type(cloneref) == "function") and cloneref or function(o) return o end
        local getgc = (type(getgc) == "function") and getgc or function() return {} end
        local hookfunction = (type(hookfunction) == "function") and hookfunction or function(orig, _) return orig end
        local hookmetamethod = (type(hookmetamethod) == "function") and hookmetamethod or function() return nil end
        local newcclosure = (type(newcclosure) == "function") and newcclosure or function(f) return f end
        local checkcaller = (type(checkcaller) == "function") and checkcaller or function() return false end
        local getnamecallmethod = (type(getnamecallmethod) == "function") and getnamecallmethod or function() return nil end
        local sethiddenproperty = (type(sethiddenproperty) == "function") and sethiddenproperty or function() return true end
        local setfflag = (type(setfflag) == "function") and setfflag or function() end
        local identifyexecutor = (type(identifyexecutor) == "function") and identifyexecutor or function() return "unknown" end

        local function _safeHui()
            local ok, g = pcall(function()
                if type(gethui) == "function" then return gethui() end
            end)
            if ok and g then return g end
            local ok2, cg = pcall(function() return game:GetService("CoreGui") end)
            if ok2 and cg then return cg end
            local ok3, pg = pcall(function()
                local lp = game:GetService("Players").LocalPlayer
                return lp and lp:FindFirstChild("PlayerGui")
            end)
            if ok3 and pg then return pg end
            return nil
        end
        local gethui = function() return _safeHui() end

        local _raycastExclude = nil
        pcall(function() _raycastExclude = Enum.RaycastFilterType.Exclude end)
        if not _raycastExclude then
            pcall(function() _raycastExclude = Enum.RaycastFilterType.Blacklist end)
        end

        local _loadErrors = {}
        local function _recordErr(where, err)
            local msg = tostring(where) .. ": " .. tostring(err)
            _loadErrors[#_loadErrors + 1] = msg
            pcall(warn, "[skeet+dopamine] " .. msg)
            pcall(function() getgenv().SkeetDopamineErrors = _loadErrors end)
        end

        local Drawing = Drawing
        local function _dummyDrawingObj()
            return setmetatable({}, {
                __index = function(_, k)
                    if k == "Remove" or k == "Destroy" then return function() end end
                    if k == "TextBounds" then return Vector2.new(0, 0) end
                    if k == "Size" or k == "Position" then return Vector2.new(0, 0) end
                    if k == "Visible" or k == "Filled" then return false end
                    if k == "Color" then return Color3.new(1, 1, 1) end
                    return 0
                end,
                __newindex = rawset,
            })
        end
        do
            local hasDrawing = false
            pcall(function()
                hasDrawing = type(Drawing) == "table" and type(Drawing.new) == "function"
            end)
            if not hasDrawing then
                Drawing = {
                    new = function(_)
                        return _dummyDrawingObj()
                    end,
                }
            end
        end
        local function _safeDrawingNew(...)
            local f = Drawing and Drawing.new
            if type(f) == "function" then
                local ok, obj = pcall(f, ...)
                if ok and obj ~= nil then return obj end
            end
            return _dummyDrawingObj()
        end

        local _rsService = cloneref(game:GetService("ReplicatedStorage"))
        local _moduleCache = {}
        local function _makeDummyModule(name)
            local noop = function() end
            return setmetatable({ __dummyModule = name }, {
                __index = function(_, k)
                    if k == "new" then return function() return {} end end
                    return noop
                end,
            })
        end
        local function _lookupChild(root, path)
            local cur = root
            for _, seg in ipairs(path) do
                if not cur then return nil end
                local ok, nxt = pcall(function() return cur:FindFirstChild(seg) end)
                if not ok or not nxt then return nil end
                cur = nxt
            end
            return cur
        end
        local function safeChildPath(root, path)
            return _lookupChild(root, path)
        end
        local function _requireCandidate(inst)
            if not inst then return nil, "not found" end
            local ok, mod = pcall(require, inst)
            if ok and mod ~= nil then
                if type(mod) == "table" then return mod end
                return { __module = mod }
            end
            return nil, mod
        end
        local function safeRequirePath(root, path, label)
            label = label or path[#path]
            if _moduleCache[label] ~= nil then return _moduleCache[label] end
            local err
            local mod
            mod, err = _requireCandidate(_lookupChild(root, path))
            if mod == nil then
                local leaf = path[#path]
                local scanned = {}
                local roots = { root }
                if root ~= _rsService then table.insert(roots, _rsService) end
                for _, r in ipairs(roots) do
                    local okDesc, desc = pcall(function() return r:GetDescendants() end)
                    if okDesc and type(desc) == "table" then
                        for _, d in ipairs(desc) do
                            if not scanned[d] and d.Name == leaf then
                                local isModule = false
                                pcall(function() isModule = d:IsA("ModuleScript") end)
                                if isModule then
                                    scanned[d] = true
                                    local m, e = _requireCandidate(d)
                                    if m ~= nil then mod = m; err = nil; break end
                                    if e then err = e end
                                end
                            end
                        end
                    end
                    if mod ~= nil then break end
                end
            end
            if mod == nil then
                _recordErr("require " .. tostring(label), err or "module not found")
                mod = _makeDummyModule(label)
            end
            _moduleCache[label] = mod
            return mod
        end



local Cheat = { GameName = "Rost Alpha", Modules = {}, Globals = {} }
local flags = {}
local config_flags = {}

function safeRun(func)
    local ok, err = xpcall(func, function(e) return e end)
    if not ok then
        local msg = tostring(err)
        pcall(function() Library:Notification(locale.text("Error") .. " | " .. tostring(msg), 5) end)
    end
end
    local Workspace = cloneref(game:GetService("Workspace"))
    local SoundService = game:GetService("SoundService")
    local run_service = cloneref(game:GetService("RunService"))
    local rs = cloneref(game:GetService("ReplicatedStorage"))
    local players = cloneref(game:GetService("Players"))
    local uis = cloneref(game:GetService("UserInputService"))
    local tween_service = cloneref(game:GetService("TweenService"))
    local stats = cloneref(game:GetService("Stats"))
    local get_team = cloneref(game:GetService("Teams"))
    local lighting = cloneref(game:GetService("Lighting"))
    local teams = get_team:GetTeams()
    local camera = Workspace["CurrentCamera"]
    local viewport_size = camera["ViewportSize"]
    local local_player = players["LocalPlayer"]
    local lplayer_name = local_player["Name"]
    local local_char = local_player.Character or local_player.CharacterAdded:Wait()
    Cheat.Globals.ClientCharacter = local_char
    local get_mouse = local_player:GetMouse()

    local color_correct = lighting:FindFirstChildOfClass("ColorCorrectionEffect")
            or cloneref(Instance.new("ColorCorrectionEffect", lighting))
    local fov_circle, sounds, tracs, snap_lines, skys = {}, {}, {}, {},  {};
    local info_viewer= {};
    local player = players.LocalPlayer

    local lighting_cache = {
        ClockTime = lighting.ClockTime,
        Ambient = lighting.Ambient,
        OutdoorAmbient = lighting.OutdoorAmbient
    }

    local player = local_player
    local character = nil
    local hrp = nil
    local humanoid = nil

    function waitForCharacter()
        character = player.Character or player.CharacterAdded:Wait()
        hrp = character:WaitForChild("HumanoidRootPart")
        humanoid = character:WaitForChild("Humanoid")
        Cheat.Globals.ClientCharacter = character
    end
    
    player.CharacterAdded:Connect(function()
        waitForCharacter()
        if Cheat.Globals.RaycastParams then
            Cheat.Globals.RaycastParams.FilterDescendantsInstances = {
                workspace.CurrentCamera,
                Cheat.Globals.ClientCharacter,
            }
        end
    end)
local run = game:GetService("RunService")
local uis = game:GetService("UserInputService")
local localPlayer = game:GetService("Players").LocalPlayer
local camera = workspace.CurrentCamera
local Character

run.Heartbeat:Connect(function(Delta)
	Character = localPlayer.Character
	local Root = Character and Character:FindFirstChild("HumanoidRootPart")
	local Humanoid = Character and Character:FindFirstChildOfClass("Humanoid")

	local IsFlying = false
	if Humanoid and Root then 
		if flags["FlyEnabled"] and flags["FlyKeybind"] and flags["FlyKeybind"].active then
			IsFlying = true
			task.spawn(function()
				if Humanoid and Humanoid.Health > 0 then
					local speedMult = flags["FlySpeed"] or 1
					local currentDelta = Delta * speedMult * 3
					local MoveVector = Humanoid.MoveDirection

					if uis:IsKeyDown(Enum.KeyCode.E) then
						MoveVector = MoveVector + Vector3.new(0, 1, 0)
					end
					if uis:IsKeyDown(Enum.KeyCode.LeftControl) then
						MoveVector = MoveVector + Vector3.new(0, -1, 0)
					end
					if uis:IsKeyDown(Enum.KeyCode.W) then
						MoveVector = MoveVector + Vector3.new(0, camera.CFrame.LookVector.Y, 0)
					end
					if uis:IsKeyDown(Enum.KeyCode.S) then
						MoveVector = MoveVector + Vector3.new(0, -camera.CFrame.LookVector.Y, 0)
					end

					local MovementDelta = MoveVector * currentDelta
					local Position = Root.CFrame.Position + MovementDelta
					Humanoid.PlatformStand = false
					Root.Velocity = Vector3.zero
					Root.CFrame = CFrame.new(Position, Position + Vector3.new(camera.CFrame.LookVector.X, 0, camera.CFrame.LookVector.Z))
				end
			end)
		end

		if flags["FlyEnabled"] and IsFlying then
			local Origin = Root.Position
			local rayParams = RaycastParams.new()
			rayParams.FilterType = _raycastExclude
			rayParams.FilterDescendantsInstances = {Character}
			rayParams.IgnoreWater = true
			
			local Result = workspace:Raycast(Origin, Vector3.new(0, -1000, 0), rayParams)
			if Result and Result.Distance > 12 then
				task.spawn(function()
					local OldVel = Root.Velocity
					for _, Part in ipairs(Character:GetChildren()) do
						if Part:IsA("BasePart") or Part:IsA("MeshPart") then
							Part.Velocity = Vector3.new(0, -9999, 0)
						end
					end
					run.RenderStepped:Wait()
					for _, Part in ipairs(Character:GetChildren()) do
						if Part:IsA("BasePart") or Part:IsA("MeshPart") then
							Part.Velocity = OldVel
						end
					end
				end)
			end
		end
	end
end)
    local chams_textures = {
        ["Scan"] = "rbxassetid://9305457875",
        ["Scanning-hexagon"] = "rbxassetid://89067318",
        ["Hexagon"] = "rbxassetid://2930247814",
        ["Alien"] = "rbxassetid://459487304",
        ["Triangles"] = "rbxassetid://1478668577",
        ["Illusion"] = "rbxassetid://5841714970",
        ["Ground"] = "rbxassetid://11619804506",
        ["Lasers"] = "rbxassetid://398330154",
        ["Player"] = "rbxassetid://4504366173",
        ["Stars"] = "rbxassetid://4952604311",
        ["Lidar"] = "rbxassetid://965496575",
        ["Pixels"] = "rbxassetid://140652787",
        ["Pixels2"] = "rbxassetid://11780157037",
        ["Lidar2"] = "rbxassetid://13173535584",
        ["CityScan"] = "rbxassetid://951824492",
        ["Clouds"] = "rbxassetid://1723973648",
        ["Rainbow"] = "rbxassetid://10037165803",
        ["Scanning"] = "rbxassetid://5843010904",
        ["Groove"] = "rbxassetid://10785404176",
        ["Waves"] = "rbxassetid://6151763633",
        ["Corrupted"] = "rbxassetid://1212976946",
        ["Tiles"] = "rbxassetid://85065287",
        ["Netflix"] = "rbxassetid://8313072955",
        ["Circle"] = "rbxassetid://13996983074",
        ["Web"] = "rbxassetid://301464986",
        ["Swirl"] = "rbxassetid://8133639623",
        ["Scratches"] = "rbxassetid://4952604311",
        ["Webz"] = "rbxassetid://14410238962",
        ["Pixels3"] = "rbxassetid://12561493608",
        ["Outline"] = "rbxassetid://12361388066",
        ["Webz2"] = "rbxassetid://12646281757",
        ["Outline2"] = "rbxassetid://5125811022",
        ["Akatsuki"] = "rbxassetid://10913193650",
        ["America"] = "rbxassetid://936775406",
        ["Shield Forcefield"] = "rbxassetid://361073795",
        ["Water"] = "rbxasset://textures/water/normal_21.dds",
    };

    local targetutil = {entry = nil, closest_part = nil, hasshot = false}

    local skyboxes = {
        ["Blue Sky"] = { "591058823", "591059876", "591058104", "591057861", "591057625", "591059642" },
        ["Vaporwave"] = { "1417494030", "1417494146", "1417494253", "1417494402", "1417494499", "1417494643" },
        ["Redshift"] = { "401664839", "401664862", "401664960", "401664881", "401664901", "401664936" },
        ["Blaze"] = { "150939022", "150939038", "150939047", "150939056", "150939063", "150939082" },
        ["Among Us"] = { "5752463190", "5752463190", "5752463190", "5752463190", "5752463190", "5752463190" },
        ["Dark Night"] = { "6285719338", "6285721078", "6285722964", "6285724682", "6285726335", "6285730635" },
        ["Bright Pink"] = { "271042516", "271077243", "271042556", "271042310", "271042467", "271077958" },
        ["Purple Sky"] = { "570557514", "570557775", "570557559", "570557620", "570557672", "570557727" },
        ["Galaxy"] = { "15125283003", "15125281008", "15125277539", "15125279325", "15125274388", "15125275800" },
        ["Pinky Sky"] = { "11427769401", "11427770685", "11427769401", "11427769401", "11427769401", "11427771954" },
    }

    local hit_sounds = {
        ["Dink"]      = "rbxassetid://988593556";
        ["TF2"]       = "rbxassetid://8255306220";
        ["Gamesense"] = "rbxassetid://4817809188";
        ["Rust"]      = "rbxassetid://1255040462";
        ["Neverlose"] = "rbxassetid://8726881116";
        ["Bubble"]    = "rbxassetid://198598793";
        ["Quake"]     = "rbxassetid://1455817260";
        ["Among-Us"]  = "rbxassetid://7227567562";
        ["Ding"]      = "rbxassetid://2868331684";
        ["Minecraft"] = "rbxassetid://6361963422";
        ["Blackout"]  = "rbxassetid://3748776946";
        ["Osu"]       = "rbxassetid://7151989073";
        ["UWU"]       = "rbxassetid://8679659744";
    };

    local tracers_ids = {
        ["Double Helix"] = "rbxassetid://1134824633", 
        ["Electric"] = "rbxassetid://446111271",
        ["Electric + Glow"] = "rbxassetid://5864341017", 
        ["Fade"] = "rbxassetid://7136858729",
        ["Pulsate"] = "rbxassetid://5889875399", 
        ["Red Lazer"] = "rbxassetid://6333823534", 
        ["Smoke"] = "rbxassetid://3517446796", 
        ["Warp"] = "rbxassetid://7151778302", 
        ["1"] = "rbxassetid://9150663556",
        ["2"] = "rbxassetid://2950987173",
        ["3"] = "rbxassetid://6511613786",
    };

    for name in pairs(tracers_ids) do 
        table.insert(tracs, name) 
    end;

    for v in pairs(skyboxes) do
        table.insert(skys, v)
    end

    for name in pairs(hit_sounds) do 
        table.insert(sounds, name) 
    end;

local freecam = {
    enabled = false,
    pitch = 0,
    yaw = 0,
    keys = {},
    old_type = Enum.CameraType.Custom,
    old_behavior = Enum.MouseBehavior.Default,
}

local entry, closest_part
local target_frame = {
    target = {
        entry = nil,
        part = nil,
        distance = math.huge,
    },
}   
local highlight_player = nil
local player_esp = {
    player_cache = {},
    drawing_cache = {},

    childadded_connections = {},
    childremoved_connections = {},
    functions = {},
}

local platform = Instance.new("Part")
platform.Size = Vector3.new(2, 0.1, 2)
platform.Anchored = true
platform.BrickColor = BrickColor.new("Black")
platform.CanCollide = true
platform.Name = "Platform"
platform.Parent = Workspace
platform.Transparency = 1

local xere = 0.2
local yere = -1
local zere = -2
local rotX = 0
local rotY = 0
local rotZ = 0
local viewenabal = false

local selected_sound = "rbxassetid://8255306220"
local newId = hit_sounds[selected_sound]

function getSoundId(sound)
	if not sound:IsA("Sound") then
		return false
	end

	local name = sound.Name:lower()

	if name:find("headshot") then
		return true
	end

	if name:find("hit") then
		return true
	end

	return false
end

function replaceSounds(root)
	if not root then return end
    if not flags["Hitsounds"] then return end

	for _, inst in ipairs(root:GetDescendants()) do
		if inst:IsA("Sound") then
			local name = inst.Name:lower()
            local should = getSoundId(inst)
			if newId and inst.SoundId ~= newId and should then
				inst.SoundId = newId
			end
		end
	end
end

function onCharacterAdded(character)
    character.ChildAdded:Connect(function(child)
        if child:IsA("Tool") then
            if flags["Hitsounds"] then
                replaceSounds(child)
            end
        end
    end)
end

if local_player.Character then
    onCharacterAdded(local_player.Character)
end

local_player.CharacterAdded:Connect(onCharacterAdded)

local RunHandler = safeRequirePath(rs, { "Modules", "RunHandler" }, "RunHandler")
pcall(function() RunHandler.CanRun = true end)
pcall(function() hookfunction(RunHandler.stopRun, function() return end) end)

run_service.RenderStepped:Connect(function()
	if flags["NoJumpi"] then
		if not jumpScript or not jumpScript.Parent then
			jumpScript = local_player.PlayerGui:FindFirstChild("JumpCooldown")
		end
		if jumpScript and not jumpScript.Disabled then
			jumpScript.Disabled = true
		end
	elseif jumpScript then
		jumpScript.Disabled = false
		jumpScript = nil
	end
end)

local_player.CharacterAdded:Connect(function()
    jumpScript = nil
end)

local Recoil = safeRequirePath(rs, { "Gun", "Scripts", "RecoilHandler" }, "RecoilHandler")

local originalNextStep = Recoil.nextStep
local hooky = false

function applyRecoilHook()
	if hooky then return end
	hooky = true

	Recoil.nextStep = function(self, ...)
		if flags["NoRecoil"] then
			return
		else
            return originalNextStep(self, ...)
        end
	end
end

function removeRecoilHook()
	if not hooky then return end
	hooky = false
	Recoil.nextStep = originalNextStep
end

local hooksEnabled = false

local FAKE_PITCH_ENABLED = false

local GunClient = safeRequirePath(rs, { "Gun", "Scripts", "GunClient" }, "GunClient")
local ToolClient = safeRequirePath(rs, { "Tool", "Scripts", "ToolClient" }, "ToolClient")
local originalGunUpdate = type(GunClient.updateServerCharacterRotation) == "function" and GunClient.updateServerCharacterRotation or function() end
local originalToolUpdate = type(ToolClient.updateServerCharacterRotation) == "function" and ToolClient.updateServerCharacterRotation or function() end

local function getJitterPitch()
    local values = {
        math.rad(-89),
        math.rad(89),
        math.rad(-70),
        math.rad(70),
        math.rad(-45),
        math.rad(45)
    }
    return values[math.random(1, #values)]
end

local HARD_PITCHES = {
    -89, 
     89, 
    -70,
     70,
    -45,
     45
}

local Remotes = safeChildPath(rs, { "Tool", "Remotes" })
local _remotesOk = false
if Remotes then pcall(function() _remotesOk = Remotes.UpdateCharacterRotation ~= nil end) end
if not _remotesOk then Remotes = { UpdateCharacterRotation = { FireServer = function() end } } end

local function gunHook(self, ...)
    if not FAKE_PITCH_ENABLED then
        return originalGunUpdate(self, ...)
    end

    local realCFrame = camera.CFrame

    local fakeCFrame =
        CFrame.new(realCFrame.Position)
        * CFrame.Angles(getJitterPitch(), 0, 0)

    camera.CFrame = fakeCFrame
    local result = originalGunUpdate(self, ...)
    camera.CFrame = realCFrame

    return result
end

local function toolHook(self)
    if not FAKE_PITCH_ENABLED or not self or not self.Id then
        return originalToolUpdate(self)
    end

    local fakePitch = math.rad(HARD_PITCHES[math.random(1, #HARD_PITCHES)])

    local buf = buffer.create(8)
    buffer.writeu32(buf, 0, self.Id)
    buffer.writef32(buf, 4, fakePitch)

    Remotes.UpdateCharacterRotation:FireServer(buf)
end

function EnableFakePitch()
    if hooksEnabled then return end
    hooksEnabled = true
    FAKE_PITCH_ENABLED = true

    GunClient.updateServerCharacterRotation = gunHook
    ToolClient.updateServerCharacterRotation = toolHook
end

function DisableFakePitch()
    if not hooksEnabled then return end
    hooksEnabled = false
    FAKE_PITCH_ENABLED = false

    GunClient.updateServerCharacterRotation = originalGunUpdate
    ToolClient.updateServerCharacterRotation = originalToolUpdate
end

GunBase = safeRequirePath(rs, { "Gun", "Scripts", "GunBase" }, "GunBase")
originalcanFire = type(GunBase.canFire) == "function" and GunBase.canFire or function() return false end
originalfire = type(GunBase.fire) == "function" and GunBase.fire or function() end

hooked = false

do
    local _reloadGui = Instance.new("ScreenGui")
    _reloadGui.Name = "ReloadIndicator"
    _reloadGui.ResetOnSpawn = false
    _reloadGui.IgnoreGuiInset = true
    _reloadGui.DisplayOrder = 998
    _reloadGui.Parent = _safeHui()

    local _reloadHolder = Instance.new("Frame")
    _reloadHolder.Name = "ReloadHolder"
    _reloadHolder.AnchorPoint = Vector2.new(0.5, 1)
    _reloadHolder.Position = UDim2.new(0.5, 0, 1, -80)
    _reloadHolder.Size = UDim2.new(0, 160, 0, 16)
    _reloadHolder.BackgroundTransparency = 1
    _reloadHolder.Visible = false
    _reloadHolder.Parent = _reloadGui

    local _reloadBg = Instance.new("Frame")
    _reloadBg.Size = UDim2.new(1, 0, 0, 6)
    _reloadBg.Position = UDim2.new(0, 0, 0.5, -3)
    _reloadBg.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
    _reloadBg.BorderSizePixel = 0
    _reloadBg.Parent = _reloadHolder
    local _bgCorner = Instance.new("UICorner"); _bgCorner.CornerRadius = UDim.new(1,0); _bgCorner.Parent = _reloadBg
    local _bgStroke = Instance.new("UIStroke"); _bgStroke.Color = Color3.fromRGB(0,0,0); _bgStroke.Thickness = 1; _bgStroke.Parent = _reloadBg

    local _reloadFill = Instance.new("Frame")
    _reloadFill.Size = UDim2.new(0, 0, 1, 0)
    _reloadFill.BackgroundColor3 = Color3.fromRGB(255, 200, 50)
    _reloadFill.BorderSizePixel = 0
    _reloadFill.Parent = _reloadBg
    local _fillCorner = Instance.new("UICorner"); _fillCorner.CornerRadius = UDim.new(1,0); _fillCorner.Parent = _reloadFill

    local _reloadStart = 0
    local _reloadDuration = 0
    local _isReloading = false
    local _lastReloadEnd = 0
    local _hookedTriggered = false

    local function _hookReload(base)
        local origReload = base.reload or base.Reload or base.startReload or base.beginReload
        if not origReload then return end
        local hooked_name = base.reload and "reload" or base.Reload and "Reload" or base.startReload and "startReload" or "beginReload"
        local orig = base[hooked_name]
        base[hooked_name] = function(self, ...)
            local dur = rawget(self, "ReloadTime") or rawget(self, "ReloadDuration")
                     or rawget(self, "reload_time") or rawget(self, "reloadTime") or 2
            _reloadStart    = tick()
            _reloadDuration = dur
            _isReloading    = true
            _hookedTriggered = true
            local result = orig(self, ...)
            return result
        end
    end
    pcall(_hookReload, GunBase)

    run_service.Heartbeat:Connect(function()
        if not flags["ReloadIndicator"] then
            _reloadHolder.Visible = false
            return
        end

        if _isReloading then
            local elapsed = tick() - _reloadStart
            local progress = math.clamp(elapsed / math.max(_reloadDuration, 0.01), 0, 1)

            if progress >= 1 then
                _isReloading = false
                _hookedTriggered = false
                _lastReloadEnd = tick()
                _reloadHolder.Visible = false
                return
            end

            _reloadHolder.Visible = true
            _reloadFill.Size = UDim2.new(progress, 0, 1, 0)

            _reloadFill.BackgroundColor3 = Color3.fromRGB(
                math.floor(255 * (1 - progress) + 0.5),
                math.floor(180 + 75 * progress + 0.5),
                50
            )
        else
            _reloadHolder.Visible = false
        end
    end)

    getgenv()._reloadGetCache = function() return _gunCache end
end

function applyHooks()
	if hooked then return end
	hooked = true
	GunBase.canFire = function(self)
		if flags["ForceShoot"] then
			return true
		end
		return originalcanFire(self)
	end
end

function removeHooks()
	if not hooked then return end
	hooked = false
	GunBase.canFire = originalcanFire
end

local function _buildCaches()
    if _isScanning then return end
    _isScanning = true
    
    task.spawn(function()
        _gunCache = {}
        _meleeCache = {}
        
        for _, v in pairs(getgc(true)) do
            if type(v) == "table" then
                if rawget(v, "FireDelay") ~= nil and rawget(v, "FiringOnCooldown") ~= nil and rawget(v, "OwnerPlayer") ~= nil then
                    table.insert(_gunCache, v)
                end
                
                if rawget(v, "UseDelay") ~= nil and rawget(v, "Range") ~= nil and rawget(v, "UsingOnCooldown") ~= nil and rawget(v, "Destroyed") ~= true then
                    table.insert(_meleeCache, v)
                end
            end
        end
        
        _cachesBuilt = true
        _isScanning = false
    end)
end

local _gunBaseDelay = {}
local _meleeBaseDelay = {}

local function _applyMods()
    if not _cachesBuilt then return end
    
    if flags["gun firerate"] == true or flags["gun auto"] == true then
        local mult = flags["rapid fire speed"] or 3
        for _, v in ipairs(_gunCache) do
            pcall(function()
                local base = _gunBaseDelay[v] or rawget(v, "FireDelay") or 0.2
                _gunBaseDelay[v] = base
                if flags["gun firerate"] == true then
                    local delay = base / mult
                    rawset(v, "FireDelay", delay)
                    if rawget(v, "FireRate") ~= nil then
                        rawset(v, "FireRate", math.floor(1 / delay))
                    end
                    rawset(v, "FiringOnCooldown", false)
                end
                if flags["gun auto"] == true then
                    if rawget(v, "FiringType") ~= nil then rawset(v, "FiringType", 2) end
                    if rawget(v, "FireMode") ~= nil then rawset(v, "FireMode", "Auto") end
                    if rawget(v, "Auto") ~= nil then rawset(v, "Auto", true) end
                end
            end)
        end
    end

    if flags["MeleeMods"] then        local mult = flags["MeleeSwingSpeed"] or 3
        local rng = flags["MeleeSwingRange"] or 5
        for _, v in ipairs(_meleeCache) do
            pcall(function()
                if rawget(v, "Destroyed") == true then return end
                local base = _meleeBaseDelay[v] or rawget(v, "UseDelay") or 0.5
                _meleeBaseDelay[v] = base
                local delay = base / mult
                rawset(v, "UseDelay", delay)
                rawset(v, "UseTime", delay)
                rawset(v, "Range", rng)
                rawset(v, "CharacterRange", rng)
                rawset(v, "UsingOnCooldown", false)
            end)
        end
    end
end

local function _setupTriggers(char)
    char.ChildAdded:Connect(function(child)
        if child:IsA("Tool") then
            task.wait(0.1)
            _buildCaches()
        end
    end)
end

if local_player.Character then
    _setupTriggers(local_player.Character)
    _buildCaches()
end

local_player.CharacterAdded:Connect(function(char)
    _cachesBuilt = false
    _setupTriggers(char)
    _buildCaches()
end)

local_player.OnTeleport:Connect(function()
   _cachesBuilt = false 
end)

run_service.Heartbeat:Connect(_applyMods)

getgenv()._reloadGetCache = function() return _gunCache end

do
    local _origFireBase = GunBase.fire

    GunBase.fire = function(self, ...)
        if flags["ForceShoot"] then
            self.FiringOnCooldown = false
        end

        if getgenv().silent and closest_part then
            local args = {...}
            local patched = false

            for i, v in ipairs(args) do
                if typeof(v) == "Vector3" and not patched then
                    local pos =
                        Cheat.Globals.ManipulationPosition
                        or (closest_part.Position + Vector3.new(0, 1.5, 0))

                    args[i] = pos
                    patched = true

                elseif typeof(v) == "buffer" and not patched then
                    local pos =
                        Cheat.Globals.ManipulationPosition
                        or (closest_part.Position + Vector3.new(0, 1.5, 0))

                    pcall(function()
                        buffer.writef32(v, 4,  pos.X)
                        buffer.writef32(v, 8,  pos.Y)
                        buffer.writef32(v, 12, pos.Z)
                    end)

                    patched = true
                end
            end

            if patched then
                return _origFireBase(self, table.unpack(args))
            end
        end

        return _origFireBase(self, ...)
    end
end

Settings = {
    Hemp = {
        Enabled = false,
        Color = tint.hemp,
        MaxDistance = 300
    },

    iron = {
        Enabled = false,
        Color = tint.iron,
        MaxDistance = 500
    },

    stone = {
        Enabled = false,
        Color = tint.stone,
        MaxDistance = 450
    },

    sulfur = {
        Enabled = false,
        Color = tint.sulfur,
        MaxDistance = 400
    }
}

local Configuration = {
    Visuals = {
        PlayerArmorInfoWindow = false
    }
}

local StaffListFrame = nil

do
    local _players = game:GetService("Players")
    local _lp = _players.LocalPlayer
    local TextService = game:GetService("TextService")

    local GROUP_ID = 15631191
    local HIGH_ROLES = { Admin = true, ["Admin+"] = true, Bob = true }
    local detected = {}
    local staffLabels = {}

    local StaffList = Instance.new("Frame")
    StaffList.Name = "AdminList"
    StaffList.Parent = Library.Holder.Instance
    StaffList.AnchorPoint = Vector2.new(0, 0.5)
    StaffList.Position = UDim2.new(0, 12, 0.5, 105) 
    StaffList.Size = UDim2.new(0, 116, 0, 32)
    StaffList.BackgroundColor3 = Library.Theme["Background 2"] or Library.Theme.Background
    StaffList.BorderColor3 = Color3.fromRGB(0, 0, 0)
    StaffList.BorderSizePixel = 0
    StaffList.Visible = false
    StaffListFrame = StaffList
    
    local dragging = false
    local dragstart, startPos
    
    StaffList.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = true
            dragstart = input.Position
            startPos = StaffList.Position
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then
                    dragging = false
                end
            end)
        end
    end)
    
    game:GetService("UserInputService").InputChanged:Connect(function(input)
        if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
            local delta = input.Position - dragstart
            StaffList.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
        end
    end)
    
    local Liner = Instance.new("Frame")
    Liner.Parent = StaffList
    Liner.Position = UDim2.new(0, -9, 0, -9)
    Liner.Size = UDim2.new(1, 18, 0, 2)
    Liner.BorderSizePixel = 0
    Liner.BackgroundColor3 = Library.Theme.Accent
    
    local Glow = Instance.new("ImageLabel")
    Glow.Parent = Liner
    Glow.ImageColor3 = Library.Theme.Accent
    Glow.ScaleType = Enum.ScaleType.Slice
    Glow.ImageTransparency = 0.5
    Glow.BorderColor3 = Color3.fromRGB(0, 0, 0)
    Glow.BackgroundColor3 = Library.Theme.Accent
    Glow.Size = UDim2.new(0, 113, 1, 8)
    Glow.AnchorPoint = Vector2.new(0.5, 0.5)
    Glow.Image = "rbxassetid://18245826428"
    Glow.BackgroundTransparency = 1
    Glow.Position = UDim2.new(0.5, 0, 0.5, 0)
    Glow.ZIndex = 2
    Glow.BorderSizePixel = 0
    Glow.SliceCenter = Rect.new(Vector2.new(21, 21), Vector2.new(79, 79))
    
    local Title = Instance.new("TextLabel")
    Title.AutoLocalize = false
    Title.Parent = StaffList
    Title.FontFace = Library.Font
    Title.TextColor3 = Library.Theme.Text
    locale.bind(Title, "Admin Online")
    Title.Size = UDim2.new(0, 0, 0, 15)
    Title.BackgroundTransparency = 1
    Title.BorderSizePixel = 0
    Title.TextXAlignment = Enum.TextXAlignment.Left
    Title.AutomaticSize = Enum.AutomaticSize.X
    Title.TextSize = 14
    
    local Liner2 = Instance.new("Frame")
    Liner2.Parent = StaffList
    Liner2.Position = UDim2.new(0, 0, 0, 21)
    Liner2.Size = UDim2.new(1, 0, 0, 1)
    Liner2.BorderSizePixel = 0
    Liner2.BackgroundColor3 = Library.Theme.Border
    
    local Content = Instance.new("Frame")
    Content.Parent = StaffList
    Content.BackgroundTransparency = 1
    Content.Position = UDim2.new(0, 0, 0, 28)
    Content.Size = UDim2.new(1, 0, 0, 0)
    Content.AutomaticSize = Enum.AutomaticSize.Y
    
    local contentLayout = Instance.new("UIListLayout")
    contentLayout.SortOrder = Enum.SortOrder.LayoutOrder
    contentLayout.Padding = UDim.new(0, 4)
    contentLayout.Parent = Content
    
    local padding = Instance.new("UIPadding")
    padding.PaddingTop = UDim.new(0, 9)
    padding.PaddingBottom = UDim.new(0, 18)
    padding.PaddingRight = UDim.new(0, 9)
    padding.PaddingLeft = UDim.new(0, 9)
    padding.Parent = StaffList
    
    local outlineStroke = Instance.new("UIStroke")
    outlineStroke.Color = Library.Theme.Border
    outlineStroke.Thickness = 1
    outlineStroke.LineJoinMode = Enum.LineJoinMode.Miter
    outlineStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    outlineStroke.Parent = StaffList
    
    local StatusLabel = Instance.new("TextLabel")
    StatusLabel.AutoLocalize = false
    StatusLabel.Parent = Content
    StatusLabel.FontFace = Library.Font
    StatusLabel.TextColor3 = Library.Theme.Text
    locale.bind(StatusLabel, "0 admin online")
    StatusLabel.BackgroundTransparency = 1
    StatusLabel.Size = UDim2.new(0, 0, 0, 15)
    StatusLabel.AutomaticSize = Enum.AutomaticSize.X
    StatusLabel.TextSize = 14
    StatusLabel.TextTransparency = 0.4
    
    local function create(player, role)
        local label = Instance.new("TextLabel")
        label.AutoLocalize = false
        label.Parent = Content
        label.FontFace = Library.Font
        label.TextColor3 = Library.Theme.Text
        label.Text = player.Name .. " [" .. locale.text(role) .. "]"
        label.BackgroundTransparency = 1
        label.Size = UDim2.new(0, 0, 0, 15)
        label.AutomaticSize = Enum.AutomaticSize.X
        label.TextSize = 14
        label.TextTransparency = 0.4
        
        return label
    end
    
    local function measureText(text)
        local ok, size = pcall(function() return TextService:GetTextSize(text, 14, Library.Font, Vector2.new(1000, 1000)) end)
        if ok then return size.X end
        return 116
    end

    local function update()
        local count = 0
        for _ in pairs(detected) do count = count + 1 end
        
        StatusLabel.Visible = (count == 0)
        
        local maxW = math.max(measureText(Title.Text), measureText(StatusLabel.Text))
        for _, label in pairs(staffLabels) do
            maxW = math.max(maxW, measureText(label.Text))
        end
        local boxW = maxW + 18
        
        local contentH
        if count == 0 then
            contentH = 15
        else
            contentH = (count * 19) - 4
        end
        local boxH = 28 + contentH + 22
        StaffList.Size = UDim2.new(0, boxW, 0, boxH)
    end
    locale.onChange(function()
        for player, label in pairs(staffLabels) do
            local role = detected[player]
            if role then label.Text = player.Name .. " [" .. locale.text(role) .. "]" end
        end
        update()
    end)
    
    local function checkPlayer(p)
        if p == _lp then return end
        local success, role = pcall(function() return p:GetRoleInGroup(GROUP_ID) end)
        if success and HIGH_ROLES[role] then
            if not detected[p] then
                detected[p] = role
                local label = create(p, role)
                staffLabels[p] = label
                update()
            end
        end
    end
    
    local function removePlayer(p)
        if detected[p] then
            detected[p] = nil
            if staffLabels[p] then
                staffLabels[p]:Destroy()
                staffLabels[p] = nil
            end
            update()
        end
    end
    
    for _, p in ipairs(_players:GetPlayers()) do
        task.spawn(checkPlayer, p)
    end
    
    _players.PlayerAdded:Connect(checkPlayer)
    _players.PlayerRemoving:Connect(removePlayer)
    
    update()
end


do
    local markers = {}
    local folder = Instance.new("Folder")
    folder.Name = "ExplosionESP"
    folder.Parent = _safeHui()
    local pulse, elapsed = nil, 0
    local function remove(explosion, marker)
        marker.board:Destroy()
        marker.anchor:Destroy()
        markers[explosion] = nil
    end
    local function refreshRaids(dt)
        elapsed += dt
        if elapsed < 0.1 then return end
        elapsed = 0
        local now = os.clock()
        local char = local_player.Character
        local root = char and char:FindFirstChild("HumanoidRootPart")
        local color = flags["giganigacolar"] and flags["giganigacolar"].Color or tint.raid
        for explosion, marker in pairs(markers) do
            if not flags["BoomNigar"] or not marker.anchor.Parent or now - marker.start >= (flags["lifelife"] or 15) then
                remove(explosion, marker)
            elseif root then
                local distance = math.round((root.Position - marker.anchor.Position).Magnitude)
                if marker.distance ~= distance or marker.language ~= locale.code then
                    marker.distance, marker.language = distance, locale.code
                    marker.label.Text = locale.text("Explosion\n%dm"):format(distance)
                end
                if marker.label.TextColor3 ~= color then marker.label.TextColor3 = color end
            end
        end
        if not next(markers) and pulse then
            pulse:Disconnect()
            pulse = nil
        end
    end
    local added = workspace.DescendantAdded:Connect(function(explosion)
        if not flags["BoomNigar"] or not explosion:IsA("Explosion") or markers[explosion] or unloaded then return end
        local anchor = Instance.new("Part")
        anchor.Name = "ExplosionAnchor"
        anchor.Size = Vector3.new(0.1, 0.1, 0.1)
        anchor.Anchored, anchor.CanCollide, anchor.CanTouch, anchor.CanQuery = true, false, false, false
        anchor.Transparency = 1
        anchor.CFrame = CFrame.new(explosion.Position)
        anchor.Parent = workspace
        local board = Instance.new("BillboardGui")
        board.AlwaysOnTop, board.Adornee = true, anchor
        board.Size = UDim2.fromOffset(120, 40)
        local label = Instance.new("TextLabel")
        label.AutoLocalize = false
        label.Size = UDim2.fromScale(1, 1)
        label.BackgroundTransparency, label.TextStrokeTransparency = 1, 0.12
        label.Font, label.TextSize = Enum.Font.SourceSansBold, 15
        label.Text = ""
        label.Parent = board
        board.Parent = folder
        markers[explosion] = {start = os.clock(), anchor = anchor, board = board, label = label}
        if not pulse then pulse = run_service.Heartbeat:Connect(refreshRaids) end
    end)
    cleanupRaid = function()
        added:Disconnect()
        if pulse then pulse:Disconnect() end
        for explosion, marker in pairs(markers) do remove(explosion, marker) end
        folder:Destroy()
    end
end

local NoFootsteps = {
    Enabled = false,
    OldVolumes = setmetatable({}, { __mode = "k" })
}

function NoFootsteps:MuteSound(sound)
    if not self.Enabled then return end
    if not sound:IsA("Sound") then return end

    if self.OldVolumes[sound] == nil then
        self.OldVolumes[sound] = sound.Volume
    end

    sound.Volume = 0
    sound:Stop()
end

function NoFootsteps:MuteFootstepFolder()
    if not self.Enabled then return end

    local folder = SoundService:FindFirstChild("FootstepSounds")
    if not folder then return end

    for _, obj in ipairs(folder:GetDescendants()) do
        if obj:IsA("Sound") then
            self:MuteSound(obj)
        end
    end
end

function NoFootsteps:MuteCharacter(char)
    if not self.Enabled then return end

    local root = char:FindFirstChild("HumanoidRootPart")
    if not root then return end

    for _, obj in ipairs(root:GetChildren()) do
        if obj:IsA("Sound") then
            self:MuteSound(obj)
        end
    end
end

function NoFootsteps:Set(state)
    self.Enabled = state == true

    if self.Enabled then
        self:MuteFootstepFolder()

        if local_player.Character then
            self:MuteCharacter(local_player.Character)
        end
    else
        for sound, oldVolume in pairs(self.OldVolumes) do
            if sound and sound.Parent and sound:IsA("Sound") then
                sound.Volume = oldVolume
            end
        end

        table.clear(self.OldVolumes)
    end
end

run_service.Heartbeat:Connect(function()
    if not NoFootsteps.Enabled then return end

    NoFootsteps:MuteFootstepFolder()

    if local_player.Character then
        NoFootsteps:MuteCharacter(local_player.Character)
    end
end)

local_player.CharacterAdded:Connect(function(char)
    task.wait(1)
    NoFootsteps:MuteCharacter(char)
end)

dodido = false

nigarzzz = nil

local espLibrary = {
    instances = {},
    espCache = {},
    chamsCache = {},
    objectCache = {},
    conns = {},
    whitelist = {}, 
    blacklist = {}, 
    options = {
        enabled = false,
        
        boxWidthStuds = 5,
        boxHeightStuds = 6.5,
        fontSize = 13,
        limitDistance = false,
        maxDistance = 1000,
        visibleOnly = false,
        teamCheck = false,
        teamColor = false,
        useCustomTeamColor = false,
        customteamColor = Color3.new(1,1,1),
        fillColor = nil,
        whitelistColor = tint.exposed,
        outOfViewArrows = false,
        outOfViewArrowsFilled = false,
        outOfViewArrowsSize = 25,
        outOfViewArrowsRadius = 100,
        outOfViewArrowsColor = tint.mid,
        outOfViewArrowsTransparency = 0.5,
        outOfViewArrowsOutline = false,
        outOfViewArrowsOutlineFilled = false,
        outOfViewArrowsOutlineColor = tint.boxFill,
        outOfViewArrowsOutlineTransparency = 1,
        names = false,
        nameTransparency = 1,
        nameColor = tint.name,
        boxes = false,
        boxesTransparency = 1,
        boxesColor = tint.box,
        boxFill = false,
        boxFillTransparency = 0.14,
        boxFillColor = tint.boxFill,
        healthBars = false,
        healthBarsSize = 2,
        healthBarsTransparency = 1,
        healthBarsColor = tint.health,
        dynamicHP = true,
        healthText = false,
        healthTextTransparency = 1,
        healthTextSuffix = "",
        healthTextColor = tint.healthText,
        distance = false,
        distanceTransparency = 1,
        distanceSuffix = "m",
        distanceColor = tint.distance,
        tool = false,
        toolTransparency = 1,
        toolColor = tint.weapon,
        tracers = false,
        tracerTransparency = 1,
        tracerColor = tint.tracer,
        tracerOrigin = "Bottom", 
        chams = false,
        chamsStyle = "Classic",
        chamsFillColor = tint.exposed,
        chamsFillTransparency = 0.36,
        chamsOutlineColor = tint.exposedEdge,
        hiddenFillColor = tint.covered,
        hiddenOutlineColor = tint.coveredEdge,
        chamsOutlineTransparency = 0.04,
    },
};
espLibrary.__index = espLibrary;

local getService = game.GetService;
local instanceNew = Instance.new;
local drawingNew = _safeDrawingNew;
local vector2New = Vector2.new;
local vector3New = Vector3.new;
local color3New = Color3.new;
local raycastParamsNew = RaycastParams.new;
local clamp = math.clamp;
local floor = math.floor;
local find = table.find;
local insert = table.insert;
local findFirstChildOfClass = game.FindFirstChildOfClass;
local raycast = workspace.Raycast;

local workspace = getService(game, "Workspace");
local runService = getService(game, "RunService");
local players = getService(game, "Players");
userInputService = getService(game, "UserInputService");

currentCamera = workspace.CurrentCamera;
localPlayer = players.LocalPlayer;
local highlightFolder = instanceNew("Folder", workspace)
highlightFolder.Name = "PlayerHighlights"

function isDrawing(type)
    return type == "Square" or type == "Text" or type == "Triangle" or type == "Image" or type == "Line" or type == "Circle";
end

function create(type, properties)
    local drawing = isDrawing(type);
    local object = drawing and drawingNew(type) or instanceNew(type);

    if (properties) then
        for i,v in next, properties do
            object[i] = v;
        end
    end

    if (not drawing) then
        insert(espLibrary.instances, object);
    end

    return object;
end

function worldToViewportPoint(position)
    local screenPosition, onScreen = currentCamera:WorldToViewportPoint(position);
    return vector2New(screenPosition.X, screenPosition.Y), onScreen, screenPosition.Z;
end

function round(number)
    return typeof(number) == "Vector2" and vector2New(round(number.X), round(number.Y)) or floor(number);
end

function espLibrary.getTeam(player)
    local team = player.Team;
    return team, player.TeamColor.Color;
end

function espLibrary.getCharacter(player)
    local character = player.Character
    if not character then return nil, nil end
    
    local torso = character:FindFirstChild("HumanoidRootPart")
    
    if not torso then
        torso = character:FindFirstChild("UpperTorso")
    end
    
    if not torso then
        torso = character:FindFirstChild("Torso")
    end
    
    return character, torso
end

function espLibrary.getTool(player)
    local character = player.Character;
    if not character then return "None" end
    
    local tool = findFirstChildOfClass(character, "Tool")
    return tool and tostring(tool) or "None"
end

local _esp_vis_params = nil
function espLibrary.visibleCheck(character, position)
    if not _esp_vis_params then
        _esp_vis_params = raycastParamsNew()
        _esp_vis_params.FilterType = _raycastExclude
        _esp_vis_params.IgnoreWater = true
    end

    local localChar = localPlayer.Character
    _esp_vis_params.FilterDescendantsInstances = { currentCamera, character, localChar }

    local origin = currentCamera.CFrame.Position
    return (not raycast(workspace, origin, position - origin, _esp_vis_params))
end



local function createPlayerTag(player, opts)
    local board = instanceNew("BillboardGui")
    board.Name = "PlayerESP"
    board.Enabled = false
    board.ResetOnSpawn = false
    board.AlwaysOnTop = true
    board.LightInfluence = 0
    board.ClipsDescendants = false
    local textHeight = opts.fontSize + 3
    local padX, padY = 136, 2 * textHeight + 8
    board.Size = UDim2.new(opts.boxWidthStuds, 2 * padX + 1, opts.boxHeightStuds, 2 * padY + 1)

    local function frame(parent, name, pos, size, z)
        local f = instanceNew("Frame")
        f.Name, f.Position, f.Size, f.ZIndex = name, pos, size, z
        f.BackgroundColor3, f.BackgroundTransparency = color3New(), 1
        f.BorderSizePixel = 0
        f.Parent = parent
        return f
    end
    local body = frame(board, "Body", UDim2.fromOffset(padX, padY),
        UDim2.new(1, -2 * padX, 1, -2 * padY), 1)
    local function text(name, pos, left)
        local label = instanceNew("TextLabel")
        label.AutoLocalize = false
        label.Name = name
        label.BackgroundTransparency = 1
        label.Text, label.TextSize, label.Font = "", opts.fontSize, Enum.Font.Code
        label.TextStrokeTransparency = 0.1
        label.TextStrokeColor3 = color3New()
        label.TextXAlignment = left and Enum.TextXAlignment.Left or Enum.TextXAlignment.Center
        label.AnchorPoint = vector2New(left and 0 or 0.5, 0)
        label.Position = pos
        label.Size = UDim2.fromOffset(left and 100 or 256, textHeight)
        label.ZIndex = 5
        label.Parent = body
        return label
    end

    local zero, full = UDim2.fromOffset(0, 0), UDim2.fromScale(1, 1)
    local tag = {board = board, body = body, textHeight = textHeight}
    tag.top = text("Name", UDim2.new(0.5, 0, 0, -textHeight - 2))
    tag.top.Text = player.Name
    tag.healthText = text("Health", UDim2.new(1, 4, 0, -3), true)
    tag.tool = text("Weapon", UDim2.new(0.5, 0, 1, 2))
    tag.distanceText = text("Distance", UDim2.new(0.5, 0, 1, 3))
    tag.box = frame(body, "Box", zero, full, 2)
    local shade = instanceNew("UIGradient")
    shade.Rotation = 90
    shade.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0,.64), NumberSequenceKeypoint.new(.55,.32), NumberSequenceKeypoint.new(1,.08)})
    shade.Parent = tag.box
    tag.edge = instanceNew("UIStroke")
    tag.edge.Thickness = 1
    tag.edge.Parent = tag.box
    tag.outline = frame(body, "Outline", UDim2.fromOffset(-1, -1), UDim2.new(1, 2, 1, 2), 1)
    local outline = instanceNew("UIStroke")
    outline.Thickness = 1
    outline.Color = color3New()
    outline.Parent = tag.outline
    tag.outlineStroke = outline
    tag.track = frame(body, "HealthBar", UDim2.fromOffset(-opts.healthBarsSize - 4, 0),
        UDim2.new(0, opts.healthBarsSize, 1, 0), 3)
    tag.track.BorderSizePixel = 1
    tag.track.BorderColor3 = color3New()
    tag.bar = frame(tag.track, "Fill", UDim2.fromScale(0, 1), full, 4)
    tag.bar.AnchorPoint = vector2New(0, 1)
    local gloss = instanceNew("UIGradient")
    gloss.Rotation = 0
    gloss.Color = ColorSequence.new({ColorSequenceKeypoint.new(0,color3New(.76,.83,.94)), ColorSequenceKeypoint.new(.36,color3New(1,1,1)), ColorSequenceKeypoint.new(1,color3New(.66,.76,.88))})
    gloss.Parent = tag.bar
    board.Parent = localPlayer:FindFirstChildOfClass("PlayerGui")
    return tag
end

function espLibrary.addEsp(player)
    if player == localPlayer or espLibrary.espCache[player] then return end
    local objects = {tag = createPlayerTag(player, espLibrary.options)}
    espLibrary.espCache[player] = objects
end

function espLibrary.removeEsp(player)
    local objects = espLibrary.espCache[player]
    if not objects then return end
    espLibrary.espCache[player] = nil
    objects.tag.board:Destroy()
    if objects.line then
        objects.line:Remove()
        objects.lineoutline:Remove()
    end
    if objects.arrow then
        objects.arrow:Remove()
        objects.arrowOutline:Remove()
    end
end

function espLibrary.addChams(player)
    if (player == localPlayer) then
        return
    end

    local highlight = instanceNew("Highlight")
    highlight.Enabled = false
    highlight.Parent = highlightFolder
    espLibrary.chamsCache[player] = highlight
end

function espLibrary.removeChams(player)
    local highlight = espLibrary.chamsCache[player];

    if (highlight) then
        espLibrary.chamsCache[player] = nil;
        highlight:Destroy();
    end
end

function espLibrary.addObject(object, options)
    espLibrary.objectCache[object] = {
        options = options,
        text = create("Text", {
            Center = true,
            Size = 13,
            Outline = true,
            OutlineColor = color3New(),
            Font = 2,
        })
    };
end

function espLibrary.removeObject(object)
    local cache = espLibrary.objectCache[object];

    if (cache) then
        espLibrary.objectCache[object] = nil;
        cache.text:Remove();
    end
end

function espLibrary:AddObjectEsp(object, defaultOptions)
    assert(object and object.Parent, "invalid object passed");

    local options = defaultOptions or {};

    options.enabled = options.enabled or true;
    options.limitDistance = options.limitDistance or false;
    options.maxDistance = options.maxDistance or false;
    options.visibleOnly = options.visibleOnly or false;
    options.color = options.color or color3New(1, 1, 1);
    options.transparency = options.transparency or 1;
    options.text = options.text or object.Name;
    options.font = options.font or 2;
    options.fontSize = options.fontSize or 13;

    self.addObject(object, options);

    insert(self.conns, object.Parent.ChildRemoved:Connect(function(child)
        if (child == object) then
            self.removeObject(child);
        end
    end));

    return options;
end

function espLibrary:Unload()
    for _, connection in next, self.conns do
        connection:Disconnect();
    end

    for player in pairs(self.espCache) do self.removeEsp(player) end
    for player in pairs(self.chamsCache) do self.removeChams(player) end

    for object, _ in next, self.objectCache do
        self.removeObject(object);
    end

    for _, object in next, self.instances do
        object:Destroy();
    end

    highlightFolder:Destroy();
    runService:UnbindFromRenderStep("esp_rendering");
end

local function hpTint(full, ratio)
    if ratio < 0.5 then return tint.low:Lerp(tint.mid, ratio * 2) end
    return tint.mid:Lerp(full, ratio * 2 - 1)
end

local function paintChams(highlight, opts, character, visible, override, now)
    if not highlight then return end
    if not character or not opts.chams or (opts.visibleOnly and not visible) then
        if highlight.Enabled then highlight.Enabled = false end
        if highlight.Adornee then highlight.Adornee = nil end
        return
    end
    local depth = opts.visibleOnly and Enum.HighlightDepthMode.Occluded or Enum.HighlightDepthMode.AlwaysOnTop
    local fill = override or (visible and opts.chamsFillColor or opts.hiddenFillColor)
    local outline = visible and opts.chamsOutlineColor or opts.hiddenOutlineColor
    local style = opts.chamsStyle
    local fillAlpha, edgeAlpha = opts.chamsFillTransparency, opts.chamsOutlineTransparency
    if style == "Outline" then
        fillAlpha = 1
    elseif style == "Solid" then
        edgeAlpha = 1
    elseif style == "Ghost" then
        fillAlpha = 1 - (1 - fillAlpha) * 0.23
    elseif style == "Pulse" then
        fillAlpha = 1 - (1 - fillAlpha) * chamsStyles.pulse(now)
    elseif style ~= "Classic" and not override then
        fill = chamsStyles.color(style, fill, outline, now)
    end
    if highlight.DepthMode ~= depth then highlight.DepthMode = depth end
    if highlight.Adornee ~= character then highlight.Adornee = character end
    if highlight.FillColor ~= fill then highlight.FillColor = fill end
    if highlight.OutlineColor ~= outline then highlight.OutlineColor = outline end
    if math.abs(highlight.FillTransparency - fillAlpha) > 1e-6 then highlight.FillTransparency = fillAlpha end
    if math.abs(highlight.OutlineTransparency - edgeAlpha) > 1e-6 then highlight.OutlineTransparency = edgeAlpha end
    if not highlight.Enabled then highlight.Enabled = true end
end

local function hidePlayer(objects, highlight, opts)
    objects.lastRay, objects.rig, objects.camera = nil, nil, nil
    if objects.hidden then return end
    objects.hidden = true
    local board = objects.tag.board
    board.Enabled, board.Adornee = false, nil
    if objects.line then objects.line.Visible, objects.lineoutline.Visible = false, false end
    if objects.arrow then objects.arrow.Visible, objects.arrowOutline.Visible = false, false end
    paintChams(highlight, opts, nil)
end

local function paintLabel(label, enabled, value, color, opacity)
    if label.Visible ~= enabled then label.Visible = enabled end
    if not enabled then return end
    if label.Text ~= value then label.Text = value end
    if label.TextColor3 ~= color then label.TextColor3 = color end
    if label.TextTransparency ~= 1 - opacity then label.TextTransparency = 1 - opacity end
end

local function paintPlayerTag(tag, opts, torso, color, health, maxHealth, meters, tool)
    local board = tag.board
    local hasTool = opts.tool and tool ~= "None"
    if not (opts.names or opts.boxes or opts.boxFill or opts.healthBars or opts.healthText or opts.distance or hasTool) then
        if board.Enabled then board.Enabled, board.Adornee = false, nil end
        return
    end
    
    local style = tag.revision ~= appliedRevision or tag.override ~= color or not board.Enabled or tag.language ~= locale.code
    local hpChanged = tag.hp ~= health or tag.maxHp ~= maxHealth
    local toolChanged = tag.toolName ~= tool
    if style then
        tag.language = locale.code
        tag.revision, tag.override = appliedRevision, color
        paintLabel(tag.top, opts.names, tag.top.Text, color or opts.nameColor, opts.nameTransparency)
        tag.box.Visible = opts.boxes or opts.boxFill
        tag.outline.Visible, tag.edge.Enabled = opts.boxes, opts.boxes
        tag.box.BackgroundColor3 = color or opts.boxFillColor
        tag.box.BackgroundTransparency = opts.boxFill and 1 - opts.boxFillTransparency or 1
        tag.edge.Color = color or opts.boxesColor
        tag.edge.Transparency, tag.outlineStroke.Transparency = 1 - opts.boxesTransparency, 1 - opts.boxesTransparency
        tag.track.Visible = opts.healthBars
        tag.track.BackgroundTransparency = 1 - opts.healthBarsTransparency
        tag.bar.BackgroundTransparency = 1 - opts.healthBarsTransparency
    end
    if style or toolChanged then
        tag.toolName = tool
        tag.distanceText.Position = UDim2.new(0.5, 0, 1, hasTool and tag.textHeight + 3 or 3)
        paintLabel(tag.tool, hasTool, tool, color or opts.toolColor, opts.toolTransparency)
    end
    local rounded = math.round(meters)
    if style or tag.meters ~= rounded then
        tag.meters = rounded
        paintLabel(tag.distanceText, opts.distance, rounded .. locale.text(opts.distanceSuffix),
            color or opts.distanceColor, opts.distanceTransparency)
    end
    if style or hpChanged then
        tag.hp, tag.maxHp = health, maxHealth
        local ratio = maxHealth > 0 and clamp(health / maxHealth, 0, 1) or 0
        local hpColor = opts.dynamicHP and hpTint(opts.healthTextColor, ratio) or opts.healthTextColor
        paintLabel(tag.healthText, opts.healthText, floor(health) .. opts.healthTextSuffix, hpColor, opts.healthTextTransparency)
        if opts.healthBars then
            tag.bar.Size = UDim2.fromScale(1, ratio)
            tag.bar.BackgroundColor3 = opts.dynamicHP and hpTint(opts.healthBarsColor, ratio) or opts.healthBarsColor
        end
    end
    if not board.Parent then board.Parent = localPlayer:FindFirstChildOfClass("PlayerGui") end
    if board.Adornee ~= torso then board.Adornee = torso end
    if not board.Enabled then board.Enabled = true end
end

local function paintPlayerLines(objects, opts, camera, position, color)
    local arrows = opts.outOfViewArrows or opts.outOfViewArrowsOutline
    if not opts.tracers and objects.line and objects.line.Visible then
        objects.line.Visible, objects.lineoutline.Visible = false, false
    end
    if not arrows and objects.arrow and (objects.arrow.Visible or objects.arrowOutline.Visible) then
        objects.arrow.Visible, objects.arrowOutline.Visible = false, false
    end
    if not opts.tracers and not arrows then return end
    if opts.tracers and not objects.line then
        objects.lineoutline = create("Line", {Thickness = 3, Color = color3New(), Visible = false})
        objects.line = create("Line", {Thickness = 1, Visible = false})
    end
    if arrows and not objects.arrow then
        objects.arrow = create("Triangle", {Thickness = 1, Visible = false})
        objects.arrowOutline = create("Triangle", {Thickness = 1, Visible = false})
    end
    local line, outline = objects.line, objects.lineoutline
    local arrow, border = objects.arrow, objects.arrowOutline
    local point, inView = camera:WorldToViewportPoint(position)
    local viewport = camera.ViewportSize
    local show = opts.tracers and inView and point.Z > 0
    if show then
        local origin = opts.tracerOrigin
        local start = origin == "Mouse" and userInputService:GetMouseLocation()
            or vector2New(viewport.X * 0.5, origin == "Top" and 0 or viewport.Y)
        local finish = vector2New(point.X, point.Y)
        line.From, outline.From, line.To, outline.To = start, start, finish, finish
        line.Color = color or opts.tracerColor
        line.Transparency, outline.Transparency = opts.tracerTransparency, opts.tracerTransparency
    end
    if line and line.Visible ~= show then line.Visible, outline.Visible = show, show end
    if not arrows then return end
    if inView then
        arrow.Visible, border.Visible = false, false
        return
    end
    local rel = camera.CFrame:PointToObjectSpace(position)
    local dir = vector2New(rel.X, rel.Z)
    if dir.Magnitude < 0.0001 then
        arrow.Visible, border.Visible = false, false
        return
    end
    dir = dir.Unit
    local side = vector2New(-dir.Y, dir.X) * opts.outOfViewArrowsSize
    local tip = viewport * 0.5 + dir * opts.outOfViewArrowsRadius
    local base = tip - dir * opts.outOfViewArrowsSize
    arrow.PointA, arrow.PointB, arrow.PointC = tip, base + side, base - side
    border.PointA, border.PointB, border.PointC = tip, base + side, base - side
    arrow.Color, border.Color = color or opts.outOfViewArrowsColor, color or opts.outOfViewArrowsOutlineColor
    arrow.Filled, border.Filled = opts.outOfViewArrowsFilled, opts.outOfViewArrowsOutlineFilled
    arrow.Transparency, border.Transparency = opts.outOfViewArrowsTransparency, opts.outOfViewArrowsOutlineTransparency
    arrow.Visible, border.Visible = opts.outOfViewArrows, opts.outOfViewArrowsOutline
end

function espLibrary:Load(renderValue)
    insert(self.conns, players.PlayerAdded:Connect(function(player)
        self.addEsp(player);
    end));

    insert(self.conns, players.PlayerRemoving:Connect(function(player)
        self.removeEsp(player);
        self.removeChams(player);
    end));

    for _, player in next, players:GetPlayers() do
        self.addEsp(player);
    end

    local wasEnabled, hadChams = false, false
    runService:BindToRenderStep("esp_rendering", renderValue or Enum.RenderPriority.Last.Value, function()
        currentCamera = workspace.CurrentCamera
        local camera, opts = currentCamera, self.options
        if not opts.enabled and not wasEnabled and not next(self.objectCache) then return end
        wasEnabled = opts.enabled
        if hadChams and not (opts.enabled and opts.chams) then
            for player in pairs(self.chamsCache) do self.removeChams(player) end
        end
        hadChams = opts.enabled and opts.chams
        if not camera or camera.ViewportSize.X <= 0 or camera.ViewportSize.Y <= 0 then
            for player, objects in pairs(self.espCache) do
                hidePlayer(objects, self.chamsCache[player], opts)
            end
            for _, cache in pairs(self.objectCache) do cache.text.Visible = false end
            return
        end
        local eye = camera.CFrame.Position
        local now = os.clock()
        for player, objects in pairs(self.espCache) do
            local highlight = self.chamsCache[player]
            if not opts.enabled or find(self.blacklist, player.Name)
                or (opts.teamCheck and player.Team == localPlayer.Team) then
                hidePlayer(objects, highlight, opts)
                continue
            end
            local character, torso = self.getCharacter(player)
            local humanoid = character and character:FindFirstChildOfClass("Humanoid")
            if not torso or not torso:IsA("BasePart") or not character:IsDescendantOf(workspace)
                or not humanoid or not (humanoid.Health > 0 and humanoid.Health < math.huge) then
                hidePlayer(objects, highlight, opts)
                continue
            end
            local position = torso.Position
            local distance = (eye - position).Magnitude
            if not (distance < math.huge) or (opts.limitDistance and distance > opts.maxDistance) then
                hidePlayer(objects, highlight, opts)
                continue
            end
            local visible = true
            if opts.visibleOnly then
                visible = self.visibleCheck(character, position)
                objects.lastRay = nil
            elseif opts.chams then
                
                
                if not objects.lastRay or now - objects.lastRay >= 1/30 or objects.eye ~= eye
                    or objects.position ~= position or objects.rig ~= character or objects.camera ~= camera then
                    objects.clear = self.visibleCheck(character, position)
                    objects.lastRay, objects.eye, objects.position = now, eye, position
                    objects.rig, objects.camera = character, camera
                end
                visible = objects.clear
            end
            if opts.visibleOnly and not visible then
                hidePlayer(objects, highlight, opts)
                continue
            end
            local color = opts.teamColor and (opts.useCustomTeamColor and opts.customteamColor or player.TeamColor.Color) or nil
            color = opts.fillColor or color
            if find(self.whitelist, player.Name) then color = opts.whitelistColor end
            if opts.chams and not highlight then
                self.addChams(player)
                highlight = self.chamsCache[player]
            end
            objects.hidden = false
            paintChams(highlight, opts, character, visible, color, now)
            paintPlayerTag(objects.tag, opts, torso, color, humanoid.Health, humanoid.MaxHealth,
                distance / 3.28084, opts.tool and self.getTool(player) or "None")
            paintPlayerLines(objects, opts, camera, position, color)
        end

        for object, cache in next, self.objectCache do
            local partPosition = vector3New();

            if (object:IsA("BasePart")) then
                partPosition = object.Position;
            elseif (object:IsA("Model")) then
                partPosition = object:GetBoundingBox().Position;
            end

            local distance = (currentCamera.CFrame.Position - partPosition).Magnitude;
            local screenPosition, onScreen = worldToViewportPoint(partPosition);
            local canShow = cache.options.enabled and onScreen;

            if (opts.limitDistance and distance > opts.maxDistance) then
                canShow = false;
            end

            if (opts.visibleOnly and not self.visibleCheck(object, partPosition)) then
                canShow = false;
            end

            cache.text.Visible = canShow;
            cache.text.Font = cache.options.font;
            cache.text.Size = cache.options.fontSize;
            cache.text.Transparency = cache.options.transparency;
            cache.text.Color = cache.options.color;
            cache.text.Text = cache.options.text;
            cache.text.Position = round(screenPosition);
        end
    end);
end
cleanupEsp = function()
    cleanupEsp = nil
    espLibrary:Unload()
end
local _okEspLoad, _errEspLoad = pcall(function() espLibrary:Load() end)
if not _okEspLoad then
    _recordErr("espLibrary:Load", _errEspLoad)
    cleanupEsp()
end



        ;(function()

local Window    = Library:Window({ Logo = '132447680232071', FadeTime = 0.3 })
local Watermark = Library:Watermark('dopamine crack by @nullwavve')
local KeybindList = Library:KeybindList()

local CombatPage  = Window:Page({ Name = 'Combat',  Columns = 2 })
local VisualsPage = Window:Page({ Name = 'Visuals', Columns = 2 })
local MiscPage    = Window:Page({ Name = 'Misc',    Columns = 2 })
local SettingsPage = Library:CreateSettingsPage(Window, KeybindList, Watermark)

local AimbotSub = CombatPage

do
    local Main = AimbotSub:Section({ Name = 'Aimbot', Side = 1 })
    Main:Toggle({ Name = 'Aimbot', Flag = 'Enable Aimbot', Default = false, Callback = function(s) flags['Enable Aimbot'] = s end }):Keybind({ Flag = 'Aimbot Keybind', Mode = 'Hold', Callback = function(s) flags['Aimbot Keybind'] = type(s) == "table" and s or {active = s == true} end })
    Main:Toggle({ Name = 'Silent Aim', Flag = 'Silent Aim', Default = false, Callback = function(s)
        flags['Silent Aim'] = s
        if not flags['Silent Aim Keybind'] then getgenv().silent = s end
    end }):Keybind({ Flag = 'Silent Aim Keybind', Mode = 'Hold', Callback = function(s)
        flags['Silent Aim Keybind'] = type(s) == "table" and s or {active = s == true}
    end })
    Main:Slider({ Name = 'Aimbot Speed', Flag = 'Aimbot Speed', Min = 0.05, Max = 1, Default = 0.5, Decimals = 0.01, Suffix = '', Callback = function(s) flags['Aimbot Speed'] = s end })
    Main:Slider({ Name = 'Max Distance', Flag = 'Aimbot Max Distance', Min = 100, Max = 2500, Default = 500, Decimals = 1, Suffix = '', Callback = function(s) flags['Aimbot Max Distance'] = s end })
    Main:Dropdown({ Name = 'Aimbone', Flag = 'Aimbot Bone', Items = { 'Head', 'Torso', 'HumanoidRootPart', 'Closest Bone' }, Default = 'Head', Callback = function(s) flags['Aimbot Bone'] = s end })
    Main:Toggle({ Name = 'Team Check', Flag = 'Friendly Check', Default = false, Callback = function(s) flags['Friendly Check'] = s end })
    Main:Toggle({ Name = 'Visible Check', Flag = 'Visible Check', Default = false, Callback = function(s) flags['Visible Check'] = s end })

    local Guns = AimbotSub:Section({ Name = 'Gun Mods', Side = 2 })
    Guns:Toggle({ Name = 'No Recoil', Flag = 'NoRecoil', Default = false, Callback = function(s) flags['NoRecoil'] = s; if s then applyRecoilHook() else removeRecoilHook() end end })
    Guns:Toggle({ Name = 'ForceShoot', Flag = 'ForceShoot', Default = false, Callback = function(s) flags['ForceShoot'] = s; if s then applyHooks() else removeHooks() end end })
    Guns:Toggle({ Name = 'No Spread', Flag = 'No Spread', Default = false, Callback = function(s) flags['No Spread'] = s end })
    Guns:Toggle({ Name = 'No Gun Effects', Flag = 'No Gun Effects', Default = false, Callback = function(s) flags['No Gun Effects'] = s end })
    Guns:Toggle({ Name = 'Rapid Fire', Flag = 'gun firerate', Default = false, Callback = function(s) flags['gun firerate'] = s end })
    Guns:Slider({ Name = 'Rapid Fire Speed', Flag = 'rapid fire speed', Min = 1, Max = 10, Default = 3, Decimals = 0.1, Suffix = 'x', Callback = function(s) flags['rapid fire speed'] = s end })
    Guns:Toggle({ Name = 'Full Auto', Flag = 'gun auto', Default = false, Callback = function(s) flags['gun auto'] = s end })
end

local AimbotSettingsSub = CombatPage

do
    local Draw = AimbotSettingsSub:Section({ Name = 'Aimbot Settings', Side = 1 })
    Draw:Toggle({ Name = 'FOV Circle', Flag = 'Enable FOV', Default = false, Callback = function(s) flags['Enable FOV'] = s end }):Colorpicker({ Flag = 'FOV Accent', Default = tint.fov, Callback = function(s) flags['FOV Accent'] = {Color=s, Transparency=0} end })
    Draw:Toggle({ Name = 'FOV Filled', Flag = 'FOV Filled', Default = false, Callback = function(s) flags['FOV Filled'] = s end }):Colorpicker({ Flag = 'FOV Fill Accent', Default = tint.fovFill, Callback = function(s) flags['FOV Fill Accent'] = {Color=s, Transparency=0} end })
    Draw:Slider({ Name = 'FOV Fill Opacity', Flag = 'FOV Fill Opacity', Min = 0, Max = 100, Default = 50, Decimals = 1, Suffix = '%', Callback = function(s) flags['FOV Fill Opacity'] = s end })
    Draw:Slider({ Name = 'FOV Radius', Flag = 'FOV Radius', Min = 30, Max = 750, Default = 120, Decimals = 1, Suffix = 'px', Callback = function(s) flags['FOV Radius'] = s end })
    Draw:Toggle({ Name = 'Snaplines', Flag = 'Enable Snaplines', Default = false, Callback = function(s) flags['Enable Snaplines'] = s end }):Colorpicker({ Flag = 'Snaplines Accent', Default = tint.snap, Callback = function(s) flags['Snaplines Accent'] = {Color=s, Transparency=0} end })

    local MeleeMods = AimbotSettingsSub:Section({ Name = 'Melee Mods', Side = 2 })
    MeleeMods:Toggle({ Name = 'Melee Mods', Flag = 'MeleeMods', Default = false, Callback = function(s) flags['MeleeMods'] = s end })
    MeleeMods:Slider({ Name = 'Swing Speed', Flag = 'MeleeSwingSpeed', Min = 1, Max = 10, Default = 3, Decimals = 0.1, Suffix = 'x', Callback = function(s) flags['MeleeSwingSpeed'] = s end })
    MeleeMods:Slider({ Name = 'Swing Range', Flag = 'MeleeSwingRange', Min = 2, Max = 20, Default = 5, Decimals = 0.5, Suffix = '', Callback = function(s) flags['MeleeSwingRange'] = s end })
end

local PlayerESPSub = VisualsPage

do
    local Opt = PlayerESPSub:Section({ Name = 'Main Visuals', Side = 1 })
    Opt:Toggle({ Name = "Master Switch", Flag = "ESPEnabled", Callback = function(value) espLibrary.options.enabled = value end })
    Opt:Toggle({ Name = "Names", Flag = "ESPNames", Callback = function(value) espLibrary.options.names = value end }):Colorpicker({ Name = "Name Color", Flag = "ESPNameColor", Default = tint.name, Callback = function(value) espLibrary.options.nameColor = value end })
    Opt:Toggle({ Name = "Box", Flag = "ESPBoxes", Callback = function(value) espLibrary.options.boxes = value end }):Colorpicker({ Name = "Box Color", Flag = "ESPBoxColor", Default = tint.box, Callback = function(value) espLibrary.options.boxesColor = value end })
    Opt:Toggle({ Name = "Box Fill", Flag = "ESPBoxFill", Callback = function(value) espLibrary.options.boxFill = value end }):Colorpicker({ Name = "Fill Color", Flag = "ESPBoxFillColor", Default = tint.boxFill, Callback = function(value) espLibrary.options.boxFillColor = value end })
    Opt:Toggle({ Name = "Health Bar", Flag = "ESPHealthBars", Callback = function(value) espLibrary.options.healthBars = value end }):Colorpicker({ Name = "Health Bar Color", Flag = "ESPHealthBarColor", Default = tint.health, Callback = function(value) espLibrary.options.healthBarsColor = value end })
    Opt:Toggle({ Name = "Health Text", Flag = "ESPHealthText", Callback = function(value) espLibrary.options.healthText = value end }):Colorpicker({ Name = "Health Text Color", Flag = "ESPHealthTextColor", Default = tint.healthText, Callback = function(value) espLibrary.options.healthTextColor = value end })
    Opt:Toggle({ Name = "Distance", Flag = "ESPDistance", Callback = function(value) espLibrary.options.distance = value end }):Colorpicker({ Name = "Distance Color", Flag = "ESPDistanceColor", Default = tint.distance, Callback = function(value) espLibrary.options.distanceColor = value end })
    Opt:Toggle({ Name = "Weapon", Flag = "ESPTool", Callback = function(value) espLibrary.options.tool = value end }):Colorpicker({ Name = "Tool Color", Flag = "ESPToolColor", Default = tint.weapon, Callback = function(value) espLibrary.options.toolColor = value end })
    Opt:Toggle({ Name = "Tracers", Flag = "ESPTracers", Callback = function(value) espLibrary.options.tracers = value end }):Colorpicker({ Name = "Tracer Color", Flag = "ESPTracerColor", Default = tint.tracer, Callback = function(value) espLibrary.options.tracerColor = value end })
    Opt:Dropdown({ Name = "Tracer Origin", Flag = "ESPTracerOrigin", Items = {'Bottom', 'Top', 'Mouse'}, Callback = function(value) espLibrary.options.tracerOrigin = value end })
    Opt:Toggle({ Name = "Dynamic HP color", Flag = "ESPDynamicHP", Default = true, Callback = function(v) espLibrary.options.dynamicHP = v end })
    local Chams = PlayerESPSub:Section({ Name = "Player Chams", Side = 2 })
    Chams:Toggle({ Name = "Enabled", Flag = "ESPChams", Callback = function(v) espLibrary.options.chams = v end })
    Chams:Dropdown({ Name = "Style", Flag = "ESPChamsStyle", Items = chamsStyles.player, Default = "Classic",
        Callback = function(v) espLibrary.options.chamsStyle = v end })
    Chams:Colorpicker({ Name = "Visible fill", Flag = "ESPVisibleFill", Default = tint.exposed, Callback = function(v) espLibrary.options.chamsFillColor = v end })
    Chams:Colorpicker({ Name = "Visible outline", Flag = "ESPVisibleEdge", Default = tint.exposedEdge, Callback = function(v) espLibrary.options.chamsOutlineColor = v end })
    Chams:Colorpicker({ Name = "Hidden fill", Flag = "ESPHiddenFill", Default = tint.covered, Callback = function(v) espLibrary.options.hiddenFillColor = v end })
    Chams:Colorpicker({ Name = "Hidden outline", Flag = "ESPHiddenEdge", Default = tint.coveredEdge, Callback = function(v) espLibrary.options.hiddenOutlineColor = v end })

    local Oth = PlayerESPSub:Section({ Name = 'Visual Settings', Side = 2 })
    Oth:Toggle({ Name = "Visible Only ESP", Flag = "ESPVisibleOnly", Callback = function(value) espLibrary.options.visibleOnly = value end })
    Oth:Toggle({ Name = "Distance Limit", Flag = "ESPLimitDistance", Callback = function(value) espLibrary.options.limitDistance = value end })
    Oth:Slider({ Name = "Max Distance Amount", Flag = "ESPMaxDistance", Min = 100, Max = 5000, Default = 1000, Callback = function(value) espLibrary.options.maxDistance = value end })
    Oth:Toggle({ Name = 'Admin List', Flag = 'Admin', Default = false, Callback = function(s) flags['Admin'] = s; if StaffListFrame then StaffListFrame.Visible = s end end })
    Oth:Slider({ Name = "Chams opacity", Flag = "ESPChamsOpacity", Min = 0, Max = 100, Default = 64,
        Callback = function(v) espLibrary.options.chamsFillTransparency = 1 - math.clamp(v, 0, 100) / 100 end })
end

local LocalPlayerSub = VisualsPage

do
    local Self = LocalPlayerSub:Section({ Name = 'Local Player', Side = 1 })
    Self:Toggle({ Name = 'Gun Chams', Flag = 'Chamsi', Default = false, Callback = function(s) flags['Chamsi'] = s end }):Colorpicker({ Flag = 'Colarss', Default = tint.gun, Callback = function(s) flags['Colarss'] = {Color=s,Transparency=0} end })
    Self:Toggle({ Name = 'Arm Chams', Flag = 'GunNiger', Default = false, Callback = function(s) flags['GunNiger'] = s end }):Colorpicker({ Flag = 'Colarss2', Default = tint.arms, Callback = function(s) flags['Colarss2'] = {Color=s,Transparency=0} end })
    Self:Dropdown({ Name = 'Gun Chams Material', Flag = 'gunChamsMaterial', Items = chamsStyles.materials, Default = 'Metal', Callback = function(s) flags['gunChamsMaterial'] = s end })
    Self:Dropdown({ Name = 'Arm Chams Material', Flag = 'gaymaterial', Items = chamsStyles.materials, Default = 'SmoothPlastic', Callback = function(s) flags['gaymaterial'] = s end })
    Self:Toggle({ Name = 'Bullet Tracers', Flag = 'Bullet Tracers', Default = false, Callback = function(s) flags['Bullet Tracers'] = s; trac = s end }):Colorpicker({ Flag = 'Tracer Color', Default = tint.bullet, Callback = function(s) flags['Tracer Color'] = {Color=s,Transparency=0} end })
    Self:Dropdown({ Name = 'Tracer Type', Flag = 'Bulat Type', Items = tracs, Default = tracs[1], Callback = function(s) flags['Bulat Type'] = s end })
    Self:Toggle({ Name = 'Hitmarkers', Flag = 'Hitmarkers', Default = false, Callback = function(s) flags['Hitmarkers'] = s; mark = s end }):Colorpicker({ Flag = 'HitmarkerColor', Default = tint.hit, Callback = function(s) flags['HitmarkerColor'] = {Color=s,Transparency=0} end })
    Self:Toggle({ Name = 'Hitlogs', Flag = 'Hitlogs', Default = false, Callback = function(s) flags['Hitlogs'] = s; niger = s end })
    Self:Toggle({ Name = 'Hitsounds', Flag = 'Hitsounds', Default = false, Callback = function(s) flags['Hitsounds'] = s end })
    Self:Dropdown({ Name = 'Sound Type', Flag = 'Hitsound Type', Items = sounds, Default = sounds[1], Callback = function(s) flags['Hitsound Type'] = s; selected_sound = s; newId = hit_sounds[s]; replaceSounds(rs); replaceSounds(local_player.Character) end })
    Self:Toggle({ Name = 'Reload Indicator', Flag = 'ReloadIndicator', Default = false, Callback = function(s) flags['ReloadIndicator'] = s end })
end

local WorldESPSub = VisualsPage

do
    local World = WorldESPSub:Section({ Name = 'World Modifications', Side = 1 })
    World:Toggle({ Name = 'No Grass', Flag = 'No Grass', Default = false, Callback = function(s) flags['No Grass'] = s; sethiddenproperty(Workspace:FindFirstChildOfClass('Terrain'), 'Decoration', not s) end })
    World:Toggle({ Name = 'No Fog', Flag = 'Enable No Fog', Default = false, Callback = function(s) flags['Enable No Fog'] = s end })
    World:Slider({ Name = 'Brightness', Flag = 'Lighting Brightness', Min = 0, Max = 12, Default = 2, Decimals = 0.1, Suffix = '', Callback = function(s) flags['Lighting Brightness'] = s; game:GetService('Lighting').Brightness = s end })
    World:Toggle({ Name = 'Fullbright', Flag = 'Enable Fullbright', Default = false, Callback = function(s) flags['Enable Fullbright'] = s; lighting.GlobalShadows = not s end })
    World:Toggle({ Name = 'Ambient', Flag = 'Enable Ambient', Default = false, Callback = function(s) flags['Enable Ambient'] = s end }):Colorpicker({ Flag = 'Ambient Accent', Default = tint.ambient, Callback = function(s) flags['Ambient Accent'] = {Color=s,Transparency=0} end })
    World:Toggle({ Name = 'Outdoor Ambient', Flag = 'Enable Outdoor Ambient', Default = false, Callback = function(s) flags['Enable Outdoor Ambient'] = s end }):Colorpicker({ Flag = 'Outdoor Ambient Accent', Default = tint.outdoor, Callback = function(s) flags['Outdoor Ambient Accent'] = {Color=s,Transparency=0} end })
    local function refreshSky()
        if extras and extras.syncSky then
            extras.syncSky(flags['Skybox Enabled'], flags['Skyboxes'] or "Purple Sky")
        end
    end
    World:Toggle({ Name = 'Skybox', Flag = 'Skybox Enabled', Default = false, Callback = function(s)
        flags['Skybox Enabled'] = s
        refreshSky()
    end })
    World:Dropdown({ Name = 'Skybox', Flag = 'Skyboxes', Items = skys, Default = "Purple Sky", Callback = function(s)
        flags['Skyboxes'] = s
        refreshSky()
    end })

    local Items = WorldESPSub:Section({ Name = 'World ESP', Side = 2 })
    Items:Toggle({ Name = 'World ESP', Flag = 'word', Default = false, Callback = function(s) flags['word'] = s end })
    Items:Toggle({ Name = 'Hemp', Flag = 'Hemp', Default = false, Callback = function(s) flags['Hemp'] = s; Settings.Hemp.Enabled = s end }):Colorpicker({ Name = 'Hemp Color', Flag = 'HempColor', Default = tint.hemp, Callback = function(s) Settings.Hemp.Color = s end })
    Items:Slider({ Name = 'Hemp Distance', Flag = 'Disti', Min = 100, Max = 1000, Default = 300, Decimals = 1, Suffix = '', Callback = function(s) flags['Disti'] = s; Settings.Hemp.MaxDistance = s end })
    Items:Toggle({ Name = 'Stone', Flag = 'Stone', Default = false, Callback = function(s) flags['Stone'] = s; Settings.stone.Enabled = s end }):Colorpicker({ Name = 'Stone Color', Flag = 'StoneColor', Default = tint.stone, Callback = function(s) Settings.stone.Color = s end })
    Items:Slider({ Name = 'Stone Distance', Flag = 'StoneDist', Min = 100, Max = 1000, Default = 450, Decimals = 1, Suffix = '', Callback = function(s) flags['StoneDist'] = s; Settings.stone.MaxDistance = s end })
    Items:Toggle({ Name = 'Sulfur', Flag = 'Sulfur', Default = false, Callback = function(s) flags['Sulfur'] = s; Settings.sulfur.Enabled = s end }):Colorpicker({ Name = 'Sulfur Color', Flag = 'SulfurColor', Default = tint.sulfur, Callback = function(s) Settings.sulfur.Color = s end })
    Items:Slider({ Name = 'Sulfur Distance', Flag = 'SulfurDist', Min = 100, Max = 1000, Default = 400, Decimals = 1, Suffix = '', Callback = function(s) flags['SulfurDist'] = s; Settings.sulfur.MaxDistance = s end })
    Items:Toggle({ Name = 'Iron', Flag = 'Iron', Default = false, Callback = function(s) flags['Iron'] = s; Settings.iron.Enabled = s end }):Colorpicker({ Name = 'Iron Color', Flag = 'IronColor', Default = tint.iron, Callback = function(s) Settings.iron.Color = s end })
    Items:Slider({ Name = 'Iron Distance', Flag = 'IronDist', Min = 100, Max = 1000, Default = 500, Decimals = 1, Suffix = '', Callback = function(s) flags['IronDist'] = s; Settings.iron.MaxDistance = s end })
    Items:Toggle({ Name = 'Raid ESP', Flag = 'BoomNigar', Default = false, Callback = function(s) flags['BoomNigar'] = s end }):Colorpicker({ Flag = 'giganigacolar', Default = tint.raid, Callback = function(s) flags['giganigacolar'] = {Color=s,Transparency=0} end })
    Items:Slider({ Name = 'Raid Lifetime', Flag = 'lifelife', Min = 1, Max = 40, Default = 15, Decimals = 1, Suffix = '', Callback = function(s) flags['lifelife'] = s end })
end

local MovementSub = MiscPage

do
    local Mov = MovementSub:Section({ Name = 'Movement', Side = 2 })
    Mov:Toggle({ Name = 'Always Shoot', Flag = 'Always Grounded', Default = false, Callback = function(s) flags['Always Grounded'] = s end })
    Mov:Toggle({ Name = 'No Jump Cooldown', Flag = 'NoJumpi', Default = false, Callback = function(s) flags['NoJumpi'] = s end })
    Mov:Toggle({ Name = 'Always Sprint', Flag = 'Always Sprint', Default = false, Tooltip = 'may lag back/rubberband depending on sprint speed', Callback = function(s) flags['Always Sprint'] = s end })
    Mov:Slider({ Name = 'Sprint Speed', Flag = 'Sprint Speed', Min = 0, Max = 37, Default = 27, Decimals = 0.01, Suffix = '', Callback = function(s) flags['Sprint Speed'] = s end })
    Mov:Toggle({ Name = 'No Fall Damage', Flag = 'NoFallDamage', Default = false, Callback = function(s) flags['NoFallDamage'] = s end })
    Mov:Toggle({ Name = 'Silent Walk', Flag = 'nofoot', Default = false, Callback = function(s) flags['nofoot'] = s; NoFootsteps:Set(s) end })
    Mov:Toggle({ Name = 'Minicopter Fly', Flag = 'CopterFly', Default = false, Risk = 'risky', Callback = function(s) flags['CopterFly'] = s end })
    Mov:Slider({ Name = 'Fly Speed', Flag = 'CopterSpeed', Min = 10, Max = 100, Default = 80, Decimals = 1, Suffix = '', Callback = function(s) flags['CopterSpeed'] = s end })
end

local SpinbotSub = MiscPage

do
    local Spin = SpinbotSub:Section({ Name = 'Anti-Aim', Side = 2 })
    Spin:Toggle({ Name = 'Spinbot', Flag = 'Anti Aim', Default = false, Callback = function(s) flags['Anti Aim'] = s end })
    Spin:Toggle({ Name = 'Local Head Rappery', Flag = 'Jittar', Default = false, Callback = function(s) flags['Jittar'] = s; if s then EnableFakePitch() else DisableFakePitch() end end }):Keybind({ Flag = 'Spinar', Default = Enum.KeyCode.N, Mode = 'Toggle', Callback = function(s) flags['Spinar'] = type(s) == "table" and s or {active = s == true} end })
    Spin:Slider({ Name = 'Spinbot Speed', Flag = 'Anti Aim Speed', Min = 1, Max = 200, Default = 50, Decimals = 1, Suffix = '', Callback = function(s) flags['Anti Aim Speed'] = s end })
    Spin:Toggle({ Name = "Underground AA", Flag = "Underground AA", Default = false, Risk = 'risky', Tooltip = 'may not work', Callback = function(state)
        if state then
            if not _G.undergroundConnection then
                _G.dysenc = {}
                local animation = Instance.new("Animation")
                animation.AnimationId = "rbxassetid://13435049596"
                _G.undergroundConnection = run_service.Heartbeat:Connect(function()
                    local keybind = flags["Underground AA Keybind"]
                    if keybind and type(keybind) == "table" and keybind.active then
                        if not _G.animationTrack or not _G.animationTrack.IsPlaying then
                            pcall(function()
                        local char = local_player.Character
                                local hum = char and char:FindFirstChildWhichIsA("Humanoid")
                                if hum then
                                    _G.animationTrack = hum:LoadAnimation(animation)
                                    _G.animationTrack.Looped = true
                                    _G.animationTrack:Play()
                                end
                            end)
                        end
                        local char = local_player.Character
                        local root = char and char:FindFirstChild("HumanoidRootPart")
                        if root then
                            local oldCF = root.CFrame
                            local oldRot = oldCF.Rotation
                            root.CFrame = oldCF + Vector3.new(0, -1.9, 0)
                            task.defer(function()
                                if root and root.Parent then
                                    local pos = root.Position
                                    root.CFrame = CFrame.new(pos.X, oldCF.Position.Y, pos.Z) * oldRot
                                end
                            end)
                        end
                    else
                        if _G.animationTrack and _G.animationTrack.IsPlaying then
                            pcall(function() _G.animationTrack:Stop() end)
                        end
                    end
                end)
            end
        else
            if _G.undergroundConnection then
                _G.undergroundConnection:Disconnect()
                _G.undergroundConnection = nil
            end
            if _G.animationTrack then
                pcall(function() _G.animationTrack:Stop(); _G.animationTrack:Destroy() end)
                _G.animationTrack = nil
            end
        end
    end }):Keybind({ Flag = "Underground AA Keybind", Default = Enum.KeyCode.X, Mode = "Toggle", Callback = function(s) flags["Underground AA Keybind"] = type(s) == "table" and s or {active = s == true} end })
end

do
    local Cam = MiscPage:Section({ Name = 'Camera', Side = 1 })
    Cam:Toggle({ Name = 'Camera FOV', Flag = 'FOV', Default = false, Callback = function(s) flags['FOV'] = s end })
    Cam:Slider({ Name = 'FOV Amount', Flag = 'FOV Ammount', Min = 30, Max = 120, Default = 70, Decimals = 1, Suffix = 'В°', Callback = function(s) flags['FOV Ammount'] = s end })
    Cam:Toggle({ Name = 'Zoom', Flag = 'Zoom', Default = false, Callback = function(s) flags['Zoom'] = s end }):Keybind({ Flag = 'Zoom Keybind', Default = Enum.KeyCode.V, Mode = 'Hold', Callback = function(s) flags['Zoom Keybind'] = type(s) == "table" and s or {active = s == true} end })
    Cam:Slider({ Name = 'Zoom Amount', Flag = 'Zoom Ammount', Min = 5, Max = 70, Default = 30, Decimals = 1, Suffix = 'В°', Callback = function(s) flags['Zoom Ammount'] = s end })
    Cam:Toggle({ Name = 'Freecam', Flag = 'Enable Freecam', Default = false, Callback = function(s) flags['Enable Freecam'] = s end }):Keybind({ Flag = 'Freecam Keybind', Default = Enum.KeyCode.Z, Mode = 'Toggle', Callback = function(s) flags['Freecam Keybind'] = type(s) == "table" and s or {active = s == true} end })
    Cam:Slider({ Name = 'Freecam Speed', Flag = 'Freecam Speed', Min = 0.5, Max = 10, Default = 2, Decimals = 0.1, Suffix = '', Callback = function(s) flags['Freecam Speed'] = s end })
    Cam:Slider({ Name = 'Freecam Sensitivity', Flag = 'Freecam Sensitivity', Min = 0.1, Max = 1, Default = 0.3, Decimals = 0.01, Suffix = '', Callback = function(s) flags['Freecam Sensitivity'] = s end })
    Cam:Toggle({ Name = 'Third Person', Flag = 'Third Person', Default = false, Callback = function(s) flags['Third Person'] = s end }):Keybind({ Flag = 'Third Person Key', Default = Enum.KeyCode.I, Mode = 'Toggle', Callback = function(s) flags['Third Person Key'] = type(s) == "table" and s or {active = s == true} end })
    Cam:Slider({ Name = 'Third Person Distance', Flag = 'Third Person Distance', Min = 1, Max = 30, Default = 5, Decimals = 0.1, Suffix = '', Callback = function(s) flags['Third Person Distance'] = s end })

    local Fps = MiscPage:Section({ Name = 'Potato Graphics', Side = 1 })
    
    Fps:Toggle({ Name = 'Potato Graphics', Flag = 'potato_mode', Default = false, Callback = function(state)
        flags['potato_mode'] = state
    end })
end

Library:Notification('dopamine crack by @nullwavve | ' .. locale.text('loaded'), 5)

        end)()



do
    local _copterConn = nil
    local _copterActive = false
    local COPTER_SPEED = 80

    local function _isInCopter()
        local char = local_player.Character
        if not char then return false, nil end
        local hum = char:FindFirstChildOfClass("Humanoid")
        if not hum or not hum.SeatPart then return false, nil end
        local seat = hum.SeatPart
        local vehicle = seat.Parent
        if not vehicle then return false, nil end
        if vehicle.Name ~= "Minicopter" then return false, nil end
        local base = vehicle:FindFirstChild("Base")
        if not base then return false, nil end
        return true, base
    end

    local function _startCopter(base)
        if _copterActive then return end
        _copterActive = true

        _copterConn = run_service.RenderStepped:Connect(function(dt)
            local inCopter, b = _isInCopter()
            if not inCopter then
                _copterActive = false
                _copterConn:Disconnect()
                _copterConn = nil
                getgenv()._flyActive = false
                return
            end

            if not flags["CopterFly"] then
                getgenv()._flyActive = false
                return
            end
            getgenv()._flyActive = true

            local cam = workspace.CurrentCamera
            local cf = b.CFrame
            local move = Vector3.zero

            local look = cam.CFrame.LookVector
            local right = cam.CFrame.RightVector

            local yaw   = math.atan2(-look.X, -look.Z)
            local pitch = math.asin(math.clamp(look.Y, -1, 1))

            if uis:IsKeyDown(Enum.KeyCode.W) then move += look end
            if uis:IsKeyDown(Enum.KeyCode.S) then move -= look end
            if uis:IsKeyDown(Enum.KeyCode.A) then move -= right end
            if uis:IsKeyDown(Enum.KeyCode.D) then move += right end

            if uis:IsKeyDown(Enum.KeyCode.LeftShift) then
                move += Vector3.new(0, 1, 0)
            end
            if uis:IsKeyDown(Enum.KeyCode.LeftControl) then
                move -= Vector3.new(0, 1, 0)
            end

            if move.Magnitude > 0 then
                local speed = flags["CopterSpeed"] or 80
                local newPos = cf.Position + move.Unit * speed * dt
                b.CFrame = CFrame.new(newPos)
                    * CFrame.Angles(0, yaw, 0)
                    * CFrame.Angles(pitch * 0.5, 0, 0)
                b.AssemblyLinearVelocity = Vector3.zero
                b.AssemblyAngularVelocity = Vector3.zero
            else
                b.CFrame = CFrame.new(cf.Position)
                    * CFrame.Angles(0, yaw, 0)
                b.AssemblyLinearVelocity = Vector3.zero
                b.AssemblyAngularVelocity = Vector3.zero
            end
        end)
    end

    local function _checkSeat()
        local inCopter, base = _isInCopter()
        if inCopter and not _copterActive then
            _startCopter(base)
        end
    end

    task.spawn(function()
        while true do
            task.wait(0.5)
            _checkSeat()
        end
    end)

    local_player.CharacterAdded:Connect(function()
        _copterActive = false
        if _copterConn then
            pcall(function() _copterConn:Disconnect() end)
            _copterConn = nil
        end
    end)
end

task.spawn(function()
    task.wait(0.5)
    local defaultFlags = {
        ['Chamsi'] = false, ['Colarss'] = {Color=tint.gun,Transparency=0},
        ['GunNiger'] = false, ['Colarss2'] = {Color=tint.arms,Transparency=0},
        ['gaymaterial'] = 'SmoothPlastic', ['gunChamsMaterial'] = 'Metal', ['Viewmodel Position'] = false,
        ['No Viewmodel Bob'] = false, ['No Gun Effects'] = false,
        ['Viewmodel Position X'] = 0, ['Viewmodel Position Y'] = 0, ['Viewmodel Position Z'] = 0,
        ['Rotatin X'] = 0, ['Rotatin Position Y'] = 0, ['Rotatin Position Z'] = 0,
        ['Bullet Tracers'] = false, ['Tracer Color'] = {Color=tint.bullet,Transparency=0},
        ['Hitmarkers'] = false, ['Hitlogs'] = false, ['Hitsounds'] = false,
        ['HitmarkerColor'] = {Color=tint.hit,Transparency=0},
        ['No Grass'] = false, ['Enable No Fog'] = false, ['Lighting Brightness'] = 2,
        ['Enable Fullbright'] = false, ['Enable Ambient'] = false, ['Enable Outdoor Ambient'] = false,
        ['Outdoor Ambient Accent'] = {Color=tint.outdoor,Transparency=0},
        ['Ambient Accent'] = {Color=tint.ambient,Transparency=0},
        ['word'] = false, ['Hemp'] = false, ['Stone'] = false, ['Sulfur'] = false,
        ['Iron'] = false, ['BoomNigar'] = false,
        ['Skybox Enabled'] = false,
        ['StoneDist'] = 450, ['SulfurDist'] = 400, ['IronDist'] = 500,
        ['giganigacolar'] = {Color=tint.raid,Transparency=0},
        ['Always Grounded'] = false, ['NoJumpi'] = false,
        ['Always Sprint'] = false, ['NoFallDamage'] = false, ['NoSpikeDmg'] = false,
        ['FlyEnabled'] = false, ['FlySpeed'] = 40, ['FlyKeybind'] = {active=false,mode='Toggle',key=Enum.KeyCode.V},
        ['Silent Walk'] = false,
        ['Strafe'] = false, ['StrafeBind'] = {active=false,mode='Toggle',key=Enum.KeyCode.U},
        ['Strafe Dist'] = 5, ['Strafe Speed'] = 16, ['Strafe Random'] = 4,
        ['StrafeMode'] = 'Spin', ['Sprint Speed'] = 27,
        ['Anti Aim'] = false, ['Jittar'] = false,
        ['Spinar'] = {active=false,mode='Toggle',key=Enum.KeyCode.N},
        ['Anti Aim Speed'] = 50, ['Underground AA'] = false,
        ['Underground AA Keybind'] = {active=false,mode='Toggle',key=Enum.KeyCode.X},
        ['FOV'] = false, ['FOV Ammount'] = 70, ['Zoom'] = false,
        ['Zoom Keybind'] = {active=false,mode='Hold',key=Enum.KeyCode.Z},
        ['Zoom Ammount'] = 30, ['Enable Freecam'] = false,
        ['Freecam Keybind'] = {active=false,mode='Toggle',key=Enum.KeyCode.K},
        ['Freecam Speed'] = 2, ['Freecam Sensitivity'] = 0.3,
        ['Third Person'] = false,
        ['Third Person Key'] = {active=false,mode='Toggle',key=Enum.KeyCode.J},
        ['Third Person Distance'] = 5,
        ['NoRecoil'] = false, ['ForceShoot'] = false,
        ['No Spread'] = false, ['gun firerate'] = false, ['gun auto'] = false,
        ['rapid fire speed'] = 3,
        ['MeleeMods'] = false, ['MeleeSwingSpeed'] = 3, ['MeleeSwingRange'] = 5,
        ['CopterFly'] = false, ['CopterSpeed'] = 80,
        ['Admin'] = false, ['StaffAll'] = false,
    }
    for k, v in pairs(defaultFlags) do
        if flags[k] == nil then flags[k] = v end
    end
end)

do
    do
        local players_service = cloneref(game:GetService("Players"))
        local cached = players_service:GetPlayers()
        players_service.PlayerAdded:Connect(function(p) table.insert(cached, p) end)
        players_service.PlayerRemoving:Connect(function(p)
            for i = #cached, 1, -1 do
                if cached[i] == p then table.remove(cached, i) break end
            end
        end)
        getgenv()._playerCache = cached
    end

    getgenv()._camCache = workspace.CurrentCamera
    workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(function()
        getgenv()._camCache = workspace.CurrentCamera
    end)
end

local ESPObjects = {}
local UPDATE_INTERVAL = 0.1
local lastUpdate = 0

local function getObjectPosition(obj)
    if obj:IsA("BasePart") then
        return obj.Position
    elseif obj:IsA("Model") then
        return obj:GetPivot().Position
    end
end

local function createBillboard(adornee, text, color)
    local billboard = Instance.new("BillboardGui")
    billboard.Name = "ItemESP"
    billboard.Adornee = adornee
    billboard.Size = UDim2.fromOffset(110, 22)
    billboard.StudsOffset = Vector3.new(0, 1.6, 0)
    billboard.AlwaysOnTop = true

    local label = Instance.new("TextLabel")
    label.AutoLocalize = false
    label.Size = UDim2.fromScale(1, 1)
    label.BackgroundTransparency = 1
    label.TextScaled = false
    label.TextSize = 13  
    label.Font = Enum.Font.SourceSansBold 
    label.TextColor3 = color
    label.TextStrokeTransparency = 0.3
    label.TextStrokeColor3 = Color3.new(0, 0, 0) 
    label.Text = text
    label.Parent = billboard

    billboard.Parent = adornee
    return {board = billboard, label = label, color = color}
end

local function clearResources()
    for obj, record in pairs(ESPObjects) do
        record.board:Destroy()
        ESPObjects[obj] = nil
    end
end
cleanupResources = clearResources
local generation = 0
local function scanObject(obj, config, origin)
    if not config or not config.Enabled then return end
    local pos = getObjectPosition(obj)
    if not pos then return end
    local distance = (pos - origin).Magnitude
    if not (distance <= config.MaxDistance) then return end
    local adornee = obj
    if obj:IsA("Model") then
        adornee = obj.PrimaryPart or obj:FindFirstChildWhichIsA("BasePart", true)
    end
    if not adornee then return end
    local record = ESPObjects[obj]
    local rounded = math.round(distance)
    if record and record.board.Parent ~= adornee then
        record.board:Destroy()
        record = nil
    end
    if not record then
        record = createBillboard(adornee, locale.text("%s [%dm]"):format(locale.text(obj.Name), rounded), config.Color)
        ESPObjects[obj] = record
    elseif record.distance ~= rounded or record.name ~= obj.Name or record.language ~= locale.code then
        record.label.Text = locale.text("%s [%dm]"):format(locale.text(obj.Name), rounded)
    end
    if record.color ~= config.Color then
        record.label.TextColor3 = config.Color
        record.color = config.Color
    end
    record.language = locale.code
    record.distance, record.name, record.seen = rounded, obj.Name, generation
end

local function Reso()
    if unloaded or not flags["word"] then
        if next(ESPObjects) then clearResources() end
        return
    end
    local now = os.clock()
    if now - lastUpdate < UPDATE_INTERVAL then return end
    lastUpdate = now
    local char = local_player.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")
    if not root then clearResources() return end
    local origin = root.Position
    generation += 1
    local hemp = Settings.Hemp.Enabled and Workspace:FindFirstChild("Hemp")
    if hemp then
        for _, obj in ipairs(hemp:GetChildren()) do scanObject(obj, Settings.Hemp, origin) end
    end
    local ores = (Settings.stone.Enabled or Settings.iron.Enabled or Settings.sulfur.Enabled)
        and Workspace:FindFirstChild("ores")
    if ores then
        for _, obj in ipairs(ores:GetChildren()) do scanObject(obj, Settings[obj.Name], origin) end
    end
    for obj, record in pairs(ESPObjects) do
        if record.seen ~= generation then
            record.board:Destroy()
            ESPObjects[obj] = nil
        end
    end
end

local gxentry = {}

function gxentry:Instance(ClassName, Properties)
    local Instance = Instance.new(ClassName)
    for Index, Value in next, Properties do
        Instance[Index] = Value
    end
    return Instance
end

local trac = false
local mark = false

function gxentry:CreateBeam(origin, direction)
    if not flags["Bullet Tracers"] then return end

    if getgenv().silent and closest_part then
        direction = closest_part.Position
    end

    local tracerColor =
        flags["Tracer Color"] and flags["Tracer Color"].Color
        or tint.bullet

    local textureId = tracers_ids[flags["Bulat Type"]]
    if not textureId then return end

    local tracer = Instance.new("Model")
    tracer.Parent = workspace

    local part0 = Instance.new("Part")
    part0.Size = Vector3.new(0.001, 0.001, 0.001)
    part0.Transparency = 1
    part0.Anchored = true
    part0.CanCollide = false
    part0.Position = origin
    part0.Parent = tracer

    local part1 = part0:Clone()
    part1.Position = direction
    part1.Parent = tracer

    local att0 = Instance.new("Attachment", part0)
    local att1 = Instance.new("Attachment", part1)

    local beam = Instance.new("Beam")
    beam.Attachment0 = att0
    beam.Attachment1 = att1
    beam.Parent = tracer

    beam.FaceCamera = true
    beam.Segments = 20 
    beam.Width0 = 0.75
    beam.Width1 = 0.75

    beam.Color = ColorSequence.new(tracerColor)
    beam.LightEmission = 1
    beam.LightInfluence = 0

    beam.Texture = textureId
    beam.TextureMode = Enum.TextureMode.Wrap
    beam.TextureLength = 12 
    beam.TextureSpeed = 2   

    task.delay(3, function()
        tracer:Destroy()
    end)

    return tracer
end

local needmark = false

function gxentry:CreateHitmarker(Direction)
    if not flags["Hitmarkers"] or not needmark then return end
    needmark = false

    local ProtectedModel = gxentry:Instance("Model", { Parent = workspace })

    local HitmarkerPart = gxentry:Instance("Part", {
        Position = Direction,
        Size = Vector3.new(0.1, 0.1, 0.1),
        Transparency = 1,
        CanCollide = false,
        Anchored = true,
        Parent = ProtectedModel,
    })

    local HitmarkerGui = gxentry:Instance("BillboardGui", {
        Size = UDim2.new(0, 20, 0, 20),
        AlwaysOnTop = true,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
        Parent = HitmarkerPart,
    })

    local HitmarkerData = {
        { UDim2.new(0, 7, 0, 1), UDim2.new(0, 0, 0.35, -6), 45 },
        { UDim2.new(0, 7, 0, 1), UDim2.new(0, 0, 0.35, 4), -45 },
        { UDim2.new(0, 7, 0, 1), UDim2.new(1, -10, 0.35, -6), -45 },
        { UDim2.new(0, 7, 0, 1), UDim2.new(1, -10, 0.35, 4), 45 },
    }

    for _, Data in next, HitmarkerData do
        local Line = gxentry:Instance("Frame", {
            Size = Data[1],
            BackgroundColor3 = type(flags["HitmarkerColor"]) == "table" and flags["HitmarkerColor"].Color or tint.hit,
            BackgroundTransparency = 0,
            BorderSizePixel = 0,
            Position = Data[2],
            Rotation = Data[3],
            Parent = HitmarkerGui,
        })
    end
    needmark = false
    task.delay(5, function()
        for Index = 1, 100 do
            for _, Object in pairs(HitmarkerGui:GetChildren()) do
                if Object:IsA("Frame") then
                    Object.BackgroundTransparency = Index / 100
                end
            end

            task.wait()
        end

        HitmarkerGui:Destroy()
        HitmarkerPart:Destroy()
        ProtectedModel:Destroy()
    end)
end

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local FireVisuals = safeRequirePath(ReplicatedStorage, { "Gun", "Scripts", "FireVisuals" }, "FireVisuals")

local oldNew = FireVisuals.new

FireVisuals.new = function(...)
    local self = oldNew(...)

    if self and self.Hit then
        self.Hit.Event:Connect(function(hitResult)
            if not hitResult then return end
            if not hitResult.Position then return end

            if self.IsReplicated then
                return 
            end

            local cam = workspace.CurrentCamera
            if not cam then return end

            local origin = cam.CFrame.Position
            local hitpos = hitResult.Position
            gxentry:CreateHitmarker(hitpos)

            gxentry:CreateBeam(origin, hitpos)
        end)
    end

    return self
end

do
    local _defaultFOV = 70
    local _fovConn = nil

    local function _applyCameraFOV()
        if _fovConn then return end
        _fovConn = run_service.RenderStepped:Connect(function()
            local cam = workspace.CurrentCamera
            if not cam then return end

            if flags["FOV"] then
                local fov = flags["FOV Ammount"] or 70
                if cam.FieldOfView ~= fov then
                    getgenv()._scriptFOV = true
                    cam.FieldOfView = fov
                    getgenv()._scriptFOV = false
                end
            end

            if flags["Zoom"] and type(flags["Zoom Keybind"]) == "table" and flags["Zoom Keybind"].active then
                local zoomFOV = flags["Zoom Ammount"] or 30
                if cam.FieldOfView ~= zoomFOV then
                    getgenv()._scriptFOV = true
                    cam.FieldOfView = zoomFOV
                    getgenv()._scriptFOV = false
                end
            elseif not flags["FOV"] then
                if cam.FieldOfView ~= _defaultFOV then
                    getgenv()._scriptFOV = true
                    cam.FieldOfView = _defaultFOV
                    getgenv()._scriptFOV = false
                end
            end
        end)
    end

    _applyCameraFOV()

    local_player.CharacterAdded:Connect(function()
        task.wait(0.5)
        _defaultFOV = workspace.CurrentCamera.FieldOfView
    end)
end

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local GunBase = safeRequirePath(ReplicatedStorage, { "Gun", "Scripts", "GunBase" }, "GunBase")

local oldGetSpread = GunBase.getSpread

function GunBase:getSpread(...)
    if not flags["No Spread"] then
        return oldGetSpread(self, ...)
    end

    return 0
end

getgenv()._scriptFOV = false

local function setScriptFOV(fov)
    getgenv()._scriptFOV = true
    camera.FieldOfView = fov
    getgenv()._scriptFOV = false
end

do
    local _defaultFOV = camera.FieldOfView
    local _fovConn = nil

    local function _startNoGunEffects()
        if _fovConn then return end
        _fovConn = camera:GetPropertyChangedSignal("FieldOfView"):Connect(function()
            if not flags["No Gun Effects"] then return end
            if getgenv()._scriptFOV then return end
            getgenv()._scriptFOV = true
            camera.FieldOfView = _defaultFOV
            getgenv()._scriptFOV = false
        end)
    end

    local function _stopNoGunEffects()
        if _fovConn then
            pcall(function() _fovConn:Disconnect() end)
            _fovConn = nil
        end
    end

    pcall(function()
local GC = safeRequirePath(rs, { "Gun", "Scripts", "GunClient" }, "GunClient")
        for _, name in ipairs({ "zoomIn", "zoomOut", "setZoom", "aimIn", "aimOut", "onAimIn", "onAimOut" }) do
            if type(GC[name]) == "function" then
                local orig = GC[name]
                GC[name] = function(self, ...)
                    if flags["No Gun Effects"] then return end
                    return orig(self, ...)
                end
            end
        end
    end)

    pcall(function()
local TC = safeRequirePath(rs, { "Tool", "Scripts", "ToolClient" }, "ToolClient")
        for _, name in ipairs({ "zoomIn", "zoomOut", "setZoom", "aimIn", "aimOut", "onAimIn", "onAimOut" }) do
            if type(TC[name]) == "function" then
                local orig = TC[name]
                TC[name] = function(self, ...)
                    if flags["No Gun Effects"] then return end
                    return orig(self, ...)
                end
            end
        end
    end)

    task.spawn(function()
        task.wait(2)
        for _, v in pairs(getgc(true)) do
            if type(v) == "table" then
                for _, name in ipairs({ "zoomIn", "zoomOut", "aimIn", "aimOut", "setFOV", "setZoom" }) do
                    if type(rawget(v, name)) == "function" then
                        local orig = rawget(v, name)
                        rawset(v, name, function(self, ...)
                            if flags["No Gun Effects"] then return end
                            return orig(self, ...)
                        end)
                    end
                end
            end
        end
    end)

    _startNoGunEffects()

    local_player.CharacterAdded:Connect(function()
        _defaultFOV = camera.FieldOfView
        _stopNoGunEffects()
        task.wait(0.5)
        _startNoGunEffects()
    end)
end

local trackedViewModel
local ViewModelModule = safeRequirePath(ReplicatedStorage, { "ViewModel", "Scripts", "ViewModel" }, "ViewModel")

local oldUpdate = ViewModelModule.updateCFrame
local function updateViewModel(self, smooth, dt)
	if flags["No Viewmodel Bob"] and self then
		pcall(function()
			if self.bobOffset ~= nil then self.bobOffset = CFrame.new() end
			if self.swayOffset ~= nil then self.swayOffset = CFrame.new() end
			if self.bob ~= nil then self.bob = Vector3.zero end
			if self.sway ~= nil then self.sway = Vector3.zero end
			if self.bobCFrame ~= nil then self.bobCFrame = CFrame.new() end
			if self.swayCFrame ~= nil then self.swayCFrame = CFrame.new() end
		end)
	end

	oldUpdate(self, smooth, dt)

	if not unloaded and self and typeof(self.viewModel) == "Instance" then
		trackedViewModel = self.viewModel
	end
	if not self.viewModel then return end
	if not viewenabal then return end

	local pos = CFrame.new(
		xere or 0,
		yere or 0,
		zere or 0
	)

	local rot = CFrame.Angles(
		math.rad(rotX or 0),
		math.rad(rotY or 0),
		math.rad(rotZ or 0)
	)

	self.viewModel:PivotTo(
		self.viewModel:GetPivot() * pos * rot
	)
end

if type(oldUpdate) == "function" and not rawget(ViewModelModule, "__dummyModule") and not table.isfrozen(ViewModelModule) then
    ViewModelModule.updateCFrame = updateViewModel
end



do
    local watched, candidates, painted = {}, {}, {}
    local dirty, active, elapsed = true, false, 0
    local interval = 0.1
    local previousHands, previousGun, previousView
    local defaults = {arm = "SmoothPlastic", gun = "Metal"}
    local weaponNames = {
        gun = true, weapon = true, weapons = true, firearm = true,
        rifle = true, shotgun = true, pistol = true, revolver = true, smg = true,
    }
    local function namedRole(key)
        key = key:gsub("^viewmodel",""):gsub("^firstperson",""):gsub("^vm",""):gsub("^fp","")
        key = key:gsub("^left",""):gsub("^right",""):gsub("left$",""):gsub("right$","")
        key = key:gsub("mesh$",""):gsub("part$",""):gsub("model$",""):gsub("rig$","")
        if weaponNames[key] then return "gun" end
        if #key > 1 and key ~= "lowerarm" then
            local short = key:match("^[lr](.+)$") or key:match("^(.+)[lr]$")
            if short then key = short end
        end
        if key == "arm" or key == "arms" or key == "forearm" or key == "upperarm"
            or key == "lowerarm" or key == "hand" or key == "hands" or key == "glove"
            or key == "gloves" or key == "sleeve" or key == "sleeves" or key == "wrist" then
            return "arm"
        end
        return nil
    end

    local function opticalLayer(key)
        return key:find("lens",1,true) or key:find("reticle",1,true)
            or key:find("crosshair",1,true) or key:find("glass",1,true)
            or key == "sightdot" or key == "screen"
    end
    local excluded = {
        effects = true, vfx = true, fx = true, muzzleflash = true, flash = true,
        smoke = true, particles = true, light = true, camera = true, camerapart = true,
        root = true, rootpart = true, humanoidrootpart = true, aimpart = true,
        head = true, torso = true, bodyrig = true, clothing = true,
    }
    local function partRole(part, root, character)
        local item, role = part, nil
        local inView, protected, accessory = false, false, false
        while item do
            if item == root and item:IsA("Camera") then break end
            if item:IsA("Tool") then
                if character then return nil end
                role = role or "gun"
                break
            end
            local key = item.Name:lower():gsub("[^a-z]","")
            if not inView and (opticalLayer(key) or excluded[key]) then protected = true end
            if item == trackedViewModel or key == "viewmodel" or key == "firstpersonmodel" then
                inView = true
            end
            if item:IsA("Accessory") then accessory = true end
            role = role or namedRole(key)
            if item == root then break end
            item = item.Parent
        end
        if role == "arm" and not accessory then return "arm" end
        if character or protected then return nil end
        
        if role == "gun" or (inView and not accessory) then return "gun" end
        return nil
    end

    
    
    local function setVisual(data, object, key, value)
        local current = object[key]
        local props = data[object]
        local record = props and props[key]
        if current == value or (record and record.applied == current and record.wanted == value) then return end
        if not props then
            props = {}
            data[object] = props
        end
        if not record then
            record = {before = current}
            props[key] = record
        elseif current ~= record.applied then
            record.before = current
        end
        object[key] = value
        record.applied, record.wanted = object[key], value
    end

    local finishes = {}
    local function returnSurface(part,info)
        if not info or not info.held then return end
        info.held = false
        local surface = info.surface
        if surface and not surface.Parent and not part:FindFirstChildOfClass("SurfaceAppearance") then
            
            pcall(function() surface.Parent = part end)
        end
    end

    local function restore(part)
        local data = painted[part]
        if not data then return end
        painted[part] = nil
        local info = finishes[part]
        finishes[part] = nil
        for object, props in pairs(data) do
            if props.Material and object.Material == props.Material.applied then
                object.Material = props.Material.before
                props.Material = nil
            end
            for key, record in pairs(props) do
                
                pcall(function()
                    if object[key] == record.applied then object[key] = record.before end
                end)
            end
        end
        returnSurface(part,info)
    end

    
    local function finishProperty(data, part, key, value)
        local props = data[part]
        local record = props and props[key]
        if value == nil then
            if record then
                if part[key] == record.applied then part[key] = record.before end
                props[key] = nil
            end
            return
        end
        if key == "Transparency" then
            local current = part.Transparency
            local original = record and current == record.applied and record.before or current
            value = math.max(value, original)
        end
        setVisual(data, part, key, value)
    end

    
    local function originalValue(part, key)
        local data = painted[part]
        local record = data and data[part] and data[part][key]
        local current = part[key]
        if record and current == record.applied then return record.before end
        return current
    end

    local function paintWeaponSurface(part, data, color, rebuild)
        local info = finishes[part]
        if not info then
            info = {}
            finishes[part] = info
            rebuild = true
        end
        local solid = originalValue(part, "Transparency") <= 0.01 and part.LocalTransparencyModifier <= 0.01
        if rebuild then
            info.layers = {}
            local surface = part:FindFirstChildOfClass("SurfaceAppearance")
            if surface and surface ~= info.surface then
                
                info.surface = surface
                info.held = false
            elseif not surface and not info.held then
                info.surface = nil
            end
            local name = part.Name:lower()
            local sight = name:find("sight",1,true) or name:find("scope",1,true) or name:find("optic",1,true)
            for _, child in ipairs(part:GetChildren()) do
                if child:IsA("SpecialMesh") then
                    table.insert(info.layers,child)
                elseif (child:IsA("Decal") or child:IsA("Texture")) and not sight
                    and not opticalLayer(child.Name:lower():gsub("[^a-z]","")) then
                    table.insert(info.layers,child)
                end
            end
        end

        local surface = info.surface
        if surface and info.held and surface.Parent ~= nil then
            info.held = false
            if surface.Parent ~= part then
                info.surface = nil
                surface = nil
            end
        end
        if surface then
            local mode = surface.AlphaMode.Name
            if solid and (mode == "Opaque" or mode == "Overlay") then
                if surface.Parent == part then
                    finishProperty(data,surface,"Color",nil)
                    info.held = pcall(function() surface.Parent = nil end)
                end
            else
                solid = false
                if info.held then returnSurface(part,info) end
            end
            if surface.Parent == part then
                solid = false
                setVisual(data,surface,"Color",color)
            end
        end
        if part:IsA("MeshPart") then
            finishProperty(data,part,"TextureID",solid and "" or nil)
        end
        for _, layer in ipairs(info.layers) do
            if layer.Parent == part then
                if layer:IsA("SpecialMesh") then
                    finishProperty(data,layer,"TextureId",solid and "" or nil)
                    finishProperty(data,layer,"VertexColor",solid and Vector3.new(1,1,1) or nil)
                else
                    finishProperty(data,layer,"Transparency",solid and 1 or nil)
                end
            end
        end
    end

    local function applyPart(part, color, finish, refresh, weapon)
        local data = painted[part]
        if not data then
            data = {}
            painted[part] = data
            refresh = true
        end
        setVisual(data, part, "MaterialVariant", "")
        setVisual(data, part, "Material", finish.material)
        finishProperty(data, part, "Reflectance", finish.reflectance)
        finishProperty(data, part, "Transparency", finish.transparency)
        if part:IsA("PartOperation") then setVisual(data, part, "UsePartColor", true) end
        setVisual(data, part, "Color", color)
        setVisual(data, part, "CastShadow", false)
        if weapon then paintWeaponSurface(part,data,color,refresh) end
    end

    local function changed(item)
        if item:IsA("BasePart") or item:IsA("Tool") or item:IsA("SpecialMesh")
            or item:IsA("SurfaceAppearance") or item:IsA("Decal") or item:IsA("Texture") then
            dirty = true
        end
    end
    local function releaseRoot(root)
        for _, connection in ipairs(watched[root]) do connection:Disconnect() end
        watched[root] = nil
        dirty = true
    end
    local function watch(root)
        if not root or watched[root] then return end
        watched[root] = {root.DescendantAdded:Connect(changed), root.DescendantRemoving:Connect(changed)}
        dirty = true
    end
    local function scan(root, isCharacter)
        if not root then return end
        for _, part in ipairs(root:GetDescendants()) do
            if part:IsA("BasePart") then
                local role = partRole(part, root, isCharacter)
                if role then candidates[part] = role end
            end
        end
    end
    local function clear()
        for root in pairs(watched) do releaseRoot(root) end
        for part in pairs(painted) do restore(part) end
        table.clear(candidates)
        active = false
        previousView = nil
    end
    local function readout(hands, guns, force)
        if not handReadout or (not force and hands == previousHands and guns == previousGun) then return end
        previousHands, previousGun = hands, guns
        local function count(n)
            if n == nil then return locale.text("off") end
            local color = n == 0 and visual.mid or visual.health
            return '<font color="#' .. color .. '">' .. tostring(n) .. '</font>'
        end
        handReadout.Text = locale.text("HANDS") .. "  " .. count(hands) .. "     " .. locale.text("WEAPON") .. "  " .. count(guns)
    end
    locale.onChange(function() readout(previousHands, previousGun, true) end)
    local function refresh()
        interval = 0.1
        local arms, gun = flags["GunNiger"], flags["Chamsi"]
        if not (arms or gun) then
            if active then
                clear()
                readout(nil, nil)
            end
            return
        end
        active = true
        local camera = workspace.CurrentCamera
        local model = trackedViewModel
        if previousView ~= model then
            previousView = model
            dirty = true
        end
        if model and (not model.Parent or not model:IsDescendantOf(workspace)
            or (camera and model:IsDescendantOf(camera))) then model = nil end
        local character = local_player.Character
        local head = character and character:FindFirstChild("Head")
        
        if not (arms and head and head:IsA("BasePart") and head.LocalTransparencyModifier >= 0.9)
            or character == model then character = nil end
        for root in pairs(watched) do
            if root ~= camera and root ~= model and root ~= character then releaseRoot(root) end
        end
        watch(camera)
        watch(model)
        watch(character)
        local rebuild = dirty
        if rebuild then
            dirty = false
            table.clear(candidates)
            scan(camera, false)
            scan(model, false)
            scan(character, true)
        end
        for part in pairs(painted) do
            local role = candidates[part]
            if not role or not part.Parent or (role == "arm" and (not arms or finishes[part]))
                or (role == "gun" and not gun) then restore(part) end
        end
        local now = os.clock()
        local armFinish, armColor = chamsStyles.resolve(flags["gaymaterial"], defaults.arm,
            flags["Colarss2"] and flags["Colarss2"].Color or tint.arms, now)
        local gunFinish, gunColor = chamsStyles.resolve(flags["gunChamsMaterial"], defaults.gun,
            flags["Colarss"] and flags["Colarss"].Color or tint.gun, now)
        local hands, guns = 0, 0
        for part, role in pairs(candidates) do
            if not part.Parent or part.Transparency >= 1 or part.LocalTransparencyModifier >= 1 then
                restore(part)
            elseif role == "arm" and arms then
                applyPart(part, armColor, armFinish, rebuild)
                hands += 1
            elseif role == "gun" and gun then
                if originalValue(part,"Material") == Enum.Material.Glass then
                    restore(part)
                else
                    applyPart(part, gunColor, gunFinish, rebuild, true)
                    guns += 1
                end
            end
        end
        if (hands > 0 and armFinish.animated) or (guns > 0 and gunFinish.animated) then
            interval = 1 / 30
        end
        readout(arms and hands or nil, gun and guns or nil)
    end

    local tickConnection = run_service.Heartbeat:Connect(function(dt)
        if unloaded then return end
        elapsed += dt
        if elapsed < interval then return end
        elapsed %= interval
        refresh()
    end)
    cleanupHands = function()
        tickConnection:Disconnect()
        clear()
        trackedViewModel = nil
        if ViewModelModule.updateCFrame == updateViewModel and not table.isfrozen(ViewModelModule) then
            ViewModelModule.updateCFrame = oldUpdate
        end
    end
end

Protected = Instance.new("ScreenGui", gethui())
Protected.IgnoreGuiInset = true

local ArmorInfoGUI
local ArmorInfoFrame

local function CreateArmorGUI()
    if ArmorInfoGUI and ArmorInfoGUI.Parent then
        ArmorInfoGUI:Destroy()
    end

    local players = game:GetService("Players")
    local TextService = game:GetService("TextService")

    ArmorInfoGUI = Instance.new("ScreenGui")
    ArmorInfoGUI.Name = "PlayerArmorInfoGUI"
    ArmorInfoGUI.ResetOnSpawn = false
    ArmorInfoGUI.Enabled = true
    ArmorInfoGUI.Parent = _safeHui()
    ArmorInfoGUI.DisplayOrder = 999

    local Theme = Library and Library.Theme or {
        Background = Color3.fromRGB(14, 17, 15),
        Border = Color3.fromRGB(12, 12, 12),
        Outline = Color3.fromRGB(42, 49, 45),
        Accent = palette.Lime,
        Text = Color3.fromRGB(235, 235, 235),
        ["Text Stroke"] = Color3.fromRGB(0, 0, 0),
    }

    local Font = (Library and Library.Font) or Font.new("rbxasset://fonts/families/RobotoMono.json")

    ArmorInfoFrame = Instance.new("Frame")
    ArmorInfoFrame.Name = "ArmorInfo"
    ArmorInfoFrame.Parent = ArmorInfoGUI
    ArmorInfoFrame.AnchorPoint = Vector2.new(0, 0.5)
    ArmorInfoFrame.Position = UDim2.new(0, 12, 0.5, 0)
    ArmorInfoFrame.Size = UDim2.new(0, 160, 0, 32)
    ArmorInfoFrame.AutomaticSize = Enum.AutomaticSize.XY
    ArmorInfoFrame.BackgroundColor3 = Theme.Background
    ArmorInfoFrame.BorderColor3 = Theme.Border
    ArmorInfoFrame.BorderSizePixel = 2

    local dragging = false
    local dragstart, startPos
    local UserInputService = game:GetService("UserInputService")

    ArmorInfoFrame.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = true
            dragstart = input.Position
            startPos = ArmorInfoFrame.Position

            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then
                    dragging = false
                end
            end)
        end
    end)

    UserInputService.InputChanged:Connect(function(input)
        if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
            local delta = input.Position - dragstart

            ArmorInfoFrame.Position = UDim2.new(
                startPos.X.Scale,
                startPos.X.Offset + delta.X,
                startPos.Y.Scale,
                startPos.Y.Offset + delta.Y
            )
        end
    end)

    local outlineStroke = Instance.new("UIStroke")
    outlineStroke.Color = Theme.Outline
    outlineStroke.Thickness = 1
    outlineStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    outlineStroke.Parent = ArmorInfoFrame

    local TitleLabel = Instance.new("TextLabel")
    TitleLabel.AutoLocalize = false
    TitleLabel.Parent = ArmorInfoFrame
    TitleLabel.FontFace = Font
    TitleLabel.TextColor3 = Theme.Text
    locale.bind(TitleLabel, "Loadout")
    TitleLabel.Size = UDim2.new(0, 0, 0, 20)
    TitleLabel.BackgroundTransparency = 1
    TitleLabel.Position = UDim2.new(0, 0, 0, -4)
    TitleLabel.BorderSizePixel = 0
    TitleLabel.AutomaticSize = Enum.AutomaticSize.X
    TitleLabel.TextSize = 9

    local titleStroke = Instance.new("UIStroke")
    titleStroke.Color = Theme["Text Stroke"]
    titleStroke.Thickness = 1
    titleStroke.Transparency = 0.6
    titleStroke.Parent = TitleLabel

    local padding = Instance.new("UIPadding")
    padding.PaddingTop = UDim.new(0, 8)
    padding.PaddingBottom = UDim.new(0, 12)
    padding.PaddingRight = UDim.new(0, 8)
    padding.PaddingLeft = UDim.new(0, 8)
    padding.Parent = ArmorInfoFrame

    local Liner = Instance.new("Frame")
    Liner.Parent = ArmorInfoFrame
    Liner.Position = UDim2.new(0, 0, 0, 15)
    Liner.BackgroundColor3 = Theme.Accent
    Liner.BorderSizePixel = 0
    Liner.Size = UDim2.new(1, 0, 0, 1)

    local ICON_SIZE = 32

    local Content = Instance.new("Frame")
    Content.Parent = ArmorInfoFrame
    Content.BackgroundTransparency = 1
    Content.Position = UDim2.new(0, 8, 0, 32)
    Content.Size = UDim2.new(0, (ICON_SIZE + 8) * 6 + 4 * 5, 0, 0)
    Content.AutomaticSize = Enum.AutomaticSize.Y
    Content.ClipsDescendants = false

    local contentLayout = Instance.new("UIGridLayout")
    contentLayout.SortOrder = Enum.SortOrder.LayoutOrder
    contentLayout.CellSize = UDim2.new(0, ICON_SIZE + 8, 0, ICON_SIZE + 8)
    contentLayout.CellPadding = UDim2.new(0, 4, 0, 4)
    contentLayout.FillDirection = Enum.FillDirection.Horizontal
    contentLayout.HorizontalAlignment = Enum.HorizontalAlignment.Left
    contentLayout.VerticalAlignment = Enum.VerticalAlignment.Top
    contentLayout.Parent = Content

    local function getCharacterFromEntry(entry)
        if not entry then
            return nil
        end

        if typeof(entry) == "Instance" and entry:IsA("Model") then
            return entry
        end

        if typeof(entry) == "Instance" and entry:IsA("Player") then
            return entry.Character
        end

        if typeof(entry) == "string" then
            local plr = players:FindFirstChild(entry)

            if plr then
                return plr.Character
            end
        end

        return nil
    end

    local GUN_KEYS = {
        "ak", "m4", "mp5", "pistol", "rifle", "shotgun", "sniper", "smg",
        "gun", "revolver", "crossbow", "bow", "lmg", "carbine", "assault",
        "semi", "burst", "auto", "weapon", "firearm", "musket", "minigun",
        "thompson", "uzi", "vector", "scar", "aug", "p90", "deagle",
    }

    local ARMOR_KEYS = {
        "helmet", "vest", "armor", "armour", "plate", "chest", "jacket",
        "hoodie", "shirt", "pants", "boots", "gloves", "mask", "balaclava",
        "hat", "cap", "hood", "coat", "suit", "gear", "kevlar", "cloth",
        "hazmat", "gasmask", "bandana", "beanie",
    }

    local function isGun(name)
        local n = name:lower()

        for _, k in ipairs(GUN_KEYS) do
            if n:find(k, 1, true) then
                return true
            end
        end

        return false
    end

    local function isArmor(name)
        local n = name:lower()

        for _, k in ipairs(ARMOR_KEYS) do
            if n:find(k, 1, true) then
                return true
            end
        end

        return false
    end

    local function getToolIcon(toolObj)
        if toolObj and toolObj.TextureId and toolObj.TextureId ~= "" then
            return toolObj.TextureId
        end
        if toolObj then
            for _, d in ipairs(toolObj:GetDescendants()) do
                if d:IsA("Decal") and d.Texture ~= "" then
                    return d.Texture
                end
                if d:IsA("ImageLabel") and d.Image ~= "" then
                    return d.Image
                end
            end
        end
        return ""
    end

    local function createItemSlot(name, toolObj)
        local icon = getToolIcon(toolObj)

        local slot = Instance.new("Frame")
        slot.Parent = Content
        slot.BackgroundColor3 = Theme.Background
        slot.BorderSizePixel = 0
        slot.Size = UDim2.new(0, ICON_SIZE + 8, 0, ICON_SIZE + 8)
        slot.AutomaticSize = Enum.AutomaticSize.None
        slot.ClipsDescendants = true

        local slotStroke = Instance.new("UIStroke")
        slotStroke.Color = Theme.Outline
        slotStroke.Thickness = 1
        slotStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        slotStroke.Parent = slot

        local slotCorner = Instance.new("UICorner")
        slotCorner.CornerRadius = UDim.new(0, 3)
        slotCorner.Parent = slot

        local img = Instance.new("ImageLabel")
        img.Parent = slot
        img.Size = UDim2.new(1, -4, 1, -4)
        img.Position = UDim2.new(0, 2, 0, 2)
        img.BackgroundTransparency = 1
        img.ScaleType = Enum.ScaleType.Fit
        img.Image = icon ~= "" and icon or "rbxassetid://0"
        img.ImageTransparency = icon == "" and 1 or 0

        local nameLabel = Instance.new("TextLabel")
        nameLabel.AutoLocalize = false
        nameLabel.Parent = slot
        nameLabel.Size = UDim2.new(1, 0, 0, 12)
        nameLabel.Position = UDim2.new(0, 0, 1, 0)
        nameLabel.AnchorPoint = Vector2.new(0, 1)
        nameLabel.BackgroundColor3 = Color3.new(0, 0, 0)
        nameLabel.BackgroundTransparency = 0.4
        nameLabel.BorderSizePixel = 0
        nameLabel.Text = name
        nameLabel.FontFace = Font
        nameLabel.TextSize = 7
        nameLabel.TextColor3 = Theme.Text
        nameLabel.TextTruncate = Enum.TextTruncate.AtEnd
        nameLabel.Visible = false

        slot.MouseEnter:Connect(function() nameLabel.Visible = true end)
        slot.MouseLeave:Connect(function() nameLabel.Visible = false end)

        if icon == "" then
            img.ImageTransparency = 1
            local fallback = Instance.new("TextLabel")
            fallback.AutoLocalize = false
            fallback.Parent = slot
            fallback.Size = UDim2.new(1, -4, 1, -4)
            fallback.Position = UDim2.new(0, 2, 0, 2)
            fallback.BackgroundTransparency = 1
            fallback.Text = name:sub(1, 4)
            fallback.FontFace = Font
            fallback.TextSize = 8
            fallback.TextColor3 = Theme.Text
            fallback.TextWrapped = true
            fallback.TextScaled = false
        end

        return slot
    end

    local detectedItems = {}
    local itemLabels = {}

    local function updateSize()
    end

    local function addItem(name, toolObj)
        if detectedItems[name] then return end
        detectedItems[name] = true
        local slot = createItemSlot(name, toolObj)
        itemLabels[name] = slot
        updateSize()
    end

    local function clearItems()
        for _, slot in pairs(itemLabels) do
            slot:Destroy()
        end
        itemLabels = {}
        detectedItems = {}
        updateSize()
    end

    function UpdatePlayerArmor(entry)
        clearItems()

        local character = getCharacterFromEntry(entry)

        if not character or not character.Parent then
            locale.bind(TitleLabel, "No target")
            updateSize()
            return
        end

        local plr = players:GetPlayerFromCharacter(character)
        locale.bind(TitleLabel, "%s's Loadout", (plr and plr.Name or character.Name))

        for _, obj in ipairs(character:GetChildren()) do
            if obj:IsA("Tool") then
                addItem(obj.Name, obj)
            end
        end

        if plr then
            local backpack = plr:FindFirstChildOfClass("Backpack")
            if backpack then
                for _, obj in ipairs(backpack:GetChildren()) do
                    if obj:IsA("Tool") then
                        addItem(obj.Name, obj)
                    end
                end
            end
        end
    end

    updateSize()

    return {
        GUI = ArmorInfoGUI,
        Frame = ArmorInfoFrame,
        Update = UpdatePlayerArmor,
        SetTarget = UpdatePlayerArmor
    }
end

local _okArmor, _armorRes = pcall(CreateArmorGUI)
if not _okArmor then _recordErr("CreateArmorGUI", _armorRes) end
local ArmorGUI = (_okArmor and _armorRes) or nil
local ArmorInfoGUI = ArmorGUI and ArmorGUI.GUI or nil

local function _renderArmorViewer()
    if not Configuration.Visuals.PlayerArmorInfoWindow then
        if ArmorInfoGUI then
            ArmorInfoGUI.Enabled = false
        end

        return
    end

    local armorTarget = target_frame and target_frame.target and target_frame.target.entry

    if armorTarget and ArmorGUI then
        ArmorInfoGUI.Enabled = true

        local tid = tostring(armorTarget.UserId or armorTarget)

        if ArmorInfoGUI:GetAttribute("lastTarget") ~= tid then
            ArmorInfoGUI:SetAttribute("lastTarget", tid)
            ArmorGUI:Update(armorTarget)
        end
    else
        if ArmorInfoGUI then
            ArmorInfoGUI.Enabled = false
            ArmorInfoGUI:SetAttribute("lastTarget", "")
        end
    end
end

show_hit_notification = false
hit_target_name = ""
hit_part_name = ""
hit_damage = 0

do
    local _nfd_conn = nil
    local _nfd_health_conn = nil
    local FALL_VEL_THRESHOLD = -50
    local SAFE_VEL = -10

    local function _flyActive()
        local fly_keybind = flags["FlyKeybind"]
        return flags["FlyEnabled"] and typeof(fly_keybind) == "table" and fly_keybind.active
    end

    local function _nfdActive()
        return flags["NoFallDamage"] and not _flyActive()
    end

    local function _setupNFD(char)
        if _nfd_conn then pcall(function() _nfd_conn:Disconnect() end) end
        if _nfd_health_conn then pcall(function() _nfd_health_conn:Disconnect() end) end

        local hrp = char:WaitForChild("HumanoidRootPart", 5)
        local hum = char:WaitForChild("Humanoid", 5)
        if not hrp or not hum then return end

        _nfd_conn = run_service.Heartbeat:Connect(function()
            if not _nfdActive() then return end
            if not hrp or not hrp.Parent then return end

            local vel = hrp.AssemblyLinearVelocity

            if vel.Y < FALL_VEL_THRESHOLD then
                hrp.AssemblyLinearVelocity = Vector3.new(vel.X, SAFE_VEL, vel.Z)
            end
        end)

        local lastHealth = hum.Health

        _nfd_health_conn = hum.HealthChanged:Connect(function(newHealth)
            if not _nfdActive() then
                lastHealth = newHealth
                return
            end

            local state = hum:GetState()

            if state == Enum.HumanoidStateType.Freefall or state == Enum.HumanoidStateType.Landed then
                local drop = lastHealth - newHealth

                if drop > 0 and drop < hum.MaxHealth * 0.5 then
                    hum.Health = lastHealth
                end
            end

            lastHealth = hum.Health
        end)
    end

    if local_player.Character then
        task.spawn(_setupNFD, local_player.Character)
    end

    local_player.CharacterAdded:Connect(function(char)
        task.wait(0.5)
        _setupNFD(char)
    end)
end

do
    local _spikedParts = {}

    local function _disableSpike(obj)
        if not obj or not obj.Parent then return end
        if _spikedParts[obj] then return end
        _spikedParts[obj] = obj.CanTouch
        pcall(function() obj.CanTouch = false end)
    end

    local function _enableSpike(obj)
        if not _spikedParts[obj] then return end
        pcall(function() obj.CanTouch = _spikedParts[obj] end)
        _spikedParts[obj] = nil
    end

    local function _scanAndApply()
        for _, obj in ipairs(Workspace:GetDescendants()) do
            if obj.Name == "Spikes" and obj:IsA("BasePart") then
                if flags["NoSpikeDmg"] then
                    _disableSpike(obj)
                else
                    _enableSpike(obj)
                end
            end
        end
    end

    Workspace.DescendantAdded:Connect(function(obj)
        if obj.Name == "Spikes" and obj:IsA("BasePart") and flags["NoSpikeDmg"] then
            task.defer(function() _disableSpike(obj) end)
        end
    end)

    Workspace.DescendantRemoving:Connect(function(obj)
        _spikedParts[obj] = nil
    end)

    task.spawn(function()
        while true do
            task.wait(10)
            if flags["NoSpikeDmg"] then _scanAndApply() end
        end
    end)

    task.spawn(function()
        task.wait(2)
        _scanAndApply()
    end)
end

function getClosestPlayerInFOV()
    local vp = camera.ViewportSize
    local center = Vector2.new(vp.X * 0.5, vp.Y * 0.5)
    local cam_position = camera.CFrame.Position
    local fov_radius = flags["Enable FOV"] and (flags["FOV Radius"] or 120) or math.huge
    local max_dist_3d = flags["Aimbot Max Distance"] or math.huge

    local best_entry, best_part, best_3d
    local best_screen_dist = math.huge
    local closest_bones = {"Head", "Torso", "UpperTorso", "HumanoidRootPart", "LeftArm", "RightArm", "LeftLeg", "RightLeg"}
    local cachedPlayers = getgenv()._playerCache or players:GetPlayers()

    for _, plr in ipairs(cachedPlayers) do
        if plr == local_player then continue end
        local char = plr.Character
        if not char then continue end
        local hum = char:FindFirstChildOfClass("Humanoid")
        if not hum or hum.Health <= 0 then continue end
        if flags["Friendly Check"] and YallahCheckTeam(plr) then continue end

        local bone = flags["Aimbot Bone"] or "Head"
        local bones = bone == "Closest Bone" and closest_bones or {bone, "UpperTorso", "Torso", "HumanoidRootPart"}
        local seenPart = true
        if flags["Visible Check"] then
            local probe = char:FindFirstChild("Head") or char:FindFirstChild("HumanoidRootPart") or char:FindFirstChild("UpperTorso")
            if not probe then continue end
            seenPart = player_esp.functions.is_visible(char)
            if not seenPart then continue end
        end

        for _, bname in ipairs(bones) do
            local part = char:FindFirstChild(bname)
            if not part then continue end
            local screen_pos, on_screen = camera:WorldToViewportPoint(part.Position)
            if not on_screen or screen_pos.Z <= 0 then continue end
            local dist_3d = (part.Position - cam_position).Magnitude
            if dist_3d > max_dist_3d then continue end
            local screen_dist = (Vector2.new(screen_pos.X, screen_pos.Y) - center).Magnitude
            if screen_dist <= fov_radius and screen_dist < best_screen_dist then
                best_screen_dist = screen_dist
                best_3d = dist_3d
                best_entry = plr
                best_part = part
            end
        end
    end

    if best_entry and best_part then
        target_frame.target.entry = best_entry
        target_frame.target.part = best_part
        target_frame.target.distance = best_3d
    else
        target_frame.target.entry = nil
        target_frame.target.part = nil
        target_frame.target.distance = math.huge
    end

    return best_entry, best_part
end

local _mainFrame = 0

local function _renderLighting()
    if flags["Enable Fullbright"] then
        if lighting.ClockTime ~= 12 then lighting.ClockTime = 12 end
    else lighting.ClockTime = lighting_cache.ClockTime end
    if flags["Enable Ambient"] then
        local a = type(flags["Ambient Accent"]) == "table" and flags["Ambient Accent"].Color or tint.ambient
        if lighting.Ambient ~= a then lighting.Ambient = a end
    else lighting.Ambient = lighting_cache.Ambient end
    if flags["Enable Outdoor Ambient"] then
        local o = type(flags["Outdoor Ambient Accent"]) == "table" and flags["Outdoor Ambient Accent"].Color or tint.outdoor
        if lighting.OutdoorAmbient ~= o then lighting.OutdoorAmbient = o end
    else lighting.OutdoorAmbient = lighting_cache.OutdoorAmbient end
end

local _fov_state = {
    visible = false,
    size = 0,
    bgTransparency = 1,
    strokeColor = tint.fov,
    fillColor = tint.fovFill,
    position = Vector2.new(0,0),
}

local _snap_state = {
    visible = false,
    color = tint.snap,
    position = UDim2.new(0,0,0,0),
    rotation = 0,
    size = UDim2.new(0,0,0,1),
}

local function _renderFOV()
    if flags["Enable FOV"] then
        if not _fov_state.visible then
            fov_circle.Frame.Visible = true
            _fov_state.visible = true
        end

        local fovColor = type(flags["FOV Accent"]) == "table" and flags["FOV Accent"].Color or tint.fov
        if fovColor ~= _fov_state.strokeColor then
            fov_circle.Stroke.Color = fovColor
            _fov_state.strokeColor = fovColor
        end

        if flags["FOV Filled"] then
            local transparency = 1 - ((flags["FOV Fill Opacity"] or 50) / 100)
            if transparency ~= _fov_state.bgTransparency then
                fov_circle.Frame.BackgroundTransparency = transparency
                _fov_state.bgTransparency = transparency
            end

            local fillColor = type(flags["FOV Fill Accent"]) == "table" and flags["FOV Fill Accent"].Color or tint.fovFill
            if fillColor ~= _fov_state.fillColor then
                fov_circle.Frame.BackgroundColor3 = fillColor
                _fov_state.fillColor = fillColor
            end
        else
            if _fov_state.bgTransparency ~= 1 then
                fov_circle.Frame.BackgroundTransparency = 1
                _fov_state.bgTransparency = 1
            end
        end

        local size = (flags["FOV Radius"] or 120) * 2
        if size ~= _fov_state.size then
            fov_circle.Frame.Size = UDim2.new(0, size, 0, size)
            _fov_state.size = size
        end

        local vpSize = camera.ViewportSize
        local center = Vector2.new(vpSize.X * 0.5, vpSize.Y * 0.5)
        if center ~= _fov_state.position then
            fov_circle.Frame.Position = UDim2.fromOffset(center.X, center.Y)
            _fov_state.position = center
        end
    else
        if _fov_state.visible then
            fov_circle.Frame.Visible = false
            _fov_state.visible = false
        end
    end
end

function _renderSnaplines()
    local zoomActive = flags["Zoom"] and type(flags["Zoom Keybind"]) == "table" and flags["Zoom Keybind"].active
    local enabled = (flags["Enable Aimbot"] or getgenv().silent or zoomActive) and flags["Enable Snaplines"]
    local line = snap_lines.line

    if enabled and closest_part then
        local sp = camera:WorldToViewportPoint(closest_part.Position)
        local from = Vector2.new(sp.X, sp.Y)
        local to = uis:GetMouseLocation()
        local offset = to - from
        local position = UDim2.new(0, (from + offset * 0.5).X, 0, (from + offset * 0.5).Y)
        local rotation = math.deg(math.atan2(offset.Y, offset.X))
        local size = UDim2.new(0, math.floor(offset.Magnitude + 0.5), 0, 1)
        local color = type(flags["Snaplines Accent"]) == "table" and flags["Snaplines Accent"].Color or tint.snap

        if position ~= _snap_state.position then
            line.Position = position
            _snap_state.position = position
        end
        if rotation ~= _snap_state.rotation then
            line.Rotation = rotation
            _snap_state.rotation = rotation
        end
        if size ~= _snap_state.size then
            line.Size = size
            _snap_state.size = size
        end
        if color ~= _snap_state.color then
            line.BackgroundColor3 = color
            _snap_state.color = color
        end
        if not _snap_state.visible then
            line.Visible = true
            _snap_state.visible = true
        end
    else
        if _snap_state.visible then
            line.Visible = false
            _snap_state.visible = false
        end
    end
end

function _renderArmorViewer()
    if not Configuration.Visuals.PlayerArmorInfoWindow then ArmorInfoGUI.Enabled = false; return end
    local armorTarget = target_frame.target.entry
    if not armorTarget then
        local mouse = uis:GetMouseLocation()
        local bestDist = math.huge
        local cachedPlayers = getgenv()._playerCache or players:GetPlayers()
        for _, plr in ipairs(cachedPlayers) do
            if plr == local_player then continue end
            local hrp = plr.Character and plr.Character:FindFirstChild("HumanoidRootPart")
            if not hrp then continue end
            local sp, onScreen = camera:WorldToViewportPoint(hrp.Position)
            if onScreen then
                local d = (Vector2.new(sp.X, sp.Y) - mouse).Magnitude
                if d < bestDist then bestDist = d; armorTarget = plr end
            end
        end
    end
    if armorTarget then
        ArmorInfoGUI.Enabled = true
        local tid = tostring(armorTarget.UserId or armorTarget)
        if ArmorInfoGUI:GetAttribute("lastTarget") ~= tid then
            ArmorInfoGUI:SetAttribute("lastTarget", tid)
            pcall(UpdatePlayerArmor, armorTarget)
        end
    else
        ArmorInfoGUI.Enabled = false
        ArmorInfoGUI:SetAttribute("lastTarget", "")
    end
end

function _renderFreecam()
    if flags["Enable Freecam"] and type(flags["Freecam Keybind"]) == "table" and flags["Freecam Keybind"].active then
        if not freecam.enabled then
            freecam.enabled = true
            freecam.old_type = camera.CameraType
            freecam.old_behavior = uis.MouseBehavior
            camera.CameraType = Enum.CameraType.Scriptable
            uis.MouseBehavior = Enum.MouseBehavior.LockCenter
            if local_char and local_char:FindFirstChild("HumanoidRootPart") then
                local_char.HumanoidRootPart.Anchored = true
            end
            _bypass_enabled = false
        end
    else
        if freecam.enabled then
            freecam.enabled = false
            camera.CameraType = freecam.old_type
            uis.MouseBehavior = freecam.old_behavior
            if local_char and local_char:FindFirstChild("HumanoidRootPart") then
                local_char.HumanoidRootPart.Anchored = false
            end
            _bypass_enabled = true
        end
    end
    if freecam.enabled then
        local delta = uis:GetMouseDelta()
        freecam.pitch = math.clamp(freecam.pitch - delta.Y * flags["Freecam Sensitivity"], -80, 80)
        freecam.yaw   = freecam.yaw - delta.X * flags["Freecam Sensitivity"]
        camera.CFrame = CFrame.new(camera.CFrame.Position)
            * CFrame.Angles(0, math.rad(freecam.yaw), 0)
            * CFrame.Angles(math.rad(freecam.pitch), 0, 0)
        local move = Vector3.zero
        if uis:IsKeyDown(Enum.KeyCode.W) then move += Vector3.new(0,0,-1) end
        if uis:IsKeyDown(Enum.KeyCode.A) then move += Vector3.new(-1,0,0) end
        if uis:IsKeyDown(Enum.KeyCode.S) then move += Vector3.new(0,0,1)  end
        if uis:IsKeyDown(Enum.KeyCode.D) then move += Vector3.new(1,0,0)  end
        if uis:IsKeyDown(Enum.KeyCode.Space)     then move += Vector3.new(0,1,0)  end
        if uis:IsKeyDown(Enum.KeyCode.LeftShift) then move += Vector3.new(0,-1,0) end
        if move.Magnitude > 0 then
            camera.CFrame += (camera.CFrame - camera.CFrame.Position):VectorToWorldSpace(move.Unit * flags["Freecam Speed"])
        end
        if local_char and local_char:FindFirstChild("HumanoidRootPart") then
            local_char.HumanoidRootPart.CFrame = camera.CFrame
        end
    end
end

function _renderAntiAim()
    local hum  = local_char and local_char:FindFirstChild("Humanoid")
    local root = local_char and local_char:FindFirstChild("HumanoidRootPart")
    if not hum or not root then return end
    if flags["Anti Aim"] and type(flags["Spinar"]) == "table" and flags["Spinar"].active then
        if uis:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) then
            hum.AutoRotate = true
        else
            hum.AutoRotate = false
            root.CFrame = root.CFrame * CFrame.Angles(0, math.rad(flags["Anti Aim Speed"] / 5), 0)
        end
    else hum.AutoRotate = true end
end

function StopUndergroundAAAnimation()
    local tp = target_frame.target.entry
    if tp and tp.Character then
        local hum = tp.Character:FindFirstChildOfClass("Humanoid")
        if hum and hum.Health > 0.2 then
            for _, anim in ipairs(hum:GetPlayingAnimationTracks()) do
                if anim.Animation and anim.Animation.AnimationId == "rbxassetid://13435049596" then
                    anim:Stop()
                end
            end
        end
    end
end

_mainFrame = 0
_step_ray_params = nil
getgenv()._tewAimTarget = nil
local _tewAimGuard = false
run_service.RenderStepped:Connect(function(dt)
    _mainFrame += 1

    if show_hit_notification and niger then
        needmark = true
        show_hit_notification = false
        task.spawn(function()
            pcall(function()
                Library:Notification(locale.text("Hit") .. " | " .. string.format("%s | -%d %s (%s)", hit_target_name,
                    hit_damage, locale.text("HP"), locale.part(hit_part_name or "unknown")), 3)
            end)
        end)
    elseif show_hit_notification then
        show_hit_notification = false
    end

    local zoomActive = flags["Zoom"] and type(flags["Zoom Keybind"]) == "table" and flags["Zoom Keybind"].active

    local silentKB = flags["Silent Aim Keybind"]
    getgenv().silent = flags["Silent Aim"] and (type(silentKB) == "table" and silentKB.active or not silentKB)

    local shouldUpdateTargets = (_mainFrame % 2 == 0) or flags["Enable Aimbot"] or getgenv().silent or zoomActive

    if shouldUpdateTargets then
        entry, closest_part = getClosestPlayerInFOV()
    end

    if closest_part and closest_part ~= target_frame.target.part then
        target_frame.target.part     = closest_part
        target_frame.target.entry    = entry
        target_frame.target.distance = (closest_part.Position - camera.CFrame.Position).Magnitude
        StopUndergroundAAAnimation()
    end

    _renderArmorViewer()

    highlight_player = dodido and nigarzzz or target_frame.target.entry

    if target_frame.target.entry and target_frame.target.part and target_frame.target.entry ~= local_player then
        if flags["Enable Aimbot"] and (type(flags["Aimbot Keybind"]) == "table" and flags["Aimbot Keybind"].active or not flags["Aimbot Keybind"]) then
            getgenv()._tewAimTarget = target_frame.target.part.Position
        else
            getgenv()._tewAimTarget = nil
        end
    else
        getgenv()._tewAimTarget = nil
    end

    _renderAntiAim()
    _renderFreecam()

    local fly_keybind = flags["FlyKeybind"]
    local fly_active = flags["FlyEnabled"] and typeof(fly_keybind) == "table" and fly_keybind.active
    if not fly_active and flags["Always Sprint"] and (uis:IsKeyDown(Enum.KeyCode.W) or uis:IsKeyDown(Enum.KeyCode.A) or uis:IsKeyDown(Enum.KeyCode.S) or uis:IsKeyDown(Enum.KeyCode.D)) then
        local root = local_char and local_char:FindFirstChild("HumanoidRootPart")
        local hum = local_char and local_char:FindFirstChildOfClass("Humanoid")
        if root and hum then
            local input_dir = Vector3.zero
            if uis:IsKeyDown(Enum.KeyCode.W) then input_dir += Vector3.new(0, 0, 1) end
            if uis:IsKeyDown(Enum.KeyCode.S) then input_dir -= Vector3.new(0, 0, 1) end
            if uis:IsKeyDown(Enum.KeyCode.A) then input_dir -= Vector3.new(1, 0, 0) end
            if uis:IsKeyDown(Enum.KeyCode.D) then input_dir += Vector3.new(1, 0, 0) end

            if input_dir.Magnitude > 0 then
                local look = camera.CFrame.LookVector
                local right = camera.CFrame.RightVector
                local move_dir = (look * input_dir.Z + right * input_dir.X)
                move_dir = Vector3.new(move_dir.X, 0, move_dir.Z).Unit

                local spd = flags["Sprint Speed"] or 27
                local walk_speed = hum.WalkSpeed or 16
                local extra_speed = spd - walk_speed

                if extra_speed > 0 then
                    local clamped_dt = math.min(dt or 0.016, 0.05)
                    local step_dist = extra_speed * clamped_dt

                    if not _step_ray_params then
                        _step_ray_params = RaycastParams.new()
                        _step_ray_params.FilterType = _raycastExclude
                        _step_ray_params.IgnoreWater = true
                    end
                    _step_ray_params.FilterDescendantsInstances = { local_char }

                    local origin = root.Position
                    local result = workspace:Raycast(origin, move_dir * step_dist, _step_ray_params)

                    local target_pos = result and origin or origin + move_dir * step_dist
                    root.CFrame = CFrame.new(
                        Vector3.new(target_pos.X, root.Position.Y, target_pos.Z),
                        Vector3.new(target_pos.X, root.Position.Y, target_pos.Z) + move_dir
                    )
                end
            end
        end
    end

    Reso()

    if flags["Always Grounded"] then
        local root = local_char and local_char:FindFirstChild("HumanoidRootPart")
        platform.Position = root and (root.Position - Vector3.new(0,3.2,0)) or Vector3.zero
    else
        platform.Position = Vector3.zero
    end

    _renderLighting()
    _renderFOV()
    _renderSnaplines()
end)

do
    player_esp.functions.create_drawing = function(class, prop, ...)
        local inst = (typeof(class) == "string") and (Instance.new(class)) or (class)
        for property, val in pairs(prop) do
            inst[property] = val
        end
        for _, t in { ... } do
            table.insert(t, inst)
        end
        return inst
    end

    player_esp.functions.get_boundings = function(model)
        local hrp = model:FindFirstChild("HumanoidRootPart")
        if hrp then
            local cframe, size = model:GetBoundingBox()
            size = Vector3.new(math.min(size.X, 4), math.min(size.Y, 6), math.min(size.Z, 5))
            return hrp.CFrame, size, hrp.Position
        end
        return nil
    end

    _vis_ray_params = nil
    player_esp.functions.is_visible = function(character)
        if not character or character == local_player.Character then
            return false
        end

        local part = character.PrimaryPart or character:FindFirstChild("Head") or character:FindFirstChild("HumanoidRootPart")
        if not part then
            return false
        end

        if not _vis_ray_params then
            _vis_ray_params = RaycastParams.new()
            _vis_ray_params.FilterType = _raycastExclude
            _vis_ray_params.IgnoreWater = true
        end

        _vis_ray_params.FilterDescendantsInstances = { local_player.Character, camera }

        local origin = camera.CFrame.Position
        local direction = part.Position - origin
        local RaycastResult = workspace:Raycast(origin, direction, _vis_ray_params)
        
        return RaycastResult == nil or (RaycastResult.Instance and RaycastResult.Instance:IsDescendantOf(character))
    end

    function YallahCheckTeam(plr)
        if not plr or not plr:IsA("Player") then
            return false
        end

        local char = plr.Character
        if not char then
            return false
        end

        local head = char:FindFirstChild("Head")
        if not head then
            return false
        end

        local tg = head:FindFirstChild("TeammateGui")
        if not tg then
            return false
        end

        return tg.Enabled == true
    end

    function getteamcheck()
        if flags["Enable TeamCheck"] then
            return true
        else
            return false
        end
    end

    function cache_character_parts(character)
        return {
            "Head",
            "Torso",
            "LeftArm",
            "RightArm",
            "LeftLeg",
            "RightLeg",
        }
    end

    player_esp.functions.get_tool = function(character)
        for _, obj in ipairs(character:GetChildren()) do
            if obj:IsA("Tool") then
                return obj.Name
            end
        end
        return "None"
    end

end

;(function()
    local FieldOfView = player_esp.functions.create_drawing("ScreenGui", { Parent = cloneref(gethui()), IgnoreGuiInset = true, ResetOnSpawn = false })
    local Frame = player_esp.functions.create_drawing("Frame", {
        Visible = false,
        BackgroundTransparency = 1,
        BackgroundColor3 = tint.fovFill,
        Size = UDim2.new(0, (flags["FOV Radius"] or 120) * 2, 0, (flags["FOV Radius"] or 120) * 2),
        Position = UDim2.new(0, 0, 0, 0),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Parent = FieldOfView,
        ZIndex = 2,
    })
    local UICorner = player_esp.functions.create_drawing("UICorner", { CornerRadius = UDim.new(1, 0), Parent = Frame })
    local Stroke = player_esp.functions.create_drawing(
        "UIStroke",
        { Color = tint.fov, Thickness = 2, Transparency = 0, Parent = Frame }
    )
    fov_circle.FieldOfView = FieldOfView
    fov_circle.Frame = Frame
    fov_circle.Stroke = Stroke

    local snaplines = player_esp.functions.create_drawing("ScreenGui", { Parent = cloneref(gethui()), IgnoreGuiInset = true, ResetOnSpawn = false })
    local line = player_esp.functions.create_drawing("Frame", {
        Visible = false, BackgroundColor3 = tint.snap,
        BackgroundTransparency = 0,
        AnchorPoint = Vector2.new(0.5, 0.5),
        BorderSizePixel = 0,
        ZIndex = 2,
        Parent = snaplines,
    })
    snap_lines.snaplines = snaplines
    snap_lines.line = line
end)()

task.spawn(function()
    local Camera = camera
    local DEFAULT_FOV = 70
    local zoom_state = {
        current_fov = Camera.FieldOfView,
        target_fov  = Camera.FieldOfView,
        animation_speed = 0.15,
        idle = false
    }
    run_service.RenderStepped:Connect(function(dt)
        if uis:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) then
            zoom_state.current_fov = Camera.FieldOfView
            zoom_state.idle = false
            return
        end
        if not flags["Zoom"] and not flags["FOV"] then
            if not zoom_state.idle then
                zoom_state.current_fov = DEFAULT_FOV
                Camera.FieldOfView = DEFAULT_FOV
                zoom_state.idle = true
            end
            return
        end
        zoom_state.idle = false
        if flags["Zoom"] and type(flags["Zoom Keybind"]) == "table" and flags["Zoom Keybind"].active then
            zoom_state.target_fov = flags["Zoom Ammount"]
        elseif flags["FOV"] then
            zoom_state.target_fov = flags["FOV Ammount"]
        else
            zoom_state.target_fov = DEFAULT_FOV
        end
        zoom_state.current_fov += (zoom_state.target_fov - zoom_state.current_fov)
            * math.clamp(zoom_state.animation_speed * dt * 60, 0, 1)
        Camera.FieldOfView = zoom_state.current_fov
    end)
end)

ExpectedArguments = {Raycast={ArgCountRequired=3,Args={"Instance","Vector3","Vector3","RaycastParams"}}}
function getDirection(Origin, Position)
    return (Position - Origin).Unit * (Origin - Position).Magnitude
end

;(function()
    function ValidateArguments(Args, RayMethod)
        local Matches = 0
        if (#Args < RayMethod.ArgCountRequired) then
            return false
        end
        for Pos, Argument in next, Args do
            if (typeof(Argument) == RayMethod.Args[Pos]) then
                Matches = Matches + 1
            end
        end
        return Matches >= RayMethod.ArgCountRequired
    end

    local oldNamecall
    local _okHook, _errHook = pcall(function()
    oldNamecall = hookmetamethod(game, "__namecall", newcclosure(function(...)
        local Method = getnamecallmethod()
        local Arguments = {...}
        local self = Arguments[1]

        if not checkcaller() then
            if (Method == "FireServer" or Method == "InvokeServer") and typeof(self) == "Instance" then
                local name = self.Name
                if (name == "ReplicateMovementType" or name == "ChangedMovementType") and getgenv()._flyActive then
                    return
                end
            end

            if self == workspace and Method == "Raycast" then
                if ValidateArguments(Arguments, ExpectedArguments.Raycast) then
                    local A_Origin = Arguments[2]
                    local A_Direction = Arguments[3]

                    if getgenv().silent and closest_part then
                        local target_pos = closest_part.Position
                        A_Direction = (target_pos - A_Origin).Unit * (target_pos - A_Origin).Magnitude
                        Arguments[3] = A_Direction
                    end

                    return oldNamecall(unpack(Arguments))
                end
            end
        end

        return oldNamecall(...)
    end))
    end)
    if not _okHook then _recordErr("namecall hook", _errHook) end
end)()

do
    local_player.CharacterAdded:Connect(function(character)
        local_char = character
    end)
end

niger = false

function getHumanoidFromRaycast(hitResult)
    if not hitResult or not hitResult.Instance then return end

    local part = hitResult.Instance
    local model = part:FindFirstAncestorOfClass("Model")
    if not model then return end

    local humanoid = model:FindFirstChildOfClass("Humanoid")
    if not humanoid then return end

    return humanoid, model, part
end

activeHits = {}

oldHit = GunClient.hit

function GunClient:hit(hitResult, ...)
    if oldHit then
        oldHit(self, hitResult, ...)
    end

    local humanoid, character, hitPart = getHumanoidFromRaycast(hitResult)
    if not humanoid then return end

    local player = players:GetPlayerFromCharacter(character)
    if not player or player == local_player then return end

    if activeHits[humanoid] then return end
    activeHits[humanoid] = true

    local oldHealth = humanoid.Health
    local hitType = (hitPart and hitPart.Name == "Head") and "HEADSHOT" or "HIT"

    local connection
    connection = humanoid.HealthChanged:Connect(function(newHealth)
        if newHealth >= oldHealth then return end

        local damage = math.floor(oldHealth - newHealth)

        if damage > 0 then
            hit_target_name = player.Name
            hit_part_name = hitPart.Name
            hit_damage = damage

            show_hit_notification = true
            needmark = true
        end

        connection:Disconnect()
        activeHits[humanoid] = nil
    end)

    task.delay(0.5, function()
        if activeHits[humanoid] then
            activeHits[humanoid] = nil
            if connection then
                connection:Disconnect()
            end
        end
    end)
end

run_service.RenderStepped:Connect(function()
    if not flags["Third Person"] then return end
    if not (type(flags["Third Person Key"]) == "table" and flags["Third Person Key"].active) then return end
    if type(flags["Freecam Keybind"]) == "table" and flags["Freecam Keybind"].active and flags["Enable Freecam"] then return end

    local cam = workspace.CurrentCamera
    if not cam then return end
    local dist = flags["Third Person Distance"] or 5
    cam.CFrame = cam.CFrame + cam.CFrame.LookVector * -dist
end)

Library:Notification(locale.text('loaded propperly'), 5)




        return {
            flags = flags,
            callbacks = flagCallbacks,
            espLibrary = espLibrary,
            connectionState = not _okEspLoad and "Player display failed to load"
                or (#_loadErrors > 0 and "Some controls are unavailable" or "Controls connected"),
        }
    end)
    if ok then
        DopamineEngine = result
    else
        showConnection("Controls failed to load")
        warn("[skeet+dopamine] движок Dopamine не загрузился: " .. tostring(result))
    end
end







if DopamineEngine then
    local dcallbacks = DopamineEngine.callbacks
    local bridgeRun = game:GetService("RunService")
    local bridgeUIS = game:GetService("UserInputService")
    local bridgeLighting = game:GetService("Lighting")

    local function reportControlError()
        if DopamineEngine.connectionState == "Controls connected" then
            DopamineEngine.connectionState = "Some controls are unavailable"
            showConnection(DopamineEngine.connectionState)
        end
    end

    local function pushFlag(flag, value)
        local list = dcallbacks[flag]
        if not list then
            reportControlError()
        else
            for _, fn in ipairs(list) do
                local ok, err = pcall(fn, value)
                if not ok then
                    reportControlError()
                    warn("[skeet+dopamine] " .. tostring(flag) .. ": " .. tostring(err))
                end
            end
        end
    end

    local originalBrightness = bridgeLighting.Brightness

    local function specKey(tab, panel, text, kind)
        return tostring(tab) .. "\0" .. tostring(panel) .. "\0" .. tostring(text) .. "\0" .. tostring(kind)
    end

    local lookup = {}
    for _, w in ipairs(SkeetWidgets) do
        local key = specKey(w.tab, w.panel, w.text, w.kind)
        if lookup[key] == nil then
            lookup[key] = w
        end
    end

    local SPECS = {
        
        {tab = 1, panel = "Silent Aim", text = "Silent Aim", kind = "check", flag = "Silent Aim"},

        {tab = 1, panel = "Gun Mods", text = "No Recoil", kind = "check", flag = "NoRecoil"},
        {tab = 1, panel = "Gun Mods", text = "ForceShoot", kind = "check", flag = "ForceShoot"},
        {tab = 1, panel = "Gun Mods", text = "No Spread", kind = "check", flag = "No Spread"},
        {tab = 1, panel = "Gun Mods", text = "No Gun Effects", kind = "check", flag = "No Gun Effects"},
        {tab = 1, panel = "Gun Mods", text = "Rapid Fire", kind = "check", flag = "gun firerate"},
        {tab = 1, panel = "Gun Mods", text = "Rapid Fire Speed", kind = "range", flag = "rapid fire speed"},
        {tab = 1, panel = "Gun Mods", text = "Full Auto", kind = "check", flag = "gun auto"},

        {tab = 1, panel = "Melee Mods", text = "Melee Mods", kind = "check", flag = "MeleeMods"},
        {tab = 1, panel = "Melee Mods", text = "Swing Speed", kind = "range", flag = "MeleeSwingSpeed"},
        {tab = 1, panel = "Melee Mods", text = "Swing Range", kind = "range", flag = "MeleeSwingRange"},

        
        {tab = 2, panel = "Anti-Aim", text = "Spinbot", kind = "check", flag = "Anti Aim"},
        {tab = 2, panel = "Anti-Aim", text = "Local Head Rappery", kind = "check", flag = "Jittar"},
        {tab = 2, panel = "Anti-Aim", text = "Spinbot Speed", kind = "range", flag = "Anti Aim Speed"},
        {tab = 2, panel = "Anti-Aim", text = "Underground AA", kind = "check", flag = "Underground AA"},

        
        {tab = 3, panel = "Aimbot", text = "Aimbot", kind = "check", flag = "Enable Aimbot"},
        {tab = 3, panel = "Aimbot", text = "Aimbot Speed", kind = "range", flag = "Aimbot Speed"},
        {tab = 3, panel = "Aimbot", text = "Max Distance", kind = "range", flag = "Aimbot Max Distance"},
        {tab = 3, panel = "Aimbot", text = "Aimbone", kind = "choice", flag = "Aimbot Bone"},
        {tab = 3, panel = "Aimbot", text = "Team Check", kind = "check", flag = "Friendly Check",
            after = function(v) DopamineEngine.flags["Enable TeamCheck"] = v end},
        {tab = 3, panel = "Aimbot", text = "Visible Check", kind = "check", flag = "Visible Check"},

        {tab = 3, panel = "Aimbot Settings", text = "FOV Circle", kind = "check", flag = "Enable FOV"},
        {tab = 3, panel = "Aimbot Settings", text = "FOV Circle", kind = "color", flag = "FOV Accent"},
        {tab = 3, panel = "Aimbot Settings", text = "FOV Filled", kind = "check", flag = "FOV Filled"},
        {tab = 3, panel = "Aimbot Settings", text = "FOV Filled", kind = "color", flag = "FOV Fill Accent"},
        {tab = 3, panel = "Aimbot Settings", text = "FOV Fill Opacity", kind = "range", flag = "FOV Fill Opacity"},
        {tab = 3, panel = "Aimbot Settings", text = "FOV Radius", kind = "range", flag = "FOV Radius"},
        {tab = 3, panel = "Aimbot Settings", text = "Snaplines", kind = "check", flag = "Enable Snaplines"},
        {tab = 3, panel = "Aimbot Settings", text = "Snaplines", kind = "color", flag = "Snaplines Accent"},

        
        {tab = 4, panel = "Main Visuals", text = "Master Switch", kind = "check", flag = "ESPEnabled"},
        {tab = 4, panel = "Main Visuals", text = "Names", kind = "check", flag = "ESPNames"},
        {tab = 4, panel = "Main Visuals", text = "Names", kind = "color", flag = "ESPNameColor"},
        {tab = 4, panel = "Main Visuals", text = "Box", kind = "check", flag = "ESPBoxes"},
        {tab = 4, panel = "Main Visuals", text = "Box", kind = "color", flag = "ESPBoxColor"},
        {tab = 4, panel = "Main Visuals", text = "Box Fill", kind = "check", flag = "ESPBoxFill"},
        {tab = 4, panel = "Main Visuals", text = "Box Fill", kind = "color", flag = "ESPBoxFillColor"},
        {tab = 4, panel = "Main Visuals", text = "Health Bar", kind = "check", flag = "ESPHealthBars"},
        {tab = 4, panel = "Main Visuals", text = "Health Bar", kind = "color", flag = "ESPHealthBarColor"},
        {tab = 4, panel = "Main Visuals", text = "Health Text", kind = "check", flag = "ESPHealthText"},
        {tab = 4, panel = "Main Visuals", text = "Health Text", kind = "color", flag = "ESPHealthTextColor"},
        {tab = 4, panel = "Main Visuals", text = "Distance", kind = "check", flag = "ESPDistance"},
        {tab = 4, panel = "Main Visuals", text = "Distance", kind = "color", flag = "ESPDistanceColor"},
        {tab = 4, panel = "Main Visuals", text = "Weapon", kind = "check", flag = "ESPTool"},
        {tab = 4, panel = "Main Visuals", text = "Weapon", kind = "color", flag = "ESPToolColor"},
        {tab = 4, panel = "Main Visuals", text = "Tracers", kind = "check", flag = "ESPTracers"},
        {tab = 4, panel = "Main Visuals", text = "Tracers", kind = "color", flag = "ESPTracerColor"},
        {tab = 4, panel = "Main Visuals", text = "Tracer Origin", kind = "choice", flag = "ESPTracerOrigin"},
        {tab = 4, panel = "Main Visuals", text = "Dynamic HP color", kind = "check", flag = "ESPDynamicHP"},
        {tab = 4, panel = "Player Chams", text = "Enabled", kind = "check", flag = "ESPChams"},
        {tab = 4, panel = "Player Chams", text = "Style", kind = "choice", flag = "ESPChamsStyle"},
        {tab = 4, panel = "Player Chams", text = "Visible fill", kind = "color", flag = "ESPVisibleFill"},
        {tab = 4, panel = "Player Chams", text = "Visible outline", kind = "color", flag = "ESPVisibleEdge"},
        {tab = 4, panel = "Player Chams", text = "Hidden fill", kind = "color", flag = "ESPHiddenFill"},
        {tab = 4, panel = "Player Chams", text = "Hidden outline", kind = "color", flag = "ESPHiddenEdge"},

        {tab = 4, panel = "Visual Settings", text = "Visible Only ESP", kind = "check", flag = "ESPVisibleOnly"},
        {tab = 4, panel = "Visual Settings", text = "Distance Limit", kind = "check", flag = "ESPLimitDistance"},
        {tab = 4, panel = "Visual Settings", text = "Max Distance Amount", kind = "range", flag = "ESPMaxDistance"},
        {tab = 4, panel = "Visual Settings", text = "Admin List", kind = "check", flag = "Admin"},
        {tab = 4, panel = "Visual Settings", text = "Chams opacity", kind = "range", flag = "ESPChamsOpacity"},

        {tab = 4, panel = "World ESP", text = "World ESP", kind = "check", flag = "word"},
        {tab = 4, panel = "World ESP", text = "Hemp", kind = "check", flag = "Hemp"},
        {tab = 4, panel = "World ESP", text = "Hemp", kind = "color", flag = "HempColor"},
        {tab = 4, panel = "World ESP", text = "Hemp Distance", kind = "range", flag = "Disti"},
        {tab = 4, panel = "World ESP", text = "Stone", kind = "check", flag = "Stone"},
        {tab = 4, panel = "World ESP", text = "Stone", kind = "color", flag = "StoneColor"},
        {tab = 4, panel = "World ESP", text = "Stone Distance", kind = "range", flag = "StoneDist"},
        {tab = 4, panel = "World ESP", text = "Sulfur", kind = "check", flag = "Sulfur"},
        {tab = 4, panel = "World ESP", text = "Sulfur", kind = "color", flag = "SulfurColor"},
        {tab = 4, panel = "World ESP", text = "Sulfur Distance", kind = "range", flag = "SulfurDist"},
        {tab = 4, panel = "World ESP", text = "Iron", kind = "check", flag = "Iron"},
        {tab = 4, panel = "World ESP", text = "Iron", kind = "color", flag = "IronColor"},
        {tab = 4, panel = "World ESP", text = "Iron Distance", kind = "range", flag = "IronDist"},
        {tab = 4, panel = "World ESP", text = "Raid ESP", kind = "check", flag = "BoomNigar"},
        {tab = 4, panel = "World ESP", text = "Raid ESP", kind = "color", flag = "giganigacolar"},
        {tab = 4, panel = "World ESP", text = "Raid Lifetime", kind = "range", flag = "lifelife"},

        
        {tab = 6, panel = "Local Player", text = "Gun Chams", kind = "check", flag = "Chamsi"},
        {tab = 6, panel = "Local Player", text = "Gun Chams", kind = "color", flag = "Colarss"},
        {tab = 6, panel = "Local Player", text = "Arm Chams", kind = "check", flag = "GunNiger"},
        {tab = 6, panel = "Local Player", text = "Arm Chams", kind = "color", flag = "Colarss2"},
        {tab = 6, panel = "Local Player", text = "Gun Chams Material", kind = "choice", flag = "gunChamsMaterial"},
        {tab = 6, panel = "Local Player", text = "Arm Chams Material", kind = "choice", flag = "gaymaterial"},
        {tab = 6, panel = "Local Player", text = "Bullet Tracers", kind = "check", flag = "Bullet Tracers"},
        {tab = 6, panel = "Local Player", text = "Bullet Tracers", kind = "color", flag = "Tracer Color"},
        {tab = 6, panel = "Local Player", text = "Tracer Type", kind = "choice", flag = "Bulat Type"},
        {tab = 6, panel = "Local Player", text = "Reload Indicator", kind = "check", flag = "ReloadIndicator"},

        {tab = 6, panel = "Hit feedback", text = "Hitmarkers", kind = "check", flag = "Hitmarkers"},
        {tab = 6, panel = "Hit feedback", text = "Hitmarkers", kind = "color", flag = "HitmarkerColor"},
        {tab = 6, panel = "Hit feedback", text = "Hitlogs", kind = "check", flag = "Hitlogs"},
        {tab = 6, panel = "Hit feedback", text = "Hitsounds", kind = "check", flag = "Hitsounds"},
        {tab = 6, panel = "Hit feedback", text = "Sound Type", kind = "choice", flag = "Hitsound Type"},

        {tab = 6, panel = "Camera", text = "Camera FOV", kind = "check", flag = "FOV"},
        {tab = 6, panel = "Camera", text = "FOV Amount", kind = "range", flag = "FOV Ammount"},
        {tab = 6, panel = "Camera", text = "Zoom", kind = "check", flag = "Zoom"},
        {tab = 6, panel = "Camera", text = "Zoom Amount", kind = "range", flag = "Zoom Ammount"},
        {tab = 6, panel = "Camera", text = "Freecam", kind = "check", flag = "Enable Freecam"},
        {tab = 6, panel = "Camera", text = "Freecam Speed", kind = "range", flag = "Freecam Speed"},
        {tab = 6, panel = "Camera", text = "Freecam Sensitivity", kind = "range", flag = "Freecam Sensitivity"},
        {tab = 6, panel = "Camera", text = "Third Person", kind = "check", flag = "Third Person"},
        {tab = 6, panel = "Camera", text = "Third Person Distance", kind = "range", flag = "Third Person Distance"},

        
        {tab = 7, panel = "Movement", text = "Always Shoot", kind = "check", flag = "Always Grounded"},
        {tab = 7, panel = "Movement", text = "No Jump Cooldown", kind = "check", flag = "NoJumpi"},
        {tab = 7, panel = "Movement", text = "Always Sprint", kind = "check", flag = "Always Sprint"},
        {tab = 7, panel = "Movement", text = "Sprint Speed", kind = "range", flag = "Sprint Speed"},
        {tab = 7, panel = "Movement", text = "No Fall Damage", kind = "check", flag = "NoFallDamage"},
        {tab = 7, panel = "Movement", text = "Silent Walk", kind = "check", flag = "nofoot"},
        {tab = 7, panel = "Movement", text = "Minicopter Fly", kind = "check", flag = "CopterFly"},
        {tab = 7, panel = "Movement", text = "Fly Speed", kind = "range", flag = "CopterSpeed"},

        {tab = 7, panel = "World Modifications", text = "No Fog", kind = "check", flag = "Enable No Fog"},
        {tab = 7, panel = "World Modifications", text = "Brightness", kind = "range", flag = "Lighting Brightness",
            gate = "Override brightness", fallback = originalBrightness},
        {tab = 7, panel = "World Modifications", text = "Fullbright", kind = "check", flag = "Enable Fullbright"},
        {tab = 7, panel = "World Modifications", text = "Ambient", kind = "check", flag = "Enable Ambient"},
        {tab = 7, panel = "World Modifications", text = "Ambient", kind = "color", flag = "Ambient Accent"},
        {tab = 7, panel = "World Modifications", text = "Outdoor Ambient", kind = "check", flag = "Enable Outdoor Ambient"},
        {tab = 7, panel = "World Modifications", text = "Outdoor Ambient", kind = "color", flag = "Outdoor Ambient Accent"},
        {tab = 7, panel = "World Modifications", text = "Skybox", kind = "check", flag = "Skybox Enabled"},
        {tab = 7, panel = "World Modifications", text = "Skybox", kind = "choice", flag = "Skyboxes"},

        {tab = 7, panel = "Terrain", text = "No Grass", kind = "check", flag = "No Grass"},
        {tab = 7, panel = "Potato Graphics", text = "Potato Graphics", kind = "check", flag = "potato_mode"},
    }

    local BINDSPECS = {
        {tab = 1, panel = "Silent Aim", text = "Silent Aim", flag = "Silent Aim Keybind", noKeyAlways = true},
        {tab = 2, panel = "Anti-Aim", text = "Local Head Rappery", flag = "Spinar"},
        {tab = 2, panel = "Anti-Aim", text = "Underground AA", flag = "Underground AA Keybind"},
        {tab = 3, panel = "Aimbot", text = "Aimbot", flag = "Aimbot Keybind", noKeyAlways = true},
        {tab = 6, panel = "Camera", text = "Zoom", flag = "Zoom Keybind"},
        {tab = 6, panel = "Camera", text = "Freecam", flag = "Freecam Keybind"},
        {tab = 6, panel = "Camera", text = "Third Person", flag = "Third Person Key"},
    }

    local runtime = {}
    for _, spec in ipairs(SPECS) do
        local w = lookup[specKey(spec.tab, spec.panel, spec.text, spec.kind)]
        if w then
            local entry = {spec = spec, field = w.field, last = nil}
            if spec.gate then
                local gw = lookup[specKey(spec.tab, spec.panel, spec.gate, "check")]
                entry.gateField = gw and gw.field or nil
            end
            runtime[#runtime + 1] = entry
        else
            reportControlError()
            warn(string.format("[skeet+dopamine] виджет не найден: %s / %s / %s (%s)",
                tostring(spec.tab), tostring(spec.panel), tostring(spec.text), tostring(spec.kind)))
        end
    end

    local runtimeBinds = {}
    for _, spec in ipairs(BINDSPECS) do
        local w = lookup[specKey(spec.tab, spec.panel, spec.text, "binding")]
        if w and w.item then
            runtimeBinds[#runtimeBinds + 1] = {spec = spec, item = w.item, held = false, latched = false, last = nil}
        else
            reportControlError()
            warn(string.format("[skeet+dopamine] биндинг не найден: %s / %s / %s",
                tostring(spec.tab), tostring(spec.panel), tostring(spec.text)))
        end
    end

    local keyDown = {}
    local function inputName(input)
        local t = input.UserInputType
        if t == Enum.UserInputType.Keyboard then
            return input.KeyCode.Name
        elseif t == Enum.UserInputType.MouseButton1 then
            return "MouseButton1"
        elseif t == Enum.UserInputType.MouseButton2 then
            return "MouseButton2"
        elseif t == Enum.UserInputType.MouseButton3 then
            return "MouseButton3"
        end
        return nil
    end

    bridgeUIS.InputBegan:Connect(function(input, processed)
        local name = inputName(input)
        if not name then return end
        if processed or bridgeUIS:GetFocusedTextBox() then return end
        keyDown[name] = true
        for _, b in ipairs(runtimeBinds) do
            if b.item.key.value == name and not b.held then
                b.held = true
                if b.item.mode.value == "Toggle" and b.item.control.value then
                    b.latched = not b.latched
                end
            end
        end
    end)

    bridgeUIS.InputEnded:Connect(function(input)
        local name = inputName(input)
        if not name then return end
        keyDown[name] = false
        for _, b in ipairs(runtimeBinds) do
            if b.item.key.value == name then
                b.held = false
            end
        end
    end)

    local function bindActive(b)
        local item = b.item
        if not item.control.value then return false end
        local mode = item.mode.value
        if mode == "Always on" then return true end
        local key = item.key.value
        if key == "None" then return mode ~= "Off hotkey" end
        local down = keyDown[key] == true
        if mode == "On hotkey" then return down end
        if mode == "Off hotkey" then return not down end
        return b.latched
    end

    local lastRevision = -1
    local function sync()
        if unloaded then return end
        if lastRevision ~= widgetRevision then
            lastRevision = widgetRevision
            for _, e in ipairs(runtime) do
                local spec = e.spec
                local raw = e.field.value
                if e.gateField then
                    raw = e.gateField.value and raw or spec.fallback
                end
                if raw ~= e.last then
                    e.last = raw
                    local value = raw
                    if spec.kind == "color" then
                        local ok, c = pcall(Color3.fromHex, tostring(raw))
                        value = ok and c or nil
                    end
                    if value ~= nil then
                        pushFlag(spec.flag, value)
                        if spec.after then
                            local ok, err = pcall(spec.after, value)
                            if not ok then
                                reportControlError()
                                warn("[skeet+dopamine] after " .. tostring(spec.flag) .. ": " .. tostring(err))
                            end
                        end
                    end
                end
            end
            appliedRevision = lastRevision
        end

        
        local refreshHud = false
        for _, b in ipairs(runtimeBinds) do
            local active = bindActive(b)
            local sig = active and "on" or "off"
            if sig ~= b.last then
                b.last = sig
                pushFlag(b.spec.flag, { active = active })
            end
            if b.item.active ~= active then
                b.item.active = active
                refreshHud = true
            end
        end
        if refreshHud and extras and extras.refresh then
            pcall(extras.refresh)
        end
    end

    bridgeRun.RenderStepped:Connect(sync)
    showConnection(DopamineEngine.connectionState)
end





;(function()
    if not DopamineEngine or not DopamineEngine.flags then return end
    local flags = DopamineEngine.flags
    local RunService = game:GetService("RunService")
    local ReplicatedStorage = game:GetService("ReplicatedStorage")
    local local_player = game:GetService("Players").LocalPlayer

    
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
    local RECOIL_COUNT = #RECOIL_KEYS
    local RECOIL_PER_FRAME = { kickY = true, kickP = true, punch = true, Shake = true }
    local tewRoot = ReplicatedStorage:FindFirstChild("FW_Weapons")
    if not tewRoot then return end

    local recoilOrig, recoilLive, recoilModules, recoilPatched = {}, {}, {}, {}
    local recoilState = false

    local function zeroRecoilTable(t, remember)
        local n = 0
        for i = 1, RECOIL_COUNT do
            local k = RECOIL_KEYS[i]
            local v = rawget(t, k)
            if type(v) == "number" and v ~= 0 then
                if remember and not RECOIL_PER_FRAME[k] then
                    local m = recoilOrig[t]
                    if not m then m = {}; recoilOrig[t] = m end
                    if m[k] == nil then m[k] = v end
                end
                if pcall(rawset, t, k, 0) then n = n + 1 end
            end
        end
        return n
    end

    local function restoreRecoilTable(t)
        local m = recoilOrig[t]
        if m then
            for k, v in pairs(m) do pcall(rawset, t, k, v) end
        end
    end

    local function refreshRecoilModules()
        local gs = tewRoot:FindFirstChild("GunSettings")
        if not gs then return end
        for _, m in ipairs(gs:GetChildren()) do
            if m:IsA("ModuleScript") and not recoilPatched[m] then
                local ok, res = pcall(require, m)
                if ok and type(res) == "table" then
                    recoilPatched[m] = res
                    recoilModules[#recoilModules + 1] = res
                    if recoilState then zeroRecoilTable(res, true) end
                end
            end
        end
    end

    local function hasRecoilField(t)
        for i = 1, RECOIL_COUNT do
            if type(rawget(t, RECOIL_KEYS[i])) == "number" then return true end
        end
        return false
    end

    local function rebuildRecoil()
        refreshRecoilModules()
        local new, seen = {}, {}
        for i = 1, #recoilModules do
            local t = recoilModules[i]
            if not seen[t] then seen[t] = true; new[#new + 1] = t end
        end
        local ok, gc = pcall(getgc, true)
        if ok and type(gc) == "table" then
            for i = 1, #gc do
                local o = gc[i]
                if type(o) == "table" and not seen[o] and hasRecoilField(o) then
                    seen[o] = true
                    new[#new + 1] = o
                    if recoilState then zeroRecoilTable(o, true) end
                end
                if i % 8000 == 0 then task.wait() end
            end
        end
        recoilLive = new
    end

    local function setNoRecoil(on)
        on = on == true
        if on == recoilState then return end
        recoilState = on
        if on then
            refreshRecoilModules()
            for i = 1, #recoilModules do zeroRecoilTable(recoilModules[i], true) end
            for i = 1, #recoilLive do zeroRecoilTable(recoilLive[i], true) end
        else
            for t in pairs(recoilOrig) do restoreRecoilTable(t) end
            recoilOrig = {}
        end
    end

    task.spawn(function()
        while true do
            rebuildRecoil()
            task.wait(6)
        end
    end)

    RunService.RenderStepped:Connect(function()
        if recoilState then
            for i = 1, #recoilLive do zeroRecoilTable(recoilLive[i], true) end
        end
    end)

    
    local heartbeat = RunService.Heartbeat
    local syncNoRecoil
    syncNoRecoil = function() setNoRecoil(flags["NoRecoil"] ~= false and flags["NoRecoil"] == true) end
    task.spawn(function()
        while task.wait(0.15) do
            local ok = pcall(syncNoRecoil)
            if not ok then break end
        end
    end)

    
    local originalYallahCheckTeam = YallahCheckTeam
    function YallahCheckTeam(plr)
        if not plr or not plr:IsA("Player") or plr == local_player then return false end
        local lp, rpTeam = local_player.Team, plr.Team
        if lp ~= nil and rpTeam ~= nil then
            return lp == rpTeam
        end
        local lc, rc = local_player.TeamColor, plr.TeamColor
        if lc ~= nil and rc ~= nil then
            return lc == rc
        end
        local lattr = local_player:GetAttribute("Team")
        local rattr = plr:GetAttribute("Team")
        if lattr ~= nil and rattr ~= nil then
            return lattr == rattr
        end
        if type(originalYallahCheckTeam) == "function" then
            return originalYallahCheckTeam(plr)
        end
        return false
    end

    local function cleanMenu()
        local keep = {
            [1] = { ["Gun Mods"] = true },
            [3] = { ["Aimbot"] = true, ["Aimbot Settings"] = true },
            [4] = { ["Main Visuals"] = true, ["Visual Settings"] = true },
            [5] = { ["Menu"] = true, ["Appearance"] = true },
        }
        local keepWidget = {
            [1] = { ["Gun Mods"] = { ["No Recoil"] = true } },
        }
        for tabIndex, section in pairs(window.tabs) do
            local allowed = keep[tabIndex]
            for name, sec in pairs(section.sections) do
                local show = allowed == true or (type(allowed) == "table" and allowed[name] == true) or false
                if sec.frame then sec.frame.Visible = show end
            end
        end
        for _, w in ipairs(SkeetWidgets) do
            local tabKeep = keepWidget[w.tab]
            if tabKeep then
                local panelKeep = tabKeep[w.panel]
                local show = panelKeep and panelKeep[w.text] == true
                if not show then
                    if w.field and w.field.button then w.field.button.Visible = false end
                    if w.field and w.field.caption then w.field.caption.Visible = false end
                    if w.field and w.field.control then w.field.control.Visible = false end
                    if w.field and w.field.title then w.field.title.Visible = false end
                    if w.slider then w.slider.Visible = false end
                    if w.label then w.label.Visible = false end
                end
            end
        end
    end
    task.defer(cleanMenu)

    local ws = game:GetService("Workspace")
    local aimCarry = Vector2.new(0, 0)
    RunService:BindToRenderStep("javen_tew_aim", Enum.RenderPriority.Last.Value, function(dt)
        local target = getgenv()._tewAimTarget
        if not target then
            aimCarry = Vector2.new(0, 0)
            return
        end
        local cam = ws.CurrentCamera
        if not cam then return end
        local vp = cam.ViewportSize
        local sp, onScreen = cam:WorldToViewportPoint(target)
        if not onScreen or sp.Z <= 0 then
            aimCarry = Vector2.new(0, 0)
            return
        end
        local dx = sp.X - vp.X * 0.5
        local dy = sp.Y - vp.Y * 0.5
        local speed = math.clamp(flags["Aimbot Speed"] or 0.5, 0.01, 1)
        local step = math.clamp(0.12 + speed * 0.55, 0.05, 0.95)
        local factor = 1 - (1 - step) ^ (math.max(dt, 1 / 300) * 60)
        if type(mousemoverel) == "function" then
            aimCarry += Vector2.new(dx, dy) * factor
            local ix = aimCarry.X >= 0 and math.floor(aimCarry.X + 0.5) or math.ceil(aimCarry.X - 0.5)
            local iy = aimCarry.Y >= 0 and math.floor(aimCarry.Y + 0.5) or math.ceil(aimCarry.Y - 0.5)
            if ix ~= 0 or iy ~= 0 then
                pcall(mousemoverel, ix, iy)
                aimCarry -= Vector2.new(ix, iy)
            end
        else
            cam.CFrame = cam.CFrame:Lerp(CFrame.lookAt(cam.CFrame.Position, target), factor)
        end
    end)

    print("[javen.tew] adapter ready: no-recoil synced to 'NoRecoil', team check active")
end)()
