def production_rate_per_hour:
  . * 221 * 
  if . >= 1 and . <= 4 then 1
  elif . >= 5 and . <= 8 then 0.9
  elif . == 9 then 0.8
  else 0.77 end;

def working_items_per_minute:
  production_rate_per_hour / 60 | floor;

.speed | (production_rate_per_hour, working_items_per_minute)
