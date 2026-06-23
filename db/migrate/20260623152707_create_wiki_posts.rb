class CreateWikiPosts < ActiveRecord::Migration[8.1]
  def change
    create_table :wiki_posts do |t|
      t.string :title
      t.text :content

      t.timestamps
    end
  end
end
