
SMODS.Seal {
    key = 'treasure',
    pos = { x = 1, y = 0 },
    config = {
        extra = {
            dollars0 = 1.5
        }
    },
    badge_colour = HEX('000000'),
    loc_txt = {
        name = 'Treasure',
        label = 'Treasure',
        text = {
            [1] = '{X:money,C:white}X1.5{} Money'
        }
    },
    atlas = 'CustomSeals',
    unlocked = true,
    discovered = true,
    no_collection = false,
    calculate = function(self, card, context)
        if context.main_scoring and context.cardarea == G.play then
            return {
                
                func = function()
                    
                    local current_dollars = G.GAME.dollars
                    local target_dollars = G.GAME.dollars * 1.5
                    local dollar_value = target_dollars - current_dollars
                    ease_dollars(dollar_value)
                    card_eval_status_text(card, 'extra', nil, nil, nil, {message = "X"..tostring(1.5), colour = G.C.MONEY})
                    return true
                end
            }
        end
    end
}