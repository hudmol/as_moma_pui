class PublicContent < Sequel::Model(:public_content)
  include ASModel
  include Publishable

  corresponds_to JSONModel(:public_content)
  set_model_scope :global
end
