require_relative "chess_game"
game = nil

loop do
  puts "Do you want to play a (N)ew game or (L)oad last saved?"
  input = gets.chomp.upcase

  case input
  when "N", "NEW GAME", "NEW"
    puts "Starting new game..."
    game = Chess.new
  when "L", "LOAD", "LOAD GAME"
    if File.exist?("save.dat")
      puts "Loading save file..."
      game = Chess.load_game
    else
      puts "There is no save file. Starting new game"
      game = Chess.new
    end
  else
    puts "That was not a valid response please type 'N' for new game or 'L' for load save"
    next
  end

  break
end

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