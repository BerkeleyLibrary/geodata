# frozen_string_literal: true

# Represent a single document returned from Solr
class SolrDocument
  include Blacklight::Solr::Document
  include Geoblacklight::SolrDocument

  # self.unique_key = 'id'
  self.unique_key = Settings.FIELDS.UNIQUE_KEY

  use_extension(Blacklight::Document::DublinCore)

  def item_viewer
    return super unless provider == 'Stanford'

    StanfordItemViewer.new(references)
  end
end
