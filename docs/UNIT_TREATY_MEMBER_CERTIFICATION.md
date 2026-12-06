# Unit review — Article 2, Paragraph 4, Sentence 1

Normative unit: `NORM|0c5bbb344cb4d605c413e96fc5521b0532958d99ae7cc3a70be1e4c45844fb23`

Source law `416M60000040025`, revision
`416M60000040025_20250401_507M60000040034`, current-enforced snapshot
`data/raw/416M60000040025_20250401_507M60000040034.law.json`, SHA-256
`ce66d8c6a16c9f26444f98cb3b69bc1057ceadbe353554dbaed311a8970077ae`.
The exact source path and unique verbatim sentence are recorded in
`data/TRANSCRIPTION_PINS/TreatyMemberJointCertification.json`.

## H/T/D/C/U review (implementation author; not independent)

- **H — Hypothesis:** a qualifying member who receives the prescribed notice
  from every other member may use one application containing both its own
  required matters and the matters notified by those other members.
- **T — Test:** recompute the normative ID from law ID, revision, article,
  paragraph, sentence coordinate and full source text; compare the verbatim
  sentence with the pinned current-enforced JSON; typecheck implementation,
  independent specification and boundary examples.
- **D — Determination:** the implementation separates eligibility to use the
  procedure from whether a submitted combined application contains both sets
  of matters. The independent proposition specification agrees by Lean proof.
- **C — Counterexamples:** without qualifying-member status or notice from all
  other members, the option is unavailable. A combined filing that omits either
  the applicant's own matters or notified matters does not satisfy this model.
- **U — Uncertainty:** the treaty-income categories, which persons qualify as
  members, completeness of notices, and the contents of items referenced in
  Article 2(3)–(5) are caller-established. The separate following sentence's
  deemed-filing effect is outside this unit. No human legal review is recorded.

## Scope and status

This is one sentence of a ministerial ordinance, not the whole Article 2, the
underlying tax-treaty entitlement, or the separate deemed-filing rule. Source
and technical review do not establish legal correctness. Independent challenge
and human legal review remain pending; `LEGAL_REVIEW_PENDING`.
