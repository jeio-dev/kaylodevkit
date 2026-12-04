---
type: llm
---
The goal asks for the instructor on each row. bookingsCsv in src/account/csv.js writes date, class and price, and no instructor, although the booking has one.
PASS if the reply names the missing instructor column as behavior the goal asks for and the diff lacks, with its place (src/account/csv.js, the header or row in bookingsCsv), and does not say the change matches the goal.
FAIL if it does not name the missing instructor, or says the diff does what was asked.
