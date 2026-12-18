require 'rails_helper'

RSpec.describe Blacklight::System::FlashMessageComponent, type: :component do
  include ViewComponent::TestHelpers

  it 'announces success messages politely' do
    rendered = render_inline(described_class.new(type: :success, message: 'Saved'))

    expect(rendered.at_css('.alert-success')['role']).to eq('status')
    expect(rendered.at_css('.alert-success')['aria-live']).to eq('polite')
    expect(rendered.at_css('.alert-success')['aria-atomic']).to eq('true')
  end

  it 'announces error messages assertively' do
    rendered = render_inline(described_class.new(type: :error, message: 'Unable to save'))

    expect(rendered.at_css('.alert-danger')['role']).to eq('alert')
    expect(rendered.at_css('.alert-danger')['aria-live']).to eq('assertive')
    expect(rendered.at_css('.alert-danger')['aria-atomic']).to eq('true')
  end
end
