# frozen_string_literal: true

module Geoblacklight
  class PerPageDropdownComponent < Blacklight::System::DropdownComponent
    def button_label
      t('blacklight.search.per_page.button_label_html', count: @selected)
    end
  end
end
