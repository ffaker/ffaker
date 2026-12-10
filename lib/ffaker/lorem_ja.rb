# frozen_string_literal: true

module FFaker
  # Generates Japanese placeholder text.
  module LoremJA
    extend ModuleUtils
    extend self

    # A single Japanese character.
    #
    # @return [String]
    # @example
    #   FFaker::LoremJA.character #=> "そ"
    def character
      fetch_sample(CHARACTERS)
    end

    # A string of random characters.
    #
    # @param count [Integer] Number of characters.
    # @return [String]
    # @example
    #   FFaker::LoremJA.characters #=> "６１じ￥ねりぬん％ぢめ８らち－たぽでばえ"
    def characters(count = 20)
      fetch_sample(CHARACTERS, count: count).join
    end

    # A single word.
    #
    # @return [String]
    # @example
    #   FFaker::LoremJA.word #=> "粒"
    def word
      fetch_sample(WORDS)
    end

    # An array of words.
    #
    # @param count [Integer] Number of words.
    # @return [Array<String>]
    # @example
    #   FFaker::LoremJA.words #=> ["いっしょ", "教室", "ほんとう"]
    def words(count = 3)
      fetch_sample(WORDS, count: count)
    end

    # A sentence.
    #
    # @return [String]
    # @example
    #   FFaker::LoremJA.sentence #=> "と言いながら"
    def sentence
      fetch_sample(SENTENCES)
    end

    # An array of sentences.
    #
    # @param count [Integer] Number of sentences.
    # @return [Array<String>]
    # @example
    #   FFaker::LoremJA.sentences #=> ["先生はしばらく困ったようすでしたが", "ぎんがというところをひろげ", "もちろんカムパネルラも知っている"]
    def sentences(count = 3)
      (1..count).map { fetch_sample(SENTENCES) }
    end

    # A paragraph: sentences joined with "、" and a closing sentence.
    #
    # @param sentence_count [Integer] Number of sentences before the closing one.
    # @return [String]
    # @example
    #   FFaker::LoremJA.paragraph #=> "そうだ僕は知っていたのだ、すぐに返事をしなかったのは、たしかにあれがみんな星だと、自分で星図を指しました。"
    def paragraph(sentence_count = 3)
      "#{sentences(sentence_count).join('、')}、#{fetch_sample(SENTENCES_END)}。"
    end

    # An array of paragraphs.
    #
    # @param count [Integer] Number of paragraphs.
    # @return [Array<String>]
    # @example
    #   FFaker::LoremJA.paragraphs #=> ["そして教室じゅうはしばらく机の蓋をあけたりし...", "本を読むひまも読む本もないので、ぎんがという...", ...]
    def paragraphs(count = 3)
      (1..count).map { paragraph }
    end
  end
end
