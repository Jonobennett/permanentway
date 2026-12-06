class RemoveBoundsFromRegion < ActiveRecord::Migration[8.1]
  def change
    remove_column :regions, :bounds, :string
  end
end
