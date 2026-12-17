require 'rails_helper'

RSpec.describe SolrDocument do
  it 'is keyed on id' do
    expect(SolrDocument.unique_key).to eq 'id'
  end

  describe 'viewer selection' do
    let(:references) do
      {
        'https://oembed.com' => 'https://example.org/embed.json',
        'https://github.com/protomaps/PMTiles' => 'https://example.org/map.pmtiles'
      }
    end

    def document(provider, refs)
      described_class.new('schema_provider_s' => provider, 'dct_references_s' => refs.to_json)
    end

    it 'prefers the embedded viewer for Stanford records' do
      viewer = document('Stanford', references)
      expect(viewer.viewer_protocol).to eq 'oembed'
      expect(viewer.viewer_endpoint).to eq 'https://example.org/embed.json'
    end

    it 'keeps the default priority for other providers' do
      viewer = document('Berkeley', references)
      expect(viewer.viewer_protocol).to eq 'pmtiles'
      expect(viewer.viewer_endpoint).to eq 'https://example.org/map.pmtiles'
    end

    it 'falls back to the default viewer when Stanford has no embed' do
      references.delete('https://oembed.com')
      viewer = document('Stanford', references)
      expect(viewer.viewer_protocol).to eq 'pmtiles'
      expect(viewer.viewer_endpoint).to eq 'https://example.org/map.pmtiles'
    end

    it 'handles Stanford records without a viewer' do
      viewer = document('Stanford', {})
      expect(viewer.viewer_protocol).to be_nil
      expect(viewer.viewer_endpoint).to eq ''
    end
  end

  describe 'extensions' do
    let(:extensions) { SolrDocument.registered_extensions.pluck :module_obj }

    # commented out because these blacklight extensions have been removed locally
    # it 'uses the email extension' do
    #   expect(extensions).to include Blacklight::Document::Email
    # end

    # it 'uses the sms extension' do
    #   expect(extensions).to include Blacklight::Document::Sms
    # end

    it 'uses the dublin core extension' do
      expect(extensions).to include Blacklight::Document::DublinCore
    end
  end
end
