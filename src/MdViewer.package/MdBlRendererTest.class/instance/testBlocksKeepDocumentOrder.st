tests
testBlocksKeepDocumentOrder

	| element |
	element := self render: '# First

Second

## Third'.
	self assert: (element children collect: [ :each | each text asString ] as: Array) equals: #( 'First' 'Second' 'Third' )