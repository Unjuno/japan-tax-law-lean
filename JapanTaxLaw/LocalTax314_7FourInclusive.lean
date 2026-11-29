import JapanTaxLaw.TaxFinance

/-
# LocalTax314_7FourInclusive — pinned clause 「都道府県等が指定対象期間の初日前四年以内（当該都道府県等が指定を受けていた期間に限る。次号において「特定期間」という。）において前各号に掲げる基準のうち適合すべきこととされていたものに適合していなかつ」

Pinned: law 325AC0000000226 (地方税法), revision 325AC0000000226_20261101_508AC0000000002,
article Num 314_7, paragraph 2.
Raw: data/raw/325AC0000000226_20261101_508AC0000000002.law.json (SHA-256 3dd29e0078bf24e09c79436ce7b0f00fd2cfb5a5bbcb97bd4f4352971be68d53). Normative unit: NORM|2b19003d68a113ec3659d487bfc5a1e6bbecd2b46c81baa133be8239eae2bb45.
原文逐語: 「都道府県等が指定対象期間の初日前四年以内（当該都道府県等が指定を受けていた期間に限る。次号において「特定期間」という。）において前各号に掲げる基準のうち適合すべきこととされていたものに適合していなかつ」
Scope: ONLY the 四以内 INCLUSIVE ceiling on the statutory amount (at most 4) in 地方税法 art. 314_7(2). The other literals (incl. any 一年以下の拘禁刑 in the same clause), the 構成要件 and 他項他条項 are NOT MODELLED.
No sorry/admit/Classical.choice.
-/

namespace JapanTaxLaw.LocalTax314_7FourInclusive

open JapanTaxLaw.TaxFinance

/-- 「四以内」 — statutory threshold literal 4; INCLUSIVE boundary. -/
def inScope (amount : Nat) : Prop := amount <= 4

/-- Decidable Bool mirror for kernel boundary checks. -/
def inScopeBool (amount : Nat) : Bool := decide (amount <= 4)

end JapanTaxLaw.LocalTax314_7FourInclusive
