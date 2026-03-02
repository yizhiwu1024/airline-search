class Airline
  include HTTParty
  base_uri 'https://api.api-ninjas.com/v1'

  def self.search_by_name(name)
    return [] if name.blank?
    get_json('/airlines', query: { name: name })
  end

  def self.find_by_code(code, type)
    return nil if code.blank?

    type = type.to_s.downcase
    query_key = (type == 'icao') ? :icao : :iata

    results = get_json('/airlines', query: { query_key => code })
    results.is_a?(Array) ? results.first : nil
  end

  def self.get_json(path, query:)
    api_key = defined?(API_NINJAS_KEY) ? API_NINJAS_KEY : nil
    raise 'Missing API_NINJAS_KEY constant' if api_key.blank?

    response = get(path, query: query, headers: { 'X-Api-Key' => api_key })
    response.parsed_response
  rescue StandardError => e
    Rails.logger.error("API error: #{e.class} - #{e.message}")
    []
  end
end