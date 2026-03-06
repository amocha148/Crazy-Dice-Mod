
SMODS.Joker{ --Puzzle
    key = "puzzle",
    config = {
        extra = {
            xchips0 = 1.3,
            xchips = 1.3
        }
    },
    loc_txt = {
        ['name'] = 'Puzzle',
        ['text'] = {
            [1] = 'When there are {C:attention}more{} than 6 {C:attention}Jokers{},',
            [2] = 'each{C:attention} Joker{} gives {X:chips,C:white}X1.3 {} Chips.'
        },
        ['unlock'] = {
            [1] = 'Unlocked by default.'
        }
    },
    pos = {
        x = 9,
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
    pools = { ["crazydice_crazydice_jokers"] = true, ["crazydice_realdice"] = true, ["crazydice_raredice"] = true },
    
    calculate = function(self, card, context)
        if context.other_joker  then
            if to_big(#G.jokers.cards) > to_big(6) then
                return {
                    x_chips = 1.3
                }
            end
        end
        if context.cardarea == G.jokers and context.joker_main  then
            if to_big(#G.jokers.cards) > to_big(6) then
                return {
                    x_chips = 1.3
                }
            end
        end
    end
}