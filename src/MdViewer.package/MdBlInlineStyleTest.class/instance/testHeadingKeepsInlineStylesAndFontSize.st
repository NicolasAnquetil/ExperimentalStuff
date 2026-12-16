tests
testHeadingKeepsInlineStylesAndFontSize

	| label |
	label := self labelFor: '# Big **bold**'.
	self assert: label class equals: ToLabel.
	self assert: label text asString equals: 'Big bold'.
	self assert: ((self attributesAt: 6 in: label) includes: BlFontWeightAttribute bold).
	self assert: ((self attributesAt: 6 in: label) anySatisfy: [ :each | each isKindOf: BlFontSizeAttribute ])