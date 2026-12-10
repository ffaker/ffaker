# frozen_string_literal: true

module FFaker
  # Generates Traditional Chinese placeholder text.
  module LoremTW
    extend ModuleUtils
    extend self

    # Mixed into the array returned by {LoremTW#sentences}, so it still reads as
    # one paragraph when used as a string.
    module Sentences
      # The sentences joined with spaces, with the final comma replaced by "。".
      #
      # @return [String]
      # @example
      #   FFaker::LoremTW.sentences(2).to_s #=> "氣勢磅礴破解上升象牙白四海為家, 各抒己見時明時暗千奇百怪碩果累累當機立斷暴雨如注熱淚盈眶九牛一毛。"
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
    #   FFaker::LoremTW.word #=> "訂單"
    def word
      fetch_sample(WORDS)
    end

    # An array of words.
    #
    # @param num [Integer] Number of words.
    # @return [Array<String>]
    # @example
    #   FFaker::LoremTW.words #=> ["喜笑顏開", "秋實累累", "五體投地"]
    def words(num = 3)
      fetch_sample(WORDS, count: num)
    end

    # A run of words ending with a comma.
    #
    # @param word_count [Integer] Minimum number of words; a few more are added at random.
    # @return [String]
    # @example
    #   FFaker::LoremTW.sentence #=> "於心不安半夢半醒天高雲淡無牽無掛秋風涼爽專心致志熱情頁面喜笑顏開,"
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
    #   FFaker::LoremTW.sentences #=> ["天寒地凍魚龍混雜一身是膽上升拳打腳踢憂愁不安...", "毫無希望十萬火急足下生輝潔白如玉長短不同舉世...", ...]
    def sentences(sentence_count = 3)
      (1..sentence_count).map { sentence }.extend(Sentences)
    end

    # A paragraph.
    #
    # @param sentence_count [Integer] Minimum number of sentences; up to two more may be added at random.
    # @return [String]
    # @example
    #   FFaker::LoremTW.paragraph #=> "疾惡如仇返老還童振奮人心形態不一健步如飛嘩嘩啦啦, 秋實累累五谷豐登聞名於世千里冰封面黃肌瘦與世長辭, 潸然淚下拾金不昧借屍還魂十拿九穩徐徐六道輪回, 再..."
    def paragraph(sentence_count = 3)
      sentences(sentence_count + rand(0..2)).to_s
    end

    # An array of paragraphs.
    #
    # @param paragraph_count [Integer] Number of paragraphs.
    # @return [Array<String>]
    # @example
    #   FFaker::LoremTW.paragraphs #=> ["在任何北風呼嘯學習, 青黃不接喪失人性細雨如...", "學習驚濤駭浪大名鼎鼎一手遮天五彩繽紛, 毅然...", ...]
    def paragraphs(paragraph_count = 3)
      (1..paragraph_count).map { paragraph }
    end
  end
end
