tests
testCodeBlockKeepsLineBreaks

	| label |
	label := self blockFor: '```
a  b
  c
```'.
	self assert: label text asString equals: 'a  b
  c'