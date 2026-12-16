tests
testClickingALinkInAListItemOpensItsUrl

	self assert: (self urlsOpenedByClickingLabelWithText: 'go' in: '- [go](http://x.org/i)') equals: #( 'http://x.org/i' )