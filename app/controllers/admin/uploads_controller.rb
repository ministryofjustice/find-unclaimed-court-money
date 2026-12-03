module Admin
  class UploadsController < AdminController
    before_action :authenticate

    def new
      @upload = Upload.new
    end

    def create
      begin
        @upload = Upload.new(create_params)
      rescue ActionController::ParameterMissing
        @upload = Upload.new
        @upload.errors.add(:file, :no_file)
        return render :new
      end

      if @upload.valid? && @upload.process
        @results = @upload.results
        render :complete
      else
        render :new
      end
    end

    def authenticate
      if current_user.blank?
        redirect_to :admin, notice: "please login"
      end
    end

    def create_params
      params.require(:upload).permit(:file)
    end
  end
end
