Purpose: checks that the mouse wheel scrolls an MdBlViewer window wherever the pointer is (paragraph, table cell, code block).
Collaborators: MdBlViewer (space built unopened, shown on the headless test host); BlMouseWheelEvent enqueued in the space like the OS host does; ToScrollableElement.
Invariants: no real window is opened; the space is closed after each test.
Main API: SUnit test methods, one pointer location each.