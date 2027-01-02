# Adversarial review — Customs temporary special act, Supplementary Article 1(1)

### CustomsLawTemporarySpecialActSupplementaryArt1PurposeDate.lean

This is a self-authored mechanical challenge review. It is not an independent
human legal review or legal approval.

独立再抽出による一次資料との照合記録。H/T/D/C/U を以下に個別記録する。
判定: 原文照合・有限入力分岐・実装仕様対応は機械検証対象、法的妥当性は人手レビュー待ち。

Target: `NORM|0b71447dd03ccf59012ce514e36d8e478db1f00a08cec142129933a898bc041c`
Modules: `CustomsLawTemporarySpecialActSupplementaryArt1PurposeDate{,Spec,Tests}.lean`

## H — 検証可能な仮説

1. 列挙された改正規定に限り、当該条項は「指定日」を施行日として割り当てる。
2. この単位は指定日の実日付や後続リストの内容を推定しない。
3. 入力会員性 Bool の true/false 両方で独立仕様と実装が一致する。

## T — 再現可能な照合

- 対象スナップショット: `data/raw/329AC0000000112_20250601_504AC0000000068.law.json`。
  SHA-256 `e9fdb7f3e8e12c43d255f747e2533f5374b31454e03efd513bfe1f4c12d35943`。
- 専用ソース監査は現行施行版、Source path、条文全文、ID と pin を照合する。
- `python scripts/ci/transcription_audit.py` は 990/990 で成功。
- CI run `53244823097` は成功。Lean build、公理検査、クリーン再ビルド2回、Python 全監査が成功。
- Tests は両 Bool 分岐を2種のトークンと空トークンで検査し、一般入力の一致定理も含む。

## D — 判定

原文対応、宣言された写像の仕様一致、有限 Bool 入力の例は PASS。
この判定は法解釈の承認でも、法律全体の完了判定でもない。

## C — 競合しうる読み

- 後続の「次に掲げる」列挙への所属判定は外部入力であり、本モデルは略記された項目を復元しない。
- `none` は「この文が日付を割り当てない」という当該文の局所出力で、他の規定による施行日の不存在を意味しない。
- 指定日の根拠となる政令の特定・解釈は本モデルの外にある。

## U — 未解決事項

- 人手の法的レビューは `LEGAL_REVIEW_PENDING`。レビュー者や承認記録は作成していない。
- 政令が決める実日付、後続列挙の法的範囲、他の経過措置との関係は未検証。

- **H** — For a provision established as one of the amendments listed after the sentence, the clause assigns commencement from the “指定日” defined by reference to Supplementary Article 1 of the Customs Act amendment law.
- **T** — The exact sentence, revision, raw snapshot digest, and structural location are checked by the dedicated source audit and transcription pin.
- **D** — The implementation and independent specification agree for both Boolean membership values and arbitrary date tokens; this proves only the declared mapping.
- **C** — Membership in the following list is an input. The raw snapshot contains “略” placeholders in some items, so this model does not claim the list is enumerated or exhaustive here.
- **U** — The date determined under the referenced Cabinet Order, interpretation of the amendment list, and all real commencement effects remain outside this model. `LEGAL_REVIEW_PENDING`.
