# frozen_string_literal: true

module FFaker
  # Generates Indian identification numbers.
  module IdentificationIN
    extend ModuleUtils
    extend self

    AADHAAR_FORMAT = ['############'].freeze

    # REF: https://en.wikipedia.org/wiki/Aadhaar
    #
    # @example
    #   FFaker::IdentificationIN.aadhaar #=> "685507229965"
    def aadhaar
      FFaker.numerify(AADHAAR_FORMAT)
    end
  end
end
