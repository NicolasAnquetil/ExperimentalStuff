Purpose: checks that MdBlRenderer renders code blocks (line breaks kept, code font, visible background) and block quotes (indented, inline styles kept).
Collaborators: MdBlRenderer; Microdown MicCodeBlock and MicBlockQuoteBlock; ToLabel and BlElement to inspect the tree.
Invariants: no test opens a window. A code block is one ToLabel with a background paint and padding; a quote is one ToLabel with a left padding.
Main API: SUnit test methods, one behaviour each; helper #blockFor: (the first block element of a rendered string).