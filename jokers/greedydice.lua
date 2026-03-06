
SMODS.Joker{ --Greedy Dice
    key = "greedydice",
    config = {
        extra = {
            hand_size_increase = '2',
            dollars0 = 5
        }
    },
    loc_txt = {
        ['name'] = 'Greedy Dice',
        ['text'] = {
            [1] = '{C:attention}+2{} hand size, {C:money}-$5{} every round.'
        },
        ['unlock'] = {
            [1] = 'Unlocked by default.'
        }
    },
    pos = {
        x = 8,
        y = 2
    },
    display_size = {
        w = 71 * 1, 
        h = 95 * 1
    },
    cost = 5,
    rarity = "crazydice_dice",
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    unlocked = true,
    discovered = true,
    atlas = 'CustomJokers',
    pools = { ["crazydice_crazydice_jokers"] = true, ["crazydice_realdice"] = true, ["crazydice_epicdice"] = true },
    
    calculate = function(self, card, context)
        if context.end_of_round and context.game_over == false and context.main_eval  then
            return {
                
                func = function()
                    
                    local current_dollars = G.GAME.dollars
                    local target_dollars = G.GAME.dollars - 5
                    local dollar_value = target_dollars - current_dollars
                    ease_dollars(dollar_value)
                    card_eval_status_text(context.blueprint_card or card, 'extra', nil, nil, nil, {message = "-$5", colour = G.C.MONEY})
                    return true
                end
            }
        end
    end,
    
    add_to_deck = function(self, card, from_debuff)
        G.hand:change_size(2)
    end,
    
    remove_from_deck = function(self, card, from_debuff)
        G.hand:change_size(-2)
    end
}