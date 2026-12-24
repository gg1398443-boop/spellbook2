class TextsController < ApplicationController
  before_action :set_text, only: %i[ show edit update destroy ]

  # GET /texts or /texts.json
  def index
    @texts = Text.all
  end

  # GET /texts/1 or /texts/1.json
  def show
  end

  # GET /texts/new
  def new
    @text = Text.new
  end

  # GET /texts/1/edit
  def edit
  end

  # POST /texts or /texts.json
  def create
    p "I AM PRESENT"
    p "HELLO PRESENT, I AM FRISK"

    @text = Text.new(text_params)

    respond_to do |format|
      if @text.save
        format.html { redirect_to @text, notice: "text was successfully created." }
        format.json { render :show, status: :created, location: @text }
      else
        format.html { render :new, status: :unprocessable_content }
        format.json { render json: @text.errors, status: :unprocessable_content }
      end
    end
  end

  # PATCH/PUT /texts/1 or /texts/1.json
  def update
    p "ANYBODY THERE!?", text_params
    
    respond_to do |format|
      if @text.update(text_params)
        format.html { redirect_to @text, notice: "text was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @text }
      else
        p "LOLOLOL:"
        p @text.errors
        format.html { render :edit, status: :unprocessable_content }
        format.json { render json: @text.errors, status: :unprocessable_content }
      end
    end
  end

  # DELETE /texts/1 or /texts/1.json
  def destroy
    @text.destroy!

    respond_to do |format|
      format.html { redirect_to texts_path, notice: "text was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_text
      @text = Text.find(params.expect(:id))
    end

    # Only allow a list of trusted parameters through.
    def text_params
      params.expect(text: [ :content, post_attributes: [ :title, :author_id ] ])
    end
end