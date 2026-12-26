class Solution {
    func isPalindrome(_ s: String) -> Bool {
      let chars = Array(s.utf8)
      var cleaned: [UInt8] = []
      let letterA: Character = "A"
      let asciiCodeA = letterA.asciiValue!
      let letterZ: Character = "Z"
      let asciiCodeZ = letterZ.asciiValue!  

      let lettera: Character = "a"
      let asciiCodea = lettera.asciiValue!
      let letterz: Character = "z"
      let asciiCodez = letterz.asciiValue!
      let letter0: Character = "0"
      let asciiCode0 = letter0.asciiValue!
      let letter9: Character = "9"
      let asciiCode9 = letter9.asciiValue!

      for char in chars {
        if char >= asciiCodeA && char <= asciiCodeZ {
          cleaned.append(char + 32) 
        } else if (char >= asciiCodea && char <= asciiCodez) || 
        (char >= asciiCode0 && char <= asciiCode9) {
          cleaned.append(char)
        }
      }
      let n = cleaned.count

      for i in 0..<(n / 2) {
        if cleaned[i] != cleaned[n - 1 - i] {
          return false
        }
      }

      return true
    }
}
