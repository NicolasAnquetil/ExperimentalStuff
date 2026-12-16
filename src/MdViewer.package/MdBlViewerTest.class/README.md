Purpose: checks MdBlViewer, the Bloc window: its title (as the Morphic MdViewer gives it), its root (a ToScrollableElement over the rendered document) and that a long document scrolls.
Collaborators: MdBlViewer (built unopened through #newOnString: and friends, never shown in a real window); MdBlRenderer; ToScrollableElement. Inherits from BlSpaceTestCase the headless space used for the scrolling test.
Invariants: no test opens a window; temporary files are deleted by the test that creates them.
Main API: SUnit test methods, one behaviour each.