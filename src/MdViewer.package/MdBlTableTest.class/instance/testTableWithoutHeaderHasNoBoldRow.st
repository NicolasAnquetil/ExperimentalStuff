tests
testTableWithoutHeaderHasNoBoldRow
	| cells |
	cells := (MdBlRenderer new renderString: '| a | b |
| c | d |') children first children.
	cells do: [ :each | self deny: (self isBold: each) ]