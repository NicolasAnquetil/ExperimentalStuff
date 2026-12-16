tests
testListMarkerAndItemUseTwiceTheDefaultSize

	| row |
	row := (self render: '- item') children first children first children first.
	self assert: (self fontSizeOf: row children first) equals: 28.
	self assert: (self fontSizeOf: row children second) equals: 28