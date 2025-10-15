class ReviewsController < ApplicationController
  def new
    # We generate the empty instance to be used in the form (view)
    @song = Song.find(params[:song_id])
    @review = Review.new
  end

  def create
    # Find the song!
    @song = Song.find params[:song_id]
    # create the instance using the strong params
    @review = Review.new(review_params)
    @review.song = @song
    # raise
    # try to save
    if @review.save
      # redirect_to new_song_review_path(@song) #=> /songs/12/reviews/new
      # redirect_to new_song_path #=> /songs/new
      redirect_to song_path(@song) #=> /songs/432
    else
      render :new, status: :unprocessable_entity
    end
    # if saved redirect
    # if not saved render form
  end

  private

  def review_params
    params.require(:review).permit(:content)
  end
end
