tests
testClickingALinkInATableCellOpensItsUrl

	self
		assert: (self urlsOpenedByClickingLabelWithText: 'go' in: '| a | b |
|---|---|
| [go](http://x.org/t) | c |')
		equals: #( 'http://x.org/t' )