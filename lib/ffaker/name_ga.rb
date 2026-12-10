# frozen_string_literal: true

module FFaker
  # Generates names from Gambia West Africa
  # Source: http://www.columbia.edu/~msj42/Common%20Gambian%20First%20Names.htm
  module NameGA
    extend ModuleUtils
    extend self

    LAST_NAMES = %w[jammeh ceesay].freeze

    # A female first name.
    #
    # @return [String]
    # @example
    #   FFaker::NameGA.first_name_female #=> "Ndiabou"
    def first_name_female
      fetch_sample(FIRST_NAMES_FEMALE)
    end

    # A male first name.
    #
    # @return [String]
    # @example
    #   FFaker::NameGA.first_name_male #=> "Balla"
    def first_name_male
      fetch_sample(FIRST_NAMES_MALE)
    end

    # A last name.
    #
    # @return [String]
    # @example
    #   FFaker::NameGA.last_name #=> "jammeh"
    def last_name
      fetch_sample(LAST_NAMES)
    end

    # A male first name followed by a last name.
    #
    # @return [String]
    # @example
    #   FFaker::NameGA.name_male #=> "Theodore ceesay"
    def name_male
      "#{first_name_male} #{last_name}"
    end

    # A female first name followed by a last name.
    #
    # @return [String]
    # @example
    #   FFaker::NameGA.name_female #=> "Abie ceesay"
    def name_female
      "#{first_name_female} #{last_name}"
    end

    # A female or male first name followed by a last name.
    #
    # @return [String]
    # @example
    #   FFaker::NameGA.name #=> "Kaani jammeh"
    def name
      case rand(0..1)
      when 1 then name_male
      else name_female
      end
    end
  end
end
