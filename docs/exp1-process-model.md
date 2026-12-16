# Experiment 1: Analysis and identification of a suitable process model

**Name:** Yagnesh Kalluru  
**Reg. No:** 24BCE0886  
**Course:** BCSE301P Software Engineering Lab  
**Faculty:** Prof Anil Kumar K, SCOPE, VIT Vellore  
**Date:** 14 December 2026

## Aim

To study the characteristics of the Library Seat and Book Reservation project and choose a suitable software process model, with reasons.

**Tools:** Microsoft Excel 16.0 (build 20625, scoring matrix), Microsoft Word 16.0 (build 20625, report), Git 2.55.0 and GitHub (web).

**Expected outcomes:** compare classical, evolutionary and agile models; find the project factors that affect the choice; justify the choice with a weighted decision matrix.

## Brief theory

A process model describes the activities a team carries out to build software, the order they happen in and what each one produces. Classical models such as Waterfall and the V-Model plan everything at the start and move through the phases once. They work when requirements are settled, but a change found late is costly to fix.

Evolutionary models (Incremental, Prototyping and Spiral) build the product in rounds, so users see something early and the plan can be corrected. Agile methods such as Scrum and DSDM go further: work is cut into short fixed periods, each ending with something that runs, and priorities are reviewed with users every time.

No single model suits every project. The choice depends on how clear the requirements are, how much they are likely to change, how risky the work is, how soon a working version is needed, whether users are available and how much documentation is expected. A weighted decision matrix puts these judgements in one table, so the choice can be explained and checked.

## Procedure followed

1. Described the project, its users and its main features.
2. Rated the project on the six factors.
3. Shortlisted five models from the manual and added DSDM for comparison.
4. Fixed the criteria weights so that they add up to 100.
5. Scored each model from 1 to 5 against every criterion.
6. Calculated the weighted scores in Excel with SUMPRODUCT.
7. Selected the highest scoring model and tailored it to a one-person team.
8. Committed the report, spreadsheet, backlog and sample data to GitHub and set up the team board.

**Deviation from the manual:** DSDM is not in the manual's table of models. It was added as a sixth option next to the five taken from the table.

## 1. Project title, team members and roles

**Title:** Library Seat and Book Reservation

| Member | Reg. No | Roles |
| --- | --- | --- |
| Yagnesh Kalluru | 24BCE0886 | Product owner, architect, quality lead, scrum master and repository owner |

## 2. Project description

Students often walk to the library during exam weeks only to find every seat taken or the book they want already issued. This system lets a student see free seats floor by floor, reserve one for a time slot and confirm it by scanning a QR code at the desk. A seat that is not checked in within 15 minutes is released for someone else. Students can also search the catalogue and reserve a book for pickup. The librarian issues and takes back books and watches usage, and the admin manages seats, books and user accounts.

**Datasets:** sample data is kept in the `data` folder: 60 seats, 15 book titles, 40 members and 200 reservations. It is made up for this project and is used to check the seat hold rule and the reports.

**Actors**

| Actor | What they do |
| --- | --- |
| Student | searches books, reserves a seat or book, checks in with a QR code, cancels a booking |
| Librarian | issues and takes back books, checks usage and no-shows |
| Admin | manages seats, books and user accounts |
| Notification service (external) | sends booking confirmations and expiry reminders |

**Scope this semester:** seat map and reservation, QR check-in, automatic release after 15 minutes, book search and reservation, issue and return, reminders and a usage report. Online fine payment is out of scope.

**Seat hold rule:** a reservation starts as held. Scanning the QR code within 15 minutes of the slot start changes it to checked in. If no scan arrives, it changes to expired and the seat is shown as free again. A student can cancel a held reservation at any time.

## 3. Project characteristics

Each factor is rated from 1 (low) to 5 (high).

| Factor | Rating | Reason |
| --- | --- | --- |
| Requirement clarity | 3 | Booking and check-in are clear, but slot length and penalty rules are not decided. |
| Expected requirement change | 4 | Librarians are likely to change limits and rules after trying the system. |
| Technical risk | 3 | Two students may try to book the same seat, and expiry has to run on time. |
| Need for early delivery | 4 | Seat booking is wanted before the next exam period. |
| Availability of users for feedback | 5 | Students and library staff are on campus. |
| Need for documentation or compliance | 3 | No legal compliance, but the lab needs models in Experiments 2 to 10. |

## 4. Models considered

- **Waterfall:** phases run once, one after another. Simple to manage but late to show results.
- **Incremental:** the system is built and delivered in planned parts.
- **Spiral:** repeated cycles driven by risk analysis. Good for risk, heavy for a small project.
- **Prototyping:** a quick model is built to make unclear requirements clear.
- **Scrum:** fixed sprints, a product backlog and regular review with users.
- **DSDM (Dynamic Systems Development Method):** an agile method with fixed time and cost, where scope is adjusted using MoSCoW priorities. It has a short feasibility and foundations stage before development, followed by timeboxes with prototypes and user involvement.

| Model | Suits this project because | Falls short because |
| --- | --- | --- |
| Waterfall | gives complete documents for each phase | booking rules are not final, and nothing runs until the end |
| Incremental | seat booking can be released before book reservation | changing rules between increments is harder to absorb |
| Spiral | double booking and expiry can be studied as risks | risk cycles are too much effort for one student |
| Prototyping | the seat map screen can be tried early | does not say how to plan, test or document the rest |
| Scrum | short sprints and frequent feedback | asks for little documentation and expects several roles |
| DSDM | fixed timeboxes, priorities, prototypes and design up front | has many roles and products that must be trimmed |

## 5. Weighted decision matrix

| Criterion | Weight | Waterfall | Incremental | Spiral | Prototyping | Scrum | DSDM |
| --- | --- | --- | --- | --- | --- | --- | --- |
| Handles changing requirements | 20 | 1 | 3 | 4 | 4 | 5 | 5 |
| Early working release | 20 | 1 | 4 | 2 | 3 | 5 | 5 |
| Frequent user feedback | 15 | 1 | 3 | 3 | 5 | 5 | 5 |
| Risk control | 20 | 2 | 3 | 5 | 3 | 3 | 4 |
| Fits a small student team | 10 | 4 | 4 | 2 | 3 | 3 | 3 |
| Documentation and traceability | 15 | 5 | 3 | 4 | 2 | 2 | 4 |
| **Weighted score (out of 5)** | **100** | **2.10** | **3.30** | **3.45** | **3.35** | **3.95** | **4.45** |

Weighted score = sum of (weight x score) / 100

Example for DSDM: (20x5 + 20x5 + 15x5 + 20x4 + 10x3 + 15x4) / 100 = 445 / 100 = 4.45

**Why these weights:** changing requirements, early release and risk control get 20 each because booking rules are open, the system is wanted before exams and double booking would make it useless. Feedback and documentation get 15 each. Team fit gets 10 since any of the models can be scaled down to some extent.

## 6. Selected model and justification

**DSDM** is selected, with a score of 4.45.

1. **The deadline is fixed.** The semester ends on a set date. DSDM keeps time fixed and drops Could items first, so the core booking features are still delivered.
2. **Rules will change.** Slot length, booking limits and no-show penalties can be revised between timeboxes through the prioritised requirements list.
3. **Users are close by.** Students and librarians can join short workshops and try prototypes of the seat map.
4. **The risky part is handled early.** The foundations stage settles the data model and how a double booking is stopped before features are built on top.
5. **The lab needs documents.** DSDM asks for "enough design up front", which suits the models required in Experiments 2 to 10 better than plain Scrum does.

**Why not Scrum:** Scrum came second at 3.95. It matches DSDM on change, early release and feedback, but scores lower on documentation (2 against 4) and risk control (3 against 4). The gap of 0.50 is large enough that the two were not combined.

**DSDM principles applied to this project**

| Principle | How it is applied |
| --- | --- |
| Focus on the business need | core seat booking comes before extra features |
| Deliver on time | timebox dates do not move; scope does |
| Collaborate | students and librarians are asked for feedback |
| Never compromise quality | the hold and release rule is tested in every timebox |
| Build incrementally from firm foundations | data model and architecture are settled first |
| Develop iteratively | screens and rules are refined after each review |
| Communicate continuously and clearly | board and repository are kept up to date |
| Demonstrate control | progress is checked against the timebox plan |

## 7. Tailoring

**Timebox length:** 2 weeks.

**Stages:** feasibility (this experiment), foundations (Experiments 2 to 4), evolutionary development (Experiments 5 to 9), deployment (Experiment 10).

**Timebox plan**

| Timebox | Stories | Goal |
| --- | --- | --- |
| 1 | US01 to US03 | log in, see free seats, reserve a seat |
| 2 | US04 to US06 | check in, automatic release, book search |
| 3 | US07 to US09 | book reservation, issue and return, cancel |
| 4 | US10 and US11 | reminders and seat management |
| 5 | US12 | usage report |

**Priorities:** 8 stories are Must, 3 are Should, 1 is Could and 1 is Won't.

**Definition of done:** the story works with the sample data, its test cases pass, the related diagram is updated and the change is committed to GitHub.

**Meetings:**

| Meeting | When | Purpose |
| --- | --- | --- |
| Timebox planning | start of each timebox | pick stories by MoSCoW |
| Daily check | daily, 10 minutes | note progress and blockers |
| Facilitated workshop | once per timebox | get feedback from students and library staff |
| Timebox review | end of timebox | show working output |
| Retrospective | after review | improve the next timebox |

**Artefacts:**

| Experiment | Artefact |
| --- | --- |
| 2 | Work breakdown structure and Gantt chart |
| 3 | ER diagram and schema |
| 4 | Data flow diagrams and data dictionary |
| 5 | State and activity diagrams |
| 6 | Use case and class diagrams |
| 7 | Interaction diagrams |
| 8 | Architecture diagrams |
| 9 | Test cases and results |
| 10 | User interface design |

The prioritised requirements list and timebox plan are updated throughout.

**Tools:** GitHub, GitHub Projects, Excel, Word, draw.io, Modelio, ProjectLibre, MySQL Workbench.

## 8. Risks of the chosen model

| Risk | How it will be reduced |
| --- | --- |
| DSDM defines many roles and products that are too much for one student. | Combine roles and keep only the artefacts listed above. |
| Should and Could items may keep getting dropped. | Keep Must stories to about 60 percent of each timebox and review the rest at every planning. |
| Librarians may not be free for workshops. | Fix the workshop slot in advance and use students as a backup. |
| Prototypes may be taken as the finished product. | Mark them as prototypes and test before moving code forward. |

## Data used

| File | Main fields | Use |
| --- | --- | --- |
| seats.csv | seat_id, floor, zone, has_power | seat map |
| books.csv | book_id, title, author, copies_total, copies_available | catalogue |
| members.csv | member_id, role, branch, year | accounts |
| reservations.csv | reservation_id, member_id, seat_id, slot_start, hold_expires, status | booking and expiry checks |

## Consistency check

This is the first experiment, so there are no earlier outputs to compare with. The actors, scope and story IDs given here are the reference for Experiments 2 to 10.

## Result

The characteristics of the Library Seat and Book Reservation project were analysed and six process models were compared using a weighted decision matrix. DSDM scored highest at 4.45 and was selected, then tailored to 2-week timeboxes for a one-person team. A first backlog of 13 user stories was created on the team board.

## Repository

Repository: https://github.com/Yagnesh-create/library-reservation  
Tag: exp1-final  
Team board: https://github.com/users/Yagnesh-create/projects/3

## Screenshots

![Decision matrix](screenshots/01-decision-matrix.png)

Figure 1: Weighted decision matrix in Excel

![Sample data and git log](screenshots/02-data-and-git-log.png)

Figure 2: Building the sample data and the commit history

![GitHub repository](screenshots/03-github-repository.png)

Figure 3: Project repository on GitHub

![Report on GitHub](screenshots/04-report-on-github.png)

Figure 4: Process model report in the repository

![Team board](screenshots/05-team-board.png)

Figure 5: Team board on GitHub Projects

![Product backlog](screenshots/06-product-backlog.png)

Figure 6: First product backlog
