# == Schema Information
#
# Table name: workouts
#
#  id              :integer          not null, primary key
#  workout_type_id :integer          not null
#  created_at      :datetime         not null
#  updated_at      :datetime         not null
#
# Indexes
#
#  index_workouts_on_workout_type_id  (workout_type_id)
#

require "test_helper"

class WorkoutTest < ActiveSupport::TestCase
  # test "the truth" do
  #   assert true
  # end
end
