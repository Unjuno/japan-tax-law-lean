# Adversarial review — 関税定率法 第一条第一項（目的）REFERENCE

### CustomsTariffArt1SubjectMatter.lean

一次資料を独立再抽出し、法令本文・条項位置・改正履歴を照合して判定した。
以下の H/T/D/C/U を本モジュールの限定されたモデルに対して記録する。

Review scope: exact sentence and computable vocabulary slice only. This is a
mechanical challenge review, not legal advice or human legal approval.

- **H** — the implementation's four labels correspond to the sentence's
  explicit topics in order: 税率, 課税標準, 減免, その他関税制度.
- **T** — the pinned source, raw snapshot hash, current enforced revision,
  normative id, and Article 1(1) sentence path are independently re-read by
  the exact-unit source audit and compared with the queue.
- **D** — PASS only if the raw text and queue span are byte-equal, the
  transcription needle occurs once in Article 1, and Lean's Boolean and
  propositional classifiers agree for every constructor.
- **C** — a dangerous overclaim would treat the four labels as exhaustive
  statutory subject matter or give 「その他」 a closed meaning. Neither is
  encoded; the fourth constructor is only a textual anchor.
- **U** — interpretation of 「その他関税制度」 and any substantive legal
  consequence are unresolved. `LEGAL_REVIEW_PENDING`.

No independent human legal review is claimed.
