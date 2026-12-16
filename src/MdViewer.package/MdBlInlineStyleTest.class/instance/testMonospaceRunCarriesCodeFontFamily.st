tests
testMonospaceRunCarriesCodeFontFamily

	| label family |
	label := self labelFor: 'a `code` z'.
	family := BlFontFamilyAttribute named: StandardFonts codeFont familyName.
	self assert: label text asString equals: 'a code z'.
	self assert: ((self attributesAt: 3 in: label) includes: family).
	self deny: ((self attributesAt: 1 in: label) includes: family)