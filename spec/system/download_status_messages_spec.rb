require 'rails_helper'

RSpec.describe 'Download status message accessibility', type: :system do
  it 'announces download success and error messages' do
    view_record(CommonHelpers::PUBLIC_RECORD_ID)

    page.execute_script(<<~JS)
      const downloadsElement = document.querySelector('[data-controller~="downloads"]');
      const downloadsController = window.Stimulus.getControllerForElementAndIdentifier(downloadsElement, 'downloads');
      downloadsController.renderMessage({
        success: ['success', 'Download ready'],
        failure: ['danger', 'Download failed']
      });
    JS

    expect(page).to have_css('.flash_messages .alert-success[role="status"][aria-live="polite"][aria-atomic="true"]', text: 'Download ready')
    expect(page).to have_css('.flash_messages .alert-danger[role="alert"][aria-live="assertive"][aria-atomic="true"]', text: 'Download failed')
  end
end
