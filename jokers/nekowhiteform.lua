
SMODS.Joker{ --Neko (White Form)
    key = "nekowhiteform",
    config = {
        extra = {
            xchips0 = 1.7
        }
    },
    loc_txt = {
        ['name'] = 'Neko (White Form)',
        ['text'] = {
            [1] = 'Every hand, {X:chips,C:white}X1.7{} Chips',
            [2] = 'for every {C:attention}Black form{}.'
        },
        ['unlock'] = {
            [1] = 'Unlocked by default.'
        }
    },
    pos = {
        x = 7,
        y = 2
    },
    display_size = {
        w = 71 * 1, 
        h = 95 * 1
    },
    cost = 5,
    rarity = "crazydice_dice_active_ability",
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    unlocked = true,
    discovered = true,
    atlas = 'CustomJokers',
    pools = { ["crazydice_crazydice_jokers"] = true, ["crazydice_nekoform"] = true },
    
    set_ability = function(self, card, initial)
        card:set_edition("e_negative", true)
    end,
    
    calculate = function(self, card, context)
        if context.other_joker  then
            if context.other_joker.config.center.key == "j_crazydice_nekoblackform" then
                return {
                    x_chips = 1.7
                }
            end
        end
    end
}