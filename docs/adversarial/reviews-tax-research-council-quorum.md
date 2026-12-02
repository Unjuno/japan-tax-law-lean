# Adversarial review — 税制調査会組織規則 第七条第一項 / TaxResearchCouncilQuorum

### TaxResearchCouncilQuorum.lean

Norm unit: `NORM|4ac3abc57c3595aeb` (quorum slice).
Method: 独立再抽出 from the pinned bytes, 一次資料 照合, 判定 recorded in
H/T/D/C/U form. Technical review only, not a human legal determination.

## H — falsifiable hypotheses

1. 「三分の一以上」 is strict (> 1/3) rather than inclusive (≥ 1/3).
2. A zero-member council satisfies the quorum vacuously.
3. The implication direction is reversed (more attendees can lose quorum).
4. The spec merely restates the implementation (`specQuorum := quorumMet`).

## T — reproduction tests

1. `quorumIndicator 1 3 = 1` and `quorumIndicator 1 4 = 0`: inclusive boundary at exactly one third.
2. `notQuorumWhenZeroPresent 7`: zero members cannot form a quorum; `¬ quorumMet 0 0` is kernel-decided.
3. `quorumMonotone`: additional attendees preserve quorum.
4. `specQuorum` uses `present * 3 >= total` with its own positive guard; the implementation name occurs only in the universal bridge theorem `agreeQuorum`.

## D — decisions

1. REFUTED — 「以上」 is inclusive; `quorumMet 1 3` is kernel-decided true.
2. REFUTED — the explicit `0 < total` guard rejects the vacuous case.
3. REFUTED — monotonicity is a kernel-checked universal theorem.
4. REFUTED — the spec has its own formula; independence is checked by `generate_verification_evidence.independent_spec_ok`.

## C — competing interpretations

- Rounding of a non-integer one-third threshold is avoided by the exact integer inequality `3 * present >= total`; an alternative ceiling formulation would be equivalent over Nat.

## U — uncertainty

- Majority requirements, tie-breaking, composition and procedure are separate norms and are not modelled. Human legal review pending (`LEGAL_REVIEW_PENDING`).
