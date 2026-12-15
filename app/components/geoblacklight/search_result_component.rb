# frozen_string_literal: true

module Geoblacklight
  class SearchResultComponent < Blacklight::DocumentComponent
    # Use <li> instead of <article>
    def initialize(**options)
      super(**options)
      @component = :li
    end

    def index_fields_display
      fields_values = []
      @presenter.configuration.index_fields.each_value do |field_config|
        val = @presenter.field_value(field_config).to_s
        if val.present?
          val += '.' unless val.end_with?('.')
          fields_values << val
        end
      end
      safe_join(fields_values, ' ')
    end
  end
end
