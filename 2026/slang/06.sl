import File

const G = {}
const L = { "1": (47,30), "2": (29,59), "3": (56,35) }

File.read(cwd() + "/input.txt").trim().split(File.newl).each(fn (l) {
  const [a, bs] = l.split("-")
  bs.split(",").each(fn (b) -> (G[a] = G[a] or {})[b] = (G[b] = G[b] or {})[a] = true)
})

fn bfs(s) {
  const Q = [s]
  const D = {s: 0}
  while Q.len > 0 {
    const c = Q.yank(0)
    G[c].keys().each(fn (n) -> n in D or Q.push(n) or (D[n] = D[c] + 1))
  }
  ret D
}

const K = G.keys().sift(fn (n) -> G[n].len == 2)
const C = K.map(bfs)
print "Part 1: " + G.keys().first(fn (n) -> C.every(fn (d) -> d[n] == C[0][n])) // 596

const [dA, dB] = C.order(fn (a, b) -> a[K[0]] - b[K[0]])
const xy = fn (i, s, n) -> L["1"][i] + (s[0] * (dA[n] - dA["1"]) + s[1] * (dB[n] - dB["1"])) / 2
const at = fn (i, n) -> xy(i, [(1,1), (1,-1), (-1,1), (-1,-1)].first(fn (s) -> L.keys().every(fn (l) -> xy(i, s, l) == L[l][i])), n)
print "Part 2: " + (at(0, "2026"), at(1, "2026")).join(",") // 46,58
