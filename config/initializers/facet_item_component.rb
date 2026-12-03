module SelectedFacetAccessibility
  # Override the default render_selected_facet_value method from Blacklight::FacetItemComponent.
  def render_selected_facet_value
    tag.span(class: 'facet-label') do
      tag.span(label, class: 'selected') +
        tag.span(" #{t('blacklight.search.facets.selected.status')}", class: 'visually-hidden') +
        selected_facet_remove_link
    end + render_facet_count(classes: ['selected'])
  end

  private

  def selected_facet_remove_link
    link_to(href, class: 'remove', rel: 'nofollow') do
      render(Blacklight::Icons::RemoveComponent.new) +
        tag.span(helpers.t(:'blacklight.search.facets.selected.remove'), class: 'sr-only visually-hidden')
    end
  end
end

Rails.application.config.to_prepare do
  Blacklight::FacetItemComponent.prepend(SelectedFacetAccessibility)
end
