### NationalTaxFundsYearEndResidual.lean

H/T/D/C/U adversarial review record (self-review; not independent human legal review):

- 独立再抽出・一次資料照合: pinned raw JSON の Article 139(2) を implementation/spec から独立に読み取り、法令ID・現行版・SHA-256・文言を照合した。レビュー作成者は実装者と同じCodexであり、独立した人間の審査ではない。
- **H** — `NORM|209041f44c26ba298c4465c5469e187c8b9ea97e74db72fa147f6f8c76eb4a82` の受入総額と支払総額の差を払い出し、翌年度の各勘定の受入れとして整理する規則。
- **T** — `329M50000040039_20260924_508M60000040059` の pinned raw JSON、Article 139 paragraph 2、SHA-256 `b781497137bc1b026f06a18fc973d3cc6e48e315dc432d99dd84f1f1b08058df` を照合。
- **D** — queue は該当文を一意な paragraph-sentence unit として再構成し、pin の source path と一致。
- **C** — 実装は各勘定に同じ signed residual 関数を適用する抽象化。二勘定の総額をまとめて差し引く読み、負の差額の処理、配賦はモデルで決めていない。
- **U** — 勘定別/合算の読みと負差額の会計処理は条文のこの文だけでは確定しない。人間の法律レビューは `LEGAL_REVIEW_PENDING`。

This is a self-review and is not an independent human review or legal approval.
