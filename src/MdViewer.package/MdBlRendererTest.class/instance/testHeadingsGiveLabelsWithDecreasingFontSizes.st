tests
testHeadingsGiveLabelsWithDecreasingFontSizes

	| labels |
	labels := (self render: '# T

## T') children.
	self assert: labels size equals: 2.
	self assert: (labels collect: [ :each | each text asString ] as: Array) equals: #( 'T' 'T' ).
	self assert: (self fontSizeOf: labels first) > (self fontSizeOf: labels second)