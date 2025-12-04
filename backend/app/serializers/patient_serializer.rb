class PatientSerializer
  def initialize(patient)
    @patient = patient
  end

  def as_json(*)
    {
      id: @patient.id,
      first_name: @patient.first_name,
      last_name: @patient.last_name,
      email: @patient.email,
      phone: @patient.phone,
      date_of_birth: @patient.date_of_birth
    }
  end
end
