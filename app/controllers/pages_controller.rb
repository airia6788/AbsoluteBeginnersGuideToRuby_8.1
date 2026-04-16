class PagesController < ApplicationController
  def home
    @greeting = "Welcome to the Home Page!"
  end
  def about
    @info = "반갑습니다.This is the about page."
  end
end
