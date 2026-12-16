tests
testHeadingSizesAreTwiceTheOldOnes

	| sizes |
	sizes := (self render: '# A

## B

### C

###### D') children collect: [ :each | self fontSizeOf: each ].
	self assert: sizes asArray equals: #( 64 56 48 24 )