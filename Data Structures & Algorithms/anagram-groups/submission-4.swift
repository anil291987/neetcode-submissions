class Solution {
    func groupAnagrams(_ strs: [String]) -> [[String]] {
        var result: [String : [String]] = [:]

        for s in strs {
            let sortedString = String(s.sorted())
            result[sortedString, default: []].append(s)
        }
        return Array(result.values)
    }
}
