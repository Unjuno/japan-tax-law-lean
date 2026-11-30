import JapanTaxLaw.ApplyFwd0eda6eca3eSpec

namespace JapanTaxLaw.ApplyFwd0eda6eca3e

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd0eda6eca3e
