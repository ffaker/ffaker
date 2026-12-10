# frozen_string_literal: true

module FFaker
  # Generates German names.
  module NameDE
    include FFaker::Name

    extend ModuleUtils
    extend self

    PREFIXES = %w[Herr Frau Dr. Prof.].freeze

    # A first name and a last name, sometimes with a prefix.
    #
    # @return [String]
    # @example
    #   FFaker::NameDE.name #=> "Olga Gerhold"
    def name
      case rand(0..9)
      when 0 then "#{prefix} #{first_name} #{last_name}"
      else "#{first_name} #{last_name}"
      end
    end

    # A first name.
    #
    # @return [String]
    # @example
    #   FFaker::NameDE.first_name #=> "Michel"
    def first_name
      fetch_sample(FIRST_NAMES)
    end

    # A last name.
    #
    # @return [String]
    # @example
    #   FFaker::NameDE.last_name #=> "O'Reilly"
    def last_name
      fetch_sample(LAST_NAMES)
    end

    # A title, such as "Dr." or "Prof.".
    #
    # @return [String]
    # @example
    #   FFaker::NameDE.prefix #=> "Prof."
    def prefix
      fetch_sample(PREFIXES)
    end
  end
end
