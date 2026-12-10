# frozen_string_literal: true

module FFaker
  # Generates Russian names.
  module NameRU
    extend ModuleUtils
    extend self

    FIRST_NAMES = FIRST_NAMES_MALE + FIRST_NAMES_FEMALE
    LAST_NAMES = LAST_NAMES_MALE + LAST_NAMES_FEMALE

    # A female or male first name followed by a matching last name.
    #
    # @return [String]
    # @example
    #   FFaker::NameRU.name #=> "Корнилий Макаров"
    def name
      rand(0..1).zero? ? female_name : male_name
    end

    # A first name.
    #
    # @return [String]
    # @example
    #   FFaker::NameRU.first_name #=> "Владимир"
    def first_name
      fetch_sample(FIRST_NAMES)
    end

    # A female or male last name.
    #
    # @return [String]
    # @example
    #   FFaker::NameRU.last_name #=> "Титова"
    def last_name
      fetch_sample(LAST_NAMES)
    end

    # A female first name followed by a last name.
    #
    # @return [String]
    # @example
    #   FFaker::NameRU.female_name #=> "Ермиония Морозова"
    def female_name
      "#{first_name_female} #{last_name_female}"
    end

    # A male first name followed by a last name.
    #
    # @return [String]
    # @example
    #   FFaker::NameRU.male_name #=> "Никита Дорофеев"
    def male_name
      "#{first_name_male} #{last_name_male}"
    end

    # A female first name.
    #
    # @return [String]
    # @example
    #   FFaker::NameRU.first_name_female #=> "Марина"
    def first_name_female
      fetch_sample(FIRST_NAMES_FEMALE)
    end

    # A male first name.
    #
    # @return [String]
    # @example
    #   FFaker::NameRU.first_name_male #=> "Емельян"
    def first_name_male
      fetch_sample(FIRST_NAMES_MALE)
    end

    # A female patronymic.
    #
    # @return [String]
    # @example
    #   FFaker::NameRU.middle_name_female #=> "Вячеславовна"
    def middle_name_female
      fetch_sample(MIDDLE_NAMES_FEMALE)
    end

    # A male patronymic.
    #
    # @return [String]
    # @example
    #   FFaker::NameRU.middle_name_male #=> "Геннадиевич"
    def middle_name_male
      fetch_sample(MIDDLE_NAMES_MALE)
    end

    # A female form of a last name.
    #
    # @return [String]
    # @example
    #   FFaker::NameRU.last_name_female #=> "Михайлова"
    def last_name_female
      fetch_sample(LAST_NAMES_FEMALE)
    end

    # A male form of a last name.
    #
    # @return [String]
    # @example
    #   FFaker::NameRU.last_name_male #=> "Ершов"
    def last_name_male
      fetch_sample(LAST_NAMES_MALE)
    end
  end
end
