# frozen_string_literal: true

module FFaker
  # Generates Brazilian names.
  module NameBR
    extend ModuleUtils
    extend self

    MALE_PREFIXES = %w[Sr.].freeze
    FEMALE_PREFIXES = %w[Sra. Srta.].freeze
    PREFIXES = (MALE_PREFIXES + FEMALE_PREFIXES).freeze
    FIRST_NAMES = (FIRST_NAMES_FEMALE + FIRST_NAMES_MALE).freeze

    # A first name followed by a last name.
    #
    # @return [String]
    # @example
    #   FFaker::NameBR.name #=> "Alanis Cavalcanti"
    def name
      "#{first_name} #{last_name}"
    end

    # A female or male name with a matching prefix.
    #
    # @return [String]
    # @example
    #   FFaker::NameBR.name_with_prefix #=> "Sra. Moira Xavier"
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
    #   FFaker::NameBR.female_name_with_prefix #=> "Srta. Aldivina Pereira"
    def female_name_with_prefix
      "#{female_prefix} #{first_name_female} #{last_name}"
    end

    # A male name with a male prefix.
    #
    # @return [String]
    # @example
    #   FFaker::NameBR.male_name_with_prefix #=> "Sr. Romário Xavier"
    def male_name_with_prefix
      "#{male_prefix} #{first_name_male} #{last_name}"
    end

    # A first name.
    #
    # @return [String]
    # @example
    #   FFaker::NameBR.first_name #=> "Mayse"
    def first_name
      fetch_sample(FIRST_NAMES)
    end

    # A female first name.
    #
    # @return [String]
    # @example
    #   FFaker::NameBR.first_name_female #=> "Dercy"
    def first_name_female
      fetch_sample(FIRST_NAMES_FEMALE)
    end

    # A male first name.
    #
    # @return [String]
    # @example
    #   FFaker::NameBR.first_name_male #=> "Zanir"
    def first_name_male
      fetch_sample(FIRST_NAMES_MALE)
    end

    # A last name.
    #
    # @return [String]
    # @example
    #   FFaker::NameBR.last_name #=> "Oliveira"
    def last_name
      fetch_sample(LAST_NAMES)
    end

    # A name prefix, such as a title.
    #
    # @return [String]
    # @example
    #   FFaker::NameBR.prefix #=> "Sr."
    def prefix
      fetch_sample(PREFIXES)
    end

    # A prefix for a woman.
    #
    # @return [String]
    # @example
    #   FFaker::NameBR.female_prefix #=> "Srta."
    def female_prefix
      fetch_sample(FEMALE_PREFIXES)
    end

    # A prefix for a man.
    #
    # @return [String]
    # @example
    #   FFaker::NameBR.male_prefix #=> "Sr."
    def male_prefix
      fetch_sample(MALE_PREFIXES)
    end
  end
end
