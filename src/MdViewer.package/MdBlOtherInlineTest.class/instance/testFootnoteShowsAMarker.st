tests
testFootnoteShowsAMarker

	self assert: (self labelOf: 'a {!footnote|note=hello!} z') text asString equals: 'a «note» z'