discard """
  errormsg: "'bar' is not GC-safe as it accesses 'globalVar'"
  cmd: "nim $target --threads:on $options $file"
"""

{.experimental: "gcSafeByDefault".}

var globalVar: string = "hello"

proc foo() =
  echo "safe"

proc bar() =
  echo globalVar
