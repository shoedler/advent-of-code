import File

const counts = {}

File
  .read(cwd() + "/input.txt").ints()
  .map(Int)
  .each(fn (id) -> counts[id] = (counts[id] or 0) + 1)

const ranked = counts.entries().order(fn (a,b) -> b[1]-a[1])

print "Part 1: " + ranked[..3].fold(1, fn (a, c) -> a*c[0]) // 261880080
print "Part 2: " + ranked[-3..].fold(1, fn (a, c) -> a*c[0]) // 80366627
