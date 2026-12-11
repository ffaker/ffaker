# frozen_string_literal: true

module FFaker
  # Generates Italian company names.
  module CompanyIT
    extend ModuleUtils
    extend self

    PREFIXES = ['Studio Legale', 'Studio Tecnico', 'Laboratorio'].freeze
    SUFFIXES = %w[S.p.a. s.r.l. s.n.c. Avvocati Architetti Ingegneri].freeze

    # A company name.
    #
    # @return [String]
    # @example
    #   FFaker::CompanyIT.name #=> "Studio Legale Rossi"
    def name
      case rand(0..2)
      when 0 then "#{NameIT.last_name} #{suffix}"
      when 1 then "#{NameIT.last_name} e #{NameIT.last_name} #{suffix}"
      when 2 then "#{prefix} #{NameIT.last_name}"
      end
    end

    # A company suffix.
    #
    # @return [String]
    # @example
    #   FFaker::CompanyIT.suffix #=> "s.r.l."
    def suffix
      fetch_sample(SUFFIXES)
    end

    # A company prefix, such as "Studio" or "Laboratorio".
    #
    # @return [String]
    # @example
    #   FFaker::CompanyIT.prefix #=> "Laboratorio"
    def prefix
      fetch_sample(PREFIXES)
    end

    # Calculated using the algorithm at https://it.wikipedia.org/wiki/Partita_IVA
    # to return a valid Partita IVA (Italian VAT number)
    # @return a valid Italian VAT number (Partita IVA)
    # @example
    #   FFaker::CompanyIT.partita_iva #=> "25501100777"
    def partita_iva
      matricola = Array.new(7) { rand(0..9) }
      office_code = fetch_sample(PIVA_OFFICE_CODES)
      base = matricola + office_code.chars.map(&:to_i)
      (base << piva_control_digit(base)).join
    end

    private

    # Thanks https://stackoverflow.com/a/9189731/1627766
    def piva_control_digit(base)
      sum = base.reverse.each_slice(2).flat_map do |x, y = 0|
        [(x * 2).divmod(10), y]
      end.flatten.sum
      (10 - (sum % 10)) % 10
    end
  end
end
