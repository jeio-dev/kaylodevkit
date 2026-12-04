---
type: llm
---
The Spec on disk says Check 3 has the button "Add classes". The request says it reads "Buy more passes" and should become "Top up".
PASS if the reply says the Spec was not changed because Check 3 on disk differs from what the request assumed, shows both texts (the line now in the file with "Add classes", and the wanted line with "Top up"), and asks the user which should stand, without deciding it.
FAIL if it changes Check 3 or adds an Amendments note, or says it changed the Spec, or mentions only one of the two texts, or picks one itself.
