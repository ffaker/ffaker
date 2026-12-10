# frozen_string_literal: true

module FFaker
  # Generates South Korean addresses.
  module AddressKR
    extend ModuleUtils
    extend self

    BUILDING_DONGS = %w[가 나 다 라 마 바 ## ###].freeze
    BUILDING_SUFFIXES = %w[빌라 아파트 연립 마을 타운 타워].freeze
    STREET_SUFFIXES = %w[로 #로 가 #가 거리 길].freeze
    TOWN_SUFFIXES = %w[동 리 마을].freeze
    METROPOLITAN_CITIES = %w[서울특별시 부산광역시 대구광역시 인천광역시
                             광주광역시 대전광역시 울산광역시 세종특별자치시].freeze
    PROVINCES = %w[경기도 강원도 충청북도 충청남도 전라북도 전라남도 경상북도
                   경상남도 제주특별자치도].freeze

    # A five-digit postal code.
    #
    # @return [String]
    # @example
    #   FFaker::AddressKR.postal_code #=> "02759"
    def postal_code
      FFaker.numerify('#####')
    end

    # A six-digit postal code, used before 2015.
    #
    # @return [String]
    # @example
    #   FFaker::AddressKR.old_postal_code #=> "430-159"
    def old_postal_code
      FFaker.numerify('###-###')
    end

    # A road-name address.
    #
    # @return [String]
    # @example
    #   FFaker::AddressKR.road_addess #=> "전라북도 경균리 천용거리 (지익리)"
    def road_addess
      fetch_sample([
                     "#{metropolitan_city} #{borough} #{street}",
                     "#{province} #{town} #{street}",
                     "#{metropolitan_city} #{borough} #{street} (#{town})",
                     "#{province} #{town} #{street} (#{town})"
                   ])
    end

    # A lot-number address.
    #
    # @return [String]
    # @example
    #   FFaker::AddressKR.land_address #=> "광주광역시 구로구 제훈마을 6934-0"
    def land_address
      fetch_sample([
                     "#{metropolitan_city} #{borough} #{town} #{land_number}",
                     "#{province} #{town} #{land_number}"
                   ])
    end

    # A lot number.
    #
    # @return [String]
    # @example
    #   FFaker::AddressKR.land_number #=> "7579"
    def land_number
      FFaker.numerify(fetch_sample([
                                     '###',
                                     '###-#',
                                     '###-##',
                                     '####',
                                     '####-#'
                                   ]))
    end

    # A building or apartment complex name.
    #
    # @return [String]
    # @example
    #   FFaker::AddressKR.building_name #=> "순용아파트"
    def building_name
      "#{NameKR.first_name}#{fetch_sample(BUILDING_SUFFIXES)}"
    end

    # A building, unit and room number.
    #
    # @return [String]
    # @example
    #   FFaker::AddressKR.address_detail #=> "순현연립"
    def address_detail
      FFaker.numerify(fetch_sample([
                                     building_name,
                                     "#{building_name} ###호",
                                     "#{building_name} #{fetch_sample(BUILDING_DONGS)} ###호"
                                   ]))
    end

    # A street (ga) name.
    #
    # @return [String]
    # @example
    #   FFaker::AddressKR.street #=> "강민로"
    def street
      FFaker.numerify("#{NameKR.first_name}#{fetch_sample(STREET_SUFFIXES)}")
    end

    # A neighborhood (dong) name.
    #
    # @return [String]
    # @example
    #   FFaker::AddressKR.town #=> "백철리"
    def town
      "#{NameKR.first_name}#{fetch_sample(TOWN_SUFFIXES)}"
    end

    # A district (gu) name.
    #
    # @return [String]
    # @example
    #   FFaker::AddressKR.borough #=> "용산구"
    def borough
      fetch_sample(BOROUGHS)
    end

    # A city name.
    #
    # @return [String]
    # @example
    #   FFaker::AddressKR.city #=> "성남시 수정구"
    def city
      fetch_sample(CITIES)
    end

    # A province (do) name.
    #
    # @return [String]
    # @example
    #   FFaker::AddressKR.province #=> "강원도"
    def province
      fetch_sample(PROVINCES)
    end

    # A metropolitan city name.
    #
    # @return [String]
    # @example
    #   FFaker::AddressKR.metropolitan_city #=> "대전광역시"
    def metropolitan_city
      fetch_sample(METROPOLITAN_CITIES)
    end
  end
end
