import File

const prg = File.read(cwd() + "/input.txt").trim().split(File.newl).map(fn (line) -> line.split(" = ")[1])

const OP = {
  "+": fn (a, b) -> a + b,
  "-": fn (a, b) -> a - b,
  "<": fn (a, b) -> a < b,
  ">": fn (a, b) -> a > b,
}

fn interpret(acc, expr) {
  fn calc(s) {
    const [l, op, r] = s.split(" ").map(fn (t) -> t == "acc" ? acc : t in OP ? t : Int(t))
    ret OP[op](l, r)
  }
  const [bin, cond] = expr.split(" if ")
  ret cond == nil or calc(cond) ? calc(bin) : acc
}

print "Part 1: " + prg.fold(2026, interpret) // Part 1: 3581454849140

// yeah... no way I would've come up with this myself without the megathread...
fn preimage(S, expr) {
  const [bin, cond] = expr.split(" if ")
  const c = interpret(0, bin)
  const s = interpret(1, bin) - c
  const A = []
  let B = []
  for let i = 0; i < S.len; i++; {
    const (a, b) = S[i]
    const (p, q) = s > 0 ? (a - c, b - c) : (c - b, c - a)
    if cond == nil {
      B.push((p, q))
      skip
    }
    const m = Int(cond.split(" ")[2])
    if "<" in cond {
      B.push((p, [q, m - 1].min()))
      A.push(([a, m].max(), b))
    } else {
      B.push(([p, m + 1].max(), q))
      A.push((a, [b, m].min()))
    }
  }
  if s < 0 B = B.flip()

  const M = []
  fn add(iv) {
    if iv[0] > iv[1] ret
    if M.len == 0 or M[-1][1] + 1 < iv[0] ret M.push(iv)
    const l = M.pop()
    M.push((l[0], [l[1], iv[1]].max()))
  }
  let i = 0
  let j = 0
  while i < A.len or j < B.len {
    if j == B.len or (i < A.len and A[i][0] < B[j][0]) {
      add(A[i])
      i++
    } else {
      add(B[j])
      j++
    }
  }
  ret M
}

const S = prg.flip().fold([(2026, 2026)], preimage)
let count = 0
for let i = 0; i < S.len; i++; count += S[i][1] - S[i][0] + 1
print "Part 2: " + count
