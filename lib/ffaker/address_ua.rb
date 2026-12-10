# frozen_string_literal: true

module FFaker
  # Generates Ukrainian addresses.
  module AddressUA
    extend ModuleUtils
    extend self

    POSTAL_CODE_FORMAT        = ['#####'].freeze
    BUILDING_NUMBER_FORMATS   = %w[## # ###].freeze
    APPARTMENT_NUMBER_FORMATS = %w[# ## ###].freeze

    # A country name in Ukrainian.
    #
    # @return [String]
    # @example
    #   FFaker::AddressUA.country #=> "Індія"
    def country
      fetch_sample(COUNTRY)
    end

    # A city name.
    #
    # @return [String]
    # @example
    #   FFaker::AddressUA.city #=> "Мукачеве"
    def city
      fetch_sample(CITY)
    end

    # An oblast name.
    #
    # @return [String]
    # @example
    #   FFaker::AddressUA.province #=> "Черкаська область"
    def province
      fetch_sample(PROVINCE)
    end

    # A five-digit postal code.
    #
    # @return [String]
    # @example
    #   FFaker::AddressUA.zip_code #=> "94205"
    def zip_code
      numerify_mask(POSTAL_CODE_FORMAT, allow_first_zero: true)
    end

    # A street name.
    #
    # @return [String]
    # @example
    #   FFaker::AddressUA.street_name #=> "вул. Стрийська"
    def street_name
      "вул. #{fetch_sample(STREET)}"
    end

    # A street name followed by a building number.
    #
    # @param include_secondary [Boolean] Whether to append an apartment or unit number.
    # @return [String]
    # @example
    #   FFaker::AddressUA.street_address       #=> "вул. Ліста, 67"
    #   FFaker::AddressUA.street_address(true) #=> "вул. Брюховичів, 96, кв. 206"
    def street_address(include_secondary = false)
      str = "#{street_name}, #{building_number}"
      include_secondary ? "#{str}, кв. #{appartment_number}" : str
    end

    # A building number.
    #
    # @return [String]
    # @example
    #   FFaker::AddressUA.building_number #=> "774"
    def building_number
      numerify_mask(BUILDING_NUMBER_FORMATS)
    end

    # An apartment number.
    #
    # @return [String]
    # @example
    #   FFaker::AddressUA.appartment_number #=> "8"
    def appartment_number
      numerify_mask(APPARTMENT_NUMBER_FORMATS)
    end

    private

    def numerify_mask(masks_arr, allow_first_zero: false)
      if allow_first_zero
        FFaker.numerify(masks_arr)
      else
        fetch_sample(masks_arr).sub('#') { rand(1..9).to_s }.gsub('#') { rand(0..9).to_s }
      end
    end
  end
end
