import JapanTaxLaw.TaxFinance

/-
# InheritanceTaxArt59SupplementaryReading — 相続税法 附則第五十九条第五項第二文（読替え）

Pinned source:
  Law id: 325AC0000000073
  Revision: 325AC0000000073_20260401_506AC0000000008
  Raw snapshot: data/raw/325AC0000000073_20260401_506AC0000000008.law.json
  sha256: c01bb9be910ce849c82e26f1dd5d262ddf5bb55a1bf042512451460f275043a7
  Normative unit id: NORM|04b6d44ade06008d19d4905278267d4f840442fb0ec58c7d670137fd3aa14ac7
  Source path: LawBody[76]/SupplProvision/SupplProvision[2]/Article:59/Article#59/
               Paragraph#5/ParagraphSentence/Sentence#2
  Statutory article: 附則 第五十九条 第五項 第二文 (READING / 読み替え)

原文逐語（pinned, 一字一句改変なし）:
  「この場合において、同項第一号中「の納期限までの期間の月数」とあるのは「の納期限までの期間」と、「金額（当該納期限前に納付があつた場合には、当該算出した金額から、当該納期限前に納付された税額を基礎とし、その納付の日の翌日から当該納期限までの期間の月数に応じ、利子税の割合を乗じて算出した金額（当該税額が二回以上に分割して納付された場合には、当該金額の合計額）を控除した金額）」とあるのは「金額」と、同項第二号中「の月数に応じ、利子税の割合を乗じて算出した金額（当該納期限前に納付があつた場合には、当該算出した金額から、当該納期限前に納付された税額を基礎とし、その納付の日又は前回の分納税額の納期限のいずれか遅い日の翌日からその回の分納税額の納期限までの期間の月数に応じ、利子税の割合を乗じて算出した金額（当該税額が二回以上に分割して納付された場合には、当該金額の合計額）を控除した金額）」とあるのは「に応じ、利子税の割合を乗じて算出した金額」とする。」

Variable contract:
  `Phrase` enumerates the three replaced phrases and their substituted forms,
  plus an `unrelated` constructor for text outside the substitution targets.
  Units/domains: phrases are opaque statutory text fragments (no numeric value
  is computed here); `substitutionCount` is a Nat count of target fragments
  (unit: 個). `List Phrase` models the text of 同項第一号 / 同項第二号.

Scope: ONLY the three reading substitutions of this sentence. The triggering
  condition 「この場合において」, the substantive rules of 同項, the amount
  arithmetic inside the replaced strings, and all other paragraphs are NOT
  MODELLED. This is a computable slice of one norm unit; it is not a claim that
  the whole article or the whole statute is verified.

No `sorry`, `admit`, `axiom` or `Classical.choice`.
-/

namespace JapanTaxLaw.InheritanceTaxArt59SupplementaryReading

/-- The original and substituted statutory phrases of this 読み替え. -/
inductive Phrase where
  | itemOnePeriodMonths   -- 第一号「の納期限までの期間の月数」
  | itemOnePeriod         -- 第一号「の納期限までの期間」
  | itemOneAmountNet      -- 第一号「金額（…控除した金額）」
  | itemOneAmount         -- 第一号「金額」
  | itemTwoInterestMonths -- 第二号「の月数に応じ、利子税の割合を乗じて算出した金額（…）」
  | itemTwoInterest       -- 第二号「に応じ、利子税の割合を乗じて算出した金額」
  | unrelated             -- 他の文言（変更しない）
  deriving BEq, DecidableEq

/-- The reading rule: each original phrase is read as its substituted form.
    Substituted and unrelated phrases are unchanged (idempotent). -/
def readingSubstitution (p : Phrase) : Phrase :=
  match p with
  | Phrase.itemOnePeriodMonths => Phrase.itemOnePeriod
  | Phrase.itemOneAmountNet => Phrase.itemOneAmount
  | Phrase.itemTwoInterestMonths => Phrase.itemTwoInterest
  | other => other

/-- Apply the reading across a text (同項の文言). -/
def applyReading (text : List Phrase) : List Phrase :=
  text.map readingSubstitution

/-- Whether a phrase is one of the three substitution targets. Unit: Bool. -/
def isSubstitutionTarget (p : Phrase) : Bool :=
  match p with
  | Phrase.itemOnePeriodMonths => true
  | Phrase.itemOneAmountNet => true
  | Phrase.itemTwoInterestMonths => true
  | _ => false

/-- Number of original target phrases in a text. Unit: 個. -/
def substitutionCount (text : List Phrase) : Nat :=
  text.foldl (fun acc p => if isSubstitutionTarget p then acc + 1 else acc) 0

end JapanTaxLaw.InheritanceTaxArt59SupplementaryReading
