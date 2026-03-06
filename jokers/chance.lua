
SMODS.Joker{ --Chance
    key = "chance",
    config = {
        extra = {
            odds = 16,
            dollars0 = 2
        }
    },
    loc_txt = {
        ['name'] = 'Chance',
        ['text'] = {
            [1] = '{C:green}#1# in 16{} chance for {X:money,C:white}$X2{}.',
            [2] = 'LET\'S GO GAMBLING!!'
        },
        ['unlock'] = {
            [1] = 'Unlocked by default.'
        }
    },
    pos = {
        x = 0,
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
    pools = { ["crazydice_crazydice_jokers"] = true, ["crazydice_realdice"] = true, ["crazydice_commondice"] = true },
    
    loc_vars = function(self, info_queue, card)
        
        local new_numerator, new_denominator = SMODS.get_probability_vars(card, 1, card.ability.extra.odds, 'j_crazydice_chance') 
        return {vars = {new_numerator, new_denominator}}
    end,
    
    calculate = function(self, card, context)
        if context.cardarea == G.jokers and context.joker_main  then
            if true then
                if SMODS.pseudorandom_probability(card, 'group_0_ad235b80', 1, card.ability.extra.odds, 'j_crazydice_chance', false) then
                    SMODS.calculate_effect({
                        func = function()
                            
                            local current_dollars = G.GAME.dollars
                            local target_dollars = G.GAME.dollars * 2
                            local dollar_value = target_dollars - current_dollars
                            ease_dollars(dollar_value)
                            card_eval_status_text(context.blueprint_card or card, 'extra', nil, nil, nil, {message = "X"..tostring(2), colour = G.C.MONEY})
                            return true
                        end}, card)
                    end
                end
            end
        end
    }