# frozen_string_literal: true

module FFaker
  # Generates German addresses.
  module AddressDE
    include FFaker::Address

    extend ModuleUtils
    extend self

    # A five-digit postal code.
    #
    # @return [String]
    # @example
    #   FFaker::AddressDE.zip_code #=> "74663"
    def zip_code
      FFaker.numerify '#####'
    end

    # A federal state (Bundesland) name.
    #
    # @return [String]
    # @example
    #   FFaker::AddressDE.state #=> "Mecklenburg-Vorpommern"
    def state
      fetch_sample(STATE)
    end

    # A city name.
    #
    # @return [String]
    # @example
    #   FFaker::AddressDE.city #=> "Germering"
    def city
      fetch_sample(CITY)
    end

    # A street name.
    #
    # @return [String]
    # @example
    #   FFaker::AddressDE.street_name #=> "Caronstr."
    def street_name
      name = fetch_sample([true, false]) ? NameDE.last_name.to_s : NameDE.first_name.to_s
      name + random_type_of_street
    end

    # A street address.
    #
    # @return [String]
    # @example
    #   FFaker::AddressDE.street_address #=> "Corkerystr. 35"
    def street_address
      "#{street_name} #{rand(1..192)}"
    end

    private

    def random_type_of_street
      case rand(0..19)
      when 0 then 'weg'
      when 1 then 'gasse'
      when 3 then 'hain'
      else 'str.'
      end
    end
  end
end
