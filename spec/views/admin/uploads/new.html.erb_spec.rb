RSpec.describe "admin/uploads/new.html.erb" do
  before do
    create(:user, name: "test_user", password: "mypassword")
    Capybara.app_host = "http://admin.example.com"
  end

  it "renders the form for a file upload", :aggregate_failures do
    # rubocop:disable Capybara/RSpec/SpecificMatcher
    assign(:upload, build(:upload, file: nil))
    render

    expect(rendered).to have_css("form")
    expect(rendered).to have_css("button", text: "Upload")
    # rubocop:enable Capybara/RSpec/SpecificMatcher
  end

  context "when the form is submitted with an invalid file" do
    it "sets focus to the error summary after validation" do
      assign(:upload, build(:upload, file: nil))
      render
      expect(rendered).to have_css(".div[role='alert'][tabindex='-1']")
    end
  end
end
