# frozen_string_literal: true

class StanfordItemViewer < Geoblacklight::ItemViewer
  def viewer_preference
    oembed&.to_hash || super
  end
end
