import JapanTaxLaw.ApplyFwd0cf5c0edefSpec

namespace JapanTaxLaw.ApplyFwd0cf5c0edef

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd0cf5c0edef
