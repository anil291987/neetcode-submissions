class Solution {
    func isAnagram(_ s: String, _ t: String) -> Bool {
        guard s.count == t.count else {
            return false
        }
        guard let asciiValue = Character("a").asciiValue else {
            return false
        }

        var freq = [Int](repeating: 0, count: 26)

        for char in s.utf8 {
            let index = Int(char - asciiValue)
            freq[index] += 1
        }

        for char in t.utf8 {
            let index = Int(char - 97)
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
