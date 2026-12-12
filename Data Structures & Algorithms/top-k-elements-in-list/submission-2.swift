class Solution {
    struct NumFreq: Comparable {
        let num: Int
        let freq: Int

        static func < (lhs: NumFreq, rhs: NumFreq) -> Bool {
            return lhs.freq < rhs.freq
        }
    }
    func topKFrequent(_ nums: [Int], _ k: Int) -> [Int] {
        var count: [Int : Int] = [:]
        for num in nums {
            count[num, default: 0] += 1
        }
        var minHeap: Heap<NumFreq> = Heap<NumFreq>()

        for (num, freq) in count {
            minHeap.insert(NumFreq(num: num, freq: freq))
            if minHeap.count > k {
                minHeap.removeMin()
            }
        }

        var res = [Int]()
        while !minHeap.isEmpty {
            res.append(minHeap.removeMin().num)
        } 
        return res
    }
}
