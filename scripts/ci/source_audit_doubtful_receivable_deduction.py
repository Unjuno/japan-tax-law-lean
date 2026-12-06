#!/usr/bin/env python3
"""Exact current-source audit for Tax Accountants Regulation art.22-3(6)."""
from __future__ import annotations
import hashlib, json, re
from pathlib import Path
REPO = Path(__file__).resolve().parents[2]
LAW_ID = "326M50000040055"
REVISION = "326M50000040055_20260901_506M60000040025"
SNAPSHOT = Path(f"data/raw/{REVISION}.law.json")
EXPECTED_SHA256 = "79731FC38DA1BF120231F6FFD7053986C1F2F2FA0C7BF573E7F0BBDE09121354"
ARTICLE_TITLE = "第二十二条の三"
NEEDLE = "取立不能のおそれのある債権については、事業年度の末日においてその時に取り立てることができないと見込まれる額を控除しなければならない。"
UNIT = "NORM|c3dacd3db5c9f63fae773108a4cdda6eb8f5260a13360ced3417a28b7a17ed35"
def flat(node):
    if isinstance(node, str): return node
    if isinstance(node, dict): return "".join(flat(c) for c in node.get("children", []))
    if isinstance(node, list): return "".join(flat(c) for c in node)
    return ""
def norm(text): return re.sub(r"[\s\u3000]+", "", text or "")
def main():
    raw=(REPO/SNAPSHOT).read_bytes(); digest=hashlib.sha256(raw).hexdigest().upper()
    inv=json.loads((REPO/"data/INVENTORY.json").read_text(encoding="utf-8"))
    laws=[x for x in inv["laws"] if x.get("law_id")==LAW_ID]; rec=laws[0] if len(laws)==1 else {}
    pin=json.loads((REPO/"data/TRANSCRIPTION_PINS/DoubtfulReceivableDeduction.json").read_text(encoding="utf-8"))
    doc=json.loads(raw); articles=[]
    def walk(n, in_main=False):
        if isinstance(n,dict):
            in_main=in_main or n.get("tag")=="MainProvision"
            if in_main and n.get("tag")=="Article" and n.get("attr",{}).get("Num")=="22_3": articles.append(n)
            for c in n.get("children",[]): walk(c,in_main)
        elif isinstance(n,list):
            for c in n: walk(c,in_main)
    walk(doc.get("law_full_text",doc)); paragraphs=[]
    if len(articles)==1:
        def find(n):
            if isinstance(n,dict):
                if n.get("tag")=="Paragraph" and n.get("attr",{}).get("Num")=="6": paragraphs.append(n); return
                for c in n.get("children",[]): find(c)
            elif isinstance(n,list):
                for c in n: find(c)
        find(articles[0])
    ptext=norm(flat(paragraphs[0])) if len(paragraphs)==1 else ""
    needles=pin.get("needles",[]); current=rec.get("current_revision",{}); snap=rec.get("raw_snapshot",{})
    ok=(len(laws)==1 and current.get("law_revision_id")==REVISION and current.get("current_revision_status")=="CurrentEnforced" and snap.get("source_file")==str(SNAPSHOT) and snap.get("source_sha256","").upper()==EXPECTED_SHA256 and digest==EXPECTED_SHA256 and pin.get("law_id")==LAW_ID and pin.get("art")==ARTICLE_TITLE and pin.get("normative_id")==UNIT and len(needles)==1 and norm(needles[0])==norm(NEEDLE) and len(articles)==1 and len(paragraphs)==1 and ptext.count(norm(NEEDLE))==1)
    result={"law_id":LAW_ID,"revision":REVISION,"status":current.get("current_revision_status"),"sha256":digest,"article_22_3_hits":len(articles),"paragraph_6_hits":len(paragraphs),"needle_unique_in_paragraph":bool(ptext) and ptext.count(norm(NEEDLE))==1,"audit_ok":ok,"normative_status_promoted":False,"legal_review":"LEGAL_REVIEW_PENDING"}
    print(json.dumps(result,ensure_ascii=False,indent=2)); return 0 if ok else 1
if __name__=="__main__": raise SystemExit(main())
