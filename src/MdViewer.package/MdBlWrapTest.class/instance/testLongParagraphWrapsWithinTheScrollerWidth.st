tests
testLongParagraphWrapsWithinTheScrollerWidth

	| document scroller words lines |
	document := MdBlRenderer new renderString: self longText.
	scroller := self layOutInScroller: document.
	words := self wordsOf: document.
	lines := words collect: [ :each | each boundsInSpace top ] as: Set.
	self assert: lines size >= 2.
	words do: [ :each | self assert: each boundsInSpace right <= scroller boundsInSpace right ].
	words do: [ :each | self deny: (each text asString includes: (Character value: 8230)) ]