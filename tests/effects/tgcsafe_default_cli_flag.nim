discard """
  errormsg: "'foo' is not GC-safe as it accesses 'globalVar'"
  cmd: "nim $target --experimental:gcSafeByDefault --threads:on $options $file"
"""

# Test that --experimental:gcSafeByDefault works as a CLI flag
# (stdlib is excluded from checking)

var globalVar: string = "hello"

proc foo() =
  echo globalVar
