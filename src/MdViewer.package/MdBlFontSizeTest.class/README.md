Purpose: checks the font sizes MdBlRenderer gives its texts: twice Toplo's default label size (14), headings twice the old 32 down to twice the old 12.
Collaborators: MdBlRenderer; ToLabel and BlText attributes to inspect the result.
Invariants: no test opens a window; sizes are read from the font size attribute of the label's text.
Main API: SUnit test methods, one behaviour each; helpers #render: and #fontSizeAt:in:.