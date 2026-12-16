tests
testCodeBlockUsesCodeFont

	| label family |
	label := self blockFor: '```
a
b
```'.
	family := BlFontFamilyAttribute named: StandardFonts codeFont familyName.
	self assert: ((label text attributesAt: 1) includes: family).
	self assert: ((label text attributesAt: 3) includes: family)