class CreateBillableHours < ActiveRecord::Migration[8.1]
  def change
    create_table :billable_hours do |t|
      t.references :consultant, null: false, foreign_key: true
      t.references :client, null: false, foreign_key: true
      t.datetime :start
      t.datetime :end

      t.timestamps
    end
  end
end
