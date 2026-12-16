tests
testRawShowsItsBodyText

	self assert: (self labelOf: 'a {{raw *text*}} z') text asString equals: 'a raw *text* z'