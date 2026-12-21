class Solution {
    func productExceptSelf(_ nums: [Int]) -> [Int] {
        var product = 1
        var zeroCount = 0

        for num in nums {
            if num != 0 {
                product *= num
            } else {
                zeroCount += 1
            }
        }

        if zeroCount > 1 {
            return [Int](repeating: 0, count: nums.count)
        }
        var res = [Int](repeating: 0, count: nums.count)
        for (i, num) in nums.enumerated() {
            if zeroCount > 0 {
                res[i] = num == 0 ? product : 0
            } else {
                res[i] = product / num
            }
        }

        return res
    }
}
