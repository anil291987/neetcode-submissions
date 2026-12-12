class Solution {
    func topKFrequent(_ nums: [Int], _ k: Int) -> [Int] {
        var hashMap: [Int : Int] = [:]
        for num in nums {
            hashMap[num, default: 0] += 1
        }
        var numsList: [(Int, Int)] = [(Int, Int)]()
        for (num, cnt) in hashMap {
            numsList.append((cnt, num))
        }
        numsList.sort {
            $0.0 < $1.0
        }
        var result = [Int]()
        while result.count < k {
            result.append(numsList.removeLast().1)
        }
        return result
    }
}
