class CLIInterface
  def print_board(board,files)
    rank = 9
    puts "   --------------------------------"
    board.each do |row|
      print rank -= 1
      puts row.join("|")
      puts "   --------------------------------"
    end
    puts "   | " + files.join(" | ")
  end

  def origin_request
    print "Please enter the coordinates of the piece you'd like to move: "
  end

  def destination_request
    print "Please enter the coordinates of where you want to move the piece: "
  end

  def coordinate_error
    print "\nPlease enter a valid coordinate. Starting with Files(A-H) then Ranks(1-8) (ie. C4):"
  end
end