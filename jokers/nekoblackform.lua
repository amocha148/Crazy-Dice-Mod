
SMODS.Joker{ --Neko (Black Form)
    key = "nekoblackform",
    config = {
        extra = {
            dollars0 = 7
        }
    },
    loc_txt = {
        ['name'] = 'Neko (Black Form)',
        ['text'] = {
            [1] = 'Every hand, {C:money}+$7{}',
            [2] = 'for every {C:attention}White form{}.'
        },
        ['unlock'] = {
            [1] = 'Unlocked by default.'
        }
    },
    pos = {
        x = 6,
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
            if context.other_joker.config.center.key == "j_crazydice_nekowhiteform" then
                return {
                    
                    func = function()
                        
                        local current_dollars = G.GAME.dollars
                        local target_dollars = G.GAME.dollars + 7
                        local dollar_value = target_dollars - current_dollars
                        ease_dollars(dollar_value)
                        card_eval_status_text(context.blueprint_card or card, 'extra', nil, nil, nil, {message = "+"..tostring(7), colour = G.C.MONEY})
                        return true
                    end
                }
            end
        end
    end
}