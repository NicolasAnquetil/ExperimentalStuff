tests
testClickingThePunctuationAfterALinkOpensNothing

	self assert: (self urlsOpenedByClickingCharacter: 1 of: 'x.' in: '[x](u).') equals: #( 'u' ).
	self assertEmpty: (self urlsOpenedByClickingCharacter: 2 of: 'x.' in: '[x](u).')