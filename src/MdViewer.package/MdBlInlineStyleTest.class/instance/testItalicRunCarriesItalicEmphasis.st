tests
testItalicRunCarriesItalicEmphasis

	| label |
	label := self labelFor: 'a _it_ z'.
	self assert: label text asString equals: 'a it z'.
	self assert: ((self attributesAt: 3 in: label) includes: BlFontEmphasisAttribute italic).
	self deny: ((self attributesAt: 1 in: label) includes: BlFontEmphasisAttribute italic)