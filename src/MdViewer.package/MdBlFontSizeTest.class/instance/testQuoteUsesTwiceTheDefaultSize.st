tests
testQuoteUsesTwiceTheDefaultSize

	self assert: (self fontSizeOf: (self render: '> quoted') children first) equals: 28