discard """
  output: "hello"
  cmd: "nim $target --threads:on $options $file"
"""

{.experimental: "gcSafeByDefault".}

import asyncdispatch

var globalVar: string = "hello"

proc foo() {.async, gcunsafe.} =
  echo globalVar

waitFor foo()
