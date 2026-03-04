class ChangePublicationYearTypeInQuotes < ActiveRecord::Migration[8.0]
  def change
    change_column :quotes, :publication_year, :integer
  end
end