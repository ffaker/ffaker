# frozen_string_literal: true

require_relative 'address'

module FFaker
  # Generates Brazilian addresses.
  module AddressBR
    include FFaker::Address

    extend ModuleUtils
    extend self

    STREET_PREFIX = %w[Rua Avenida Travessa Alameda].freeze

    # A CEP postal code.
    #
    # @return [String]
    # @example
    #   FFaker::AddressBR.zip_code #=> "57737-449"
    def zip_code
      FFaker.numerify '#####-###'
    end

    # A state name.
    #
    # @return [String]
    # @example
    #   FFaker::AddressBR.state #=> "Rio Grande do Norte"
    def state
      fetch_sample(STATE)
    end

    # A state abbreviation.
    #
    # @return [String]
    # @example
    #   FFaker::AddressBR.state_abbr #=> "RO"
    def state_abbr
      fetch_sample(STATE_ABBR)
    end

    # A city name.
    #
    # @return [String]
    # @example
    #   FFaker::AddressBR.city #=> "Juazeiro do Norte"
    def city
      fetch_sample(CITY)
    end

    # A street type, such as "Rua" or "Avenida".
    #
    # @return [String]
    # @example
    #   FFaker::AddressBR.street_prefix #=> "Alameda"
    def street_prefix
      fetch_sample(STREET_PREFIX)
    end

    # A street prefix followed by a name.
    #
    # @return [String]
    # @example
    #   FFaker::AddressBR.street #=> "Rua Núbia Rodrigues"
    def street
      case rand(0..1)
      when 0 then "#{street_prefix} #{NameBR.name}"
      when 1 then "#{street_prefix} #{NameBR.first_name} #{NameBR.last_name} #{NameBR.last_name}"
      end
    end

    # An address complement, such as "Fundos".
    #
    # @return [String]
    # @example
    #   FFaker::AddressBR.complement #=> "Apartamento 316"
    def complement
      FFaker.numerify(fetch_sample(COMPLEMENT))
    end

    # A neighborhood name.
    #
    # @return [String]
    # @example
    #   FFaker::AddressBR.neighborhood #=> "Jardim Solene"
    def neighborhood
      prefix = fetch_sample(NEIGHBORHOOD_PREFIXES)
      "#{prefix} #{NameBR.first_name}"
    end

    # A street, number, neighborhood, city, state and country, separated by commas.
    #
    # @param with_complement [Boolean] Whether to include an address complement.
    # @return [String]
    # @example
    #   FFaker::AddressBR.full_address                        #=> "Rua Cacelina Macedo Gomes, 49563, Vila Maristela,..."
    #   FFaker::AddressBR.full_address(with_complement: true) #=> "Alameda Teodoro Moraes, 619, Apartamento 892, Jar..."
    def full_address(with_complement: false)
      base_address_order = [street, building_number, neighborhood, city, state, 'Brazil']
      return base_address_order.join(', ') unless with_complement

      base_address_order.insert(2, complement).join(', ')
    end
  end
end
