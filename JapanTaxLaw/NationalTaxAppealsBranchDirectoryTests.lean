import JapanTaxLaw.NationalTaxAppealsBranchDirectory
import JapanTaxLaw.NationalTaxAppealsBranchDirectorySpec

/- Kernel-decided boundary checks; no finite check is presented as legal correctness. -/

namespace JapanTaxLaw.NationalTaxAppealsBranchDirectory

example : directoryIsAppendedTable [] [] = true := by decide
example : directoryIsAppendedTable [] ["x"] = false := by decide
example : directoryIsAppendedTable ["x"] [] = false := by decide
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
