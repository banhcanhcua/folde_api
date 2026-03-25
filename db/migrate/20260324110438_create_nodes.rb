class CreateNodes < ActiveRecord::Migration[8.1]
  def change
    create_table :nodes do |t|
      t.string :name
      t.integer :node_type
      t.references :parent, null: true, foreign_key: {to_table: :nodes}
      t.references :user, null: false, foreign_key: true

      t.timestamps
    end
  end
end
