module Api
  module V1
    class PatientsController < ApplicationController
      # GET /api/v1/patients
      def index
        patients = Patient.order(:id).limit(20)
        render json: patients.map { |p| PatientSerializer.new(p).as_json }
      end
    end
  end
end
