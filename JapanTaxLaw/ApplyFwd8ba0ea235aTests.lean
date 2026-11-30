import JapanTaxLaw.ApplyFwd8ba0ea235aSpec

namespace JapanTaxLaw.ApplyFwd8ba0ea235a

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd8ba0ea235a
