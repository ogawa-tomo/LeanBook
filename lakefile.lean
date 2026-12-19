import Lake
open Lake DSL

package "Leanbook" where
  version := v!"0.1.0"

@[default_target]
lean_lib «Leanbook» where
  -- add library configuration options here
