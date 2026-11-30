import JapanTaxLaw.ApplyFwd220f32b0caSpec

namespace JapanTaxLaw.ApplyFwd220f32b0ca

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd220f32b0ca
