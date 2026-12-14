-- Crafts of the client tables that the WoW Forever profession windows do not offer (Season of Discovery
-- recipes, healing potions moved from Alchemy to First Aid, Basic Campfire...). Found by comparing the client
-- tables with the recipe lists of the Forever client build 1.60.1.70938 (wowforevertalents.com data). Do not edit
-- by hand: a craft seen in a profession window in game is always kept.
local _, ns = ...
ns.CRAFT_RETIRED = {
    -- alch
    [2330] = true, [2337] = true, [3174] = true, [3447] = true, [6619] = true, [7181] = true, [11457] = true,
    [17556] = true, [17572] = true, [426607] = true, [435969] = true, [435971] = true, [439960] = true,
    [446226] = true, [446851] = true, [448085] = true, [1213544] = true, [1213546] = true, [1213548] = true,
    [1213552] = true, [1213559] = true, [1213563] = true, [1213565] = true, [1213571] = true,
    -- bs
    [427061] = true, [429348] = true, [430397] = true, [435906] = true, [435908] = true, [435910] = true,
    [439120] = true, [439122] = true, [439124] = true, [439126] = true, [439128] = true, [439130] = true,
    [439132] = true, [446179] = true, [446188] = true, [446191] = true, [460460] = true, [461647] = true,
    [461651] = true, [461667] = true, [461669] = true, [461671] = true, [461675] = true, [461712] = true,
    [461714] = true, [461716] = true, [461718] = true, [461730] = true, [461733] = true, [461735] = true,
    [461737] = true, [461739] = true, [461743] = true, [1213481] = true, [1213484] = true, [1213490] = true,
    [1213492] = true, [1213498] = true, [1213500] = true, [1213502] = true, [1213504] = true, [1213506] = true,
    [1213643] = true, [1213709] = true, [1213711] = true, [1213715] = true, [1213746] = true, [1213748] = true,
    [1214137] = true, [1214257] = true, [1214270] = true, [1214274] = true, [1214309] = true, [1215507] = true,
    [1223787] = true, [1223789] = true, [1223791] = true, [1224631] = true, [1224632] = true, [1224633] = true,
    [1224635] = true, [1224636] = true, [1224637] = true, [1224638] = true, [1224639] = true,
    -- cook
    [818] = true, [470359] = true, [470370] = true, [1225758] = true, [1225759] = true, [1225760] = true,
    [1225762] = true, [1225763] = true,
    -- ench
    [430409] = true, [435481] = true, [435903] = true, [439134] = true, [439156] = true, [446243] = true,
    [448624] = true, [463866] = true, [463869] = true, [463871] = true, [471400] = true, [1213593] = true,
    [1213595] = true, [1213598] = true, [1213600] = true, [1213603] = true, [1213607] = true, [1213610] = true,
    [1213616] = true, [1213628] = true, [1213633] = true, [1213635] = true, [1216005] = true, [1216007] = true,
    [1216010] = true, [1216014] = true, [1216016] = true, [1216018] = true, [1216020] = true, [1216022] = true,
    [1216024] = true, [1217189] = true, [1217203] = true, [1231128] = true, [1231139] = true, [1231164] = true,
    [1232172] = true,
    -- eng
    [431362] = true, [435956] = true, [435958] = true, [435960] = true, [435964] = true, [435966] = true,
    [446236] = true, [446237] = true, [446238] = true, [461710] = true, [1213573] = true, [1213576] = true,
    [1213578] = true, [1213586] = true, [1213588] = true, [1213646] = true, [1214145] = true, [1217207] = true,
    [1221012] = true, [1226206] = true, [1226207] = true, [1226208] = true, [1226209] = true, [1226210] = true,
    [1226211] = true, [1226212] = true, [1226213] = true, [1228088] = true,
    -- lw
    [429354] = true, [429869] = true, [435819] = true, [435904] = true, [435949] = true, [435951] = true,
    [435953] = true, [439105] = true, [439108] = true, [439110] = true, [439112] = true, [439114] = true,
    [439116] = true, [439118] = true, [446183] = true, [446185] = true, [446186] = true, [446189] = true,
    [446190] = true, [446192] = true, [451706] = true, [461645] = true, [461649] = true, [461653] = true,
    [461655] = true, [461657] = true, [461659] = true, [461661] = true, [461663] = true, [461665] = true,
    [461673] = true, [461677] = true, [461690] = true, [461692] = true, [461706] = true, [461720] = true,
    [461722] = true, [461724] = true, [461754] = true, [462227] = true, [1213513] = true, [1213519] = true,
    [1213521] = true, [1213523] = true, [1213525] = true, [1213717] = true, [1213720] = true, [1213723] = true,
    [1213726] = true, [1213728] = true, [1213731] = true, [1213734] = true, [1213736] = true, [1213738] = true,
    [1213751] = true, [1214303] = true, [1223774] = true, [1223776] = true, [1223778] = true, [1223780] = true,
    [1223782] = true, [1223784] = true, [1224615] = true, [1224616] = true, [1224617] = true, [1224618] = true,
    [1224619] = true, [1224620] = true, [1224621] = true, [1224622] = true, [1224623] = true, [1224624] = true,
    [1224625] = true, [1224626] = true, [1224627] = true, [1224628] = true, [1224629] = true, [1224630] = true,
    [1226689] = true, [1226690] = true, [1294289] = true,
    -- tail
    [429351] = true, [435610] = true, [435827] = true, [439085] = true, [439086] = true, [439088] = true,
    [439091] = true, [439093] = true, [439094] = true, [439097] = true, [439098] = true, [439100] = true,
    [439102] = true, [446193] = true, [446194] = true, [446195] = true, [461708] = true, [461727] = true,
    [461747] = true, [461750] = true, [461752] = true, [462282] = true, [463972] = true, [1213527] = true,
    [1213530] = true, [1213532] = true, [1213534] = true, [1213536] = true, [1213538] = true, [1213540] = true,
    [1213740] = true, [1213742] = true, [1213744] = true, [1214173] = true, [1214306] = true, [1214307] = true,
    [1223760] = true, [1223762] = true, [1223764] = true, [1223766] = true, [1223768] = true, [1223770] = true,
    [1223772] = true, [1224607] = true, [1224608] = true, [1224609] = true, [1224610] = true, [1224611] = true,
    [1224612] = true, [1224613] = true, [1224614] = true, [1227723] = true, [1227724] = true,
}
