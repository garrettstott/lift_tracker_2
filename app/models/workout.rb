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

class Workout < ApplicationRecord
  belongs_to :workout_type
  has_many :lifts
  has_many :lift_sets, through: :lifts

  accepts_nested_attributes_for :lifts, allow_destroy: true

  before_validation do
    self.workout_type = WorkoutType.last if self.workout_type.nil?
  end

  def type
    workout_type.try(:name)
  end

  def total_sets
    lift_sets.size
  end

  def total_moved
    lift_sets.map { |ls| ls.weight || 0 }.sum
  end
end
