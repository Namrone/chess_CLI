require_relative "chess_game"

game = Chess.new

loop do
  game.check_checks
  game.get_pieces_movelist
  break if game.checkmate? || game.stalemate?
  
  game.display_board
  piece = game.get_player_piece
  destination = game.get_move_location(piece)
  game.fifty_moves_reset(piece, destination)
  game.move_piece(piece, destination)
  game.change_player
end

game.display_board