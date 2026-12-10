# frozen_string_literal: true

module FFaker
  # Generates Brazilian identification documents (CPF, CNPJ and RG).
  module IdentificationBR
    extend ModuleUtils
    extend self

    GENDERS = %w[Feminino Masculino].freeze
    CPF_VERIFICATION_MULTIPLIERS = [11, 10, 9, 8, 7, 6, 5, 4, 3, 2].freeze
    CNPJ_VERIFICATION_MULTIPLIERS = [6, 5, 4, 3, 2, 9, 8, 7, 6, 5, 4, 3, 2].freeze

    # An 11-digit CPF with valid check digits.
    #
    # @return [String]
    # @example
    #   FFaker::IdentificationBR.cpf #=> "90467275726"
    def cpf
      cpf = FFaker.numerify('#########')
      validators = cpf_verification_digits(cpf)
      cpf + validators.join
    end

    # A CPF formatted as "123.456.789-09".
    #
    # @return [String]
    # @example
    #   FFaker::IdentificationBR.pretty_cpf #=> "444.684.464-47"
    def pretty_cpf
      cpf_numbers = cpf
      "#{cpf_numbers[0..2]}.#{cpf_numbers[3..5]}.#{cpf_numbers[6..8]}-#{cpf_numbers[9..10]}"
    end

    # A 14-digit CNPJ with valid check digits.
    #
    # @return [String]
    # @example
    #   FFaker::IdentificationBR.cnpj #=> "45926364688820"
    def cnpj
      cnpj = FFaker.numerify('############')
      validators = cnpj_verification_digits(cnpj)
      cnpj + validators.join
    end

    # A CNPJ formatted as "12.345.678/0001-95".
    #
    # @return [String]
    # @example
    #   FFaker::IdentificationBR.pretty_cnpj #=> "41.961.082/1040-88"
    def pretty_cnpj
      cnpj_numbers = cnpj.to_s.rjust(14, '0')
      "#{cnpj_numbers[0..1]}.#{cnpj_numbers[2..4]}.#{cnpj_numbers[5..7]}/#{cnpj_numbers[8..11]}-#{cnpj_numbers[12..14]}"
    end

    # A nine-digit RG number.
    #
    # @return [String]
    # @example
    #   FFaker::IdentificationBR.rg #=> "792942442"
    def rg
      FFaker.numerify('#########')
    end

    # An RG number formatted as "123.456.789".
    #
    # @return [String]
    # @example
    #   FFaker::IdentificationBR.pretty_rg #=> "417.562.983"
    def pretty_rg
      FFaker.numerify('###.###.###')
    end

    # Either "Feminino" or "Masculino".
    #
    # @return [String]
    # @example
    #   FFaker::IdentificationBR.gender #=> "Feminino"
    def gender
      fetch_sample(GENDERS)
    end

    # The two check digits for a CPF.
    #
    # @param cpf [Array<Integer>] The first nine digits.
    # @return [Array<Integer>]
    # @example
    #   FFaker::IdentificationBR.cpf_verification_digits([1, 2, 3, 4, 5, 6, 7, 8, 9]) #=> [0, 9]
    def cpf_verification_digits(cpf)
      document_verification_digits(CPF_VERIFICATION_MULTIPLIERS, cpf)
    end

    # The two check digits for a CNPJ.
    #
    # @param cnpj [Array<Integer>] The first twelve digits.
    # @return [Array<Integer>]
    # @example
    #   FFaker::IdentificationBR.cnpj_verification_digits([1, 2, 3, 4, 5, 6, 7, 8, 0, 0, 0, 1]) #=> [9, 5]
    def cnpj_verification_digits(cnpj)
      document_verification_digits(CNPJ_VERIFICATION_MULTIPLIERS, cnpj)
    end

    private

    def document_verification_digits(verification_multipliers, document = nil)
      return false if document.nil?

      digits = document.to_s.scan(/[0-9]/).map(&:to_i)
      return [] unless digits.size + 1 == verification_multipliers.size && digits.uniq.size > 1

      Array.new(2) do |i|
        digits << verification_digit(verification_multipliers.drop(1 - i), digits)
        digits.last
      end
    end

    def verification_digit(multipliers, digits)
      remainder = multipliers.each_with_index.sum { |multiplier, j| digits[j] * multiplier } % 11
      remainder < 2 ? 0 : 11 - remainder
    end
  end
end
