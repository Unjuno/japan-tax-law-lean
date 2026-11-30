import JapanTaxLaw.ApplyFwdeb74324fd9Spec

namespace JapanTaxLaw.ApplyFwdeb74324fd9

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwdeb74324fd9
