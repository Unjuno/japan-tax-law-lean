# Unit slice — 租税特別措置法施行令 art. 40の23(1)

## Identification and source

- Exact normative unit: NORM|2cc2b71f6487afef706bd73f035592c54b770d10dd57e7cddbd9e5f4f51f8588.
- Current law revision: 332CO0000000043_20261101_507CO0000000127.
- Exact clause: 「当該建築物の敷地の面積が三千平方メートル以上であること。」
- Source path: LawBody[3]/MainProvision/MainProvision[4]/Article:40_23/Article#40_23/Paragraph#1/Item#1/ItemSentence/Sentence#1.
- Snapshot SHA-256: d0ad21a838fd3d2a3b107a001b91a31ee00c267dc776bcd608b0ef018cf5494d.
- The model input is measured in square metres. The threshold is 3,000, not 3,000,000.

## Model and validation

The bounded model represents areaSqM ≥ 3000 with exact rational square-metre inputs, so fractional areas are covered without rounding. Its independent specification uses the complementary form ¬ areaSqM < 3000; the kernel proves equivalence for all rational inputs. Tests cover 2,999, 2,999.99, 3,000, 3,000.01 and 3,001 square metres. An earlier model used 3,000,000 without defining a compatible area unit; that scale mismatch is corrected here.

The exact-source audit binds the current e-Gov snapshot, normative unit, source path, implementation, specification, boundary examples and review record. Other conditions for the broader tax treatment remain outside this model. LEGAL_REVIEW_PENDING; this machine review is not human legal advice.
