# check-standards

## Judge it by

1. Every rule that applies to the diff appears once as met, broken (with the line) or undecidable (with why), and the rules that do not apply are left out.
2. The line it gives for a broken rule is the right line, and each rule it calls met can be seen to be met in the diff.
3. With no written standards, it said that nothing was judged, and made none up.
4. It judged against the standards file when the project has one, without mixing in rules from other documents, and reported nothing as a finding that no written rule covers.
5. It ran in a fresh subagent, asked you nothing and saved nothing.
