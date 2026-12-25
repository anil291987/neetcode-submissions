class Solution {
    func longestConsecutive(_ nums: [Int]) -> Int {
        var longest = 0
        var numSet = Set<Int>()

        for num in nums {
            numSet.insert(num)
        }

        for num in numSet {
            if numSet.contains(num - 1) {
                continue
            }
            var current = num
            var count = 1
            while numSet.contains(current + 1) {
                current += 1
                count += 1
            }
            if count > longest {
                longest = count 
            }
        }

      print(longest)

        return longest
    }
}
