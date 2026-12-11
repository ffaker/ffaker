# frozen_string_literal: true

module FFaker
  # Generates English company names, suffixes and job positions.
  module Company
    extend ModuleUtils
    extend self

    SUFFIXES = ['Inc', 'and Sons', 'LLC', 'Group'].freeze
    POSITION_PREFIXES = %w[Executive Assistant General Associate].freeze
    POSITIONS = %w[President Manager Director Secretary Consultant].freeze

    # A company name.
    #
    # @return [String]
    # @example
    #   FFaker::Company.name #=> "Nader, Jakubowski and Cole"
    def name
      case rand(0..2)
      when 0 then "#{Name.last_name} #{suffix}"
      when 1 then "#{Name.last_name}-#{Name.last_name}"
      when 2 then "#{Name.last_name}, #{Name.last_name} and #{Name.last_name}"
      end
    end

    # A company suffix, such as "LLC".
    #
    # @return [String]
    # @example
    #   FFaker::Company.suffix #=> "Group"
    def suffix
      fetch_sample(SUFFIXES)
    end

    # Generate a buzzword-laden catch phrase.
    # Wordlist from http://www.1728.com/buzzword.htm
    #
    # @example
    #   FFaker::Company.catch_phrase #=> "Public-key upward-trending firmware"
    def catch_phrase
      "#{fetch_sample(CATCH_PRE)} #{fetch_sample(CATCH_MID)} #{fetch_sample(CATCH_POS)}"
    end

    # When a straight answer won't do, BS to the rescue!
    # Wordlist from http://dack.com/web/bullshit.html
    #
    # @example
    #   FFaker::Company.bs #=> "expedite frictionless paradigms"
    def bs
      "#{fetch_sample(BS_PRE)} #{fetch_sample(BS_MID)} #{fetch_sample(BS_POS)}"
    end

    # A job position.
    #
    # @return [String]
    # @example
    #   FFaker::Company.position #=> "Executive Consultant"
    def position
      case rand(0..2)
      when 0 then [fetch_sample(POSITION_PREFIXES), fetch_sample(POSITIONS)]
      when 1 then [fetch_sample(POSITION_AREAS), fetch_sample(POSITIONS)]
      when 2 then [fetch_sample(POSITION_PREFIXES), fetch_sample(POSITION_AREAS), fetch_sample(POSITIONS)]
      end.join(' ')
    end
  end
end
