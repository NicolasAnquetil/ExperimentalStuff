tests
testBoldInsideALinkKeepsBothStyles
	| label attributes |
	label := self labelOf: '[a **b** c](http://x.org)'.
	self assert: label text asString equals: 'a b c'.
	attributes := label text attributesAt: 3.
	self assert: (attributes includes: BlFontWeightAttribute bold).
	self assert: (self isUnderlined: label at: 3).
	self deny: ((label text attributesAt: 1) includes: BlFontWeightAttribute bold)