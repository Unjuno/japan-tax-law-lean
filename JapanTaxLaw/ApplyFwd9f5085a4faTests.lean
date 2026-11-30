import JapanTaxLaw.ApplyFwd9f5085a4faSpec

namespace JapanTaxLaw.ApplyFwd9f5085a4fa

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd9f5085a4fa
