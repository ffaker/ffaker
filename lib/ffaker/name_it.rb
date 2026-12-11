# frozen_string_literal: true

module FFaker
  # Generates Italian names.
  module NameIT
    extend ModuleUtils
    extend self

    PREFIX = %w[Sig. Sig.ra Sig.na Dr. Dott. Dott.ssa Prof. Prof.ssa].freeze

    # randomized? (ITALIAN)  prefix!
    #
    # @example
    #   FFaker::NameIT.prefix #=> "Prof.ssa"
    def prefix
      fetch_sample(PREFIX)
    end

    # A last name.
    #
    # @return [String]
    # @example
    #   FFaker::NameIT.last_name #=> "Gattari"
    def last_name
      fetch_sample(LAST_NAMES)
    end

    # A first name.
    #
    # @return [String]
    # @example
    #   FFaker::NameIT.first_name #=> "Oliviero"
    def first_name
      fetch_sample(FIRST_NAMES)
    end

    # A first name and a last name, sometimes with a prefix.
    #
    # @return [String]
    # @example
    #   FFaker::NameIT.name #=> "Sig.na Filippo Rossi"
    def name
      case rand(0..9)
      when 5, 7 then "#{prefix} #{first_name} #{last_name}"
      else "#{first_name} #{last_name}"
      end
    end
  end
end
