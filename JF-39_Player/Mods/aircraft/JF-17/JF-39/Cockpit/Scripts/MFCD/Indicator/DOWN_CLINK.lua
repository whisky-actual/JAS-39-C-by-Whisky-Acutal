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
AddToLOWER(lower_bg_black)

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
AddToLOWER(lower_bg_grey)

local MFCD_TEX_IND1 = "mfcd_tex_ind1"

local TEX_SIZE_X = 2048
local TEX_SIZE_Y = 2048

local __USE_SVG_FONT__ = false

---- 贴图部分
local texs =
{
    {-- 飞机造型
        cx = 0, cy = 190/1000, hw = 1293.333/2000, hh = 346.667/2000, ulx = 598, uly = 1802, w = 776, h = 208,
        ctrls = {{"sms_state_draw"}},
    },
}

local tex_poly
for i=1, #(texs) do
    tex_poly            = CreateElement "ceTexPoly"
    tex_poly.material   = MFCD_TEX_IND1
    tex_poly.tex_coords = MFCD_tex_coord(texs[i].ulx, texs[i].uly, texs[i].w, texs[i].h, TEX_SIZE_X, TEX_SIZE_Y)
    tex_poly.init_pos   = {texs[i].cx, texs[i].cy, 0}
    tex_poly.vertices   = {{ texs[i].hw, texs[i].hh},
                           { texs[i].hw,-texs[i].hh},
                           {-texs[i].hw,-texs[i].hh},
                           {-texs[i].hw, texs[i].hh} }
    tex_poly.indices    = DEF_BOX_INDICES

    if texs[i].params then
        tex_poly.element_params = texs[i].params
    end
    if texs[i].ctrls then
        tex_poly.controllers    = texs[i].ctrls
    end

    AddToLOWER(tex_poly)
    tex_poly = nil
end


---- 文字部分
local texts = {

    {-- STATE Label
        value = "SMS OFF", init_pos={0, MFCD_FONT_LR7_Y}, alignment = "CenterBottom",
        strdef = MFCD_STRINGDEFS_DEF_X15, ctrls = {{"sms_state_label"}},
    },

    -- OSB
    --[[{
        value = "EPI1", init_pos = {MFCD_FONT_R_HORI_X, MFCD_FONT_LR6_Y}, alignment = "RightCenter",
        ctrls = {{"sms_state_draw"}},
    },
    {
        value = "EPI2", init_pos = {MFCD_FONT_R_HORI_X, MFCD_FONT_LR7_Y}, alignment = "RightCenter",
        ctrls = {{"sms_state_draw"}},
    },]]
    {
        value = "RTN",  init_pos = {MFCD_FONT_R_HORI_X, MFCD_FONT_LR8_Y}, alignment = "RightCenter",
        ctrls = {{"sms_state_draw"}},
    },
    --[[{
        value = "NORM", init_pos = {MFCD_FONT_L_HORI_X, MFCD_FONT_LR6_Y}, alignment = "LeftCenter",
        ctrls = {{"sms_state_draw"}},
    },
    {
        value = "SET",  init_pos = {MFCD_FONT_L_HORI_X, MFCD_FONT_LR8_Y}, alignment = "LeftCenter",
        ctrls = {{"sms_state_draw"}},
    },]]
    
    {-- 机炮剩余数量
        value = "180", init_pos = {0.0, 186.667/1000}, ctrls = {{"sms_gun_rounds"}},
    },
}

for i=1, #(texts) do
    text_strpoly               = CreateElement "ceStringPoly"
    text_strpoly.material      = MFCD_FONT_DEF
    text_strpoly.stringdefs    = MFCD_STRINGDEFS_DEF_X08
    text_strpoly.init_pos      = texts[i].init_pos or {0.0, 0.0, 0.0}
    text_strpoly.alignment     = "CenterCenter"
    
    if texts[i].strdef then
        text_strpoly.stringdefs     = texts[i].strdef
    end  
    if texts[i].alignment then
        text_strpoly.alignment      = texts[i].alignment
    end    
    if texts[i].formats then
        text_strpoly.formats        = texts[i].formats
    end
    if texts[i].params then
        text_strpoly.element_params = texts[i].params
    end
    if texts[i].ctrls then
        text_strpoly.controllers    = texts[i].ctrls
    end
    if texts[i].value then
        text_strpoly.value          = texts[i].value
    end
    AddToLOWER(text_strpoly)
    text_strpoly = nil
end


-- 各挂架的挂载信息
local pilon_pos = 
{
    {cx= -686.667/1000, cy = 173.333/1000 --[[1.5*0.40/2.5 - 0.0]],}, -- 0.0
    {cx= -476.667/1000, cy = 36.667/1000 --[[1.5*0.40/2.5 - 0.25]],}, -- 0.15
    {cx= -240/1000,     cy = 30/1000 --[[1.5*0.40/2.5 - 0.25]],}, -- 0.20
    {cx=  0.0,          cy = 0.0 --[[1.5*0.40/2.5 - 0.25]],},
    {cx=  240/1000,     cy = 30/1000 --[[1.5*0.40/2.5 - 0.25]],},
    {cx=  476.667/1000, cy = 36.667/1000 --[[1.5*0.40/2.5 - 0.25]],},
    {cx=  686.667/1000, cy = 173.333/1000 --[[1.5*0.40/2.5 - 0.0]],},
}

local pilon_bias =
{
    {cy = -(173.333-110)/1000},
    {cy = -(56.667+36.667)/1000},
    {cy = -(56.667+30)/1000},
    
    {cy = -(56.667)/1000},
    
    {cy = -(56.667+30)/1000},
    {cy = -(56.667+36.667)/1000},
    {cy = -(173.333-110)/1000},
}

for i=1,7 do
    local sym_scale = 0.7
    local tex_poly      = CreateElement "ceTexPoly"
    tex_poly.name       = "sms_down_pilon" .. tostring(i)
    tex_poly.material   = MFCD_TEX_IND1
    tex_poly.init_pos   = {pilon_pos[i].cx, pilon_pos[i].cy, 0}
    tex_poly.vertices   = {{ 173.333/2000, 173.333/2000},
                           { 173.333/2000,-173.333/2000},
                           {-173.333/2000,-173.333/2000},
                           {-173.333/2000, 173.333/2000},}
    tex_poly.indices    = DEF_BOX_INDICES
    tex_poly.state_tex_coords = {
                        MFCD_tex_coord(1944, 1944, 104, 104, TEX_SIZE_X, TEX_SIZE_Y),--0 导弹符号
                        MFCD_tex_coord(1840, 1944, 104, 104, TEX_SIZE_X, TEX_SIZE_Y),--1 炸弹符号
                        MFCD_tex_coord(1736, 1944, 104, 104, TEX_SIZE_X, TEX_SIZE_Y),--2 油箱
                        MFCD_tex_coord(1632, 1944, 104, 104, TEX_SIZE_X, TEX_SIZE_Y),--3 吊舱
                        MFCD_tex_coord(1736, 1840, 104, 104, TEX_SIZE_X, TEX_SIZE_Y),--4 火箭弹
                        -- TODO
                        MFCD_tex_coord(1944, 1840, 104, 104, TEX_SIZE_X, TEX_SIZE_Y),--5 2x导弹全
                        MFCD_tex_coord(1528, 1944, 104, 104, TEX_SIZE_X, TEX_SIZE_Y),--6 2x导弹上
                        MFCD_tex_coord(1528, 1840, 104, 104, TEX_SIZE_X, TEX_SIZE_Y),--7 2x导弹下
                        MFCD_tex_coord(1840, 1840, 104, 104, TEX_SIZE_X, TEX_SIZE_Y),--8 2x炸弹全
                        MFCD_tex_coord(1424, 1944, 104, 104, TEX_SIZE_X, TEX_SIZE_Y),--9 2x炸弹上
                        MFCD_tex_coord(1424, 1840, 104, 104, TEX_SIZE_X, TEX_SIZE_Y),--10 2x炸弹下
                    }
    tex_poly.controllers    = {{"sms_pilon_info", i-1}}
    tex_poly.isdraw         = false
    tex_poly.use_mipfilter  = true
    tex_poly.additive_alpha = true
    AddToLOWER(tex_poly)
    tex_poly = nil
    
    -- 挂载名字
    if __USE_SVG_FONT__ then
        stroke_font = "mfcd_wpn_svg_font_def"
        local text_strpoly          = CreateElement "ceStringSLine"
        text_strpoly.material       = stroke_font
        text_strpoly.stringdefs     = MFCD_STRINGDEFS_DEF_X05
        text_strpoly.alignment      = "CenterCenter"
        text_strpoly.init_pos       = {0.0, pilon_bias[i].cy--[[pilon_pos[i].cy - 2*0.04]], 0}
        text_strpoly.parent_element = "sms_down_pilon" .. tostring(i)
        
        text_strpoly.value          = "SD10" -- for test
        text_strpoly.controllers    = {{"sms_payload_name", i-1}}
        text_strpoly.isdraw         = false
        text_strpoly.use_mipfilter  = true
        text_strpoly.additive_alpha = true
        AddToLOWER(text_strpoly)
        text_strpoly = nil

    else
        local text_strpoly          = CreateElement "ceStringPoly"
        text_strpoly.material       = MFCD_WPN_FONT_DEF
        text_strpoly.stringdefs     = MFCD_STRINGDEFS_DEF_X05
        text_strpoly.alignment      = "CenterCenter"
        text_strpoly.init_pos       = {0.0, pilon_bias[i].cy--[[pilon_pos[i].cy - 2*0.04]], 0}
        text_strpoly.parent_element = "sms_down_pilon" .. tostring(i)
        
        text_strpoly.value          = "SD10" -- for test
        text_strpoly.controllers    = {{"sms_payload_name", i-1}}
        text_strpoly.isdraw         = false
        text_strpoly.use_mipfilter  = true
        text_strpoly.additive_alpha = true
        AddToLOWER(text_strpoly)
        text_strpoly = nil
    end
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