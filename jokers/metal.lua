
SMODS.Joker{ --Metal
    key = "metal",
    config = {
        extra = {
            xmult0 = 1.5,
            xchips0 = 1.5
        }
    },
    loc_txt = {
        ['name'] = 'Metal',
        ['text'] = {
            [1] = 'When there are less than {C:attention}4 Jokers{},',
            [2] = 'each card scored gives',
            [3] = '{X:chips,C:white}X1.5{} Chips and {X:mult,C:white}X1.5{} Mult.'
        },
        ['unlock'] = {
            [1] = 'Unlocked by default.'
        }
    },
    pos = {
        x = 3,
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
    pools = { ["crazydice_crazydice_jokers"] = true, ["crazydice_realdice"] = true, ["crazydice_epicdice"] = true },
    
    calculate = function(self, card, context)
        if context.individual and context.cardarea == G.play  then
            if to_big(#G.jokers.cards) < to_big(4) then
                return {
                    Xmult = 1.5,
                    extra = {
                        x_chips = 1.5,
                        colour = G.C.DARK_EDITION
                    }
                }
            end
        end
    end
}