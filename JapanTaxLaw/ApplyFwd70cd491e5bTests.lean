import JapanTaxLaw.ApplyFwd70cd491e5bSpec

namespace JapanTaxLaw.ApplyFwd70cd491e5b

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd70cd491e5b
