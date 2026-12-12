class Solution {
    func twoSum(_ nums: [Int], _ target: Int) -> [Int] {
        guard nums.count > 0 else {
            return []
        }
        var hashMap: [Int : Int] = [:]

        for i in 0..<nums.count {
            let num = nums[i]
            let diff = target - num
            if let j = hashMap[diff] {
                return [j, i]
            }
            hashMap[num] = i 
        }
        return []
    }
}
