tests
testCodeBlockKeepsLineBreaks

	| label |
	label := self codeLabelFor: '```
a  b
  c
```'.
	self assert: label text asString equals: 'a  b
  c'