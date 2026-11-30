import JapanTaxLaw.ApplyFwd6c104b51cbSpec

namespace JapanTaxLaw.ApplyFwd6c104b51cb

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd6c104b51cb
