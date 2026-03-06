
SMODS.Joker{ --Explosive
    key = "explosive",
    config = {
        extra = {
            Mult = 1
        }
    },
    loc_txt = {
        ['name'] = 'Explosive',
        ['text'] = {
            [1] = 'Scored {C:attention}#2#s{} are {C:attention}randomized{},',
            [2] = 'increasing the {C:mult}Mult{} value by {C:attention}0.05X{}.',
            [3] = '{C:attention}rank{} changes every round.',
            [4] = 'Currently at {X:mult,C:white}X#1# {} Mult'
        },
        ['unlock'] = {
            [1] = 'Unlocked by default.'
        }
    },
    pos = {
        x = 3,
        y = 3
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
        
        return {vars = {card.ability.extra.Mult, localize((G.GAME.current_round.Rank_card or {}).rank or 'Ace', 'ranks')}}
    end,
    
    set_ability = function(self, card, initial)
        G.GAME.current_round.Rank_card = { rank = 'Ace', id = 14 }
    end,
    
    calculate = function(self, card, context)
        if context.individual and context.cardarea == G.play  then
            if context.other_card:get_id() == 14 then
                card.ability.extra.Mult = (card.ability.extra.Mult) + 0.05
                local scored_card = context.other_card
                G.E_MANAGER:add_event(Event({
                    func = function()
                        
                        assert(SMODS.change_base(scored_card, nil, pseudorandom_element(SMODS.Ranks, 'edit_card_rank').key))
                        card_eval_status_text(scored_card, 'extra', nil, nil, nil, {message = "Card Modified!", colour = G.C.ORANGE})
                        return true
                    end
                }))
            end
        end
        if context.end_of_round and context.game_over == false and context.main_eval  then
            if G.playing_cards then
                local valid_Rank_cards = {}
                for _, v in ipairs(G.playing_cards) do
                    if not SMODS.has_no_rank(v) then
                        valid_Rank_cards[#valid_Rank_cards + 1] = v
                    end
                end
                if valid_Rank_cards[1] then
                    local Rank_card = pseudorandom_element(valid_Rank_cards, pseudoseed('Rank' .. G.GAME.round_resets.ante))
                    G.GAME.current_round.Rank_card.rank = Rank_card.base.value
                    G.GAME.current_round.Rank_card.id = Rank_card.base.id
                end
            end
        end
        if context.cardarea == G.jokers and context.joker_main  then
            return {
                Xmult = card.ability.extra.Mult
            }
        end
    end
}