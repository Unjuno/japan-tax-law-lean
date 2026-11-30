import JapanTaxLaw.ApplyFwd98237df3bdSpec

namespace JapanTaxLaw.ApplyFwd98237df3bd

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd98237df3bd
