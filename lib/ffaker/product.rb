# frozen_string_literal: true

module FFaker
  # Generates product brands, names and model numbers.
  module Product
    extend ModuleUtils
    extend self

    B2 = %w[nix cell sync func balt sche pod].freeze
    VOWELS = %w[a e i o u ou ie y io].freeze
    START  = %w[tr br p ph].freeze
    SUFFIX = %w[ck ns nce nt st ne re ffe ph].freeze
    ADDON  = %w[wood forge func].freeze

    # A made-up brand name.
    #
    # @return [String]
    # @example
    #   FFaker::Product.brand #=> "Aquacell"
    def brand
      case rand(0..11)
      when (0..4) then fetch_sample(B1) + fetch_sample(B2)
      when (5..10)
        [
          fetch_sample(START), fetch_sample(VOWELS), fetch_sample(SUFFIX),
          rand(0..1).zero? ? fetch_sample(ADDON) : nil
        ].join.capitalize
      when 11 then letters(2..3).to_s
      end
    end

    # A product name of one or two adjectives and a noun.
    #
    # @return [String]
    # @example
    #   FFaker::Product.product_name #=> "GPS Lifter"
    def product_name
      return "#{fetch_sample(ADJ)} #{fetch_sample(NOUN)}" if rand(0..1).zero?

      "#{[fetch_sample(ADJ), fetch_sample(ADJ)].uniq.join(' ')} #{fetch_sample(NOUN)}"
    end

    # A brand followed by a product name.
    #
    # @return [String]
    # @example
    #   FFaker::Product.product #=> "Brifunc Output Dummy Groove"
    def product
      "#{brand} #{product_name}"
    end

    # A string of random uppercase letters.
    #
    # @param count [Integer, Range] Number of letters, or a range to pick it from.
    # @return [String]
    # @example
    #   FFaker::Product.letters(3)    #=> "VCT"
    #   FFaker::Product.letters(1..4) #=> "QZVE"
    def letters(count)
      max = count.is_a?(Range) ? fetch_sample(count.to_a) : count
      (0...max).map { fetch_sample(LETTERS).upcase }.join
    end

    # A model number, such as "T14" or "AB-1234".
    #
    # @return [String]
    # @example
    #   FFaker::Product.model #=> "O-1439"
    def model
      return "#{fetch_sample(LETTERS).upcase}#{rand(90)}" if rand(0..1).zero? # N90

      "#{letters(1..rand(1..2))}-#{rand(9900)}" # N-9400
    end
  end
end
