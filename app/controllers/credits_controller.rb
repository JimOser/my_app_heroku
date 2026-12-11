class CreditsController < ApplicationController
  before_action :set_book
  before_action :set_credit, only: [:edit, :update, :destroy]

  def index
    @credits = @book.credits.includes(:person, :role)
  end

  def new
    @credit = @book.credits.build
  end

  def create
    @credit = @book.credits.build(credit_params)
    if @credit.save
      redirect_to @book, notice: "Credit added."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit; end

  def update
    if @credit.update(credit_params)
      redirect_to @book, notice: "Credit updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @credit.destroy
    redirect_to @book, notice: "Credit removed."
  end

  private
  def set_book
    @book = Book.find(params[:book_id])
  end

  def set_credit
    @credit = @book.credits.find(params[:id])
  end

  def credit_params
    params.require(:credit).permit(:person_id, :role_id)
  end
end

