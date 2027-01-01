# FixedAssetEvalEnforcementDate — fixed asset allocation rule commencement date

- Normative unit: `NORM|326eed3a35ff272430758de7582b4c110b786b747f128ecd3a425dfaef5a67d9`
- Law: `328M50000002091`, 地方税法第三百八十九条第一項の規定により道府県知事又は総務大臣が決定する固定資産の価格の配分に関する規則
- Current enforced revision: `328M50000002091_20240425_506M60000008045`
- Raw snapshot SHA-256: `01477ef593202dc3de1eca0b9470bfb914fc9091da6e95bb0b41a3da9fe3cde5`
- Exact source path: `LawBody[18]/SupplProvision/SupplProvision[1]/Article:1/Article#1/Paragraph#1/ParagraphSentence/Sentence#1`
- Exact source text: 「この省令は、昭和五十七年四月一日から施行する。」
- Status: CI kernel attestation is pending for the updated independent spec and tests. Human legal review remains `LEGAL_REVIEW_PENDING`.

The implementation converts Shōwa 57 to 1982 and represents the stated date as `(1982, 4, 1)`. `inForce` compares a `YYYYMMDD` natural-number key with that date. The independent spec expresses the same boundary through year/month/day ordering. Tests check the day before, the boundary date, the following day, and dates on either side of the boundary year.

The model assumes caller-supplied valid calendar dates. Calendar validation, the legal effect of later amendments, and any transitional application rules are outside this slice. The separately queued `ArticleCaption` text `（施行期日）` is **NOT MODELLED** as an additional operative rule by this model.
