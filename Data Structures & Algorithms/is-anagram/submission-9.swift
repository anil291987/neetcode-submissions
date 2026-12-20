class Solution {
    func isAnagram(_ s: String, _ t: String) -> Bool {
        if s.count != t.count {
            return false
        }
        var sArr = s.sorted()
        var tArr = t.sorted()

        
        return sArr == tArr
    }
}
