import JapanTaxLaw.ApplyFwdc759a180c3Spec

namespace JapanTaxLaw.ApplyFwdc759a180c3

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwdc759a180c3
