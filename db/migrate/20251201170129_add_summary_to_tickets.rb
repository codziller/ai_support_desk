class AddSummaryToTickets < ActiveRecord::Migration[8.1]
  def change
    add_column :tickets, :summary, :text
  end
end
