tests
testClickingALinkInAQuoteOpensItsUrl

	self assert: (self urlsOpenedByClickingLabelWithText: 'go' in: '> [go](http://x.org/q)') equals: #( 'http://x.org/q' )