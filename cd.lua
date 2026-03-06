SMODS.Atlas({
    key = "modicon", 
    path = "ModIcon.png", 
    px = 34,
    py = 34,
    atlas_table = "ASSET_ATLAS"
})

SMODS.Atlas({
    key = "balatro", 
    path = "balatro.png", 
    px = 333,
    py = 216,
    prefix_config = { key = false },
    atlas_table = "ASSET_ATLAS"
})


SMODS.Atlas({
    key = "CustomJokers", 
    path = "CustomJokers.png", 
    px = 71,
    py = 95, 
    atlas_table = "ASSET_ATLAS"
})

SMODS.Atlas({
    key = "CustomConsumables", 
    path = "CustomConsumables.png", 
    px = 71,
    py = 95, 
    atlas_table = "ASSET_ATLAS"
})

SMODS.Atlas({
    key = "CustomEnhancements", 
    path = "CustomEnhancements.png", 
    px = 71,
    py = 95, 
    atlas_table = "ASSET_ATLAS"
})

SMODS.Atlas({
    key = "CustomSeals", 
    path = "CustomSeals.png", 
    px = 71,
    py = 95, 
    atlas_table = "ASSET_ATLAS"
}):register()

SMODS.Atlas({
    key = "CustomVouchers", 
    path = "CustomVouchers.png", 
    px = 71,
    py = 95, 
    atlas_table = "ASSET_ATLAS"
})

SMODS.Atlas({
    key = "CustomDecks", 
    path = "CustomDecks.png", 
    px = 71,
    py = 95, 
    atlas_table = "ASSET_ATLAS"
})

local NFS = require("nativefs")
to_big = to_big or function(a) return a end
lenient_bignum = lenient_bignum or function(a) return a end

local jokerIndexList = {8,34,9,11,6,15,13,12,2,26,27,18,1,19,25,5,20,33,29,28,4,32,16,7,24,21,22,23,14,30,3,17,31,10}

local function load_jokers_folder()
    local mod_path = SMODS.current_mod.path
    local jokers_path = mod_path .. "/jokers"
    local files = NFS.getDirectoryItemsInfo(jokers_path)
    for i = 1, #jokerIndexList do
        local file_name = files[jokerIndexList[i]].name
        if file_name:sub(-4) == ".lua" then
            assert(SMODS.load_file("jokers/" .. file_name))()
        end
    end
end


local consumableIndexList = {4,5,2,6,3,1}

local function load_consumables_folder()
    local mod_path = SMODS.current_mod.path
    local consumables_path = mod_path .. "/consumables"
    local files = NFS.getDirectoryItemsInfo(consumables_path)
    local set_file_number = #files + 1
    for i = 1, #files do
        if files[i].name == "sets.lua" then
            assert(SMODS.load_file("consumables/sets.lua"))()
            set_file_number = i
        end
    end    
    for i = 1, #consumableIndexList do
        local j = consumableIndexList[i]
        if j >= set_file_number then 
            j = j + 1
        end
        local file_name = files[j].name
        if file_name:sub(-4) == ".lua" then
            assert(SMODS.load_file("consumables/" .. file_name))()
        end
    end
end


local enhancementIndexList = {1,2}

local function load_enhancements_folder()
    local mod_path = SMODS.current_mod.path
    local enhancements_path = mod_path .. "/enhancements"
    local files = NFS.getDirectoryItemsInfo(enhancements_path)
    for i = 1, #enhancementIndexList do
        local file_name = files[enhancementIndexList[i]].name
        if file_name:sub(-4) == ".lua" then
            assert(SMODS.load_file("enhancements/" .. file_name))()
        end
    end
end


local sealIndexList = {1,2}

local function load_seals_folder()
    local mod_path = SMODS.current_mod.path
    local seals_path = mod_path .. "/seals"
    local files = NFS.getDirectoryItemsInfo(seals_path)
    for i = 1, #sealIndexList do
        local file_name = files[sealIndexList[i]].name
        if file_name:sub(-4) == ".lua" then
            assert(SMODS.load_file("seals/" .. file_name))()
        end
    end
end


local voucherIndexList = {1,2}

local function load_vouchers_folder()
    local mod_path = SMODS.current_mod.path
    local vouchers_path = mod_path .. "/vouchers"
    local files = NFS.getDirectoryItemsInfo(vouchers_path)
    for i = 1, #voucherIndexList do
        local file_name = files[voucherIndexList[i]].name
        if file_name:sub(-4) == ".lua" then
            assert(SMODS.load_file("vouchers/" .. file_name))()
        end
    end
end


local deckIndexList = {2,1}

local function load_decks_folder()
    local mod_path = SMODS.current_mod.path
    local decks_path = mod_path .. "/decks"
    local files = NFS.getDirectoryItemsInfo(decks_path)
    for i = 1, #deckIndexList do
        local file_name = files[deckIndexList[i]].name
        if file_name:sub(-4) == ".lua" then
            assert(SMODS.load_file("decks/" .. file_name))()
        end
    end
end

local function load_rarities_file()
    local mod_path = SMODS.current_mod.path
    assert(SMODS.load_file("rarities.lua"))()
end

load_rarities_file()
load_jokers_folder()
load_consumables_folder()
load_enhancements_folder()
load_seals_folder()
load_vouchers_folder()
load_decks_folder()
SMODS.ObjectType({
    key = "crazydice_food",
    cards = {
        ["j_gros_michel"] = true,
        ["j_egg"] = true,
        ["j_ice_cream"] = true,
        ["j_cavendish"] = true,
        ["j_turtle_bean"] = true,
        ["j_diet_cola"] = true,
        ["j_popcorn"] = true,
        ["j_ramen"] = true,
        ["j_selzer"] = true
    },
})

SMODS.ObjectType({
    key = "crazydice_crazydice_jokers",
    cards = {
        ["j_crazydice_arcade"] = true,
        ["j_crazydice_blossom"] = true,
        ["j_crazydice_bomb"] = true,
        ["j_crazydice_chance"] = true,
        ["j_crazydice_clone"] = true,
        ["j_crazydice_decay"] = true,
        ["j_crazydice_dicedice"] = true,
        ["j_crazydice_dicesummoner"] = true,
        ["j_crazydice_electric"] = true,
        ["j_crazydice_explosive"] = true,
        ["j_crazydice_fast"] = true,
        ["j_crazydice_generator"] = true,
        ["j_crazydice_gold"] = true,
        ["j_crazydice_greedydice"] = true,
        ["j_crazydice_ice"] = true,
        ["j_crazydice_imitator"] = true,
        ["j_crazydice_luck"] = true,
        ["j_crazydice_magic"] = true,
        ["j_crazydice_metal"] = true,
        ["j_crazydice_moon"] = true,
        ["j_crazydice_neko"] = true,
        ["j_crazydice_nekoblackform"] = true,
        ["j_crazydice_nekowhiteform"] = true,
        ["j_crazydice_paint"] = true,
        ["j_crazydice_percentage"] = true,
        ["j_crazydice_punch"] = true,
        ["j_crazydice_punchactive"] = true,
        ["j_crazydice_puzzle"] = true,
        ["j_crazydice_reject"] = true,
        ["j_crazydice_sniper"] = true,
        ["j_crazydice_sun"] = true,
        ["j_crazydice_tax"] = true,
        ["j_crazydice_tower"] = true,
        ["j_crazydice_wood"] = true
    },
})

SMODS.ObjectType({
    key = "crazydice_realdice",
    cards = {
        ["j_crazydice_arcade"] = true,
        ["j_crazydice_blossom"] = true,
        ["j_crazydice_bomb"] = true,
        ["j_crazydice_chance"] = true,
        ["j_crazydice_clone"] = true,
        ["j_crazydice_decay"] = true,
        ["j_crazydice_dicedice"] = true,
        ["j_crazydice_electric"] = true,
        ["j_crazydice_fast"] = true,
        ["j_crazydice_generator"] = true,
        ["j_crazydice_gold"] = true,
        ["j_crazydice_greedydice"] = true,
        ["j_crazydice_ice"] = true,
        ["j_crazydice_luck"] = true,
        ["j_crazydice_magic"] = true,
        ["j_crazydice_metal"] = true,
        ["j_crazydice_moon"] = true,
        ["j_crazydice_neko"] = true,
        ["j_crazydice_paint"] = true,
        ["j_crazydice_percentage"] = true,
        ["j_crazydice_punch"] = true,
        ["j_crazydice_puzzle"] = true,
        ["j_crazydice_reject"] = true,
        ["j_crazydice_sun"] = true,
        ["j_crazydice_tax"] = true,
        ["j_crazydice_tower"] = true,
        ["j_crazydice_wood"] = true
    },
})

SMODS.ObjectType({
    key = "crazydice_epicdice",
    cards = {
        ["j_crazydice_arcade"] = true,
        ["j_crazydice_gold"] = true,
        ["j_crazydice_greedydice"] = true,
        ["j_crazydice_metal"] = true,
        ["j_crazydice_paint"] = true,
        ["j_crazydice_percentage"] = true,
        ["j_crazydice_sun"] = true
    },
})

SMODS.ObjectType({
    key = "crazydice_legendarydice",
    cards = {
        ["j_crazydice_blossom"] = true,
        ["j_crazydice_clone"] = true,
        ["j_crazydice_dicedice"] = true,
        ["j_crazydice_magic"] = true,
        ["j_crazydice_moon"] = true,
        ["j_crazydice_reject"] = true
    },
})

SMODS.ObjectType({
    key = "crazydice_raredice",
    cards = {
        ["j_crazydice_bomb"] = true,
        ["j_crazydice_decay"] = true,
        ["j_crazydice_generator"] = true,
        ["j_crazydice_luck"] = true,
        ["j_crazydice_neko"] = true,
        ["j_crazydice_punch"] = true,
        ["j_crazydice_puzzle"] = true,
        ["j_crazydice_tax"] = true,
        ["j_crazydice_tower"] = true
    },
})

SMODS.ObjectType({
    key = "crazydice_commondice",
    cards = {
        ["j_crazydice_chance"] = true,
        ["j_crazydice_electric"] = true,
        ["j_crazydice_fast"] = true,
        ["j_crazydice_ice"] = true,
        ["j_crazydice_wood"] = true
    },
})

SMODS.ObjectType({
    key = "crazydice_nekoform",
    cards = {
        ["j_crazydice_nekoblackform"] = true,
        ["j_crazydice_nekowhiteform"] = true
    },
})


SMODS.current_mod.optional_features = function()
    return {
        cardareas = {} 
    }
end