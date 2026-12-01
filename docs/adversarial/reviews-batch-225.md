# Adversarial review — batch 225

Mechanical (not human) re-extraction and cross-check of
QuotaApplicationCopyCountTwo against the pinned source. Reproducible from
committed bytes; NOT a human legal review. No approval field recorded; legal
review stays LEGAL_REVIEW_PENDING.

### QuotaApplicationCopyCountTwo.lean — 酒類用粗留アルコール等の関税割当制度に関する省令 第一条 第一項

BY-DESIGN / 照合 (CI attestation + evidence wiring follow in separate commits).

- 一次資料: 酒類用粗留アルコール等の関税割当制度に関する省令
  (law 347M50000040023), revision 347M50000040023_20010106_412M50000040069.
- Source: data/raw/347M50000040023_20010106_412M50000040069.law.json.
- 独立再抽出: walked `law_full_text` to the MAIN Article `Num=1`,
  `Paragraph#1`; scoped article 96 chars equal to the unit text; needle occurs
  once in the scoped article and once in the whole law. Sibling articles 2–6
  lack the needle; competing copy counts (一通/三通/四通) are absent.
- 数値: 「二」 = 2 (`int_to_kanji(2)=='二'`, `kanji_variants(2)=={'二'}`,
  `matched_spellings({2}, text)=={'2':['二']}`);
  `source_literals_verified` True, `clause_correspondence` True. The article/year/
  form numbers (三十六年, 百五十三号, 第二条第一項, 様式第一) are references, not the
  statutory numeric rule.
- 計算: `copiesRequired = 2`; kernel-decided 1≠2, 2=2, 3≠2. Distinct constant
  instance from the already-evidenced 一通 module for a different law.
- 独立仕様: specCopies independent; agreeCopies uses `rfl`.
- 判定 (H/T/D/C/U): H（関税割当申請書の提出部数は二通）, T（2, 二, bytes pinned）,
  D（rfl / decide）, C（scoped needle 一意、sibling negative、1/2/3 境界、spec 独立性）,
  U（別記様式第一、政令及びその 2(1)、提出期限・手数料・税率・免除、他法・法的効果は
  非介入）。
- 本レビューは機械的であり、人間による法解釈・目視確認ではない
  (legal review remains LEGAL_REVIEW_PENDING)。
