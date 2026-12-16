tests
testTwoByThreeTableIsAGridOfSixLabelsInRowOrder
	| document grid cells |
	document := MdBlRenderer new renderString: '| h1 | h2 |
|---|---|
| a | b |
| c | **d** |'.
	grid := document children first.
	self assert: grid layout class equals: BlGridLayout.
	cells := self cellsOf: grid.
	self assert: cells size equals: 6.
	cells do: [ :each | self assert: each class equals: ToLabel ].
	self assert: (cells collect: [ :each | each text asString ] as: Array) equals: #('h1' 'h2' 'a' 'b' 'c' 'd').
	self assert: ((cells last text attributesAt: 1) includes: BlFontWeightAttribute bold).
	self layOut: document.
	"two columns: cells 1,3,5 share x, cells 2,4,6 share x, right of the first"
	self assert: cells first position x equals: cells third position x.
	self assert: cells third position x equals: cells fifth position x.
	self assert: cells second position x equals: cells fourth position x.
	self assert: cells second position x > cells first position x.
	"three rows"
	self assert: cells first position y equals: cells second position y.
	self assert: cells third position y equals: cells fourth position y.
	self assert: cells third position y > cells first position y.
	self assert: cells fifth position y > cells third position y