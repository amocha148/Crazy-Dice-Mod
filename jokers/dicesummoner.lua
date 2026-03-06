
SMODS.Joker{ --Dice Summoner
    key = "dicesummoner",
    config = {
        extra = {
            Dp = 0,
            cost = 1
        }
    },
    loc_txt = {
        ['name'] = 'Dice Summoner',
        ['text'] = {
            [1] = 'Gains {C:attention}1 Dp{} when a card is {C:attention}sold{}.',
            [2] = 'Spawns a Dice at the end of the',
            [3] = '{C:attention}Ante{} if you have #2# or more {C:attention}Dp{}',
            [4] = 'and increases the cost by {C:attention}1{}.',
            [5] = 'Also activates {C:attention}Showman\'s Effect.',
            [6] = '{}{C:blue}You are at #1# Dp.{}'
        },
        ['unlock'] = {
            [1] = 'Unlocked by default.'
        }
    },
    pos = {
        x = 0,
        y = 0
    },
    display_size = {
        w = 71 * 1, 
        h = 95 * 1
    },
    cost = 8,
    rarity = 3,
    blueprint_compat = false,
    eternal_compat = true,
    perishable_compat = true,
    unlocked = true,
    discovered = true,
    atlas = 'CustomJokers',
    pools = { ["crazydice_crazydice_jokers"] = true },
    
    loc_vars = function(self, info_queue, card)
        
        return {vars = {card.ability.extra.Dp, card.ability.extra.cost}}
    end,
    
    calculate = function(self, card, context)
        if context.selling_card  then
            return {
                func = function()
                    card.ability.extra.Dp = (card.ability.extra.Dp) + 1
                    return true
                end
            }
        end
        if context.end_of_round and context.main_eval and G.GAME.blind.boss  then
            if to_big((card.ability.extra.Dp or 0)) >= to_big(card.ability.extra.cost) then
                local cost_value = card.ability.extra.cost
                return {
                    func = function()
                        card.ability.extra.Dp = math.max(0, (card.ability.extra.Dp) - card.ability.extra.cost)
                        return true
                    end,
                    extra = {
                        func = function()
                            
                            local created_joker = true
                            G.E_MANAGER:add_event(Event({
                                func = function()
                                    local joker_card = SMODS.add_card({ set = 'crazydice_realdice' })
                                    if joker_card then
                                        
                                        
                                    end
                                    
                                    return true
                                end
                            }))
                            
                            if created_joker then
                                card_eval_status_text(context.blueprint_card or card, 'extra', nil, nil, nil, {message = localize('k_plus_joker'), colour = G.C.BLUE})
                            end
                            return true
                        end,
                        colour = G.C.BLUE,
                        extra = {
                            func = function()
                                card.ability.extra.cost = (card.ability.extra.cost) + 1
                                return true
                            end,
                            colour = G.C.GREEN
                        }
                    }
                }
            end
        end
        if context.other_joker  then
            if context.other_joker.config.center.key == "j_crazydice_dicedice" then
                return {
                    func = function()
                        card.ability.extra.cost = math.max(0, (card.ability.extra.cost) - 1)
                        return true
                    end
                }
            end
        end
    end,
    
    add_to_deck = function(self, card, from_debuff)
        -- Showman effect enabled (allow duplicate cards)
    end,
    
    remove_from_deck = function(self, card, from_debuff)
        -- Showman effect disabled
    end
}


local smods_showman_ref = SMODS.showman
function SMODS.showman(card_key)
    if next(SMODS.find_card("j_crazydice_dicesummoner")) then
        return true
    end
    return smods_showman_ref(card_key)
end