# frozen_string_literal: true

module FFaker
  # Generates Dutch addresses.
  module AddressNL
    include FFaker::Address

    extend ModuleUtils
    extend self

    # A postal code in the form "1234 AB".
    #
    # @return [String]
    # @example
    #   FFaker::AddressNL.postal_code #=> "1363 RA"
    def postal_code
      FFaker::String.from_regexp(/[1-9]\d{3} [A-RT-Z][A-Z]/)
    end

    # A postal code. Same as {#postal_code}.
    #
    # @return [String]
    # @example
    #   FFaker::AddressNL.zip_code #=> "1677 FD"
    def zip_code
      postal_code
    end

    # A street name.
    #
    # @return [String]
    # @example
    #   FFaker::AddressNL.street_name #=> "Hammesstraat"
    def street_name
      name = fetch_sample([true, false]) ? NameNL.last_name : NameNL.first_name
      name + random_type_of_street
    end

    # A city name.
    #
    # @return [String]
    # @example
    #   FFaker::AddressNL.city #=> "Stampersgat"
    def city
      fetch_sample(CITY)
    end

    # A province name.
    #
    # @return [String]
    # @example
    #   FFaker::AddressNL.province #=> "Friesland"
    def province
      fetch_sample(PROVINCE)
    end

    private

    def random_type_of_street
      case rand(0..19)
      when 0 then 'weg'
      when 1 then 'boulevard'
      when 3 then 'pad'
      when 4 then 'steeg'
      else 'straat'
      end
    end
  end
end
