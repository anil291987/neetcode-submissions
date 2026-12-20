class Solution {
    func topKFrequent(_ nums: [Int], _ k: Int) -> [Int] {
        guard k >= 0 else {
            return []
        }
        var freq: [Int : Int] = [:]
        for num in nums {
            freq[num, default:0] += 1
        }
      
        var elements: [(Int, Int)] = []
        for (key, value) in freq {
            elements.append((key, value))
        }

        for i in 0..<elements.count {
            for j in 0..<elements.count - i - 1 {
                if elements[j].1 < elements[j + 1].1 {
                    let temp = elements[j + 1]
                    elements[j + 1] = elements[j]
                    elements[j] = temp
                }
            }
        }
        var res: [Int] = []
        for i in 0..<k {
            let value = elements[i].0
            res.append(value)
        }
        return res
    }
}
