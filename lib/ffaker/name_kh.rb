# frozen_string_literal: true

module FFaker
  # Generates Khmer names.
  module NameKH
    extend ModuleUtils
    extend self

    # A family name followed by a given name.
    #
    # @return [String]
    # @example
    #   FFaker::NameKH.name #=> "សួង ប៊ុនធឿន"
    def name
      "#{last_name} #{first_name}"
    end

    # A family name.
    #
    # @return [String]
    # @example
    #   FFaker::NameKH.last_name #=> "យឺម"
    def last_name
      fetch_sample(LAST_NAMES)
    end

    # A given name.
    #
    # @return [String]
    # @example
    #   FFaker::NameKH.first_name #=> "ជាតា"
    def first_name
      fetch_sample(FIRST_NAMES)
    end

    # A nickname.
    #
    # @return [String]
    # @example
    #   FFaker::NameKH.nick_name #=> "ស្រីណេ"
    def nick_name
      fetch_sample(NICK_NAMES)
    end
  end
end
