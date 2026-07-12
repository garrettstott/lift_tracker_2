# == Schema Information
#
# Table name: lift_types
#
#  id         :integer          not null, primary key
#  name       :string           not null
#  created_at :datetime         not null
#  updated_at :datetime         not null
#

class LiftType < ApplicationRecord

  validates :name, presence: true, uniqueness: true
end
