tests
testCodeBlockHasVisibleBackground

	| label paint |
	label := self codeLabelFor: '```
a
```'.
	paint := label background paint.
	self assert: paint class equals: BlColorPaint.
	self assert: paint color alpha equals: 1.
	self assert: paint color luminance < 1.
	self assert: label padding left > 0