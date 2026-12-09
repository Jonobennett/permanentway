desc "Set all operator bounds from scratch"
task operator_bounds: [:environment] do
  Operator.all.each do |operator|
    first = operator.stations.take
    next unless first
    operator.maxlat = first.lat
    operator.minlat = first.lat
    operator.minlon = first.lon
    operator.maxlon = first.lon
    operator.stations.all.each do |station|
      if station.lon < operator.minlon 
        operator.minlon = station.lon
      end
      if station.lon > operator.maxlon
        operator.maxlon = station.lon
      end
      if station.lat < operator.minlat
        operator.minlat = station.lat
      end
      if station.lat > operator.maxlat
        operator.maxlat = station.lat
      end
      operator.save
    end
  end
end