# frozen_string_literal: true

module FFaker
  # Generates technical skills and specialties.
  module Skill
    extend ModuleUtils
    extend self

    # A technology or tool name.
    #
    # @return [String]
    # @example
    #   FFaker::Skill.tech_skill #=> "Ruby"
    def tech_skill
      fetch_sample(TECH_SKILLS)
    end

    # An array of distinct technology or tool names.
    #
    # @param num [Integer] Number of skills.
    # @return [Array<String>]
    # @example
    #   FFaker::Skill.tech_skills #=> ["OSX", "Mac", "CakePHP"]
    def tech_skills(num = 3)
      fetch_sample(TECH_SKILLS, count: num)
    end

    # A professional specialty.
    #
    # @return [String]
    # @example
    #   FFaker::Skill.specialty #=> "Global Instruction"
    def specialty
      "#{fetch_sample(SPECIALTY_START)} #{fetch_sample(SPECIALTY_END)}"
    end

    # An array of professional specialties.
    #
    # @param num [Integer] Number of specialties.
    # @return [Array<String>]
    # @example
    #   FFaker::Skill.specialties #=> ["Hardware Optimization", "Mental Architecture", "Global Metrics"]
    def specialties(num = 3)
      (1..num).map { specialty }
    end
  end
end
