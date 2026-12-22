NB. y: length
with_kerf=: ] + 0.02&*

NB. y: length
kerf_and_finish=: 0.02&* , 0.05&*

NB. y: length
cut_card=: ] , kerf_and_finish

NB. x: number of pieces,  y: length
per_piece=: with_kerf@:] % [

NB. x, y: lengths
compare_boards=: 0.02&*@:[ , 0.02&*@:]

NB. y: lengths
total_kerf=: [: +/ 0.02&*

NB. y: lengths
shares=: % +/

NB. y: length
label=: 'Length: ' , ":
