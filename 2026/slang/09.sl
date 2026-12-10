import File

const B = File.read(cwd() + "/input.txt").trim().split(File.newl).map(fn (line) -> line.split(""))

const S = {
  "7": (0, 0, 1, 1),
  "|": (1, 0, 1, 0),
  "F": (0, 1, 1, 0),
  "-": (0, 1, 0, 1),
  "L": (1, 1, 0, 0),
  "J": (1, 0, 0, 1),
}
const T = { "|": 2, "-": 3, "F": 5, "7": 7, "L": 11, "J": 13 }
const D = [(0, -1), (1, 0), (0, 1), (-1, 0)]

fn at(x, y) -> y >= 0 and y < B.len and x >= 0 and x < B[y].len ? B[y][x] : nil
fn shape(n) -> n != nil and n in S

fn opts(x, y) -> D.map(fn (d) -> at(x + d[0], y + d[1])).map(fn (n, i) -> n == nil or n == "#" ? 0 : n == "." ? nil : S[n][(i + 2) % 4])
fn fits(x, y, s) -> opts(x, y).every(fn (o, i) -> o == nil or o == S[s][i])

fn time() {
  let sum = 0
  for let y = 0; y < B.len; y++; {
    for let x = 0; x < B[y].len; x++; {
      if B[y][x] in T sum += T[B[y][x]] * (1 + y + 1000 * x)
    }
  }
  ret sum
}

let changed = true
while changed {
  changed = false
  for let y = 0; y < B.len; y++; {
    for let x = 0; x < B[y].len; x++; {
      if B[y][x] != "." skip
      const fs = S.keys().sift(fn (k) -> fits(x, y, k))
      if fs.len == 1 {
        B[y][x] = fs[0]
        changed = true
      }
    }
  }
}
print "Part 1: " + time() // 8023509727

fn walk(x, y, back) {
  while true {
    const i = [0, 1, 2, 3].first(fn (j) -> j != back and S[B[y][x]][j] == 1)
    if !shape(at(x + D[i][0], y + D[i][1])) ret (x, y)
    x += D[i][0]
    y += D[i][1]
    back = (i + 2) % 4
  }
}
fn closes(x, y, s) {
  const e = [0, 1, 2, 3].sift(fn (i) -> S[s][i] == 1 and shape(at(x + D[i][0], y + D[i][1])))
  ret e.len == 2 and walk(x + D[e[0]][0], y + D[e[0]][1], (e[0] + 2) % 4) == (x + D[e[1]][0], y + D[e[1]][1])
}

const Q = []
B.each(fn (row, y) -> row.each(fn (c, x) -> c == "." and Q.push((x, y))))
const O = S.keys()
let k = 0
let o = 0
while k < Q.len {
  const (x, y) = Q[k]
  while o < O.len and !(fits(x, y, O[o]) and (k == Q.len - 1 or !closes(x, y, O[o]))) o++
  if o < O.len {
    B[y][x] = O[o]
    k++
    o = 0
  } else {
    k--
    const (px, py) = Q[k]
    o = O.pos(B[py][px]) + 1
    B[py][px] = "."
  }
}
print "Part 2: " + time() // 8776825166
