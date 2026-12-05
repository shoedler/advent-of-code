import File
import Math
import { octal } from "../../lib.sl"

const keys = File.read(cwd() + "/input.txt").trim().split(" ").map(fn (k) -> k[1..-1])

fn exec(key, num) {
  if "->" in key ret Int(Str(num).chars().map(fn (d) -> d == key[0] ? key[3] : d).join(""))
  if "*" in key ret num * Int(key[1])
  if "/" in key ret Math.floor(num / Int(key[1]))
  if "bksp" == key ret Math.floor(num / 10)
  if "oct" == key ret octal(num)
  ret num * 10 + Int(key)
}

const Q = [(0,0)]
const [P1, P2] = [{}, {}]

while Q.len > 0 {
  const (d, num) = Q.yank(0)
  if num in P2 skip
  if d <= 3 P1[num] = true
  P2[num] = true
  keys.each(fn (key) {
    const next = exec(key, num)
    if next.to_str().len <= 4
      Q.push((d+1, next))
  })
}

print "Part 1: " + P1.keys().sum() // 27409
print "Part 2: " + P2.keys().sum() // 40426197
