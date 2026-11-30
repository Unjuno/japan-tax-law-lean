import JapanTaxLaw.ApplyFwd66045fa5aaSpec

namespace JapanTaxLaw.ApplyFwd66045fa5aa

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd66045fa5aa
