tests
testClickInACellDoesNotChangeTheScrollPosition
	"Regression: the Morphic viewer scrolled when a table was clicked."

	| document scroller cell before clicks |
	document := MdBlRenderer new renderString: (String streamContents: [ :s |
		1 to: 5 do: [ :i | s << 'paragraph above ' << i printString; cr; cr ].
		s << '| h1 | h2 |'; cr; << '|---|---|'; cr; << '| a | b |'; cr; << '| c | d |'; cr; cr.
		1 to: 40 do: [ :i | s << 'paragraph below ' << i printString; cr; cr ] ]).
	scroller := ToScrollableElement new
		            matchParent;
		            addChild: document;
		            yourself.
	self layOut: scroller.
	scroller scrollBy: 0 @ 60.
	space settle.
	before := scroller scrollPosition.
	self assert: before y < 0.
	cell := (self cellsOf: (document children at: 6)) at: 3.
	self assert: (cell boundsInSpace intersects: scroller boundsInSpace).
	clicks := 0.
	cell addEventHandlerOn: BlClickEvent do: [ :event | clicks := clicks + 1 ].
	cell eventSimulator click.
	space settle.
	self assert: clicks equals: 1.
	self assert: scroller scrollPosition equals: before