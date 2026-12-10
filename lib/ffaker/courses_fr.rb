# frozen_string_literal: true

module FFaker
  # Generates French school lesson titles, grouped by subject.
  module CoursesFR
    # Generates French mathematics lesson titles.
    module Mathematiques
      extend ModuleUtils
      extend self

      # A mathematics lesson title.
      #
      # @return [String]
      # @example
      #   FFaker::CoursesFR::Mathematiques.lesson #=> "ANGLE INSCRIT"
      def lesson
        fetch_sample(LESSONS)
      end
    end

    # Generates French philosophy lesson titles.
    module Philosophie
      extend ModuleUtils
      extend self

      # A philosophy lesson title.
      #
      # @return [String]
      # @example
      #   FFaker::CoursesFR::Philosophie.lesson #=> "L’interrogation axiologique"
      def lesson
        fetch_sample(LESSONS)
      end
    end
  end
end
