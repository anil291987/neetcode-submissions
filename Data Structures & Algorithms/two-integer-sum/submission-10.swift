class Solution {
    func twoSum(_ nums: [Int], _ target: Int) -> [Int] {
        guard nums.count > 0 else {
            return []
        }
        var seen: [Int : Int] = [:]
        for i in 0..<nums.count {
            let num = nums[i]
            let complement = target - num 
            if let preIndex = seen[complement] {
                return [preIndex, i]
            }
            seen[num] = i
        }

        return []
    }
}
