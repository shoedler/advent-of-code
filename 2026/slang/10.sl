import File

const regions = File.read(cwd() + "/input.txt").trim().split(File.newl + File.newl).map(fn (r) -> r.split(File.newl))
const D = [(0, -1), (1, 0), (0, 1), (-1, 0)]

fn solve(r) {
  fn cells(c) {
    const out = []
    for let y = 0; y < r.len; y++;
      for let x = 0; x < r[y].len; x++;
        if r[y][x] == c out.push((x, y))
    ret out
  }
  fn move(p, d) -> r[p[1] + d[1]][p[0] + d[0]] == "#" ? p : (p[0] + d[0], p[1] + d[1])

  const dist = {}
  const Q = cells("S")
  Q.each(fn (p) { dist[p] = 0 })

  let i = 0
  while i < Q.len {
    const p = Q[i]
    i++
    D.each(fn (d) {
      const n = move(p, d)
      if n in dist ret
      dist[n] = dist[p] + 1
      Q.push(n)
    })
  }

  const robots = Tuple(cells("@"))
  fn ds(s) -> s.map(fn (p) -> dist[p])
  fn h(s) -> ds(s).max()

  const h0 = h(robots)
  const best = {}
  best[robots] = 0
  const B = [[robots]]

  let f = 0
  while true {
    while B[f].len == 0 f++
    const s = B[f].pop()
    const c = f + h0 - h(s)
    if best[s] < c skip
    if h(s) == 0 ret (ds(robots).sum(), c)
    D.each(fn (d) {
      const n = s.map(fn (p) -> move(p, d))
      if n in best and best[n] <= c + 1 ret
      best[n] = c + 1
      const k = c + 1 + h(n) - h0
      while B.len <= k B.push([])
      B[k].push(n)
    })
  }
}

const R = regions.map(solve)
print "Part 1: " + R.map(fn (x) -> x[0]).fold(1, fn (a, b) -> a * b) // 34741923840
print "Part 2: " + R.map(fn (x) -> x[1]).fold(1, fn (a, b) -> a * b) // 801472512
