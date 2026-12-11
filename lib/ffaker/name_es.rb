# frozen_string_literal: true

module FFaker
  # Generates Spanish names.
  module NameES
    extend ModuleUtils

    module_function

    MALE_PREFIXES = %w[D. Dr.].freeze
    FEMALE_PREFIXES = %w[D.ª Dra.].freeze
    PREFIXES = (MALE_PREFIXES + FEMALE_PREFIXES).freeze
    FIRST_NAMES = (FIRST_NAMES_FEMALE + FIRST_NAMES_MALE).freeze

    # In Spain we use two surnames: The father's and the mother's
    #
    # @example
    #   FFaker::NameES.name #=> "Adriana Ibáñez Acosta"
    def name
      "#{first_name} #{last_name} #{last_name}"
    end

    # A female or male name with a matching prefix.
    #
    # @return [String]
    # @example
    #   FFaker::NameES.name_with_prefix #=> "Dra. Soledad Trujillo Lara"
    def name_with_prefix
      fetch_sample(
        [
          female_name_with_prefix,
          male_name_with_prefix
        ]
      )
    end

    # A female name with a female prefix.
    #
    # @return [String]
    # @example
    #   FFaker::NameES.female_name_with_prefix #=> "D.ª Tamara Giménez Vicente"
    def female_name_with_prefix
      "#{female_prefix} #{first_name_female} #{last_name} #{last_name}"
    end

    # A male name with a male prefix.
    #
    # @return [String]
    # @example
    #   FFaker::NameES.male_name_with_prefix #=> "D. Juan Carlos Martín Álvarez"
    def male_name_with_prefix
      "#{male_prefix} #{first_name_male} #{last_name} #{last_name}"
    end

    # A first name.
    #
    # @return [String]
    # @example
    #   FFaker::NameES.first_name #=> "María Carmen"
    def first_name
      fetch_sample(FIRST_NAMES)
    end

    # A female first name.
    #
    # @return [String]
    # @example
    #   FFaker::NameES.first_name_female #=> "Asunción"
    def first_name_female
      fetch_sample(FIRST_NAMES_FEMALE)
    end

    # A male first name.
    #
    # @return [String]
    # @example
    #   FFaker::NameES.first_name_male #=> "Ignacio"
    def first_name_male
      fetch_sample(FIRST_NAMES_MALE)
    end

    # A last name.
    #
    # @return [String]
    # @example
    #   FFaker::NameES.last_name #=> "Caballero"
    def last_name
      fetch_sample(LAST_NAMES)
    end

    # A name prefix, such as a title.
    #
    # @return [String]
    # @example
    #   FFaker::NameES.prefix #=> "Dr."
    def prefix
      fetch_sample(PREFIXES)
    end

    # A prefix for a woman.
    #
    # @return [String]
    # @example
    #   FFaker::NameES.female_prefix #=> "Dra."
    def female_prefix
      fetch_sample(FEMALE_PREFIXES)
    end

    # A prefix for a man.
    #
    # @return [String]
    # @example
    #   FFaker::NameES.male_prefix #=> "D."
    def male_prefix
      fetch_sample(MALE_PREFIXES)
    end
  end
end
