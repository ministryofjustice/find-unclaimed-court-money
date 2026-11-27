class Upload
  include ActiveModel::Model
  include ActiveModel::Validations

  attr_accessor :file, :results

  validates :file, presence: true

  def process
    require(file)
    @results = CsvImporter.import(File.open(file))
    true
  rescue LoadError
    errors.add(:file, :no_file)
    false
  rescue StandardError
    errors.add(:file, :invalid)
    false
  end
end
