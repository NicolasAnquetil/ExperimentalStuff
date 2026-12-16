tests
testOrderedListStartingAtOne

	| list |
	list := self listFor: '1. a
2. b'.
	self assert: (list children collect: [ :item | (self markerOf: item) text asString ] as: Array) equals: #('1.' '2.')