visiting - list
visitOrderedList: aListBlock

	| number |
	number := aListBlock startIndex - 1.
	^ self listElementWith: (aListBlock children collect: [ :each |
			   number := number + 1.
			   self itemElementFor: each marker: number printString , '.' ])