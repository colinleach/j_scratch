NB. y: humidity
humidity_check=: monad define
  if. y > 70 do. 'humidity level check failed' 13!:8 (3) end.
  'humidity level check passed'
)

NB. y: temperature, or an empty list
temperature_check=: monad define
  if. 0 = # y do. 'sensor is broken' 13!:8 (21) end.
  if. y > 500 do. 'overheating detected' 13!:8 (3) end.
  'temperature check passed'
)

NB. y: humidity
humidity_report=: monad define
  try.
    humidity_check y
  catch.
    'humidity level check failed'
  end.
)

NB. y: temperature, or an empty list
temperature_report=: monad define
  try.
    temperature_check y
  catch.
    if. 21 = 13!:11 '' do.
      'sensor is broken'
    else.
      'overheating detected'
    end.
  end.
)

NB. x: humidity,  y: temperature, or an empty list
machine_monitor=: dyad define
  try.
    humidity_check x
    temperature_check y
  catch.
    'machine error' 13!:8 (10)
  end.
  'all checks passed'
)
