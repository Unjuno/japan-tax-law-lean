# AntidumpingProducerDocumentDutyArt3P3

- Normative unit: `NORM|11e022c2618e1d4b13096ce2868694db3056fd99b0dfdfda59ba45f9a561d9d0`
- Law/revision: 炭素鋼製突合せ溶接式継手に対して課する不当廉売関税に関する政令 (`429CO0000000324`), `429CO0000000324_20180331_430CO0000000121`
- Provision: 第三条第三項
- Raw source SHA-256: `6c7bc7c349795ae73875b2f6b5cdf1eff0f9aba8aaa9aa650d8b2a63c7dcd3db`
- Raw path: `LawBody[2]/MainProvision/MainProvision[2]/Article:3/Article#3/Paragraph#3/ParagraphSentence/Sentence#1`

## H — Claim and scope

Given an input fact that the goods/import meet article 3(3)'s trigger, compliance in this slice requires submission of (a) the producer-created document proving production of the carbon-steel butt-weld fitting and (b) all additional documents caller-established as necessary for rate application.

## T — Source and checks

The pinned sentence imposes a submission duty on the importer in its described Korean-origin fitting / bonded-processing product category. The independent spec restates the implication as two required document classes. Exact-sentence transcription is registered in `transcription_audit.py` and the JSON pin. The generic `source_correspondence.py` locates the sentence but reports D=FAIL because it requires at least one yen amount; this non-monetary documentation-duty unit has none. That amount-only audit is recorded as not applicable, not as a pass.

## D — Result

Implementation and independent specification are equivalent for all boolean filing facts by case analysis. Examples cover outside-trigger, each missing document class, and complete submission.

## C — Alternatives considered

Article 3(3) does not enumerate which additional documents are necessary in every case. The model takes that assessed set as caller input. It does not decide necessity or infer goods classification.

## U — Limits / review

The model does not determine Article 1/2 product, origin, period, processing, classification or rate conditions; the caller supplies them through `triggerEstablished`. It also excludes Article 3(1), (2), and (4), customs filing procedures, and Article 2's rate table. Human legal review remains pending.
