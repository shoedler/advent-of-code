import File

const map = File.read(cwd() + "/input.txt").split(File.newl).map(fn(l) -> l.chars())
const at = fn(x, y) -> x >= 0 and map[y] and map[y][x] == "#"

let squares = 0
let rot_squares = 0

map.each(fn(row, y) -> row.each(fn(c, x) {
  if c != "#" ret
  for let y2 = y; y2 < map.len; y2++; {
    for let x2 = x + 1; x2 < map[y2].len; x2++; {
      const (dx, dy) = (x2 - x, y2 - y)
      if at(x2, y2) and at(x - dy, y + dx) and at(x2 - dy, y2 + dx) {
        rot_squares++
        if dy == 0 squares++
      }
    }
  }
}))

print "Part 1: " + squares // 312
print "Part 2: " + rot_squares // 1417
