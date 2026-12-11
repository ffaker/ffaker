# frozen_string_literal: true

module FFaker
  # Generates Japanese addresses.
  module AddressJA
    include FFaker::Address

    extend ModuleUtils
    extend self

    ZIP_FORMATS = ['###-####'].freeze
    LAND_NUMBER_FORMATS = ['#丁目#番#号', '###'].freeze

    # A complete address: postal code, prefecture, city and block number.
    #
    # @return [String]
    # @example
    #   FFaker::AddressJA.address #=> "922-7996 東京都文京区本巣市6丁目4番9号"
    def address
      fetch_sample([city_line, county_line, designated_city_line, tokyo_ward_line])
    end

    # A complete address in an alternative format.
    #
    # @return [String]
    # @example
    #   FFaker::AddressJA.other_address #=> "460-1267 山口県下水内郡富里市8丁目9番4号"
    def other_address
      fetch_sample([city_line, county_line])
    end

    # 愛知県名古屋市中区錦3丁目24番4号
    #
    # @example
    #   FFaker::AddressJA.designated_city_address #=> "556-6396 宮崎県韮崎市佐伯区桑名市2丁目6番9号"
    def designated_city_address
      fetch_sample([designated_city_line])
    end

    # 東京都千代田区永田町2丁目2番1号
    #
    # @example
    #   FFaker::AddressJA.tokyo_ward_address #=> "732-0766 東京都中野区鶴岡市5丁目5番9号"
    def tokyo_ward_address
      fetch_sample([tokyo_ward_line])
    end

    # A postal code in the form "123-4567".
    #
    # @return [String]
    # @example
    #   FFaker::AddressJA.postal_code #=> "872-8543"
    def postal_code
      FFaker.numerify(fetch_sample(ZIP_FORMATS))
    end

    # A block and lot number, such as "3丁目7番4号".
    #
    # @return [String]
    # @example
    #   FFaker::AddressJA.land_number #=> "4丁目5番2号"
    def land_number
      FFaker.numerify(fetch_sample(LAND_NUMBER_FORMATS))
    end

    # A city, ward or village name.
    #
    # @return [String]
    # @example
    #   FFaker::AddressJA.street #=> "養父市"
    def street
      FFaker.numerify(fetch_sample(CITY))
    end

    # One of the 23 special wards of Tokyo.
    #
    # @return [String]
    # @example
    #   FFaker::AddressJA.tokyo_ward #=> "品川区"
    def tokyo_ward
      fetch_sample(TOKYO_WARD)
    end

    # A ward name.
    #
    # @return [String]
    # @example
    #   FFaker::AddressJA.ward #=> "東灘区"
    def ward
      fetch_sample(WARD)
    end

    # A village name.
    #
    # @return [String]
    # @example
    #   FFaker::AddressJA.village #=> "真狩村"
    def village
      fetch_sample(VILLAGE)
    end

    # A designated city name.
    #
    # @return [String]
    # @example
    #   FFaker::AddressJA.designated_city #=> "柳川市"
    def designated_city
      fetch_sample(CITY)
    end

    # A city name.
    #
    # @return [String]
    # @example
    #   FFaker::AddressJA.city #=> "姫路市"
    def city
      fetch_sample(CITY)
    end

    # A district (gun) name.
    #
    # @return [String]
    # @example
    #   FFaker::AddressJA.county #=> "諏訪郡"
    def county
      fetch_sample(COUNTY)
    end

    # A prefecture name.
    #
    # @return [String]
    # @example
    #   FFaker::AddressJA.prefecture #=> "東京都"
    def prefecture
      fetch_sample(PREFECTURE)
    end

    private

    def city_line
      "#{postal_code} #{prefecture}#{city}#{street}#{land_number}"
    end

    def county_line
      "#{postal_code} #{prefecture}#{county}#{street}#{land_number}"
    end

    def designated_city_line
      "#{postal_code} #{prefecture}#{designated_city}#{ward}#{street}#{land_number}"
    end

    def tokyo_ward_line
      "#{postal_code} 東京都#{tokyo_ward}#{street}#{land_number}"
    end
  end
end
