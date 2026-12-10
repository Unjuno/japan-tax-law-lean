import JapanTaxLaw.TaxFinance

/-
# PetroleumGasRefundAmount — 石油ガス税法施行令 art.12(3)(1)（販売代金領収不能の計算額）

Pinned: law 341CO0000000005, revision 341CO0000000005_20250401_507CO0000000006,
raw snapshot in data/raw/, Article 12 §3 item 1.
Raw SHA-256: 54954b7dba3ddb778c336665b32b92ae59384386cc9ce22b6e3c756290b33fc3.
Normative unit: NORM|348aa5c1361226e3326d16cf2dba0b57889ed9e7195ff507130ac27e3d7ae659.
Source path: LawBody[2]/MainProvision/MainProvision[12]/Article:12/Article#12/Paragraph#3/Item#1/ItemSentence/Column#2/Sentence#1.

原文逐語: 「販売代金の領収をすることができなくなつた課税石油ガスの重量（石油ガス税を免除されるものの重量を除く。次号において同じ。）につき、当該課税石油ガスを石油ガスの充てん場から移出した日において適用された石油ガス税の税率により計算した金額（当該金額のうち、他の法律の規定により控除又は還付を受ける石油ガス税額に相当する金額を除く。同号において同じ。）」

Computation (unit 円; weight kg, rate 円/kg, credit 円 as caller-provided):
  refundAmount weight rate credit = weight * rate - credit.
The source's 「当該金額のうち」 limits the excluded credit to the gross amount;
the model therefore requires `credit ≤ weight * rate` as an input proof. It
does not define a statutory zero-floor for invalid over-credit inputs.

Scope: ONLY the multiply-then-deduct arithmetic. The approval procedure,
exempt-weight determination, tax-rate selection and the credit's legal basis
are NOT MODELLED. No `sorry`, `admit`, `axiom`, no `Classical.choice`.
-/
namespace JapanTaxLaw.PetroleumGasRefundAmount

def refundAmount (weight rate credit : Nat) (_creditWithinGross : credit ≤ weight * rate) : Nat :=
  weight * rate - credit

theorem neverExceedsGross (weight rate credit : Nat) (h : credit ≤ weight * rate) :
    refundAmount weight rate credit h ≤ weight * rate := by
  unfold refundAmount
  exact Nat.sub_le _ _

theorem zeroWhenCreditEqualsGross (weight rate credit : Nat) (h : credit = weight * rate) :
    refundAmount weight rate credit (by omega) = 0 := by
  unfold refundAmount
  omega

theorem monotoneInWeight (weight weight' rate credit : Nat)
    (h : weight ≤ weight') (creditWithinGross : credit ≤ weight * rate)
    (creditWithinLargerGross : credit ≤ weight' * rate) :
    refundAmount weight rate credit creditWithinGross ≤
      refundAmount weight' rate credit creditWithinLargerGross := by
  unfold refundAmount
  exact Nat.sub_le_sub_right (Nat.mul_le_mul_right rate h) credit

end JapanTaxLaw.PetroleumGasRefundAmount
