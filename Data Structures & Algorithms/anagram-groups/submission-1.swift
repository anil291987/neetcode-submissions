class Solution {
    func groupAnagrams(_ strs: [String]) -> [[String]] {
        var result: [String: [String]] = [:]

        for s in strs {
            let sortS = String(s.sorted())
            result[sortS, default: []].append(s)
        }
        return Array(result.values)
    }
}
