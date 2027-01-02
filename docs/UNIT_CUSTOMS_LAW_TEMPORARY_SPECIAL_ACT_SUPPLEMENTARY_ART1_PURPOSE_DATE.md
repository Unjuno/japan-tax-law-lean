# Customs temporary special act, Supplementary Article 1(1), designated date

## Pinned source

- Law: `329AC0000000112`, 日本国とアメリカ合衆国との間の相互防衛援助協定の実施に伴う関税法等の臨時特例に関する法律
- Enforced revision: `329AC0000000112_20250601_504AC0000000068` (2025-06-01)
- Normative unit: `NORM|0b71447dd03ccf59012ce514e36d8e478db1f00a08cec142129933a898bc041c`
- Location: `LawBody[9]/SupplProvision/SupplProvision[1]/Article:1/Article#1/Paragraph#1/ParagraphSentence/Sentence#2`
- Raw snapshot SHA-256: `e9fdb7f3e8e12c43d255f747e2533f5374b31454e03efd513bfe1f4c12d35943`
- Exact sentence is stored in `data/TRANSCRIPTION_PINS/CustomsLawTemporarySpecialActSupplementaryArt1PurposeDate.json`.

## Formalized slice

The clause assigns the referenced “指定日” to a provision when that provision is established as one of the amendments enumerated after the sentence. The model takes both membership and the externally supplied date token as inputs, and returns that token only for a listed provision.

The model does not enumerate the amendment provisions, determine the date set by the referenced Cabinet Order, decode any date token, or give a commencement date to provisions outside the clause. The source snapshot itself marks several following items as “略”; this unit does not claim to verify their contents.

## Verification and review boundary

- `CustomsLawTemporarySpecialActSupplementaryArt1PurposeDateSpec.lean` states an independent conditional specification.
- `...Tests.lean` checks both membership branches and checks correspondence for an arbitrary date token.
- The dedicated source audit checks the current enforced revision, exact source location, queue identity, transcription pin, and bounded model text.
- Legal interpretation of the referenced Cabinet Order and human legal review remain pending.
