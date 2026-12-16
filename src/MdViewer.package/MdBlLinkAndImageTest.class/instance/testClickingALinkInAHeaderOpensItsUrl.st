tests
testClickingALinkInAHeaderOpensItsUrl

	self assert: (self urlsOpenedByClickingLabelWithText: 'go' in: '# [go](http://x.org/h)') equals: #( 'http://x.org/h' )