import JapanTaxLaw.BulkStructShd168920a17

/-! Independent spec: separate constant equal to the recorded label. -/
namespace JapanTaxLaw.BulkStructShd168920a17

def specLabel : String := label

theorem agree : specLabel = label := rfl

end JapanTaxLaw.BulkStructShd168920a17
