# frozen_string_literal: true

module FFaker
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

    def first_name_female
      fetch_sample(FIRST_NAMES_FEMALE)
    end

    def first_name_male
      fetch_sample(FIRST_NAMES_MALE)
    end

    def middle_name_female
      fetch_sample(MIDDLE_NAMES_FEMALE)
    end

    def middle_name_male
      fetch_sample(MIDDLE_NAMES_MALE)
    end

    def last_name_female
      fetch_sample(LAST_NAMES_FEMALE)
    end

    def last_name_male
      fetch_sample(LAST_NAMES_MALE)
    end

    def first_name
      fetch_sample(FIRST_NAMES)
    end

    def last_name
      fetch_sample(LAST_NAMES)
    end

    def name
      NAME_FORMATS[rand(0...NAME_FORMATS.size)].map { |part| send(part) }.join(' ')
    end
  end
end
