# Local Lean build attestation — 2026-12-28

Environment: `/workspace/japan-tax-law-lean`, Lean `v4.35.0`.

Command: `$HOME/.elan/bin/lake build JapanTaxLaw.DiscountBondRefundResidualTests`

Result: success (5 build jobs). This is a local verification record, not a remote committed-blob CI attestation. Human legal review remains pending.

## TouristTaxTaxablePassengers exact-unit mapping

Command: `$HOME/.elan/bin/lake build JapanTaxLaw.TouristTaxTaxablePassengersTests`

Result: success (5 build jobs). This verifies the existing module mapped to the newly pinned exact queue unit; it is a local build, not a remote committed-blob CI attestation.

## WeldedJointDocumentSubmission

Command: `$HOME/.elan/bin/lake build JapanTaxLaw.WeldedJointDocumentSubmissionTests`

Result: success (5 build jobs). Local kernel check only; human legal review and remote committed-blob CI attestation remain pending.
