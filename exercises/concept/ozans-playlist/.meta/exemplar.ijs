NB. y: playlist
remove_duplicates=: monad define
  ~. y
)

NB. x: tracks,  y: playlist
has_tracks=: dyad define
  x e. y
)

NB. x: new tracks,  y: playlist
add_tracks=: dyad define
  ~. y , x
)

NB. x: tracks to delete,  y: playlist
delete_tracks=: dyad define
  y -. x
)

NB. x, y: playlists
common_tracks=: dyad define
  (x e. y) # x
)

NB. x, y: playlists
tracks_to_swap=: dyad define
  (x -. y) , y -. x
)

NB. x, y: playlists
is_same_playlist=: dyad define
  0 = # x tracks_to_swap y
)
