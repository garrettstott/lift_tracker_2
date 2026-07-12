# == Schema Information
#
# Table name: lifts
#
#  id           :integer          not null, primary key
#  lift_type_id :integer          not null
#  workout_id   :integer          not null
#  created_at   :datetime         not null
#  updated_at   :datetime         not null
#
# Indexes
#
#  index_lifts_on_lift_type_id  (lift_type_id)
#  index_lifts_on_workout_id    (workout_id)
#

class Lift < ApplicationRecord
  belongs_to :lift_type
  belongs_to :workout

  has_many :lift_sets, dependent: :delete_all

  accepts_nested_attributes_for :lift_sets, allow_destroy: true

  before_validation do
    if self.lift_type_id.nil?
      self.lift_type = LiftType.all.last
    end
  end
end
