tests
testParagraphGivesOneLabelWithItsText

	| element |
	element := self render: 'Hello world'.
	self assert: element children size equals: 1.
	self assert: element children first class equals: ToLabel.
	self assert: element children first text asString equals: 'Hello world'