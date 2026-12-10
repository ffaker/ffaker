# frozen_string_literal: true

module FFaker
  # Based on Perl's Text::Lorem
  module LoremBR
    extend ModuleUtils
    extend self

    # A string of random characters.
    #
    # @param character_count [Integer] Number of characters.
    # @return [String]
    # @example
    #   FFaker::LoremBR.characters #=> "zgc7hnpp297slkdwlvgfwrk67m1untsdfp7j7rkesy1yzg6z0b45wc7ljjujsuh44onjk3twzzsd..."
    def characters(character_count = 255)
      character_count = 0 if character_count.negative?
      Array.new(character_count).map { fetch_sample(CHARACTERS) }.join
    end

    # A single word.
    #
    # @return [String]
    # @example
    #   FFaker::LoremBR.word #=> "ocorrem"
    def word
      fetch_sample(WORDS)
    end

    # An array of words.
    #
    # @param num [Integer] Number of words.
    # @return [Array<String>]
    # @example
    #   FFaker::LoremBR.words #=> ["denunciamos", "labuta", "ame"]
    def words(num = 3)
      fetch_sample(WORDS, count: num)
    end

    # A sentence.
    #
    # @param word_count [Integer] Minimum number of words; a few more are added at random.
    # @return [String]
    # @example
    #   FFaker::LoremBR.sentence #=> "Não distinguir conseqüências repudiados os."
    def sentence(word_count = 4)
      first_word, *last_words = words(word_count + rand(1..5))
      return "#{first_word.capitalize} #{last_words.join(' ')}." if last_words

      first_word.capitalize
    end

    alias phrase sentence

    # An array of sentences.
    #
    # @param sentence_count [Integer] Number of sentences.
    # @return [Array<String>]
    # @example
    #   FFaker::LoremBR.sentences #=> ["Vantagem de darei cega...", "Problemas produz maior...", ...]
    def sentences(sentence_count = 3)
      (1..sentence_count).map { sentence }
    end

    alias phrases sentences

    # A paragraph.
    #
    # @param sentence_count [Integer] Minimum number of sentences; up to two more may be added at random.
    # @return [String]
    # @example
    #   FFaker::LoremBR.paragraph #=> "Prever quem casos evitar desfrutar antipatia enganados tolera ocorrem. Negóci..."
    def paragraph(sentence_count = 3)
      sentences(sentence_count + rand(0..2)).join(' ')
    end

    # An array of paragraphs.
    #
    # @param paragraph_count [Integer] Number of paragraphs.
    # @return [Array<String>]
    # @example
    #   FFaker::LoremBR.paragraphs #=> ["Com freqüentemente den...", "Verdade da desmoraliza...", ...]
    def paragraphs(paragraph_count = 3)
      (1..paragraph_count).map { paragraph }
    end
  end
end
