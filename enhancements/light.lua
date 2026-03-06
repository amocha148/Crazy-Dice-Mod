
SMODS.Enhancement {
    key = 'light',
    pos = { x = 0, y = 0 },
    config = {
        extra = {
            totalchips = 0
        }
    },
    loc_txt = {
        name = 'Light',
        text = {
            [1] = 'Gains {C:chips}+#1# Chips{} when {C:attention}scored{},',
            [2] = 'then increases by {C:attention}7{}'
        }
    },
    atlas = 'CustomEnhancements',
    any_suit = false,
    replace_base_card = false,
    no_rank = false,
    no_suit = false,
    always_scores = false,
    unlocked = true,
    discovered = true,
    no_collection = false,
    weight = 5,
    loc_vars = function(self, info_queue, card)
        return {vars = {card.ability.extra.totalchips}}
    end,
    calculate = function(self, card, context)
        if context.main_scoring and context.cardarea == G.play then
            card.ability.extra.totalchips = (card.ability.extra.totalchips) + 7
        end
        if context.main_scoring and context.cardarea == G.play then
            return {
                chips = card.ability.extra.totalchips
            }
        end
    end
}