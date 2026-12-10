# frozen_string_literal: true

module FFaker
  # Generates Ukrainian names.
  module NameUA
    extend ModuleUtils
    extend self

    FIRST_NAMES  = FIRST_NAMES_MALE + FIRST_NAMES_FEMALE
    LAST_NAMES   = LAST_NAMES_MALE + LAST_NAMES_FEMALE
    MIDDLE_NAMES = MIDDLE_NAMES_MALE + MIDDLE_NAMES_FEMALE

    NAME_FORMATS = [
      %i[first_name_male],
      %i[first_name_female],
      %i[first_name_male middle_name_male],
      %i[first_name_female middle_name_female],
      %i[last_name_male first_name_male],
      %i[last_name_female first_name_female],
      %i[last_name_male first_name_male middle_name_male],
      %i[last_name_female first_name_female middle_name_female]
    ].freeze
    private_constant :NAME_FORMATS

    # A female first name.
    #
    # @return [String]
    # @example
    #   FFaker::NameUA.first_name_female #=> "Адріана"
    def first_name_female
      fetch_sample(FIRST_NAMES_FEMALE)
    end

    # A male first name.
    #
    # @return [String]
    # @example
    #   FFaker::NameUA.first_name_male #=> "Василь"
    def first_name_male
      fetch_sample(FIRST_NAMES_MALE)
    end

    # A female patronymic.
    #
    # @return [String]
    # @example
    #   FFaker::NameUA.middle_name_female #=> "Зиновіївна"
    def middle_name_female
      fetch_sample(MIDDLE_NAMES_FEMALE)
    end

    # A male patronymic.
    #
    # @return [String]
    # @example
    #   FFaker::NameUA.middle_name_male #=> "Азарович"
    def middle_name_male
      fetch_sample(MIDDLE_NAMES_MALE)
    end

    # A female form of a last name.
    #
    # @return [String]
    # @example
    #   FFaker::NameUA.last_name_female #=> "Лагойда"
    def last_name_female
      fetch_sample(LAST_NAMES_FEMALE)
    end

    # A male form of a last name.
    #
    # @return [String]
    # @example
    #   FFaker::NameUA.last_name_male #=> "Бурмило"
    def last_name_male
      fetch_sample(LAST_NAMES_MALE)
    end

    # A female or male first name.
    #
    # @return [String]
    # @example
    #   FFaker::NameUA.first_name #=> "Агнія"
    def first_name
      fetch_sample(FIRST_NAMES)
    end

    # A female or male last name.
    #
    # @return [String]
    # @example
    #   FFaker::NameUA.last_name #=> "Сторчак"
    def last_name
      fetch_sample(LAST_NAMES)
    end

    # A first name, alone or with a patronymic and a last name, all of one gender.
    #
    # @return [String]
    # @example
    #   FFaker::NameUA.name #=> "Мотрієнко Тиміш"
    def name
      NAME_FORMATS[rand(0...NAME_FORMATS.size)].map { |part| send(part) }.join(' ')
    end
  end
end
