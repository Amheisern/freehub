class VisitsArrivedAt < ActiveRecord::Migration[4.2]
  def self.up
    rename_column :visits, :datetime, :arrived_at
  end

  def self.down
    rename_column :visits, :arrived_at, :datetime
  end
end

