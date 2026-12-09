import File
import Math

const OFS = 100000000000000

let [seed, pst, plen] = File.read(cwd() + "/input.txt").trim().split(File.newl).map(fn (line) -> line.split(": ")[1])

let S = seed.split("")
pst = Int(pst)
plen = Int(plen)

let i = 0
while S.len < pst + plen {
  const sub = S[i..i+i+1]
  S = S.concat(sub.flip())
  i++
}

print "Part 1: " + S[pst-1..pst+plen-1].join("") // pbbkcsppkvwspbtv

const L = fn (i) -> seed.len + Int(i * (i + 1) / 2)

fn at(p) {
  while p >= seed.len {
    let i = Int((Math.sqrt(8 * (p - seed.len) + 1) - 1) / 2)
    while L(i + 1) <= p i++
    while L(i) > p i--
    p = 2 * i - (p - L(i))
  }
  ret seed[p]
}

let pw = ""
for let k = 0; k < plen; k++; { pw += at(OFS + pst - 1 + k) }
print "Part 2: " + pw // kpsctvwsckbtvwps
adl,fkjd