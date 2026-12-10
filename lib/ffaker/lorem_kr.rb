# frozen_string_literal: true

module FFaker
  # Generates Korean placeholder text.
  module LoremKR
    extend ModuleUtils
    extend self

    # A single word.
    #
    # @return [String]
    # @example
    #   FFaker::LoremKR.word #=> "구름"
    def word
      fetch_sample(WORDS)
    end

    # An array of words.
    #
    # @param num [Integer] Number of words.
    # @return [Array<String>]
    # @example
    #   FFaker::LoremKR.words #=> ["사랑하세", "가을", "저"]
    def words(num = 3)
      fetch_sample(WORDS, count: num)
    end

    # A sentence.
    #
    # @param word_count [Integer] Minimum number of words; a few more are added at random.
    # @return [String]
    # @example
    #   FFaker::LoremKR.sentence #=> "동해 남산 충성을 마르고 소나무 무궁화."
    def sentence(word_count = 4)
      "#{words(word_count + rand(1..5)).join(' ')}."
    end

    alias phrase sentence

    # An array of sentences.
    #
    # @param sentence_count [Integer] Number of sentences.
    # @return [Array<String>]
    # @example
    #   FFaker::LoremKR.sentences #=> ["가을 없이 우리 두른 공활한데 철갑을 높...", "즐거우나 만세 기상과 보우하사 닳도록 길...", ...]
    def sentences(sentence_count = 3)
      (1..sentence_count).map { sentence }
    end

    alias phrases sentences

    # A paragraph.
    #
    # @param sentence_count [Integer] Minimum number of sentences; up to two more may be added at random.
    # @return [String]
    # @example
    #   FFaker::LoremKR.paragraph #=> "마르고 물과 위에 삼천리 철갑을. 위에 우리나라 소나무 이 저 나라. 다하여 물과 하늘 무궁화 소나무 달은 저 위에. 듯 백두산이 즐거우나..."
    def paragraph(sentence_count = 3)
      sentences(sentence_count + rand(0..2)).join(' ')
    end

    # An array of paragraphs.
    #
    # @param paragraph_count [Integer] Number of paragraphs.
    # @return [Array<String>]
    # @example
    #   FFaker::LoremKR.paragraphs #=> ["나라 동해 만세 사람 대한으로. 보전하세...", "달은 하늘 하느님이 불변함은 백두산이. ...", ...]
    def paragraphs(paragraph_count = 3)
      (1..paragraph_count).map { paragraph }
    end
  end
end
