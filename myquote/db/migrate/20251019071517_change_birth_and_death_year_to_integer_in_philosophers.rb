class ChangeBirthAndDeathYearToIntegerInPhilosophers < ActiveRecord::Migration[8.0]
  def change
    # First, remove old columns
    remove_column :philosophers, :birth_year, :date
    remove_column :philosophers, :death_year, :date

    # Then, add new integer columns
    add_column :philosophers, :birth_year, :integer
    add_column :philosophers, :death_year, :integer
  end
end
