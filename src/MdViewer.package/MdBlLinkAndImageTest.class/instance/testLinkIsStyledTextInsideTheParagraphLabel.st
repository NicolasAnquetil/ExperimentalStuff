tests
testLinkIsStyledTextInsideTheParagraphLabel
	| document label |
	document := MdBlRenderer new renderString: 'see [the docs](http://x.org) now'.
	self assert: document children size equals: 1.
	label := document children first.
	self assert: label text asString equals: 'see the docs now'.
	self assert: ((label text attributesAt: 6) anySatisfy: [ :each | each isKindOf: BlTextForegroundAttribute ]).
	self assert: (self isUnderlined: label at: 6).
	self deny: (self isUnderlined: label at: 1).
	self deny: (self isUnderlined: label at: 16)