tests
testHeaderCellsHaveALightGreyBackgroundAndBodyCellsNone

	| cells |
	cells := self cellsOf: (MdBlRenderer new renderString: '| h1 | h2 |
|---|---|
| a | b |') children first.
	(cells first: 2) do: [ :each | self assert: each background paint color equals: Color veryVeryLightGray ].
	(cells allButFirst: 2) do: [ :each | self assert: each background isTransparent ]