# frozen_string_literal: true

module FFaker
  # Generates strings that match a regular expression.
  module String
    extend ModuleUtils
    extend self

    BACKSLASH = '\\'
    DASH      = '-'

    LOWERS     = Array('a'..'z').freeze
    UPPERS     = Array('A'..'Z').freeze
    LETTERS    = LOWERS + UPPERS
    NUMBERS    = Array('0'..'9').freeze
    WORD_CHARS = LETTERS + NUMBERS + ['_']
    SPACES     = [' ', "\t"].freeze
    ESCAPEABLE_CHARS = ['\\', '/', '.', '(', ')', '[', ']', '{', '}'].freeze

    # A string that matches a simple regular expression.
    #
    # Supports literal characters, \w, \d, \s, character sets such as [a-z],
    # and the quantifiers `+`, `*` and `{n}`. Other characters are copied as is.
    #
    # @param exp [Regexp] The pattern.
    # @return [String]
    # @example
    #   FFaker::String.from_regexp(/[A-Z]{3}-\d{4}/) #=> "KYZ-3880"
    def from_regexp(exp)
      result = +''
      @last_token = nil

      # Drop surrounding /'s and split into characters
      tokens = exp.inspect[1...-1].chars
      result << process_token(tokens) until tokens.empty?

      result
    end

    private

    def generate_range(tokens)
      result = []
      until tokens.empty?
        token = tokens.shift
        if token == DASH && tokens.first && result.last
          result += Array(result.pop..tokens.shift)
        else
          result << (token == BACKSLASH ? special(tokens.shift) : token)
        end
      end
      result
    end

    def process_token(tokens)
      return '' if tokens.empty?

      token = tokens.shift

      case token
      when '?'
        # TODO: Let ? generate nothing
        '' # We already printed its target
      when '+' then repeat_last_token(tokens, token, optional: false)
      when '*' then repeat_last_token(tokens, token, optional: true)
      when '{' then repeat_last_token_n_times(tokens)
      else generate_token(token, tokens)
      end
    end

    # Handles `+` and `*`: run the last token once more, and maybe leave the
    # quantifier on the stack so it runs again. `*` may also produce nothing.
    def repeat_last_token(tokens, quantifier, optional:)
      tokens.unshift(quantifier) if rand(0..1) == 1
      return '' if optional && rand(0..1) == 1

      process_token(@last_token)
    end

    # Handles `{n}`: the last token was already printed once, so run it n - 1 more times.
    def repeat_last_token_n_times(tokens)
      number = +''
      while (ch = tokens.shift) != '}'
        number << ch
      end
      last_token = @last_token.dup
      Array.new(number.to_i - 1) { process_token(last_token.dup) }.join
    end

    def generate_token(token, tokens)
      case token
      when /\w/
        @last_token = [token]
        token
      when BACKSLASH then generate_escape(tokens)
      when '[' then generate_set(tokens)
      else
        token
      end
    end

    def generate_escape(tokens)
      token = tokens.shift
      @last_token = ['\\', token]
      special(token)
    end

    def generate_set(tokens)
      set = []
      while (ch = tokens.shift) != ']'
        set << ch
      end
      @last_token = ['['] + set + [']']

      # Return the sample directly: going through process_token would make
      # @last_token the sampled character, so quantifiers repeat it instead
      # of sampling the set again.
      fetch_sample(generate_range(set))
    end

    def special(token)
      case token
      when 'w' then fetch_sample(WORD_CHARS)
      when 'd' then fetch_sample(NUMBERS)
      when 's' then fetch_sample(SPACES)
      when *ESCAPEABLE_CHARS then token
      else
        ''
      end
    end
  end
end
