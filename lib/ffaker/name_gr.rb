# frozen_string_literal: true

module FFaker
  # Generates Greek names.
  module NameGR
    extend ModuleUtils
    extend self

    # Random full name (male or female). Arguments :male, :female, :any
    #
    # @example
    #   FFaker::NameGR.full_name          #=> "Χαρίτων Ευταξίας"
    #   FFaker::NameGR.full_name(:female) #=> "Ελευθερία Αθανασίου"
    def full_name(gender = :any)
      case gender
      when :any then rand(0..1).zero? ? male_full_name : female_full_name
      when :male then male_full_name
      when :female then female_full_name
      else raise ArgumentError, 'Invalid gender, must be one of :any, :male, :female'
      end
    end
    alias name full_name

    # Random last name (male or female)
    #
    # @example
    #   FFaker::NameGR.last_name #=> "Ελευθεροπούλου"
    def last_name
      case rand(0..1)
      when 0 then male_last_name
      when 1 then female_last_name
      end
    end

    # Random first name (male or female)
    #
    # @example
    #   FFaker::NameGR.first_name #=> "Νικόλαος"
    def first_name
      case rand(0..1)
      when 0 then male_first_name
      when 1 then female_first_name
      end
    end

    # A male first name followed by a last name.
    #
    # @return [String]
    # @example
    #   FFaker::NameGR.male_full_name #=> "Θανάσης Σαμαράς"
    def male_full_name
      "#{male_first_name} #{male_last_name}"
    end

    # A female first name followed by a last name.
    #
    # @return [String]
    # @example
    #   FFaker::NameGR.female_full_name #=> "Ροζαλία Φιλιππίδη"
    def female_full_name
      "#{female_first_name} #{female_last_name}"
    end

    # A male first name.
    #
    # @return [String]
    # @example
    #   FFaker::NameGR.male_first_name #=> "Δημήτρης"
    def male_first_name
      fetch_sample(MALE_FIRST_NAMES)
    end

    # A male form of a last name.
    #
    # @return [String]
    # @example
    #   FFaker::NameGR.male_last_name #=> "Βαμβακάς"
    def male_last_name
      fetch_sample(MALE_LAST_NAMES)
    end

    # A female first name.
    #
    # @return [String]
    # @example
    #   FFaker::NameGR.female_first_name #=> "Βαρβάρα"
    def female_first_name
      fetch_sample(FEMALE_FIRST_NAMES)
    end

    # A female form of a last name.
    #
    # @return [String]
    # @example
    #   FFaker::NameGR.female_last_name #=> "Αβραμίδου"
    def female_last_name
      fetch_sample(FEMALE_LAST_NAMES)
    end
  end
end
