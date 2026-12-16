opening
onFile: aFileName
	"aFileName is a path string or a FileReference"

	| file |
	file := aFileName asFileReference.
	^ self onString: file contents withTitle: file basename