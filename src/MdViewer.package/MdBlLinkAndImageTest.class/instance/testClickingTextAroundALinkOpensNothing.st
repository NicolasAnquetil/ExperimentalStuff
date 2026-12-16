tests
testClickingTextAroundALinkOpensNothing

	self assertEmpty: (self urlsOpenedByClickingCharacter: 2 of: 'aaaa bbbb cccc' in: 'aaaa [bbbb](u) cccc').
	self assertEmpty: (self urlsOpenedByClickingCharacter: 12 of: 'aaaa bbbb cccc' in: 'aaaa [bbbb](u) cccc')