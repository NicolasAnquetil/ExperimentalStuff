tests
testUnorderedItemsHaveBullet

	| list |
	list := self listFor: '- one
- two'.
	self assert: list children size equals: 2.
	list children do: [ :item | self assert: (self markerOf: item) text asString equals: '•' ].
	self assert: (self contentOf: list children first) text asString equals: 'one'.
	self assert: (self contentOf: list children second) text asString equals: 'two'