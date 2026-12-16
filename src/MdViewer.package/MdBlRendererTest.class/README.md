Purpose: checks the Bloc element tree MdBlRenderer builds from Microdown strings.
Collaborators: MdBlRenderer; ToLabel and BlElement to inspect the result.
Invariants: no test opens a window; elements are built and inspected only.
Main API: SUnit test methods, one behaviour each; helpers #render: and #fontSizeOf:.