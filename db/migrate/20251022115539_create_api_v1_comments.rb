class CreateApiV1Comments < ActiveRecord::Migration[8.1]
  def change
    create_table :api_v1_comments do |t|
      t.text :body
      t.references :post, null: false, foreign_key: true

      t.timestamps
    end
  end
end
