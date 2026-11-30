import JapanTaxLaw.ApplyFwd2bec22baebSpec

namespace JapanTaxLaw.ApplyFwd2bec22baeb

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd2bec22baeb
