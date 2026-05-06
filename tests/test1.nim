
import std/unittest

import intflags

prepareIntFlagOr
declareIntFlag PyFlags:
  ## asd
  ## asddsa
  A
  B
declareIntFlag PyFlags2:
  ## asd
  ## asddsa
  A2 = 0x10
  B2 = 0x20
  B3 = (11|PyFlags2.B2)

test "base":
  let f: IntFlag[PyFlags] = PyFlags.A  | PyFlags.B
  check f & PyFlags.A


  type IF = IntFlag[PyFlags|PyFlags2]
  var f2: IF
  check not(f2 & PyFlags.B)


