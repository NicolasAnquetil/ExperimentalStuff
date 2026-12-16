tests
testStrikeRunCarriesLineThrough

	| label lineThrough |
	label := self labelFor: 'a ~gone~ z'.
	lineThrough := BlTextDecorationAttribute new lineThrough.
	self assert: label text asString equals: 'a gone z'.
	self assert: ((self attributesAt: 3 in: label) includes: lineThrough).
	self deny: ((self attributesAt: 1 in: label) includes: lineThrough)