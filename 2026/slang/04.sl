import File

const codes = File.read(cwd() + "/input.txt").split(File.newl)

fn shortest(code) {
  const cs = code.chars()
  for let p = 1; p <= cs.len; p++; { // p = period
    const P = {}
    if cs.every(fn (c, i) -> c == "?" or (P[i % p] = P[i % p] or c) == c)
      ret p
  }
  ret 0
}

print "Part 1: " + codes.map(shortest).sum() // 8117
print "Part 2: " + shortest(codes.join("")) // 1898
