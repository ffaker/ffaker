# frozen_string_literal: true

module FFaker
  # Generates NATO phonetic alphabet code words.
  module NatoAlphabet
    extend ModuleUtils
    extend self

    STOP_CODE = 'STOP'
    CODES = ALPHABET_CODES + NUMERIC_CODES + [STOP_CODE]

    # A letter or digit code word, or "STOP".
    #
    # @return [String]
    # @example
    #   FFaker::NatoAlphabet.code #=> "FIVE"
    def code
      fetch_sample(CODES)
    end

    # A letter code word, such as "ALFA".
    #
    # @return [String]
    # @example
    #   FFaker::NatoAlphabet.alphabetic_code #=> "FOXTROT"
    def alphabetic_code
      fetch_sample(ALPHABET_CODES)
    end

    # A digit code word, such as "NINER".
    #
    # @return [String]
    # @example
    #   FFaker::NatoAlphabet.numeric_code #=> "THREE"
    def numeric_code
      fetch_sample(NUMERIC_CODES)
    end

    # A call sign of two letter code words and a digit code word.
    #
    # @return [String]
    # @example
    #   FFaker::NatoAlphabet.callsign #=> "SIERRA-BRAVO-NINE"
    def callsign
      codify('?-?-#')
    end

    # Replaces each ? with a letter code word, each # with a digit code word and each . with "STOP".
    #
    # @param masks [String] The pattern. Other characters are kept as they are.
    # @return [String]
    # @example
    #   FFaker::NatoAlphabet.codify('?? #.') #=> "YANKEELIMA ONESTOP"
    def codify(masks)
      masks.scan(/./).map do |c|
        case c
        when '#' then fetch_sample(NUMERIC_CODES)
        when '?' then fetch_sample(ALPHABET_CODES)
        when '.' then STOP_CODE
        else c
        end
      end.join
    end
  end
end
