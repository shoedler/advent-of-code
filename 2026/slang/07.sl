import File
import Math

const E = []
File.read(cwd() + "/input.txt").trim().split(File.newl).each(fn (line) {
  const [a, rhs] = line.split(" is ")
  if "at " in rhs {
    E.push([{a: 1}, rhs.split("at ")[1].split(",").map(Int)]) // a = (x,y)
  }
  else if "from" in rhs {
    const [c_raw, b] = rhs.split(" from ")
    E.push([{a: 1, b: -1}, c_raw.split(",").map(Int)]) // a - b = ofs
  }
  else if "between " in rhs {
    const [b, c] = rhs.split("between ")[1].split(" and ")
    E.push([{a: 2, b: -1, c: -1}, [0, 0]]) // 2a - b - c = 0
  }
  else
    throw line
})

fn axpy(r1, k1, c, r2, k2) {
  const r = {}
  r1.keys().each(fn (u) -> r[u] = r1[u])
  r2.keys().each(fn (u) -> r[u] = (u in r ? r[u] : 0) - c * r2[u])
  const out = {}
  r.keys().each(fn (u) -> Math.abs(r[u]) > 0.000001 and (out[u] = r[u]))
  ret [out, [k1[0] - c * k2[0], k1[1] - c * k2[1]]]
}

const P = {}
E.each(fn (e) {
  let r = e[0]
  let k = e[1]
  r.keys().each(fn (u) { // calc first known pivot
    if u in P {
      const t = axpy(r, k, r[u], P[u][0], P[u][1])
      r = t[0]
      k = t[1]
    }
  })
  if r.len == 0 ret
  const v = r.keys()[0]
  const n = axpy({}, [0, 0], -1 / r[v], r, k)
  P.keys().each(fn (w) -> v in P[w][0] and (P[w] = axpy(P[w][0], P[w][1], P[w][0][v], n[0], n[1])))
  P[v] = n
})

const at = fn (n) -> P[n][1].map(Math.round).join(",")

print "Part 1: " + at("SHOVEL") // 11165,19104
print "Part 2: " + at("X") // 11999,14259
