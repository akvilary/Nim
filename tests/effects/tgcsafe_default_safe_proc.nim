discard """
  output: "hello"
  cmd: "nim $target --threads:on $options $file"
"""

{.experimental: "gcSafeByDefault".}

proc foo() =
  echo "hello"

foo()
