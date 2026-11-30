import JapanTaxLaw.ApplyFwd46a7dead36Spec

namespace JapanTaxLaw.ApplyFwd46a7dead36

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd46a7dead36
