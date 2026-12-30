# Local Lean build attestation — 2026-12-26

Environment: `/workspace/japan-tax-law-lean`, Lean `v4.35.0`.

Command: `$HOME/.elan/bin/lake build JapanTaxLaw.EarthquakeSpecialGrantFY8NetAmountTests`

Result: success (5 build jobs). This is a local verification record only; it is not a GitHub Actions or committed-blob attestation. Human legal review remains pending.

### 2026-12-30 — Covid renovation net-cost threshold

Command: `/home/agent/.elan/bin/lake build JapanTaxLaw.CovidRenovationNetCostThreshold1MTests`

Result: success (5 build jobs). The independent specification uses signed integer subtraction and the kernel proof establishes equivalence to the implementation's `Nat` threshold predicate for all natural cost/subsidy inputs. This local build is not a GitHub Actions or committed-blob attestation. Independent adversarial review and human legal review remain pending.

### 2026-12-30 — FY5 earthquake special grant row 49 residual

Command: `/home/agent/.elan/bin/lake build JapanTaxLaw.EarthquakeSpecialGrantFY5Row49NetAmountTests`

Result: success (5 build jobs). This is a local verification record only, not a GitHub Actions or committed-blob attestation. The model covers the single residual amount cell; row inputs and legal applicability remain external. Independent adversarial review and human legal review remain pending.

### 2026-12-30 — three coordinator formalization candidates

Command: `/home/agent/.elan/bin/lake build JapanTaxLaw.NickelImportDocumentSubmissionTests JapanTaxLaw.HotDipGalvanizedSteelScopeExceptionTests JapanTaxLaw.NickelNonColdRollingCertificateIssuanceTests`

Result: success (11 build jobs). Each source audit and its unit test passed. These are local results only, not GitHub Actions or committed-blob attestations. The module notes are mechanical reviews; independent adversarial and human legal review remain unrecorded.
