require 'rails_helper'

RSpec.describe 'View Institution Catalog' do
  before do
    visit '/'
  end

  it 'view home page title' do
    expect(page).to have_title('UC Berkeley GeoData')
  end

  it 'display UC Berkeley collection link' do
    expect(page).to have_link('University of California Berkeley')
  end

  context 'click UC Berkeley collection link to display UC Berkley collection page' do
    before do
      click_link('University of California Berkeley')
    end

    it 'display total record number bigger than 3' do
      expect(find('.page-entries'))

      total_record_num = find('.page-entries').text.split[-1].strip.to_i
      expect(total_record_num).to be > 3
    end

    it 'display active provider - UC Berkeley' do
      expect(find('.card.facet-limit.blacklight-schema_provider_s.facet-limit-active')).to have_content('University of California Berkeley')
    end
  end

  it 'identifies filtered facets and selected values accessibly' do
    visit '/?f%5Bdct_subject_sm%5D%5B%5D=Transportation&f%5Bschema_provider_s%5D%5B%5D=University+of+California+Berkeley'

    expect(find_button('Year', exact: true)['aria-describedby']).to be_nil

    {
      '.blacklight-dct_subject_sm' => ['Subject', 'Transportation'],
      '.blacklight-schema_provider_s' => ['Provider', 'University of California Berkeley']
    }.each do |facet, (label, value)|
      within(facet) do
        status_id = find_button(label, exact: true)['aria-describedby']
        expect(status_id).to be_present
        expect(page).to have_css("##{status_id}.visually-hidden", text: '(filtered)', visible: :all)

        selected = find('li', text: value)
        expect(selected).to have_css('.facet-label > span.selected', text: value)
        expect(selected).to have_css('.facet-count .visually-hidden', text: '(selected)', visible: :all)
      end
    end

    find('.blacklight-dct_subject_sm a.remove').click
    expect(page).to have_button('Subject', exact: true)
    within('.blacklight-schema_provider_s') do
      status_id = find_button('Provider', exact: true)['aria-describedby']
      expect(status_id).to be_present
      expect(page).to have_css("##{status_id}.visually-hidden", text: '(filtered)', visible: :all)
    end
  end

  it 'announces selected facet values alongside their counts' do
    visit '/?f%5Bdct_subject_sm%5D%5B%5D=Topography&f%5Bdct_subject_sm%5D%5B%5D=Altitude'

    within('.blacklight-dct_subject_sm') do
      %w[Topography Altitude].each do |value|
        row = find('li', text: value)
        expect(row).to have_css('.facet-count', text: '2')
        expect(row).to have_css('.facet-count .visually-hidden', text: '(selected)', visible: :all)
      end

      unselected = find('li', text: 'Hypsography')
      expect(unselected).not_to have_css('.facet-count .visually-hidden', visible: :all)

      find('li', text: 'Altitude').find('a.remove').click
    end

    within('.blacklight-dct_subject_sm') do
      expect(find('li', text: 'Altitude').find('.facet-count')).not_to have_css('.visually-hidden', visible: :all)
      expect(find('li', text: 'Topography').find('.facet-count')).to have_css('.visually-hidden', text: '(selected)', visible: :all)
    end
  end
end
