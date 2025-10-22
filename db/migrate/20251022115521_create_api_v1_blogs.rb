class CreateApiV1Blogs < ActiveRecord::Migration[8.1]
  def change
    create_table :api_v1_blogs do |t|
      t.string :name

      t.timestamps
    end
  end
end
