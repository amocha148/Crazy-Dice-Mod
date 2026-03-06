
SMODS.Joker{ --Tower
    key = "tower",
    config = {
        extra = {
            WaitTime = 0
        }
    },
    loc_txt = {
        ['name'] = 'Tower',
        ['text'] = {
            [1] = 'After 3 rounds, {C:attention}sell{} this Dice',
            [2] = 'to spawn a {C:legendary}Legendary{} Dice.',
            [3] = '{C:inactive}[#1#/3]{}'
        },
        ['unlock'] = {
            [1] = 'Unlocked by default.'
        }
    },
    pos = {
        x = 7,
        y = 1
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
        
        return {vars = {card.ability.extra.WaitTime}}
    end,
    
    calculate = function(self, card, context)
        if context.end_of_round and context.game_over == false and context.main_eval  and not context.blueprint then
            return {
                func = function()
                    card.ability.extra.WaitTime = (card.ability.extra.WaitTime) + 1
                    return true
                end
            }
        end
        if context.selling_self  and not context.blueprint then
            if to_big((card.ability.extra.WaitTime or 0)) >= to_big(3) then
                return {
                    func = function()
                        
                        local created_joker = true
                        G.E_MANAGER:add_event(Event({
                            func = function()
                                local joker_card = SMODS.add_card({ set = 'crazydice_legendarydice' })
                                if joker_card then
                                    
                                    
                                end
                                
                                return true
                            end
                        }))
                        
                        if created_joker then
                            card_eval_status_text(context.blueprint_card or card, 'extra', nil, nil, nil, {message = localize('k_plus_joker'), colour = G.C.BLUE})
                        end
                        return true
                    end
                }
            end
        end
    end
}