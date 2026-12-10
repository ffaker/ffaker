# frozen_string_literal: true

module FFaker
  # Generates board game titles, categories and mechanics.
  module Game
    extend ModuleUtils
    extend self

    # A board game title.
    #
    # @return [String]
    # @example
    #   FFaker::Game.title #=> "Codename: First Pickpocket"
    def title
      case rand(0..1)
      when 0 then simple_title
      when 1 then title_with_prefix
      end
    end

    # A board game category.
    #
    # @return [String]
    # @example
    #   FFaker::Game.category #=> "Spies/Secret Agents"
    def category
      fetch_sample(CATEGORY)
    end

    # A board game mechanic.
    #
    # @return [String]
    # @example
    #   FFaker::Game.mechanic #=> "Market"
    def mechanic
      fetch_sample(MECHANIC)
    end

    private

    def simple_title
      "#{fetch_sample(ADJ_AND_ADV)} #{fetch_sample(NOUNS)}"
    end

    def title_with_prefix
      "#{fetch_sample(PREFIXES)} #{simple_title}"
    end
  end
end
