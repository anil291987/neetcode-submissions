class Solution {
    func groupAnagrams(_ strs: [String]) -> [[String]] {
        var result: [[Int] : [String]] = [:]
        guard let ascii = Character("a").asciiValue else {
            return []
        }
        for s in strs {
            var count = [Int](repeating: 0, count: 26)
            for byte in s.utf8 {
                let index = Int(byte - ascii)
                count[index] += 1
            }

            result[count, default: []].append(s)
        }
        return Array(result.values)
    }
}
