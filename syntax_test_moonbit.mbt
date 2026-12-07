// SYNTAX TEST "Packages/MoonBit/MoonBit.sublime-syntax"

// foo
// ^^^ comment.line.double-slash

/* block /* nested */ comment */
// <- comment.block punctuation.definition.comment.begin
// ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ comment.block

///|
//<- comment.block.documentation punctuation.definition.comment
/// @alert deprecated "Use foo2 instead"
/// ^^^^^^ comment.block.documentation entity.other.attribute-name.documentation

   123; -0; 1777_000_000; 42UL; 100N
// ^^^ constant.numeric.integer.decimal
//          ^^^^^^^^^^^^ constant.numeric.integer.decimal
//                        ^^ constant.numeric.integer.decimal
//                          ^^ constant.numeric.suffix
//                              ^^^ constant.numeric.integer.decimal
//                                 ^ constant.numeric.suffix

   0o755; 0b1010; 0xFF
// ^^^^^ constant.numeric.integer.octal
//        ^^^^^^ constant.numeric.integer.binary
//                ^^^^ constant.numeric.integer.hexadecimal

   0x0_123.e4P-5; 0.5F
// ^^^^^^^^^^^^^ constant.numeric.float
//                ^^^^ constant.numeric.float
//                   ^ constant.numeric.suffix

   1..<=10; 0..<5; n>..0; m>=..0
//  ^^^^ keyword.operator.range
//           ^^^ keyword.operator.range
//                  ^^^ keyword.operator.range
//                         ^^^^ keyword.operator.range

  "Hello, \x00\" world"
//^^^^^^^^^^^^^^^^^^^^^ string.quoted.double
//^ punctuation.definition.string.begin
//        ^^^^^^ constant.character.escape
//                    ^ punctuation.definition.string.end

  "3 + 5 = \{3 + 5}"
//         ^^ punctuation.section.interpolation.begin
//             ^ keyword.operator
//                ^ punctuation.section.interpolation.end

  b'\x0b'; b"hi \{x}"; re"^abc\d+"; reb"foo"
//^^^^^^^ string.quoted.single
//  ^^^^ constant.character.escape
//         ^^^^^ string.unquoted
//              ^^ punctuation.section.interpolation.begin
//                 ^ punctuation.section.interpolation.end
//                  ^ string.unquoted
//                     ^^^^^^^^^^^ string.regexp
//                                  ^^^^^^^^ string.regexp

let str =
  #| Hello
//^^ punctuation.definition.string.begin
  #| ---
  $| \{lang}\n
//          ^^ constant.character.escape
  #| ---

    let a = true
//  ^^^ keyword.declaration.variable
//        ^ keyword.operator.assignment
//          ^^^^ constant.language.boolean.true

    let c = a && b, d = a || b, e = !a
//            ^^ keyword.operator
//                        ^^ keyword.operator
//                                  ^ keyword.operator

    let initial = if size < 1 { 1 } else { size }
//  ^^^ keyword.declaration.variable
//                ^^ keyword.control
//                        ^ keyword.operator
//                                  ^^^^ keyword.control

    guard index >= 0 && index < array.length() else { None }
//  ^^^^^ keyword.control
//              ^^ keyword.operator
//                 ^ constant.numeric.integer.decimal
//                                   ^ punctuation.accessor.dot
//                                    ^^^^^^ variable.function
//                                                    ^^^^ support.type.builtin

    guard! !array.is_empty()
//  ^^^^^^ keyword.control
//         ^ keyword.operator

    let mut i = 5
//      ^^^ storage.modifier
    while i > 0 {
//  ^^^^^ keyword.control
        i -= 1
//        ^^ keyword.operator.assignment
        println(i)
    } nobreak {
//    ^^^^^^^ keyword.control
        0
    }

  let sum = for i = 1, acc = 0; i <= 6; i = i + 1 {
//          ^^^ keyword.control
//                   ^ punctuation.separator
//                                    ^ punctuation.terminator
    if i % 2 == 0 {
//       ^ keyword.operator
      println("even: \{i}")
      continue i + 1, acc + i
//    ^^^^^^^^ keyword.control
    }
  } else {
    acc
  }

    pub fn hello() -> String {
//  ^^^ storage.modifier
//      ^^ keyword.declaration.function
//         ^^^^^ entity.name.function
//                 ^^ storage.type.function.arrow
//                    ^^^^^^ support.type.builtin
      "Hello, world!"
//    ^ string.quoted.double punctuation.definition.string.begin
//    ^^^^^^^^^^^^^^^ string.quoted.double
//                  ^ punctuation.definition.string.end
    }

    pub fn[T : Eq] ArrayView::contains(self : ArrayView[T], value : T) -> Bool
//  ^^^ storage.modifier
//      ^^ keyword.declaration.function
//        ^ punctuation.definition.generic.begin
//         ^ variable.parameter.generic
//               ^ punctuation.definition.generic.end
//                 ^^^^^^^^^ support.type
//                          ^^ punctuation.accessor.double-colon
//                            ^^^^^^^^ entity.name.function
//                                     ^^^^ keyword.other
//                                          ^ punctuation.separator
//                                            ^^^^^^^^^ support.type.builtin
//                                                                     ^^ storage.type.function.arrow
//                                                                        ^^^^ support.type.builtin

    #derive(Eq, Hash, @debug.Debug)
//  ^ punctuation.definition.annotation
//   ^^^^^^ variable.annotation
//          ^^ support.type.builtin
//                    ^ punctuation.definition.variable
//                     ^^^^^ variable.other.constant
//                           ^^^^^ support.type.builtin
    pub(all) struct Point {
//  ^^^ storage.modifier
//      ^^^ keyword.other
//           ^^^^^^ keyword.declaration.struct
//                  ^^^^^ entity.name.struct
      x : Int32
//        ^^^^^ support.type.builtin
      y : Int32
    }

    enum Object {
//  ^^^^ keyword.declaration.enum
//       ^^^^^^ entity.name.enum
      Point(x~ : Double, y~ : Double)
//          ^ entity.name.label
//           ^ punctuation.definition.label
      Circle(x~ : Double, y~ : Double, radius~ : Double)
    }

    pub extenum Event {
//  ^^^ storage.modifier
//      ^^^^^^^ keyword.declaration.enum
//              ^^^^^ entity.name.enum
      Click(Int32)
    }

    suberror NotImplementedError
//  ^^^^^^^^ keyword.declaration.type
//           ^^^^^^^^^^^^^^^^^^^ entity.name.type

    pub using @buffer { type Buffer }
//  ^^^ storage.modifier
//      ^^^^^ keyword.import
//            ^ punctuation.definition.variable
//             ^^^^^^ variable.other.constant
//                      ^^^^ keyword.declaration.type

    pub extend Reverse with Compare::{compare}
//  ^^^ storage.modifier
//      ^^^^^^ keyword.declaration.impl
//                     ^^^^ keyword.declaration.impl
//                          ^^^^^^^ support.type
//                                 ^^ punctuation.accessor.double-colon

test {
  div(1, 2) |> ignore
//          ^^ keyword.operator
  foo <| bar
//    ^^ keyword.operator
  logger <+ "hello"
//       ^^ keyword.operator
  if input =~ re"^abc" {
//         ^^ keyword.operator
//            ^^^^^^^^ string.regexp
    defer cleanup()
//  ^^^^^ keyword.control
    errdefer rollback()
//  ^^^^^^^^ keyword.control
  }
}

fn head_opt(list : @immut/list.T[Int32]) -> Option[Int32] {
//                  ^^^^^^^^^^ variable.other.constant
  match list {
    Nil => None
//  ^^^ storage.type
//         ^^^^ support.type.builtin
    Cons(head, tail) => Some(head)
//  ^^^^ storage.type
//                      ^^^^ support.type.builtin
  }
}

pub(open) trait Poly : Eq {
//        ^^^^^ keyword.declaration.trait
//              ^^^^ entity.name.trait
//                   ^ punctuation.separator
//                     ^^ support.type.builtin
  fn[X] f(Self, X) -> Unit
//^^ keyword.declaration.function
//  ^ punctuation.definition.generic.begin
//   ^ variable.parameter.generic
//    ^ punctuation.definition.generic.end
//      ^ entity.name.function
}

impl[A] Poly for Array[A] with fn[X] f(self, x : X) -> Unit {
//  ^ punctuation.definition.generic.begin
//   ^ variable.parameter.generic
//    ^ punctuation.definition.generic.end
//                        ^^^^ keyword.declaration.impl
//                             ^^ keyword.declaration.function
//                               ^ punctuation.definition.generic.begin
//                                ^ variable.parameter.generic
//                                 ^ punctuation.definition.generic.end
//                                   ^ entity.name.function
  ignore(self)
  ignore(x)
}

async fn suspend() -> Unit noraise + nocancel {
//^^^ keyword.other
//    ^^ keyword.declaration.function
//       ^^^^^^^ entity.name.function
//                         ^^^^^^^ keyword.control
//                                 ^ keyword.operator
//                                   ^^^^^^^^ keyword.control
  ()
}

pub fn[T] fail_msg(msg : String, loc~ : @builtin.SourceLoc = _) -> T raise Failure {
//                               ^^^ entity.name.label
//                                  ^ punctuation.definition.label
//                                                                   ^^^^^ keyword.control
//                                                                         ^^^^^^^ support.type.builtin
  raise Failure("FAILED: \{loc} \{msg}")
}

fn try_forms() -> Unit {
  let _ = try! f1()
//        ^^^^ keyword.control
  let _ = try? f2()
//        ^^^^ keyword.control
  try {
    f3()
  } catch {
    _ => ...
  }
}

   package "moonbitlang/core/array"
// ^^^^^^^ keyword.declaration

   #deprecated("Use new_fn instead")
// ^ punctuation.definition.annotation
//  ^^^^^^^^^^ variable.annotation
   #coverage.skip
// ^ punctuation.definition.annotation
//  ^^^^^^^^^^^^^ variable.annotation
   declare fn[T] dump(T, name? : String, loc~ : @builtin.SourceLoc = _) -> T
// ^^^^^^^ keyword.other
//         ^^ keyword.declaration.function
//           ^ punctuation.definition.generic.begin
//                   ^ punctuation.section.group.begin
//                       ^^^^ variable.parameter
//                                              ^ punctuation.definition.variable
