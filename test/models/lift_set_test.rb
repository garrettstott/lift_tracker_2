# == Schema Information
#
# Table name: lift_sets
#
#  id         :integer          not null, primary key
#  lift_id    :integer          not null
#  reps       :integer
#  weight     :integer
#  created_at :datetime         not null
#  updated_at :datetime         not null
#
# Indexes
#
#  index_lift_sets_on_lift_id  (lift_id)
#

require "test_helper"

class LiftSetTest < ActiveSupport::TestCase
  # test "the truth" do
  #   assert true
  # end
end
