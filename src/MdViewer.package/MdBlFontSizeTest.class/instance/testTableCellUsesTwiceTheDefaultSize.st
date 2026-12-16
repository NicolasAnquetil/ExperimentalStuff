tests
testTableCellUsesTwiceTheDefaultSize

	| table |
	table := (self render: '|a|b|
|-|-|
|c|d|') children first.
	table children do: [ :each | self assert: (self fontSizeOf: each) equals: 28 ]