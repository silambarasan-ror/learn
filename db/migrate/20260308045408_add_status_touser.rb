class AddStatusTouser < ActiveRecord::Migration[6.1]
   def change
    add_column :users, :status, :integer, default: 0, null: false
    add_index :users, :status
  end
end

# rails db:migrate           => Run all pending migrations
# rails db:rollback          => Undo the last migration
# rails db:rollback STEP=3   => Undo last 3 migrations
# rails db:migrate:redo      => Rollback + rerun last migration
# rails db:migrate:redo STEP=2 => Rollback + rerun last 2 migrations
# rails db:migrate:status    => Check which migrations ran
# rails db:reset             => Drop DB + create + migrate