class Solution {
    func isValidSudoku(_ board: [[Character]]) -> Bool {
                        var rows = Array(repeating: Array(repeating: false, count: 9), count: 9)
                var cols = Array(repeating: Array(repeating: false, count: 9), count: 9)
                var boxes = Array(repeating: Array(repeating: false, count: 9), count: 9)
                                print("Rows: \(rows), Cols: \(cols), Boxes: \(boxes)")

        for row in 0..<9 {
            for col in 0..<9 {
                let current = board[row][col]
                if current == "." {
                    continue
                }
                let digit = Int(String(current))! - 1
                let boxIndex = (row / 3) * 3 + (col / 3)


                // Check the duplicates
                if rows[row][digit] || cols[col][digit] || boxes[boxIndex][digit] {
                    return false
                }
                rows[row][digit] = true
                cols[col][digit] = true
                boxes[boxIndex][digit] = true
                print("Rows: \(rows), Cols: \(cols), Boxes: \(boxes)")
            }
        }
        return true
    }
}
