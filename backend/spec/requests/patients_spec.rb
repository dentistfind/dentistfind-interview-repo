require 'rails_helper'

RSpec.describe "Patients API", type: :request do
  describe "GET /api/v1/patients" do
    it "returns a list of patients" do
      # Create some test patients using the factory
      create_list(:patient, 3)
      
      # Make the GET request to the API endpoint
      get "/api/v1/patients"
      
      # Expect the response to be successful (HTTP 200)
      expect(response).to have_http_status(:ok)
      
      # Parse the JSON response
      json = JSON.parse(response.body)
      
      # Check that the response contains the correct number of patients
      expect(json.length).to eq(3)
      
      # Check that each patient has the expected attributes
      expect(json.first).to include(
        "id" => a_kind_of(Integer),
        "first_name" => a_kind_of(String),
        "last_name" => a_kind_of(String),
        "email" => a_kind_of(String)
      )
    end
    
    it "returns an empty array when there are no patients" do
      # Ensure no patients exist
      Patient.destroy_all
      
      # Make the GET request to the API endpoint
      get "/api/v1/patients"
      
      # Expect the response to be successful (HTTP 200)
      expect(response).to have_http_status(:ok)
      
      # Parse the JSON response
      json = JSON.parse(response.body)
      
      # Check that the response is an empty array
      expect(json).to eq([])
    end
  end
end
