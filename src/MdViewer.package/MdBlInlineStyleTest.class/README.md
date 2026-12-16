Purpose: checks that MdBlRenderer turns Microdown inline styles (bold, italic, monospace, strike, and their nesting) into Bloc text attributes on the single label of a paragraph or heading.
Collaborators: MdBlRenderer; ToLabel and BlText to inspect the attributes.
Invariants: no test opens a window; the paragraph used is always the first child of the rendered element.
Main API: SUnit test methods, one behaviour each; helpers #labelFor: and #attributesAt:in:.