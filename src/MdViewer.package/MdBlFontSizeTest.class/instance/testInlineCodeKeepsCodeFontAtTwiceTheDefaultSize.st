tests
testInlineCodeKeepsCodeFontAtTwiceTheDefaultSize

	| attributes |
	attributes := (self render: 'a `b` c') children first text attributesAt: 3.
	self assert: (attributes detect: [ :each | each isKindOf: BlFontSizeAttribute ]) size equals: 28.
	self assert: (attributes anySatisfy: [ :each | each isKindOf: BlFontFamilyAttribute ])