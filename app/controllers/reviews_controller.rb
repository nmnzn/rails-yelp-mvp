class ReviewsController < ApplicationController
  before_action :set_review, only: %i[ show edit update destroy ]
  before_action :set_restaurant, only: %i[ index ]

  def index
    @reviews = Review.where(restaurant_id: @restaurant)
  end


  def show
  end

  def new
    @review = Review.new
  end

  def edit
  end

  def create
    @review = Review.new(review_params)
    @review.save
    redirect_to @review, notice: "review was successfully updated.", status: :see_other
  end

  def update
    @review.update(review_params)
    redirect_to restaurant_path(@restaurant), notice: "review was successfully updated.", status: :see_other
  end

  def destroy
    @review.destroy!
    redirect_to restaurant_path(@restaurant), notice: "review was successfully destroyed.", status: :see_other
  end

  private

    def set_restaurant
    @restaurant = Restaurant.find(params[:restaurant_id])
    end

    def set_reviews
      @review = Review.find(params.expect(:id))
    end

    def review_params
      params.expect(review: [ :content, :rating ])
    end
end
