class RenameEndToEndsInBillableHours < ActiveRecord::Migration[8.1]
  def change
      rename_column :billable_hours, :end, :ends
  end
end
