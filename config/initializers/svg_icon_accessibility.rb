module Geodata
  module SvgIconAccessibility
    def call
      svg_markup = accessible_svg
      tag.public_send(@tag, svg_markup&.html_safe, # rubocop:disable Rails/OutputSafety
                      class: classes,
                      **@options.except(:svg_role))
    end

    private

    def accessible_svg
      svg_markup = svg
      svg_role = @options[:svg_role]
      return svg_markup unless svg_role && svg_markup

      svg_markup.sub(/<svg\b[^>]*>/) do |opening_tag|
        attributes = []
        attributes << %(role="#{ERB::Util.html_escape(svg_role)}") unless opening_tag.match?(/\brole=/)
        attributes << %(aria-label="#{ERB::Util.html_escape(accessible_label)}") unless opening_tag.match?(/\baria-label=/)
        attributes.empty? ? opening_tag : opening_tag.sub(/>$/, " #{attributes.join(' ')}>")
      end
    end

    def accessible_label
      label = respond_to?(:title) ? title : I18n.t("blacklight.icon.#{name}", default: name.to_s.titleize)
      helpers.strip_tags(label)
    end
  end

  module HeaderIconSvgAccessibility
    def icon(field)
      return resource_icon if field == Settings.FIELDS.RESOURCE_CLASS

      helpers.geoblacklight_icon(@document[field], classes: 'svg_tooltip', svg_role: 'img')
    end

    def resource_icon
      dataset_type = @document.resource_type.find { |type| type.include?(' data') }&.gsub(' data', '')
      resource_type_icon = helpers.geoblacklight_icon(dataset_type, classes: 'svg_tooltip', svg_role: 'img')
      return resource_type_icon unless resource_type_icon.include?('icon-missing')

      helpers.geoblacklight_icon(@document.resource_class.first, classes: 'svg_tooltip', svg_role: 'img')
    end
  end
end

Rails.application.config.to_prepare do
  {
    Blacklight::Icons::IconComponent => Geodata::SvgIconAccessibility,
    Geoblacklight::HeaderIconsComponent => Geodata::HeaderIconSvgAccessibility
  }.each do |target, patch|
    next if target.ancestors.include?(patch)

    target.prepend(patch)
  end
end
