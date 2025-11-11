class RestaurantsController < ApplicationController
  before_action :set_restaurant, only: [ :show, :update, :edit, :destroy ]

  def index
    @restaurants = Restaurant.all
  end

  def show
  end

  def new
    @restaurant = Restaurant.new
  end

  def create
    @restaurant = Restaurant.new(restaurant_params)
    if @restaurant.save
      redirect_to restaurants_path
    else
      render :new, status: :see_other # 303
    end
  end

  def edit
  end

  def update
    if @restaurant.update(restaurant_params)
      redirect_to restaurant_path(@restaurant.id)
    else
      render :edit, status: :see_other # 303
    end
  end

  def destroy
    if @restaurant.destroy
      redirect_to restaurants_path
    end
  end

  private

  def set_restaurant
    @restaurant = Restaurant.find(params[:id])
  end

  # strong params
  def restaurant_params
    params.require(:restaurant).permit(:name, :capacity)
  end
end
