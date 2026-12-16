tests
testQuoteKeepsInlineStyles

	| label |
	label := self blockFor: '> a **bold** z'.
	self assert: label text asString equals: 'a bold z'.
	self assert: ((label text attributesAt: 4) includes: (BlFontWeightAttribute weight: 700)).
	self deny: ((label text attributesAt: 1) includes: (BlFontWeightAttribute weight: 700))