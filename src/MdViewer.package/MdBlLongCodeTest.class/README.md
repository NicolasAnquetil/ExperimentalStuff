Purpose: checks that a code line far wider than the viewer stays reachable (horizontal scrolling inside the code block, see MdBlRenderer).
Collaborators: MdBlViewer (space built unopened, shown on the headless test host, 400 wide); MdBlRenderer; BlMouseWheelEvent enqueued in the space like the OS host does.
Invariants: no real window is opened; the space is closed after each test.
Main API: SUnit test methods; #withLongCodeBlockDo: opens the space and gives the viewer's scroller, the code block (the document's child holding the code label) and the code label.