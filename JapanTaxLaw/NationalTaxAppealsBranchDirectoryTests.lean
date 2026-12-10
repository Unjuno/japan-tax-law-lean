import JapanTaxLaw.NationalTaxAppealsBranchDirectory
import JapanTaxLaw.NationalTaxAppealsBranchDirectorySpec

/- Kernel-decided boundary checks; no finite check is presented as legal correctness. -/

namespace JapanTaxLaw.NationalTaxAppealsBranchDirectory

example : directoryIsAppendedTable [] [] = true := by decide
example : directoryIsAppendedTable [] ["x"] = false := by decide
example : directoryIsAppendedTable ["x"] [] = false := by decide

example : directoryEntries.length = 12 := by decide
example : directoryEntries.map (fun x => (x.name, x.location, x.jurisdiction)) =
    specDirectoryEntries.map (fun x => (x.name, x.location, x.jurisdiction)) := agreeDirectoryEntries
example : directoryEntries[0]! = ⟨"札幌国税不服審判所", "札幌市", "北海道"⟩ := by decide
example : directoryEntries[11]! = ⟨"国税不服審判所沖縄事務所", "那覇市", "沖縄県"⟩ := by decide
example : directoryIsAppendedTable ["x"] ["x"] = true := by decide
example : directoryIsAppendedTable ["x"] ["y"] = false := by decide
example : directoryIsAppendedTable ["x", "y"] ["x"] = false := by decide
example : directoryIsAppendedTable ["x"] ["x", "y"] = false := by decide
example : appendedTableSource = "別表" := appendedTableSource_value
example : directoryIsAppendedTable [] [] = specDirectoryIsAppendedTable [] [] := agreeDirectoryIsAppendedTable [] []
example : appendedTableSource = specAppendedTableSource := agreeAppendedTableSource
example (directory appendedTable : List String) :
    directoryIsAppendedTable directory appendedTable = specDirectoryIsAppendedTable directory appendedTable :=
  agreeDirectoryIsAppendedTable directory appendedTable

end JapanTaxLaw.NationalTaxAppealsBranchDirectory
