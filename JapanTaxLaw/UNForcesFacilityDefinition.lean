/-!
# UNForcesFacilityDefinition — law 329AC0000000188 art.2 (CONDITION)

Sources (pinned):
  Law id: 329AC0000000188
  Revision: 329AC0000000188_20260401_508AC0000000002
  Raw snapshot: data/raw/329AC0000000188_20260401_508AC0000000002.law.json
  SHA-256 (raw bytes): 0b656810c359c5f15abac674f5dce950efb361000335fcc70ae8926b9ef71361
  Norm unit: NORM|3f2a8da12d2428d8dec042c728a5413875a75031575be7ec79a612459ef44325
  Source path: LawBody[1]/MainProvision/MainProvision[1]/Article:2/Article#2/Paragraph#1/Item#6/ItemSentence/Column#2/Sentence#1

原文逐語:
「派遣国の歳出外資金により国際連合の軍隊の使用する施設内に設置された諸機関のうち国際連合の軍隊が公認し、且つ、規制するもので、国際連合の軍隊の構成員及び軍属並びにこれらの者の家族（以下「国際連合の軍隊の構成員等」という。）の利用に供されるものをいう。」

Computation: 五つの要素（派遣国の歳出外資金による設置、国連軍使用施設内、国連軍の公認、国連軍の規制、構成員・軍属・家族の利用供用）をすべて満たすとき定義に該当する。
Scope: 「国際連合の軍隊」自体の定義・範囲は NOT MODELLED（入力として受け取る）。法的レビューを提供しない。
-/

namespace JapanTaxLaw.UNForcesFacilityDefinition

/-- 定義の五要素。 -/
def qualifies (fundedBySending : Bool) (withinUNFacility : Bool)
              (approved : Bool) (regulated : Bool) (forMembers : Bool) : Bool :=
  fundedBySending && withinUNFacility && approved && regulated && forMembers

def satisfiedCount (fundedBySending : Bool) (withinUNFacility : Bool)
                    (approved : Bool) (regulated : Bool) (forMembers : Bool) : Nat :=
  (if fundedBySending then 1 else 0) + (if withinUNFacility then 1 else 0) +
  (if approved then 1 else 0) + (if regulated then 1 else 0) +
  (if forMembers then 1 else 0)

def requiredCount : Nat := 5

/-- 五要素を 5-bit マスクで表した成立要素数（数値境界テスト用）。 -/
def satisfiedMask (mask : Nat) : Nat :=
  (mask / 1) % 2 + (mask / 2) % 2 + (mask / 4) % 2 + (mask / 8) % 2 + (mask / 16) % 2

end JapanTaxLaw.UNForcesFacilityDefinition
