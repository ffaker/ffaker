# frozen_string_literal: true

require 'cgi/escape'
require 'tempfile'
require 'open-uri'

module FFaker
  # Generates placeholder image URLs and files.
  module Image
    extend ModuleUtils
    extend self

    SUPPORTED_FORMATS = %w[png jpg jpeg gif].freeze

    ## `*args` for old format support, it will be removed with deprecation
    #
    # @example
    #   FFaker::Image.url                                             #=> "https://dummyimage.com/300x300/24287a/a19d11.png?text="
    #   FFaker::Image.url(size: '200x100', format: 'jpg', text: 'Hi') #=> "https://dummyimage.com/200x100/604c15/9a923f.jpg?text=Hi"
    # rubocop:disable-next Metrics/ParameterLists
    def url(*args, size: '300x300', format: 'png', bg_color: :random, text_color: :random, text: nil)
      size, format, bg_color, text_color, text =
        apply_positional_args(__method__, args, [size, format, bg_color, text_color, text])

      check_size!(size)
      check_format!(format)

      bg_color = FFaker::Color.hex_code if bg_color == :random
      text_color = FFaker::Color.hex_code if text_color == :random
      text = CGI.escape(text.to_s)

      "https://dummyimage.com/#{size}/#{bg_color}/#{text_color}.#{format}?text=#{text}"
    end

    ## `*args` for old format support, it will be removed with deprecation
    #
    # Downloads the image from {#url} into a temporary file.
    #
    # @example
    #   FFaker::Image.file                  #=> #<File:/tmp/ffaker_image20261211-1234-abcd>
    #   FFaker::Image.file(size: '100x100') #=> #<File:/tmp/ffaker_image20261211-1234-efgh>
    # rubocop:disable-next Metrics/ParameterLists
    def file(*args, size: '300x300', format: 'png', bg_color: :random, text_color: :random, text: nil)
      size, format, bg_color, text_color, text =
        apply_positional_args(__method__, args, [size, format, bg_color, text_color, text])

      uri = URI.parse(url(size: size, format: format, bg_color: bg_color, text_color: text_color, text: text))
      file = Tempfile.new('ffaker_image')
      file.binmode
      file << uri.open.read
      file.close
      File.new(file.path)
    end

    private

    # Positional arguments override the keyword values in order (size, format, bg_color, text_color, text).
    def apply_positional_args(method_name, args, values)
      return values unless args.any?

      warn "Positional arguments for Image##{method_name} are deprecated. Please use keyword arguments."
      values.each_with_index.map { |value, i| i < args.size ? args[i] : value }
    end

    def check_size!(size)
      return true if size.match?(/\A\d+x\d+\z/)

      raise ArgumentError, 'Size should be specified in format 300x300'
    end

    def check_format!(format)
      return true if SUPPORTED_FORMATS.include?(format)

      raise ArgumentError, "Supported formats are #{SUPPORTED_FORMATS.join(', ')}"
    end
  end
end
