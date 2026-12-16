helpers
labelOf: aMicrodownString
	"The label of the first block (a paragraph) of the rendered document."

	^ (MdBlRenderer new renderString: aMicrodownString) children first