tests
testCodeBlockUsesTwiceTheDefaultSize

	| label |
	label := (self render: '```
x := 1
```') children first.
	self assert: (self fontSizeOf: label) equals: 28