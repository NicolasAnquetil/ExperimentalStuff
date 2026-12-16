instance creation
newOnFile: aFileName
	"aFileName is a path string or a FileReference"

	| file |
	file := aFileName asFileReference.
	^ self newOnString: file contents withTitle: file basename