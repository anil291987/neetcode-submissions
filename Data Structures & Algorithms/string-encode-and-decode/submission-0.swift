class Solution {

    func encode(_ strs: [String]) -> String {

        var result = ""

        for str in strs {
            let length = "\(str.count)"
            result += length
            result += "#"
            result += str
        }
        return result
    }

    func decode(_ str: String) -> [String] {
        let chars = Array(str)
        var result: [String] = []
        var i = 0
        while i < chars.count {
            var j = i
            while chars[j] != "#" {
                j += 1
            }
            if let length = Int(String(chars[i..<j])) {
                let str = String(chars[j + 1..<j + 1 + length])
                result.append(str)
                i = j + 1 + length
            }
        }
        return result
    }
}
