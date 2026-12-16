helpers
listFor: aString
	"The first block of the rendered document, a list element."

	^ (MdBlRenderer new renderString: aString) children first