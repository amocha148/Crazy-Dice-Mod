
SMODS.Joker{ --Tax
    key = "tax",
    config = {
        extra = {
            jokercount = 0
        }
    },
    loc_txt = {
        ['name'] = 'Tax',
        ['text'] = {
            [1] = 'Lose {C:money}$1{} for every {C:attention}Joker{} owned at',
            [2] = 'the end of each round, and gain',
            [3] = '{C:money}$2{} of {C:attention}sell value{} for every dollar {C:attention}lost{}.'
        },
        ['unlock'] = {
            [1] = 'Unlocked by default.'
        }
    },
    pos = {
        x = 1,
        y = 2
    },
    display_size = {
        w = 71 * 1, 
        h = 95 * 1
    },
    cost = 5,
    rarity = "crazydice_dice",
    blueprint_compat = false,
    eternal_compat = true,
    perishable_compat = true,
    unlocked = true,
    discovered = true,
    atlas = 'CustomJokers',
    pools = { ["crazydice_crazydice_jokers"] = true, ["crazydice_realdice"] = true, ["crazydice_raredice"] = true },
    
    loc_vars = function(self, info_queue, card)
        
        return {vars = {#(G.jokers and (G.jokers and G.jokers.cards or {}) or {})}}
    end,
    
    calculate = function(self, card, context)
        if context.end_of_round and context.game_over == false and context.main_eval  and not context.blueprint then
            return {
                
                func = function()
                    
                    local current_dollars = G.GAME.dollars
                    local target_dollars = G.GAME.dollars - #(G.jokers and G.jokers.cards or {})
                    local dollar_value = target_dollars - current_dollars
                    ease_dollars(dollar_value)
                    card_eval_status_text(context.blueprint_card or card, 'extra', nil, nil, nil, {message = "-"..tostring(#(G.jokers and G.jokers.cards or {})), colour = G.C.MONEY})
                    return true
                end,
                extra = {
                    func = function()local my_pos = nil
                        for i = 1, #G.jokers.cards do
                            if G.jokers.cards[i] == card then
                                my_pos = i
                                break
                            end
                        end
                        local target_card = G.jokers.cards[my_pos]
                        target_card.ability.extra_value = (card.ability.extra_value or 0) + (#(G.jokers and G.jokers.cards or {})) * 2
                        target_card:set_cost()
                        return true
                    end,
                    message = "+"..tostring((#(G.jokers and G.jokers.cards or {})) * 2).." Sell Value",
                    colour = G.C.MONEY
                }
            }
        end
    end
}