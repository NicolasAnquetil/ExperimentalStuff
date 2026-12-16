tests
testLongParagraphWithNonAsciiCharactersLaysOutAndDrawsWithoutError

	| document scroller form |
	document := MdBlRenderer new renderString:
		            (String streamContents: [ :s | s << 'café ' << self longText << ' et la suite… ' << self longText ]).
	scroller := self layOutInScroller: document.
	form := scroller exportAsForm.
	self assert: form extent equals: scroller extent