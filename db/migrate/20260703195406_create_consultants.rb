class CreateConsultants < ActiveRecord::Migration[8.1]
  def change
    create_table :consultants do |t|
      t.string :name

      t.timestamps
    end
  end
end
