# frozen_string_literal: true

module FFaker
  # Generates color names and color values in several notations.
  module Color
    extend ModuleUtils
    extend self

    # A CSS color name.
    #
    # @return [String]
    # @example
    #   FFaker::Color.name #=> "purple"
    def name
      fetch_sample(NAMES_LIST)
    end

    # A six-digit hex color, without the leading #.
    #
    # @return [String]
    # @example
    #   FFaker::Color.hex_code #=> "1ff3d5"
    def hex_code
      format('%06x', rand * 0xffffff)
    end

    # Red, green and blue values from 0 to 255.
    #
    # @return [Array<Integer>]
    # @example
    #   FFaker::Color.rgb_array #=> [245, 183, 250]
    def rgb_array
      [random_rgb_value, random_rgb_value, random_rgb_value]
    end

    # Red, green and blue values, separated by commas.
    #
    # @return [String]
    # @example
    #   FFaker::Color.rgb_list #=> "34,50,47"
    def rgb_list
      rgb_array.join(',')
    end

    # Red, green and blue values and an alpha from 0 to 1.
    #
    # @return [Array<Float, Integer>]
    # @example
    #   FFaker::Color.rgba_array #=> [23, 221, 79, 0.59]
    def rgba_array
      rgb_array << random_opacity_value
    end

    # Red, green, blue and alpha values, separated by commas.
    #
    # @return [String]
    # @example
    #   FFaker::Color.rgba_list #=> "54,101,2,0.44"
    def rgba_list
      rgba_array.join(',')
    end

    # Hue, saturation and lightness.
    #
    # @return [Array<Integer, String>]
    # @example
    #   FFaker::Color.hsl_array #=> [57, "22%", "62%"]
    def hsl_array
      [random_hue_value, random_percentage_string, random_percentage_string]
    end

    # Hue, saturation and lightness, separated by commas.
    #
    # @return [String]
    # @example
    #   FFaker::Color.hsl_list #=> "335,34%,98%"
    def hsl_list
      hsl_array.join(',')
    end

    # Hue, saturation, lightness and alpha.
    #
    # @return [Array<Float, Integer, String>]
    # @example
    #   FFaker::Color.hsla_array #=> [82, "66%", "84%", 0.85]
    def hsla_array
      hsl_array << random_opacity_value
    end

    # Hue, saturation, lightness and alpha, separated by commas.
    #
    # @return [String]
    # @example
    #   FFaker::Color.hsla_list #=> "286,69%,36%,0.41"
    def hsla_list
      hsla_array.join(',')
    end

    private

    def random_rgb_value
      rand 255
    end

    def random_opacity_value
      rand(0.0..1.0).round(2)
    end

    def random_hue_value
      rand(0..359)
    end

    def random_percentage_string
      "#{rand(0..99)}%"
    end
  end
end
