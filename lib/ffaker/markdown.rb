# frozen_string_literal: true

module FFaker
  # Generates random Markdown-formatted text.
  # Requires FFaker::Lorem module for text content.
  module Markdown
    extend ModuleUtils
    extend self

    HEADERS = (1..6).map { |i| '#' * i }.freeze
    EMPHASIS_MARKERS = %w[* **].freeze
    HR_MARKERS = %w[--- *** ___].freeze
    CODE_LANGUAGES = %w[ruby python javascript java go rust c cpp shell].freeze

    # A Markdown heading.
    #
    # @param header_level [Integer, nil] Heading level, clamped to 1..6. When nil, a random level is used.
    # @return [String]
    # @example
    #   FFaker::Markdown.header    #=> "###### Nam Atque Laudantium Minima"
    #   FFaker::Markdown.header(2) #=> "## Voluptas Dolore"
    def header(header_level = nil)
      level = header_level ? header_level.clamp(1, 6) : rand(1..6)
      prefix = '#' * level
      "#{prefix} #{FFaker::Lorem.words(rand(2..5)).map(&:capitalize).join(' ')}"
    end

    # One to three words in italic or bold.
    #
    # @return [String]
    # @example
    #   FFaker::Markdown.emphasis #=> "*nemo*"
    def emphasis
      marker = fetch_sample(EMPHASIS_MARKERS)
      "#{marker}#{FFaker::Lorem.words(rand(1..3)).join(' ')}#{marker}"
    end

    # A word in inline code.
    #
    # @return [String]
    # @example
    #   FFaker::Markdown.inline_code #=> "`corrupti`"
    def inline_code
      "`#{FFaker::Lorem.word}`"
    end

    # A fenced code block.
    #
    # @param language [String, nil] Language after the opening fence. When nil, a random one is used.
    # @return [String]
    # @example
    #   FFaker::Markdown.block_code('ruby') #=> "```ruby\n  animi quam\n  accusamus quae\n  a nesciunt\n```"
    def block_code(language = nil)
      lang = language || fetch_sample(CODE_LANGUAGES)
      lines = Array.new(rand(2..6)) { "  #{FFaker::Lorem.words(rand(2..5)).join(' ')}" }
      "```#{lang}\n#{lines.join("\n")}\n```"
    end

    # A Markdown link.
    #
    # @return [String]
    # @example
    #   FFaker::Markdown.link #=> "[Dignissimos](http://schmidt.com)"
    def link
      text = FFaker::Lorem.words(rand(1..3)).map(&:capitalize).join(' ')
      url = FFaker::Internet.http_url
      "[#{text}](#{url})"
    end

    # A Markdown image.
    #
    # @return [String]
    # @example
    #   FFaker::Markdown.image #=> "![Vitae](https://dummyimage.com/300x300/180d17/0607ee.png?text=)"
    def image
      alt = FFaker::Lorem.words(rand(1..3)).map(&:capitalize).join(' ')
      url = FFaker::Image.url
      "![#{alt}](#{url})"
    end

    # A block quote, one sentence per line.
    #
    # @param sentence_count [Integer] Number of lines.
    # @return [String]
    # @example
    #   FFaker::Markdown.blockquote #=> "> Maiores beatae velit distinctio in voluptatibus."
    def blockquote(sentence_count = 1)
      FFaker::Lorem.sentences(sentence_count).map { |s| "> #{s}" }.join("\n")
    end

    # A numbered list.
    #
    # @param item_count [Integer] Number of items.
    # @return [String]
    # @example
    #   FFaker::Markdown.ordered_list(2) #=> "1. Facilis omnis maxime error ullam alias hic unde.\n2. Accusantium di..."
    def ordered_list(item_count = 3)
      Array.new(item_count) { |i| "#{i + 1}. #{FFaker::Lorem.sentence}" }.join("\n")
    end

    # A bulleted list.
    #
    # @param item_count [Integer] Number of items.
    # @return [String]
    # @example
    #   FFaker::Markdown.unordered_list(2) #=> "- Ducimus necessitatibus blanditiis veniam recusandae voluptates.\n-..."
    def unordered_list(item_count = 3)
      Array.new(item_count) { "- #{FFaker::Lorem.sentence}" }.join("\n")
    end

    # A three-column table.
    #
    # @param rows [Integer] Number of body rows.
    # @return [String]
    # @example
    #   FFaker::Markdown.table(1) #=> "| Eaque | Distinctio | Aliquam |\n| ----- | ---------- | ------- |\n| Magni |..."
    def table(rows = 3)
      headers = FFaker::Lorem.words(3).map(&:capitalize)
      separator = headers.map { |h| '-' * h.length }
      data_rows = Array.new(rows) { FFaker::Lorem.words(3).map(&:capitalize) }
      [headers, separator, *data_rows].map { |row| "| #{row.join(' | ')} |" }.join("\n")
    end

    # A horizontal rule.
    #
    # @return [String]
    # @example
    #   FFaker::Markdown.horizontal_rule #=> "___"
    def horizontal_rule
      fetch_sample(HR_MARKERS)
    end

    # A paragraph of plain text.
    #
    # @return [String]
    # @example
    #   FFaker::Markdown.paragraph #=> "Unde veniam minus ipsa fugiat sapiente dolore accusantium beatae. In veritat..."
    def paragraph
      FFaker::Lorem.paragraph
    end
  end
end
