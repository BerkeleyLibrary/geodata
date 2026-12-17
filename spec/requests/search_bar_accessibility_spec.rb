require 'rails_helper'

RSpec.describe 'Search bar accessibility', type: :request do
  it 'renders a visible label associated with the search field' do
    get '/'

    expect(response).to have_http_status(:ok)
    document = response.parsed_body
    search_field = document.at_css('input#q')
    label = document.at_css('label[for="q"]')

    expect(label.text).to eq(I18n.t('blacklight.search.form.search.label'))
    expect(label['class']).to include('form-label')
    expect(search_field['aria-label']).to be_nil
  end
end
