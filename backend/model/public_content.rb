require 'nokogiri'

class PublicContent < Sequel::Model(:public_content)
  include ASModel
  include Publishable

  corresponds_to JSONModel(:public_content)
  set_model_scope :global

  def validate
    super

    # no monkeying with the key please
    this_obj = PublicContent[self.id]
    self[:key] = this_obj.key

    home_page_keys = ['home_page_left', 'home_page_right']

    if home_page_keys.include?(self[:key])
      other_key = ['home_page_left', 'home_page_right'].find{|key| key != self.key}
      other_side = PublicContent.filter(:key => other_key).first
      combined_width = other_side[:width] + self[:width]

      if combined_width > 12
        errors.add(:width, "Combined width of home_page_left and home_page_right cannot exceed 12")
      end
    end

    parsed_content = Nokogiri::XML.fragment(self[:content])

    unless parsed_content.errors.empty?
      errors.add(:content, "Content is not valid HTML")
    end
  end
end
