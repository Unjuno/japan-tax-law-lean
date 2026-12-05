import JapanTaxLaw.TaxFinance

/-
# NationalTaxAppealsBranchDirectory

NORM|a11280c637a5ae6f1fc4d92f686be23e45f97cdb3ab9664aca6828809dedc5a3
国税不服審判所組織規則 `345M50000040017`, revision `345M50000040017_20260710_508M60000040048`, article 1.
Raw snapshot `data/raw/345M50000040017_20260710_508M60000040048.law.json`, SHA-256 `6b4d77c1f3a0d232fe64d6a171e0b30dcaac7edde25c0d910227f559c2a4b221`.
Source `LawBody[2]/MainProvision/MainProvision[0]/Article:1/Article#1/Paragraph#1/ParagraphSentence/Sentence#1`.

「国税不服審判所の支部（以下「支部」という。）の名称、位置及び管轄区域は、別表のとおりとする。」

Modeled condition: `directoryIsAppendedTable` iff `directory = appendedTable`.
Appended-table transcription retained separately in `data/NATIONAL_TAX_APPEALS_BRANCH_DIRECTORY_APPENDED_TABLE_CELLS.json`.
No legal correctness claim. No `sorry`, `admit`, `axiom`, `Classical.choice`, `propext`, or `Quot.sound`.
-/

namespace JapanTaxLaw.NationalTaxAppealsBranchDirectory

/-- Condition in article 1, with `name`, `location`, and `jurisdiction` left abstract. -/
def directoryIsAppendedTable (directory appendedTable : List String) : Bool :=
  directory == appendedTable

/-- The statutory appended table reference. -/
def appendedTableSource : String := "別表"

theorem appendedTableSource_value : appendedTableSource = "別表" := by rfl
theorem appendedTable_empty : directoryIsAppendedTable [] [] = true := by decide
theorem appendedTable_one : directoryIsAppendedTable ["x"] ["x"] = true := by decide
theorem appendedTable_different : directoryIsAppendedTable [] ["x"] = false := by decide
theorem appendedTable_length_different : directoryIsAppendedTable ["x"] [] = false := by decide

end JapanTaxLaw.NationalTaxAppealsBranchDirectory
