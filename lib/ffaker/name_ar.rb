# frozen_string_literal: true

module FFaker
  # Generates Arabic names.
  module NameAR
    extend ModuleUtils
    extend self

    # A male first name.
    #
    # @return [String]
    # @example
    #   FFaker::NameAR.first_name_male #=> "شعبان"
    def first_name_male
      fetch_sample(FIRST_NAMES_MALE)
    end

    # A female first name.
    #
    # @return [String]
    # @example
    #   FFaker::NameAR.first_name_female #=> "منيرة"
    def first_name_female
      fetch_sample(FIRST_NAMES_FEMALE)
    end

    # A last name.
    #
    # @return [String]
    # @example
    #   FFaker::NameAR.last_name #=> "القتابي"
    def last_name
      fetch_sample(LAST_NAMES)
    end

    # A male first name followed by a last name.
    #
    # @return [String]
    # @example
    #   FFaker::NameAR.name_male #=> "مأمون الفرفور"
    def name_male
      "#{first_name_male} #{last_name}"
    end

    # A female first name followed by a last name.
    #
    # @return [String]
    # @example
    #   FFaker::NameAR.name_female #=> "بوران المنيني"
    def name_female
      "#{first_name_female} #{last_name}"
    end
  end
end
