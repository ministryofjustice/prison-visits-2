class VisitStateChange < ApplicationRecord
  belongs_to :visit

  with_options optional: true do
    belongs_to :visitor
    belongs_to :processed_by, class_name: 'User'
    belongs_to :creator, polymorphic: true
  end

  scope :booked,    -> { where(visit_state: 'booked') }
  scope :rejected,  -> { where(visit_state: 'rejected') }
  scope :withdrawn, -> { where(visit_state: 'withdrawn') }
  scope :cancelled, -> { where(visit_state: 'cancelled') }

  def self.polymorphic_class_for(name)
    # The public app shares this table but namespaces its visitor model.
    # Records created by the public app may have creator_type='Staff::Visitor'
    # but we map it to Visitor since the class doesn't exist in this app.
    return Visitor if name == 'Staff::Visitor'

    super
  end
end
