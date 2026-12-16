tests
testPiecesOfATextStayWideStrings

	| piece |
	piece := (MdBlWideString from: 'and (+ …x') copyFrom: 1 to: 3.
	self assert: piece class equals: MdBlWideString.
	self assert: piece asString equals: 'and'