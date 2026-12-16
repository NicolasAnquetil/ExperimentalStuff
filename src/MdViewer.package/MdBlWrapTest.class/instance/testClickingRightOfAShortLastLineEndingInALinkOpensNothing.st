tests
testClickingRightOfAShortLastLineEndingInALinkOpensNothing

	| opened renderer document words last position |
	opened := OrderedCollection new.
	renderer := MdBlRenderer new.
	renderer linkAction: [ :url | opened add: url ].
	document := renderer renderString: self longText , '[end](http://x.org/end)'.
	self layOutInScroller: document.
	words := self wordsOf: document.
	last := words last.
	self assert: (self isLinkWord: last).
	self assert: last boundsInSpace right + 30 < self viewerWidth.
	position := last boundsInSpace right + 30 @ last boundsInSpace center y.
	document children first eventSimulator
		mouseDownAt: position;
		mouseUpAt: position.
	space settle.
	self assertEmpty: opened