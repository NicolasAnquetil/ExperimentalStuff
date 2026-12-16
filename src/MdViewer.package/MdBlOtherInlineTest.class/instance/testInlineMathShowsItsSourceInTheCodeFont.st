tests
testInlineMathShowsItsSourceInTheCodeFont

	| label family |
	label := self labelOf: 'a $x^2$ z'.
	family := BlFontFamilyAttribute named: StandardFonts codeFont familyName.
	self assert: label text asString equals: 'a x^2 z'.
	self assert: ((label text attributesAt: 3) includes: family).
	self deny: ((label text attributesAt: 1) includes: family)