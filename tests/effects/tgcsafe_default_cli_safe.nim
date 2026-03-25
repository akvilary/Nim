discard """
  output: "hello"
  cmd: "nim $target --experimental:gcSafeByDefault --threads:on $options $file"
"""

# Test that safe procs compile fine with CLI flag

proc foo() =
  echo "hello"

foo()
