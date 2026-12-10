# frozen_string_literal: true

module FFaker
  # Generates food names in Polish.
  module FoodPL
    extend ModuleUtils
    extend self

    # Any food item.
    #
    # @return [String]
    # @example
    #   FFaker::FoodPL.food #=> "konfitura"
    def food
      case rand(0..1)
      when 0 then processed
      when 1 then unprocessed
      end
    end

    # A processed food.
    #
    # @return [String]
    # @example
    #   FFaker::FoodPL.processed #=> "konfitura"
    def processed
      case rand(0..2)
      when 0 then fermented
      when 1 then diary
      when 2 then preserves
      end
    end

    # An unprocessed food.
    #
    # @return [String]
    # @example
    #   FFaker::FoodPL.unprocessed #=> "liście laurowe"
    def unprocessed
      case rand(0..4)
      when 0 then vegetable
      when 1 then fruit
      when 2 then herb
      when 3 then spice
      when 4 then meat
      end
    end

    # A vegetable.
    #
    # @return [String]
    # @example
    #   FFaker::FoodPL.vegetable #=> "roszponka"
    def vegetable
      fetch_sample(VEGETABLES)
    end

    # A fruit.
    #
    # @return [String]
    # @example
    #   FFaker::FoodPL.fruit #=> "brzoskwinia"
    def fruit
      fetch_sample(FRUITS)
    end

    # A herb.
    #
    # @return [String]
    # @example
    #   FFaker::FoodPL.herb #=> "trawa cytrynowa"
    def herb
      fetch_sample(HERBS)
    end

    # A spice.
    #
    # @return [String]
    # @example
    #   FFaker::FoodPL.spice #=> "kakao"
    def spice
      fetch_sample(SPICES)
    end

    # A meat.
    #
    # @return [String]
    # @example
    #   FFaker::FoodPL.meat #=> "cielęcina"
    def meat
      fetch_sample(MEATS)
    end

    # A fermented food.
    #
    # @return [String]
    # @example
    #   FFaker::FoodPL.fermented #=> "piwo"
    def fermented
      fetch_sample(FERMENTED)
    end

    # A dairy product.
    #
    # @return [String]
    # @example
    #   FFaker::FoodPL.diary #=> "ser żółty"
    def diary
      fetch_sample(DIARY)
    end

    # A preserved food.
    #
    # @return [String]
    # @example
    #   FFaker::FoodPL.preserves #=> "pesto"
    def preserves
      fetch_sample(PRESERVES)
    end
  end
end
