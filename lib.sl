import Math

fn octal(n) {
  if n == 0 ret 0
  const sign = n < 0 ? "-" : ""
  let rest = Math.abs(n)
  let out = ""
  while rest > 0 {
    out = (rest % 8).to_str() + out
    rest = Math.floor(rest / 8)
  }
  ret Int(sign + out)
}
