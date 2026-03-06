
SMODS.Joker{ --Luck
    key = "luck",
    config = {
        extra = {
            sevenscounter = 0
        }
    },
    loc_txt = {
        ['name'] = 'Luck',
        ['text'] = {
            [1] = 'Create {C:attention}Oops! All 6s{} when sold',
            [2] = 'if 10 or more {C:attention}7s{}',
            [3] = 'have been scored',
            [4] = '{C:inactive} #1# scored{}'
        },
        ['unlock'] = {
            [1] = 'Unlocked by default.'
        }
    },
    pos = {
        x = 1,
        y = 3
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
    pools = { ["crazydice_crazydice_jokers"] = true, ["crazydice_realdice"] = true, ["crazydice_raredice"] = true },
    
    loc_vars = function(self, info_queue, card)
        
        return {vars = {card.ability.extra.sevenscounter}}
    end,
    
    calculate = function(self, card, context)
        if context.individual and context.cardarea == G.play  and not context.blueprint then
            if context.other_card:get_id() == 7 then
                card.ability.extra.sevenscounter = (card.ability.extra.sevenscounter) + 1
            end
        end
        if context.selling_self  then
            if to_big((card.ability.extra.sevenscounter or 0)) >= to_big(10) then
                return {
                    func = function()
                        
                        local created_joker = true
                        G.E_MANAGER:add_event(Event({
                            func = function()
                                local joker_card = SMODS.add_card({ set = 'Joker', key = 'j_oops' })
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