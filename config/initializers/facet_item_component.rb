module SelectedFacetCountAccessibility
  def render_facet_count(options = {})
    return super unless @selected && hits.present?

    tag.span(class: Array(options[:classes]) + ['facet-count']) do
      safe_join([
                  t('blacklight.search.facets.count', number: number_with_delimiter(hits)),
                  tag.span(" #{t('blacklight.search.facets.selected.status')}", class: 'visually-hidden')
                ])
    end
  end
end

Rails.application.config.to_prepare do
  Blacklight::FacetItemComponent.prepend(SelectedFacetCountAccessibility)
end
