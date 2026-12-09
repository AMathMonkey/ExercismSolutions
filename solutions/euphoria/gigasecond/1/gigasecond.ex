include std/datetime.e

public function add_gigasecond(datetime moment)
  return from_unix(to_unix(moment) + 1000000000)
end function
