I open a window rendering a Markdown (Microdown) document.

Collaborators: Microdown parses the text; a MicrodownPresenter renders it.

Invariants: title is the window title, the file's basename when opened on a file, 'Markdown' otherwise.

Main API (class side):
	MdViewer openOnFile: '/path/to/doc.md'.	"a path string or a FileReference"
	MdViewer openOnString: '# Hello'.