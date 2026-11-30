import JapanTaxLaw.ApplyFwd8ca20e62adSpec

namespace JapanTaxLaw.ApplyFwd8ca20e62ad

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd8ca20e62ad
