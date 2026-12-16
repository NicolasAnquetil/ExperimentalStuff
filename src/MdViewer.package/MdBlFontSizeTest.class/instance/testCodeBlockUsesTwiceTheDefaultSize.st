tests
testCodeBlockUsesTwiceTheDefaultSize

	| label |
	label := ((self render: '```
x := 1
```') allChildrenBreadthFirstSelect: [ :each | each isKindOf: ToLabel ]) first.
	self assert: (self fontSizeOf: label) equals: 28