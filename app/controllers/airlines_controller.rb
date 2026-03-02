class AirlinesController < ApplicationController
  def index
    @query = params[:name].to_s.strip
    @airlines = Airline.search_by_name(@query)
  end

  def details
    @code = params[:code].to_s.strip
    @type = params[:type].presence || 'iata'
    @airline = Airline.find_by_code(@code, @type)
  end
end