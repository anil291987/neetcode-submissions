class Solution {
    func isValidSudoku(_ board: [[Character]]) -> Bool {
        for row in 0..<9 {
            for col in 0..<9 {
                let current = board[row][col]

                //Check for empty cells
                if current == "." {
                    continue
                }

                // Check for row
                for j in 0..<9 {
                    if j != col && board[row][j] == current {
                        return false
                    }
                }

                //Check for column
                for i in 0..<9 {
                    if i != row && board[i][col] == current {
                        return false
                    }
                }

                // Calculate box starting position
                let boxRow = (row / 3 ) * 3
                let boxCol = (col / 3) * 3
                for i in boxRow..<(boxRow + 3) {
                    for j in boxCol..<(boxCol + 3) {
                        if (i != row || j != col) && board[i][j] == current {
                            return false
                        }
                    }
                }
            }
        }

        return true
    }
}