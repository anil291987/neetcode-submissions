class Solution {
    func hasDuplicate(_ nums: [Int]) -> Bool {
        let sorted = nums.sorted()
        for i in stride(from: 1, to: sorted.count, by:1) {
            if sorted[i] == sorted[i - 1] {
                return true
            }
        }
        return false
    }
}
