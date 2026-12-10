# frozen_string_literal: true

module FFaker
  # Generates English degrees, majors and school names.
  module Education
    extend ModuleUtils
    extend self

    MAJOR_ADJ = [
      'Business', 'Systems', 'Industrial', 'Medical', 'Financial', 'Marketing', 'Political',
      'Social', 'Human Resource'
    ].freeze
    SCHOOL_PREFIX = %w[Green South North Wind Lake Hill Lark River Red White].freeze
    SCHOOL_ADJ = %w[International Global Polytechnic National].freeze
    SCHOOL_TYPE = %w[School University College Institution Academy].freeze
    SCHOOL_UNI  = %w[University College].freeze

    # An abbreviated degree, such as "BTech in Medical Studies".
    #
    # @return [String]
    # @example
    #   FFaker::Education.degree_short #=> "BPharm in Medical Engineering"
    def degree_short
      "#{fetch_sample(DEGREE_SHORT_PREFIX)} in #{major}"
    end

    # A full degree name.
    #
    # @return [String]
    # @example
    #   FFaker::Education.degree #=> "Master of Science in Management in Political Economics"
    def degree
      "#{fetch_sample(DEGREE_PREFIX)} in #{major}"
    end

    # A field of study.
    #
    # @return [String]
    # @example
    #   FFaker::Education.major #=> "Social Education"
    def major
      "#{fetch_sample(MAJOR_ADJ)} #{fetch_sample(MAJOR_NOUN)}"
    end

    # A school name without its type.
    #
    # @return [String]
    # @example
    #   FFaker::Education.school_name #=> "Rivershore"
    def school_name
      fetch_sample(SCHOOL_PREFIX) + fetch_sample(SCHOOL_SUFFIX)
    end

    # A place or state name used to build school names.
    #
    # @return [String]
    # @example
    #   FFaker::Education.school_generic_name #=> "Larkridge"
    def school_generic_name
      case rand(0..1)
      when 0 then fetch_sample(AddressUS::STATE)
      when 1 then school_name
      end
    end

    # A full school name.
    #
    # @return [String]
    # @example
    #   FFaker::Education.school #=> "Riverspur School"
    def school
      case rand(0..4)
      when 0, 1 then "#{school_name} #{fetch_sample(SCHOOL_TYPE)}"
      when 2 then "#{school_generic_name} #{fetch_sample(SCHOOL_ADJ)} #{fetch_sample(SCHOOL_TYPE)}"
      when 3 then "#{fetch_sample(SCHOOL_UNI)} of #{school_generic_name}"
      when 4 then "#{school_generic_name} #{fetch_sample(SCHOOL_TYPE)} of #{fetch_sample(MAJOR_NOUN)}"
      end
    end
  end
end
