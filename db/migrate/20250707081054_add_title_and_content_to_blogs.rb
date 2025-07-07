class AddTitleAndContentToBlogs < ActiveRecord::Migration[8.0]
  def change
    add_column :blogs, :title, :string
    add_column :blogs, :content, :text
  end
end
