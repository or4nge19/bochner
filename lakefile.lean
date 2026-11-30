import Lake
open Lake DSL

package «BochnerMinlos» where
  leanOptions := #[
    ⟨`pp.unicode.fun, true⟩
  ]

-- or4nge19/kolmogorov_extension4, branch pin-v4.34.1 (Lean v4.34.1, Mathlib d13f23b7).
require kolmogorov_extension4 from git
  "https://github.com/or4nge19/kolmogorov_extension4.git" @ "71704338a967be504cc5262d0d494e18626167df"

require mathlib from git
  "https://github.com/leanprover-community/mathlib4.git" @ "v4.34.1"

@[default_target]
lean_lib «Bochner» where

lean_lib «Minlos» where
  globs := #[.submodules `Minlos]

lean_lib «Test» where
  globs := #[.submodules `Test]
