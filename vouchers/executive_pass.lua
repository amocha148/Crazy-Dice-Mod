
SMODS.Voucher {
    key = 'executive_pass',
    pos = { x = 0, y = 0 },
    config = { 
        extra = {
            item_rate0 = 4
        } 
    },
    loc_txt = {
        name = 'Executive Pass',
        text = {
            [1] = 'Allows Buff Dice to {C:attention}appear{} in Shop.'
        },
        unlock = {
            [1] = 'Unlocked by default.'
        }
    },
    cost = 10,
    unlocked = true,
    discovered = true,
    no_collection = false,
    can_repeat_soul = false,
    atlas = 'CustomVouchers',
    redeem = function(self, card)
        return {
            
            G.E_MANAGER:add_event(Event({
                func = function()
                    G.GAME.buff_dice_rate = 4               
                    return true
                end
            }))
        }
    end
}