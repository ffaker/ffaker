# frozen_string_literal: true

module FFaker
  # Generates Chinese placeholder text.
  module LoremCN
    extend ModuleUtils
    extend self

    # Mixed into the array returned by {LoremCN#sentences}, so it still reads as
    # one paragraph when used as a string.
    module Sentences
      # The sentences joined with spaces, with the final comma replaced by "。".
      #
      # @return [String]
      # @example
      #   FFaker::LoremCN.sentences(2).to_s #=> "轻风徐徐指手画脚摩肩接踵惊慌失措车水马龙, 漫漫长夜聚精会神闻名于世当机立断白雪皑皑黑白相间红艳艳风平浪静。"
      def to_s
        result = join(' ')
        result[-1] = '。'
        result
      end
    end

    # A single word.
    #
    # @return [String]
    # @example
    #   FFaker::LoremCN.word #=> "雪花飞舞"
    def word
      fetch_sample(WORDS)
    end

    # An array of words.
    #
    # @param num [Integer] Number of words.
    # @return [Array<String>]
    # @example
    #   FFaker::LoremCN.words #=> ["七高八低", "谈论", "一眨眼"]
    def words(num = 3)
      fetch_sample(WORDS, count: num)
    end

    # A run of words ending with a comma.
    #
    # @param word_count [Integer] Minimum number of words; a few more are added at random.
    # @return [String]
    # @example
    #   FFaker::LoremCN.sentence #=> "振奋人心东张西望素车白马操之过急暴雨如注七嘴八舌,"
    def sentence(word_count = 4)
      s = words(word_count + rand(0..5))
      s = s.join
      "#{s},"
    end

    # An array of sentences. Its #to_s joins them and ends with "。"; see {Sentences#to_s}.
    #
    # @param sentence_count [Integer] Number of sentences.
    # @return [Array<String>]
    # @example
    #   FFaker::LoremCN.sentences #=> ["暑气逼人时高时低一瞬间一泻千里四通八达自私自...", "挥汗如雨水滴石穿惊弓之鸟千秋万代天老地荒与虎谋皮,", ...]
    def sentences(sentence_count = 3)
      (1..sentence_count).map { sentence }.extend(Sentences)
    end

    # A paragraph.
    #
    # @param sentence_count [Integer] Minimum number of sentences; up to two more may be added at random.
    # @return [String]
    # @example
    #   FFaker::LoremCN.paragraph #=> "白浪滔天一日三秋人流如潮毅然决然杀鸡儆猴波浪滚滚五光十色绚丽多彩一本万利, 惊弓之鸟天寒地冻一言九鼎一身是胆鸟瞰招兵买马危峰兀立, 火红前思后想自高自大车..."
    def paragraph(sentence_count = 3)
      sentences(sentence_count + rand(0..2)).to_s
    end

    # An array of paragraphs.
    #
    # @param paragraph_count [Integer] Number of paragraphs.
    # @return [Array<String>]
    # @example
    #   FFaker::LoremCN.paragraphs #=> ["气势磅礴不干不净绿浪滚滚激动不已热浪滚滚一手...", "闻名于世叮叮当当头重脚轻天昏地暗, 自言自语...", ...]
    def paragraphs(paragraph_count = 3)
      (1..paragraph_count).map { paragraph }
    end
  end
end
