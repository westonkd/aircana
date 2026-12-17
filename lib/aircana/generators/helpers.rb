# frozen_string_literal: true

require "yaml"

module Aircana
  module Generators
    module Helpers
      class << self
        def model_instructions(instructions, important: false)
          <<~INSTRUCTIONS
            INSTRUCTIONS #{"IMPORTANT" if important}: #{instructions}
          INSTRUCTIONS
        end

        def yaml_scalar(value)
          YAML.dump(value.to_s, line_width: -1).delete_prefix("--- ").delete_suffix("...\n").chomp
        end
      end
    end
  end
end
