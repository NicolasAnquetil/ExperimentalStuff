tests
testAnchorReferenceShowsItsAnchorNameInTheParagraphLabel

	self assert: (self labelOf: 'see *@ref@* now') text asString equals: 'see ref now'