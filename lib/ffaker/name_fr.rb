# frozen_string_literal: true

module FFaker
  # The names & first names in this module were found at this url
  # https://github.com/fzaninotto/Faker/blob/master/src/Faker/Provider/fr_FR/Person.php
  module NameFR
    extend ModuleUtils
    extend self

    PREFIX = %w[de du le].freeze

    # randomized? (FRENCH)  prefix!
    #
    # @example
    #   FFaker::NameFR.prefix #=> "le"
    def prefix
      fetch_sample(PREFIX)
    end

    # A last name.
    #
    # @return [String]
    # @example
    #   FFaker::NameFR.last_name #=> "Lenoir"
    def last_name
      fetch_sample(LAST_NAMES)
    end

    # A first name.
    #
    # @return [String]
    # @example
    #   FFaker::NameFR.first_name #=> "Éric"
    def first_name
      fetch_sample(FIRST_NAMES)
    end

    # A first name and a last name, sometimes with a particle such as "de" between them.
    #
    # @return [String]
    # @example
    #   FFaker::NameFR.name #=> "Marcel Pinto"
    def name
      case rand(0..9)
      when 5, 7
        "#{first_name} #{prefix} #{last_name}"
      else
        "#{first_name} #{last_name}"
      end
    end
  end
end
