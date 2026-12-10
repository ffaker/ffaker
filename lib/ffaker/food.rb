# frozen_string_literal: true

module FFaker
  # Generates food and ingredient names.
  module Food
    extend ModuleUtils
    extend self

    # A cooking ingredient.
    #
    # @return [String]
    # @example
    #   FFaker::Food.ingredient #=> "Grouse"
    def ingredient
      send(%w[vegetable fruit meat herb_or_spice][rand 4])
    end

    # A vegetable.
    #
    # @return [String]
    # @example
    #   FFaker::Food.vegetable #=> "Garlic"
    def vegetable
      fetch_sample(VEGETABLE)
    end

    # A fruit.
    #
    # @return [String]
    # @example
    #   FFaker::Food.fruit #=> "Dragonfruit"
    def fruit
      fetch_sample(FRUIT)
    end

    # A meat.
    #
    # @return [String]
    # @example
    #   FFaker::Food.meat #=> "Opossum"
    def meat
      fetch_sample(MEAT)
    end

    # A herb or spice.
    #
    # @return [String]
    # @example
    #   FFaker::Food.herb_or_spice #=> "Savory Summer Leaf"
    def herb_or_spice
      fetch_sample(HERB_SPICE)
    end
  end
end
