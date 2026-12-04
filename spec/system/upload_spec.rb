RSpec.describe "Upload" do
  before do
    user = create(:user, name: "test_user_#{SecureRandom.hex(4)}", password: "mypassword")
    Capybara.app_host = "http://admin.example.com"
    system_login_as(user.name, user.password)
  end

  after do
    Capybara.app_host = "http://www.example.com"
  end

  it "returns an error message when no file is selected" do
    click_button "Upload"

    expect(page).to have_css("h1", text: "Upload CSV")
    expect(page).to have_text("Choose a file to upload", normalize_ws: true)
  end

  it "returns an error message when a non-CSV file is selected" do
    attach_file "upload[file]", file_fixture("text.txt")
    click_button "Upload"

    expect(page).to have_css("h1", text: "Upload CSV")
    expect(page).to have_text("Please upload a CSV file", normalize_ws: true)
  end

  it "allows a user to upload a file" do
    expect(Case.count).to eq 0

    attach_file "upload[file]", file_fixture("test.csv")
    click_button "Upload"

    expect(page).to have_css("h1", text: "Upload CSV Complete")
    expect(Case.count).to eq 2
  end

  it "shows a summary with no failures or errors for a fully valid file", :aggregate_failures do
    attach_file "upload[file]", file_fixture("test.csv")
    click_button "Upload"

    expect(page).to have_css("h1", text: "Upload CSV Complete")
    expect(page).to have_text("Records added or updated2")
    expect(page).to have_text("Records failed0")
  end

  it "reports failed records and the affected line numbers for a file with errors", :aggregate_failures do
    attach_file "upload[file]", file_fixture("with_errors.csv")
    click_button "Upload"

    expect(page).to have_css("h1", text: "Upload CSV Complete")
    expect(page).to have_text("Records failed1")
    expect(page).to have_text("Lines with errors4")
  end

  it "returns to the upload page via the Back link and lets the user log out" do
    attach_file "upload[file]", file_fixture("test.csv")
    click_button "Upload"

    click_on "Back"
    expect(page).to have_css("h1", text: "Upload CSV")

    click_on "Log out"
    expect(page).to have_css("h1", text: "Admin login")
  end
end
