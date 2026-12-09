desc "Set each region bounds from scratch"
task region_bounds: [:environment] do
  Region.all.each do |region|
    first = region.stations.take
    next unless first
    region.maxlat = first.lat
    region.minlat = first.lat
    region.minlon = first.lon
    region.maxlon = first.lon
    region.stations.all.each do |station|
      if station.lon < region.minlon 
        region.minlon = station.lon
      end
      if station.lon > region.maxlon
        region.maxlon = station.lon
      end
      if station.lat < region.minlat
        region.minlat = station.lat
      end
      if station.lat > region.maxlat
        region.maxlat = station.lat
      end
      region.save
    end
  end
end