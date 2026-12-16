tests
testOrderedItemsAreNumberedFromStartIndex

	| list |
	list := self listFor: '3. one
4. two
5. three'.
	self assert: list children size equals: 3.
	self assert: (list children collect: [ :item | (self markerOf: item) text asString ] as: Array) equals: #('3.' '4.' '5.').
	self assert: (self contentOf: list children third) text asString equals: 'three'