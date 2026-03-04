class CreatePhilosophers < ActiveRecord::Migration[8.0]
  def change
    create_table :philosophers do |t|
      t.string :p_fname, null:true
      t.string :p_lname, null:true
      t.date :birth_year, null:true
      t.date :death_year, null:true
      t.text :shortbiography, null:true

      t.timestamps
    end
  end
end
