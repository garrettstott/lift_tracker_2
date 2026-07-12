class CreateLifts < ActiveRecord::Migration[8.1]
  def change
    create_table :lifts do |t|
      t.belongs_to :lift_type, null: false, foreign_key: true
      t.belongs_to :workout, null: false, foreign_key: true
      t.timestamps
    end
  end
end
