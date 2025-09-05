class CreateSpecials < ActiveRecord::Migration[7.1]
  def change
    create_table :specials do |t|
      t.string :name
      t.text :description
      t.decimal :price
      t.string :category

      t.timestamps
    end
  end
end
