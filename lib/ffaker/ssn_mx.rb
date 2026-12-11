# frozen_string_literal: true

module FFaker
  # Generates Mexican social security and CURP numbers.
  module SSNMX
    extend ModuleUtils
    extend self

    # The Social Security number is a eleven-digit number in the format
    # "AABBCCDDEE-F".
    #
    # @example
    #   FFaker::SSNMX.ssn #=> "8167159291-0"
    def ssn
      FFaker.numerify('##########-#')
    end

    # The Social Security number is a eleven-digit number in the format
    # "AABBCCDDEEF".
    #
    # @example
    #   FFaker::SSNMX.ssn_undashed #=> "99129123722"
    def ssn_undashed
      FFaker.numerify('###########')
    end

    # http://es.wikipedia.org/wiki/Instituto_Mexicano_del_Seguro_Social
    # The Social Security number from IMSS
    # (Instituto Mexicano del Seguro Social)
    # is a eleven-digit number in the format
    # "AABBCCDDEE-F".
    #
    # @example
    #   FFaker::SSNMX.imss #=> "7580681775-4"
    def imss
      FFaker.numerify('##########-#')
    end

    # http://es.wikipedia.org/wiki/Instituto_Mexicano_del_Seguro_Social
    # The Social Security number from IMSS
    # (Instituto Mexicano del Seguro Social)
    # is a eleven-digit number in the format
    # "AABBCCDDEEF".
    #
    # @example
    #   FFaker::SSNMX.imss_undashed #=> "65290341014"
    def imss_undashed
      FFaker.numerify('###########')
    end

    # http://es.wikipedia.org/wiki/Instituto_de_Seguridad_y_Servicios_Sociales_de_los_Trabajadores_del_Estado
    # The Social Security number from ISSSTE
    # (Instituto de Seguridad y Servicios Sociales de los Trabajadores del Estado)
    # is a eleven-digit number in the format
    # "AABBCCDDEE-F".
    #
    # @example
    #   FFaker::SSNMX.issste #=> "0392722308-6"
    def issste
      FFaker.numerify('##########-#')
    end

    # http://es.wikipedia.org/wiki/Instituto_de_Seguridad_y_Servicios_Sociales_de_los_Trabajadores_del_Estado
    # The Social Security number from ISSSTE
    # (Instituto de Seguridad y Servicios Sociales de los Trabajadores del Estado)
    # is a eleven-digit number in the format
    # "AABBCCDDEEF".
    #
    # @example
    #   FFaker::SSNMX.issste_undashed #=> "19599442801"
    def issste_undashed
      FFaker.numerify('###########')
    end
  end
end
