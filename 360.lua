-- 360° 视频交互控制脚本
-- 按 F1 开启/关闭 360 模式
-- 360 模式下按任意键切换自由视角（鼠标移动直接转视角）

local yaw = 0
local pitch = 0
local h_fov = 110
local v_fov = 70
local enabled = false
local free_look = false
local last_mx, last_my = 0, 0
local sensitivity = 0.05  -- 灵敏度，越小转得越慢

local function update_filter()
    if not enabled then return end
    local filter = string.format(
        "lavfi=[v360=equirect:flat:yaw=%f:pitch=%f:h_fov=%f:v_fov=%f]",
        yaw, pitch, h_fov, v_fov
    )
    mp.set_property("vf", filter)
end

local function clamp(val, min, max)
    if val < min then return min end
    if val > max then return max end
    return val
end

local function on_mouse_move(_, pos)
    if not enabled or not free_look then return end
    if not pos then return end

    local mx, my = pos.x, pos.y
    if last_mx == 0 and last_my == 0 then
        last_mx, last_my = mx, my
        return
    end

    local dx = mx - last_mx
    local dy = my - last_my
    last_mx, last_my = mx, my

    yaw   = yaw - dx * sensitivity
    pitch = clamp(pitch + dy * sensitivity, -90, 90)

    -- 保持 yaw 在 -180 到 180
    if yaw > 180 then yaw = yaw - 360 end
    if yaw < -180 then yaw = yaw + 360 end

    update_filter()
end

-- 开关 360 模式
local function toggle_360()
    enabled = not enabled
    if enabled then
        mp.osd_message("360 模式: 开启 (方向键/鼠标控制视角)", 2)
        update_filter()
        mp.observe_property("mouse-pos", "native", on_mouse_move)
    else
        mp.osd_message("360 模式: 关闭", 2)
        free_look = false
        mp.unobserve_property(on_mouse_move)
        mp.set_property("vf", "")
    end
end

-- 开关自由视角
local function toggle_free_look()
    if not enabled then return end
    free_look = not free_look
    last_mx, last_my = 0, 0
    if free_look then
        mp.osd_message("自由视角: 开启", 1)
    else
        mp.osd_message("自由视角: 关闭", 1)
    end
end

-- 方向键控制
local function look_left()
    if not enabled then return end
    yaw = yaw + 5
    update_filter()
end
local function look_right()
    if not enabled then return end
    yaw = yaw - 5
    update_filter()
end
local function look_up()
    if not enabled then return end
    pitch = clamp(pitch + 5, -90, 90)
    update_filter()
end
local function look_down()
    if not enabled then return end
    pitch = clamp(pitch - 5, -90, 90)
    update_filter()
end

-- 滚轮缩放 FOV
local function zoom_in()
    if not enabled then return end
    h_fov = clamp(h_fov - 5, 40, 160)
    v_fov = clamp(v_fov - 3, 30, 120)
    mp.osd_message(string.format("FOV: %d°", h_fov), 1)
    update_filter()
end
local function zoom_out()
    if not enabled then return end
    h_fov = clamp(h_fov + 5, 40, 160)
    v_fov = clamp(v_fov + 3, 30, 120)
    mp.osd_message(string.format("FOV: %d°", h_fov), 1)
    update_filter()
end

-- 快捷键绑定
mp.add_key_binding("F1",    "toggle-360",       toggle_360)
mp.add_key_binding("F2",    "toggle-free-look", toggle_free_look)
mp.add_key_binding("LEFT",  "360-look-left",    look_left,  {repeatable=true})
mp.add_key_binding("RIGHT", "360-look-right",   look_right, {repeatable=true})
mp.add_key_binding("UP",    "360-look-up",      look_up,    {repeatable=true})
mp.add_key_binding("DOWN",  "360-look-down",    look_down,  {repeatable=true})
mp.add_key_binding("WHEEL_UP",   "360-zoom-in",  zoom_in)
mp.add_key_binding("WHEEL_DOWN", "360-zoom-out", zoom_out)
