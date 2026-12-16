tests
testColumnsAreAsWideAsTheirWidestCell

	| document cells widest second |
	document := MdBlRenderer new renderString: '| x | yy |
|---|---|
| a much longer cell | z |
| mid | w |'.
	cells := document children first children asArray.
	widest := ToLabel text: ('a much longer cell' asRopedText
			           fontSize: 28;
			           yourself).
	self layOut: document.
	space deferAndSettle: [ space root addChild: widest ].
	"first column: all cells share the width of the widest one"
	#( 1 3 5 ) do: [ :i | self assert: (cells at: i) width equals: widest width ].
	"second column: narrower, but its own cells agree"
	second := (cells at: 2) width.
	#( 4 6 ) do: [ :i | self assert: (cells at: i) width equals: second ].
	self assert: second < widest width