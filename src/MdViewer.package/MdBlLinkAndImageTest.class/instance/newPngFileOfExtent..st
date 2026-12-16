helpers
newPngFileOfExtent: anExtent
	"Write a PNG of anExtent to a temporary file, deleted in #tearDown, and answer it."

	| file |
	file := FileReference newTempFilePrefix: 'mdbl' suffix: '.png'.
	temporaryFiles add: file.
	file binaryWriteStreamDo: [ :stream |
		PNGReadWriter putForm: (Form extent: anExtent depth: 32) onStream: stream ].
	^ file