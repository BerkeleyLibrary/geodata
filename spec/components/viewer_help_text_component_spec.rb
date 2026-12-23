require 'rails_helper'

RSpec.describe Geoblacklight::ViewerHelpTextComponent, type: :component do
  include ViewComponent::TestHelpers

  it 'does not show help text for embedded viewers' do
    rendered = render_inline(described_class.new('viewer_protocol', 'oembed'))
    expect(rendered.css('h2')).to be_empty
  end

  it 'continues to show help text for index map viewers' do
    rendered = render_inline(described_class.new('viewer_protocol', 'index_map'))
    expect(rendered.css('h2')).not_to be_empty
  end
end
