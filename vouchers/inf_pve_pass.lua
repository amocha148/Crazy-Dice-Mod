
SMODS.Voucher {
    key = 'inf_pve_pass',
    pos = { x = 1, y = 0 },
    config = { 
        extra = {
            item_rate0 = 0.1,
            item_rate0 = 10
        } 
    },
    loc_txt = {
        name = 'Inf PvE Pass',
        text = {
            [1] = 'Makes Buff Dice and Dice',
            [2] = 'more likely to {C:attention}appear{} in Shop.'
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
    requires = {'v_crazydice_buff_pass'},
    atlas = 'CustomVouchers',
    redeem = function(self, card)
        return {
            
            G.E_MANAGER:add_event(Event({
                func = function()
                    G.GAME.dice_mod = 0.1               
                    return true
                end
            })),
            extra = {
                
                G.E_MANAGER:add_event(Event({
                    func = function()
                        G.GAME.buff_dice_rate = 10               
                        return true
                    end
                })),
                colour = G.C.BLUE
            }
        }
    end
}