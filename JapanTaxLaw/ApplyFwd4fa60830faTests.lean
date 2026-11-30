import JapanTaxLaw.ApplyFwd4fa60830faSpec

namespace JapanTaxLaw.ApplyFwd4fa60830fa

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd4fa60830fa
