import JapanTaxLaw.ApplyFwd0d2264ad57Spec

namespace JapanTaxLaw.ApplyFwd0d2264ad57

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd0d2264ad57
