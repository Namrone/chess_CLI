require_relative "chess_game"
game = nil
player = true
pvp = true

#Gets player response to load an exisiting save file or start a new game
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

#Get's player response to pvp or pve
puts "Do you want to play vs a computer? '(Y)es/(N)o'"
loop do
  response = gets.chomp.upcase
  case response
  when "Y", "YES"
    pvp = false
    break
  when "N", "NO"
    break
  else
    puts "Please enter 'Y' for play with computer or 'N' to play against another player"
  end
end

#Loop to continuously play the game until game ends
loop do
  game.check_checks
  game.get_pieces_movelist
  break if game.checkmate? || game.stalemate?
  
  game.display_board if player

  piece = player ? game.get_player_piece : game.computer_pick_piece
  destination = player ? game.get_move_location(piece) : game.computer_move(piece)

  game.fifty_moves_reset(piece, destination)
  game.move_piece(piece, destination)
  game.change_player

  if pvp == false
    player = player ? false : true
  end
end

game.display_board