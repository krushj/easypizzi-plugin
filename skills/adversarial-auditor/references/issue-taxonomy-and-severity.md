# Issue taxonomy, severity, priority, issue record

## Primary categories
Strategy · Architecture · Functionality · Logic and reasoning · Accuracy · Research and evidence · Quality · Usability · Performance · Reliability · Security · Safety · Compliance · Content · Design · Integration · Maintainability · Scalability · Cost and efficiency · Governance · Documentation · Testing · Innovation · Opportunities

Each finding gets exactly one primary category and any number of secondary tags. Create subcategories as needed (e.g. Security → prompt injection; Accuracy → fabricated citation). Only use categories that apply.

## Priority levels
- **P0 Critical** — fails the core purpose, causes serious harm/loss, or blocks use. Must fix before any use.
- **P1 High** — major defect or risk with significant likelihood or impact.
- **P2 Medium** — real problem with limited impact or a workable workaround.
- **P3 Low** — minor defect or polish.
- **P4 Informational / optional opportunity** — no defect; a possible improvement.

Decide using: consequence · likelihood · exposure · frequency · scope of impact · dependency effects · urgency · confidence · remediation requirements.
Keep **risk priority** separate from **improvement opportunity**. A cosmetic issue never outranks or hides a critical failure; list P0/P1 first regardless of how many cosmetic items exist.

## Confidence
Confirmed (reproduced or directly shown in evidence) · Strongly suspected (strong indirect evidence) · Potential (plausible, not shown) · Untested · Not assessable. Priority reflects impact; confidence says how sure you are. A P0 with Potential confidence is reported as such and tagged for immediate testing.

## Issue record (use per finding; compress for small audits)
- **ID**: e.g. CS-001 (subject prefix + number)
- **Title**
- **Primary category / subcategory / tags**
- **Description**
- **Location**: file + line, section, step
- **Evidence**: quote (short) or observed result
- **Expected vs actual** (where applicable)
- **Severity / Priority / Confidence**
- **Impact**
- **Root cause**
- **Dependencies**
- **Recommended correction** (smallest effective)
- **Effort**: S / M / L
- **Validation method**
- **Status**: Open · Investigating · Accepted · Rejected · Planned · In Progress · Fixed · Verified

Status rules: "Fixed" means a change was made; "Verified" means a retest passed with evidence. Never mark Verified without a retest.

## Dedup and clustering
Merge findings with the same root cause into one record and list the symptoms beneath it. Prefer fewer, sharper findings over long lists. Drop findings you cannot support.

## Root-cause questions
Incorrect design · missing instructions · inadequate resources · wrong assumptions · poor implementation · missing controls · conflicting requirements · external dependency · insufficient testing. Identify upstream causes that produce multiple downstream issues and fix those first.
