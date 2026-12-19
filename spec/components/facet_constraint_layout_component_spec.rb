require 'rails_helper'

RSpec.describe FacetConstraintLayoutComponent, type: :component do
  include ViewComponent::TestHelpers

  it 'preserves repeated search parameters in the removal form' do
    rendered = render_inline(described_class.new(
                               label: 'Provider',
                               value: 'Stanford',
                               remove_path: '/catalog?f%5Bsubject%5D%5B%5D=Maps&f%5Bsubject%5D%5B%5D=Boundaries&q=New+York'
                             ))

    expect(rendered.at_css('form')['method']).to eq 'get'
    expect(rendered.at_css('button.remove').text).to include 'Remove constraint Provider: Stanford'
    expect(rendered.css('input[name="f[subject][]"]').pluck('value')).to eq %w[Maps Boundaries]
    expect(rendered.at_css('input[name="q"]')['value']).to eq 'New York'
  end
end
