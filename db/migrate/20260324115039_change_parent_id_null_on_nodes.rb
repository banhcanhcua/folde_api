class ChangeParentIdNullOnNodes < ActiveRecord::Migration[8.1]
  def change
    change_column_null :nodes, :parent_id, true
  end
end
