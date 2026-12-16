opening
onFile: aFileName
	"aFileName is a path string or a FileReference"

	^ (self newOnFile: aFileName) open