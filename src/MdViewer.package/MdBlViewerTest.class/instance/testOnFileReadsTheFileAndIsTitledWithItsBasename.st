tests
testOnFileReadsTheFileAndIsTitledWithItsBasename

	| file viewer |
	file := FileReference newTempFilePrefix: 'mdBlViewerTest' suffix: '.md'.
	[
		file writeStreamDo: [ :s | s nextPutAll: '# From file' ].
		viewer := MdBlViewer newOnFile: file pathString.
		self assert: viewer space title equals: file basename.
		self assert: viewer space root children first children first children first text asString equals: 'From file' ] ensure: [
		file ensureDelete ]