class CreateComments < ActiveRecord::Migration[8.1]
  def change
    create_table :comments do |t|
      t.references :user, null: true, foreign_key: true
      t.references :post, null: false, foreign_key: true
      t.string :author_name
      t.string :body, null: false
      t.boolean :approved, null: false, default: false

      t.timestamps
    end

    add_index :comments, :approved
  end
end
