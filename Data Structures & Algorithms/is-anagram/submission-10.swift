class Solution {
    func isAnagram(_ s: String, _ t: String) -> Bool {
        if s.count != t.count  {
            return false
        }

        var freq = [Int](repeating: 0, count: 26)
        for char in s.utf8 {
            let index = Int(char) - 97
            freq[index] += 1
        }

        for char in t.utf8 {
            let index = Int(char) - 97
            freq[index] -= 1
        }

        for i in 0..<freq.count {
            if freq[i] != 0 {
                return false
            }
        }

        return true
    }
}
