tests
testHeaderRowIsBoldAndBodyIsNot
	| cells |
	cells := self cellsOf: (MdBlRenderer new renderString: '| h1 | h2 |
|---|---|
| a | b |') children first.
	(cells first: 2) do: [ :each | self assert: (self isBold: each) ].
	(cells allButFirst: 2) do: [ :each | self deny: (self isBold: each) ]