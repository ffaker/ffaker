# frozen_string_literal: true

module FFaker
  # The names & first names in this module were found at this url:
  # http://www.senegalaisement.com/senegal/noms_et_prenoms.html
  module NameSN
    extend ModuleUtils
    extend self

    PREFIX_FEMALE = %w[adja adjaratou mame ndeye].freeze
    PREFIX_MALE = %w[pape eladji mame serigne].freeze

    # A last name.
    #
    # @return [String]
    # @example
    #   FFaker::NameSN.last_name #=> "Dansokho"
    def last_name
      fetch_sample(LAST_NAMES)
    end

    # A male first name.
    #
    # @return [String]
    # @example
    #   FFaker::NameSN.first_name_male #=> "Ismaïla"
    def first_name_male
      fetch_sample(FIRST_NAMES_MALE)
    end

    # A female first name.
    #
    # @return [String]
    # @example
    #   FFaker::NameSN.first_name_female #=> "Khary"
    def first_name_female
      fetch_sample(FIRST_NAMES_FEMALE)
    end

    # An honorific prefix for a man.
    #
    # @return [String]
    # @example
    #   FFaker::NameSN.prefix_male #=> "eladji"
    def prefix_male
      fetch_sample(PREFIX_MALE)
    end

    # An honorific prefix for a woman.
    #
    # @return [String]
    # @example
    #   FFaker::NameSN.prefix_female #=> "adjaratou"
    def prefix_female
      fetch_sample(PREFIX_FEMALE)
    end

    # A male first name followed by a last name.
    #
    # @return [String]
    # @example
    #   FFaker::NameSN.name_male #=> "Bakari Koïta"
    def name_male
      case rand(0..9)
      when 5, 7 then "#{prefix_male} #{first_name_male} #{last_name}"
      else           "#{first_name_male} #{last_name}"
      end
    end

    # A female first name followed by a last name.
    #
    # @return [String]
    # @example
    #   FFaker::NameSN.name_female #=> "Heinda Nadiack"
    def name_female
      case rand(0..9)
      when 5, 7 then "#{prefix_female} #{first_name_female} #{last_name}"
      else           "#{first_name_female} #{last_name}"
      end
    end

    # A female or male first name followed by a last name.
    #
    # @return [String]
    # @example
    #   FFaker::NameSN.name_sn #=> "Fallou Mendy"
    def name_sn
      case rand(0..5)
      when 0 then "#{prefix_female} #{first_name_female} #{last_name}"
      when 1 then "#{prefix_male} #{first_name_male} #{last_name}"
      when 2, 4 then "#{first_name_male} #{last_name}"
      when 3, 5 then "#{first_name_female} #{last_name}"
      end
    end
  end
end
