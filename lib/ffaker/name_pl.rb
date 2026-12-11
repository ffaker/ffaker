# frozen_string_literal: true

module FFaker
  # Inspirations:
  # https://pl.wiktionary.org/wiki/Indeks:Polski_-_Imiona
  # https://pl.wiktionary.org/wiki/Kategoria:Polskie_nazwiska_m%C4%99skie
  module NamePL
    extend ModuleUtils
    extend self

    GENDERS = %i[random female male].freeze
    MALE_PREFIXES = %w[Pan].freeze
    FEMALE_PREFIXES = %w[Pani].freeze
    ACADEMIC_DEGREE_PREFIXES = ['lic.', 'inż.', 'mgr', 'mgr inż.', 'dr', 'dr hab.', 'prof.'].freeze
    PREFIXES = (MALE_PREFIXES + FEMALE_PREFIXES + ACADEMIC_DEGREE_PREFIXES).freeze

    # Generates a random full name for a given gender (random by default).
    # Acceptable gender values: :random, :female, :male
    #
    # @example
    #   FFaker::NamePL.name          #=> "Tobiasz Woźniak"
    #   FFaker::NamePL.name(:female) #=> "Marta Malczewska"
    def name(gender = :random)
      name_for_gender(:full_name, gender)
    end

    alias full_name name

    # A name with a prefix matching its gender.
    #
    # @param gender [Symbol] :male, :female or :random.
    # @return [String]
    # @example
    #   FFaker::NamePL.name_with_prefix        #=> "Pan Bogdan Koszewski"
    #   FFaker::NamePL.name_with_prefix(:male) #=> "Pan Gerwazy Olejniczak"
    def name_with_prefix(gender = :random)
      name_for_gender(:name_with_prefix, gender)
    end

    # Generates a random last name for a given gender (random by default).
    # Acceptable gender values: :random, :female, :male
    #
    # @example
    #   FFaker::NamePL.last_name          #=> "Krauze"
    #   FFaker::NamePL.last_name(:female) #=> "Zarzecka"
    def last_name(gender = :random)
      name_for_gender(:last_name, gender)
    end

    # Generates a random first name for a given gender (random by default).
    # Acceptable gender values: :random, :female, :male
    #
    # @example
    #   FFaker::NamePL.first_name        #=> "Oliwia"
    #   FFaker::NamePL.first_name(:male) #=> "Edward"
    def first_name(gender = :random)
      name_for_gender(:first_name, gender)
    end

    # A female name with a female prefix.
    #
    # @return [String]
    # @example
    #   FFaker::NamePL.female_name_with_prefix #=> "Pani Aleksandra Woźniak"
    def female_name_with_prefix
      "#{female_prefix} #{female_full_name}"
    end

    # A male name with a male prefix.
    #
    # @return [String]
    # @example
    #   FFaker::NamePL.male_name_with_prefix #=> "Pan Horacy Zaremba"
    def male_name_with_prefix
      "#{male_prefix} #{male_full_name}"
    end

    # A female first name followed by a last name.
    #
    # @return [String]
    # @example
    #   FFaker::NamePL.female_full_name #=> "Gabriela Kołodziejska"
    def female_full_name
      "#{female_first_name} #{female_last_name}"
    end

    # A male first name followed by a last name.
    #
    # @return [String]
    # @example
    #   FFaker::NamePL.male_full_name #=> "Bogumił Borowski"
    def male_full_name
      "#{male_first_name} #{male_last_name}"
    end

    # A female first name.
    #
    # @return [String]
    # @example
    #   FFaker::NamePL.female_first_name #=> "Marzena"
    def female_first_name
      fetch_sample(FEMALE_FIRST_NAMES)
    end

    # A female form of a last name.
    #
    # @return [String]
    # @example
    #   FFaker::NamePL.female_last_name #=> "Bielecka"
    def female_last_name
      fetch_sample(FEMALE_LAST_NAMES)
    end

    # A male first name.
    #
    # @return [String]
    # @example
    #   FFaker::NamePL.male_first_name #=> "Eryk"
    def male_first_name
      fetch_sample(MALE_FIRST_NAMES)
    end

    # A male form of a last name.
    #
    # @return [String]
    # @example
    #   FFaker::NamePL.male_last_name #=> "Pośpiech"
    def male_last_name
      fetch_sample(MALE_LAST_NAMES)
    end

    # An academic or honorific prefix.
    #
    # @return [String]
    # @example
    #   FFaker::NamePL.prefix #=> "dr"
    def prefix
      fetch_sample(PREFIXES)
    end

    # A prefix for a woman, such as "Pani".
    #
    # @return [String]
    # @example
    #   FFaker::NamePL.female_prefix #=> "Pani"
    def female_prefix
      fetch_sample(FEMALE_PREFIXES)
    end

    # A prefix for a man, such as "Pan".
    #
    # @return [String]
    # @example
    #   FFaker::NamePL.male_prefix #=> "Pan"
    def male_prefix
      fetch_sample(MALE_PREFIXES)
    end

    # An academic degree abbreviation, such as "dr" or "prof.".
    #
    # @return [String]
    # @example
    #   FFaker::NamePL.academic_degree_prefix #=> "dr hab."
    def academic_degree_prefix
      fetch_sample(ACADEMIC_DEGREE_PREFIXES)
    end

    private

    def name_for_gender(name_type, gender) # :nodoc:
      raise(ArgumentError, "Gender must be one of: #{GENDERS}") unless GENDERS.include?(gender)
      return send(:"#{gender}_#{name_type}") unless gender == :random

      fetch_sample([send(:"female_#{name_type}"), send(:"male_#{name_type}")])
    end
  end
end
