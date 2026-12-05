dofile(LockOn_Options.script_path .. "command_defs.lua")
dofile(LockOn_Options.script_path .. "damage_list.lua")
dofile(LockOn_Options.script_path .. "devices.lua")

local gettext = require("i_18n")
_ = gettext.translate

-- debugGUI = true

local UPDATE_TIME_STEP = 0.006
make_default_activity(UPDATE_TIME_STEP)

dtime = 1.0 / 32
need_to_be_closed = false

local dev = GetSelf()
local sensor_data = get_base_data()

local RAD_TO_DEGREE = 57.29577951308233

--[[
-- ============= Show Param Handles List? ================
local SHOW_PARAMS_LIST = true

if SHOW_PARAMS_LIST then
    show_param_handles_list()
end
-- =======================================================
]]

--[[
-- ============= PrintButBetter ================
local lastprint = 0
local function PrintButBetter(input)
    if input ~= lastprint then
        print_message_to_user(input)
    end
    lastprint = input
end
-- =============================================
]]

---------------------------------------------------------------------------------------------
-- Command Listeners
---------------------------------------------------------------------------------------------
dev:listen_command(key_cmds.Gun_OnOff)
dev:listen_command(2142) -- -162 to 162 degrees
dev:listen_command(2143) -- -90 to 110

---------------------------------------------------------------------------------------------
-- Parameter Handles
---------------------------------------------------------------------------------------------
-- JF-39 / JF-17 Avionics & Radios
local JF39_MFCD       = get_param_handle("JF39_MFCD")
local JF39_HUD        = get_param_handle("JF39_HUD")
local JF39_HMD        = get_param_handle("JF39_HMD")
local JF39_AP         = get_param_handle("JF39_AP")
local JF39_LCP        = get_param_handle("JF39_LCP")
local JF17_COM1_FREQ  = get_param_handle("JF17_COM1_FREQ")
local JF17_COM2_FREQ  = get_param_handle("JF17_COM2_FREQ")
local JF17_COM1_CHAN  = get_param_handle("JF17_COM1_CHAN")
local JF17_COM2_CHAN  = get_param_handle("JF17_COM2_CHAN")
local JF17_COM1_VOL   = get_param_handle("JF17_COM1_VOL")
local JF17_COM2_VOL   = get_param_handle("JF17_COM2_VOL")
local JF17_COM1_STAT  = get_param_handle("JF17_COM1_STAT")
local JF17_COM2_STAT  = get_param_handle("JF17_COM2_STAT")
local JF17_DATALINK   = get_param_handle("JF17_DATALINK")
local JF17_RADIO_MODE = get_param_handle("JF17_RADIO_MODE")
local JF17_RADIO_TAKE = get_param_handle("JF17_RADIO_TAKE")
local JF17_RADIO_SQL  = get_param_handle("JF17_RADIO_SQL")

-- HUD Indicator Params
local CURR_IAS   = get_param_handle("CURR_IAS")
local CURR_GS    = get_param_handle("CURR_GS")
local MACH_A     = get_param_handle("MACH_A")
local MACH_B     = get_param_handle("MACH_B")
local PITCH_HUD  = get_param_handle("PITCH_HUD")
local ROLL_HUD   = get_param_handle("ROLL_HUD")
local HEADING_HUD = get_param_handle("HEADING_HUD")

-- HMD View / Heading Params
local JF39_HMD_HORIZONTAL_VIEW = get_param_handle("JF39_HMD_HORIZONTAL_VIEW")
local JF39_HMD_VERTICAL_VIEW   = get_param_handle("JF39_HMD_VERTICAL_VIEW")
local JF39_HMD_HDG             = get_param_handle("JF39_HMD_HDG")

-- Animations / Stick / Engine Params
local Stick_Show_Hide_Toggle = get_param_handle("Stick_Show_Hide_Toggle")
local engine_rpm             = get_param_handle("BASE_SENSOR_LEFT_ENGINE_RPM")

---------------------------------------------------------------------------------------------
-- Constants & State Variables
---------------------------------------------------------------------------------------------
-- AP Disconnect Limits (radians/sec: 5 deg/s pitch, 10 deg/s roll)
local AP_PITCH_RATE_LIMIT = math.rad(5)
local AP_ROLL_RATE_LIMIT  = math.rad(10)

local first_run = true
local button_depress_ap = false
local button_depress_radio_take = false

-- APU Door Animation Settings (preserves 2.0s transition rate from 1/30 step)
local apu_door_val = 0.0
local apu_door_speed = 0.5
local apu_anim_step = 1 / 30

---------------------------------------------------------------------------------------------
-- Frequency to Channel Mapping Table and Function
---------------------------------------------------------------------------------------------
local freq_to_chan_table = {
    [108.00] = "CH001", [108.50] = "CH002", [109.00] = "CH003", [109.50] = "CH004", [110.00] = "CH005", [110.50] = "CH006", [111.00] = "CH007", [111.50] = "CH008",
    [112.00] = "CH009", [112.50] = "CH010", [113.00] = "CH011", [113.50] = "CH012", [114.00] = "CH013", [114.50] = "CH014", [115.00] = "CH015", [115.50] = "CH016",
    [116.00] = "CH017", [116.50] = "CH018", [117.00] = "CH019", [117.50] = "CH020", [118.00] = "CH021", [118.50] = "CH022", [119.00] = "CH023", [119.50] = "CH024",
    [120.00] = "CH025", [120.50] = "CH026", [121.00] = "CH027", [121.50] = "CH028", [122.00] = "CH029", [122.50] = "CH030", [123.00] = "CH031", [123.50] = "CH032",
    [124.00] = "CH033", [124.50] = "CH034", [125.00] = "CH035", [125.50] = "CH036", [126.00] = "CH037", [126.50] = "CH038", [127.00] = "CH039", [127.50] = "CH040",
    [128.00] = "CH041", [128.50] = "CH042", [129.00] = "CH043", [129.50] = "CH044", [130.00] = "CH045", [130.50] = "CH046", [131.00] = "CH047", [131.50] = "CH048",
    [132.00] = "CH049", [132.50] = "CH050", [133.00] = "CH051", [133.50] = "CH052", [134.00] = "CH053", [134.50] = "CH054", [135.00] = "CH055", [135.50] = "CH056",
    [136.00] = "CH057", [136.50] = "CH058", [137.00] = "CH059", [137.50] = "CH060", [138.00] = "CH061", [138.50] = "CH062", [139.00] = "CH063", [139.50] = "CH064",
    [140.00] = "CH065", [140.50] = "CH066", [141.00] = "CH067", [141.50] = "CH068", [142.00] = "CH069", [142.50] = "CH070", [143.00] = "CH071", [143.50] = "CH072",
    [144.00] = "CH073", [144.50] = "CH074", [145.00] = "CH075", [145.50] = "CH076", [146.00] = "CH077", [146.50] = "CH078", [147.00] = "CH079", [147.50] = "CH080",
    [148.00] = "CH081", [148.50] = "CH082", [149.00] = "CH083", [149.50] = "CH084", [150.00] = "CH085", [150.50] = "CH086", [151.00] = "CH087", [151.50] = "CH088",
    [152.00] = "CH089", [152.50] = "CH090", [153.00] = "CH091", [153.50] = "CH092", [154.00] = "CH093", [154.50] = "CH094", [155.00] = "CH095", [155.50] = "CH096",
    [156.00] = "CH097", [156.50] = "CH098", [157.00] = "CH099", [157.50] = "CH100", [225.00] = "CH101", [226.00] = "CH102", [227.00] = "CH103", [228.00] = "CH104",
    [229.00] = "CH105", [230.00] = "CH106", [231.00] = "CH107", [232.00] = "CH108", [233.00] = "CH109", [234.00] = "CH110", [235.00] = "CH111", [236.00] = "CH112",
    [237.00] = "CH113", [238.00] = "CH114", [239.00] = "CH115", [240.00] = "CH116", [241.00] = "CH117", [242.00] = "CH118", [243.00] = "CH119", [244.00] = "CH120",
    [245.00] = "CH121", [246.00] = "CH122", [247.00] = "CH123", [248.00] = "CH124", [249.00] = "CH125", [250.00] = "CH126", [251.00] = "CH127", [252.00] = "CH128",
    [253.00] = "CH129", [254.00] = "CH130", [255.00] = "CH131", [256.00] = "CH132", [257.00] = "CH133", [258.00] = "CH134", [259.00] = "CH135", [260.00] = "CH136",
    [261.00] = "CH137", [262.00] = "CH138", [263.00] = "CH139", [264.00] = "CH140", [265.00] = "CH141", [266.00] = "CH142", [267.00] = "CH143", [268.00] = "CH144",
    [269.00] = "CH145", [270.00] = "CH146", [271.00] = "CH147", [272.00] = "CH148", [273.00] = "CH149", [274.00] = "CH150", [275.00] = "CH151", [276.00] = "CH152",
    [277.00] = "CH153", [278.00] = "CH154", [279.00] = "CH155", [280.00] = "CH156", [281.00] = "CH157", [282.00] = "CH158", [283.00] = "CH159", [284.00] = "CH160",
    [285.00] = "CH161", [286.00] = "CH162", [287.00] = "CH163", [288.00] = "CH164", [289.00] = "CH165", [290.00] = "CH166", [291.00] = "CH167", [292.00] = "CH168",
    [293.00] = "CH169", [294.00] = "CH170", [295.00] = "CH171", [296.00] = "CH172", [297.00] = "CH173", [298.00] = "CH174", [299.00] = "CH175", [300.00] = "CH176",
    [301.00] = "CH177", [302.00] = "CH178", [303.00] = "CH179", [304.00] = "CH180", [305.00] = "CH181", [306.00] = "CH182", [307.00] = "CH183", [308.00] = "CH184",
    [309.00] = "CH185", [310.00] = "CH186", [311.00] = "CH187", [312.00] = "CH188", [313.00] = "CH189", [314.00] = "CH190", [315.00] = "CH191", [316.00] = "CH192",
    [317.00] = "CH193", [318.00] = "CH194", [319.00] = "CH195", [320.00] = "CH196", [321.00] = "CH197", [322.00] = "CH198", [422.75] = "CH199", [432.75] = "CH200"
}

local function update_com_channels()
    local freq1 = tonumber(string.format("%.2f", JF17_COM1_FREQ:get() or 0))
    local chan1 = freq_to_chan_table[freq1] or "CH000"
    JF17_COM1_CHAN:set(chan1)

    local freq2 = tonumber(string.format("%.2f", JF17_COM2_FREQ:get() or 0))
    local chan2 = freq_to_chan_table[freq2] or "CH000"
    JF17_COM2_CHAN:set(chan2)
end

---------------------------------------------------------------------------------------------
-- COM Power/Status Logic Function
---------------------------------------------------------------------------------------------
local function update_com_status()
    local stat1 = get_cockpit_draw_argument_value(272)
    if stat1 == 1 then
        JF17_COM1_STAT:set('ON')
    else
        JF17_COM1_STAT:set('OFF')
    end

    local stat2 = get_cockpit_draw_argument_value(273)
    if stat2 == 1 then
        JF17_COM2_STAT:set('ON')
    else
        JF17_COM2_STAT:set('OFF')
    end
end

---------------------------------------------------------------------------------------------
-- Radio Mode Logic Function (Arg 547)
---------------------------------------------------------------------------------------------
local function update_radio_mode()
    local mode_val = get_cockpit_draw_argument_value(547)

    if math.abs(mode_val - 0.0) < 0.005 then
        JF17_RADIO_MODE:set('OFF')
    elseif math.abs(mode_val - 0.20) < 0.005 then
        JF17_RADIO_MODE:set('TR')
    elseif math.abs(mode_val - 0.40) < 0.005 then
        JF17_RADIO_MODE:set('TR+G')
    elseif math.abs(mode_val - 0.60) < 0.005 then
        JF17_RADIO_MODE:set('ADF')
    elseif math.abs(mode_val - 0.80) < 0.005 then
        JF17_RADIO_MODE:set('GD')
    elseif math.abs(mode_val - 1.0) < 0.005 then
        JF17_RADIO_MODE:set('SET')
    else
        JF17_RADIO_MODE:set('OFF')
    end
end

---------------------------------------------------------------------------------------------
-- AP Automatic Disconnect Function
---------------------------------------------------------------------------------------------
local function check_ap_disconnect()
    if JF39_AP:get() < 0.5 then
        return
    end

    local pitch_rate = sensor_data:getRateOfPitch()
    local roll_rate  = sensor_data:getRateOfRoll()

    if math.abs(pitch_rate) > AP_PITCH_RATE_LIMIT then
        JF39_AP:set(0)
        return
    end

    if math.abs(roll_rate) > AP_ROLL_RATE_LIMIT then
        JF39_AP:set(0)
        return
    end
end

---------------------------------------------------------------------------------------------
-- HUD & Animations Helper Functions
---------------------------------------------------------------------------------------------
local function update_hud_params()
    PITCH_HUD:set(sensor_data.getPitch())
    ROLL_HUD:set(sensor_data.getRoll())
    HEADING_HUD:set((360 - sensor_data.getHeading() * RAD_TO_DEGREE) % 360)

    local hud_ias = sensor_data.getIndicatedAirSpeed() * 1.94384449 -- m/s to kts
    local self_vel_l, self_vel_v, self_vel_h = sensor_data.getSelfAirspeed()
    local hud_gs = math.sqrt(self_vel_h^2 + self_vel_l^2) * 1.94384449

    if hud_ias < 50 then
        CURR_IAS:set(hud_gs)
    else
        CURR_IAS:set(hud_ias)
    end

    CURR_GS:set(hud_gs)

    local raw_mach = sensor_data.getMachNumber()
    local hud_mach = raw_mach
    if hud_mach < 0.995 then
        hud_mach = hud_mach * 100
    end

    MACH_A:set(raw_mach)
    MACH_B:set(hud_mach)
end

local function update_animations()
    -- AAR Animations
    set_aircraft_draw_argument_value(22, get_aircraft_draw_argument_value(419))
    set_aircraft_draw_argument_value(88, get_cockpit_draw_argument_value(948))

    -- Check Weight-on-Wheels (Strut Compression: Arg 1 = Nose, 4 = Left, 6 = Right)
    local nose_gear_wow  = get_aircraft_draw_argument_value(1)
    local left_gear_wow  = get_aircraft_draw_argument_value(4)
    local right_gear_wow = get_aircraft_draw_argument_value(6)
    local is_on_ground   = (nose_gear_wow > 0 or left_gear_wow > 0 or right_gear_wow > 0)

    -- Check Engine Status (> 1% RPM param or fallback draw arg 151)
    local current_rpm = engine_rpm:get() or get_aircraft_draw_argument_value(151)
    local is_engine_running = (current_rpm > 0.01)

    -- Target state: 1.0 (Open) only if ON THE GROUND and ENGINE IS RUNNING
    local target_apu_state = 0.0
    if is_on_ground and is_engine_running then
        target_apu_state = 1.0
    end

    -- Smoothly interpolate towards target state
    local delta = apu_door_speed * apu_anim_step
    if apu_door_val < target_apu_state then
        apu_door_val = math.min(target_apu_state, apu_door_val + delta)
    elseif apu_door_val > target_apu_state then
        apu_door_val = math.max(target_apu_state, apu_door_val - delta)
    end

    set_aircraft_draw_argument_value(910, apu_door_val)
end

---------------------------------------------------------------------------------------------
-- Initialization & Command Handlers
---------------------------------------------------------------------------------------------
function post_initialize()
    JF39_HMD_HORIZONTAL_VIEW:set(0)
    JF39_HMD_VERTICAL_VIEW:set(0)
    JF39_HMD_HDG:set(0)
end

function SetCommand(command, value)
    if command == key_cmds.Gun_OnOff then
        if Stick_Show_Hide_Toggle:get() == 1 then
            Stick_Show_Hide_Toggle:set(0)
        else
            Stick_Show_Hide_Toggle:set(1)
        end
    elseif command == 2142 then
        -- Update horizontal view param
        if JF39_HMD_VERTICAL_VIEW:get() < 25 then
            JF39_HMD_HORIZONTAL_VIEW:set(math.abs(value))
        else
            JF39_HMD_HORIZONTAL_VIEW:set(30)
        end

        -- Get base heading in degrees
        local base_heading_deg = (360 - (sensor_data.getHeading() * RAD_TO_DEGREE))

        -- Combine base heading with horizontal view value
        local combined_heading = base_heading_deg - value

        -- Normalize combined heading between 0-360 degrees
        if combined_heading < 0 then
            combined_heading = combined_heading + 360
        elseif combined_heading >= 360 then
            combined_heading = combined_heading - 360
        end

        -- Update the JF39_HMD_HDG param
        JF39_HMD_HDG:set(math.abs(combined_heading))
    elseif command == 2143 then
        -- Update vertical view param
        if JF39_HMD_HORIZONTAL_VIEW:get() < 45 then
            JF39_HMD_VERTICAL_VIEW:set(value * 2)
        else
            JF39_HMD_VERTICAL_VIEW:set(value)
        end
    end
end

---------------------------------------------------------------------------------------------
-- Main Frame Update Loop
---------------------------------------------------------------------------------------------
function update()
    if first_run then
        JF39_MFCD:set(0)
        JF39_HUD:set(0)
        JF39_AP:set(0)
        JF17_COM1_CHAN:set("CH000")
        JF17_COM2_CHAN:set("CH000")
        JF17_COM1_VOL:set(0)
        JF17_COM2_VOL:set(0)
        JF17_COM1_STAT:set('OFF')
        JF17_COM2_STAT:set('OFF')
        JF17_RADIO_MODE:set('OFF')
        JF17_RADIO_TAKE:set('UFC')
        JF17_RADIO_SQL:set('OFF')
        first_run = false
    end

    -- MFCD Display Toggle (Arg 907 Switch + Arg 904 Battery)
    local switch_val = get_cockpit_draw_argument_value(907)
    local battery_val = get_cockpit_draw_argument_value(904)
    if switch_val > 0.5 and battery_val > 0.5 then
        JF39_MFCD:set(1)
    else
        JF39_MFCD:set(0)
    end

    -- HUD Display Toggle (Arg 729 Brightness Switch + Arg 904 Battery)
    local hud_switch_val = get_cockpit_draw_argument_value(729)
    local hud_battery_val = get_cockpit_draw_argument_value(904)
    if hud_switch_val > 0.01 and hud_battery_val > 0.5 then
        JF39_HUD:set(1)
    else
        JF39_HUD:set(0)
    end

    -- HMD Display Toggle (Arg 915 Switch + Arg 904 Battery)
    local hmd_switch_val = get_cockpit_draw_argument_value(915)
    local hmd_battery_val = get_cockpit_draw_argument_value(904)
    if hmd_switch_val > 0.5 and hmd_battery_val > 0.5 then
        JF39_HMD:set(1)
    else
        JF39_HMD:set(0)
    end

    -- LCP Power/Lighting Logic (Arg 547 Knob Pos + Arg 904 Battery)
    local lcp_switch_val = get_cockpit_draw_argument_value(547)
    local lcp_battery_val = get_cockpit_draw_argument_value(904)
    if lcp_switch_val > 0.01 and lcp_battery_val > 0.5 then
        JF39_LCP:set(1)
    else
        JF39_LCP:set(0)
    end

    -- AP Momentary Toggle Button (Arg 719)
    if get_cockpit_draw_argument_value(719) > 0.0 then
        button_depress_ap = true
    else
        if button_depress_ap then
            JF39_AP:set(1 - JF39_AP:get())
        end
        button_depress_ap = false
    end

    -- Radio Take Control Toggle (Arg 548)
    if get_cockpit_draw_argument_value(548) > 0.0 then
        button_depress_radio_take = true
    else
        if button_depress_radio_take then
            if JF17_RADIO_TAKE:get() == 'LCP' then
                JF17_RADIO_TAKE:set('UFC')
            else
                JF17_RADIO_TAKE:set('LCP')
            end
        end
        button_depress_radio_take = false
    end

    -- Radio Squelch (SQL) 3-Position Switch Logic (Arg 546: 0 = ON, 1 = OFF)
    local sql_val = get_cockpit_draw_argument_value(546)
    if sql_val > 0.5 then
        JF17_RADIO_SQL:set('OFF')
    else
        JF17_RADIO_SQL:set('ON')
    end

    -- COM Channels & Volume Monitoring (Arg 934 for COM1, Arg 938 for COM2)
    update_com_channels()
    JF17_COM1_VOL:set(get_cockpit_draw_argument_value(934) * 100)
    JF17_COM2_VOL:set(get_cockpit_draw_argument_value(938) * 100)

    -- Radio Mode & COM Power Tracking
    update_com_status()
    update_radio_mode()

    -- Autopilot Limit Monitoring
    check_ap_disconnect()

    -- Datalink Frequency Tracking Logic
    local freq2_val = JF17_COM2_FREQ:get()
    if freq2_val and math.abs(freq2_val - 422.75) < 0.001 then
        JF17_DATALINK:set('ON')
    else
        JF17_DATALINK:set('OFF')
    end

    -- HUD, HMD, and Aircraft Animations
    update_hud_params()
    update_animations()
end

mc_type  = 0
mc_time  = 2.0
mc_scale = 1.0
mc_pnt   = {-3.00, 0.00, 0.00}
mc_ang   = {0.00, 0.00, -180.00}
mc_dm    = 0.005

----------------------------------------------------------------------------------------
--                    File by whisky.actual@gmail.com - v.1.6.0                       --
----------------------------------------------------------------------------------------