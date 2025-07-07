class BlogsController < ApplicationController
	def index
		@blogs=Blog.all
		if params[:edit_id]
  @edit_blog = Blog.find(params[:edit_id])
end
end
def create
	blog=Blog.new(params.require(:blog).permit(:title, :content))
     blog.save
     redirect_to blogs_path
 end
 def update
 	blog=blog.find(params[:id])
 	blog.update(params.require(:blog).permit(:title, :content))
 	redirect_to blogs_path
 end
 def destroy
 	blog=Blog.find(params[:id])
 	blog.destroy
 	redirect_to blogs_path
 end
end

