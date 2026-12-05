
local ld10_name  = 'MAR-1 High Speed Anti-Radiation Missile'
local ld10_model = 'jf39_mar-1'
local ld10_mass  = 199.0
local pylon_mass = 90.0
local pylon_dual_mass = 160.0

local LD_10_warhead =
{
    mass                 = 20,
    caliber              = 203,
    expl_mass            = 20,
    piercing_mass        = 8.0,
    obj_factors          = { 2.0, 1.0 },
    other_factors        = { 1.0, 1.0, 1.0 },
    concrete_factors     = { 1.0, 1.0, 1.0 },
    concrete_obj_factor  = 1.0,
    cumulative_factor    = 2.0,
    cumulative_thickness = 0.0,
}

local use_agm88_scheme_sead = true

LD_10_ARM = {
    category          = CAT_MISSILES,
    name              = ld10_name,
    model             = ld10_model,
    user_name         = _(ld10_name),
    display_name      = _(ld10_name),
    display_name_short = ld10_name,
    wsTypeOfWeapon    = {4,4,8,WSTYPE_PLACEHOLDER},
    mass              = ld10_mass,

    Escort            = 0,
    Head_Type         = 3,
    sigma             = {10, 10, 10},
    M                 = ld10_mass,
    H_max             = 25000.0,
    H_min             = -1.0,
    Diam              = 203.0,
    Cx_pil            = 2.2,
    D_max             = 80000.0,
    D_min             = 2000.0,
    Head_Form         = 1,
    Life_Time         = 400.0,
    Nr_max            = 25,
    v_min             = 170.0,
    v_mid             = 400.0,
    Mach_max          = 4.0,
    t_b               = 0.0,
    t_acc             = 3.0,
    t_marsh           = 5.0,
    Range_max         = 80000.0,
    H_min_t           = 0.0,
    Fi_start          = 0.5236,
    Fi_rak            = 3.14152,
    Fi_excort         = 1.05,
    Fi_search         = 99.9,
    OmViz_max         = 99.9,
    exhaust           = tail_solid1,
    X_back            = -1.74,
    Y_back            = 0.0,
    Z_back            = 0.0,
    Reflection        = 0.07,
    KillDistance      = 7.0,
    nozzle_exit_area  = 0.01219,
    SeekerGen         = 3,

    shape_table_data = {
        {
            name     = ld10_name,
            file     = ld10_model,
            life     = 0.3,
            fire     = {0, 1},
            username = ld10_name,
            index    = WSTYPE_PLACEHOLDER,
        },
    },

    warhead     = LD_10_warhead,
    warhead_air = LD_10_warhead,

    LaunchDistData =
    {
		19,		8,

				100,	150,	200,	250,	300,	350,	400,	450,		
		100,	9650,	11460,	12150,	12320,	11970,	12020,	12050,	14660,	
		200,	14820,	15710,	16630,	17450,	18170,	18330,	19070,	19230,	
		400,	18710,	19580,	20350,	21100,	21670,	21680,	22380,	22390,	
		700,	20590,	21490,	22360,	23060,	23070,	23740,	24360,	24370,	
		1000,	22800,	23625,	24400,	24875,	24875,	25575,	26200,	26225,	
		2000,	28975,	29850,	30700,	31200,	31225,	31775,	32600,	32375,	
		3000,	32500,	33475,	34325,	34700,	34725,	35325,	35875,	35875,	
		4000,	36100,	36925,	37775,	38325,	38150,	38800,	39425,	39425,	
		5000,	39650,	40500,	41300,	41950,	42100,	42200,	42900,	42900,	
		6000,	43250,	44100,	45000,	45800,	45800,	45850,	46700,	46750,	
		7000,	46800,	47700,	48600,	49400,	49600,	49600,	50200,	51000,	
		8000,	50500,	51000,	52000,	53000,	53500,	53500,	53750,	54500,	
		9000,	54000,	55000,	55750,	56750,	57750,	58000,	58000,	58250,	
		10000,	57750,	58750,	59750,	60500,	61500,	62500,	62500,	62500,	
		11000,	61750,	62750,	63500,	64500,	65500,	66250,	66750,	66750,	
		12000,	65750,	66750,	67750,	68500,	69500,	70250,	71250,	72000,	
		13000,	69500,	70500,	71500,	72500,	73000,	74000,	75000,	76000,	
		14000,	73500,	74500,	75500,	76500,	77500,	78500,	79500,	80500,	
		15000,	78000,	79000,	79500,	80500,	81500,	82500,	83500,	84500,
    },

    MinLaunchDistData =
    {
        19,		8,

                100,	150,	200,	250,	300,	350,	400,	450,		
        100,	9590,	8200,	7780,	7540,	2420,	3160,	3570,	4040,	
        200,	3860,	3500,	3460,	3920,	4250,	4480,	4710,	4870,	
        400,	3860,	4080,	4340,	4540,	4720,	4880,	5070,	5190,	
        700,	4190,	4390,	4570,	4730,	4850,	5040,	5220,	5340,	
        1000,	4375,	4550,	4675,	4800,	4950,	5125,	5325,	5425,	
        2000,	4475,	4625,	4775,	4925,	5000,	5175,	5400,	5425,	
        3000,	4375,	4450,	4700,	4775,	4875,	5050,	5400,	5450,	
        4000,	4375,	4450,	4700,	5100,	5100,	5100,	5400,	5500,	
        5000,	4000,	4450,	4700,	5000,	5550,	5050,	5400,	5500,	
        6000,	4100,	4450,	4700,	4950,	5150,	5350,	5600,	5750,	
        7000,	3700,	4100,	4400,	4700,	5000,	5100,	5400,	5750,	
        8000,	3700,	4100,	4500,	4750,	5000,	5000,	5250,	5750,	
        9000,	3700,	4250,	4500,	4750,	5000,	5250,	5500,	5750,	
        10000,	3750,	4250,	4500,	5000,	5250,	5250,	5500,	5750,	
        11000,	4000,	4500,	4750,	5000,	5250,	5500,	5750,	6000,	
        12000,	4500,	4500,	5000,	5250,	5500,	5750,	6250,	6500,	
        13000,	4500,	5000,	5500,	5500,	6000,	6000,	6500,	6500,	
        14000,	5000,	5000,	5000,	5500,	6000,	6500,	7000,	7000,	
        15000,	5500,	5500,	5500,	6000,	6500,	6500,	7000,	7000,	
    },

    RminData =
    {
        2721.355743000000,-707.191763000000,1388.401303000000,-691.466777500000,260.403096100000,
        -3.752996863000,19.223983860000,-11.830902980000,6.539409336000,-3.750308422000,
        1.367224202000,-0.357388729000,-0.100076085000,-0.023616464000,-0.083060945000,
        0.102210750000,-0.063836291000,-0.012172098000,-0.036372371000,-0.002613897000,
        0.000011245800,0.000068064700,0.000039027200,-0.000051212100,0.000012123300,
        -0.001129980000,0.000194742000,0.000420277000,0.001182319000,0.000134003000,
        -0.000090096400,0.000034003600,0.000026892100,0.000036438100,0.000004723010,
        0.000000002938,-0.000000006768,-0.000000001777,0.000000003416,-0.000000000302,
        0.000003402440,0.000000858114,-0.000003139630,-0.000001456380,-0.000000431177,
        -0.000000090179,0.000000072170,0.000000068750,-0.000000033372,-0.000000017254,	
    },
    
    RmaxData =
    {
        14066.073260000000,2829.797935000000,42.742058570000,147.529600900000,-117.643824300000,
        10.788245380000,-3.004484812000,-0.540681192000,3.935771523000,1.202793203000,
        3.537945573000,0.854752166000,-0.043470306000,0.004572812000,-0.063252062000,
        0.021795495000,0.004845819000,-0.020688394000,-0.019888788000,-0.004749977000,
        -0.000195979000,-0.000074479200,-0.000002122690,-0.000041863800,0.000004994690,
        0.000227088000,-0.000357855000,0.000556300000,0.000779812000,-0.000072972400,
        -0.000041464200,0.000001041170,0.000035701700,0.000024550500,0.000004735330,
        0.000000009888,0.000000000059,-0.000000000488,0.000000002775,0.000000000141,
        0.000003856560,-0.000001269890,-0.000003552740,-0.000001682110,-0.000000356696,
        -0.000000097811,0.000000163294,0.000000080413,-0.000000012665,-0.000000016797,	
    },
    
    LoftData =
    {
        14066.073260000000, 2829.797935000000, 42.742058570000, 147.529600900000, -117.643824300000,
        10.788245380000, -3.004484812000, -0.540681192000, 3.935771523000, 1.202793203000,
        3.537945573000, 0.854752166000, -0.043470306000, 0.004572812000, -0.063252062000,
        0.021795495000, 0.004845819000, -0.020688394000, -0.019888788000, -0.004749977000,
        -0.000195979000, -0.000074479200, -0.000002122690, -0.000041863800, 0.000004994690,
        0.000227088000, -0.000357855000, 0.000556300000, 0.000779812000, -0.000072972400,
        -0.000041464200, 0.000001041170, 0.000035701700, 0.000024550500, 0.000004735330,
        0.000000009888, 0.000000000059, -0.000000000488, 0.000000002775, 0.000000000141,
        0.000003856560, -0.000001269890, -0.000003552740, -0.000001682110, -0.000000356696,
        -0.000000097811, 0.000000163294, 0.000000080413, -0.000000012665, -0.000000016797,	
    },
        
}

if use_agm88_scheme_sead then

    LD_10_ARM.class_name      = "wAmmunitionAntiRad"
    LD_10_ARM.scheme          = "anti_rad_missile"

    LD_10_ARM.controller = {
        boost_start = 0.5,
        march_start = 6.5,
    }

    LD_10_ARM.boost = {
        impulse                             = 242,
        fuel_mass                           = 57.6,
        work_time                           = 6.0,
        nozzle_position                     = {{-1.74, 0.0, 0}},
        nozzle_orientationXYZ               = {{0.0, 0.0, 0.0}},
        nozzle_exit_area                    = 0.01219,
        tail_width                          = 0.4,
        smoke_color                         = {1.0, 1.0, 1.0},
        smoke_transparency                  = 0.5,
        custom_smoke_dissipation_factor     = 0.2,
    }

    LD_10_ARM.march = {
        impulse                             = 236,
        fuel_mass                           = 11.6,
        work_time                           = 4.0,
        nozzle_position                     = {{-1.74, 0.0, 0}},
        nozzle_orientationXYZ               = {{0.0, 0.0, 0.0}},
        nozzle_exit_area                    = 0.01219,
        tail_width                          = 0.3,
        smoke_color                         = {1.0, 1.0, 1.0},
        smoke_transparency                  = 0.5,
        custom_smoke_dissipation_factor     = 0.2,
    }

    LD_10_ARM.fm = {
        mass                = ld10_mass,
        caliber             = 0.203,
        wind_sigma          = 0.0,
        wind_time           = 0.0,
        tail_first          = 1,
        fins_part_val       = 0,
        rotated_fins_inp    = 0,
        delta_max           = math.rad(20),
        draw_fins_conv      = {math.rad(90),1,1},
        L                   = 0.203,
        S                   = 0.0324,
        Ix                  = 1.5,
        Iy                  = 190,
        Iz                  = 190,

        Mxd                 = 0.1 * 57.3,
        Mxw                 = -15.8,

        table_scale         = 0.2,
        table_degree_values = 1,
        --    Mach      | 0.0        0.2        0.4        0.6        0.8        1.0        1.2        1.4        1.6        1.8        2.0        2.2        2.4        2.6        2.8        3.0        3.2        3.4        3.6        3.8        4.0     |
        Cx0 = {    0.4727,    0.4727,    0.4727,    0.4727,    0.4838,    0.7609,     0.8869,     0.86198,    0.81793,     0.76899,     0.72481,     0.68476,    0.64836,    0.61529,    0.58515,    0.55744,    0.53195,    0.50829,    0.48624,    0.46561,    0.4461,     0.42772,    0.41035,    0.3941,     0.37898,    0.366    },
        CxB = {    0.021,     0.021,     0.021,     0.021,     0.021,     0.138,      0.153,      0.146,      0.1382,      0.1272,      0.1167,      0.1073,     0.0987,     0.0909,     0.0837,     0.077,      0.0708,     0.065,      0.0595,     0.0544,     0.0495,     0.0449,     0.0406,     0.0364,     0.0324,     0.0286    },
        K1  = {    0.00264,   0.00264,   0.00264,   0.00264,   0.00264,   0.00264,    0.0022,     0.001873,   0.0016435,   0.0014752,   0.0013448,   0.0012436,  0.0011534,  0.0010742,  0.0010149,  0.0009484,  0.0009016,  0.0008476,  0.000795,   0.0007529,  0.0007122,  0.0006727,  0.0006343,  0.0006058,  0.0005781,  0.00056    },
        K2  = {    -0.00257,  -0.00257,  -0.00257,  -0.00257,  -0.00257,  -0.00265,   -0.002274,  -0.002034,  -0.0018241,  -0.0016225,  -0.0014468,  -0.001275,  -0.0011248, -0.0009777, -0.0008514, -0.0007274, -0.0006236, -0.0005217, -0.0004393, -0.0003584, -0.0002968, -0.0002363, -0.0001949, -0.0001546, -0.0001335, -0.000114    },
        Cya = {    0.3207,    0.3207,    0.3207,    0.3207,    0.3381,    0.4226,     0.4651,     0.5049,     0.5175,      0.5033,      0.4919,      0.4815,     0.4729,     0.4653,     0.4586,     0.4528,     0.4479,     0.444,      0.441,      0.4371,     0.4341,     0.4321,     0.43,       0.4271,     0.426,      0.424    },
        Cza = {    0.3207,    0.3207,    0.3207,    0.3207,    0.3381,    0.4226,     0.4651,     0.5049,     0.5175,      0.5033,      0.4919,      0.4815,     0.4729,     0.4653,     0.4586,     0.4528,     0.4479,     0.444,      0.441,      0.4371,     0.4341,     0.4321,     0.43,       0.4271,     0.426,      0.424    },
        Mya = {    -0.7724,   -0.7724,   -0.7724,   -0.7724,   -0.8442,   -1.0226,    -0.9581,    -0.85133,   -0.7413,     -0.59726,    -0.49729,    -0.42745,   -0.37784,   -0.3414,    -0.31341,   -0.29077,   -0.27141,   -0.25428,   -0.23854,   -0.22399,   -0.21035,   -0.19771,   -0.18616,   -0.1758,    -0.16696,   -0.16075    },
        Mza = {    -0.7724,   -0.7724,   -0.7724,   -0.7724,   -0.8442,   -1.0226,    -0.9581,    -0.85133,   -0.7413,     -0.59726,    -0.49729,    -0.42745,   -0.37784,   -0.3414,    -0.31341,   -0.29077,   -0.27141,   -0.25428,   -0.23854,   -0.22399,   -0.21035,   -0.19771,   -0.18616,   -0.1758,    -0.16696,   -0.16075    },
        Myw = {    -2.0,    -2.0},
        Mzw = {    -2.0,    -2.0},
        A1trim = { 4.0, 6.0, 10.0, 15.0},
        A2trim = { 4.0, 6.0, 10.0, 15.0},

        model_roll = math.rad(45),
        fins_stall = 1,
    }

    LD_10_ARM.proximity_fuze = {
        radius       = 8,
        arm_delay    = 1.6,
    }

    LD_10_ARM.seeker = {
        delay               = 2.4,
        op_time             = 240,
        FOV                 = math.rad(120),
        max_w_LOS           = math.rad(20),
        sens_near_dist      = 100,
        sens_far_dist       = 40000,

        keep_aim_time       = 5,
        pos_memory_time     = 150,
        err_correct_time    = 2.0,
        calc_aim_dist       = 200000,
        blind_rad_val       = 0.1,
        aim_y_offset        = 0.5,
        aim_sigma           = 2,

        ang_err_val         = math.rad(0.006),
        abs_err_val         = 1,
        
        lock_manual_target_types_only = 0,
        --filter_ignore_strings = {"EWR", "ewr"},
		
		guide_to_last_pos	= true,
    }

    LD_10_ARM.autopilot = {
        delay                = 1.0,
        x_channel_delay      = 1.0,
        op_time              = 240,
        Kconv                = 3.0,
        Knv                  = 0.0025,
        Kd                   = 0.4,
        Ki                   = 0.01,
        Kout                 = 1.0,
        Kx                   = 0.04,
        Krx                  = 2.0,
        fins_limit           = math.rad(20),
        fins_limit_x         = math.rad(5),
        Areq_limit           = 14.0,
        bang_bang            = 0,
        max_signal_Fi        = math.rad(12),
        rotate_fins_output   = 0,
        alg                  = 0,
        PN_dist_data         = {15000,    1,
                                 5000,    1},
        null_roll            = math.rad(45),
        
        min_a_conv_approach_vel = 100,

        K_heading_hor                = 0.5,
        K_heading_ver                = 0.3,
        K_loft                       = 15,
        loft_active_by_default       = 0,
        loft_min_trig_ang            = math.rad(5),
        loft_trig_ang                = math.rad(15),
        loft_trig_max_alt            = 3000,
        loft_trig_change_min_dist    = 20000,
        loft_trig_change_max_dist    = 40000,
        
        loft_min_dist                = 5000,
        loft_min_add_pitch           = math.rad(10),
        loft_add_pitch               = math.rad(15),
        
        min_horiz_time               = 3.0,
        max_pitch_cmd                = math.rad(40),
    }
    
    LD_10_ARM.conv =
    {
        seeker_add_pitch = math.rad(-20),
    }

else

	LD_10_ARM.manualWeaponFlag = 1
	
    LD_10_ARM.class_name       = "wAmmunitionSelfHoming"
    LD_10_ARM.scheme           = "anti_radiation_missile2"

    LD_10_ARM.controller = {
        march_start = 0.021,
    }

    LD_10_ARM.march = {
        impulse                             = 205,
        fuel_mass                           = 70,
        work_time                           = 10,
        boost_time                          = 0,
        boost_factor                        = 0,
        nozzle_position                     = {{-1.74, 0.0, 0}},
        nozzle_orientationXYZ               = {{0.0, 0.0, 0.0}},
        nozzle_exit_area                    = 0.01219,
        tail_width                          = 0.3,
        smoke_color                         = {0.6, 0.6, 0.6},
        smoke_transparency                  = 0.8,
        custom_smoke_dissipation_factor     = 0.2,
    }

    LD_10_ARM.fm = {
        mass        = ld10_mass,
        caliber     = 0.203,
        cx_coeff    = {1, 0.4, 1.1, 0.5, 1.4},
        L           = 3.8,
        I           = 1 / 12 * ld10_mass * 3.8 * 3.8,
        Ma          = 0.3,
        Mw          = 1.116,
        wind_sigma  = 0.0,
        wind_time   = 0.0,
        Sw          = 0.85,
        dCydA       = {0.07, 0.036},
        A           = 0.36,
        maxAoa      = 0.28,
        finsTau     = 0.1,

        Ma_x        = 0.001,
        Kw_x        = 0.001,
        --I_x         = 50,
    }

    LD_10_ARM.radio_seeker = {
        FOV                 = math.rad(5),
        op_time             = 150,
        keep_aim_time       = 8,
        pos_memory_time     = 60,
        sens_near_dist      = 200.0,
        sens_far_dist       = 60000.0,
        err_correct_time    = 1.0,
        err_val             = 0.001,
        lock_err_val        = 0.01,
        calc_aim_dist       = 500000,
        blind_rad_val       = 0.2,
        blind_ctrl_dist     = 1000,
        aim_y_offset        = 2.0,
        min_sens_rad_val    = 0.00025,
    }

    LD_10_ARM.simple_gyrostab_seeker = {
        omega_max = math.rad(8)
    }

    LD_10_ARM.fuze_proximity = {
        ignore_inp_armed    = 1,
        arm_delay           = 10,
        radius              = 10,
    }

    LD_10_ARM.autopilot = {
        K                = 100.0,
        Kg               = 6.0,
        Ki               = 0.0,
        finsLimit        = 0.22,
        useJumpByDefault = 1,
        J_Power_K        = 1.2,
        J_Diff_K         = 0.4,
        J_Int_K          = 0.0,
        J_Angle_K        = math.rad(12),
        J_FinAngle_K     = math.rad(18),
        J_Angle_W        = 3.5,
        delay            = 1.0,
    }

    LD_10_ARM.start_helper = {
        delay               = 0.2,
        power               = 0.02,
        time                = 2,
        use_local_coord     = 0,
        max_vel             = 200,
        max_height          = 400,
        vh_logic_or         = 1,
    }
end

declare_weapon(LD_10_ARM)
--LD_10_ARM.shape_table_data.index = LD_10_ARM.wsTypeOfWeapon[4]

declare_loadout({
    category    = CAT_MISSILES,
    CLSID       = 'DIS_LD-10',
    Picture     = 'jf39_mar-1.png',
    attribute   = LD_10_ARM.wsTypeOfWeapon,
    displayName = _(ld10_name.. ' x 1'),
    Cx_pil      = 0.00064453124,
    Count       = 1,
    Weight      = ld10_mass + pylon_mass,
    Elements    = {
        [1] =
        {
            Position  = {0, 0, 0},
            ShapeName = ld10_model,
        },
    }, -- end of Elements
})


declare_loadout({
    category       = CAT_MISSILES,
    CLSID          = 'DIS_LD-10_DUAL_L',
    Picture        = 'jf39_mar-1.png',
    wsTypeOfWeapon = LD_10_ARM.wsTypeOfWeapon,
    attribute      = {4,4,32,WSTYPE_PLACEHOLDER},
    displayName    = _(ld10_name .. ' x 2'),
    Cx_pil         = 0.00150390623,
    Count          = 2,
    Weight         = 2 * ld10_mass + pylon_dual_mass,
    Elements	=	{
        [1]	=	
        {
            Position	=	{0,	0, 0},
            ShapeName	=	"TER-9A",
            IsAdapter 	= true,
        }, 
        [2]	=	
        { -- Left
            DrawArgs	=	
            {
                [1]	=	{1,	1},
                [2]	=	{2,	1},
            }, -- end of DrawArgs
            Position	=	{-0.35,-0.05,-0.20},--z,y,x
            ShapeName	=	ld10_model,
            Rotation    = 	{45,0,0},
        }, 
        [3]	=	
        { -- Bottom
            DrawArgs	=	
            {
                [1]	=	{1,	1},
                [2]	=	{2,	1},
            }, -- end of DrawArgs
            Position	=	{-0.25,-0.29,0},
            ShapeName	=	ld10_model,
            Rotation    = 	{0,0,0},
        }, 
        [4]	=	
        { -- Rigth
            DrawArgs	=	
            {
                [1]	=	{1,	1},
                [2]	=	{2,	1},
            }, -- end of DrawArgs
            Position	=	{0,0,0},
            ShapeName	=	ld10_model,
            Rotation    = 	{0,0,0},
        } },
    JettisonSubmunitionOnly = true,
})

declare_loadout({
    category       = CAT_MISSILES,
    CLSID          = 'DIS_LD-10_DUAL_R',
    Picture        = 'jf39_mar-1.png',
    wsTypeOfWeapon = LD_10_ARM.wsTypeOfWeapon,
    attribute      = {4,4,32,WSTYPE_PLACEHOLDER},
    displayName    = _(ld10_name .. ' x 2'),
    Cx_pil         = 0.00150390623,
    Count          = 2,
    Weight         = 2 * ld10_mass + pylon_dual_mass,
    Elements	=	{
        [1]	=	
        {
            Position	=	{0,	0, 0},
            ShapeName	=	"TER-9A",
            IsAdapter 	= true,
        }, 
        [2]	=	
        { -- Rigth
            DrawArgs	=	
            {
                [1]	=	{1,	1},
                [2]	=	{2,	1},
            }, -- end of DrawArgs
            Position	=	{-0.35,-0.05,0.20},
            ShapeName	=	ld10_model,
            Rotation    = 	{-45,0,0},
        }, 
        [3]	=	
        { -- Bottom
            DrawArgs	=	
            {
                [1]	=	{1,	1},
                [2]	=	{2,	1},
            }, -- end of DrawArgs
            Position	=	{-0.25,-0.29,0},
            ShapeName	=	ld10_model,
            Rotation    = 	{0,0,0},
        }, 
        [4]	=	
        { -- Left
            DrawArgs	=	
            {
                [1]	=	{1,	1},
                [2]	=	{2,	1},
            }, -- end of DrawArgs
            Position	=	{0,0,0},
            ShapeName	=	ld10_model,
            Rotation    = 	{0,0,0},
        } },
    JettisonSubmunitionOnly = true,
})
----------------------------------------------------------------------------------------
--                    File by whisky.actual@gmail.com - v.1.4.0                       --
----------------------------------------------------------------------------------------