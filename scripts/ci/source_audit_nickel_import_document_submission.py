#!/usr/bin/env python3
"""Exact-source/model audit for NickelImportDocumentSubmission Article 3(2)."""
import hashlib, json, sys
from pathlib import Path
HERE=Path(__file__).resolve().parent
REPO=HERE.parents[1]
sys.path.insert(0,str(HERE))
import task_queue as tq
import generate_verification_evidence as gve
LAW="508CO0000000224"
REV="508CO0000000224_20261031_508CO0000000340"
UID="NORM|0dd88ecea6b4e19dd85dd8b605964940759b99003e3f1d6947889914d13d9987"
RAW="data/raw/508CO0000000224_20261031_508CO0000000340.law.json"
SHA="c23e03d3191284dbaeedfd760ff88abacc5cffbe719a379d6ee49215558a0581"
PIN="data/TRANSCRIPTION_PINS/NickelImportDocumentSubmission.json"

def audit():
    inv=json.loads((REPO/'data/INVENTORY.json').read_text(encoding='utf-8'))
    laws=[x for x in inv['laws'] if x.get('law_id')==LAW]
    cur=laws[0].get('current_revision',{}) if len(laws)==1 else {}
    units=[x for x in tq.build_tasks({'laws':laws}) if x.get('normative_id')==UID]
    pin=json.loads((REPO/PIN).read_text(encoding='utf-8'))
    exact=pin.get('source_text','')
    impl=(REPO/'JapanTaxLaw/NickelImportDocumentSubmission.lean').read_text(encoding='utf-8')
    spec=(REPO/'JapanTaxLaw/NickelImportDocumentSubmissionSpec.lean').read_text(encoding='utf-8')
    tests=(REPO/'JapanTaxLaw/NickelImportDocumentSubmissionTests.lean').read_text(encoding='utf-8')
    review=(REPO/'docs/adversarial/reviews-nickel-import-document-submission.md').read_text(encoding='utf-8')
    trans=(REPO/'scripts/ci/transcription_audit.py').read_text(encoding='utf-8')
    scope=gve.checks_by_module().get('NickelImportDocumentSubmission',{})
    return [
      ('current law/revision match',len(laws)==1 and cur.get('law_revision_id')==REV and cur.get('current_revision_status')=='CurrentEnforced'),
      ('raw hash matches',hashlib.sha256((REPO/RAW).read_bytes()).hexdigest()==SHA),
      ('exact queue ID/path/text/classification match',len(units)==1 and units[0].get('source_path')==pin.get('source_path') and units[0].get('text')==exact and units[0].get('kind')=='EFFECT' and units[0].get('decomposed') is True),
      ('pin binds exact source unit',pin.get('normative_id')==UID and pin.get('revision')==REV and pin.get('source_sha256')==SHA and len(exact)==293),
      ('implementation separates duty trigger and document bundle',all(s in impl for s in ('submissionRequired','documentsComplete','producerProductionEvidence','otherRateApplicationDocuments'))),
      ('independent spec and universal bridges present',all(s in spec for s in ('specSubmissionRequired','specDocumentsComplete','agreeSubmissionRequired','agreeDocumentsComplete'))),
      ('tests cover intent, covered goods, each document class and bridges',all(s in tests for s in ('⟨false, true, false, false⟩','⟨true, false, false, false⟩','⟨true, true, true, false⟩','⟨true, true, false, true⟩','agreeDocumentsComplete'))),
      ('mechanical review preserves boundary and pending legal review',UID in review and all(f'**{x}**' in review for x in 'HTDCU') and 'LEGAL_REVIEW_PENDING' in review),
      ('review is module-specific and independently source-checked','### NickelImportDocumentSubmission.lean' in review and '独立再抽出' in review and '一次資料' in review and '照合' in review and 'H/T/D/C/U' in review),
      ('evidence generator restricts module to the pinned normative ID',scope.get('normative_id')==UID),
      ('exact source is registered for transcription audit','NickelImportDocumentSubmission exact queue unit' in trans and exact in trans),
    ]

if __name__=='__main__':
    checks=audit()
    for label,ok in checks: print(('PASS ' if ok else 'FAIL ')+label)
    raise SystemExit(0 if all(ok for _,ok in checks) else 1)
