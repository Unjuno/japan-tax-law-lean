# Adversarial review — 関税等不服審査会令 第五条 / CustomsBoardIPSubcommittee

### CustomsBoardIPSubcommittee.lean

Norm unit: `NORM|2275122ead484dd730f7ac8f3d999a090a2f30986d9bde70050439c6e998f44c`
Method: 独立再抽出 from the pinned bytes (independent re-extraction), 一次資料
照合, with 判定 recorded in H/T/D/C/U form below. Technical review only, not a
human legal determination.

## H — falsifiable hypotheses

1. The statutory short name 「分科会」 denotes something other than 関税・知的財産分科会.
2. The article establishes more than one subcommittee.
3. The full name is mistranscribed (e.g. 関税・知的財産 split incorrectly).
4. The spec is circular — it reuses implementation constants.

## T — reproduction tests

1. `agree_short_name` and `agree_full_name` are universal kernel-checked equalities; `example : shortName = "分科会" := rfl`.
2. `indicator 0 = 1`, `indicator 1 = 0`, `indicator 2 = 0`: exactly one indexed establishment.
3. Verbatim pin needle occurs once in the whole pinned ordinance (`transcription_audit.py`).
4. Spec defines `specFullName` from four kanji components and `specIndex = 1 - 1`; no impl identifier in any `spec*` definition.

## D — decisions

1. REFUTED — 原文 explicitly says 「（以下「分科会」という。）」 directly after the full name.
2. REFUTED — the single establishment is indexed at 0; indices 1 and 2 are kernel-decided false.
3. REFUTED — pinned needle matches byte-for-byte and is verbatim-unique.
4. REFUTED — agreement is a theorem, not a definition.

## C — competing interpretations

- 「置く」 might be read as implying the subcommittee's internal organisation; that is a separate norm and is explicitly not modelled.

## U — uncertainty

- Composition, jurisdiction, quorum and procedure remain caller-established.
- Human legal review pending (`LEGAL_REVIEW_PENDING`). No reviewer or approval field fabricated.
