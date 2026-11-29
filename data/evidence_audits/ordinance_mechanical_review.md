# §2 mechanical review of the 9 acquired local tax ordinances

Date: 2026-11-30. Script: `goal208/review_ordinances.py` (read-only on repo).
This is MECHANICAL review only — not human legal review, not formalization,
not proof, and not a completeness claim.

## Verdict: SHA/position PASS 9/9; content extraction PASS 8/9

| Check | Result |
|---|---|
| Pinned SHA-256 == on-disk bytes | 9/9 |
| Tax-rate / 均等割 / 所得割 / 固定資産税 phrases found | 8/9 |
| 第1条 / 第26条 found | 1/9 (Sapporo only) |

The single extraction failure is `LOCAL-271004` 大阪市市税条例: its pinned
bytes do not yield the expected phrases under UTF-8 + HTML-tag stripping
(likely PDF/binary or a different encoding). It remains acquired and SHA-pinned
but NOT content-reviewed; no rate facts are claimed for it.

## H/T/D/C/U
- H = the acquired bytes are the ordinances named in the acquisition record.
- T = SHA-256 of on-disk bytes vs pin; UTF-8 decode, HTML-tag strip,
  whitespace-normalized substring search for statutory tax phrases.
- D = SHA 9/9 PASS; phrase extraction 8/9 PASS, 1 unresolved.
- C = HTML stripping can remove structured content; article-number detection is
  text-format dependent. No human legal review occurred.
- U = Osaka's content encoding is unresolved; the other 8 are mechanically
  reviewed but their legal meaning is not assessed.

Status: the 9 records is changed from `ACQUIRED_NOT_REVIEWED` to
`ACQUIRED_MECHANICALLY_REVIEWED`; human legal review remains pending as a
separate axis. The other 1,785 municipalities/prefectures remain NOT_ACQUIRED.
