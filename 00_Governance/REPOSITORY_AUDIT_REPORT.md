---
Document ID: DOC-GOV-014
Title: Repository Audit Report
Version: 1.0
Status: Completed
Created: 2026-07-18
Last Updated: 2026-07-18
Scope: ali-rest-repository-v1.2
---

# Repository Audit Report

## Purpose

Review the current repository against confirmed owner information and identify stale facts, identifier conflicts, unsupported assumptions and structural weaknesses before continuing the business plan.

## Critical findings corrected in v1.3

1. **Lease economics were stale.** Several files still described the 2 billion Toman payment as unresolved or potentially a deposit. It is now classified as a non-refundable municipal operating-right fee.
2. **Contract commencement was missing.** The canonical start date is now recorded as 27 Mehr 1405, three months after 27 Tir 1405.
3. **Additional costs were not correctly framed.** No additional rent or charge has been confirmed. The repository now treats such costs as unknown rather than assumed.
4. **Decision-ID conflict existed.** `DEC-049` was referenced in CAPEX and procurement documents even though it was not defined in the central Decision Log. Those references were removed and the decision sequence was normalised.
5. **Latest contractual facts were absent from v1.2.** Decisions DEC-048 through DEC-051, RSK-012 and RSK-013 are now formally registered.
6. **Investor memorandum quality issue.** The previously generated investor memorandum is not part of the approved repository baseline and must not be presented externally.
7. **Research traceability remains incomplete.** Some competitor and price observations do not yet have a full source/date/verification table inside the repository. They remain research inputs, not investor-ready evidence.
8. **Capacity figures remain conceptual.** The 120/160/210-seat scenarios are planning tests only and must not be represented as approved capacity.
9. **Official property naming requires verification.** Project notes use “Negarestan”; the official centre and contractual property name must be copied exactly from the municipal agreement.
10. **Persian/Gregorian date control is incomplete.** Contractual documents should use the Persian date as primary and add a verified Gregorian equivalent only after documentary confirmation.

## Documents reviewed

Governance, strategy, market research, architecture, kitchen, menu, finance, legal, operations, HR, procurement, IT, marketing, launch, investor and migration files in repository v1.2.

## Governing rule after audit

`00_Governance/FACT_REGISTER.md` is the canonical source for confirmed facts. Assumptions, benchmarks and planning scenarios must never overwrite confirmed facts.

## Remaining material gaps

- Full municipal contract
- Exact legal identity of lease/operating-right holder
- Access and fit-out rights before commencement
- Any service charge, monthly payment or common-area fee
- Technical survey and measured plans
- Rooftop permission and operating restrictions
- Utilities and exhaust
- CAPEX quotations
- Local payroll benchmark
- Menu prices and recipe costs
- 36-month financial model
