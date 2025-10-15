class SongsController < ApplicationController
  def search
    # query=thriller
    @songs = Song.where(title: params[:name])
  end

  def index
    # get all the songs
    @songs = Song.all
  end

  def show
    @song = Song.find(params[:id])
  end

  def new
    # We generate the empty instance to be used in the form (view)
    @song = Song.new
  end

  def create
    # raise
    @song = Song.new(song_params)
    if @song.save
      redirect_to songs_path
    else
      render :new, status: :unprocessable_entity
    end
  end

  private

  def song_params
    # Permit the fields coming from the form
    # {key: value, key_2: value, song: { column_1: value, column_2: value_2 }}
    # { column_1: value, column_2: value_2 }
    params.require(:song).permit(:title, :year, :category)
  end
end

# Params access three things
# 1. Data from URL
# 2. Data from dynamic part of routes
# 3. Data from the FORMS (strong params)
