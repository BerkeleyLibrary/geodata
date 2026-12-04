# frozen_string_literal: true

module Geoblacklight
  class PerPageComponent < Blacklight::Search::PerPageComponent
    def dropdown_class
      Geoblacklight::PerPageDropdownComponent
    end
  end
end
