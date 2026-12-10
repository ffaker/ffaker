# frozen_string_literal: true

module FFaker
  # Generates Danish names.
  module NameDA
    include FFaker::Name

    extend ModuleUtils
    extend self

    PREFIXES = %w[Hr. Fr. Dr. Prof.].freeze

    # A first name and a last name, sometimes with a second last name or a prefix.
    #
    # @param gender [Symbol] :male, :female or :any.
    # @return [String]
    # @example
    #   FFaker::NameDA.name          #=> "Alfrida Herzog Rohan"
    #   FFaker::NameDA.name(:female) #=> "Inger Hills"
    def name(gender = :any)
      generate_name(first_name(gender))
    end

    # A female or male full name.
    #
    # @return [String]
    # @example
    #   FFaker::NameDA.any_name #=> "Poula Schowalter"
    def any_name
      name(:any)
    end

    # A male full name.
    #
    # @return [String]
    # @example
    #   FFaker::NameDA.male_name #=> "Chr Farrell"
    def male_name
      name(:male)
    end

    # A female full name.
    #
    # @return [String]
    # @example
    #   FFaker::NameDA.female_name #=> "Herdis Ruecker Zemlak"
    def female_name
      name(:female)
    end

    # A first name.
    #
    # @param gender [Symbol] :male, :female or :any.
    # @return [String]
    # @raise [ArgumentError] if gender is not :any, :male or :female.
    # @example
    #   FFaker::NameDA.first_name        #=> "Sebastian"
    #   FFaker::NameDA.first_name(:male) #=> "Kai"
    def first_name(gender = :any)
      case gender
      when :any then rand(0..1).zero? ? first_name(:male) : first_name(:female)
      when :male then fetch_sample(MALE_FIRST_NAMES)
      when :female then fetch_sample(FEMALE_FIRST_NAMES)
      else
        raise ArgumentError, 'Invalid gender, must be one of :any, :male, :female'
      end
    end

    # A last name.
    #
    # @return [String]
    # @example
    #   FFaker::NameDA.last_name #=> "Stokes"
    def last_name
      fetch_sample(LAST_NAMES)
    end

    # A title, such as "Dr.".
    #
    # @return [String]
    # @example
    #   FFaker::NameDA.prefix #=> "Dr."
    def prefix
      fetch_sample(PREFIXES)
    end

    private

    def generate_name(first_name)
      case rand(0..7)
      when 0    then "#{prefix} #{first_name} #{last_name}"
      when 1..2 then "#{first_name} #{last_name} #{last_name}"
      else           "#{first_name} #{last_name}"
      end
    end
  end
end
