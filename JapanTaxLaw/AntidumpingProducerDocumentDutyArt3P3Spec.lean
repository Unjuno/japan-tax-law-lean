import JapanTaxLaw.AntidumpingProducerDocumentDutyArt3P3

/-!
Independent restatement of the compliance condition in 炭素鋼製突合せ溶接式継手
に対して課する不当廉売関税に関する政令 art. 3(3), normative unit
NORM|11e022c2618e1d4b13096ce2868694db3056fd99b0dfdfda59ba45f9a561d9d0.
Law/revision: 429CO0000000324 / 429CO0000000324_20180331_430CO0000000121.
Raw SHA-256: 6c7bc7c349795ae73875b2f6b5cdf1eff0f9aba8aaa9aa650d8b2a63c7dcd3db.
Source path: LawBody[2]/MainProvision/MainProvision[2]/Article:3/Article#3/Paragraph#3/ParagraphSentence/Sentence#1.
Pinned sentence (verbatim): 「大韓民国を原産地とする炭素鋼製突合せ溶接式継手又は保税工場若しくは総合保税地域において行われた大韓民国を原産地とする炭素鋼製突合せ溶接式継手を原料の一部とする製造による製品である外国貨物を輸入しようとする者は、当該炭素鋼製突合せ溶接式継手の生産者の作成した当該炭素鋼製突合せ溶接式継手の生産を証する書類その他税率の適用のために必要な書類を税関長に提出しなければならない。」
The trigger and the set of additionally necessary documents are caller-established.
-/
namespace JapanTaxLaw.AntidumpingProducerDocumentDutyArt3P3

/-- Direct implication form of the text: outside the trigger there is no duty in
this slice; inside it, each required document class must be submitted. -/
def specCompliant (f : FilingFacts) : Bool :=
  (!f.triggerEstablished || f.producerCreatedProductionProofSubmitted) &&
  (!f.triggerEstablished || f.allNecessaryRateDocumentsSubmitted)

theorem implementation_agrees_spec (f : FilingFacts) :
    compliant f = specCompliant f := by
  cases f with
  | mk trigger proof extra =>
    cases trigger <;> cases proof <;> cases extra <;> rfl

end JapanTaxLaw.AntidumpingProducerDocumentDutyArt3P3
