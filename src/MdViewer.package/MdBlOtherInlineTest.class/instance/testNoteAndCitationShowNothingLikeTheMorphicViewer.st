tests
testNoteAndCitationShowNothingLikeTheMorphicViewer

	self assert: (self labelOf: 'a {!note|text=n!} z') text asString equals: 'a  z'.
	self assert: (self labelOf: 'a {!citation|ref=x!} z') text asString equals: 'a  z'