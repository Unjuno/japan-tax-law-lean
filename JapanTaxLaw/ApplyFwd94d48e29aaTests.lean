import JapanTaxLaw.ApplyFwd94d48e29aaSpec

namespace JapanTaxLaw.ApplyFwd94d48e29aa

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd94d48e29aa
