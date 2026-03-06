SMODS.Rarity {
    key = "dice",
    pools = {
        ["Joker"] = true
    },
    default_weight = 0.05,
    badge_colour = HEX('1d2f41'),
    loc_txt = {
        name = "Dice"
    },
    get_weight = function(self, weight, object_type)
        return weight
    end,
}

SMODS.Rarity {
    key = "dice_active_ability",
    pools = {
        ["Joker"] = true
    },
    default_weight = 0,
    badge_colour = HEX('000000'),
    loc_txt = {
        name = "Dice (Active Ability)"
    },
    get_weight = function(self, weight, object_type)
        return weight
    end,
}