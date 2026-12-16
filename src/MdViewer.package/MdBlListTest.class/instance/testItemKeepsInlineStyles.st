tests
testItemKeepsInlineStyles

	| content |
	content := self contentOf: (self listFor: '- a **bold** z') children first.
	self assert: content text asString equals: 'a bold z'.
	self assert: ((content text attributesAt: 3) includes: BlFontWeightAttribute bold)