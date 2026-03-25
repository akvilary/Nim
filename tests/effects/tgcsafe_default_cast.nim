discard """
  output: "hello"
  cmd: "nim $target --threads:on $options $file"
"""

{.experimental: "gcSafeByDefault".}

var globalVar: string = "hello"

proc foo() =
  {.cast(gcsafe).}:
    echo globalVar

foo()
