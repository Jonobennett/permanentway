class AddBoundsToOperator < ActiveRecord::Migration[8.1]
  def change
    add_column :operators, :minlat, :float
    add_column :operators, :maxlat, :float
    add_column :operators, :minlon, :float
    add_column :operators, :maxlon, :float
  end
end
