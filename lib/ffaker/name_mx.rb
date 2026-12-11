# frozen_string_literal: true

module FFaker
  # guapolo github.com/guapolo
  module NameMX
    include FFaker::Name

    extend ModuleUtils
    extend self

    MALE_PREFIXES = %w[Sr. C.].freeze
    FEMALE_PREFIXES = %w[Sra. Srita. C.].freeze
    PREFIXES = %w[Sr. Sra. Srita. C.].freeze

    # Full name according to gender and prefix, possibly with middle_name
    #
    # @example
    #   FFaker::NameMX.full_name              #=> "Joel Hyatt Lindgren"
    #   FFaker::NameMX.full_name(:male, true) #=> "C. Eugenio Mosciski Huels"
    def full_name(gender = :any, prefix = false)
      if prefix
        full_name_prefix(gender)
      else
        full_name_no_prefix(gender)
      end
    end

    # Full name with prefix according to gender, possibly with middle_name
    #
    # @example
    #   FFaker::NameMX.full_name_prefix #=> "Sr. Israel Emanuel Mante Mayert"
    def full_name_prefix(gender = :any)
      case gender
      when :any
        case rand(0..8)
        when 0, 3, 6, 8 then "#{female_prefix} #{female_name} #{paternal_last_names}"
        else "#{male_prefix} #{male_name} #{paternal_last_names}"
        end
      when :male then "#{male_prefix} #{male_name} #{paternal_last_names}"
      when :female then "#{female_prefix} #{female_name} #{paternal_last_names}"
      else raise ArgumentError, 'Invalid gender, must be one of :any, :male, :female'
      end
    end

    # Full name with no prefix according to gender, possibly with middle_name
    #
    # @example
    #   FFaker::NameMX.full_name_no_prefix #=> "Pánfilo Samuel Buckridge Gorczany"
    def full_name_no_prefix(gender = :any)
      case gender
      when :any
        case rand(0..8)
        when 0, 3, 6, 8 then "#{female_name} #{paternal_last_names}"
        else "#{male_name} #{paternal_last_names}"
        end
      when :male then "#{male_name} #{paternal_last_names}"
      when :female then "#{female_name} #{paternal_last_names}"
      else raise ArgumentError, 'Invalid gender, must be one of :any, :male, :female'
      end
    end

    # Male first name and possibly middle name
    #
    # @example
    #   FFaker::NameMX.male_name #=> "Fausto"
    def male_name
      case rand(0..8)
      when 0, 5 then "#{first_name(:male)} #{middle_name(:male)}"
      else first_name(:male)
      end
    end

    # Female first name and possibly middle name
    #
    # @example
    #   FFaker::NameMX.female_name #=> "Itzel"
    def female_name
      case rand(0..8)
      when 0, 5 then "#{first_name(:female)} #{middle_name(:female)}"
      else first_name(:female)
      end
    end

    # A single name according to gender parameter
    #
    # @example
    #   FFaker::NameMX.name          #=> "Josué"
    #   FFaker::NameMX.name(:female) #=> "Adelina"
    def name(gender = :any)
      case gender
      when :any then rand(0..1).zero? ? name(:male) : name(:female)
      when :male then fetch_sample(MALE_FIRST_NAMES)
      when :female then fetch_sample(FEMALE_FIRST_NAMES)
      else raise ArgumentError, 'Invalid gender, must be one of :any, :male, :female'
      end
    end
    alias middle_name name
    alias first_name name

    # Father's and mother's last name
    #
    # @example
    #   FFaker::NameMX.paternal_last_names #=> "Stiedemann Blanda"
    def paternal_last_names
      "#{last_name} #{last_name}"
    end

    # A last name.
    #
    # @return [String]
    # @example
    #   FFaker::NameMX.last_name #=> "McDermott"
    def last_name
      fetch_sample(LAST_NAMES)
    end

    # A name prefix, such as a title.
    #
    # @return [String]
    # @example
    #   FFaker::NameMX.prefix #=> "Srita."
    def prefix
      fetch_sample(PREFIXES)
    end

    # A prefix for a man.
    #
    # @return [String]
    # @example
    #   FFaker::NameMX.male_prefix #=> "Sr."
    def male_prefix
      fetch_sample(MALE_PREFIXES)
    end

    # A prefix for a woman.
    #
    # @return [String]
    # @example
    #   FFaker::NameMX.female_prefix #=> "C."
    def female_prefix
      fetch_sample(FEMALE_PREFIXES)
    end
  end
end
