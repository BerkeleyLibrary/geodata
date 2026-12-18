require 'rails_helper'

RSpec.describe 'View Institution Catalog' do
  before do
    visit '/'
  end

  it 'view home page title' do
    expect(page).to have_title('UC Berkeley GeoData')
  end

  it 'removes a constraint with the keyboard while keeping the other filters' do
    visit '/catalog?f%5Bdct_subject_sm%5D%5B%5D=Topography&f%5Bschema_provider_s%5D%5B%5D=University+of+California+Berkeley'

    find_button('Remove constraint Provider: University of California Berkeley').send_keys(:enter)

    expect(page).to have_current_path(/dct_subject_sm/)
    expect(page).not_to have_current_path(/schema_provider_s/)
    expect(page).to have_button('Remove constraint Subject: Topography')
    expect(page).not_to have_button('Remove constraint Provider: University of California Berkeley')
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
      '.blacklight-dct_subject_sm' => %w[Subject Transportation],
      '.blacklight-schema_provider_s' => ['Provider', 'University of California Berkeley']
    }.each do |facet, (label, value)|
      within(facet) do
        status_id = find_button(label, exact: true)['aria-describedby']
        expect(status_id).to be_present
        expect(page).to have_css("##{status_id}.visually-hidden", text: '(filtered)', visible: :all)

        selected = find('li', text: value)
        expect(selected).to have_css('.facet-label > span.selected', text: value)
        expect(selected).to have_css('.facet-label > span.selected + span.visually-hidden', text: '(selected)', visible: :all)
        expect(selected).not_to have_css('.facet-count .visually-hidden', visible: :all)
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

  it 'announces selected facet values immediately after their labels' do
    visit '/?f%5Bdct_subject_sm%5D%5B%5D=Topography&f%5Bdct_subject_sm%5D%5B%5D=Altitude'

    within('.blacklight-dct_subject_sm') do
      %w[Topography Altitude].each do |value|
        row = find('li', text: value)
        expect(row).to have_css('.facet-count', text: '2')
        expect(row).to have_css('.facet-label > span.selected + span.visually-hidden', text: '(selected)', visible: :all)
        expect(row).not_to have_css('.facet-count .visually-hidden', visible: :all)
      end

      unselected = find('li', text: 'Hypsography')
      expect(unselected).not_to have_css('.facet-label > span.visually-hidden', visible: :all)

      find('li', text: 'Altitude').find('a.remove').click
    end

    within('.blacklight-dct_subject_sm') do
      expect(find('li', text: 'Altitude')).not_to have_css('.facet-label > span.visually-hidden', visible: :all)
      expect(find('li', text: 'Topography')).to have_css('.facet-label > span.selected + span.visually-hidden', text: '(selected)', visible: :all)
    end
  end

  it 'places the selected status after Topography and before its count' do
    visit '/catalog?f%5Bdct_subject_sm%5D%5B%5D=Topography'

    within('.blacklight-dct_subject_sm') do
      row = find('li', text: 'Topography')
      expect(row).to have_css('.facet-label > span.selected + span.visually-hidden', text: '(selected)', visible: :all)
      expect(row).to have_css('.facet-count', text: '3')
      expect(row).not_to have_css('.facet-count .visually-hidden', visible: :all)
    end
  end
end
