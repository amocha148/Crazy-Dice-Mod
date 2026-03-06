
SMODS.Joker{ --Imitator
    key = "imitator",
    config = {
        extra = {
        }
    },
    loc_txt = {
        ['name'] = 'Imitator',
        ['text'] = {
            [1] = '{C:attention}Duplicates{} 2 consumables held when {C:attention}sold{}.',
            [2] = 'The copies are {C:dark_edition}Negative{}.'
        },
        ['unlock'] = {
            [1] = 'Unlocked by default.'
        }
    },
    pos = {
        x = 2,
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
    pools = { ["crazydice_crazydice_jokers"] = true },
    
    calculate = function(self, card, context)
        if context.selling_self  and not context.blueprint then
            return {
                func = function()
                    local target_cards = {}
                    for i, consumable in ipairs(G.consumeables.cards) do
                        table.insert(target_cards, consumable)
                    end
                    if #target_cards > 0  then
                        local card_to_copy = pseudorandom_element(target_cards, pseudoseed('copy_consumable'))
                        
                        G.E_MANAGER:add_event(Event({
                            func = function()
                                local copied_card = copy_card(card_to_copy)
                                copied_card:set_edition("e_negative", true)
                                copied_card:add_to_deck()
                                G.consumeables:emplace(copied_card)
                                
                                return true
                            end
                        }))
                        card_eval_status_text(context.blueprint_card or card, 'extra', nil, nil, nil, {message = "Copied Consumable!", colour = G.C.GREEN})
                    end
                    return true
                end,
                extra = {
                    func = function()
                        local target_cards = {}
                        for i, consumable in ipairs(G.consumeables.cards) do
                            table.insert(target_cards, consumable)
                        end
                        if #target_cards > 0  then
                            local card_to_copy = pseudorandom_element(target_cards, pseudoseed('copy_consumable'))
                            
                            G.E_MANAGER:add_event(Event({
                                func = function()
                                    local copied_card = copy_card(card_to_copy)
                                    copied_card:set_edition("e_negative", true)
                                    copied_card:add_to_deck()
                                    G.consumeables:emplace(copied_card)
                                    
                                    return true
                                end
                            }))
                            card_eval_status_text(context.blueprint_card or card, 'extra', nil, nil, nil, {message = "Copied Consumable!", colour = G.C.GREEN})
                        end
                        return true
                    end,
                    colour = G.C.GREEN
                }
            }
        end
    end
}