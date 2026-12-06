class AddBoundsToRegion < ActiveRecord::Migration[8.1]
  def change
    add_column :regions, :minlat, :float
    add_column :regions, :maxlat, :float
    add_column :regions, :minlon, :float
    add_column :regions, :maxlon, :float
  end
end
