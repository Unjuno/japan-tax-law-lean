import JapanTaxLaw.ContentThLE098c2fad6cSpec

/-! Kernel-decided boundary tests. -/
namespace JapanTaxLaw.ContentThLE098c2fad6c

example : limit = 427500 := by decide
example : meets 0 = meets 0 := rfl
example : specMeets 427500 = meets 427500 := agree_spec_impl 427500
example : specMeets 427501 = meets 427501 := agree_spec_impl 427501
example : specMeets 0 = meets 0 := agree_spec_impl 0

end JapanTaxLaw.ContentThLE098c2fad6c
