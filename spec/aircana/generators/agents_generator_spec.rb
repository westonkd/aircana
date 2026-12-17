# frozen_string_literal: true

require "spec_helper"
require "stringio"
require "yaml"

RSpec.describe Aircana::Generators::AgentsGenerator do
  describe ".generate_agent_description_from_manifest" do
    it "uses the manifest description when present" do
      manifest = { "description" => "Assign To and assignment overrides", "sources" => [{ "type" => "confluence" }] }

      description = described_class.generate_agent_description_from_manifest(manifest, "assign-to")

      expect(description).to eq("Assign To and assignment overrides")
    end

    it "generates a description with the source count when the manifest has none" do
      manifest = { "sources" => [{ "type" => "confluence" }] }

      description = described_class.generate_agent_description_from_manifest(manifest, "assign-to")

      expect(description).to eq("Discover critical context for assign to from 1 knowledge sources")
    end
  end

  describe "#generate" do
    it "writes frontmatter that parses when the description contains a colon" do
      output = StringIO.new
      generator = described_class.new(
        kb_name: "assign-to",
        agent_description: "Assign To: overrides, due dates, and visibility",
        color: "green",
        file_out: output
      )

      generator.generate
      frontmatter = YAML.safe_load(output.string.split("---")[1])

      expect(frontmatter["description"]).to eq("Assign To: overrides, due dates, and visibility")
    end
  end
end
