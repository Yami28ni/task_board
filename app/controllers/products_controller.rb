class ProductsController < ApplicationController
  def index
    @products=Product.all
  end

  def show
    @product=Product.find(params[:id])
  end

  def search
    @query=params[:query]
    if @query.present?
      @products=Product.where("name LIKe ?","%#{@query}%")
    else
      @products=[]
    end
  end
end
