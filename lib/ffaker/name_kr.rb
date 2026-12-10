# frozen_string_literal: true

module FFaker
  # Generates Korean names.
  module NameKR
    extend ModuleUtils
    extend self

    # A family name followed by a given name, without a space.
    #
    # @return [String]
    # @example
    #   FFaker::NameKR.name #=> "순범준"
    def name
      "#{last_name}#{first_name}"
    end

    # A family name and a given name, separated by a space.
    #
    # @return [String]
    # @example
    #   FFaker::NameKR.name_with_space #=> "제 규경"
    def name_with_space
      "#{last_name} #{first_name}"
    end

    # A given name.
    #
    # @return [String]
    # @example
    #   FFaker::NameKR.first_name #=> "경률"
    def first_name
      fetch_sample(FIRST_NAMES)
    end

    # A family name.
    #
    # @return [String]
    # @example
    #   FFaker::NameKR.last_name #=> "현"
    def last_name
      fetch_sample(LAST_NAMES)
    end

    alias last_first name
  end
end
