# NationalTaxAppealsBranchDeputyAppointmentDelegation — scoped unit

## Source
- Normative id: `NORM|35a13101d938c5a9c05255d24d04e44109960098179da222845b9be835da34e7`
- Law name: `国税不服審判所組織令`
- Law id: `345CO0000000050`
- Revision / enforcement version: `345CO0000000050_20010106_412CO0000000307`, enforcement date `2001-01-06`
- Article: `2`, `第二条`
- Source path: `LawBody[2]/MainProvision/MainProvision[1]/Article:2/Article#2/Paragraph#1/ParagraphSentence/Sentence`
- Raw snapshot: `data/raw/345CO0000000050_20010106_412CO0000000307.law.json`
- Raw SHA-256: `1084c2d40d7dd4535dfdd548819a261dfcf33d50952ab927b2b5db95345cc6da` (matches recorded `source_sha256` and recomputed bytes)
- Verbatim source: `国税不服審判所の支部（以下「支部」という。）のうち財務省令で定めるものに、次席国税審判官各一人を置き、国税審判官をもつてこれに充てる。`
- Pin: `data/TRANSCRIPTION_PINS/NationalTaxAppealsBranchDeputyAppointmentDelegation.json`; registry retained; umbrella retained.

## Independent reading / scope
- Norm kind: `DELEGATION`.
- Designated branches: `ordinanceDesignated : Bool`, caller-established `true` for branches in `財務省令で定めるもの`; which branches are designated and ordinance contents are not modelled.
- Effect: appoint `次席国税審判官` `各一人`; `deputyCount = 1`.
- Filling: `国税審判官をもつてこれに充てる`; `filledWithNationalTaxJudge=true`; no claim about individual judge eligibility facts.
- `appointedForDesignatedBranch o d f = o && d == 1 && f`.
- Independent `SpecCompliant o d f = o=true ∧ d=1 ∧ f=true`; `spec_agreement` is kernel proved, axiom-free.
- No monetary amount; `source_correspondence.py` numeral check has `amounts_in_source=[]`, `verbatim_located=true`, no missing numerals; its `D=FAIL` only reflects `bool(amounts)` requiring a `X円` amount, not a verbatim semantic failure. Transcription is separately `PASS`; no `SKIP`.
- Cross-law scope: no listed cross-law dependency in this unit; `財務省令` content is not incorporated; no claim about referenced ordinance articles. No appended table in article 2.
- Not `FULLY` from finite checks alone; scoped proof only; no whole-target §5 claim; `LEGAL_REVIEW_PENDING`; no human reviewer fabricated.

## Commands / evidence
- `lake build JapanTaxLaw.NationalTaxAppealsBranchDeputyAppointmentDelegationTests` success.
- `#print axioms ...` for all six theorems: `does not depend on any axioms`; no `sorry`, `admit`, `sorryAx`, `Classical.choice`, `propext`, `Quot.sound`.
- `scripts/ci/check_no_sorry.py`: `no forbidden placeholder proofs found in tracked Lean sources`.
- `scripts/ci/source_correspondence.py` H/T/D/C/U output retained; source-fidelity only, not legal correctness.
- `scripts/ci/transcription_audit.py`: `886/886 checks passed`.
- `scripts/ci/generate_umbrella.py` canonical `JapanTaxLaw.lean`; `generate_umbrella.py --check`.
- `scripts/ci/verify_queue_invariants.py`; `scripts/ci/run_python_gates.py`; `completion_gate.py`; full `ITER N CHANGED 0` before scoped PR.
