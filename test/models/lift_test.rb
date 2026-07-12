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

require "test_helper"

class LiftTest < ActiveSupport::TestCase
  # test "the truth" do
  #   assert true
  # end
end
