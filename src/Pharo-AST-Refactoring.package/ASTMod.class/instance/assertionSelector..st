visiting
assertionSelector: aNode

	| selector |
	selector := aNode selector asString.
	selector := selector copyFrom: 1 to: selector size - 1.
	selector := (selector , changeName , 'Match:to:') asSymbol.
	^ selector