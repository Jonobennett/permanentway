class AddBounds < ActiveRecord::Migration[8.1]
  def change
    Rake::Task['operator_bounds'].invoke
    Rake::Task['region_bounds'].invoke
  end
end
