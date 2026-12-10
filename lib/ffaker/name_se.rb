# frozen_string_literal: true

module FFaker
  # Generates Swedish names.
  module NameSE
    include FFaker::Name

    extend ModuleUtils
    extend self

    PREFIXES = %w[Dr. Prof.].freeze

    # A first name and a last name, sometimes with a prefix.
    #
    # @return [String]
    # @example
    #   FFaker::NameSE.name #=> "Ivan Tromp"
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
    #   FFaker::NameSE.first_name #=> "Carina"
    def first_name
      case rand(0..11)
      when 0..4  then first_name_female
      when 5..9  then first_name_male
      when 10    then "#{first_name_male} #{first_name_male}"
      when 11    then "#{first_name_female} #{first_name_female}"
      end
    end

    # A female first name.
    #
    # @return [String]
    # @example
    #   FFaker::NameSE.first_name_female #=> "Clemencia"
    def first_name_female
      fetch_sample(FIRST_NAMES_FEMALE)
    end

    # A male first name.
    #
    # @return [String]
    # @example
    #   FFaker::NameSE.first_name_male #=> "Hosea"
    def first_name_male
      fetch_sample(FIRST_NAMES_MALE)
    end

    # A last name.
    #
    # @return [String]
    # @example
    #   FFaker::NameSE.last_name #=> "Gerhold"
    def last_name
      fetch_sample(LAST_NAMES)
    end

    # A name prefix, such as a title.
    #
    # @return [String]
    # @example
    #   FFaker::NameSE.prefix #=> "Dr."
    def prefix
      fetch_sample(PREFIXES)
    end
  end
end
