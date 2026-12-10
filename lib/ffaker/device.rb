# frozen_string_literal: true

module FFaker
  # Generates device names, platforms and version numbers.
  module Device
    extend ModuleUtils
    extend self

    # A device model name.
    #
    # @return [String]
    # @example
    #   FFaker::Device.name #=> "OnePlus Nord"
    def name
      fetch_sample(NAME)
    end

    # A device manufacturer.
    #
    # @return [String]
    # @example
    #   FFaker::Device.manufacturer #=> "Samsung"
    def manufacturer
      fetch_sample(MANUFACTURER)
    end

    # A platform name, such as "iOS" or "Web".
    #
    # @return [String]
    # @example
    #   FFaker::Device.platform #=> "iOS"
    def platform
      fetch_sample(PLATFORM)
    end

    # An operating system version number.
    #
    # @return [String]
    # @example
    #   FFaker::Device.version #=> "15.2"
    def version
      "#{rand(10..17)}.#{rand(0..5)}"
    end

    # An app version number.
    #
    # @return [String]
    # @example
    #   FFaker::Device.app_version #=> "1.1.2"
    def app_version
      "#{rand(1..5)}.#{rand(0..9)}.#{rand(0..9)}"
    end
  end
end
