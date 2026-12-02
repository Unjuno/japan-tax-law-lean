# Adversarial review — batch 223

Mechanical (not human) re-extraction and cross-check of
ZincWireCertificateIssuanceDeadline15 against the pinned source. Reproducible
from committed bytes; NOT a human legal review. No approval field recorded;
legal review stays LEGAL_REVIEW_PENDING.

### ZincWireCertificateIssuanceDeadline15.lean — 溶融亜鉛めっき鉄線証明書発給省令 第二条 第四項

BY-DESIGN / 照合 (CI attestation + evidence wiring follow in separate commits).

- 一次資料: 溶融亜鉛めっき鉄線に対して課する不当廉売関税に関する政令
  第一条第一項第一号に規定する電気めっきによる工程を経て製造した亜鉛めっき
  鉄線である旨の証明書の発給に関する省令 (law 504M60000400091), revision
  504M60000400091_20221208_000000000000000.
- Source: data/raw/504M60000400091_20221208_000000000000000.law.json.
- 独立再抽出: walked `law_full_text` to the MAIN Article `Num=2`,
  `Paragraph#4`; scoped article 404 chars; needle occurs once, and only in the
  target paragraph among the article's decomposed cells (sibling paragraphs
  negative controls).
- 数値: 「十五」 = 15 (`matched_spellings({15}, text) == {'15':['十五']}`);
  `clause_correspondence` True. 十五日 occurs exactly once in the scoped article.
- 計算: `within15 a i = a <= i && i - a <= 15`. Kernel-decided: (0,0) true,
  (0,15) true, (0,16) false, (10,25) true, (10,26) false, (10,9) false
  (pre-acceptance guard against Nat saturation).
- Caveat recorded: this clause text is shared with two other 省令 (one already
  formalized as `CertificateIssueWithinFifteenDaysFromAcceptance`). This is a
  distinct law/revision/cell pin; no global novelty claim.
- 独立仕様: specLimit/specWithin independent; agree* use `rw`/`rfl`.
- 判定 (H/T/D/C/U): H（申請受理日から十五日以内の証明書交付）, T（15, 十五,
  bytes pinned）, D（rfl / decide）, C（scoped needle 一意、sibling paragraph
  negative、上限境界、受理前ガード、spec 独立性）, U（申請手続、受理行為、2〜3項
  の却下・通知、電気めっき認定、他条・法的効果は非介入）。
- 本レビューは機械的であり、人間による法解釈・目視確認ではない
  (legal review remains LEGAL_REVIEW_PENDING)。
