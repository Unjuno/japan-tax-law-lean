# Unit review — 沖縄復帰特別措置省令 art.15 (経験年数加算の45%適格ゲート)

Law `347M50000040044`, revision `347M50000040044_19740711_349M50000040044`,
enforcement 1974-07-11, Article 15,
source path `LawBody[2]/MainProvision/MainProvision[3]/Article:15/Article#15/Paragraph#2/ParagraphSentence/Sentence#1`.

原文: 「試験科目の成績である得点の合計数が総点数の百分の四十五以上である者」

| field | value |
|---|---|
| H | 経験年数加算を受けるための適格ゲート: 得点の合計数 >= 総点数 × 0.45, expressed as `45 * total <= 100 * score` (点, Nat). これは合格線ではない。 |
| T | pinned needle + kernel boundaries + axiom-free bridge `agreeAtLeast45Percent`. |
| D | PASS — 100/45, 200/90, 0/0 included; 100/44, 200/89 excluded. |
| C | 第十四条の60%合格基準・単科40%但書、第2項第2文の7月単位の端数処理、年数加算（1年につき総点数の1/200）、30年上限、試験手続全体は NOT MODELLED。歴史的施行版を固定; 他日付は対象外。 |
| U | Whole points only; 45% reduced to 9/20 in the independent spec. `total=0,score=0` is vacuously true (degenerate: 総点数は満点の合計). |

Model: `JapanTaxLaw/ExamScoreThreshold45{,Spec,Tests}.lean`. Human legal review `LEGAL_REVIEW_PENDING`.
