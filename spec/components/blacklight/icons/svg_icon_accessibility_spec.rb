require 'rails_helper'

RSpec.describe Blacklight::Icons::PolygonComponent, type: :component do
  include ViewComponent::TestHelpers

  it 'exposes the SVG as a named image' do
    rendered = render_inline(described_class.new(name: 'polygon', svg_role: 'img'))
    svg = rendered.at_css('svg')

    expect(svg['role']).to eq('img')
    expect(svg['aria-label']).to eq(rendered.at_css('svg title').text)
  end
end

RSpec.describe Blacklight::Icons::PublicComponent, type: :component do
  include ViewComponent::TestHelpers

  it 'exposes the SVG as a named image' do
    rendered = render_inline(described_class.new(name: 'public', svg_role: 'img'))
    svg = rendered.at_css('svg')

    expect(svg['role']).to eq('img')
    expect(svg['aria-label']).to eq(rendered.at_css('svg title').text)
  end
end

RSpec.describe Geoblacklight::HeaderIconsComponent, type: :component do
  include ViewComponent::TestHelpers

  it 'renders all header icons as named images' do
    document = SolrDocument.new(
      'gbl_resourceClass_sm' => ['Datasets'],
      'gbl_resourceType_sm' => ['Polygon data'],
      'schema_provider_s' => 'Stanford',
      'dct_accessRights_s' => 'Public'
    )
    rendered = render_inline(described_class.new(document: document))

    expect(rendered.css('svg')).not_to be_empty
    rendered.css('svg').each do |svg|
      expect(svg['role']).to eq('img')
      expect(svg['aria-label']).to be_present
    end
    expect(rendered.at_css('.blacklight-icons-stanford')['svg_role']).to be_nil
  end
end
