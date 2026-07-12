class CreateLiftSets < ActiveRecord::Migration[8.1]
  def change
    create_table :lift_sets do |t|
      t.belongs_to :lift, null: false, foreign_key: true
      t.integer :reps
      t.integer :weight
      t.timestamps
    end
  end
end
