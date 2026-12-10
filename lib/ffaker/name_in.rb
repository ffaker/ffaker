# frozen_string_literal: true

module FFaker
  # Generates names from India
  # Source: https://www.momjunction.com/articles/popular-indian-last-names-for-your-baby_00334734/#gref
  # Source: https://www.babycenter.in/a25024464/top-100-boy-names-in-india-in-2017
  # Source: https://www.babycenter.in/a25024466/top-100-girl-names-in-india-in-2017
  module NameIN
    extend ModuleUtils
    extend self

    # A female first name.
    #
    # @return [String]
    # @example
    #   FFaker::NameIN.first_name_female #=> "Ayat"
    def first_name_female
      fetch_sample(FIRST_NAMES_FEMALE)
    end

    # A male first name.
    #
    # @return [String]
    # @example
    #   FFaker::NameIN.first_name_male #=> "Veer"
    def first_name_male
      fetch_sample(FIRST_NAMES_MALE)
    end

    # A last name.
    #
    # @return [String]
    # @example
    #   FFaker::NameIN.last_name #=> "Mahajan"
    def last_name
      fetch_sample(LAST_NAMES)
    end

    # A male first name followed by a last name.
    #
    # @return [String]
    # @example
    #   FFaker::NameIN.name_male #=> "Kush Varma"
    def name_male
      "#{first_name_male} #{last_name}"
    end

    # A female first name followed by a last name.
    #
    # @return [String]
    # @example
    #   FFaker::NameIN.name_female #=> "Advika Zacharia"
    def name_female
      "#{first_name_female} #{last_name}"
    end

    # A female or male first name followed by a last name.
    #
    # @return [String]
    # @example
    #   FFaker::NameIN.name #=> "Anvi Ranganathan"
    def name
      case rand(0..1)
      when 1 then name_male
      else name_female
      end
    end
  end
end
