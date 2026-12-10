# frozen_string_literal: true

module FFaker
  # Based on information from https://en.wikipedia.org/wiki/Administrative_divisions_of_Vietnam
  module AddressVN
    include FFaker::Address

    extend ModuleUtils
    extend self

    STREET_PREFIXES = %w[Đường Phố Ngõ Hẻm].freeze
    STREET_NAMES = [
      'Lê Lợi', 'Nguyễn Huệ', 'Trần Hưng Đạo', 'Đinh Tiên Hoàng',
      'Lý Thái Tổ', 'Nguyễn Du', 'Phan Chu Trinh', 'Bà Triệu',
      'Lê Duẩn', 'Hai Bà Trưng', 'Nguyễn Thị Minh Khai',
      'Võ Thị Sáu', 'Cách Mạng Tháng Tám', 'Phạm Ngọc Thạch',
      'Lê Văn Sỹ', 'Hoàng Diệu', 'Phan Đình Phùng',
      'Quang Trung', 'Lê Thánh Tôn', 'Nguyễn Trãi', 'Hùng Vương'
    ].freeze

    # A province name.
    #
    # @return [String]
    # @example
    #   FFaker::AddressVN.province #=> "Sơn La"
    def province
      fetch_sample(PROVINCE)
    end

    # A province abbreviation.
    #
    # @return [String]
    # @example
    #   FFaker::AddressVN.province_abbr #=> "BN"
    def province_abbr
      fetch_sample(PROVINCE_ABBR)
    end

    # A city name.
    #
    # @return [String]
    # @example
    #   FFaker::AddressVN.city #=> "Lào Cai"
    def city
      fetch_sample(CITY)
    end

    # A street type, such as "Đường" or "Ngõ".
    #
    # @return [String]
    # @example
    #   FFaker::AddressVN.street_prefix #=> "Ngõ"
    def street_prefix
      fetch_sample(STREET_PREFIXES)
    end

    # A street name.
    #
    # @return [String]
    # @example
    #   FFaker::AddressVN.street_name #=> "Lê Duẩn"
    def street_name
      fetch_sample(STREET_NAMES)
    end

    # A building number, street type and street name.
    #
    # @return [String]
    # @example
    #   FFaker::AddressVN.street_address #=> "431 Hẻm Bà Triệu"
    def street_address
      "#{rand(1..999)} #{street_prefix} #{street_name}"
    end

    # A six-digit postal code.
    #
    # @return [String]
    # @example
    #   FFaker::AddressVN.zip_code #=> "815980"
    def zip_code
      FFaker.numerify('######')
    end
  end
end
