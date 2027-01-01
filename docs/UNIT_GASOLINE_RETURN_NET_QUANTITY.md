# 揮発油税法施行令 第11条第4項第3号 — 記載数量の差引き

- Exact unit: `NORM|90a3e01acffef939617d08dce0f21a29d5c57eefb03f4ad37b275d17e3b3c42e`
- Law: `332CO0000000057`, current enforced revision `332CO0000000057_20250401_507CO0000000006`.
- Raw source: `data/raw/332CO0000000057_20250401_507CO0000000006.law.json`, SHA-256 `ff4e72f733da35adde7e9000c9adbe50f1b6cd269cda90c407e7663f92d4802e`.
- Exact source coordinate: `LawBody[2]/MainProvision/MainProvision[21]/Article:11/Article#11/Paragraph#4/Item#3/ItemSentence/Sentence#1`.

The modeled relation is item 1 quantity minus the item 2 quantity. Both are
caller-supplied inputs. Item 2's 1.35% derivation, event evidence, approval,
refund eligibility, and tax amount in items 4–5 are outside this slice. The
source does not provide an explicit rule for an item 2 value larger than item
1; `Nat` subtraction saturates at zero in that invalid/unestablished case. The
exact equality theorem therefore states the required bound explicitly.

Files: `JapanTaxLaw/GasolineReturnNetQuantity{,Spec,Tests}.lean`.
The exact source record and local Lean build are recorded in
`data/verification_evidence.json` and
`docs/LOCAL_BUILD_ATTESTATION_20261226.md`. The queue now marks this unit
`PROVED_SCOPE`; it does not mark the unit fully verified. The decomposer still
retains this sentence as an unresolved condition, and independent adversarial
review remains pending. Human legal review: `LEGAL_REVIEW_PENDING`.
