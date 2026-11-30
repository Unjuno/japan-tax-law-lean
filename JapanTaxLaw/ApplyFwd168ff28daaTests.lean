import JapanTaxLaw.ApplyFwd168ff28daaSpec

namespace JapanTaxLaw.ApplyFwd168ff28daa

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd168ff28daa
