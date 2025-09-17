require_relative 'board'
require_relative 'player'

def draw_board(board)
  puts "  1   2   3   4   5   6   7"
  puts "| #{board[0][0]} | #{board[0][1]} | #{board[0][2]} | #{board[0][3]} | #{board[0][4]} | #{board[0][5]} | #{board[0][6]} |"
  puts "+---+---+---+---+---+---+---+"
  puts "| #{board[1][0]} | #{board[1][1]} | #{board[1][2]} | #{board[1][3]} | #{board[1][4]} | #{board[1][5]} | #{board[1][6]} |"
  puts "+---+---+---+---+---+---+---+"
  puts "| #{board[2][0]} | #{board[2][1]} | #{board[2][2]} | #{board[2][3]} | #{board[2][4]} | #{board[2][5]} | #{board[2][6]} |"
  puts "+---+---+---+---+---+---+---+"
  puts "| #{board[3][0]} | #{board[3][1]} | #{board[3][2]} | #{board[3][3]} | #{board[3][4]} | #{board[3][5]} | #{board[3][6]} |"
  puts "+---+---+---+---+---+---+---+"
  puts "| #{board[4][0]} | #{board[4][1]} | #{board[4][2]} | #{board[4][3]} | #{board[4][4]} | #{board[4][5]} | #{board[4][6]} |"
  puts "+---+---+---+---+---+---+---+"
  puts "| #{board[5][0]} | #{board[5][1]} | #{board[5][2]} | #{board[5][3]} | #{board[5][4]} | #{board[5][5]} | #{board[5][6]} |"
  puts "+---+---+---+---+---+---+---+"

end

main = Board.new
player_one_token = ""
player_two_token = ""

loop do
  print 'enter player one single character token: '
  player_one_token = gets.strip
  break if player_one_token.match?(/^[^ .]$/)
end
player_one = Player.new(player_one_token, main)

loop do
  print 'enter player two single character token: '
  player_two_token = gets.strip
  break if player_two_token.match?(/^[^ .]$/)
end
player_two = Player.new(player_two_token, main)

draw_board(main.board)
puts ' '


player_turn = 1
choice = ''
loop do
  
  if player_turn % 2 == 0
    loop do
      print 'player 2 choose column: '
      puts ' '
      choice = gets.strip
      break if choice.match?(/^[1-7]$/)
    end
    column = choice.to_i - 1
    row = player_two.drop(column)
    draw_board(main.board)
    puts ' '
    if row
      if player_two.win?(row, column)
        puts 'connect 4!!!! player 2 wins'
        break
      end
    end
  elsif player_turn % 2 == 1
    loop do
      print 'player 1 choose column: '
      puts ' '
      choice = gets.strip
      break if choice.match?(/^[1-7]$/)
    end
    column = choice.to_i - 1
    row = player_one.drop(column)
    draw_board(main.board)
    puts ' '
    if row
      if player_one.win?(row, column)
        puts 'connect 4!!!! player 1 wins'
        break
      end
    end
  end

  if main.full?
    puts 'game over its a draw'
    break
  end
  
  player_turn += 1
end



