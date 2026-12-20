class Solution {
    func groupAnagrams(_ strs: [String]) -> [[String]] {
        var result: [[Int] : [String]] = [:]
        guard let asciiValue = Character("a").asciiValue else {
            return []
        }

        for str in strs {
            var count = [Int](repeating: 0, count: 26) 
            for byte in str.utf8 {
                let index = Int(byte - asciiValue)
                count[index] += 1
            }
            result[count, default: []].append(str)
        }
        return Array(result.values)
    }
}
