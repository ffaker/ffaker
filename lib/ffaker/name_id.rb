# frozen_string_literal: true

module FFaker
  # Generates Indonesian names.
  module NameID
    extend ModuleUtils
    extend self

    MALE_PREFIXES = %w[Tn.].freeze
    FEMALE_PREFIXES = %w[Ny. Nn.].freeze
    PREFIXES = (MALE_PREFIXES + FEMALE_PREFIXES).freeze
    FIRST_NAMES = (FIRST_NAMES_FEMALE + FIRST_NAMES_MALE).freeze

    # A first name followed by a last name.
    #
    # @return [String]
    # @example
    #   FFaker::NameID.name #=> "Susi Ayuningtyas"
    def name
      "#{first_name} #{last_name}"
    end

    # A female or male name with a matching prefix.
    #
    # @return [String]
    # @example
    #   FFaker::NameID.name_with_prefix #=> "Tn. Yudo Anthonius"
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
    #   FFaker::NameID.female_name_with_prefix #=> "Ny. Hani Pengaribowo"
    def female_name_with_prefix
      "#{female_prefix} #{first_name_female} #{last_name}"
    end

    # A male name with a male prefix.
    #
    # @return [String]
    # @example
    #   FFaker::NameID.male_name_with_prefix #=> "Tn. Idris Baskara"
    def male_name_with_prefix
      "#{male_prefix} #{first_name_male} #{last_name}"
    end

    # A first name.
    #
    # @return [String]
    # @example
    #   FFaker::NameID.first_name #=> "Jumiati"
    def first_name
      fetch_sample(FIRST_NAMES)
    end

    # A female first name.
    #
    # @return [String]
    # @example
    #   FFaker::NameID.first_name_female #=> "Tika"
    def first_name_female
      fetch_sample(FIRST_NAMES_FEMALE)
    end

    # A male first name.
    #
    # @return [String]
    # @example
    #   FFaker::NameID.first_name_male #=> "Tukiyo"
    def first_name_male
      fetch_sample(FIRST_NAMES_MALE)
    end

    # A last name.
    #
    # @return [String]
    # @example
    #   FFaker::NameID.last_name #=> "Parulian"
    def last_name
      fetch_sample(LAST_NAMES)
    end

    # A name prefix, such as a title.
    #
    # @return [String]
    # @example
    #   FFaker::NameID.prefix #=> "Tn."
    def prefix
      fetch_sample(PREFIXES)
    end

    # A prefix for a woman.
    #
    # @return [String]
    # @example
    #   FFaker::NameID.female_prefix #=> "Ny."
    def female_prefix
      fetch_sample(FEMALE_PREFIXES)
    end

    # A prefix for a man.
    #
    # @return [String]
    # @example
    #   FFaker::NameID.male_prefix #=> "Tn."
    def male_prefix
      fetch_sample(MALE_PREFIXES)
    end
  end
end
