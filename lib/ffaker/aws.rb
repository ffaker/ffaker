# frozen_string_literal: true

module FFaker
  # Generates Amazon EC2 instance attributes.
  module AWS
    extend ModuleUtils
    extend self

    # An EC2 instance type.
    #
    # @return [String]
    # @example
    #   FFaker::AWS.instance_type #=> "m4.4xlarge"
    def instance_type
      fetch_sample(EC2_INSTANCE_TYPE)
    end

    # A Reserved Instance offering type.
    #
    # @return [String]
    # @example
    #   FFaker::AWS.offering_type #=> "All Upfront"
    def offering_type
      fetch_sample(EC2_RESERVED_OFFERING_TYPE)
    end

    # An instance tenancy.
    #
    # @return [String]
    # @example
    #   FFaker::AWS.instance_tenancy #=> "dedicated"
    def instance_tenancy
      fetch_sample(EC2_RESERVED_INSTANCE_TENANCY)
    end

    # A Reserved Instance platform description.
    #
    # @return [String]
    # @example
    #   FFaker::AWS.product_description #=> "Red Hat Enterprise Linux"
    def product_description
      fetch_sample(EC2_RESERVED_PRODUCT_DESCRIPTION)
    end
  end
end
