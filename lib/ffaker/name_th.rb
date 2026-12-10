# frozen_string_literal: true

module FFaker
  # Source: http://www.thai-language.com/
  module NameTH
    extend ModuleUtils
    extend self

    # A first name.
    #
    # @return [String]
    # @example
    #   FFaker::NameTH.first_name #=> "พรรณี"
    def first_name
      fetch_sample(FIRST_NAMES)
    end

    # A last name.
    #
    # @return [String]
    # @example
    #   FFaker::NameTH.last_name #=> "ติณสูลานนท์"
    def last_name
      fetch_sample(LAST_NAMES)
    end

    # A nickname.
    #
    # @return [String]
    # @example
    #   FFaker::NameTH.nick_name #=> "ปู "
    def nick_name
      fetch_sample(NICK_NAMES)
    end

    # A first name followed by a last name.
    #
    # @return [String]
    # @example
    #   FFaker::NameTH.name #=> "สมบูรณ์  รักไทย"
    def name
      "#{first_name} #{last_name}"
    end
  end
end
