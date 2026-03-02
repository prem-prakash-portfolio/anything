class CreateLibros < ActiveRecord::Migration[8.1]
  def change
    create_table :libros do |t|
      t.string :name
      t.string :status, default: "available"
      t.belongs_to :user, optional: true

      t.timestamps
    end
  end
end
