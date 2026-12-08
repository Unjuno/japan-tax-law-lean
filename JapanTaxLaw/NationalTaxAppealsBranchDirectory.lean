import JapanTaxLaw.TaxFinance

/-
# NationalTaxAppealsBranchDirectory

NORM|a11280c637a5ae6f1fc4d92f686be23e45f97cdb3ab9664aca6828809dedc5a3
国税不服審判所組織規則 `345M50000040017`, revision `345M50000040017_20260710_508M60000040048`, article 1.
Raw snapshot `data/raw/345M50000040017_20260710_508M60000040048.law.json`, SHA-256 `6b4d77c1f3a0d232fe64d6a171e0b30dcaac7edde25c0d910227f559c2a4b221`.
Source `LawBody[2]/MainProvision/MainProvision[0]/Article:1/Article#1/Paragraph#1/ParagraphSentence/Sentence#1`.

「国税不服審判所の支部（以下「支部」という。）の名称、位置及び管轄区域は、別表のとおりとする。」

Modeled condition: `directoryIsAppendedTable` iff `directory = appendedTable`.
The 12 body rows of the appended table (11 branches and a separate Okinawa
office row) are also encoded below. The header and title remain source metadata.
All 40 source cells, paths and text are pinned in
`data/NATIONAL_TAX_APPEALS_BRANCH_DIRECTORY_APPENDED_TABLE_CELLS.json`.
No legal correctness claim. No `sorry`, `admit`, `axiom`, `Classical.choice`, `propext`, or `Quot.sound`.
-/

namespace JapanTaxLaw.NationalTaxAppealsBranchDirectory

/-- Condition in article 1, with `name`, `location`, and `jurisdiction` left abstract. -/
def directoryIsAppendedTable (directory appendedTable : List String) : Bool :=
  directory == appendedTable

/-- The statutory appended table reference. -/
def appendedTableSource : String := "別表"

/-- One body row in the current appended directory table. `name` is preserved
    verbatim; in particular the Okinawa office row is not relabelled a branch. -/
structure DirectoryEntry where
  name : String
  location : String
  jurisdiction : String
  deriving DecidableEq, Repr, Inhabited

/-- Exact 12 body rows from the pinned current appended table. -/
def directoryEntries : List DirectoryEntry := [
  ⟨"札幌国税不服審判所", "札幌市", "北海道"⟩,
  ⟨"仙台国税不服審判所", "仙台市", "青森県　岩手県　宮城県　秋田県　山形県　福島県"⟩,
  ⟨"関東信越国税不服審判所", "さいたま市", "茨城県　栃木県　群馬県　埼玉県　新潟県　長野県"⟩,
  ⟨"東京国税不服審判所", "東京都", "千葉県　東京都　神奈川県　山梨県"⟩,
  ⟨"金沢国税不服審判所", "金沢市", "富山県　石川県　福井県"⟩,
  ⟨"名古屋国税不服審判所", "名古屋市", "岐阜県　静岡県　愛知県　三重県"⟩,
  ⟨"大阪国税不服審判所", "大阪市", "滋賀県　京都府　大阪府　兵庫県　奈良県　和歌山県"⟩,
  ⟨"広島国税不服審判所", "広島市", "鳥取県　島根県　岡山県　広島県　山口県"⟩,
  ⟨"高松国税不服審判所", "高松市", "徳島県　香川県　愛媛県　高知県"⟩,
  ⟨"福岡国税不服審判所", "福岡市", "福岡県　佐賀県　長崎県"⟩,
  ⟨"熊本国税不服審判所", "熊本市", "熊本県　大分県　宮崎県　鹿児島県"⟩,
  ⟨"国税不服審判所沖縄事務所", "那覇市", "沖縄県"⟩
]

theorem appendedTableSource_value : appendedTableSource = "別表" := by rfl
theorem appendedTable_empty : directoryIsAppendedTable [] [] = true := by decide
theorem appendedTable_one : directoryIsAppendedTable ["x"] ["x"] = true := by decide
theorem appendedTable_different : directoryIsAppendedTable [] ["x"] = false := by decide
theorem appendedTable_length_different : directoryIsAppendedTable ["x"] [] = false := by decide

end JapanTaxLaw.NationalTaxAppealsBranchDirectory
