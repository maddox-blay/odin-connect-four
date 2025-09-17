#board and game logic for connect four
class Board 
  attr_accessor :board
  def initialize
    @board = [
         [' ',' ',' ',' ',' ',' ',' '],
         [' ',' ',' ',' ',' ',' ',' '],
         [' ',' ',' ',' ',' ',' ',' '],
         [' ',' ',' ',' ',' ',' ',' '],
         [' ',' ',' ',' ',' ',' ',' '],
         [' ',' ',' ',' ',' ',' ',' ']
       ]
  end

  def drop(_token, _column, _row = 5)
    return false if _row < 0
      if @board[_row][_column] == ' '
        @board[_row][_column] = _token
        return _row
      end
      drop(_token, _column, _row - 1)
  end

  def full?
    flat_board = @board.flatten
    if flat_board.include?(' ')
      return false
    end
    true
  end

  def diagonal(_row, _column, _board = @board)
    array = []
    sum = _column + _row
    i = 12 - sum if sum > 5
    i = sum + 1 if sum <= 5
    diff = sum - 5
    start_col = [0, diff].max
    start_row = sum - start_col
    j = 0

    while j < i do
      array << _board[start_row - j][start_col + j]
      j = j + 1 
    end

    return array
  end

  def anti_diagonal(_row, _column, _board = @board)
    array = []
    diff = _column - _row
    i = diff + 6 if diff <= 0
    i = 7 - diff if diff > 0
    start_col = [0, diff].max
    start_row = start_col - diff
    j = 0

    while j < i do
      array << _board[start_row + j][start_col + j]
      j = j + 1 
    end

    return array
  end

  def win?(_token, _row, _column)
    return true if @board[_row].join.match?(/(#{_token})\1{3,}/)
    return true if @board.transpose[_column].join.match?(/(#{_token})\1{3,}/)
    return true if diagonal(_row, _column).join.match?(/(#{_token})\1{3,}/)
    return true if anti_diagonal(_row, _column).join.match?(/(#{_token})\1{3,}/)
  end
  
end


