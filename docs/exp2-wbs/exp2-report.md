# Experiment 2: Work breakdown structure and estimation

**Name:** Yagnesh Kalluru  
**Reg. No:** 24BCE0886  
**Course:** BCSE301P Software Engineering Lab  
**Faculty:** Prof Anil Kumar K, SCOPE, VIT Vellore  
**Date:** 16 December 2026

## Aim

To break the Library Seat and Book Reservation project into a work breakdown structure in four ways and to estimate its effort, duration, staffing, cost and schedule.

## Tools used

Microsoft Excel 16.0, build 20625 (PERT, COCOMO, critical path, Gantt chart and resource histogram), draw.io web edition 32.8.8 (WBS trees and network diagram), Git 2.55.0 and GitHub (web).

## Brief theory

A work breakdown structure splits the whole scope into smaller parts until each one can be estimated, given to one owner and finished in roughly 8 to 80 hours. Its main check is the 100% rule: the children of a box must cover all of its work and nothing outside it. The same work packages can be grouped by product, by life-cycle phase, by location or by role, and each grouping answers a different question.

Basic COCOMO estimates the whole project from its expected size in thousands of lines of code. PERT estimates one task from an optimistic (O), most likely (M) and pessimistic (P) duration, giving the most likely value four times the weight of the other two. Tasks are then linked by their dependencies. The longest chain is the critical path, and a delay on it delays the whole project.

## Procedure followed

1. Took the deliverables from the Experiment 1 backlog (US01 to US12).
2. Built the product-based WBS three levels deep and checked the 100% rule.
3. Regrouped the same 19 work packages into process, geographic and role views.
4. Wrote dictionary entries for 7 work packages.
5. Estimated size and applied basic COCOMO.
6. Gave O, M and P values to every package and computed Te in Excel.
7. Linked the tasks, ran the forward and backward pass and marked the critical path.
8. Levelled the plan for one person and drew the Gantt chart with milestones.

**Deviation from the manual:** ProjectLibre was not used. The schedule, critical path, resource levelling and Gantt chart were done in Excel, so there is no .pod file. The workbook exp2-schedule.xlsx and the exported Gantt chart PDF take its place.

## 1. Work breakdown structure

The product-based WBS was built first. Its eight branches hold all 19 work packages, and every package appears once in each of the other views, so the 100% rule holds in all four.

| View | Level 1 elements (work packages) |
| --- | --- |
| Product based | 1 Seat booking (1.1, 1.2, 1.3); 2 Check-in and seat hold (2.1, 2.2); 3 Book services (3.1, 3.2, 3.3); 4 Notifications (4.1, 4.2); 5 Accounts and administration (5.1, 5.2, 5.3); 6 Foundation (6.1, 6.2); 7 Quality and release (7.1, 7.2); 8 Project management (8.1, 8.2) |
| Process based | 1 Project management (8.1, 8.2); 2 Requirements (6.1); 3 Design (6.2); 4 Implementation (1.1, 1.2, 1.3, 2.1, 2.2, 3.1, 3.2, 3.3, 4.1, 4.2, 5.1, 5.2, 5.3); 5 Testing (7.1); 6 Deployment (7.2) |
| Geographic based | 1 Vellore (backend, database) (1.2, 1.3, 2.2, 3.2, 3.3, 4.1, 4.2, 5.1, 6.2, 7.1); 2 Chennai (UI, requirements) (1.1, 2.1, 3.1, 5.2, 5.3, 6.1, 8.2); 3 Cloud (deployment, tracking) (7.2, 8.1) |
| Role based | 1 Product owner (6.1, 8.2); 2 Architect (6.2); 3 Developer (1.1, 1.2, 1.3, 2.1, 2.2, 3.1, 3.2, 3.3, 4.1, 4.2, 5.1, 5.2, 5.3); 4 Quality lead (7.1); 5 Scrum master and DevOps (7.2, 8.1) |

For the geographic view two locations are assumed: Vellore and Chennai, with deployment and tracking in the cloud. The project has one member, so the roles are hats worn by the same person.

## 2. WBS dictionary

| ID | Work package | Description | Deliverable | Owner | Acceptance criterion |
| --- | --- | --- | --- | --- | --- |
| 1.2 | Seat reservation | Let a student reserve a free seat for a time slot and block double booking. | Reservation screen, API and table | Yagnesh Kalluru (Developer) | Two requests for the same seat and slot give exactly one reservation. |
| 2.1 | QR check-in | Confirm a held seat when the student scans the desk QR code. | QR scan screen and check-in API | Yagnesh Kalluru (Developer) | A valid scan within 15 minutes changes the status to checked in. |
| 2.2 | Automatic seat release | Release a held seat that is not checked in within 15 minutes. | Scheduled expiry job | Yagnesh Kalluru (Developer) | An unchecked reservation shows as expired and the seat as free within one minute of the time limit. |
| 3.1 | Catalogue search | Search the catalogue by title or author. | Search screen and query | Yagnesh Kalluru (Developer) | A search on part of a title or author lists matching books with free copies. |
| 5.1 | Login and user roles | Sign in with register number and apply student, librarian or admin rights. | Login page and role checks | Yagnesh Kalluru (Developer) | A student cannot open librarian or admin pages. |
| 6.2 | Database and architecture design | Design the data model and architecture before features are built. | ER model draft and architecture note | Yagnesh Kalluru (Architect) | The model covers seats, books, members and reservations and prevents double booking. |
| 7.1 | System testing | Test the complete system with the sample data. | Test cases and results | Yagnesh Kalluru (Quality lead) | All Must stories pass and no serious defect is open. |

## 3. Size and COCOMO estimate

The size is estimated module by module.

| Module | KLOC |
| --- | --- |
| Seat booking | 0.7 |
| Check-in and seat hold | 0.4 |
| Book services | 0.7 |
| Notifications | 0.2 |
| Accounts and administration | 0.6 |
| Database, tests and configuration | 0.4 |
| Total | 3.0 |

Organic mode is used because the project is small and the problem is familiar.

- Effort E = 2.4 x 3.0^1.05 = 7.61 person-months
- Duration D = 2.5 x 7.61^0.38 = 5.40 months
- Average staff = E / D = 1.41 people
- Cost = 7.61 x Rs 50,000 = about Rs 3.80 lakh (assumed rate of Rs 50,000 per person-month)

## 4. PERT estimate

Durations are in working days. Te = (O + 4M + P) / 6 and standard deviation = (P - O) / 6.

| ID | Work package | O | M | P | Te |
| --- | --- | --- | --- | --- | --- |
| 1.1 | Seat map and availability | 2 | 3 | 5 | 3.17 |
| 1.2 | Seat reservation | 2 | 4 | 7 | 4.17 |
| 1.3 | Booking cancellation | 1 | 2 | 3 | 2.00 |
| 2.1 | QR check-in | 2 | 4 | 8 | 4.33 |
| 2.2 | Automatic seat release | 2 | 3 | 6 | 3.33 |
| 3.1 | Catalogue search | 1 | 2 | 3 | 2.00 |
| 3.2 | Book reservation | 2 | 3 | 5 | 3.17 |
| 3.3 | Issue and return | 2 | 4 | 6 | 4.00 |
| 4.1 | Booking confirmation | 1 | 2 | 4 | 2.17 |
| 4.2 | Expiry reminder | 1 | 2 | 5 | 2.33 |
| 5.1 | Login and user roles | 1 | 2 | 4 | 2.17 |
| 5.2 | Seat management | 2 | 3 | 5 | 3.17 |
| 5.3 | Usage report | 1 | 2 | 4 | 2.17 |
| 6.1 | Requirements and UI prototype | 2 | 3 | 5 | 3.17 |
| 6.2 | Database and architecture design | 2 | 3 | 6 | 3.33 |
| 7.1 | System testing | 2 | 3 | 6 | 3.33 |
| 7.2 | Deployment | 1 | 2 | 4 | 2.17 |
| 8.1 | Timebox planning and tracking | 1 | 2 | 3 | 2.00 |
| 8.2 | Reviews and reports | 1 | 2 | 3 | 2.00 |

The work packages add up to 54.17 working days. Taken as independent, their combined standard deviation is 2.52 days.

COCOMO gives a much larger figure (5.40 months for 1.41 people) than the sum of PERT tasks (about 2.7 months for one person). COCOMO is based on industry projects and includes a full life cycle with documentation and support. The PERT plan covers only the reduced student version. The gap is a warning that the PERT values may be optimistic.

## 5. Schedule and critical path

The project starts on 21 December 2026 with a five-day working week. Holidays are not removed from the calendar.

Using only the logical dependencies, the project is 31.33 days long and the critical path is:

**6.1 > 6.2 > 1.1 > 1.2 > 2.1 > 2.2 > 4.2 > 7.1 > 7.2 > 8.2**

A slip in any of these tasks moves the end date. Other tasks have some slack; for example 5.1 has 1.00 day and 1.3 has 8.00 days.

## 6. Resources and levelling

The only resource is Yagnesh Kalluru. Before levelling, up to 4 tasks fall on the same days, which one person cannot do. The tasks were therefore placed one after another in timebox order. After levelling the peak is 1 task, the project takes 54.17 working days and it finishes on 5 Mar 2027. In the levelled plan every task in the chain affects the end date, so there is no spare time to absorb delays. The levelled plan was saved as the baseline on 16 December 2026 in exp2-baseline.csv.

## 7. Milestones

| Milestone | Work packages completed | Date |
| --- | --- | --- |
| Foundations review | 6.1, 6.2, 8.1 | 31 Dec 2026 |
| Timebox 1 review | 5.1, 1.1, 1.2 | 13 Jan 2027 |
| Timebox 2 review | 2.1, 2.2, 3.1 | 27 Jan 2027 |
| Timebox 3 review | 3.2, 3.3, 1.3 | 9 Feb 2027 |
| Timebox 4 review | 4.1, 4.2, 5.2 | 19 Feb 2027 |
| Timebox 5 review | 5.3, 7.1, 7.2, 8.2 | 5 Mar 2027 |

## Consistency check against Experiment 1

The work packages follow backlog stories US01 to US12, and the actors and scope are unchanged. US13 (online fine payment) is a Won't item and is left out. The timeboxes keep the Experiment 1 story order, and each fits within two weeks. A foundation block comes before timebox 1, as DSDM asks.

## Result

The project was broken into 19 work packages under four WBS views. Basic COCOMO gave 7.61 person-months, 5.40 months and about Rs 3.80 lakh. PERT gave 54.17 working days. The logical critical path is 31.33 days, and the levelled one-person plan runs from 21 December 2026 to 5 March 2027.

## Repository

Repository: https://github.com/Yagnesh-create/library-reservation  
Folder: docs/exp2-wbs  
Tag: exp2-final

## Screenshots

![Product-based WBS in draw.io](../screenshots/exp2-wbs-product.png)

Figure 1: Product-based WBS in draw.io

![Process-based WBS in draw.io](../screenshots/exp2-wbs-process.png)

Figure 2: Process-based WBS in draw.io

![Geographic-based WBS in draw.io](../screenshots/exp2-wbs-geographic.png)

Figure 3: Geographic-based WBS in draw.io

![Role-based WBS in draw.io](../screenshots/exp2-wbs-role.png)

Figure 4: Role-based WBS in draw.io

![COCOMO calculation in Excel](../screenshots/exp2-cocomo.png)

Figure 5: COCOMO calculation in Excel

![PERT calculation in Excel](../screenshots/exp2-pert.png)

Figure 6: PERT calculation in Excel

![Network diagram with the critical path in draw.io](../screenshots/exp2-network-diagram.png)

Figure 7: Network diagram with the critical path in draw.io

![Forward and backward pass in Excel](../screenshots/exp2-cpm.png)

Figure 8: Forward and backward pass in Excel

![Levelled Gantt chart with milestones in Excel](../screenshots/exp2-gantt.png)

Figure 9: Levelled Gantt chart with milestones in Excel

![Resource histogram before and after levelling](../screenshots/exp2-resources.png)

Figure 10: Resource histogram before and after levelling

![Experiment 2 files in the repository](../screenshots/exp2-github.png)

Figure 11: Experiment 2 files in the repository
