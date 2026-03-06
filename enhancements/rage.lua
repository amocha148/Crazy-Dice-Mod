
SMODS.Enhancement {
    key = 'rage',
    pos = { x = 1, y = 0 },
    config = {
        extra = {
            totalmult = 0
        }
    },
    loc_txt = {
        name = 'Rage',
        text = {
            [1] = 'Gains {C:mult}+#1# Mult{} when {C:attention}scored{},',
            [2] = 'then increases by {C:attention}1{}'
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
        return {vars = {card.ability.extra.totalmult}}
    end,
    calculate = function(self, card, context)
        if context.main_scoring and context.cardarea == G.play then
            card.ability.extra.totalmult = (card.ability.extra.totalmult) + 1
        end
        if context.main_scoring and context.cardarea == G.play then
            return {
                mult = card.ability.extra.totalmult
            }
        end
    end
}