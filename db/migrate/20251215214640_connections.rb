class Connections < ActiveRecord::Migration[8.0]
  def change
    create_table :connections do |t|
      t.column :name, :string, null: false

      t.column :credentials, :jsonb, null: false, default: {}

      t.timestamps
    end
  end
end
