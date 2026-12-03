import File

const prg = File.read(cwd() + "/input.txt").chars()
const tape = "roygbv".chars()
const rank = "rvbgyo".chars()

fn dist(cur, target) -> target > cur ? target - cur : target - cur + 6
fn solve(p) -> p.fold(0, fn(pos, c) -> pos + dist(pos % 6, tape.pos(c)))

print "Part 1: " + solve(prg) // 3960
print "Part 2: " + solve(prg.order(fn(a, b) -> rank.pos(a) - rank.pos(b))) // 6445
