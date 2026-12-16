tests
testBoldRunCarriesBoldWeight

	| label |
	label := self labelFor: 'a **bold** z'.
	self assert: label text asString equals: 'a bold z'.
	self assert: ((self attributesAt: 3 in: label) includes: BlFontWeightAttribute bold).
	self deny: ((self attributesAt: 1 in: label) includes: BlFontWeightAttribute bold).
	self deny: ((self attributesAt: 8 in: label) includes: BlFontWeightAttribute bold)