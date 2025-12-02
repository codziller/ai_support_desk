class AddIndexesToTickets < ActiveRecord::Migration[8.1]
  def change
    # workspace_id index already exists from t.references in CreateTickets
    add_index :tickets, [:workspace_id, :created_at]
  end
end
