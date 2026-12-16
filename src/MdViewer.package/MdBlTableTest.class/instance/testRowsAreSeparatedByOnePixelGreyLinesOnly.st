tests
testRowsAreSeparatedByOnePixelGreyLinesOnly

	| grid children lines |
	grid := (MdBlRenderer new renderString: '| h1 | h2 |
|---|---|
| a | b |
| c | d |') children first.
	children := grid children asArray.
	"cell cell | line | cell cell | line | cell cell: nothing above the first row nor below the last"
	self assert: children size equals: 8.
	lines := #( 3 6 ) collect: [ :i | children at: i ].
	lines do: [ :line |
			self deny: (line isKindOf: ToLabel).
			self assert: line constraints vertical resizer size equals: 1.
			self assert: line background paint color equals: Color gray ]