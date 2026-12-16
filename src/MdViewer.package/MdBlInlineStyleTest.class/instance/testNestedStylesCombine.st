tests
testNestedStylesCombine

	| label |
	label := self labelFor: 'a _it **both**_ z'.
	self assert: label text asString equals: 'a it both z'.
	self assert: ((self attributesAt: 4 in: label) includes: BlFontEmphasisAttribute italic).
	self deny: ((self attributesAt: 4 in: label) includes: BlFontWeightAttribute bold).
	self assert: ((self attributesAt: 7 in: label) includes: BlFontEmphasisAttribute italic).
	self assert: ((self attributesAt: 7 in: label) includes: BlFontWeightAttribute bold)