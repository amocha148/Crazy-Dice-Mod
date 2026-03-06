
SMODS.Joker{ --Fast
    key = "fast",
    config = {
        extra = {
            FastChips = 0,
            handsremaining = 0
        }
    },
    loc_txt = {
        ['name'] = 'Fast',
        ['text'] = {
            [1] = 'Scores {C:chips}+50 Chips{} for',
            [2] = 'every hand {C:attention}remaining{}.'
        },
        ['unlock'] = {
            [1] = 'Unlocked by default.'
        }
    },
    pos = {
        x = 3,
        y = 0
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
    pools = { ["crazydice_crazydice_jokers"] = true, ["crazydice_realdice"] = true, ["crazydice_commondice"] = true },
    
    loc_vars = function(self, info_queue, card)
        
        return {vars = {card.ability.extra.FastChips, ((G.GAME.current_round.hands_left or 0)) * 50}}
    end,
    
    calculate = function(self, card, context)
        if context.cardarea == G.jokers and context.joker_main  then
            return {
                chips = (G.GAME.current_round.hands_left) * 50
            }
        end
    end
}