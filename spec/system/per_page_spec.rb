require 'rails_helper'

RSpec.describe 'Results per page' do
  it 'labels the dropdown and preserves the selected page size' do
    visit '/?q=california'
    label_prefix = I18n.t('blacklight.search.per_page.select_label')

    within('#per_page-dropdown') do
      expect(page).to have_css(%(button[aria-label="#{label_prefix} 10 per page"]))
      expect(find('#per-page-value', visible: :all).text(:all)).to eq('10 per page')

      find('button').click
      find('a.dropdown-item', text: '20').click
    end

    expect(page).to have_css(%(#per_page-dropdown button[aria-label="#{label_prefix} 20 per page"]))
    within('#per_page-dropdown') do
      expect(find('#per-page-value', visible: :all).text(:all)).to eq('20 per page')
      expect(page).to have_css('.dropdown-item.active[aria-current="page"]', text: '20 per page', visible: :all)
    end
  end
end
