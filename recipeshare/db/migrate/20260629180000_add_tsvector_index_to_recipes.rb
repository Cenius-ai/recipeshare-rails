class AddTsvectorIndexToRecipes < ActiveRecord::Migration[7.2]
  def up
    # PostgreSQL-only full-text indexes; no-op on SQLite.
    return unless ActiveRecord::Base.connection.adapter_name.downcase == "postgresql"

    execute <<-SQL
      CREATE INDEX IF NOT EXISTS idx_recipes_title_tsvector
      ON recipes USING GIN (to_tsvector('english', title));
    SQL

    execute <<-SQL
      CREATE INDEX IF NOT EXISTS idx_recipes_description_tsvector
      ON recipes USING GIN (to_tsvector('english', COALESCE(description, '')));
    SQL

    execute <<-SQL
      CREATE INDEX IF NOT EXISTS idx_ingredients_name_tsvector
      ON ingredients USING GIN (to_tsvector('english', name));
    SQL
  end

  def down
    return unless ActiveRecord::Base.connection.adapter_name.downcase == "postgresql"

    execute "DROP INDEX IF EXISTS idx_recipes_title_tsvector"
    execute "DROP INDEX IF EXISTS idx_recipes_description_tsvector"
    execute "DROP INDEX IF EXISTS idx_ingredients_name_tsvector"
  end
end
