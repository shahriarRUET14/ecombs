module JsonHelper
  def json_response
    @json_response ||= JSON.parse(response.body).deep_symbolize_keys
  end
end

RSpec.configure do |config|
  config.include JsonHelper, type: :request
end 