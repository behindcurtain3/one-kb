class CreateUsers < ActiveRecord::Migration[7.2]
  def change
    create_table :users do |t|
      t.string :password_digest, null: false
      t.string :subdomain, null: false
      t.text :content

      t.timestamps
    end
    add_index :users, :subdomain, unique: true
  end
end
