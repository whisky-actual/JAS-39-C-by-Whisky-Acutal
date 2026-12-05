dofile(LockOn_Options.script_path .. "MFCD/MFCDs_defs.lua")

local page_root = create_page_root()

local MAT_DARK_GREY = MakeMaterial(nil, {60, 60, 60, 255})
local MAT_BLACK     = MakeMaterial(nil, {0, 0, 0, 240})

---------------------------------------------------------
-- 1. Base Black Background (Renders when JF39_MFCD = 0)
---------------------------------------------------------
local lower_bg_black           = CreateElement "ceMeshPoly"
lower_bg_black.name            = "lower_section_bg_black"
lower_bg_black.material        = MAT_BLACK
lower_bg_black.primitivetype   = "triangles"
lower_bg_black.init_pos        = {0, -0.12, 0}
lower_bg_black.vertices        = {
    {-1.0,  0.55},
    { 1.0,  0.55},
    { 1.0, -0.35},
    {-1.0, -0.35}
}
lower_bg_black.indices         = DEF_BOX_INDICES
lower_bg_black.isdraw          = true
lower_bg_black.isvisible       = true
lower_bg_black.parent_element  = "LOWER_BASE"
lower_bg_black.level           = MFCD_DEFAULT_LEVEL - 1
lower_bg_black.h_clip_relation = h_clip_relations.REWRITE_LEVEL
lower_bg_black.use_mipfilter   = true
lower_bg_black.additive_alpha  = true
lower_bg_black.collimated      = false
AddElementObject2(lower_bg_black)

---------------------------------------------------------
-- 2. Grey Background (Renders ONLY when JF39_MFCD = 1)
---------------------------------------------------------
local lower_bg_grey            = CreateElement "ceMeshPoly"
lower_bg_grey.name             = "lower_section_bg_grey"
lower_bg_grey.material         = MAT_DARK_GREY
lower_bg_grey.primitivetype    = "triangles"
lower_bg_grey.init_pos        = {0, -0.12, 0}
lower_bg_grey.vertices        = {
    {-1.0,  0.55},
    { 1.0,  0.55},
    { 1.0, -0.45},
    {-1.0, -0.45}
}
lower_bg_grey.indices         = DEF_BOX_INDICES
lower_bg_grey.isdraw          = true
lower_bg_grey.isvisible       = true
lower_bg_grey.use_mipfilter   = false
lower_bg_grey.additive_alpha  = false
lower_bg_grey.element_params  = {"JF39_MFCD"}
-- "parameter_in_range", <param_index>, <min_val>, <max_val>
lower_bg_grey.controllers     = {{"parameter_in_range", 0, 0.9, 1.1}}
lower_bg_grey.parent_element  = "LOWER_BASE"
lower_bg_grey.level           = MFCD_DEFAULT_LEVEL - 1
lower_bg_grey.h_clip_relation = h_clip_relations.REWRITE_LEVEL
lower_bg_grey.collimated      = false
AddElementObject2(lower_bg_grey)

local bias_x  =  0.08
local bias_x2 =  bias_x + 0.08
local bias_y  = -0.04
local bias_y2 =  0.04

-- 内容部分
local textsDown = {
-- Title
    {
        init_pos = {-927.833/1000, 351.333/1000}, alignment = "LeftCenter", stringdefs = MFCD_STRINGDEFS_DEF_X09,
        value = "WPN",
        ctrls = {{"sms_agdata_wpn"}},
    },
    {
        init_pos = {-415.666/1000, 351.333/1000}, alignment = "LeftCenter", stringdefs = MFCD_STRINGDEFS_DEF_X09,
        value = "STA",
        ctrls = {{"sms_agdata_sta"}},
    },
    
-- Row 2
    {
        init_pos = {-927.833/1000 + bias_x, 208.333/1000 + bias_y + bias_y2}, alignment = "LeftTop", stringdefs = MFCD_STRINGDEFS_DEF_X09,
        value = "MODE",
        ctrls = {{"sms_agdata_mode"}},
    },
    {
        init_pos = {-415.666/1000 + bias_x, 208.333/1000 + bias_y + bias_y2}, alignment = "LeftTop", stringdefs = MFCD_STRINGDEFS_DEF_X09,
        value = "FUZE",
        ctrls = {{"sms_agdata_fuze"}},
    },
-- Row 3
    {
        init_pos = {-927.833/1000 + bias_x, 65.333/1000 + bias_y + bias_y2}, alignment = "LeftTop", stringdefs = MFCD_STRINGDEFS_DEF_X09,
        value = "QTY",
        ctrls = {{"sms_agdata_qty"}},
    },
    {
        init_pos = {-415.666/1000 + bias_x, 65.333/1000 + bias_y + bias_y2}, alignment = "LeftTop", stringdefs = MFCD_STRINGDEFS_DEF_X09,
        value = "INTV",
        ctrls = {{"sms_agdata_intv"}},
    },
-- Row 4
    {
        init_pos = {-927.833/1000 + bias_x, -74.667/1000 + bias_y + bias_y2}, alignment = "LeftTop", stringdefs = MFCD_STRINGDEFS_DEF_X09,
        value = "BRK",
        ctrls = {{"sms_agdata_brkalt"}},
    },
-- Row 5
    {
        init_pos = {-927.833/1000 + bias_x, -214.667/1000 + bias_y + bias_y2}, alignment = "LeftTop", stringdefs = MFCD_STRINGDEFS_DEF_X09,
        value = "CODE",
        ctrls = {{"sms_agdata_code"}},
    },
    
-- TGT
    {
        init_pos = {195.334/1000 + bias_x,  208.333/1000  + bias_y + bias_y2}, alignment = "LeftTop", stringdefs = MFCD_STRINGDEFS_DEF_X09,
        value = "TGT COORD",
        ctrls = {{"sms_agdata_tgt_rng"}},
    },
    {
        init_pos = {195.334/1000 + bias_x2, 65.333/1000   + bias_y + bias_y2}, alignment = "LeftTop", stringdefs = MFCD_STRINGDEFS_DEF_X09,
        value = "    LAT",
        ctrls = {{"sms_agdata_tgt_lat"}},
    },
    {
        init_pos = {195.334/1000 + bias_x2, -74.667/1000  + bias_y + bias_y2}, alignment = "LeftTop", stringdefs = MFCD_STRINGDEFS_DEF_X09,
        value = "    LON",
        ctrls = {{"sms_agdata_tgt_lon"}},
    },
    {
        init_pos = {195.334/1000 + bias_x2, -214.667/1000 + bias_y + bias_y2}, alignment = "LeftTop", stringdefs = MFCD_STRINGDEFS_DEF_X09,
        value = "    ALT",
        ctrls = {{"sms_agdata_tgt_alt"}},
    },
}


for i=1, #(textsDown) do
    text_strpoly                 = CreateElement "ceStringPoly"
    text_strpoly.material        = MFCD_FONT_DEF
    text_strpoly.stringdefs      = MFCD_STRINGDEFS_DEF_X075
    text_strpoly.init_pos        = textsDown[i].init_pos or {0.0, 0.0, 0.0}
    text_strpoly.alignment       = "CenterCenter"
    
    if textsDown[i].stringdefs then
        text_strpoly.stringdefs = textsDown[i].stringdefs
    end   
    if textsDown[i].alignment then
        text_strpoly.alignment = textsDown[i].alignment
    end    
    if textsDown[i].formats then
        text_strpoly.formats = textsDown[i].formats
    end
    if textsDown[i].params then
        text_strpoly.element_params = textsDown[i].params
    end
    if textsDown[i].ctrls then
        text_strpoly.controllers = textsDown[i].ctrls
    end
    if textsDown[i].value then
        text_strpoly.value = textsDown[i].value
    end
    AddToLOWER(text_strpoly)
    text_strpoly = nil
end

local foreground_osb_txt = {
    {
        value = "D2",
        init_pos = {MFCD_FONT_UD2_X, MFCD_FONT_D_Y - LOW_CY},
        ctrls = {{"check_display"}, {"DOWN_osb_d2_txt"}},
    },
    {
        value = "SOI",
        init_pos = {MFCD_FONT_UD3_X, MFCD_FONT_D_Y - LOW_CY},
        ctrls = {{"check_display"}, {"BASE_isSOI"}},
    },
    {
        value = "D4",
        init_pos = {MFCD_FONT_UD4_X, MFCD_FONT_D_Y - LOW_CY},
        ctrls = {{"check_display"}, {"DOWN_osb_d4_txt"}},
    },
}

for i=1, #(foreground_osb_txt) do
    local foreground_osb = CreateElement "ceStringPoly"
    foreground_osb.material       = MFCD_FONT_DEF
    foreground_osb.stringdefs     = MFCD_STRINGDEFS_DEF_X08
    foreground_osb.init_pos       = foreground_osb_txt[i].init_pos
    foreground_osb.alignment      = "CenterCenter"
    foreground_osb.value          = foreground_osb_txt[i].value
    foreground_osb.controllers    = foreground_osb_txt[i].ctrls
    AddToLOWER(foreground_osb)
end
----------------------------------------------------------------------------------------
--                    File by whisky.actual@gmail.com - v.1.6.0                       --
----------------------------------------------------------------------------------------