tests
testClickingTheLinkRunOfALabelOpensItsUrl

	self assert: (self urlsOpenedByClickingCharacter: 7 of: 'aaaa bbbb cccc' in: 'aaaa [bbbb](u) cccc') equals: #( 'u' )