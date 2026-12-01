class Upload
  include ActiveModel::Model
  include ActiveModel::Validations

  attr_accessor :file, :results

  validates :file, presence: true

  def process
    if file.present?
      require(file)
      @results = CsvImporter.import(File.open(file))
      true
    end
  rescue LoadError
    errors.add(:file, :invalid)
    false
  end
end
