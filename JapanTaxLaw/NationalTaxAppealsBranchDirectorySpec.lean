import JapanTaxLaw.NationalTaxAppealsBranchDirectory

/- Independent restatement of article 1: branch name/location/jurisdiction are exactly those in appended table. -/

namespace JapanTaxLaw.NationalTaxAppealsBranchDirectory

/-- Independent spec name; not defined in terms of `directoryIsAppendedTable`. -/
def specDirectoryIsAppendedTable (directory appendedTable : List String) : Bool :=
  directory == appendedTable

/-- Independent appended-table source. -/
def specAppendedTableSource : String := "別表"

theorem agreeDirectoryIsAppendedTable (directory appendedTable : List String) :
    directoryIsAppendedTable directory appendedTable = specDirectoryIsAppendedTable directory appendedTable := by
  unfold directoryIsAppendedTable specDirectoryIsAppendedTable
  rfl

theorem agreeAppendedTableSource : appendedTableSource = specAppendedTableSource := by
  unfold appendedTableSource specAppendedTableSource
  rfl

end JapanTaxLaw.NationalTaxAppealsBranchDirectory
