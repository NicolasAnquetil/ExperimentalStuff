tests
testBodyTextUsesTwiceTheDefaultSize

	self assert: (self fontSizeOf: (self render: 'Hello world') children first) equals: 28