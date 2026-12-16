# WBS dictionary

Yagnesh Kalluru, 24BCE0886

| ID | Work package | Description | Deliverable | Owner | Acceptance criterion |
| --- | --- | --- | --- | --- | --- |
| 1.2 | Seat reservation | Let a student reserve a free seat for a time slot and block double booking. | Reservation screen, API and table | Yagnesh Kalluru (Developer) | Two requests for the same seat and slot give exactly one reservation. |
| 2.1 | QR check-in | Confirm a held seat when the student scans the desk QR code. | QR scan screen and check-in API | Yagnesh Kalluru (Developer) | A valid scan within 15 minutes changes the status to checked in. |
| 2.2 | Automatic seat release | Release a held seat that is not checked in within 15 minutes. | Scheduled expiry job | Yagnesh Kalluru (Developer) | An unchecked reservation shows as expired and the seat as free within one minute of the time limit. |
| 3.1 | Catalogue search | Search the catalogue by title or author. | Search screen and query | Yagnesh Kalluru (Developer) | A search on part of a title or author lists matching books with free copies. |
| 5.1 | Login and user roles | Sign in with register number and apply student, librarian or admin rights. | Login page and role checks | Yagnesh Kalluru (Developer) | A student cannot open librarian or admin pages. |
| 6.2 | Database and architecture design | Design the data model and architecture before features are built. | ER model draft and architecture note | Yagnesh Kalluru (Architect) | The model covers seats, books, members and reservations and prevents double booking. |
| 7.1 | System testing | Test the complete system with the sample data. | Test cases and results | Yagnesh Kalluru (Quality lead) | All Must stories pass and no serious defect is open. |
