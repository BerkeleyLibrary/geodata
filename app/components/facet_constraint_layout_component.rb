# frozen_string_literal: true

class FacetConstraintLayoutComponent < Blacklight::ConstraintLayoutComponent
  def remove_query_params
    URI.decode_www_form(URI.parse(@remove_path).query.to_s)
  end
end
