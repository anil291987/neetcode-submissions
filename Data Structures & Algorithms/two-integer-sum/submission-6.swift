class Solution {
    func twoSum(_ nums: [Int], _ target: Int) -> [Int] {
        var a = [(Int, Int)]()
        for (i, num) in nums.enumerated() {
            a.append((num, i))
        }
        a.sort { $0 < $1 } 
        var i = 0
        var j = a.count - 1

        while i < j {
            let sum =  a[i].0 + a[j].0
            if  sum == target {
                return [min(a[i].1, a[j].1), max(a[i].1, a[j].1)]
            } else if sum < target {
                i += 1
            } else {
                j -= 1
            }
        }
        return []
    }
}
