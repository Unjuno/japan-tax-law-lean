import JapanTaxLaw.ApplyFwd600747e0efSpec

namespace JapanTaxLaw.ApplyFwd600747e0ef

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd600747e0ef
