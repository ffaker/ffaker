# frozen_string_literal: true

module FFaker
  # Generates Dutch names.
  module NameNL
    include FFaker::Name

    extend ModuleUtils
    extend self

    PREFIXES = %w[Dr. Drs. Ir. Ing. Prof.].freeze

    # A first name and a last name, sometimes with a prefix.
    #
    # @return [String]
    # @example
    #   FFaker::NameNL.name #=> "Elza-Giuseppina Ernser"
    def name
      case rand(0..29)
      when 0 then "#{prefix} #{first_name} #{last_name}"
      else        "#{first_name} #{last_name}"
      end
    end

    # A first name.
    #
    # @return [String]
    # @example
    #   FFaker::NameNL.first_name #=> "Marco"
    def first_name
      case rand(0..1)
      when 0 then first_name_female
      when 1 then first_name_male
      end
    end

    # A female first name.
    #
    # @return [String]
    # @example
    #   FFaker::NameNL.first_name_female #=> "Dagmar-Remona"
    def first_name_female
      case rand(0..7)
      when 0 then [fetch_sample(FIRST_NAMES_FEMALE), fetch_sample(FIRST_NAMES_FEMALE)].join('-')
      else fetch_sample(FIRST_NAMES_FEMALE)
      end
    end

    # A male first name.
    #
    # @return [String]
    # @example
    #   FFaker::NameNL.first_name_male #=> "Wayne"
    def first_name_male
      case rand(0..7)
      when 0 then [fetch_sample(FIRST_NAMES_MALE), fetch_sample(FIRST_NAMES_MALE)].join('-')
      else fetch_sample(FIRST_NAMES_MALE)
      end
    end

    # A last name.
    #
    # @return [String]
    # @example
    #   FFaker::NameNL.last_name #=> "Goyette"
    def last_name
      fetch_sample(LAST_NAMES)
    end

    # A name prefix, such as a title.
    #
    # @return [String]
    # @example
    #   FFaker::NameNL.prefix #=> "Ing."
    def prefix
      fetch_sample(PREFIXES)
    end
  end
end
