require 'rails_helper'

RSpec.describe 'Search page keyboard order', type: :request do
  it 'places search filters before results in document order' do
    get '/catalog', params: {
      f: { dct_subject_sm: ['Agricultural Districts Mapping Program'] }
    }

    expect(response).to have_http_status(:ok)

    sidebar_position = response.body.index('id="sidebar"')
    results_position = response.body.index('id="content"')

    expect(sidebar_position).to be < results_position
  end
end
