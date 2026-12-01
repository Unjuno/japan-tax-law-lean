# Unit review — 証明書発給省令 第二条第四項（受理日から十五日以内）

Normative unit id: `NORM|b4e2b8e21314be77afac49475fad6065b8d4e9228cb3b42bddd2728be5b2dc5b`

Law: 420M60000400040, 省令 (Ministry of Finance Ordinance), revision
`420M60000400040_20240301_506M60000400008`, snapshot
`data/raw/420M60000400040_20240301_506M60000400008.law.json`, sha256
`a1d170cfdd126cd2a584dfdc95fecaf6a1ba76d76977206d56232b6ae04f3bdb`.

Verbatim source text: 「第一項の規定による証明書の交付は、同項の申請を経済産業大臣が受理した日から十五日以内にするものとする。」 (verbatim-unique in whole law).
Kind: **REFERENCE** — a 15-day deadline for certificate issuance, measured from METI's acceptance of the application.

## Source correspondence (independent of Lean)

| field | value |
|---|---|
| H | Issuance must occur within 15 days of the acceptance date; later issuance violates the provision. |
| T | Durable pin `data/TRANSCRIPTION_PINS/CertificateIssueDeadlineWithin15.json`: law 420M60000400040, 第二条, verbatim needle unique. Independent re-extraction recomputes SHA-256 from the raw snapshot. `spec_literals = {15}` verified against 原文 (十五 = 15). |
| D | PASS — needle unique; boundary tests at 14 / 15 / 16 days plus acceptance-day guard. |
| C | A reading allowing day 16 or issuance before acceptance is rejected by kernel-decided examples. |
| U | Transcription fidelity only; calendar conventions, 第一項 identity and other authority powers need human legal review (`LEGAL_REVIEW_PENDING`). |

## Model and proof scope

- Impl: `deadlineDays = 15`; `withinDeadline a d := decide (a <= d && d - a <= deadlineDays)`.
- Independent spec: own `specDeadlineDays = 15`; successor-shifted comparison formula, no impl identifier in the formula.
- Universal `agree_deadline` proved by definitional equality, kernel-checked axiom-free.
- Tests: 11 kernel-decided examples covering zero, small input, and all three threshold categories.

## Not modelled

第一項 identity, other powers of the authority, and calendar/month boundary conventions. Computable slice of one REFERENCE norm in the 省令 layer.

## Adversarial review

See `docs/adversarial/reviews-certificate-issue-deadline.md` (H/T/D/C/U).
No legal correctness claimed; human legal review pending.
