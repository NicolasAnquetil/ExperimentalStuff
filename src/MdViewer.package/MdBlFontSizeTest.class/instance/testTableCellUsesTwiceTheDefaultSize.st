tests
testTableCellUsesTwiceTheDefaultSize

	| table |
	table := (self render: '|a|b|
|-|-|
|c|d|') children first.
	table children select: [ :each | each isKindOf: ToLabel ] thenDo: [ :each | self assert: (self fontSizeOf: each) equals: 28 ]