
SMODS.Joker{ --Neko
    key = "neko",
    config = {
        extra = {
        }
    },
    loc_txt = {
        ['name'] = 'Neko',
        ['text'] = {
            [1] = '{C:attention}Sell{} to enter either the',
            [2] = '{C:attention}White{} or the {C:attention}Black{} form.'
        },
        ['unlock'] = {
            [1] = 'Unlocked by default.'
        }
    },
    pos = {
        x = 5,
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
    
    calculate = function(self, card, context)
        if context.selling_self  and not context.blueprint then
            return {
                func = function()
                    
                    local created_joker = true
                    G.E_MANAGER:add_event(Event({
                        func = function()
                            local joker_card = SMODS.add_card({ set = 'crazydice_nekoform' })
                            if joker_card then
                                joker_card:set_edition("e_negative", true)
                                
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
}