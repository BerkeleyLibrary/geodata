require 'rails_helper'

RSpec.describe Geoblacklight::IndexMapLegendComponent, type: :component do
  include ViewComponent::TestHelpers

  let(:fixture) { Rails.root.join('spec/fixtures/solr_documents/stanford_embeded_index_map.json') }
  let(:attributes) { JSON.parse(fixture.read) }
  let(:references) { JSON.parse(attributes['dct_references_s']) }
  let(:document) do
    attributes['dct_references_s'] = references.to_json
    SolrDocument.new(attributes)
  end

  describe 'rendering' do
    it 'hides legend for oembed viewer' do
      result = render_inline(described_class.new(document: document)).css('.index-map-legend')
      expect(result).to be_empty
    end

    it 'shows legend for index_map viewer' do
      references.delete('https://oembed.com')
      references.delete('https://github.com/protomaps/PMTiles')
      result = render_inline(described_class.new(document: document)).css('.index-map-legend')
      expect(result).not_to be_empty
    end
  end
end
