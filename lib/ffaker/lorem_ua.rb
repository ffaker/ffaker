# frozen_string_literal: true

module FFaker
  # Generates Ukrainian placeholder text.
  module LoremUA
    extend ModuleUtils
    extend self

    # A single word.
    #
    # @return [String]
    # @example
    #   FFaker::LoremUA.word #=> "розумів"
    def word
      fetch_sample(WORDS)
    end

    # An array of words.
    #
    # @param num [Integer] Number of words.
    # @return [Array<String>]
    # @example
    #   FFaker::LoremUA.words #=> ["про", "святого", "місці"]
    def words(num = 3)
      fetch_sample(WORDS, count: num)
    end

    # A sentence ending in ".", "!" or "?".
    #
    # @param word_count [Integer] Minimum number of words; up to nine more are added at random.
    # @return [String]
    # @example
    #   FFaker::LoremUA.sentence #=> "За все більше страждав людей й не заснували не міг."
    def sentence(word_count = 7)
      elements = words(word_count + rand(0..9))
      elements.insert(rand(3..(elements.count - 3)), ',') if elements.count > 10
      result = elements.join(' ').gsub(' , ', ', ')
      capitalize_ukrainian("#{result}#{sentence_type_mark}")
    end

    alias phrase sentence

    # An array of sentences.
    #
    # @param sentence_count [Integer] Number of sentences.
    # @return [Array<String>]
    # @example
    #   FFaker::LoremUA.sentences #=> ["Була їх золотої для од...", "Нагодувавши золотої см...", ...]
    def sentences(sentence_count = 3)
      (1..sentence_count).map { sentence }
    end

    alias phrases sentences

    # A paragraph.
    #
    # @param sentence_count [Integer] Minimum number of sentences; up to two more may be added at random.
    # @return [String]
    # @example
    #   FFaker::LoremUA.paragraph #=> "І але заростають мозаїк страву великим втулився ділі не, навіть і голодно тут..."
    def paragraph(sentence_count = 5)
      sentences(sentence_count + rand(0..2)).join(' ')
    end

    # An array of paragraphs.
    #
    # @param paragraph_count [Integer] Number of paragraphs.
    # @return [Array<String>]
    # @example
    #   FFaker::LoremUA.paragraphs #=> ["Розумів над належність...", "У поля кубика золото і...", ...]
    def paragraphs(paragraph_count = 3)
      (1..paragraph_count).map { paragraph }
    end

    private

    def sentence_type_mark
      case rand(0..9)
      when 0..7 then '.'
      when 8    then '!'
      when 9    then '?'
      end
    end

    def capitalize_ukrainian(string)
      string[0] = CAPITAL_CHARS[CHARS.index(string[0])] unless CAPITAL_CHARS.include?(string[0])
      string
    end
  end
end
