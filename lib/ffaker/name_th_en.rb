# frozen_string_literal: true

require_relative 'name_th'

module FFaker
  # Generates Thai names in Latin script.
  module NameTHEN
    extend ModuleUtils
    extend self

    # A first name.
    #
    # @return [String]
    # @example
    #   FFaker::NameTHEN.first_name #=> "Kannika"
    def first_name
      fetch_sample(FIRST_NAMES)
    end

    # A last name.
    #
    # @return [String]
    # @example
    #   FFaker::NameTHEN.last_name #=> "Srisati"
    def last_name
      fetch_sample(LAST_NAMES)
    end

    # A nickname.
    #
    # @return [String]
    # @example
    #   FFaker::NameTHEN.nick_name #=> "Bum"
    def nick_name
      fetch_sample(NICK_NAMES)
    end

    # A first name followed by a last name.
    #
    # @return [String]
    # @example
    #   FFaker::NameTHEN.name #=> "Totsaken Rojjanasukchai"
    def name
      "#{first_name} #{last_name}"
    end
  end
end
