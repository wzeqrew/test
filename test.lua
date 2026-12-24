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
local blurOn = false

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
    name = "F4FAFF", box = "FF4040", boxFill = "5C1414",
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
		local guns = panel(1,"Gun Mods",true,0,146)
		guns:check("No Recoil")
		guns:check("No Spread")
		guns:check("No Reload")
		guns:check("Rapid Fire")
		guns:check("Infinite Ammo")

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

		local aim = panel(3,"Aimbot",false,0,318,true)
		aim:binding(aim:check("Aimbot"),"MouseButton2","aimKey","On hotkey",true)
		aim:range("Aimbot Speed",0.05,1,0.5,0.01)
		aim:range("Max Distance",100,2500,500,1)
		aim:choice("Aimbone",{"Head","Torso","HumanoidRootPart","Closest Bone"})
		aim:check("Team Check")
		aim:check("Visible Check")
		aim:check("Ragebot",false,"aimRage")
		aim:check("Auto Fire",false,"aimAutoFire")
		aim:check("Prediction",false,"aimPredict")
		aim:check("Spinbot",false,"aimSpinbot")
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
		local limits = panel(4,"Visual Settings",false,324,168)
		limits:check("Visible Only ESP",false,"espVisibleOnly")
		limits:check("Distance Limit")
		limits:range("Max Distance Amount",100,5000,1000,1)
		limits:check("Team Check",false,"espTeam")
		limits:check("Third Person",false,"thirdPerson")
		local extra = panel(4,"Extras",true,0,136)
		extra:check("Chams",false,"espChams")
		extra:check("Skeleton",false,"espSkeleton")
		extra:check("Fullbright",false,"espFullbright")

		local session = panel(5,"Script",false,112,82)
		session:action("Unload script",function() window:Unload() end)
		session:note("Stops all visuals, restores lighting, recoil and removes the menu.",37)

		
		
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
		local syncPlayers = linkDisplay(playerMaster, playerLayers, "Players paused", playerLayers[1])
		function api.syncDisplay()
			syncPlayers()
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
	local inside = effects:check("Menu Background Snow",false,"flakes")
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
	local backdrop=snow(overlay,0,1)
	local snowfall=snow(window.background,0,3)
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

;(function()
	if unloaded or not window or not SkeetWidgets then return end

	local Players = game:GetService("Players")
	local Workspace = game:GetService("Workspace")
	local RunService = game:GetService("RunService")
	local UIS = game:GetService("UserInputService")
	local RS = game:GetService("ReplicatedStorage")
	local LP = Players.LocalPlayer
	local Drawing = Drawing or (getgenv and getgenv().Drawing)
	if not Drawing then return end

	-- keep only implemented panels, hide the rest by frame (tab buttons already hidden)
	local KEEP = {
		[1] = { ["Gun Mods"] = true },
		[3] = { ["Aimbot"] = true, ["Aimbot Settings"] = true },
		[4] = { ["Main Visuals"] = true, ["Visual Settings"] = true, ["Extras"] = true },
		[5] = { ["Menu"] = true, ["Appearance"] = true, ["Language"] = true, ["Script"] = true },
	}
	if window.tabs then
		for idx, tab in pairs(window.tabs) do
			if tab.sections then
				local allowed = KEEP[idx]
				for name, sec in pairs(tab.sections) do
					if sec.frame then
						if allowed ~= nil and allowed[name] == true then
							sec.frame.Visible = true
						else
							sec.frame:Destroy()
						end
					end
				end
			end
		end
	end
	uiFx.animated = false

	local W = {}
	for _, w in ipairs(SkeetWidgets) do
		W[w.tab .. "|" .. w.panel .. "|" .. w.text .. "|" .. w.kind] = w
	end
	local function fld(tab, panel, text, kind)
		local w = W[tab .. "|" .. panel .. "|" .. text .. "|" .. (kind or "check")]
		if not w then return nil end
		if kind == "binding" then return w.item end
		return w.field
	end

	-- world particle master defaults on and spawns parts; turn it off before first step
	local ambient = W["5|World particles|Enabled|check"]
	if ambient and ambient.field and ambient.field.value then
		pcall(function() ambient.field:set(false) end)
	end

	local aimBind    = fld(3, "Aimbot", "Aimbot", "binding")
	local aimSpeed   = fld(3, "Aimbot", "Aimbot Speed", "range")
	local aimMaxDist = fld(3, "Aimbot", "Max Distance", "range")
	local aimBone    = fld(3, "Aimbot", "Aimbone", "choice")
	local aimTeam    = fld(3, "Aimbot", "Team Check")
	local aimVisible = fld(3, "Aimbot", "Visible Check")
	local fovCircle  = fld(3, "Aimbot Settings", "FOV Circle")
	local fovFilled  = fld(3, "Aimbot Settings", "FOV Filled")
	local fovOpacity = fld(3, "Aimbot Settings", "FOV Fill Opacity", "range")
	local fovRadius  = fld(3, "Aimbot Settings", "FOV Radius", "range")
	local snaplines  = fld(3, "Aimbot Settings", "Snaplines")

	local espMaster  = fld(4, "Main Visuals", "Master Switch")
	local lyName     = fld(4, "Main Visuals", "Names")
	local lyBox      = fld(4, "Main Visuals", "Box")
	local lyBoxFill  = fld(4, "Main Visuals", "Box Fill")
	local lyHealth   = fld(4, "Main Visuals", "Health Bar")
	local lyHealthTx = fld(4, "Main Visuals", "Health Text")
	local lyDistance = fld(4, "Main Visuals", "Distance")
	local lyWeapon   = fld(4, "Main Visuals", "Weapon")
	local lyTracer   = fld(4, "Main Visuals", "Tracers")
	local dynHp      = fld(4, "Main Visuals", "Dynamic HP color")
	local tracerOrg  = fld(4, "Main Visuals", "Tracer Origin", "choice")
	local espVisOnly = fld(4, "Visual Settings", "Visible Only ESP")
	local espDistLim = fld(4, "Visual Settings", "Distance Limit")
	local espMaxDist = fld(4, "Visual Settings", "Max Distance Amount", "range")
	local espTeam    = fld(4, "Visual Settings", "Team Check")
	local thirdToggle = fld(4, "Visual Settings", "Third Person")
	local extraChams = fld(4, "Extras", "Chams")
	local extraSkel  = fld(4, "Extras", "Skeleton")
	local fullbright = fld(4, "Extras", "Fullbright")
	local rageMode   = fld(3, "Aimbot", "Ragebot")
	local autoFire   = fld(3, "Aimbot", "Auto Fire")
	local predictOn  = fld(3, "Aimbot", "Prediction")
	local spinOn     = fld(3, "Aimbot", "Spinbot")

	local noRecoil   = fld(1, "Gun Mods", "No Recoil")
	local noSpread   = fld(1, "Gun Mods", "No Spread")
	local noReload   = fld(1, "Gun Mods", "No Reload")
	local rapidFire  = fld(1, "Gun Mods", "Rapid Fire")
	local infAmmo    = fld(1, "Gun Mods", "Infinite Ammo")

	local colorCache = {}
	local function parseHex(hex)
		if type(hex) ~= "string" then return Color3.new(1, 1, 1) end
		local c = colorCache[hex]
		if c then return c end
		local ok, v = pcall(Color3.fromHex, hex)
		if not ok then v = Color3.new(1, 1, 1) end
		colorCache[hex] = v
		return v
	end
	local function hexColor(f)
		if f and f.color then return parseHex(f.color.value) end
		return Color3.new(1, 1, 1)
	end

	local function sameTeam(plr)
		local a, b = LP.Team, plr.Team
		if a ~= nil and b ~= nil then return a == b end
		local c, d = LP.TeamColor, plr.TeamColor
		if c ~= nil and d ~= nil then return c == d end
		local e, f = LP:GetAttribute("Team"), plr:GetAttribute("Team")
		if e ~= nil and f ~= nil then return e == f end
		return false
	end

	local rayParams = RaycastParams.new()
	rayParams.FilterType = Enum.RaycastFilterType.Exclude
	rayParams.IgnoreWater = true
	local filterCache = {}
	local function canSee(char, probe)
		local cam = Workspace.CurrentCamera
		if not cam then return false end
		local origin = cam.CFrame.Position
		filterCache[1] = char
		if LP.Character then filterCache[2] = LP.Character else filterCache[2] = nil end
		rayParams.FilterDescendantsInstances = filterCache
		if probe and probe:IsA("BasePart") then
			local hit = Workspace:Raycast(origin, probe.Position - origin, rayParams)
			if hit == nil or hit.Instance:IsDescendantOf(char) then return true end
		end
		local head = char:FindFirstChild("Head")
		if head and head ~= probe and head:IsA("BasePart") then
			local hit = Workspace:Raycast(origin, head.Position - origin, rayParams)
			if hit == nil or hit.Instance:IsDescendantOf(char) then return true end
		end
		local torso = char:FindFirstChild("UpperTorso") or char:FindFirstChild("Torso") or char:FindFirstChild("HumanoidRootPart")
		if torso and torso ~= probe and torso ~= head and torso:IsA("BasePart") then
			local hit = Workspace:Raycast(origin, torso.Position - origin, rayParams)
			if hit == nil or hit.Instance:IsDescendantOf(char) then return true end
		end
		return false
	end

	local visCache = {}
	local VIS_TTL = 0.12
	local function isVisible(plr, char)
		local now = os.clock()
		local c = visCache[plr]
		if c and c.char == char and now - c.t < VIS_TTL then return c.v end
		if not c then c = {}; visCache[plr] = c end
		local probe = char:FindFirstChild("Head") or char:FindFirstChild("HumanoidRootPart")
		c.char = char
		c.t = now
		if probe then c.v = canSee(char, probe) else c.v = true end
		return c.v
	end

	-- input tracking for the aim binding (UI bindings only activate in Studio)
	local held = {}
	local aimLatch = false
	local function inputName(input)
		local t = input.UserInputType
		if t == Enum.UserInputType.Keyboard then return input.KeyCode.Name end
		if t == Enum.UserInputType.MouseButton1 then return "MouseButton1" end
		if t == Enum.UserInputType.MouseButton2 then return "MouseButton2" end
		if t == Enum.UserInputType.MouseButton3 then return "MouseButton3" end
		return nil
	end
	local function aimActive()
		local item = aimBind
		if not item or not item.control.value then return false end
		local mode = item.mode.value
		if mode == "Always on" then return true end
		local key = item.key.value
		if key == "None" then return false end
		if mode == "On hotkey" then return held[key] == true end
		if mode == "Off hotkey" then return not held[key] end
		return aimLatch
	end

	local conns = {}
	local function bind(sig, fn) conns[#conns + 1] = sig:Connect(fn) end
	bind(UIS.InputBegan, function(input)
		local name = inputName(input)
		if not name then return end
		if not held[name] and aimBind and name == aimBind.key.value and aimBind.mode.value == "Toggle" then
			aimLatch = not aimLatch
		end
		held[name] = true
	end)
	bind(UIS.InputEnded, function(input)
		local name = inputName(input)
		if name then held[name] = false end
	end)
	bind(UIS.WindowFocusReleased, function()
		held = {}
	end)

	-- recoil + spread zeroing (GunSettings modules + live tables)
	local RECOIL_KEYS = {
		"GunRecoilUp", "GunRecoilSides", "CameraRecoilUp", "CameraRecoilSides",
		"GunRecoil", "CameraRecoil", "Recoil", "RecoilUp", "RecoilSides",
		"TEWRecoilShare", "TEWKickX", "CameraRecoilDrift", "CameraRecoilPull",
		"TEW_TOUCH_RECOIL", "kickY", "kickP", "punch", "Shake",
	}
	local SPREAD_KEYS = {
		"Spread", "HipSpread", "HipSpreadValue", "AimSpread", "SpreadHip",
		"WeaponSpread", "GunSpread", "BulletSpread", "BulletSpreadValue",
		"SpreadMin", "SpreadMax", "MinSpread", "MaxSpread",
		"SpreadUp", "SpreadSides", "SpreadX", "SpreadY",
		"CurrentSpread", "BaseSpread", "SpreadMultiplier",
		"SpreadIncrease", "SpreadIncrement", "TEWSpread",
		"ShotSpread", "RecoilSpread", "GunSpreadValue", "SpreadValue",
		"GunSpreadMin", "GunSpreadMax",
	}
	local GROUPS = { recoil = RECOIL_KEYS, spread = SPREAD_KEYS }
	local DYNAMIC = { kickY = true, kickP = true, punch = true, Shake = true }
	local state = { recoil = false, spread = false, reload = false, fire = false, ammo = false }
	local saved = {}
	local lists = { recoil = {}, spread = {}, ammo = {} }
	local modEntries = { reload = {}, fire = {}, ammo = {} }
	local modSaved = {}
	local ammoMetaSaved = {}
	local modDirty = false
	local lastFireCount = -1
	local soundRatio = 1
	local applySoundPitch, releaseSoundPitch
	local moduleTables = {}
	local patched = {}
	local alive = true

	local MOD_PROBE_KEYS = {
		"Ammo", "CurrentAmmo", "MagAmmo", "Magazine", "Clip", "Mag", "Reserve", "ReserveAmmo",
		"ReloadTime", "ReloadDelay", "ReloadSpeed", "ReloadDuration", "ReloadRate",
		"FireRate", "FireDelay", "FireCooldown", "Cooldown", "RoundsPerSecond", "RPM",
		"FireInterval", "ShotDelay", "BulletInMag", "MaxAmmo", "MagSize", "ClipSize", "AmmoCapacity",
	}

	local function zeroGroup(t, group)
		local keys = GROUPS[group]
		for i = 1, #keys do
			local k = keys[i]
			local v = rawget(t, k)
			if type(v) == "number" and v ~= 0 then
				if not DYNAMIC[k] then
					local m = saved[t]
					if not m then m = {}; saved[t] = m end
					if m[k] == nil then m[k] = v end
				end
				rawset(t, k, 0)
			end
		end
	end

	local function restoreGroup(t, group)
		local m = saved[t]
		if not m then return end
		local keys = GROUPS[group]
		for i = 1, #keys do
			local k = keys[i]
			if m[k] ~= nil then
				rawset(t, k, m[k])
				m[k] = nil
			end
		end
		if next(m) == nil then saved[t] = nil end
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
				end
			end
		end
	end

	local function hasAny(t, keys)
		for i = 1, #keys do
			if type(rawget(t, keys[i])) == "number" then return true end
		end
		return false
	end

	local function classifyKey(k)
		if type(k) ~= "string" then return nil end
		local l = k:lower()
		if l:find("reload", 1, true) then
			if l:find("time", 1, true) or l:find("duration", 1, true) or l:find("delay", 1, true)
				or l:find("speed", 1, true) or l:find("rate", 1, true) or l:find("mult", 1, true) then
				return "reload"
			end
			return nil
		end
		if l:find("ammo", 1, true) or l:find("reserve", 1, true) or l:find("magazine", 1, true)
			or l:find("bulletinmag", 1, true) or l:find("clip", 1, true) or l == "mag" or l == "mags"
			or l == "roundspermag" or l == "maxmagazines" or l:find("magsize", 1, true) then
			return "ammo"
		end
		if l:find("firerate", 1, true) or l:find("fire_rate", 1, true) or l:find("firedelay", 1, true)
			or l:find("fire_delay", 1, true) or l:find("firecooldown", 1, true) or l:find("cooldown", 1, true)
			or l:find("roundspersec", 1, true) or l:find("fireinterval", 1, true) or l:find("shotdelay", 1, true)
			or l == "rpm" or l:find("fire rate", 1, true) or l:find("fire delay", 1, true) then
			return "fire"
		end
		return nil
	end

	local function addModEntry(t, k, group)
		local orig = rawget(t, k)
		if type(orig) ~= "number" then return end
		local ms = modSaved[t]
		if not ms then ms = {}; modSaved[t] = ms end
		if ms[k] == nil then ms[k] = orig end
		local entry = { t = t, k = k, orig = ms[k], group = group }
		if group == "ammo" then
			local refill = ms[k]
			for mk, mv in next, t do
				if type(mv) == "number" and type(mk) == "string" then
					local ml = mk:lower()
					if ml:find("maxammo", 1, true) or ml:find("magsize", 1, true) or ml:find("clipsize", 1, true)
						or ml:find("ammocap", 1, true) or ml:find("magazine", 1, true) and ml:find("size", 1, true) then
						if mv > refill then refill = mv end
					end
				end
			end
			entry.refill = refill
		end
		modEntries[group][#modEntries[group] + 1] = entry
	end

	local function collectMods(t)
		local count = 0
		for k, v in next, t do
			if type(v) == "number" then
				local group = classifyKey(k)
				if group then
					count += 1
					addModEntry(t, k, group)
					if count >= 24 then break end
				end
			end
		end
	end

	local function modTarget(entry)
		local l = entry.k:lower()
		if entry.group == "ammo" then
			-- TEW stores magazine size and spare magazine count in the GunSettings module.
			if l == "roundspermag" or l:find("clip", 1, true) or l:find("magsize", 1, true)
				or l:find("magazine", 1, true) and l:find("size", 1, true) then
				return 999
			end
			if l == "mags" or l == "maxmagazines" or l:find("magazine", 1, true) or l:find("reserve", 1, true) then
				return 999
			end
			if entry.refill > 1 then return math.max(entry.refill, 999) end
			return 999
		elseif entry.group == "reload" then
			if l:find("time", 1, true) or l:find("duration", 1, true) or l:find("delay", 1, true) then return 0.001 end
			if l:find("speed", 1, true) or l:find("rate", 1, true) or l:find("mult", 1, true) then
				return math.clamp(entry.orig * 8, 8, 20)
			end
			return 0.001
		elseif entry.group == "fire" then
			if l == "rpm" then
				-- real TEW field: rounds per minute per weapon, shared module table read by the gun script
				return math.floor(math.clamp(entry.orig * 4, 400, 1800) + 0.5)
			end
			if l:find("delay", 1, true) or l:find("interval", 1, true) or l:find("cooldown", 1, true) or l:find("time", 1, true) then
				return 0.001
			end
			if entry.orig <= 5 then return 0.005 end
			return math.max(entry.orig * 50, 1000)
		end
		return entry.orig
	end

	local function applyModGroup(group)
		local list = modEntries[group]
		for i = 1, #list do
			local e = list[i]
			local target = modTarget(e)
			if rawget(e.t, e.k) ~= target then rawset(e.t, e.k, target) end
		end
	end

	local function restoreModGroup(group)
		local list = modEntries[group]
		for i = 1, #list do
			local e = list[i]
			rawset(e.t, e.k, e.orig)
		end
	end

	local function hasModProbe(t)
		for i = 1, #MOD_PROBE_KEYS do
			if type(rawget(t, MOD_PROBE_KEYS[i])) == "number" then return true end
		end
		return false
	end

	local function weaponStateOn()
		return state.recoil or state.spread or state.reload or state.fire or state.ammo
	end

	-- live per-tool ammo state table: { Magazines = {1=30,...}, MaxMagazines, SelectedMag, RoundsPerMag }
	local function isLiveAmmoTable(t)
		return type(rawget(t, "Magazines")) == "table"
			and rawget(t, "SelectedMag") ~= nil
			and type(rawget(t, "RoundsPerMag")) == "number"
	end

	local function enforceAmmo()
		local wantInfinite = state.ammo
		local list = lists.ammo
		if not wantInfinite and not state.reload then return end
		for i = 1, #list do
			local t = list[i]
			local mags = rawget(t, "Magazines")
			if type(mags) == "table" then
				local r = rawget(t, "RoundsPerMag")
				if type(r) ~= "number" or r < 1 then r = 30 end
				local target = math.max(math.floor(r + 0.5), 999)
				if wantInfinite then
					local mm = rawget(t, "MaxMagazines")
					if type(mm) == "number" and mm < 99 then
						if ammoMetaSaved[t] == nil then ammoMetaSaved[t] = { MaxMagazines = mm } end
						rawset(t, "MaxMagazines", 99)
					end
					for j = 1, 99 do
						if rawget(mags, j) ~= target then rawset(mags, j, target) end
					end
				else
					for j, v in next, mags do
						if type(j) == "number" and type(v) == "number" and v < target then
							rawset(mags, j, target)
						end
					end
				end
			end
		end
	end

	local function restoreAmmoMeta()
		for t, m in pairs(ammoMetaSaved) do
			pcall(rawset, t, "MaxMagazines", m.MaxMagazines)
		end
		ammoMetaSaved = {}
	end

	local function releaseAmmo()
		local list = lists.ammo
		for i = 1, #list do
			local t = list[i]
			local mags = rawget(t, "Magazines")
			if type(mags) == "table" then
				local r = rawget(t, "RoundsPerMag")
				if type(r) ~= "number" or r < 1 then r = 30 end
				local cap = math.floor(r + 0.5)
				for j, v in next, mags do
					if type(j) == "number" and type(v) == "number" and v > cap then
						rawset(mags, j, cap)
					end
				end
			end
		end
		restoreAmmoMeta()
	end

	local function rebuild()
		refreshModules()
		local newR, newS, newA = {}, {}, {}
		local seenR, seenS, seenA = {}, {}, {}
		modEntries.reload, modEntries.fire, modEntries.ammo = {}, {}, {}
		for i = 1, #moduleTables do
			local t = moduleTables[i]
			if state.recoil and not seenR[t] and hasAny(t, RECOIL_KEYS) then
				seenR[t] = true; newR[#newR + 1] = t
			end
			if state.spread and not seenS[t] and hasAny(t, SPREAD_KEYS) then
				seenS[t] = true; newS[#newS + 1] = t
			end
			if state.reload or state.fire or state.ammo then collectMods(t) end
		end
		if weaponStateOn() then
			local ok, gc = pcall(getgc, true)
			if ok and type(gc) == "table" then
				local wantR, wantS = state.recoil, state.spread
				local rk, sk = RECOIL_KEYS, SPREAD_KEYS
				local nr, ns = #rk, #sk
				for i = 1, #gc do
					if not alive then return end
					local o = gc[i]
					if type(o) == "table" then
						if wantR and not seenR[o] then
							for j = 1, nr do
								if type(rawget(o, rk[j])) == "number" then
									seenR[o] = true; newR[#newR + 1] = o
									break
								end
							end
						end
						if wantS and not seenS[o] then
							for j = 1, ns do
								if type(rawget(o, sk[j])) == "number" then
									seenS[o] = true; newS[#newS + 1] = o
									break
								end
							end
						end
						if (state.reload or state.fire or state.ammo) and hasModProbe(o) then
							collectMods(o)
						end
						if (state.reload or state.ammo) and not seenA[o] and isLiveAmmoTable(o) then
							seenA[o] = true; newA[#newA + 1] = o
						end
					end
					if i % 3000 == 0 then task.wait() end
				end
			end
		end
		lists.recoil, lists.spread, lists.ammo = newR, newS, newA
		if state.recoil then
			for i = 1, #newR do zeroGroup(newR[i], "recoil") end
		end
		if state.spread then
			for i = 1, #newS do zeroGroup(newS[i], "spread") end
		end
		if state.reload then applyModGroup("reload") end
		if state.fire then applyModGroup("fire") end
		if state.ammo then applyModGroup("ammo") end
		if state.reload or state.ammo then enforceAmmo() end
		if state.fire then
			-- ratio derived from the strongest RPM multiplier actually applied
			local ratio = 1
			local list = modEntries.fire
			for i = 1, #list do
				local e = list[i]
				if e.k == "RPM" and e.orig > 0 then
					local r = modTarget(e) / e.orig
					if r > ratio then ratio = r end
				end
			end
			soundRatio = math.clamp(ratio, 1, 2.5)
			applySoundPitch()
		end
		if state.fire and #modEntries.fire ~= lastFireCount then
			lastFireCount = #modEntries.fire
			local sample = ""
			local list = modEntries.fire
			local shown = 0
			for i = 1, #list do
				local e = list[i]
				if e.k == "RPM" and shown < 3 then
					shown += 1
					sample = sample .. string.format(" %s->%s", tostring(e.orig), tostring(modTarget(e)))
				end
			end
			print(string.format("[javen.tew] rapid fire entries=%d rpm:%s pitch=x%.2f", lastFireCount, sample, soundRatio))
		end
	end

	-- rapid fire audio probe: pitch of gun sounds scales with the RPM multiplier so the change is audible
	local soundBase = {}
	local GUN_SOUND_HINTS = { "fire", "shot", "gun", "weapon", "tew", "reload", "rifle", "pistol", "bolt" }
	local function isGunSound(s)
		local n = string.lower(s.Name)
		for i = 1, #GUN_SOUND_HINTS do
			if n:find(GUN_SOUND_HINTS[i], 1, true) then return true end
		end
		return false
	end

	local function collectGunSounds()
		local service = game:GetService("SoundService")
		local out = {}
		local roots = { service }
		local cam = Workspace.CurrentCamera
		if cam then roots[#roots + 1] = cam end
		for _, root in ipairs(roots) do
			local ok, desc = pcall(function() return root:GetDescendants() end)
			if ok and desc then
				for _, d in ipairs(desc) do
					if d:IsA("Sound") and isGunSound(d) then out[#out + 1] = d end
				end
			end
		end
		return out
	end

	applySoundPitch = function()
		local sounds = collectGunSounds()
		for i = 1, #sounds do
			local s = sounds[i]
			if s.Parent then
				local base = soundBase[s]
				if base == nil then
					base = s.PlaybackSpeed
					soundBase[s] = base
				end
				local target = base * soundRatio
				if math.abs(s.PlaybackSpeed - target) > 0.01 then s.PlaybackSpeed = target end
			end
		end
	end

	releaseSoundPitch = function()
		for s, base in pairs(soundBase) do
			if s.Parent then pcall(function() s.PlaybackSpeed = base end) end
		end
		soundBase = {}
	end

	local function setGroup(group, on)
		on = on == true
		if state[group] == on then return end
		state[group] = on
		if group == "recoil" or group == "spread" then
			if on then
				refreshModules()
				for i = 1, #moduleTables do
					zeroGroup(moduleTables[i], group)
				end
			else
				for t, m in pairs(saved) do
					local keys = GROUPS[group]
					for i = 1, #keys do
						if m[keys[i]] ~= nil then restoreGroup(t, group); break end
					end
				end
			end
		else
			if on then
				refreshModules()
				applyModGroup(group)
				if group == "ammo" or group == "reload" then enforceAmmo() end
				if group == "fire" then soundRatio = 1.35; applySoundPitch() end
				if group == "fire" or group == "reload" or group == "ammo" then modDirty = true end
			else
				restoreModGroup(group)
				if group == "ammo" or (group == "reload" and not state.ammo) then releaseAmmo() end
				if group == "fire" then soundRatio = 1; releaseSoundPitch() end
			end
		end
	end

	task.spawn(function()
		while alive and not unloaded do
			if weaponStateOn() then
				modDirty = false
				rebuild()
				for _ = 1, 48 do
					task.wait(0.25)
					if not alive or unloaded then break end
					if modDirty then modDirty = false; break end
					if not weaponStateOn() then break end
				end
			else
				task.wait(0.25)
			end
		end
	end)

	-- drawing objects
	local function mk(class, props)
		local ok, obj = pcall(Drawing.new, class)
		if not ok or not obj then return nil end
		if props then
			for k, v in pairs(props) do pcall(function() obj[k] = v end) end
		end
		return obj
	end

	local fovOutline = mk("Circle", { Thickness = 1, Filled = false, Visible = false })
	local fovFillC   = mk("Circle", { Thickness = 0, Filled = true, Visible = false })
	local snapLine   = mk("Line", { Thickness = 1, Visible = false })

	local ESP_FIELDS = { "fill", "box", "hpBg", "hp", "hpTx", "dist", "name", "wpn", "tr" }
	local espBoxes = {}
	local function ensure(s, key, class, props)
		local obj = s[key]
		if not obj then
			obj = mk(class, props)
			s[key] = obj
		end
		return obj
	end
	local function hideEsp(s)
		for i = 1, #ESP_FIELDS do
			local o = s[ESP_FIELDS[i]]
			if o and o.Visible then o.Visible = false end
		end
	end
	local function destroyEsp(s)
		for i = 1, #ESP_FIELDS do
			local o = s[ESP_FIELDS[i]]
			if o then pcall(o.Remove, o) end
		end
	end

	local ORDER_CLOSEST = { "Head", "UpperTorso", "Torso", "HumanoidRootPart", "LeftArm", "RightArm", "LeftLeg", "RightLeg" }
	local ORDER_HEAD = { "Head", "UpperTorso", "HumanoidRootPart" }
	local ORDER_TORSO = { "Torso", "UpperTorso", "HumanoidRootPart" }
	local function pickPart(char, bone)
		local order
		if bone == "Closest Bone" then order = ORDER_CLOSEST
		elseif bone == "Torso" then order = ORDER_TORSO
		elseif bone == "Head" then order = ORDER_HEAD
		else order = { bone, "Head", "UpperTorso", "HumanoidRootPart" } end
		for i = 1, #order do
			local p = char:FindFirstChild(order[i])
			if p and p:IsA("BasePart") then return p end
		end
		return nil
	end

	local BOX_CORNERS = {
		Vector3.new(-1, -1, -1), Vector3.new(1, -1, -1),
		Vector3.new(-1, 1, -1), Vector3.new(1, 1, -1),
		Vector3.new(-1, -1, 1), Vector3.new(1, -1, 1),
		Vector3.new(-1, 1, 1), Vector3.new(1, 1, 1),
	}
	local function projectBox(cam, cf, size)
		local hx, hy, hz = size.X * 0.5, size.Y * 0.5, size.Z * 0.5
		local minX, minY, maxX, maxY = math.huge, math.huge, -math.huge, -math.huge
		local any = false
		for i = 1, 8 do
			local c = BOX_CORNERS[i]
			local wp = cf:PointToWorldSpace(Vector3.new(c.X * hx, c.Y * hy, c.Z * hz))
			local sp, on = cam:WorldToViewportPoint(wp)
			if on and sp.Z > 0 then
				any = true
				local x, y = sp.X, sp.Y
				if x < minX then minX = x end
				if x > maxX then maxX = x end
				if y < minY then minY = y end
				if y > maxY then maxY = y end
			end
		end
		if not any then return nil end
		local vp = cam.ViewportSize
		if maxX < 0 or minX > vp.X or maxY < 0 or minY > vp.Y then return nil end
		return minX, minY, maxX, maxY
	end

	local LOW_COL = Color3.fromRGB(255, 70, 70)
	local HIGH_COL = Color3.fromRGB(70, 225, 95)
	local HIDDEN_COL = Color3.fromRGB(255, 64, 64)
	local HIDDEN_FILL = Color3.fromRGB(92, 20, 20)
	local VISIBLE_COL = Color3.fromRGB(53, 224, 106)
	local VISIBLE_FILL = Color3.fromRGB(18, 74, 38)	local function lerpColor(a, b, t)
		return Color3.new(a.R + (b.R - a.R) * t, a.G + (b.G - a.G) * t, a.B + (b.B - a.B) * t)
	end

	local aimTargetPos = nil
	local aimCarry = Vector2.new(0, 0)

	local function renderEsp(cam)
		local master = espMaster and espMaster.value == true
		if not master then
			for _, s in pairs(espBoxes) do hideEsp(s) end
			return
		end
		local vp = cam.ViewportSize
		local camPos = cam.CFrame.Position
		local org = tracerOrg and tracerOrg.value or "Bottom"
		local limit = espDistLim and espDistLim.value == true
		local maxD = (espMaxDist and espMaxDist.value) or 1000
		local visOnly = espVisOnly and espVisOnly.value == true
		local teamOn = espTeam and espTeam.value == true
		local dyn = dynHp and dynHp.value == true
		local nameOn = lyName and lyName.value == true
		local boxOn = lyBox and lyBox.value == true
		local fillOn = lyBoxFill and lyBoxFill.value == true
		local hpOn = lyHealth and lyHealth.value == true
		local hpTxOn = lyHealthTx and lyHealthTx.value == true
		local distOn = lyDistance and lyDistance.value == true
		local wpnOn = lyWeapon and lyWeapon.value == true
		local trOn = lyTracer and lyTracer.value == true

		local boxCol = hexColor(lyBox)
		if boxCol == Color3.fromRGB(153, 223, 255) then boxCol = HIDDEN_COL end
		local fillCol = hexColor(lyBoxFill)
		if fillCol == Color3.fromRGB(65, 107, 167) then fillCol = HIDDEN_FILL end
		local hpColBase = hexColor(lyHealth)
		local hpTxCol = hexColor(lyHealthTx)
		local nameCol = hexColor(lyName)
		local distCol = hexColor(lyDistance)
		local wpnCol = hexColor(lyWeapon)
		local trCol = hexColor(lyTracer)

		local vpX, vpY = vp.X, vp.Y
		local mouseX, mouseY
		if trOn and org == "Mouse" then
			local m = UIS:GetMouseLocation()
			mouseX, mouseY = m.X, m.Y
		end

		for plr, s in pairs(espBoxes) do
			if typeof(plr) ~= "Instance" or not plr.Parent then
				destroyEsp(s)
				espBoxes[plr] = nil
			end
		end

		local players = Players:GetPlayers()
		for i = 1, #players do
			local plr = players[i]
			local s = espBoxes[plr]
			local drawn = false
			if plr ~= LP and not (teamOn and sameTeam(plr)) then
				local char = plr.Character
				if char then
					local hum = char:FindFirstChildOfClass("Humanoid")
					if hum and hum.Health > 0 then
						local okb, cf, size = pcall(char.GetBoundingBox, char)
						if okb and cf and size then
							local dist = (cf.Position - camPos).Magnitude
							if not (limit and dist > maxD) then
								local minX, minY, maxX, maxY = projectBox(cam, cf, size)
								if minX then
									local visible = true
									if visOnly or boxOn or fillOn then
										visible = isVisible(plr, char)
									end
									if visible or not visOnly then
										local curBox = visible and VISIBLE_COL or boxCol
										local curFill = visible and VISIBLE_FILL or fillCol
										if not s then s = {}; espBoxes[plr] = s end
										local bw, bh = maxX - minX, maxY - minY
										local cx, cy = (minX + maxX) * 0.5, (minY + maxY) * 0.5
										if fillOn then
											local o = s.fill
											if not o then o = mk("Square"); if o then o.Filled = true; o.Transparency = 0.72; s.fill = o end end
											if o then o.Position = Vector2.new(minX, minY); o.Size = Vector2.new(bw, bh); if o.Color ~= curFill then o.Color = curFill end; if not o.Visible then o.Visible = true end end
										elseif s.fill and s.fill.Visible then s.fill.Visible = false end
										if boxOn then
											local o = s.box
											if not o then o = mk("Square"); if o then o.Filled = false; o.Thickness = 1; s.box = o end end
											if o then o.Position = Vector2.new(minX, minY); o.Size = Vector2.new(bw, bh); if o.Color ~= curBox then o.Color = curBox end; if not o.Visible then o.Visible = true end end
										elseif s.box and s.box.Visible then s.box.Visible = false end
										if hpOn then
											local bg = s.hpBg
											if not bg then bg = mk("Square"); if bg then bg.Filled = true; bg.Color = Color3.fromRGB(15, 15, 18); bg.Transparency = 0.2; s.hpBg = bg end end
											local hp = s.hp
											if not hp then hp = mk("Square"); if hp then hp.Filled = true; s.hp = hp end end
											local frac = math.clamp(hum.Health / math.max(hum.MaxHealth, 1), 0, 1)
											local hcol = dyn and lerpColor(LOW_COL, HIGH_COL, frac) or hpColBase
											if bg then local bx = minX - 7; bg.Position = Vector2.new(bx, minY); bg.Size = Vector2.new(4, math.max(bh, 0)); if not bg.Visible then bg.Visible = true end end
											if hp then local bx = minX - 7; local fh = bh * frac; hp.Position = Vector2.new(bx, maxY - fh); hp.Size = Vector2.new(4, math.max(fh, 0)); if hp.Color ~= hcol then hp.Color = hcol end; if not hp.Visible then hp.Visible = true end end
										else
											if s.hpBg and s.hpBg.Visible then s.hpBg.Visible = false end
											if s.hp and s.hp.Visible then s.hp.Visible = false end
										end
										if hpTxOn then
											local o = s.hpTx
											if not o then o = mk("Text"); if o then o.Size = 13; o.Center = true; o.Outline = true; o.OutlineColor = Color3.new(0, 0, 0); o.Visible = false; s.hpTx = o end end
											if o then o.Text = tostring(math.floor(hum.Health + 0.5)); o.Position = Vector2.new(minX - 17, cy); if o.Color ~= hpTxCol then o.Color = hpTxCol end; if not o.Visible then o.Visible = true end end
										elseif s.hpTx and s.hpTx.Visible then s.hpTx.Visible = false end
										if nameOn then
											local o = s.name
											if not o then o = mk("Text"); if o then o.Size = 15; o.Center = true; o.Outline = true; o.OutlineColor = Color3.new(0, 0, 0); o.Visible = false; s.name = o end end
											if o then o.Text = plr.DisplayName; o.Position = Vector2.new(cx, minY - 14); if o.Color ~= nameCol then o.Color = nameCol end; if not o.Visible then o.Visible = true end end
										elseif s.name and s.name.Visible then s.name.Visible = false end
										if distOn then
											local o = s.dist
											if not o then o = mk("Text"); if o then o.Size = 13; o.Center = true; o.Outline = true; o.OutlineColor = Color3.new(0, 0, 0); o.Visible = false; s.dist = o end end
											if o then o.Text = string.format("%d studs", math.floor(dist + 0.5)); o.Position = Vector2.new(cx, maxY + 12); if o.Color ~= distCol then o.Color = distCol end; if not o.Visible then o.Visible = true end end
										elseif s.dist and s.dist.Visible then s.dist.Visible = false end
										if wpnOn then
											local o = s.wpn
											if not o then o = mk("Text"); if o then o.Size = 13; o.Center = true; o.Outline = true; o.OutlineColor = Color3.new(0, 0, 0); o.Visible = false; s.wpn = o end end
											if o then
												local tool = char:FindFirstChildOfClass("Tool")
												o.Text = tool and tool.Name or ""
												o.Position = Vector2.new(cx, maxY + 26)
												if o.Color ~= wpnCol then o.Color = wpnCol end
												if not o.Visible then o.Visible = true end
											end
										elseif s.wpn and s.wpn.Visible then s.wpn.Visible = false end
										if trOn then
											local o = s.tr
											if not o then o = mk("Line"); if o then o.Thickness = 1; o.Visible = false; s.tr = o end end
											if o then
												local fx, fy
												if org == "Top" then fx, fy = vpX * 0.5, 0
												elseif org == "Mouse" then fx, fy = mouseX or vpX * 0.5, mouseY or vpY * 0.5
												else fx, fy = vpX * 0.5, vpY end
												o.From = Vector2.new(fx, fy)
												o.To = Vector2.new(cx, maxY)
												if o.Color ~= trCol then o.Color = trCol end
												if not o.Visible then o.Visible = true end
											end
										elseif s.tr and s.tr.Visible then s.tr.Visible = false end
										drawn = true
									end
								end
							end
						end
					end
				end
			end
			if not drawn and s then hideEsp(s) end
		end
	end

	local Lighting = game:GetService("Lighting")
	local chamsOn, chamsState = false, {}
	local skeletonOn, skelState = false, {}
	local fullbrightOn, fbSaved = false, nil
	local R15_BONES = {
		{"Head","UpperTorso"}, {"UpperTorso","LowerTorso"},
		{"UpperTorso","LeftUpperArm"}, {"LeftUpperArm","LeftLowerArm"}, {"LeftLowerArm","LeftHand"},
		{"UpperTorso","RightUpperArm"}, {"RightUpperArm","RightLowerArm"}, {"RightLowerArm","RightHand"},
		{"LowerTorso","LeftUpperLeg"}, {"LeftUpperLeg","LeftLowerLeg"}, {"LeftLowerLeg","LeftFoot"},
		{"LowerTorso","RightUpperLeg"}, {"RightUpperLeg","RightLowerLeg"}, {"RightLowerLeg","RightFoot"},
	}
	local R6_BONES = {
		{"Head","Torso"}, {"Torso","Left Arm"}, {"Torso","Right Arm"},
		{"Torso","Left Leg"}, {"Torso","Right Leg"},
	}
	local CH_VIS_FILL = Color3.fromRGB(53, 224, 106)
	local CH_VIS_OUT = Color3.fromRGB(120, 255, 160)
	local CH_HID_FILL = Color3.fromRGB(255, 64, 64)
	local CH_HID_OUT = Color3.fromRGB(255, 130, 130)

	local function setFullbright(on)
		if on == fullbrightOn then return end
		fullbrightOn = on
		if on then
			if not fbSaved then
				fbSaved = {
					Brightness = Lighting.Brightness,
					Ambient = Lighting.Ambient,
					OutdoorAmbient = Lighting.OutdoorAmbient,
					GlobalShadows = Lighting.GlobalShadows,
					ClockTime = Lighting.ClockTime,
					ExposureCompensation = Lighting.ExposureCompensation,
				}
			end
			pcall(function()
				Lighting.Brightness = 2.5
				Lighting.Ambient = Color3.fromRGB(175, 175, 175)
				Lighting.OutdoorAmbient = Color3.fromRGB(190, 190, 190)
				Lighting.GlobalShadows = false
				Lighting.ClockTime = 14
				Lighting.ExposureCompensation = 0.4
			end)
		elseif fbSaved then
			local s = fbSaved
			pcall(function()
				Lighting.Brightness = s.Brightness
				Lighting.Ambient = s.Ambient
				Lighting.OutdoorAmbient = s.OutdoorAmbient
				Lighting.GlobalShadows = s.GlobalShadows
				Lighting.ClockTime = s.ClockTime
				Lighting.ExposureCompensation = s.ExposureCompensation
			end)
			fbSaved = nil
		end
	end

	local function renderChams(cam, teamOn)
		for char, hl in pairs(chamsState) do
			if not char.Parent or not chamsOn then
				pcall(hl.Destroy, hl)
				chamsState[char] = nil
			end
		end
		if not chamsOn then return end
		local players = Players:GetPlayers()
		for i = 1, #players do
			local plr = players[i]
			if plr ~= LP and not (teamOn and sameTeam(plr)) then
				local char = plr.Character
				if char then
					local hum = char:FindFirstChildOfClass("Humanoid")
					if hum and hum.Health > 0 then
						local hl = chamsState[char]
						if not hl then
							local ok, inst = pcall(Instance.new, "Highlight")
							if ok and inst then
								inst.Name = "javenChams"
								inst.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
								inst.Adornee = char
								inst.Parent = char
								hl = inst
								chamsState[char] = hl
							end
						end
						if hl then
							local vis = isVisible(plr, char)
							local fill = vis and CH_VIS_FILL or CH_HID_FILL
							local out = vis and CH_VIS_OUT or CH_HID_OUT
							if hl.FillColor ~= fill then hl.FillColor = fill end
							if hl.OutlineColor ~= out then hl.OutlineColor = out end
							if hl.FillTransparency ~= 0.45 then hl.FillTransparency = 0.45 end
							if hl.OutlineTransparency ~= 0 then hl.OutlineTransparency = 0 end
							if not hl.Enabled then hl.Enabled = true end
						end
					end
				end
			end
		end
	end

	local function renderSkeleton(cam, teamOn)
		for char, st in pairs(skelState) do
			if not char.Parent or not skeletonOn then
				for i = 1, #st.lines do pcall(st.lines[i].Remove, st.lines[i]) end
				skelState[char] = nil
			end
		end
		if not skeletonOn then return end
		local players = Players:GetPlayers()
		for i = 1, #players do
			local plr = players[i]
			if plr ~= LP and not (teamOn and sameTeam(plr)) then
				local char = plr.Character
				if char then
					local hum = char:FindFirstChildOfClass("Humanoid")
					if hum and hum.Health > 0 then
						local st = skelState[char]
						if not st then
							st = { lines = {} }
							for n = 1, #R15_BONES do
								local ln = mk("Line", { Thickness = 1.5, Visible = false })
								if ln then st.lines[n] = ln end
							end
							skelState[char] = st
						end
						local bones = char:FindFirstChild("UpperTorso") and R15_BONES or R6_BONES
						local vis = isVisible(plr, char)
						local col = vis and CH_VIS_OUT or CH_HID_OUT
						for n = 1, #st.lines do
							local ln = st.lines[n]
							if ln then
								local bone = bones[n]
								if bone then
									local a = char:FindFirstChild(bone[1])
									local b = char:FindFirstChild(bone[2])
									if a and b and a:IsA("BasePart") and b:IsA("BasePart") then
										local sa, onA = cam:WorldToViewportPoint(a.Position)
										local sb, onB = cam:WorldToViewportPoint(b.Position)
										if onA and onB and sa.Z > 0 and sb.Z > 0 then
											ln.From = Vector2.new(sa.X, sa.Y)
											ln.To = Vector2.new(sb.X, sb.Y)
											if ln.Color ~= col then ln.Color = col end
											if not ln.Visible then ln.Visible = true end
										elseif ln.Visible then ln.Visible = false end
									elseif ln.Visible then ln.Visible = false end
								elseif ln.Visible then ln.Visible = false end
							end
						end
					end
				end
			end
		end
	end

	-- aim target search: 20 Hz scan, cached part, wall-proof fallback (visible preferred, occluded still targeted)
	local targetPart = nil
	local scanAcc = 0
	local function findTarget(cam, radius, maxDist, bone, teamOn, visOn)
		local vp = cam.ViewportSize
		local cx, cy = vp.X * 0.5, vp.Y * 0.5
		local camPos = cam.CFrame.Position
		local r2 = radius * radius
		local bestAny, bestAnyScore = nil, math.huge
		local bestVis, bestVisScore = nil, math.huge
		local players = Players:GetPlayers()
		for i = 1, #players do
			local plr = players[i]
			if plr ~= LP and not (teamOn and sameTeam(plr)) then
				local char = plr.Character
				if char then
					local hum = char:FindFirstChildOfClass("Humanoid")
					if hum and hum.Health > 0 then
						local part = pickPart(char, bone)
						if part then
							local sp, on = cam:WorldToViewportPoint(part.Position)
							if on and sp.Z > 0 then
								local dx, dy = sp.X - cx, sp.Y - cy
								local d2 = dx * dx + dy * dy
								if d2 <= r2 then
									local dist = (part.Position - camPos).Magnitude
									if dist <= maxDist then
										if d2 < bestAnyScore then
											bestAnyScore = d2
											bestAny = part
										end
										if visOn and d2 < bestVisScore and canSee(char, part) then
											bestVisScore = d2
											bestVis = part
										end
									end
								end
							end
						end
					end
				end
			end
		end
		if visOn and bestVis then return bestVis end
		return bestAny
	end

	-- bullet speed lookup for prediction: match current Tool name to the GunSettings module, default 3500 studs/s
	local bulletVelCache = {}
	local function getBulletVelocity(char)
		local tool = char and char:FindFirstChildOfClass("Tool")
		local name = tool and tool.Name or ""
		local cached = bulletVelCache[name]
		if cached then return cached end
		local v = 3500
		local fw = RS:FindFirstChild("FW_Weapons")
		local gs = fw and fw:FindFirstChild("GunSettings")
		if gs and name ~= "" then
			local mod = gs:FindFirstChild(name)
			if mod and mod:IsA("ModuleScript") then
				local ok, res = pcall(require, mod)
				if ok and type(res) == "table" and type(res.BulletVelocity) == "number" and res.BulletVelocity > 100 then
					v = res.BulletVelocity
				end
			end
		end
		bulletVelCache[name] = v
		return v
	end

	-- spinbot state: rotate local HumanoidRootPart, remember AutoRotate to restore exactly
	local spinSaved, spinAngle = nil, 0
	local function stopSpin()
		if not spinSaved then return end
		local hum, auto = spinSaved.hum, spinSaved.auto
		pcall(function() if hum and hum.Parent then hum.AutoRotate = auto end end)
		spinSaved = nil
	end
	local function applySpin(dt)
		local char = LP.Character
		if not char then stopSpin(); return end
		local hrp = char:FindFirstChild("HumanoidRootPart")
		local hum = char:FindFirstChildOfClass("Humanoid")
		if not hrp or not hum then stopSpin(); return end
		if not spinSaved then
			spinSaved = { hum = hum, auto = hum.AutoRotate }
			hum.AutoRotate = false
			spinAngle = 0
		end
		spinAngle = (spinAngle + dt * 18) % (math.pi * 2)
		local pos = hrp.Position
		hrp.CFrame = CFrame.new(pos) * CFrame.Angles(0, spinAngle, 0)
	end

	-- auto fire: mouse1 click / press pulses; executor input libs vary, so pcall each api
	local nextShot = 0
	local function fireOne(rpm)
		local now = os.clock()
		if now < nextShot then return end
		local rps = math.clamp((rpm or 600) / 60, 5, 30)
		nextShot = now + 1 / rps
		if type(mouse1click) == "function" then
			pcall(mouse1click)
		elseif type(mouse1press) == "function" and type(mouse1release) == "function" then
			pcall(mouse1press)
			task.delay(0.02, function() pcall(mouse1release) end)
		end
	end

	local function currentRPM(char)
		local tool = char and char:FindFirstChildOfClass("Tool")
		local name = tool and tool.Name or ""
		local fw = RS:FindFirstChild("FW_Weapons")
		local gs = fw and fw:FindFirstChild("GunSettings")
		if gs and name ~= "" then
			local mod = gs:FindFirstChild(name)
			if mod and mod:IsA("ModuleScript") then
				local ok, res = pcall(require, mod)
				if ok and type(res) == "table" and type(res.RPM) == "number" then return res.RPM end
			end
		end
		return 600
	end

	RunService:BindToRenderStep("javen_tew_aim", Enum.RenderPriority.Last.Value, function(dt)
		if unloaded then return end
		local rage = rageMode and rageMode.value == true
		local spin = spinOn and spinOn.value == true
		if spin then applySpin(dt) else stopSpin() end
		local active = rage or aimActive()
		if menuOpen or not active then
			targetPart = nil
			aimTargetPos = nil
			aimCarry = Vector2.new(0, 0)
			scanAcc = 0
			nextShot = 0
			return
		end
		local cam = Workspace.CurrentCamera
		if not cam then return end
		scanAcc += dt
		if (not targetPart) or not targetPart.Parent or scanAcc >= (rage and 0.02 or 0.035) then
			scanAcc = 0
			local useFov = fovCircle and fovCircle.value == true
			local radius = (not rage) and useFov and ((fovRadius and fovRadius.value) or 120) or math.huge
			local maxDist = (aimMaxDist and aimMaxDist.value) or 500
			local bone = (aimBone and aimBone.value) or "Head"
			targetPart = findTarget(cam, radius, maxDist, bone, aimTeam and aimTeam.value == true, aimVisible and aimVisible.value == true)
		end
		local part = targetPart
		if not part or not part.Parent then
			targetPart = nil
			aimTargetPos = nil
			aimCarry = Vector2.new(0, 0)
			return
		end
		local char = part.Parent
		local targetPos = part.Position
		if predictOn and predictOn.value == true then
			local root = char and (char:FindFirstChild("HumanoidRootPart") or part)
			local vel = root and root.AssemblyLinearVelocity or Vector3.zero
			local dist = (targetPos - cam.CFrame.Position).Magnitude
			local t = dist / math.max(getBulletVelocity(char), 100)
			targetPos = targetPos + vel * t + Vector3.new(0, 0.5 * 196.2 * t * t, 0)
		end
		aimTargetPos = targetPos
		local sp = cam:WorldToViewportPoint(targetPos)
		if sp.Z <= 0 then
			targetPart = nil
			aimTargetPos = nil
			aimCarry = Vector2.new(0, 0)
			return
		end
		local vp = cam.ViewportSize
		local dx = sp.X - vp.X * 0.5
		local dy = sp.Y - vp.Y * 0.5
		local near = math.abs(dx) < 0.4 and math.abs(dy) < 0.4
		if rage then
			if not near then
				local factor = 1
				if type(mousemoverel) == "function" then
					aimCarry += Vector2.new(dx, dy)
					local ix = aimCarry.X >= 0 and math.floor(aimCarry.X + 0.5) or math.ceil(aimCarry.X - 0.5)
					local iy = aimCarry.Y >= 0 and math.floor(aimCarry.Y + 0.5) or math.ceil(aimCarry.Y - 0.5)
					if ix ~= 0 or iy ~= 0 then
						pcall(mousemoverel, ix, iy)
						aimCarry -= Vector2.new(ix, iy)
					end
				else
					aimCarry = Vector2.new(0, 0)
					cam.CFrame = CFrame.lookAt(cam.CFrame.Position, targetPos)
				end
			else
				aimCarry = Vector2.new(0, 0)
			end
			if autoFire and autoFire.value == true then
				local dist2 = (targetPos - cam.CFrame.Position).Magnitude
				if dist2 <= ((aimMaxDist and aimMaxDist.value) or 500) + 50 then
					fireOne(currentRPM(char))
				end
			end
			return
		end
		if near then
			aimCarry = Vector2.new(0, 0)
			return
		end
		local speed = math.clamp((aimSpeed and aimSpeed.value) or 0.5, 0.05, 1)
		local step = math.clamp(0.18 + speed * 0.74, 0.12, 0.98)
		local factor = 1 - (1 - step) ^ (math.max(dt, 1 / 240) * 60)
		if type(mousemoverel) == "function" then
			aimCarry += Vector2.new(dx, dy) * factor
			local ix = aimCarry.X >= 0 and math.floor(aimCarry.X + 0.5) or math.ceil(aimCarry.X - 0.5)
			local iy = aimCarry.Y >= 0 and math.floor(aimCarry.Y + 0.5) or math.ceil(aimCarry.Y - 0.5)
			if ix ~= 0 or iy ~= 0 then
				pcall(mousemoverel, ix, iy)
				aimCarry -= Vector2.new(ix, iy)
			end
		else
			aimCarry = Vector2.new(0, 0)
			cam.CFrame = cam.CFrame:Lerp(CFrame.lookAt(cam.CFrame.Position, targetPos), factor)
		end
	end)

	local enforceThirdPerson

	local function teardown()
		if not alive then return end
		alive = false
		pcall(function() RunService:UnbindFromRenderStep("javen_tew_aim") end)
		pcall(function() RunService:UnbindFromRenderStep("javen_tew_visuals") end)
		for _, c in ipairs(conns) do pcall(function() c:Disconnect() end) end
		conns = {}
		for t, m in pairs(saved) do
			for k, v in pairs(m) do pcall(rawset, t, k, v) end
		end
		saved = {}
		for _, group in ipairs({ "reload", "fire", "ammo" }) do
			local list = modEntries[group]
			for i = 1, #list do
				local e = list[i]
				pcall(rawset, e.t, e.k, e.orig)
			end
		end
		modSaved = {}
		releaseAmmo()
		releaseSoundPitch()
		stopSpin()
		enforceThirdPerson(false)
		if fullbrightOn or fbSaved then setFullbright(false) end
		for char, hl in pairs(chamsState) do pcall(hl.Destroy, hl); chamsState[char] = nil end
		for char, st in pairs(skelState) do
			for i = 1, #st.lines do pcall(st.lines[i].Remove, st.lines[i]) end
			skelState[char] = nil
		end
		for plr, s in pairs(espBoxes) do destroyEsp(s); espBoxes[plr] = nil end
		for _, o in ipairs({ fovOutline, fovFillC, snapLine }) do
			if o then pcall(function() o:Remove() end) end
		end
	end

	local visualsAcc = 0
	local recoilAcc = 0
	local espShown = false
	local visualInterval = 0.05
	local thirdPersonOn = false
	local thirdPersonSaved = nil
	local THIRD_PERSON_DIST = 12
	enforceThirdPerson = function(on)
		if on then
			if not thirdPersonSaved then
				thirdPersonSaved = {
					mode = LP.CameraMode,
					minZoom = LP.CameraMinZoomDistance,
					maxZoom = LP.CameraMaxZoomDistance,
				}
			end
			if LP.CameraMode ~= Enum.CameraMode.Classic then LP.CameraMode = Enum.CameraMode.Classic end
			if LP.CameraMinZoomDistance > THIRD_PERSON_DIST then LP.CameraMinZoomDistance = THIRD_PERSON_DIST end
			if LP.CameraMaxZoomDistance ~= THIRD_PERSON_DIST then LP.CameraMaxZoomDistance = THIRD_PERSON_DIST end
			if LP.CameraMaxZoomDistance < THIRD_PERSON_DIST then LP.CameraMaxZoomDistance = THIRD_PERSON_DIST end
		elseif thirdPersonSaved then
			local s = thirdPersonSaved
			thirdPersonSaved = nil
			pcall(function()
				LP.CameraMode = s.mode
				LP.CameraMinZoomDistance = s.minZoom
				LP.CameraMaxZoomDistance = s.maxZoom
			end)
		end
	end
	RunService:BindToRenderStep("javen_tew_visuals", Enum.RenderPriority.Last.Value - 1, function(dt)
		if unloaded then teardown(); return end
		local cam = Workspace.CurrentCamera
		if not cam then return end

		-- recoil / spread: toggle check each frame, zero active lists at 20 Hz only
		local wantRecoil = noRecoil and noRecoil.value == true
		if wantRecoil ~= state.recoil then setGroup("recoil", wantRecoil) end
		local wantSpread = noSpread and noSpread.value == true
		if wantSpread ~= state.spread then setGroup("spread", wantSpread) end
		local wantReload = noReload and noReload.value == true
		if wantReload ~= state.reload then setGroup("reload", wantReload) end
		local wantRapid = rapidFire and rapidFire.value == true
		if wantRapid ~= state.fire then setGroup("fire", wantRapid) end
		local wantAmmo = infAmmo and infAmmo.value == true
		if wantAmmo ~= state.ammo then setGroup("ammo", wantAmmo) end
		chamsOn = extraChams and extraChams.value == true
		skeletonOn = extraSkel and extraSkel.value == true
		local wantFb = fullbright and fullbright.value == true
		if wantFb ~= fullbrightOn then setFullbright(wantFb) end
		local wantThird = thirdToggle and thirdToggle.value == true
		thirdPersonOn = wantThird
		enforceThirdPerson(wantThird)
		recoilAcc += dt
		if recoilAcc >= 0.05 then
			recoilAcc = 0
			if state.recoil then
				local list = lists.recoil
				for i = 1, #list do zeroGroup(list[i], "recoil") end
			end
			if state.spread then
				local list = lists.spread
				for i = 1, #list do zeroGroup(list[i], "spread") end
			end
			if state.reload then applyModGroup("reload") end
			if state.fire then applyModGroup("fire") end
			if state.ammo then applyModGroup("ammo") end
			if state.reload or state.ammo then enforceAmmo() end
		end

		-- FOV circle / fill / snaplines + ESP at 20 Hz, adaptively slower if the frame is already heavy
		if dt > 0.024 then visualInterval = 0.1
		elseif dt > 0.017 then visualInterval = 0.066
		else visualInterval = 0.05 end
		visualsAcc += dt
		if visualsAcc < visualInterval then return end
		visualsAcc = 0

		local vp = cam.ViewportSize
		local cx, cy = vp.X * 0.5, vp.Y * 0.5
		local radius = (fovRadius and fovRadius.value) or 120
		local showCircle = fovCircle and fovCircle.value == true
		if fovOutline then
			if fovOutline.Visible ~= showCircle then fovOutline.Visible = showCircle end
			if showCircle then
				fovOutline.Position = Vector2.new(cx, cy)
				if fovOutline.Radius ~= radius then fovOutline.Radius = radius end
				local col = hexColor(fovCircle)
				if fovOutline.Color ~= col then fovOutline.Color = col end
			end
		end
		if fovFillC then
			local showFill = showCircle and fovFilled and fovFilled.value == true
			if fovFillC.Visible ~= showFill then fovFillC.Visible = showFill end
			if showFill then
				local op = (fovOpacity and fovOpacity.value) or 50
				fovFillC.Position = Vector2.new(cx, cy)
				if fovFillC.Radius ~= radius then fovFillC.Radius = radius end
				local col = hexColor(fovFilled)
				if fovFillC.Color ~= col then fovFillC.Color = col end
				local tr = 1 - math.clamp(op, 0, 100) / 100
				if fovFillC.Transparency ~= tr then fovFillC.Transparency = tr end
			end
		end
		if snapLine then
			local show = (snaplines and snaplines.value == true) and aimTargetPos ~= nil
			if snapLine.Visible ~= show then snapLine.Visible = show end
			if show then
				local sp = cam:WorldToViewportPoint(aimTargetPos)
				snapLine.From = Vector2.new(cx, vp.Y)
				snapLine.To = Vector2.new(sp.X, sp.Y)
				local col = hexColor(snaplines)
				if snapLine.Color ~= col then snapLine.Color = col end
			end
		end

		local master = espMaster and espMaster.value == true
		if master then
			renderEsp(cam)
			espShown = true
		elseif espShown then
			for _, s in pairs(espBoxes) do hideEsp(s) end
			espShown = false
		end
		local teamFilter = espTeam and espTeam.value == true
		renderChams(cam, teamFilter)
		renderSkeleton(cam, teamFilter)
	end)

	local origUnload = window.Unload
	window.Unload = function(self, ...)
		local r = origUnload(self, ...)
		teardown()
		return r
	end

	print("[javen.tew] adapter ready: skeet menu wired -> aim, esp, no recoil, no spread, chams, skeleton, fullbright, weapon mods")
end)()

