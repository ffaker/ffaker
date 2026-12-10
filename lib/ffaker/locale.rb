# frozen_string_literal: true

module FFaker
  # Generates language names and ISO 639-1 language codes.
  module Locale
    extend ModuleUtils
    extend self

    # An ISO 639-1 language code.
    #
    # @param given_language [String, nil] A language name to look up. When nil or unknown, a random code is returned.
    # @return [String]
    # @example
    #   FFaker::Locale.code           #=> "IN"
    #   FFaker::Locale.code('Korean') #=> "KO"
    def code(given_language = nil)
      code_index = LANGUAGE.index(given_language)
      return LANGUAGE_CODE[code_index] if given_language && code_index

      fetch_sample(LANGUAGE_CODE)
    end

    # A language name.
    #
    # @param given_code [String, nil] A language code to look up, in any case. When nil or unknown, a random language is
    #   returned.
    # @return [String]
    # @example
    #   FFaker::Locale.language       #=> "Inupiak"
    #   FFaker::Locale.language('ko') #=> "Korean"
    def language(given_code = nil)
      language_index = LANGUAGE_CODE.index(given_code&.upcase)
      return LANGUAGE[language_index] if given_code && language_index

      fetch_sample(LANGUAGE)
    end
  end
end
