# frozen_string_literal: true

module FFaker
  # Generates book titles, authors, genres and covers.
  module Book
    require 'cgi/escape'

    extend ModuleUtils
    extend self

    # A book title.
    #
    # @return [String]
    # @example
    #   FFaker::Book.title #=> "Journey of the Forbidden Brain"
    def title
      case rand(0..1)
      when 0 then simple_title
      when 1 then title_with_prefix
      end
    end

    # A book genre.
    #
    # @return [String]
    # @example
    #   FFaker::Book.genre #=> "Poetry"
    def genre
      fetch_sample(GENRES)
    end

    # An author name.
    #
    # @return [String]
    # @example
    #   FFaker::Book.author #=> "Titus Kuhlman"
    def author
      FFaker::Name.name
    end

    # A random number of 10 or 11 digits. It is not a valid ISBN.
    #
    # @return [String]
    # @example
    #   FFaker::Book.isbn #=> "22760759771"
    def isbn
      rand(1_000_000_000...25_000_000_000).to_s
    end

    # A book description made of Lorem sentences.
    #
    # @param sentence_count [Integer] Minimum number of sentences; up to two more may be added at random.
    # @return [String]
    # @example
    #   FFaker::Book.description #=> "Cupiditate veniam molestiae voluptatem ducimus. Consectetur recusandae debitis..."
    def description(sentence_count = 3)
      FFaker::Lorem.paragraph(sentence_count)
    end

    # A cover image URL. Takes the same options as {Avatar#image}.
    #
    # @param args [Array] Deprecated positional form of the keyword arguments.
    # @param slug [String, nil] Text the image is generated from.
    # @param size [String] Image size, as "WIDTHxHEIGHT".
    # @param format [String] Image format: "png", "jpg" or "bmp".
    # @param bgset [Integer, String, nil] Background set, 1 or 2.
    # @return [String]
    # @example
    #   FFaker::Book.cover #=> "https://robohash.org/nullavoluptasporro.png?size=300x300"
    def cover(*args, slug: nil, size: '300x300', format: 'png', bgset: nil)
      if args.any?
        warn "Positional arguments for Book##{__method__} are deprecated. Please use keyword arguments."
        slug = args[0]
        size = args[1] if args.size > 1
        format = args[2] if args.size > 2
        bgset = args[3] if args.size > 3
      end

      FFaker::Avatar.image(slug: slug, size: size, format: format, bgset: bgset)
    end

    # A URL for an O RLY? parody book cover.
    #
    # @param name [String] Book title.
    # @param book_author [String] Author name.
    # @param top_text [String] Text above the title.
    # @return [String]
    # @example
    #   FFaker::Book.orly_cover #=> "https://orly-appstore.herokuapp.com/generate?title=Hungry+Imp&top_text=Praise&a..."
    def orly_cover(name = title, book_author = author, top_text = genre)
      'https://orly-appstore.herokuapp.com/generate?' \
        "title=#{CGI.escape(name)}&" \
        "top_text=#{CGI.escape(top_text)}&" \
        "author=#{CGI.escape(book_author)}&" \
        "image_code=#{Random.rand(1..40)}&" \
        "theme=#{Random.rand(1..16)}"
    end

    private

    def simple_title
      "#{fetch_sample(ADJ_AND_ADV)} #{fetch_sample(NOUNS)}"
    end

    def title_with_prefix
      "#{fetch_sample(PREFIXES)} #{simple_title}"
    end
  end
end
