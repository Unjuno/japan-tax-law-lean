import JapanTaxLaw.ApplyFwd9eacd216bdSpec

namespace JapanTaxLaw.ApplyFwd9eacd216bd

example : appliesAfterComm true true = true := rfl
example : appliesAfterComm true false = false := rfl
example : appliesAfterComm false true = false := rfl
example : specAppliesAfter true true = appliesAfterComm true true := agree true true

end JapanTaxLaw.ApplyFwd9eacd216bd
