class CreateUsers < ActiveRecord::Migration[8.1]
  def change
    create_table :users do |t|
      t.string :email
      t.string :name
      t.references :workspace, null: false, foreign_key: true

      t.timestamps
    end
  end
end
