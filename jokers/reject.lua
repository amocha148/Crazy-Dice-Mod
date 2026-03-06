
SMODS.Joker{ --Reject
    key = "reject",
    config = {
        extra = {
            rejectstack = 1
        }
    },
    loc_txt = {
        ['name'] = 'Reject',
        ['text'] = {
            [1] = 'When a hand is {C:attention}played{},',
            [2] = 'Gain {X:red,C:white}X0.7{} Mult.',
            [3] = 'Currently at {X:red,C:white}X#1# {} Mult'
        },
        ['unlock'] = {
            [1] = 'Unlocked by default.'
        }
    },
    pos = {
        x = 8,
        y = 1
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
    pools = { ["crazydice_crazydice_jokers"] = true, ["crazydice_realdice"] = true, ["crazydice_legendarydice"] = true },
    
    loc_vars = function(self, info_queue, card)
        
        return {vars = {card.ability.extra.rejectstack}}
    end,
    
    calculate = function(self, card, context)
        if context.cardarea == G.jokers and context.joker_main  then
            local rejectstack_value = card.ability.extra.rejectstack
            card.ability.extra.rejectstack = (card.ability.extra.rejectstack) + 0.7
            return {
                Xmult = rejectstack_value
            }
        end
    end
}