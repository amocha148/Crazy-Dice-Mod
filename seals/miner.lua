
SMODS.Seal {
    key = 'miner',
    pos = { x = 0, y = 0 },
    badge_colour = HEX('000000'),
    loc_txt = {
        name = 'Miner',
        label = 'Miner',
        text = {
            [1] = 'When discarded, {C:attention}destroy this card{}.'
        }
    },
    atlas = 'CustomSeals',
    unlocked = true,
    discovered = true,
    no_collection = false,
    sound = { sound = "slice1", per = 1.2, vol = 0.4 },
    calculate = function(self, card, context)
        if context.discard and context.other_card == card then
            return {
                remove = true
            }
        end
    end
}