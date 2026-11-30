import JapanTaxLaw.TransCont82f6c105bdSpec

namespace JapanTaxLaw.TransCont82f6c105bd

example : continuesUnderOldRule true true = true := rfl
example : continuesUnderOldRule true false = false := rfl
example : continuesUnderOldRule false true = false := rfl
example : specContinues true true = continuesUnderOldRule true true := agree true true

end JapanTaxLaw.TransCont82f6c105bd
