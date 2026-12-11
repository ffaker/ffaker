# frozen_string_literal: true

module FFaker
  # Based on Perl's Text::Lorem
  module LoremAR
    extend ModuleUtils
    extend self

    # A single word.
    #
    # @return [String]
    # @example
    #   FFaker::LoremAR.word #=> "واتّجه"
    def word
      fetch_sample(WORDS)
    end

    # An array of words.
    #
    # @param num [Integer] Number of words.
    # @return [Array<String>]
    # @example
    #   FFaker::LoremAR.words #=> ["يتم", "المنتصرة", "ربع"]
    def words(num = 3)
      fetch_sample(WORDS, count: num)
    end

    # A sentence.
    #
    # @param word_count [Integer] Minimum number of words; a few more are added at random.
    # @return [String]
    # @example
    #   FFaker::LoremAR.sentence #=> "ما, لألمانيا عام بلا بريطانيا،."
    def sentence(word_count = 4)
      first_word, *last_words = words(word_count + rand(1..5))
      "#{[first_word.capitalize, *last_words].join(' ')}."
    end

    alias phrase sentence

    # An array of sentences.
    #
    # @param sentence_count [Integer] Number of sentences.
    # @return [Array<String>]
    # @example
    #   FFaker::LoremAR.sentences #=> ["جهة بـ النازيين به، مما.", "الصعداء أن المزيفة أفاق.", ...]
    def sentences(sentence_count = 3)
      (1..sentence_count).map { sentence }
    end

    alias phrases sentences

    # A paragraph.
    #
    # @param sentence_count [Integer] Minimum number of sentences; up to two more may be added at random.
    # @return [String]
    # @example
    #   FFaker::LoremAR.paragraph #=> "التي من أثره، شيء, هو بالسيطرة,. بالجانب عن جوي عن. تم اوروبا قد لبولندا، حول..."
    def paragraph(sentence_count = 3)
      sentences(sentence_count + rand(0..2)).join(' ')
    end

    # An array of paragraphs.
    #
    # @param paragraph_count [Integer] Number of paragraphs.
    # @return [Array<String>]
    # @example
    #   FFaker::LoremAR.paragraphs #=> ["أي ليبين السادس أجزاء,...", "قد سقط قتيل، حول. ستال...", ...]
    def paragraphs(paragraph_count = 3)
      (1..paragraph_count).map { paragraph }
    end
  end
end
