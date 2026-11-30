import Lake
open Lake DSL

package «BochnerMinlos» where
  leanOptions := #[
    ⟨`pp.unicode.fun, true⟩
  ]

-- or4nge19/kolmogorov_extension4, branch no-set-option-v4.34.1 (Lean v4.34.1, Mathlib d13f23b7;
-- pin-v4.34.1 with isProjectiveLimit_projectiveLimit re-proved without set_option).
require kolmogorov_extension4 from git
  "https://github.com/or4nge19/kolmogorov_extension4.git" @ "701ab3ecc82758b080fbe07d6c078bf5ebda43bd"

require mathlib from git
  "https://github.com/leanprover-community/mathlib4.git" @ "v4.34.1"

@[default_target]
lean_lib «Bochner» where

lean_lib «Minlos» where
  globs := #[.submodules `Minlos]

lean_lib «Test» where
  globs := #[.submodules `Test]
