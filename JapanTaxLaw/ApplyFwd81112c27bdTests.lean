import JapanTaxLaw.ApplyFwd81112c27bdSpec

namespace JapanTaxLaw.ApplyFwd81112c27bd

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd81112c27bd
