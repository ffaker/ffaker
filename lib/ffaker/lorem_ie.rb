# frozen_string_literal: true

module FFaker
  # Generates Irish placeholder text.
  module LoremIE
    extend ModuleUtils
    extend self

    # A single word.
    #
    # @return [String]
    # @example
    #   FFaker::LoremIE.word #=> "feannóg"
    def word
      fetch_sample(WORDS)
    end

    # An array of words.
    #
    # @param num [Integer] Number of words.
    # @return [Array<String>]
    # @example
    #   FFaker::LoremIE.words #=> ["leamhan", "snag", "fuiseog"]
    def words(num = 3)
      fetch_sample(WORDS, count: num)
    end

    # An Irish sentence.
    #
    # @return [String]
    # @example
    #   FFaker::LoremIE.sentence #=> "Is fearr liom seacláid!"
    def sentence
      fetch_sample(SENTENCES)
    end

    alias phrase sentence

    # An array of sentences.
    #
    # @param sentence_count [Integer] Number of sentences.
    # @return [Array<String>]
    # @example
    #   FFaker::LoremIE.sentences #=> ["Is fearr liom seacláid!", "Is fearr liom seacláid!", ...]
    def sentences(sentence_count = 3)
      (1..sentence_count).map { fetch_sample(SENTENCES) }
    end

    alias phrases sentences

    # An Irish paragraph.
    #
    # @return [String]
    # @example
    #   FFaker::LoremIE.paragraph #=> "An cat: \"Tugann tú bia dom. Ligeann tú isteach is amach mé. Codlaím i d'ucht..."
    def paragraph
      fetch_sample(PARAGRAPHS)
    end

    # An array of paragraphs.
    #
    # @param paragraph_count [Integer] Number of paragraphs.
    # @return [Array<String>]
    # @example
    #   FFaker::LoremIE.paragraphs #=> ["An cat: \"Tugann tú bi...", "An cat: \"Tugann tú bi...", ...]
    def paragraphs(paragraph_count = 3)
      (1..paragraph_count).map { paragraph }
    end

    # An Irish question.
    #
    # @return [String]
    # @example
    #   FFaker::LoremIE.question #=> "Cén dáta atá ann inniu?"
    def question
      fetch_sample(QUESTIONS)
    end
  end
end
