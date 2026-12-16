tests
testTableWithoutHeaderHasNoBoldRow
	| cells |
	cells := self cellsOf: (MdBlRenderer new renderString: '| a | b |
| c | d |') children first.
	cells do: [ :each | self deny: (self isBold: each) ]