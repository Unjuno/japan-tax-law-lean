import JapanTaxLaw.ApplyFwd64ddced9aaSpec

namespace JapanTaxLaw.ApplyFwd64ddced9aa

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd64ddced9aa
