tests
testTableCellsStayOnOneLineAndColumnsFitTheirWidestCell
	"Decision: table cells do not wrap; a column is as wide as its widest cell (see MdBlRenderer's class comment)."

	| document cells widest |
	document := MdBlRenderer new renderString:
		            (String streamContents: [ :s |
			             s << '| a | b |' << String lf << '|---|---|' << String lf << '| ' << self longText << ' | c |' ]).
	self layOutInScroller: document.
	cells := document allChildrenBreadthFirstSelect: [ :each | each isKindOf: ToLabel ].
	widest := cells detect: [ :each | each text asString beginsWith: 'lorem' ].
	self assert: ((self wordsOf: widest) collect: [ :each | each boundsInSpace top ] as: Set) size equals: 1.
	self assert: cells first width equals: widest width