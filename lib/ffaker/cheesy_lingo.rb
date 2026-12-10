# frozen_string_literal: true

module FFaker
  # Generates cheese-themed placeholder text.
  module CheesyLingo
    # Born during RailsGirls Summer of Code 2015. Team Cheesy says Hi!

    extend ModuleUtils
    extend self

    TITLE_1 = %w[Sharp Soft Nutty Smokey Melting Cheeky Fat Dutch Grated Cheesed Milky].freeze
    TITLE_2 = %w[Gouda Affineurs Alpine Sheep Cows Brie Goats Coulommiers Dairy].freeze

    # A cheese-themed title.
    #
    # @return [String]
    # @example
    #   FFaker::CheesyLingo.title #=> "Grated Alpine"
    def title
      "#{fetch_sample(TITLE_1)} #{fetch_sample(TITLE_2)}"
    end

    # A cheese-related word.
    #
    # @return [String]
    # @example
    #   FFaker::CheesyLingo.word #=> "Gouda"
    def word
      fetch_sample(CHEESY_WORDS)
    end

    # An array of cheese-related words.
    #
    # @param count [Integer] Number of words.
    # @return [Array<String>]
    # @example
    #   FFaker::CheesyLingo.words #=> ["Gouda", "milk", "Emmentaler", "cheesecake", "alpine"]
    def words(count = 5)
      fetch_sample(CHEESY_WORDS, count: count)
    end

    # A cheese-themed sentence.
    #
    # @return [String]
    # @example
    #   FFaker::CheesyLingo.sentence #=> "Cut the cheesewashed curd cheesetaste and texture in all colours."
    def sentence
      "#{[
        fetch_sample(CHEESY_PHRASES).capitalize,
        fetch_sample(CHEESY_PHRASES),
        fetch_sample(CHEESY_PHRASES)
      ].join}."
    end

    # A paragraph made of cheese-themed phrases.
    #
    # @param number_of_phrases [Integer] Number of phrases.
    # @return [String]
    # @example
    #   FFaker::CheesyLingo.paragraph #=> "It is blue sky thinking salt, pepper, mustard and vinegar a good alternat..."
    def paragraph(number_of_phrases = 10)
      p = +fetch_sample(CHEESY_PHRASES).capitalize
      (number_of_phrases - 1).times { p << " #{fetch_sample(CHEESY_PHRASES)}" }
      p << '.'
    end
  end
end
