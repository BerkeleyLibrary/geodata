module EmbeddedIndexMapLegend
  def render?
    super && @document.viewer_protocol != 'oembed'
  end
end

Rails.application.config.to_prepare do
  Geoblacklight::IndexMapLegendComponent.prepend(EmbeddedIndexMapLegend)
end
