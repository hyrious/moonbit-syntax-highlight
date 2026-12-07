// Note: clone the core repository before run this file.

fn main {
  try {
    man()
  } catch {
    e => println(e)
  }
}

fn man() -> Unit raise {
  let content = @fs.read_file_to_string("../core/prelude/pkg.generated.mbti")
  let methods = Set::new()

  let mut skip_next_line = false
  for line in content.split("\n") {
    if skip_next_line {
      if line.has_prefix("#") {
        continue
      }
      skip_next_line = false
      continue
    }
    if line.contains("#deprecated") {
      skip_next_line = true
      continue
    }
    if line.contains("::") {
      continue
    }

    let mut start_offset = 0

    if line.has_prefix("pub fn ") {
      start_offset = 7
    } else if line.has_prefix("pub fn[") {
      guard line.find_by(fn(c) { c == ']' }) is Some(i) else { continue }
      start_offset = i + 2
    }

    if start_offset > 0 {
      let end_offset = str_scan(line, is_ident, start_offset~)
      let name = line.view(start_offset~, end_offset~).to_string()
      methods.add(name)
    }
  }

  for f in methods {
    let line = $|{ "trigger": "\{f}", "contents": "\{f}($1)", "annotation": "built-in", "kind": "function" },
    println(line)
  }
}

fn str_scan(s : StringView, f : (Char) -> Bool, start_offset~ : Int32 = 0) -> Int32 {
  guard s.view(start_offset~).find_by(fn(c) { !f(c) }) is Some(i) else {
    return -1
  }
  return i + start_offset
}

fn is_ident(x : Char) -> Bool {
  x is ('A'..<='Z' | 'a'..<='z' | '0'..<='9' | '_')
}
