class AddPersonYearOfBirth < ActiveRecord::Migration[4.2]
  def self.up
    add_column :people, :yob, :integer
  end

  def self.down
    remove_column :people, :yob
  end
end
