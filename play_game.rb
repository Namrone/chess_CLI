require_relative "chess_game"

game = Chess.new

end_game = nil

until end_game
  game.display_board
  game.get_pieces_movelist
  # piece = game.get_player_piece
  # destination = game.get_move_location
  break
end