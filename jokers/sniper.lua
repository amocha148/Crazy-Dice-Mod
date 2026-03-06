
SMODS.Joker{ --Sniper
    key = "sniper",
    config = {
        extra = {
            reload = 4,
            xchips0 = 3
        }
    },
    loc_txt = {
        ['name'] = 'Sniper',
        ['text'] = {
            [1] = '{X:chips,C:white}X3{} Chips every {C:attention}5{} hands.',
            [2] = '{C:inactive}#1# hands left{}'
        },
        ['unlock'] = {
            [1] = 'Unlocked by default.'
        }
    },
    pos = {
        x = 9,
        y = 2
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
    pools = { ["crazydice_crazydice_jokers"] = true },
    
    loc_vars = function(self, info_queue, card)
        
        return {vars = {card.ability.extra.reload}}
    end,
    
    calculate = function(self, card, context)
        if context.cardarea == G.jokers and context.joker_main  then
            if to_big((card.ability.extra.reload or 0)) == to_big(0) then
                card.ability.extra.reload = 4
                return {
                    x_chips = 3
                }
            elseif to_big((card.ability.extra.reload or 0)) ~= to_big(0) then
                card.ability.extra.reload = math.max(0, (card.ability.extra.reload) - 1)
            end
        end
    end
}