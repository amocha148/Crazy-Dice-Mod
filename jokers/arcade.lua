
SMODS.Joker{ --Arcade
    key = "arcade",
    config = {
        extra = {
            ChipStacks = 15,
            ShowStacks = 1,
            MultStacks = 2
        }
    },
    loc_txt = {
        ['name'] = 'Arcade',
        ['text'] = {
            [1] = 'When a card is {C:attention}sold{}, gain',
            [2] = '1 Stack. Each Stack is',
            [3] = '{C:chips}+5 Chips{} and {C:mult}+1 Mult{}.',
            [4] = 'You have {C:attention}#2# Stacks.{}'
        },
        ['unlock'] = {
            [1] = 'Unlocked by default.'
        }
    },
    pos = {
        x = 2,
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
    
    loc_vars = function(self, info_queue, card)
        
        return {vars = {card.ability.extra.ChipStacks, card.ability.extra.ShowStacks, card.ability.extra.MultStacks}}
    end,
    
    calculate = function(self, card, context)
        if context.cardarea == G.jokers and context.joker_main  then
            return {
                chips = card.ability.extra.ChipStacks,
                extra = {
                    mult = card.ability.extra.MultStacks
                }
            }
        end
        if context.selling_card  and not context.blueprint then
            return {
                func = function()
                    card.ability.extra.ChipStacks = (card.ability.extra.ChipStacks) + 5
                    return true
                end,
                extra = {
                    func = function()
                        card.ability.extra.ShowStacks = (card.ability.extra.ShowStacks) + 1
                        return true
                    end,
                    message = "+1 Stack",
                    colour = G.C.GREEN,
                    extra = {
                        func = function()
                            card.ability.extra.MultStacks = (card.ability.extra.MultStacks) + 1
                            return true
                        end,
                        colour = G.C.GREEN
                    }
                }
            }
        end
    end
}