class Upload
  include ActiveModel::Model
  include ActiveModel::Validations

  attr_accessor :file, :results

  validates :file, presence: true
  validate :file_is_csv, if: -> { file.present? }

  def process
    return false if file.blank?

    @results = CsvImporter.import(File.open(file))
    true
  rescue StandardError
    errors.add(:file, :invalid)
    false
  end

private

  def file_is_csv
    return if File.extname(file.original_filename.to_s).casecmp?(".csv")

    errors.add(:file, :not_csv) unless file.content_type == "text/csv"
  end
end
