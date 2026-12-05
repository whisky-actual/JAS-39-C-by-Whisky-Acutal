-- JF-17 Custom RWR — FINAL APPROVED MAPPING
-- Built from the user's current DCS emitter inventory and approved cockpit naming rules.
-- Rules:
--   * Ground early-warning radars -> EWR
--   * Gun-only anti-aircraft radar threats -> AAA
--   * Gun+missile systems are NOT labeled AAA
--   * Separate SAM search / track units -> family + S / T
--   * Naval threats use the JF-17 native ship symbology; no custom text override
--   * Airborne AEW/AWACS aircraft remain type-specific
--   * Unlisted threats retain stock DCS/DEKA behavior

symbols_strings = {} -- required by DEKA custom RWR format

-- ============================================================================
-- GROUND — EWR
-- ============================================================================
symbols_strings['1L13 EWR']                                = 'EWR' -- EWR 1L13
symbols_strings['55G6 EWR']                                = 'EWR' -- EWR 55G6
symbols_strings['FPS-117']                                 = 'EWR' -- AN/FPS-117 EWR
symbols_strings['FPS-117 Dome']                            = 'EWR' -- AN/FPS-117 EWR (domed)

-- ============================================================================
-- GROUND — GUN-ONLY AAA
-- ============================================================================
symbols_strings['Gepard']                                  = 'AAA' -- Gepard gun-only SPAAG
symbols_strings['Vulcan']                                  = 'AAA' -- M163 Vulcan gun-only SPAAG
symbols_strings['ZSU-23-4 Shilka']                         = 'AAA' -- Shilka gun-only SPAAG
symbols_strings['HEMTT_C-RAM_Phalanx']                     = 'AAA' -- C-RAM gun-only system
symbols_strings['SON_9']                                   = 'AAA' -- Fire Can / SON-9 gun fire-control radar
symbols_strings['CHAP_PGZ09']                              = 'AAA' -- PGZ-09 gun-only SPAAG

-- ============================================================================
-- GROUND — APPROVED SPECIAL CASES
-- ============================================================================
symbols_strings['Dog Ear radar']                           = 'DE' -- keep Dog Ear as DE
symbols_strings['p-19 s-125 sr']                           = 'FF' -- Flat Face shared search radar
symbols_strings['rapier_fsa_blindfire_radar']              = 'RAPE' -- Rapier Blindfire tracking radar
symbols_strings['rapier_fsa_launcher']                     = 'RAPS' -- Rapier launcher-mounted search radar

symbols_strings['CHAP_IRISTSLM_STR'] = 'CHAP' -- Exact Currenthill IRIS-T TRML-4D override (stock Jeff showed TR4)
symbols_strings['Strela-10M3']                              = '13' -- Exact SA-13 override (stock Jeff showed FA)
symbols_strings['Patriot str']                              = 'P' -- Exact Patriot STR override

-- ============================================================================
-- GROUND — SAM SEARCH / TRACK
-- ============================================================================
symbols_strings['HQ-7_STR_SP']                             = '7S' -- HQ-7 search radar
symbols_strings['HQ-7_LN_SP']                              = '7T' -- HQ-7 tracking/TELAR radar
symbols_strings['HQ-7_LN_P']                               = '7T' -- HQ-7 player TELAR radar
symbols_strings['P14_SR']                                  = '5S' -- SA-5 search radar
symbols_strings['RLS_19J6']                                = '5S' -- SA-5 search radar
symbols_strings['RPC_5N62V']                               = '5T' -- SA-5 tracking radar
symbols_strings['Hawk cwar']                               = 'HKS' -- HAWK acquisition/search radar
symbols_strings['Hawk sr']                                 = 'HKS' -- HAWK search radar
symbols_strings['Hawk tr']                                 = 'HKT' -- HAWK tracking radar
symbols_strings['Roland Radar']                            = 'ROS' -- Roland search radar
symbols_strings['Roland ADS']                              = 'ROT' -- Roland tracking/engagement radar
symbols_strings['SA-11 Buk SR 9S18M1']                     = '11S' -- SA-11 search radar
symbols_strings['SA-11 Buk LN 9A310M1']                    = '11T' -- SA-11 tracking/TELAR radar
symbols_strings['S-300PS 40B6MD sr']                       = '10S' -- SA-10 search radar
symbols_strings['S-300PS 40B6MD sr_19J6']                  = '10S' -- SA-10 search radar variant
symbols_strings['S-300PS 64H6E sr']                        = '10S' -- SA-10 search radar
symbols_strings['S-300PS 40B6M tr']                        = '10T' -- SA-10 tracking radar
symbols_strings['S-300PS 5H63C 30H6_tr']                   = '10T' -- SA-10 tracking radar variant
symbols_strings['SNR_75V']                                 = '2T' -- SA-2 tracking radar
symbols_strings['snr s-125 tr']                            = '3T' -- SA-3 tracking radar

-- ============================================================================
-- NAVAL — NATIVE JF-17 SHIP SYMBOLOGY
-- ============================================================================
-- Intentionally no symbols_strings overrides here. The Jeff already draws a ship
-- threat symbol; custom text such as "SHIP" overlays it and reduces readability.

-- ============================================================================
-- AIRBORNE — APPROVED CHANGES / ADDITIONS
-- ============================================================================
symbols_strings['SH-60B']                                  = 'S60' -- SH-60B
symbols_strings['A-50']                                    = 'A50' -- A-50 AEW
symbols_strings['A6E']                                     = 'A6' -- A-6E
symbols_strings['B2_Spirit']                               = 'B2' -- B-2 Spirit
symbols_strings['C-101CC']                                 = '101' -- C-101CC
symbols_strings['C2A_Greyhound']                           = 'C2' -- C-2A Greyhound
symbols_strings['C5_Galaxy']                               = 'C5' -- C-5 Galaxy
symbols_strings['H-6J']                                    = 'H6' -- H-6J
symbols_strings['J-11A']                                   = 'J11' -- J-11A
symbols_strings['KC_10_Extender']                          = 'KC10' -- KC-10 Extender
symbols_strings['KC_10_Extender_D']                        = 'KC10' -- KC-10 Extender Drogue
symbols_strings['KJ-2000']                                 = 'KJ2' -- KJ-2000 AEW
symbols_strings['MQ-9 Reaper']                             = 'MQ9' -- MQ-9 Reaper
symbols_strings['P3C_Orion']                               = 'P3' -- P-3C Orion
symbols_strings['Su-27']                                   = '27' -- Su-27
symbols_strings['Su-33']                                   = '33' -- Su-33
symbols_strings['Su-35S']                                  = '35' -- Su-35S
symbols_strings['Tornado GR4']                             = 'TND' -- Tornado GR4
symbols_strings['Tornado IDS']                             = 'TND' -- Tornado IDS
symbols_strings['Tu-142']                                  = '142' -- Tu-142
symbols_strings['Tu-160']                                  = '160' -- Tu-160
symbols_strings['V22_Osprey']                              = 'V22' -- V-22 Osprey
