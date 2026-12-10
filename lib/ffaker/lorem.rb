# frozen_string_literal: true

module FFaker
  # Based on Perl's Text::Lorem
  module Lorem
    extend ModuleUtils
    extend self

    # A string of random lowercase letters and digits.
    #
    # @param character_count [Integer] Number of characters.
    # @return [String]
    # @example
    #   FFaker::Lorem.characters(10) #=> "4ssmvxtd2n"
    def characters(character_count = 255)
      character_count = 0 if character_count.negative?
      Array.new(character_count).map { fetch_sample(CHARACTERS) }.join
    end

    # A single word.
    #
    # @return [String]
    # @example
    #   FFaker::Lorem.word #=> "quam"
    def word
      fetch_sample(WORDS)
    end

    # An array of words.
    #
    # @param num [Integer] Number of words.
    # @return [Array<String>]
    # @example
    #   FFaker::Lorem.words #=> ["molestiae", "delectus", "consectetur"]
    def words(num = 3)
      fetch_sample(WORDS, count: num)
    end

    # A sentence.
    #
    # @param word_count [Integer] Minimum number of words; a few more are added at random.
    # @return [String]
    # @example
    #   FFaker::Lorem.sentence #=> "Deleniti iure praesentium quas minus officia."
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
    #   FFaker::Lorem.sentences(2) #=> ["Corrupti iste inventore commodi lib...", "Id ad veniam at animi."]
    def sentences(sentence_count = 3)
      (1..sentence_count).map { sentence }
    end

    alias phrases sentences

    # A paragraph.
    #
    # @param sentence_count [Integer] Minimum number of sentences; up to two more may be added at random.
    # @return [String]
    # @example
    #   FFaker::Lorem.paragraph #=> "Aperiam explicabo perferendis dicta iusto. Facilis quibusdam accusantium volupt..."
    def paragraph(sentence_count = 3)
      sentences(sentence_count + rand(0..2)).join(' ')
    end

    # An array of paragraphs.
    #
    # @param paragraph_count [Integer] Number of paragraphs.
    # @return [Array<String>]
    # @example
    #   FFaker::Lorem.paragraphs(2) #=> ["Dolor eveniet quas culpa consequatu...", ...]
    def paragraphs(paragraph_count = 3)
      (1..paragraph_count).map { paragraph }
    end
  end
end
