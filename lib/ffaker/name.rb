# frozen_string_literal: true

module FFaker
  # Generates English personal names, with optional prefixes and suffixes.
  #
  # @example
  #   FFaker::Name.name                   #=> "Lisa Kunde"
  #   FFaker::Name.name_with_prefix       #=> "Mrs. Lisa Kunde"
  #   FFaker::Name.name_with_suffix       #=> "Lisa Kunde PhD"
  module Name
    extend ModuleUtils
    extend self

    # Prefixes used for male names.
    MALE_PREFIXES = %w[Mr.].freeze
    # Prefixes used for female names.
    FEMALE_PREFIXES = %w[Mrs. Miss.].freeze
    # Gender-neutral prefixes.
    OTHER_PREFIXES =  %w[Ms. Dr.].freeze
    # All prefixes.
    PREFIXES = (MALE_PREFIXES + FEMALE_PREFIXES + OTHER_PREFIXES).freeze
    # All first names, female and male.
    FIRST_NAMES = (FIRST_NAMES_FEMALE + FIRST_NAMES_MALE).freeze
    # Generational, academic and professional suffixes.
    SUFFIXES = %w[Jr. Sr. I II III IV V MD DDS PhD DVM].freeze

    # A first name followed by a last name.
    #
    # @return [String]
    # @example
    #   FFaker::Name.name #=> "Lisa Kunde"
    def name
      "#{first_name} #{last_name}"
    end

    # Like {#name}, but the last name never contains an apostrophe,
    # so it can be embedded in HTML without escaping.
    #
    # @return [String]
    # @example
    #   FFaker::Name.html_safe_name #=> "Tera Block"
    def html_safe_name
      "#{first_name} #{html_safe_last_name}"
    end

    # A female or male name with a matching prefix.
    #
    # @return [String]
    # @example
    #   FFaker::Name.name_with_prefix #=> "Mr. Asha Bins"
    # @see #female_name_with_prefix
    # @see #male_name_with_prefix
    def name_with_prefix
      fetch_sample(
        [
          female_name_with_prefix,
          male_name_with_prefix
        ]
      )
    end

    # A female or male name followed by a suffix.
    #
    # @return [String]
    # @example
    #   FFaker::Name.name_with_suffix #=> "Cherise Huel Jr."
    def name_with_suffix
      fetch_sample(
        [
          female_name_with_suffix,
          male_name_with_suffix
        ]
      )
    end

    # A female or male name with a matching prefix and a suffix.
    #
    # @return [String]
    # @example
    #   FFaker::Name.name_with_prefix_suffix #=> "Mrs. Lisa Kunde DDS"
    def name_with_prefix_suffix
      fetch_sample(
        [
          female_name_with_prefix_suffix,
          male_name_with_prefix_suffix
        ]
      )
    end

    # A female name with a female prefix.
    #
    # @return [String]
    # @example
    #   FFaker::Name.female_name_with_prefix #=> "Miss. Lisa Kunde"
    def female_name_with_prefix
      "#{female_prefix} #{first_name_female} #{last_name}"
    end

    # A male name with a male prefix.
    #
    # @return [String]
    # @example
    #   FFaker::Name.male_name_with_prefix #=> "Mr. Paul Kunde"
    def male_name_with_prefix
      "#{male_prefix} #{first_name_male} #{last_name}"
    end

    # A female name followed by a suffix.
    #
    # @return [String]
    # @example
    #   FFaker::Name.female_name_with_suffix #=> "Lisa Kunde MD"
    def female_name_with_suffix
      "#{first_name_female} #{last_name} #{suffix}"
    end

    # A male name followed by a suffix.
    #
    # @return [String]
    # @example
    #   FFaker::Name.male_name_with_suffix #=> "Paul Kunde III"
    def male_name_with_suffix
      "#{first_name_male} #{last_name} #{suffix}"
    end

    # A female name with a female prefix and a suffix.
    #
    # @return [String]
    # @example
    #   FFaker::Name.female_name_with_prefix_suffix #=> "Mrs. Lisa Kunde PhD"
    def female_name_with_prefix_suffix
      "#{female_prefix} #{first_name_female} #{last_name} #{suffix}"
    end

    # A male name with a male prefix and a suffix.
    #
    # @return [String]
    # @example
    #   FFaker::Name.male_name_with_prefix_suffix #=> "Mr. Paul Kunde Sr."
    def male_name_with_prefix_suffix
      "#{male_prefix} #{first_name_male} #{last_name} #{suffix}"
    end

    # A first name of either gender.
    #
    # @return [String]
    # @example
    #   FFaker::Name.first_name #=> "Asha"
    def first_name
      fetch_sample(FIRST_NAMES)
    end

    # A female first name.
    #
    # @return [String]
    # @example
    #   FFaker::Name.first_name_female #=> "Lisa"
    def first_name_female
      fetch_sample(FIRST_NAMES_FEMALE)
    end

    # A male first name.
    #
    # @return [String]
    # @example
    #   FFaker::Name.first_name_male #=> "Paul"
    def first_name_male
      fetch_sample(FIRST_NAMES_MALE)
    end

    # A last name. It may contain an apostrophe, as in "O'Keefe".
    #
    # @return [String]
    # @example
    #   FFaker::Name.last_name #=> "Kunde"
    # @see #html_safe_last_name
    def last_name
      fetch_sample(LAST_NAMES)
    end

    # A last name that never contains an apostrophe.
    #
    # @return [String]
    # @example
    #   FFaker::Name.html_safe_last_name #=> "Block"
    def html_safe_last_name
      loop do
        t = fetch_sample(LAST_NAMES)
        return t unless t.include? "'"
      end
    end

    # A prefix from {PREFIXES}.
    #
    # @return [String]
    # @example
    #   FFaker::Name.prefix #=> "Dr."
    def prefix
      fetch_sample(PREFIXES)
    end

    # A prefix from {FEMALE_PREFIXES}.
    #
    # @return [String]
    # @example
    #   FFaker::Name.female_prefix #=> "Mrs."
    def female_prefix
      fetch_sample(FEMALE_PREFIXES)
    end

    # A prefix from {MALE_PREFIXES}.
    #
    # @return [String]
    # @example
    #   FFaker::Name.male_prefix #=> "Mr."
    def male_prefix
      fetch_sample(MALE_PREFIXES)
    end

    # A prefix from {OTHER_PREFIXES}.
    #
    # @return [String]
    # @example
    #   FFaker::Name.other_prefix #=> "Ms."
    def other_prefix
      fetch_sample(OTHER_PREFIXES)
    end

    # A suffix from {SUFFIXES}.
    #
    # @return [String]
    # @example
    #   FFaker::Name.suffix #=> "Jr."
    def suffix
      fetch_sample(SUFFIXES)
    end

    # A set of personal pronouns.
    #
    # @return [String]
    # @example
    #   FFaker::Name.pronouns #=> "They/Them"
    def pronouns
      fetch_sample(PRONOUNS)
    end
  end
end
