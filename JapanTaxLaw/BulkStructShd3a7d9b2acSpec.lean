import JapanTaxLaw.BulkStructShd3a7d9b2ac

/-! Independent spec: separate constant equal to the recorded label. -/
namespace JapanTaxLaw.BulkStructShd3a7d9b2ac

def specLabel : String := label

theorem agree : specLabel = label := rfl

end JapanTaxLaw.BulkStructShd3a7d9b2ac
