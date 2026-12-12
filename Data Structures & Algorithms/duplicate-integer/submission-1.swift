class Solution {
    func hasDuplicate(_ nums: [Int]) -> Bool {
        var numSets = Set<Int>()
        for num in nums {
            numSets.insert(num)
        }

        return numSets.count != nums.count
    }
}
