Purpose: marks a run of a BlText as a link to a URL, so that a click on the run can be resolved to the URL.
Collaborators: MdBlRenderer (puts it on the link text and reads it back on a click).
Invariants: two attributes are equal only when their urls are equal, so adjacent links to different URLs are never merged into one run.
API: MdBlLinkAttribute url: aString; #url.