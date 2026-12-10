# frozen_string_literal: true

module FFaker
  # Generates Swedish company names.
  module CompanySE
    extend ModuleUtils
    extend self

    SUFFIXES = %w[AB Aktiebolag Ab].freeze

    # A company name.
    #
    # @return [String]
    # @example
    #   FFaker::CompanySE.name #=> "Beier-Gislason"
    def name
      case rand(0..3)
      when 0 then "#{NameSE.last_name} #{suffix}"
      when 1 then "#{NameSE.last_name}-#{NameSE.last_name}"
      when 2 then "#{NameSE.last_name}-#{NameSE.last_name} #{suffix}"
      when 3 then "#{NameSE.last_name}, #{NameSE.last_name} och #{NameSE.last_name}"
      end
    end

    # A company suffix, such as "AB".
    #
    # @return [String]
    # @example
    #   FFaker::CompanySE.suffix #=> "AB"
    def suffix
      fetch_sample(SUFFIXES)
    end
  end
end
