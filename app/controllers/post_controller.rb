class PostController < ApplicationController
  def index
      @greeting = "Welcome to the Index Page! #index/html.erb 가 controller.rb에서 렌더링 "
  end
  def home
      @greeting = "Welcome to the Home Page! #home/html.erb 가 controller.rb에서 렌더링 "
  end
end
