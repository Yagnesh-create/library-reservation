# Library Seat and Book Reservation

Lab project for BCSE301P Software Engineering Lab, VIT Vellore.

**Name:** Yagnesh Kalluru  
**Reg. No:** 24BCE0886

Students reserve a study seat or a book online. A held seat is released if the student does not check in within 15 minutes.

## Contents

| Path | What is in it |
| --- | --- |
| `docs/exp1-process-model.md` | Experiment 1 report |
| `docs/exp1-decision-matrix.xlsx` | Weighted scoring sheet |
| `docs/exp1-product-backlog.md` | First product backlog |
| `docs/Exp1_24BCE0886.docx` | Experiment 1 report in Word |
| `docs/exp2-wbs/` | Experiment 2: WBS views, dictionary, estimates, schedule and report |
| `docs/BCSE301P_24BCE0886.docx` | Experiments 1 and 2 in one Word document |
| `docs/screenshots/` | Screenshots used in the report |
| `data/` | Sample data for seats, books, members and reservations |
| `scripts/make-data.ps1` | Script that builds the sample data |
| `docs/exp3-*` to `docs/exp10-ui` | Later experiments |

## How to run

There is no application code yet. To rebuild the sample data:

```powershell
powershell -ExecutionPolicy Bypass -File scripts/make-data.ps1
```
