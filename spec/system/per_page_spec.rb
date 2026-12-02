require 'rails_helper'

RSpec.describe 'Results per page' do
  it 'labels the dropdown and preserves the selected page size' do
    visit '/?q=california'

    within('#per_page-dropdown') do
      expect(page).to have_css('button[aria-labelledby="per-page-label per-page-value"]')
      expect(page).to have_css('#per-page-label', text: 'Select number of records to display in a page', visible: :all)
      expect(page).to have_css('#per-page-value', text: '10 per page', visible: :all)

      find('button').click
      find('a.dropdown-item', text: '20').click
    end

    within('#per_page-dropdown') do
      expect(page).to have_css('#per-page-value', text: '20 per page', visible: :all)
      expect(page).to have_css('.dropdown-item.active[aria-current="page"]', text: '20 per page', visible: :all)
    end
  end
end
