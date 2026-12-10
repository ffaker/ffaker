# frozen_string_literal: true

module FFaker
  # Generates semantic version numbers.
  module SemVer
    extend ModuleUtils
    extend self

    UPDATE = %w[major minor patch].freeze

    # The next version after the given one, bumping the major, minor or patch part at random.
    #
    # @param previous_version [String] The current version, as "MAJOR.MINOR.PATCH".
    # @return [String]
    # @example
    #   FFaker::SemVer.next          #=> "0.0.1"
    #   FFaker::SemVer.next('1.4.2') #=> "1.5.0"
    def next(previous_version = '0.0.0')
      major, minor, patch = previous_version.split('.').map(&:to_i)
      case fetch_sample(UPDATE)
      when 'major' then "#{major + 1}.0.0"
      when 'minor' then "#{major}.#{minor + 1}.0"
      when 'patch' then "#{major}.#{minor}.#{patch + 1}"
      end
    end
  end
end
